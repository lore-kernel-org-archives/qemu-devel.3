Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0694B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EMN+IqpP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMsv-0004Bj-V2; Tue, 01 Dec 2026 07:23:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMso-000457-NO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsl-0007lQ-6U
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127771;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QOvKHoUITr6uO+IiUOAc9lwViqN7FmsKVE0HlkzJz0M=;
 b=EMN+IqpPQGW4T3eItqxACnwnKqBYDtnBTIBZVyP/mgUdH3VKQO92FbCybblruBm43coEcS
 1xRMfbZPRRAVr1YKu/XLh8JugqtW2pFyQaCueBKVY6EFqhPuxVEY/RpIgPTE/s9+2vax+G
 qFT1ht8a9RdMo7tmNmu1fE4WQMPsYsw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-659-GgiX1K-0O_iRTwg2JLSGvg-1; Tue,
 1 Dec 2026 12:22:35 +0000
X-MC-Unique: GgiX1K-0O_iRTwg2JLSGvg-1
X-Mimecast-MFC-AGG-ID: GgiX1K-0O_iRTwg2JLSGvg_1796127754
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 93A001977023; Tue,  1 Dec 2026 12:22:33 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C628418011EA; Tue,  1 Dec 2026 12:22:32 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:01 +0400
Subject: [PATCH v5 06/16] contrib/vhost-user-gpu: stop waiting for a reply
 on socket failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-6-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7384;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=DVwCeyg8mY+YKxlmH8hAxCjxe5L+oqfz5dSvCNBhC7M=;
 b=owEBbAKT/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvuHsq+GBHPMRfYgCEVbI4WD1ON1vTHtQzPu
 C+xE/3yH1OJAjIEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677gAKCRDa6OEJdZac
 5bDqD/EBi/3EevQUDTC4X3VOLFN4GPixUuRuCRDpE1/OSOSwBMEzmn1okRzWfilGVUI34fZn6D1
 AQx6nN5tf5+LJPs2PttbdrvATP4NXXwJWAaOusO9MtUnsWIvmj77kjG2K0J0dr6E6rhvL0CIeEx
 qsCFnXBbvTTnHLQ1HkEzhSS/29hljzOjM1NdXEn3KOVkhs3X51hmlIIjRL1/345M24HPjYBBssO
 3BZtC7Psg6T/Y3+bns/4UL/vaRo8j16cWi7hm5n24zrG1EHl7tlO6LUKj+u0tSY7TtHbZNZGysx
 j9yPOme7GBKMrepBQb/IAKtRPkZ5Kk4uvGhFVcfxH12vm0L6QuTtBNpu63Fb6JGLRaZIxwIHW03
 U3SM7+ISLhGSzMFSoVuYLJtcp+w/zEkAUuacKmBuPq3a8ddfB4Zp/e6CJTsZ5LapNdFBQH4wHNf
 mTmHX2Zd8NQzTMkgYcAUKbOPK0qI8MGZeAFwMy3qPvzSja1X6fqjsMqSJghzs8M5X6JS0w/ZguK
 DEunu+oD9a5PBqB7jYBglJIpHjXnrS/k6cfwaTGabZ5XQiYMn1a4rjvf0eKLiDFdkXr91r+p1/d
 qQJso9vj1yGMnv23W7jLQYkOt878NxaCtxl77lxXwwFsNrZrXfFYag/omm4EW6XQuPdmdbXQzUF
 hJBIH+cVtDiCr
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When vg_recv_msg() fails, it closes the GPU socket, but the reply
callbacks return G_SOURCE_CONTINUE. The source keeps polling a closed
(and possibly reused) fd, wait_in stays set and the control queue is
blocked. A command waiting for GET_DISPLAY_INFO or GET_EDID is never
completed, and the guest waits for it forever. An unexpected reply
returned early without closing the socket, with the same outcome.

Add vg_wait_cancel() to remove the reply source and free the pending
command, completing it with VIRTIO_GPU_RESP_ERR_UNSPEC on request. On
socket failure, vg_sock_fd_close() completes it only while the control
queue is started: otherwise the ring is either unmapped or owned by the
frontend. vg_destroy() cancels the wait without completing it, before
the queues are torn down.

Resume the control queue from the reply callbacks, and after a failed
cursor update, since the socket may also be closed from the cursor queue
while a control command waits for a reply. Commands queued behind it
would otherwise wait for the next guest notification.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 98 +++++++++++++++++++++++++--------
 1 file changed, 74 insertions(+), 24 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index e1778b8e1eb3..77e2cee86617 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -117,9 +117,51 @@ vg_sock_fd_read(int sock, void *buf, ssize_t buflen)
     return total;
 }
 
+static bool
+vg_ctrl_started(VuGpu *g)
+{
+    VuDev *dev = &g->dev.parent;
+
+    return vu_queue_started(dev, vu_get_queue(dev, 0));
+}
+
+static void
+vg_ctrl_resume(VuGpu *g)
+{
+    /* don't pop from a ring the frontend has stopped */
+    if (vg_ctrl_started(g)) {
+        vg_handle_ctrl(&g->dev.parent, 0);
+    }
+}
+
+/*
+ * Stop waiting for a frontend reply and free the pending command. A
+ * failed wait completes the command with an error if @complete, which
+ * requires the ring to be ours. On success, the reply callback has
+ * already completed the command.
+ */
+static void
+vg_wait_cancel(VuGpu *g, bool complete)
+{
+    if (g->pending_cmd && complete) {
+        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR_UNSPEC);
+    }
+    g_clear_handle_id(&g->wait_in, g_source_remove);
+    g_clear_pointer(&g->pending_cmd, free);
+}
+
+/*
+ * Close the socket on failure. The ring may be unmapped or owned by the
+ * frontend while the control queue is stopped, only complete the pending
+ * command while it is started.
+ */
 static void
 vg_sock_fd_close(VuGpu *g)
 {
+    if (g->pending_cmd || g->wait_in) {
+        vg_wait_cancel(g, vg_ctrl_started(g));
+    }
+
     if (g->sock_fd >= 0) {
         close(g->sock_fd);
         g->sock_fd = -1;
@@ -132,12 +174,12 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
     VuGpu *g = user_data;
 
     if (!vg_recv_msg(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, NULL)) {
-        return G_SOURCE_CONTINUE;
+        vg_ctrl_resume(g);
+        return G_SOURCE_REMOVE;
     }
 
-    /* resume */
-    g->wait_in = 0;
-    vg_handle_ctrl(&g->dev.parent, 0);
+    vg_wait_cancel(g, false);
+    vg_ctrl_resume(g);
 
     return G_SOURCE_REMOVE;
 }
@@ -240,9 +282,13 @@ vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_size,
         goto err;
     }
 
