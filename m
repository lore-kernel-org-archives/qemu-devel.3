Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862AB606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MgrkaGeb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjom-0007Uz-RZ; Wed, 02 Dec 2026 07:52:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjnF-0005Jd-6e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjnB-0006Ih-7w
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215837;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aoboAKeArZIIp1o9O2YhkqYSfUEJSzy2HO62G13Uu6o=;
 b=MgrkaGebR3wSIEk3J0WvFKYCZGpYity5+faMxQ1ZwktsHsDI0Xbx+elkI6Pnv4+QBvwrnZ
 SU+mQvJEkJB5V2k9cLaQcZwYWwy2Ln1/9v/mEF7H+s0nrgfyeWGullj0pW/Vic9ATKyWQ7
 xxYXX5zvanu51zN96bmHGaO91vz3qKo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-184-72mkwDscM6WdE3Qq6JPZOg-1; Wed,
 2 Dec 2026 12:50:28 +0000
X-MC-Unique: 72mkwDscM6WdE3Qq6JPZOg-1
X-Mimecast-MFC-AGG-ID: 72mkwDscM6WdE3Qq6JPZOg_1796215827
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E2AF51936111; Wed,  2 Dec 2026 12:50:26 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F13587DD; Wed,  2 Dec 2026 12:50:25 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:26 +0400
Subject: [PATCH v6 17/17] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-17-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6197;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=cfhkBzRrbL8RtgrbeRtvcb7vrRb+Jfmhlrh3U5mliQQ=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPRqiuWsIPAoyPMBKOTtekTkI7UNSYk1t+/T
 cEhcgFMgpqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0QAKCRDa6OEJdZac
 5WgCEACOZf8ttBLpZbtG3WxKaQLwNLDyJEm4MQnu2F6tUwCgHQV7M0kls5xEG6etslL/ds8YD5m
 LwfFQGZ/S08WjNm+ekv6Wq0RIGOvuCXi+HAZAZUcsaIHDrrgIFvaWjRs1+TykS2KRw9ZBRjIoAt
 QyaKW13YqiIAvXWsOmIj45r30DOH+Ui7XVrjsLvlMtyGsihILrX/pj2iMgUlfmClthMKwm1AG2k
 TVBcoRwk0JOEBkIPwIXE8DrTfLc7qS1atBM5twxeoTLHhDL6qZWiBpFZ7fh2UaVhwIPZoXthAOX
 mNBQIkPiClWPNZJbzCsTRNIOb9J1EMKvPQDYZnrmPyq3aLDZA0Q270dypk9OvJMvs8AMmtrvHcF
 3Agjo0rkk9e+ooRnyBM7YFlsRYqa9y8A+2i3i3hm3fElNoAeB0qI3eYBir3yzxMVqw9CgmCtEoK
 GtqV+lJHZz6POimi2py/VN1KJ0svNUvbR4pnPHNkPa3R2pl6gpWw8kCcrz5NY5yAIkqgbxIkunH
 IHc9X0BDKz2cMmHRn1PBKf9hF8gSEGvTyXj4hIQZZOJ9ptrHzLu2j+Nc4xktsHLsZ95m7E7DYOr
 9cpc7PXwSnJvTfQr72YZ7CZqwMD2sMfR5clrRSbET/wjt2VzO6KQWDc/FaSepiFKxQKVpSqkVRq
 VX2dfhj8QCerVjQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

virgl_renderer_get_fd_for_texture2() returns the stride and offset that
eglExportDMABUFImageMESA() gave the exported dmabuf. Use that stride.
Reject a scanout with a non-zero offset, as the scanout message has no
field to carry it.

This fixes dmabuf import/shared with Intel driver when the resolution
stride is not 256-byte aligned.

Reject multi-planar textures for now. Left for later (after 11.2
release): add new message / field for offset and multi-planes.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/virgl.c | 69 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 58 insertions(+), 11 deletions(-)

diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index f621a0ec0ef1..0aaff3ff70a5 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -18,6 +18,23 @@
 
 #include <epoxy/gl.h>
 
