Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538AF606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FhPz9XeF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUp0-0006y3-30; Tue, 15 Dec 2026 10:52:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdUou-0006x4-CV
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:52:04 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdUos-0006kD-5p
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:52:04 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso8592755e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797349920; x=1797954720; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+BoSMZvWuajgDjt0zLThzzjsvQhuo/kbSCYgoWXDgDY=;
 b=FhPz9XeFyit11HRCWy6/vGQ3+rzMzt7Rvk/Ns6Fif1kyZ/DKmBfRSBXbxerqcv7ZL4
 NJnUxDMs595whppiwmKuuaHBgnpMjvpEqojWpMm8NHm3SAvcqaVAPUXCGq//IKOB/LOk
 v92TSwOWGvGK2D1LSuB/mHiEHklL7B6nMcgahpwjA6Rq4KDaxdwG0/EQ2zUs52VpY56k
 EBFtcVdtMiftZI7u/ZpmvNlNIFbh16XNKnDQLMQd5H+wDgKdrdRanSNPgASyEnRI1LpM
 4H+ebhVmZKZvn9sXqEHQ09dXDkiGJ4HkD0FnU02zM9bQ4m8w+MrLTp3aaEG2mfLt17UR
 vHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349920; x=1797954720;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+BoSMZvWuajgDjt0zLThzzjsvQhuo/kbSCYgoWXDgDY=;
 b=WDLNOMS0kKL9kRI6RoxYDf/n7rAYwe2CgbqPfJOO33Y7O5tbNObLxN86gNfrp32qXT
 orHOgzzEvVyuU1oQrx2usIT9EF+YPQ5F4IQGX++nI50vKSBMH1qRFkub6TfotVvB0Qxz
 Djz/mETaxSBkr5Hay+4WShwpdJZh/GKWqyiMNle2J8nerFHtKDtVKVqa5aUEMaRAq992
 ljvwvLrt1VX/Nv11dHf0UahKI7MUMIDPa4qpcxy9gVJVEOGy/tWmCmG6vTR/borItFkB
 ZCaR3+1BTnKXPrIndBb48AtQepHrbt3RE+qeru3+skuMPqaM4c8c59y+NIupt+jaGDra
 peKQ==
X-Gm-Message-State: AB4q+uGHvcQIlo/MYIjuxK5ZEjTyXajS1XyR0mpLTSndbyduJVIa4ACl
 HHrI5c0AFbtr3tRcsfz1VCQOq6uSObaFLZoD+HgvwY+seHLTH0oNazq1AI5wn4brvrs=
X-Gm-Gg: AZFdTZcJbY68CePf0cYMyuKahKO4/Zi+b7pEpZCkfjyQKNhZRS2mxZ6EfLg9H1+69sm
 Z8acECggbpEBVcnSKXJTAd9bcULi8Ue3slU8/ljLKhF0JQbmV08CDZaOmX9BlRt/lh7hPDrqmyu
 xeRs4HIhUxK9A36/MnnnkBu15raxK+iqrLvztDCsBDy66DxsiArH0L8LPxW3YCXJa1GX3ktF0XX
 fuCKB/9ayWsEavq6LKtn0X+TKTffW/lvqA2v1gRcpWeqilBX8v6PwKlY2u5OI/bVvxxkLvLbmcz
 eI5alBVIG8EebpaKN00Z6FXOJtxlTU3APtQ9A5SKliNLzeQ+G8k4yblARMYzFtU5JD5Z6pONYQY
 PTA3twfyPNzYhK/7SmqhpbNl0axnGNuol6RkdZt78mUebrGTQVjH1VlABLKA1srCFhttVkRrCAW
 gdjkDQO8J+NFivlgx9T6P+5tRr7hOVK4OsxtPjfaVUXt71O9FnTRRuszC6zk4579bNM4eRVKs6r
 zEVKFgRvQFeWUKGhTXdBK7LPFfDNzulnl247DW/m1uj2rbM0EK5NJiL8z8alpTB/L4C5+xwYzR6
 NvQ650qo2ndmcDkq1KwUQ2ez4TBxaUtFrQ5g11+8ykt3Tc9Fcg==
X-Received: by 2002:a05:600c:3e0f:b0:4a8:cb23:f71b with SMTP id
 5b1f17b1804b1-4bd8c2eea07mr53842545e9.18.1797349919908; 
 Tue, 15 Dec 2026 07:51:59 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8a50d642sm71131855e9.5.2026.12.15.07.51.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:51:59 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EED695F819;
 Tue, 15 Dec 2026 15:51:57 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn=C3=A5s?= <oleavr@frida.re>
