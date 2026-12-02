Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11846606A6A1
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBJ4buK6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYflt-0002lR-J8; Wed, 02 Dec 2026 03:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflH-0002Z3-Ed
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:24 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflD-0001Sw-13
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:21 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so8089818a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200337; x=1796805137; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E92qmyi2zM1FQMUVUSoC6Nj25JYAkkGDTloBVXxldJs=;
 b=eBJ4buK6camIBxoB5FcU2iAb5uldmjQEri/ufD47ORHCBCwvWJ1JlC+nS0nF97mpXm
 eetKiwmMW/Ee6XwmC3DtJgbvcnrkKEukjEUIRW8llcuSFvyUTG98wQZDzuO6sCRdwnEm
 CsNNjAa8Vp+5MpAvMQbZ7u3wk7widm1LVqxce8SyME573bFC77NtNeHPe26tRKcBqbmt
 PE/GdwD0D+FTXwdI7Kzw9VkapQ+fFAKthHsYuIXyXlHQmod2nAgMErlDPNr2uwUx5Sk6
 CnFhW9hlFGw7qJrwubzxDNz0Ez+JvXS6IochHcQlH2Zzwm1ZMQn7xdfRkl1PWBoB9Aye
 fg8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200337; x=1796805137;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E92qmyi2zM1FQMUVUSoC6Nj25JYAkkGDTloBVXxldJs=;
 b=GwFDU3guV2VGSucVLYsq4olooTsKer4E3okBHVMeLPf3AkNp9UNgWvwOK1usZigSZ5
 nz5+daFvDh+Usn7/G7VjPe1V0XQFCEG2Rq3uhF26EwwEARUwHKPpnPo/YR/H/rt5sAFm
 WtEAMujrcn4O4Wd37grPbRIZBl3E9YFHgXVFayw7rqlbAqFiWYH12rvEq9EtFPha3y9Q
 GSHg7H30MfxcCbJ2nUUv2dBVxi11FhjnCVviAQlBCLRhjPVzhb3LuWKYUS7FYH/sKgpD
 27mTAmkNLyUC8B5/UIvVYLN6iSwPcCuR2zJB1rMQ6z2Zh1o5nBsxZmUmEC1hZy0Y0ONY
 9j8A==
X-Gm-Message-State: APuU4Z9raG1iFMzCby+f5g+VxzuFAzRD1VvvlOrLDVulAiq7kXsN0Da/
 an+lTAHgYPb+Rd4NFWAkj8oIhlxoQMUm/xXPOL820hbtkRS3gA2sDLq8
X-Gm-Gg: AZFdTZeJaKrAnAEadNzi9uuW3PoJwb+w2rF63d8e9vdhlmm96nFeK8nG1E2SekgQ7XE
 f+ZqfdqdqQBi2bymT88q/+QxU/t7a2413EO9Zr3yFCYLktTC+yG7/O2x030q0KjTGRsOnN2l6kS
 9tZTxw2f8xTg/fqhEUMw1oiMfaSABwyAXI/EU4RRrHz1CCrPjAq2m0U4iW/pkwz4WMM2P1RUk5I
 JSAFovB4ScaZeDg9gpspmvDMloGQlGsCBseeWPfbFxfa4WSCAGh23vlxpJnkvbbe+FoApDyG5h1
 Nej5PQoaKW2SkiW32qJAPtXzb8rpPoki3gEpbF3Arx9V63H3lZPTA1BPMrUpo4sD/orFxgEBk2O
 lGx0ClPe+rGORUm4iHLtGG04+VGyvZQxgo135z+8XEhz84uM91ABmF5UppZsEfaglm4KeFJoB+1
 BZ6uV4r0AntZH3ZVEn1gSgHuyxYriNAy+Uml0M/pSK4HJuN2s17AP194SAkSsNKf/mMDUA/m7HO
 75S+Uuve8LF4lw9pLXsf0iJEPJtZQBP8pjwLa1Orb1URfQBgK+Vs68XzQCmRHZMMA8jLNgdyuiE
 HRzjJWCiwikHcQZczKMF/MSzY2e57g9/WAyw9/6GQW2gq3SD4Eh55O9IPcLQzHMDX9Oq8r7vsMP
 gDBHOrFaZ0JoHEXQVyHtL0p1Ht4EzoXOk
X-Received: by 2002:a17:90b:1c08:b0:3b0:9deb:d990 with SMTP id
 98e67ed59e1d1-3b41cafd549mr38357287a91.39.1796200337355; 
 Wed, 02 Dec 2026 00:32:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:10 +0000
Subject: [PATCH 02/12] hw/gpio/bcm2835_gpio: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-2-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
bcm2835_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/bcm2835_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/bcm2835_gpio.c b/hw/gpio/bcm2835_gpio.c
index d7c44ea..eb1f032 100644
--- a/hw/gpio/bcm2835_gpio.c
+++ b/hw/gpio/bcm2835_gpio.c
@@ -256,9 +256,9 @@ err_out:
             __func__, offset);
 }
 
-static void bcm2835_gpio_reset(DeviceState *dev)
+static void bcm2835_gpio_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835GpioState *s = BCM2835_GPIO(dev);
+    BCM2835GpioState *s = BCM2835_GPIO(obj);
 
     int i;
     for (i = 0; i < 6; i++) {
@@ -322,10 +322,11 @@ static void bcm2835_gpio_realize(DeviceState *dev, Error **errp)
 static void bcm2835_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_bcm2835_gpio;
     dc->realize = &bcm2835_gpio_realize;
-    device_class_set_legacy_reset(dc, bcm2835_gpio_reset);
+    rc->phases.hold = bcm2835_gpio_reset_hold;
 }
 
 static const TypeInfo bcm2835_gpio_info = {

-- 
2.53.0


