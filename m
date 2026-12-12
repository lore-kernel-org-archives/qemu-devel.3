Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18499606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ssPM9rCq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcBLO-0004Jv-OH; Fri, 11 Dec 2026 19:52:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcBLH-0004Jh-5m; Fri, 11 Dec 2026 19:52:03 -0500
Received: from [115.124.30.99] (helo=out30-99.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcBLB-0008TN-9i; Fri, 11 Dec 2026 19:52:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797036694; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=yrCNxLfVi/0pd9o/SWFHtlC2JK4CH8GWgMA5iDbSpG4=;
 b=ssPM9rCql7Qb9yJzcU6/XMvN+NANZOTT7Iih6wolrrUW/cvaMOOmD77RUkO+/q8vP3+mYYWE0azNkfvxDv1/9uvuvdb78Zjt5zmVTdhygmZCksoz4iI3tDeYr1jXYsC39xokir2auMA6SiI0BhYdwnuT2pk1ymq99resbb3f9Wo=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R211e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033045144198;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XH-lRVR_1797036672; 
Received: from 172.20.13.23(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH-lRVR_1797036672 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 08:51:32 +0800
Message-ID: <190e6818-7cc2-41a6-bae8-c0e69fd11c7b@linux.alibaba.com>
Date: Sat, 12 Dec 2026 08:51:32 +0800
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
Content-Language: en-US
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <c1135565-73ee-464e-8623-729d86a3562c@oss.qualcomm.com>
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
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/12/26 4:56 AM, Daniel Henrique Barboza wrote:
>
>
> On 12/10/2026 11:15 PM, LIU Zhiwei wrote:
>>
>> On 12/11/26 9:56 AM, LIU Zhiwei wrote:
>>>
>>> On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
>>>> riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the 
>>>> second
>>>> stage error path.  The issue is that the function does not have enough
>>>> info to do so.  get_physical_address() sets guest_phys_addr_fault only
>>>> when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all 
>>>> other
>>>> cases.
>>>>
>>>> What we're doing in riscv_cpu_tlb_fill() is setting it again for 
>>>> almost
>>>> all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
>>>> set mtval2 for non guest-page faults") attempted to fix it but it 
>>>> fixed
>>>> only for PMP errors.  All other errors being thrown by
>>>> get_physical_address() are being interpreted as G_STAGE_FAIL errors 
>>>> that
>>>> would set mtval2/htval.
>>>>
>>>> Even if we change the existing PMP check for a G_STAGE_FAIL check the
>>>> code is still moot: guest_phys_addr_fault is already being set by
>>>> get_physical_address() for G_STAGE_FAIL errors, meaning we're just 
>>>> doing
>>>> the same thing twice.
>>>>
>>>> Let get_physical_address() be the only place where 
>>>> guest_phys_addr_fault
>>>> is set.
>>>>
>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
>>>> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
>>>> Signed-off-by: Daniel Henrique Barboza 
>>>> <daniel.barboza@oss.qualcomm.com>
>>> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>>
>>> Zhiwei
>>>
>>>> ---
>>>>   target/riscv/tcg/cpu_helper.c        |   5 --
>>>>   tests/tcg/riscv64/system/meson.build |   5 ++
>>>>   tests/tcg/riscv64/test-htval-zero.S  | 114 
>>>> +++++++++++++++++++++++++++
>>>>   3 files changed, 119 insertions(+), 5 deletions(-)
>>>>   create mode 100644 tests/tcg/riscv64/test-htval-zero.S
>>>>
>>>> diff --git a/target/riscv/tcg/cpu_helper.c 
>>>> b/target/riscv/tcg/cpu_helper.c
>>>> index 0689bb731e..7676132ddc 100644
>>>> --- a/target/riscv/tcg/cpu_helper.c
>>>> +++ b/target/riscv/tcg/cpu_helper.c
>>>> @@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr 
>>>> address, int size,
>>>>                    * level exception
>>>>                    */
>>>>                   first_stage_error = false;
>>>> -                if (ret != TRANSLATE_PMP_FAIL) {
>>
>> Hmm, what about TRANSLTE_FAIL here? Invalid G-Stage PTE.
>
> TRANSLATE_FAIL won't set env->guest_phys_fault_addr. 
> get_physical_address() will
> set env->guest_phys_fault_addr only in two places, both returning a
> TRANSLATE_G_STAGE_FAIL error.

If I am wrong, please correct me. I think TRANSLATE_FAIL for G-Stage 
translation in get_physical_address
should set env->guest_phys_fault_addr. That's the reason we should not 
remove this else branch.

>
> In theory this patch could be changed to 'set 
> env->guest_phys_fault_addr only for
> TRANSLATE_G_STAGE_FAIL'.  But, as I said in the commit message, 
> env->guest_phys_fault_addr
> is already being set by get_physical_address() for this error code.  
> We would just
> set it again, which is unneeded.
>
> And, in case get_physical_address() changes in the future and 
> env->guest_phys_fault_addr
> starts to be set by other error codes, this 'else' path will be outdated.
>
> I believe env->guest_phys_fault_addr should be handled solely by 
> get_physical_address(),
Agree. Will you correct this(Don't return TRANSLATE_FAIL for G-Stage 
translation page fault) in get_physical_address in your next patch set?

Zhiwei
> and anything related to it should be dealt with inside the function.
>
>
> Thanks,
> Daniel
>
>>
>> Zhiwei
>>
>>>>
>>>> -                    env->guest_phys_fault_addr = (im_address |
>>>> -                                                  (address &
>>>> - (TARGET_PAGE_SIZE - 1))) >> 2;
>>>> -                }
>>>>               }
>>>>           }
>>>>       } else {
>>>> diff --git a/tests/tcg/riscv64/system/meson.build 
>>>> b/tests/tcg/riscv64/system/meson.build
>>>> index 3eec2cc6d0..8f6fcb3fb8 100644
>>>> --- a/tests/tcg/riscv64/system/meson.build
>>>> +++ b/tests/tcg/riscv64/system/meson.build
>>>> @@ -191,6 +191,11 @@ tests += {
>>>>       'cflags': cflags,
>>>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>>>     },
>>>> +
>>>> +  'test-htval-zero.S': {
>>>> +    'cflags': cflags + ['-march=rv64gcvh'],
>>>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>>>> +  },
>>>>   }
>>>>     if 'qemu-system-riscv64' in emulators
>>>> diff --git a/tests/tcg/riscv64/test-htval-zero.S 
>>>> b/tests/tcg/riscv64/test-htval-zero.S
>>>> new file mode 100644
>>>> index 0000000000..fd1f71e87d
>>>> --- /dev/null
>>>> +++ b/tests/tcg/riscv64/test-htval-zero.S
>>>> @@ -0,0 +1,114 @@
>>>> +/*
>>>> + * Test that we're *not* setting htval/mtval2 on G-stage
>>>> + * guest page faults.
>>>> + *
>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>> + * SPDX-License-Identifier: GPL-2.0-or-later
>>>> + */
>>>> +
>>>> +#define INST_GUEST_PAGE_FAULT    20
>>>> +
>>>> +#define hstatus_SPV    (1 << 7)
>>>> +#define hstatus_SPP    (1 << 8)
>>>> +
>>>> +.option norvc
>>>> +    .text
>>>> +    .global _start
>>>> +
>>>> +_start:
>>>> +    lla    t0, hs_trap
>>>> +    csrw    stvec, t0
>>>> +
>>>> +    /* Allow S-mode access through PMP.  */
>>>> +    li    t0, -1
>>>> +    csrw    pmpaddr0, t0
>>>> +    /* NAPOT, RWX.  */
>>>> +    li    t0, 0x1f
>>>> +    csrw    pmpcfg0, t0
>>>> +
>>>> +    /* Delegate faults to medeleg.  */
>>>> +    li      t0, (1 << INST_GUEST_PAGE_FAULT)
>>>> +    csrs    medeleg, t0
>>>> +
>>>> +    /*
>>>> +     * Set a mock G-stage translation to an empty root page
>>>> +     * table.  We want it to fault.
>>>> +     */
>>>> +    la    t0, gstage_root_pt
>>>> +    /* PPN */
>>>> +    srli    t0, t0, 12
>>>> +    /* Sv39x4 (8) */
>>>> +    li    t1, (8 << 60)
>>>> +    or    t0, t0, t1
>>>> +    csrw    hgatp, t0
>>>> +    hfence.gvma
>>>> +
>>>> +    /* GVA == GPA.  */
>>>> +    csrw    vsatp, zero
>>>> +
>>>> +    /*
>>>> +     * hstatus_SPV so sret enters virt mode V=1
>>>> +     * hstatus_SPP so sret enters VS-mode
>>>> +     */
>>>> +    li      t0, hstatus_SPV | hstatus_SPP
>>>> +    csrs    hstatus, t0
>>>> +
>>>> +    lla      t0, vs_payload
>>>> +    csrw    sepc, t0
>>>> +
>>>> +    sret
>>>> +
>>>> +vs_payload:
>>>> +    /* This should trigger a guest-page fault.  */
>>>> +    li      t0, 0x0
>>>> +    ld      t1, 0(t0)
>>>> +
>>>> +hs_trap:
>>>> +    csrr    s2, htval
>>>> +    bnez    s2, _fail
>>>> +
>>>> +    li    a0, 0
>>>> +    j    _exit
>>>> +
>>>> +_fail:
>>>> +    li    a0, 1
>>>> +    j    _exit
>>>> +
>>>> +trap:
>>>> +    # Any trap is a fail code 1
>>>> +    li    a0, 1
>>>> +
>>>> +# Exit code in a0
>>>> +_exit:
>>>> +    lla    a1, semiargs
>>>> +    li    t0, 0x20026    # ADP_Stopped_ApplicationExit
>>>> +    sd    t0, 0(a1)
>>>> +    sd    a0, 8(a1)
>>>> +    li    a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
>>>> +
>>>> +    # Semihosting call sequence
>>>> +    .balign    16
>>>> +    slli    zero, zero, 0x1f
>>>> +    ebreak
>>>> +    srai    zero, zero, 0x7
>>>> +    j    .
>>>> +
>>>> +    .data
>>>> +
>>>> +    .balign    64
>>>> +cbo_step:
>>>> +    .word 0
>>>> +buffer:
>>>> +    .fill 64, 1, 0xa5
>>>> +
>>>> +    .balign    16
>>>> +semiargs:
>>>> +    .space    16
>>>> +
>>>> +
>>>> +# Root G-stage page table (16 KiB aligned for Sv39x4, 
>>>> zero-initialized)
>>>> +.section .bss
>>>> +    .align 14
>>>> +gstage_root_pt:
>>>> +    .space 16384
>>>> +
>

