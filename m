Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F529606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BluExhBE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgv3-0006j0-Ne; Wed, 02 Dec 2026 04:46:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguP-0006Tx-CC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:54 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguH-0004vm-EI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:49 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso2041434a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204744; x=1796809544; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3j3ntc9EV5dXrxGfqXHNQDsTcz/dV2j9CddmknBeL4E=;
 b=BluExhBEMzlUE5shFCvYnu97Y2cmAxeWwxGhNrPYEYaER8ratxVBsWba+I++PXM4Y7
 W8WpOHTlLnioC1aoN3TiYl2zD0aTyNP+0JfuB8h5A7Sn5jE9riSVbpVbNBhd2r8IwyNQ
 tYTVq/G5PEgc/KakoGFopwLhkvZgaHUOwzIi4eKZKiRuBY1bpU5POEU/DnfFjgYYln7L
 HxxLCTFNzNJweSoHXaRuFXdk+jT4m4vQyesnZBVd/zttQz/3duhrjFFIXLUl8HOulZYv
 o/WEIvPsttZLfIYvVb1896MUEajXbsqbzPorgCI+/Ilbt8ubw2yHQ2VbLX2h0G2XCJJH
 TSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204744; x=1796809544;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3j3ntc9EV5dXrxGfqXHNQDsTcz/dV2j9CddmknBeL4E=;
 b=XPIGA7IyIjcfwop6R2UCfArpNAZwmUyYpV+g1gqtMMnnQMCPUJlzoZIzpH/sTSvy5k
 WS3AVsiGyA9oCzxqeW6LE3g+f927u9xgldXjybpDW4EXiZgQXexiCuqJNGC30d22WwbR
 t7MsthkFDFmzcdSjyiHwASLNhOZQZpRJpb2ZPkZI0t/o/W0xFs+DrFrEqMrRP+yiI2qQ
 Gcx70cqeoT7hD2IcMA3TSg95GaOWNd5c7dbL3vCfw/1/hyj1qG4zwz5Jx+0DVvyRq1tE
 PNa8J0nZouX5BZYNa9mtK4PwuWfKOvSFoBt4Aq5lReYNi5oUyC3WPXNvOCgPCjz6nL9+
 nInA==
X-Gm-Message-State: APuU4Z85lWaoNn8/aoV+lYm2qlfJrBn2L+g+dIFDwTzwGLoAUxGbsyin
 6qg989Ddwu9gMEbc8T+YmhMMuzgjNz/3cKq7E3TSHXpbvodCTOiiGab4
X-Gm-Gg: AZFdTZfDhfX31xI+qcABOfeETDJcuyKbmcncKffYzoooMi68zjZhjIwzYhD4ip1dkRn
 +/B35tM4TP9hNrKLa1nAzMcRNLjg58hAbSZdJE+SMp2P1sEeimi0B+1IfY382lUW6AEq3os2FPw
 RwUTwTJ1lKmAuyqSEthtJqcAKsEU5MkpGNa483/TOUn2P64jhWNyfgbjVMTcD0+UU/vCX0mCtaq
 66EXWZSq/dgESEU3+g5aCnDDG6BY9tyAQrPlHBcWOfkZX/6/NsDPgM9vvezxoS55bJ5l8h6IRuf
 e/6gsbR3HNxmIyDFGiwdebE9XaZwURkiMeMP0CgQUDpeCAz9SvZ9DY0JWlggJseMjmZk+GYaU4g
 VZAMmGQOdfEFaIOijo9P3RVF3i9syYIZwVQxjWCqJ53vax41pkDsnivUZBgctqIaUujSHt8//Ot
 Gpk4Z8WMidIiF3FTNtXbCtI3FQKXaw5I8DhbUEtXD8NkPClSFHYb51b/dhhb4CTJPGt45otbFY4
 ePVLr0Q+7qWWSgV9R8sHm+HEVUcO44/hmbZfJEAWKylMchMPmAFD5uWeGwRliC7u4rAp2qVu4l0
 PX0GL7y+pEHxtN2ON1+eQP5rCHIz9bko5JU1mZWeOkdt+wJshH2A4G1j5y6kcCMJjyBaPLmGE2h
 VX+L9EfwVqrYqm6cIBtmdXpPHKtmmius=
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b41c8d47a1mr40017302a91.15.1796204743639; 
 Wed, 02 Dec 2026 01:45:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:23 +0000
Subject: [PATCH 05/10] hw/char/exynos4210_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-5-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
exynos4210_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/exynos4210_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/exynos4210_uart.c b/hw/char/exynos4210_uart.c
index 9d18251..5cebad8 100644
--- a/hw/char/exynos4210_uart.c
+++ b/hw/char/exynos4210_uart.c
@@ -556,9 +556,9 @@ static void exynos4210_uart_event(void *opaque, QEMUChrEvent event)
 }
 
 
-static void exynos4210_uart_reset(DeviceState *dev)
+static void exynos4210_uart_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210UartState *s = EXYNOS4210_UART(dev);
+    Exynos4210UartState *s = EXYNOS4210_UART(obj);
     int i;
 
     for (i = 0; i < ARRAY_SIZE(exynos4210_uart_regs); i++) {
@@ -661,9 +661,10 @@ static const Property exynos4210_uart_properties[] = {
 static void exynos4210_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = exynos4210_uart_realize;
-    device_class_set_legacy_reset(dc, exynos4210_uart_reset);
+    rc->phases.hold = exynos4210_uart_reset_hold;
     device_class_set_props(dc, exynos4210_uart_properties);
     dc->vmsd = &vmstate_exynos4210_uart;
 }

-- 
2.53.0


