Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62C2606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dfQ8FWxE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfcmx-0000C1-SB; Mon, 21 Dec 2026 07:46:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xfcmt-0000BN-Fp; Mon, 21 Dec 2026 07:46:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xfcme-0006eS-Nd; Mon, 21 Dec 2026 07:46:47 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUHsm1444435; Mon, 21 Dec 2026 12:46:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=liy7Km
 x9GYQpK5cVX/jxbpAY895Yi+RBZhDGzrLaBGA=; b=dfQ8FWxE2flARyxFFT2Oif
 URRsTlYP0btK8D2IKdDDfOLSlXyjIW3sWHw3f/FDD30O2gUbEuSXIpmtBmBDWU6y
 tEOtVbG/hrdg3P07HYORNBHz92aMVZ9V/dIQzhL9wuLK90OJ4der0RZYuZzHTYQd
 72Ipykbi9AZWdDOVYYVZUgengwSk/atFy+Jc+1PFrYdVXUNIlijSJXkBJv0g413g
 Q8NCUObG5N4/ScC1mJVU0TEoYv0ibV9kPedFQxuiXmwtoxj02UysVWcp/XASdKIv
 nnlGlSv+7JAkw3H16+u0L5ATH5olgkr4WztDba9JCYtYZg0oCq6BZ9tsGmKsq+Rw
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk8fgh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 12:46:14 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBYGn6264843; Mon, 21 Dec 2026 12:46:14 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgvma3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 12:46:14 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLCjI8b31654502
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 12:45:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B7CDC5805A;
 Mon, 21 Dec 2026 12:46:12 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B754B58054;
 Mon, 21 Dec 2026 12:46:10 +0000 (GMT)
Received: from [0.0.0.0] (unknown [9.111.77.53])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 12:46:10 +0000 (GMT)
Message-ID: <16251417-85f0-434b-b946-b3d90721a089@linux.ibm.com>
Date: Mon, 21 Dec 2026 13:46:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] target/s390x/tcg: update regs and IV/tweak per
 block in CPACF AES/PAES
To: freude@linux.ibm.com
Cc: Andrew Holden <andy0x48@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-3-andy0x48@linux.ibm.com>
 <48bd5103-512b-4324-9188-ee0b20180909@linux.ibm.com>
 <31285f1fde372442e75b6699ee524f54@linux.ibm.com>
Content-Language: en-US
From: Ilya Leoshkevich <iii@linux.ibm.com>
In-Reply-To: <31285f1fde372442e75b6699ee524f54@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 25pQvDLzGsMpQar8_RceeoYkAYGDWx-W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/GOAJt0/1j3y
 Bdzk9Yda3S0sTjMBozIT9sBLvnpsOM95nuWeGgfbgsitTuTDHBQ/jB29AxKqAKD3FnHADVKK1pq
 AlhDo8W77m/ASXmP8MKo+kc5dtKZ3XM=
X-Proofpoint-ORIG-GUID: 25pQvDLzGsMpQar8_RceeoYkAYGDWx-W
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b291f96 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=8zcES9XjwJP4oOT3F_QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+zXHMSh17t9e
 Nk5pKXwFTkpBOz6K1VJ+Ll/Z8ysS4GlaNDc6mqFa1B11pnmCrysMQaNrcUqpoxZkkalKLOx78Ag
 va63QgDSVojY19TdmwnmR+4MTpC8zeoipTBgdt0q1XM55STyA+lswPRiC2yaLimjoYotpjXCY4A
 5OwX81c7nIidhMwcgfxLms5FJIRGXxStBSB6b/kd7kay37zEl6PXfyhsQerUyuZvUoNYC15NgIr
 xkfyZ0b+u6u9bnGcXWq3VqSDX4wW1h+3JLiqBLC3C5T6kiE2S4wV7+8EcZ2Ds5QT/88a0R75tY5
 G5DaePUoEXOn+0z7LVDwZdbfspqkttu6hSex0I01zJxthyp1CAebyihmiVEQkfDqerahSrPWm4H
 0yuow4L2+0SvCbRzt/kh55LXuVwTuaemQ3eD9yttJCoOrBnoQ0/+3iXS1JeGnWseN1ItlE/aRzK
 eQOF3KHw1rLznot4+0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 10:00, Harald Freudenberger wrote:

