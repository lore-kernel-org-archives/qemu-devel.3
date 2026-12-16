Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4864606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h7JvkzbX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx8A-00040Y-Hf; Wed, 16 Dec 2026 17:05:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx88-0003x5-Ep; Wed, 16 Dec 2026 17:05:48 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx86-0000GY-1c; Wed, 16 Dec 2026 17:05:48 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUg01484699; Wed, 16 Dec 2026 22:05:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=QioCn0bs/+J6tVxHK
 LE1Mz1HwlN9CJVjrLDNbLWPwdg=; b=h7JvkzbXTNKUZjxiiIpICcrEz6efa1Syk
 rTA6BCe5z4m9FH4HGOdh9UM94z+6DI/zWz6/REukhWXQVf2AMbNnYwF2dEhfK/Gw
 CYNbyOZW1M7xPus9KBMOeAeogOfw6ZvK4W2NWcn/WJCZqwtDiiq7NAxu/VJrvC15
 609jwaHl6y06f5mXW7TrzJTwVYMhC/iYPWGGXIpykEMjjfJ6pMTJzKaCMUpnLSWW
 O9MZhXiItDjL/j2T1uxYDLhzT+FVZclHE9RDmJQ1ylqleqKHHRK6mV/l5xTU+Dvp
 POpHfWtdKhuOEGkJVKJAdA/joSUfR3tvSLtoPwHzJeY1PLHO9GZGw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg24q-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:39 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8Mwi278809; Wed, 16 Dec 2026 22:05:38 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptf9nh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM5brc9700044
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:05:38 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CED7958063;
 Wed, 16 Dec 2026 22:05:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0F57058056;
 Wed, 16 Dec 2026 22:05:29 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:05:28 +0000 (GMT)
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
Subject: [RFC PATCH 07/20] ppc: Replace remaining CONFIG_KVM checks with
 kvm_enabled()
Date: Thu, 17 Dec 2026 03:30:53 +0530
Message-ID: <20261216220106.1475167-8-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230b33 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=YilwcNpRB2dNlXJ_n3MA:9
X-Proofpoint-ORIG-GUID: BdNiOWhyEm2wDY3oe2OgJ3-XaP6R8ega
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX5uSl3gnuPYiB
 evfglLk1tfyUAXrei3jqgWw1+vZPC2oh/9LCwMEXOabLdEbDk16Q9ope71tCELKaIMkTCgYt2Dc
 kyLxl0RqxBfO21XF6G5db/MPzzHj1ak=
X-Proofpoint-GUID: qTFsFJSOsBl8fZZWxWlZ8lVuLHoa70Vb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX+PuB8BPC2KZY
 k9XOMgFraCKxVlWS2Nk0r+SVv/NOjrT1YpisYg/GlK95QUCpQfr1f/p2LscPUzImJOvC+MeJyV4
 4ARjBE1Mm8cNMFfagf9Q2GkRePUufVojV/zu2JOuHz+oBN6o0AWQymJTOGbBRuV3avzBQ3jzOQ+
 lJxzswA2Q9PqvU0U0xTnjD2NaROtMbGL32FeSf8CL22Y9MIC213PEEXGnQnryp4WGKHf0AAije7
 YpzpUSGViayN434XBr7pVFTD03eIYclGVaGIGfIwmVIyU7K/IvE+ZB30ZWZntp3mhJAJ+ZRWVLN
 h+cLRrVE0Yzx6rvJ+HQIkess1Qoipw3JcMov7j3mnT1iZLibX9SLW+ly93oi6m4crrgR4lNtAly
 nlu8eD6ZSnl7ipZnDIuz8gQYes300grU9d4sqQ1C1RNr42iSJlBAWDjAehxXu1KNjFWYSSMg2Wo
 1tlAYwBpxGEsDMUz4zw==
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

Replace CONFIG_KVM blocks in ppc source with runtime kvm_enabled()
checks and stubs.

Remove the #ifdef CONFIG_KVM around env->tlb_dirty in e500.c and
ppce500_spin.c because tlb_dirty already exists in CPUPPCState
unconditionally.

Remove #ifdef CONFIG_KVM in ppce500_init_mpic_kvm() because this
function is only invoked from ppce500_init_mpic() when kvm_enabled() is
true and add the kvm_openpic_connect_vcpu() stub in kvm-stub.c to make
the compilation unconditional when qemu is built without KVM support.

