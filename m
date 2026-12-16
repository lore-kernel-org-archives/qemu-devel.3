Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553C3606A68D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ivGUDQ6g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAA-0006qD-68; Wed, 16 Dec 2026 17:07:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9e-0006S8-W8; Wed, 16 Dec 2026 17:07:25 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9a-0000rb-1w; Wed, 16 Dec 2026 17:07:20 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUDlX627202; Wed, 16 Dec 2026 22:07:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ZfcelVKsfM/WBVbt1
 vAHiIyGQSMF/0erbxu1ds96vog=; b=ivGUDQ6ggKXhJIDijggKPY8KZfHe0YHRQ
 ydaNAP3nKoA3mwSKvMrXT7VTwvFRBRJdgqu6GctNMmsf3ZMGBmhkIR8HuY9vFyZ3
 Ri7FewCBo270Zg6d6SD+8wWn5hJJ9uuWe/Y25uRsiBuYIQ9ri50mvLK0pCxjcUtD
 o85nvqSIqmrv1VVQXZRonxsDZDlTtf+au1josPZQ2Bn6TSBVFcT56cz2tDXLUjjT
 y/w4ifjlvUfkxR7raEXR8FvmCqvglqJJyPEJqo4qFyUFl1LggL3bG1/6HJhkJa9Y
 pfrOIlPqmaI1PcQh24kCzAA9totjKMofboeG1E5Sd7zqpAEfW17qA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpvk9h-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8Pr71857847; Wed, 16 Dec 2026 22:07:09 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k37g0y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:07:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM78xB31982200
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:07:08 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DBCA858060;
 Wed, 16 Dec 2026 22:07:07 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DDB385803F;
 Wed, 16 Dec 2026 22:06:57 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:06:57 +0000 (GMT)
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
Subject: [RFC PATCH 14/20] target/ppc: Change size of msr fields in
 CPUArchState to uint64_t
Date: Thu, 17 Dec 2026 03:31:00 +0530
Message-ID: <20261216220106.1475167-15-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: Xrqp2evBI_bOqONZ0mzN38f0ITKK4QYU
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b230b8f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=c1QRV_Bz014Q7JkLTEIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXyBLEy/bYsI1y
 9bjQ/GWeQPj6HyXw8j95FT8qqxeqYlFhRqIuObefGLIEnT2wih7qAqbUG0I6eyWK+EoW5nlxGQs
 8FQ+W9ytxgsqdYhTRSg+LS/6QbrQ1Tk=
X-Proofpoint-ORIG-GUID: tORgQLbz88RpIrhluEZ7AwLp7A11j-vU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX4KNJ/yTIfvbr
 ecEJu3umVQ9peFHhdm6tujc0+GWLVaDCMNIhHkM4/bnuMsKYZ1meXwJi1/Hhsy6VHvxuh532EAc
 Y7PZgxk/Ya5un+NVsR+W+lWnsqnNOVbrcUamGYMo/2toGE/7aT0yglIdMirdRCV+Y11bStuARsq
 bWAO1XJnVw13vSV2qNIdM1Ug5nbor+kL37FnomwYGba5kIKyPeS0Bk1+fgqkDX54BCvDhA8FLNj
 WsE3rvpqE387rWygkFr/ywokOZyoB/s0jZhCgqEa0yp2tZaVLhRE1G0Cq47ZKoLR3SiSh4VnKjf
 5T69Zy480niFSGXgp0+JvHBN/Ex+likYuiblYQ4Vb5iHfZFlzB2udw22fOlXrr8YHjCpJrpnR0/
 sDJTeplEQThi47j65UO3JbBETSq0uhIpPkefQEK3k5UKQec1u1hRbQnHD7gLGjkTDIg/3XDjmRZ
 o8iiTj108gBmfHJfUGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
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