Cc: qemu-devel@nongnu.org,  Richard Henderson
 <richard.henderson@linaro.org>,  Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Zhao
 Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH 4/5] accel/tcg: Invalidate TBs again once a store to a
 code page is done
In-Reply-To: <20261215140056.23902-5-oleavr@frida.re> ("Ole =?utf-8?Q?Andr?=
 =?utf-8?Q?=C3=A9?= Vadla
 =?utf-8?Q?Ravn=C3=A5s=22's?= message of "Tue, 15 Dec 2026 15:00:55 +0100")
References: <20261215140056.23902-1-oleavr@frida.re>
 <20261215140056.23902-5-oleavr@frida.re>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 15:51:57 +0000
Message-ID: <87tskeh78i.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32f.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ole Andr=C3=A9 Vadla Ravn=C3=A5s <oleavr@frida.re> writes:

> notdirty_write() invalidates the TBs of a page before the store that hit
> it is performed.  Another vCPU may retranslate the page from its old
> contents in between, and as the page is protected again by then, the
> stale TB is never invalidated.  The vCPU running it keeps executing the
> old code indefinitely, as seen with one vCPU patching an instruction
> that another one is running in a loop.
>
> Queue the written range and invalidate it once more after the store.
> Since the store may be made by a helper through a host pointer, it is
> only known to be complete once the vCPU leaves the current TB, so
> request an exit and process the queue then.  Translation holds the page
> lock until its TB is linked, so this either removes the TB or makes the
> translator read the new contents.
>
> Signed-off-by: Ole Andr=C3=A9 Vadla Ravn=C3=A5s <oleavr@frida.re>
> ---
>  accel/tcg/cpu-exec.c        |  7 ++++
>  accel/tcg/cputlb.c          | 68 +++++++++++++++++++++++++++++++++++++
>  accel/tcg/internal-common.h |  9 +++++
>  include/hw/core/cpu.h       |  8 +++++
>  4 files changed, 92 insertions(+)
>
> diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
> index 4497701..3c60b45 100644
> --- a/accel/tcg/cpu-exec.c
> +++ b/accel/tcg/cpu-exec.c
> @@ -787,6 +787,10 @@ static inline bool icount_exit_request(CPUState *cpu)
>  static inline bool cpu_handle_interrupt(CPUState *cpu,
>                                          TranslationBlock **last_tb)
>  {
> +#ifndef CONFIG_USER_ONLY
> +    tlb_recheck_code_writes(cpu);
> +#endif
> +
>      /*
>       * If we have requested custom cflags with CF_NOIRQ we should
>       * skip checking here. Any pending interrupts will get picked up
> @@ -1056,6 +1060,9 @@ int cpu_exec(CPUState *cpu)
>=20=20
>      excp =3D cpu_exec_setjmp(cpu, &sc);
>=20=20
> +#ifndef CONFIG_USER_ONLY
> +    tlb_recheck_code_writes(cpu);
> +#endif
>      cpu_exec_exit(cpu);
>      return excp;
>  }
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index 7513f7c..20774e6 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -1313,6 +1313,73 @@ static bool victim_tlb_hit(CPUState *cpu, size_t m=
mu_idx, size_t index,
>      return false;
>  }
>=20=20
> +static void tlb_recheck_code_write(CPUState *cpu, unsigned i)
> +{
> +    CPUTLBCommon *c =3D &cpu->neg.tlb.c;
> +
> +    tb_invalidate_phys_range_fast(cpu, c->smc_recheck_start[i],
> +                                  c->smc_recheck_last[i] -
> +                                  c->smc_recheck_start[i] + 1, 0);
> +}
> +
> +void tlb_recheck_code_writes(CPUState *cpu)
> +{
> +    CPUTLBCommon *c =3D &cpu->neg.tlb.c;
> +    unsigned i;
> +
> +    for (i =3D 0; i < c->smc_recheck_count; i++) {
> +        tlb_recheck_code_write(cpu, i);
> +    }
> +    c->smc_recheck_count =3D 0;
> +}
> +
> +/*
> + * The TBs of a clean page are invalidated before the store that hit it =
is
> + * performed, and another vCPU may retranslate the old contents in betwe=
en.
> + * Translation holds the page lock until its TB is linked, so invalidati=
ng
> + * once more after the store either removes such a TB or makes the
> + * translator see the new contents.

This seems like papering over the cracks. If we held the page_lock until
the store was complete then we shouldn't ever (re-)translate a pre-store
TB and the existing TB's will eventually complete and never execute
again having been patched out.

> + *
> + * Stores reach here from the load/store helpers, the atomic helpers and
> + * from target helpers that probe pages and then write through a host
> + * pointer, so the store is only known to be complete once this vCPU lea=
ves
> + * the current TB.  Queue the range, one entry per page, and make the vC=
PU
> + * leave its TB chain so that the queue is processed promptly.  A helper
> + * that probes more pages than the queue holds before writing to them is
> + * not expected; should it happen, the oldest entry is rechecked early.
> + */
> +static void tlb_queue_code_write_recheck(CPUState *cpu, ram_addr_t ram_a=
ddr,
> +                                         unsigned size)
> +{
> +    CPUTLBCommon *c =3D &cpu->neg.tlb.c;
> +    const unsigned capacity =3D ARRAY_SIZE(c->smc_recheck_start);
> +    ram_addr_t last =3D ram_addr + size - 1;
> +    unsigned i;
> +
> +    for (i =3D 0; i < c->smc_recheck_count; i++) {
> +        if (((c->smc_recheck_start[i] ^ ram_addr) & TARGET_PAGE_MASK) =
=3D=3D 0) {
> +            c->smc_recheck_start[i] =3D MIN(c->smc_recheck_start[i], ram=
_addr);
> +            c->smc_recheck_last[i] =3D MAX(c->smc_recheck_last[i], last);
> +            return;
> +        }
> +    }
> +
> +    if (c->smc_recheck_count =3D=3D capacity) {
> +        tlb_recheck_code_write(cpu, 0);
> +        memmove(&c->smc_recheck_start[0], &c->smc_recheck_start[1],
> +                (capacity - 1) * sizeof(c->smc_recheck_start[0]));
> +        memmove(&c->smc_recheck_last[0], &c->smc_recheck_last[1],
> +                (capacity - 1) * sizeof(c->smc_recheck_last[0]));
> +        c->smc_recheck_count--;
> +    }
> +
> +    i =3D c->smc_recheck_count++;
> +    c->smc_recheck_start[i] =3D ram_addr;
> +    c->smc_recheck_last[i] =3D last;
> +
> +    qatomic_set(&cpu->neg.icount_decr.u16.high, -1);
> +}
> +
>  static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
>                             CPUTLBEntryFull *full, uintptr_t retaddr)
>  {
> @@ -1323,6 +1390,7 @@ static void notdirty_write(CPUState *cpu, vaddr mem=
_vaddr, unsigned size,
>      if (!physical_memory_get_dirty_flag(ram_addr, DIRTY_MEMORY_CODE)) {
>          tb_invalidate_phys_range_fast(cpu, ram_addr, size, retaddr);
>      }
> +    tlb_queue_code_write_recheck(cpu, ram_addr, size);
>=20=20
>      /*
>       * Set both VGA and migration bits for simplicity and to remove
> diff --git a/accel/tcg/internal-common.h b/accel/tcg/internal-common.h
> index 853d1b5..3879ff4 100644
> --- a/accel/tcg/internal-common.h
> +++ b/accel/tcg/internal-common.h
> @@ -66,6 +66,15 @@ void tlb_init(CPUState *cpu);
>   */
>  void tlb_destroy(CPUState *cpu);
>=20=20
> +/**
> + * tlb_recheck_code_writes - invalidate TBs again after code writes
> + * @cpu: CPU whose completed writes to clean pages should be rechecked
> + *
> + * Another vCPU may have retranslated a page between notdirty_write()
> + * and the store that followed it.  Call once those stores are done.
> + */
> +void tlb_recheck_code_writes(CPUState *cpu);
> +
>  bool tcg_exec_realizefn(CPUState *cpu, Error **errp);
>  void tcg_exec_unrealizefn(CPUState *cpu);
>=20=20
> diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
> index 5b7c330..fd2ad00 100644
> --- a/include/hw/core/cpu.h
> +++ b/include/hw/core/cpu.h
> @@ -326,6 +326,14 @@ typedef struct CPUTLBCommon {
>      size_t full_flush_count;
>      size_t part_flush_count;
>      size_t elide_flush_count;
> +    /*
> +     * Ranges of clean pages written since their TBs were invalidated by
> +     * notdirty_write(), which runs before the store.  They are invalida=
ted
> +     * again once the store is known to be complete.  Owned by the vCPU.
> +     */
> +    uint64_t smc_recheck_start[8];
> +    uint64_t smc_recheck_last[8];
> +    unsigned smc_recheck_count;
>  } CPUTLBCommon;
>=20=20
>  /*

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

