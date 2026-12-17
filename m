Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0581606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hI96wmMT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7Ly-0003R5-3o; Thu, 17 Dec 2026 04:00:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xe7Lq-0003QC-LI; Thu, 17 Dec 2026 04:00:38 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xe7Lo-0001Zh-BT; Thu, 17 Dec 2026 04:00:38 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH80TGU1916700; Thu, 17 Dec 2026 09:00:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=pp1;
 bh=5EcBIoXpLlvHJDqC/4QWEYmh/7baAQGssbCpeAdKzk8=; b=hI96wmMTo3GG
 HYaoOICXRUjNt5cgw1CYbnQwQ/bpoD5yNgt9i7QYVl8XUrruOfKC12TLpwxi6/RO
 cfCUreeSmkZN3wyxl9fHwPr1EdJl1f68qeL/h9hfgV9AIjIbPXB8FbkTe0QWXGsW
 snDZfydWODw4Csc2MsWc2d14Xa2ZYv1l9PKe/ld417rzOGJmggJZ3dUObbeoVWZG
 xF1nDyYy1iZgxTrir4P7fQVY1SVibaas0N1tGuwiTmHjGTuGkqiwuSC4RkD1N91H
 kzZeI4ke+3F7YQWLA82uknLuzW0/sqNtZXOpc3cton2AVfm5S3B4nu5pZZzFZlg/
 IqcFMYEfog==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbsjpa-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 09:00:29 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7nQCb1156784; Thu, 17 Dec 2026 09:00:28 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk7260f30-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 09:00:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BH90QhM18219766
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Dec 2026 09:00:26 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3346358052;
 Thu, 17 Dec 2026 09:00:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BB9545806A;
 Thu, 17 Dec 2026 09:00:25 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 17 Dec 2026 09:00:25 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:00:25 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>
Cc: Andrew Holden <andy0x48@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com
Subject: Re: [PATCH v3 2/3] target/s390x/tcg: update regs and IV/tweak per
 block in CPACF AES/PAES
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <48bd5103-512b-4324-9188-ee0b20180909@linux.ibm.com>
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-3-andy0x48@linux.ibm.com>
 <48bd5103-512b-4324-9188-ee0b20180909@linux.ibm.com>
Message-ID: <31285f1fde372442e75b6699ee524f54@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: g282Eh0WbmJZtD-o2BddGrfVt3VOUYuo
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b23a4ad cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=JlwncZ_IElaa6TuJYCgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX+AZOgb2lpt6/
 jWWCOOyPO/IGsAT2ObPMTNEeBPQYSuLuQI82f8KeQYplQlWed8rylh8XOn4KokX4qKZZYZe3lha
 3zdrJXCowOR7zQHQstbzhTQkOrcAFF7nvA7Zkbnv/RkM22Gu+UwOVBnj1jeVsD/Uq4rrmfKXeO9
 0UVytKimaNLXZOWrNSZTj6aYhpZNN5Y8D1nYB7XYHY+ps6VTfRvT/3tBiMHydbgohFpeJyaCrap
 UlOnAGAsiaz/dN3uNhZ/r3rw14OD24uzv1iguMXZiLnGIlDIrCFkRZoT99qjNNElNxs+zrOopf/
 iT6Clj1KzpQ59YBUqWCci6Ee4w09AAtqGVawcZ8YyFqK+vOOfjlkm1iRytF0wGn1z8mn2UIIE5N
 ow6lIDfbg4VbuDrXQ3is01ibOyfPSCaQEb59XFAsSXYfWueJBpRKKkFKmv/Elw3TGXW8tJRgOh0
 PXCDb/V6OsVchzJOGVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXxlRc0CHAuGFa
 8AcquLmlR1ozZ/6KgJzB2FFADjjUkWwEjtDkeztk9MQwqzyphHYwHApU0jyUsTD0rRrDXevdfiM
 R/Y3q5oAWMdHWt+oLP71tcJ10m1HmDU=
