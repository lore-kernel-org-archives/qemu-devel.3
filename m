Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42850606A33B
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT0Sj2kL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1yA-0005KU-NH; Mon, 30 Nov 2026 09:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vy-0004BY-JT
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:48 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006St-W7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:46 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so3619200b3a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LgjNdDQ64dsvxMtSxr+Dub++57rk3abtwe1gXJtCY4Q=;
 b=jT0Sj2kLM/t+VVKVaMjhkzWV8RxEAvivLHsXZcd5htFP/xjj20feRLXRXdCsku49x3
 6uGH1LkfKZSD61jzjjK1mdyTSLJ5RYMAAlVJmthZcPWfqZWei5/XcTKuM24CmHJ3dWKY
 fXy2BKPnP5AD6RYO65r03b1BEsZLfWv7BxzDqx88BpG9Ytvr/ewu6XKnWqtgGCtL0BN6
 JQUR9Fn1Sl3C/VKN1505BaYiIrkVJMf8kCAlR8uEZ5DbKsoo5WML6JUDDxjUR6h8z0O5
 iBYzLTncMzsKMLe96wKpXC4aeLri8DsNdQ60XTp5JJ2LPmmHLi4KiHedo2FDcrtSVMHI
 IOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LgjNdDQ64dsvxMtSxr+Dub++57rk3abtwe1gXJtCY4Q=;
 b=s7Ml992nAUMcpt0Sl77mu6mNE3GY7WKJuU0i2DFYEM2X7e3hkHo3DRmte0KMRKEvHz
 GbOsb5FChwxjD4X2J//loMXJ24znql4k0r8wyB49OgjnYkpLbpMTfEqDg7AXMQpLl87U
 kUPM6W4CBM0T3VzL+m6iudXt2W5zJ5YIlAOFcF0erL85C0N8+NyldQAyjObLK5mTBmvy
 xVi48/bqHkS8470nqUSrPPrCML4TCyOJLWy0v8TiT2yfNWho4y0OfMTmLVHEHN9gJxpG
 izuwdBZ7Zre18M+4JRVyVQ+I2DMJo3rktSs1vvm8Amewuu1gJc/czmTfJwfJUSBdOCSQ
 7X7Q==
X-Gm-Message-State: APuU4Z8i/sWU0pEvqI5Ur96f6qd2JSYmBz/e3/0slPDQ4BWjPJsCKIEL
 qaXcIHAia6ChmmoLG8sCAgLTWA2O6ys1De5yG+K8IHCP2suNod2Q34Ka
X-Gm-Gg: AZFdTZcUwoFPguVU0y1nz657rxeAMeGJJysTzTPiqCkIp1bqF/EwjAGa6mx4FiCTgoW
 ZGvr054IE0/EdYc7SgxVDiwC9F3uGqZXliZym+MjL7RSSmWnDhLrnVVNs42/JuWc09g7U2GYBHb
 cIIYS5G1TFUmvymMG++VFGHoAisFfgYLHQ7IspPzGy0cFVLrlUAtVql8dGA+5frRhutsmhLm4K+
 2eeIRECmZGqFWxnhP/FhSa5MSsfuBnmc8rDU0YzhB+rOnSwa8AgfowI0zbnToGYk2jjKy5huLmV
 G4knMUKN6YtyIe98wcm4Hrj5YySAbKiAvO9N5zfe/qNoxeBuMjdYXqDh7uzXNlyGlE6xtiXu8W6
 LcmvKVN8khiI3oJc74GinbTVxEoSiJhRRcp6B+KedWHD3a3r9u/JmGGVvJccKs7IXBhm5Lu97kE
 iBTsoDppt7OuVttXP6UIOkfGn0bJWFok+ikfaLtKiIBfAW46xhLtjUosMuM3Y5dMl4lzLag9WMp
 4Y+o+HSmcplQ0JbbpB+m9Q9JBizFsbUC3fL3/LxHaV3L+gjP3VTFZV9F/dFy/VvnoT+OiCWK4+J
 h/5U3XWHdlyPOOTHfBFtsPpHKVnJjIWGLnNmqcJo+EDgTsW2HfjgX/Z9mVOxVxodWOAzAqOmMRu
 FS8OiXAitq9i51ORxzbJd5OLMNAezJSc=
X-Received: by 2002:a05:6a00:44c5:b0:88d:3f61:20f3 with SMTP id
 d2e1a72fcca58-8c87d519a1dmr28988124b3a.54.1796047241517; 
 Mon, 30 Nov 2026 06:00:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:38 +0000
Subject: [PATCH 4/7] hw/i2c/microbit_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
microbit_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/microbit_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/microbit_i2c.c b/hw/i2c/microbit_i2c.c
index d9689b6..c700d2c 100644
--- a/hw/i2c/microbit_i2c.c
+++ b/hw/i2c/microbit_i2c.c
@@ -92,9 +92,9 @@ static const VMStateDescription microbit_i2c_vmstate = {
     },
 };
 
-static void microbit_i2c_reset(DeviceState *dev)
+static void microbit_i2c_reset_hold(Object *obj, ResetType type)
 {
-    MicrobitI2CState *s = MICROBIT_I2C(dev);
+    MicrobitI2CState *s = MICROBIT_I2C(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     s->read_idx = 0;
@@ -113,9 +113,10 @@ static void microbit_i2c_realize(DeviceState *dev, Error **errp)
 static void microbit_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &microbit_i2c_vmstate;
-    device_class_set_legacy_reset(dc, microbit_i2c_reset);
+    rc->phases.hold = microbit_i2c_reset_hold;
     dc->realize = microbit_i2c_realize;
     dc->desc = "Microbit I2C controller";
 }

-- 
2.53.0


