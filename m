Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F04606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vp1sQZCK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5Dm-0004f3-Rl; Thu, 03 Dec 2026 06:43:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Dk-0004eG-R1
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:43:28 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Dh-0001si-IK
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:43:28 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so147511075e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796298204; x=1796903004; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3YF/DTZmbc5OoD0fVjSMJcwSB/zm/dZPQX2MwLuY8Fs=;
 b=vp1sQZCK7qHBr+LMCrO5F4RupvVrZGDlSTJeSxzRkkS3GCYjkI5gIKTBVOqQ+JL5ou
 nzbPPtmEijewzJKlU4RBwRqhBADcikeAHxgIFF/ZC289G4i3d8yr7JjTp1djSDaFr42b
 5OsZaNc4po3Eu7iFQwkfYyj6qNfLrkd2/nCKJAkXG+XZiXjxiY04YXP5VB2yHZqh8G9F
 1TA0gmLjWim3zFwrVyUcpNsgTRnfWR5b7n7QnloYjapnj7Byq99aXGwpKC6mNewIjnrm
 PspFFO3e03GqM4cRkx9nKMZ+nRpPqC5isZa0Ev/fIiPj2V5THyESJ0cVeF+dqnUT7ziY
 F5lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298204; x=1796903004;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3YF/DTZmbc5OoD0fVjSMJcwSB/zm/dZPQX2MwLuY8Fs=;
 b=ZnIpNFeU8A7iJO7N3zBSkV7KORwz+09AA13lSmIQ9K+2AByjCUelotCah5OcZ+LaTH
 7sxhmqntZ8oaKL1EdP9B+rYgsw4NS51gER01q888HeUTmpbsM6jS6Z0FSKUeMzSO/SPm
 nGUU92L3bxRv9LBUlmpYypQJv/vuluX035i5SGqIVdJROx+iTGa5n4zFYkjSyyUEWRzB
 +5EY6Dg3zEm2UBaH5b+in+8llDJl7PMFHSlRcZDBZ9f1Uxu+e51RAbsPPNx+77OpoWlZ
 SHy9AS8+CJKp7vW/6L4xcHS4R0XCgeoxIp33q7yPs6MhdF2Sw3Ej91FNZxzVhu1c2wAO
 xMQg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMFXqIuXoxf7AKGnqctyQBdyLQ4yCcYmph7HugAWjjSOO4joI/rh9r/WuHX7mOfwdkWLDfPc/dTCJA@nongnu.org
X-Gm-Message-State: APuU4Z+pyxraSqZjDFk1nNi3LOlm+3u/TvvPKtPcxCLZGzZKqNQcckiH
 1qbBYRRRkr786TCMosC/DndghS3LiarM9lewwXcqWRY+0L7MrqGRiQmi2vJcD0OgPuA=
X-Gm-Gg: AZFdTZfP9smRWOTAma7UocaHqjbheromkjxZXsgO67SBSwA49UuXveBq6j8K+LhlikM
 K84wtLq3zxCyakBqsFvoFCi94tblFQXPZNH5uRDkpvpjEnmFSPC0FIkbrlxc9WWyI5m+N8QBdvs
 q8mIC7XSpSMl2egC3vihAbjCTFYUNat7YEjYte+3wolzSFg8DMjDTBhi7n8Bd4MHqeVOdjlAi6m
 OkdXrvOf5jhF/lvY53XnQhrUFafxkgpQup0/gFwKZ6L5Vefk0n6GV2X9mdKGkz9jCsQpJv7epY+
 /wbyt9FX4JOkr4h1tLeCy0kvHOI0wxvIQZeSdgtzgcV+dH6vxLhR22aw+wegdZkAtCaFGEXiMMe
 vfhzqZz3YVMYnZWH+EY+l9WFUHZjU/GW6QolbW8fRkiE8EuULTP38kIEup5Eh2C/ogZYQa73mxc
 tDSOFzX+YDDRBCFk2t1PzW7EDtM/qFcAedC2rlj449Wvzt0lv8ZyBkGOEi59Mvz4L3fXZZQ66W3
 Rl1M87b0ewqAv54MktTSIqKBi6rh3NZtBRD50wF5i2QyXN1OLUAuU6aGfx1NoeklZ+VPCMGIlTW
 Wn9zBZ+OH6RVMQbL166jQtt2YK2Ebp62kpJgwcZ1nD9jUgMVFX0XsvXjZUP/lXt4EgZsFwsUQYI
 oonSRUgnf+y0YUX090rRDZaSNg4mITIipPVTLe4hp+mVyC4K6zmcOUOXxrf2Qlle8Tp3Cui1C+m
 8uYB8iTDLV/iKSyS1XW0QhX6OVv53pyyOxcABCzFhujEOE53RrmiZZqxVzbEggXL9Fann0
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bb88800020mr912925375e9.7.1796298203658; 
 Thu, 03 Dec 2026 03:43:23 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm734995845e9.0.2026.12.03.03.43.23
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:43:23 -0800 (PST)
Date: Thu, 03 Dec 2026 13:40:16 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 04/77] target/arm: GICv5 cpuif: Implement ICH_APR_EL2
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-5-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-5-peter.maydell@linaro.org>
Message-ID: <tpgwka.2swptygvspll6@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32d.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the ICH_APR_EL2 register.  This is part of the hypervisor
>control register interface, and is the hypervisor-facing access to
>the state which holds the guest's its active priority register.

