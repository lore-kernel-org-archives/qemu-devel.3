Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B4B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y/kw5JsD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAJ-0007AE-QH; Wed, 16 Dec 2026 17:08:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxA9-0006s0-SQ; Wed, 16 Dec 2026 17:07:54 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxA2-0001Dx-Ru; Wed, 16 Dec 2026 17:07:53 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUEBO3021354; Wed, 16 Dec 2026 22:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=FV/P10ZjzAo/iB55I
 4te79kVwSDPVCFecajoiDDd3oI=; b=Y/kw5JsDGooBwqOQFAgSTo1H7Mhk0ZP7w
 0rarWIJGr7HppI9PS8QG8FkdEjNR3i4Cwa9YSgPRhPIs7CkbTN/Ia92llmCVFhD0
 YKTY4v9TpeSa/qdHL9sgSeTXDiXO2b3XGJIF5Ih5uK6JzlIRJekYrVfqNOpR0Acb
 IS14JqDtZ8zY8iqVmSZEOgxdF6AMQN707Nj5EViYFyWg12eNGn6mTHV8vfZg2ek+
 FjEjK14M6ZcL+A6sGbVt6XHbQSRx+SXckgURBy5nwKGmpNDu6Qs0QDPAaAzA3Pk6
 /EgfnPoYyyjMaZgNqLEsEJZPFAbcKpyQUI9Fzjn/j8JbbDwNff2cg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemr36r-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8S3W3466601; Wed, 16 Dec 2026 22:07:23 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcr15-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM7Mr213370100
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:07:22 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C47385805A;
 Wed, 16 Dec 2026 22:07:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD3185803F;
 Wed, 16 Dec 2026 22:07:08 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:07:08 +0000 (GMT)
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
Subject: [RFC PATCH 15/20] target/ppc: Change size of spr and ppc_spr_t
 default_value to uint64_t
Date: Thu, 17 Dec 2026 03:31:01 +0530
Message-ID: <20261216220106.1475167-16-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX1JPMWMeXby2/
 KYx5eeOsvmlu55jCzlI6zCCf7noFyVWIor03W26IhxZlR7yEV7C1m1LA9Yc0KvneE6KH41Rs1Sw
 sl7v/n8SqltAoW7bxLPAX+VLmCAPYUg=
X-Proofpoint-GUID: O9yLlrtX9UAVJOy6QjjOmeR23XNoAa65
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b230b9d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=fBUn29lMbGRsF4CbZAcA:9
X-Proofpoint-ORIG-GUID: SyFPy1khzN9XoOUamq0HILLlebdDbgLy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX49jlRLcs+qZL
 DP1k4QmHeHvh5d61FTmVR9V5vAkVIL6Iq/33+hgFsYlXF/1MbL0zRv/bWhNMYgCsJc0iwcmcqV2
 PcgbkU/RzVXmj1IZRIPmObMAs29WBVKwuygKkUs6GSovWRHGrNENZ5przCYuSrVblqEJdNvJWUT
 NtSIvlY2CadZspSdUbRiOeVExGJPjriQzDw0hZFREaMCHnZcbqiyZBhQGJB9oMkQPuvu5mSBfGO
 rCeUSvWEZDfqDUZ/PMoVBWgXZIh7PR5nDgxeHlZRpHAj0/i2iCuK+bZQyYkIqJzpS4nD1eXQhmi
 An7KYwlk4DBxM2994s49l441r+iSCgDM7/2Rs8fH2IeaPIVC1yS37kBhzaKX+iD7khK3E9ZiCga
 wg6GoEcIlMAJGneA1hgQtRy/6WMPAdoPRI/kYylvcNFu5iYSe8dq1O+A5gLOJphqjZo4dPCjNjt
 EBdN/DEnqX+AWoO6LPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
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

