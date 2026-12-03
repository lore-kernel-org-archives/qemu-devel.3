Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03881606A335
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M/xWfiCn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kV-0006mM-RB; Thu, 03 Dec 2026 06:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jA-0003mh-1u
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:52 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j7-0008Ox-4R
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:51 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48e47347279so8750064f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296308; x=1796901108; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZhtyTj1qMVC1wnLyErisSZfiwOumVE287y+pSPOtb6c=;
 b=M/xWfiCnZEMe9G62do5/3P1EXMQhJOVFZgvqGar3yrNPKRY3IgnJx0b26o3joRh1DW
 BAwO/4LP0XB+RgThEBqmq1xGnVQIC/UGPngTbQIH7FEBLbZjw7jnwf5eGTCcFOH52jRG
 GnEECWi0LKUiscYyobtTL2Fb1hmeJp+PnbLQz7N0Hyc29talEqbIkCiQD0WTPa4UjNqV
 YyZwKIDNxCoc63QQmg6d6gCdqTAEoMhHKo1xzOP/0hKNB/jHrnSJF/pJCLD4oCbsiply
 y9/hlsOX+O9WtsQ59Ktmd1eleoPpAtvd8gJI5YPghoMZZUyB+PToRvBaxfAv2lL7K7ei
 tfgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296308; x=1796901108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZhtyTj1qMVC1wnLyErisSZfiwOumVE287y+pSPOtb6c=;
 b=cZrEVhR1v8MtaGddhjNMQa+oqJe/2Jhq4hAbfaZfpzqkPBJQDPLHgiQPPXQH0HwntT
 rD312JhMYb6rixNSeECTRJnW2OAJ+kJM1gJBs5JfxLwM2egg7sv5fbmYiZzOwTS01DU9
 z0ly2aGNgsiNTFTx7bjM8mspMSWROePJDuXwP+KnYYhtnLiKq+swvsFNvyXOfIqTX2Xg
 Js0b2LenRnTHErgDcTlgNom0l3M/dw2uo0TIdZ9qWHXx8RsHwsbkWHHl61xtAsWNGdy8
 3uZgCkdFn6EbPpzakA+Z6u3A248uIiYqIfCETRw7ITnhsLsQWn35v6z/J5on7AqwIzFv
 tzFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFUD9+6rq47+UQmu6NwmVLucQaqcYZ5CaO3MElVNK9NGm7dQsOO3P+T/zCwmMKKniznqrtscta3HvCd@nongnu.org
X-Gm-Message-State: APuU4Z8UI4Vl8hTfbgXCAPhPOM/7X+nBhSwrKfvHjFhvYcg/ZjVQzNl3
 ZKw7FgCfGSglvQlkd50NVL4Knn0jb6BH44bhVVTiId7YrYUUb/6BAF4shaRXQi2HkvLEtFcgfbF
 wE1D8
X-Gm-Gg: AZFdTZe4pvEcd+hMoslruXZppO/AjSkmmVjPKWxd2qKn9YscJ+rCX4jDu45tN3+zrei
 6gD0DNmbAliwHQ6Mh8yulwrFPUZe3c4ZwR41Gwp7LbBFnMRr9lDd4sIejNEYntsoOxSdVsVLSf8
 SZPr+U69jgZloIufoPBQDv0ePqU3uKr2P9zeSxOfLF+ycFcZLqru1ahf/LdgbbR64r1x6W/Qkpc
 vZ+ICnAi47GlmA5SxYHv7ACqqJIc0jraRgn9NavbPAXjTe65UDTDLllpTovDtQZld1hiCR/shMg
 FKj4kzUsaIe1CL1xxmOtTfJUY2pCmmiDtGWTAapfn7ciFA9V4dbCHN/hEYCGq8cI8ZfQ73tdSC0
 dp1vKUkwwf13XcNL0XdHh3z1BYyfZuDbeeXblGvw2h0HuXrGRfsLcGN5ivh0AlmF0xL/AvK8ZU/
 7ziQB3+zJm4rnuRYCiXQM/NdAJyyA6541eMiQYmv2XbTc/gF4Ell1I4Dd+Ny08f+eEiuhac7brR
 ua51iz28qxHIw1RJi7CGbW6c3xFFAldrQYzFX8qKvBEn8zC34WVRr4+8zg2UZsk6Y1Ul1chALqj
 ANQawljdgQVBUtDk2FJAUHOnS6WKrWAf/bfQOhS1R45OxTOCNY/P1nybPz1Gbru2bv0bmq63xTC
 RI6UkvHUuFLjgKafSdB3k9UYBW6vKsUUi4g==
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbc5073e19mr211185005e9.30.1796296307449; 
 Thu, 03 Dec 2026 03:11:47 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:46 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 26/77] target/arm: GICv5 cpuif: Implement ICH_CONTEXTR_EL2
