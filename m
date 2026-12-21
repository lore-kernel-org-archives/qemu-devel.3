Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50478606A338
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T4Bfnzdk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfcps-0000o0-UQ; Mon, 21 Dec 2026 07:49:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfcpR-0000iw-Qi; Mon, 21 Dec 2026 07:49:27 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfcpP-0007sG-AF; Mon, 21 Dec 2026 07:49:25 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUSSO1561589; Mon, 21 Dec 2026 12:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=42gJ9Z
 Z2OhVxwi0gKuatuwhyChuryJXyX8qpI420/IU=; b=T4BfnzdkPpZvJ3alnKbmxs
 /zwLQdzxq44B0AAlupMTUjSIaibPuG9BzS4lsKuSRVAkc0kfbncux7aHJVv8KyNj
 F0KwjO/KS5rCbABeXgGmdZX/FlWYkti4YDmFeqhgTCb5YMeBLhdtfzL5rf2D+C10
 IPeY/AbF0xWmwTYy3xERmsRXqbap0RI4xzNJPkU+/9qdZ7x+h1iKFZTtRt7SaaCv
 k5bloi3gz+RcbqFkOpwXWFz7yic6f+fomCG1M+HQFsqv0TiIxm3RxRP9sslVPSCD
 86e7YAVkNnmDwzQnvu6ylI3jSR5r0LkFLTc176wOAt+673L6/qzW+Gd+ufmkTmFg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp50k3p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 12:49:20 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBYJiU2602280; Mon, 21 Dec 2026 12:49:20 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvcs4a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 12:49:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLCnICC14942758
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 12:49:18 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5701F5805A;
 Mon, 21 Dec 2026 12:49:18 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 195A55803F;
 Mon, 21 Dec 2026 12:49:16 +0000 (GMT)
Received: from [9.39.20.4] (unknown [9.39.20.4])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 12:49:15 +0000 (GMT)
Message-ID: <611855dc-2c51-452e-af19-95390919d62c@linux.ibm.com>
Date: Mon, 21 Dec 2026 18:19:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
To: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
 <20261221161102.1227f922-c4-amachhiw@linux.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <20261221161102.1227f922-c4-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+8DumqZaZMLz
 uVL3CkuXRO7shGe/cbim0fDeRFxyiTC3WCDapSvArB5fM2/Bzj85BDPA2ji3y77j0EeHZhQFd00
 BDZ2xM+W7fbc7juXizwzvBGZOyINWIU=
X-Proofpoint-GUID: KS23p77LAZra1APuqYy1kT5FDh56d-kC
X-Proofpoint-ORIG-GUID: 5o9m-2DwIwCiMeCPHEIrZH6n8e9DOQRo
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b292051 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=p0WdMEafAAAA:8
 a=VnNF1IyMAAAA:8 a=YpJL4k1ubaVBDMsDjAEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXwJNQgn0ilAcS
 UGrbTdumfbKRq+c0olY1CNe/2Pw5jQxFdym7+zYrGq4p7/tfeypsckV9i0ZRh56TaUHdLMqJXoE
 bZilk4wwGQNCcejMcWkQispwp/EhavxNecAcvMfahwaw4ANXwwR75Tp/P/betD0S8Tk+VObroNJ
 S6yqNo/fRg4hNVuoY6Mv2EPNFes3xfls+rwF+z5Htx/WaMwjnW9nyLsP4akUIOznRTKQ2ajma4j
 +WOR9ZgzoCHiCBn++NhU35AHhjPiKgbDMFIIOtZhuQ+zPg2ZHJnRahhYC2JwN/qQ3tVGZvxUVK3
 0bbXYLheI625rYTrEytyT9VVpgHYZEx0Cqp0I+K5zLq9h8JLtZ5SitgMbuMkmpslk6MVRNbxhAN
 jt+Kyd3b9PpJoqyXgdnJ5RUBlSM5wApA8YF266kc87Cp0kFgseiLMdD2h8jX6BmDjaznWLup/my
 ASriHYTWruVWUVLAteg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Amit,

