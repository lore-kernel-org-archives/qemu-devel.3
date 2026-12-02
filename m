Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD2A606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxYhc6e6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnx-0006aR-0k; Wed, 02 Dec 2026 07:51:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmp-00053V-KU
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmm-0002qo-JH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215812;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Xp/eEfSjtA7MLRDY/oWruMJsD1k8h27hGzn/bOgAZlA=;
 b=UxYhc6e6QC1h+r36AYjjtAbxIhtgJivpqD8Urgc5nIiqy8b7qG/XS5Weayu162KltGd92w
 +myb0t4aevhK9Nk/KA3nKLbstFdQUf0YN56TCFERgzbLNRHgHeyjl1TIVYnbCbQAFTRy78
 PWZqLsHMx9a1GZaoEQviMIT7BWBQnUw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-360-k4d3hrwYPWmOVCGmPiq4ww-1; Wed,
 2 Dec 2026 12:50:06 +0000
X-MC-Unique: k4d3hrwYPWmOVCGmPiq4ww-1
X-Mimecast-MFC-AGG-ID: k4d3hrwYPWmOVCGmPiq4ww_1796215805
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 82DD81935D21; Wed,  2 Dec 2026 12:50:05 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 32D871801422; Wed,  2 Dec 2026 12:50:03 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:20 +0400
Subject: [PATCH v6 11/17] contrib/vhost-user-gpu: validate scanout bounds
 and format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-11-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3263;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=eTlNkD2YZRQlug0IeGiTr1a17HHwgra0fUJKPjk3Rao=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPQYcQcrdcILeFak9/2CHmockn6uStaEoNv3
 6XKoXnydDOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0AAKCRDa6OEJdZac
 5RxQEAC187gL8Xgp/CgppfikT/RaQ29ylpe6aVMwnKfONnykJhRkgRv+xVTFluMyyat1oPWs+NX
 mGi/4S7IgaIMf99biOBf34abOBw6yzqUtVSxxQx65cYCQhRPqIXr9R5kVAKxPXfux3zpuLX21sU
 VLzi1meHBGy43po4wVWg9kzgX8E5M3IeVYHjnvbrENSW0SbdC0pDxg2gkVFphHzJ4wa/4UJgLiU
 iGoj5x6oBtW9yqgWD7Frqv+sU7PPH+lW5LPnkj/xeDWI4di2VmLvywP4NebvSpEl/sxmuA+GlD7
 vY/v8Qi87SDJSEVyrjFF89P125ZTcmp1geGmnwIoTSXji23/nKr3usEf4xmM9CNl7bfCfO+NKJw
 Yv618ezRFyXFNvYN5vy/+NZrnDqfjXM8XU7tTsx/6S8i6eFDLk/Stu8/Lh3gEFXNC9rXQ3qcv7t
 IkGk++ugCcRVavpiywJ2VXD+FYWuOULhM2zCOy53He8I7XmqDUaaTUeVXN7YMMGRh3sF2sCYRkC
 Xw01rzPqGTGb/t0+JcxuEYxE+qV7NSx7qbRBabuAUn/768eLLqxilsysXXQNklRTK4P/TU/laIA
 fZlzqY+4zqd+/1Oejhm0KN2P4xsaEeo6KtMzevaMIp3l59VHMSM3D8Kdh9R6uALuUKNdTlrq1X3
 9AhWLhrV9201UNg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

The frontend validates the dmabuf scanout bounds and stride, but it can
only log an invalid message. Validate the scanout in the backend too, so
the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
instead of silently losing the scanout.

Linux scanouts are only 4*8-bits formats, let's limit support to those.

Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/virgl.c | 46 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index 45ba60c489a6..f621a0ec0ef1 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -377,6 +377,28 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
     return 0;
 }
 
+static bool
+virgl_scanout_bounds_valid(const struct virtio_gpu_set_scanout *ss,
+                           const struct virgl_renderer_resource_info *info)
+{
+    return ss->r.width >= 16 && ss->r.height >= 16 &&
+           (uint64_t)ss->r.x + ss->r.width <= info->width &&
+           (uint64_t)ss->r.y + ss->r.height <= info->height;
+}
+
+static bool
+drm_format_is_4bpp(int drm_fourcc)
+{
+    switch (drm_fourcc) {
+    case GBM_FORMAT_ARGB8888:
+    case GBM_FORMAT_ABGR8888:
+    case GBM_FORMAT_XRGB8888:
+    case GBM_FORMAT_XBGR8888:
+        return true;
+    }
+    return false;
+}
+
 static void
 virgl_cmd_set_scanout(VuGpu *g,
                       struct virtio_gpu_ctrl_command *cmd)
@@ -407,6 +429,29 @@ virgl_cmd_set_scanout(VuGpu *g,
             return;
         }
 
+        if (!virgl_scanout_bounds_valid(&ss, &info)) {
+            g_critical("%s: illegal scanout %d bounds for resource %d,"
+                       " rect (%d,%d)+%d,%d vs %d %d\n",
+                       __func__, ss.scanout_id, ss.resource_id,
+                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
+                       info.width, info.height);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
+        if (!drm_format_is_4bpp(info.drm_fourcc)) {
+            g_critical("%s: unsupported DRM format %.4s",
+                       __func__, (const char *)&info.drm_fourcc);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
+        if (info.stride <= 0 ||
+            (uint64_t)info.stride < (uint64_t)info.width * 4) {
+            g_critical("%s: illegal stride %d for %u wide scanout\n",
+                       __func__, info.stride, info.width);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
+
         int fd = -1;
         if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
             g_critical("%s: failed to get fd for texture\n", __func__);
@@ -414,6 +459,7 @@ virgl_cmd_set_scanout(VuGpu *g,
             return;
         }
         assert(fd >= 0);
+
         VhostUserGpuMsg msg = {
             .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
             .payload.dmabuf_scanout.x =  ss.r.x,

-- 
2.56.1.663.g77904e546de3


