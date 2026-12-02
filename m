Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5444606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VBLmWMZx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkoo-0006sR-2c; Wed, 02 Dec 2026 08:56:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xYkod-0006p1-0p; Wed, 02 Dec 2026 08:56:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xYkoZ-0007NM-Pb; Wed, 02 Dec 2026 08:56:10 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2AM33w237371; Wed, 2 Dec 2026 13:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=7Qo5zm
 DGV7spXTMrwpIg9g0fpQrctgau7uk9ZIqQ978=; b=VBLmWMZxMT5oFeT6G+JVc8
 ErYa1XQGE6z3t0YCCqUu2Chfn4wnfsabiECk4aHl5FZalRx/Cy+QTkv5+Q27nOkK
 TNAOtZMCCscpu/gOz0MfaKFxunj3WyXsZICQEGnRcWstTtBzPFV/aCyjo2S35bFH
 HwOQ3w4s3m/qPPhCWL5vlIdQZhnc/n47NG3klGnqRB1tXp/WAd4diEZB0NbvKUCa
 5SmpbHO+i6jKAwDJLlavUngsmWtqyapvyklcjeUu0PYWD3UT/OJEDPPjm/m7NNZL
 U8LKc2jW5ACnaVxQ7QxuK1J1njBsK+/dAB532xLGQJdBoJXC9mTt9SQkUGFo4diQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp622dx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 13:56:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BYl4j1626995; Wed, 2 Dec 2026 13:56:03 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq4837-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 13:56:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2Du2QC12714706
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 13:56:02 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 39CC558056;
 Wed,  2 Dec 2026 13:56:02 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 066D158052;
 Wed,  2 Dec 2026 13:56:00 +0000 (GMT)
Received: from [9.111.16.48] (unknown [9.111.16.48])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 13:55:59 +0000 (GMT)
Message-ID: <0b48a3e8-adbc-4ea8-8180-d8abd33d2562@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:25:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/ppc/spapr: Implement H_CLEAR_MOD and H_CLEAR_REF for
 TCG
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org
References: <179506024552.1941.3792670534300160146@snowrabbit.org>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <179506024552.1941.3792670534300160146@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 0j6WsoRn9uHOEImPQQ6HPUcJZYmoItva
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX0JeuVrTmM3Fq
 C7ZwJyeHk69fm/f1241ZKuIMaUjWtKUqCtJK6Kdbpp4h+QYE9HDKzJ3flIP3HNVhaysRVaYGZsc
 LJeripQhPWTwZa0URSi7908hXgBniPc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX7X+HyJrmpzry
 QmYbOFBXlMfOTlVsinA8two/bZmBcvQhGIJxjqHAnOr+/oENFh0unrzrtI02/yP+uyIS8ZCL0ur
 vf9xXP43QG0YYydmchRISzQ3I1fFPrmW6pNsNi1Rm7HtglRQ9P9nnBkh7f8JNPX0lCHCDckWRr4
 rlIBBzTifaWLzZWpIXeXmuBkDG02guMWh/bvs505p51o/3BP2T1cJgC11QpH/8HBjKWYRdYhWAc
 e3vSMaq5T7a3c7gYiBu4AnEpmT4adG06h42N1HyC4YWWtguP/TCshD6YSBuxRbR2C6+CXRGH6Cg
 H+TrrwPrisEf8oa89bHpjAgFmR/OEhj5+jM1FVJCTahP3HH04Rx41ZnnN7n7Vi4uMRc+T3Kk2Cg
 7izfFhRqQhzDhkHMxAvkgCtRGJe/nPFBGguP9FCU/yBVrAR32f0eHGeRL/HiPukkLP3rkzvQRz4
 dZ2jjt+YM1riK5n8Fqg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b102374 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=L9C5IM_eAAAA:8
 a=_wn_Ma5wczgFHhno81gA:9 a=QEXdDO2ut3YA:10 a=d8_PwHeUR2dB5DzxAQPm:22
X-Proofpoint-ORIG-GUID: dCHL1ymKBIuhVQ-R6MLNUYu4OKvAkLXb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020054
Received-SPF: pass client-ip=148.163.156.1; envelope-from=rathc@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Showta,
Thanks for implementing those missing h_calls.

