Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857F4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G15JIjx2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnz-0006oa-K7; Wed, 02 Dec 2026 07:51:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmo-00053M-Jw
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjml-0002YG-SI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215811;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aN704Rdyq/8j/bD3osdAJnqqi6DEASYJoT4tpPTfZBg=;
 b=G15JIjx2nUEq3ZGWGtmdLPVqUuVBI75CFlqRS4xoNdnlv3IlJRO2On3I8tMqtFXlB0KEJS
 iEUd8seMschQta3S1Ij3eocDEhF3CFzj1UoSXI6f29cSYk+M8rMQ5p+kd8gVHgqAZEL90o
 rYXam6GqA+VrTFXhaBvLn69KVr2oaPg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-16-cBN7Z3owOFKxe2opCyg7zg-1; Wed,
 2 Dec 2026 12:50:02 +0000
X-MC-Unique: cBN7Z3owOFKxe2opCyg7zg-1
X-Mimecast-MFC-AGG-ID: cBN7Z3owOFKxe2opCyg7zg_1796215801
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C4407192D0C7; Wed,  2 Dec 2026 12:50:01 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9E3DC3000395; Wed,  2 Dec 2026 12:50:00 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:19 +0400
Subject: [PATCH v6 10/17] hw/display/vhost-user-gpu: check the scanout size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-10-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3842;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=WYSzHLOMxk6pMtaan2RllHdVzhAu8g20ucVJ39tl0LM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPQyhutieoZ9bPQm7pzxZ7IjtBTB6jGbEyFL
 VRZ7BDjLZCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0AAKCRDa6OEJdZac
 5RuzEACL5uJ5vYEdO/3ZuYGwXVuG9Zx+t0vgxPBiuLDfPIpFT+i9diGwY0KD/ZLGumi76le99ma
 tsdVds2XCRf27DfyAGb4IJpomrfl6IGXNlHHAd+D48gxOMkzSlWjaCkTn7IX0YaA+SHcoeQWTT2
 O4ZIW8V+7HS6uaCRWJNFKdF/dtTTqx1++f8z0vMmN7Y5bTQ2A0d2OIdKKX3+SaIRTO7y8wOLjGw
 yjmikHF3vnxWV/uPwNeatuwS22es/UoSsWlm27N/tUDb59SYU0P9VH/yFsPuEWQON4EGw6PDzqd
 0GvX3VNoNYCaVtL0hlLhlkue5YdQgewyUzz5tHKJNxEb4gxZDv5h1JtyrzHjPibTHrItNz3ce9J
 akbR3WR0+f1emSB3wr2asIXZNkrdylnJBd3cf7CCnAz4jm1tnBCYD2DjAlROWiIf/wplU0NIYrP
 Ww6Jup/3HfqS4oBDQinWq30DoTTfk9IwHFF/ujCWGh9ovnP9IvhyGDncG4ZjpT0N44PaPe8EJI/
 FCmB6vEte62KmFCvGvO0XhKfBj5CrEj5cHDebP23O0KruJMZ/EIZD2bE5b5I5jk5tR7eiqXkgM+
 L5M9Y6DGfAwVZRvU5j1HkTNa2q1C+yb4Oag+Hm6jH495FBZA43wdQguUe2jNZReFygdy0s0ENBZ
 LP/UacujtUo66sw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
bound the size to 16384, which keeps a surface within reasonable memory
limits. For a dmabuf scanout, also check that the rectangle fits in the
buffer and that the stride covers a row (width * bpp).

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 40523e161a0b..b9296503ae2f 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -12,6 +12,7 @@
 
 #include "qemu/osdep.h"
 #include "qemu/error-report.h"
+#include "qemu/log.h"
 #include "qemu/sockets.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/virtio/virtio-gpu.h"
@@ -114,6 +115,9 @@ static VhostUserGpuMsg m __attribute__ ((unused));
 
 #define VHOST_USER_GPU_MSG_FLAG_REPLY 0x4
 
+/* bound the console surface allocated for a scanout */
+#define VHOST_USER_GPU_MAX_DIM 16384
+
 #define VHOST_USER_GPU_PROTOCOL_F_EDID 0
 #define VHOST_USER_GPU_PROTOCOL_F_DMABUF2 1
 
@@ -192,6 +196,14 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
     vhost_user_gpu_send_msg(g, &msg);
 }
 
+static bool
+vhost_user_gpu_scanout_size_valid(uint32_t width, uint32_t height)
+{
+    return width >= 16 && height >= 16 &&
+           width <= VHOST_USER_GPU_MAX_DIM &&
+           height <= VHOST_USER_GPU_MAX_DIM;
+}
+
 static void
 vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 {
@@ -264,6 +276,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
+        } else if (!vhost_user_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -278,6 +294,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         uint32_t offset = 0;
         uint32_t stride = m->fd_stride;
         uint64_t modifier = DRM_FORMAT_MOD_INVALID;
+        pixman_format_code_t pformat =
+            qemu_drm_format_to_pixman(m->fd_drm_fourcc);
+        uint32_t bpp = pformat ?
+            DIV_ROUND_UP(PIXMAN_FORMAT_BPP(pformat), 8) : 0;
         QemuDmaBuf *dmabuf;
 
         if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
@@ -288,6 +308,23 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             break;
         }
 
+        if (fd != -1 &&
+            (!vhost_user_gpu_scanout_size_valid(m->width, m->height) ||
+             m->fd_width > VHOST_USER_GPU_MAX_DIM ||
+             m->fd_height > VHOST_USER_GPU_MAX_DIM ||
+             (bpp && (uint64_t)m->fd_stride < (uint64_t)m->fd_width * bpp) ||
+             m->fd_stride > INT_MAX ||
+             (uint64_t)m->x + m->width > m->fd_width ||
+             (uint64_t)m->y + m->height > m->fd_height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid dmabuf scanout %u:"
+                          " %ux%u+%u+%u, stride %u for %ux%u buffer\n",
+                          m->scanout_id, m->width, m->height, m->x, m->y,
+                          m->fd_stride, m->fd_width, m->fd_height);
+            close(fd);
+            break;
+        }
+
         g->parent_obj.enable = 1;
         con = g->parent_obj.scanout[m->scanout_id].con;
         dmabuf = g->dmabuf[m->scanout_id];

-- 
2.56.1.663.g77904e546de3


