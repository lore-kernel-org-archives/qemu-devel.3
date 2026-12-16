Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC648606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TVo3Oe7h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAb-0007o2-3V; Wed, 16 Dec 2026 17:08:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAC-0006vt-E7; Wed, 16 Dec 2026 17:07:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxA6-0001Eu-PT; Wed, 16 Dec 2026 17:07:54 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKV0ZQ485046; Wed, 16 Dec 2026 22:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=LgZbH8RgPAY6921hs
 XbueuuiW+jfevlxEZ0J+Fr35JM=; b=TVo3Oe7hw+eHGzYnZukKl+dOdlAF7NoRG
 Q0+Zn1NW8wE7kWzOzI5k/bVHH+nlpPG+BZ3vTha1k9kgeAi0zOKmZNvNt3CaOEUt
 Zp6toe5TvK0H4qBgCuAcJOz0ujm3deBOtQ31dtAxUEKmfBsDFfGYnzqnJa5uvryd
 HNT6Z+qcGQmcenpLVe52nN4pmuJ6fuO/EMCkNm2tndzufNpErR1dPhm7bot7q8zI
 AxwOLdkAeYK10Mij4MxTbhSqJTyrz88JYbwbv1oRUoqSQPFRKDK2IPl0F2WmYU7Y
 aa7Z4soOjo+thGjONb/4vrsGpAYC9rSwzgdfklbNWGAO9HDrlY0gg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg29h-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8QwD1504620; Wed, 16 Dec 2026 22:07:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h89pr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM7avD9830958
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:07:36 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6EF8458060;
 Wed, 16 Dec 2026 22:07:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C8B2E5803F;
 Wed, 16 Dec 2026 22:07:23 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:07:23 +0000 (GMT)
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
Subject: [RFC PATCH 16/20] target/ppc: Change size of segment registers,
 BATs and TLB entries
Date: Thu, 17 Dec 2026 03:31:02 +0530
Message-ID: <20261216220106.1475167-17-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230bab cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=o3csJRISlv4unrr7NyAA:9
X-Proofpoint-ORIG-GUID: d447Mid_HrI_bCqqoF-8j7cHovrGi4Jm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX2/5vC5a8YSSJ
 jPN3dgrLgXlugj3TRPbu4sagR/bVHfHioCZVPLKBm1SeTuABO/tvA2zPijUfEpQvGC/C+7omYAo
 EqXT2mgCcMxJmrkbTS1NHVQVGV1M3AE=
X-Proofpoint-GUID: kWKrYwD8pVOqg-7IDiMZ39XUhGpF2pJn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX2jlhwNgCRcLW
 FAfuBAQr8J9/jfNAp+6qrCMNPMWy0QkLrfNHU+BT+pw8zaMAPTSspsQecM2TLn5pS7tdonQUf+L
 n47wqHZus00fw2uj3hOUMw//L+wYCpYN2C2o2PDzrIY1wMyBGxEbO7URB9j4g3iTgvW7qztVV+F
 kzJIs6BF54DnGjh6rCOTgBp+H7GYFO1mLi/IjjZkbQ/4CRt17zX/UONlDpMXt5WzvjxeNhGYKMf
 HYAT4PUf4V4of5/fwTPGfNMqW+mTPl3z8H0v9Gh1WS9qkr8Dbb1tnJV3j58OeWDTOFig6s2Kt0t
 bJGzlPSt0+5hCm11crZPwvSkV9Kvvkv6tLFM6OBe88VDrh9kmCEKY5WhTG4GKJUTwPXhLctfA9x
 qdH8Ls01Ek4s3BYvQoyqBesIAU+F06x5xHW8aX6Q8rqo/nUku9D9SHkI9BRj/av7nWtWDFVuDhc
 Nq57/80aOQm8VGRRhmg==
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

