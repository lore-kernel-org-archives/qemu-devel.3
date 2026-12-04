Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4405606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/37yDw1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLu9-00069Q-C2; Fri, 04 Dec 2026 00:32:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtk-0005x2-IQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:57 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0002TA-3j
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b413997581so404096a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362304; x=1796967104; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YW/ojGG7dKh+jfXFOIb853hxdLyXONVjPoGoMSi/4z8=;
 b=R/37yDw12SjoFXJvtYnjjivVMdgz1qeZ2s5XVAmkChYomuvEr114hI9lru+RyHBTzY
 YnXPHU5Foq9cndIQH1s4S0JhJ2T8mvAUAHN1oosmjdxmzy9FNT4q3Fyp/Ejfi4580Ktp
 c21lz9baaPeNPS2zv4TG5vmPGKy0auTt0lyae95G4bhRipknU5caCZpdE6xfl0h79KYo
 pSDjj+x/lwD590KypvtmxU+MvmkwYFe29DKLwG3ZzCkVMYRqTWmJ1BbfvYXoicHOe7JB
 0/3f3aEiZX/ZHp8FAlz0mKP84XKiX9tNF0aRvVY304w8ygWnljhEsoIRya7RUWdMbmoU
 TKOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362304; x=1796967104;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YW/ojGG7dKh+jfXFOIb853hxdLyXONVjPoGoMSi/4z8=;
 b=QuNt/hgU1BezCskfxMsWtFNDM+MR5mU/GBEE4Xu6iwX6vTXZhgbXAaQmbD4z9XwM0k
 O2af5xRSLhMLleONl97hERNx2pL4H7sn3twiGqAL9O6T3Y1sS0wdg8y6frzV5IRDyEaP
 jo4nh1BG1UIp+AFyjOygeC+yLLKgaQsJo+Z83cTa8UAOws/t38Xqcsg/urfVbTUxAZj9
 EK5Dl/tKlbFBpn2bKpEvL4G8DQL52dpBOVG9b8+xFjmXT63uM03Y3MuoxSgCAM/ZBk4b
 gHHgcavxbsYnLu38O5BEoZ1QXfO/Wm4hXiMKOgVgL5NJhJFkkUTqEhldh1NhLn36qR7l
 olUg==
X-Gm-Message-State: APuU4Z/DzNGh9L6SwSme6OjCQSq9+0D48WU7cvv9sLu7gRtRmxyKCCg0
 6vqzIfzNmJaOUxYzxdWamaEAA5a+TIo+wEW4NTA1ABJ4ze0rJZGRzN0P
X-Gm-Gg: AZFdTZfTd3AGMsFfWjo7z2nJy6yQq09rrFVHuKmqWfkUJUISsDE2Zvy01QLlJOsDRb6
 KQTpQ1Yb1VRYQOgQhaNk7TjfWpILUfOkdKtyLgUbP58GRRvbnB7PKC1E32g0dT9Fmt+47uuzh73
 RYE5BjxLMhXLLuOEEKfC/8dEpwYVpybIFG2FVkugfVF6pc3elSImk7yxWYANAFoMrcAYNaAjTpO
 zFK9oVu6a/krmP2YIPi3Z1U9QokXXpG8AVqN480IeqSoyoC2FE8geBZNYNEB/4uQ6z36E74ZNa6
 RkEZmEPcLHbnhtaR9t5k/kCzyaNmvXS43n2u7wXo5Wug5TP8cQ0np2ZxdXaw28waHdbCn8qLtGw
 HaRbrdscfPh37AKrJy/23JYu2B//w933STQEriFNfBjZcOxNhmCdFP05TMEM0VvhCMVuz13DgO4
 clhbXNQZ5RpxcS4d/uZnaQ0vQzUp8xa1l54bQhN2ucHzN1HlCS/OTscE9S0HyFzV9HvcDaJkoVF
 AQ1+8D2y0EP1uQy9Lkv6CwRvzk+G+w+43szq2PDvm5HLqCFsVwHIkVgwwEUmF4jKUD6KRLUMCTs
 TO17Y3UZgpShDwJjUlHGDBrP8Ax1AEb/jYdT+UP92CaxT8SkBGLamKClBGuE3+6yG4Okmro3b4G
 jM0FfGWxRWlgQktNbNxa5ae/zgihWLsg=
X-Received: by 2002:a17:90a:d44d:b0:3b0:9183:23ef with SMTP id
 98e67ed59e1d1-3b5e054f7a9mr811401a91.3.1796362303967; 
 Thu, 03 Dec 2026 21:31:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:41 +0000
Subject: [PATCH 2/7] hw/misc/stm32f2xx_syscfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-2-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/stm32f2xx_syscfg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32f2xx_syscfg.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/misc/stm32f2xx_syscfg.c b/hw/misc/stm32f2xx_syscfg.c
index d285896ea7..0bb64180b3 100644
--- a/hw/misc/stm32f2xx_syscfg.c
+++ b/hw/misc/stm32f2xx_syscfg.c
@@ -39,9 +39,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_syscfg_reset(DeviceState *dev)
+static void stm32f2xx_syscfg_hold_reset(Object *obj, ResetType type)
 {
-    STM32F2XXSyscfgState *s = STM32F2XX_SYSCFG(dev);
+    STM32F2XXSyscfgState *s = STM32F2XX_SYSCFG(obj);
 
     s->syscfg_memrmp = 0x00000000;
     s->syscfg_pmc = 0x00000000;
@@ -140,9 +140,9 @@ static void stm32f2xx_syscfg_init(Object *obj)
 
 static void stm32f2xx_syscfg_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_syscfg_reset);
+    rc->phases.hold = stm32f2xx_syscfg_hold_reset;
 }
 
 static const TypeInfo stm32f2xx_syscfg_info = {

-- 
2.53.0


