Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AD2606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9OekG20
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjpo-00080H-CT; Wed, 02 Dec 2026 07:53:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjnB-0005Gs-Gx
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjn5-0004zJ-Oi
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215831;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jttNrmWw9PtMJ8yaXEaailJGI/pddWyK7iMtltJ+MqM=;
 b=M9OekG207yQSSHRdtL4noJgQ85dTKqEIVMRTyqugeVXy+NcayN6q93jfgN4LvCgjMt7ouL
 nm+PFncthdLeUC8vyqb7rU1gCEPY/SE6PSkRgyT0P1loZWssvKSoNGm2CltRLRqQ1qEXSv
 funLUUYvAy+oChNtP5gq847gfX0EQuo=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-gsnLkA3-PPi4lB-xeHOHOw-1; Wed,
 2 Dec 2026 12:50:20 +0000
X-MC-Unique: gsnLkA3-PPi4lB-xeHOHOw-1
X-Mimecast-MFC-AGG-ID: gsnLkA3-PPi4lB-xeHOHOw_1796215819
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C6E54182A130; Wed,  2 Dec 2026 12:50:19 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DAB1A1801A6D; Wed,  2 Dec 2026 12:50:18 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:24 +0400
Subject: [PATCH v6 15/17] hw/display/vhost-user-gpu: resize the console on
 dmabuf scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-15-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2903;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=CUwdKrghA2kv+i7WWhXHLc6BM5kUdZqCVJlElEnFBoE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPRxaA+fdzMglfJQk54SOFie+7B+yTetDuuE
 JflGsnX75GJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0QAKCRDa6OEJdZac
 5UstEAC5CHUDJiBJwuWpgklVEkUZKesbDt1L2rhtqxQKmfrv/Uu0xL50NIzg5k/ejM4wCGqU5n2
 MtQnaYwcnpraHjbT36439Es0LP122v5n8xpD9eiq2wILmxjlISHmr7L5gT9kZhQ/XtqvngAfZF7
 VprnJbyC1IogliwupKJHlcwE1k4OpRgb7kxzbWt6syjHiDFpr+zM1tXex3xW13+mYgxudDn92mT
 rK11FJmpdRqdZXfhhTIRKq1mG4jcwFtEOCtexgMrC5jld/UYgwzFTpgiQIh44kW6pvrtwCHWadT
 CM1yz5xpRKozjZY9Y3ig2oN5azqmeIADnN3vbqJQ8DgxHzFIv0Knr/p9LNu23+OaaumKTQRfsmQ
 B9VNVg46+Mv9cV82zsELcGBBO0u7g37kXeycWN0wRJrF/Lwuiy1vNttslgzLAANWmm5fitKlcNn
 JnFU0psCr+HmRC1Tn/3wF/7jnx9JUwiqk3x2wdh8lHnggwCT2I0NU9yKA+QylRJTvu+/YWboKE0
 ebN+csc68ilDkncpqDrVU1FSDQ5mgGuybTzYgg3dCy+mugD76GfkByEdOFFHosNxa3FSKietL7J
 ykhlcapUQraeyIBGPXTl1tFruKFBH5rh5u1L0pf0CmloTk+Uv1TsPDhyCD8Ze4fgDuVID3GcvW5
 QBiFXQzv+zkTtYw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The frontend installs the backend dmabuf with
qemu_console_gl_scanout_dmabuf() and never resizes the console, unlike
the in-process virgl/udmabuf paths. The console surface, and with it the
UI window and, through the UI, the EDID preferred mode reported to the
guest, stay at the initial size, so the guest display is scaled.

Resize the console to the scanout first, and release the previous dmabuf
only after the new one is installed, as virtio_gpu_update_dmabuf() does.
The scanout size was already checked, which bounds the surface the resize
allocates.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 63c8fc135d49..9a38cba36e85 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -322,7 +322,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             qemu_drm_format_to_pixman(m->fd_drm_fourcc);
         uint32_t bpp = pformat ?
             DIV_ROUND_UP(PIXMAN_FORMAT_BPP(pformat), 8) : 0;
-        QemuDmaBuf *dmabuf;
+        QemuDmaBuf *old, *dmabuf;
 
         if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
             error_report("invalid scanout: %d", m->scanout_id);
@@ -352,17 +352,15 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         g->parent_obj.enable = 1;
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
-        dmabuf = g->dmabuf[m->scanout_id];
-
-        if (dmabuf) {
-            qemu_console_gl_release_dmabuf(con, dmabuf);
-            g_clear_pointer(&dmabuf, qemu_dmabuf_free);
-        }
+        old = g->dmabuf[m->scanout_id];
 
         if (fd == -1) {
+            if (old) {
+                qemu_console_gl_release_dmabuf(con, old);
+                g_clear_pointer(&g->dmabuf[m->scanout_id], qemu_dmabuf_free);
+            }
             vhost_user_gpu_clear_scanout_ds(s);
             qemu_console_gl_scanout_disable(con);
-            g->dmabuf[m->scanout_id] = NULL;
             break;
         }
 
@@ -380,8 +378,14 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
                                  &fd, 1, false, m->fd_flags &
                                  VIRTIO_GPU_RESOURCE_FLAG_Y_0_TOP);
 
+        qemu_console_resize(con, m->width, m->height);
         qemu_console_gl_scanout_dmabuf(con, dmabuf);
         g->dmabuf[m->scanout_id] = dmabuf;
+
+        if (old) {
+            qemu_console_gl_release_dmabuf(con, old);
+            qemu_dmabuf_free(old);
+        }
         break;
     }
     case VHOST_USER_GPU_DMABUF_UPDATE: {

-- 
2.56.1.663.g77904e546de3


