Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F122F606A695
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DZ1qlijL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx9B-0005MH-EN; Wed, 16 Dec 2026 17:06:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx94-00057B-1C; Wed, 16 Dec 2026 17:06:46 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx91-0000KH-N9; Wed, 16 Dec 2026 17:06:45 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUN3f484240; Wed, 16 Dec 2026 22:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=PTtAtFqUXWkvoDzFe
 sELDyPtm+j+ooig1LLWpvXa6Hc=; b=DZ1qlijLlu2It3EGQlwEThWW6e589edGf
 A0SRBeDXjNzh6droxGO/7WW0Tt6XuBu35WX1DYYAY5Jk13MEIJsjIs2X6O1U5ACO
 nW4kjdKcaztfcOTShA+YEkCHfHXUckGPjIE3AzPdAHbn7sGOMlr5EyysWCvS8RQJ
 ZSNWMrEkm99s+wTgCd7huIeUoyNVFehIwmyZMfAYaoruMjtHAYb3r8221UGlN44z
 GLKVKoUjDSMgGS6aj1rwt/AtDN5ti5hqiZ3KoULjr9JJvbVXWRY1b3E/Exlt72Ji
 I9EOfvRqR9wX3AFGjmWibzONRcHfE0AksTNC7DDdSChYyBj2PJu6w==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg271-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8NuK278825; Wed, 16 Dec 2026 22:06:34 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptf9sf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM6WP558720700
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:06:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8B93A58064;
 Wed, 16 Dec 2026 22:06:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8AE8458060;
 Wed, 16 Dec 2026 22:06:22 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:06:21 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
Subject: [RFC PATCH 11/20] target/ppc: Change size of nip, lr,
 ctr and cfar to uint64_t
Date: Thu, 17 Dec 2026 03:30:57 +0530
Message-ID: <20261216220106.1475167-12-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230b6c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=7e7E32XFQ3NfJISgBREA:9
X-Proofpoint-ORIG-GUID: iCi3CdOFZI16yO84igVYSO2EQhmHV67o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX9MlvhJnanddc
 nEehi9IRZ0LNJOzvqBv505JZ30G5cl/hBOWHMm59uDMRvLcuaHNaK0YQ+enxN+1UgunXuP2kh00
 iPKYVdi5HkB+LFaz7Cc4WHxzmVItI1E=
X-Proofpoint-GUID: -fTZ64WbqpuNlp_GvLvj-Jrz5Obmpytt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX+Uif2qQXRsWc
 eZVrk93pr//eaRhSwexuXkn9e6Qi2yknZE6BcRcrgV1uXXCQLz54C8p7q2OjTNwDu6pRJgiiYdO
 Dz/7ldZOmt6hlyss8P7zf1H9BNgP1jlootpv5FZGe92DwHEt1f1pObhC0UtC7SoAHCWk/pE4885
 zLBw9gwEy4pSiSEvijX9HI+z27p6Os8Lp7gcIjGj/10psfjtCPvPCJfljXRVfDcbTq186O14vUn
 5cqwTPcHcJ0nhszzvZjKACFT4JBQ9yfNmEG/CzP4bgmQtY1a9hxLdt/9GR5jONY2OIpM1w5w0Ab
 T49FQDvdV3PmUMiqaMf3p0UwyQUca8Ggz49XiCkVmyJMsB7o0gfbaA14nFdY5cCLiEnjhegddJl
 phQWEFxN/s2KftMNGM2Z75O4EOWuCDCRxzGbmigReO7zde0z+ImBIxGGbVQ8SSF4zUF7AZGvZH6
 RrBPERv+y6mP/tWKdEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change nip, lr, ctr and cfar from target_ulong to uint64_t so that the
