Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5006606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LnKtY2p3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMJ-0003kv-CS; Wed, 02 Dec 2026 19:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMD-0003kA-Np
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:29 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMA-0005i4-6O
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:28 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso6713482a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256445; x=1796861245; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZtiOw6xB9xUTN+/nUzasDxWvr5KyKq0Uj4i5KMrL/Q=;
 b=LnKtY2p3aKP8RO3llVLlm94X6h8TiTBLQtoSyLu5kUakP8h64xwgxZhXqDloxfbUg0
 ForwbqG/ILNtz6zFTjs2CbHHrSAFWG1WUED7CyQ2XTueidGVCtz1FgAHbZko3HCRlDda
 /grvpfaxUEu/vY0DRmaJ9tvyXw9TUprtiPN6svHtKhC08+f3E2vc4jJBjyssAB7XgIIE
 bNH1rDcDXUpM0+eygntS0ygQ9RSrMUxrI87+uOjrgHdu1ZwVegX+BUA21yqzTXbN+MFC
 9ffTNLbkgDEUw3/vjWAe3v58MzZc9EtYfSWrpUremv5p2cNH6RiA0Mrl6Km0bd7r+kMG
 JWNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256445; x=1796861245;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vZtiOw6xB9xUTN+/nUzasDxWvr5KyKq0Uj4i5KMrL/Q=;
 b=ckV2GFkqmuriFoYbsaE+mzkkXvcdFmchqIlMvC6NOkoeD1aOIXx7UYicq58qNxz+Ls
 D01G+rcrW1QOmLsGwNs7B8A5FPCDNBIvTmIByKjJ/1HubQwR71iVDDXbrf/U3qqloKOV
 6bKKnxtgVgIz74g06rNrPVtmJ7rjLrVafjacHCL+Mb/KEtdpHb7+BsJ9ghBx38sWB1qk
 FyMFhhGrppz9XrEUkZuoJNyiT7Ax5WdvihuVGClH1Nw8qF9oCKX84yqcLUgcOV7kSkxo
 9XSU3afm1NwAKF1N8tylO6+Gw0NKWOwfs1kWX/fdo5PHisWxDvKmT0s8CRLI/5HFqmzE
 KUgw==
X-Gm-Message-State: APuU4Z86Ni+ipGDId4y+YK68Hd1AKH7RQYtHLnTGTXPByAFkfjtjlJWq
 fozNW/UUgnoyEO+bJcTc0l0BJArvPnmcV0sF2AKGazRN8HCv0IhZR/pNoXO1pcIz
X-Gm-Gg: AZFdTZcvHnlk4J+9fIgbSer/o4cXVtxN1pn6zeMeZBluIOaghTkgQSx5hjKNCZHZuNG
 WUKC68Ua131oiET8ylIPqfUsKt42kHJHknHFUsYhXWv0uyZaD0PfWS0HW55p7I7AEzOqPsLquaN
 +YdYZ3KH/ZTwc6/uZAHHQKCal/tbLR9Iie6/WAQiKKtSyBS2AEnAb+YQIHUpIM3UbihWeOkZyvr
 DFB2YQQR4tnY7y9WtIvM/y1bkiCIi3v9pLC7jwpIDtopmJ1eRJsrNdHdH5I0uDHjnqFuxqHeqsK
 ENEz4KOYNBam3SHlefVIUlfjvPVUo2GKsZCn4CacbTyT29+5GEGlE+8uk1kBSeAACJyALhnyTgr
 mfuPpMB6ZJFjBnxCO9Y1DbnWYOWDYnda7qoF84dreM5qoftBN7ZjdYSNaTVDtvlkO7VaGniA7ZM
 G+lGsEkqFsh0iheUMdbWm5frsEQ+TX+PaJj7m6huMPGToTAIckKA4SVlO2b2ww8gLh3OuoG4Jb3
 nl1rHzt7ieGy9pxJc3mm9nYVfc88Vpwl5vfEVQNTVpgW21IWLf97Hf+OLWHV3ZOhitOPdyjbQ9j
 cbM37cy/JkB27/WJ0Q2Dt+3y2r22NJYmMi/bOxs/MKhcOU/e+HwI16ieTY78yxXXsYzEX/WLpHW
 +6v8ZhxfuQ1F3ARFrfHwAun3mpfz83tw=
X-Received: by 2002:a17:90b:3f0f:b0:3b0:934c:5e41 with SMTP id
 98e67ed59e1d1-3b41c9080e7mr50806498a91.29.1796256444491; 
 Wed, 02 Dec 2026 16:07:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:18 +0000
Subject: [PATCH 07/17] hw/net/npcm7xx_emc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-7-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
npcm7xx_emc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/npcm7xx_emc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/npcm7xx_emc.c b/hw/net/npcm7xx_emc.c
index 4105e89429..65951608c9 100644
--- a/hw/net/npcm7xx_emc.c
+++ b/hw/net/npcm7xx_emc.c
@@ -125,9 +125,9 @@ static void emc_reset(NPCM7xxEMCState *emc)
     emc->regs[REG_CAML_BASE] = value;
 }
 
-static void npcm7xx_emc_reset(DeviceState *dev)
+static void npcm7xx_emc_reset_hold(Object *obj, ResetType type)
 {
-    NPCM7xxEMCState *emc = NPCM7XX_EMC(dev);
+    NPCM7xxEMCState *emc = NPCM7XX_EMC(obj);
     emc_reset(emc);
 }
 
@@ -852,12 +852,13 @@ static const Property npcm7xx_emc_properties[] = {
 static void npcm7xx_emc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->desc = "NPCM7xx EMC Controller";
     dc->realize = npcm7xx_emc_realize;
     dc->unrealize = npcm7xx_emc_unrealize;
-    device_class_set_legacy_reset(dc, npcm7xx_emc_reset);
+    rc->phases.hold = npcm7xx_emc_reset_hold;
     dc->vmsd = &vmstate_npcm7xx_emc;
     device_class_set_props(dc, npcm7xx_emc_properties);
 }

-- 
2.53.0


