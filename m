Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iVBvkTMD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9o-0007MS-DM; Tue, 08 Dec 2026 09:27:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9k-0007Kk-Kp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9i-0006zh-RK
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740018;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/D0GMOoamIBHsGr4TaebhW2wYa8brmoZ5EfM0BAZMb0=;
 b=iVBvkTMDAy7r1bOHs8hvH4dakowYxK3OAo9jSQoMy+nxmAzMrzuVD6LjApkhenc818RgWy
 wRQtZXYHaxTU3BZlhc/fdjRqK1Ap3/F0CSJcJPHrBn5dHPyJ7TqRf1mqXShNgYlMySaYBb
 QqY3DYvYccDDGlqwRCgEZuJNsFwhi80=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-294-P5wxJrNQNt2ZaExZz14p6g-1; Tue,
 8 Dec 2026 14:26:56 +0000
X-MC-Unique: P5wxJrNQNt2ZaExZz14p6g-1
X-Mimecast-MFC-AGG-ID: P5wxJrNQNt2ZaExZz14p6g_1796740015
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 05FB218D95DB; Tue,  8 Dec 2026 14:26:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3787419560BC; Tue,  8 Dec 2026 14:26:53 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:16 +0400
Subject: [PATCH v7 10/17] hw/display/vhost-user-gpu: check the scanout size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-10-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4783;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=KvkuEpMFpqRKmJSHopQVxJ94BUry8ynzl8iZuGSuYRI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOKKOnE3fYOO1Va15ZYRmLwcGiaC/PknW6xG
 59NKthebAKJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5W6MD/9EV4ckDym3wL1gomSjt0y8GcTsfqpaXsGPgwzuD49InSO2uVSvOSnKvKex6epDQSuCmMl
 /GMHUOcWOEyf7zQUu9oh6OGZ5EPJ9VU0ZJJDcczstnFrfyEb+bgLcJUsQq4BDQlvmGmpihUQRNR
 bXWhKOpCAGaAHgwS+uxUE1ye8X1EBhbms6jYzM7LDGuabAf36x8UUP00kXwak7BarwpoqWevuI0
 glSgF3xQ5uvSDwfBk51qYYFR/Mp7zo0Z+6o00sb5ejNrMFR9+5fhzf14NmW3JhXoW3AdDfCvAwZ
 xEDGR7GIyQqX8ORQh+7gXSxm26RSPnzW+Nm96mRNO4Ke04xVnrpSKq00jRMrXC1RBNVWErmeZVy
 DO2XNRsJOuuM2wvt3J4YV/t6DiUyC3CK8Eiec598ZMOiFGoUCWXrX7hFL8wNI+F2v6UPH837oDC
 a6qKr3Z1dyVISJgmjMsG+Whnm8vsj5cjTZGLrhQQRxDVDPmRrnZ0RaN/JBLUCloKtcTw6/mY/XU
 beo0pebhwAuloyIGf9jR498fFCdWeOHaWQiMX7JimrECL04g04tiQGXyhy7FzTnQbLwS0b6yNvA
 hJS+wstZCR9wYFQNxzsRaRIwRmrWVW1lkbMd4zTsCSvwHCwXdctAPLepgrOdIUvIsyXD/5S1DTL
 LxkE2R3hkQjWrUA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
bound the size to 16384, which keeps a surface within reasonable memory
limits. For a dmabuf scanout, also check that the rectangle fits in the
buffer, and that the stride fits in an int for the GL and dbus consumers.

The buffer content stays opaque: with a compression modifier the stride
may be smaller than width * bpp, and for an unknown fourcc it cannot be
derived, so checking it would reject valid buffers or be skipped.

Put the checks in a shared header, so the vhost-user backend can apply
the same bounds.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 MAINTAINERS                            |  1 +
 hw/display/vhost-user-gpu.c            | 20 +++++++++++++++++++
 include/hw/virtio/virtio-gpu-scanout.h | 35 ++++++++++++++++++++++++++++++++++
 3 files changed, 56 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc438988..90a9350b69bc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3002,6 +3002,7 @@ S: Odd Fixes
 F: hw/display/virtio-gpu*
 F: hw/display/virtio-vga.*
 F: include/hw/virtio/virtio-gpu.h
+F: include/hw/virtio/virtio-gpu-scanout.h
 F: docs/system/devices/virtio/virtio-gpu.rst
 F: tests/functional/aarch64/test_virt_gpu.py
 F: tests/functional/x86_64/test_virtio_gpu.py
diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 40523e161a0b..6abcfe897cbf 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -12,9 +12,11 @@
 
 #include "qemu/osdep.h"
 #include "qemu/error-report.h"
+#include "qemu/log.h"
 #include "qemu/sockets.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/virtio/virtio-gpu.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 #include "chardev/char-fe.h"
 #include "qapi/error.h"
 #include "migration/blocker.h"
@@ -264,6 +266,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
+        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -288,6 +294,20 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             break;
         }
 
+        if (fd != -1 &&
+            (!virtio_gpu_scanout_bounds_valid(m->x, m->y,
+                                              m->width, m->height,
+                                              m->fd_width, m->fd_height) ||
+             m->fd_stride > INT_MAX)) {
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
diff --git a/include/hw/virtio/virtio-gpu-scanout.h b/include/hw/virtio/virtio-gpu-scanout.h
new file mode 100644
index 000000000000..b2c9c768d532
--- /dev/null
+++ b/include/hw/virtio/virtio-gpu-scanout.h
@@ -0,0 +1,35 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright Red Hat, Inc. 2026
+ */
+
+#ifndef HW_VIRTIO_GPU_SCANOUT_H
+#define HW_VIRTIO_GPU_SCANOUT_H
+
+/* bound the surface allocated for a scanout */
+#define VIRTIO_GPU_SCANOUT_MIN_DIM 16
+#define VIRTIO_GPU_SCANOUT_MAX_DIM 16384
+
+static inline bool
+virtio_gpu_scanout_size_valid(uint32_t width, uint32_t height)
+{
+    return width >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
+           height >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
+           width <= VIRTIO_GPU_SCANOUT_MAX_DIM &&
+           height <= VIRTIO_GPU_SCANOUT_MAX_DIM;
+}
+
+static inline bool
+virtio_gpu_scanout_bounds_valid(uint32_t x, uint32_t y,
+                                uint32_t width, uint32_t height,
+                                uint32_t buffer_width,
+                                uint32_t buffer_height)
+{
+    return virtio_gpu_scanout_size_valid(width, height) &&
+           virtio_gpu_scanout_size_valid(buffer_width, buffer_height) &&
+           (uint64_t)x + width <= buffer_width &&
+           (uint64_t)y + height <= buffer_height;
+}
+
+#endif

-- 
2.56.1.663.g77904e546de3


