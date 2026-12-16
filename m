Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F95B606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KdQIcVFz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrtC-0000eF-T0; Wed, 16 Dec 2026 11:30:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdrtB-0000dA-62; Wed, 16 Dec 2026 11:30:01 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdrt8-0006wU-UF; Wed, 16 Dec 2026 11:30:00 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGG0Tko2860803; Wed, 16 Dec 2026 16:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=by0q/b
 aIeEs7347NsfVQXslTS8Y9ztgfmoSqsls4/a0=; b=KdQIcVFzAp2QsMaKE4HDk0
 p7ZIEmiNK7TKfqzSHOvQ98m4RtKZxUeVZ6ktgQXlp5PeJz8J+zvBNEzSFTyqBwdO
 TxC9KJqgFwpmFnJsdgjsrDkUJgEJElcUTNj00dVeefgAWJyMwL9QPxdQqFCzmAB4
 lSvb/teSH7K9WlwyxF3RBOM3kZ2UonkCE7ZfNlc88fEpgusMzYNV6sr1EWL5jgqI
 IK2zXGXPlNHqZCeP/UDTttjCzliKS1A2oHgRuGz6YeIZLsOsyOJwdS6VBKUYCuFo
 QQAuH0NwE4llQ/Zwz3eiy+609Ojvxju8OIztG7KT0NvyWUmaTaqcAMoCT7JL0gNw
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwxjm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 16:29:54 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFnQt03571558; Wed, 16 Dec 2026 16:29:54 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf9tvv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 16:29:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGGTrM614877348
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 16:29:53 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1FC8358065;
 Wed, 16 Dec 2026 16:29:53 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0069F58059;
 Wed, 16 Dec 2026 16:29:50 +0000 (GMT)
Received: from [0.0.0.0] (unknown [9.87.143.132])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 16:29:50 +0000 (GMT)
Message-ID: <48bd5103-512b-4324-9188-ee0b20180909@linux.ibm.com>
Date: Wed, 16 Dec 2026 17:29:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] target/s390x/tcg: update regs and IV/tweak per
 block in CPACF AES/PAES
To: Andrew Holden <andy0x48@linux.ibm.com>, qemu-devel@nongnu.org,
 freude@linux.ibm.com
Cc: qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-3-andy0x48@linux.ibm.com>
Content-Language: en-US
From: Ilya Leoshkevich <iii@linux.ibm.com>
In-Reply-To: <20261209150434.1630603-3-andy0x48@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 7aQVGexrJsssTAJcFu1boArESAD5pvdH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX9jM1S01be9Pr
 VHV2w6qXDWCUdvPGhJEWiwfAO3W9Sit9p+9FEFk067Ru6oX6ivsjuS99Ic3hqmsBH2Zb/uMteD+
 hdbxQbBDR7isTl2ioekV/6fm/e517iE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfXwbAkw0ihLu6f
 FFVI0/hn/nsQZIXmkciG8yGGFJ4oaB0PCuEtFfNVrQy3X9zVVBWge/+Lg+xgPc9ZTClNwuzCxQi
 zopS99FM3VmMuuv66BS5Cvs8wow7BpyghA29oFLLrxQ2S2QghE3zWAgEQ93hkmydjOu+mGVlffq
 CV6taUTDAQo0pA+oQydXshL91UiYOe5AF+MCBeLVR7FOjF3D3eYoyIRq8VfD6f0GUdSNVrV9617
 rPi1m6GtRSwYsvDuAK2/K7TerNKAG3oZs1i+zVwCeixe8cgztsRgIuOItO6Lth8DU1KsrSSaIwp
 4+nyqW7XUAj6ZuE6QoZhKfcqlQnEu9iOTTjrxXgwYCO/KcGF66DSj83DvWmGVrbDiYu0Rw63FC0
 WWDsPDFlM8bYS7WY5o+FR7M5PXiZMe4UgW30NavTYE1SO/H2Rh2WOHjHfEh7i7DF5JbJgV7nLD8
 vhEPA++gp9CmNEpf3Ig==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22bc82 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=HXocoYUHmZEhO-K4cmgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7aQVGexrJsssTAJcFu1boArESAD5pvdH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063
Received-SPF: pass client-ip=148.163.158.5; envelope-from=iii@linux.ibm.com;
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 16:04, Andrew Holden wrote:
> The CPACF AES and PAES helpers (ECB, CBC, CTR, and XTS) updated the guest
> registers, and the CBC IV and XTS tweak, only after the whole block
> loop. A guest fault unwinds out of the helper, so the registers kept
> their start-of-instruction values, with the instruction having
> restarted at the first block instead of resuming after the last
> completed block, as expected regarding PoP. A block crossing a page
> boundary could also be partly written before the fault.
> 
> Probe the source, destination, and IV/tweak of each block with
> access_prepare() before any data is written, then update the registers
> last, a fault leaves the block untouched and a re-invocation would
> redo this. aes_read_block() and aes_write_block() do all the copying
> for each mode, between guest memory and local stack buffers. Addresses
> are wrapped per block.
> 
> The IV/tweak write is probed first but it is not atomic with the data
> write. It's unlikely a fault happens between the data store and
> IV/tweak, but it could happen due to a specific thread unmapping, page
> change, etc., and only matters when source and destination overlap.

