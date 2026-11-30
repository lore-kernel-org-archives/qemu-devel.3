Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298AA606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMngPfdy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1w0-0004Ba-Ec; Mon, 30 Nov 2026 09:00:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-00049e-1Q
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:42 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vr-00066D-CX
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:41 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so6248741b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047238; x=1796652038; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iAdIm+AqOw59tXby/44UW3ORsYVTq5yDAx0DVZ+81+8=;
 b=OMngPfdyvWM3AX2m68bxn+ftV27nHFoPumF95vQ4nojpOhO1Ay75nespchfCosJJDC
 UFQd2Ok3vtNB4K36hu/Yvne9FfLERph/c0foaToUj4//r3yQlZcZ0X9rSXXbYkhoGAJu
 CGPYQqVtrVWurIjpTWDoHUA3uh0yPszULGP2AZUAy7rUYdRvIxlcUCJFce/Czn5Yg9o8
 y7cmlMU4OTdcrnFYWsWh00herKARsAJ2Ws6E/irCuQOTuRNIl7i/neJXsFkgopA9guNM
 YpzIsRGIbT3j+IJfcnzkDkhDQhQVzu5Wf5wuVfNjzOurUAE7kAQIhsaE9DUNwGPzesVG
 HLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047238; x=1796652038;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iAdIm+AqOw59tXby/44UW3ORsYVTq5yDAx0DVZ+81+8=;
 b=HI7SyFjbrB2Q95j61LGXLm3c8K2KLpW/erAsgfdl/DRGGIaB6Zy523NatkoEJOD+T1
 rPmJZxfMWoQ1r6EVP/J9F9vtnqkVGX3grtRTmZFeLodxKkabaYNumRyMdUZLrVwwJoq/
 AAujv1mPWQfIZozF7aaF3BSxdFQp5qcDNNzwieuhDXxAdXuvMXuryfI36rJwYC35LlIk
 4xZtamV+hRggBXt71nMF8W5ztECQV7tIzOMZzE1dRfmwzUq3SoVabTzwJSmbMa+ZnWP+
 F5o+XnuMlvCxNzO0RVw1assHztQwHI5leoaVRxID0zSuLkRsuzVvf8fLl24wweYaB9Fl
 xuaA==
X-Gm-Message-State: APuU4Z8XD65NNbTVGDSjCSJ4QWWDgbupZPUQmU8wRlaP/mZOW2uIeMs4
 RlGkkK9+sPtJmfviNUa5SHS+zpoOV8c+KT4exEfafBXCJ25pe9Z7wh7u
X-Gm-Gg: AZFdTZepgQ8pk9QohBkOQZRl7sHB+20y/X/ZiGed2nLybHkEIDM1wdca/8Fl8Hxjv7F
 LUoGsEFOC93RWKPJUMJ+tVoiU8+GMSyV63Yw+1Z64s1CRN5hoH0mME81CuYKd5sk47G+Y0HwmmI
 TexKyx4/8s06WHdDnZdKA8dnw5ErqoVSwH8xUl9DfZHxjrOGKNoZvVbCshnOuMSdxrCqe3FfHgU
 rZ68cgVcbPo+cZbcjO7z7IbO+wgfn0qtWrZUMUr86mL88MG23LyTuKSMrCSiSNOkDYBMY0A1tKx
 JV8b4Jf2s24hPx4w4NdnpC+goVhLJtps+/pgO9XlNTq/bKk8vhO5yqgJeJLwBoKQ9YTPF4iKvrc
 FZ2kHvFdDXbNP/yoniTjATwQGAMYQtCs3CJoVQ12onJeHM8wJuV9c+F/tOIqXWhtrcsglh6LLb1
 pgSouigUxRKHwi+nOOTqmCu5BdQ8wm80orwLsZclfIf8pJdelmQLKGeUQBORviZMwWb4X+21zXj
 wGZtc74ElpOvMqpxUdgxAqpqbvxr634QpI5izSmNT+mlvaAyxdCP1y36jZwvZr7MM6BhRiTsvwn
 G7nD/SFoocQrQEUQlwzOhheMurS31GsW5fY4IfUrWUdKNKFL+pba5aU2Gq97IlzrER4BkQ/wYIb
 qTfagcz5/MjaMwOAz+DQyb69OekYJYYw=
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id
 d2e1a72fcca58-8c87bfa7f89mr33226458b3a.26.1796047237520; 
 Mon, 30 Nov 2026 06:00:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/i2c: Convert SysBus I2C controllers to Resettable
 interface
Date: Mon, 30 Nov 2026 14:00:34 +0000
Message-Id: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdukLVKMVzEs6PgDYwyaTiEmh
 LtbZfkt3ttIkQRK12qjhFVUXnOBO1XEUz+PMHIvJm99cK62RjybBEXOfXzCNC3bcDnXITJTid4
 Jg3z+w1t3WJf4AOffhfb9C7x8bk5yAAAA
X-Change-ID: 20261130-i2c-resettable-57c068436bcc
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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

Convert the SysBus I2C controllers in hw/i2c/ from the deprecated
device_class_set_legacy_reset() interface to the Resettable interface
(hold phase).

For controllers supporting software reset via MMIO registers, extract
a helper routine so the Resettable phase method is not called directly,
as required by docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/i2c/bcm2835_i2c: Convert to Resettable interface
      hw/i2c/exynos4210_i2c: Convert to Resettable interface
      hw/i2c/imx_i2c: Convert to Resettable interface
      hw/i2c/microbit_i2c: Convert to Resettable interface
      hw/i2c/mpc_i2c: Convert to Resettable interface
      hw/i2c/omap_i2c: Convert to Resettable interface
      hw/i2c/ppc4xx_i2c: Convert to Resettable interface

 hw/i2c/bcm2835_i2c.c    |  7 ++++---
 hw/i2c/exynos4210_i2c.c |  7 ++++---
 hw/i2c/imx_i2c.c        | 14 +++++++++-----
 hw/i2c/microbit_i2c.c   |  7 ++++---
 hw/i2c/mpc_i2c.c        | 14 +++++++++-----
 hw/i2c/omap_i2c.c       | 16 ++++++++++------
 hw/i2c/ppc4xx_i2c.c     | 15 +++++++++------
 7 files changed, 49 insertions(+), 31 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-i2c-resettable-57c068436bcc

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


