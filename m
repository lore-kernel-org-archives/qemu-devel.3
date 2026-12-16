Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DFC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RkJSpjDz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx8Z-0004Tw-8i; Wed, 16 Dec 2026 17:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8K-0004Oj-Qf; Wed, 16 Dec 2026 17:06:03 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8I-0000Hz-Pf; Wed, 16 Dec 2026 17:06:00 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUgrE487391; Wed, 16 Dec 2026 22:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=qP9VPfLv8MCRrffs0
 aQrnXnfTNI62Cr11ilYaoi7CFo=; b=RkJSpjDz5egiGY2P3COl+DJgYQjfSSd75
 xPMB9EeVD7wu/4VDc2JBOhN+BFojJOsXYSac744m+byPnAJ4SVmSO2Ea2OtJ/e9M
 c+sCMacBW8dAbJpAo0CvA00Q18tli43Djv7ELl1+PJYuvD8ZlLqnl3fb+mMggB25
 KxEPiD6hUnct/XnRxnwu6hxQv8gEt/PkoCAVVWM4TlR+jcqFyXJ5k+NaaG+draBH
 ZQZrNTdOrmIRA69d/85weyyUpduPye947NCI8BebhxN4SzulCy/h4nsP4N5TRXdG
 oiMYxNKgs9nU7Oj00U5tgNcHyNDREgqHikaWreve1zCrNxEdkY2rw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqc1m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8RAv1857863; Wed, 16 Dec 2026 22:05:52 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k37fud-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM5pDJ28181126
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:05:51 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 399E95805A;
 Wed, 16 Dec 2026 22:05:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D284B58056;
 Wed, 16 Dec 2026 22:05:38 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:05:38 +0000 (GMT)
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
Subject: [RFC PATCH 08/20] target/ppc/kvm: set SPR ONE_REG ids from a table in
 kvm.c
Date: Thu, 17 Dec 2026 03:30:54 +0530
Message-ID: <20261216220106.1475167-9-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: McInF59Assb_9So_2N2dxJ0KDo7qO2Ae
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230b41 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=X5qTpGAcmqa3pkks0OwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXwq8QEH3/BX6e
 tI+Gh0W6smXTGNI3zg4pp0N+LRoE/ldry508ovdawvf5Q+d7XdBUjckEYt7HOEIwWPlg8TOYR8e
 Jc+TEmI4PfDUIoyRTuDxwjsgzmljZAOL8S7v1H0oFrca/CU5Mn5McwuAoRrMvjiuSYJN3KX19/R
 GlaT6inYw2A3nWoN/UCw1orWfb4+l0K4i4R2Qbqhlr7Fg7KXU2uxWAKeBTdIWu8jsm8ljtlTLDX
 Ck1XuHqHojloJFhkh4XTngSxoVEUKboND3/K/YkXBlNdkc6ZnmpouPubEL680bJJNyGwyUBFPs6
 /NHI0+dtLpvyYdp7AIE1tQMQ/paSrOhHHgEoKJdJriiSZwMc7hVzoHtcNHItatAQDHmPciyPBT0
 pbBmFpFinSju0bem2ZU+z9v6Bk2Am+4k7cyocZEdmrkMzeLGEpvsBgi5HF78me36VLLSyjOHAbf
 aRQ41F6G20iL5f8rQuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXxI0xVKyy8vds
 Y3LrFZbfD2/WoT8jlnG5EkAOgOiMmOwxg3je+GnCfyqLZAZLZNbXmpB9vHKXjM3Gc4Rbm4d54DV
 GJFgZZCUECBdGDG6/a5AEohBtU5PUzI=
X-Proofpoint-GUID: vb4YPnUd2hUxebYAZt2M9WMxdXDJByN2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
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

