Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E5A606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DmfOqb81
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdnS-0006bG-NC; Thu, 10 Dec 2026 08:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdl2-0004eM-2i
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkz-0005CQ-NV
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907621;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l98v5VZ+0ADan+Rat8uSO/aI8xMu1iCRtEb7nU9vmaw=;
 b=DmfOqb81vjjqJz0dc+THQsodUA/R33+TIJOlwYL9m0AW2hVEFK+hgoaRKrBnN0P4UL6gXL
 Bk91OzPlkWLKhwyAyg119/z5cvXzALgrI5LzbnbAQEVn/VM6rzdBKIXIxcXHcms5JkhXp4
 T2QjjVkHCXGtys28lizuPOnPeJYE8Ok=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-683-kH_oBevdNbWg_KR0aRTULg-1; Thu,
 10 Dec 2026 13:00:16 +0000
X-MC-Unique: kH_oBevdNbWg_KR0aRTULg-1
X-Mimecast-MFC-AGG-ID: kH_oBevdNbWg_KR0aRTULg_1796907615
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 90347185FE59; Thu, 10 Dec 2026 13:00:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DA1341955F65; Thu, 10 Dec 2026 13:00:14 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:13 +0400
Subject: [PATCH v8 17/22] hw/display/vhost-user-gpu: fix the 2D scanout
 surface ownership
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-17-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4347;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=/u/duYBLEFM0qdyJyu31ivSYpKRWqEKXsyDvIGFRwFk=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIknY42TBJaVIxiAEP7UWWRyJBh0dqZnT8Bn
 bh+lML7ZUSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5fU+EACFn54q36LV9oVVYfKS4HTMgZMh6tmKkxWyqHvXwDT2GiRvSt3JPGY+iyJZc3aersEah7V
 TUtMRcXQqEwCddI0sUWyvTMwlNhjgcysoHNDXitxKeOCxLAfqkmP34RIjhL5MZhlyaoTo53NkhN
 THT1ZvOlYfmE/QgdrhjWvMzaqj2qRV+B+w/eILoBohOXvrBfgTnh4d5vgd/EIrcQWGtZNjC3goB
 8ZESrvxtLLuVtyJ/uMd9gV7nJ8dblVdjEFSAxf25850vxBeMw9qYhsLQuQjlM+E7Ak2Azre1ZnT
 rl68aS+lXRUY/gG4jYOISw4XrQcmXPJ7owXqY4gt2SQs0juELmrHzimV1cjU6TM5tS6XePmR1TB
 iJRbRA762NB8TMZUmMNpoFEvfhkvCkqRvPPIIwWieu9SzxvcWCJMXV4ajdgcXmF2kbeZkL69kqX
 P4RxFKIW7gus/CaPH9iOaTtfY0lFcxrHSHP8tjKB8HKRfPDx2Kx85sLcOOMG5vITk/0wjKqlbmG
 4yN0dzGUnzrU6ur5jxDIRCOihyFfQRaj/w3kO0B/h5IphLJvSM29G0bS+QmLLH0FCCCtYfNc0c2
 gL2BiBrTPwpMwtRdV7t6aploOD5kKOQq/0qigDt6V+7mA35LZQCHKEBdmlOKBpX1ZSc/fkYTjyY
 AF2wNLcO+dRsMCg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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
 hw/display/vhost-user-gpu.c | 38 +++++++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index aeed591f1a1f..9d8139913992 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -194,6 +194,18 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
     vhost_user_gpu_send_msg(g, &msg);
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
 static void
 vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 {
@@ -261,16 +273,22 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             return;
         }
 
+        if (m->width != 0 &&
+            !virtio_gpu_scanout_size_valid(m->width, m->height)) {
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
-        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
-            qemu_log_mask(LOG_GUEST_ERROR,
-                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
-                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -310,7 +328,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         g->parent_obj.enable = 1;
-        con = g->parent_obj.scanout[m->scanout_id].con;
+        s = &g->parent_obj.scanout[m->scanout_id];
+        con = s->con;
         dmabuf = g->dmabuf[m->scanout_id];
 
         if (dmabuf) {
@@ -319,6 +338,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         if (fd == -1) {
+            vhost_user_gpu_clear_scanout_ds(s);
             qemu_console_gl_scanout_disable(con);
             g->dmabuf[m->scanout_id] = NULL;
             break;
@@ -329,6 +349,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             modifier = m2->modifier;
         }
 
+        vhost_user_gpu_clear_scanout_ds(s);
+
         dmabuf = qemu_dmabuf_new(m->width, m->height,
                                  &offset, &stride, 0, 0,
                                  m->fd_width, m->fd_height,
@@ -377,6 +399,12 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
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