On 11/19/26 09:20, Showta Ishizaki wrote:
> The pseries machine advertises hcall-pft, and PAPR makes H_CLEAR_MOD
> and H_CLEAR_REF mandatory parts of that function set (14.5.4.1.4 and
> 14.5.4.1.5 in PAPR v10.60).  Under KVM they are turned on with
> kvmppc_enable_clear_ref_mod_hcalls(), but the TCG MMU never registered
> them, so a guest gets H_FUNCTION.
>
> Implement both.  They return the second doubleword of the PTE as it
> was and clear C or R.  C is cleared with the general PTE update
> sequence that h_protect() uses.  R is cleared with the shorter
> "Resetting the Reference Bit" sequence instead (Power ISA 2.07 Book
> III-S 5.10.1.2), which leaves V set.
>
> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
> ---
> I hit this running a NetBSD pseries kernel I am working on under TCG.
> Its pmap uses H_CLEAR_MOD and H_CLEAR_REF and panics on failure:
>
>    panic: pmap_pte_clear: H_CLEAR_MOD 0x3ac82: -2
>
> With this patch the same kernel boots multi-user and runs an xz
> round trip on -cpu power9 and power10 with -smp 2.  The H_Parameter
> and H_Not_Found returns are untested.
>
>   hw/ppc/spapr_vhyp_mmu.c | 46 +++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 46 insertions(+)
>
> diff --git a/hw/ppc/spapr_vhyp_mmu.c b/hw/ppc/spapr_vhyp_mmu.c
> index 9cc3aeb2a2..dc2b76b397 100644
> --- a/hw/ppc/spapr_vhyp_mmu.c
> +++ b/hw/ppc/spapr_vhyp_mmu.c
> @@ -266,6 +266,50 @@ static target_ulong h_protect(PowerPCCPU *cpu, SpaprMachineState *spapr,
>       return H_SUCCESS;
>   }
>   
> +/* PAPR v10.60 14.5.4.1.4 and 14.5.4.1.5 */
> +static target_ulong h_clear_ref_mod(PowerPCCPU *cpu, SpaprMachineState *spapr,
> +                                    target_ulong opcode, target_ulong *args)
> +{
> +    CPUPPCState *env = &cpu->env;
> +    target_ulong ptex = args[1];
> +    target_ulong bit = opcode == H_CLEAR_MOD ? HPTE64_R_C : HPTE64_R_R;
> +    const ppc_hash_pte64_t *hptes;
> +    target_ulong v, r;
> +
> +    if (!ppc_hash64_valid_ptex(cpu, ptex)) {
> +        return H_PARAMETER;
> +    }
> +
> +    hptes = ppc_hash64_map_hptes(cpu, ptex, 1);
> +    v = ppc_hash64_hpte0(cpu, hptes, 0);
> +    r = ppc_hash64_hpte1(cpu, hptes, 0);
> +    ppc_hash64_unmap_hptes(cpu, hptes, ptex, 1);
> +
> +    if ((v & HPTE64_V_VALID) == 0) {
> +        return H_NOT_FOUND;
> +    }
> +
> +    args[0] = r;
> +    if ((r & bit) == 0) {
> +        return H_SUCCESS;
> +    }
The early return here is not mentioned for H_CLEAR_REF but I think it's 
still logically correct.
> +
> +    if (opcode == H_CLEAR_MOD) {
> +        spapr_store_hpte(cpu, ptex,
> +                         (v & ~HPTE64_V_VALID) | HPTE64_V_HPTE_DIRTY, 0);
> +        ppc_hash64_tlb_flush_hpte(cpu, ptex, v, r);
> +        check_tlb_flush(env, true);
> +        /* Don't need a memory barrier, due to qemu's global lock */
> +        spapr_store_hpte(cpu, ptex, v | HPTE64_V_HPTE_DIRTY, r & ~bit);
> +    } else {
> +        /* Power ISA 2.07 Book III-S 5.10.1.2, Resetting the Reference Bit */
> +        spapr_store_hpte(cpu, ptex, v | HPTE64_V_HPTE_DIRTY, r & ~bit);
> +        ppc_hash64_tlb_flush_hpte(cpu, ptex, v, r);
> +        check_tlb_flush(env, true);
I might be wrong here, but do we need to use the same 
invalidate-flush-rewrite sequence here as H_CLEAR_MOD, since rewriting 
both doublewords from a stale r can overwrite a C bit set concurrently 
by another vCPU? The ISA sequence stores just the R byte, which avoids 
that.
> +    }
> +    return H_SUCCESS;
I think a comment stating ZeroOnTarget is ignored would be nice.
> +}
> +
>   static target_ulong h_read(PowerPCCPU *cpu, SpaprMachineState *spapr,
>                              target_ulong opcode, target_ulong *args)
>   {
> @@ -602,6 +646,8 @@ static void hypercall_register_types(void)
>       spapr_register_hypercall(H_REMOVE, h_remove);
>       spapr_register_hypercall(H_PROTECT, h_protect);
>       spapr_register_hypercall(H_READ, h_read);
> +    spapr_register_hypercall(H_CLEAR_MOD, h_clear_ref_mod);
> +    spapr_register_hypercall(H_CLEAR_REF, h_clear_ref_mod);
I'm okay with the hcalls sharing a single routine but I wonder if 
individual different routines would be cleaner.
Opinion, Amit ?

Thanks,
Chinmay

>   
>       /* hcall-bulk */
>       spapr_register_hypercall(H_BULK_REMOVE, h_bulk_remove);