KVM_REG_PPC_* ids exist only in the ppc kernel headers, which compile
once code cannot include.
So create a (SPR_*, KVM_REG_PPC_*) table in kvm.c and
kvmppc_init_spr_ids() fills the one_reg_id. spr_register_kvm*() now only
marks the SPR (ppc_spr_t.kvm_sync) and ignore their id argument.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h         |  1 +
 target/ppc/helper_regs.c | 10 ++---
 target/ppc/kvm-stub.c    |  4 ++
 target/ppc/kvm.c         | 88 ++++++++++++++++++++++++++++++++++++++++
 target/ppc/kvm_ppc.h     |  2 +
 target/ppc/spr_common.h  | 20 ++++-----
 6 files changed, 108 insertions(+), 17 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index eeac146fbc..c3e19b7c9d 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -327,6 +327,7 @@ struct ppc_spr_t {
      * don't sync this
      */
     uint64_t one_reg_id;
+    bool kvm_sync;
 };
 
 /* VSX/Altivec registers (128 bits) */
diff --git a/target/ppc/helper_regs.c b/target/ppc/helper_regs.c
index acf74c543a..132e220bd9 100644
--- a/target/ppc/helper_regs.c
+++ b/target/ppc/helper_regs.c
@@ -400,8 +400,7 @@ void check_tlb_flush(CPUPPCState *env, bool global)
  * and the ID number for KVM.
  *
  * The reason for the conditional compilation is that the tcg functions
- * may be compiled out, and the system kvm header may not be available
- * for supplying the ID numbers.  This is ugly, but the best we can do.
+ * may be compiled out.
  */
 void _spr_register(CPUPPCState *env, int num, const char *name,
                    USR_ARG(spr_callback *uea_read)
@@ -410,7 +409,7 @@ void _spr_register(CPUPPCState *env, int num, const char *name,
                    SYS_ARG(spr_callback *oea_write)
                    SYS_ARG(spr_callback *hea_read)
                    SYS_ARG(spr_callback *hea_write)
-                   KVM_ARG(uint64_t one_reg_id)
+                   bool kvm_sync,
                    target_ulong initial_value)
 {
     ppc_spr_t *spr = &env->spr_cb[num];
@@ -433,9 +432,8 @@ void _spr_register(CPUPPCState *env, int num, const char *name,
     spr->hea_write = hea_write;
 # endif
 #endif
-#ifdef CONFIG_KVM
-    spr->one_reg_id = one_reg_id;
-#endif
+    spr->one_reg_id = 0;
+    spr->kvm_sync = kvm_sync;
 }
 
 /* Generic PowerPC SPRs */
diff --git a/target/ppc/kvm-stub.c b/target/ppc/kvm-stub.c
index c3c9b0af10..e0cc048bed 100644
--- a/target/ppc/kvm-stub.c
+++ b/target/ppc/kvm-stub.c
@@ -360,6 +360,10 @@ int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run)
     g_assert_not_reached();
 }
 
+void kvmppc_init_spr_ids(CPUPPCState *env)
+{
+}
+
 int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     g_assert_not_reached();
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index de11a75578..fc34d2db38 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -486,12 +486,100 @@ int kvm_arch_pre_create_vcpu(CPUState *cpu, Error **errp)
     return 0;
 }
 