same code serves both qemu-system-ppc and qemu-system-ppc64 (single
binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Use the kvm_ppc_tl() helper to typecast the values to the env fields
accordingly for 32 and 64 bit of the ppc guests.

Convert the VMSTATE_UINTTL to VMSTATE_TL to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h         |  8 ++++----
 target/ppc/cpu_init.c    | 10 ++++++----
 target/ppc/excp_helper.c |  6 +++---
 target/ppc/int_helper.c  |  6 +++---
 target/ppc/kvm.c         |  6 +++---
 target/ppc/machine.c     |  2 +-
 target/ppc/mmu_common.c  |  2 +-
 target/ppc/mmu_helper.c  |  2 +-
 target/ppc/translate.c   |  8 ++++----
 9 files changed, 26 insertions(+), 24 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 16b0675c3a..87f8e9dba8 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1279,10 +1279,10 @@ struct CPUArchState {
     /* Most commonly used resources during translated code execution first */
     uint64_t gpr[32];  /* general purpose registers */
     uint64_t gprh[32]; /* storage for GPR MSB, used by the SPE extension */
-    target_ulong lr;
-    target_ulong ctr;
+    uint64_t lr;
+    uint64_t ctr;
     uint32_t crf[8];       /* condition register */
-    target_ulong cfar;
+    uint64_t cfar;
     target_ulong xer;      /* XER (with SO, OV, CA split out) */
     target_ulong so;
     target_ulong ov;
@@ -1300,7 +1300,7 @@ struct CPUArchState {
     uint64_t tgpr[4];  /* temporary general purpose registers, */
                            /* used to speed-up TLB assist handlers */
 
-    target_ulong nip;      /* next instruction pointer */
+    uint64_t nip;      /* next instruction pointer */
 
     /* when a memory exception occurs, the access type is stored here */
     int access_type;
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index be99322294..05caba35b0 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7603,11 +7603,13 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
 #define RFPL  4
 
     CPUPPCState *env = cpu_env(cs);
+    int w = target_long_bits() / 4;
     int i;
 
-    qemu_fprintf(f, "NIP " TARGET_FMT_lx "   LR " TARGET_FMT_lx " CTR "
-                 TARGET_FMT_lx " XER " TARGET_FMT_lx " CPU#%d\n",
-                 env->nip, env->lr, env->ctr, cpu_read_xer(env),
+    qemu_fprintf(f, "NIP %0*" PRIx64 "   LR %0*" PRIx64 " CTR "
+                 "%0*" PRIx64 " XER %0*" PRIx64 " CPU#%d\n",
+                 w, env->nip, w, env->lr, w, env->ctr,
+                 w, (uint64_t)cpu_read_xer(env),
                  cs->cpu_index);
     qemu_fprintf(f, "MSR " TARGET_FMT_lx " HID0 " TARGET_FMT_lx "  HF "
                  "%08x iidx %d didx %d\n",
@@ -7751,7 +7753,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
 
 #if defined(TARGET_PPC64)
     if (env->flags & POWERPC_FLAG_CFAR) {
-        qemu_fprintf(f, " CFAR " TARGET_FMT_lx"\n", env->cfar);
+        qemu_fprintf(f, " CFAR %0*" PRIx64 "\n", w, env->cfar);
     }
 #endif
 
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 76ac41e964..0be7c3aab7 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -114,7 +114,7 @@ static void dump_syscall(CPUPPCState *env)
     qemu_log_mask(CPU_LOG_INT, "syscall r0=%016" PRIx64
                   " r3=%016" PRIx64 " r4=%016" PRIx64 " r5=%016" PRIx64
                   " r6=%016" PRIx64 " r7=%016" PRIx64 " r8=%016" PRIx64
-                  " nip=" TARGET_FMT_lx "\n",
+                  " nip=%" PRIx64 "\n",
                   ppc_dump_gpr(env, 0), ppc_dump_gpr(env, 3),
                   ppc_dump_gpr(env, 4), ppc_dump_gpr(env, 5),
                   ppc_dump_gpr(env, 6), ppc_dump_gpr(env, 7),
@@ -127,7 +127,7 @@ static void dump_hcall(CPUPPCState *env)
                   " r4=%016" PRIx64 " r5=%016" PRIx64 " r6=%016" PRIx64
                   " r7=%016" PRIx64 " r8=%016" PRIx64 " r9=%016" PRIx64
                   " r10=%016" PRIx64 " r11=%016" PRIx64 " r12=%016" PRIx64
-                  " nip=" TARGET_FMT_lx "\n",
+                  " nip=%" PRIx64 "\n",
                   ppc_dump_gpr(env, 3), ppc_dump_gpr(env, 4),
                   ppc_dump_gpr(env, 5), ppc_dump_gpr(env, 6),
                   ppc_dump_gpr(env, 7), ppc_dump_gpr(env, 8),
@@ -1724,7 +1724,7 @@ void powerpc_excp(PowerPCCPU *cpu, int excp)
                   excp);
     }
 
-    qemu_log_mask(CPU_LOG_INT, "Raise exception at " TARGET_FMT_lx
+    qemu_log_mask(CPU_LOG_INT, "Raise exception at %" PRIx64
                   " => %s (%d) error=%02x\n", env->nip, powerpc_excp_name(excp),
                   excp, env->error_code);
     env->excp_stats[excp]++;
diff --git a/target/ppc/int_helper.c b/target/ppc/int_helper.c
index 7d01be9d5f..f86d41a2b2 100644
--- a/target/ppc/int_helper.c
+++ b/target/ppc/int_helper.c
@@ -1704,7 +1704,7 @@ void glue(glue(HELPER(VINS), SUFFIX), LX)(CPUPPCState *env, ppc_avr_t *t,      \
     if (idx < 0 || idx > maxidx) {                                             \
         idx =  idx < 0 ? sizeof(TYPE) - idx : idx;                             \
         qemu_log_mask(LOG_GUEST_ERROR,                                         \
-            "Invalid index for Vector Insert Element after 0x" TARGET_FMT_lx   \
+            "Invalid index for Vector Insert Element after 0x%" PRIx64         \
             ", RA = " TARGET_FMT_ld " > %d\n", env->nip, idx, maxidx);         \
     } else {                                                                   \
         TYPE src = val;                                                        \
@@ -1729,7 +1729,7 @@ void HELPER(NAME)(CPUPPCState *env, ppc_avr_t *t, ppc_avr_t *a, ppc_avr_t *b,  \
         memcpy(&t->u8[ARRAY_SIZE(t->u8) / 2 - SIZE], (void *)tmp + idx, SIZE); \
     } else {                                                                   \
         qemu_log_mask(LOG_GUEST_ERROR, "Invalid index for " #NAME " after 0x"  \
-                      TARGET_FMT_lx ", RC = " TARGET_FMT_ld " > %d\n",         \
+                      "%" PRIx64 ", RC = " TARGET_FMT_ld " > %d\n",            \
                       env->nip, idx < 0 ? SIZE - idx : idx, 32 - SIZE);        \
     }                                                                          \
 }
@@ -1746,7 +1746,7 @@ void HELPER(NAME)(CPUPPCState *env, ppc_avr_t *t, ppc_avr_t *a, ppc_avr_t *b,  \
                (void *)tmp + sizeof(tmp) - SIZE - idx, SIZE);                  \
     } else {                                                                   \
         qemu_log_mask(LOG_GUEST_ERROR, "Invalid index for " #NAME " after 0x"  \
-                      TARGET_FMT_lx ", RC = " TARGET_FMT_ld " > %d\n",         \
+                      "%" PRIx64 ", RC = " TARGET_FMT_ld " > %d\n",            \
                       env->nip, idx < 0 ? SIZE - idx : idx, 32 - SIZE);        \
     }                                                                          \
 }
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index b3c50cc89c..e4ee2e1056 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1324,11 +1324,11 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
 
     ppc_set_cr(env, regs.cr);
-    env->ctr = regs.ctr;
-    env->lr = regs.lr;
+    env->ctr = kvm_ppc_tl(regs.ctr);
+    env->lr = kvm_ppc_tl(regs.lr);
     cpu_write_xer(env, regs.xer);
     env->msr = regs.msr;
-    env->nip = regs.pc;
+    env->nip = kvm_ppc_tl(regs.pc);
 
     env->spr[SPR_SRR0] = regs.srr0;
     env->spr[SPR_SRR1] = regs.srr1;
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index d2b329d583..1fa6e9e1c4 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -786,7 +786,7 @@ const VMStateDescription vmstate_ppc_cpu = {
         VMSTATE_TL_ARRAY(env.gprh, PowerPCCPU, 32),
 #endif
         VMSTATE_UINT32_ARRAY(env.crf, PowerPCCPU, 8),
-        VMSTATE_UINTTL(env.nip, PowerPCCPU),
+        VMSTATE_TL(env.nip, PowerPCCPU),
 
         /* SPRs */
         VMSTATE_UINTTL_ARRAY(env.spr, PowerPCCPU, 1024),
diff --git a/target/ppc/mmu_common.c b/target/ppc/mmu_common.c
index fd232dd2e7..3b280837a8 100644
--- a/target/ppc/mmu_common.c
+++ b/target/ppc/mmu_common.c
@@ -299,7 +299,7 @@ static int mmu6xx_get_physical_address(CPUPPCState *env, hwaddr *raddr,
     vsid = sr & SR32_VSID;
     qemu_log_mask(CPU_LOG_MMU,
                   "Check segment v=" TARGET_FMT_lx " %d " TARGET_FMT_lx
-                  " nip=" TARGET_FMT_lx " lr=" TARGET_FMT_lx
+                  " nip=%" PRIx64 " lr=%" PRIx64
                   " ir=%d dr=%d pr=%d %d t=%d\n",
                   eaddr, (int)(eaddr >> 28), sr, env->nip, env->lr,
                   (int)FIELD_EX64(env->msr, MSR, IR),
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 5a3e3a7bea..413ed86237 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -175,7 +175,7 @@ static inline void dump_store_bat(CPUPPCState *env, char ID, int ul, int nr,
                                   target_ulong value)
 {
     qemu_log_mask(CPU_LOG_MMU, "Set %cBAT%d%c to " TARGET_FMT_lx " ("
-                  TARGET_FMT_lx ")\n", ID, nr, ul == 0 ? 'u' : 'l',
+                  "%" PRIx64 ")\n", ID, nr, ul == 0 ? 'u' : 'l',
                   value, env->nip);
 }
 
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 00af07cf74..4120d99481 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -125,20 +125,20 @@ void ppc_translate_init(void)
     }
 
     cpu_nip = tcg_global_mem_new(tcg_env,
-                                 offsetof(CPUPPCState, nip), "nip");
+                                 PPC_TL_OFFSET(nip), "nip");
 
     cpu_msr = tcg_global_mem_new(tcg_env,
                                  offsetof(CPUPPCState, msr), "msr");
 
     cpu_ctr = tcg_global_mem_new(tcg_env,
-                                 offsetof(CPUPPCState, ctr), "ctr");
+                                 PPC_TL_OFFSET(ctr), "ctr");
 
     cpu_lr = tcg_global_mem_new(tcg_env,
-                                offsetof(CPUPPCState, lr), "lr");
+                                PPC_TL_OFFSET(lr), "lr");
 
 #if defined(TARGET_PPC64)
     cpu_cfar = tcg_global_mem_new(tcg_env,
-                                  offsetof(CPUPPCState, cfar), "cfar");
+                                  PPC_TL_OFFSET(cfar), "cfar");
 #endif
 
     cpu_xer = tcg_global_mem_new(tcg_env,
-- 
2.55.0


