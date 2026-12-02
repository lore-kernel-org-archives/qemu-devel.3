Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA111606A331
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od6vVaqb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYh3l-0005tm-DC; Wed, 02 Dec 2026 04:55:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3j-0005qV-5e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:31 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3g-0005dt-6N
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:30 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so6032642b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205327; x=1796810127; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FdCjN86It8Z+6yoYYCPFHXtFWSQuP5GJ7RlyA6Fje7g=;
 b=od6vVaqbSH4Qp+9CIvwUeHYncg1KvnV64DKbiULBjZPNAvsbZ92sv8JQ2j1CbAhPeh
 Bb2vGp624pxApFY79EeSabqLt+14zcLdvTU8Wl43sS1PrDttz2ZmoZ7DNUvLCMaUcn6i
 X8RmDUSipxF0mIMmIuokqkrwsmGnA18ZaWJ0YAbB+FdT63tC0XBpX9hX/eaTIm1YP+fM
 Gw6cd0mC38yqCTruUHRlfIlcfJBBDMTNReI8Z/0Y1sV3n/haIU2EmJEqYcrgxc7pXOEJ
 yTo8V7NDlqq7/0RbmjbvVqiTU7VyJTccBagwGj61ObfK2PHghniQA1XPj1psApDzUaFX
 cfBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205327; x=1796810127;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FdCjN86It8Z+6yoYYCPFHXtFWSQuP5GJ7RlyA6Fje7g=;
 b=v/VCZVH/OA70lbCb8qXwPA51yb20KJW7s7ESwDxlVtDASuBFL+70nmykPsAaHRkwzi
 CPHu6AddhlzNClhqES1awlo6NCw3z/yl5rsDLiBQ2Ym2RCqMY827KE5x5v9xT9RQnXQk
 RH4OcL0Zj1UILScV8UqHGl0uXbeGgASxyVeGq8J8Wubvl620j+yEe+q81IJtRP18Hfci
 E0r2XgwWaLzegqcRHW3tqs4ZMnu6mHMoLkDPyAcDqtSgQ03eYkyfXXucHV391TNuykz8
 L2smE0V2Nt8qV9kTJsKa6H7d+qt2h8YJEVObz6k0gbg4cq0k5umcYafkd2dU1+t3T4tp
 LF4w==
X-Gm-Message-State: APuU4Z++SjfZwnhQnh0aEorinZ6ob3bzZ1F/JX7psecjdKNS54rSrnH4
 vVqgq/OaiTksgpjCUn8rc1toa4GZhQ0HvU2oAveAiMa+QQcdvaNUgTT9
X-Gm-Gg: AZFdTZekpuhO6GgPg6QbckVmUnkOOiKkOviCwao77MjtdSrT9gLvbKlF5eTwbsdCqd5
 PoFjnVKHRYn6JSmpa+qcw7HqPCVqTCnTeBDdcxFroWfcH/TpGB1xfd+WhjtFEZEaQRbTQMkQQHJ
 oYAYI9nj5NueD0XkecjZWGms0Ow8VKHQ1p7MXFUYMcy3iTEUhMuh+4w0bMHNO9uv4t+WvN8kZhr
 CnnLO+e9954T6KXNI6Q3qAKG7KUqFtxNt+AN5wcne6jdFadWgi31lJ3YrEJOpCP0sYDO+R9Dby1
 POUXiJWnSSlW0vSSto+Qz1s62WASlEQecFrul5ob+i9NvXLka8zIKyQ3itA2vgME7N+fbZNwlFJ
 hLaJcPRYMg84OkkrNLhUSOd/ozEBD5GdaYx42c3ecTyaW9sO/KdVtrguoBc1osjJBo4pcub7qm2
 YUVAJGiAj4JGDZJtwUhFLOhuSiyh1jAubTZJ2kXxy8lEkTOfdKeVHkl+FWupv6EgescoxWAcuBH
 mkn9qshaP/RnWx/J7AaxfkiECoPJzA1zUyWteyg12MvNnPA+JnUeUXliNTnDPQdhNIbji62XG+F
 e4IGDkn9Pfc3b6maQitxbrx8w2WGAsXgtZHLIm13uOZMdB73biXampj/hsu0Iik+5nfXVoik7rB
 Ix2BvyevstVCiSL+cdGRabvixO005DzQ=
X-Received: by 2002:a05:6a00:2eaa:b0:8b9:7b94:19bd with SMTP id
 d2e1a72fcca58-8c7dd3072a6mr28055743b3a.13.1796205326725; 
 Wed, 02 Dec 2026 01:55:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:21 +0000
Subject: [PATCH 09/10] hw/char/stm32f2xx_usart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-9-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
stm32f2xx_usart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/stm32f2xx_usart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/stm32f2xx_usart.c b/hw/char/stm32f2xx_usart.c
index 2bf0161..4f9cdb4 100644
--- a/hw/char/stm32f2xx_usart.c
+++ b/hw/char/stm32f2xx_usart.c
@@ -73,9 +73,9 @@ static void stm32f2xx_usart_receive(void *opaque, const uint8_t *buf, int size)
     trace_stm32f2xx_usart_receive(d->id, *buf);
 }
 
-static void stm32f2xx_usart_reset(DeviceState *dev)
+static void stm32f2xx_usart_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXUsartState *s = STM32F2XX_USART(dev);
+    STM32F2XXUsartState *s = STM32F2XX_USART(obj);
 
     s->usart_sr = USART_SR_RESET;
     s->usart_dr = 0x00000000;
@@ -223,8 +223,9 @@ static void stm32f2xx_usart_realize(DeviceState *dev, Error **errp)
 static void stm32f2xx_usart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_usart_reset);
+    rc->phases.hold = stm32f2xx_usart_reset_hold;
     device_class_set_props(dc, stm32f2xx_usart_properties);
     dc->realize = stm32f2xx_usart_realize;
 }

-- 
2.53.0


