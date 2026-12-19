Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E512606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EXjotN5y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKk-0001Hd-Sk; Sat, 19 Dec 2026 08:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKi-0001Dk-L6
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKg-0002ne-TS
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686322;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rERdKL71LOVu+u9gSVyyZJO66M4TzM/hmgUZv4IIq5I=;
 b=EXjotN5ydeLquMCK+/RWf+UBZeGksok/H+9MRXpGjirrmTY0Ql8gspmJzAgITHEkh9DU1t
 JV0L4dpevlot7GJnT4QdRmaaE6bnt4HPG+lGJR78/SETpxWxJly71zLH6jcehjuZpA8kf/
 bDLPXYcvLowgj8WioGGTKdSqA7gVBGo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-454-J8Fz-vQ1P9KS9Atdr9o1fQ-1; Sat,
 19 Dec 2026 13:18:40 +0000
X-MC-Unique: J8Fz-vQ1P9KS9Atdr9o1fQ-1
X-Mimecast-MFC-AGG-ID: J8Fz-vQ1P9KS9Atdr9o1fQ_1797686319
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 961701800471
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:39 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E22A6180034C; Sat, 19 Dec 2026 13:18:38 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:52 +0400
Subject: [PATCH 17/23] ui/vdagent: factor out mouse and clipboard state updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-17-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3133;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MtdRFH1ZxMv1wMGAc3jVVD91zQefdNbH1lOh+eZvOw8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3Ziunhi8f8mxtgx+o4QGOW46kL6wxlGPE3
 c0tBCsNamSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5f1dD/0V+7WgTdh31LcKrGwHkYhaGQS9LRId4E6bfRhkibIrCBbf77QFvvk1ObmhwLPeo16tDGD
 x3ZnYS4McrzfAUyIhkYfp+57P6potN+ZWb4kBdj/+B1CwI+gYbDm7RQC/zU3kArBSp6AImPpWZn
 hZ2OfzLYJ06YuLZfmaLhPDwN803m3FjZOSmtXVnooayAnon1+7FntFaF9xJTp6dP5hkSfA/M9em
 pB/Z6ESDEQS3xt4X6JTnWF3uuJ9aXU3pCVgj7cL5DD4p9eZPEDJHhLfAnyEjKJlzUY2uyirbry1
 bgQv16j+GolYsKmGt83Uog4flxZqwrrWF1RKrFPD861CJj22KeKKVCcCRkLZ81/5NBaLu5+2q1O
 nL4g9rH6HAnFnTWPdYRzPZaSlcyWLc6VJi1AptwmI+jRl9FMw+BRHk3eyrxQ99y55revYSlHKfk
 eFnIqcQiV9n80OGLJqjZq++IdVECePBtz1E792j+jeih+T/gD/g347wjEwLyj4Uid3zEXGbiS+f
 LnD0G4HItjP/VZeQzuZaB370SrvoVlnzPA/7rLXQcsuREIGYyL+znoGlelNiHjrtZCKKttSV7Gg
 GHnxbCXz/fEx3rUfR/HYOv1S2Ix4/GNf1uRi4tCrBlLtpQByIcGsnlxSinSwDHoBVoxqyqiawP3
 ahrAnSoK3ca3Paw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Capability announcements, disconnect and migration all activate or
release the mouse handler and the clipboard peer. Move that logic to
vdagent_update_mouse() and vdagent_update_clipboard_peer().

No functional change intended.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 45 ++++++++++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 31f1f66d7941..5eb545018470 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -731,6 +731,29 @@ static void vdagent_clipboard_peer_register(VDAgentChardev *vd)
     qemu_clipboard_peer_register(&vd->cbpeer);
 }
 
+static void vdagent_update_mouse(VDAgentChardev *vd)
+{
+    if (!vd->mouse_hs) {
+        return;
+    }
+
+    if (have_mouse(vd)) {
+        qemu_input_handler_activate(vd->mouse_hs);
+    } else {
+        qemu_input_handler_deactivate(vd->mouse_hs);
+    }
+}
+
+static void vdagent_update_clipboard_peer(VDAgentChardev *vd)
+{
+    if (have_clipboard(vd)) {
+        vdagent_clipboard_peer_register(vd);
+    } else if (vd->cbpeer.notifier.notify) {
+        qemu_clipboard_peer_unregister(&vd->cbpeer);
+        memset(&vd->cbpeer, 0, sizeof(vd->cbpeer));
+    }
+}
+
 static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
 {
     VDAgentAnnounceCapabilities *caps = (void *)msg->data;
@@ -752,12 +775,8 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
     if (caps->request) {
         vdagent_send_caps(vd, false);
     }
-    if (have_mouse(vd)) {
-        if (vd->mouse_hs) {
-            qemu_input_handler_activate(vd->mouse_hs);
-        }
-    } else if (had_mouse && vd->mouse_hs) {
-        qemu_input_handler_deactivate(vd->mouse_hs);
+    if (have_mouse(vd) || had_mouse) {
+        vdagent_update_mouse(vd);
     }
 
     memset(vd->last_serial, 0, sizeof(vd->last_serial));
@@ -766,11 +785,8 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
         vd->resetting_serial = true;
         qemu_clipboard_reset_serial();
         vd->resetting_serial = false;
-        vdagent_clipboard_peer_register(vd);
-    } else if (vd->cbpeer.notifier.notify) {
-        qemu_clipboard_peer_unregister(&vd->cbpeer);
-        memset(&vd->cbpeer, 0, sizeof(vd->cbpeer));
     }
+    vdagent_update_clipboard_peer(vd);
 }
 
 static void vdagent_chr_recv_msg(VDAgentChardev *vd, VDAgentMessage *msg)
@@ -960,13 +976,8 @@ static void vdagent_disconnect(VDAgentChardev *vd)
     vdagent_reset_bufs(vd);
     vdagent_reset_xbuf(vd);
     vd->caps = 0;
-    if (vd->mouse_hs) {
-        qemu_input_handler_deactivate(vd->mouse_hs);
-    }
-    if (vd->cbpeer.notifier.notify) {
-        qemu_clipboard_peer_unregister(&vd->cbpeer);
-        memset(&vd->cbpeer, 0, sizeof(vd->cbpeer));
-    }
+    vdagent_update_mouse(vd);
+    vdagent_update_clipboard_peer(vd);
 }
 
 static void vdagent_chr_set_fe_open(struct Chardev *chr, int fe_open)

-- 
2.56.1.663.g77904e546de3


