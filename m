Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9172606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VWHSbNu/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m1-00032J-OT; Thu, 03 Dec 2026 06:14:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jg-00049V-Ew
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jW-00012t-2t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:22 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8526085f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296321; x=1796901121; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=et4NcfszmffEpAopOLWTAf5T64t39cDi2IukMBIcaSo=;
 b=VWHSbNu/SYUJzFXCXDhOKZy3AB/o86H42Xv5verKx/AdySESTP12YXXqpNzae5Lbps
 nAaq4cBLarZyCrIXGJuPw3SmOySd7NrI0otYAoyspzUeTmCw3i9sQ611xJyDiJ3dOiZI
 OdA0hImRjzinoLOEBwd6y5WlAzVGxR5Ed8wNTBC+2hTwsfF+UYXiWV2+9HTIEwVo2gti
 V+6+uwhiRxOxcz2Ek/asUP8yeuczoEZVfijDD/qtTclg8o0T4EwhA93Tel3Rp1Djd4aQ
 tUYDd/jTNwpLCSJbwpD/fmcIHXsu3kdtELkhKSHa5TwlQqXwo3Yk7Rc3ljzqv+Ae5COD
 tQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296321; x=1796901121;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=et4NcfszmffEpAopOLWTAf5T64t39cDi2IukMBIcaSo=;
 b=z2nhTzjzmLvLtV287+X5ugyqd/oeXH31aP9UDywA8itkYe2z8zQprnXet56ITqHHNz
 LjJ5cu+z8FQ+HrI6doR+6COCcyb6PvSDTJDgQysEotwkU+UFAn6zmjJDfR5/xWy4m/Gz
 HqMntNYsOaCCYh6Y9yZZNUMTp+uDiY4p8jEJvAhXgOYn+hlvMRMVsmk6MG1HjAL4G1Bf
 QldXCY4RCqWWCRo/+SMNT++qdmwfYOCWYUW69KQai8SxuEzLPRWNmhM2dZYaIwNTqAB6
 N2ySrh+jrcbWxkPTQer/1cXmDDyvcERqS2HTiEzUDZEsii/YPS+j32nM2GFye23Gui4L
 ehkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFuvzzZZGiWjk+oDwYcXjn65/Zeri3KgBvTARgxTjoTxOKiiJH+ZDXDqi/iIcXshFf46sy38uxv+Nu8@nongnu.org
X-Gm-Message-State: APuU4Z+19x5lv7v/Fvi4NmDzJIeVg7AW90uyCfmzxsyEgewnv8RjQy4D
 tUE5uLu3W9jh111NgRSYalQ83LSI1YgUexLGekZKGwOZP3ASBZ6/7wRgK7tE9ii8EqE=
X-Gm-Gg: AZFdTZeKRh6fIN24aC8Yyrg4zGxeqB0mSOGFjipo5YIXxXoUEwl6+AYPT0KyBQ5Vh+C
 ZSCPxaWOlG0QuqiGMOosvMUAuTz78UkZa1nYmrEPbS06s8mHNZNf7E5q4aAaCQ+5KEcnrDfuuk+
 8Wq2y5+feXGFs5jXWMKQupKU/MAl0c4k5aACvpcnxn8tYrjxucHtiRHT7pDSFgBGu1Zj0x3t/5b
 74ZVcXHFY7AoeXOHhN4Y7mLyZrr92tbobOSnnwagwkXHFf5WwIbIedulOrNObKVez/EMqOsOk4A
 9H3Q2brGwt1kYVtB0KPWCfSrBd3y/Aaa/XXN04eEXLZ7wZMuSbTcgJNQvKnkefKr7Enkrh4zZaJ
 414eNGJNk3QJtxs/LpUucOK7q4s8w6LYoUgR/GA335FU/ZX/ajObakE/V+1+8E7wyPlpRl1k/GV
 xETZKKvMuXa6yggwWA7eVODsZUnSHVOWYvWFdO6NnYWvXxQ/d0hF4EGdK3IXw3aMS/emeO9kRe6
 ReZ6GZby4KYf4lpUj/0uMfl5mRfwIJOlm1dXpeURxZc8bxt5eqpfIYbHY85OvYfKehbo7ZpHluK
 3HodiW2Hq7dueDpMg6Cd36bCXjxoInvNi0Vi98kTR6ITprx0ENP4I+J0O1q3fdOXD6V7vuQMC7p
 QfEDXCVrLJ9+NNKg0NzF4D1XnypWYyss15nBwF33A+6GCF+6Qi+jVdd4=
X-Received: by 2002:a05:6000:178d:b0:4bf:2f91:dc71 with SMTP id
 ffacd0b85a97d-4bf2f91de3bmr48678730f8f.42.1796296321053; 
 Thu, 03 Dec 2026 03:12:01 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:00 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 39/77] target/arm: GICv5 cpuif: Update VFIQ/VIRQ when
 direct-injected PPIs change
Date: Thu,  3 Dec 2026 11:10:40 +0000
Message-ID: <20261203111118.1380524-40-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a physical PPI changes its pending state we usually don't need
to update the virtual PPI state.  However, if the PPI is
direct-injected to the VM then we do need to do that update.  Make
this check and call gic_recalc_virt_ppi_hppi() where we update
physical PPI pending state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index dd40a0c23b6..ec4ee9825e8 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -606,6 +606,28 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
     }
 }
 
+static void gic_recalc_virt_ppi_hppi_for_dvi(CPUARMState *env, int reg,
+                                             uint64_t mask)
+{
+    /*
+     * Called after the physical PPI pending state has changed for the
+     * PPIs indicated by the mask and reg arguments.  If any of these
+     * PPIs are direct-injected, we need to recalculate the virtual
+     * HPPI.
+     *
+     * It is possible that even if the DVI bit is set we might not
+     * actually be direct-injecting the PPI (e.g. if HVI is set, or if
+     * timer-PPI redirection means we're ignoring this DVI bit), but
+     * if so the recalculation will just do nothing. These cases are
+     * "the guest did something valid but odd" in that it set a DVI
+     * bit it knew wasn't going to have any effect, so not worth
+     * trying to catch early.
+     */
+    if (env->gicv5_cpuif.ich_ppi_dvi[reg] & mask) {
+        gic_recalc_virt_ppi_hppi(env);
+    }
+}
+
 void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
 {
     /*
@@ -631,6 +653,7 @@ void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
         env->gicv5_cpuif.ppi_pend[0] =
             deposit64(env->gicv5_cpuif.ppi_pend[0], ppi, 1, level);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, 0, 1ULL << ppi);
     }
 }
 
@@ -899,6 +922,7 @@ static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old & ~value);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, reg, value);
     }
 }
 
@@ -929,6 +953,7 @@ static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old | value);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, reg, value);
     }
 }
 
@@ -1433,6 +1458,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
             if (hm_edge) {
                 /* handling mode is Edge: clear pending */
                 env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+                gic_recalc_virt_ppi_hppi_for_dvi(env, ppireg, ppibit);
             }
             gic_recalc_ppi_hppi(env);
         }
-- 
2.43.0


