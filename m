Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64F2606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oer52PuJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAp-0000fd-PK; Wed, 16 Dec 2026 17:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAn-0000WS-A2; Wed, 16 Dec 2026 17:08:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAl-0001J2-HG; Wed, 16 Dec 2026 17:08:33 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUPOL487213; Wed, 16 Dec 2026 22:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=8IRFiZNipggqmzrWP
 QVIqI5b6x+kQARy9bf201NxrOg=; b=Oer52PuJ2IwXQx5GUC1XFuoj+vEgNrg4L
 TxWnXNHiRj5FplGTcCFLogR1uyA6kVd3YifYbsXhTT+mnvRl0pyAwdejP2L4+V5A
 mAWLOBtrfVVJ13dWZJkbfG9YgO4NyeTZCxeLFFKVymkYlK1paK91QaMLoIeix4Af
 0Rv15flMWuSHRLzZrL4iCCayUNpqNmlApOjAA/3LcudaIpT7m3sTUPWAspMvmNwl
 vYyf4QVqL0LWFUvNw8h6BPbHqlC+3hPLm86dM9sd5lxLY9xQoTef3zlcwK9v/e3B
 tw4xAgRVhJZii6Oeds8NbSNzfo122MBLSXQUMxbuqh74dZ17ECPGA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqc7y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8TLN1504640; Wed, 16 Dec 2026 22:08:25 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h89sp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM8ORw37159500
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:08:24 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3DA9258056;
 Wed, 16 Dec 2026 22:08:24 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6E8B95803F;
 Wed, 16 Dec 2026 22:08:00 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:07:59 +0000 (GMT)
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
Subject: [RFC PATCH 19/20] target/ppc: Change size of fpscr to uint64_t
Date: Thu, 17 Dec 2026 03:31:05 +0530
Message-ID: <20261216220106.1475167-20-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: INVXDs9mpQkXvcvlT-pIyBmRLyMLms5j
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230bda cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Xs63495znWP7L3WcuaoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXw7KzhR8VcMdF
 ccM5jUgi1VlMCNtTVM3IjJDuuVBgnkb31/uvlz3LEeVVzloG4HAuXix309E6DlUoRB5ioxG/Xe4
 kuEKIERqJw3uADjIH3XDFrJM0WNKJ/wlVv1EDVP7gApbq7gOcpXi0yqtOBYYkVwaETKja/G662j
 EYWeSbT/P3GxH9W09S3LxCA07vTDJQLg+n3v9wNfB9R2HTRoDjVpjAU3h1HFRcIXXhHm1HFDLnJ
 KM/7cbZBmebthvXQqj1KoK+7NRaR8N00BPaDF6rVCkkqePT1gYFL6N+JClg2+SlYTKesafS6Ted
 gRaQ5+7aCCR3mlDnO4I++fSf1aja8wEx6nAkt6ny+izQrJVjJxa4VsJm8m+KGFYTzqLmxwKPFQ8
 ANPT4Fl/TEaGyNnoxobJXLL3O72T6Lpmtiazf/S0K0rnbvoxcumJWX5FaixRzveixKnTnytfwKO
 6yithFw9SdGMvQ5aJKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX/9tBy3JLzoew
 AdXukIU/f+RJ8a9g0Lbo7g+AEjOBiNr1NphFeAAC6Xj4kGMt2b/tFHrgT8dKxT5heuUPCtnDLuU
 RCGVn8yc9fIkY4kSuURysRwYWrKFTGo=
X-Proofpoint-GUID: zcrm2EWgVac2SWLVvfby29cdNkup-voE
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

Change fpscr from target_ulong to uint64_t so that the same code serves
both qemu-system-ppc and qemu-system-ppc64 (single binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Convert the VMSTATE_UINTTL to VMSTATE_TL to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 2 +-
 target/ppc/cpu_init.c  | 2 +-
 target/ppc/machine.c   | 2 +-
 target/ppc/translate.c | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 2723c642e2..b3ddb99f0b 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1352,7 +1352,7 @@ struct CPUArchState {
     /* SPE and Altivec share status as they'll never be used simultaneously */
     float_status vec_status;
     float_status fp_status; /* Floating point execution context */
-    target_ulong fpscr;     /* Floating point status and control register */
+    uint64_t fpscr;     /* Floating point status and control register */
 
     /* Internal devices resources */
     ppc_tb_t *tb_env;      /* Time base and decrementer */
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index e1a0a362b5..1af0f35497 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7663,7 +7663,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
                 qemu_fprintf(f, "\n");
             }
         }
-        qemu_fprintf(f, "FPSCR " TARGET_FMT_lx "\n", env->fpscr);
+        qemu_fprintf(f, "FPSCR %0*" PRIx64 "\n", w, env->fpscr);
     }
 
 #if !defined(CONFIG_USER_ONLY)
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index eaf91650e5..18ebfd1809 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -372,7 +372,7 @@ static const VMStateDescription vmstate_fpu = {
     .needed = fpu_needed,
     .fields = (const VMStateField[]) {
         VMSTATE_FPR_ARRAY(env.vsr, PowerPCCPU, 32),
-        VMSTATE_UINTTL(env.fpscr, PowerPCCPU),
+        VMSTATE_TL(env.fpscr, PowerPCCPU),
         VMSTATE_END_OF_LIST()
     },
 };
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index cfce1ad5d9..f5831c8a4c 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -170,7 +170,7 @@ void ppc_translate_init(void)
 #endif
 
     cpu_fpscr = tcg_global_mem_new(tcg_env,
-                                   offsetof(CPUPPCState, fpscr), "fpscr");
+                                   PPC_TL_OFFSET(fpscr), "fpscr");
 
     cpu_access_type = tcg_global_mem_new_i32(tcg_env,
                                              offsetof(CPUPPCState, access_type),
-- 
2.55.0