[...]

>> I played a bit with GDB on the real hardware and I suspect that what we
>> have here is a bit imprecise.
>>
>> When the first input page is accessible and the second one is not, QEMU
>> with this patch processes the first one, updates the registers, and
>> raises an exception without updating CC.
>>
>> The hardware, as seen in GDB, processes the first page and ends the
>> instruction with CC=3. Then the instruction is invoked again by the
>> loop, but this time the very first block is not accessible - and only
>> then an exception is raised.
>>
>> I tried to find the formalism behind this (because it can be that PoP
>> allows both behaviors) and found the following:
>>
>> 1. Execution of interruptible instructions consists of one or more
>>    units of operation (page 5-24).
>>
>> 2. KM is subject to "Condition-Code Alternative to Interruptibility"
>>    rules (z17 PoP page 5-26) though, in particular:
>>
>>      [...] each execution is considered the
>>      execution of one unit of operation.
>>
>>    Thus I think for QEMU it would be fair to define the KM's unit of
>>    operation as "until MAX_BLOCKS_PER_RUN blocks or an inaccessible
>>    page"; I guess that's what we have already anyway.
>>
>> 3. DAT / protection exceptions, respectively, cause nullification (page
>>    6-33) or suppression (page 6-35) of the respective unit of operation.
>>
>> 4. Partial completion is a separate type of instruction / unit of
>>    operation ending (page 5-22) and thus is not compatible with
>>    nullification and suppression.
>>
>> This means we can't both process blocks (that would be partial or full
>> completion) and raise an exception (that would be nullification or
>> suppression) at the same time - we need to split these two actions
>> between two executions of the instruction.
>>
>> [...]
> 
> Ilya, we know that the behavior between Qemu and real hardware
> with respect of the page crossing is not the same.
> This is as of now a known limitation and this patch series
> is not to fix this.
> Long term I think we should adapt the behavior more to what the
> actual hardware is doing - for now it is enought to have the
> register and memory update done consistently - the claim is not
> to be perfect here.

These things may lead to very long debugging sessions later on; of
course, we can't catch them all during review and some may not be
trivial to fix, but fortunately this is not one of these cases.

The following small fixups resolved the issue for me. The idea is to
export the non-faulting probe variant, use the faulting variant only for
the first block, and stop the loop early on fault:


     fixup! target/s390x: export access_prepare, access_memmove, and add 
memcpy helpers

diff --git a/target/s390x/s390x-internal.h b/target/s390x/s390x-internal.h
index 81a9c993f2..786e7ecbd2 100644
--- a/target/s390x/s390x-internal.h
+++ b/target/s390x/s390x-internal.h
@@ -390,6 +390,10 @@ typedef struct S390Access {
      int mmu_idx;
  } S390Access;

+int access_prepare_nf(S390Access *access, CPUS390XState *env,
+                      bool nonfault, vaddr vaddr1, int size,
+                      MMUAccessType access_type,
+                      int mmu_idx, uintptr_t ra);
  void access_prepare(S390Access *ret, CPUS390XState *env, vaddr vaddr,
                      int size, MMUAccessType access_type, int mmu_idx,
                      uintptr_t ra);
diff --git a/target/s390x/tcg/mem_helper.c b/target/s390x/tcg/mem_helper.c
index c8b0dd9e51..97a21a9d65 100644
--- a/target/s390x/tcg/mem_helper.c
+++ b/target/s390x/tcg/mem_helper.c
@@ -165,10 +165,10 @@ static inline int s390_probe_access(CPUArchState 
*env, vaddr addr,
      return 0;
  }