s/its//

>
>The only slightly non-straightforward part of this is that because
>the GICv5 allows a hypervisor to give its guest a GICv3-compatible
>virtual CPU interface, this register has to UNDEF to the inner guest
>when legacy-vcpu operation is enabled.  We don't implement
>GCIE_LEGACY in QEMU yet, but since we expect to do so in future, the
>handling for this is implemented here.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/cpu.h             |  2 ++
> target/arm/tcg/gicv5-cpuif.c | 44 ++++++++++++++++++++++++++++++++++++
> 2 files changed, 46 insertions(+)
>
>diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>index b2f393f5018..5985e0a86e1 100644
>--- a/target/arm/cpu.h
>+++ b/target/arm/cpu.h
>@@ -596,6 +596,8 @@ typedef struct CPUArchState {
> 
>         /* Cached highest-priority pending PPI for each domain */
>         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
>+
>+        uint64_t ich_apr_el2;
>     } gicv5_cpuif;
> 
>     struct {
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 46039fe4a4c..a9308d8b2eb 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -90,6 +90,15 @@ static GICv5Common *gicv5_get_gic(CPUARMState *env)
>     return env->gicv5.gicv5state;
> }
> 
>+/*
>+ * Return true if GIC virtual interface legacy operation is enabled.
>+ * We don't currently implement FEAT_GCIE_LEGACY.
>+ */
>+static bool gicv5_legacy_enabled(CPUARMState *env)
>+{
>+    return false;
>+}
>+
> static GICv5Domain gicv5_logical_domain(CPUARMState *env)
> {
>     /*
>@@ -696,6 +705,34 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
>     }
> }
> 
>+static CPAccessResult access_gicv5_ich_reg(CPUARMState *env,
>+                                           const ARMCPRegInfo *ri,
>+                                           bool isread)
>+{
>+    /*
>+     * accessfn for GICv5 ICH regs. The NV behaviour here is a little
>+     * different from usual because of the optional legacy GIC feature.
>+     *
>+     * At EL1, if GCIE_LEGACY is disabled or not implemented, these
>+     * behave like normal EL2 registers, which is that they redirect
>+     * to memory if NV2 is enabled and trap to EL2 if not.  If legacy
>+     * operation is enabled, these registers must UNDEF to EL1
>+     * (because from the inner guest's point of view it has a GICv3
>+     * and this sysreg doesn't exist).
>+     *
>+     * The UNDEF at EL1 when NV==0 is handled already because of the
>+     * .access = PL2_RW setting on the cpreg.
>+     */
>+    if (arm_current_el(env) == 1 && gicv5_legacy_enabled(env)) {
>+        return CP_ACCESS_UNDEFINED;
>+    }
>+    /*
>+     * continue to either redirect-to-memory, trap-to-EL2 or (if
>+     * current EL is 2 or 3) access the register
>+     */
>+    return CP_ACCESS_OK;
>+}
>+
> static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>     /*
>      * Barrier: wait until the effects of a cpuif system register
>@@ -893,6 +930,13 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>         .writefn = gic_icc_pcr_el1_write,
>         .resetfn = gic_icc_pcr_el1_reset,
>     },
>+    {   .name = "ICH_APR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 8, .opc2 = 4,
>+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0xb00,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
>+    },
> };
> 
> void define_gicv5_cpuif_regs(ARMCPU *cpu)
>-- 
>2.43.0
>

