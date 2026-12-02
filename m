Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA050606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh8oUc2I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYflu-0002mD-1x; Wed, 02 Dec 2026 03:33:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflH-0002Z2-Ee
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:24 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflC-0001C1-H6
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:21 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so7211057a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200334; x=1796805134; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t4tgij6iHUH9vcQ89wPSdguk8ewH8fg1KtJb0rBuzCA=;
 b=yh8oUc2Ip+KPzvgM38UHB7oBEl3YtXpS6hCEo6w5B232Z9lyDE5zqrkwf6J88suvF0
 70Vzj+nXdBaiRhwrLs08uv9i88LFCWJjLwJq3gVu5FIUuR0CtSYPZC5IWy0nQegO714v
 wQC6c5j9qAv88nDUh9b0Org36CT+brkqTfcRnlZ2sAzYwrJlyJzKOEdg51ZTDBOVIu4H
 dNNy06BA+3h5eca1gAuX9roy7tqRsiPXfcNrBaCM+ScDzUkWnToeHnB8o6X/H6TJjMq0
 aTTehEk4ffktrpgmU24ybl6Ev02PYzQyB3gym6R86MdAtHf9QmzIVkrkLSoLQQUVArov
 I6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200334; x=1796805134;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t4tgij6iHUH9vcQ89wPSdguk8ewH8fg1KtJb0rBuzCA=;
 b=o6OUXAqTVgmPNRMoiQ2k2iVZG3gV91vsp+A/dFecNxaxoLa5kOCO2Hnkue0mmW8aKv
 F6lKsDJohqw1wzr/cQc7P8kafLc+p7hnhVk//pmKhNr171ZY1G0Yk2RccDFdhgDoa3lJ
 9zNPWGNSd/u6YLi9odkRFXcfEwXgb359q8OPKfUNB/le4YWt3Yky4FKglQ64p6mIFdtM
 TmTODk08sgTvqair57VgqwpvdqDuIKqhLcgACt3zlk3W7ngYYCWLJNR0ZCBP6CjtC/t6
 tDwNa5LVilInURwZFz82q5Y/HD7e1oviXT6jEh4/cW2N7WkWb/Pdib1wBGBjrqL/newx
 pOEg==
X-Gm-Message-State: APuU4Z8YI4xRQT4L1vwpwscg1FXiV8SyQlWYOWUE1CYYYwrdQive++oW
 BCxCmHcxUC0OkHYFooBkZYHavCZwSrn/ORTjPx6YSc95/mgaJkaCfl92
X-Gm-Gg: AZFdTZfAZFTQPAhePUX2YnqObt2ceOy8C19BSxQaGlbkqovO6S9tynF6snaW30F7Wdl
 UVlr64pZDtJMC/C2c2d3KaGBPl43KpwEFqIiFjZpNnvHAU2gsfe2kpURXcpPf1N9hSInVuvuRLc
 zd4GhbDRiflWb+Pm3DJiS2GzHY/sE7fxUNBJipgFOj0roOu1LJwE1LxhKa2brzM5gB6HE04M80C
 NK/KWrGCPr5aFEzkK2OPgvdhbtBAaCZVdRvuW1HdYNN40e11bMZMqOEQibcppKRsulxOVEKL/Ph
 BzaeqApKFQKK/S/8GDXN6MupXqnJNw6pAYg1t9/8QEr1fiUGEmgOa7KSxJCt2tsOgMkzdStXW2d
 TB3mR6e8hvZJ87L1Jc9CIINc4Fg8xMbbTyl3zQCoKz/KE38UNyfxeeRltaRf/izpQAO5R0gIQll
 r4gyHCFS4P9tY6WYOzitCoWYL8Mafz8Gb+W2Q7K2qz/JA5JcWiZw643ba6fbwVVCR8UtdNbmxW5
 RB35lgPwreLv/FtJvC/qa5EMFB3zqt8zCLFDJDEbKXjRuh1TNGgfUeJfzxVz9P874AdhxkIhfo6
 zO/BYE62dMNuHoPiRM4JIs9gDhDZNM8txy2YCrC+u8OMXUIxUGftS6C9Uoy69mvzxJDFVd6EOuj
 0TgtB4woQdRA6JJM7cHOV0dvJ2puMrgw=
X-Received: by 2002:a17:90b:248e:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3b509a2c972mr17246592a91.67.1796200334225; 
 Wed, 02 Dec 2026 00:32:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/12] hw/gpio: Convert GPIO devices to Resettable
 interface
Date: Wed, 02 Dec 2026 08:32:08 +0000
Message-Id: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQpAQBTF8VfRXZsan8mryMJwcCU0d0jJuxtsT
 v0W53+RwDKEyuAii4OF18UjCgNqx2YZoLjzpljHeeRHDRuvykLgXGNmqLTojE6gsyJLyb82i57
 Pr1jVv2U3E1r3Zui+H8u1c3NzAAAA
X-Change-ID: 20261202-gpio-resettable-48db03e05854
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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

Convert all remaining GPIO device models in hw/gpio away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (12):
      hw/gpio/allwinner-gpio: Convert to Resettable interface
      hw/gpio/bcm2835_gpio: Convert to Resettable interface
      hw/gpio/bcm2838_gpio: Convert to Resettable interface
      hw/gpio/cadence_gpio: Convert to Resettable interface
      hw/gpio/gpio_key: Convert to Resettable interface
      hw/gpio/imx_gpio: Convert to Resettable interface
      hw/gpio/mpc8xxx: Convert to Resettable interface
      hw/gpio/nrf51_gpio: Convert to Resettable interface
      hw/gpio/omap_gpio: Convert to Resettable interface
      hw/gpio/pca9554: Convert to Resettable interface
      hw/gpio/pcf8574: Convert to Resettable interface
      hw/gpio/sifive_gpio: Convert to Resettable interface

 hw/gpio/allwinner-gpio.c | 7 ++++---
 hw/gpio/bcm2835_gpio.c   | 7 ++++---
 hw/gpio/bcm2838_gpio.c   | 7 ++++---
 hw/gpio/cadence_gpio.c   | 7 ++++---
 hw/gpio/gpio_key.c       | 7 ++++---
 hw/gpio/imx_gpio.c       | 7 ++++---
 hw/gpio/mpc8xxx.c        | 7 ++++---
 hw/gpio/nrf51_gpio.c     | 7 ++++---
 hw/gpio/omap_gpio.c      | 7 ++++---
 hw/gpio/pca9554.c        | 7 ++++---
 hw/gpio/pcf8574.c        | 7 ++++---
 hw/gpio/sifive_gpio.c    | 7 ++++---
 12 files changed, 48 insertions(+), 36 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-gpio-resettable-48db03e05854

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


