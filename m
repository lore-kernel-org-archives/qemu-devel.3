Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B22606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEj8/f0Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLtz-00061x-RN; Fri, 04 Dec 2026 00:32:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0005vb-R5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:54 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtd-0002W8-P2
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:53 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0634667aaso9915405ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362305; x=1796967105; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bNVesidpNArGpJPAII4ZWOUB8KmqV4cJxgjNqa5kmV4=;
 b=WEj8/f0Zkx+maK0dBePK9BjIKIVWo7X58v2aJt0SIrkFsT0KiB6fFc89QXCKR1Bhrj
 9bbk8tijztosl2Z88qokR8YVYCTRM3QNLqXIwpVN/fG1lbkEr07OMfg+KkqAVL8fijUF
 ZA/sdh4O7ErDI7/+m2iJPRDyinZgK6I6J1YSplz2Eh0qdHZG0Va+IsCTzIOD3u84pIK4
 jUvu3Sta7nT8/dKMZif2OkBHiVfsBtYvFYUAnjQ7uyCPYxWrblCIQh8Qu+V7thAIJbWG
 9bC6bL2qNK+pJoyxSg6WT5u4VdGHcybqXQxROY9iuX0EKCCITL8SxJ8doeF5jpXTgg1+
 9nOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362305; x=1796967105;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bNVesidpNArGpJPAII4ZWOUB8KmqV4cJxgjNqa5kmV4=;
 b=XlZvJrwZ3O0NlQXmADKVC6PaFBb6WCqI+3ailmAlIMgiWtBN5badiMW50RJd4XnmM9
 IITXWY9ZSkBujoURjm819PDJ0+SPUJWuBesRnp4zkaa28IK57QO29z3jF2hn9JD0M4sF
 9uXiZND6Uf2nj9+g73aCp0ao/HolNoiyn7l+phYqAG1IL0zj2e6mE8ePp2Y8cCllNZE9
 +Q749UxFYORLnYayubGjulUPCWiV+uJkYSRLF0vWcXxx1nBu28mz1rlIn6h0mDte19Je
 gFF1bvf84WBBZsAcYvl1t3sdMtpxeLeH0aVWu1BSnngussrbM2L4ELQJY3y8YlZiz7sh
 8Dgg==
X-Gm-Message-State: APuU4Z/AcnTVNwAfn/8FG9ai7dNpNp6GDmtQuCLyKbcj7D7F4dXtR6OG
 bX0RPBkyYqB+S4FMtY7FhFL4tejaxVHj/0u2ZLPnlvaccDJ8mkrwEWPi
X-Gm-Gg: AZFdTZc/39bANgtRHmBOI5B/j7Gqsci5PzvsFjzOObbIDrAtzwrWP9wGBNHAS+uUQiD
 SRR8qSInnF46Ip1I7eOYcV3+X63BWkTr7U5iANkqmOanQ6/maMK8VLBwHl5UI/BCJlanhHtskZs
 mWmHVHAb8ZFdTjB53dMcLU2T1CJTT8G0q8KzyhRxotM5ffh9dNEk5NqLT7z8W8DlUncCIqg3HXN
 O2+Qq2o+EnZxG9is5AB82aCnVDcgJtLpb5hZpOmsTBSIuK+B91vHiVs7JUyGT8nH88z63DjaeHU
 IBJxTVQponwkV+5VmgXb36Xl6Mm4zJQhkyAeBomhj/jLZLT3GkYWmEkC+SUbrW07WxH38GOt9EG
 y++w7fYH8txAnEcS22WZBPm5LU2jR5Pa3Ex5MhZdRaMqQgW5we7xgkwxHPMqYKxX80LFF+5jJpS
 NyMTIdPcm3AASX73D814y4+P/Zhq9iY2+aDWLERjhnktE2UDURlm2fS6n4At2obClfVGQ6hc4jy
 y7vDR05S9rEzUzwm7mWdKn0yQhZs5iJTMOAQ6gqGxCdXdpu7xhCV3SPpzPeEhaM2dMFpxfFJW2g
 vlcCYnhmTyjYsv+MepUNbUXPIVmdViAyMTbJEgVMCILbl5hPkXKguZBXZRwt8+Kpy2ussiUfY8u
 WKAl7Wz8D3Sr8dBfzD2bYVUWU83TlEf8=
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b5e05490e2mr516657a91.5.1796362304713; 
 Thu, 03 Dec 2026 21:31:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:42 +0000
Subject: [PATCH 3/7] hw/misc/stm32f4xx_exti: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-3-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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

Convert hw/misc/stm32f4xx_exti.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32f4xx_exti.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/stm32f4xx_exti.c b/hw/misc/stm32f4xx_exti.c
index a9d396c5dc..9f50243875 100644
--- a/hw/misc/stm32f4xx_exti.c
+++ b/hw/misc/stm32f4xx_exti.c
@@ -29,9 +29,9 @@
 #include "migration/vmstate.h"
 #include "hw/misc/stm32f4xx_exti.h"
 
-static void stm32f4xx_exti_reset(DeviceState *dev)
+static void stm32f4xx_exti_hold_reset(Object *obj, ResetType type)
 {
-    STM32F4xxExtiState *s = STM32F4XX_EXTI(dev);
+    STM32F4xxExtiState *s = STM32F4XX_EXTI(obj);
 
     s->exti_imr = 0x00000000;
     s->exti_emr = 0x00000000;
@@ -167,8 +167,9 @@ static const VMStateDescription vmstate_stm32f4xx_exti = {
 static void stm32f4xx_exti_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f4xx_exti_reset);
+    rc->phases.hold = stm32f4xx_exti_hold_reset;
     dc->vmsd = &vmstate_stm32f4xx_exti;
 }
 

-- 
2.53.0


