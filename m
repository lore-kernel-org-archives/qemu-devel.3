Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47F9606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UZF/4DAP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdHR6-0007Yd-06; Mon, 14 Dec 2026 20:34:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xdHR3-0007YP-KS; Mon, 14 Dec 2026 20:34:33 -0500
Received: from [115.124.30.118] (helo=out30-118.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xdHQx-0005C5-TY; Mon, 14 Dec 2026 20:34:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797298449; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=RBCWySrgFWvE+TtlLfHv783NAQ6QGpbm14btXqMYujk=;
 b=UZF/4DAP0m/flDUEalMD2kGAyzh042cEEwjx0+n046RzVadLvK079KIG3kdPQCPgRgG5wj16QqIBfcGuG9nAJ2hMzvdO8B/KdwkCTse3rmPPWAyFk0gTNLk86oJ7iv2IQTZAQPLHyRLdqVSXozaCO6LLr4cvbfNe+lXE2A5sZpg=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R961e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XHLrZhu_1797298447; 
Received: from 30.166.65.6(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XHLrZhu_1797298447 cluster:ay36) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 09:34:08 +0800
Message-ID: <6bc03307-3139-48d2-8dfd-d55e38ebd30c@linux.alibaba.com>
Date: Tue, 15 Dec 2026 09:34:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/11] target/riscv: check excp_cause before using
 env->guest_phys_fault_addr
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 chao.liu@processmission.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-7-daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261214162923.3653-7-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.118 (deferred)
Received-SPF: pass client-ip=115.124.30.118;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-118.freemail.mail.aliyun.com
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


