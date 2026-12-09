Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0440D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=etiZltLa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbROq-0004Ji-Np; Wed, 09 Dec 2026 18:48:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>)
 id 1xbROo-0004J2-45; Wed, 09 Dec 2026 18:48:38 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>)
 id 1xbROl-0004kZ-Tw; Wed, 09 Dec 2026 18:48:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=hQdqJ0VA/pqMZ2MxS97OS/bLXPjSFVQjuTmRnmm/SyM=; b=etiZltLa4rkCuujy
 wlrYw6h4NbacJLBEp7LO5cK37GiVY+QTd4Db9Afe2I2FCamZZMCgu/XIhUaN/aUvBA2fy58ocs3wu
 jGb+SGmzJeQQYoWeBTarUYdX0bjPRyeUT8oEw5KBnNGRmZCc1NInv1wN1qKPq1Wkj2dwSpD8SEYCz
 qPr+MUldU5iWZUCtBH+mK301dVIpH99nGFGCpXJU/yFSOBNtMtNb+M5xkCNFvUZEu97J00DQke+TM
 5CIA+Z4cXx6g0LL8gKy/Ia1jXkukdfBCtWP90aymrUN0im8ROx6HpQjunF702YxaiSS0dPJhJHlBa
 dGJl049SbSOcZ6j50A==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xbROa-00000001Agn-2ycA;
 Wed, 09 Dec 2026 23:48:24 +0000
Date: Wed, 9 Dec 2026 23:48:24 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Cc: qemu-devel@nongnu.org,
 Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>,
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Max Filippov <jcmvbkbc@gmail.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>
Subject: Re: [PATCH v4 10/17] target/i386: drop HMP $pc
Message-ID: <axnoyCEkuErD0Ydl@gallifrey>
References: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
 <20261209-query-reg-v4-10-ede1d5c5856c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-query-reg-v4-10-ede1d5c5856c@redhat.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.121+deb13-amd64 (x86_64)
X-Uptime: 23:48:18 up 2 days, 11:20, 4 users, load average: 0.00, 0.02, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)
Received-SPF: pass client-ip=2a00:1098:5b::1; envelope-from=dg@treblig.org;
 helo=mx.treblig.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Marc-André Lureau (marcandre.lureau@redhat.com) wrote:
> The to be deprecated MonitorDef provided a synthetic $pc alias on
> x86 (which begin as an $eip alias). Preserving it requires x86-specific
> semantics (CPUClass::get_pc() omits the historical truncation).
> Use $eip or $rip instead, adding $cs.base as required.
> 
> It was never a documented feature, HMP is not a stable API, x86-only,
> and the replacement ($rip/$eip + $cs.base) is arguably more correct.
> Nobody asked for a deprecation window on ML either.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Dr. David Alan Gilbert <dave@treblig.org>

> ---
>  docs/about/removed-features.rst |  8 ++++++++
>  target/i386/cpu.c               | 23 -----------------------
>  tests/qtest/test-hmp.c          |  4 ++++
>  3 files changed, 12 insertions(+), 23 deletions(-)
> 
> diff --git a/docs/about/removed-features.rst b/docs/about/removed-features.rst
> index 3a05891db2b7..ff5aba708c40 100644
> --- a/docs/about/removed-features.rst
> +++ b/docs/about/removed-features.rst
> @@ -916,6 +916,14 @@ Use ``multifd-channels`` instead.
>  
>  Use ``multifd-compression`` instead.
>  
> +``$pc`` register alias on x86 (removed in 12.0)
> +'''''''''''''''''''''''''''''''''''''''''''''''
> +
> +The ``$pc`` alias (the linear instruction pointer) is no longer
> +recognized in HMP expressions. Use ``$rip`` or ``$eip`` (depending
> +on the target) instead, adding ``$cs.base`` when the linear address
> +is needed.
> +
>  Host Architectures
>  ------------------
>  
> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
> index 60d076d6b402..aa2ed9d0af83 100644
> --- a/target/i386/cpu.c
> +++ b/target/i386/cpu.c
> @@ -44,7 +44,6 @@
>  #include "exec/watchpoint.h"
>  #ifndef CONFIG_USER_ONLY
>  #include "confidential-guest.h"
> -#include "monitor/hmp.h"
>  #include "system/reset.h"
>  #include "qapi/qapi-commands-machine.h"
>  #include "system/qmp-cpu.h"
> @@ -10939,25 +10938,6 @@ static const Property x86_cpu_properties[] = {
>  
>  #ifndef CONFIG_USER_ONLY
>  
> -#ifdef CONFIG_HMP
> -static int64_t monitor_get_pc(MonitorHMP *hmp, const struct MonitorDef *md,
> -                              int offset)
> -{
> -    CPUArchState *env = monitor_hmp_get_cpu_env(hmp);
> -    int64_t ret = env->eip + env->segs[R_CS].base;
> -
> -    if (!(env->hflags & HF_CS64_MASK)) {
> -        ret = (int32_t)ret;
> -    }
> -    return ret;
> -}
> -
> -static const MonitorDef x86_monitor_defs[] = {
> -    { "pc", 0, monitor_get_pc, },
> -    { NULL },
> -};
> -#endif
> -
>  #include "hw/core/sysemu-cpu-ops.h"
>  
>  static const struct SysemuCPUOps i386_sysemu_ops = {
> @@ -10973,9 +10953,6 @@ static const struct SysemuCPUOps i386_sysemu_ops = {
>      .write_elf64_qemunote = x86_cpu_write_elf64_qemunote,
>      .get_dump_info = x86_get_dump_info,
>      .get_note_size = x86_get_note_size,
> -#ifdef CONFIG_HMP
> -    .monitor_defs = x86_monitor_defs,
> -#endif
>      .legacy_vmsd = &vmstate_x86_cpu,
>  };
>  #endif
> diff --git a/tests/qtest/test-hmp.c b/tests/qtest/test-hmp.c
> index a523dbb446ce..c87230735087 100644
> --- a/tests/qtest/test-hmp.c
> +++ b/tests/qtest/test-hmp.c
> @@ -58,7 +58,11 @@ static const char *hmp_cmds[] = {
>      "object_del mem1",
>      "one-insn-per-tb on",
>      "pmemsave 0 4096 \"/dev/null\"",
> +    /* Targets name the program counter differently. */
> +    "p $eip + 8",
>      "p $pc + 8",
> +    "p $pswa + 8",
> +    "p $rip + 8",
>      "qom-list /",
>      "qom-set /machine initrd test",
>      "qom-get /machine initrd",
> 
> -- 
> 2.56.1.663.g77904e546de3
> 
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