Change sr, DBAT, IBAT, ppc6xx_tlb_t and ppcemb_tlb_t fields together
with the pointers from target_ulong to uint64_t so that the same code
serves both qemu-system-ppc and qemu-system-ppc64 (single binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Convert the VMSTATE_UINTTL* to VMSTATE_TL* to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h        | 18 +++++++++---------
 target/ppc/internal.h   |  2 +-
 target/ppc/machine.c    | 14 +++++++-------
 target/ppc/mmu-booke.c  |  2 +-
 target/ppc/mmu-hash32.c |  8 ++++----
 target/ppc/mmu_common.c | 24 ++++++++++++------------
 target/ppc/mmu_helper.c | 16 ++++++++--------
 target/ppc/translate.c  | 12 ++++--------
 8 files changed, 46 insertions(+), 50 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 26ca825405..f06347a911 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -358,17 +358,17 @@ typedef ppc_vsr_t ppc_acc_t;
 /* Software TLB cache */
 typedef struct ppc6xx_tlb_t ppc6xx_tlb_t;
 struct ppc6xx_tlb_t {
-    target_ulong pte0;
-    target_ulong pte1;
-    target_ulong EPN;
+    uint64_t pte0;
+    uint64_t pte1;
+    uint64_t EPN;
 };
 
 typedef struct ppcemb_tlb_t ppcemb_tlb_t;
 struct ppcemb_tlb_t {
     uint64_t RPN;
-    target_ulong EPN;
-    target_ulong PID;
-    target_ulong size;
+    uint64_t EPN;
+    uint64_t PID;
+    uint64_t size;
     uint32_t prot;
     uint32_t attr; /* Storage attributes */
 };
@@ -1315,10 +1315,10 @@ struct CPUArchState {
     ppc_slb_t slb[MAX_SLB_ENTRIES]; /* PowerPC 64 SLB area */
     struct CPUBreakpoint *ciabr_breakpoint;
     struct CPUWatchpoint *dawr_watchpoint[2];
-    target_ulong sr[32];   /* segment registers */
+    uint64_t sr[32];   /* segment registers */
     uint32_t nb_BATs;      /* number of BATs */
-    target_ulong DBAT[2][8];
-    target_ulong IBAT[2][8];
+    uint64_t DBAT[2][8];
+    uint64_t IBAT[2][8];
     /* PowerPC TLB registers (for 4xx, e500 and 60x software driven TLBs) */
     int32_t nb_tlb;  /* Total number of TLB */
     int tlb_per_way; /* Speed-up helper: used to avoid divisions at run time */
diff --git a/target/ppc/internal.h b/target/ppc/internal.h
index 8ba12eb63d..0035146a87 100644
--- a/target/ppc/internal.h
+++ b/target/ppc/internal.h
@@ -282,7 +282,7 @@ static inline int pte_is_valid(target_ulong pte0)
     return pte0 & 0x80000000 ? 1 : 0;
 }
 
-static inline void pte_invalidate(target_ulong *pte0)
+static inline void pte_invalidate(uint64_t *pte0)
 {
     *pte0 &= ~0x80000000;
 }
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 28e4b019eb..715f1a7287 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -499,7 +499,7 @@ static const VMStateDescription vmstate_sr = {
     .minimum_version_id = 1,
     .needed = sr_needed,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINTTL_ARRAY(env.sr, PowerPCCPU, 32),
+        VMSTATE_TL_ARRAY(env.sr, PowerPCCPU, 32),
         VMSTATE_END_OF_LIST()
     },
 };
@@ -584,9 +584,9 @@ static const VMStateDescription vmstate_tlb6xx_entry = {
     .version_id = 1,
     .minimum_version_id = 1,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINTTL(pte0, ppc6xx_tlb_t),
-        VMSTATE_UINTTL(pte1, ppc6xx_tlb_t),
-        VMSTATE_UINTTL(EPN, ppc6xx_tlb_t),
+        VMSTATE_TL(pte0, ppc6xx_tlb_t),
+        VMSTATE_TL(pte1, ppc6xx_tlb_t),
+        VMSTATE_TL(EPN, ppc6xx_tlb_t),
         VMSTATE_END_OF_LIST()
     },
 };
