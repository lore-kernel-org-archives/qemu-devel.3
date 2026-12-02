Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7FB606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbvhyMDa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYguz-0006gJ-2a; Wed, 02 Dec 2026 04:46:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0006YL-BH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguN-00056v-JQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:54 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cde5a7d7849so5580755a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204746; x=1796809546; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XuW6LoUigzQ4mCfZBXTSjJPQadRBiDTLauGH61uroT4=;
 b=sbvhyMDaEzdJf9lUUMRTYBmGcXnkKeD58bkwXMfZsHMjSh9/AKKlcND3adrDaUcxO/
 0aV7rT2aKgTuCVJJReIHRnZvrePZdOxh5jbzp4wQWjw+1lDSGl7drOr+FqX0CUtBKOqx
 rIK83ZY6rw219wbikPvMQOmzReOZiPATbOxwH5NtGK8mpJIu33RQoDJYe5oLI73F3HOW
 u65IhZC/1j2VZsFrvn0PS4a8M6bqjzSFVOyqT8vUzYNZhEyUJLb3GHRbN8lZQJ0C7FiY
 F78sgsE3TQQBbhx+T7mzcSL8WzUMAsguYLmRls6vu8BPRRT3IFDjfnLHbcF5+7pWycjH
 S5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204746; x=1796809546;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XuW6LoUigzQ4mCfZBXTSjJPQadRBiDTLauGH61uroT4=;
 b=naSYnSmVjNW6lGUIqroYnpNPlG7oHIvj5qMPqPoP8Td6Vre9z6G2bQDshY0E0ro9uP
 5OExqTzPqPZba2KiaByrO+/IyiIzD0Rw+gzy10RBjccKC20AioBv3HCorPT8R5K6TDaB
 9SgpjjIkB9f9PuWk72rbyWrOpgQC+eOcF8lQ99u0SgBf1pmO/8cRd+zAxRiSEUQOdvXy
 8nfpjDPxfnGxUAPjX0Hl3zoTowRUqu++bCYjeHAfjD/5yKh9yggk5lzmL2sctU36AVDg
 kO4LfCwYaBcTcZ6nXlzCJDpq5iHXwPZyiBE1z/3VwGmx/aRtbFqZEfjEuG0McMTjIUpX
 89Yg==
X-Gm-Message-State: APuU4Z9LTRTmLAORbjHKPsXB8BaKe4Lqps6U0K2HpDmKYDdRDJiMZHVP
 cqK+6Rol9lJvvPhahHsBcfGgAyFibUTu1WD/L620ARnU+MC3u0r8xr7N
X-Gm-Gg: AZFdTZcO84vgcWB1e9C8Hdi+HiqwK5aoTfumxa/UBp817mQZmFlwifMD8J2vWpeXOxe
 EeNeFsFOHROIh186ciDnVLjKSWe/ikhoVZ+IBgvH7GBymNClMaN65v8drwFh/WK3zJxsyJV6vv+
 L1K/lNuKIXJ/Qk7KOYfCPKv4IZyQiLulIpNvuYbbyUA3bCB0GAEqf78VE3IJNyWHJkAujfyqyiT
 7NVWZ7Km1DiLXlku3287XHujG0s/oaesKUfnfQJS2FsR89bF9PN296Pq4m7ZViC13pB5xCILI3g
 ZqrvIMrUZfV2d9Y7tNzZR7vrTLJN4tXpTRU0o1YKdSiMkkd7j1VjKmlhmmCopZoyxZ91zJo8MpH
 JDl358OQXH3/bj0vVsvHm1nIpr4Lo7QDzVZkGkimiN9RuWkLAVh3tXBwqjERCwlfFbsSIinAPAv
 r72UA1m/aQsml3O+6ABNJfsEsfokU3UzpmrZgh2v0y9/oWXjSSlmYKzRL7hpTejS6tNUUHqfyrw
 TfIgge56jn4HH1Ky2ZMOPV15curJlgMSNUevrS7pS+1DdQBAstw20cv+BxTcH6iUg8gS482eYYl
 LOcmKUXze83RH9FO68R5iWlGxhzL2+pFOmfFt2BP6Ximm4ng84rkYRIqpZVX7n4ZjkphTbnB9+E
 fi+oi0NP8un1TojAfl5Hz2x/Y5V5U0IWgdcWR4IRyRbiIMoNEQwkr
X-Received: by 2002:a17:90a:d2c6:b0:3ac:4e18:237c with SMTP id
 98e67ed59e1d1-3b41c57565emr46511797a91.0.1796204745711; 
 Wed, 02 Dec 2026 01:45:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:25 +0000
Subject: [PATCH 07/10] hw/char/grlib_apbuart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-7-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
grlib_apbuart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/grlib_apbuart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/grlib_apbuart.c b/hw/char/grlib_apbuart.c
index d828c3f..8691206 100644
--- a/hw/char/grlib_apbuart.c
+++ b/hw/char/grlib_apbuart.c
@@ -264,9 +264,9 @@ static void grlib_apbuart_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &uart->iomem);
 }
 
-static void grlib_apbuart_reset(DeviceState *d)
+static void grlib_apbuart_reset_hold(Object *obj, ResetType type)
 {
-    UART *uart = GRLIB_APB_UART(d);
+    UART *uart = GRLIB_APB_UART(obj);
 
     /* Transmitter FIFO and shift registers are always empty in QEMU */
     uart->status =  UART_TRANSMIT_FIFO_EMPTY | UART_TRANSMIT_SHIFT_EMPTY;
@@ -284,9 +284,10 @@ static const Property grlib_apbuart_properties[] = {
 static void grlib_apbuart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = grlib_apbuart_realize;
-    device_class_set_legacy_reset(dc, grlib_apbuart_reset);
+    rc->phases.hold = grlib_apbuart_reset_hold;
     device_class_set_props(dc, grlib_apbuart_properties);
 }
 

-- 
2.53.0


