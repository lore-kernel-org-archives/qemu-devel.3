Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E063E606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m073s0q8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kP-00062v-MK; Thu, 03 Dec 2026 06:13:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j8-0003lp-FV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:50 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j4-0008DU-SS
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:50 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so128427005e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296305; x=1796901105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XORtDQLa1bDKuLALn1wbxZnBqz9Rddcn/4wBpqPyasU=;
 b=m073s0q8IM8vVMt2E3OmVFStiahbd4a52TujJFFzBdDaMYkzIhksWmViRaMEDpjtd0
 31hk1yw4jtMvGDg5TnYLVWBSH+FOF/MliwbTcHe7adnwQ+zXFa9YFTXN3ZZhF5kvduo9
 qrqIP1CkdU2+8F+lpXnzTMVVBJIZ/I24qsHkb5x5L2Oy6h4n35i4Qiy0iZjW7Bx5QmxE
 OX/llsFxORS2Amzu1Kncj61Sm8jF6r3DVph7tVKMtrLCdDhtvbhgQkLTQxLdmFshTMQS
 9awJO5Qvz5c0SOdR5XK0TPKnZfa/8tnLVXJtm0Ni1j4NQW/ULIlr+wRvMx/1MblqqI11
 3NrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296305; x=1796901105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XORtDQLa1bDKuLALn1wbxZnBqz9Rddcn/4wBpqPyasU=;
 b=C7U/pi/DqD1jsST7xCwRPEV5yCNs7tsneuzNJwneZywhia8X5RtFZASd8YeVRQfnmt
 sVwDr9Fe9C3ZNu+fMqhm83/cPnPXcWk1reawU7EJpOM22jxIyXTLe0VCDToa+zW8yugR
 wRXhA9sGFonSp/gr0mZubPLIuzlCci0ujyTGwlx14VuwDtKyKVIayJN2Fe5MKYsVdw0t
 B56omtkqA7XkRrxghSpi/5Et4r1BSOPxYNW4bsEyWIvNdSUdt86eyXQ7DWmr9uPg5H8p
 3JkuqyAD6HzwKvaNQlFJR0m16KiwWYHc2GQ+o4PjQDvckU2KNaq4bGZIf3irqA5xtEZh
 FEHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWq6vhzblywrDtXjZOTzjsms7kOErJT4AGsfgBFMu+JyPclvvDMRrCPtWOPmt5D9s0cad5dFJRNYrA@nongnu.org
X-Gm-Message-State: APuU4Z+uxSJiMWFprVpLqhdM8xMrS4Q6OudGoOZZmmIYaWIug2stjGvJ
 F0nX496c15748eMpD32MnTwIlarm8bl0FR2Ye/rmVsj5XRBWB/M+Cpj6ebjVb/ssWe0=
X-Gm-Gg: AZFdTZfDUFatqItz0ksGz2oqJysJ7tfFbKqvkonD6Eu+RbYtJt33ILUgM10iIXWcYiy
 p/4IF/7xsBEnL5b5er3WmuaDRBy0gn9DrhyPGvRvr8A7JIXHOadsrc5LORqT0JehrOhjFDauc9a
 Aegnm6ZPr9dYCB+bujOZ7kvo3WbEP3Y5X+DytxW9ut0+6fcrMB18PGnVn927x9Ptqinu8XoKoxZ
 06wZ3qXsC1Zd+lX83YLsXR41KY8neRyBqPeaHvyndzVqK+PNvJp/vVDIL8QYHacTVnuF5UjUdVW
 2u7PrueIhg1x7wDhlbe1OZpBdCbPgpgisRIQRsDbNCeJW/OeHxVKBEZI0slKtBSCGZgSoV3RDOi
 a4flPsefxpW5HEOpj8lDNpAmMEumJ2+GINc9rJzXGGRbxshu63N0g1HJDhEc4tBegeWqGGcMFGv
 D+sIBvs0O4nCL17ngAjDU/agAg1hn5CHg8QaqcUt8YsAwKapUEp2FVp9n9NuTUmSdyxQ3Sn/Dpr
 Y3PXTlCN6GBGLcz/TMUO0LLwguQKym012SmyZm7Npy/ZaGF4GkHfaN29IkQbdlDQIMbP9sxzuHQ
 y1eUHebJG353Z9zMLtG+ZO5a+NI7eyC+TOxGxA1vuO84UZJG0I6zCqmXFII+KXO3m8xresf3eQi
 iJOxbDILm/ioGGqsJIps+wQwlceI31/bohg==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id
 5b1f17b1804b1-4bb8881c5bdmr862602345e9.20.1796296305109; 
 Thu, 03 Dec 2026 03:11:45 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:44 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 24/77] target/arm: GICv5 cpuif: Implement ICV_HPPIR_EL1