Nit: I think it's probed last, e.g.:

         aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
                           MMU_DATA_LOAD);
         aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
                           MMU_DATA_STORE);
         aes_prepare_block(env, mmu_idx, ra, &tweaka, param_addr + keysize,
                           MMU_DATA_STORE);

Anyhow, I believe that this behavior is actually okay according to PoP.
DAT and protection exceptions cause nullification and suppression
respectively. "Exceptions to Nullification and Suppression" (z17 PoP
page 5-27) states:

     In certain unusual situations, the result fields of an
     instruction having a store-type operand are changed
     in spite of the occurrence of an exception

There are only two such situations, we are interested in "Modification
of DAT-Table Entries" (page 5-28):

     When a valid and attached DAT-table entry is
     changed to a value which would cause an exception,
     [...] the contents of
     any fields due to be changed by the instruction are
     unpredictable.

So I think QEMU is actually in the clear here.

If you agree with this analysis, could you please add a short reference
to PoP to the commit message or to a comment?

> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
> ---
>   target/s390x/tcg/cpacf_aes.c | 342 ++++++++++++++++++++++-------------
>   1 file changed, 221 insertions(+), 121 deletions(-)
> 
> diff --git a/target/s390x/tcg/cpacf_aes.c b/target/s390x/tcg/cpacf_aes.c
> index 92884c4120..4d2fffaa93 100644
> --- a/target/s390x/tcg/cpacf_aes.c
> +++ b/target/s390x/tcg/cpacf_aes.c

[...]

>   /*
> - * write exactly one AES block from local buffer to guest memory
> + * read exactly one AES block from a prepared access into a local buffer.
>    */
> -static void aes_write_block(CPUS390XState *env, const int mmu_idx,
> -                            const uintptr_t ra, uint64_t guest_addr,
> -                            uint8_t *buf)
> +static inline void aes_read_block(CPUS390XState *env, const uintptr_t ra,
> +                                  S390Access *acc, uint8_t *buf)
>   {
> -    write_guest_wrap_u8(env, mmu_idx, ra, guest_addr, buf, AES_BLOCK_SIZE);
> +    access_memcpy_to_buf(env, buf, acc, ra);
> +}

This function is not really useful now, it just rearranges the argument 
order. Could you please inline it?

> +
> +/*
> + * write exactly one AES block from a local buffer to a prepared access.
> + */
> +static inline void aes_write_block(CPUS390XState *env, const uintptr_t ra,
> +                                   S390Access *acc, uint8_t *buf)
> +{
> +    access_memcpy_from_buf(env, acc, buf, ra);
>   }

Same here.

>   
>   /*
> @@ -62,8 +74,9 @@ int cpacf_aes_ecb(CPUS390XState *env, const int mmu_idx, uintptr_t ra,
>   {
>       enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>       uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>       int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta;
>       uint8_t key[32];
>       AES_KEY exkey;
>   
> @@ -116,23 +129,33 @@ int cpacf_aes_ecb(CPUS390XState *env, const int mmu_idx, uintptr_t ra,
>   
>       /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>       for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source and destination access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
>           if (mod) {
>               AES_decrypt(in, out, &exkey);
>           } else {
>               AES_encrypt(in, out, &exkey);
>           }
> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
> +        aes_write_block(env, ra, &dsta, out);
> +
> +        clear_helper_retaddr();
> +
> +        /* update registers at end of each iteration */
> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>           len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>       }
>   
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>       return !len ? 0 : 3;
>   }

I played a bit with GDB on the real hardware and I suspect that what we
have here is a bit imprecise.

When the first input page is accessible and the second one is not, QEMU
with this patch processes the first one, updates the registers, and
raises an exception without updating CC.

The hardware, as seen in GDB, processes the first page and ends the
instruction with CC=3. Then the instruction is invoked again by the
loop, but this time the very first block is not accessible - and only
then an exception is raised.

I tried to find the formalism behind this (because it can be that PoP
allows both behaviors) and found the following:

1. Execution of interruptible instructions consists of one or more
    units of operation (page 5-24).

2. KM is subject to "Condition-Code Alternative to Interruptibility"
    rules (z17 PoP page 5-26) though, in particular:

      [...] each execution is considered the
      execution of one unit of operation.

    Thus I think for QEMU it would be fair to define the KM's unit of
    operation as "until MAX_BLOCKS_PER_RUN blocks or an inaccessible
    page"; I guess that's what we have already anyway.

3. DAT / protection exceptions, respectively, cause nullification (page
    6-33) or suppression (page 6-35) of the respective unit of operation.

4. Partial completion is a separate type of instruction / unit of
    operation ending (page 5-22) and thus is not compatible with
    nullification and suppression.

This means we can't both process blocks (that would be partial or full
completion) and raise an exception (that would be nullification or
suppression) at the same time - we need to split these two actions
between two executions of the instruction.

[...]

