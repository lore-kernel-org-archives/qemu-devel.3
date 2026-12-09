Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190CA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K0oQlFFv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb6no-0004Wk-MO; Tue, 08 Dec 2026 20:49:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xb6nR-0004Vc-9g; Tue, 08 Dec 2026 20:48:41 -0500
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xb6nN-00013v-3h; Tue, 08 Dec 2026 20:48:41 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=dnAI++tyJUzT7Gr+P3IVoEqwgd2JuICLvUYDiN3W1Vc=;
 b=K0oQlFFvrNdn3nC2Wl3YSJ4GEYQEz3YLmimOy5BqqLWrfTQ+vHMN8GgpRVbLeMXH4pvO3/FrG
 u8JCQj8/qcgeHJe6IVL9DfhO6vIB9moak7g7ZjXSCzRj+1fYdr3mA6ZR14WJBK48Y/+lgN6oPpT
 xY5J6GXr7Md/huIyBTnwOSw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jkdwx00n3zLlv5;
 Wed,  9 Dec 2026 09:46:40 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 4B22840561;
 Wed,  9 Dec 2026 09:48:15 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 09:48:14 +0800
Message-ID: <e361c03d-554f-4adf-a900-b014f46a292f@huawei.com>
Date: Wed, 9 Dec 2026 09:48:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/29] target/arm: Add the MPAM2_EL2 register
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-2-ruanjinjie@huawei.com>
 <20261208135718.00007068@oss.qualcomm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261208135718.00007068@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.222;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout07.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Hi Jonathan,

在 2026/12/9 5:57, Jonathan Cameron 写道:
> On Tue, 8 Dec 2026 11:57:45 +0800
> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
>> FEAT_MPAM's EL2 register is missing.  The MPAM enable path
>> unconditionally clears MPAM2_EL2, so an EL2 owner that enables MPAM takes
>> an UNDEFINED exception.
>>
>> Register it as a normal EL2 read/write register backed by CPU state.
>>
>> The model implements MPAM v1.1 without the MPAM virtualization
>> option, so:
>> - MPAMIDR_EL1.HAS_HCR reads 0, MPAMHCR_EL2 and the MPAMVPM<n>_EL2
>>   registers therefore do not exist, and a direct access to MPAMHCR_EL2
>>   is UNDEFINED.
>> - HAS_ALTSP is 0 because the alternative PARTID spaces are not
>>   modelled, so the ALTSP_* fields are RES0.
>>
>> MPAMEN resets to 1 because the modelled firmware has enabled MPAM:
>> no firmware in the virt machine programs it, and the enable path only
>> probes for MPAM after it finds MPAMEN set.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Looks good to me.  Only question I'd have is where pople prefer
> the callbacks to be in the file.  No idea if there is some ordering
> I'm missing or it is fine where you have them.

You reminded me, I think the order is not right! Maybe we could
reference mdcr_el2 and mdcr_el2_write() and put it in EL2 registers, as
".opc0 = 3, .opc1 = 4", which is same as MPAM2_EL2, but now it is
inserted into the EL1 registers with ".opc0 = 3, .opc1 = 0".

 7352         ARMCPRegInfo mdcr_el2 = {
 7353             .name = "MDCR_EL2", .state = ARM_CP_STATE_BOTH, .type
= ARM_CP_IO,
 7354             .opc0 = 3, .opc1 = 4, .crn = 1, .crm = 1, .opc2 = 1,
 7355             .writefn = mdcr_el2_write,
 7356             .access = PL2_RW, .resetvalue = pmu_num_counters(env),
 7357             .fieldoffset = offsetof(CPUARMState, cp15.mdcr_el2),
 7358         };

And this register is present only when FEAT_MPAM is implemented, maybe
we should do it like this:

  921     if (cpu_isar_feature(aa64_hcx, cpu)) {
 7922         define_one_arm_cp_reg(cpu, &hcrx_el2_reginfo);
 7923     }

Best regards,
Jinjie