@@ -621,9 +621,9 @@ static const VMStateDescription vmstate_tlbemb_entry = {
     .minimum_version_id = 1,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT64(RPN, ppcemb_tlb_t),
-        VMSTATE_UINTTL(EPN, ppcemb_tlb_t),
-        VMSTATE_UINTTL(PID, ppcemb_tlb_t),
-        VMSTATE_UINTTL(size, ppcemb_tlb_t),
+        VMSTATE_TL(EPN, ppcemb_tlb_t),
+        VMSTATE_TL(PID, ppcemb_tlb_t),
+        VMSTATE_TL(size, ppcemb_tlb_t),
         VMSTATE_UINT32(prot, ppcemb_tlb_t),
         VMSTATE_UINT32(attr, ppcemb_tlb_t),
         VMSTATE_END_OF_LIST()
diff --git a/target/ppc/mmu-booke.c b/target/ppc/mmu-booke.c
index 9cc66c613b..0f1fb902e7 100644
--- a/target/ppc/mmu-booke.c
+++ b/target/ppc/mmu-booke.c
@@ -38,7 +38,7 @@ static bool ppcemb_tlb_check(CPUPPCState *env, ppcemb_tlb_t *tlb,
     }
     mask = ~(tlb->size - 1);
     qemu_log_mask(CPU_LOG_MMU, "%s: TLB %d address " TARGET_FMT_lx
-                  " PID %u <=> " TARGET_FMT_lx " " TARGET_FMT_lx " %u %x\n",
+                  " PID %u <=> %" PRIx64 " " TARGET_FMT_lx " %u %x\n",
                   __func__, i, address, pid, tlb->EPN,
                   mask, (uint32_t)tlb->PID, tlb->prot);
     /* Check PID */
diff --git a/target/ppc/mmu-hash32.c b/target/ppc/mmu-hash32.c
index cbed4fe50b..fc8d5e2087 100644
--- a/target/ppc/mmu-hash32.c
+++ b/target/ppc/mmu-hash32.c
@@ -53,7 +53,7 @@ static hwaddr ppc_hash32_bat_lookup(PowerPCCPU *cpu, target_ulong ea,
                                     int mmu_idx)
 {
     CPUPPCState *env = &cpu->env;
-    target_ulong *BATlt, *BATut;
+    uint64_t *BATlt, *BATut;
     bool ifetch = access_type == MMU_INST_FETCH;
     int i;
 
@@ -88,7 +88,7 @@ static hwaddr ppc_hash32_bat_lookup(PowerPCCPU *cpu, target_ulong ea,
     /* No hit */
 #if defined(DEBUG_BATS)
     if (qemu_log_enabled()) {
-        target_ulong *BATu, *BATl;
+        uint64_t *BATu, *BATl;
         target_ulong BEPIl, BEPIu, bl;
 
         LOG_BATS("no BAT match for " TARGET_FMT_lx ":\n", ea);
@@ -98,8 +98,8 @@ static hwaddr ppc_hash32_bat_lookup(PowerPCCPU *cpu, target_ulong ea,
             BEPIu = *BATu & BATU32_BEPIU;
             BEPIl = *BATu & BATU32_BEPIL;
             bl = (*BATu & 0x00001FFC) << 15;
-            LOG_BATS("%s: %cBAT%d v " TARGET_FMT_lx " BATu " TARGET_FMT_lx
-                     " BATl " TARGET_FMT_lx "\n\t" TARGET_FMT_lx " "
+            LOG_BATS("%s: %cBAT%d v " TARGET_FMT_lx " BATu %" PRIx64
+                     " BATl %" PRIx64 "\n\t" TARGET_FMT_lx " "
                      TARGET_FMT_lx " " TARGET_FMT_lx "\n",
                      __func__, ifetch ? 'I' : 'D', i, ea,
                      *BATu, *BATl, BEPIu, BEPIl, bl);
diff --git a/target/ppc/mmu_common.c b/target/ppc/mmu_common.c
index 3b280837a8..3b8e845002 100644
--- a/target/ppc/mmu_common.c
+++ b/target/ppc/mmu_common.c
@@ -105,7 +105,7 @@ static int ppc6xx_tlb_check(CPUPPCState *env, hwaddr *raddr, int *prot,
                             target_ulong ptem, bool key, bool nx)
 {
     ppc6xx_tlb_t *tlb;
-    target_ulong *pte1p;
+    uint64_t *pte1p;
     int nr, best, way, ret;
     bool is_code = (access_type == MMU_INST_FETCH);
 
@@ -118,15 +118,15 @@ static int ppc6xx_tlb_check(CPUPPCState *env, hwaddr *raddr, int *prot,
         tlb = &env->tlb.tlb6[nr];
         /* This test "emulates" the PTE index match for hardware TLBs */
         if ((eaddr & TARGET_PAGE_MASK) != tlb->EPN) {
-            qemu_log_mask(CPU_LOG_MMU, "TLB %d/%d %s [" TARGET_FMT_lx
-                          " " TARGET_FMT_lx "] <> " TARGET_FMT_lx "\n",
+            qemu_log_mask(CPU_LOG_MMU, "TLB %d/%d %s [%" PRIx64
+                          " %" PRIx64 "] <> " TARGET_FMT_lx "\n",
                           nr, env->nb_tlb,
                           pte_is_valid(tlb->pte0) ? "valid" : "inval",
                           tlb->EPN, tlb->EPN + TARGET_PAGE_SIZE, eaddr);
             continue;
         }
-        qemu_log_mask(CPU_LOG_MMU, "TLB %d/%d %s " TARGET_FMT_lx " <> "
-                      TARGET_FMT_lx " " TARGET_FMT_lx " %c %c\n",
+        qemu_log_mask(CPU_LOG_MMU, "TLB %d/%d %s %" PRIx64 " <> "
+                      TARGET_FMT_lx " %" PRIx64 " %c %c\n",
                       nr, env->nb_tlb,
                       pte_is_valid(tlb->pte0) ? "valid" : "inval",
                       tlb->EPN, eaddr, tlb->pte1,
@@ -206,7 +206,7 @@ static int get_bat_6xx_tlb(CPUPPCState *env, hwaddr *raddr, int *prot,
                            target_ulong eaddr, MMUAccessType access_type,
                            bool pr)
 {
-    target_ulong *BATlt, *BATut, *BATu, *BATl;
+    uint64_t *BATlt, *BATut, *BATu, *BATl;
     target_ulong BEPIl, BEPIu, bl;
     int i, ret = -1;
     bool ifetch = access_type == MMU_INST_FETCH;
@@ -226,7 +226,7 @@ static int get_bat_6xx_tlb(CPUPPCState *env, hwaddr *raddr, int *prot,
         BEPIu = *BATu & BATU32_BEPIU;
         BEPIl = *BATu & BATU32_BEPIL;
         qemu_log_mask(CPU_LOG_MMU, "%s: %cBAT%d v " TARGET_FMT_lx " BATu "
-                      TARGET_FMT_lx " BATl " TARGET_FMT_lx "\n", __func__,
+                      "%" PRIx64 " BATl %" PRIx64 "\n", __func__,
                       ifetch ? 'I' : 'D', i, eaddr, *BATu, *BATl);
         bl = (*BATu & BATU32_BL) << 15;
         if ((!pr && (*BATu & BATU32_VS)) || (pr && (*BATu & BATU32_VP))) {
@@ -262,7 +262,7 @@ static int get_bat_6xx_tlb(CPUPPCState *env, hwaddr *raddr, int *prot,
                 BEPIl = *BATu & BATU32_BEPIL;
                 bl = (*BATu & BATU32_BL) << 15;
                 qemu_log_mask(CPU_LOG_MMU, "%s: %cBAT%d v " TARGET_FMT_lx
-                              " BATu " TARGET_FMT_lx " BATl " TARGET_FMT_lx
+                              " BATu %" PRIx64 " BATl %" PRIx64
                               "\n\t" TARGET_FMT_lx " " TARGET_FMT_lx " "
                               TARGET_FMT_lx "\n", __func__, ifetch ? 'I' : 'D',
                               i, eaddr, *BATu, *BATl, BEPIu, BEPIl, bl);
@@ -479,7 +479,7 @@ static void mmubooke206_dump_mmu(CPUPPCState *env)
 
 static void mmu6xx_dump_BATs(CPUPPCState *env, int type)
 {
-    target_ulong *BATlt, *BATut, *BATu, *BATl;
+    uint64_t *BATlt, *BATut, *BATu, *BATl;
     target_ulong BEPIl, BEPIu, bl;
     int i;
 
@@ -500,8 +500,8 @@ static void mmu6xx_dump_BATs(CPUPPCState *env, int type)
         BEPIu = *BATu & BATU32_BEPIU;
         BEPIl = *BATu & BATU32_BEPIL;
         bl = (*BATu & BATU32_BL) << 15;
-        qemu_printf("%s BAT%d BATu " TARGET_FMT_lx
-                    " BATl " TARGET_FMT_lx "\n\t" TARGET_FMT_lx " "
+        qemu_printf("%s BAT%d BATu %" PRIx64
+                    " BATl %" PRIx64 "\n\t" TARGET_FMT_lx " "
                     TARGET_FMT_lx " " TARGET_FMT_lx "\n",
                     type == ACCESS_CODE ? "code" : "data", i,
                     *BATu, *BATl, BEPIu, BEPIl, bl);
@@ -548,7 +548,7 @@ static void mmu6xx_dump_mmu(CPUPPCState *env)
 
                 tlb = &env->tlb.tlb6[entry];
                 qemu_printf("%s TLB %02d/%02d way:%d %s ["
-                            TARGET_FMT_lx " " TARGET_FMT_lx "]\n",
+                            "%" PRIx64 " %" PRIx64 "]\n",
                             type ? "code" : "data", entry % env->nb_tlb,
                             env->nb_tlb, way,
                             pte_is_valid(tlb->pte0) ? "valid" : "inval",
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 413ed86237..5639c6d41e 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -342,7 +342,7 @@ target_ulong HELPER(load_sr)(CPUPPCState *env, target_ulong sr_num)
 void HELPER(store_sr)(CPUPPCState *env, target_ulong srnum, target_ulong value)
 {
     qemu_log_mask(CPU_LOG_MMU,
-            "%s: reg=%d " TARGET_FMT_lx " " TARGET_FMT_lx "\n", __func__,
+            "%s: reg=%d " TARGET_FMT_lx " %" PRIx64 "\n", __func__,
             (int)srnum, value, env->sr[srnum]);
 #if defined(TARGET_PPC64)
     if (mmu_is_64bit(env->mmu_model)) {
@@ -752,7 +752,7 @@ void HELPER(4xx_tlbwe_hi)(CPUPPCState *env, target_ulong entry,
     /* Invalidate previous TLB (if it's valid) */
     if ((tlb->prot & PAGE_VALID) && tlb->PID == env->spr[SPR_40x_PID]) {
         qemu_log_mask(CPU_LOG_MMU, "%s: invalidate old TLB %d start "
-                      TARGET_FMT_lx " end " TARGET_FMT_lx "\n", __func__,
+                      "%" PRIx64 " end %" PRIx64 "\n", __func__,
                       (int)entry, tlb->EPN, tlb->EPN + tlb->size);
         ppcemb_tlb_flush(cs, tlb);
     }
@@ -763,7 +763,7 @@ void HELPER(4xx_tlbwe_hi)(CPUPPCState *env, target_ulong entry,
      * If this ever occurs, we should implement TARGET_PAGE_BITS_VARY
      */
     if ((val & PPC4XX_TLBHI_V) && tlb->size < TARGET_PAGE_SIZE) {
-        cpu_abort(cs, "TLB size " TARGET_FMT_lu " < %u "
+        cpu_abort(cs, "TLB size %" PRIu64 " < %u "
                   "are not supported (%d)\n"
                   "Please implement TARGET_PAGE_BITS_VARY\n",
                   tlb->size, TARGET_PAGE_SIZE, (int)((val >> 7) & 0x7));
@@ -781,7 +781,7 @@ void HELPER(4xx_tlbwe_hi)(CPUPPCState *env, target_ulong entry,
     }
     tlb->PID = env->spr[SPR_40x_PID]; /* PID */
     qemu_log_mask(CPU_LOG_MMU, "%s: set up TLB %d RPN " HWADDR_FMT_plx
-                  " EPN " TARGET_FMT_lx " size " TARGET_FMT_lx
+                  " EPN %" PRIx64 " size %" PRIx64
                   " prot %c%c%c%c PID %d\n", __func__,
                   (int)entry, tlb->RPN, tlb->EPN, tlb->size,
                   tlb->prot & PAGE_READ ? 'r' : '-',
@@ -803,7 +803,7 @@ void HELPER(4xx_tlbwe_lo)(CPUPPCState *env, target_ulong entry,
     /* Invalidate previous TLB (if it's valid) */
     if ((tlb->prot & PAGE_VALID) && tlb->PID == env->spr[SPR_40x_PID]) {
         qemu_log_mask(CPU_LOG_MMU, "%s: invalidate old TLB %d start "
-                      TARGET_FMT_lx " end " TARGET_FMT_lx "\n", __func__,
+                      "%" PRIx64 " end %" PRIx64 "\n", __func__,
                       (int)entry, tlb->EPN, tlb->EPN + tlb->size);
         ppcemb_tlb_flush(cs, tlb);
     }
@@ -817,8 +817,8 @@ void HELPER(4xx_tlbwe_lo)(CPUPPCState *env, target_ulong entry,
         tlb->prot |= PAGE_WRITE;
     }
     qemu_log_mask(CPU_LOG_MMU, "%s: set up TLB %d RPN " HWADDR_FMT_plx
-                  " EPN " TARGET_FMT_lx
-                  " size " TARGET_FMT_lx " prot %c%c%c%c PID %d\n", __func__,
+                  " EPN %" PRIx64
+                  " size %" PRIx64 " prot %c%c%c%c PID %d\n", __func__,
                   (int)entry, tlb->RPN, tlb->EPN, tlb->size,
                   tlb->prot & PAGE_READ ? 'r' : '-',
                   tlb->prot & PAGE_WRITE ? 'w' : '-',
@@ -864,7 +864,7 @@ void HELPER(440_tlbwe)(CPUPPCState *env, uint32_t word, target_ulong entry,
     /* Invalidate previous TLB (if it's valid) */
     if ((tlb->prot & PAGE_VALID) && mmubooke_pid_match(env, tlb)) {
         qemu_log_mask(CPU_LOG_MMU, "%s: invalidate old TLB %d start "
-                      TARGET_FMT_lx " end " TARGET_FMT_lx "\n", __func__,
+                      "%" PRIx64 " end %" PRIx64 "\n", __func__,
                       (int)entry, tlb->EPN, tlb->EPN + tlb->size);
         ppcemb_tlb_flush(env_cpu(env), tlb);
     }
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index a1fa692e3b..137f4d1165 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -844,15 +844,13 @@ void spr_write_tbu40(DisasContext *ctx, int sprn, int gprn)
 void spr_read_ibat(DisasContext *ctx, int gprn, int sprn)
 {
     tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env,
-                  offsetof(CPUPPCState,
-                           IBAT[sprn & 1][(sprn - SPR_IBAT0U) / 2]));
+                  PPC_TL_OFFSET(IBAT[sprn & 1][(sprn - SPR_IBAT0U) / 2]));
 }
 
 void spr_read_ibat_h(DisasContext *ctx, int gprn, int sprn)
 {
     tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env,
-                  offsetof(CPUPPCState,
-                           IBAT[sprn & 1][((sprn - SPR_IBAT4U) / 2) + 4]));
+                  PPC_TL_OFFSET(IBAT[sprn & 1][((sprn - SPR_IBAT4U) / 2) + 4]));
 }
 
 void spr_write_ibatu(DisasContext *ctx, int sprn, int gprn)
@@ -884,15 +882,13 @@ void spr_write_ibatl_h(DisasContext *ctx, int sprn, int gprn)
 void spr_read_dbat(DisasContext *ctx, int gprn, int sprn)
 {
     tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env,
-                  offsetof(CPUPPCState,
-                           DBAT[sprn & 1][(sprn - SPR_DBAT0U) / 2]));
+                  PPC_TL_OFFSET(DBAT[sprn & 1][(sprn - SPR_DBAT0U) / 2]));
 }
 
 void spr_read_dbat_h(DisasContext *ctx, int gprn, int sprn)
 {
     tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env,
-                  offsetof(CPUPPCState,
-                           DBAT[sprn & 1][((sprn - SPR_DBAT4U) / 2) + 4]));
+                  PPC_TL_OFFSET(DBAT[sprn & 1][((sprn - SPR_DBAT4U) / 2) + 4]));
 }
 
 void spr_write_dbatu(DisasContext *ctx, int sprn, int gprn)
-- 
2.55.0


