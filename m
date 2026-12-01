Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7F3606A33F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6ETajbK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPkE-0003fy-5j; Tue, 01 Dec 2026 10:26:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk6-0003bE-QJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk4-00007X-NZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cc758830601so8577919a12.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138763; x=1796743563; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Q5Np5ATzuUf5gk18YBTZdKe/bBmwUQkf1/9WrViqyQ=;
 b=w6ETajbKODJprw/nD3pgnx+xBqcPLsvyE8SKBcSejCiAR/MDnAc9eugtiQ+CdQlH7F
 0ceJ80Ifa30BtxNB/HHO7fxw6sGJUOn4xfKeQDSLqCNYg9AyqiI7ZyQelX7Cu+KmV25j
 vcJv9L2GiaCj6jKR6BvqKJBAhfgvvJwzNVY9PnAlPVWKp99ASiPfTw78IjqqOvIl9D3o
 ZEjMrv2Sz/5OmrYha00qMWchPdBuGecn2mvqzuUwJj0PnMPpPWpfBJc22/v1dTXcTA9j
 gYJB1a5JiLoec/XGvNZXOhH/+vcBpxSEOwjJeebYlaphzkqLu2iVOBXW+/Etn5onA1De
 6New==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138763; x=1796743563;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Q5Np5ATzuUf5gk18YBTZdKe/bBmwUQkf1/9WrViqyQ=;
 b=SKiZZHk27FjTpQap7DNFOSJcCFna9+nQte5dPJv+xz5fvNpXY3T7AEd7NTvf+Bv29+
 gsOqUaEMlOKDC9LDNW/Ltl94YGzW3TYKp3p+E3gbpMs+rNPtQ/e6OYA4SPB+Ybhoq4K7
 4bqbum/Asg+eGj6dDh2IvL4j+zVX272bAb1OxQUGBVqHlnbSKUro0ZO27b93xSm1wwfD
 AVhnMeoFUux1cmOGzNamBMfpD+7RwT2zTXGrhNR+PLOpPEKHd8ehayTPfPDJykpOPjmt
 yxkmEZDU8YDaQ0x14SwYPbtsXJ7Ednp07NAQFCfJm9NwCjNA6kUNnJsfAz/ln9af0JJw
 TFGA==
X-Gm-Message-State: APuU4Z9DFcXZ1wiR5KTWEuKFJChCyDgljZtv9ZxyF3wu9POip/VhVexF
 rpdcb6cA5rA5u4KRECbE3Xmk2as1LS5ModNz0GgBZRVy7E+BMcsDWwUJc4Q4Sjh0
X-Gm-Gg: AZFdTZeOtewrUGvaUfDZousDE0pQvWZeo5kOVCvlUkn9aq50gg0udHKrRw+iz4uNrF3
 mgnRh5tfBE5qmRwg5ap+ptICTkBjs666bZk++qE+qNY+XZMzqRY4xNqqqz4aUkFVwuqRuS8S+bX
 pLxUWVcBgNLjh9OP5Uw3YECqbRfByH1o4EQVcWpEcscLzvsXkbhCR3s3dH0bEXPMsPhSQLWY1Wn
 6q2bNeeUguuoaeYwTq6D+Sem6CC0cPy51M82XJWt8HZzL35jfqIhKA3QAH2UxvvukQZDTXzo/pG
 cNkHQJUKNgf36VwuHpLlLX8ZYOJdkgyF7PTt1ERf0PSyEL3eb25TrUXUOJuLhAIq4Xzrsg/4aOS
 nPmGqKZkvcDh7FQ8mR46+Fk2H2ud7BM6jpjB5eCHFBN7TSeGJLPnalZh3CW7IBhabvZrwiO8VKr
 yoZYfO9vm2/nk3dJq7osJtyReaFKUfEyxgaVt109MGVUkVNzIxFUGFsk4qeirgCY258Yz13x6he
 VefO1vCUFIqdotCR4BKr0I88N4XrLnm8K/Aqm00vEs7L7ri5lDIKjPQ14fPwP9WAwGEh5BY6wub
 sP4ZAF5Pr6+HomOXyTvvHSUkhy7sZKZ3Xw3R5PfC8JXnK4ll35YtVW5caFsz/Do5mToyrUGTHQW
 JMMatSsxGyxNgjc3JNn38+6PaAqMLEoK1WQD+8Ir5Zvh96TomL1s2
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id
 adf61e73a8af0-4014d25bf36mr47036301637.28.1796138763213; 
 Tue, 01 Dec 2026 07:26:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:25:58 +0000
Subject: [PATCH 2/2] hw/adc/zynq-xadc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-adc-resettable-v1-2-e15a10928486@gmail.com>
References: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
In-Reply-To: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
zynq_xadc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/adc/zynq-xadc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/adc/zynq-xadc.c b/hw/adc/zynq-xadc.c
index 1934ef0..ad747fa 100644
--- a/hw/adc/zynq-xadc.c
+++ b/hw/adc/zynq-xadc.c
@@ -89,9 +89,9 @@ static void zynq_xadc_update_ints(ZynqXADCState *s)
     qemu_set_irq(s->irq, !!(s->regs[INT_STS] & ~s->regs[INT_MASK]));
 }
 
-static void zynq_xadc_reset(DeviceState *d)
+static void zynq_xadc_reset_hold(Object *obj, ResetType type)
 {
-    ZynqXADCState *s = ZYNQ_XADC(d);
+    ZynqXADCState *s = ZYNQ_XADC(obj);
 
     s->regs[CFG] = 0x14 << CFG_IGAP_SHIFT |
                    CFG_TCKRATE_DIV(4) << CFG_TCKRATE_SHIFT | CFG_REDGE;
@@ -284,9 +284,10 @@ static const VMStateDescription vmstate_zynq_xadc = {
 static void zynq_xadc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_zynq_xadc;
-    device_class_set_legacy_reset(dc, zynq_xadc_reset);
+    rc->phases.hold = zynq_xadc_reset_hold;
 }
 
 static const TypeInfo zynq_xadc_info = {

-- 
2.53.0


