Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9B7606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k4Omupjf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd1dk-0004cA-Me; Mon, 14 Dec 2026 03:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xd1dN-0004aJ-4m; Mon, 14 Dec 2026 03:42:34 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <freude@linux.ibm.com>)
 id 1xd1dJ-0008UP-FN; Mon, 14 Dec 2026 03:42:12 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE7UX7x965170; Mon, 14 Dec 2026 08:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=pp1;
 bh=UI7bPBmxDXeDYR8WYfXFkyiVi08WRAYHAiUgfWLW4Ic=; b=k4Omupjfx3BJ
 bCJ9H0YZhpMO9oUL7iuTWa173a5g9IMUR50o5VABXJcNnVN5MQCW4UkFXv/dLjtv
 qIflKMWX2vM2QiGhOQsL4gAOo1iSa/qNTvr6e4poi1giWTuA0DYi76Dc6Kd/b7c8
 D7MJfiGynkOhv5/t1L0ccwRGJGkWLceWIVK4ZXDENyQnKFA6epusJnMB6gTsZj1r
 xEjnGWrxmMZrC3shf6lik8d8kUMSOsaB0zU86bka158+f/6FUW2wGysxipfSLQop
 WgrbeLH7COEEhHMgMLHleFHINfhVwYhvCi6lc3LtnCu1pwUWPFjOecsx78YLy4Tp
 IDX05ITWbg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm7wyu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:42:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE7YIRx3630116; Mon, 14 Dec 2026 08:42:02 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgbyrg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:42:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BE8g1W714811888
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Dec 2026 08:42:01 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0CF9D58055;
 Mon, 14 Dec 2026 08:42:01 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8A73858059;
 Mon, 14 Dec 2026 08:42:00 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Dec 2026 08:42:00 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:42:00 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: Andrew Holden <andy0x48@linux.ibm.com>
Cc: qemu-devel@nongnu.org, iii@linux.ibm.com, qemu-s390x@nongnu.org,
 richard.henderson@linaro.org, david@kernel.org, cohuck@redhat.com,
 farman@linux.ibm.com, mjrosato@linux.ibm.com
Subject: Re: [PATCH v3 2/3] target/s390x/tcg: update regs and IV/tweak per
 block in CPACF AES/PAES
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <20261209150434.1630603-3-andy0x48@linux.ibm.com>
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-3-andy0x48@linux.ibm.com>
Message-ID: <6afefd6a3bb60a58cfe187c3bbe7e8c0@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1fabda cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=sUrZnU9MJajdMwFdPy0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: QbaqgYTc_8LBlKLcjvxdHKc6YVv7PBBO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfXxVLV9M77tgqH
 dpocBs4q2ST6w2OYG0yEZ0px7Olb0SFEV6nNWp4/GohazW5qFjcDRXtdDILJfqNEBQttNlpq5CW
 QF77JNVRSHgQ2xF4CokQcQkj6lbFVos=
X-Proofpoint-GUID: QbaqgYTc_8LBlKLcjvxdHKc6YVv7PBBO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfXyTL8nLCOYWeu
 O86lhDHLyPb7AQPOAGNUQTlW3PUTjs2VEmqxa17PdP1z5zTdHyjIFAPy0HCVsvk3Gb25dVMx3z1
 CKd3XxToeA+oODf8C31IQcAiM3wRcYau/o+DcaKuv2I44w4POhJOiGVz/iR5SMkJgoVoAbahw3H
 Vae0kNYwApItx0aCFAx1F2pWoOE6m/zUcSt6EzrlMFgE5PwfyCWp5G99ZGZMOStwSWK6nnDjnIk
 sDiV4yUxczAYZ0wYMWY7QrUXwaCRlLlaNupuNy9cv/nRNtrSOCi30VvADxhjlydOQjorcH8SwAh
 gzvI/a4TZhLDdOcn3r15v0MrC1uKnHiGC3jB7BmaRLzn4yOQU88/lsdsy6pIoec8oSWinTP/GnJ
 MDr3SkvumEsG8rEPcQ9jxRBoDzGBaeq4OGSCiHy0GXXYN6lUU3fpZXCtjdoprKWkF3Tgi+vjOH/
 zeB2IzmITP1rVRSyQBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140033
Received-SPF: pass client-ip=148.163.158.5; envelope-from=freude@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