On 21/12/26 4:48 PM, Amit Machhiwal wrote:
> Hi Narayana,
> 
> Thanks for the patch.  Please find my review comments below:
> 
> On 2026/12/21 10:24 AM, Narayana Murty N wrote:
>> The XIVE TIMA is banked per CPU thread. Its MMIO read and write
>> handlers use current_cpu to obtain the corresponding thread context.
>>
>> When accessed outside a vCPU context, such as through qtest,
>> current_cpu is NULL, causing a NULL pointer dereference in
>> spapr_cpu_state() and crashing QEMU.
>>
>> Add a MemoryRegionOps.valid.accepts callback to reject accesses
>> without a vCPU before reaching the TIMA handlers, while leaving
>> normal vCPU accesses unchanged.
>>
>> Verified with a UBSan-enabled build using a qtest TIMA read:
>>
>>    Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
>>    After:  Read completes without UBSan errors; QEMU remains running
>>            until terminated by timeout (124).
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5021
>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>> ---
>>   hw/intc/spapr_xive.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
>> index c30dace4e2..ccfe06617a 100644
>> --- a/hw/intc/spapr_xive.c
>> +++ b/hw/intc/spapr_xive.c
>> @@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
>>       return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
>>   }
>>   
>> +static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
>> +                                  bool is_write, MemTxAttrs attrs)
>> +{
>> +    /* The TIMA is banked per thread: it requires a vCPU */
>> +    return current_cpu != NULL;
>> +}
>> +
>>   const MemoryRegionOps spapr_xive_tm_ops = {
>>       .read = spapr_xive_tm_read,
>>       .write = spapr_xive_tm_write,
>> @@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
>>       .valid = {
>>           .min_access_size = 1,
>>           .max_access_size = 8,
>> +        .accepts = spapr_xive_tm_accepts,
> 
> The fix looks clean and correctly rejects non-vCPU TIMA accesses via
> MemoryRegionOps.valid.accepts before spapr_xive_tm_read/write can dereference
> current_cpu.  Verified that the qtest reproducer on `pseries,ic-mode=xive` no
> longer crashes QEMU.
> 
> So, as for this patch:
> 
> Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> 
> Note:
> =====
> pnv_xive_tm_ops (in hw/intc/pnv_xive.c) and pnv_xive2_tm_ops (in
> hw/intc/pnv_xive2.c) also dereference POWERPC_CPU(current_cpu) directly.  The
> existing pseries reproducer ("read 0x0006030203180000 0x4") does not trigger
> this on powernv, powernv9 or powernv10: it returns 0x00000000 and QEMU keeps
> running.
> 
> The reason is that spapr_xive_realize() maps tm_mmio into system memory
> unconditionally at realize time, whereas on PowerNV the TIMA is only added to
> sysmem when firmware programs CQ_TM_BAR through XSCOM (pnv_xive_ic_reg_write() /
> pnv_xive2_ic_cq_write() add the region when CQ_TM_BAR_VALID is set).  At cold
> reset under qtest no firmware has run, CQ_TM_BAR_VALID is 0, so the read lands
> in unassigned memory and never reaches the TM handlers.  Once CQ_TM_BAR is
> configured via XSCOM (for example, with the reproducer like below), non-vCPU
> accesses trigger the same NULL pointer dereference in ppc_cpu_pir(cpu).
> 
>    writeq 0x000603fc10084048 0xc006030203180000
>    read 0x0006030203180000 0x4
> 
> and crashes as:
> 
>    ../hw/ppc/ppc.c:1538:18: runtime error: member access within null pointer of type 'struct PowerPCCPU'
> 
>    (run with: -machine powernv -accel tcg -nodefaults -display none -qtest stdio)
> 
> 
> I confirmed that applying the same .valid.accepts callback to pnv_xive_tm_ops
> and pnv_xive2_tm_ops fixes this: the read is rejected and QEMU exits cleanly
> without the UBSan error or core dump.  Would you consider folding that into a
> v2, or alternatively I can send it as a follow-up patch.  The change is:
> 
> 
> diff --git a/hw/intc/pnv_xive.c b/hw/intc/pnv_xive.c
> index 13ac2c6ccbf3..ba1375c32347 100644
> --- a/hw/intc/pnv_xive.c
> +++ b/hw/intc/pnv_xive.c
> @@ -1646,6 +1646,12 @@ static uint64_t pnv_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
>       return xive_tctx_tm_read(XIVE_PRESENTER(xive), tctx, offset, size);
>   }
>   
> +static bool pnv_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
> +                                bool is_write, MemTxAttrs attrs)
> +{
> +    return current_cpu != NULL;
> +}
> +
>   const MemoryRegionOps pnv_xive_tm_ops = {
>       .read = pnv_xive_tm_read,
>       .write = pnv_xive_tm_write,
> @@ -1653,6 +1659,7 @@ const MemoryRegionOps pnv_xive_tm_ops = {
>       .valid = {
>           .min_access_size = 1,
>           .max_access_size = 8,
> +        .accepts = pnv_xive_tm_accepts,
>       },
>       .impl = {
>           .min_access_size = 1,
> diff --git a/hw/intc/pnv_xive2.c b/hw/intc/pnv_xive2.c
> index ae424d01c42f..62e561850f7a 100644
> --- a/hw/intc/pnv_xive2.c
> +++ b/hw/intc/pnv_xive2.c
> @@ -2256,6 +2256,12 @@ static uint64_t pnv_xive2_tm_read(void *opaque, hwaddr offset, unsigned size)
>       return xive_tctx_tm_read(xptr, tctx, offset, size);
>   }
>   
> +static bool pnv_xive2_tm_accepts(void *opaque, hwaddr addr, unsigned size,
> +                                 bool is_write, MemTxAttrs attrs)
> +{
> +    return current_cpu != NULL;
> +}
> +
>   static const MemoryRegionOps pnv_xive2_tm_ops = {
>       .read = pnv_xive2_tm_read,
>       .write = pnv_xive2_tm_write,
> @@ -2263,6 +2269,7 @@ static const MemoryRegionOps pnv_xive2_tm_ops = {
>       .valid = {
>           .min_access_size = 1,
>           .max_access_size = 8,
> +        .accepts = pnv_xive2_tm_accepts,
>       },
>       .impl = {
>           .min_access_size = 1,
> 

Thanks for the review and for identifying the same issue in the PowerNV 
XIVE and XIVE2 TIMA handlers.

I'll keep the pSeries fix as patch 1 and include the PowerNV changes as 
a separate patch in v2, preserving your authorship.

Thanks for testing the reproducer and providing the fix.

Regards,
Narayana Murty
> 
> Thanks,
> Amit
> 