+struct kvm_spr_id {
+    int spr;
+    uint64_t id;
+};
+
+static const struct kvm_spr_id kvm_spr_ids[] = {
+    { SPR_970_PMC7, KVM_REG_PPC_PMC7 },
+    { SPR_970_PMC8, KVM_REG_PPC_PMC8 },
+    { SPR_ACOP, KVM_REG_PPC_ACOP },
+    { SPR_AMR, KVM_REG_PPC_AMR },
+    { SPR_BESCR, KVM_REG_PPC_BESCR },
+    { SPR_BOOKS_PID, KVM_REG_PPC_PID },
+    { SPR_CIABR, KVM_REG_PPC_CIABR },
+    { SPR_CSIGR, KVM_REG_PPC_CSIGR },
+    { SPR_DABR, KVM_REG_PPC_DABR },
+    { SPR_DABRX, KVM_REG_PPC_DABRX },
+    { SPR_DAR, KVM_REG_PPC_DAR },
+    { SPR_DAWR0, KVM_REG_PPC_DAWR },
+    { SPR_DAWR1, KVM_REG_PPC_DAWR1 },
+    { SPR_DAWRX0, KVM_REG_PPC_DAWRX },
+    { SPR_DAWRX1, KVM_REG_PPC_DAWRX1 },
+    { SPR_DEXCR, KVM_REG_PPC_DEXCR },
+    { SPR_DPDES, KVM_REG_PPC_DPDES },
+    { SPR_DSCR, KVM_REG_PPC_DSCR },
+    { SPR_DSISR, KVM_REG_PPC_DSISR },
+    { SPR_EBBHR, KVM_REG_PPC_EBBHR },
+    { SPR_EBBRR, KVM_REG_PPC_EBBRR },
+    { SPR_FSCR, KVM_REG_PPC_FSCR },
+    { SPR_HASHKEYR, KVM_REG_PPC_HASHKEYR },
+    { SPR_HASHPKEYR, KVM_REG_PPC_HASHPKEYR },
+    { SPR_IAMR, KVM_REG_PPC_IAMR },
+    { SPR_LPCR, KVM_REG_PPC_LPCR },
+    { SPR_POWER_MMCR0, KVM_REG_PPC_MMCR0 },
+    { SPR_POWER_MMCR1, KVM_REG_PPC_MMCR1 },
+    { SPR_POWER_MMCR2, KVM_REG_PPC_MMCR2 },
+    { SPR_POWER_MMCR3, KVM_REG_PPC_MMCR3 },
+    { SPR_POWER_MMCRA, KVM_REG_PPC_MMCRA },
+    { SPR_POWER_MMCRS, KVM_REG_PPC_MMCRS },
+    { SPR_POWER_PMC1, KVM_REG_PPC_PMC1 },
+    { SPR_POWER_PMC2, KVM_REG_PPC_PMC2 },
+    { SPR_POWER_PMC3, KVM_REG_PPC_PMC3 },
+    { SPR_POWER_PMC4, KVM_REG_PPC_PMC4 },
+    { SPR_POWER_PMC5, KVM_REG_PPC_PMC5 },
+    { SPR_POWER_PMC6, KVM_REG_PPC_PMC6 },
+    { SPR_POWER_SDAR, KVM_REG_PPC_SDAR },
+    { SPR_POWER_SIAR, KVM_REG_PPC_SIAR },
+    { SPR_POWER_SIER, KVM_REG_PPC_SIER },
+    { SPR_POWER_SIER2, KVM_REG_PPC_SIER2 },
+    { SPR_POWER_SIER3, KVM_REG_PPC_SIER3 },
+    { SPR_POWER_SPMC1, KVM_REG_PPC_SPMC1 },
+    { SPR_POWER_SPMC2, KVM_REG_PPC_SPMC2 },
+    { SPR_PPR, KVM_REG_PPC_PPR },
+    { SPR_PSPB, KVM_REG_PPC_PSPB },
+    { SPR_PSSCR, KVM_REG_PPC_PSSCR },
+    { SPR_PTCR, KVM_REG_PPC_PTCR },
+    { SPR_PURR, KVM_REG_PPC_PURR },
+    { SPR_SPURR, KVM_REG_PPC_SPURR },
+    { SPR_TACR, KVM_REG_PPC_TACR },
+    { SPR_TAR, KVM_REG_PPC_TAR },
+    { SPR_TCSCR, KVM_REG_PPC_TCSCR },
+    { SPR_TEXASR, KVM_REG_PPC_TEXASR },
+    { SPR_TFHAR, KVM_REG_PPC_TFHAR },
+    { SPR_TFIAR, KVM_REG_PPC_TFIAR },
+    { SPR_TIDR, KVM_REG_PPC_TIDR },
+    { SPR_UAMOR, KVM_REG_PPC_UAMOR },
+    { SPR_VRSAVE, KVM_REG_PPC_VRSAVE },
+    { SPR_VTB, KVM_REG_PPC_VTB },
+    { SPR_WORT, KVM_REG_PPC_WORT },
+};
+
+void kvmppc_init_spr_ids(CPUPPCState *env)
+{
+    int count = 0;
+
+    for (int i = 0; i < ARRAY_SIZE(kvm_spr_ids); i++) {
+        ppc_spr_t *spr = &env->spr_cb[kvm_spr_ids[i].spr];
+
+        if (spr->name != NULL && spr->kvm_sync) {
+            spr->one_reg_id = kvm_spr_ids[i].id;
+            count++;
+        }
+    }
+
+    g_assert(count > 0 || !mmu_is_64bit(env->mmu_model));
+}
+
 int kvm_arch_init_vcpu(CPUState *cs, Error **errp)
 {
     PowerPCCPU *cpu = POWERPC_CPU(cs);
     CPUPPCState *cenv = &cpu->env;
     int ret;
 
+    kvmppc_init_spr_ids(cenv);
+
     /* Synchronize sregs with kvm */
     ret = kvm_arch_sync_sregs(cpu);
     if (ret) {
diff --git a/target/ppc/kvm_ppc.h b/target/ppc/kvm_ppc.h
index bf1a4ab629..e2e68916a5 100644
--- a/target/ppc/kvm_ppc.h
+++ b/target/ppc/kvm_ppc.h
@@ -95,6 +95,8 @@ void kvmppc_set_reg_tb_offset(PowerPCCPU *cpu, int64_t tb_offset);
 
 int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run);
 
+void kvmppc_init_spr_ids(CPUPPCState *env);
+
 int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp);
 int kvmppc_svm_off(Error **errp);
 
