Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679BC606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ID+vxOaI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdmn-0005hR-SV; Thu, 10 Dec 2026 08:02:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdky-0004UZ-PW
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkw-00056G-Jk
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907618;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oLHX3WgNY/eiGtwIPk14SaHBqRxk6IfES/uB2wQU8+U=;
 b=ID+vxOaIO4C83Rf3h475KZkkh+zm6jNsrJ/uJHQ7bDfsjBRv2MJtZH39X3a/etPMYSKQby
 TYu89qhdSNswIbDxXaOkaKeu+DU31b3xx0EwG2piJPIKDx0Mor+/IWw8tEICVjfImCzx76
 cTfur0bhOvPOPxaR5qD+EG1IHZdIPo4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-54-6x3jZaK9PhKb-rs0ImCatQ-1; Thu,
 10 Dec 2026 13:00:10 +0000
X-MC-Unique: 6x3jZaK9PhKb-rs0ImCatQ-1
X-Mimecast-MFC-AGG-ID: 6x3jZaK9PhKb-rs0ImCatQ_1796907609
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2C33418F5281; Thu, 10 Dec 2026 13:00:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 651641956056; Thu, 10 Dec 2026 13:00:08 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:11 +0400
Subject: [PATCH v8 15/22] hw/display/vhost-user-gpu: check the scanout size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-15-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4709;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Q7u7MKBDmoLxsYdObsFwFSEpgNXZMASekIua11Fo7pg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIk71+HjGfiATgiQKtKoI748RpAQZF0LgRq8
 d93c+AUhImJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5fQGEACkVs09UgyrSEJIwznMAlUe8EkDxpLaa932wc5y/Bcj9CZtR7JbCqkw5GGdt88WOkbN/6D
 IPtZQhDXHJGAdolewttgyIsGlSG4nmO6ruPNPJwHOymsGdE0DRX67mo04D+LMRvuzaLP7Dm9ykI
 79qRnpfJeMxnxIFuJTcZepCTfQxqeC5upy2gKLKXF3p9tgHjift4Zpd7vuy89N2bF9PSYFz9beK
 uGCgegnE43WjDC/GSHNZbOx/xIh978u8F1RIhap0Es03k2pTIC8DGzk2Nn15owPO1hsA0mDDmUZ
 poKdAgwwPnBOboSSpTM1lKz/COsH/BeM3FNBsI4LPYxxKlfH0dXduiSuc0H35GtBy3MZnPwh+s6
 4D80MV9uNp4sOiV/exB4ku+qY+DzXIS7fd8NCDHVL2/mP6uG0m1B1TBKA44nlvDSJoydIQWlBlF
 SDogwqCXiDVX0GkSvcItjB3QrNkNobuJEMg5+ZbheDTK+d1gxllSZyf8U2wjJBRz5TyXVW5M1ib
 ly2KVroxkVkmHu/xtyft1yKpzX2ZjH4PuUVBIv/3whU2tm8bpqf2RHmlgQjCs1awmzZTHSOHJRo
 6nXGAX6KHkfYXP92magRuf6s4kqUqveXw1I/N3Pr9EttKZp6ahDxuVFRVp65Kj0HqNrvwjlWVzL
 Q13wUI+opcTVl4w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 hw/display/vhost-user-gpu.c            | 20 ++++++++++++++++++++
 include/hw/virtio/virtio-gpu-scanout.h | 34 ++++++++++++++++++++++++++++++++++
 3 files changed, 55 insertions(+)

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
index e4ea959726f4..aeed591f1a1f 100644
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
@@ -265,6 +267,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
+        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -289,6 +295,20 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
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
index 000000000000..62cdaaad2172
--- /dev/null
+++ b/include/hw/virtio/virtio-gpu-scanout.h
@@ -0,0 +1,34 @@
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
+           (uint64_t)x + width <= buffer_width &&
+           (uint64_t)y + height <= buffer_height;
+}
+
+#endif

-- 
2.56.1.663.g77904e546de3


