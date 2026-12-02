Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A668606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QPLO8tYr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnt-0006Bn-1u; Wed, 02 Dec 2026 07:51:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmr-00053Z-4c
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmp-0003SC-Ai
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215815;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JpF9aoqL+aJM36KbcNTu18R6OLWlpdQkOColJ3Gqmxg=;
 b=QPLO8tYrLZIgtTz1MIoGMvi9UuZ46FGkSA712o7JOWw2I9R4npkNBbY9/aVzUo80xbdoAy
 enl5uSAmgW68HHu2KbHHJJg4Ft4zrRvmb6l+bzFPoditR/dr/i4DfMX+NMf2dmYiEt1t7I
 fUyxeyWd32z3FJFE0HL80F34caeZEXA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-112-SPC08ghSPXmUYHpNtH2CYA-1; Wed,
 2 Dec 2026 12:50:10 +0000
X-MC-Unique: SPC08ghSPXmUYHpNtH2CYA-1
X-Mimecast-MFC-AGG-ID: SPC08ghSPXmUYHpNtH2CYA_1796215809
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C724191AA9F; Wed,  2 Dec 2026 12:50:09 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 482C9195421E; Wed,  2 Dec 2026 12:50:07 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:21 +0400
Subject: [PATCH v6 12/17] hw/display/vhost-user-gpu: fix the 2D scanout
 surface ownership
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-12-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=L678MUjdLnY4OyxQnFJb4RiFP3GSWf8Y9Q+TTsKIfWQ=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPQzUHf0sUcD67Xg9bxcMhqadIW+/c83bGZ0
 OY9pT7Vb8yJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0AAKCRDa6OEJdZac
 5ZquD/95ZcZpzjfFEJZEjBesjnF2TDRPD0ifPlAcn3m/88EBQjO04Q/xXvPtBak+rd2s4bGpGq5
 MHxu0vW4XJ2W7PrzyLPWemG0E/QcYd29gIrJDi9vSv1bv2Vk+6N3TLas1nUNNHZOVl6P+iQMMsz
 +QVihYWuR7VenpRf+nFSB/Li3m/Sg/dXiZlkICWPu5EUcCnPMEXbeEhrYwLdpxPaSD4pzMk96xt
 WEfUzJ/9zpk1UyE3tC8soe65HYz6MNlCIQ+d94GQ1In9HYbG4o+cdJjMW8z257/P3gFrAXmnM+g
 +Lr+gO1/0AF/wVikE70n3K4Ws+acfFYclahGvC+zXOoSEIF2bV6DwcQYmsMkERWQgfmPGBsz0fk
 ghrJ4R1SiUWaaYeST6C8/I+WgVqfnYkqVfTu6paq2Tj07fg8l5qQweGc4UwsZt16Vc9WOAosgNo
 /2BfbeUW42KQA5+Qix3ERK3mgFJ49ItoRk6GhB7tCegzioVCNwRMuztmApG0odARLnujc5a7W6w
 eYgZ1lkEzwkY3QqMjfltnjT8wXWi4xz1mj5jvT41NlEUL4Mh+W3tMuHF67XelQHz/Ds5Ch6W3md
 6LfrR6Tv/EQxXhzNy9EDMxUZEcrc0zCnJoTnE9zihEhhVqjP5TjI8sSyVOwuhFZ4yFgT2/SxLsH
 k/Ab+lsHbxC7zlQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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

VHOST_USER_GPU_SCANOUT creates virtio_gpu_scanout::ds, which the next
VHOST_USER_GPU_UPDATE installs on the console. Nothing tracks who owns
it afterwards.

Disabling the scanout (width == 0) installs a placeholder surface
through qemu_console_set_surface(), which frees the surface it replaces,
leaving ds dangling. The next VHOST_USER_GPU_UPDATE then composites into
the freed surface and installs it again. A surface not installed yet is
leaked instead when another scanout message replaces it.

Free ds only when the console did not install it, clear it whenever the
scanout changes, and drop updates that arrive without a scanout surface.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index b9296503ae2f..aa344fe3d983 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -204,6 +204,19 @@ vhost_user_gpu_scanout_size_valid(uint32_t width, uint32_t height)
            height <= VHOST_USER_GPU_MAX_DIM;
 }
 
+/*
+ * A surface not installed on the console is owned by the device, the
+ * installed one is freed by qemu_console_set_surface().
+ */
+static void
+vhost_user_gpu_clear_scanout_ds(struct virtio_gpu_scanout *s)
+{
+    if (s->ds && s->ds != qemu_console_surface(s->con)) {
+        qemu_free_displaysurface(s->ds);
+    }
+    s->ds = NULL;
+}
+
 static void
 vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 {
@@ -270,16 +283,22 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             return;
         }
 
+        if (m->width != 0 &&
+            !vhost_user_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                m->scanout_id, m->width, m->height);
+            break;
+        }
+
         g->parent_obj.enable = 1;
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
 
+        vhost_user_gpu_clear_scanout_ds(s);
+
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
-        } else if (!vhost_user_gpu_scanout_size_valid(m->width, m->height)) {
-            qemu_log_mask(LOG_GUEST_ERROR,
-                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
-                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -326,7 +345,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         g->parent_obj.enable = 1;
-        con = g->parent_obj.scanout[m->scanout_id].con;
+        s = &g->parent_obj.scanout[m->scanout_id];
+        con = s->con;
         dmabuf = g->dmabuf[m->scanout_id];
 
         if (dmabuf) {
@@ -335,6 +355,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         if (fd == -1) {
+            vhost_user_gpu_clear_scanout_ds(s);
             qemu_console_gl_scanout_disable(con);
             g->dmabuf[m->scanout_id] = NULL;
             break;
@@ -345,6 +366,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             modifier = m2->modifier;
         }
 
+        vhost_user_gpu_clear_scanout_ds(s);
+
         dmabuf = qemu_dmabuf_new(m->width, m->height,
                                  &offset, &stride, 0, 0,
                                  m->fd_width, m->fd_height,
@@ -393,6 +416,12 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
+        if (!s->ds) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: no 2D scanout surface"
+                          " for scanout %u\n", m->scanout_id);
+            break;
+        }
         pixman_image_t *image =
             pixman_image_create_bits(PIXMAN_x8r8g8b8,
                                      m->width,

-- 
2.56.1.663.g77904e546de3


