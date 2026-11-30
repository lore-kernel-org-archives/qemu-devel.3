Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1317606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noQ6Z4HU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1wD-0004Gu-1w; Mon, 30 Nov 2026 09:01:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vx-0004Ab-ED
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:46 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006PZ-Fo
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:45 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so3941914b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHQuArUpkeQkoxXn3CjBjSCyCt+Gv7/4LD1qCJ3uCSA=;
 b=noQ6Z4HUW7K/gbQCSIaCXqxL37sew1sJ1B7U63MIpLb7e8l/Eq63mG9JIin9a6x06w
 e+bThE8X+DWnACr8W0GSeMHV3N+i9WoEovmkLpUPZ6bXll05GysPYJF33D/4DennpfWC
 FoQ55YZHe2g+Yg7gGPEzQh9468A2fbRfOkKPS2cQx713VlQV6hk8prEnzCUAYT3p/8ld
 +HEfWfzk3Nlr9x3NUE4RigpSkbSWLiq9ON58omJ1RufHdA/xbRCLypBr4x0HJTIjXBP6
 fwuFrjYwck0twDn2EdkVOSph+nrzhyO9dVtnKmAmv52TKHTnnwoXs9mg3drq9A/haB1N
 ORcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oHQuArUpkeQkoxXn3CjBjSCyCt+Gv7/4LD1qCJ3uCSA=;
 b=GRQZJsdgePuFMlWJ8kh9rZD0aIG9dQD7oTskAL0CkK4QJtTa6iCK6KWoKWPMQYdsLF
 0a6EZ030SAc+QpGc8O85Bpc/XJUf4x4fe6oT7m3bowhjtsCoIxyfGXY0KdKfdTbsjbmw
 XqU0yIYvHfOW2vC1DPCtz+5TYH22moWj1SusyP1zszG9/mDdmz+jAZQYeYgpSdkUK7AE
 SXnrHyu1N36GVdljFpWxS0RshB9CN9HaSSKLDyACD8jVGUAEp0e5h5gL4QlOHHO4Kwal
 hU4oQqTc2jzX6CCWw5JMu+5cdLkNKYjBm+pgOZYBbcD/AVGP4+9Rve1ToSm1Yw85svjX
 Lqmg==
X-Gm-Message-State: APuU4Z8HS9qWuWym3i+qyzHxMvRTaVFB4KuF94sB7BKzgM2QukdmkRoa
 ulxPZ+Hw279DVJa1abXbqu52vzDqQLSnAlZy6pzLOYqUbOGT+cyRzQKb
X-Gm-Gg: AZFdTZemzRDWLFBTpYY2OPv1R03HnR10/2IC0AOa/saup609p+hpm++kzxz4WndbNXh
 yOxOQClRZyl5tomEThUuR2awhSN0DdGW4gfrvbkGZWZQamPCk4swlQrSfJS/KL6haWryCl1uaae
 uy/oYSsXZniwiaH7suXAYwoXRsDdkZwk0nuTVcg5XtZ379SfRHqZipkUs26a44wivJfoMgKRdMJ
 nh4Vi9XubxdAaXs/XAEcTzZDtl5cUg2RUQT90WmT63aK0bXTuy/wljaV/aZenaeblfkgS8+RgWV
 Of+rYMN42VKtp6u2qqKh41vPUeYbhJy1/aOauDd5hqfFF53esS402KFBpDl3O54nTPV9DrMvzWm
 36OESjWD0T7xxSdh8PSU3PDJ4xpRjsSy2o/vhnWEQcEdaN/5F6dV3rKJOiLMwHwOBFVRG8rufwt
 14KTKoZL9eRiVhlWjXvnT84Gjy3zhHlsKciC/19iVJo0+o/l0vHUwnMzZ4ykEugB2xdCxmNZLVg
 5WGrXW++uyUb98dRdBOEjB3tfG5zPsvvnJCKU9uIXziDLDvBF3hMP3v1IlncCZlLLApPAsHiZXH
 dg4teMKCg3VrSTYo+EeBNrhpC1GJtZvi3lZHLho8pX5oCGCgLXVCHdhh7PFeRTa6xY2XVkYoGO8
 d9JUb6gGDykHDDyyk3A/uqcWNTSBThW4=
X-Received: by 2002:a05:6a00:4b10:b0:8a0:6860:cb16 with SMTP id
 d2e1a72fcca58-8c8792a4a84mr27872107b3a.8.1796047240512; 
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:37 +0000
Subject: [PATCH 3/7] hw/i2c/imx_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
imx_i2c_reset_hold().

Move the reset logic into imx_i2c_do_reset() so the soft-reset register
path does not call the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/imx_i2c.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/i2c/imx_i2c.c b/hw/i2c/imx_i2c.c
index 9b2d100..a8f4c23 100644
--- a/hw/i2c/imx_i2c.c
+++ b/hw/i2c/imx_i2c.c
@@ -60,10 +60,8 @@ static inline bool imx_i2c_is_master(IMXI2CState *s)
     return s->i2cr & I2CR_MSTA;
 }
 
-static void imx_i2c_reset(DeviceState *dev)
+static void imx_i2c_do_reset(IMXI2CState *s)
 {
-    IMXI2CState *s = IMX_I2C(dev);
-
     if (s->address != ADDR_RESET) {
         i2c_end_transfer(s->bus);
     }
@@ -77,6 +75,11 @@ static void imx_i2c_reset(DeviceState *dev)
     s->i2dr_write = I2DR_RESET;
 }
 
+static void imx_i2c_reset_hold(Object *obj, ResetType type)
+{
+    imx_i2c_do_reset(IMX_I2C(obj));
+}
+
 static inline void imx_i2c_raise_interrupt(IMXI2CState *s)
 {
     if (imx_i2c_is_enabled(s)) {
@@ -168,7 +171,7 @@ static void imx_i2c_write(void *opaque, hwaddr offset,
         if (imx_i2c_is_enabled(s) && ((value & I2CR_IEN) == 0)) {
             /* This is a soft reset. IADR is preserved during soft resets */
             uint16_t iadr = s->iadr;
-            imx_i2c_reset(DEVICE(s));
+            imx_i2c_do_reset(s);
             s->iadr = iadr;
         } else { /* normal write */
             s->i2cr = value & I2CR_MASK;
@@ -299,9 +302,10 @@ static void imx_i2c_realize(DeviceState *dev, Error **errp)
 static void imx_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &imx_i2c_vmstate;
-    device_class_set_legacy_reset(dc, imx_i2c_reset);
+    rc->phases.hold = imx_i2c_reset_hold;
     dc->realize = imx_i2c_realize;
     dc->desc = "i.MX I2C Controller";
 }

-- 
2.53.0


