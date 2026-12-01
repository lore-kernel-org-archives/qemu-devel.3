Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025BF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g3hBpRoO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMu7-0005HF-AF; Tue, 01 Dec 2026 07:24:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMtD-0004aW-CK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMt9-0001lK-CJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127795;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HGn99cGfOKty7YF65Okao1kSYtr8+rqtoJ9Zgch5Xes=;
 b=g3hBpRoOLvKrax7mLwEzVt9h6FS9ZgIpQgXtcsKj8CVw70Dl25l/cX7oneNa5h/HF5EKXT
 HyEsIX6qCKsPL7K2VYd3HN3TC+QFPpPKAdJebyKqkDLFl/M5ydcYstw9tccMYHrU5B4Ns/
 S8C7iP1dDVKWbyU58ws4AchC1Gc4KeI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-519-i7RITeB2OLe-O2peOVsI0A-1; Tue,
 1 Dec 2026 12:23:06 +0000
X-MC-Unique: i7RITeB2OLe-O2peOVsI0A-1
X-Mimecast-MFC-AGG-ID: i7RITeB2OLe-O2peOVsI0A_1796127785
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1237719352F4; Tue,  1 Dec 2026 12:23:05 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 426101955F75; Tue,  1 Dec 2026 12:23:03 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:10 +0400
Subject: [PATCH v5 15/16] hw/display/vhost-user-gpu: resize the console on
 dmabuf scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-15-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2873;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=FlNtqn9uN9PvP+nfIxHWaoNNjLjX/PARL1aArlm6ZlA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvvjULXM0Ovxk21QpmbYCckPRs8r/W48FUIC
 0WyeJbwE2CJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677wAKCRDa6OEJdZac
 5TDoD/9MlrPnckukg0HxXezyLPYEObyLjFZ7FDI+3Dj1eB6dz+NKmt9sAldey21tmZD9zyoRzpx
 rc3MLSJVGS8vKvnFlw2tgGQYUTsMdEWFUIXK6h/2Me3DwD1JdOA/8FiWk6Pny4wiT2nVcdcaBjx
 nJ6lMl4DsMZb5jAPB1ATfTY5ndHK1V8PdywqJDADFAod0e0Zc4fSmZ89S5EO5CDJQDUHxOrlSQR
 g5lGo62AqEWDzTigSGdDvcJwVrMmeQE9tGfSD2xT1RxwVfdwYSNCw4WJ2JYmvIb9Uljd8tmWiC/
 wUicA46ueHYyDm9xQHWP0wj7/H2P/nF7i4TzL064o2knu5Os70j8de7AYc1mqtlpLzx9xs1JSvy
 nAFg63zZweWM1KWqEYWSvrQrJCk3CDwspgXDStol4+09+VXT4V1Qyr6YzMchDy8ZYpFiSyQirld
 dEm/7YMWbKxrwt/66Ld4+fUjZCiVEhnUkMMmC/0iz5Dd8q9Vx9L1mDqgc1AIG3ZL4Jt6UnfaOuK
 DcpNwdI42A9rxh7KkL45hRhh0rGTuZL+IcX1nwvuaMONABL9/MQSGDSiHibanBLZjob3wCBysU0
 YgjoaBSh3zzI5qyBj3OSgO2ZV9qzjmtODw0nBo+gR41pKi6icug8v1V2E0R6/7k90fVWRfswXxm
 RtiLEUJh3KA8n/w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
index be64a8d55e38..e6ffe66bca0d 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -314,7 +314,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         uint32_t offset = 0;
         uint32_t stride = m->fd_stride;
         uint64_t modifier = DRM_FORMAT_MOD_INVALID;
-        QemuDmaBuf *dmabuf;
+        QemuDmaBuf *old, *dmabuf;
 
         if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
             error_report("invalid scanout: %d", m->scanout_id);
@@ -344,17 +344,15 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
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
 
@@ -372,8 +370,14 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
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


