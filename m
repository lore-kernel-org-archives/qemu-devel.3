Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9879606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HKsKTzpx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAe-00082X-HH; Wed, 16 Dec 2026 17:08:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAE-0006yS-Cp; Wed, 16 Dec 2026 17:07:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAA-0001Fq-Nk; Wed, 16 Dec 2026 17:07:57 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUJ0J486653; Wed, 16 Dec 2026 22:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=phWtal247b717ZvEq
 2C+CS00rfx0y1fPZiHdEJs0D/I=; b=HKsKTzpx/uxKjxWpI62aqzKC2Z1xqPUga
 ptK4BhuCIyJyOSSxvFQU6uTH+l55XMemGMoUANovqpRyqIk4cDlzs6p2g5js1tan
 33OhTT5mqcJCL74Jn0HVEDuOptpqu684Qcg4LqHYT3o2SZkr/QdwZxdcAJtveI5c
 FzkjnMY0VHj4qz9ghLOt4UvzGH1TmiZ7A/q+mwyoWuFSyuz1hfCix2yaytttGKwA
 mWRMOKrQ3eFsm/u5V5UwamA+SR1xnECs5FXYd/nGXjRI95pzvjJxLDj+lDjSDcv7
 iIYDF4L+zTkV0vTpWfpwbuXUd18RtqllrEHt+D/8UkGBwOlK5MJ3Q==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqc6r-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8NQF400082; Wed, 16 Dec 2026 22:07:49 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725xnpy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM7lZt27460170
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:07:47 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D56B958061;
 Wed, 16 Dec 2026 22:07:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 28B4E58060;
 Wed, 16 Dec 2026 22:07:38 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:07:37 +0000 (GMT)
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
Subject: [RFC PATCH 17/20] target/ppc: Change size of exception vector related
 fields to uint64_t
Date: Thu, 17 Dec 2026 03:31:03 +0530
Message-ID: <20261216220106.1475167-18-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: xtvaUrBVX_3bLg_5yTZkIBHVGbgSjTis
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230bb6 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=mbgn7kUMsqOEr7CIrWEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX87hHBql6u0vi
 LVw7WBdBVwOPxzjnt4e94mDDOjeaMXaXIzU/Q+f+GNbLHXWkgYWqpvVlWrHRF5loua3h609Pckb
 JsJquKvjUuMb7a7q5rm0NJTcKKGA2wt66qWwudaQME7wf/pfW8+ZJoh1BxZ1BJzdAxO6oGS5g43
 9Pi9SSoIdpB+nTY0FUBMYAyUov0Bh8z6csMjPYCUikPxGhsr3Wn2ABF58FqENGvNxhGEKThKCtw
 JpFn70g+0VAsVFdtXeA7+S9chxkkFECNAWVD4sSm03rtYhPdoQ3n7fH3kW/HD6mgNisN2g4hiWO
 xIDDwH/JMre/O7PVIAZ/mGGRb0O66Ru+BPiEkrGkRwF+Ro8ZRDCivC361oOPoq6+zzafrfoF2uZ
 FEPxUpLRkiJBkEJmHgSEygjxrL6RYX+41FMgUj+Rw8sMEg4uKLXCYChikm5Z2XR8ureZVBJZa08
 pfEaatJN4OHEx1Vo1Bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX2x1aMspY3Jnf
 p+PXhS8jEVomqv4r9pue++PyftJqI8SYRYDEZfrOSQ7mY4OOrUwbMJv7612ogirv7f2D4TyO4eI
 sB+NtnYlLuOjXIst+pNHsORkcZmuACg=
X-Proofpoint-GUID: jgPiT3DargOTeD3EN8MmThRxdoh6D87K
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

Change excp_vectors, excp_prefix, ivor_mask, ivpr_mask and hreset_vector
from target_ulong to uint64_t so that the same code serves both
qemu-system-ppc and qemu-system-ppc64 (single binary work).

