Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C1C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=univ-grenoble-alpes.fr header.i=@univ-grenoble-alpes.fr header.a=rsa-sha256 header.s=2020 header.b=yeexDOeC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZApi-0004er-RO; Thu, 03 Dec 2026 12:43:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <frederic.petrot@univ-grenoble-alpes.fr>)
 id 1xZApb-0004cq-1G; Thu, 03 Dec 2026 12:42:57 -0500
Received: from zm-mta-out-3.u-ga.fr ([152.77.200.56])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <frederic.petrot@univ-grenoble-alpes.fr>)
 id 1xZApX-0000zM-SO; Thu, 03 Dec 2026 12:42:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=univ-grenoble-alpes.fr; s=2020; t=1796319758;
 bh=Jr6UQlkU18hQlH+ZU3huFS/mAY5JsU+AYcwChKK0FDg=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=yeexDOeCKNqsFamev5EP3x1eMig9w/c4O95RbVbm8PiAOkpOZM1/WAlbsjl7/di3H
 lRyh8Z/a7b3o2M1BG7yPFUkwV8UxeoCp+hH+Ix6Tv7KFHs5aa1CrTQ4XWml7mttTeT
 sFXSazqIIMndvseL0ufVZiSLQbwPaYRelDFaI7YX5yXFALsR4ZJbypgslXgXNNXU4q
 UF13klShO0Ak+tpf57YKo00PprB1Nr1j2TtfqfHJnfU1inNy3u4c7P8M/MYtjakaH6
 C8WrB6clntu6i8NsaDJAKOUJBdTq2fjcKM/cCUjym3WwLt5wVhF3CZ/YbRNa53LvyR
 Odlh1DaOl5l4A==
Received: from mailhub-1.u-ga.fr (mailhub-1.u-ga.fr [129.88.178.98])
 by zm-mta-out-3.u-ga.fr (Postfix) with ESMTP id 4CDFE40245;
 Thu,  3 Dec 2026 18:42:38 +0100 (CET)
Received: from smtps.univ-grenoble-alpes.fr (smtps2.u-ga.fr [152.77.18.2])
 by mailhub-1.u-ga.fr (Postfix) with ESMTP id 4942DFF853;
 Thu,  3 Dec 2026 18:42:38 +0100 (CET)
Received: from [192.168.252.47] (unknown [78.242.33.130])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: petrotf@univ-grenoble-alpes.fr)
 by smtps.univ-grenoble-alpes.fr (Postfix) with ESMTPSA id F404F140105;
 Thu, 03 Dec 2026 18:42:34 +0100 (CET)
Message-ID: <b38189bf-4539-4b15-b53c-5e714eb26d66@univ-grenoble-alpes.fr>
Date: Thu, 3 Dec 2026 18:42:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] target/riscv: fix riscv_cpu_do_interrupt sanitize
 error for x-rv128
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261120122741.33727-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261120122741.33727-3-frederic.petrot@univ-grenoble-alpes.fr>
 <1f0c75d3-f700-4577-9eef-85ed67b61c54@oss.qualcomm.com>
Content-Language: en-US, fr
From: =?UTF-8?B?RnLDqWTDqXJpYyBQw6l0cm90?=
 <frederic.petrot@univ-grenoble-alpes.fr>
In-Reply-To: <1f0c75d3-f700-4577-9eef-85ed67b61c54@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Greylist: Whitelist-UGA SMTP Authentifie (petrotf@univ-grenoble-alpes.fr)
 via submission-587 ACL (41)