+/*
+ * VIRGL_CHECK_VERSION available since libvirglrenderer 1.0.1 and was fixed
+ * in 1.1.0. Undefine bugged version of the macro and provide our own.
+ */
+#if defined(VIRGL_CHECK_VERSION) && \
+    VIRGL_VERSION_MAJOR == 1 && VIRGL_VERSION_MINOR < 1
+#undef VIRGL_CHECK_VERSION
+#endif
+
+#ifndef VIRGL_CHECK_VERSION
+#define VIRGL_CHECK_VERSION(major, minor, micro) \
+    (VIRGL_VERSION_MAJOR > (major) || \
+     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR > (minor)) || \
+     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR == (minor) && \
+      VIRGL_VERSION_MICRO >= (micro)))
+#endif
+
 void
 vg_virgl_update_cursor_data(VuGpu *g, uint32_t resource_id,
                             gpointer data)
@@ -349,7 +366,8 @@ virgl_resource_detach_backing(VuGpu *g,
 static int
 virgl_get_resource_info_modifiers(uint32_t resource_id,
                                   struct virgl_renderer_resource_info *info,
-                                  uint64_t *modifiers)
+                                  uint64_t *modifiers,
+                                  int *planes)
 {
     int ret;
 #ifdef VIRGL_RENDERER_RESOURCE_INFO_EXT_VERSION
@@ -361,6 +379,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
 
     *info = info_ext.base;
     *modifiers = info_ext.modifiers;
+    *planes = info_ext.planes;
 #else
     ret = virgl_renderer_resource_get_info(resource_id, info);
     if (ret) {
@@ -372,6 +391,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
      * getting the modifiers was not possible.
      */
     *modifiers = 0;
+    *planes = 1;
 #endif
 
     return 0;
@@ -420,8 +440,9 @@ virgl_cmd_set_scanout(VuGpu *g,
 
     if (ss.resource_id && ss.r.width && ss.r.height) {
         uint64_t modifiers = 0;
+        int planes = 1;
         ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
-                                                &modifiers);
+                                                &modifiers, &planes);
         if (ret) {
             g_critical("%s: illegal resource specified %d\n",
                        __func__, ss.resource_id);
@@ -429,6 +450,12 @@ virgl_cmd_set_scanout(VuGpu *g,
             return;
         }
 
+        if (planes > 1) {
+            g_critical("%s: multi-planar resource %d is not supported\n",
+                       __func__, ss.resource_id);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
         if (!virgl_scanout_bounds_valid(&ss, &info)) {
             g_critical("%s: illegal scanout %d bounds for resource %d,"
                        " rect (%d,%d)+%d,%d vs %d %d\n",
@@ -444,21 +471,41 @@ virgl_cmd_set_scanout(VuGpu *g,
             cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
             return;
         }
-        if (info.stride <= 0 ||
-            (uint64_t)info.stride < (uint64_t)info.width * 4) {
+
+        int fd = -1;
+        int stride = info.stride;
+        int offset = 0;
+        bool exported = false;
+
+#if VIRGL_CHECK_VERSION(0, 7, 0)
+        exported = virgl_renderer_get_fd_for_texture2(info.tex_id, &fd,
+                                                      &stride, &offset) == 0;
+#endif
+        if (!exported) {
+            stride = info.stride;
+            offset = 0;
+            if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
+                g_critical("%s: failed to get fd for texture\n", __func__);
+                cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+                return;
+            }
+        }
+        assert(fd >= 0);
+
+        if (stride <= 0 || (uint64_t)stride < (uint64_t)info.width * 4) {
             g_critical("%s: illegal stride %d for %u wide scanout\n",
-                       __func__, info.stride, info.width);
+                       __func__, stride, info.width);
             cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
             return;
         }
 
-        int fd = -1;
-        if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
-            g_critical("%s: failed to get fd for texture\n", __func__);
-            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        if (offset) {
+            /* the scanout message has no field to carry the buffer offset */
+            g_critical("%s: unsupported dmabuf offset %d\n", __func__, offset);
+            close(fd);
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
             return;
         }
-        assert(fd >= 0);
 
         VhostUserGpuMsg msg = {
             .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
@@ -468,7 +515,7 @@ virgl_cmd_set_scanout(VuGpu *g,
             .payload.dmabuf_scanout.height = ss.r.height,
             .payload.dmabuf_scanout.fd_width = info.width,
             .payload.dmabuf_scanout.fd_height = info.height,
-            .payload.dmabuf_scanout.fd_stride = info.stride,
+            .payload.dmabuf_scanout.fd_stride = stride,
             .payload.dmabuf_scanout.fd_flags = info.flags,
             .payload.dmabuf_scanout.fd_drm_fourcc = info.drm_fourcc
         };

-- 
2.56.1.663.g77904e546de3


