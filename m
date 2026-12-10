Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56095606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fT9fns/K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkV-0002ra-2I; Thu, 10 Dec 2026 07:59:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkS-0002p7-OM
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkQ-00036o-Q5
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907586;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=s2nEt8XXzdxrawP0d7XJTY4wUWZJoPcmXWtHbTZrVnY=;
 b=fT9fns/KSIDs/uaWC9R9G6v7ayQJK4vpDaRyAQlt/lf8V1TvgIz6iPTm5xCSX/VFFKJZ8D
 TUXwSj5sk8wr5iSG+RUUmFRH96qrvrR/m17TmCWZxg0iuNNt3YYmNxXmvqOkta7IcFXU8e
 DJSp8e9omZoALoFDVuchcKLNGJvuVnE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-310-i-wAp2-aPfmPjr0Wb7gPbQ-1; Thu,
 10 Dec 2026 12:59:41 +0000
X-MC-Unique: i-wAp2-aPfmPjr0Wb7gPbQ-1
X-Mimecast-MFC-AGG-ID: i-wAp2-aPfmPjr0Wb7gPbQ_1796907580
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 74D57187E5CD; Thu, 10 Dec 2026 12:59:40 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 71B3018046E1; Thu, 10 Dec 2026 12:59:39 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:02 +0400
Subject: [PATCH v8 06/22] contrib/vhost-user-gpu: stop waiting for a reply
 on socket failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-6-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7384;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=z4A27ubC2CAWqa8zsdDgG6s7uRaYaZr24XM2rr8OGrw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIj04jL/P2WM0hDf/UeLcO5XilvPA9z3c26e
 46myBSc9cSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiIwAKCRDa6OEJdZac
 5RMSD/9FKQSI+dTrCjxMotkMGrzazX0EZpTIsj3l8qJMgRDFPsOi8a3eeVy7LNV3YY8+m0s+TYu
 qXdRLHYDQhgzorX0tvAC/I6RALmwwSxAwJ1KmwlSd3HVx65pQO0jKeUYmUXnqJqupZhAjVPOv6C
 btnCOs45VN6+PSi+te9PJupwyiqeny7RfWcChfogAW2tFGsCPRW31+LwNpZNdDaItoSGcTES/nA
 QRnU2PaR0oD0EhcsGt3nfrNIUQo4LaheeuSj5xne3tsm7Jsd+GzB2lFI+1VgOEkkDo2UwFjfDvZ
 7mpxjNbVd5CuUqq0OT88nUh2ck6oF4QWAnXik74ivHe2MhowHzaGnFrKsQXRdg+TUGC1+yVl333
 TbJZ6aON150cJdx2RVkxeKMSm9/sEH8XovOHrmEj3amWKse4fFF40JuOKq6K80h01T2T076ZHvy
 Lp/8WP4RpTfYAUQAPBkzFGY0y8JRXcHPRFa9xiboCXxc9zfvG6sg9ErnBDCj9VfZAFOA4zhnYIV
 xNpU9BJakPO3wd/Xqx9A6wROt+bovFJFCxlmAvBXg2li2u4EVsLCKhpPa4WRE2+UwLbHM06NI0n
 +n7CEbPuENwz4jsErLzb2hyC7QqufyDoEflA0W5eiJse3pv6Wcj98lsop4ux46uKArqafJcLjHZ
 SUZlksOV/QFd9lQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index fa451c9d532a..7772510ea973 100644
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
@@ -1053,7 +1095,9 @@ vg_process_cursor_cmd(VuGpu *g, struct virtio_gpu_update_cursor *cursor)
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
@@ -1078,7 +1122,9 @@ vg_process_cursor_cmd(VuGpu *g, struct virtio_gpu_update_cursor *cursor)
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
@@ -1157,7 +1203,8 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
 
     if (!vg_recv_msg(g, msg.request,
                      sizeof(protocol_features), &protocol_features)) {
-        return G_SOURCE_CONTINUE;
+        vg_ctrl_resume(g);
+        return G_SOURCE_REMOVE;
     }
 
     protocol_features &= (protocol_edid | protocol_dmabuf2);
@@ -1169,8 +1216,8 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
     };
     vg_send_msg(g, &msg, -1);
 
-    g->wait_in = 0;
-    vg_handle_ctrl(&g->dev.parent, 0);
+    vg_wait_cancel(g, false);
+    vg_ctrl_resume(g);
 
     if (g->edid_inited && !(protocol_features & protocol_edid)) {
         g_printerr("EDID feature set by the frontend but it does not support "
@@ -1296,6 +1343,9 @@ vg_destroy(VuGpu *g)
 {
     struct virtio_gpu_simple_resource *res, *tmp;
 
+    /* the queues are going away, don't complete a pending command */
+    vg_wait_cancel(g, false);
+
     vug_deinit(&g->dev);
 
     vg_sock_fd_close(g);

-- 
2.56.1.663.g77904e546de3