Received-SPF: pass client-ip=152.77.200.56;
 envelope-from=frederic.petrot@univ-grenoble-alpes.fr;
 helo=zm-mta-out-3.u-ga.fr
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 17:43, Daniel Henrique Barboza wrote:
> Hi,
> 
> 
> On 11/20/2026 9:27 AM, frederic.petrot@univ-grenoble-alpes.fr wrote:
>> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
>>
>> UndefinedBehaviorSanitizer reports an undefined behavior when setting
>> the Interrupt flag (msb) in the [ms]cause registers due to an out of
>> bounds shift.
>>
>> To prevent this, we introduce fields to hold the interrupt flag in
>> all "versions" of the cause register and build the expected
>> values on the fly by oring it with the proper cause.
>> Handling of vscause assumes it has the same xlen than cause.
>>
>> Fixes: 58597bfeab45 ("target/riscv: Correct mcause/scause bit width for RV32 
>> in RV64 QEMU")
>> Reported-by: Peter Maydell <peter.maydell@linaro.org>
>> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
>> ---
>>   target/riscv/cpu.c            |  1 +
>>   target/riscv/cpu.h            |  4 ++
>>   target/riscv/tcg/cpu_helper.c | 20 +++++++--
>>   target/riscv/tcg/csr.c        | 79 +++++++++++++++++++++++++++++++----
>>   4 files changed, 93 insertions(+), 11 deletions(-)
>>
>> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
>> index 15c27f4ce4..3e2f739c4e 100644
>> --- a/target/riscv/cpu.c
>> +++ b/target/riscv/cpu.c
>> @@ -1021,6 +1021,7 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType 
>> type)
>>       env->mstatus = set_field(env->mstatus, MSTATUS_SBE, cpu->cfg.big_endian);
>>       env->mstatus = set_field(env->mstatus, MSTATUS_UBE, cpu->cfg.big_endian);
>>       env->mcause = 0;
>> +    env->mcause_int = 0;
>>       env->miclaim = MIP_SGEIP;
>>       env->pc = env->resetvec;
>>       env->bins = 0;
>> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
>> index 49a1186bdb..e7fe1102c3 100644
>> --- a/target/riscv/cpu.h
>> +++ b/target/riscv/cpu.h
>> @@ -354,10 +354,12 @@ struct CPUArchState {
>>       uint64_t stvec;
>>       uint64_t sepc;
>>       uint64_t scause;
>> +    uint64_t scause_int;
>>       uint64_t mtvec;
>>       uint64_t mepc;
>>       uint64_t mcause;
>> +    uint64_t mcause_int;
>>       uint64_t mtval;  /* since: priv-1.10.0 */
>>       uint64_t mctrctl;
>> @@ -417,6 +419,7 @@ struct CPUArchState {
>>       uint64_t vsscratch;
>>       uint64_t vsepc;
>>       uint64_t vscause;
>> +    uint64_t vscause_int;
>>       uint64_t vstval;
>>       uint64_t vsatp;
>> @@ -431,6 +434,7 @@ struct CPUArchState {
>>       uint64_t sscratch_hs;
>>       uint64_t sepc_hs;
>>       uint64_t scause_hs;
>> +    uint64_t scause_int_hs;
>>       uint64_t stval_hs;
>>       uint64_t satp_hs;
>>       uint64_t mstatus_hs;
>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>> index 58e98e975c..a3ba7e9c42 100644
>> --- a/target/riscv/tcg/cpu_helper.c
>> +++ b/target/riscv/tcg/cpu_helper.c
>> @@ -585,7 +585,9 @@ void riscv_cpu_swap_hypervisor_regs(CPURISCVState *env)
>>           env->sepc = env->sepc_hs;
>>           env->vscause = env->scause;
>> +        env->vscause_int = env->scause_int;
>>           env->scause = env->scause_hs;
>> +        env->scause_int = env->scause_int_hs;
>>           env->vstval = env->stval;
>>           env->stval = env->stval_hs;
>> @@ -608,7 +610,9 @@ void riscv_cpu_swap_hypervisor_regs(CPURISCVState *env)
>>           env->sepc = env->vsepc;
>>           env->scause_hs = env->scause;
>> +        env->scause_int_hs = env->scause_int;
>>           env->scause = env->vscause;
>> +        env->scause_int = env->vscause_int;
>>           env->stval_hs = env->stval;
>>           env->stval = env->vstval;
>> @@ -2375,7 +2379,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>>           }
>>           env->mstatus = s;
>>           sxlen = 16 << riscv_cpu_sxl(env);
>> -        env->scause = cause | ((target_ulong)async << (sxlen - 1));
>> +        env->scause = cause;
>> +        if (riscv_cpu_sxl(env) != MXL_RV128) {
>> +            env->scause_int = (target_ulong)async << (sxlen - 1);
>> +        } else {
>> +            env->scause_int = (target_ulong)async << 63;
>> +        }
> 
> This won't build for riscv32-softmmu:
> 
> ../target/riscv/tcg/cpu_helper.c: In function ‘riscv_cpu_do_interrupt’:
> ../target/riscv/tcg/cpu_helper.c:2386:51: error: left shift count >= width of 
> type [-Werror=shift-count-overflow]
>   2386 |             env->scause_int = (target_ulong)async << 63;
>        |                                                   ^~
> 
> 
> include/exec/target_ulong.h defines the 'target_ulong' type as a type that varies
> with the target bit len.  Building a riscv32 target will make target_ulong become
> an uint32_t, and then we can't do a 63 lshift.
> 
> env->scause_int is an uint64_t type though. A potential fix here is to use an 
> uint64_t cast
> for 'async'.  Same thing for the env->mcause_int below.

   Outch, sorry for that !
   Interestingly enough (or not!), I used
   ../configure --target-list=riscv64-softmmu,riscv32-softmmu --cc=clang 
--cxx=clang++
   so as to trigger the error Peter reported, and clang is more that happy
   with that code, and does not failed as gcc does, with the default cc in
   configure.
   I'll have to make sure I'll test both compilers in the future.

   Thanks Daniel for the feedback, and I'll send a respin in a moment.
   Frédéric
   >
> 
> Thanks,
> Daniel
> 
> 
> 
>>           env->sepc = env->pc;
>>           env->stval = tval;
>>           env->htval = htval;
>> @@ -2447,9 +2456,14 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>>               s = set_field(s, MSTATUS_MDT, 1);
>>           }
>>           env->mstatus = s;
>> -        env->mcause = cause | ((target_ulong)async << (mxlen - 1));
>> +        env->mcause = cause;
>> +        if (riscv_cpu_mxl(env) != MXL_RV128) {
>> +            env->mcause_int = (target_ulong)async << (mxlen - 1);
>> +        } else {
>> +            env->mcause_int = (target_ulong)async << 63;
>> +        }
>>           if (smode_double_trap) {
>> -            env->mtval2 = env->mcause;
>> +            env->mtval2 = env->mcause_int | env->mcause;
>>               env->mcause = RISCV_EXCP_DOUBLE_TRAP;
>>           } else {
>>               env->mtval2 = mtval2;
>> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
>> index c3ef16cf1a..9549f5e6c5 100644
>> --- a/target/riscv/tcg/csr.c
>> +++ b/target/riscv/tcg/csr.c
>> @@ -3234,14 +3234,37 @@ static RISCVException write_mepc(CPURISCVState *env, 
>> int csrno,
>>   static RISCVException read_mcause(CPURISCVState *env, int csrno,
>>                                     target_ulong *val)
>>   {
>> -    *val = env->mcause;
>> +    *val = env->mcause_int | env->mcause;
>>       return RISCV_EXCP_NONE;
>>   }
>> +static uint64_t cause_int_mask(RISCVMXL xl)
>> +{
>> +    g_assert(xl != MXL_RV128);
>> +    return 1ULL << ((16 << xl) - 1);
>> +}
>> +
>>   static RISCVException write_mcause(CPURISCVState *env, int csrno,
>>                                      target_ulong val, uintptr_t ra)
>>   {
>> -    env->mcause = val;
>> +    env->mcause = val & (cause_int_mask(riscv_cpu_xlen(env)) - 1);
>> +    env->mcause_int = val & cause_int_mask(riscv_cpu_xlen(env));
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>> +static RISCVException read_mcause_i128(CPURISCVState *env, int csrno,
>> +                                       Int128 *val)
>> +{
>> +    *val = int128_make128(env->mcause, env->mcause_int);
>> +
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>> +static RISCVException write_mcause_i128(CPURISCVState *env, int csrno,
>> +                                        Int128 val)
>> +{
>> +    env->mcause = int128_getlo(val);
>> +    env->mcause_int = int128_gethi(val);
>>       return RISCV_EXCP_NONE;
>>   }
>> @@ -4494,14 +4517,31 @@ static RISCVException write_sepc(CPURISCVState *env, 
>> int csrno,
>>   static RISCVException read_scause(CPURISCVState *env, int csrno,
>>                                     target_ulong *val)
>>   {
>> -    *val = env->scause;
>> +    *val = env->scause_int | env->scause;
>>       return RISCV_EXCP_NONE;
>>   }
>>   static RISCVException write_scause(CPURISCVState *env, int csrno,
>>                                      target_ulong val, uintptr_t ra)
>>   {
>> -    env->scause = val;
>> +    env->scause = val & (cause_int_mask(riscv_cpu_sxl(env)) - 1);
>> +    env->scause_int = val & cause_int_mask(riscv_cpu_sxl(env));
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>> +static RISCVException read_scause_i128(CPURISCVState *env, int csrno,
>> +                                       Int128 *val)
>> +{
>> +    *val = int128_make128(env->scause, env->scause_int);
>> +
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>> +static RISCVException write_scause_i128(CPURISCVState *env, int csrno,
>> +                                        Int128 val)
>> +{
>> +    env->scause = int128_getlo(val);
>> +    env->scause_int = int128_gethi(val);
>>       return RISCV_EXCP_NONE;
>>   }
>> @@ -5532,14 +5572,16 @@ static RISCVException write_vsepc(CPURISCVState *env, 
>> int csrno,
>>   static RISCVException read_vscause(CPURISCVState *env, int csrno,
>>                                      target_ulong *val)
>>   {
>> -    *val = env->vscause;
>> +    *val = env->vscause_int | env->vscause;
>>       return RISCV_EXCP_NONE;
>>   }
>>   static RISCVException write_vscause(CPURISCVState *env, int csrno,
>>                                       target_ulong val, uintptr_t ra)
>>   {
>> -    env->vscause = val;
>> +    /* Assumes vxlen == sxlen */
>> +    env->vscause = val & (cause_int_mask(riscv_cpu_sxl(env)) - 1);
>> +    env->vscause_int = val & cause_int_mask(riscv_cpu_sxl(env));
>>       return RISCV_EXCP_NONE;
>>   }
>> @@ -5632,6 +5674,24 @@ static RISCVException write_pmpcfg(CPURISCVState *env, 
>> int csrno,
>>       return RISCV_EXCP_NONE;
>>   }
>> +static RISCVException read_pmpcfg_i128(CPURISCVState *env, int csrno,
>> +                                       Int128 *val)
>> +{
>> +    uint32_t reg_index = csrno - CSR_PMPCFG0;
>> +
>> +    *val = pmpcfg_csr_read_i128(env, reg_index);
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>> +static RISCVException write_pmpcfg_i128(CPURISCVState *env, int csrno,
>> +                                        Int128 val)
>> +{
>> +    uint32_t reg_index = csrno - CSR_PMPCFG0;
>> +
>> +    pmpcfg_csr_write_i128(env, reg_index, val);
>> +    return RISCV_EXCP_NONE;
>> +}
>> +
>>   static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
>>                                      target_ulong *val)
>>   {
>> @@ -6227,7 +6287,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>>       [CSR_MSCRATCH] = { "mscratch", any,  read_mscratch, write_mscratch,
>>                          NULL, read_mscratch_i128, write_mscratch_i128   },
>>       [CSR_MEPC]     = { "mepc",     any,  read_mepc,     write_mepc     },
>> -    [CSR_MCAUSE]   = { "mcause",   any,  read_mcause,   write_mcause   },
>> +    [CSR_MCAUSE]   = { "mcause",   any,  read_mcause,   write_mcause,
>> +                        NULL, read_mcause_i128, write_mcause_i128      },
>>       [CSR_MTVAL]    = { "mtval",    any,  read_mtval,    write_mtval    },
>>       [CSR_MIP]      = { "mip",      any,  NULL,    NULL, rmw_mip        },
>> @@ -6362,7 +6423,9 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>>       [CSR_SSCRATCH] = { "sscratch", smode, read_sscratch, write_sscratch,
>>                          NULL, read_sscratch_i128, write_sscratch_i128    },
>>       [CSR_SEPC]     = { "sepc",     smode, read_sepc,     write_sepc     },
>> -    [CSR_SCAUSE]   = { "scause",   smode, read_scause,   write_scause   },
>> +    [CSR_SCAUSE]   = { "scause",   smode, read_scause,   write_scause,
>> +                       NULL, read_scause_i128, write_scause_i128        },
>> +
>>       [CSR_STVAL]    = { "stval",    smode, read_stval,    write_stval    },
>>       [CSR_SIP]      = { "sip",      smode, NULL,    NULL, rmw_sip        },
>>       [CSR_STIMECMP] = { "stimecmp", sstc, read_stimecmp, write_stimecmp,
> 

-- 
+---------------------------------------------------------------------------+
| Frédéric Pétrot, Pr. Grenoble INP-UGA@Ensimag/TIMA, MADMAX UGA/CNRS/Inria |
| Mob/Pho: +33 6 74 57 99 65/+33 4 76 57 48 70      Ad augusta  per angusta |
| http://tima.univ-grenoble-alpes.fr frederic.petrot@univ-grenoble-alpes.fr |
+---------------------------------------------------------------------------+


