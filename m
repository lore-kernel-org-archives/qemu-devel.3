Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0896606A689
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hS1wYPv/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kE-0005BG-6s; Thu, 03 Dec 2026 06:12:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j8-0003ls-Fb
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:50 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j5-0008Iq-MB
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:50 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so8228705f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296306; x=1796901106; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2fVjc88Z+C0nSxQzbaAEh2x/+CNpWa+LHM+04c2xhlw=;
 b=hS1wYPv/LLG/OE/Y/d89qpgU7ztExZFjwTGXJ7KhnDZNdly2GAAzWzv5NHSo5U0mzv
 i8I6OlpfrFFdGO0+SKCwq5LKd+Zmf4/mmBy7h/NkOUYyuElUayOPwc2XfYRFAQHgnSTZ
 wWM4Hbw6inPPPSxt+uJmkp1CuudTUtRnT3v68bfsNsZltJMDCzg5HkhRzuzTPdBJ9F7K
 QhP6yWpbia852R11j6W6UD3cuTF6P9rYDqXrZI7nMR5y74vq/B267TvCxAtqL/x/1atr
 wio7CeKXtqhGPXgibXyW5ye0Tuaksknx3Ge70//62RNTz29U/VoVb2oZ/6VUxrLIxWcy
 fSNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296306; x=1796901106;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2fVjc88Z+C0nSxQzbaAEh2x/+CNpWa+LHM+04c2xhlw=;
 b=NEt3UZaRQd2/OEOQakVXe4aTCUWjDmrQ165Ow0EpefPUADtt8QIvn9GNKDpjxbkrK7
 iMKQbiFxLLL+0tIIF89g5LFYc3o1dUw/NzE3bz7NCoaOLDvxdRRoXqptM0yV81spMC1L
 Uei/z3NOE0OaLZHvH32w1TsKgtkNcF+h64wSrsHlVF3Vyj8LSRCELMLhZNUIDnJaUKei
 m45JWFOOMLERuGIht5ifFmECmK01DsxmQ1TfaWyhNNuCdmFEz4JtzUy37Sl2eg1AqJsI
 +zdtWpbZz3Hzc1IzOf5mSOmB2Nxv+SfdzASlYBe/hk2EAq/94X8jQAMlhmnTHoV6C13X
 /1fQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFxqqwe76ytRI9V1SUuCnioP01n/M306SLS2NPtmjoCSkk/t4WPUkgWrxK3eWYLNlr4zEZRFAkd9Kr6@nongnu.org
X-Gm-Message-State: APuU4Z8mj5sbH7pVg71FIQnEgkaDQIK/e+8pxVlf4hgmXo/2IRbtmaKQ
 QacW59Pu0ny1zbAw8o/Yrkg0JZren+1h7LFNkEw1TFawpeSNOiS6LAbv69Ko4VUiWvA=
X-Gm-Gg: AZFdTZcZXr/mSPhMtHMrWRSTluFzxABzBxNuWddNM2uq1KSMX1dywKHcsz3YtnP7BBm
 EzzHHgsoRQ93lYhx7vhcVDuRmeqBn+Ai+62SpLFPdsP0MYyO5Jjw5xbrAPoeutzBudnZoo7iJrm
 zkonRAn/NuSoZJLtb1RD9wDJfQgeQeGytBsN645TFn3JMKi84afd13c2oBfAp4nbi6zgNU7761e
 tm6NKY49PirlNuuDFxrkqvY7TbDgMsitqx40b5vIs3M9p4ctBIXvZ/JoBAXXR65C/OgILRNyqOL
 wuHGeDfD2608sjeOByjl+VpEF3N/kSbzVKd8mrhMh4qkxOzs+l6YQJ+aGzQ6Gissf013d9zVdQg
 jZE4ZPPs9IapRFeITXea7eDDcstpdXxDy6UvhR9iYZm4vWYCkptoXN6s8hSQtN1TI00ijzwj77i
 d2aWXxSSmqPbkLgoyGF5uLOtugQJpztWZ3fRqIE140Lyo+1u6Ls3XCshnwSJpMxRX/DlTpPUJ+R
 Tb+sGFc9x3e380Qu4MZ9F3h0fs508A8TMdTOl6CKtFXndfQHUhHmZmTL1g1fXn/TRqYzl93oM0I
 L+LLT6yqXPT8f9ZxNtJMfzMpxu5putlBrM/iT3bsZMrdaMEb6F9uRxvlxm7f2W+9i/wGPiXkwJP
 A3GkD+hyUsdeqCaDUytAqhvxcb/DyMy9dHNw=
