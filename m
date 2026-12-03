Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00804606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyd/iD8V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMU-0003np-LG; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMM-0003lw-H9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMJ-0006ND-8u
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:38 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so8676389b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256453; x=1796861253; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WXF0sNOzmQ3v20ZAcN1wfZYlptJqhT/DB7ktmZvjWyw=;
 b=cyd/iD8VLFA5qQK4N9Fx7g/FIWZDaV9RsNlkaUlxfHLhUcJNMrESzklrNp+ZbHuNsM
 Sh1WfLaiVZI/q1cM7OJcbAr69vZmY+pgzr2Jc8n7YIQgEVHxyY/K+ExybEtaSB9M45hF
 VSR9CCTNztYzd2tIaVmdE1Wn11t5VPWamr5lIUtExx9SbjYl53bXuW6AYsKV8ME8Y0ph
 zDmJULZ5zsXR9iW2vDruoOwffc6F8Sw4lWtXO/FNJKCNQYoOTXBIxqtLQ+1KZQGRuZBk
 RLt2r8wdPaLQzdncUfi8/7zYq9Y5rYChL39AOAqI0Ubt/gyggVhlw3lpuZcxHEaYd8qh
 fTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256453; x=1796861253;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WXF0sNOzmQ3v20ZAcN1wfZYlptJqhT/DB7ktmZvjWyw=;
 b=HS/RqdIYggOD1kjjLs+5NAXWAn2tuqc4X/fyZpwWekNKEEw2VAvq5ubiQJQxk7rhfI
 4+1incu4+vKOpr51o50TIqrTtq3YpredTDYu3IvZdTu1Jd6xKESQbqujk9ZYeMFlmxoQ
 dYKCztULb6q1V+szqoHVEnJMxxIUftpm1xGy62ZUc3yrS4of14scTm3rjXujnaarjnhg
 dA2SutXSRb9WpDH739toCpFKAHtVNVKLoyQhFTO7F08ohFBboLXQOu8dk+ZHiIbM85JK
 pEj9i6dgR9ugBfB7arUyDMS66La6KNCjgLVmqHRniwoE9uTVK4MB5BCYZ0SlhQv/ZiGj
 yFog==
X-Gm-Message-State: APuU4Z/q052BFy4Ny1WXa3UM3u5ae2Du34IPqCxf7LTfk0fIICXaDFxf
 PiXZR8Z2n5IFTVqOQLVo399CDRR/O3urQMJXWOVMwoqKwry5oFeoheosyNaNVvy/
X-Gm-Gg: AZFdTZc5DeY74dHQCNOT7UT5Kl3B272eumKyMn6/MVFyGzhkQ7km0X4WmmXFrltSZXA
 4XNepj58Fg5W5+jqIFStRV1ZZtNiP8jJscCmB87Waar+E9SyJ+hDJDutkflxwZ2LcVSveoOewub
 SLGC70YHlI2xuA2ZJ7h2fsNHH+vhFvN8yevdZB4Aldd17bVGXZ8jr3XA8WN2wTaXx7DIWhVWBV9
 FkBvIwsWRGmQLnoCjxvEZ2ax/9KwZ9oEkqCfQDK3bjFNBEype/RdEraZ8P/gXkM64lCshbLJcYl
 bY/MRyrELTnriQSkmVXDDo/js547/1OSw6/THs51yLqOmSdk8HcM+LRrarUSO/R7pPZ6Q/WXylB
 r9vzsGSnib76AybrqHdo4dQa1gcwj9gTSt3ehn8jVnWlbmkE3SXtjzQmMz+L0vztVVrhXfyyzp0
 WS9kz7IPtcVBgAJBG/Rnd+N68ie4/ucoliBndBv9vHbnZX/b9TiZyVYdY7+6WxBAD904Bmx6TlY
 tHi2n4gCrfuAXVtB9F9vMtBE3MzzMAsUEg8g0SX0qelBSMF2S3pmYaU81e8trsQFnro/k9Clp87
 c38L4r9ndJx4Bkzwf35O4DP2R4BCkv8JAtdf0viWI70nsfg+Z/pfABu+m08uVuonrUeW9AEHAIG
 8JdyqRjR0RNbqRm3Q88a9xSxb+jGyO1s=
X-Received: by 2002:a05:6a21:3d8d:b0:3fa:e66a:fc66 with SMTP id
 adf61e73a8af0-4014a17cc53mr39742989637.8.1796256452764; 
 Wed, 02 Dec 2026 16:07:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:24 +0000
Subject: [PATCH 13/17] hw/net/sunhme: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-13-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
sunhme_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/sunhme.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/sunhme.c b/hw/net/sunhme.c
index e2cd1b5271..0def561039 100644
--- a/hw/net/sunhme.c
+++ b/hw/net/sunhme.c
@@ -894,9 +894,9 @@ static void sunhme_instance_init(Object *obj)
                                   DEVICE(obj));
 }
 
-static void sunhme_reset(DeviceState *ds)
+static void sunhme_reset_hold(Object *obj, ResetType type)
 {
-    SunHMEState *s = SUNHME(ds);
+    SunHMEState *s = SUNHME(obj);
 
     /* Configure internal transceiver */
     s->mifregs[HME_MIFI_CFG >> 2] |= HME_MIF_CFG_MDI0;
@@ -940,6 +940,7 @@ static const VMStateDescription vmstate_hme = {
 static void sunhme_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = sunhme_realize;
@@ -947,7 +948,7 @@ static void sunhme_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_SUN_HME;
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
     dc->vmsd = &vmstate_hme;
-    device_class_set_legacy_reset(dc, sunhme_reset);
+    rc->phases.hold = sunhme_reset_hold;
     device_class_set_props(dc, sunhme_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
 }

-- 
2.53.0


