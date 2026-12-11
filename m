Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89690606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PLd/LPfN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbprw-0003oi-MR; Thu, 10 Dec 2026 20:56:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xbprs-0003nq-Dn; Thu, 10 Dec 2026 20:56:16 -0500
Received: from [115.124.30.113] (helo=out30-113.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xbprl-0007aT-P9; Thu, 10 Dec 2026 20:56:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1796954140; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=tHmnDaO7lhTf6ONEdZfqu2ZyiAUQ+F1FUhDqd9JsCxc=;
 b=PLd/LPfN7M/Z8MLYMAP8W6tpkaGY6dQB2XEIhzRG1EeVmCJ7vJmwDZgKYz++duUQy8JMEdeKoQMaE+uz4C9bNzuM17aaTRwPyDFwag5efZDt+hdcFu0dpluFxhRMI6Qtfbjp01RbkOy9LNt8CdUMfTNS06jfQLdmi72HMMrVrWQ=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R181e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XGxwkgK_1796954132; 
Received: from 30.251.240.7(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XGxwkgK_1796954132 cluster:ay36) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 09:55:38 +0800
Message-ID: <7e1dc027-55d3-4ae8-a7eb-d073bfb2adb4@linux.alibaba.com>
Date: Fri, 11 Dec 2026 09:55:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/12] target/riscv: remove fault_pte_addr from
 get_physical_address()
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 chao.liu@processmission.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-6-daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261210000118.1212-6-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.113 (deferred)
Received-SPF: pass client-ip=115.124.30.113;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-113.freemail.mail.aliyun.com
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
> The fault_pte_addr is a parameter used exclusively to write
> env->guest_phys_fault_addr, a field that is used to write mtval2/htval
> during guest pague faults.  There's no other use for it.
>
> Remove it. get_physical_address() now uses env->guest_phys_fault_addr
> directly.  This simplification makes it clearer to see when and how
> guest_phys_fault_addr is set.
>
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>

Zhiwei

> ---
>   target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
>   1 file changed, 9 insertions(+), 17 deletions(-)
>
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 33d6b41ceb..0689bb731e 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1081,9 +1081,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>    * @physical: This will be set to the calculated physical address
>    * @prot: The returned protection attributes
>    * @addr: The virtual address or guest physical address to be translated
> - * @fault_pte_addr: If not NULL, this will be set to fault pte address
> - *                  when a error occurs on pte address translation.
> - *                  This will already be shifted to match htval.
>    * @access_type: The type of MMU access
>    * @mmu_idx: Indicates current privilege level
>    * @first_stage: Are we in first stage translation?
> @@ -1093,7 +1090,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>    */
>   static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                   int *ret_prot, vaddr addr,
> -                                hwaddr *fault_pte_addr,
>                                   int access_type, int mmu_idx,
>                                   bool first_stage, bool two_stage,
>                                   bool is_debug, bool is_probe)
> @@ -1252,14 +1248,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>   
>               /* Do the second stage translation on the base PTE address. */
>               int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
> -                                                 base, NULL, MMU_DATA_LOAD,
> +                                                 base, MMU_DATA_LOAD,
>                                                    MMUIdx_U, false, true,
>                                                    is_debug, false);
>   
>               if (vbase_ret != TRANSLATE_SUCCESS) {
> -                if (fault_pte_addr) {
> -                    *fault_pte_addr = (base + idx * ptesize) >> 2;
> -                }
> +                env->guest_phys_fault_addr = (base + idx * ptesize) >> 2;
>                   return TRANSLATE_G_STAGE_FAIL;
>               }
>   
> @@ -1537,13 +1531,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               int gpa_prot;
>               hwaddr gpa_paddr;
>               int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
> -                                               pte_gpa, NULL, MMU_DATA_STORE,
> +                                               pte_gpa, MMU_DATA_STORE,
>                                                  MMUIdx_U, false, true,
>                                                  is_debug, false);
>               if (gpa_ret != TRANSLATE_SUCCESS) {
> -                if (fault_pte_addr) {
> -                    *fault_pte_addr = pte_gpa >> 2;
> -                }
> +                env->guest_phys_fault_addr = pte_gpa >> 2;
>                   return TRANSLATE_G_STAGE_FAIL;
>               }
>           }
> @@ -1668,13 +1660,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
>       int prot;
>       int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
>   
> -    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
> +    if (get_physical_address(env, &phys_addr, &prot, addr, 0, mmu_idx,
>                                true, env->virt_enabled, true, false)) {
>           return false;
>       }
>   
>       if (env->virt_enabled) {
> -        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
> +        if (get_physical_address(env, &phys_addr, &prot, phys_addr,
>                                    0, MMUIdx_U, false, true, true, false)) {
>               return false;
>           }
> @@ -1793,7 +1785,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       if (two_stage_lookup) {
>           /* Two stage lookup */
>           ret = get_physical_address(env, &pa, &prot, address,
> -                                   &env->guest_phys_fault_addr, access_type,
> +                                   access_type,
>                                      mmu_idx, true, true, false, probe);
>           /*
>            * A G-stage exception may be triggered during two state lookup.
> @@ -1814,7 +1806,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>               /* Second stage lookup */
>               im_address = pa;
>   
> -            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
> +            ret = get_physical_address(env, &pa, &prot2, im_address,
>                                          access_type, MMUIdx_U, false, true,
>                                          false, probe);
>   
> @@ -1852,7 +1844,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           }
>       } else {
>           /* Single stage lookup */
> -        ret = get_physical_address(env, &pa, &prot, address, NULL,
> +        ret = get_physical_address(env, &pa, &prot, address,
>                                      access_type, mmu_idx, true, false, false,
>                                      probe);
>   