Use the kvm_ppc_tl() helper to typecast the value to the
env->excp_vectors field accordingly for 32 and 64 bit of the ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 10 +++++-----
 target/ppc/kvm.c       |  3 ++-
 target/ppc/translate.c | 12 ++++++------
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index f06347a911..5eeb31f649 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1391,11 +1391,11 @@ struct CPUArchState {
      */
     uint32_t irq_input_state;
 
-    target_ulong excp_vectors[POWERPC_EXCP_NB]; /* Exception vectors */
-    target_ulong excp_prefix;
-    target_ulong ivor_mask;
-    target_ulong ivpr_mask;
-    target_ulong hreset_vector;
+    uint64_t excp_vectors[POWERPC_EXCP_NB]; /* Exception vectors */
+    uint64_t excp_prefix;
+    uint64_t ivor_mask;
+    uint64_t ivpr_mask;
+    uint64_t hreset_vector;
     hwaddr mpic_iack;
     bool mpic_proxy;  /* true if the external proxy facility mode is enabled */
     bool has_hv_mode; /* set when the processor has an HV mode, thus HV priv */
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index fe7117c71d..3802f39b7f 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1122,7 +1122,8 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
 
 static void kvm_sync_excp(CPUPPCState *env, int vector, int ivor)
 {
-     env->excp_vectors[vector] = env->spr[ivor] + env->spr[SPR_BOOKE_IVPR];
+     env->excp_vectors[vector] = kvm_ppc_tl(env->spr[ivor] +
+                                           env->spr[SPR_BOOKE_IVPR]);
 }
 
 static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 137f4d1165..307931771c 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -936,14 +936,14 @@ void spr_write_lpidr(DisasContext *ctx, int sprn, int gprn)
 
 void spr_read_hior(DisasContext *ctx, int gprn, int sprn)
 {
-    tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env, offsetof(CPUPPCState, excp_prefix));
+    tcg_gen_ld_tl(cpu_gpr[gprn], tcg_env, PPC_TL_OFFSET(excp_prefix));
 }
 
 void spr_write_hior(DisasContext *ctx, int sprn, int gprn)
 {
     TCGv t0 = tcg_temp_new();
     tcg_gen_andi_tl(t0, cpu_gpr[gprn], 0x3FFFFF00000ULL);
-    tcg_gen_st_tl(t0, tcg_env, offsetof(CPUPPCState, excp_prefix));
+    tcg_gen_st_tl(t0, tcg_env, PPC_TL_OFFSET(excp_prefix));
 }
 void spr_write_ptcr(DisasContext *ctx, int sprn, int gprn)
 {
@@ -1071,9 +1071,9 @@ void spr_write_spefscr(DisasContext *ctx, int sprn, int gprn)
 void spr_write_excp_prefix(DisasContext *ctx, int sprn, int gprn)
 {
     TCGv t0 = tcg_temp_new();
-    tcg_gen_ld_tl(t0, tcg_env, offsetof(CPUPPCState, ivpr_mask));
+    tcg_gen_ld_tl(t0, tcg_env, PPC_TL_OFFSET(ivpr_mask));
     tcg_gen_and_tl(t0, t0, cpu_gpr[gprn]);
-    tcg_gen_st_tl(t0, tcg_env, offsetof(CPUPPCState, excp_prefix));
+    tcg_gen_st_tl(t0, tcg_env, PPC_TL_OFFSET(excp_prefix));
     gen_store_spr(sprn, t0);
 }
 
@@ -1095,9 +1095,9 @@ void spr_write_excp_vector(DisasContext *ctx, int sprn, int gprn)
     }
 
     TCGv t0 = tcg_temp_new();
-    tcg_gen_ld_tl(t0, tcg_env, offsetof(CPUPPCState, ivor_mask));
+    tcg_gen_ld_tl(t0, tcg_env, PPC_TL_OFFSET(ivor_mask));
     tcg_gen_and_tl(t0, t0, cpu_gpr[gprn]);
-    tcg_gen_st_tl(t0, tcg_env, offsetof(CPUPPCState, excp_vectors[sprn_offs]));
+    tcg_gen_st_tl(t0, tcg_env, PPC_TL_OFFSET(excp_vectors[sprn_offs]));
     gen_store_spr(sprn, t0);
 }
 #endif
-- 
2.55.0