Change spr and ppc_spr_t default_value from target_ulong to uint64_t so
that the same code serves both qemu-system-ppc and qemu-system-ppc64
(single binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Use the kvm_ppc_tl() helper to typecast the values to the env->spr field
accordingly for 32 and 64 bit of the ppc guests.

Convert the VMSTATE_UINTTL_ARRAY to VMSTATE_TL_ARRAY to keep the
migration format same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h         |   4 +-
 target/ppc/cpu_init.c    | 183 ++++++++++++++++++++++-----------------
 target/ppc/excp_helper.c |   8 +-
 target/ppc/kvm.c         |  38 ++++----
 target/ppc/machine.c     |   2 +-
 target/ppc/misc_helper.c |   4 +-
 target/ppc/mmu-radix64.c |   4 +-
 target/ppc/translate.c   |   4 +-
 8 files changed, 136 insertions(+), 111 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index c0010b8af5..26ca825405 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -307,7 +307,7 @@ typedef struct CPUArchState CPUPPCState;
 /* SPR access micro-ops generations callbacks */
 struct ppc_spr_t {
     const char *name;
-    target_ulong default_value;
+    uint64_t default_value;
 #ifndef CONFIG_USER_ONLY
     unsigned int gdb_id;
 #endif
@@ -1335,7 +1335,7 @@ struct CPUArchState {
 #endif
 
     /* Other registers */
-    target_ulong spr[1024]; /* special purpose registers */
+    uint64_t spr[1024]; /* special purpose registers */
     ppc_spr_t spr_cb[1024];
     /* Composite status for PMC[1-6] enabled and counting insns or cycles. */
     uint8_t pmc_ins_cnt;
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index ca0c6de454..e1a0a362b5 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -2869,7 +2869,7 @@ static void init_proc_e500(CPUPPCState *env, int version)
         tlbncfg[1] = 0x40028040;
         break;
     default:
-        cpu_abort(env_cpu(env), "Unknown CPU: " TARGET_FMT_lx "\n",
+        cpu_abort(env_cpu(env), "Unknown CPU: %" PRIx64 "\n",
                   env->spr[SPR_PVR]);
     }
 #endif
@@ -2894,7 +2894,7 @@ static void init_proc_e500(CPUPPCState *env, int version)
         l1cfg1 |= 0x0B83820;
         break;
     default:
-        cpu_abort(env_cpu(env), "Unknown CPU: " TARGET_FMT_lx "\n",
+        cpu_abort(env_cpu(env), "Unknown CPU: %" PRIx64 "\n",
                   env->spr[SPR_PVR]);
     }
     register_BookE206_sprs(env, 0x000000DF, tlbncfg, mmucfg);
@@ -7611,9 +7611,9 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
                  w, env->nip, w, env->lr, w, env->ctr,
                  w, (uint64_t)cpu_read_xer(env),
                  cs->cpu_index);
-    qemu_fprintf(f, "MSR %0*" PRIx64 " HID0 " TARGET_FMT_lx "  HF "
+    qemu_fprintf(f, "MSR %0*" PRIx64 " HID0 %0*" PRIx64 "  HF "
                  "%08x iidx %d didx %d\n",
-                 w, env->msr, env->spr[SPR_HID0], env->hflags,
+                 w, env->msr, w, env->spr[SPR_HID0], env->hflags,
                  ppc_env_mmu_index(env, true), ppc_env_mmu_index(env, false));
 #if !defined(CONFIG_USER_ONLY)
     if (env->tb_env) {
@@ -7667,20 +7667,20 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     }
 
 #if !defined(CONFIG_USER_ONLY)
-    qemu_fprintf(f, " SRR0 " TARGET_FMT_lx "  SRR1 " TARGET_FMT_lx
-                 "    PVR " TARGET_FMT_lx " VRSAVE " TARGET_FMT_lx "\n",
-                 env->spr[SPR_SRR0], env->spr[SPR_SRR1],
-                 env->spr[SPR_PVR], env->spr[SPR_VRSAVE]);
+    qemu_fprintf(f, " SRR0 %0*" PRIx64 "  SRR1 %0*" PRIx64
+                 "    PVR %0*" PRIx64 " VRSAVE %0*" PRIx64 "\n",
+                 w, env->spr[SPR_SRR0], w, env->spr[SPR_SRR1],
+                 w, env->spr[SPR_PVR], w, env->spr[SPR_VRSAVE]);
 
-    qemu_fprintf(f, "SPRG0 " TARGET_FMT_lx " SPRG1 " TARGET_FMT_lx
-                 "  SPRG2 " TARGET_FMT_lx "  SPRG3 " TARGET_FMT_lx "\n",
-                 env->spr[SPR_SPRG0], env->spr[SPR_SPRG1],
-                 env->spr[SPR_SPRG2], env->spr[SPR_SPRG3]);
+    qemu_fprintf(f, "SPRG0 %0*" PRIx64 " SPRG1 %0*" PRIx64
+                 "  SPRG2 %0*" PRIx64 "  SPRG3 %0*" PRIx64 "\n",
+                 w, env->spr[SPR_SPRG0], w, env->spr[SPR_SPRG1],
+                 w, env->spr[SPR_SPRG2], w, env->spr[SPR_SPRG3]);
 
-    qemu_fprintf(f, "SPRG4 " TARGET_FMT_lx " SPRG5 " TARGET_FMT_lx
-                 "  SPRG6 " TARGET_FMT_lx "  SPRG7 " TARGET_FMT_lx "\n",
-                 env->spr[SPR_SPRG4], env->spr[SPR_SPRG5],
-                 env->spr[SPR_SPRG6], env->spr[SPR_SPRG7]);
+    qemu_fprintf(f, "SPRG4 %0*" PRIx64 " SPRG5 %0*" PRIx64
+                 "  SPRG6 %0*" PRIx64 "  SPRG7 %0*" PRIx64 "\n",
+                 w, env->spr[SPR_SPRG4], w, env->spr[SPR_SPRG5],
+                 w, env->spr[SPR_SPRG6], w, env->spr[SPR_SPRG7]);
 
     switch (env->excp_model) {
 #if defined(TARGET_PPC64)
@@ -7688,36 +7688,45 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
-        qemu_fprintf(f, "HSRR0 " TARGET_FMT_lx " HSRR1 " TARGET_FMT_lx "\n",
-                     env->spr[SPR_HSRR0], env->spr[SPR_HSRR1]);
+        qemu_fprintf(f, "HSRR0 %0*" PRIx64 " HSRR1 %0*" PRIx64 "\n",
+                     w, env->spr[SPR_HSRR0], w, env->spr[SPR_HSRR1]);
         break;
 #endif
     case POWERPC_EXCP_BOOKE:
-        qemu_fprintf(f, "CSRR0 " TARGET_FMT_lx " CSRR1 " TARGET_FMT_lx
-                     " MCSRR0 " TARGET_FMT_lx " MCSRR1 " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_CSRR0], env->spr[SPR_BOOKE_CSRR1],
-                     env->spr[SPR_BOOKE_MCSRR0], env->spr[SPR_BOOKE_MCSRR1]);
-
-        qemu_fprintf(f, "  TCR " TARGET_FMT_lx "   TSR " TARGET_FMT_lx
-                     "    ESR " TARGET_FMT_lx "   DEAR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_TCR], env->spr[SPR_BOOKE_TSR],
-                     env->spr[SPR_BOOKE_ESR], env->spr[SPR_BOOKE_DEAR]);
-
-        qemu_fprintf(f, "  PIR " TARGET_FMT_lx " DECAR " TARGET_FMT_lx
-                     "   IVPR " TARGET_FMT_lx "   EPCR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_PIR], env->spr[SPR_BOOKE_DECAR],
-                     env->spr[SPR_BOOKE_IVPR], env->spr[SPR_BOOKE_EPCR]);
-
-        qemu_fprintf(f, " MCSR " TARGET_FMT_lx " SPRG8 " TARGET_FMT_lx
-                     "    EPR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_MCSR], env->spr[SPR_BOOKE_SPRG8],
-                     env->spr[SPR_BOOKE_EPR]);
+        qemu_fprintf(f, "CSRR0 %0*" PRIx64 " CSRR1 %0*" PRIx64
+                     " MCSRR0 %0*" PRIx64 " MCSRR1 %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_CSRR0],
+                     w, env->spr[SPR_BOOKE_CSRR1],
+                     w, env->spr[SPR_BOOKE_MCSRR0],
+                     w, env->spr[SPR_BOOKE_MCSRR1]);
+
+        qemu_fprintf(f, "  TCR %0*" PRIx64 "   TSR %0*" PRIx64
+                     "    ESR %0*" PRIx64 "   DEAR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_TCR],
+                     w, env->spr[SPR_BOOKE_TSR],
+                     w, env->spr[SPR_BOOKE_ESR],
+                     w, env->spr[SPR_BOOKE_DEAR]);
+
+        qemu_fprintf(f, "  PIR %0*" PRIx64 " DECAR %0*" PRIx64
+                     "   IVPR %0*" PRIx64 "   EPCR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_PIR],
+                     w, env->spr[SPR_BOOKE_DECAR],
+                     w, env->spr[SPR_BOOKE_IVPR],
+                     w, env->spr[SPR_BOOKE_EPCR]);
+
+        qemu_fprintf(f, " MCSR %0*" PRIx64 " SPRG8 %0*" PRIx64
+                     "    EPR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_MCSR],
+                     w, env->spr[SPR_BOOKE_SPRG8],
+                     w, env->spr[SPR_BOOKE_EPR]);
 
         /* FSL-specific */
-        qemu_fprintf(f, " MCAR " TARGET_FMT_lx "  PID1 " TARGET_FMT_lx
-                     "   PID2 " TARGET_FMT_lx "    SVR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_Exxx_MCAR], env->spr[SPR_BOOKE_PID1],
-                     env->spr[SPR_BOOKE_PID2], env->spr[SPR_E500_SVR]);
+        qemu_fprintf(f, " MCAR %0*" PRIx64 "  PID1 %0*" PRIx64
+                     "   PID2 %0*" PRIx64 "    SVR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_Exxx_MCAR],
+                     w, env->spr[SPR_BOOKE_PID1],
+                     w, env->spr[SPR_BOOKE_PID2],
+                     w, env->spr[SPR_E500_SVR]);
 
         /*
          * IVORs are left out as they are large and do not change often --
@@ -7725,27 +7734,35 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
          */
         break;
     case POWERPC_EXCP_PPE42:
-        qemu_fprintf(f, "SRR0 " TARGET_FMT_lx " SRR1 " TARGET_FMT_lx "\n",
-                     env->spr[SPR_SRR0], env->spr[SPR_SRR1]);
-
-        qemu_fprintf(f, "  TCR " TARGET_FMT_lx "   TSR " TARGET_FMT_lx
-                     "    ISR " TARGET_FMT_lx "   EDR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_PPE42_TCR], env->spr[SPR_PPE42_TSR],
-                     env->spr[SPR_PPE42_ISR], env->spr[SPR_PPE42_EDR]);
-
-        qemu_fprintf(f, "  PIR " TARGET_FMT_lx "   IVPR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_PPE42_PIR], env->spr[SPR_PPE42_IVPR]);
+        qemu_fprintf(f, "SRR0 %0*" PRIx64 " SRR1 %0*" PRIx64 "\n",
+                     w, env->spr[SPR_SRR0],
+                     w, env->spr[SPR_SRR1]);
+
+        qemu_fprintf(f, "  TCR %0*" PRIx64 "   TSR %0*" PRIx64
+                     "    ISR %0*" PRIx64 "   EDR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_PPE42_TCR],
+                     w, env->spr[SPR_PPE42_TSR],
+                     w, env->spr[SPR_PPE42_ISR],
+                     w, env->spr[SPR_PPE42_EDR]);
+
+        qemu_fprintf(f, "  PIR %0*" PRIx64 "   IVPR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_PPE42_PIR],
+                     w, env->spr[SPR_PPE42_IVPR]);
         break;
     case POWERPC_EXCP_40x:
-        qemu_fprintf(f, "  TCR " TARGET_FMT_lx "   TSR " TARGET_FMT_lx
-                     "    ESR " TARGET_FMT_lx "   DEAR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_40x_TCR], env->spr[SPR_40x_TSR],
-                     env->spr[SPR_40x_ESR], env->spr[SPR_40x_DEAR]);
-
-        qemu_fprintf(f, " EVPR " TARGET_FMT_lx "  SRR2 " TARGET_FMT_lx
-                     "   SRR3 " TARGET_FMT_lx  "   PID " TARGET_FMT_lx "\n",
-                     env->spr[SPR_40x_EVPR], env->spr[SPR_40x_SRR2],
-                     env->spr[SPR_40x_SRR3], env->spr[SPR_40x_PID]);
+        qemu_fprintf(f, "  TCR %0*" PRIx64 "   TSR %0*" PRIx64
+                     "    ESR %0*" PRIx64 "   DEAR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_40x_TCR],
+                     w, env->spr[SPR_40x_TSR],
+                     w, env->spr[SPR_40x_ESR],
+                     w, env->spr[SPR_40x_DEAR]);
+
+        qemu_fprintf(f, " EVPR %0*" PRIx64 "  SRR2 %0*" PRIx64
+                     "   SRR3 %0*" PRIx64  "   PID %0*" PRIx64 "\n",
+                     w, env->spr[SPR_40x_EVPR],
+                     w, env->spr[SPR_40x_SRR2],
+                     w, env->spr[SPR_40x_SRR3],
+                     w, env->spr[SPR_40x_PID]);
         break;
     default:
         break;
@@ -7758,7 +7775,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
 #endif
 
     if (env->spr_cb[SPR_LPCR].name) {
-        qemu_fprintf(f, " LPCR " TARGET_FMT_lx "\n", env->spr[SPR_LPCR]);
+        qemu_fprintf(f, " LPCR %0*" PRIx64 "\n", w, env->spr[SPR_LPCR]);
     }
 
     switch (env->mmu_model) {
@@ -7772,29 +7789,37 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     case POWERPC_MMU_3_00:
 #endif
         if (env->spr_cb[SPR_SDR1].name) { /* SDR1 Exists */
-            qemu_fprintf(f, " SDR1 " TARGET_FMT_lx " ", env->spr[SPR_SDR1]);
+            qemu_fprintf(f, " SDR1 %0*" PRIx64 " ",
+                         w, env->spr[SPR_SDR1]);
         }
         if (env->spr_cb[SPR_PTCR].name) { /* PTCR Exists */
-            qemu_fprintf(f, " PTCR " TARGET_FMT_lx " ", env->spr[SPR_PTCR]);
+            qemu_fprintf(f, " PTCR %0*" PRIx64 " ",
+                         w, env->spr[SPR_PTCR]);
         }
-        qemu_fprintf(f, "  DAR " TARGET_FMT_lx "  DSISR " TARGET_FMT_lx "\n",
-                     env->spr[SPR_DAR], env->spr[SPR_DSISR]);
+        qemu_fprintf(f, "  DAR %0*" PRIx64 "  DSISR %0*" PRIx64 "\n",
+                     w, env->spr[SPR_DAR],
+                     w, env->spr[SPR_DSISR]);
         break;
     case POWERPC_MMU_BOOKE206:
-        qemu_fprintf(f, " MAS0 " TARGET_FMT_lx "  MAS1 " TARGET_FMT_lx
-                     "   MAS2 " TARGET_FMT_lx "   MAS3 " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_MAS0], env->spr[SPR_BOOKE_MAS1],
-                     env->spr[SPR_BOOKE_MAS2], env->spr[SPR_BOOKE_MAS3]);
-
-        qemu_fprintf(f, " MAS4 " TARGET_FMT_lx "  MAS6 " TARGET_FMT_lx
-                     "   MAS7 " TARGET_FMT_lx "    PID " TARGET_FMT_lx "\n",
-                     env->spr[SPR_BOOKE_MAS4], env->spr[SPR_BOOKE_MAS6],
-                     env->spr[SPR_BOOKE_MAS7], env->spr[SPR_BOOKE_PID]);
-
-        qemu_fprintf(f, "MMUCFG " TARGET_FMT_lx " TLB0CFG " TARGET_FMT_lx
-                     " TLB1CFG " TARGET_FMT_lx "\n",
-                     env->spr[SPR_MMUCFG], env->spr[SPR_BOOKE_TLB0CFG],
-                     env->spr[SPR_BOOKE_TLB1CFG]);
+        qemu_fprintf(f, " MAS0 %0*" PRIx64 "  MAS1 %0*" PRIx64
+                     "   MAS2 %0*" PRIx64 "   MAS3 %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_MAS0],
+                     w, env->spr[SPR_BOOKE_MAS1],
+                     w, env->spr[SPR_BOOKE_MAS2],
+                     w, env->spr[SPR_BOOKE_MAS3]);
+
+        qemu_fprintf(f, " MAS4 %0*" PRIx64 "  MAS6 %0*" PRIx64
+                     "   MAS7 %0*" PRIx64 "    PID %0*" PRIx64 "\n",
+                     w, env->spr[SPR_BOOKE_MAS4],
+                     w, env->spr[SPR_BOOKE_MAS6],
+                     w, env->spr[SPR_BOOKE_MAS7],
+                     w, env->spr[SPR_BOOKE_PID]);
+
+        qemu_fprintf(f, "MMUCFG %0*" PRIx64 " TLB0CFG %0*" PRIx64
+                     " TLB1CFG %0*" PRIx64 "\n",
+                     w, env->spr[SPR_MMUCFG],
+                     w, env->spr[SPR_BOOKE_TLB0CFG],
+                     w, env->spr[SPR_BOOKE_TLB1CFG]);
         break;
     default:
         break;
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 0be7c3aab7..4b60f708b9 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -139,7 +139,7 @@ static void dump_hcall(CPUPPCState *env)
 static void ppc_excp_debug_sw_tlb(CPUPPCState *env, int excp)
 {
     const char *es;
-    target_ulong *miss, *cmp;
+    uint64_t *miss, *cmp;
     int en;
 
     if (!qemu_loglevel_mask(CPU_LOG_MMU)) {
@@ -161,9 +161,9 @@ static void ppc_excp_debug_sw_tlb(CPUPPCState *env, int excp)
         miss = &env->spr[SPR_DMISS];
         cmp = &env->spr[SPR_DCMP];
     }
-    qemu_log("6xx %sTLB miss: %cM " TARGET_FMT_lx " %cC "
-             TARGET_FMT_lx " H1 " TARGET_FMT_lx " H2 "
-             TARGET_FMT_lx " %08x\n", es, en, *miss, en, *cmp,
+    qemu_log("6xx %sTLB miss: %cM %" PRIx64 " %cC "
+             "%" PRIx64 " H1 %" PRIx64 " H2 "
+             "%" PRIx64 " %08x\n", es, en, *miss, en, *cmp,
              env->spr[SPR_HASH1], env->spr[SPR_HASH2],
              env->error_code);
 }
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index 25105a4cdf..fe7117c71d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -683,7 +683,7 @@ static void kvm_get_one_spr(CPUState *cs, uint64_t id, int spr)
             break;
 
         case KVM_REG_SIZE_U64:
-            env->spr[spr] = val.u64;
+            env->spr[spr] = kvm_ppc_tl(val.u64);
             break;
 
         default:
@@ -1137,10 +1137,10 @@ static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
     }
 
     if (sregs.u.e.features & KVM_SREGS_E_BASE) {
-        env->spr[SPR_BOOKE_CSRR0] = sregs.u.e.csrr0;
+        env->spr[SPR_BOOKE_CSRR0] = kvm_ppc_tl(sregs.u.e.csrr0);
         env->spr[SPR_BOOKE_CSRR1] = sregs.u.e.csrr1;
         env->spr[SPR_BOOKE_ESR] = sregs.u.e.esr;
-        env->spr[SPR_BOOKE_DEAR] = sregs.u.e.dear;
+        env->spr[SPR_BOOKE_DEAR] = kvm_ppc_tl(sregs.u.e.dear);
         env->spr[SPR_BOOKE_MCSR] = sregs.u.e.mcsr;
         env->spr[SPR_BOOKE_TSR] = sregs.u.e.tsr;
         env->spr[SPR_BOOKE_TCR] = sregs.u.e.tcr;
@@ -1152,10 +1152,10 @@ static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
 
     if (sregs.u.e.features & KVM_SREGS_E_ARCH206) {
         env->spr[SPR_BOOKE_PIR] = sregs.u.e.pir;
-        env->spr[SPR_BOOKE_MCSRR0] = sregs.u.e.mcsrr0;
+        env->spr[SPR_BOOKE_MCSRR0] = kvm_ppc_tl(sregs.u.e.mcsrr0);
         env->spr[SPR_BOOKE_MCSRR1] = sregs.u.e.mcsrr1;
         env->spr[SPR_BOOKE_DECAR] = sregs.u.e.decar;
-        env->spr[SPR_BOOKE_IVPR] = sregs.u.e.ivpr;
+        env->spr[SPR_BOOKE_IVPR] = kvm_ppc_tl(sregs.u.e.ivpr);
     }
 
     if (sregs.u.e.features & KVM_SREGS_E_64) {
@@ -1163,7 +1163,7 @@ static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
     }
 
     if (sregs.u.e.features & KVM_SREGS_E_SPRG8) {
-        env->spr[SPR_BOOKE_SPRG8] = sregs.u.e.sprg8;
+        env->spr[SPR_BOOKE_SPRG8] = kvm_ppc_tl(sregs.u.e.sprg8);
     }
 
     if (sregs.u.e.features & KVM_SREGS_E_IVOR) {
@@ -1225,7 +1225,7 @@ static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
     if (sregs.u.e.features & KVM_SREGS_E_ARCH206_MMU) {
         env->spr[SPR_BOOKE_MAS0] = sregs.u.e.mas0;
         env->spr[SPR_BOOKE_MAS1] = sregs.u.e.mas1;
-        env->spr[SPR_BOOKE_MAS2] = sregs.u.e.mas2;
+        env->spr[SPR_BOOKE_MAS2] = kvm_ppc_tl(sregs.u.e.mas2);
         env->spr[SPR_BOOKE_MAS3] = sregs.u.e.mas7_3 & 0xffffffff;
         env->spr[SPR_BOOKE_MAS4] = sregs.u.e.mas4;
         env->spr[SPR_BOOKE_MAS6] = sregs.u.e.mas6;
@@ -1246,7 +1246,7 @@ static int kvmppc_get_booke_sregs(PowerPCCPU *cpu)
 
     if (sregs.u.e.impl_id == KVM_SREGS_E_IMPL_FSL) {
         env->spr[SPR_E500_SVR] = sregs.u.e.impl.fsl.svr;
-        env->spr[SPR_Exxx_MCAR] = sregs.u.e.impl.fsl.mcar;
+        env->spr[SPR_Exxx_MCAR] = kvm_ppc_tl(sregs.u.e.impl.fsl.mcar);
         env->spr[SPR_HID0] = sregs.u.e.impl.fsl.hid0;
 
         if (sregs.u.e.impl.fsl.features & KVM_SREGS_E_FSL_PIDn) {
@@ -1330,19 +1330,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     env->msr = kvm_ppc_tl(regs.msr);
     env->nip = kvm_ppc_tl(regs.pc);
 
-    env->spr[SPR_SRR0] = regs.srr0;
-    env->spr[SPR_SRR1] = regs.srr1;
+    env->spr[SPR_SRR0] = kvm_ppc_tl(regs.srr0);
+    env->spr[SPR_SRR1] = kvm_ppc_tl(regs.srr1);
 
-    env->spr[SPR_SPRG0] = regs.sprg0;
-    env->spr[SPR_SPRG1] = regs.sprg1;
-    env->spr[SPR_SPRG2] = regs.sprg2;
-    env->spr[SPR_SPRG3] = regs.sprg3;
-    env->spr[SPR_SPRG4] = regs.sprg4;
-    env->spr[SPR_SPRG5] = regs.sprg5;
-    env->spr[SPR_SPRG6] = regs.sprg6;
-    env->spr[SPR_SPRG7] = regs.sprg7;
+    env->spr[SPR_SPRG0] = kvm_ppc_tl(regs.sprg0);
+    env->spr[SPR_SPRG1] = kvm_ppc_tl(regs.sprg1);
+    env->spr[SPR_SPRG2] = kvm_ppc_tl(regs.sprg2);
+    env->spr[SPR_SPRG3] = kvm_ppc_tl(regs.sprg3);
+    env->spr[SPR_SPRG4] = kvm_ppc_tl(regs.sprg4);
+    env->spr[SPR_SPRG5] = kvm_ppc_tl(regs.sprg5);
+    env->spr[SPR_SPRG6] = kvm_ppc_tl(regs.sprg6);
+    env->spr[SPR_SPRG7] = kvm_ppc_tl(regs.sprg7);
 
-    env->spr[SPR_BOOKE_PID] = regs.pid;
+    env->spr[SPR_BOOKE_PID] = kvm_ppc_tl(regs.pid);
 
     for (i = 0; i < 32; i++) {
         env->gpr[i] = kvm_ppc_tl(regs.gpr[i]);
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index e24202f68a..28e4b019eb 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -789,7 +789,7 @@ const VMStateDescription vmstate_ppc_cpu = {
         VMSTATE_TL(env.nip, PowerPCCPU),
 
         /* SPRs */
-        VMSTATE_UINTTL_ARRAY(env.spr, PowerPCCPU, 1024),
+        VMSTATE_TL_ARRAY(env.spr, PowerPCCPU, 1024),
         VMSTATE_UINT64(env.spe_acc, PowerPCCPU),
 
         VMSTATE_UNUSED(sizeof(target_ulong)), /* was env.reserve_addr */
diff --git a/target/ppc/misc_helper.c b/target/ppc/misc_helper.c
index 59e6573c86..8de43f1507 100644
--- a/target/ppc/misc_helper.c
+++ b/target/ppc/misc_helper.c
@@ -33,13 +33,13 @@
 /* SPR accesses */
 void HELPER(load_dump_spr)(CPUPPCState *env, uint32_t sprn)
 {
-    qemu_log("Read SPR %d %03x => " TARGET_FMT_lx "\n", sprn, sprn,
+    qemu_log("Read SPR %d %03x => %" PRIx64 "\n", sprn, sprn,
              env->spr[sprn]);
 }
 
 void HELPER(store_dump_spr)(CPUPPCState *env, uint32_t sprn)
 {
-    qemu_log("Write SPR %d %03x <= " TARGET_FMT_lx "\n", sprn, sprn,
+    qemu_log("Write SPR %d %03x <= %" PRIx64 "\n", sprn, sprn,
              env->spr[sprn]);
 }
 
diff --git a/target/ppc/mmu-radix64.c b/target/ppc/mmu-radix64.c
index a09ba2b8d1..52aa5fad99 100644
--- a/target/ppc/mmu-radix64.c
+++ b/target/ppc/mmu-radix64.c
@@ -728,8 +728,8 @@ static bool ppc_radix64_xlate_impl(PowerPCCPU *cpu, vaddr eaddr,
      */
     if (guest_visible && !ppc64_use_proc_tbl(cpu)) {
         qemu_log_mask(LOG_GUEST_ERROR,
-                      "LPCR:UPRT not set in radix mode ! LPCR="
-                      TARGET_FMT_lx "\n", env->spr[SPR_LPCR]);
+                      "LPCR:UPRT not set in radix mode ! LPCR=%" PRIx64 "\n",
+                      env->spr[SPR_LPCR]);
     }
 
     /* Virtual Mode Access - get the fully qualified address */
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 2692087dcc..a1fa692e3b 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -293,12 +293,12 @@ static inline bool gen_serialize_core_lpar(DisasContext *ctx)
 /* SPR load/store helpers */
 static inline void gen_load_spr(TCGv t, int reg)
 {
-    tcg_gen_ld_tl(t, tcg_env, offsetof(CPUPPCState, spr[reg]));
+    tcg_gen_ld_tl(t, tcg_env, PPC_TL_OFFSET(spr[reg]));
 }
 
 static inline void gen_store_spr(int reg, TCGv t)
 {
-    tcg_gen_st_tl(t, tcg_env, offsetof(CPUPPCState, spr[reg]));
+    tcg_gen_st_tl(t, tcg_env, PPC_TL_OFFSET(spr[reg]));
 }
 
 static inline void gen_set_access_type(DisasContext *ctx, int access_type)
-- 
2.55.0


