Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFD560A5BC2
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rB7Ff/SP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx92-00050Y-Ia; Wed, 16 Dec 2026 17:06:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8d-0004iz-TC; Wed, 16 Dec 2026 17:06:20 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8b-0000Iq-VD; Wed, 16 Dec 2026 17:06:19 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUHvo486640; Wed, 16 Dec 2026 22:06:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=9dLzseAg8V7UngcrW
 rw31EG21ZnjqV7Q8A7meB7SdI8=; b=rB7Ff/SPiEjDSNHpMLNsULuLF/6wWe1nd
 NCaM3Y2FSz625urZVHnaMSWYxPtCSVK/Bmunt3HdtWt5R5xIocZ3JDfXCIpv9vP5
 DoiHbnxfnBV+ryuov7CRLYtvezOFaAvNGmEnRnZnaf5fUkB7SnxCNyKAszZDQ/Oj
 0EVyFUuHr2v8z3+T41UY7XgX51GO6/VAHH/ciCG6WUAw0K3TqQhvWes9QNXLjTsZ
 uLLLvvJ0rHC/9VfOpNxibRLrlZr9yHH0dveA8E0fF/RMFAarRPmeZXxUVb1LIJ/u
 2pLzC/FsHdp6SI6mtUYqrUY7SOjH6gZ+HdM3De18DZxITWnnTMvrg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqc2p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:12 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8NSB3466451; Wed, 16 Dec 2026 22:06:11 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcqvf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM6Bgh21824174
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:06:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E1B265805A;
 Wed, 16 Dec 2026 22:06:10 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3AEFA58056;
 Wed, 16 Dec 2026 22:05:52 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:05:51 +0000 (GMT)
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
Subject: [RFC PATCH 09/20] target/ppc: Change size of gpr and gprh to uint64_t
Date: Thu, 17 Dec 2026 03:30:55 +0530
Message-ID: <20261216220106.1475167-10-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: qlAdELLg_qiMfCaauDg-0Jhf7z5G_zRp
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230b55 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=IvaIQgkjGtVmbGihZKAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXziSKxiDxrQeD
 GgpRLf96ZSyypfOaXaZVyd46xAHcOGf6mw+GH/63GCwTvcqm/DmxxrXGAW1JLZuSNCC6gechh1b
 vXxbfdlcOJTuAvCxNej9/taQf0GnL41ScnLNvM+yQdwWHy99UF0mWg/csJ7V9Vspko2CM+FhPZK
 bNaCQykpdAzUrtGpAqdetGrOBCsukTpuE0omCgPbO4C2Y8b3B6gfCF/VVqKJRr6rI3UZgJvk9oR
 F23CyelkEpvxq/DChpJYzadaVg0S4LbT+LGl0IE6Q/pphRqKnUbzEBkzm2jN0QVDAdbV/mgjaOi
 JPrngHi6Wd0pEVhsI8w8be8fdmgWYO7tbQaVHd3XZl8vk1SxdulkCIh5bZLN+AeiwQEjZcT2RWT
 ua0YNslGYCSZbiC7dh1m9gc+19fxIo3ZsHrLrTbFwWlr9+8Hxvrnexcy+lvbGOeNYJbZKoUuHnt
 u0/kZHsPlTzfS9uVOwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX2n1QsBL/h6/8
 IX7qZiML99yQcqnajtgjPUSm9uegWG3ikcMjrXBQ9jxTR7hbtIP+wHS6k1ciTsW9E/WJFSD473p
 brEdLWlXBxR9Xf3Zn1rpJwEIZPFylkY=
X-Proofpoint-GUID: 8aqETlLVUuAwXSq2tJC6pTSxhhV3m08z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change gpr and gprh from target_ulong to uint64_t so that the same code
serves both qemu-system-ppc and qemu-system-ppc64 (single-binary work).

Fix the uint64_t conversion on big endian hosts. The env fields are
uint64_t for both ppc and ppc64, but on ppc the translator accesses them
as 32-bit target_ulong values. On a big-endian host that is the high
half of the field, so add a PPC_TL_OFFSET() helper to add 4 to the
offset.

Converting VMSTATE_UINTTL* to VMSTATE_UINT64* would break migration of
ppc32 guests. Breaking it only for ppc32 guests and not for ppc64 guests
is not possible because ppc and ppc64 share the same VMStateDescription,
so bumping the version_id would also break migration of ppc64 guests.
So, add new VMSTATE_TL* helpers that keep the migration format the same
for both 32 and 64 bit ppc guests.