On 12/15/26 12:29 AM, Daniel Henrique Barboza wrote:
> Gitlab 4955 [1] reports that htval/mtinval2 is being wrongly set in two
> cases:
>
> 1 - access fault raised during a G-stage page table read that hits a
> physical address with no memory;
>
> 2 - after setting htval/mtval2, traps that doesn't go in the tlb_fill
> path ends up retaining the old htval/mtinval2. E.g. an 'ebreak'.
>
> To fix (1) we could tinker with get_physical_address() and
> riscv_cpu_tlb_fill(), i.e. the two places where we're setting
> guest_phys_fault_addr, and try to not set the value when we're not sure
> we're going to use it.  This isn't trivial because at that point we
> don't know the exact fault we're going to throw. (2) can be fixed by
> going after the ebreak path and clearing guest_phys_fault_addr.
>
> We're going for a more easier and robust solution: set htval/mtinval2
> only for eligible exceptions: (INST/LOAD/STORE_AMO)_GUEST_FAULTs.  For
> all other exceptions htval/mtinval2 are cleared, regardless of the
> current value we're storing in env->guest_phys_fault_addr.
>
> This fixes (1) because we're not setting htval for non-eligible faults
> and, as a bonus, we don't have to worry about address translation
> setting guest_addr when it shouldn't.  It also fixes (2) because paths
> that aren't clearing env->guest_phys_fault_addr never triggers a guest
> fault that sets htval.
>
> [1] https://gitlab.com/qemu-project/qemu/-/work_items/4955
>
> AI-used-for: tests
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewd-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Zhiwei
> ---
>   target/riscv/tcg/cpu_helper.c                 |  24 ++-
>   tests/tcg/riscv64/system/meson.build          |   5 +
>   .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
>   3 files changed, 169 insertions(+), 3 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
>
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 0689bb731e..091cff24ad 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2146,6 +2146,24 @@ static void riscv_do_nmi(CPURISCVState *env, target_ulong cause, bool virt)
>       riscv_cpu_set_mode(env, PRV_M, false);
>   }
>   
> +static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
> +                                          bool async,
> +                                          uint32_t excp_cause)
> +{
> +    if (async) {
> +        return 0;
> +    }
> +
> +    switch (excp_cause) {
> +    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
> +    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
> +    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
> +        return env->guest_phys_fault_addr;
> +    default:
> +        return 0;
> +    }
> +}
> +
>   /*
>    * Handle Traps
>    *
> @@ -2347,13 +2365,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>                                            env->priv);
>                   env->hstatus = set_field(env->hstatus, HSTATUS_SPV, true);
>   
> -                htval = env->guest_phys_fault_addr;
> +                htval = get_guest_phys_fault_addr(env, async, cause);
>   
>                   virt = false;
>               } else {
>                   /* Trap into HS mode */
>                   env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
> -                htval = env->guest_phys_fault_addr;
> +                htval = get_guest_phys_fault_addr(env, async, cause);
>               }
>               env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
>           }
> @@ -2393,7 +2411,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>                   env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
>               }
>   
> -            mtval2 = env->guest_phys_fault_addr;
> +            mtval2 = get_guest_phys_fault_addr(env, async, cause);
>   
>               /* Trapping to M mode, virt is disabled */
>               virt = false;
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 3eec2cc6d0..ecf518d279 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -191,6 +191,11 @@ tests += {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
>     },
> +
> +  'test-htval-zero-access-fault.S': {
> +    'cflags': cflags + ['-march=rv64gcvh'],
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>   }
>   
>   if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-htval-zero-access-fault.S b/tests/tcg/riscv64/test-htval-zero-access-fault.S
> new file mode 100644
> index 0000000000..516eab2f3d
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-htval-zero-access-fault.S
> @@ -0,0 +1,143 @@
> +/*
> + * Test that htval/mtval2 are zero when a load access fault is raised
> + * because a G-stage page table read hits a physical address with no
> + * memory.  This is not a guest-page fault, so the CSRs must not
> + * carry a guest physical address.
> + *
> + * Reduced from the reproducer attached to
> + * https://gitlab.com/qemu-project/qemu/-/work_items/4955.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define LOAD_ACCESS_FAULT	5
> +
> +#define mstatus_MPP_S		(1 << 11)
> +#define hstatus_SPV		(1 << 7)
> +#define hstatus_SPP		(1 << 8)
> +
> +#define CSR_MTVAL2		0x34b
> +
> +/* No memory is mapped here in the virt machine. */
> +#define NOMEM			0x2000000000
> +
> +/* Start of RAM in the virt machine, see semihost.ld. */
> +#define RAM_BASE		0x80000000
> +
> +.option norvc
> +	.text
> +	.global _start
> +
> +_start:
> +	lla	t0, m_trap
> +	csrw	mtvec, t0
> +	lla	t0, hs_trap
> +	csrw	stvec, t0
> +
> +	/* Allow S-mode access through PMP (NAPOT, RWX).  */
> +	li	t0, -1
> +	csrw	pmpaddr0, t0
> +	li	t0, 0x1f
> +	csrw	pmpcfg0, t0
> +
> +	/*
> +	 * G-stage root table (Sv39x4):
> +	 * - entry 0 is a non-leaf PTE (V=1, R=W=X=0) pointing to a page
> +	 *   with no memory.
> +	 * - entry 2 identity maps the 1 GiB at RAM_BASE (our code) as a
> +	 *   leaf with V, R, W, X, U, A, D set.
> +	 */
> +	lla	t0, gstage_root_pt
> +	li	t1, ((NOMEM >> 12) << 10) | 1
> +	sd	t1, 0(t0)
> +	li	t1, ((RAM_BASE >> 12) << 10) | 0xdf
> +	sd	t1, 16(t0)
> +
> +	srli	t0, t0, 12
> +	li	t1, (8 << 60)
> +	or	t0, t0, t1
> +	csrw	hgatp, t0
> +	hfence.gvma
> +
> +	/* GVA == GPA. */
> +	csrw	vsatp, zero
> +
> +	/* Phase 0: the access fault is taken into M-mode. */
> +	li	s0, 0
> +	csrw	medeleg, zero
> +
> +enter_vs:
> +	/* sret into VS-mode (SPV=1, SPP=1) */
> +	li	t0, hstatus_SPV | hstatus_SPP
> +	csrs	hstatus, t0
> +	lla	t0, vs_payload
> +	csrw	sepc, t0
> +	sret
> +
> +vs_payload:
> +	/*
> +	 * The VS-stage is Bare, so the G-stage walk starts right away
> +	 * and reads the PTE from NOMEM: load access fault.  Use a
> +	 * non-zero GPA, otherwise a stale htval could not be told apart
> +	 * from zero.
> +	 */
> +	li	t0, 0x1000
> +	ld	t1, 0(t0)
> +	j	_fail
> +
> +m_trap:
> +	csrr	t0, mcause
> +	li	t1, LOAD_ACCESS_FAULT
> +	bne	t0, t1, _fail
> +	csrr	t0, CSR_MTVAL2
> +	bnez	t0, _fail
> +	bnez	s0, _fail
> +
> +	/* Phase 1: delegate the access fault to HS-mode and try again. */
> +	li	s0, 1
> +	li	t0, (1 << LOAD_ACCESS_FAULT)
> +	csrw	medeleg, t0
> +	j	enter_vs
> +
> +hs_trap:
> +	csrr	t0, scause
> +	li	t1, LOAD_ACCESS_FAULT
> +	bne	t0, t1, _fail
> +	csrr	t0, htval
> +	bnez	t0, _fail
> +	/* We must have gone through the M-mode phase first. */
> +	beqz	s0, _fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +_fail:
> +	li	a0, 1
> +
> +# Exit code in a0
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
> +
> +	# Semihosting call sequence
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +
> +	.balign	16
> +semiargs:
> +	.space	16
> +
> +# Root G-stage page table (16 KiB aligned for Sv39x4)
> +.section .bss
> +	.align 14
> +gstage_root_pt:
> +	.space 16384

