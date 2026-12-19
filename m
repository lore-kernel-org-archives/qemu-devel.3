Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEE1606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iVkCBfuS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKC-00015v-Lh; Sat, 19 Dec 2026 08:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK1-00014q-Dq
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuJz-0008J4-7I
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686276;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Iy/LTBYHJkIVWY6etR/ZeCFSEKOJHYzvO30vJWbj63M=;
 b=iVkCBfuS9xEuzvr7KxKZbu0fjQ3T3JPqgKDdpagSiQngcqOw4WhFsZGMS0TdLZ+hxg4BRv
 KU6/8GE7P1e6uU4gdWXf4BfKuIRE/6qfNGAHpLC1qBGTWbc9lUxuVn4JtAFQJYm/GMLTSN
 DDUdJWdZMg8WZ7adJP9T0Oig7to3gIk=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-266-S1_oE6TnMhibfy7_nU9vJQ-1; Sat,
 19 Dec 2026 13:17:54 +0000
X-MC-Unique: S1_oE6TnMhibfy7_nU9vJQ-1
X-Mimecast-MFC-AGG-ID: S1_oE6TnMhibfy7_nU9vJQ_1797686274
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E0974195608B
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:17:53 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EC1F11956088; Sat, 19 Dec 2026 13:17:52 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:37 +0400
Subject: [PATCH 02/23] ui/vdagent: fix chunk buffer size after migration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-2-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2293;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=C6RD0TLpDhChTSCseFH+vBiNUkdb1hoXX2FlBxRxUw0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP27TpXkEgBeK2itAadBghhkNKPBd/VR0qiH
 JGDJPIuXm+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5abKD/4ukPMnBbVkanJ5fWxdN4tiz2FvnHqnCSYU3OMkMerUAMhbjRr1e5enwK4/fRZn2RMOjAi
 g7MSgJkZUVfe9ZxmZ3yfOdgjR0KzMZ7Zx9HoFeHdh4QOvkHotM3QH3GFB/eO2wUS1DDENHn0kOn
 aQ5wFajYYlF9645M89q2UcTxrjzs62fz0t5i1hv8kb/YEXfNtx7fINwjcyTSeualmMzka7Sxi6S
 EFTA4zZQIwl6Y5tcZ01SPN1DcpEgHlTwjQtEome/jmmsI/e0W/oxEih1txqPOXLE4OsrbREdMwD
 ZZK7skpEoedadhNU3ISPsGP2kSmcmShmBd4W2805yztRTQ9unFpbV53pMFBMcGC7AtdosdmVEwG
 l4ZsmK9BDMk3R4p1HNfj618wEwmN7/wh35mS+7JXA2x3QaOOyjyFTMWm8U97VMfiPXwf7zh6ODS
 J2C96w3h0RsMIWnWEgF54q070G2+U5DGebw/y/NfEjiACZSskUcaDlmCpMy7aXGiYnav4iYg4mj
 g0qBVjVgCIdJymEiOqHL/3Svp5gPjrXT3fcxYSYpfijSKlj4OuKzs84zRHMiUklqp1PPf6ZzzM1
 weFJBwvHcdnFVgoCPWK9ZXimbItYspAnNIEqp8AO+BH5yq36v9qWkmOjTM8rSgQjgTLDCADgQ4J
 kP5yDxNfQhyv9IQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmstate_vdagent migrates msgbuf with VMSTATE_VBUFFER_ALLOC_UINT32(...,
msgsize), so on load the buffer is only as large as the bytes received
so far. vdagent_chr_write() however appends the rest of the chunk up to
chunk.size, overflowing the allocation. When migration happens right
after the chunk header, msgsize is 0, no buffer is allocated and the
whole chunk is silently discarded.

Validate the migrated chunk state in post_load() and resize msgbuf to
chunk.size, keeping the bytes already received. Invalid state, such as
a chunk above VDAGENT_BUFFER_LIMIT, is dropped. The migration stream
format is unchanged.

Fixes: CVE-2026-152805
Fixes: 5d56bff11e3d ("ui/vdagent: add migration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5187
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 38361df2061e..dd29973d9701 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -947,6 +947,26 @@ static int post_load(void *opaque, int version_id)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
 
+    /*
+     * A chunk header may be migrated before its payload is complete.
+     * msgbuf is then only sized for the bytes received so far, while
+     * vdagent_chr_write() appends to it up to chunk.size. Validate the
+     * migrated state and resize the buffer; g_realloc() keeps the bytes
+     * already received.
+     */
+    if (vd->chunksize > sizeof(vd->chunk) ||
+        (vd->chunksize < sizeof(vd->chunk) && vd->msgsize) ||
+        (vd->chunksize == sizeof(vd->chunk) &&
+         (vd->chunk.size > VDAGENT_BUFFER_LIMIT ||
+          vd->msgsize > vd->chunk.size))) {
+        error_report("%s: invalid chunk state: chunksize=%u size=%u "
+                     "msgsize=%u", __func__, vd->chunksize,
+                     vd->chunk.size, vd->msgsize);
+        vdagent_reset_bufs(vd);
+    } else if (vd->chunksize == sizeof(vd->chunk)) {
+        vd->msgbuf = g_realloc(vd->msgbuf, vd->chunk.size);
+    }
+
     if (have_mouse(vd) && vd->mouse_hs) {
         qemu_input_handler_activate(vd->mouse_hs);
     }

-- 
2.56.1.663.g77904e546de3