-    g_return_val_if_fail(req == expect_req, false);
-    g_return_val_if_fail(flags & VHOST_USER_GPU_MSG_FLAG_REPLY, false);
-    g_return_val_if_fail(size == expect_size, false);
+    if (req != expect_req || !(flags & VHOST_USER_GPU_MSG_FLAG_REPLY) ||
+        size != expect_size) {
+        g_warning("%s: unexpected reply req=0x%" PRIx32 " flags=0x%" PRIx32
+                  " size=%" PRIu32 " (want req=0x%" PRIx32 " size=%" PRIu32
+                  ")", G_STRFUNC, req, flags, size, expect_req, expect_size);
+        goto err;
+    }
 
     if (size && vg_sock_fd_read(g->sock_fd, payload, size) != size) {
         goto err;
@@ -316,15 +362,13 @@ get_display_info_cb(gint fd, GIOCondition condition, gpointer user_data)
     assert(cmd && cmd->cmd_hdr.type == VIRTIO_GPU_CMD_GET_DISPLAY_INFO);
     if (!vg_recv_msg(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
                      sizeof(dpy_info), &dpy_info)) {
-        return G_SOURCE_CONTINUE;
+        vg_ctrl_resume(vg);
+        return G_SOURCE_REMOVE;
     }
 
-    vg->pending_cmd = NULL;
     vg_ctrl_response(vg, cmd, &dpy_info.hdr, sizeof(dpy_info));
-    free(cmd);
-
-    vg->wait_in = 0;
-    vg_handle_ctrl(&vg->dev.parent, 0);
+    vg_wait_cancel(vg, false);
+    vg_ctrl_resume(vg);
 
     return G_SOURCE_REMOVE;
 }
@@ -360,15 +404,13 @@ get_edid_cb(gint fd, GIOCondition condition, gpointer user_data)
     assert(cmd && cmd->cmd_hdr.type == VIRTIO_GPU_CMD_GET_EDID);
     if (!vg_recv_msg(vg, VHOST_USER_GPU_GET_EDID,
                      sizeof(resp_edid), &resp_edid)) {
-        return G_SOURCE_CONTINUE;
+        vg_ctrl_resume(vg);
+        return G_SOURCE_REMOVE;
     }
 
-    vg->pending_cmd = NULL;
     vg_ctrl_response(vg, cmd, &resp_edid.hdr, sizeof(resp_edid));
-    free(cmd);
-
-    vg->wait_in = 0;
-    vg_handle_ctrl(&vg->dev.parent, 0);
+    vg_wait_cancel(vg, false);
+    vg_ctrl_resume(vg);
 
     return G_SOURCE_REMOVE;
 }
@@ -1050,7 +1092,9 @@ vg_process_cursor_cmd(VuGpu *g, struct virtio_gpu_update_cursor *cursor)
             }
         };
         g_debug("%s: move", G_STRFUNC);
-        vg_send_msg(g, &msg, -1);
+        if (!vg_send_msg(g, &msg, -1)) {
+            vg_ctrl_resume(g);
+        }
         break;
     }
     case VIRTIO_GPU_CMD_UPDATE_CURSOR: {
@@ -1075,7 +1119,9 @@ vg_process_cursor_cmd(VuGpu *g, struct virtio_gpu_update_cursor *cursor)
             update_cursor_data_simple(g, cursor->resource_id,
                                       msg.payload.cursor_update.data);
         }
-        vg_send_msg(g, &msg, -1);
+        if (!vg_send_msg(g, &msg, -1)) {
+            vg_ctrl_resume(g);
+        }
         break;
     }
     default:
@@ -1154,7 +1200,8 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
 
     if (!vg_recv_msg(g, msg.request,
                      sizeof(protocol_features), &protocol_features)) {
-        return G_SOURCE_CONTINUE;
+        vg_ctrl_resume(g);
+        return G_SOURCE_REMOVE;
     }
 
     protocol_features &= (protocol_edid | protocol_dmabuf2);
@@ -1166,8 +1213,8 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
     };
     vg_send_msg(g, &msg, -1);
 
-    g->wait_in = 0;
-    vg_handle_ctrl(&g->dev.parent, 0);
+    vg_wait_cancel(g, false);
+    vg_ctrl_resume(g);
 
     if (g->edid_inited && !(protocol_features & protocol_edid)) {
         g_printerr("EDID feature set by the frontend but it does not support "
@@ -1293,6 +1340,9 @@ vg_destroy(VuGpu *g)
 {
     struct virtio_gpu_simple_resource *res, *tmp;
 
+    /* the queues are going away, don't complete a pending command */
+    vg_wait_cancel(g, false);
+
     vug_deinit(&g->dev);
 
     vg_sock_fd_close(g);

-- 
2.56.1.663.g77904e546de3