Also, fix the logging format by converting TARGET_FMT_lx to PRIx64.

Add a helper kvm_ppc_tl() to typecast the values to the gpr accordingly
for 32 and 64 bit of the ppc guests.
Since pegasos is ppc32 machine, so explicitly typecast the values to
uint32_t before assigning them to env->gpr so as  to avoid stale value
in the upper 32 bits during the next hypercall.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/pegasos.c       | 13 +++++++------
 target/ppc/cpu.h       |  4 ++--
 target/ppc/kvm.c       |  7 ++++++-
 target/ppc/machine.c   | 44 ++++++++++++++++++++++++++++++++++++++++--
 target/ppc/translate.c | 17 ++++++++++++++--
 5 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/hw/ppc/pegasos.c b/hw/ppc/pegasos.c
index fba2a55890..d3d47ffd88 100644
--- a/hw/ppc/pegasos.c
+++ b/hw/ppc/pegasos.c
@@ -703,17 +703,18 @@ static void pegasos_hypercall(PPCVirtualHypervisor *vhyp, PowerPCCPU *cpu)
 
     if (FIELD_EX64(env->msr, MSR, PR)) {
         qemu_log_mask(LOG_GUEST_ERROR, "Hypercall made with MSR[PR]=1\n");
-        env->gpr[3] = H_PRIVILEGE;
-    } else if (env->gpr[3] == KVMPPC_H_RTAS && pm->type == PEGASOS2) {
+        env->gpr[3] = (uint32_t)H_PRIVILEGE;
+    } else if ((uint32_t)env->gpr[3] == KVMPPC_H_RTAS &&
+               pm->type == PEGASOS2) {
         env->gpr[3] = pegasos2_rtas(cpu, pm, env->gpr[4]);
-    } else if (env->gpr[3] == KVMPPC_H_VOF_CLIENT) {
+    } else if ((uint32_t)env->gpr[3] == KVMPPC_H_VOF_CLIENT) {
         int ret = vof_client_call(MACHINE(pm), pm->vof, MACHINE(pm)->fdt,
                                   env->gpr[4]);
-        env->gpr[3] = (ret ? H_PARAMETER : H_SUCCESS);
+        env->gpr[3] = (uint32_t)(ret ? H_PARAMETER : H_SUCCESS);
     } else {
-        qemu_log_mask(LOG_GUEST_ERROR, "Unsupported hypercall " TARGET_FMT_lx
+        qemu_log_mask(LOG_GUEST_ERROR, "Unsupported hypercall %" PRIx64
                       "\n", env->gpr[3]);
-        env->gpr[3] = -1;
+        env->gpr[3] = (uint32_t)-1;
     }
 }
 
diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index c3e19b7c9d..4b43379bce 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1277,8 +1277,8 @@ DEXCR_ASPECT(PHIE, 6)
 
 struct CPUArchState {
     /* Most commonly used resources during translated code execution first */
-    target_ulong gpr[32];  /* general purpose registers */
-    target_ulong gprh[32]; /* storage for GPR MSB, used by the SPE extension */
+    uint64_t gpr[32];  /* general purpose registers */
+    uint64_t gprh[32]; /* storage for GPR MSB, used by the SPE extension */
     target_ulong lr;
     target_ulong ctr;
     uint32_t crf[8];       /* condition register */
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index fc34d2db38..b3c50cc89c 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -654,6 +654,11 @@ static void kvm_sw_tlb_put(PowerPCCPU *cpu)
     g_free(bitmap);
 }
 
+static inline uint64_t kvm_ppc_tl(uint64_t val)
+{
+    return target_long_bits() == 64 ? val : (uint32_t)val;
+}
+
 static void kvm_get_one_spr(CPUState *cs, uint64_t id, int spr)
 {
     CPUPPCState *env = cpu_env(cs);
@@ -1340,7 +1345,7 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     env->spr[SPR_BOOKE_PID] = regs.pid;
 
     for (i = 0; i < 32; i++) {
-        env->gpr[i] = regs.gpr[i];
+        env->gpr[i] = kvm_ppc_tl(regs.gpr[i]);
     }
 
     kvm_get_fp(cs);
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 569536bd02..35b4559300 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -1,4 +1,5 @@
 #include "qemu/osdep.h"
+#include "qemu/target-info.h"
 #include "cpu.h"
 #include "system/kvm.h"
 #include "system/tcg.h"
@@ -23,6 +24,45 @@ static void post_load_update_msr(CPUPPCState *env)
     ppc_store_msr(env, msr);
 }
 
