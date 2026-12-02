Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E989C606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdr2yKCX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfmh-0003Rr-NV; Wed, 02 Dec 2026 03:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002an-Rc
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:32 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001jA-L2
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso5211223a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200342; x=1796805142; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fl8jpNRjiAsoStHDStz8O1dxZowTgqrFL334zxtG/gY=;
 b=kdr2yKCXGLSB0B8J/tWvkdgnwOkB5WJwViSAD/908OEefpiau+6dTdRpsdGvsbmsiw
 MtE5J7jpj09zzOjlASqccFYCrVCNojPjyRhJBag63FJwAdi5/zJ+hCeNhZZVNC1AHPS5
 2bRTgKV8yUUN6b7e41cEyovJM6pp+Q5bq0+J1v+In6BnynVG4abwH29R4YFE11Bso7p6
 puH8TFc4h6I8icyiLG+nUEQWnPSyla+zN85iouOJhb7iattSyIzdYiL/J0xensrnMFJQ
 EV5Oo/D8DCfFU+uvxRdL7k4UYoJQZ3UXWeb9a2Kiasjm53/uUwM5b6is+Bakx6EUpYj/
 bwIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200342; x=1796805142;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Fl8jpNRjiAsoStHDStz8O1dxZowTgqrFL334zxtG/gY=;
 b=KIs8izH0PgWm76rtpqnR2HnPimwSpRcfw5jr1i2Cg2z/8weVq9LDDnDqbZPYUqmGal
 i7K2m4VGu1t5liddHAq1nyFRBYNwdNa+A782l3ld+AoKgnbyLxnphQi3fdFyLfM4fcke
 X1iNW7y5VSkc5+DwDrV/2KSLkBS1wVdNdaepPoHHSmXvlxmxgSatFpqH2YI/lBdjlVyj
 SVCXT1sEcz9AeRBp75kP/Luh+debQIGrxmS9MB8FpEA6RcPMEkAA8fBo+5B2fMl9E+X2
 uum3RaTYFqRjk8mQwya2edaXKNPs1G8CT6FbzRLpzTLuYI6CTsjJihjS5RHj91RX63Wu
 kgCw==
X-Gm-Message-State: APuU4Z9ZigF7OjpwOlE8SOVnmxWvBavBL3OhXtHcx0UXyzBJ2CZtkc9e
 VcPZ2AAZGw5v2mpqqSS5J05y4PvwxE2oZ44sJeBui2ftPn+s5ebdtx45
X-Gm-Gg: AZFdTZeZmz1OHyOBjAHpk28+WrmqJLicoitxiaWpPs6/9FO2EJ12mdF7cflxXvWXWFE
 SxVeb2TJw/GBA7EvZki5lxLsCcOeE4wR6MZY7yh1Le36FH71QU1M3PP8mWfcOZ0QziqNVd46v8j
 FbYbsRrU0pyBMq7eqT9cIU2M+Z5Uep/bBUbP8XD8P6E0X+EDBZqCKKKatxmQQrT+TiLLiSzlSDr
 SPiW3+gktU92qcbFLMSnOXFPW3f4roAmu/7L6qMbtIx2Ks1+xRFHwcdoCpOPbpJL70d6HS9GSxV
 YYzJZnv5BR78PXf9OnNkQo/xB30JrfbXnC4yQmHEAd2CMXOoSc4fVeYKWUl6Yftks8m/hmkF1iP
 /uQDl5CNm4C2vITHqAOfQaRqVZPvnWcQ2DQyASXhdin3LDyHBCiWZjHHHskg9FNhbHRiwBOVJea
 DOVnj0yb8Y6crk36qXU949tImLSW1IyoIYqdQvsREVLblSWoD6idEq2/8T728Mce/OQYVkchNQY
 nb/8HFPMSjUshI5ES9knKMsQm7cnkpKbxbPYeXUjFGikaR1dlO5SX4uOw9XS7l+6au42iAAZucy
 TPxtzjGszYRxiILw6obuPUuunEod5ZsqGHd0guBEolh0oBvIAwlUKuENS9UHf4EpY57SgHCIXqO
 8ZuHuRS1ObO41ZWDnGYsDbphNcN+lJKvY
X-Received: by 2002:a17:90b:390b:b0:3b4:1336:4f6c with SMTP id
 98e67ed59e1d1-3b41c7b6994mr37434275a91.2.1796200341672; 
 Wed, 02 Dec 2026 00:32:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:14 +0000
Subject: [PATCH 06/12] hw/gpio/imx_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-6-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
imx_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/imx_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/imx_gpio.c b/hw/gpio/imx_gpio.c
index 5abf208..2b7ea7e 100644
--- a/hw/gpio/imx_gpio.c
+++ b/hw/gpio/imx_gpio.c
@@ -290,9 +290,9 @@ static const Property imx_gpio_properties[] = {
                      false),
 };
 
-static void imx_gpio_reset(DeviceState *dev)
+static void imx_gpio_reset_hold(Object *obj, ResetType type)
 {
-    IMXGPIOState *s = IMX_GPIO(dev);
+    IMXGPIOState *s = IMX_GPIO(obj);
 
     s->dr       = 0;
     s->gdir     = 0;
@@ -324,9 +324,10 @@ static void imx_gpio_realize(DeviceState *dev, Error **errp)
 static void imx_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_gpio_realize;
-    device_class_set_legacy_reset(dc, imx_gpio_reset);
+    rc->phases.hold = imx_gpio_reset_hold;
     device_class_set_props(dc, imx_gpio_properties);
     dc->vmsd = &vmstate_imx_gpio;
     dc->desc = "i.MX GPIO controller";

-- 
2.53.0


