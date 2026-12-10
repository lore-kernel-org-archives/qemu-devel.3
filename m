Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED05606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LbTFe92I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdla-0004r9-Oe; Thu, 10 Dec 2026 08:01:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdky-0004S9-6L
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkw-00053y-2v
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907618;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1z/BAXogygnIW3G1xCMc/l7ixt6ejzjb/m7yftiCFdU=;
 b=LbTFe92ISoK7uyX3m0jR9HWVS4d+YYc9of/3JE9qdYA0z5IIhKNLPhWXVowAvuyGmhW9Gr
 yntQoaaeUYGucx8SyxoyV81Y9LJcDwNk2J7Ckx8bjsKwWrL94W68g2Dt4vvFfeki97sYk/
 /7eeNOyQ0hNYg/qllWm7hbgfBVJ5g7U=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-641-JdynwdeoMqq6tyEDZq17FA-1; Thu,
 10 Dec 2026 13:00:13 +0000
X-MC-Unique: JdynwdeoMqq6tyEDZq17FA-1
X-Mimecast-MFC-AGG-ID: JdynwdeoMqq6tyEDZq17FA_1796907612
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A27E1183450B; Thu, 10 Dec 2026 13:00:12 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 94AA118046E4; Thu, 10 Dec 2026 13:00:11 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:12 +0400
Subject: [PATCH v8 16/22] contrib/vhost-user-gpu: validate the scanout bounds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-16-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3893;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=/7wFv4x+Yuc5+3hX7qUH983AMqBs4/MPDWfrD+mulZg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIk/W0OuyyVY0yISXy+B8BvQHF70HA7ms6Y8
 C4EnWE7iIaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5Za6EACVwO/obn3xNWWZDNdFCrVzHGVWCzL+yC3FD+WSADi7rl7KQw62NmML8Wlt+7Xoh8gsSJh
 jLxwbxNe3X8tkpvlsL104hMzqycyZqLbkJdMfqM+VCc0Fd186fU9vWr/d5iVmb5RtsWKus2cJxJ
 m4j620LxTafjjKE5RSpo4lrgwcmnSSA1c1/PCygm8EG3O3BQ9j695ziDEg4KKOV7GxJxj1GonxW
 7QZTWE9ynvn7c5RAuFHD5lG0n0BaEHjkePQ2FJwYa5oR9W8WXYCpEkLslOoc0+QGxILbF2hx9FQ
 9QoCb94OV9qkxTbF39KdsoyIeEGqhMAZdtvW4GyOKGeT272zRm2YXeEMSNnbRJc1r7o29/BeHIV
 KlEM+hBRLSjL9MePZ/DgcKKsQPMkCugbWX9JkzKHds2+yqCvKL8q0rI2Tlw5XY0XY9a1M6SEaWE
 K2q+zFBhcJUJpwN1PdIA6+gRTLLreeh2dnXikiiKhiQrAJvtig62cb3iy8iEQ9yNCArEAuDPMTs
 Lgg1oI12w6cLoHVPhwrGUcKw8dlQwmPHWB/GMXSAeNJSot8vmH3n/fTh4AbCr+AmPoqd/tCAApq
 ULqRr8ds3hfzZZNUGnKtX+2/AQajqIFsZHUcI17wrOTUuoQm8DaDe2/eOvf9O84xXim6dsEx9+I
 wdUTkKB+Hn39tVA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The frontend validates the dmabuf scanout bounds and stride, but it can
only log an invalid message. Validate the scanout in the backend too, so
the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
instead of silently losing the scanout.

Use the same helper as the frontend, so both apply the 16x16 minimum and
the 16384 maximum, including to the backing buffer. The software
renderer gets the check as well.

The dmabuf stays opaque: don't check the format, and don't derive the
stride from it.

Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 10 ++++------
 contrib/vhost-user-gpu/virgl.c          | 21 ++++++++++++++++++++-
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index f1c98b6a39d5..c362d60a992c 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -22,6 +22,7 @@
 #include "vugpu.h"
 #include "hw/virtio/virtio-gpu-bswap.h"
 #include "hw/virtio/virtio-gpu-pixman.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 #include "virgl.h"
 #include "vugbm.h"
 
@@ -840,12 +841,9 @@ vg_set_scanout(VuGpu *g,
         return;
     }
 
-    if (ss.r.x > res->width ||
-        ss.r.y > res->height ||
-        ss.r.width > res->width ||
-        ss.r.height > res->height ||
-        ss.r.x + ss.r.width > res->width ||
-        ss.r.y + ss.r.height > res->height) {
+    if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
+                                         ss.r.width, ss.r.height,
+                                         res->width, res->height)) {
         g_critical("%s: illegal scanout %d bounds for"
                    " resource %d, (%d,%d)+%d,%d vs %d %d",
                    __func__, ss.scanout_id, ss.resource_id, ss.r.x, ss.r.y,
diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index a9a07773a30c..b08f715bf1cb 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -15,6 +15,7 @@
 #include "qemu/osdep.h"
 #include <virglrenderer.h>
 #include "virgl.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 
 #include <epoxy/gl.h>
 
@@ -396,7 +397,7 @@ virgl_cmd_set_scanout(VuGpu *g,
 
     memset(&info, 0, sizeof(info));
 
-    if (ss.resource_id && ss.r.width && ss.r.height) {
+    if (ss.resource_id) {
         uint64_t modifiers = 0;
         ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
                                                 &modifiers);
@@ -407,6 +408,24 @@ virgl_cmd_set_scanout(VuGpu *g,
             return;
         }
 
+        if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
+                                             ss.r.width, ss.r.height,
+                                             info.width, info.height)) {
+            g_critical("%s: illegal scanout %d bounds for resource %d,"
+                       " rect (%d,%d)+%d,%d vs %d %d\n",
+                       __func__, ss.scanout_id, ss.resource_id,
+                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
+                       info.width, info.height);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
+        if (info.stride <= 0) {
+            g_critical("%s: illegal stride %d for resource %d\n",
+                       __func__, info.stride, ss.resource_id);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
+
         int fd = -1;
         if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
             g_critical("%s: failed to get fd for texture\n", __func__);

-- 
2.56.1.663.g77904e546de3