Date: Thu,  3 Dec 2026 11:10:25 +0000
Message-ID: <20261203111118.1380524-25-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

Implement the redirection of ICC_HPPIR_EL1 to the virtual
ICV_HPPIR_EL1 register.  This requires us to calculate the highest
priority pending interrupt for the virtual interrupt domain, using a
gic_virt_hppi() function that works in a similar way to the existing
gic_hppi() for the physical interrupt domains.

As we have not yet implemented IRS_CONTEXTR_EL2, we leave a
placeholder "IRS does not have a virtual HPPI candidate"; we will
fill this in later by calling gicv5_get_hppi() when the IRICHPPIDS
bit in that register tells us we should.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 73 +++++++++++++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 057b03f56c3..56de88a521a 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -70,6 +70,9 @@ FIELD(ICC_HPPIR_EL1, HPPIV, 32, 1)
 FIELD(ICH_VMCR_EL2, EN, 0, 1)
 FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
 
+FIELD(ICH_VCTLR_EL2, EN, 0, 1)
+FIELD(ICH_VCTLR_EL2, V3, 1, 1)
+
 /*
  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
  * and no legacy GICv3.3 vcpu interface (yet)
@@ -153,6 +156,13 @@ static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
     return hap < 32 ? hap : PRIO_IDLE;
 }
 
+static uint64_t gic_virt_running_prio(CPUARMState *env)
+{
+    /* Return the current virtual running priority */
+    uint64_t hap = ctz64(env->gicv5_cpuif.ich_apr_el2);
+    return hap < 32 ? hap : PRIO_IDLE;
+}
+
 static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
 {
     /*
@@ -196,6 +206,59 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
     return best;
 }
 
+static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
+{
+    /*
+     * Return the current highest priority pending interrupt for the
+     * virtual interrupt domain, if it has sufficient priority to
+     * preempt.  If there is no interrupt that can preempt we signal
+     * this by returning a struct with prio == PRIO_IDLE.
+     */
+    GICv5PendingIrq best, irs_hppi;
+
+    /*
+     * R_ZKPVN: No virtual HPPI if EL2 is not implemented and enabled
+     * in the Security state identified by SCR_EL3.{NSE,NS}, or if the
+     * enable bits in ICV_CR0_EL1 (stored in VMCR_EL2) or
+     * ICH_VCTLR_EL2 are 0.
+     */
+    if (!arm_is_el2_enabled(env) ||
+        !(env->gicv5_cpuif.ich_vctlr_el2 & R_ICH_VCTLR_EL2_EN_MASK) ||
+        !(env->gicv5_cpuif.ich_vmcr_el2 & R_ICH_VMCR_EL2_EN_MASK)) {
+        return GICV5_PENDING_IRQ_NONE;
+    }
+
+    /*
+     * TODO: When we implement ICH_CONTEXTR_EL2, we need to check
+     * IRICHPPIDS and if it is 0 get the IRS candidate HPPI.  For now,
+     * set irs_hppi to "no candidate".
+     */
+    irs_hppi = GICV5_PENDING_IRQ_NONE;
+
+    /*
+     * If the best PPI and the best interrupt from the IRS have the
+     * same priority, it's IMPDEF which we pick (R_VVBPS). We choose
+     * the PPI.
+     */
+    if (env->gicv5_cpuif.virt_ppi_hppi.prio <= irs_hppi.prio) {
+        best = env->gicv5_cpuif.virt_ppi_hppi;
+    } else {
+        best = irs_hppi;
+    }
+
+    /*
+     * D_MSQKF: an interrupt has sufficient priority if its priority
+     * is higher than the current running priority and equal to or
+     * higher than the priority mask.
+     */
+    if (best.prio == PRIO_IDLE ||
+        best.prio > FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2, ICH_VMCR_EL2, VPMR) ||
+        best.prio >= gic_virt_running_prio(env)) {
+        return GICV5_PENDING_IRQ_NONE;
+    }
+    return best;
+}
+
 static void gicv5_update_irq_fiq(CPUARMState *env)
 {
     /*
@@ -844,8 +907,14 @@ static void gic_icc_pcr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
 
 static uint64_t gic_icc_hppir_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    GICv5PendingIrq hppi = gic_hppi(env, domain);
+    GICv5PendingIrq hppi;
+
+    if (gicv5_icv_access(env)) {
+        hppi = gic_virt_hppi(env);
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        hppi = gic_hppi(env, domain);
+    }
 
     if (hppi.prio == PRIO_IDLE) {
         /* No valid interrupt */
-- 
2.43.0


