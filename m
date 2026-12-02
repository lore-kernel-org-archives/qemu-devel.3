Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A60606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSn3/bMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgW7-0003YE-Js; Wed, 02 Dec 2026 04:20:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0002Jd-CL
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:23 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVa-0008Fq-IA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:20 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so1208358a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203205; x=1796808005; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gxOJl0E15vHt5jpRIsTqed2XoraO4pMbicI7gp9PiZA=;
 b=LSn3/bMVxrRF/kw4Dh2ZPWfSnJ/B7pZcyUmz970UxIvmJFx2PIrnW1tC1lWvBiCsS3
 yvX2Wesjxpmkc6/Ud387b6jYH7g/vc/yz7PnPoSs31gSbd/WJPFnsJhi2a4kniUgiqgJ
 L3QHEtPie2gGMwBx5b73WxQDHOqMbWWcQSnDkrotAjYm4h6E0LTt7WfiXzkeEiXjCahJ
 dsSvdbqFSqzlspWMc8mf8m6mfyti3oSze3reBu7QDhBS400wOYohi09z3FvTTLYErg4L
 l6P242hXxMsx6Aeu2A9YkzwY/MdjUyMm+PVvOZulRXTwSAnCS6OkEz4pFBydLMMXNI7s
 tcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203205; x=1796808005;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gxOJl0E15vHt5jpRIsTqed2XoraO4pMbicI7gp9PiZA=;
 b=zJW5sja+rnJR5+lhg4OZFOYKgjEYhOpb5Z5pPp7nweI5fzHzJ++I+A0YP1OjmKWDcP
 ILMnL//HvDlDLgL79xTLP+8jDlr7OxL0S4KSK2cYGKwB2/9huoLhqI/nohBVZgOgb9DC
 KTMng1nljy+xd3mnswAg48KVLjvgqutbEK31IJ1XdeTuGtnnRWNScVJdHaexIyNJYFvM
 3B4mFGxN22WBESgLy70fWcoH1zok5nyYYoACw0N3rLhGOoLMLNkjKYTU4kfT1ikhFzxm
 T3y+3nJUB+5NnZg285g8k7VYJM8PvErJdaivvAXEupg3LnjAKdklWMPBkma2+A0E+Rca
 XprA==
X-Gm-Message-State: APuU4Z+OWQ/ezvah6fA8puxzgwFAXOf3F9oIwTUrRI1gxMTaJuTb4H2M
 pTip3FS8auIprYYXaA5PDzxmfM/MPhVA082ZeeYvqv58Ke7raVHCx4Kq
X-Gm-Gg: AZFdTZdL1NXuY+T7nZVrigQ6KQjfI22xtouvGh7uBOv4M0bWiwLd2mxjYRRm1HkfanA
 OKm0hKcBs7uQdv8U1f1NQa+xdVNTaa8Wj4BcC8X0KAPg1GMTyKIRhYxi8V6NGwujO8ccKiyyJLj
 OX4DxhbI9vdfAYYrTvQgyKspV3EIe92r8SpulCCy2xU7cVo0RtqOUSpqMZ2RFuroTNjVOMpUkUT
 MNS5ZKoxH9kTggXqGeeIotN+QkW9zqr5Q8UZJGF5h0wlvKQGmYR6wL7p+JwSQOHoyS60NBZVQvB
 YLbZFaHPdGGZMK99JNiXGwZFtKPjGY1zJ4GLdB3cf9IVv2hl6kB//7Xo9elpdeJvaR2C0UGlcko
 fNA9HR3Ab7O6fELHJdopV7KLJn0rMcOxboCq4QtZvF5JiG7jUdQs++D3E1qIyokX4KPVmi4+Omd
 bErh0bN6BDV/Ebdtg5lvJK2xxM7xNGDdWwElozJeZUHZiCBH55BmPI8CYecDCgpwcRNVDKb1OVg
 DSNyqTeP7bWFVltrQ8jJBMynR+iGyVRjmZpxVks96oxvvYHs8lxAKvVf0VvhcRrJFmFzsNZBNqL
 UJ0Dl/ZD9RdROFs/TSbFpJnNUnXOQLIsjck0V/r4X4f276Fsxh+lOvCFmt4O1zs3l+9tF+BaDoi
 V9qbp8TG/qkl9eBqQ4ZCB22DTQDB6e0DJ8ml0lu6qnBn7nRQmfkm7
X-Received: by 2002:a17:90b:3b8f:b0:3ac:b3c7:de04 with SMTP id
 98e67ed59e1d1-3b41c95f0e1mr27482475a91.34.1796203204989; 
 Wed, 02 Dec 2026 01:20:04 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:59 +0000
Subject: [PATCH 08/11] hw/ssi/stm32f2xx_spi: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-8-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
stm32f2xx_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/stm32f2xx_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/stm32f2xx_spi.c b/hw/ssi/stm32f2xx_spi.c
index da1dbb7..e37edd8 100644
--- a/hw/ssi/stm32f2xx_spi.c
+++ b/hw/ssi/stm32f2xx_spi.c
@@ -40,9 +40,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_spi_reset(DeviceState *dev)
+static void stm32f2xx_spi_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXSPIState *s = STM32F2XX_SPI(dev);
+    STM32F2XXSPIState *s = STM32F2XX_SPI(obj);
 
     s->spi_cr1 = 0x00000000;
     s->spi_cr2 = 0x00000000;
@@ -204,8 +204,9 @@ static void stm32f2xx_spi_init(Object *obj)
 static void stm32f2xx_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_spi_reset);
+    rc->phases.hold = stm32f2xx_spi_reset_hold;
     dc->vmsd = &vmstate_stm32f2xx_spi;
 }
 

-- 
2.53.0


