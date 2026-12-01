Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76176606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzO6bI3Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPkC-0003fT-LY; Tue, 01 Dec 2026 10:26:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk6-0003bF-Sx
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk3-00007J-VO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:05 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso6293904b3a.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138762; x=1796743562; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=REbeWIz/9H8tNv47hFL5WnUz35VkrSXtpXPoxmvx9kM=;
 b=gzO6bI3Yr/yj5npAzNFGIhApR/fH0un3XgRx9FF3Gwu2Zh7XxrWJN1s1jwedkO8tXN
 J+CRcg8gAc6aztj7LI783zcpku242hUWfFq+t5SinUumG1c5/gZEzqPU19GqLhOTzuEx
 ZJYBNNAzLzjmCsphHMmbH9iVi14O8dMX/wblOMETFRSluLTNlJ8cg6EKMC2Azps0jWOd
 suWYt1YHBaqpEU425vc6moru/HlK7qFAstGflTTgTVIZumndLZQHeK8R14Dj6rW61Uvx
 zU7BWD4xv3bKYRT+dfWAEqPtKsLUogBsZwrvuYE3QfLJhinEhe+oPGnkyiY0cJgB/17y
 bYRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138762; x=1796743562;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=REbeWIz/9H8tNv47hFL5WnUz35VkrSXtpXPoxmvx9kM=;
 b=KBBXMh4Cyg8IgFzeLkbLPbMp6J2aSLnNj4TPXXY2EYQmYkN4zgtB9R9daHNhRCwdcm
 UqVFZHtEbK5PObOWfwlT27Kd6AxEE3jIEw+zpNsDanhzEmV5lde7IwQkGLVLJpfKy+ma
 1haiOJgwRes6kAK4FbmdBUq0dXCD9OmP8UnFC0e3g9AviiNTlxN6g9glcBg5WY1IZj6E
 Cm5n0a8TJB/7P8U/fdqyOBZSutk9LPd0eiLP1njQrTOCzWOq4axzJ1FTfAeMTkkMG9mz
 sWw65BYTzU8n7zDxMxxaeMcOwqHwA5KyKZpfAWpiEbU5VNnrORtr9Qu8w8UUGGQMLnpn
 wxUQ==
X-Gm-Message-State: APuU4Z9pIXXRDEgzH7TFI4nYaM22iUfSVcZYg1/wPmB8i5UGl0hgig/u
 0QZ1P2g8efk9POxHokOIJtq8oOJdUR4Ro5Knjm0lZ4eosdc/yWBDwtDqGQHLj7IG
X-Gm-Gg: AZFdTZejHOt1mRE8Kr9qNsFUlf2Y+g9nUyY3y/A5ihkCUq+jkvvNaIwia7z2oYFf0kd
 o/CWG57LQ3oQUdQy7dGVnRRg6hs6nNw82hApaZ9J/5h/XWaEM767atCfS54kPD4ukmKFX2elTvC
 K412Na6JnYZ/txa7BsTK8XTndNGcEqM2oV665RUCaoVJjEMAr5oyNXoRSgXD8n8c4NZvyJ47b5c
 LIji6TB3T2bkSrBw5fRxaxW6JwqtHlRXGzWADCWLviyoK21nGB/bu1g7eWMcrZQdILISMYb8oiP
 nh2ZMGjIGo4y2ihZESyFsoGJdULmuHHP7VrHf6WUBCbM6wCrayfeKkn5avK6lQaL1dkLYJ54wq2
 Pz8CgkY4BFY8RLTYTqiM/4BLI3/S5TmssnHFzFYqie1b0G+A3c1BoKwqJil0juUOp/TS/JP3wPy
 OEw3UaNKegchgO3A+kKr2y+RGjkDvWZLhic52oX3I9qXfBRJsrTaH7KCpuROGOccdy+Y7HNigdD
 jMnvsRNjJykQaieZl3BkjhLB2vJUVrbNEl7/lhIWyagPJulundlhbFSCGPQfU2RaXDmeTUy83j7
 V70O4QXa2hLWYHPjw/CgM2LOUYyPELpyxP/svNigmuYm1+db1nybiu1Fn2LbrrprnjDIMfE6JpO
 HY1t8I2uacgkTnEEJeEfW13GretXnuBo=
X-Received: by 2002:a05:6a00:acd:b0:8a0:2580:c43f with SMTP id
 d2e1a72fcca58-8c87baca404mr36018066b3a.20.1796138762400; 
 Tue, 01 Dec 2026 07:26:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:25:57 +0000
Subject: [PATCH 1/2] hw/adc/stm32f2xx_adc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-adc-resettable-v1-1-e15a10928486@gmail.com>
References: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
In-Reply-To: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
stm32f2xx_adc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/adc/stm32f2xx_adc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/adc/stm32f2xx_adc.c b/hw/adc/stm32f2xx_adc.c
index c8e05de..3151b74 100644
--- a/hw/adc/stm32f2xx_adc.c
+++ b/hw/adc/stm32f2xx_adc.c
@@ -41,9 +41,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_adc_reset(DeviceState *dev)
+static void stm32f2xx_adc_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXADCState *s = STM32F2XX_ADC(dev);
+    STM32F2XXADCState *s = STM32F2XX_ADC(obj);
 
     s->adc_sr = 0x00000000;
     s->adc_cr1 = 0x00000000;
@@ -295,8 +295,9 @@ static void stm32f2xx_adc_init(Object *obj)
 static void stm32f2xx_adc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_adc_reset);
+    rc->phases.hold = stm32f2xx_adc_reset_hold;
     dc->vmsd = &vmstate_stm32f2xx_adc;
 }
 

-- 
2.53.0


