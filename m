Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F218606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er/s+BJh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYysE-0006zz-GA; Wed, 02 Dec 2026 23:56:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006ME-O2
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-00073g-Ck
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so6737935b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273737; x=1796878537; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DrulKuFeS3LH9lkOvro4pmLFqd2wFdgVZ6N8rXCEzOM=;
 b=er/s+BJhjRLLGkDxsUXw85G9CM+gDyt2zmZFCzI5GQGTcbyoPZnNZ9GprNhEs5VVGk
 1SeWE+elEMUsBoEiVLnp1+FXbcLon3aZkYm/4IemNTCCmFst4dOz2sW7lHKMN9wquBiK
 lweXVMTvoP9Gb9XG5YwF5aAjKou279CQtPLItWIjIkvpW0XsESvtsYioI6kgEgVnWOeO
 MgGGw7FaSZkrkKlVVQ7r3TXUT73gWP9nxd7C6IVJRERxmbsUrL660Q4VSli4bpm8xld/
 2LZB0PZcLXTWKuD8BSIpyeyeSaWOWWkyGMopbKx20YlCKf6cabwYP+qnAK0EcY+R2IJw
 8a9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273737; x=1796878537;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DrulKuFeS3LH9lkOvro4pmLFqd2wFdgVZ6N8rXCEzOM=;
 b=s82Ac0FHm1PQGx+slgLVuP4hbamhGveQNBU5jm9PJldqAed/tNj1kpOIBNOXKvhuiq
 d0rz8eHi4c2NHn+mBiWY8johnE4TsQopQxyLom6VZGgACCp2CDtHdqB7C2haiLSYyUca
 4//fRI7ryuMYcZI4psutDgYVquZG+jiKlbwIOkBl9fx/zFA46niwX6QTAZUClxvkj5Zj
 Luh1CWfEmLtLtJHlutQhM0aQaPweiN2ytyBAk/JYLh7qp+ZuQqcrY3gDMOXD5ZPdM9ks
 VK+ZeIUoCkxvnYG7lrmSw8CCOw+tv405DIDZFB0U/EfEiclvbrJjDGVHCW7uKyNtuo60
 r2bA==
X-Gm-Message-State: APuU4Z/GOleBreDwzrsVQks8trPhjsHnNK9A37WWgfIbmzmfEGb4mmi8
 qowdgRHrKEdypGExbVs/yFD+I8XPhY0lToCHfcaFz+p4VtEy9dV/yorW
X-Gm-Gg: AZFdTZfDIr+zRU2WY6yHn3oadUZhZYAnu2UaCzcZQRLrIu4oDyyhFuxppoAeRaI+mbk
 a0NEQyzc59k24cu86Noeoisna/2XYoiO40lKsSWebHcXvFGOs9vtMONIiznUPkkmmnJiKEF7JS1
 LpZ3Bd2/RUQmn/NRNbjHvHAxCvda6h0baCOJuzFl3ySwO7amdrAxGQmroCuZuwvg1p4XCHtvMu+
 Ze0jGzSryGhNSIrTb0NjWqQdUe6/ZYtEQs23EYnZY4qldjeXNskgMDqz9DBHJxQ2NwZIX28D05Z
 tG9nHqnj3zZUk3VWYGHfS3P5GEQ3Chio0zZXMnMwXiMQek/kRxo4r/T7ZpORTE02tcRDgdVXW03
 7HzZ53YiUOJq9jkTkxDdRNOmKlP8+6TY/pJ5cvAgYReX4wJPz/PobDxtqBFPQ3AkNm+y/p6gZMQ
 JfDdgEiLwwwIy1AOcVomBR6adiqKdZK9AISy90qQ9pcNfjR0IdDuP4LCFNimi/TiY889UiEu3Tm
 zqmPEZb3SmjRwzHKklJkG+5Nwurr0YZh7TLsYNu20IrMB7CaEprnDq4vu877e7YEsi+mbR5+KA+
 GpzUEd5dBAIFzOZxnvfqF4dtcKQMHwTQ5gYpyAzYDEL7+G9MaqgOFbm2YMukv0xvlzENt2c5j0n
 6zUmopnDP/H0qQmJ4nMOnKcP8aKLhEmQ=
X-Received: by 2002:a05:6300:2288:b0:3e2:95fb:8d03 with SMTP id
 adf61e73a8af0-4014dd60233mr42123639637.69.1796273737133; 
 Wed, 02 Dec 2026 20:55:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:34 +0000
Subject: [PATCH 13/13] hw/timer/stm32f2xx_timer: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-13-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Convert stm32f2xx_timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/stm32f2xx_timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/stm32f2xx_timer.c b/hw/timer/stm32f2xx_timer.c
index 09c30f7af1..3a4de0ccdb 100644
--- a/hw/timer/stm32f2xx_timer.c
+++ b/hw/timer/stm32f2xx_timer.c
@@ -111,9 +111,9 @@ static void stm32f2xx_timer_set_alarm(STM32F2XXTimerState *s, int64_t now)
     DB_PRINT("Wait Time: %" PRId64 " ticks\n", hit_time);
 }
 
-static void stm32f2xx_timer_reset(DeviceState *dev)
+static void stm32f2xx_timer_hold_reset(Object *obj, ResetType type)
 {
-    STM32F2XXTimerState *s = STM32F2XXTIMER(dev);
+    STM32F2XXTimerState *s = STM32F2XXTIMER(obj);
     int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
 
     s->tim_cr1 = 0;
@@ -360,8 +360,9 @@ static void stm32f2xx_timer_realize(DeviceState *dev, Error **errp)
 static void stm32f2xx_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_timer_reset);
+    rc->phases.hold = stm32f2xx_timer_hold_reset;
     device_class_set_props(dc, stm32f2xx_timer_properties);
     dc->vmsd = &vmstate_stm32f2xx_timer;
     dc->realize = stm32f2xx_timer_realize;

-- 
2.53.0


