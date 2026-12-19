Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAAD606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CqNpmbLz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKu-0001Ls-Gw; Sat, 19 Dec 2026 08:18:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKs-0001L1-LV
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKr-0003an-3a
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686332;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pgBa3jZLurd0slCT5iSUkmQ/QFyJfgTj0vCIaEv6mmw=;
 b=CqNpmbLzDg31vkLTFvjuaobF30QhTrsxOPz4XVjgF0hoYRLT4YQCJVZVSEaE4WR+cT8+4b
 w0qeUiM68eAGYayx4uwyQ5/04MgaWO/0eiH788GjCOc+gqxMgcIjF/P50M0WbBDHsXXubA
 gdwbttkAVSzC7Koyvi4u0D3EcGJPRI0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-344-wzOwpg7ROKiE9FZMzTbnWg-1; Sat,
 19 Dec 2026 13:18:49 +0000
X-MC-Unique: wzOwpg7ROKiE9FZMzTbnWg-1
X-Mimecast-MFC-AGG-ID: wzOwpg7ROKiE9FZMzTbnWg_1797686329
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0F8581956089
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:49 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3D29E180034C; Sat, 19 Dec 2026 13:18:47 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:55 +0400
Subject: [PATCH 20/23] ui/vdagent: leave room for a pending clipboard
 message in outbuf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-20-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1742;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=IeSrOtY/XllbVTLj/ydWRixIplgYcXsLbwiYdsjt4gM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3UisFo1FVX1XAlI/eDnrT8XgOunYTLl8d8
 ZLKPx07i2eJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5fO2D/9FjDpXN/ikbZMqEdj/Xv1dt5lP1E6CNrtAm2kAPdI6UnQNIyNVjrEr8PCcuVX1zEmK0+i
 Npwtak01gTV0A1IoqWOI0jHuuj1GsXQB69EkOPyTEZgUmraxrkCldnDAQZEG/n3uyvhLJCIuzGV
 R5E6CFOHTiA6uve7VG3wvfp6N+2v27N6cSxIbO9HBpl5jrZ/JVTQU+xs9UGawKulv261In4hMgW
 hYSjQEB4a0SKNsk+1pkrLxa0Pu176cOENhKryqXeTLbhi5+ku4qPRfzc9KdCAdAHtjSXK1ZsQww
 LLmxoBQ08aDgaptR3zTsF6/jErmbOPgYykFCLsUFTpHY9D/JNALGwfup5jJFQt2anYKEWxVdJLk
 lhWKgW7fhhRht1uuP8S/lFUYXRO6+DiyBzAmdHXntDkSB8IfpiKPz+AnoVAL6rLZkfVbEMPtGNz
 9vQtSrhBMh8oWJ10LWLtWjwRP8BQiMR8gneZvLE7u/qzBuOYtMKt/o/ow4wlUc8/G/xtX3kHzJJ
 r2qs12rO7zhR1fVOC0dRYLzbWB+Qewr8D7TkRU7kLxfRPHmRfYqDaerO/Nr6d4IuEI/F1/8OiPZ
 bJafAKSQTMqLRvzGvegwyTNYvvgUjayyH8q9jnp4X2KGcg5VYJNnCjJ/pw2XS7f22rB0YwX+LgI
 hm3ponbHjiGXiIg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

All outgoing messages share a 1 MiB outbuf. A clipboard message can take
most of it, and any message that does not fit is dropped, including mouse
events, until the guest has consumed the data.

Reserve room for one clipboard message on top of the other messages when
the clipboard is enabled.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index d93c1984fd99..0733d8db2ac4 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -25,6 +25,8 @@
 #define VDAGENT_BUFFER_LIMIT (1 * MiB)
 #define VDAGENT_MOUSE_DEFAULT true
 #define VDAGENT_CLIPBOARD_DEFAULT false
+/* one pending clipboard message, on top of the other messages */
+#define VDAGENT_CLIPBOARD_LIMIT (1 * MiB)
 
 struct VDAgentChardev {
     Chardev parent;
@@ -158,6 +160,7 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 {
     uint8_t *msgbuf = (void *)msg;
     uint64_t msgsize64 = sizeof(VDAgentMessage) + (uint64_t)msg->size;
+    uint64_t outbuf_limit = VDAGENT_BUFFER_LIMIT;
     uint32_t msgsize;
     uint32_t msgoff = 0;
     VDIChunkHeader chunk;
@@ -166,8 +169,12 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 
     msg->protocol = VD_AGENT_PROTOCOL;
 
+    if (vd->clipboard) {
+        outbuf_limit += VDAGENT_CLIPBOARD_LIMIT;
+    }
+
     if (msgsize64 > VDAGENT_BUFFER_LIMIT ||
-        vd->outbuf->len > VDAGENT_BUFFER_LIMIT - msgsize64) {
+        vd->outbuf->len > outbuf_limit - msgsize64) {
         error_report("buffer full, dropping message");
         return;
     }

-- 
2.56.1.663.g77904e546de3