On 2026-12-09 16:04, Andrew Holden wrote:
> The CPACF AES and PAES helpers (ECB, CBC, CTR, and XTS) updated the 
> guest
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
> 
> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
> ---
>  target/s390x/tcg/cpacf_aes.c | 342 ++++++++++++++++++++++-------------
>  1 file changed, 221 insertions(+), 121 deletions(-)
> 
> diff --git a/target/s390x/tcg/cpacf_aes.c 
> b/target/s390x/tcg/cpacf_aes.c
> index 92884c4120..4d2fffaa93 100644
> --- a/target/s390x/tcg/cpacf_aes.c
> +++ b/target/s390x/tcg/cpacf_aes.c
> @@ -12,6 +12,7 @@
>  #include "tcg_s390x.h"
>  #include "accel/tcg/cpu-ldst-common.h"
>  #include "accel/tcg/cpu-mmu-index.h"
> +#include "accel/tcg/helper-retaddr.h"
>  #include "crypto/aes.h"
>  #include "crypto/aes-helpers.h"
>  #include "target/s390x/tcg/cpacf-arch.h"
> @@ -19,23 +20,34 @@
>  #include "target/s390x/tcg/crypto_helper.h"
> 
>  /*
> - * read exactly one AES block from guest memory into a local buffer
> + * probe one AES block at guest address, which is wrapped according to 
> current
> + * addressing mode, since access_prepare() only wraps second page.
>   */
> -static inline void aes_read_block(CPUS390XState *env, const int 
> mmu_idx,
> -                                  const uintptr_t ra, uint64_t 
> guest_addr,
> -                                  uint8_t *buf)
> +static inline void aes_prepare_block(CPUS390XState *env, const int 
> mmu_idx,
> +                                     const uintptr_t ra, S390Access 
> *acc,
> +                                     uint64_t addr, MMUAccessType 
> type)
>  {
> -    read_guest_wrap_u8(env, mmu_idx, ra, guest_addr, buf, 
> AES_BLOCK_SIZE);
> +    uint64_t waddr;
> +    waddr = wrap_address(env, addr);
> +    access_prepare(acc, env, waddr, AES_BLOCK_SIZE, type, mmu_idx, 
> ra);
>  }
> 
>  /*
> - * write exactly one AES block from local buffer to guest memory
> + * read exactly one AES block from a prepared access into a local 
> buffer.
>   */
> -static void aes_write_block(CPUS390XState *env, const int mmu_idx,
> -                            const uintptr_t ra, uint64_t guest_addr,
> -                            uint8_t *buf)
> +static inline void aes_read_block(CPUS390XState *env, const uintptr_t 
> ra,
> +                                  S390Access *acc, uint8_t *buf)
>  {
> -    write_guest_wrap_u8(env, mmu_idx, ra, guest_addr, buf, 
> AES_BLOCK_SIZE);
> +    access_memcpy_to_buf(env, buf, acc, ra);
> +}
> +
> +/*
> + * write exactly one AES block from a local buffer to a prepared 
> access.
> + */
> +static inline void aes_write_block(CPUS390XState *env, const uintptr_t 
> ra,
> +                                   S390Access *acc, uint8_t *buf)
> +{
> +    access_memcpy_from_buf(env, acc, buf, ra);
>  }
> 
>  /*
> @@ -62,8 +74,9 @@ int cpacf_aes_ecb(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>  {
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta;
>      uint8_t key[32];
>      AES_KEY exkey;
> 
> @@ -116,23 +129,33 @@ int cpacf_aes_ecb(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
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
>          if (mod) {
>              AES_decrypt(in, out, &exkey);
>          } else {
>              AES_encrypt(in, out, &exkey);
>          }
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
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -143,9 +166,10 @@ int cpacf_aes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>  {
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      uint8_t key[32], iv[AES_BLOCK_SIZE];
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta, iva;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KMC);
> @@ -202,7 +226,17 @@ int cpacf_aes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, destination, and iv access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +        aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
>          if (mod) {
>              /* decrypt in => out */
>              AES_cbc_decrypt(in, out, iv, &exkey);
> @@ -210,20 +244,22 @@ int cpacf_aes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>              /* encrypt in => out */
>              AES_cbc_encrypt(in, out, iv, &exkey);
>          }
> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
> +        /* scatter block to destination */
> +        aes_write_block(env, ra, &dsta, out);
> +        /* write back running iv */
> +        aes_write_block(env, ra, &iva, iv);
> +
> +        clear_helper_retaddr();
> +
> +        /* update registers at end of each iteration */
> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    /* update iv in param block */
> -    write_guest_wrap_u8(env, mmu_idx, ra, param_addr, iv, 
> AES_BLOCK_SIZE);
> -
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -235,9 +271,10 @@ int cpacf_aes_ctr(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>  {
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      uint8_t ctr[AES_BLOCK_SIZE], key[32];
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta, ctra;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KMCTR);
> @@ -286,26 +323,35 @@ int cpacf_aes_ctr(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        /* read in nonce/ctr => ctr */
> -        aes_read_block(env, mmu_idx, ra, *ctr_ptr_reg + done, ctr);
> -        /* read in one block of input data => in */
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, counter, and destination access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
> +        aes_read_block(env, ra, &ctra, ctr);
>          /* encrypt ctr and xor with in => out */
>          AES_ctr_encrypt(in, out, ctr, &exkey);
> -        /* write out the processed block */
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
> +        *ctr_ptr_reg = deposit64(*ctr_ptr_reg, 0, addr_reg_size,
> +                                 *ctr_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *ctr_ptr_reg = deposit64(*ctr_ptr_reg, 0, addr_reg_size,
> -                             *ctr_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -369,9 +415,10 @@ int cpacf_aes_xts(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>  {
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      uint8_t key[32], tweak[AES_BLOCK_SIZE];
> +    S390Access srca, dsta, tweaka;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KM);
> @@ -425,8 +472,17 @@ int cpacf_aes_xts(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        /* fetch one AES block into in  */
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, destination, and tweak access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +        aes_prepare_block(env, mmu_idx, ra, &tweaka, param_addr + 
> keysize,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
>          if (mod) {
>              /* decrypt in => out */
>              AES_xts_decrypt(in, out, tweak, &exkey);
> @@ -436,22 +492,22 @@ int cpacf_aes_xts(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>          }
>          /* prep tweak for next round */
>          AES_xts_prep_next_tweak(tweak);
> -        /* write out this processed block from out */
> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
> +        /* scatter block to destination */
> +        aes_write_block(env, ra, &dsta, out);
> +        /* write back running tweak */
> +        aes_write_block(env, ra, &tweaka, tweak);
> +
> +        clear_helper_retaddr();
> +
> +        /* update registers at end of each iteration */
> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    /* update tweak in param block */
> -    write_guest_wrap_u8(env, mmu_idx, ra,
> -                        param_addr + keysize, tweak, AES_BLOCK_SIZE);
> -
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -537,9 +593,10 @@ int cpacf_paes_ecb(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>  {
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
>      uint8_t key[32], wkvp[32];
> +    S390Access srca, dsta;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KM);
> @@ -602,23 +659,33 @@ int cpacf_paes_ecb(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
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
>          if (mod) {
>              AES_decrypt(in, out, &exkey);
>          } else {
>              AES_encrypt(in, out, &exkey);
>          }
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
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -630,8 +697,9 @@ int cpacf_paes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
>      uint8_t key[32], wkvp[32], iv[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta, iva;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KMC);
> @@ -699,7 +767,17 @@ int cpacf_paes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, destination, and iv access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +        aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
>          if (mod) {
>              /* decrypt in => out */
>              AES_cbc_decrypt(in, out, iv, &exkey);
> @@ -707,20 +785,22 @@ int cpacf_paes_cbc(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>              /* encrypt in => out */
>              AES_cbc_encrypt(in, out, iv, &exkey);
>          }
> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
> +        /* scatter block to destination */
> +        aes_write_block(env, ra, &dsta, out);
> +        /* write back running iv */
> +        aes_write_block(env, ra, &iva, iv);
> +
> +        clear_helper_retaddr();
> +
> +        /* update registers at end of each iteration */
> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    /* update iv in param block */
> -    write_guest_wrap_u8(env, mmu_idx, ra, param_addr, iv, 
> AES_BLOCK_SIZE);
> -
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -733,8 +813,9 @@ int cpacf_paes_ctr(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
>      uint8_t ctr[AES_BLOCK_SIZE], key[32], wkvp[32];
> -    uint64_t len = *src_len_reg, done = 0;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
> +    S390Access srca, dsta, ctra;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KMCTR);
> @@ -793,26 +874,35 @@ int cpacf_paes_ctr(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        /* read in nonce/ctr => ctr */
> -        aes_read_block(env, mmu_idx, ra, *ctr_ptr_reg + done, ctr);
> -        /* read in one block of input data => in */
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, counter, and destination access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
> +        aes_read_block(env, ra, &ctra, ctr);
>          /* encrypt ctr and xor with in => out */
>          AES_ctr_encrypt(in, out, ctr, &exkey);
> -        /* write out the processed block */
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
> +        *ctr_ptr_reg = deposit64(*ctr_ptr_reg, 0, addr_reg_size,
> +                                 *ctr_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *ctr_ptr_reg = deposit64(*ctr_ptr_reg, 0, addr_reg_size,
> -                             *ctr_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }
> 
> @@ -888,8 +978,9 @@ int cpacf_paes_xts(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
>      enum { MAX_BLOCKS_PER_RUN = 8192 / AES_BLOCK_SIZE };
>      uint8_t in[AES_BLOCK_SIZE], out[AES_BLOCK_SIZE];
>      uint8_t key[32], wkvp[32], tweak[AES_BLOCK_SIZE];
> -    uint64_t len = *src_len_reg, done = 0;
> +    S390Access srca, dsta, tweaka;
>      int i, keysize, addr_reg_size;
> +    uint64_t len = *src_len_reg;
>      AES_KEY exkey;
> 
>      g_assert(type == S390_FEAT_TYPE_KM);
> @@ -954,8 +1045,18 @@ int cpacf_paes_xts(CPUS390XState *env, const int
> mmu_idx, uintptr_t ra,
> 
>      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
>      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) 
> {
> -        /* fetch one AES block into in */
> -        aes_read_block(env, mmu_idx, ra, *src_ptr_reg + done, in);
> +        /* probe source, destination, and tweak access */
> +        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
> +                          MMU_DATA_LOAD);
> +        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
> +                          MMU_DATA_STORE);
> +        aes_prepare_block(env, mmu_idx, ra, &tweaka,
> +                          param_addr + keysize + sizeof(wkvp),
> +                          MMU_DATA_STORE);
> +
> +        set_helper_retaddr(ra);
> +
> +        aes_read_block(env, ra, &srca, in);
>          if (mod) {
>              /* decrypt in => out */
>              AES_xts_decrypt(in, out, tweak, &exkey);
> @@ -965,22 +1066,21 @@ int cpacf_paes_xts(CPUS390XState *env, const
> int mmu_idx, uintptr_t ra,
>          }
>          /* prep tweak for next round */
>          AES_xts_prep_next_tweak(tweak);
> -        /* write out this processed block from out */
> -        aes_write_block(env, mmu_idx, ra, *dst_ptr_reg + done, out);
> +        /* scatter block to destination */
> +        aes_write_block(env, ra, &dsta, out);
> +        /* write back running tweak */
> +        aes_write_block(env, ra, &tweaka, tweak);
> +
> +        clear_helper_retaddr();
> +
> +        /* update registers at end of each iteration */
> +        *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> +                                 *src_ptr_reg + AES_BLOCK_SIZE);
> +        *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> +                                 *dst_ptr_reg + AES_BLOCK_SIZE);
> +        *src_len_reg -= AES_BLOCK_SIZE;
>          len -= AES_BLOCK_SIZE;
> -        done += AES_BLOCK_SIZE;
>      }
> 
> -    /* update tweak in param block */
> -    write_guest_wrap_u8(env, mmu_idx, ra,
> -                        param_addr + keysize + sizeof(wkvp),
> -                        tweak, AES_BLOCK_SIZE);
> -
> -    *src_ptr_reg = deposit64(*src_ptr_reg, 0, addr_reg_size,
> -                             *src_ptr_reg + done);
> -    *dst_ptr_reg = deposit64(*dst_ptr_reg, 0, addr_reg_size,
> -                             *dst_ptr_reg + done);
> -    *src_len_reg -= done;
> -
>      return !len ? 0 : 3;
>  }

Reviewed-by: Harald Freudenberger <freude@linux.ibm.com>