Change msr, msr_mask and hflags_compat_nmsr from target_ulong to
uint64_t so that the same code serves both qemu-system-ppc and
qemu-system-ppc64 (single binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Use the kvm_ppc_tl() helper to typecast the value to the env->msr field
accordingly for 32 and 64 bit of the ppc guests.

Convert the VMSTATE_UINTTL to VMSTATE_TL to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 6 +++---
 target/ppc/cpu_init.c  | 4 ++--
 target/ppc/kvm.c       | 2 +-
 target/ppc/machine.c   | 4 ++--
 target/ppc/translate.c | 2 +-
 5 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 57adf411f8..c0010b8af5 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1296,7 +1296,7 @@ struct CPUArchState {
     uint64_t reserve_val2;
 
     /* These are used in supervisor mode only */
-    target_ulong msr;      /* machine state register */
+    uint64_t msr;      /* machine state register */
     uint64_t tgpr[4];  /* temporary general purpose registers, */
                            /* used to speed-up TLB assist handlers */
 
@@ -1371,7 +1371,7 @@ struct CPUArchState {
 
     /* These resources are used during exception processing */
     /* CPU model definition */
-    target_ulong msr_mask;
+    uint64_t msr_mask;
     powerpc_mmu_t mmu_model;
     powerpc_excp_t excp_model;
     powerpc_input_t bus_model;
@@ -1421,7 +1421,7 @@ struct CPUArchState {
 
     /* These resources are used only in TCG */
     uint32_t hflags;
-    target_ulong hflags_compat_nmsr; /* for migration compatibility */
+    uint64_t hflags_compat_nmsr; /* for migration compatibility */
 
     /* Power management */
     int (*check_pow)(CPUPPCState *env);
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index cdd8f4df72..ca0c6de454 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7611,9 +7611,9 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
                  w, env->nip, w, env->lr, w, env->ctr,
                  w, (uint64_t)cpu_read_xer(env),
                  cs->cpu_index);
-    qemu_fprintf(f, "MSR " TARGET_FMT_lx " HID0 " TARGET_FMT_lx "  HF "
+    qemu_fprintf(f, "MSR %0*" PRIx64 " HID0 " TARGET_FMT_lx "  HF "
                  "%08x iidx %d didx %d\n",
-                 env->msr, env->spr[SPR_HID0], env->hflags,
+                 w, env->msr, env->spr[SPR_HID0], env->hflags,
                  ppc_env_mmu_index(env, true), ppc_env_mmu_index(env, false));
 #if !defined(CONFIG_USER_ONLY)
     if (env->tb_env) {
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index e4ee2e1056..25105a4cdf 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1327,7 +1327,7 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     env->ctr = kvm_ppc_tl(regs.ctr);
     env->lr = kvm_ppc_tl(regs.lr);
     cpu_write_xer(env, regs.xer);
-    env->msr = regs.msr;
+    env->msr = kvm_ppc_tl(regs.msr);
     env->nip = kvm_ppc_tl(regs.pc);
 
     env->spr[SPR_SRR0] = regs.srr0;
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index d9237910de..e24202f68a 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -795,10 +795,10 @@ const VMStateDescription vmstate_ppc_cpu = {
         VMSTATE_UNUSED(sizeof(target_ulong)), /* was env.reserve_addr */
 
         /* Supervisor mode architected state */
-        VMSTATE_UINTTL(env.msr, PowerPCCPU),
+        VMSTATE_TL(env.msr, PowerPCCPU),
 
         /* Backward compatible internal state */
-        VMSTATE_UINTTL(env.hflags_compat_nmsr, PowerPCCPU),
+        VMSTATE_TL(env.hflags_compat_nmsr, PowerPCCPU),
 
         VMSTATE_END_OF_LIST()
     },
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index faa01241ba..2692087dcc 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -128,7 +128,7 @@ void ppc_translate_init(void)
                                  PPC_TL_OFFSET(nip), "nip");
 
     cpu_msr = tcg_global_mem_new(tcg_env,
-                                 offsetof(CPUPPCState, msr), "msr");
+                                 PPC_TL_OFFSET(msr), "msr");
 
     cpu_ctr = tcg_global_mem_new(tcg_env,
                                  PPC_TL_OFFSET(ctr), "ctr");
-- 
2.55.0


