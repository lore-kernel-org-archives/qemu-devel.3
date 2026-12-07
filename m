Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93889606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wr13FtJw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaTtU-0007ot-DA; Mon, 07 Dec 2026 03:16:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTtP-0007oV-G2
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:16:17 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTtM-0006rl-Lb
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:16:14 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so31803285e9.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 00:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796631370; x=1797236170; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=70vAzCFHMJXj9l79HeoKCwP7pVN4pICAeZ9lNVLnpcM=;
 b=wr13FtJwCpICkX0Pb/VT/pXMtalbynRgekOPmYcKJJCZV9OlbxF3MRBN8sQwliKQIl
 vPJRY0BPnxi2O+N8ICvrM3MvNZwjGpZXStZ6gFJK3sl4J/NSL+oJwIoHePVvQMh1BETm
 fUn7+eYBl1bkO9EBeG+g/8aRoCpLZmxVKgaZM7vDLjcbQGyf5c194Z1fXwchN6haZ+95
 yHHPPH5tOt7uQgXx8qLB53kKKY5XE6g091PoZbnCEJoANwLGnfvg6lDkcPFzTcF0fEDh
 i0p/aenrcm8egwn5SNGMm7lBXPQbRndhWeawrFX82Bb0rWJAOw5vzmW/eOZtEmb5cEUT
 cL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796631370; x=1797236170;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=70vAzCFHMJXj9l79HeoKCwP7pVN4pICAeZ9lNVLnpcM=;
 b=FwErozjq+AC5xX8a+aggtVlstSaE7tWPmjnS8Yogvvg1t5Dl3WLh9soB/uKkPRNTpA
 lomdRLTqrwKgPG2h+IvtolTZ+0lq7KBh+JHOtrnZbzUvDN6jmk0nglY88bTyjCpGqJcc
 mV6b95A+irerPwXr38XLsh3qkSdFGe7tckGLnrB2AErckxirFG7Zrf5C5CtSXGfHofIO
 CX0RDoLczT5F6y5bJ1Wg7IWYwvVfiYpiIwwN9rp2l57lOrWrZ2rqOuyo3/fuPo7blehX
 1B4iiI/LB+A7fsP245QQB/u4sgA0mvIGIZbxvaeuvGL43dbeRL4aT+nQbtBKiieb0u4C
 AAzA==
X-Forwarded-Encrypted: i=1;
 AL+hErFVVKAbfV0TX//XaaI3nY47RzzlA3GVhx3WrdM4YTmZnDlPtUXr6GojVE9nUIjmkW5jjziKlnugfRk2@nongnu.org
X-Gm-Message-State: APuU4Z+zVa8BgDXVOBQMtRCWIg2gh0SoQlfTnz4oW0H7G95G20YpZKs2
 o5C3tFSmN5RkI7L4auAj4JU+JXCznDyOHaQj4KoAV7ya7VcJyw4BNpWZU+0pFxecVNA=
