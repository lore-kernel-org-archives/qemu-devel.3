Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBF5606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPs2JbuV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLtu-000600-31; Fri, 04 Dec 2026 00:32:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtl-0005x8-Kt
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:58 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0002gY-6Z
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:57 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so265983b3a.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362306; x=1796967106; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUvWh4kf9P/P3tQ83O3JLr6Q4IwMHa39AuEdadWLFko=;
 b=MPs2JbuVnZjzVQbSZOsHBPtXnipciSmTWrZmKDvmGeDyOWDaeLBqTZAy9ce91/Sh8b
 EznYF6yuFFgAEfB88sw+nc3Bq456IePT4wGHydgJAhIvvHZF4pwXAGL6deigXv5tG01M
 PYc1kz0Znb7ccmOh0eQl2rfEf8WLei6YHczdMCf1rpFmAh7YQTR1uYeeG7dEnIfU+UoF
 rBQzgWxQIhtxhL1xxRNcEg3e8QqhhcmwAKXbgVfqrlPWSKINzmfnRfAOV4PHi3msMxTV
 5zaLxwBHubq5AjfGI9ZY8NkzdTZGUDFY3XKlgqzEkXB+3YySPRzxkYzAEM6hdxxEbKvl
 ycoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362306; x=1796967106;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jUvWh4kf9P/P3tQ83O3JLr6Q4IwMHa39AuEdadWLFko=;
 b=VdR1aJlxWEtt2h3BbKEPNSEeeYIZ4H2JC89MP9lg9ToTmi5JhnKRlE6ZIOHIcb7jBp
 xN02yePCmSjcZxideRJ9Lk/KSim7nvsL5Qxxe+B/iMqv+ihzgCXbKZljiG4Q5A9HBGDu
 MXZorKE5qC2ytNcVkSC9LoG331lZEEeiy6bciIby1IffsDz2uXCwGsy84WYVQHS4NuSV
 oLL3ErDeuzOghgIuAWBHqdG8u883Q7pA7lkxyNWwEI4CXsKx9hlkgkUwTuRD8eBLuHr5
 867v12VLwXkpnLaM1ThgC1CdsX8kswvcCuboSd9oZ9bpVjKsLun3RRs2ipxE3vPMeBQL
 44Bg==
X-Gm-Message-State: APuU4Z8Q8PiYVBrkQGPhAO8now3VHU/lZj91m4tXLnGBCKCpIFwAQtdk
 nQNsy6Em08rSQsOsxhXqHpKMrdhyXe7lZMYR/xH9v/4zb8bMETp0lGbP
X-Gm-Gg: AZFdTZcvTr9B6p3TXPE7PgoF78E1fL+24zI7UWAGUiZht+fUkbipi56OtU6YljggggH
 MrNoRh5LscL9g+DHmxR9Vvsycru09jhCn32QFy8vxaFprUvtVlWBxMZuwktNXNQgMm21TtrQycn
 PWUkCE98cvISQ1rLf176d8NNMFw1kG0H3ns11OV6x41GIxZir0g6FqdruPbybhpQLeODznQ8jN8
 CCkrY9f0nQMouUkx6/QsR2eAqY7t490mXhU2snsdof6/FvfTVMvXn4UR+mkn98131oZKX8J6Nl+
 RpwC6msk4LBXMCHyNWe1Qmg6DzOe9b6170y2AIxVEJTFNTYbVT/02lXQS+r6ucqxW/a3z9e/YUm
 /R6O6iMeF+6B3UfhAm7tw5iHon9LGED1oOWLz0ylklsSJoywCtI4oBpM1naFPjc3RqKsjOMsrGr
 TGMDEgLA3K58PzwGSKRbJWvMFNi51RvpM/vN8IT/zoxoDlaqyJV6+FtU5IAo6wbGyYYySBErmLs
 QbPvt6W9jljYAIFsIyFrbkUzxAxEm9WJX/g0TuCPqxBylNGJ6r9Zl7ZfB63Rs+b4eHIExZDMwOW
 BgHja9dizI27vWp0sba8sNlbmnU8QAwYhtBXnLcpMtmawhwuzV3I0lr6lyo1AUyYMM0uCjJSE6G
 zMjjdNh35FJx6OnnvS3U2UK9fu53nDxiFmIukB+6pnfLYx6gusHed
X-Received: by 2002:a17:90b:3c43:b0:3b3:b632:7f2b with SMTP id
 98e67ed59e1d1-3b5e06986cfmr727254a91.51.1796362306343; 
 Thu, 03 Dec 2026 21:31:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:44 +0000
Subject: [PATCH 5/7] hw/misc/exynos4210_clk: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-5-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/exynos4210_clk.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/exynos4210_clk.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/exynos4210_clk.c b/hw/misc/exynos4210_clk.c
index e752679219..6d320c1fda 100644
--- a/hw/misc/exynos4210_clk.c
+++ b/hw/misc/exynos4210_clk.c
@@ -109,9 +109,9 @@ static const MemoryRegionOps exynos4210_clk_ops = {
     }
 };
 
-static void exynos4210_clk_reset(DeviceState *dev)
+static void exynos4210_clk_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210ClkState *s = EXYNOS4210_CLK(dev);
+    Exynos4210ClkState *s = EXYNOS4210_CLK(obj);
     unsigned int i;
 
     /* Set default values for registers */
@@ -144,8 +144,9 @@ static const VMStateDescription exynos4210_clk_vmstate = {
 static void exynos4210_clk_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_clk_reset);
+    rc->phases.hold = exynos4210_clk_hold_reset;
     dc->vmsd = &exynos4210_clk_vmstate;
 }
 

-- 
2.53.0


