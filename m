Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91892606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LJ0lNxL7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaTnr-0006l6-Ht; Mon, 07 Dec 2026 03:10:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTnp-0006kf-Hv
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:10:29 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTnm-00051W-Kp
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:10:29 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so2497988f8f.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 00:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796631025; x=1797235825; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C66ZaZZ2azRw6LBStbJnw3VcCGmLMEdtaioHw1/OpjM=;
 b=LJ0lNxL7/zWw254R4z8qnh8MIxH2pbqxl55wHupA3fDsKzpQn7n58K9QzaEVmztXuN
 m2hAiVpd3VvG0uPB7hz+02i5loqHsnfLz56BLwAL/LQSBcvA9+x0UGs1kxR1nVfzDTks
 0e1fEBvJ1DctWg29cMpbt/18agkYdlc8w+zDB0DHcSzz0WivEz3Qu0qflneQ9Em9HVSQ
 P9OuANRcIW/HcC8zWBSV/DNtNn/ViPs6Mge6DDS3DkM1Rus3whYreCPlCSMMpPFTQxDr
 pwT2Rw98n6Oz0sfL8ZrPccBGcqStk3kZ86flc4Ty2imxBq2Nuc0xWO2NBrGeG6vlaPEF
 216g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796631025; x=1797235825;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C66ZaZZ2azRw6LBStbJnw3VcCGmLMEdtaioHw1/OpjM=;
 b=LY8tQxjq0Ld94QG2ltKTATZBhirH+jTMVPdZs9VZyWKTHzWy7WccNRAPuv4oIqIwEu
 EnScvxGVK0I8wEuBb4jVFtmEzQZwgNuDGn25ATufOLS7NBsmuCjUNmCgl4+D1SQSYZTE
 ckqSeAUxQFflSNPy8j+mktv1cE3CTXM18djA3g/IpMf5eoTG7Fjwjcd04sUxk8ODmEic
 It8MJE3uWmS+ocEJHzg4zESVwteEX5GG6A0S3uIOEdeBa4YHvzO4z+q5IeucwKiqup6F
 GtHK+gUqDi5PuptPvRlwv9Ym2vrkz69iUaH+JadhxdjUJTzP1DTpeRmEA7YP8esMhSib
 qI5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEs79+7PGVd9K0V8FnaJs5o9Zq9erYUalLmvFxfh9esJTIUpkFIbyCimaZZzgpJMwcoDaq9nGc0Yp+p@nongnu.org
X-Gm-Message-State: AB4q+uEzpe62sUKQWdMgZA+6PdXV4uQ7SHVysc0BdjqztLBxjcOzoIre
 MR4yMs1QXtol8ZjWtPF4+PSUz/VlsYPW5Np+MaMNuaBFW0/SgYTF2fF2iuQir76GPWA=
X-Gm-Gg: AZFdTZfyksNxfjGeTy8NCaht+Txd+xcQS76pvJzgaXakUMcuaMUf/pB6EesRX1jY0LR
 0KiUW1dZF0vbdNB/fsgWj3pJdfFtphbZgZdvT2nK/o0Ff03NyvRR6mjfInHhxlouCw/c8va2pH8
 w1xOnamfefrWOzfL6Cln/TFzL2gMq5THI+esPF5Dc64G2KhGEQYAa8g7AKcQ3ApzlO9ga2EZ6MJ
 CdetsgRWrk5iCb7HFXGBndL0XWkNG/UEGYAghHvbULJMQasojth51dRnxkU6mrETY8qncYpBtj/
 B32RzG8ZSj1vnqyGBEZ6qejP4AC0cZMhNAdSLRBH0O8dhghUcXFwcz1U5FANkV7Qm67aTjo2FR2
 UN1LTvDV+DPAo6WR3TD1NyPlXLMsf/UOR48vzSFo9taqKbe59sHEcuSFNnlF05VT/BXtTmW3pE2
 EF9XQCTAxPXrdajrGRdEoBj+kOCaHao4rsfVMNaipRvx3cqAwmLdqjpTwoAC+X9gwdBtLgXBSke
 pu9LR1l2twtx+E537lixducuAov518TuwZCveH+759fiHIHKal4UDSCPBjR24PAOkebtB4EqO0A
 caRZRz6Ppxa+jqExFehqcSx9wnywh+u8qFlVp8xHXJ3rn6uWXkr6amtnzf97FSSWF55/r019xaH
 BVap/J9BhqGGc+XnQ4iVPL9Wiwwif0h+v7K7jbGGwH/TlABUyVPhvzBdZzj5A4kt8tRj2RCBeDM
 Uw4sqybms2d/jxq7NKXM8236HLM2zbnr6vTnRu08LR0mIJXSTsBv+WN32XqyZhB5UoEgxNHQbbq
 w==
X-Received: by 2002:a05:6000:2881:b0:48f:db47:6ebf with SMTP id
 ffacd0b85a97d-4d1eb7d7c63mr19832125f8f.38.1796631024658; 
 Mon, 07 Dec 2026 00:10:24 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e113sm22824090f8f.52.2026.12.07.00.10.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:10:24 -0800 (PST)
