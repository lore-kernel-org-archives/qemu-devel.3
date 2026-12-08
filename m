Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB8C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eyB92MTd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9p-0007Mp-RG; Tue, 08 Dec 2026 09:27:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9o-0007Me-Rp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9m-0007MO-VA
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740022;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ka/3i+pulV263GG/eLumUUBVQTJG3edkGR1+Cvp8FSI=;
 b=eyB92MTdGSCupzJWwtB5VgGYl2ziikrcm8yn1HUHKOp3Ta9xed4fxjdmY0yIGTGDY4fZ+y
 GF94pUBRMFYXHi6wZJhQn9QKXNzOSDUrFgiflIuodvVnpKOFfe/EmDH0q3U1+gLm/mbAWM
 7EX5WEwpdaBDFUnsJEEEB5Naq9J+uWY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-393-qG6IfNmbPoqtiG1ztVLBcA-1; Tue,
 8 Dec 2026 14:26:59 +0000
X-MC-Unique: qG6IfNmbPoqtiG1ztVLBcA-1
X-Mimecast-MFC-AGG-ID: qG6IfNmbPoqtiG1ztVLBcA_1796740018
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7418B18DA5FF; Tue,  8 Dec 2026 14:26:58 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0F5D31805B32; Tue,  8 Dec 2026 14:26:56 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:17 +0400
Subject: [PATCH v7 11/17] contrib/vhost-user-gpu: validate the scanout bounds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-11-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3539;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=3o19QIdw+Nv+MgTrf6ENZt+RgMRODYLQTsiYno7bVb8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOKJOEwj0PzXLqNq6DqakZ5QdPtpcY04weo3
 cxZb3YAAxSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5YD1D/0a6Vuefy0dSrFahDV290rXtMKw0J/el5PkypJy0JgWq32tl3RclPUQN6tWxkimQBK3fqJ
 g0ZNOaNwjc3voPvCihzHMJwp+QFAS1uGWchSXlwv0SLSzJd0/l/yNXPDUbJ8MLSkn7oAexKNWDz
 iknyHLKhflwJaSDhIZxu7i3TAMeQ9bfAgNXftRUpi7bk5lB+1A1ZxvKtsyRqL15L/Ul57yIAl4q
 PzoYAnDDXE4LYnJkC62JngL6L2E6gQ95isOEFn49IjiEZ8FB+eatUPFZ1OBE5Oa1xQV7wwm+lLx
 nyrmo2PXbH+0Cjrd+QigFdQ7bwcR8KUg3kbEVkUIuQHy8L40WL4XgMnBqzJ1FVQzAeclxQpBP0T
 j5LmMYJ4AV84BkzJu3qs44iBepAx8X7PJZnSYcoEsLyonnC2D/KsEqytIJLda/F1hu8hrBcLz3N
 Lte/Pd+unkv7KYMcjerKxBYmxymheyHaFcY3HXx+QuGLN0HlW48V8OFRh1oqou34cEvWl4OzCTN
 ltJVWn5hTrHT/s3kGnKIKxTfGHqFeFQYri4A+suVRfwzQ8aGitpBkNCTPKYXbrm5oG5VbID4Af5
 f95UWtreD9mK/Xu5bKnk2rxD0jLu89yCLwKGcwk6z6I68eS/xJMexPU7rbV1j/llBax13pzwtg6
 sl+tbTXiC/QJCGA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 contrib/vhost-user-gpu/virgl.c          | 19 +++++++++++++++++++
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index e8a2ebbc4e26..9aac093be254 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -22,6 +22,7 @@
 #include "vugpu.h"
 #include "hw/virtio/virtio-gpu-bswap.h"
 #include "hw/virtio/virtio-gpu-pixman.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 #include "virgl.h"
 #include "vugbm.h"
 
@@ -826,12 +827,9 @@ vg_set_scanout(VuGpu *g,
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
index a9a07773a30c..7119995d0470 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -15,6 +15,7 @@
 #include "qemu/osdep.h"
 #include <virglrenderer.h>
 #include "virgl.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 
 #include <epoxy/gl.h>
 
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


