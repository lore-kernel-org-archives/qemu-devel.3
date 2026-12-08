Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E7D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gmGztP8k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9k-0007KZ-GN; Tue, 08 Dec 2026 09:27:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9c-0007IR-C3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9Z-0006Am-EY
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740009;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xIqA9762KnQJXC4eg/Y6EsLmO3jKytvrraHdm4vlFIw=;
 b=gmGztP8kVQ9Q1nWqSAX6fFVP/CRtcdqqY5wrdFnrsQwMaje2ED5IvYOKMxw4wJt2NvCYBG
 YGFNpkRj0f4yL4rXPo71ab2kKo7oEwolcYVQt+d+iLWoHXzoRNaUexJllMBuwz1CpLok8A
 pgX7eJa0JbGBMC9nq2f5hJ4Cf0st35Q=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-623-ZR21IZlVO3i6ndZEdlbGtw-1; Tue,
 8 Dec 2026 14:26:46 +0000
X-MC-Unique: ZR21IZlVO3i6ndZEdlbGtw-1
X-Mimecast-MFC-AGG-ID: ZR21IZlVO3i6ndZEdlbGtw_1796740005
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 830D918089B8; Tue,  8 Dec 2026 14:26:45 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6F46518011FC; Tue,  8 Dec 2026 14:26:43 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:13 +0400
Subject: [PATCH v7 07/17] contrib/vhost-user-gpu: recover the control queue
 after a stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-7-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=8935;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=RyGlw/h35JVDM2Pk1ZyrReHEtOKLW4jLWy2pEa+MRpM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOK4V4O+KuDl7urw7uvgfEzoFyACYNkLXjsq
 6DCLPLOp86JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5TKOEACHSN4Ew0x1pGMVhvI3f1eDSNKlv7Kpkm3uEF9mvo6OLqQ8UgfPW1ZP//SwM0v0pNeNtB0
 mFUuMz7ir+qaCkqQctRuTwWu0HHIdDwCHfN4GjNpWaE+Ax44ri/ffl1bqly52U35VFbot4GU6GN
 IQb4DdGMobzBFBD0KDsNnCD60BRKklFmVeJVE9xOjxzv4QmveM1/5IEBfbvIHaAswHhQhUw5w/z
 mJ/TlUy3LA3xoCUW9+d8y1GE+Vs11xzstFxcCYHNDGJI5lFsc1BlhFwNqQkynBP/PKdOWKtXNuC
 7nd04KivGWWT9OcTBn/1K39u0GFYOy9m+uVcxHMZQ3odc00QFVBLfUvqpm1s1qKagtdExAwXggJ
 SBb/Jl2ncai79IBmPTjznmOtryS329I3YnB5Phx0dMe//XwsDA3ncAGWUy/7fhqZNvlKv4k8vGY
 TtrZs7NDqPHUZTgfKwcV2a+UOpiEdeRi+bel276hXq+Jn4sx8KLa1c9bU0sHhFEGiMrd3dtD38r
 qmZQXhC7j5J/666YGCqS7kVqp6fAJ0zVwMIkfvOOoXPMawgEDguMWPm6/jigEfrOtVGNji0iQvT
 yYRnEX9cEwHx1RT+ScPPcwJNO7NSoPfVBufnbf1vqUTxEjEFrgPkYLwhBKbFjpCuCGss025wxF7
 ynMD3EXQSoaq5DA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the device stops, a command waiting for a frontend reply is left
popped from the ring and never completed. On the next start, the wait is
still registered, so the control queue stays blocked and
set_gpu_protocol_features() trips on assert(g->wait_in == 0). The backend
also keeps the previous GPU socket and refuses the one the frontend sends
on start, so the guest loses its display.

Complete the pending command when the control queue stops. libvhost-user
calls queue_set_started() before the reply to GET_VRING_BASE, so the ring
is still owned by the backend and the used ring is updated before the
frontend reads it. The completion is explicit since the queue is already
marked as stopped at this point.

The frontend may keep its end of the socket across a queue-only restart,
and the reply can still arrive later. Keep watching the socket and
discard that reply, which would otherwise be taken for the reply to the
next command. Remember the expected request and size, and register all
waits through vg_wait_start().

Accept the socket sent on start, and resume the control queue.

Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
Reported-by: Dmitry R <rdmitry@taktcycles.com>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 99 ++++++++++++++++++++++++++-------
 contrib/vhost-user-gpu/virgl.c          |  2 +-
 contrib/vhost-user-gpu/vugpu.h          |  5 +-
 3 files changed, 85 insertions(+), 21 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 7772510ea973..e8a2ebbc4e26 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -150,6 +150,62 @@ vg_wait_cancel(VuGpu *g, bool complete)
     g_clear_pointer(&g->pending_cmd, free);
 }
 
