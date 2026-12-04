Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B03606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9Z9a78Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLto-0005yR-81; Fri, 04 Dec 2026 00:32:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLte-0005uS-04
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:52 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtY-0002Nn-Tz
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:47 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so376655a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362303; x=1796967103; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lKqvw8/oNsNLQxcaS3LTd9SXGWDpmWnYGJ3hiZdpKKw=;
 b=D9Z9a78Yi8SVDgSiIp+syHa5K0umNjl1m6DNHnDT2PerwvxvaLuPGZ6uTTmCXCooLf
 RqH0t6kEG2PYv7im3cVbVF5m+IwsoaCcNzueAC1oJnPw6l17U+lsxLlcvV8OlJlStISB
 sM51W8xTEqif/4Q/wNwhF+nL4YTfMpSEMjtmzgSUqwogJBnwlknZGJek0Oz2VjRWOdRA
 O1NVmy4KwKFTblW11jtuxxRzUcT4HPhpFoZmAibFNyoFjdzDtXLju54zi6SI3CUez9pJ
 RggdI4vW8IAEdU8gcH34ceZJXgpgHvNn2e/s6z3rbm9JXIfG9Szd2MtvPtpLiwgUVRJv
 vbYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362303; x=1796967103;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lKqvw8/oNsNLQxcaS3LTd9SXGWDpmWnYGJ3hiZdpKKw=;
 b=cOWrnII37+jdfaRYURIqzFp171G77a095TRu3/RTN5/s9RXAmDweFnFgVALIT4mzP+
 0EMv4JxW6L8EtTRz6OKR2DRfdlhuVtAoEUz8V3g0aofC8EzJivYVh6E1fAbnLUzytHCk
 YOHy5lteaqI+ixNCyN4GriHDZDHU+Y4wdHqFd1nHri6VeVmtli/S0ae/rxICNsMHhWGN
 c1lJA2GPJR92zswqOi3K3SagEOBI2Mo1CiqDTndB2nTwDtmAyt3INsXlZysS4XcznDki
 drG46ssVJvjyiHP582co7T1xid6otYgctvKdLe5BXBpzlKA4BjvbcV8NFrrAkaZCX5FK
 9QzQ==
X-Gm-Message-State: APuU4Z/SvDJkZoVyHZcQJJPqxpQToyptryNJahJohlAQFhgr+6ylcx55
 NllqWFHGTOdRkBM4OSSlqsViMhV4gMr+1539rofCJCalBnmChStmz2PN
X-Gm-Gg: AZFdTZdAtC6J+BoOp8VsfQWjxNJqiGJviotQLMcz7QT8lreCJcxgmd9rw5T51T/cV0/
 yay+uysTD/UUOtB+9mHkc6hmK5ne5eIqA3kntqoEH9AHp1pNBqN2LzLjBDSZpeixH6EiTe6rz+s
 h9kYeHcNPHXDMRnBbEUjgjgEfE44tbbVjFNd9fr/QGQLCMooJuxib1GUe/wWrdLaHppcqZBm/yi
 khqb/QldXOYNAetA0XFhi145vTPkV7LlyCXdnKRDQB0RrFMDX5x9tVG9hYj9ivyR3VMP9QG4CfA
 lKSwsLLZkY2abujnv5TFCKCcVaZUlyD3cAdla4Aa5ym5amBYhrtieppOCBtgt/naLG0In/INsU1
 2wKjl5H/x/ah2CKfUHsf1vcYU4ceLRU4A4FMDaVj0K32umC2Pw8L6/y0AJZM8VIhM6Mx5ULEjOs
 bfQKBo5tR/us4KvcCjmJvZgiXqlxovN7eKo7KXxDZIQ1I4CyT7iordxfMit+2NfWYR7AQJH6eyV
 Xv+eq+Ln0+fBJVR2euaJ8/Ns+She0b/ZqPzO84ZTJWS26LIDN4khFeQT9ejj5xpUy8nxY2AduA8
 Lg9B44lSGkByzjesgncnlUFK1R3V2AC6N1jYDYykD6ZnGXqOHI2BctTuYkWGUMI63EPHBQm+ePY
 PZI1Hjw6Yz2/LpD1Ajj17LSqtgRgX0fQ=
X-Received: by 2002:a17:90b:3bcb:b0:3b5:dd3e:91a5 with SMTP id
 98e67ed59e1d1-3b5e067ec1bmr744435a91.33.1796362303205; 
 Thu, 03 Dec 2026 21:31:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:40 +0000
Subject: [PATCH 1/7] hw/misc/stm32_rcc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-1-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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

Convert hw/misc/stm32_rcc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32_rcc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/stm32_rcc.c b/hw/misc/stm32_rcc.c
index 814c5ea3b0..9b7e28acde 100644
--- a/hw/misc/stm32_rcc.c
+++ b/hw/misc/stm32_rcc.c
@@ -29,9 +29,9 @@
 #include "migration/vmstate.h"
 #include "hw/misc/stm32_rcc.h"
 
-static void stm32_rcc_reset(DeviceState *dev)
+static void stm32_rcc_hold_reset(Object *obj, ResetType type)
 {
-    STM32RccState *s = STM32_RCC(dev);
+    STM32RccState *s = STM32_RCC(obj);
 
     for (int i = 0; i < STM32_RCC_NREGS; i++) {
         s->regs[i] = 0;
@@ -183,9 +183,10 @@ static const VMStateDescription vmstate_stm32_rcc = {
 static void stm32_rcc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_stm32_rcc;
-    device_class_set_legacy_reset(dc, stm32_rcc_reset);
+    rc->phases.hold = stm32_rcc_hold_reset;
 }
 
 static const TypeInfo stm32_rcc_info = {

-- 
2.53.0


