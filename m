Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73608606A329
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D578QyYA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcmdJ-0000Nv-3n; Sun, 13 Dec 2026 11:41:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcmdA-0000MX-4B; Sun, 13 Dec 2026 11:41:00 -0500
Received: from [115.124.30.99] (helo=out30-99.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcmcx-0001Gl-Qf; Sun, 13 Dec 2026 11:40:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797180025; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=9Io/cIwHoxOwh+HRGn/d9lAkIJADhF+ZSGCg8AEC3+0=;
 b=D578QyYAtbn54ZjRoS1AHPlDWNHBE7YFVs21ta0UoJksACwuGk/Yam79j4/uZpNTrm30cLw/Sj5RjPNRpC1u+GNRuVpRJBjTanamh+prNJb++NcLe6SKpqttqGORdvqdqfLn4CFVOthkQdJk9V3TvS7A9z5fcrbBDcWaPvD8XVc=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R821e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XH2PnYc_1797180023; 
Received: from 30.213.242.114(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH2PnYc_1797180023 cluster:ay36) by smtp.aliyun-inc.com;
 Mon, 14 Dec 2026 00:40:24 +0800
Message-ID: <5677c406-b66b-4fac-a77f-1be9acd71d19@linux.alibaba.com>
Date: Mon, 14 Dec 2026 00:40:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault
 outside of get_physical_address()
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 chao.liu@processmission.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-7-daniel.barboza@oss.qualcomm.com>
 <021be7bc-2856-45b8-8d87-5b345c5f9701@linux.alibaba.com>
 <08c74395-60a9-46bd-b6ec-e511d603102c@linux.alibaba.com>
 <c1135565-73ee-464e-8623-729d86a3562c@oss.qualcomm.com>
 <190e6818-7cc2-41a6-bae8-c0e69fd11c7b@linux.alibaba.com>
 <73b1c6f5-8fb8-4551-8baa-0e23c6e7edb7@oss.qualcomm.com>
 <65c97c9d-5d4d-4208-949c-6cef0fa92b80@linux.alibaba.com>
 <37afee09-6ceb-4c2a-91eb-41e1a8fee627@oss.qualcomm.com>
Content-Language: en-US
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <37afee09-6ceb-4c2a-91eb-41e1a8fee627@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.99 (deferred)
Received-SPF: pass client-ip=115.124.30.99;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-99.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-30.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/12/26 11:45 PM, Daniel Henrique Barboza wrote:
>
>
> On 12/12/2026 12:02 PM, LIU Zhiwei wrote:
>>
>> On 12/12/26 5:36 PM, Daniel Henrique Barboza wrote:
>>>
>>>
>>> On 12/11/2026 9:51 PM, LIU Zhiwei wrote:
>>>>
>>>> On 12/12/26 4:56 AM, Daniel Henrique Barboza wrote:
>>>>>
>>>>>
>>>>> On 12/10/2026 11:15 PM, LIU Zhiwei wrote:
>>>>>>
>>>>>> On 12/11/26 9:56 AM, LIU Zhiwei wrote:
>>>>>>>
>>>>>>> On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
>>>>>>>> riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in 
>>>>>>>> the second
>>>>>>>> stage error path.  The issue is that the function does not have 
>>>>>>>> enough
>>>>>>>> info to do so.  get_physical_address() sets 
>>>>>>>> guest_phys_addr_fault only
>>>>>>>> when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for 
>>>>>>>> all other
>>>>>>>> cases.
>>>>>>>>
>>>>>>>> What we're doing in riscv_cpu_tlb_fill() is setting it again 
>>>>>>>> for almost
>>>>>>>> all second stage errors.  Commit  6c9a34424713 ("target/riscv: 
>>>>>>>> do not
>>>>>>>> set mtval2 for non guest-page faults") attempted to fix it but 
>>>>>>>> it fixed
>>>>>>>> only for PMP errors.  All other errors being thrown by
>>>>>>>> get_physical_address() are being interpreted as G_STAGE_FAIL 
>>>>>>>> errors that
>>>>>>>> would set mtval2/htval.
>>>>>>>>
>>>>>>>> Even if we change the existing PMP check for a G_STAGE_FAIL 
>>>>>>>> check the
>>>>>>>> code is still moot: guest_phys_addr_fault is already being set by
>>>>>>>> get_physical_address() for G_STAGE_FAIL errors, meaning we're 
>>>>>>>> just doing
>>>>>>>> the same thing twice.
>>>>>>>>
>>>>>>>> Let get_physical_address() be the only place where 
>>>>>>>> guest_phys_addr_fault
>>>>>>>> is set.
>>>>>>>>
>>>>>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
>>>>>>>> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
>>>>>>>> Signed-off-by: Daniel Henrique Barboza 
>>>>>>>> <daniel.barboza@oss.qualcomm.com>
>>>>>>> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>>>>>>
>>>>>>> Zhiwei
>>>>>>>
>>>>>>>> ---
>>>>>>>>   target/riscv/tcg/cpu_helper.c        |   5 --
>>>>>>>>   tests/tcg/riscv64/system/meson.build |   5 ++
>>>>>>>>   tests/tcg/riscv64/test-htval-zero.S  | 114 
>>>>>>>> +++++++++++++++++++++++++++
>>>>>>>>   3 files changed, 119 insertions(+), 5 deletions(-)
>>>>>>>>   create mode 100644 tests/tcg/riscv64/test-htval-zero.S
>>>>>>>>
>>>>>>>> diff --git a/target/riscv/tcg/cpu_helper.c 
>>>>>>>> b/target/riscv/tcg/cpu_helper.c
>>>>>>>> index 0689bb731e..7676132ddc 100644
>>>>>>>> --- a/target/riscv/tcg/cpu_helper.c
>>>>>>>> +++ b/target/riscv/tcg/cpu_helper.c
>>>>>>>> @@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, 
>>>>>>>> vaddr address, int size,
>>>>>>>>                    * level exception
>>>>>>>>                    */
>>>>>>>>                   first_stage_error = false;
>>>>>>>> -                if (ret != TRANSLATE_PMP_FAIL) {
>>>>>>
>>>>>> Hmm, what about TRANSLTE_FAIL here? Invalid G-Stage PTE.
>>>>>
>>>>> TRANSLATE_FAIL won't set env->guest_phys_fault_addr. 
>>>>> get_physical_address() will
>>>>> set env->guest_phys_fault_addr only in two places, both returning a
>>>>> TRANSLATE_G_STAGE_FAIL error.
>>>>
>>>> If I am wrong, please correct me. I think TRANSLATE_FAIL for 
>>>> G-Stage translation in get_physical_address
>>>> should set env->guest_phys_fault_addr. That's the reason we should 
>>>> not remove this else branch.
>>>
>>> Is that the case? There's a lot of TRANSLATE_FAIL errors in 
>>> get_physical_address() that
>>> I'm not sure we should set guest_phys_fault_addr.  E.g.:
>>>
>>>     if (first_stage == true) {
>>>         target_ulong mask, masked_msbs;
>>>
>>>         if (sxlen > (va_bits - 1)) {
>>>             mask = (1L << (sxlen - (va_bits - 1))) - 1;
>>>         } else {
>>>             mask = 0;
>>>         }
>>>         masked_msbs = (addr >> (va_bits - 1)) & mask;
>>>
>>>         if (masked_msbs != 0 && masked_msbs != mask) {
>>>             return TRANSLATE_FAIL;
>>>         }
>>>     } else {
>>>         if (vm != VM_1_10_SV32 && addr >> va_bits != 0) {
>>>             return TRANSLATE_FAIL;  <=========
>>>         }
>>>     }
>>>
>>> This happens way early in the process and I'm not sure if we have a 
>>> valid guest address
>>> at this point, i.e. the TRANSLATE_FAIL happens before the address is 
>>> fully resolved.
>>
>> No, this 'else' branch is in a context where GVA has been translated 
>> to GPA and GPA failed translate to SPA because
>> get_physical_address return TRANSLATE_FAIL. In this context, htval 
>> could be set to GPA >> 2.
>> If we remove the 'else' branch, htval will be 0 with a correct guest 
>> page fault exception.
>>
>> If we process this TRANSLATE_FAIL in get_physical_address, we can use 
>> the first_stage and two_stage
>> parameters information in a call from riscv_cpu_tlb_fill to record 
>> the GPA into env->guest_phys_fault_addr.
>> But as you point out, there's a lot of TRANSLATE_FAIL errors in 
>> get_physical_address() . We must
>> process the TRANSLATE_FAIL again and again.
>>
>> If we process it in riscv_cpu_tlb_fill, it has already known the 
>> context. It can set env->guest_page_fault_addr correctly.
>> The 'else' branch never set env->guest_page_fault_addr twice because 
>> get_physical_address does't set
>> env->guest_page_fault_addr in this context.
>
>
> So I was just testing this patch:
>
> diff --git a/target/riscv/tcg/cpu_helper.c 
> b/target/riscv/tcg/cpu_helper.c
> index 0689bb731e..e8d647cb6b 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1832,10 +1832,19 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr 
> address, int size,
>              } else {
>                  /*
>                   * Guest physical address translation failed, this is 
> a HS
> -                 * level exception
> +                 * level exception.
> +                 *
> +                 * get_physical_address() already set 
> guest_phys_fault_addr
> +                 * for TRANSLATE_G_STAGE_FAIL.  We don't want to set 
> it for
> +                 * any PMP/PMA related errors.
> +                 *
> +                 * In theory not all TRANSLATE_FAIL errors should set it
> +                 * either, but it's simpler to gate 
> guest_phys_fault_addr
> +                 * before writing htval/mtval2 than to dwell on all 
> eligible
> +                 * get_physical_address() code paths that should.
>                   */
>                  first_stage_error = false;
> -                if (ret != TRANSLATE_PMP_FAIL) {
> +                if (ret == TRANSLATE_FAIL) {

I prefer to explicitly exclude the physical acess fault by 
!is_physical_access_fault(), as did in 
https://lists.gnu.org/archive/html/qemu-riscv/2026-12/msg00342.html. 
TRANSLATE_FAIL is not a  return value with mono mean. We may
return it in other cases in future, where we should also think about it 
here.

>
>                      env->guest_phys_fault_addr = (im_address |
>                                                    (address &
> (TARGET_PAGE_SIZE - 1))) >> 2;
> @@ -2146,6 +2155,24 @@ static void riscv_do_nmi(CPURISCVState *env, 
> target_ulong cause, bool virt)
>      riscv_cpu_set_mode(env, PRV_M, false);
>  }
>
> +static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
> +                                          bool async,
> +                                          uint32_t excp_cause)
> +{
> +    if (async) {
> +        return 0;
> +    }
> +
> +    switch (excp_cause) {
> +    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
> +    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
> +    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
> +        return env->guest_phys_fault_addr;
> +    default:
> +        return 0;
> +    }
> +}
> +
> @@ -2347,13 +2374,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>                                           env->priv);
>                  env->hstatus = set_field(env->hstatus, HSTATUS_SPV, 
> true);
>
> -                htval = env->guest_phys_fault_addr;
> +                htval = get_guest_phys_fault_addr(env, async, cause);
>
>                  virt = false;
>              } else {
>                  /* Trap into HS mode */
>                  env->hstatus = set_field(env->hstatus, HSTATUS_SPV, 
> false);
> -                htval = env->guest_phys_fault_addr;
> +                htval = get_guest_phys_fault_addr(env, async, cause);
>              }
>              env->hstatus = set_field(env->hstatus, HSTATUS_GVA, 
> write_gva);
>          }
> @@ -2393,7 +2420,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>                  env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
>              }
>
> -            mtval2 = env->guest_phys_fault_addr;
> +            mtval2 = get_guest_phys_fault_addr(env, async, cause);
>
>              /* Trapping to M mode, virt is disabled */
>              virt = false;
>
>
> I thought I was over complicating things in that approach I sent 
> earlier and decided
> to simplify.  What I want is to set htinval/mtinval2 in the right 
> conditions: eligible
> guest page faults.
>
> I can do that in riscv_cpu_do_interrupt(), where I know the 
> excp_cause, returning
> either env->guest_phys_fault_addr or 0 if excp_cause does not match 
> what we want. We are
> (hopefully) setting excp_cause accordingly, and in that case we're 
> guaranteeing that
> what's in env->guest_phys_fault_addr is sane.
>
> I think this is more robust than what I said earlier.  And IIUC your 
> reply I think you're
> leaning in this direction too.  What do you think?