X-Gm-Gg: AZFdTZe4K5BObm7VsiP6D0pBn1mboIHp+CMtfNDVNHBQvsg+eiqGlJpf+b4cMV79HJg
 VbakcxaNQQOuoPYBr5xJEcU4J2UgEXv+w+wgZ0TlSPROHEHnS2Pj5aJRCSZX4DSkPI+kmCCYD2P
 /E6saRSn3Mump8wjYV0jBArlWzZ0uhqxgi8vNeMMWBgHTW1LTFJg5FsT/WCWpyHlUAGbiFOhf+e
 0EA26VjIVerfS5HWlYe2CRm7mEJOyayaNtohO3ZkH8jQXhejTMSM1ZMsxxnZ7EflzENYQ9rquUZ
 eAlEHRw61lTjlX/y0R2fXq41sYKwM3+FtdOGgqGDmM86I2ncBp5hbEr0YAXPJn46NLNimGOmfXC
 3BN6jmPR4jpdlPldPuYu5gqN3xAeErtx9Ar16CqvqyXCbky6qeXPuqxze/s/y353Eh+s30zGxtg
 h92pFKX/wfPGN4QEM7Jxb19vgtGHuck/rGwRfdgEXA7HUJILlZMQvp2DLjtMvsMZuYfYUfOYu4w
 PHNEmrHDtzb1ImkVHSqk2Bzzbxy/vkv9moFs5lUujIKB3k2ISEFd7RzHFrbpfQ9C3hFySb4qxJH
 8QPmUdNa/zfkcVyIlOFEU7Ud/yf8yiWSiE52UWAymJYQ1H94cGMQmacERt3iMrroHu0Y95L5ajc
 wRPpD8pWXn9MDL8OKJiSBSF/Vj4He5Ai5fJnmYBoJbN69yzjc0XertX/ROtl18S/u3nO1dt5DZ1
 KRtzTv0oew8Ii1t81UrgfK+8L6GHibHRp2utw1aAZ4IcgC3QByATixReroIVJrccyNRZi2JNmKQ
 w==
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bbeb8cfb96mr201346155e9.32.1796631370401; 
 Mon, 07 Dec 2026 00:16:10 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm640225365e9.11.2026.12.07.00.16.09
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:16:10 -0800 (PST)
Date: Mon, 07 Dec 2026 10:13:50 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 26/77] target/arm: GICv5 cpuif: Implement
 ICH_CONTEXTR_EL2
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-27-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-27-peter.maydell@linaro.org>
Message-ID: <tpo1mx.b3jh1ez2m4it@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x333.google.com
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

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>The ICH_CONTEXTR_EL2 register is how the hypervisor tells the GICv5
>to make a VCPU for a VM resident on a CPU, so that the IRS will
>forward virtual interrupts for that VCPU to this CPU. We implement
>this similarly to the GICv5 stream protocol, which uses a
>SetResident command to tell the IRS to make the VCPU resident.
>This will always fail until we have implemented the IRS's
>end of virtualization support.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> include/hw/intc/arm_gicv5_stream.h |  30 +++++++
> target/arm/cpu.h                   |   1 +
> hw/intc/arm_gicv5.c                |   8 ++
> target/arm/tcg/gicv5-cpuif.c       | 121 +++++++++++++++++++++++++++++
> target/arm/tcg/trace-events        |   1 +
> 5 files changed, 161 insertions(+)
>
>diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
>index 21be859a233..162d55a8e6b 100644
>--- a/include/hw/intc/arm_gicv5_stream.h
>+++ b/include/hw/intc/arm_gicv5_stream.h
>@@ -229,4 +229,34 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
> void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
>                       GICv5IntType type, bool virtual);
> 
>+/**
>+ * gicv5_set_resident
>+ * @cs: GIC IRS to send command to
>+ * @domain: interrupt domain to act on
>+ * @valid: true if setting resident VPE, false to clear it

Nit: `valid` is not descriptive of what it does (set/clear)

>+ * @vpeid: identifier of the VPE to make resident
>+ * @db: true to request a doorbell
>+ * @dbpm: doorbell priority mask
>+ * @vmid: Virtual Machine identifier
>+ * @cpuidx: IRS CPU index of this CPU interface
>+ *
>+ * Tell the IRS to make the specified VPE resident for this CPU. This
>+ * corresponds approximately to the stream protocol SetResident command.
>+ *
>+ * Returns the Fault state: false if the SetResident operation
>+ * succeeded, true if the VPE could not be made resident. Clearing the
>+ * VPE always succeeds and returns false.
>+ *
>+ * For QEMU this is a synchronous operation: the function does not return
>+ * until the IRS has either succeeded or failed in making the VPE resident
>+ * (including identifying whether there is a pending virtual interrupt for
>+ * the VPE and forwarding it by calling gicv5_forward_interrupt() if so).
>+ *
>+ * Unlike the stream protocol (where the IRS knows which CPU it is talking
>+ * to), we have to pass the cpuidx to tell the IRS which CPU we are.
>+ */
>+bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
>+                        uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
>+                        uint32_t cpuidx);
>+
> #endif
>diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>index 5abfd2c95f7..21f9865dd8d 100644
>--- a/target/arm/cpu.h
>+++ b/target/arm/cpu.h
>@@ -601,6 +601,7 @@ typedef struct CPUArchState {
>         /* And for the virtual interrupt domain */
>         GICv5PendingIrq virt_ppi_hppi;
> 
>+        uint64_t ich_contextr_el2;
>         uint64_t ich_apr_el2;
>         uint64_t ich_vctlr_el2;
>         uint64_t ich_vmcr_el2;
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index d853e4126ca..f25dbd7b426 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -1256,6 +1256,14 @@ txfail:
>                   "physical address 0x" HWADDR_FMT_plx "\n", intid, l1_addr);
> }
> 
>+bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
>+                        uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
>+                        uint32_t cpuidx)
>+{
>+    /* Until we implement virtualization, SetResident always fails */
>+    return true;
>+}
>+
> /* Data we need to pass through to irs_clean_lpi_cache_entry() */
> typedef struct CleanLPICacheUserData {
>     GICv5Common *cs;
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 88844c332f8..e862afa966f 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -73,6 +73,14 @@ FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
> FIELD(ICH_VCTLR_EL2, EN, 0, 1)
> FIELD(ICH_VCTLR_EL2, V3, 1, 1)
> 
>+FIELD(ICH_CONTEXTR_EL2, VM, 0, 16)
>+FIELD(ICH_CONTEXTR_EL2, VPE, 32, 16)
>+FIELD(ICH_CONTEXTR_EL2, DBPM, 55, 5)
>+FIELD(ICH_CONTEXTR_EL2, DB, 60, 1)
>+FIELD(ICH_CONTEXTR_EL2, IRICHPPIDIS, 61, 1)
>+FIELD(ICH_CONTEXTR_EL2, F, 62, 1)
>+FIELD(ICH_CONTEXTR_EL2, V, 63, 1)
>+
> /*
>  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
>  * and no legacy GICv3.3 vcpu interface (yet)
>@@ -821,6 +829,110 @@ static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>     gicv5_update_virq_vfiq(env);
> }
> 
>+static void gic_ich_contextr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                                   uint64_t value)
>+{
>+    GICv5Common *gic = gicv5_get_gic(env);
>+    GICv5Domain domain = gicv5_logical_domain(env);
>+    bool valid = FIELD_EX64(value, ICH_CONTEXTR_EL2, V);
>+    uint32_t vpe = FIELD_EX64(value, ICH_CONTEXTR_EL2, VPE);
>+    bool db = FIELD_EX64(value, ICH_CONTEXTR_EL2, DB);
>+    uint8_t dbpm = FIELD_EX64(value, ICH_CONTEXTR_EL2, DBPM);
>+    uint32_t vm = FIELD_EX64(value, ICH_CONTEXTR_EL2, VM);
>+    uint32_t cpuidx = env->gicv5.cpuidx;
>+    bool fault;
>+    uint64_t oldval = env->gicv5_cpuif.ich_contextr_el2;
>+    bool vm_vpe_changed = (oldval ^ value) & (R_ICH_CONTEXTR_EL2_VM_MASK |
>+                                              R_ICH_CONTEXTR_EL2_VPE_MASK);
>+    bool valid_changed = (oldval ^ value) & R_ICH_CONTEXTR_EL2_V_MASK;
>+
>+    /*
>+     * DB and DBPM are RAZ: they are write-only fields that have
>+     * an effect when V is changed from 1 to 0.
>+     */
>+    value &= ~(R_ICH_CONTEXTR_EL2_DB_MASK | R_ICH_CONTEXTR_EL2_DBPM_MASK);
>+
>+    raw_write(env, ri, value);
>+
>+    trace_gicv5_ich_contextr_write(cpuidx, value);
>+
>+    /*
>+     * Changing V definitely causes us to make a new VPE resident, or
>+     * remove the old one.
>+     *
>+     * Changing VPE or VM while V=1 is CONSTRAINED UNPREDICTABLE
>+     * (R_VFKHN): we choose to make the new VPE resident so that we
>+     * can trust that the information we have in the register matches
>+     * what the IRS thinks the resident VPE is.
>+     *
>+     * For writes that don't trigger a change of resident VPE, we only
>+     * need to update our copy of the register, and recalculate
>+     * interrupts if IIRICHPPIDIS changed.
>+     *
>+     * If we do change the resident VPE, the interrupt recalculation
>+     * will happen when the IRS calls gicv5_forward_interrupt().
>+     */
>+    if (!(valid_changed || (valid && vm_vpe_changed))) {
>+        if ((oldval ^ value) & R_ICH_CONTEXTR_EL2_IRICHPPIDIS_MASK) {
>+            gicv5_update_virq_vfiq(env);
>+        }
>+        return;
>+    }
>+
>+    if (valid) {
>+        /* Doorbell info is only relevant when clearing the VPE */
>+        dbpm = 0;
>+        db = false;
>+    } else {
>+        /* The IRS knows what the VPE is so we don't need to tell it */
>+        vm = 0;
>+        vpe = 0;
>+    }
>+
>+    fault = gicv5_set_resident(gic, domain, valid, vpe, db, dbpm, vm, cpuidx);
>+
>+    if (valid) {
>+        /*
>+         * We only update F for a VPE set, not a clear.
>+         *
>+         * On a failure, it is CONSTRAINED UNPREDICTABLE whether V
>+         * reads as 0 or 1 (R_NHCGW); we choose to set it to 0 so we
>+         * can reliably use it to track whether a VPE is resident.  We
>+         * use this for instance in GIC VDPEND: we trust the V and VM
>+         * fields to be accurate.
>+         */
>+        value = env->gicv5_cpuif.ich_contextr_el2;
>+        value = FIELD_DP64(value, ICH_CONTEXTR_EL2, F, fault);
>+        if (fault) {
>+            value = FIELD_DP64(value, ICH_CONTEXTR_EL2, V, 0);
>+        }
>+        env->gicv5_cpuif.ich_contextr_el2 = value;
>+    }
>+}
>+
>+static void gic_ich_contextr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
>+{
>+    /*
>+     * This register resets to zero, which includes telling the IRS
>+     * that there is no longer a resident VPE for it.
>+     *
>+     * It doesn't matter if the domain we pass here doesn't match the
>+     * domain of the VM/VPE: as with the GIC stream interface (see
>+     * rule R_PYWKM) our IRS ignores the mismatch for a SetResident
>+     * request with valid = false.
>+     *
>+     * As this is a reset fn we may get here before the GIC pointer
>+     * has been set up yet, so unusually we need to check for NULL>

Stray `>` char at the end there

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>+     */
>+    raw_write(env, ri, 0);
>+    GICv5Common *gic = gicv5_get_gic(env);
>+
>+    if (gic) {
>+        gicv5_set_resident(gic, gicv5_logical_domain(env),
>+                           false, 0, false, 0, 0, env->gicv5.cpuidx);
>+    }
>+}
>+
> /*
>  * ICC_APR_EL1 is banked and reads/writes as the version for the
>  * current logical interrupt domain.
>@@ -1500,6 +1612,15 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
>         .writefn = gic_ich_vctlr_write,
>     },
>+    {   .name = "ICH_CONTEXTR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 6,
>+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0xb08,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_contextr_el2),
>+        .writefn = gic_ich_contextr_write,
>+        .resetfn = gic_ich_contextr_reset,
>+    },
>     {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
>         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
>         .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
>index 71f1369fcda..75f40c44f26 100644
>--- a/target/arm/tcg/trace-events
>+++ b/target/arm/tcg/trace-events
>@@ -11,3 +11,4 @@ gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x
> gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
> gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
> gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
>+gicv5_ich_contextr_write(uint32_t cpuidx, uint64_t value) "cpuidx %d ICH_CONTEXTR_WRITE 0x%" PRIx64
>-- 
>2.43.0
>

