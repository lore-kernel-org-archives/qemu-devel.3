Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF08D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqF0fWok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwkK87kP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZBdk-000314-J0; Thu, 03 Dec 2026 13:34:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBdd-0002xz-CA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:34:37 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBdZ-0008UA-JU
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:34:36 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3ILHjx4186612
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 18:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0EB4erZ+hjX86f8JCjHBwyvouGFYFOSnap9io42swgc=; b=EqF0fWokPJBCJr0x
 D4AlbIJf54KIFUPsMlboNHBeqdB6ZFYBNL+Cdcu2eoFlewVBcmwzO+k2zAyswXzg
 Fc/yBbcCvC2YlMW1mLDVZx5Qu39cJkE96hjojAv033TYZCykry1Kk71a/ad3QY0r
 HaOhq/voreF4NdKvQRZsU8fj+mIJYB2eR+k0UVxQeQV7gy3BVW8MaidIKuLvCFb1
 XoEG5tuGd3Em/124ikyATPPgxOZgE34iIz10zeem1osg+r9QP+yV7zOw1ho+9u/Z
 +iAf0Gohn2n/hqRUek703h2V8rZhPcBWEkH5uCNbtY3LV+Ee/wIJ1nlLGVRnko3E
 GQ5cqw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g4337e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 18:34:31 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b4bb8bf464so1326617b3.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 10:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796322870; x=1796927670; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0EB4erZ+hjX86f8JCjHBwyvouGFYFOSnap9io42swgc=;
 b=cwkK87kP2IvK09L2qwyaA8ccOFEogp0Cs5pc26/god158G6BGsVbUFU0ZKSeKB6TTi
 eul0cEYmAfOFng1jn5uwZHHvtrVpCm0lPG7REg+kZ4RasonoTYFoRzwpEKuM4YGsy71z
 TT53lZNO0LRC7WvTP7FcmPbqvBkkEERJe5ByBz81hswfUvIPDtS+49AlICxR3jBV5TSR
 CsZrdL3iPsxd7B0gIaaB1tDjyiWM3nFlwlDAdLewbI4ZmvHYrDD67uIDV44LT1fzzBAa
 ZewG/chSqV/qHZMjVng/X10oyYCtv+/JYPGp8f2P53eHhFrtTnLovoYmXaRBcyexLyiA
 OY/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796322870; x=1796927670;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0EB4erZ+hjX86f8JCjHBwyvouGFYFOSnap9io42swgc=;
 b=edYa+i8nGCt1RUFZYOH1YvbZYrkJHyS5XOo5wRNxp/nA4bxh3ev2Bt2YX/Pdeq7n/q
 4xvmClAQt8yFtQ6UVM+/f+W1LH2hRBHmMi6Qhcpj1dJ8ccd12VAQUM2C/NEERoK6/h0L
 v0FTKdOVqeM+BW6U0fZUXsExoqIj7e5vbqVeMGt2etu9dnnPr3GR+QItXeuW5393Musd
 MGfUU6dCzJq/pL3OQNve/vT3ssqU8rPfkUlwDo+Sm/EnWzdNAHI97HkJJ7frE6dVXg3i
 KHOvIcBvohhY1DGOOuaJME4IOsriEpemWX8dLRxACj7JqEcRAZvO/PAqxm34H24izf2P
 7HvA==
X-Gm-Message-State: APuU4Z/6B3Jgr5+rShwJOFWK1Bhs+8Y0NBCD0WupQpetpsQLwEkwyWq4
 FTHW0FCgSlcvkg5CbHRnxb8CHUnNoDgRpYaIAjKIgpE89Cgrp/jpVrGm+bevMmjsmx27SArqQIV
 urlWs3MwfA3EsoWRRi2psMu4EpwCTCNBxMRznX0+yf0hQEaSd+xPt53Yoog==
X-Gm-Gg: AZFdTZeMmLE1InHRmlO4vnHThHwh3sO8hBOgN8TaxFiWbwwoSo4K/SLsjO9AAm84gZo
 e5fC3bQ/I3eKswyqADy69yQ7yq/vv4Xlsg85boYEPuAJrvLVIesdh0gdFyNcNe7Tj5YH5qqWM0n
 7nf9swSXq/BDIil0sqS1auyxqumFn1oiZia3/LSwLpbYHmvp9eH7MtFkh+/p3Is15V9F+2u8Ndq
 ok9+HkQx2YvK0HOvHVt8ndqv2EIKhf/cN8G2UaEJBZ0PyinmYE9JTqOWm/kENKCW/PFW0qyceMG
 UOEMYnIN17Ut+xU8gi35JXsbbDiWOiEq0mdCf2S8edMiuXH6dKo2y5U6qRIDTvAiKZfNhkk1PWG
 fZL0HaaPgJow2TvBcnnucqmjc8eyPbtKi0CBiWvBB45GZZTlBvlKaLZ4E7k/fbUShHo5prb6j6c
 lfEhHbLkY=
