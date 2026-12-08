Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69EF606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BCQi6QDH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1NJ-0003DT-3L; Tue, 08 Dec 2026 15:01:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xb1NG-0003C4-F0
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:01:19 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xb1NE-0000xX-CS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:01:18 -0500
Received: from example.com (p3e9c0298.dip0.t-ipconnect.de [62.156.2.152])
 by linux.microsoft.com (Postfix) with ESMTPSA id 2247D20B717A;
 Tue,  8 Dec 2026 12:01:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2247D20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796760071;
 bh=mFnb/PBuSrlxYXSyUT3kKJPQ+LbmKdPFAThuTkN8j64=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=BCQi6QDH5kN9n5/gcdmx2lCqVKtO3pOuqDm5ta/0Rbjs6o6CP+n1x9vjJUF05E7dH
 VzjvKN0AnzSMy/PzvaN7rc/9PiLwcfgs3Ha8TWIxYweLFA+ervlt4i47vgeSeFPLPz
 6+bpZMyjrp25Yh51uM7lv3iU0hHPdAbi5SHiK9lA=
Date: Tue, 8 Dec 2026 21:01:09 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
Cc: qemu-devel@nongnu.org,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>, Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Wei Liu <wei.liu@kernel.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH v4 1/2] mshv/mshv-cpu.c: Collect all Intel topology
 subleaves and AMD cache subleaves
