Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A97606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAfdWBVW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY35n-0004Gp-1S; Mon, 30 Nov 2026 10:14:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Y-00046g-LD
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:46 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35W-0004DG-Gn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:44 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso4582289a91.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051681; x=1796656481; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MY1jQ4swkmeNGxv/bb1X9xDb/YfwOhnqotNcnRdjs+M=;
 b=hAfdWBVWELIyUGnltV0xrZqyAlIyTopKAY5f/lVmxjK8zB/BDsvLEZChp4wow53HUq
 rwbswgCTXbQaryZQaTifuMMY7/pRL4pR3VReX5vEaWoThlXQ0E8oOdLTI1fp8/hUHqR6
 iQcu0la4/4QohrTIzHu4ctxii388dsvS4EyaLswsvI7o4Lc5nCxIcogK9gpJ7VZGuywp
 WQf2lwkp6we0y5Uy8lZz627ntY0y+EulNMdGXbOQ7QFe9WZhtSllTcPsecZz90I+Bd05
 jvX5Oy+MOvo0KBozedRRhpJwbv6VG1nOhQAS7ASxK2e3eLk7jCITiYBeHhm3o1976whc
 FJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051681; x=1796656481;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MY1jQ4swkmeNGxv/bb1X9xDb/YfwOhnqotNcnRdjs+M=;
 b=uRQXINsKWs9xJk4QzMUZm78wQpUwfR+NXSiaxFBRQvqTzFRxYM/uupX6KQnHVrMoRQ
 tfDXMEfL0OErnWONqRyifVRKeU0x//7zNsftnl4T228/f+/sJvZeEcf0CvNNF+MAmAsO
 MOgFbLBZE95CvepcsXdOFOQH5Ww9+DsS4rg+zwVu8FMo9zmwA3ElrIeyg9vwBQsnB0lp
 66F+fnRUDbC16F2sn8zYPBAmv0W+ECp7IX15DmS2pTLY3k61s9Vb8O73oZoKXJlB2y/5
 fg5dk82MnFz3Yn3GeRAEwUOZeY9IiQ7DvBSFYdfLNOuaxwJjtK0dF3QO+wwIRR0sVd0v
 G8UQ==
X-Gm-Message-State: APuU4Z83v9hvB94wTbuxFHvwtzBT0eFDB/7jT6xxJdB1C+EtB/YWe5sB
 ux0tzvJzglednMDS5soBSmgp8Koq8UEsocw5uZQYgCr1RkKHjBi0WIss
X-Gm-Gg: AZFdTZc3srYBLUGio8qWAUmdwV/1RMM8OszsaFLcsdZCdsjY4srSiktu6Y1fpZk7kzI
 NHUcMguU5Te+eLEVM5akFTInuwi8bmZwhWE3UCMxchkMgyDMY2YiyLlJfLXaF21Bo4RolfQQ9g2
 WV5+IZ81qvcUZCMr0lCiEdxrtEz9gxetn3BQIhV7rD6GzA14vlnIICZ/ORGIP1TGvIOUJgFLyAx
 WO9Hdz9iJJ/EZtCcTiX9Y0qj42Dg/6z1gn8C0WfWUNOx0QZJg3hWVBU2mHS1JEKF0cKfRaS8hnl
 clqOyrgKXmNFqVk5KKBejiBjYun0gKgA9Ku1UkT3M1kfR/dQTTUTs7bkV69Kf41PWM3UwOh71yJ
 g+PjEP6DVc9t/FDtMEreaHuYFeCGakk4SJ6iw9rpLegioFuOT1wgUo2onRhtCh0+4xfTsCRtNRN
 veTA+xQ5Ozo1oeNbmlyXoDDf7zswZmZi+l98/nQLwbCbbUSBkAHhMKPwXm6EQ3YnqbQ0B85AeeH
 THZTALgTKzrcW+OOtSxOtt8BWM5G2oE7qm2H7jKTL52TY2lqbzJpGne0lc+eY4nyiv/sedSBJLP
 zk8ovEE/4Ccy3RLmay+DT2auA3Tr+xmJ4x7XeozHp+zZ2uVvcbPDpr8C5ST7E+H2nZ6fbKqI5En
 sZsH8oiJJnoQMMLmxSgTTvl1TZe4ahYA=
X-Received: by 2002:a17:90b:3d4d:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b41c8d49abmr35424097a91.12.1796051680688; 
 Mon, 30 Nov 2026 07:14:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:08 +0000
Subject: [PATCH v2 7/8] hw/sd/sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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
sdhci_poweron_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 1e70e1e..3465ea7 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -332,14 +332,14 @@ static void sdhci_reset(SDHCIState *s)
     }
 }
 
-static void sdhci_poweron_reset(DeviceState *dev)
+static void sdhci_poweron_reset_hold(Object *obj, ResetType type)
 {
     /*
      * QOM (ie power-on) reset. This is identical to reset
      * commanded via device register apart from handling of the
      * 'pending insert on powerup' quirk.
      */
-    SDHCIState *s = (SDHCIState *)dev;
+    SDHCIState *s = (SDHCIState *)obj;
 
     sdhci_reset(s);
 
@@ -1696,10 +1696,11 @@ const VMStateDescription sdhci_vmstate = {
 void sdhci_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->vmsd = &sdhci_vmstate;
-    device_class_set_legacy_reset(dc, sdhci_poweron_reset);
+    rc->phases.hold = sdhci_poweron_reset_hold;
 }
 
 /* --- qdev SysBus --- */

-- 
2.53.0


