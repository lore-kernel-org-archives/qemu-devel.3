Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F56606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dpSt8yoB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYdDl-0005i7-Qs; Wed, 02 Dec 2026 00:49:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xYdDk-0005ht-AT; Wed, 02 Dec 2026 00:49:36 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xYdDi-0008DH-82; Wed, 02 Dec 2026 00:49:36 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B234vFn3710755; Wed, 2 Dec 2026 05:49:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ryujMC
 WbWGcKjRYPi04+mqJ83zfiXux0Y9tGevvZmmk=; b=dpSt8yoBN/I+e3BqiXajTU
 HdGK//pmdTxUhjukfmsyQVWpuR3RBFwQ/Th1DYvKgA5YCSEXrc0fDv1cwfOdu9eP
 F0hZsHLjw3y+pz+LlrJPBlsnrmcryg5WSiSUU1RUrASYKvbDIjku4qOV36Jgs5YS
 v+4wIPTQPJDDihDbshcR8eFM1Zw+mf76maRnbcfA1syGS3kDcrgBBo4K1KKBZtqA
 OjQvG70sdC06pTdY9TariFRRXfCzP1JftCGEJRQrpO3RloDz49D0fyavaBHgS5BT
 8gGlhPV94KsUavyVObg0pMjw3anpBGNj0X0Ub6YEGCs5OQfQz784nN+raMQxAiGg
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf40bba-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 05:49:29 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B234B152558979; Wed, 2 Dec 2026 05:49:29 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w3q4q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 05:49:29 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B25nR9r63177136
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 05:49:28 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D54F658045;
 Wed,  2 Dec 2026 05:49:27 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E67E58050;
 Wed,  2 Dec 2026 05:49:24 +0000 (GMT)
Received: from [9.39.18.84] (unknown [9.39.18.84])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 05:49:23 +0000 (GMT)
Message-ID: <e1f25645-c9a8-42be-9a0c-a14e5e9b64cf@linux.ibm.com>
Date: Wed, 2 Dec 2026 11:19:22 +0530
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
From: Aniket Sahu <asahu1x@linux.ibm.com>
In-Reply-To: <179506024552.1941.3792670534300160146@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX69CmgyseFiJh
 juriOCcVqs2zfEVa4R8LJC+Tjs3XoOLAYGu5fy0LzpHEJSXLPHQPWG93nNX22QWCjQxX729NBK3
 dBpGhgiMuY8ZzX8ziO+JhLMIpT7OUPs=
X-Proofpoint-ORIG-GUID: rZoKOv_ARHyoFGN-qvT49_vCuHtHCaQz
X-Proofpoint-GUID: JJk7qVzmbvQvShDPXrFh32no8BXZWUZE
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0fb16a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=L9C5IM_eAAAA:8
 a=VnNF1IyMAAAA:8 a=eEo_Ff8J-Ka_QqVnTwwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=d8_PwHeUR2dB5DzxAQPm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX1qwJquoIcQvE
 yQDELszRbrjo2zilqWFTFzCq47R5Gs9tOXFiqqgSWSoam644QYeGTo6fqimHNMM8Umpd+LkL34X
 yyVsvtnURqV+GaY1Q8sU6Jc/pwCx6g1IGh4sBk52ZK7HdALXsxnxAYs0RZkhNMofmZGyPCo9g93
 VEshpGHp2YZrLJnKJxlI1LPry5dohPbWlpi4m9Res4V4vXCpFlbAlEdI0lA+bhxudnvjAWfY1lv
 UQGSdXXw+JHGv+TPUMmIxgMQ+2JOJIFaH5T8Qwhh0qrtBccPsOql2qfexrnX8NG8F5vwQRid7lJ
 +n+yG9eYvljbXAjdBrYTSu9xMx0QxmgNc1Mfno6g/vFFc1x3cpG7nAIcc8RW9O1DgXobiWme2Dw
 +UBV/5VWdnom+82ItV7ulRWtZWBFG+cTJ31/0p5q8ATkdNMLxf0p2MC04ocR5QLnXy0p36j3KEf
 loLZuS2LJ1hhoHRujIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020021
Received-SPF: pass client-ip=148.163.156.1; envelope-from=asahu1x@linux.ibm.com;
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


On 19/11/26 9:20 AM, Showta Ishizaki wrote:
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
I tested this on top of 3c061218fc with a small AI-generated
out-of-tree kernel module that issues the hcalls directly.

Setup:
   qemu-system-ppc64 -M pseries,accel=tcg -cpu power9 -smp 4 -m 4G
   Guest: Ubuntu 24.04 ppc64le, kernel 6.8.0-22-generic, booted with
   disable_radix.

The module scans the HPT with H_READ for a valid entry with R set, a valid
entry with C set and an invalid entry, then calls H_CLEAR_REF and
H_CLEAR_MOD on them, plus on an out-of-range ptex, and re-reads the entry
with H_READ.

Without this patch, every call returns H_FUNCTION:

   H_CLEAR_REF valid entry        rc=-2 (want 0)   FAIL
   H_CLEAR_MOD valid entry        rc=-2 (want 0)   FAIL
   H_CLEAR_REF ptex out of range  rc=-2 (want -4)  FAIL
   H_CLEAR_MOD ptex out of range  rc=-2 (want -4)  FAIL
   H_CLEAR_REF invalid entry      rc=-2 (want -7)  FAIL
   H_CLEAR_MOD invalid entry      rc=-2 (want -7)  FAIL

With this patch:

   H_CLEAR_REF valid entry        rc=0   PASS
   H_CLEAR_MOD valid entry        rc=0   PASS
   H_CLEAR_REF ptex out of range  rc=-4 (H_PARAMETER)  PASS
   H_CLEAR_MOD ptex out of range  rc=-4 (H_PARAMETER)  PASS
   H_CLEAR_REF invalid entry      rc=-7 (H_NOT_FOUND)  PASS
   H_CLEAR_MOD invalid entry      rc=-7 (H_NOT_FOUND)  PASS

Both hcalls returned the old second doubleword of the PTE, only the R (or C)
bit was cleared in the entry, and the entry stayed valid. This also covers
the H_PARAMETER and H_NOT_FOUND paths that the commit message says were
untested.

Not covered by my testing: cpu models other than POWER9, and the
case where the target bit is already clear.

Please feel free to add:
Tested-by: Aniket Sahu <asahu1x@linux.ibm.com>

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
> +    }
> +    return H_SUCCESS;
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
>   
>       /* hcall-bulk */
>       spapr_register_hypercall(H_BULK_REMOVE, h_bulk_remove);

Regards,
Aniket.