X-Received: by 2002:a05:690c:6604:b0:8b5:ecbf:58d0 with SMTP id
 00721157ae682-8b5ecbf6234mr22996557b3.62.1796322869598; 
 Thu, 03 Dec 2026 10:34:29 -0800 (PST)
X-Received: by 2002:a05:690c:6604:b0:8b5:ecbf:58d0 with SMTP id
 00721157ae682-8b5ecbf6234mr22996477b3.62.1796322868940; 
 Thu, 03 Dec 2026 10:34:28 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm178238587b3.12.2026.12.03.10.34.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:34:28 -0800 (PST)
Message-ID: <2d4da962-fd3e-4f46-9609-38e6eb4eae6f@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:34:23 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: make Zicfiss CBO checks independent of
 TLB state
To: Abhigyan Kumar <314abh@gmail.com>, qemu-riscv@nongnu.org
Cc: qemu-devel@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu.zevorn@gmail.com>
References: <20261126182938.90428-1-314abh@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126182938.90428-1-314abh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11b637 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XAjUojDydqz_PTj127MA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX9yRHkOJt/eOa
 OHCaXBJYQdkIHBl0XsBnKgY09i6oUb+Jr/O0YcP6PtZtOVfrgDaP8Ta3cM9AIUluH4p6RHm8mO6
 t8c2fM27Zm5wAHJdElvmkPUQ8YIpVo7T/dJ9RWF3Pd5Ldhic90mX9QZN/KVJx4x5Ciqh2i9OHZp
 g7ey47BW3V2BgnPVfFLeoJRZFt3ehwKTjFZ/aMWe3WfsS9lpxK4zi4tIumfUNDXSpRR9vElSuzj
 JaZl54QDroksm0yDqb894Z9UxyUtnEGwVTEIIxyyCeQztF+pAIy9KjCc+6ylwoqCoA08KgV/kB/
 Kux76ELSZ7ZrzFxjiqFh0kS3wz98MhChKHMCPpKWW8H1ZubBaGU+/Acp9KvAS4UutInABlg+Hib
 uNWZOLJjm25EGJCFUclX/dNTLWaGaMxID1BlsvuBw4VIprn2rQe4RtJ2oLF644Wd9jBStn+qbck
 D6Z1ZWej5vt9PugbovA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX+72M2PhDO8jM
 7Gc9cetv2tRd1Ml4c6Us8Hcg/Nj7raHAZeWwOa/JwSwGFP1Rwk8sdXahSw7rcu7Hyp+IoqdDa5u
 PZKuvRk0z6wJt6p2ypfZ75b4YVV7zG4=
