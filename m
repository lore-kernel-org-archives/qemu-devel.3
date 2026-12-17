Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F74606A33E
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QxkMiEAu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7AL-0003QT-Sh; Thu, 17 Dec 2026 03:48:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xe7AJ-0003Pw-3x; Thu, 17 Dec 2026 03:48:43 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xe7AE-0003HV-DV; Thu, 17 Dec 2026 03:48:42 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=9a2ilqvFbpwm/j8emYdtQDQI9h/CuElk92HpFKh4JhI=;
 b=QxkMiEAuHr/AkIm0yNQ5AgxFicEWIIqLoSDaKRmGJuXuUzOIem2DV9z923Xk4nw6D4jDNZayS
 zlCOa0abju2DOAvnkSszCBAErynB8z7JUSQg0Qvg/GGr6CLQUyFKOf9fXk8mSNTl81NBKSUa5Nq
 jbhjZqwXrHnBMPO99EWVF7Y=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jqkst3ScyzKm4N;
 Thu, 17 Dec 2026 16:46:42 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id CD1EE40578;
 Thu, 17 Dec 2026 16:48:16 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:48:16 +0800
Message-ID: <bb241640-db72-4616-b987-b4073bdd00fb@huawei.com>
Date: Thu, 17 Dec 2026 16:48:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/31] target/arm: Add support for MPAM CPU registers
To: Mohamed Mediouni <mohamed@unpredictable.fr>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <jonathan.cameron@oss.qualcomm.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <fustini@kernel.org>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-3-ruanjinjie@huawei.com>
 <9B20BB37-DA38-4AC5-9764-64E7810DBAC9@unpredictable.fr>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <9B20BB37-DA38-4AC5-9764-64E7810DBAC9@unpredictable.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mohamed,

在 2026/12/17 0:32, Mohamed Mediouni 写道:
> 
> 
>> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>>
>> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>>
>> Add the MPAM system registers for TCG: MPAMIDR_EL1 (RO) reporting 64
>> PARTIDs and 4 PMGs, and MPAM0_EL1/MPAM1_EL1.
>>
>> MPAM1_EL1.MPAMEN is the read-only copy of MPAM2_EL2.MPAMEN when EL2 is
>> implemented and EL3 is not, so an EL2 owner controls whether MPAM
>> is enabled for EL1. A write to MPAM1_EL1.MPAMEN does not change it.
>>
>> Advertise FEAT_MPAM via ID_AA64PFR0.MPAM, and MPAM v1.1 via
>> ID_AA64PFR1.MPAM_frac, for TCG CPUs.
>>
>> It is common to support MPAM on CPU cores, but not in the rest of the
>> system, so there is little disadvantage in always enabling these.
>>
>> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> Oh nevermind, saw that the define_mpam_el1_regs call is conditional.
> 
> Given that,
> 
> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Thanks for the review, guided by the below statement in the ARM manual,
add the conditional support.

"This register is present only when FEAT_MPAM is implemented."

Thanks,
Jinjie

