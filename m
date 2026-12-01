Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C836606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaDqqmOd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJ7-0006m8-Qb; Tue, 01 Dec 2026 13:10:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIs-0006Xr-5P
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:10 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIp-0008EG-RC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:09 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so6036068b3a.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148606; x=1796753406; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18MAhT0Faf3gTxgSDdBryy+KOKbIvZk5ibUsvBg8h2Y=;
 b=DaDqqmOdVEnzD6mpfqxUpDjxc9Yo3i9ikN2HnU8qGxiPMuvrOzr0DdAPqRld3Yrw/X
 UZJf9CA0B6qH1yN/Smi0onTI4EbgqI3UuusKzWBx4RHaLU0Cmfu3vKy/UGTEL1OjoRiH
 G8i/SPHGwP3TAq5KS07ZLcBG5waPHjT9bv8CtK8FEb22o5+RrrpyM65nkwqdwKUSDB2c
 uQ2gh+FuEST2qh83O1/Wdef+4gpSqGqg5dq3aF7B2VFn8OPOVPas619y4khEiKIv2tVT
 mgVca2EMfIU3eQxgVYLBP6lp84tNwW9CG3i7O7hbspBNeVhd66ke1aQIS5Z6zN6V5tu+
 GxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148606; x=1796753406;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=18MAhT0Faf3gTxgSDdBryy+KOKbIvZk5ibUsvBg8h2Y=;
 b=v9rajMmzah0LQnwfCdQGAFFm50oOtvDydMu62lMqWD/nzx4CsNPc7LuUx5+s+TaiUD
 cz9AAdA2Rfp/5KWYb9lVjijqNAr5441j8lx/eGzol0mO42N2FCM+OZ8EjkXwptRcSbsM
 1AylW5bvesjHEABNhxU6INvOp6jyGlmPeRBwYKXXh5ly5NZlaKiK9pGXXl/Wwi1PdjHg
 AXDtKZHvylv7rAs9LjN7DqSJtFUKNsxo75ldozGQqHB5yjRjO1WTltmFUiFIr9WorHA8
 6ELBTOJkCtDeLnc6lN6IIVa6i5opF72UO03SoIUhPS7ZR+fO2ihh3mQmiaTaadHmQ7JX
 ykeQ==
X-Gm-Message-State: APuU4Z8jRqPyloTfdaX69zgYN14zGR4Py0L9oJgs7DymZAdYNqTxpm2q
 VI6BSY7hZmccQTKe9GrI28IhPg850yjVlVo6TEUL+OZ4F45oWFqWhWdl
X-Gm-Gg: AZFdTZd33lQKrRmeSNfSnSnzbd48z0gqudm2v+XHwVnmpRyDe/9Jqhx54LimxeugGlL
 sbFtzqsxFXcyU4dKtvTiSdPhT8xvtAQebd36tUw2x2Z/bcLZg90i1iznI9AncIkaatHmMEF2bNV
 JUrG0X+YT/kgBtKA4l3kXamvKcf+uNCcCURhwb9/sllu3oVvMOCJ2S9HXZ13m5IWBSoQiiOfVul
 R1jiCRG6l4Fc0QBj5C0QHgspWq5ebm8CY1RkMat7SAI4Le7hk51uguixlk5+TFJ4t9jUv5UHgK8
 6/S6xEXItbQ7fN6GSweKmIvFcosUf6UaW8LPQ7ziPdKwt0aUzwJTwnFj6Ghz5UApmfTgUYygKAX
 jeVmuDolkkegwAPGlRzOwBUjUt/Jjy/pGgwVkExLFqrtqNflvSKOUToOQWnM+ZWd0iyxQuL6tJE
 zATtWgT0bMOHlA4aOPzYO8pMNjbbVVkHuh3yLTUTCRbRBINEehQGh4fJAHewoJGz4SuS9sLRJMV
 8uPAIHNQV3b2o8M4BCFfPzipYlkayyRFKoUIgMkLxpifwvk95CvoaheAl0YMWNTJi4xTxCzQueU
 vT6N63JdAj6bJWSoTIVWL2vk2C2sjWdC1OUNu0ox1HFP6aO3DxGl1V8+PxuoCvsTRT5UV/LBpDt
 05Yd4YbPZssIqOWHa0rMOnPe/6g3EGQ+UmRKo7v/dJZXWi3gF+gOA
X-Received: by 2002:a05:6a21:6e82:b0:3f9:c2af:37d9 with SMTP id
 adf61e73a8af0-4014e06373dmr40369170637.56.1796148606382; 
 Tue, 01 Dec 2026 10:10:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:03 +0000
Subject: [PATCH 01/10] hw/dma/sparc32_dma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-1-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
sparc32_dma_device_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/sparc32_dma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/sparc32_dma.c b/hw/dma/sparc32_dma.c
index a5dc35e..f60dce2 100644
--- a/hw/dma/sparc32_dma.c
+++ b/hw/dma/sparc32_dma.c
@@ -237,9 +237,9 @@ static const MemoryRegionOps dma_mem_ops = {
     },
 };
 
-static void sparc32_dma_device_reset(DeviceState *d)
+static void sparc32_dma_device_reset_hold(Object *obj, ResetType type)
 {
-    DMADeviceState *s = SPARC32_DMA_DEVICE(d);
+    DMADeviceState *s = SPARC32_DMA_DEVICE(obj);
 
     memset(s->dmaregs, 0, DMA_SIZE);
     s->dmaregs[0] = DMA_VER;
@@ -277,8 +277,9 @@ static void sparc32_dma_device_init(Object *obj)
 static void sparc32_dma_device_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, sparc32_dma_device_reset);
+    rc->phases.hold = sparc32_dma_device_reset_hold;
     dc->vmsd = &vmstate_sparc32_dma_device;
 }
 

-- 
2.53.0