-static int access_prepare_nf(S390Access *access, CPUS390XState *env,
-                             bool nonfault, vaddr vaddr1, int size,
-                             MMUAccessType access_type,
-                             int mmu_idx, uintptr_t ra)
+int access_prepare_nf(S390Access *access, CPUS390XState *env,
+                      bool nonfault, vaddr vaddr1, int size,
+                      MMUAccessType access_type,
+                      int mmu_idx, uintptr_t ra)
  {
      int size1, size2, exc;


     fixup! target/s390x/tcg: update regs and IV/tweak per block in 
CPACF AES/PAES

diff --git a/target/s390x/tcg/cpacf_aes.c b/target/s390x/tcg/cpacf_aes.c
index 4d2fffaa93..6501744b7d 100644
--- a/target/s390x/tcg/cpacf_aes.c
+++ b/target/s390x/tcg/cpacf_aes.c
@@ -23,13 +23,15 @@
   * probe one AES block at guest address, which is wrapped according to 
current
   * addressing mode, since access_prepare() only wraps second page.
   */
-static inline void aes_prepare_block(CPUS390XState *env, const int mmu_idx,
+static inline bool aes_prepare_block(CPUS390XState *env, const int mmu_idx,
                                       const uintptr_t ra, S390Access *acc,
-                                     uint64_t addr, MMUAccessType type)
+                                     uint64_t addr, MMUAccessType type,
+                                     bool first)
  {
-    uint64_t waddr;
-    waddr = wrap_address(env, addr);
-    access_prepare(acc, env, waddr, AES_BLOCK_SIZE, type, mmu_idx, ra);
+    uint64_t waddr = wrap_address(env, addr);
+
+    return !access_prepare_nf(acc, env, !first, waddr, AES_BLOCK_SIZE, 
type,
+                              mmu_idx, ra);
  }

  /*
@@ -130,10 +132,12 @@ int cpacf_aes_ecb(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source and destination access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -227,12 +231,14 @@ int cpacf_aes_cbc(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, destination, and iv access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
-        aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -324,12 +330,14 @@ int cpacf_aes_ctr(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, counter, and destination access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -473,12 +481,14 @@ int cpacf_aes_xts(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, destination, and tweak access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
-        aes_prepare_block(env, mmu_idx, ra, &tweaka, param_addr + keysize,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &tweaka, param_addr + 
keysize,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -660,10 +670,12 @@ int cpacf_paes_ecb(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source and destination access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -768,12 +780,14 @@ int cpacf_paes_cbc(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, destination, and iv access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
-        aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &iva, param_addr,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -875,12 +889,14 @@ int cpacf_paes_ctr(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, counter, and destination access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &ctra, *ctr_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

@@ -1046,13 +1062,15 @@ int cpacf_paes_xts(CPUS390XState *env, const int 
mmu_idx, uintptr_t ra,
      /* process up to MAX_BLOCKS_PER_RUN aes blocks */
      for (i = 0; i < MAX_BLOCKS_PER_RUN && len >= AES_BLOCK_SIZE; i++) {
          /* probe source, destination, and tweak access */
-        aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
-                          MMU_DATA_LOAD);
-        aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
-                          MMU_DATA_STORE);
-        aes_prepare_block(env, mmu_idx, ra, &tweaka,
-                          param_addr + keysize + sizeof(wkvp),
-                          MMU_DATA_STORE);
+        if (!aes_prepare_block(env, mmu_idx, ra, &srca, *src_ptr_reg,
+                               MMU_DATA_LOAD, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &dsta, *dst_ptr_reg,
+                               MMU_DATA_STORE, !i) ||
+            !aes_prepare_block(env, mmu_idx, ra, &tweaka,
+                               param_addr + keysize + sizeof(wkvp),
+                               MMU_DATA_STORE, !i)) {
+            break;
+        }

          set_helper_retaddr(ra);