Remove ifdef CONFIG_KVM in mmu_common.c helpers because there is already
a kvm_enabled() guard present.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/e500.c           | 6 ------
 hw/ppc/ppce500_spin.c   | 2 --
 target/ppc/kvm-stub.c   | 6 ++++++
 target/ppc/mmu_common.c | 4 ----
 4 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/hw/ppc/e500.c b/hw/ppc/e500.c
index 469cef9d2f..12455461e7 100644
--- a/hw/ppc/e500.c
+++ b/hw/ppc/e500.c
@@ -801,9 +801,7 @@ static void ppce500_cpu_reset(void *opaque)
     env->nip = bi->entry;
     /* create initial mapping */
     booke206_set_tlb(tlb, 0, 0, map_size);
-#ifdef CONFIG_KVM
     env->tlb_dirty = true;
-#endif
 }
 
 static DeviceState *ppce500_init_mpic_qemu(PPCE500MachineState *pms,
@@ -837,7 +835,6 @@ static DeviceState *ppce500_init_mpic_qemu(PPCE500MachineState *pms,
 static DeviceState *ppce500_init_mpic_kvm(const PPCE500MachineClass *pmc,
                                           Error **errp)
 {
-#ifdef CONFIG_KVM
     DeviceState *dev;
     CPUState *cs;
 
@@ -858,9 +855,6 @@ static DeviceState *ppce500_init_mpic_kvm(const PPCE500MachineClass *pmc,
     }
 
     return dev;
-#else
-    g_assert_not_reached();
-#endif
 }
 
 static DeviceState *ppce500_init_mpic(PPCE500MachineState *pms,
diff --git a/hw/ppc/ppce500_spin.c b/hw/ppc/ppce500_spin.c
index 85bdcac43a..b67be98393 100644
--- a/hw/ppc/ppce500_spin.c
+++ b/hw/ppc/ppce500_spin.c
@@ -93,9 +93,7 @@ static void spin_kick(CPUState *cs, run_on_cpu_data data)
     /* create initial mapping */
     booke206_set_tlb(tlb, 0, map_start, map_size);
     tlb->mas2 |= MAS2_M;
-#ifdef CONFIG_KVM
     env->tlb_dirty = true;
-#endif
 
     cs->halted = 0;
     cs->exception_index = -1;
diff --git a/target/ppc/kvm-stub.c b/target/ppc/kvm-stub.c
index 4e99f96cc2..c3c9b0af10 100644
--- a/target/ppc/kvm-stub.c
+++ b/target/ppc/kvm-stub.c
@@ -10,6 +10,7 @@
 #include "qapi/error.h"
 #include "cpu.h"
 #include "kvm_ppc.h"
+#include "hw/ppc/openpic_kvm.h"
 
 /*
  * It's safe to call these functions without KVM support.
@@ -373,3 +374,8 @@ bool kvmppc_host_cpu_type_available(void)
 {
     return false;
 }
+
+int kvm_openpic_connect_vcpu(DeviceState *d, CPUState *cs)
+{
+    g_assert_not_reached();
+}
diff --git a/target/ppc/mmu_common.c b/target/ppc/mmu_common.c
index 2a36817181..fd232dd2e7 100644
--- a/target/ppc/mmu_common.c
+++ b/target/ppc/mmu_common.c
@@ -369,12 +369,10 @@ static void mmubooke_dump_mmu(CPUPPCState *env)
     ppcemb_tlb_t *entry;
     int i;
 
-#ifdef CONFIG_KVM
     if (kvm_enabled() && !env->kvm_sw_tlb) {
         qemu_printf("Cannot access KVM TLB\n");
         return;
     }
-#endif
 
     qemu_printf("\nTLB:\n");
     qemu_printf("Effective          Physical           Size PID   Prot     "
@@ -462,12 +460,10 @@ static void mmubooke206_dump_mmu(CPUPPCState *env)
     int offset = 0;
     int i;
 
-#ifdef CONFIG_KVM
     if (kvm_enabled() && !env->kvm_sw_tlb) {
         qemu_printf("Cannot access KVM TLB\n");
         return;
     }
-#endif
 
     for (i = 0; i < BOOKE206_MAX_TLBN; i++) {
         int size = booke206_tlb_size(env, i);
-- 
2.55.0