X-Received: by 2002:a5d:64c5:0:b0:4ab:c3f8:9f65 with SMTP id
 ffacd0b85a97d-4abc3f8a051mr78473874f8f.26.1796296306159; 
 Thu, 03 Dec 2026 03:11:46 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:45 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 25/77] target/arm: GICv5 cpuif: Implement
 gicv5_update_virq_vfiq()
Date: Thu,  3 Dec 2026 11:10:26 +0000
Message-ID: <20261203111118.1380524-26-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement gicv5_update_virq_vfiq(), the virtual interrupt domain
equivalent of gicv5_update_irq_fiq().  Based on the current highest
priority pending interrupt for the virtual interrupt domain, we
signal either the VIRQ or VINMI lines.

For VIRQ and VINMI it is important that we call arm_cpu_set_irq()
rather than calling cpu_interrupt() and cpu_reset_interrupt()
directly, because arm_cpu_set_irq() handles the logical OR of the
state from the cpuif and the value of HCR_EL2.{VI,VINMI} to produce
the VIRQ/VINMI signals seen by the rest of the CPU.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 43 +++++++++++++++++++++++++++++++++++-
 target/arm/tcg/trace-events  |  1 +
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 56de88a521a..88844c332f8 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -310,6 +310,35 @@ static void gicv5_update_irq_fiq(CPUARMState *env)
     arm_cpu_set_irq(env_archcpu(env), ARM_CPU_NMI, superpriority);
 }
 
+static void gicv5_update_virq_vfiq(CPUARMState *env)
+{
+    /*
+     * Update whether we are signalling VIRQ or VFIQ based on the
+     * current state of the CPU interface.
+     */
+    GICv5PendingIrq current_hppi;
+    bool virq, superpriority;
+
+    /*
+     * Only the legacy vCPU interface signals VFIQ, and we don't
+     * implement that yet. So we leave ARM_CPU_VFIQ and ARM_CPU_VFNMI
+     * at their default unasserted levels.
+     */
+
+    /*
+     * We signal VIRQ if there is a HPPI of sufficient priority for
+     * the virtual interrupt domain. It has Superpriority if its
+     * priority is 0 (in which case it is CPU_INTERRUPT_VINMI).
+     */
+    current_hppi = gic_virt_hppi(env);
+    superpriority = current_hppi.prio == 0;
+    virq = current_hppi.prio != PRIO_IDLE && !superpriority;
+
+    trace_gicv5_update_virq_vfiq(virq, superpriority);
+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VIRQ, virq);
+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VINMI, superpriority);
+}
+
 static void gic_recalc_ppi_hppi(CPUARMState *env)
 {
     /*
@@ -398,6 +427,8 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
 
     trace_gicv5_recalc_virt_ppi_hppi(env->gicv5_cpuif.virt_ppi_hppi.intid,
                                      env->gicv5_cpuif.virt_ppi_hppi.prio);
+
+    gicv5_update_virq_vfiq(env);
 }
 
 void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
@@ -408,7 +439,12 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
      * If this is a virtual interrupt, do similarly for VIRQ/VFIQ.
      */
     if (virtual) {
-        /* Here we will eventually update the VIRQ/VFIQ state */
+        /*
+         * We don't need to check here for a mismatch between domain
+         * and the domain of the resident VPE, because that will
+         * be checked when gic_virt_hppi() calls back into the IRS.
+         */
+        gicv5_update_virq_vfiq(&cpu->env);
     } else {
         gicv5_update_irq_fiq(&cpu->env);
     }
@@ -775,12 +811,14 @@ static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
     raw_write(env, ri, value);
+    gicv5_update_virq_vfiq(env);
 }
 
 static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                uint64_t value)
 {
     raw_write(env, ri, value);
+    gicv5_update_virq_vfiq(env);
 }
 
 /*
@@ -798,6 +836,7 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
 
     if (gicv5_icv_access(env)) {
         env->gicv5_cpuif.ich_apr_el2 = value;
+        gicv5_update_virq_vfiq(env);
     } else {
         GICv5Domain domain = gicv5_logical_domain(env);
         env->gicv5_cpuif.icc_apr[domain] = value;
@@ -844,6 +883,7 @@ static void gic_icc_cr0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, EN,
                           FIELD_EX64(value, ICC_CR0, EN));
         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
+        gicv5_update_virq_vfiq(env);
     } else {
         /*
          * For our implementation the link to the IRI is always connected,
@@ -889,6 +929,7 @@ static void gic_icc_pcr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, VPMR,
                           FIELD_EX64(value, ICC_PCR, PRIORITY));
         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
+        gicv5_update_virq_vfiq(env);
     } else {
         GICv5Domain domain = gicv5_logical_domain(env);
 
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index da25ec994cc..71f1369fcda 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -9,4 +9,5 @@ gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrup
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
 gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
+gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
 gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
-- 
2.43.0