> 
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
>> ---
>> v2:
>> - Drop ARM_CP_ALIAS and give the registers explicit reset values.
>> - Do not add MPAMHCR_EL2, the model does not implement MPAM
>>   virtualization, so HAS_HCR is 0 and the register must be UNDEFINED.
>> - ALTSP_* is RES0 (HAS_ALTSP is 0, MPAM v1.1).
>> - Reset MPAMEN to 1 to model firmware that has enabled MPAM.
>> ---
>>  target/arm/cpu-features.h | 10 ++++++++++
>>  target/arm/cpu.h          |  2 ++
>>  target/arm/helper.c       | 26 ++++++++++++++++++++++++++
>>  3 files changed, 38 insertions(+)
>>
>> diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
>> index b0edec2837..05780c2dcf 100644
>> --- a/target/arm/cpu-features.h
>> +++ b/target/arm/cpu-features.h
>> @@ -459,6 +459,16 @@ FIELD(DBGDEVID, DOUBLELOCK, 20, 4)
>>  FIELD(DBGDEVID, AUXREGS, 24, 4)
>>  FIELD(DBGDEVID, CIDMASK, 28, 4)
>>  
>> +FIELD(MPAM2_EL2, MPAMEN, 63, 1)
>> +FIELD(MPAM2_EL2, TIDR, 58, 1)
>> +FIELD(MPAM2_EL2, EnMPAMSM, 50, 1)
>> +FIELD(MPAM2_EL2, TRAPMPAM0EL1, 49, 1)
>> +FIELD(MPAM2_EL2, TRAPMPAM1EL1, 48, 1)
>> +FIELD(MPAM2_EL2, PMG_D, 40, 8)
>> +FIELD(MPAM2_EL2, PMG_I, 32, 8)
>> +FIELD(MPAM2_EL2, PARTID_D, 16, 16)
>> +FIELD(MPAM2_EL2, PARTID_I, 0, 16)
>> +
>>  FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
>>  
>>  FIELD(MVFR0, SIMDREG, 0, 4)
>> diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>> index b2f393f501..b485ae5150 100644
>> --- a/target/arm/cpu.h
>> +++ b/target/arm/cpu.h
>> @@ -759,6 +759,8 @@ typedef struct CPUArchState {
>>      struct CPUBreakpoint *cpu_breakpoint[16];
>>      struct CPUWatchpoint *cpu_watchpoint[16];
>>  
>> +    uint64_t mpam2_el2;
>> +
>>      /* Optional fault info across tlb lookup. */
>>      ARMMMUFaultInfo *tlb_fi;
>>  
>> diff --git a/target/arm/helper.c b/target/arm/helper.c
>> index f413b15eb7..259637b552 100644
>> --- a/target/arm/helper.c
>> +++ b/target/arm/helper.c
>> @@ -6552,6 +6552,26 @@ static const ARMCPRegInfo fgwte3_reginfo[] = {
>>      },
>>  };
>>  
>> +/*
>> + * The emulated PE implements MPAM v1.1 (ID_AA64PFR0_EL1.MPAM == 1 and
>> + * ID_AA64PFR1_EL1.MPAM_FRAC == 1).  The alternative PARTID spaces and
>> + * MPAM3_EL3 are not implemented (no RME, no EL3 in this model), so
>> + * MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as zero and those
>> + * fields are RES0.
>> + */
>> +#define MPAM2_EL2_VALID_MASK \
>> +    (R_MPAM2_EL2_MPAMEN_MASK | \
>> +     R_MPAM2_EL2_EnMPAMSM_MASK | \
>> +     R_MPAM2_EL2_TRAPMPAM0EL1_MASK | R_MPAM2_EL2_TRAPMPAM1EL1_MASK | \
>> +     R_MPAM2_EL2_PMG_D_MASK | R_MPAM2_EL2_PMG_I_MASK | \
>> +     R_MPAM2_EL2_PARTID_D_MASK | R_MPAM2_EL2_PARTID_I_MASK)
>> +
>> +static void mpam2_el2_write(CPUARMState *env, const ARMCPRegInfo *ri,
>> +                            uint64_t value)
>> +{
>> +    raw_write(env, ri, value & MPAM2_EL2_VALID_MASK);
>> +}
>> +
>>  void register_cp_regs_for_features(ARMCPU *cpu)
>>  {
>>      /* Register all the coprocessor registers based on feature bits */
>> @@ -6925,6 +6945,12 @@ void register_cp_regs_for_features(ARMCPU *cpu)
>>                .access = PL1_R, .type = ARM_CP_CONST,
>>                .accessfn = access_tid3,
>>                .resetvalue = cpu->isar.mvfr0 },
>> +            { .name = "MPAM2_EL2", .state = ARM_CP_STATE_AA64,
>> +              .opc0 = 3, .opc1 = 4, .crn = 0xa, .crm = 5, .opc2 = 0,
>> +              .access = PL2_RW,
>> +              .fieldoffset = offsetof(CPUARMState, mpam2_el2),
>> +              .resetvalue = R_MPAM2_EL2_MPAMEN_MASK,
>> +              .writefn = mpam2_el2_write, .raw_writefn = raw_write },
>>              { .name = "MVFR1_EL1", .state = ARM_CP_STATE_AA64,
>>                .opc0 = 3, .opc1 = 0, .crn = 0, .crm = 3, .opc2 = 1,
>>                .access = PL1_R, .type = ARM_CP_CONST,
> 


