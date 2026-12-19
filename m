Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C368606A332
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dBCEgoSI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKf-0001Bx-Ed; Sat, 19 Dec 2026 08:18:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKW-00019Z-KP
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKV-0001xo-2n
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686310;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PvJX7DZXBneeqpyOm3jWKu/SBC4WA7aFmuEMf6cHCe8=;
 b=dBCEgoSIZwyGUDfGDVjJipBSQauLr3ZWcEfI7Qjf2ZdnZmJX9ImMliWpC8S8eq1mQ6kgk+
 f3RoqFYjxqMFBAyXdogpQk6fnzW6AVLlxdxi/py57MZyg1tMoaE7xdNMZlQFVnBFmPlamt
 TfMux7QS9M0t0KFm4lrbf4M8MhAJK1g=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-529-RjW2Iq0gMW-N2s5l4YMf0A-1; Sat,
 19 Dec 2026 13:18:28 +0000
X-MC-Unique: RjW2Iq0gMW-N2s5l4YMf0A-1
X-Mimecast-MFC-AGG-ID: RjW2Iq0gMW-N2s5l4YMf0A_1797686307
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7E2E11800358
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C1278300144B; Sat, 19 Dec 2026 13:18:26 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:48 +0400
Subject: [PATCH 13/23] ui/vdagent: check clipboard message size before
 allocating
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-13-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2438;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=dUKdFzA28tNH+vItm//18HvFk1Dmmc6efouM0+VMX7Q=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP378ZMt5VaLzcibSMPAnlkSNPV2LcwQNrp0
 2wHve4hZSSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5QrbEACMK9IvLAzYEXnWdptw8uDzI2iIWI2DY7ZDCxZ4T8+kslxsjWOaWamELp+l0Hpm/vLnsnt
 k0h4BmVumZ67IVAm9PYhrrcOnIoILHMgyRYe7XLvsprAWqI/qt2IKCBkCwsVLb6nbozebYBqF4L
 xio9P2C+f9cVa1zGSDC8qxiPz/rQMTS2MgT36swJyxdr0TyZhtdeAD2rxw/WIxndEjP9C1ttO2u
 jFGhEqP7h1kOxqGGPFV57a1aLpO5Xff/4sTnTn7RYyGxZ8dgoxNhj3Tn+vvMUDmO/K3tKtIGjPQ
 vuANEuPEAf8EnwQqEMG7e58lD6X2geoVBQ0BricpUbN9z8y2+/0+Jbb7EgPQqSkMTHoSnlEsOaI
 lXsW9w7q6lskjhl9YRRzgdPsxZiwq+iUy4+d9hmXtYPnqQ2QomXx9dsOFygQvv7VrKYo3QPZSYE
 cnRxw4/iGM1FiCk93GqwajnftVdUcu5t/znK5XCJwGxBdfJZ1T2m6ZKqmTcfU1QxP2a8/oTJcTk
 i+P1p0B209bBxTozHlAgvsXt4rwIHc1Kipd6gl+7+rUElUsa7BX2ZtPPVPnqnWYUmKdZhEwB5lM
 0z17REM9pL1029zpldVT7mU1z2u2lVSfruVZWcCztUpMTGp2HXWi05qYVpOrmKzNefqvncy55cr
 WCQOnEGDyqDmdJg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_send_clipboard_data() allocates the message with the full
clipboard payload before vdagent_send_msg() applies
VDAGENT_BUFFER_LIMIT. A large host clipboard therefore makes QEMU
allocate a buffer that is then dropped, leaving the guest request
without a reply.

Check the message size before the allocation and send an empty
clipboard reply when it exceeds the limit. Compute the size in 64 bits
so the payload length cannot overflow the calculation.

Fixes: f0349f4d8947 ("ui/vdagent: add clipboard support")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 55df8fb4ea08..42a8ea477c34 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -394,12 +394,23 @@ static void vdagent_send_clipboard_data(VDAgentChardev *vd,
                                         QemuClipboardInfo *info,
                                         QemuClipboardType type)
 {
-    g_autofree VDAgentMessage *msg = g_malloc0(sizeof(VDAgentMessage) +
-                                               sizeof(uint32_t) * 2 +
-                                               info->types[type].size);
+    uint32_t size = info->types[type].size;
+    uint64_t msgsize = sizeof(VDAgentMessage) + sizeof(uint32_t) * 2 +
+        (uint64_t)size;
+    g_autofree VDAgentMessage *msg = NULL;
+    uint8_t *s;
+    uint32_t *data;
 
-    uint8_t *s = msg->data;
-    uint32_t *data = (uint32_t *)msg->data;
+    if (msgsize > VDAGENT_BUFFER_LIMIT) {
+        error_report("clipboard data too large, sending empty clipboard");
+        trace_vdagent_send_empty_clipboard();
+        size = 0;
+        msgsize = sizeof(VDAgentMessage) + sizeof(uint32_t) * 2;
+    }
+
+    msg = g_malloc0(msgsize);
+    s = msg->data;
+    data = (uint32_t *)msg->data;
 
     if (have_selection(vd)) {
         *s = info->selection;
@@ -413,8 +424,8 @@ static void vdagent_send_clipboard_data(VDAgentChardev *vd,
     data++;
     msg->size += sizeof(uint32_t);
 
-    memcpy(data, info->types[type].data, info->types[type].size);
-    msg->size += info->types[type].size;
+    memcpy(data, info->types[type].data, size);
+    msg->size += size;
 
     msg->type = VD_AGENT_CLIPBOARD;
     vdagent_send_msg(vd, msg);

-- 
2.56.1.663.g77904e546de3


