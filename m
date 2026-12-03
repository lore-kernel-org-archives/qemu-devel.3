Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5222F606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Cx69tCMz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kT-0006T9-Fn; Thu, 03 Dec 2026 06:13:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j9-0003mg-Vk
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:52 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j8-0008PN-3H
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:51 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7615225f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296308; x=1796901108; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KlsnyIi/NN2RHhWEu25EI7h2kKJnrQ2fWA5+tmewhyk=;
 b=Cx69tCMz6gz61dPqJe3xBCIAe9Qx0gd6+HY2d0Zi35iBE96ELG2g9kCjZbUdH0NSok
 tIshduuE7ddwRLm+Z7pfK0uDMtqIDQQK4tmJTizoL6G7YuFXgIXz5ZFNfJOw0cPCByWJ
 s9PSMfJR2H08LZQha2RXgp5RCO8Aa7Fv40/y74X6JEiba3YKYBAwIIprBYdcv/AL6PsE
 xKw15CBxe7HzLHyvGYjhVloeQyzwuGB0VfPusis4zvOdqIVGce39iNFSSyuDpx2Fbk99
 GOf/hBtjRDSwl0RqhtYH4XsDeeLTPXm7WMlwUkVSZLFOAWwMjggdtR2n0kVNc8ntviEr
 uYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296308; x=1796901108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KlsnyIi/NN2RHhWEu25EI7h2kKJnrQ2fWA5+tmewhyk=;
 b=SJHeJCdGhNegNmLnzxsuMdNEqdqgJb7buraR1I322wWbAvZBMF+X0NwjBinjRyE4/6
 EQY6RKfFJWy9BiqECKLCeiSM0udj02RsB/5osvONb1pN7FmJkSxWeLxdM4dkUwedJcW6
 q+EUpdR8iYQOMGN8DGx6bmpPvNeQ4zETTV1+LBJStjRLUVVHvw3m6tcj/JcGGXZDX6c3
 WwgC/b+m0E+IOabISgCW/WnT/dd+KIDEtFk5CnKHbBxAS1aDuMECJNpxr38LRtUubPTY
 6cK7rEHfCYp1T/RCAb+FsANQSGHMqNqiOKvp9r4N4u+Lpxfi+gfInN1HUuRrTqpLNivr
 YOjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJpHGuOu7XUXNk8QcZ/jrgFkCXAMkAbcrHnB3ivVTye9FKAAebKtOPmzPG0OthMoRhdk6si/rM883G@nongnu.org
X-Gm-Message-State: APuU4Z+ors3KM/vzdNyqMqCwu9C7bU6wTPH3YzpvrhdUQRB7cdVM6ccx
 +DXvF0XUTXtOxpdyISLlg0+KkJleAPJBRpSQCK87rqN/yeVh5elutW9t1CIkyaz271M=
X-Gm-Gg: AZFdTZc3iavfOmbYFcUS5VRd5/5xWVtji+1b1uLx++Ls2qCdRUrvY5pXtz3iRirWXhR
 8BglACEdArSrZ7Wy3bh8f6poTdgR79cVbFcaQmNStALXxgvrOdjJBlpRrzYb7A23Kw2Fetdmuuh
 jhewGw4HNnNeP4FCGGNAMmfmCW79qUWx3Mb3T0PByuEap9wXqSyMcsFo4TEif9irQgknDFeZImu
 0/W4t8j4zRXX96etXwnUnlciji8s90rEU+2PnOOPsjoKpkjigoBfbtNOnxY3qKF4UAZV6jii7RK
 3AUKSImdL6UIh5jStsGmiSNPf5mEuLlsMZ9PczSxmPK3IetlocOwLMmOZtjWYrEG6dXKuVvlTYw
 X3dzUob7I02T3PFpkEl+UIp9eZVnd4PKaZxsTRL02Uj7wpjPpodzzdJefWwFj+yvCrGdeg1aeDq
 mS6Nh2nRfM950lE4afgHwXWLMREuguSo2EGyT6Nba2qOy7Kq7JAjZr+sYtkDGQtJUaCg7B3hdhU
 oTrEfFO9IZmYj+8CgCO7Xn2raHcF7Tp5Z4lI7a2KxNIPfxC2LXbAApPL3j7fSKwrmJVqIe86Uq8
 rlB9Vt6RrV9v7hMPy6cRpk2PdFW0eJ86ohiDDsqkP0vs6y7c6wWRUsZRiwaZnlFijmPq1uqBpeS
 W+fuWmrD/pWA/yEBTK6wzX+9JiSp5uSj9Og==
X-Received: by 2002:a05:6000:184a:b0:48d:fd4d:7fbe with SMTP id
 ffacd0b85a97d-4abad6a42f2mr94229381f8f.2.1796296308388; 
 Thu, 03 Dec 2026 03:11:48 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:47 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 27/77] target/arm: GICv5 cpuif: ask the GIC for the virtual
 HPPI
Date: Thu,  3 Dec 2026 11:10:28 +0000
Message-ID: <20261203111118.1380524-28-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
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

Now that we have an implementation of ICH_CONTEXTR_EL2 and the API to
the IRS provides a way to query the virtual HPPI candidate, we can
fix the TODO remark in gic_virt_hppi() by making the cpuif ask the
IRS for its virtual HPPI candidate.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index e862afa966f..6d90f3133c9 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -214,6 +214,19 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
     return best;
 }
 
+static bool gic_get_irs_virt_hppi(CPUARMState *env)
+{
+    /*
+     * Return true if we should ask the IRS for its candidate virtual
+     * HPPI. We do this only if we have a resident VPE and are not
+     * ignoring IRS candidate HPPIs because of IRICHPPIDIS.
+     */
+    uint64_t ich_contextr_el2 = env->gicv5_cpuif.ich_contextr_el2;
+
+    return (ich_contextr_el2 & R_ICH_CONTEXTR_EL2_V_MASK) &&
+        !(ich_contextr_el2 & R_ICH_CONTEXTR_EL2_IRICHPPIDIS_MASK);
+}
+
 static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
 {
     /*
@@ -236,12 +249,14 @@ static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
         return GICV5_PENDING_IRQ_NONE;
     }
 
-    /*
-     * TODO: When we implement ICH_CONTEXTR_EL2, we need to check
-     * IRICHPPIDS and if it is 0 get the IRS candidate HPPI.  For now,
-     * set irs_hppi to "no candidate".
-     */
-    irs_hppi = GICV5_PENDING_IRQ_NONE;
+    if (gic_get_irs_virt_hppi(env)) {
+        GICv5Common *gic = gicv5_get_gic(env);
+        GICv5Domain domain = gicv5_logical_domain(env);
+
+        irs_hppi = gicv5_get_hppi(gic, domain, true, env->gicv5.cpuidx);
+    } else {
+        irs_hppi = GICV5_PENDING_IRQ_NONE;
+    }
 
     /*
      * If the best PPI and the best interrupt from the IRS have the
-- 
2.43.0


