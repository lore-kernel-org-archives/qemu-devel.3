Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01537606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EYciUykF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPfX-0004zN-Ku; Fri, 04 Dec 2026 04:33:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPfV-0004z4-Kt
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:33:29 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPfS-00010x-Iy
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:33:29 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b60548d721so4275877b3.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 01:33:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376804; cv=none;
 d=google.com; s=arc-20260327;
 b=K+tVI/wpmhHygSAZ1wRb4U5iefOUodTnBS5puZiEi7q1cAIhsVGewo0kyV0W4aaaIR
 jYopPl+eJ+FdqeS46yantUPnunfmgmAx5U97h5226TM2FyWs0ceM2bhHnHprlKRp6OJ1
 rrtJmqNsvvNuEind5pwr4tuyV0m5/y0CcrSoZQ1oxX1lZ0FJY0V0yzbFcyFkyVucq6U1
 r3idohXMnPGR3fxTF8M21KtcCzKqjAqHdoPxzwU5BUOnHAzr26eKmaAop8Ygk7dEnXN0
 qrEWyozZ3quRRGQwwzb0fz8PgnI7OMulK8mSCxITQiJRuDLHpmLKEZCPw+IuwB3JpeI9
 0Y6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6GDIWAvrbJMzKv2Vmk6ncdl0qJNEpvNani7oToku5CI=;
 fh=4TVTHsDSH3BUEQH0jXdfYCF6cXEdlTYJwlX5JuY8ui0=;
 b=nAeeCCotzrCTo0C40qBVuAIjk3lBqP6cQnE+3/uLxoH55LxhoB4VU1EFvV+O6rf4Z9
 5b41LrO1V7Nd1CtDt9WMbsYREbFv03F2MtaZuFdyjZZG5siD7N6cPzfXuOezfYjB/QY6
 dE7gS2ZWYpg7vlzyCzMNOMco3dvY2pc5f6DKZaDxOwfNdVfHz4v+6BHLIUlkcEXsbvE9
 M8A2+eVXT+gwWyJOqpQOvzlAekiFfZjrJZ1N2G2NdaKyAupPrN3WBU8mNiQ3FcdvitTU
 ssQLnoDERiG+nQO5KXaTs8PKWipkxR2VWNZ0DGn9PCLrYAt3el6y7qiXL344n2W6fXt3
 STnQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796376804; x=1796981604; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6GDIWAvrbJMzKv2Vmk6ncdl0qJNEpvNani7oToku5CI=;
 b=EYciUykFRt3+4mCbdgx9J9I4bEHI4YajeZPohqY2CqbypwCmAVVX20RJp1HQtM0YFZ
 e9YZRCV+31JQjAIzlkI2QuZf0OpAKrWx81tPgejafg+FM3eFl0e/B2z3vcZd9K/hPU0g
 nUtZQogfsaBOd2+pIC9tcRo+YJZfjqVoVBmBtA8W0uiBeTJ3EcwMOeSxkvxxOAJzr2wH
 FgXU9uh+Rm4RZc65MAA/zgxOg1yA2QBxyAlRN4ACVtmKzzGFKFEiEs7hvy0io2tLSzZB
 P9ttmh+HpJ2ekK6mdF5+eY7/DGiqnfXPJMw3RAI/xqlMxe3VmH77PMeCsyU3nEPRQ3dm
 4c3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796376804; x=1796981604;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6GDIWAvrbJMzKv2Vmk6ncdl0qJNEpvNani7oToku5CI=;
 b=Sbs10Q8yGdZD3iKZ/sIVo65SXsPOlP8vLmoVe1t3Ri68RSsagv7JlN975xEgIdlbCv
 5sOfal75TgNE+R/CUD0NUQU8R28X6NLPXvLZ29d7fDv5g+Z6XAY9r6zHb67M3pYdEgTW
 oWqXTEAFp8aySDuLFlOYpKJPUBRJtfm2N1SC3CUMyjliLA591iLkOKWKF8R7+H877SHC
 8SGFB0Gg4VPPaVgo8iRcqylfKX3q6iMN8U4gzrBAWxuueJyt2OqggparA5yEQCMyghEv
 18ACJsmcZMJ1MoXRT67NS7lhY2VTC6lV4qdQpflK0SpiqKzMxw4iO+vM/WwoeyUcwLvj
 km3w==
X-Forwarded-Encrypted: i=1;
 AL+hErEs/Nn4YjA70XiRaUH/pXLYkcpTuMIf6ivutkLg4Q8XqSRk0dykxQGjUm3UvMA97uYfS8hh63eyxNGT@nongnu.org
X-Gm-Message-State: AB4q+uHdB2/VSZDmB2Y7/YmRFyFxQjq5fV81XlEYF3q2xWink3kwjj5D
 SQBqkeK8smv/kiKcejLovuQ6Qg5qVm9J3VqTFJB8fwiGTUZj+zESVR5nM+JoqNMGe1PptGNz1m3
 08oaz3u+lU1U8xoxtbrJSwvC6ShNpUr5k2E4vzbO5Gg==
X-Gm-Gg: AZFdTZdOjg8agqBQ+Ywmq0w95LWaGguN2eN/Ae49YBGsAf1qBZU0RN1lEeT7O189X2N
 C5/3l53nwZYQ/ZZRzzU3gzXJV7Qz725SlwXqh7dLEtQ3+Mdz/FXwXcIlkusX5csryeFSuMwlNgx
 vIk3nnow1SA+BZC9N+1D2jzaq6OrYcT/+MRNk8rtRjE6B8XiJYyet1L1pKugO51/hsQseHJPK14
 joiaSyBHsteAYBb4juHJpq3/LFMZRQuYbcr2MHLHKwQz6FqGUk7aE9XKr7VZ5Tbo63p905smz1/
 aZpgT1l5gZp3/Eu0SigS3QkMyTe5FzCPNSdhfu4MGlIRnr7I7VMR/7bf05g5N6hnUMUu3YdHFSi
 rlmJ53UM2aOirighawdcsZmIree+g5iUAHPdxdkLyhGpWZicsi8VIjyBx5C9VWxa7AuU/NcjowU
 zqOzXwOUvVXCugMVcGQyiJ6PGeHilw1C5wQGppQ+iaDA==