+static bool load_tl(QEMUFile *f, void *pv, size_t size,
+                    const VMStateField *field, Error **errp)
+{
+    uint64_t *v = pv;
+
+    if (target_long_bits() == 64) {
+        *v = qemu_get_be64(f);
+    } else {
+        *v = qemu_get_be32(f);
+    }
+    return true;
+}
+
+static bool save_tl(QEMUFile *f, void *pv, size_t size,
+                    const VMStateField *field, JSONWriter *vmdesc,
+                    Error **errp)
+{
+    uint64_t *v = pv;
+
+    if (target_long_bits() == 64) {
+        qemu_put_be64(f, *v);
+    } else {
+        qemu_put_be32(f, *v);
+    }
+    return true;
+}
+
+static const VMStateInfo vmstate_info_tl = {
+    .name = "uint64",
+    .load = load_tl,
+    .save = save_tl,
+};
+
+#define VMSTATE_TL(_f, _s)                                        \
+    VMSTATE_SINGLE(_f, _s, 0, vmstate_info_tl, uint64_t)
+
+#define VMSTATE_TL_ARRAY(_f, _s, _n)                              \
+    VMSTATE_ARRAY(_f, _s, _n, 0, vmstate_info_tl, uint64_t)
+
 static int get_avr(QEMUFile *f, void *pv, size_t size,
                    const VMStateField *field)
 {
@@ -741,9 +781,9 @@ const VMStateDescription vmstate_ppc_cpu = {
         VMSTATE_UNUSED(sizeof(target_ulong)), /* was _EQUAL(env.spr[SPR_PVR]) */
 
         /* User mode architected state */
-        VMSTATE_UINTTL_ARRAY(env.gpr, PowerPCCPU, 32),
+        VMSTATE_TL_ARRAY(env.gpr, PowerPCCPU, 32),
 #if !defined(TARGET_PPC64)
-        VMSTATE_UINTTL_ARRAY(env.gprh, PowerPCCPU, 32),
+        VMSTATE_TL_ARRAY(env.gprh, PowerPCCPU, 32),
 #endif
         VMSTATE_UINT32_ARRAY(env.crf, PowerPCCPU, 8),
         VMSTATE_UINTTL(env.nip, PowerPCCPU),
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index dccae25bb4..00af07cf74 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -81,6 +81,19 @@ static TCGv cpu_reserve_val2;
 static TCGv cpu_fpscr;
 static TCGv_i32 cpu_access_type;
 
+/*
+ * The env fields are uint64_t for both ppc and ppc64, but on ppc the
+ * translator accesses them as 32-bit "tl" values, so on a big endian
+ * host read the high half.
+ */
+static inline intptr_t ppc_tl_env_offset(intptr_t ofs)
+{
+    return ofs + ((HOST_BIG_ENDIAN && TARGET_LONG_BITS == 32) ? 4 : 0);
+}
+
+#define PPC_TL_OFFSET(field) \
+    ppc_tl_env_offset(offsetof(CPUPPCState, field))
+
 void ppc_translate_init(void)
 {
     int i;
@@ -101,12 +114,12 @@ void ppc_translate_init(void)
     for (i = 0; i < 32; i++) {
         snprintf(p, cpu_reg_names_size, "r%d", i);
         cpu_gpr[i] = tcg_global_mem_new(tcg_env,
-                                        offsetof(CPUPPCState, gpr[i]), p);
+                                        PPC_TL_OFFSET(gpr[i]), p);
         p += (i < 10) ? 3 : 4;
         cpu_reg_names_size -= (i < 10) ? 3 : 4;
         snprintf(p, cpu_reg_names_size, "r%dH", i);
         cpu_gprh[i] = tcg_global_mem_new(tcg_env,
-                                         offsetof(CPUPPCState, gprh[i]), p);
+                                         PPC_TL_OFFSET(gprh[i]), p);
         p += (i < 10) ? 4 : 5;
         cpu_reg_names_size -= (i < 10) ? 4 : 5;
     }
-- 
2.55.0