diff --git a/target/ppc/spr_common.h b/target/ppc/spr_common.h
index 84c910c440..d2b1f681c0 100644
--- a/target/ppc/spr_common.h
+++ b/target/ppc/spr_common.h
@@ -32,11 +32,6 @@
 # define USR_ARG(X)
 # define SYS_ARG(X)
 #endif
-#ifdef CONFIG_KVM
-# define KVM_ARG(X)    X,
-#else
-# define KVM_ARG(X)
-#endif
 
 typedef void spr_callback(DisasContext *, int, int);
 
@@ -47,7 +42,7 @@ void _spr_register(CPUPPCState *env, int num, const char *name,
                    SYS_ARG(spr_callback *oea_write)
                    SYS_ARG(spr_callback *hea_read)
                    SYS_ARG(spr_callback *hea_write)
-                   KVM_ARG(uint64_t one_reg_id)
+                   bool kvm_sync,
                    target_ulong initial_value);
 
 /* spr_register_kvm_hv passes all required arguments. */
@@ -58,7 +53,7 @@ void _spr_register(CPUPPCState *env, int num, const char *name,
                   USR_ARG(uea_read) USR_ARG(uea_write)                       \
                   SYS_ARG(oea_read) SYS_ARG(oea_write)                       \
                   SYS_ARG(hea_read) SYS_ARG(hea_write)                       \
-                  KVM_ARG(one_reg_id) initial_value)
+                  true, initial_value)
 
 /* spr_register_kvm duplicates the oea callbacks to the hea callbacks. */
 #define spr_register_kvm(env, num, name, uea_read, uea_write,                \
@@ -69,13 +64,16 @@ void _spr_register(CPUPPCState *env, int num, const char *name,
 /* spr_register_hv and spr_register are similar, except there is no kvm id. */
 #define spr_register_hv(env, num, name, uea_read, uea_write,                 \
                         oea_read, oea_write, hea_read, hea_write, ival)      \
-    spr_register_kvm_hv(env, num, name, uea_read, uea_write, oea_read,       \
-                        oea_write, hea_read, hea_write, 0, ival)
+    _spr_register(env, num, name,                                            \
+                  USR_ARG(uea_read) USR_ARG(uea_write)                       \
+                  SYS_ARG(oea_read) SYS_ARG(oea_write)                       \
+                  SYS_ARG(hea_read) SYS_ARG(hea_write)                       \
+                  false, ival)
 
 #define spr_register(env, num, name, uea_read, uea_write,                    \
                      oea_read, oea_write, ival)                              \
-    spr_register_kvm(env, num, name, uea_read, uea_write,                    \
-                     oea_read, oea_write, 0, ival)
+    spr_register_hv(env, num, name, uea_read, uea_write, oea_read,           \
+                    oea_write, oea_read, oea_write, ival)
 
 /* prototypes for readers and writers for SPRs */
 void spr_noaccess(DisasContext *ctx, int gprn, int sprn);
-- 
2.55.0