Date: Thu,  3 Dec 2026 11:10:27 +0000
Message-ID: <20261203111118.1380524-27-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ICH_CONTEXTR_EL2 register is how the hypervisor tells the GICv5
to make a VCPU for a VM resident on a CPU, so that the IRS will
forward virtual interrupts for that VCPU to this CPU. We implement
this similarly to the GICv5 stream protocol, which uses a
SetResident command to tell the IRS to make the VCPU resident.
This will always fail until we have implemented the IRS's
end of virtualization support.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_stream.h |  30 +++++++
 target/arm/cpu.h                   |   1 +
 hw/intc/arm_gicv5.c                |   8 ++
 target/arm/tcg/gicv5-cpuif.c       | 121 +++++++++++++++++++++++++++++
 target/arm/tcg/trace-events        |   1 +
 5 files changed, 161 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
index 21be859a233..162d55a8e6b 100644
--- a/include/hw/intc/arm_gicv5_stream.h
+++ b/include/hw/intc/arm_gicv5_stream.h
@@ -229,4 +229,34 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
 void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
                       GICv5IntType type, bool virtual);
 
+/**
+ * gicv5_set_resident
+ * @cs: GIC IRS to send command to
+ * @domain: interrupt domain to act on
+ * @valid: true if setting resident VPE, false to clear it
+ * @vpeid: identifier of the VPE to make resident
+ * @db: true to request a doorbell
+ * @dbpm: doorbell priority mask
+ * @vmid: Virtual Machine identifier
+ * @cpuidx: IRS CPU index of this CPU interface
+ *
+ * Tell the IRS to make the specified VPE resident for this CPU. This
+ * corresponds approximately to the stream protocol SetResident command.
+ *
+ * Returns the Fault state: false if the SetResident operation
+ * succeeded, true if the VPE could not be made resident. Clearing the
+ * VPE always succeeds and returns false.
+ *
+ * For QEMU this is a synchronous operation: the function does not return
+ * until the IRS has either succeeded or failed in making the VPE resident
+ * (including identifying whether there is a pending virtual interrupt for
+ * the VPE and forwarding it by calling gicv5_forward_interrupt() if so).
+ *
+ * Unlike the stream protocol (where the IRS knows which CPU it is talking
+ * to), we have to pass the cpuidx to tell the IRS which CPU we are.
+ */
+bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
+                        uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
+                        uint32_t cpuidx);
+
 #endif
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 5abfd2c95f7..21f9865dd8d 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -601,6 +601,7 @@ typedef struct CPUArchState {
         /* And for the virtual interrupt domain */
         GICv5PendingIrq virt_ppi_hppi;
 
+        uint64_t ich_contextr_el2;
         uint64_t ich_apr_el2;
         uint64_t ich_vctlr_el2;
         uint64_t ich_vmcr_el2;
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index d853e4126ca..f25dbd7b426 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1256,6 +1256,14 @@ txfail:
                   "physical address 0x" HWADDR_FMT_plx "\n", intid, l1_addr);
 }
 
+bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
+                        uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
+                        uint32_t cpuidx)
+{
+    /* Until we implement virtualization, SetResident always fails */
+    return true;
+}
+
 /* Data we need to pass through to irs_clean_lpi_cache_entry() */
 typedef struct CleanLPICacheUserData {
     GICv5Common *cs;
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 88844c332f8..e862afa966f 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -73,6 +73,14 @@ FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
 FIELD(ICH_VCTLR_EL2, EN, 0, 1)
 FIELD(ICH_VCTLR_EL2, V3, 1, 1)
 
+FIELD(ICH_CONTEXTR_EL2, VM, 0, 16)
+FIELD(ICH_CONTEXTR_EL2, VPE, 32, 16)
+FIELD(ICH_CONTEXTR_EL2, DBPM, 55, 5)
+FIELD(ICH_CONTEXTR_EL2, DB, 60, 1)
+FIELD(ICH_CONTEXTR_EL2, IRICHPPIDIS, 61, 1)
+FIELD(ICH_CONTEXTR_EL2, F, 62, 1)
+FIELD(ICH_CONTEXTR_EL2, V, 63, 1)
+
 /*
  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
  * and no legacy GICv3.3 vcpu interface (yet)
@@ -821,6 +829,110 @@ static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gicv5_update_virq_vfiq(env);
 }
 
+static void gic_ich_contextr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                   uint64_t value)
+{
+    GICv5Common *gic = gicv5_get_gic(env);
+    GICv5Domain domain = gicv5_logical_domain(env);
+    bool valid = FIELD_EX64(value, ICH_CONTEXTR_EL2, V);
+    uint32_t vpe = FIELD_EX64(value, ICH_CONTEXTR_EL2, VPE);
+    bool db = FIELD_EX64(value, ICH_CONTEXTR_EL2, DB);
+    uint8_t dbpm = FIELD_EX64(value, ICH_CONTEXTR_EL2, DBPM);
+    uint32_t vm = FIELD_EX64(value, ICH_CONTEXTR_EL2, VM);
+    uint32_t cpuidx = env->gicv5.cpuidx;
+    bool fault;
+    uint64_t oldval = env->gicv5_cpuif.ich_contextr_el2;
+    bool vm_vpe_changed = (oldval ^ value) & (R_ICH_CONTEXTR_EL2_VM_MASK |
+                                              R_ICH_CONTEXTR_EL2_VPE_MASK);
+    bool valid_changed = (oldval ^ value) & R_ICH_CONTEXTR_EL2_V_MASK;
+
+    /*
+     * DB and DBPM are RAZ: they are write-only fields that have
+     * an effect when V is changed from 1 to 0.
+     */
+    value &= ~(R_ICH_CONTEXTR_EL2_DB_MASK | R_ICH_CONTEXTR_EL2_DBPM_MASK);
+
+    raw_write(env, ri, value);
+
+    trace_gicv5_ich_contextr_write(cpuidx, value);
+
+    /*
+     * Changing V definitely causes us to make a new VPE resident, or
+     * remove the old one.
+     *
+     * Changing VPE or VM while V=1 is CONSTRAINED UNPREDICTABLE
+     * (R_VFKHN): we choose to make the new VPE resident so that we
+     * can trust that the information we have in the register matches
+     * what the IRS thinks the resident VPE is.
+     *
+     * For writes that don't trigger a change of resident VPE, we only
+     * need to update our copy of the register, and recalculate
+     * interrupts if IIRICHPPIDIS changed.
+     *
+     * If we do change the resident VPE, the interrupt recalculation
+     * will happen when the IRS calls gicv5_forward_interrupt().
+     */
+    if (!(valid_changed || (valid && vm_vpe_changed))) {
+        if ((oldval ^ value) & R_ICH_CONTEXTR_EL2_IRICHPPIDIS_MASK) {
+            gicv5_update_virq_vfiq(env);
+        }
+        return;
+    }
+
+    if (valid) {
+        /* Doorbell info is only relevant when clearing the VPE */
+        dbpm = 0;
+        db = false;
+    } else {
+        /* The IRS knows what the VPE is so we don't need to tell it */
+        vm = 0;
+        vpe = 0;
+    }
+
+    fault = gicv5_set_resident(gic, domain, valid, vpe, db, dbpm, vm, cpuidx);
+
+    if (valid) {
+        /*
+         * We only update F for a VPE set, not a clear.
+         *
+         * On a failure, it is CONSTRAINED UNPREDICTABLE whether V
+         * reads as 0 or 1 (R_NHCGW); we choose to set it to 0 so we
+         * can reliably use it to track whether a VPE is resident.  We
+         * use this for instance in GIC VDPEND: we trust the V and VM
+         * fields to be accurate.
+         */
+        value = env->gicv5_cpuif.ich_contextr_el2;
+        value = FIELD_DP64(value, ICH_CONTEXTR_EL2, F, fault);
+        if (fault) {
+            value = FIELD_DP64(value, ICH_CONTEXTR_EL2, V, 0);
+        }
+        env->gicv5_cpuif.ich_contextr_el2 = value;
+    }
+}
+
+static void gic_ich_contextr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    /*
+     * This register resets to zero, which includes telling the IRS
+     * that there is no longer a resident VPE for it.
+     *
+     * It doesn't matter if the domain we pass here doesn't match the
+     * domain of the VM/VPE: as with the GIC stream interface (see
+     * rule R_PYWKM) our IRS ignores the mismatch for a SetResident
+     * request with valid = false.
+     *
+     * As this is a reset fn we may get here before the GIC pointer
+     * has been set up yet, so unusually we need to check for NULL>
+     */
+    raw_write(env, ri, 0);
+    GICv5Common *gic = gicv5_get_gic(env);
+
+    if (gic) {
+        gicv5_set_resident(gic, gicv5_logical_domain(env),
+                           false, 0, false, 0, 0, env->gicv5.cpuidx);
+    }
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -1500,6 +1612,15 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
         .writefn = gic_ich_vctlr_write,
     },
+    {   .name = "ICH_CONTEXTR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 6,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb08,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_contextr_el2),
+        .writefn = gic_ich_contextr_write,
+        .resetfn = gic_ich_contextr_reset,
+    },
     {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
         .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 71f1369fcda..75f40c44f26 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -11,3 +11,4 @@ gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
 gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
 gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
+gicv5_ich_contextr_write(uint32_t cpuidx, uint64_t value) "cpuidx %d ICH_CONTEXTR_WRITE 0x%" PRIx64
-- 
2.43.0