X-Proofpoint-GUID: g282Eh0WbmJZtD-o2BddGrfVt3VOUYuo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035
Received-SPF: pass client-ip=148.163.158.5; envelope-from=freude@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: freude@linux.ibm.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:29, Ilya Leoshkevich wrote:
> On 12/9/26 16:04, Andrew Holden wrote:
>> The CPACF AES and PAES helpers (ECB, CBC, CTR, and XTS) updated the 
>> guest
>> registers, and the CBC IV and XTS tweak, only after the whole block
>> loop. A guest fault unwinds out of the helper, so the registers kept
>> their start-of-instruction values, with the instruction having
>> restarted at the first block instead of resuming after the last
>> completed block, as expected regarding PoP. A block crossing a page
>> boundary could also be partly written before the fault.
>> 
>> Probe the source, destination, and IV/tweak of each block with
>> access_prepare() before any data is written, then update the registers
>> last, a fault leaves the block untouched and a re-invocation would
>> redo this. aes_read_block() and aes_write_block() do all the copying
>> for each mode, between guest memory and local stack buffers. Addresses
>> are wrapped per block.
>> 
>> The IV/tweak write is probed first but it is not atomic with the data
>> write. It's unlikely a fault happens between the data store and
>> IV/tweak, but it could happen due to a specific thread unmapping, page
>> change, etc., and only matters when source and destination overlap.
> 
> Nit: I think it's probed last, e.g.:
> 
>         aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
>                           MMU_DATA_LOAD);
>         aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
>                           MMU_DATA_STORE);
>         aes_prepare_block(env, mmu_idx, ra, &tweaka, param_addr + 
> keysize,
>                           MMU_DATA_STORE);
> 
> Anyhow, I believe that this behavior is actually okay according to PoP.
> DAT and protection exceptions cause nullification and suppression
> respectively. "Exceptions to Nullification and Suppression" (z17 PoP
> page 5-27) states:
> 
>     In certain unusual situations, the result fields of an
>     instruction having a store-type operand are changed
>     in spite of the occurrence of an exception
> 
> There are only two such situations, we are interested in "Modification
> of DAT-Table Entries" (page 5-28):
> 
>     When a valid and attached DAT-table entry is
>     changed to a value which would cause an exception,
>     [...] the contents of
>     any fields due to be changed by the instruction are
>     unpredictable.
> 
> So I think QEMU is actually in the clear here.
> 
> If you agree with this analysis, could you please add a short reference
> to PoP to the commit message or to a comment?
> 
>> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
>> ---
>>   target/s390x/tcg/cpacf_aes.c | 342 
>> ++++++++++++++++++++++-------------
>>   1 file changed, 221 insertions(+), 121 deletions(-)
>> 
>> diff --git a/target/s390x/tcg/cpacf_aes.c 
>> b/target/s390x/tcg/cpacf_aes.c
>> index 92884c4120..4d2fffaa93 100644
>> --- a/target/s390x/tcg/cpacf_aes.c
>> +++ b/target/s390x/tcg/cpacf_aes.c
> 
> [...]
> 
>>   /*
>> - * write exactly one AES block from local buffer to guest memory
>> + * read exactly one AES block from a prepared access into a local 
>> buffer.
>>    */
>> -static void aes_write_block(CPUS390XState *env, const int mmu_idx,
>> -                            const uintptr_t ra, uint64_t guest_addr,
>> -                            uint8_t *buf)
>> +static inline void aes_read_block(CPUS390XState *env, const uintptr_t 
>> ra,
>> +                                  S390Access *acc, uint8_t *buf)
>>   {
>> -    write_guest_wrap_u8(env, mmu_idx, ra, guest_addr, buf, 
>> AES_BLOCK_SIZE);
>> +    access_memcpy_to_buf(env, buf, acc, ra);
>> +}
> 
> This function is not really useful now, it just rearranges the
> argument order. Could you please inline it?
> 
>> +
>> +/*
>> + * write exactly one AES block from a local buffer to a prepared 
>> access.
>> + */
>> +static inline void aes_write_block(CPUS390XState *env, const 
>> uintptr_t ra,
>> +                                   S390Access *acc, uint8_t *buf)
>> +{
>> +    access_memcpy_from_buf(env, acc, buf, ra);
>>   }
> 
> Same here.
> 
>>     /*
>> @@ -62,8 +74,9 @@ int cpacf_aes_ecb(CPUS390XState *env, const int 
>> mmu_idx, uintptr_t ra,
>>   {
>>       enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>>       uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
>> -    uint64_t len = *src_len_reg, done = 0;
>>       int i, keysize, addr_reg_size;
>> +    uint64_t len = *src_len_reg;
>> +    S390Access srca, dsta;
>>       uint8_t key[32];
>>       AES_KEY exkey;
>>   @@ -116,23 +129,33 @@ int cpacf_aes_ecb(CPUS390XState *env, const 
>> int mmu_idx, uintptr_t ra,
>>         /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>>       for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; 
>> i++) {
>> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
>> +        /* probe source and destination access */
>> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
>> +                          MMU_DATA_LOAD);
>> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
>> +                          MMU_DATA_STORE);
>> +
>> +        set_helper_retaddr(ra);
>> +
>> +        aes_read_block(env, ra, &srca, in);
>>           if (mod) {
>>               AES_decrypt(in, out, &exkey);
>>           } else {
>>               AES_encrypt(in, out, &exkey);
>>           }
>> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
>> +        aes_write_block(env, ra, &dsta, out);
>> +
>> +        clear_helper_retaddr();
>> +
>> +        /* update registers at end of each iteration */
>> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
>> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
>> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
>> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
>> +        *src_len_reg -= AES_BLOCK_SIZE;
>>           len -= AES_BLOCK_SIZE;
>> -        done += AES_BLOCK_SIZE;
>>       }
>>   -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
>> -                             *src_ptr_reg + done);
>> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
>> -                             *dst_ptr_reg + done);
>> -    *src_len_reg -= done;
>> -
>>       return !len ? 0 : 3;
>>   }
> 
> I played a bit with GDB on the real hardware and I suspect that what we
> have here is a bit imprecise.
> 
> When the first input page is accessible and the second one is not, QEMU
> with this patch processes the first one, updates the registers, and
> raises an exception without updating CC.
> 
> The hardware, as seen in GDB, processes the first page and ends the
> instruction with CC=3. Then the instruction is invoked again by the
> loop, but this time the very first block is not accessible - and only
> then an exception is raised.
> 
> I tried to find the formalism behind this (because it can be that PoP
> allows both behaviors) and found the following:
> 
> 1. Execution of interruptible instructions consists of one or more
>    units of operation (page 5-24).
> 
> 2. KM is subject to "Condition-Code Alternative to Interruptibility"
>    rules (z17 PoP page 5-26) though, in particular:
> 
>      [...] each execution is considered the
>      execution of one unit of operation.
> 
>    Thus I think for QEMU it would be fair to define the KM's unit of
>    operation as "until MAX_BLOCKS_PER_RUN blocks or an inaccessible
>    page"; I guess that's what we have already anyway.
> 
> 3. DAT / protection exceptions, respectively, cause nullification (page
>    6-33) or suppression (page 6-35) of the respective unit of 
> operation.
> 
> 4. Partial completion is a separate type of instruction / unit of
>    operation ending (page 5-22) and thus is not compatible with
>    nullification and suppression.
> 
> This means we can't both process blocks (that would be partial or full
> completion) and raise an exception (that would be nullification or
> suppression) at the same time - we need to split these two actions
> between two executions of the instruction.
> 
> [...]

Ilya, we know that the behavior between Qemu and real hardware
with respect of the page crossing is not the same.
This is as of now a known limitation and this patch series
is not to fix this.
Long term I think we should adapt the behavior more to what the
actual hardware is doing - for now it is enought to have the
register and memory update done consistently - the claim is not
to be perfect here.