>> ---
>> v3:
>> - Move MPAMIDR_EL1, MPAM0_EL1 and MPAM1_EL1 from v8_idregs[] into
>>  define_mpam_el1_regs(), and register them only when the CPU has
>>  FEAT_MPAM.
>> v2:
>> - MPAMIDR_EL1.HAS_TIDR is 1, so MPAM2_EL2.TIDR traps MPAMIDR_EL1 reads
>>  from EL1 to EL2; HAS_HCR stays 0 because the model does not
>>  implement MPAM virtualization.
>> - Report MPAM v1.1 via ID_AA64PFR1.MPAM_frac.
>> - MPAM1_EL1.MPAMEN is a read-only copy of MPAM2_EL2.MPAMEN when EL2 is
>>  implemented.
>> - Drop ARM_CP_ALIAS and give explicit reset values.
>> ---
>> target/arm/cpu-features.h |  17 ++++++
>> target/arm/cpu.c          |  25 ++++++++-
>> target/arm/cpu.h          |   5 ++
>> target/arm/helper.c       | 109 ++++++++++++++++++++++++++++++++++++--
>> 4 files changed, 149 insertions(+), 7 deletions(-)
>>
>> diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
>> index 9c53464051..fb8fa600ae 100644
>> --- a/target/arm/cpu-features.h
>> +++ b/target/arm/cpu-features.h
>> @@ -469,6 +469,23 @@ FIELD(MPAM2_EL2, PMG_I, 32, 8)
>> FIELD(MPAM2_EL2, PARTID_D, 16, 16)
>> FIELD(MPAM2_EL2, PARTID_I, 0, 16)
>>
>> +FIELD(MPAMIDR, PARTID_MAX, 0, 16)
>> +FIELD(MPAMIDR, HAS_HCR, 17, 1)
>> +FIELD(MPAMIDR, VPMR_MAX, 18, 3)
>> +FIELD(MPAMIDR, PMG_MAX, 32, 8)
>> +FIELD(MPAMIDR, HAS_ALTSP, 57, 1)
>> +FIELD(MPAMIDR, HAS_TIDR, 58, 1)
>> +FIELD(MPAMIDR, SP4, 59, 1)
>> +FIELD(MPAMIDR, HAS_FORCE_NS, 60, 1)
>> +FIELD(MPAMIDR, HAS_SDEFLT, 61, 1)
>> +FIELD(MPAM0_EL1, PARTID_D, 16, 16)
>> +FIELD(MPAM0_EL1, PMG_D, 40, 8)
>> +FIELD(MPAM1_EL1, PARTID_D, 16, 16)
>> +FIELD(MPAM1_EL1, PMG_D, 40, 8)
>> +FIELD(MPAM1_EL1, PARTID_I, 0, 16)
>> +FIELD(MPAM1_EL1, PMG_I, 32, 8)
>> +FIELD(MPAM1_EL1, MPAMEN, 63, 1)
>> +
>> FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
>>
>> FIELD(MVFR0, SIMDREG, 0, 4)
>> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
>> index dde03ffdd6..31a96c33d7 100644
>> --- a/target/arm/cpu.c
>> +++ b/target/arm/cpu.c
>> @@ -1329,6 +1329,9 @@ static const Property arm_cpu_has_el2_property =
>> static const Property arm_cpu_has_el3_property =
>>             DEFINE_PROP_BOOL("has_el3", ARMCPU, has_el3, true);
>>
>> +static const Property arm_cpu_has_mpam_property =
>> +            DEFINE_PROP_BOOL("has_mpam", ARMCPU, has_mpam, false);
>> +
>> static const Property arm_cpu_has_gcie_property =
>>             DEFINE_PROP_BOOL("has_gcie", ARMCPU, has_gcie, false);
>> #endif
>> @@ -1623,6 +1626,10 @@ static void arm_cpu_post_init(Object *obj)
>>     if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
>>         qdev_property_add_static(DEVICE(obj), &arm_cpu_has_el2_property);
>>     }
>> +
>> +    if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
>> +        qdev_property_add_static(DEVICE(obj), &arm_cpu_has_mpam_property);
>> +    }
>> #endif
>>
>>     if (arm_feature(&cpu->env, ARM_FEATURE_PMU)) {
>> @@ -2342,8 +2349,22 @@ static void arm_cpu_realizefn(DeviceState *dev, Error **errp)
>>         /* FEAT_AMU (Activity Monitors Extension) */
>>         FIELD_DP64_IDREG(isar, ID_AA64PFR0, AMU, 0);
>>         FIELD_DP32_IDREG(isar, ID_PFR0, AMU, 0);
>> -        /* FEAT_MPAM (Memory Partitioning and Monitoring Extension) */
>> -        FIELD_DP64_IDREG(isar, ID_AA64PFR0, MPAM, 0);
>> +        /*
>> +         * FEAT_MPAM (Memory Partitioning and Monitoring Extension).
>> +         * Only advertise it when the machine actually provides the MSCs:
>> +         * named CPU models must not gain the feature implicitly.
>> +         */
>> +        if (cpu->has_mpam) {
>> +            /* MPAM v1.1: major 1, minor 1. */
>> +            FIELD_DP64_IDREG(isar, ID_AA64PFR0, MPAM, 1);
>> +            FIELD_DP64_IDREG(isar, ID_AA64PFR1, MPAM_FRAC, 1);
>> +            cpu->isar.mpamidr_el1 =
>> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, PARTID_MAX, 63);
>> +            cpu->isar.mpamidr_el1 =
>> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, PMG_MAX, 3);
>> +            cpu->isar.mpamidr_el1 =
>> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, HAS_TIDR, 1);
>> +        }
>>     }
>>
>>     /* MPU can be configured out of a PMSA CPU either by setting has-mpu
>> diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>> index b485ae5150..c8b883b1dd 100644
>> --- a/target/arm/cpu.h
>> +++ b/target/arm/cpu.h
>> @@ -759,6 +759,8 @@ typedef struct CPUArchState {
>>     struct CPUBreakpoint *cpu_breakpoint[16];
>>     struct CPUWatchpoint *cpu_watchpoint[16];
>>
>> +    uint64_t mpam0_el1;
>> +    uint64_t mpam1_el1;
>>     uint64_t mpam2_el2;
>>
>>     /* Optional fault info across tlb lookup. */
>> @@ -1024,6 +1026,8 @@ struct ArchCPU {
>>     bool has_el2;
>>     /* CPU has security extension */
>>     bool has_el3;
>> +    /* CPU advertises FEAT_MPAM (machine must also provide the MSCs) */
>> +    bool has_mpam;
>>     /* CPU has PMU (Performance Monitor Unit) */
>>     bool has_pmu;
>>     /* CPU has VFP */
>> @@ -1128,6 +1132,7 @@ struct ArchCPU {
>>         uint32_t dbgdevid;
>>         uint32_t dbgdevid1;
>>         uint64_t reset_pmcr_el0;
>> +        uint64_t mpamidr_el1;
>>         uint64_t idregs[NUM_ID_IDX];
>>     } isar;
>>     uint32_t reset_fpsid;
>> diff --git a/target/arm/helper.c b/target/arm/helper.c
>> index b52eaf5da3..86564dc812 100644
>> --- a/target/arm/helper.c
>> +++ b/target/arm/helper.c
>> @@ -6554,13 +6554,14 @@ static const ARMCPRegInfo fgwte3_reginfo[] = {
>>
>> /*
>>  * The emulated PE implements MPAM v1.1 (ID_AA64PFR0_EL1.MPAM == 1 and
>> - * ID_AA64PFR1_EL1.MPAM_FRAC == 1).  The alternative PARTID spaces and
>> - * MPAM3_EL3 are not implemented (no RME, no EL3 in this model), so
>> - * MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as zero and those
>> - * fields are RES0.
>> + * ID_AA64PFR1_EL1.MPAM_FRAC == 1).  MPAM2_EL2.TIDR is implemented and
>> + * traps MPAMIDR_EL1 reads from EL1 to EL2 (D24.12.3).  The alternative
>> + * PARTID spaces and MPAM3_EL3 are not implemented (no RME, no EL3 in
>> + * this model), so MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as
>> + * zero and those fields are RES0.
>>  */
>> #define MPAM2_EL2_VALID_MASK \
>> -    (R_MPAM2_EL2_MPAMEN_MASK | \
>> +    (R_MPAM2_EL2_MPAMEN_MASK | R_MPAM2_EL2_TIDR_MASK | \
>>      R_MPAM2_EL2_EnMPAMSM_MASK | \
>>      R_MPAM2_EL2_TRAPMPAM0EL1_MASK | R_MPAM2_EL2_TRAPMPAM1EL1_MASK | \
>>      R_MPAM2_EL2_PMG_D_MASK | R_MPAM2_EL2_PMG_I_MASK | \
>> @@ -6581,6 +6582,103 @@ static const ARMCPRegInfo mpam2_el2_reginfo = {
>>     .writefn = mpam2_el2_write, .raw_writefn = raw_write,
>> };
>>
>> +#define MPAM0_EL1_VALID_MASK \
>> +    (R_MPAM0_EL1_PARTID_D_MASK | R_MPAM0_EL1_PMG_D_MASK)
>> +
>> +#define MPAM1_EL1_VALID_MASK \
>> +    (R_MPAM1_EL1_MPAMEN_MASK | R_MPAM1_EL1_PARTID_D_MASK | \
>> +     R_MPAM1_EL1_PMG_D_MASK | R_MPAM1_EL1_PARTID_I_MASK | \
>> +     R_MPAM1_EL1_PMG_I_MASK)
>> +
>> +static void mpam0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>> +                            uint64_t value)
>> +{
>> +    raw_write(env, ri, value & MPAM0_EL1_VALID_MASK);
>> +}
>> +
>> +/*
>> + * D24.12.2: when EL2 is implemented and EL3 is not, MPAM1_EL1 bit [63] is
>> + * architecturally mapped to MPAM2_EL2[63] and is read-only, reading
>> + * MPAM2_EL2.MPAMEN. MPAM2_EL2.MPAMEN is the writable MPAM enable control
>> + * in that case (D21.1.6).
>> + */
>> +static uint64_t mpam1_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
>> +{
>> +    uint64_t value = env->mpam1_el1;
>> +
>> +    if (arm_feature(env, ARM_FEATURE_EL2)) {
>> +        value = deposit64(value, 63, 1, extract64(env->mpam2_el2, 63, 1));
>> +    }
>> +    return value;
>> +}
>> +
>> +static void mpam1_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>> +                            uint64_t value)
>> +{
>> +    if (arm_feature(env, ARM_FEATURE_EL2)) {
>> +        value = deposit64(value, 63, 1, extract64(env->mpam2_el2, 63, 1));
>> +    }
>> +    raw_write(env, ri, value & MPAM1_EL1_VALID_MASK);
>> +}
>> +
>> +static CPAccessResult access_mpamidr(CPUARMState *env,
>> +                                      const ARMCPRegInfo *ri, bool isread)
>> +{
>> +    /* MPAM2_EL2.TIDR: traps MPAMIDR_EL1 reads from EL1 to EL2. */
>> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
>> +        (env->mpam2_el2 & R_MPAM2_EL2_TIDR_MASK)) {
>> +        return CP_ACCESS_TRAP_EL2;
>> +    }
>> +    return CP_ACCESS_OK;
>> +}
>> +
>> +static CPAccessResult access_mpam1(CPUARMState *env,
>> +                                   const ARMCPRegInfo *ri, bool isread)
>> +{
>> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
>> +        (env->mpam2_el2 & R_MPAM2_EL2_TRAPMPAM1EL1_MASK)) {
>> +        return CP_ACCESS_TRAP_EL2;
>> +    }
>> +    return CP_ACCESS_OK;
>> +}
>> +
>> +static CPAccessResult access_mpam0(CPUARMState *env,
>> +                                   const ARMCPRegInfo *ri, bool isread)
>> +{
>> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
>> +        (env->mpam2_el2 & R_MPAM2_EL2_TRAPMPAM0EL1_MASK)) {
>> +        return CP_ACCESS_TRAP_EL2;
>> +    }
>> +    return CP_ACCESS_OK;
>> +}
>> +
>> +static void define_mpam_el1_regs(ARMCPU *cpu)
>> +{
>> +    ARMCPRegInfo mpam_el1_reginfo[] = {
>> +        { .name = "MPAMIDR_EL1", .state = ARM_CP_STATE_AA64,
>> +          .opc0 = 3, .opc1 = 0, .crn = 0xa, .crm = 4, .opc2 = 4,
>> +          .access = PL1_R, .type = ARM_CP_CONST,
>> +          .accessfn = access_mpamidr,
>> +          .resetvalue = cpu->isar.mpamidr_el1 },
>> +        { .name = "MPAM0_EL1", .state = ARM_CP_STATE_AA64,
>> +          .opc0 = 3, .opc1 = 0, .crn = 0xa, .crm = 5, .opc2 = 1,
>> +          .access = PL1_RW, .accessfn = access_mpam0,
>> +          .fieldoffset = offsetof(CPUARMState, mpam0_el1),
>> +          .resetvalue = 0,
>> +          .writefn = mpam0_el1_write, .raw_writefn = raw_write },
>> +        { .name = "MPAM1_EL1", .state = ARM_CP_STATE_AA64,
>> +          .opc0 = 3, .opc1 = 0, .crn = 0xa, .crm = 5, .opc2 = 0,
>> +          .access = PL1_RW, .accessfn = access_mpam1,
>> +          .fieldoffset = offsetof(CPUARMState, mpam1_el1),
>> +          .resetvalue = R_MPAM1_EL1_MPAMEN_MASK,
>> +          .readfn = mpam1_el1_read,
>> +          .writefn = mpam1_el1_write, .raw_writefn = raw_write },
>> +    };
>> +
>> +    define_arm_cp_regs(cpu, mpam_el1_reginfo);
>> +}
>> +
>> +
>> void register_cp_regs_for_features(ARMCPU *cpu)
>> {
>>     /* Register all the coprocessor registers based on feature bits */
>> @@ -7809,6 +7907,7 @@ void register_cp_regs_for_features(ARMCPU *cpu)
>>
>>     if (cpu_isar_feature(aa64_mpam, cpu)) {
>>         define_one_arm_cp_reg(cpu, &mpam2_el2_reginfo);
>> +        define_mpam_el1_regs(cpu);
>>     }
>>
>>     if (cpu_isar_feature(aa64_sme, cpu)) {
>> -- 
>> 2.34.1
>>
>>
> 


