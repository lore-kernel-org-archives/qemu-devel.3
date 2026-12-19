Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A727A606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VXn7Cjdn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKf-0001Bw-9X; Sat, 19 Dec 2026 08:18:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKW-00019Y-Em
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKV-0001iv-28
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686307;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WmvHaE+639UJ/w+ejjs5UrThyKx3EGGzju0ukzqT6+8=;
 b=VXn7Cjdn6zoSfP0J7ueZT/74v083os8JiP8iaTZHtLoYuXLYWZrOiuIbH990INmN8thSJf
 w+YOiG8grbvHImk20GhOYCunEEZxZPxGlj/JGo2axUGOXhtjzEuKF0MpUN1cmjJsOyXRDq
 HxP0jiE5ir44gha8kSajFS/O8itVUiM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-696-RJ_55778Nm-QdIsv5OOAsg-1; Sat,
 19 Dec 2026 13:18:25 +0000
X-MC-Unique: RJ_55778Nm-QdIsv5OOAsg-1
X-Mimecast-MFC-AGG-ID: RJ_55778Nm-QdIsv5OOAsg_1797686304
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8F5951956094
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:24 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BF62141F; Sat, 19 Dec 2026 13:18:23 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:47 +0400
Subject: [PATCH 12/23] ui/vdagent: avoid overflow in the send buffer limit
 check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-12-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1768;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=kCO88/cGpGy1XFeSoTRSAmI9JOfRKhEyVoLphruZylc=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3WDwjqgzapGuO2R8FIqatfqLVSVKFLS186
 drANb75CiCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5cRVEACAlD8od5oHF2ntaLcpnPTQ+q2GcBZtSXw9k57dW3xtd1gAOuESnx2q4dsMo2wmBKZSNO/
 gtQQKPtIO1EwMnyLOyG/lGjX+Th7poXvdZrLH7rHUIQ79RogNM9YRS5pnKyFmy0vX8XdIwzByyl
 xOpHiQ4lGD7+GZ33Q5yKbsh0cu4PukhJ5pz33RPHLxTQCKU8Jh1rMPU4qUOt2sLefzBnoErj6O1
 L/Pluz2yiF74vOL89Nf/KVT3kxT41CPaH2MTHyHrcCB7epbS1wAR1p2ubpEsCQGVXrymzcFIJHH
 5Qp163wpU1x4tJhqrmCmN0NysA8Y1QTFYEzjpDhwk8jG1mOQR7UhplpDXyUAY29PmidMa+91+ir
 6re0EEV70IqQxZnNZ1W3aRJ/wpoJGHjfDHkNNEHZY26adz/1PB9ZHy+abjEeX8KtLuJzxJRRmd+
 zAjWAxbDUaZnsiVKfCKHfwJdSqyLgK+LO8A5Qrgcxkf8iCMTjqAPu0zItuZH4jh1K/uphy6XX4O
 KhRaW26JyoQlxwXFZjaDw0Cd8j5SsL6/yykydBYJlpODtOkM1aft9fKduCHEiTxufmGqFIAZnik
 agKQBAgu+5XBv0H3FBMJguPI/R30VGElX6V1Z7smhmS0I7AuWz44RwEa0JSTxjvVYW8WOcRQNKK
 OmlrUexJRS9qxeQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_send_msg() computes sizeof(VDAgentMessage) + msg->size into a
uint32_t and later checks vd->outbuf->len + msgsize against
VDAGENT_BUFFER_LIMIT. Both additions can wrap for a large msg->size, so
the limit check can pass and the message can grow the output buffer far
beyond 1 MiB.

Compute the size in 64 bits, check it against the limit, and use a
subtraction so the accumulated length cannot overflow either. msgsize
is still narrowed to uint32_t after the bound check.

Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 82acf27b91c0..55df8fb4ea08 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -157,7 +157,8 @@ static void vdagent_send_buf(VDAgentChardev *vd)
 static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 {
     uint8_t *msgbuf = (void *)msg;
-    uint32_t msgsize = sizeof(VDAgentMessage) + msg->size;
+    uint64_t msgsize64 = sizeof(VDAgentMessage) + (uint64_t)msg->size;
+    uint32_t msgsize;
     uint32_t msgoff = 0;
     VDIChunkHeader chunk;
 
@@ -165,10 +166,12 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 
     msg->protocol = VD_AGENT_PROTOCOL;
 
-    if (vd->outbuf->len + msgsize > VDAGENT_BUFFER_LIMIT) {
+    if (msgsize64 > VDAGENT_BUFFER_LIMIT ||
+        vd->outbuf->len > VDAGENT_BUFFER_LIMIT - msgsize64) {
         error_report("buffer full, dropping message");
         return;
     }
+    msgsize = msgsize64;
 
     while (msgoff < msgsize) {
         chunk.port = VDP_CLIENT_PORT;

-- 
2.56.1.663.g77904e546de3


