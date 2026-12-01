Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E173B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cb4n8V9x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJg-0007WR-Pq; Tue, 01 Dec 2026 13:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIx-0006jM-8A
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:18 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIt-0008NG-26
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:14 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so6327490b3a.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148608; x=1796753408; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6IGL9Llrb90vwqcqw36tBOYzMqAeQS0epyevktB1gas=;
 b=cb4n8V9x+rO3H8RTc4WzyZci/PbgCiuHitlrdhqxZE/4yk0+LrtCQJM2o5s05uN+0x
 4wqmwYxAeJHgVkRufe/vdh/zLyEnzPlyCS+j7xIL8GuFH+GhRCYBvR+10UZuL8YRXf51
 35yPD9kFG8Tezr0a68lBAzk8NmrHLU1T/gV/oMNHSP12aAjWCF1BiDWbiIilswQECfyl
 LH7z6MTCZItiZlC2KVWLEbbNX8zbmHYox6ZMH6b0gpI+D8JmomDdfVTWZ6vY/Pj2ENvi
 zHeNAjjtEdGzNZ5HhiZX/gFXpVizLBaDdPq3oaWroZRKUMcwjdOhgoHZbqBja0+tyaJ2
 lrpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148608; x=1796753408;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6IGL9Llrb90vwqcqw36tBOYzMqAeQS0epyevktB1gas=;
 b=oLl7uCwukjEU9v7/hHZHzAuROnCogTAq0qaOOg+YKKEEGaq5rdahQ2z7OzuNXRkBGx
 tSQOnPxWmdWESMSS9YZP1k15TGB2SHnL4RehHGTSYsMCloYdrZn6o/629BKXpFHKtm+f
 dcgQSZJrt+TX0G704r9tMV7JwUGh0bFLOt1tO3thVe+dTmet4uLQOOKnGpUBkHUCp71r
 +5o6E7n0yTCqP5S243+0PYSwma5p69CmQhOmoikriwapfXZGJu2ZpZ7oywxmp+tmKo6m
 OJOxGPrRJfN4dE0y4zEDRpsbam2a1EXR20iU/5UDKYUTq1fYwqpTc4C8Jiohh8xvC6b0
 PTRw==
X-Gm-Message-State: APuU4Z+mdIEa5rs1uqjLmlEfOXwM9seB1OTkUMPGw/AALCSMSDH7t12F
 8/4bsmkktvQpWW1lnSRRVf4byOrb8cDt+i6iE1Y6dwj8ojwV3HRrVrKs
X-Gm-Gg: AZFdTZeQ6wrBYOoal+Uz7mPep6UFKIwIfhFVKgpakr0jtL96HsX9Cf3hVfsBBkGJifL
 FafnX2IBZyYdWnwXJ3Wl2VXebtV7VQ3NdF2idLbaLvrFYT3mmwW39tprZxxpLhYuDcA9895rvS0
 6TUvH4fmHx89et1XqrNRLNOCrkjtbhIaa9SsQtzAvok3tKgIzz/GR2T45ILz3Eeeokza03864DV
 mPvfa3w84qfrVlHHQlqUTFEdjVws+JdLyXnQ9OR+CFNFPlBDSdX1GXfcGLQy8RT6wDKsltcBSyj
 bg3tMaIm62tYR0H0jJ3ynXqBWmnF7qb/qA2ysRK3NtGBPCrwZDCYUcjYqiWoUsMCVNClw9Xx+L0
 dba6YkVKw9XfsrbCpeegtRq7rcfIsJ4wdSoC6Oii2tDn9B88adv5CFV/EWfzddtDD0i6R5joN2C
 9/rLiJWvdRFbj44hx5M+8sSU5Z6rVHpmNs+oxNuDgf+L9WoDzhyGdlSNJin+3zG2aFRs80nXOxA
 Bis/EZe4GwQga5gj51ous42ao8DTzciYeEhWn60Rz1CyBoZjqA2JYZ95Jiwrn/krkZ6ddZgkCy5
 pZMG9TdRwYyOrN4Evcv7evZf+CSYn1d8P6saAGMlcdXrkqqaZ2/FA2j7hcZJNxbCRlQWQCk33kw
 F9hxDmr1yG7c7BcWDIZJMwxNqnEe+m+YeLmFsFhXv+opgIGDCNfr4
X-Received: by 2002:a05:6a20:db97:b0:3dd:a006:ed90 with SMTP id
 adf61e73a8af0-4014bc4e776mr42054052637.38.1796148608313; 
 Tue, 01 Dec 2026 10:10:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:05 +0000
Subject: [PATCH 03/10] hw/dma/xlnx-zdma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-3-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
zdma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx-zdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx-zdma.c b/hw/dma/xlnx-zdma.c
index 306c56c..ef46c76 100644
--- a/hw/dma/xlnx-zdma.c
+++ b/hw/dma/xlnx-zdma.c
@@ -701,9 +701,9 @@ static RegisterAccessInfo zdma_regs_info[] = {
     }
 };
 
-static void zdma_reset(DeviceState *dev)
+static void zdma_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZDMA *s = XLNX_ZDMA(dev);
+    XlnxZDMA *s = XLNX_ZDMA(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -819,8 +819,9 @@ static const Property zdma_props[] = {
 static void zdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, zdma_reset);
+    rc->phases.hold = zdma_reset_hold;
     dc->realize = zdma_realize;
     device_class_set_props(dc, zdma_props);
     dc->vmsd = &vmstate_zdma;

-- 
2.53.0