Date: Mon, 07 Dec 2026 10:09:22 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 25/77] target/arm: GICv5 cpuif: Implement
 gicv5_update_virq_vfiq()
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-26-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-26-peter.maydell@linaro.org>
Message-ID: <tpo1db.18rc6gzhu0lte@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x430.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement gicv5_update_virq_vfiq(), the virtual interrupt domain
>equivalent of gicv5_update_irq_fiq().  Based on the current highest
>priority pending interrupt for the virtual interrupt domain, we
>signal either the VIRQ or VINMI lines.
>
>For VIRQ and VINMI it is important that we call arm_cpu_set_irq()
>rather than calling cpu_interrupt() and cpu_reset_interrupt()
>directly, because arm_cpu_set_irq() handles the logical OR of the
>state from the cpuif and the value of HCR_EL2.{VI,VINMI} to produce
>the VIRQ/VINMI signals seen by the rest of the CPU.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 43 +++++++++++++++++++++++++++++++++++-
> target/arm/tcg/trace-events  |  1 +
> 2 files changed, 43 insertions(+), 1 deletion(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 56de88a521a..88844c332f8 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -310,6 +310,35 @@ static void gicv5_update_irq_fiq(CPUARMState *env)
>     arm_cpu_set_irq(env_archcpu(env), ARM_CPU_NMI, superpriority);
> }
> 
>+static void gicv5_update_virq_vfiq(CPUARMState *env)
>+{
>+    /*
>+     * Update whether we are signalling VIRQ or VFIQ based on the
>+     * current state of the CPU interface.
>+     */
>+    GICv5PendingIrq current_hppi;
>+    bool virq, superpriority;
>+
>+    /*
>+     * Only the legacy vCPU interface signals VFIQ, and we don't
>+     * implement that yet. So we leave ARM_CPU_VFIQ and ARM_CPU_VFNMI
>+     * at their default unasserted levels.
>+     */
>+
>+    /*
>+     * We signal VIRQ if there is a HPPI of sufficient priority for
>+     * the virtual interrupt domain. It has Superpriority if its
>+     * priority is 0 (in which case it is CPU_INTERRUPT_VINMI).
>+     */
>+    current_hppi = gic_virt_hppi(env);
>+    superpriority = current_hppi.prio == 0;
>+    virq = current_hppi.prio != PRIO_IDLE && !superpriority;
>+
>+    trace_gicv5_update_virq_vfiq(virq, superpriority);
>+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VIRQ, virq);
>+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VINMI, superpriority);
>+}
>+
> static void gic_recalc_ppi_hppi(CPUARMState *env)
> {
>     /*
>@@ -398,6 +427,8 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
> 
>     trace_gicv5_recalc_virt_ppi_hppi(env->gicv5_cpuif.virt_ppi_hppi.intid,
>                                      env->gicv5_cpuif.virt_ppi_hppi.prio);
>+
>+    gicv5_update_virq_vfiq(env);
> }
> 
> void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
>@@ -408,7 +439,12 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
>      * If this is a virtual interrupt, do similarly for VIRQ/VFIQ.
>      */
>     if (virtual) {
>-        /* Here we will eventually update the VIRQ/VFIQ state */
>+        /*
>+         * We don't need to check here for a mismatch between domain
>+         * and the domain of the resident VPE, because that will
>+         * be checked when gic_virt_hppi() calls back into the IRS.
>+         */
>+        gicv5_update_virq_vfiq(&cpu->env);
>     } else {
>         gicv5_update_irq_fiq(&cpu->env);
>     }
>@@ -775,12 +811,14 @@ static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>                                 uint64_t value)
> {
>     raw_write(env, ri, value);
>+    gicv5_update_virq_vfiq(env);
> }
> 
> static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>                                uint64_t value)
> {
>     raw_write(env, ri, value);
>+    gicv5_update_virq_vfiq(env);
> }
> 
> /*
>@@ -798,6 +836,7 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
> 
>     if (gicv5_icv_access(env)) {
>         env->gicv5_cpuif.ich_apr_el2 = value;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         GICv5Domain domain = gicv5_logical_domain(env);
>         env->gicv5_cpuif.icc_apr[domain] = value;
>@@ -844,6 +883,7 @@ static void gic_icc_cr0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, EN,
>                           FIELD_EX64(value, ICC_CR0, EN));
>         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         /*
>          * For our implementation the link to the IRI is always connected,
>@@ -889,6 +929,7 @@ static void gic_icc_pcr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, VPMR,
>                           FIELD_EX64(value, ICC_PCR, PRIORITY));
>         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         GICv5Domain domain = gicv5_logical_domain(env);
> 
>diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
>index da25ec994cc..71f1369fcda 100644
>--- a/target/arm/tcg/trace-events
>+++ b/target/arm/tcg/trace-events
>@@ -9,4 +9,5 @@ gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrup
> gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
> gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
> gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
>+gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
> gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
>-- 
>2.43.0
>