X-Received: by 2002:a05:690c:9a0a:b0:873:5bd1:98cf with SMTP id
 00721157ae682-8b660de5d38mr5923847b3.65.1796376804410; Fri, 04 Dec 2026
 01:33:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-23-peter.maydell@linaro.org>
 <tpigf5.irp9osac9jjh@linaro.org>
In-Reply-To: <tpigf5.irp9osac9jjh@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 09:33:12 +0000
X-Gm-Features: Aa3M54rRKDcrlKvIKCFSQp-PlUqlAM1rQon23pKjTo6lKCwCnHR0yEjPc53c-xk
Message-ID: <CAFEAcA9umJpKt2Corxuoohs_gb4xL4scGQ7+t=UiB_ar8pcp9g@mail.gmail.com>
Subject: Re: [PATCH v2 22/77] target/arm: GICv5 cpuif: Calculate current
 virtual PPI HPPI
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Fri, 4 Dec 2026 at 07:49, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
> >Implement gic_recalc_virt_ppi_hppi(), which calculates the current
> >HPPI PPI for the virtual interrupt domain, using similar logic to
> >gic_recalc_ppi_hppi().  We call this from everywhere where we update
> >the state of the virtual PPIs.
> >
> >Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> >---
> > target/arm/cpu.h             |  2 ++
> > target/arm/tcg/gicv5-cpuif.c | 51 ++++++++++++++++++++++++++++++++++++
> > target/arm/tcg/trace-events  |  1 +
> > 3 files changed, 54 insertions(+)
> >
> >diff --git a/target/arm/cpu.h b/target/arm/cpu.h
> >index 90768300d55..5abfd2c95f7 100644
> >--- a/target/arm/cpu.h
> >+++ b/target/arm/cpu.h
> >@@ -598,6 +598,8 @@ typedef struct CPUArchState {
> >
> >         /* Cached highest-priority pending PPI for each domain */
> >         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
> >+        /* And for the virtual interrupt domain */
> >+        GICv5PendingIrq virt_ppi_hppi;
> >
> >         uint64_t ich_apr_el2;
> >         uint64_t ich_vctlr_el2;
> >diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
> >index 63364d9189f..910d72ff65e 100644
> >--- a/target/arm/tcg/gicv5-cpuif.c
> >+++ b/target/arm/tcg/gicv5-cpuif.c
> >@@ -298,6 +298,45 @@ static void gic_recalc_ppi_hppi(CPUARMState *env)
> >     gicv5_update_irq_fiq(env);
> > }
> >
> >+static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
> >+{
> >+    /*
> >+     * Recalculate the HPPI PPI for the virtual interrupt domain: this is
> >+     * the best PPI which is enabled, pending and not active.
> >+     */
> >+    env->gicv5_cpuif.virt_ppi_hppi = GICV5_PENDING_IRQ_NONE;
> >+
> >+    for (int i = 0; i < ARRAY_SIZE(env->gicv5_cpuif.ich_ppi_active); i++) {
> >+        uint64_t en_pend_nact = env->gicv5_cpuif.ich_ppi_enable[i] &
> >+            env->gicv5_cpuif.ich_ppi_pend[i] &
> >+            ~env->gicv5_cpuif.ich_ppi_active[i];
> >+
> >+        while (en_pend_nact) {
> >+            uint8_t prio;
> >+            int ppi;
> >+            int bit = ctz64(en_pend_nact);
> >+
> >+            en_pend_nact &= ~(1ULL << bit);
> >+
> >+            ppi = i * 64 + bit;
> >+            prio = extract64(env->gicv5_cpuif.ich_ppi_priority[ppi / 8],
> >+                             (ppi & 7) * 8, 5);
> >+
> >+            if (prio < env->gicv5_cpuif.virt_ppi_hppi.prio) {
> >+                uint32_t intid = 0;
> >+
> >+                intid = FIELD_DP32(intid, INTID, ID, ppi);
> >+                intid = FIELD_DP32(intid, INTID, TYPE, GICV5_PPI);
> >+                env->gicv5_cpuif.virt_ppi_hppi.intid = intid;
> >+                env->gicv5_cpuif.virt_ppi_hppi.prio = prio;
> >+            }
> >+        }
> >+    }
> >+
> >+    trace_gicv5_recalc_virt_ppi_hppi(env->gicv5_cpuif.virt_ppi_hppi.intid,
> >+                                     env->gicv5_cpuif.virt_ppi_hppi.prio);
> >+}
>
> Question: Is this the process described in I_VDZVT or am I looking at
> the wrong thing?

This part is calculating the virtual candidate HPPI from the virtual
PPIs, which is one of the inputs into I_VDZVT. The definition of whether
something is a virtual candidate HPPI is D_HCZPD (which is basically
"is it enabled, pending and inactive, and targeted to this vCPU",
and PPIs are always targeted to their own vCPU). R_JMKJM is the rule
that says that the highest priority vPPI wins.

I_VDZVT is covered by the gic_virt_hppi() function (which takes the
value we calculate here plus the vHPPI from the IRS, applies the
priority mask and so on).

thanks
-- PMM

