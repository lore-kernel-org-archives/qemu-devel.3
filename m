Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6843E606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRoVVbit
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn9-0002i7-J8; Wed, 02 Dec 2026 23:51:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn5-0002gH-TP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:32 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn4-0002Y2-Au
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:31 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cddc597d062so8210335a12.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273489; x=1796878289; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w2j7tp3PcrSWO3UY225TfwkylF+/zj4COYCDQmHamEY=;
 b=uRoVVbitrGblxeNGkDqx6L3Wq3cYBfdvueTkdJgL5+z+deeG0uHD8wPrKINgkJvWAe
 NBYG0pQ/YA4Elz2bWAUSTJS3I95ph/otH3r07Ck3uEP0q0T8pY7GA3TUPM2TwxUrYOjY
 OarRfg794pZ+4ksG0ov2s2W9bh/LMjPGjSQoRgGSDEW9t8HfIJjAcKQbOP6Hn/KMwofi
 HgAPrX9XF21nIB1iApcq+ZHzpr/4MkjD7bGzcnOBUQIrEHsYE18FEM8eTra5osVyDDbi
 gPLJi9u7tgUYlfCG3s+5VAIGKrp7X9FEjHXs+edPK4vMi55JlGWuWiRZHbVMW2TOyDBr
 wZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273489; x=1796878289;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w2j7tp3PcrSWO3UY225TfwkylF+/zj4COYCDQmHamEY=;
 b=bheTe5yZ7wfFl19n9BZd2dL4WmPpnQVt0fi22BGeSjGGjcfLligTpPaYyD6mX9MvdQ
 7GSpqGk2+N7nJq4Kls9w6GnRYle5GbttgFDGYwma8B2ge7TmdMRaZC4PKCV/2+B7F5zL
 YKo1NH53tsl5pkJS5DsmHVbJq92SqDL6WFiDFU205VWlJWVQPkkanNFdL5B4CVbFep2Y
 kHKbMBu3xYs+e7rfpiMIu200Dc3Hku8pYAPs9r1UtAU3OfGPrTEPvZ+P1VHytwd2A3VO
 ilf0XzJ/9uVs8MwKoly4iflWWpc5LELWvTVCEW/B/VtBlxH5eHcR+jhNcK/i4xL1B7OT
 /VtQ==
X-Gm-Message-State: APuU4Z+mti0LcejkBX0+hPCTe0BMl6jYn3EfM1Z0pfZ6ReYygIyxLipr
 3NQEr4+xV8S2hMutOK16kXLgHFXyhDP3PQLfFUJw34NnHEF8Xg11ngFm
X-Gm-Gg: AZFdTZcWlE1oqtxFNsseWzhE360x5zf9Lt6hfxW/ct0rlkiVYhcY7thwVANROWvZgXx
 PinV3tDRH5tAHOnA7fc5xKtN7XwfpMFOvSoc5M95CBdZSmaheMC02scvnSUn3DUri4bABunvbl2
 wG5RdfgB6bygOO/wrADAj3Lq65FImqOkHuAR/vODw81zQhs/LapL2vVxvSmqilKzEgix7YLJg+X
 zctiPlLDX8he4bTM25TikO1wsp4QXPD00hM7Wku4SJM9f69NKSMO/Bvl/BxGjY+w0fhp5zm8QQo
 BXnKdNIR5jGElsk0lVTYiKtBI7j/hitzcs/3nl8awP1kktlKAd+aTj2NYnEaETvH4rmcjCvxDLe
 iX+Joy5FFKICKy8PtuiC2RXtt86hvbquMElL6FMNsMD9G7QJtVCJrh9QyOKDyc85RcQ3HOe0gkF
 ctaL7fsT66js3lu4x3GpooAPEq48WQxWNPbxW2HzB/NLDK0VLwp8DKmLfqe76gSq5rGxzTq+/Kb
 vqTlQv2JDlH9mxsX0VPi/nmY1G09xRIt6o7cu0NNaFj4acelU3Ij5nJj4z00usmcA9rd5wjrUU9
 BG7JFQ/cxwDJOOi4HaZN2INjycIToT6zSGzQQFVLe07nYt4KJqDo1jCj/cnFgQMZCnoVkYG+iDZ
 uW9p0uPvAfFqCIDfMx8mtAdayV6AcERQ=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b41c96cde4mr46995779a91.47.1796273488846; 
 Wed, 02 Dec 2026 20:51:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:20 +0000
Subject: [PATCH 7/7] hw/timer/renesas_tmr: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-7-67415f7726c7@gmail.com>
References: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
In-Reply-To: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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

Convert renesas_tmr from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/renesas_tmr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/renesas_tmr.c b/hw/timer/renesas_tmr.c
index c917f70de2..f5f25abbc7 100644
--- a/hw/timer/renesas_tmr.c
+++ b/hw/timer/renesas_tmr.c
@@ -410,9 +410,9 @@ static void timer_event1(void *opaque)
     timer_events(tmr, 1);
 }
 
-static void rtmr_reset(DeviceState *dev)
+static void rtmr_hold_reset(Object *obj, ResetType type)
 {
-    RTMRState *tmr = RTMR(dev);
+    RTMRState *tmr = RTMR(obj);
     tmr->tcr[0]   = tmr->tcr[1]   = 0x00;
     tmr->tcsr[0]  = 0x00;
     tmr->tcsr[1]  = 0x10;
@@ -470,9 +470,10 @@ static const Property rtmr_properties[] = {
 static void rtmr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_rtmr;
-    device_class_set_legacy_reset(dc, rtmr_reset);
+    rc->phases.hold = rtmr_hold_reset;
     device_class_set_props(dc, rtmr_properties);
 }
 

-- 
2.53.0