+/*
+ * The control queue stopped while a reply is still expected. Complete
+ * the pending command, but keep watching the socket to consume the
+ * reply: on a queue-only restart the frontend keeps the same socket and
+ * the stale reply would otherwise be taken for the next command reply.
+ */
+static gboolean
+discard_reply_cb(gint fd, GIOCondition condition, gpointer user_data)
+{
+    VuGpu *g = user_data;
+    g_autofree gpointer payload = g_malloc(MAX(g->wait_size, 1));
+
+    if (!vg_recv_msg(g, g->wait_req, g->wait_size, payload)) {
+        return G_SOURCE_REMOVE;
+    }
+
+    vg_wait_cancel(g, false);
+    vg_ctrl_resume(g);
+
+    return G_SOURCE_REMOVE;
+}
+
+static void
+vg_wait_abandon(VuGpu *g, bool complete)
+{
+    if (g->pending_cmd && complete) {
+        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR_UNSPEC);
+    }
+    g_clear_pointer(&g->pending_cmd, free);
+
+    if (!g->wait_in) {
+        return;
+    }
+
+    g_clear_handle_id(&g->wait_in, g_source_remove);
+    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
+                               discard_reply_cb, g);
+}
+
+static bool
+vg_wait_start(VuGpu *g, uint32_t req, uint32_t size,
+              GUnixFDSourceFunc callback)
+{
+    assert(g->wait_in == 0);
+
+    if (g->sock_fd < 0) {
+        return false;
+    }
+
+    g->wait_req = req;
+    g->wait_size = size;
+    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
+                               callback, g);
+    return true;
+}
+
 /*
  * Close the socket on failure. The ring may be unmapped or owned by the
  * frontend while the control queue is stopped, only complete the pending
@@ -185,17 +241,9 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
 }
 
 bool
-vg_wait_ok(VuGpu *g)
+vg_wait_update_ok(VuGpu *g)
 {
-    assert(g->wait_in == 0);
-
-    if (g->sock_fd < 0) {
-        return false;
-    }
-
-    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
-                               source_wait_cb, g);
-    return true;
+    return vg_wait_start(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, source_wait_cb);
 }
 
 static ssize_t
@@ -388,8 +436,9 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
         return;
     }
     vg->pending_cmd = cmd;
-    vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
-                               get_display_info_cb, vg);
+    vg_wait_start(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
+                  sizeof(struct virtio_gpu_resp_display_info),
+                  get_display_info_cb);
     cmd->state = VG_CMD_STATE_PENDING;
 }
 
@@ -438,8 +487,8 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
         return;
     }
     vg->pending_cmd = cmd;
-    vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
-                               get_edid_cb, vg);
+    vg_wait_start(vg, VHOST_USER_GPU_GET_EDID,
+                  sizeof(struct virtio_gpu_resp_edid), get_edid_cb);
     cmd->state = VG_CMD_STATE_PENDING;
 }
 
@@ -911,7 +960,7 @@ vg_resource_flush(VuGpu *g,
                     .height = height,
                 }
             };
-            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
+            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_update_ok(g)) {
                 pixman_region_fini(&region);
                 pixman_region_fini(&finalregion);
                 cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
@@ -1174,6 +1223,7 @@ vg_panic(VuDev *dev, const char *msg)
 static void
 vg_queue_set_started(VuDev *dev, int qidx, bool started)
 {
+    VuGpu *g = container_of(dev, VuGpu, dev.parent);
     VuVirtq *vq = vu_get_queue(dev, qidx);
 
     g_debug("queue started %d:%d\n", qidx, started);
@@ -1181,6 +1231,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool started)
     switch (qidx) {
     case 0:
         vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL);
+        if (!started) {
+            /*
+             * Called before the GET_VRING_BASE reply: the ring is
+             * still ours, and the frontend reads the used index once
+             * it gets the reply. Complete the pending command now,
+             * but keep watching for its reply if the frontend keeps
+             * the socket across a queue-only restart.
+             */
+            vg_wait_abandon(g, true);
+        }
         break;
     case 1:
         vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);
@@ -1240,9 +1300,8 @@ set_gpu_protocol_features(VuGpu *g)
     if (!vg_send_msg(g, &msg, -1)) {
         return;
     }
-    assert(g->wait_in == 0);
-    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
-                               protocol_features_cb, g);
+    vg_wait_start(g, VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
+                  sizeof(uint64_t), protocol_features_cb);
 }
 
 static int
@@ -1253,9 +1312,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int *do_reply)
     switch (msg->request) {
     case VHOST_USER_GPU_SET_SOCKET: {
         g_return_val_if_fail(msg->fd_num == 1, 1);
-        g_return_val_if_fail(g->sock_fd == -1, 1);
+        /* the frontend sends a new socket on each device start */
+        vg_sock_fd_close(g);
         g->sock_fd = msg->fds[0];
         set_gpu_protocol_features(g);
+        vg_ctrl_resume(g);
         return 1;
     }
     default:
diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index 919a43cb72f7..a9a07773a30c 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -486,7 +486,7 @@ virgl_cmd_resource_flush(VuGpu *g,
             .payload.update.width = rf.r.width,
             .payload.update.height = rf.r.height
         };
-        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
+        if (!vg_send_msg(g, &msg, -1) || !vg_wait_update_ok(g)) {
             cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
             return;
         }
diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vugpu.h
index bfca1e0484ca..e8aae1d12aff 100644
--- a/contrib/vhost-user-gpu/vugpu.h
+++ b/contrib/vhost-user-gpu/vugpu.h
@@ -137,6 +137,9 @@ typedef struct VuGpu {
     int drm_rnode_fd;
     GSource *renderer_source;
     guint wait_in;
+    /* reply expected on wait_in */
+    uint32_t wait_req;
+    uint32_t wait_size;
 
     bool virgl;
     bool virgl_inited;
@@ -205,7 +208,7 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iovec *iov, uint32_t count);
 void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
 void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
 
-bool    vg_wait_ok(VuGpu *g);
+bool    vg_wait_update_ok(VuGpu *g);
 
 bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
 

-- 
2.56.1.663.g77904e546de3