Message-ID: <axhiBVHoa6lkfTds@example.com>
References: <20261203155211.42970-1-dblanzeanu@linux.microsoft.com>
 <20261203155211.42970-2-dblanzeanu@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203155211.42970-2-dblanzeanu@linux.microsoft.com>
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Thu, Dec 03, 2026 at 05:52:10PM +0200, Doru Blânzeanu wrote:
> Refactor collect_cpuid_entries() to use a switch statement to select
> the enumeration logic for each CPUID leaf, preserving the existing
> behavior for previously handled leaves.
> 
> This fix makes AMD cache overrides subleaf-specific, makes 0x8000_001E
> apply regardless of ECX (not subleaf specific) and collects Intel
> topology subleaves (0x0b, 0x1f).
> 
> Collect all subleaves for Intel topology leaves 0x0b and 0x1f and AMD
> cache leaf 0x8000001d, including the terminating entries.
> 
> Mark TOPOEXT as supported matching KVM behavior.
> 
> Signed-off-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>
> ---
>  target/i386/mshv/mshv-cpu.c | 124 +++++++++++++++++++++---------------
>  1 file changed, 73 insertions(+), 51 deletions(-)
> 
> diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
> index c145bbc447..12d52e4ee1 100644
> --- a/target/i386/mshv/mshv-cpu.c
> +++ b/target/i386/mshv/mshv-cpu.c
> @@ -1083,8 +1083,6 @@ static void collect_cpuid_entries(const CPUState *cpu, GList **cpuid_entries)
>      uint32_t leaf, subleaf;
>      uint32_t max_basic_leaf, max_extended_leaf, max_subleaf_7;
>      uint32_t max_subleaf = 0x20;
> -    uint32_t leaves_with_subleaves[] = {0x04, 0x07, 0x0d, 0x0f, 0x10};
> -    int n_subleaf_leaves = ARRAY_SIZE(leaves_with_subleaves);
>  
>      /* Get maximum basic and and extended CPUID leaves */
>      cpu_x86_cpuid(env, 0, 0, &max_basic_leaf, &ebx, &ecx, &edx);
> @@ -1092,66 +1090,94 @@ static void collect_cpuid_entries(const CPUState *cpu, GList **cpuid_entries)
>  
>      /* Collect basic leaves (0x0 to max_basic_leaf) */
>      for (leaf = 0; leaf <= max_basic_leaf; leaf++) {
> -        bool has_subleaves = false;
> -        for (int i = 0; i < n_subleaf_leaves; i++) {
> -            if (leaf == leaves_with_subleaves[i]) {
> -                has_subleaves = true;
> -                break;
> +        switch (leaf) {
> +        case 0x07:
> +            /*
> +             * Valid subleaves are reported in 7.0:EAX. We need to register all
> +             * subleaves to the maximum subleaf, even if they are 0. Otherwise
> +             * the host will supply its own values for a unregistered subleaf,
> +             * which can result in an inconsistent feature set.
> +             */
> +            cpu_x86_cpuid(env, leaf, 0, &max_subleaf_7, &ebx, &ecx, &edx);
> +            for (subleaf = 0; subleaf <= max_subleaf_7; subleaf++) {
> +                cpu_x86_cpuid(env, leaf, subleaf, &eax, &ebx, &ecx, &edx);
> +                add_cpuid_entry(cpuid_entries, leaf, subleaf,
> +                                eax, ebx, ecx, edx);
>              }
> -        }
> -
> -        if (!has_subleaves) {
> -            cpu_x86_cpuid(env, leaf, 0, &eax, &ebx, &ecx, &edx);
> -            add_cpuid_entry(cpuid_entries, leaf, 0, eax, ebx, ecx, edx);
> -            continue;
> -        }
> +            break;
>  
> -        /*
> -         * Valid XSAVE components can exist at a higher index se we need to set
> -         * all subleaves for leaf 0x0d, even if we encounter an empty one.
> -         */
> -        if (leaf == 0x0d) {
> +        case 0x0d:
> +            /*
> +             * Valid XSAVE components can exist at a higher index so we need to
> +             * set all subleaves for leaf 0x0d, even if we encounter an empty
> +             * one.
> +             */
>              for (subleaf = 0; subleaf <= 63; subleaf++) {
>                  cpu_x86_cpuid(env, leaf, subleaf, &eax, &ebx, &ecx, &edx);
>                  add_cpuid_entry(cpuid_entries, leaf, subleaf,
>                                  eax, ebx, ecx, edx);
>              }
> -            continue;
> -        }
> +            break;
>  
> -        /*
> -         * Valid subleaves for are reported in 7.0:EAX. We need to register all
> -         * subleaves to the maximum subleaf, even if they are 0. Otherwise the
> -         * host will supply its own values for a unregistered subleaf, which
> -         * can result in an inconsistent feature set.
> -         */
> -        if (leaf == 0x07) {
> -            cpu_x86_cpuid(env, leaf, 0, &max_subleaf_7, &ebx, &ecx, &edx);
> -            for (subleaf = 0; subleaf <= max_subleaf_7; subleaf++) {
> -                cpu_x86_cpuid(env, leaf, subleaf, &eax, &ebx, &ecx, &edx);
> +        case 0x0b:
> +        case 0x1f:
> +            for (subleaf = 0; subleaf < max_subleaf; subleaf++) {
> +                cpu_x86_cpuid(env, leaf, subleaf,
> +                              &eax, &ebx, &ecx, &edx);
>                  add_cpuid_entry(cpuid_entries, leaf, subleaf,
>                                  eax, ebx, ecx, edx);
> +
> +                if ((ecx & 0xff00) == 0) {
> +                    break;
> +                }
>              }
> -            continue;
> -        }
> +            break;
>  
> -        subleaf = 0;
> -        while (subleaf < max_subleaf) {
> -            cpu_x86_cpuid(env, leaf, subleaf, &eax, &ebx, &ecx, &edx);
> +        case 0x04:
> +        case 0x0f:
> +        case 0x10:
> +            subleaf = 0;
> +            while (subleaf < max_subleaf) {
> +                cpu_x86_cpuid(env, leaf, subleaf, &eax, &ebx, &ecx, &edx);
>  
> -            /* register the "terminator" to the guest, before breaking */
> -            add_cpuid_entry(cpuid_entries, leaf, subleaf, eax, ebx, ecx, edx);
> -            if (eax == 0 && ebx == 0 && ecx == 0 && edx == 0) {
> -                break;
> +                /* register the "terminator" to the guest, before breaking */
> +                add_cpuid_entry(cpuid_entries, leaf, subleaf,
> +                        eax, ebx, ecx, edx);
> +                if (eax == 0 && ebx == 0 && ecx == 0 && edx == 0) {
> +                    break;
> +                }
> +                subleaf++;
>              }
> -            subleaf++;
> +            break;
> +
> +        default:
> +            cpu_x86_cpuid(env, leaf, 0, &eax, &ebx, &ecx, &edx);
> +            add_cpuid_entry(cpuid_entries, leaf, 0, eax, ebx, ecx, edx);
> +            break;
>          }
> +
>      }
>  
>      /* Collect extended leaves (0x80000000 to max_extended_leaf) */
>      for (leaf = 0x80000000; leaf <= max_extended_leaf; leaf++) {
> -        cpu_x86_cpuid(env, leaf, 0, &eax, &ebx, &ecx, &edx);
> -        add_cpuid_entry(cpuid_entries, leaf, 0, eax, ebx, ecx, edx);
> +        switch (leaf) {
> +        case 0x8000001d:
> +            for (subleaf = 0; subleaf < max_subleaf; subleaf++) {
> +                cpu_x86_cpuid(env, leaf, subleaf,
> +                              &eax, &ebx, &ecx, &edx);
> +
> +                add_cpuid_entry(cpuid_entries, leaf, subleaf,
> +                                eax, ebx, ecx, edx);
> +                if ((eax & 0x1f) == 0) {
> +                    break;
> +                }
> +            }
> +            break;
> +        default:
> +            cpu_x86_cpuid(env, leaf, 0, &eax, &ebx, &ecx, &edx);
> +            add_cpuid_entry(cpuid_entries, leaf, 0, eax, ebx, ecx, edx);
> +            break;
> +        }
>      }
>  }
>  
> @@ -1229,12 +1255,10 @@ static int register_intercept_result_cpuid(const CPUState *cpu,
>           * 0xb - Extended Topology Enumeration Leaf
>           * 0x1f - V2 Extended Topology Enumeration Leaf
>           * AMD
> -         * 0x8000_001e - Processor Topology Information
>           * 0x8000_0026 - Extended CPU Topology
>           */
>          if (entry->function == 0xb ||
>              entry->function == 0x1f ||
> -            entry->function == 0x8000001e ||
>              entry->function == 0x80000026) {
>              subleaf_specific = 1;
>              always_override = 1;
> @@ -1245,12 +1269,14 @@ static int register_intercept_result_cpuid(const CPUState *cpu,
>           * 0x0D: Processor Extended State Enumeration
>           * 0x0F: Platform QoS Monitoring
>           * 0x10: Platform QoS Enforcement
> +         * 0x8000_001D: AMD Cache Topology
>           */
>          } else if (entry->function == 0x04 ||
>                     entry->function == 0x07 ||
>                     entry->function == 0x0d ||
>                     entry->function == 0x0f ||
> -                   entry->function == 0x10) {
> +                   entry->function == 0x10 ||
> +                   entry->function == 0x8000001d) {
>              subleaf_specific = 1;
>              always_override = 1;
>          /* Basic feature leaves (no subleaves) */
> @@ -2351,11 +2377,6 @@ void mshv_arch_init_vcpu(CPUState *cpu)
>      header = (X86XSaveHeader *)(env->xsave_buf + sizeof(X86LegacyXSaveArea));
>      header->xcomp_bv = header->xstate_bv | (1ULL << 63);
>  
> -    /*
> -     * TODO: populate topology info:
> -     * X86CPUTopoInfo *topo_info = &env->topo_info;
> -     */
> -
>      ret = init_cpuid2(cpu);
>      assert(ret == 0);
>  
> @@ -2406,6 +2427,7 @@ uint32_t mshv_get_supported_cpuid(uint32_t func, uint32_t idx, int reg)
>      /* Disable nested virtualization features not yet supported by MSHV */
>      if (func == 0x80000001 && reg == R_ECX) {
>          ret &= ~CPUID_EXT3_SVM;
> +        ret |= CPUID_EXT3_TOPOEXT;
>      }
>      if (func == 0x01       && reg == R_ECX) {
>          ret &= ~CPUID_EXT_VMX;
> -- 
> 2.48.1.vfs.0.0

Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