Agree with others.

Zhiwei

>
> Cheers,
> Daniel
>
>
>>
>> Zhiwei
>>
>>>
>>> What if we introduce a way of differentiate between the error 
>>> stages? Maybe a new error
>>> code, let's say TRANSLATE_EARLY_ERROR, indicating that "an error 
>>> happened early in the
>>> process, do not bother setting guest_phys_fault_addr".
>>>
>>> If we do that then we could keep the 'else' as:
>>>
>>>  // no address to set, failed too early
>>>  if (ret != TRANSLATE_EARLY_ERROR
>>>
>>>      // pmp errors don't set guest_phys_fault_addr
>>>      && ret != TRANSLATE_PMP_ERROR
>>>
>>>      // guest_phys_fault_addr already set
>>>      && ret != TRANSLATE_G_STAGE_FAIL) {
>>>      (...)
>>>   }
>>>
>>>
>>>
>>> Let me know what do you think.  I'll experiment with this a little 
>>> bit, using the
>>> gitlab bug I'm trying to fix as a benchmark.
>>>
>>>
>>> Cheers,
>>> Daniel
>>>
>>>
>>>
>>>>
>>>>>
>>>>> In theory this patch could be changed to 'set 
>>>>> env->guest_phys_fault_addr only for
>>>>> TRANSLATE_G_STAGE_FAIL'.  But, as I said in the commit message, 
>>>>> env->guest_phys_fault_addr
>>>>> is already being set by get_physical_address() for this error 
>>>>> code. We would just
>>>>> set it again, which is unneeded.
>>>>>
>>>>> And, in case get_physical_address() changes in the future and 
>>>>> env->guest_phys_fault_addr
>>>>> starts to be set by other error codes, this 'else' path will be 
>>>>> outdated.
>>>>>
>>>>> I believe env->guest_phys_fault_addr should be handled solely by 
>>>>> get_physical_address(),
>>>> Agree. Will you correct this(Don't return TRANSLATE_FAIL for 
>>>> G-Stage translation page fault) in get_physical_address in your 
>>>> next patch set?
>>>>
>>>> Zhiwei
>>>>> and anything related to it should be dealt with inside the function.
>>>>>
>>>>>
>>>>> Thanks,
>>>>> Daniel
>>>>>
>>>>>>
>>>>>> Zhiwei
>>>>>>
>>>>>>>>
>>>>>>>> -                    env->guest_phys_fault_addr = (im_address |
>>>>>>>> - (address &
>>>>>>>> - (TARGET_PAGE_SIZE - 1))) >> 2;
>>>>>>>> -                }
>>>>>>>>               }
>>>>>>>>           }
>>>>>>>>       } else {
>>>>>>>> diff --git a/tests/tcg/riscv64/system/meson.build 
>>>>>>>> b/tests/tcg/riscv64/system/meson.build
>>>>>>>> index 3eec2cc6d0..8f6fcb3fb8 100644
>>>>>>>> --- a/tests/tcg/riscv64/system/meson.build
>>>>>>>> +++ b/tests/tcg/riscv64/system/meson.build
>>>>>>>> @@ -191,6 +191,11 @@ tests += {
>>>>>>>>       'cflags': cflags,
>>>>>>>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>>>>>>>     },
>>>>>>>> +
>>>>>>>> +  'test-htval-zero.S': {
>>>>>>>> +    'cflags': cflags + ['-march=rv64gcvh'],
>>>>>>>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>>>>>>>> +  },
>>>>>>>>   }
>>>>>>>>     if 'qemu-system-riscv64' in emulators
>>>>>>>> diff --git a/tests/tcg/riscv64/test-htval-zero.S 
>>>>>>>> b/tests/tcg/riscv64/test-htval-zero.S
>>>>>>>> new file mode 100644
>>>>>>>> index 0000000000..fd1f71e87d
>>>>>>>> --- /dev/null
>>>>>>>> +++ b/tests/tcg/riscv64/test-htval-zero.S
>>>>>>>> @@ -0,0 +1,114 @@
>>>>>>>> +/*
>>>>>>>> + * Test that we're *not* setting htval/mtval2 on G-stage
>>>>>>>> + * guest page faults.
>>>>>>>> + *
>>>>>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its 
>>>>>>>> subsidiaries.
>>>>>>>> + * SPDX-License-Identifier: GPL-2.0-or-later
>>>>>>>> + */
>>>>>>>> +
>>>>>>>> +#define INST_GUEST_PAGE_FAULT    20
>>>>>>>> +
>>>>>>>> +#define hstatus_SPV    (1 << 7)
>>>>>>>> +#define hstatus_SPP    (1 << 8)
>>>>>>>> +
>>>>>>>> +.option norvc
>>>>>>>> +    .text
>>>>>>>> +    .global _start
>>>>>>>> +
>>>>>>>> +_start:
>>>>>>>> +    lla    t0, hs_trap
>>>>>>>> +    csrw    stvec, t0
>>>>>>>> +
>>>>>>>> +    /* Allow S-mode access through PMP.  */
>>>>>>>> +    li    t0, -1
>>>>>>>> +    csrw    pmpaddr0, t0
>>>>>>>> +    /* NAPOT, RWX.  */
>>>>>>>> +    li    t0, 0x1f
>>>>>>>> +    csrw    pmpcfg0, t0
>>>>>>>> +
>>>>>>>> +    /* Delegate faults to medeleg.  */
>>>>>>>> +    li      t0, (1 << INST_GUEST_PAGE_FAULT)
>>>>>>>> +    csrs    medeleg, t0
>>>>>>>> +
>>>>>>>> +    /*
>>>>>>>> +     * Set a mock G-stage translation to an empty root page
>>>>>>>> +     * table.  We want it to fault.
>>>>>>>> +     */
>>>>>>>> +    la    t0, gstage_root_pt
>>>>>>>> +    /* PPN */
>>>>>>>> +    srli    t0, t0, 12
>>>>>>>> +    /* Sv39x4 (8) */
>>>>>>>> +    li    t1, (8 << 60)
>>>>>>>> +    or    t0, t0, t1
>>>>>>>> +    csrw    hgatp, t0
>>>>>>>> +    hfence.gvma
>>>>>>>> +
>>>>>>>> +    /* GVA == GPA.  */
>>>>>>>> +    csrw    vsatp, zero
>>>>>>>> +
>>>>>>>> +    /*
>>>>>>>> +     * hstatus_SPV so sret enters virt mode V=1
>>>>>>>> +     * hstatus_SPP so sret enters VS-mode
>>>>>>>> +     */
>>>>>>>> +    li      t0, hstatus_SPV | hstatus_SPP
>>>>>>>> +    csrs    hstatus, t0
>>>>>>>> +
>>>>>>>> +    lla      t0, vs_payload
>>>>>>>> +    csrw    sepc, t0
>>>>>>>> +
>>>>>>>> +    sret
>>>>>>>> +
>>>>>>>> +vs_payload:
>>>>>>>> +    /* This should trigger a guest-page fault.  */
>>>>>>>> +    li      t0, 0x0
>>>>>>>> +    ld      t1, 0(t0)
>>>>>>>> +
>>>>>>>> +hs_trap:
>>>>>>>> +    csrr    s2, htval
>>>>>>>> +    bnez    s2, _fail
>>>>>>>> +
>>>>>>>> +    li    a0, 0
>>>>>>>> +    j    _exit
>>>>>>>> +
>>>>>>>> +_fail:
>>>>>>>> +    li    a0, 1
>>>>>>>> +    j    _exit
>>>>>>>> +
>>>>>>>> +trap:
>>>>>>>> +    # Any trap is a fail code 1
>>>>>>>> +    li    a0, 1
>>>>>>>> +
>>>>>>>> +# Exit code in a0
>>>>>>>> +_exit:
>>>>>>>> +    lla    a1, semiargs
>>>>>>>> +    li    t0, 0x20026    # ADP_Stopped_ApplicationExit
>>>>>>>> +    sd    t0, 0(a1)
>>>>>>>> +    sd    a0, 8(a1)
>>>>>>>> +    li    a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
>>>>>>>> +
>>>>>>>> +    # Semihosting call sequence
>>>>>>>> +    .balign    16
>>>>>>>> +    slli    zero, zero, 0x1f
>>>>>>>> +    ebreak
>>>>>>>> +    srai    zero, zero, 0x7
>>>>>>>> +    j    .
>>>>>>>> +
>>>>>>>> +    .data
>>>>>>>> +
>>>>>>>> +    .balign    64
>>>>>>>> +cbo_step:
>>>>>>>> +    .word 0
>>>>>>>> +buffer:
>>>>>>>> +    .fill 64, 1, 0xa5
>>>>>>>> +
>>>>>>>> +    .balign    16
>>>>>>>> +semiargs:
>>>>>>>> +    .space    16
>>>>>>>> +
>>>>>>>> +
>>>>>>>> +# Root G-stage page table (16 KiB aligned for Sv39x4, 
>>>>>>>> zero-initialized)
>>>>>>>> +.section .bss
>>>>>>>> +    .align 14
>>>>>>>> +gstage_root_pt:
>>>>>>>> +    .space 16384
>>>>>>>> +
>>>>>
>>>
>

