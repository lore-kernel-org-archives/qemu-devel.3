Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381A1606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ph21oGmd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKx-0001MT-3e; Sat, 19 Dec 2026 08:18:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKv-0001Lw-CH
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKt-0003ob-Oo
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686335;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vw0qqOtR67qGC/6Ctncfoxm09Hl5mA7s5qb9E+coKFo=;
 b=Ph21oGmdUhc5ybYJzh6SQFhRytpEBGk7/SZYuD/8nfgPKDgJqHGBYh+RqJIcv/tuhGNs05
 ZbW3mfPmAzjri4d9fLyNGGhPrJSF6p7R+RoaftJiVDOOld12qzXNvb/6kbnPQ6W1wgZ1XK
 mGAQUtkavt8tuROAdCXQTqLznVjzOeA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-29-1S4BbgNpOKGYFAFV0Q_7Og-1; Sat,
 19 Dec 2026 13:18:52 +0000
X-MC-Unique: 1S4BbgNpOKGYFAFV0Q_7Og-1
X-Mimecast-MFC-AGG-ID: 1S4BbgNpOKGYFAFV0Q_7Og_1797686331
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BDF9C19560A2
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:51 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 16B8918001FD; Sat, 19 Dec 2026 13:18:50 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:56 +0400
Subject: [PATCH 21/23] ui/vdagent: avoid moving the whole output buffer on
 each write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-21-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4091;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ic3NMZYwrAdqE3JD45KjyKfGLWbeHBUuUbMISFxd5WU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP421fArwFZxlHphmP/uoVqD2v0uxTa9NzBU
 KT9t04mnr6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD+AAKCRDa6OEJdZac
 5bNQD/9FXtBpEZgdvr3vFaiFWZQkKnBAZAeGqwBEiGDYPMCQm6r+3hV99/P1c3Nhhu8yf2I+07U
 1in4kcPzpiGW972H+JivopzsjG5NHdGdpe54krFhqXPKFf3oBUYGVGeEDu9Bp5qjEnuraGXrcQP
 uBPq76jSSrZjBZViEagqxfozmoXgPu6v4YD9LDOAhaW0zyoj6hg6U3jCsGFAVK6OmRM+2lQr93k
 JnzF4eauFPXyj1AvSE3dEeRE+CPbJwPUwZfc23eRvkYnY/xE63EHk+oKjy9Q3MagWC9LSAADy9d
 TqX8DwcS8Z3FcS30yWVuzjxQ6xretPM7fTiHSy5tEdHhqrKkB9bsGGP8Oj+sZwMCYJoiGvo1Um+
 U7lJ0tvJkuTeGwyhvI8yA8F06w0DfGVCaFxNdGnAl14jhye+JmFrbtRIwNfIrxECdX+K8GzPeBw
 f7OXwsBbOGG1z9SYnLLxm2K0F7Z9OZYL3rUYcQPa/yXPPWOSHc77Hw2sF5UuW+eZ/PMDPdsPzy+
 i58WOev3jL4ZTz+UCoPH+Uexv43Ex5SN+XTxVDlZTCIGRg83xSWBU75gX1309LDfFm3v9Zcnktw
 MoDyM5p6uufFVxbFO35WTG9fNv1XnrqwbX0aglJ8J/Is34t3qBAjCVCq/CSMxdxDagoQL1pn/4/
 K+f/Rtavy9NbCpQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_send_buf() removes the written bytes from the front of outbuf,
which moves all the pending bytes each time. The guest takes the data a
few pages at a time, so draining the buffer is quadratic in its size.

Track the written offset instead, and only drop the written bytes once
they outweigh the pending ones. Compact the buffer before saving, so that
the migration stream only carries the pending bytes as before.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 39 ++++++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 0733d8db2ac4..5a57cea527ec 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -49,6 +49,7 @@ struct VDAgentChardev {
     uint8_t *xbuf;
     uint32_t xoff, xsize;
     GByteArray *outbuf;
+    uint32_t outoff; /* bytes of outbuf already written */
     bool protocol_error;
     QEMUBH *protocol_error_bh;
     VMChangeStateEntry *vmse;
@@ -139,21 +140,31 @@ static const char *type_name[] = {
 /* ------------------------------------------------------------------ */
 /* send messages                                                      */
 
+static void vdagent_outbuf_compact(VDAgentChardev *vd, bool force)
+{
+    /* drop the written bytes once they outweigh the pending ones */
+    if (force || vd->outoff >= vd->outbuf->len - vd->outoff) {
+        g_byte_array_remove_range(vd->outbuf, 0, vd->outoff);
+        vd->outoff = 0;
+    }
+}
+
 static void vdagent_send_buf(VDAgentChardev *vd)
 {
     uint32_t len;
 
-    while (vd->outbuf->len) {
+    while (vd->outoff < vd->outbuf->len) {
         len = qemu_chr_be_can_write(CHARDEV(vd));
         if (len == 0) {
-            return;
+            break;
         }
-        if (len > vd->outbuf->len) {
-            len = vd->outbuf->len;
+        if (len > vd->outbuf->len - vd->outoff) {
+            len = vd->outbuf->len - vd->outoff;
         }
-        qemu_chr_be_write(CHARDEV(vd), vd->outbuf->data, len);
-        g_byte_array_remove_range(vd->outbuf, 0, len);
+        qemu_chr_be_write(CHARDEV(vd), vd->outbuf->data + vd->outoff, len);
+        vd->outoff += len;
     }
+    vdagent_outbuf_compact(vd, false);
 }
 
 static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
@@ -174,7 +185,7 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
     }
 
     if (msgsize64 > VDAGENT_BUFFER_LIMIT ||
-        vd->outbuf->len > outbuf_limit - msgsize64) {
+        vd->outbuf->len - vd->outoff > outbuf_limit - msgsize64) {
         error_report("buffer full, dropping message");
         return;
     }
@@ -984,6 +995,7 @@ static void vdagent_disconnect(VDAgentChardev *vd)
 
     vd->connected = false;
     g_byte_array_set_size(vd->outbuf, 0);
+    vd->outoff = 0;
     vdagent_reset_bufs(vd);
     vdagent_reset_xbuf(vd);
     vd->caps = 0;
@@ -1061,12 +1073,24 @@ static void vdagent_chr_class_init(ObjectClass *oc, const void *data)
                                    set_migration_blocked);
 }
 
+static int pre_save(void *opaque)
+{
+    VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
+
+    /* only the pending bytes of outbuf are migrated */
+    vdagent_outbuf_compact(vd, true);
+
+    return 0;
+}
+
 static int pre_load(void *opaque)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
 
     vdagent_reset_bufs(vd);
     vdagent_reset_xbuf(vd);
+    /* outbuf is replaced by the loaded one */
+    vd->outoff = 0;
     /* set again by the protocol_error subsection, if present */
     qemu_bh_cancel(vd->protocol_error_bh);
     vd->protocol_error = false;
@@ -1218,6 +1242,7 @@ static const VMStateDescription vmstate_vdagent = {
     .name = "vdagent",
     .version_id = 0,
     .minimum_version_id = 0,
+    .pre_save = pre_save,
     .pre_load = pre_load,
     .post_load = post_load,
     .subsections = (const VMStateDescription * const []) {

-- 
2.56.1.663.g77904e546de3