X-Proofpoint-GUID: v1FZ-1Img71T1I5YBOmFFvfhA0FEcraC
X-Proofpoint-ORIG-GUID: v1FZ-1Img71T1I5YBOmFFvfhA0FEcraC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/26/2026 3:29 PM, Abhigyan Kumar wrote:
> The Zicfiss extension requires CBO.CLEAN/FLUSH/INVAL on a shadow stack
> page to raise a store/AMO access fault. Citing section 15.1.2.3 ("Shadow
> Stack Memory Protection") of the RISC-V spec:
> 
>      "Memory mapped as an SS page cannot be written to by instructions
>      other than SSAMOSWAP.W/D, SSPUSH, and C.SSPUSH. Attempts will raise
>      a store/AMO access-fault exception. Access to a SS page using
>      cache-block operation (CBO.*) instructions is not permitted. Such
>      accesses will raise a store/AMO access-fault exception. Implicit
>      accesses, including instruction fetches to an SS page, are not
>      permitted. Such accesses will raise an access-fault exception
>      appropriate to the access type. However, the shadow stack is
>      readable by all instructions that only load from memory."
> 
> Currently, CBO.* instructions quietly return when operated on a shadow
> stack page. check_zicomb_access probes pages for read with non-fault
> set. Then, get_physical_address reports a shadow stack page as
> unreadable when called from a probing tlb_fill. But it only works when
> probe reaches tlb_fill. After a usual load, probe hits TLB and reports
> the page as readable. Hence, causing CBOs to quietly return.
> 
> This commit introduces CPUTLBEntryFull.extra.riscv.sstack as
> a marker for shadow stack pages inside TLB entries. When riscv.sstack is
> set, check_zicbom_access falls through it to probe_write.
> 
> With this commit, the now-redundant special case in get_physical_address
> for probe is removed. is_probe in a call to get_physical_address is
> replaced with is_sstack_page. As a side effect non-fault probes of
> shadow stack pages no longer see them as unreadable, matching what a
> usual load does.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4789
> Fixes: 669b4867495c ("target/riscv: mmu changes for zicfiss shadow stack protection")
> Signed-off-by: Abhigyan Kumar <314abh@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> v2:
> - Rebase on alistair/riscv-to-apply.next (4ac269ea5c).
> - Declare fault_addr only for CONFIG_USER_ONLY, fixing the
>    -Werror=unused-variable failure in softmmu builds.
> ---
>   include/hw/core/cpu.h         |  5 ++++
>   target/riscv/tcg/cpu_helper.c | 49 +++++++++++++++++++++++++----------
>   target/riscv/tcg/op_helper.c  | 19 +++++++++++++-
>   3 files changed, 59 insertions(+), 14 deletions(-)
> 
> diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
> index 5b7c330047..71666a5497 100644
> --- a/include/hw/core/cpu.h
> +++ b/include/hw/core/cpu.h
> @@ -277,6 +277,11 @@ struct CPUTLBEntryFull {
>               uint8_t shareability;
>               bool guarded;
>           } arm;
> +
> +        struct {
> +            /* Zicfiss shadow stack page. */
> +            bool sstack;
> +        } riscv;
>       } extra;
>   };
>   
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 33d6b41ceb..e13e2ec2a3 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1096,7 +1096,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                   hwaddr *fault_pte_addr,
>                                   int access_type, int mmu_idx,
>                                   bool first_stage, bool two_stage,
> -                                bool is_debug, bool is_probe)
> +                                bool is_debug, bool *is_sstack_page)
>   {
>       /*
>        * NOTE: the env->pc value visible here will not be
> @@ -1254,7 +1254,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
>                                                    base, NULL, MMU_DATA_LOAD,
>                                                    MMUIdx_U, false, true,
> -                                                 is_debug, false);
> +                                                 is_debug, NULL);
>   
>               if (vbase_ret != TRANSLATE_SUCCESS) {
>                   if (fault_pte_addr) {
> @@ -1411,6 +1411,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           return TRANSLATE_FAIL;
>       }
>   
> +    /* If gets stale after a goto restart. */
> +    sstack_page = false;
> +
>       target_ulong rwx = pte & (PTE_R | PTE_W | PTE_X);
>       /* Check for reserved combinations of RWX flags. */
>       switch (rwx) {
> @@ -1421,10 +1424,10 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           if (cpu_get_bcfien(env) && first_stage) {
>               sstack_page = true;
>               /*
> -             * if ss index, read and write allowed. else if not a probe
> -             * then only read allowed
> +             * If ss index, read and write allowed, else allow only reads.
> +             * Page flagged in TLB for CBOs to be able to tell them apart.
>                */
> -            rwx = is_sstack_idx ? (PTE_R | PTE_W) : (is_probe ? 0 :  PTE_R);
> +            rwx = is_sstack_idx ? (PTE_R | PTE_W) : PTE_R;
>               break;
>           }
>           return TRANSLATE_FAIL;
> @@ -1539,7 +1542,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
>                                                  pte_gpa, NULL, MMU_DATA_STORE,
>                                                  MMUIdx_U, false, true,
> -                                               is_debug, false);
> +                                               is_debug, NULL);
>               if (gpa_ret != TRANSLATE_SUCCESS) {
>                   if (fault_pte_addr) {
>                       *fault_pte_addr = pte_gpa >> 2;
> @@ -1612,6 +1615,10 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>       }
>       *ret_prot = prot;
>   
> +    if (is_sstack_page) {
> +        *is_sstack_page = sstack_page;
> +    }
> +
>       return TRANSLATE_SUCCESS;
>   }
>   
> @@ -1669,13 +1676,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
>       int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
>   
>       if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
> -                             true, env->virt_enabled, true, false)) {
> +                             true, env->virt_enabled, true, NULL)) {
>           return false;
>       }
>   
>       if (env->virt_enabled) {
>           if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
> -                                 0, MMUIdx_U, false, true, true, false)) {
> +                                 0, MMUIdx_U, false, true, true, NULL)) {
>               return false;
>           }
>       }
> @@ -1779,6 +1786,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       bool first_stage_error = true;
>       bool two_stage_lookup = mmuidx_2stage(mmu_idx);
>       bool two_stage_indirect_error = false;
> +    bool sstack_page = false;
>       int ret = TRANSLATE_FAIL;
>       privilege_mode_t mode = mmuidx_priv(mmu_idx);
>       /* default TLB page size */
> @@ -1794,7 +1802,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           /* Two stage lookup */
>           ret = get_physical_address(env, &pa, &prot, address,
>                                      &env->guest_phys_fault_addr, access_type,
> -                                   mmu_idx, true, true, false, probe);
> +                                   mmu_idx, true, true, false, &sstack_page);
>           /*
>            * A G-stage exception may be triggered during two state lookup.
>            * And the env->guest_phys_fault_addr has already been set in
> @@ -1816,7 +1824,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>               ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
>                                          access_type, MMUIdx_U, false, true,
> -                                       false, probe);
> +                                       false, NULL);
>   
>               qemu_log_mask(CPU_LOG_MMU,
>                             "%s 2nd-stage address=%" VADDR_PRIx
> @@ -1854,7 +1862,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           /* Single stage lookup */
>           ret = get_physical_address(env, &pa, &prot, address, NULL,
>                                      access_type, mmu_idx, true, false, false,
> -                                   probe);
> +                                   &sstack_page);
>   
>           qemu_log_mask(CPU_LOG_MMU,
>                         "%s address=%" VADDR_PRIx " ret %d physical "
> @@ -1880,8 +1888,23 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       }
>   
>       if (ret == TRANSLATE_SUCCESS) {
> -        tlb_set_page(cs, address & ~(tlb_size - 1), pa & ~(tlb_size - 1),
> -                     prot, mmu_idx, tlb_size);
> +        /*
> +         * tlb_set_page(cs, address & ~(tlb_size - 1), pa & ~(tlb_size - 1),
> +         *           prot, mmu_idx, tlb_size);
> +         */
> +        CPUTLBEntryFull full = {
> +            .phys_addr = pa & ~(tlb_size - 1),
> +            .attrs = MEMTXATTRS_UNSPECIFIED,
> +            .prot = prot,
> +            .lg_page_size = ctz64(tlb_size),
> +            /*
> +             * Allows CBO.* to differentiate between a shadow-ss from a usual,
> +             * readable one.
> +             */
> +            .extra.riscv.sstack = sstack_page,
> +        };
> +
> +        tlb_set_page_full(cs, mmu_idx, address & ~(tlb_size - 1), &full);
>           return true;
>       } else if (probe) {
>           return false;
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index 52aa545eec..b9ca737fb7 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -224,6 +224,9 @@ void HELPER(cbo_zero)(CPURISCVState *env, target_ulong address)
>    * section 2.5.2 of the CMO specification) for Zicbom, raising
>    * either store page-fault (non-virtualized) or store guest-page
>    * fault (virtualized).
> + *
> + * Zicfiss: CBOs on a shadow stack page always raise a store/AMO access fault
> + * even though loads are allowed.
>    */
>   static void check_zicbom_access(CPURISCVState *env,
>                                   target_ulong address,
> @@ -231,8 +234,12 @@ static void check_zicbom_access(CPURISCVState *env,
>   {
>       uint16_t cbomlen = riscv_cpu_cfg(env)->cbom_blocksize;
>       int mmu_idx = riscv_env_mmu_index(env, false);
> -    uint64_t fault_addr = address;
>       void *phost;
> +#ifdef CONFIG_USER_ONLY
> +    uint64_t fault_addr = address;
> +#else
> +    CPUTLBEntryFull *full;
> +#endif
>       int ret;
>   
>       /* Mask off low-bits to align-down to the cache-block. */
> @@ -250,6 +257,7 @@ static void check_zicbom_access(CPURISCVState *env,
>        * addresses, whether a cache-block management instruction is
>        * permitted to access the cache block is UNSPECIFIED."
>        */
> +#ifdef CONFIG_USER_ONLY
>       ret = probe_access_flags(env, address, cbomlen, MMU_DATA_LOAD,
>                                mmu_idx, true, &phost, ra);
>       if (ret & TLB_MMIO) {
> @@ -259,6 +267,15 @@ static void check_zicbom_access(CPURISCVState *env,
>           /* Success: readable */
>           return;
>       }
> +#else
> +    ret = probe_access_full(env, address, cbomlen, MMU_DATA_LOAD,
> +            mmu_idx, true, &phost, &full, ra);
> +    /* A shadow stack page is readable but faults after fall through. */
> +    if (ret != TLB_INVALID_MASK && !full->extra.riscv.sstack) {
> +        /* Success: readable */
> +        return;
> +    }
> +#endif
>   
>       /*
>        * Since not readable, must be writable. On failure, store


