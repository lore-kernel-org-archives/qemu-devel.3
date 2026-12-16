Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31810606A336
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mR0hY1Xh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx7f-0003QS-5V; Wed, 16 Dec 2026 17:05:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7c-0003OZ-Mo; Wed, 16 Dec 2026 17:05:16 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7Z-0008TE-Rk; Wed, 16 Dec 2026 17:05:16 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUGA0484130; Wed, 16 Dec 2026 22:05:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=rlYC2XUjsOFGssvHZ
 KcicMMwlkSW3iRN4kZSFPqs+PU=; b=mR0hY1XhOsilcMVRWFdXPnQjZsvZvkY0T
 D4avoHDNH1pwqv807dOFyigEC9EEy9TTE1gvVq260r3pdEHJoSmG81O0aQp4oFx7
 NCf2Q78ED23f1RSNhO+NgxpjQSqV5YFNLiGJqAG+rLz3h12J0z2QO76D1odRxHbg
 RyHyRfYLR/X6ZPPojEovuAOqEw+Rf4SkAfGJNh93my49FiJ4AeDI3n13sfge3nAx
 rP6xSxXIjaZKn5wy1rxwcXExCRM8J0AR8sgeUGkE/Faci1IcsxUb966Km18fL0vj
 j/vNrfNCjJV5Q1+DEBQ6ORx4/ZX/eAVHMMJ03m3Hd0GS+lz8JRZkw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg233-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8PQW3466510; Wed, 16 Dec 2026 22:05:06 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcqq7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM55FP11272958
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:05:05 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1569758061;
 Wed, 16 Dec 2026 22:05:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 05B285803F;
 Wed, 16 Dec 2026 22:04:55 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:04:54 +0000 (GMT)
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
Subject: [RFC PATCH 04/20] target/ppc: add kvm-stub.c file for non-KVM stubs
Date: Thu, 17 Dec 2026 03:30:50 +0530
Message-ID: <20261216220106.1475167-5-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230b13 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=7sCzUwmIvGPWlDmO8b8A:9
X-Proofpoint-ORIG-GUID: z6kEB2ii6DZqGN-YayXbVzkFAJBQOFiv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX1cKxUOXDfu0l
 /Xt2PTmn0kRYca6zoObavZf1Qxa0asNA4PLOwaOQ3+kj1WoAPATkuc+qvdR6FPh1s0ovy2kfcVw
 75BvFN6ms4Ik7rU6nEajDaUCPmX6944=
X-Proofpoint-GUID: grUZ_R5e1pjRLkhc6o58Gfo7litKgS1a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX4wn8Wr5hiZOt
 ktClviyfWmQkrcd6gwmd1zeJyalziqaxvjNi4fWDp5TTQpD4o68juyMOHXdHfKc/sWsiTz4VgmP
 G2BevX12n1hc/8WuWdXyzvSrZQu+l8GRjczkrzCcTClCzO5GgpcPYYaQZl9evLIsNtgvrPFirtk
 DCMn02ADeeHeAk9IAlRxYLETJIa3n2RFNO3V4vAgGBMfWRYN8pSI7kxbN17VB/1g/ClVTu//LsQ
 w6pWN5OaPl1MGoPURrr9LANJ71pLR28195br0QvueCHlElUmI1jDpW0+pz9JagJJorbABPSZo09
 A8AsHF55XElbI/iQLxqKiYxyCPaGsxOyBhJZgCz+29S9NTBdhyZnzMUeFveYq4qnGG1Xbsg4FVU
 4dfeYy8qGmVCMFowrAKwjCtazlXRyzlC9hthm8EU/5Isyt3RWauo35QMHhFW7AYdL6X8eOz/+5k
 cSB2Rs6HOoPj/8U7dBw==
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

CONFIG_KVM is poisoned in compile-once code, so to move the kvm files
from compiling only for target ppc to common compile-once code, remove
the CONFIG_KVM ifdef and declare the kvm function prototypes
unconditionally and provide the non-KVM versions in the new
target/ppc/kvm-stub.c (built when CONFIG_KVM is unset).
Move the eieio/dcbst/icbi inline asm to kvm.c and drop the unused
kvmppc_get_vmx and kvmppc_get_dfp stubs.

kvm-stub.c stays in ppc_system_ss for now because cpu.h still uses
TARGET_PPC64.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/kvm-stub.c  | 360 ++++++++++++++++++++++++++++++++++++++
 target/ppc/kvm.c       |  23 +++
 target/ppc/kvm_ppc.h   | 382 +----------------------------------------
 target/ppc/meson.build |   2 +-
 4 files changed, 389 insertions(+), 378 deletions(-)
 create mode 100644 target/ppc/kvm-stub.c

diff --git a/target/ppc/kvm-stub.c b/target/ppc/kvm-stub.c
new file mode 100644
index 0000000000..ba55837838
--- /dev/null
+++ b/target/ppc/kvm-stub.c
@@ -0,0 +1,360 @@
+/*
+ * QEMU KVM PPC specific function stubs
+ *
+ * Copyright 2008 IBM Corporation.
+ * Authors: Hollis Blanchard <hollisb@us.ibm.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "cpu.h"
+#include "kvm_ppc.h"
+
+/*
+ * It's safe to call these functions without KVM support.
+ * They should either do nothing or return "not supported".
+ */
+uint32_t kvmppc_get_tbfreq(void)
+{
+    return 0;
+}
+
+uint64_t kvmppc_get_clockfreq(void)
+{
+    return 0;
+}
+
+int kvmppc_get_hasidle(CPUPPCState *env)
+{
+    return 0;
+}
+
+int kvmppc_get_hypercall(CPUPPCState *env, uint8_t *buf, int buf_len)
+{
+    return -1;
+}
+
+int kvmppc_set_interrupt(PowerPCCPU *cpu, int irq, int level)
+{
+    return -1;
+}
+
+void kvmppc_enable_logical_ci_hcalls(void)
+{
+}
+
+void kvmppc_enable_set_mode_hcall(void)
+{
+}
+
+void kvmppc_enable_clear_ref_mod_hcalls(void)
+{
+}
+
+void kvmppc_enable_h_page_init(void)
+{
+}
+
+void kvmppc_set_papr(PowerPCCPU *cpu)
+{
+}
+
+int kvmppc_set_compat(PowerPCCPU *cpu, uint32_t compat_pvr)
+{
+    return 0;
+}
+
+void kvmppc_set_mpic_proxy(PowerPCCPU *cpu, int mpic_proxy)
+{
+}
+
+bool kvmppc_get_fwnmi(void)
+{
+    return false;
+}
+
+int kvmppc_set_fwnmi(PowerPCCPU *cpu)
+{
+    return -1;
+}
+
+int kvmppc_smt_threads(void)
+{
+    return 1;
+}
+
+void kvmppc_error_append_smt_possible_hint(Error *const *errp)
+{
+}
+
+int kvmppc_set_smt_threads(int smt)
+{
+    return 0;
+}
+
+int kvmppc_or_tsr_bits(PowerPCCPU *cpu, uint32_t tsr_bits)
+{
+    return 0;
+}
+
+int kvmppc_clear_tsr_bits(PowerPCCPU *cpu, uint32_t tsr_bits)
+{
+    return 0;
+}
+
+int kvmppc_set_tcr(PowerPCCPU *cpu)
+{
+    return 0;
+}
+
+int kvmppc_booke_watchdog_enable(PowerPCCPU *cpu)
+{
+    return -1;
+}
+
+target_ulong kvmppc_configure_v3_mmu(PowerPCCPU *cpu,
+                                     bool radix, bool gtse,
+                                     uint64_t proc_tbl)
+{
+    return 0;
+}
+
+void kvmppc_set_reg_ppc_online(PowerPCCPU *cpu, unsigned int online)
+{
+}
+
+void kvmppc_set_reg_tb_offset(PowerPCCPU *cpu, int64_t tb_offset)
+{
+}
+
+bool kvmppc_spapr_use_multitce(void)
+{
+    return false;
+}
+
+int kvmppc_spapr_enable_inkernel_multitce(void)
+{
+    return -1;
+}
+
+void *kvmppc_create_spapr_tce(uint32_t liobn, uint32_t page_shift,
+                              uint64_t bus_offset, uint32_t nb_table,
+                              int *pfd, bool need_vfio)
+{
+    return NULL;
+}
+
+int kvmppc_remove_spapr_tce(void *table, int pfd, uint32_t window_size)
+{
+    return -1;
+}
+
+int kvmppc_reset_htab(int shift_hint)
+{
+    return 0;
+}
+
+bool kvmppc_hpt_needs_host_contiguous_pages(void)
+{
+    return false;
+}
+
+void kvm_check_mmu(PowerPCCPU *cpu, Error **errp)
+{
+}
+
+bool kvmppc_has_cap_spapr_vfio(void)
+{
+    return false;
+}
+
+bool kvmppc_has_cap_epr(void)
+{
+    return false;
+}
+
+int kvmppc_define_rtas_kernel_token(uint32_t token, const char *function)
+{
+    return -1;
+}
+
+int kvmppc_get_htab_fd(bool write, uint64_t index, Error **errp)
+{
+    return -1;
+}
+
+bool kvmppc_has_cap_htm(void)
+{
+    return false;
+}
+
+bool kvmppc_has_cap_mmu_radix(void)
+{
+    return false;
+}
+
+bool kvmppc_has_cap_mmu_hash_v3(void)
+{
+    return false;
+}
+
+bool kvmppc_has_cap_xive(void)
+{
+    return false;
+}
+
+bool kvmppc_has_cap_dawr1(void)
+{
+    return false;
+}
+
+int kvmppc_get_cap_safe_cache(void)
+{
+    return 0;
+}
+
+int kvmppc_get_cap_safe_bounds_check(void)
+{
+    return 0;
+}
+
+int kvmppc_get_cap_safe_indirect_branch(void)
+{
+    return 0;
+}
+
+int kvmppc_get_cap_count_cache_flush_assist(void)
+{
+    return 0;
+}
+
+bool kvmppc_has_cap_nested_kvm_hv(void)
+{
+    return false;
+}
+
+int kvmppc_set_cap_nested_kvm_hv(int enable)
+{
+    return -1;
+}
+
+int kvmppc_get_cap_large_decr(void)
+{
+    return 0;
+}
+
+int kvmppc_enable_cap_large_decr(PowerPCCPU *cpu, int enable)
+{
+    return -1;
+}
+
+int kvmppc_has_cap_rpt_invalidate(void)
+{
+    return false;
+}
+
+bool kvmppc_supports_ail_3(void)
+{
+    return false;
+}
+
+int kvmppc_enable_hwrng(void)
+{
+    return -1;
+}
+
+PowerPCCPUClass *kvm_ppc_get_host_cpu_class(void)
+{
+    return NULL;
+}
+
+uint32_t kvm_ppc_host_compat_pvr(void)
+{
+    return 0;
+}
+
+void kvmppc_check_papr_resize_hpt(Error **errp)
+{
+}
+
+int kvmppc_resize_hpt_prepare(PowerPCCPU *cpu, target_ulong flags, int shift)
+{
+    return -ENOSYS;
+}
+
+int kvmppc_resize_hpt_commit(PowerPCCPU *cpu, target_ulong flags, int shift)
+{
+    return -ENOSYS;
+}
+
+bool kvmppc_pvr_workaround_required(PowerPCCPU *cpu)
+{
+    return false;
+}
+
+void kvmppc_do_eieio(void)
+{
+}
+
+void kvmppc_dcbst_range(PowerPCCPU *cpu, uint8_t *addr, int len)
+{
+}
+
+void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len)
+{
+}
+
+/*
+ * These functions should never actually be called without KVM support.
+ */
+void kvmppc_enable_h_rpt_invalidate(void)
+{
+    g_assert_not_reached();
+}
+
+uint64_t kvmppc_vrma_limit(unsigned int hash_shift)
+{
+    g_assert_not_reached();
+}
+
+void kvmppc_read_hptes(ppc_hash_pte64_t *hptes, hwaddr ptex, int n)
+{
+    g_assert_not_reached();
+}
+
+void kvmppc_write_hpte(hwaddr ptex, uint64_t pte0, uint64_t pte1)
+{
+    g_assert_not_reached();
+}
+
+int kvmppc_save_htab(QEMUFile *f, int fd, size_t bufsize, int64_t max_ns)
+{
+    g_assert_not_reached();
+}
+
+int kvmppc_load_htab_chunk(QEMUFile *f, int fd, uint32_t index,
+                           uint16_t n_valid, uint16_t n_invalid, Error **errp)
+{
+    g_assert_not_reached();
+}
+
+bool kvmppc_has_cap_fixup_hcalls(void)
+{
+    g_assert_not_reached();
+}
+
+int kvmppc_set_cap_dawr1(int enable)
+{
+    g_assert_not_reached();
+}
+
+int kvmppc_put_books_sregs(PowerPCCPU *cpu)
+{
+    g_assert_not_reached();
+}
+
+int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run)
+{
+    g_assert_not_reached();
+}
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index cd19f7a6fd..b1886fc76b 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -3103,3 +3103,26 @@ static void kvm_cpu_accel_register_types(void)
     type_register_static(&kvm_cpu_accel_type_info);
 }
 type_init(kvm_cpu_accel_register_types);
+
+void kvmppc_do_eieio(void)
+{
+    asm volatile("eieio" : : : "memory");
+}
+
+void kvmppc_dcbst_range(PowerPCCPU *cpu, uint8_t *addr, int len)
+{
+    uint8_t *p;
+
+    for (p = addr; p < addr + len; p += cpu->env.dcache_line_size) {
+        asm volatile("dcbst 0,%0" : : "r"(p) : "memory");
+    }
+}
+
+void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len)
+{
+    uint8_t *p;
+
+    for (p = addr; p < addr + len; p += cpu->env.icache_line_size) {
+        asm volatile("icbi 0,%0" : : "r"(p));
+    }
+}
diff --git a/target/ppc/kvm_ppc.h b/target/ppc/kvm_ppc.h
index 195dbaac5e..8ab820060d 100644
--- a/target/ppc/kvm_ppc.h
+++ b/target/ppc/kvm_ppc.h
@@ -17,8 +17,6 @@
 #error Cannot include kvm_ppc.h from user emulation
 #endif
 
-#ifdef CONFIG_KVM
-
 uint32_t kvmppc_get_tbfreq(void);
 uint64_t kvmppc_get_clockfreq(void);
 int kvmppc_get_hasidle(CPUPPCState *env);
@@ -95,389 +93,19 @@ void kvmppc_set_reg_tb_offset(PowerPCCPU *cpu, int64_t tb_offset);
 
 int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run);
 
+void kvmppc_do_eieio(void);
+
 #define kvmppc_eieio() \
     do {                                          \
         if (kvm_enabled()) {                          \
-            asm volatile("eieio" : : : "memory"); \
+            kvmppc_do_eieio();                    \
         } \
     } while (0)
 
 /* Store data cache blocks back to memory */
-static inline void kvmppc_dcbst_range(PowerPCCPU *cpu, uint8_t *addr, int len)
-{
-    uint8_t *p;
-
-    for (p = addr; p < addr + len; p += cpu->env.dcache_line_size) {
-        asm volatile("dcbst 0,%0" : : "r"(p) : "memory");
-    }
-}
+void kvmppc_dcbst_range(PowerPCCPU *cpu, uint8_t *addr, int len);
 
 /* Invalidate instruction cache blocks */
-static inline void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len)
-{
-    uint8_t *p;
-
-    for (p = addr; p < addr + len; p += cpu->env.icache_line_size) {
-        asm volatile("icbi 0,%0" : : "r"(p));
-    }
-}
-
-#else /* !CONFIG_KVM */
-
-static inline uint32_t kvmppc_get_tbfreq(void)
-{
-    return 0;
-}
-
-static inline uint64_t kvmppc_get_clockfreq(void)
-{
-    return 0;
-}
-
-static inline uint32_t kvmppc_get_vmx(void)
-{
-    return 0;
-}
-
-static inline uint32_t kvmppc_get_dfp(void)
-{
-    return 0;
-}
-
-static inline int kvmppc_get_hasidle(CPUPPCState *env)
-{
-    return 0;
-}
-
-static inline int kvmppc_get_hypercall(CPUPPCState *env,
-                                       uint8_t *buf, int buf_len)
-{
-    return -1;
-}
-
-static inline int kvmppc_set_interrupt(PowerPCCPU *cpu, int irq, int level)
-{
-    return -1;
-}
-
-static inline void kvmppc_enable_logical_ci_hcalls(void)
-{
-}
-
-static inline void kvmppc_enable_set_mode_hcall(void)
-{
-}
-
-static inline void kvmppc_enable_clear_ref_mod_hcalls(void)
-{
-}
-
-static inline void kvmppc_enable_h_page_init(void)
-{
-}
-
-static inline void kvmppc_enable_h_rpt_invalidate(void)
-{
-    g_assert_not_reached();
-}
-
-static inline void kvmppc_set_papr(PowerPCCPU *cpu)
-{
-}
-
-static inline int kvmppc_set_compat(PowerPCCPU *cpu, uint32_t compat_pvr)
-{
-    return 0;
-}
-
-static inline void kvmppc_set_mpic_proxy(PowerPCCPU *cpu, int mpic_proxy)
-{
-}
-
-static inline bool kvmppc_get_fwnmi(void)
-{
-    return false;
-}
-
-static inline int kvmppc_set_fwnmi(PowerPCCPU *cpu)
-{
-    return -1;
-}
-
-static inline int kvmppc_smt_threads(void)
-{
-    return 1;
-}
-
-static inline void kvmppc_error_append_smt_possible_hint(Error *const *errp)
-{
-}
-
-static inline int kvmppc_set_smt_threads(int smt)
-{
-    return 0;
-}
-
-static inline int kvmppc_or_tsr_bits(PowerPCCPU *cpu, uint32_t tsr_bits)
-{
-    return 0;
-}
-
-static inline int kvmppc_clear_tsr_bits(PowerPCCPU *cpu, uint32_t tsr_bits)
-{
-    return 0;
-}
-
-static inline int kvmppc_set_tcr(PowerPCCPU *cpu)
-{
-    return 0;
-}
-
-static inline int kvmppc_booke_watchdog_enable(PowerPCCPU *cpu)
-{
-    return -1;
-}
-
-static inline target_ulong kvmppc_configure_v3_mmu(PowerPCCPU *cpu,
-                                     bool radix, bool gtse,
-                                     uint64_t proc_tbl)
-{
-    return 0;
-}
-
-static inline void kvmppc_set_reg_ppc_online(PowerPCCPU *cpu,
-                                             unsigned int online)
-{
-}
-
-static inline void kvmppc_set_reg_tb_offset(PowerPCCPU *cpu, int64_t tb_offset)
-{
-}
-
-static inline bool kvmppc_spapr_use_multitce(void)
-{
-    return false;
-}
-
-static inline int kvmppc_spapr_enable_inkernel_multitce(void)
-{
-    return -1;
-}
-
-static inline void *kvmppc_create_spapr_tce(uint32_t liobn, uint32_t page_shift,
-                                            uint64_t bus_offset,
-                                            uint32_t nb_table,
-                                            int *pfd, bool need_vfio)
-{
-    return NULL;
-}
-
-static inline int kvmppc_remove_spapr_tce(void *table, int pfd,
-                                          uint32_t nb_table)
-{
-    return -1;
-}
-
-static inline int kvmppc_reset_htab(int shift_hint)
-{
-    return 0;
-}
-
-static inline uint64_t kvmppc_vrma_limit(unsigned int hash_shift)
-{
-    g_assert_not_reached();
-}
-
-static inline bool kvmppc_hpt_needs_host_contiguous_pages(void)
-{
-    return false;
-}
-
-static inline void kvm_check_mmu(PowerPCCPU *cpu, Error **errp)
-{
-}
-
-static inline bool kvmppc_has_cap_spapr_vfio(void)
-{
-    return false;
-}
-
-static inline void kvmppc_read_hptes(ppc_hash_pte64_t *hptes,
-                                     hwaddr ptex, int n)
-{
-    abort();
-}
-
-static inline void kvmppc_write_hpte(hwaddr ptex, uint64_t pte0, uint64_t pte1)
-{
-    abort();
-}
-
-static inline bool kvmppc_has_cap_epr(void)
-{
-    return false;
-}
-
-static inline int kvmppc_define_rtas_kernel_token(uint32_t token,
-                                                  const char *function)
-{
-    return -1;
-}
-
-static inline int kvmppc_get_htab_fd(bool write, uint64_t index, Error **errp)
-{
-    return -1;
-}
-
-static inline int kvmppc_save_htab(QEMUFile *f, int fd, size_t bufsize,
-                                   int64_t max_ns)
-{
-    abort();
-}
-
-static inline int kvmppc_load_htab_chunk(QEMUFile *f, int fd, uint32_t index,
-                                         uint16_t n_valid, uint16_t n_invalid,
-                                         Error **errp)
-{
-    abort();
-}
-
-static inline bool kvmppc_has_cap_fixup_hcalls(void)
-{
-    abort();
-}
-
-static inline bool kvmppc_has_cap_htm(void)
-{
-    return false;
-}
-
-static inline bool kvmppc_has_cap_mmu_radix(void)
-{
-    return false;
-}
-
-static inline bool kvmppc_has_cap_mmu_hash_v3(void)
-{
-    return false;
-}
-
-static inline bool kvmppc_has_cap_xive(void)
-{
-    return false;
-}
-
-static inline bool kvmppc_has_cap_dawr1(void)
-{
-    return false;
-}
-
-static inline int kvmppc_set_cap_dawr1(int enable)
-{
-    abort();
-}
-
-static inline int kvmppc_get_cap_safe_cache(void)
-{
-    return 0;
-}
-
-static inline int kvmppc_get_cap_safe_bounds_check(void)
-{
-    return 0;
-}
-
-static inline int kvmppc_get_cap_safe_indirect_branch(void)
-{
-    return 0;
-}
-
-static inline int kvmppc_get_cap_count_cache_flush_assist(void)
-{
-    return 0;
-}
-
-static inline bool kvmppc_has_cap_nested_kvm_hv(void)
-{
-    return false;
-}
-
-static inline int kvmppc_set_cap_nested_kvm_hv(int enable)
-{
-    return -1;
-}
-
-static inline int kvmppc_get_cap_large_decr(void)
-{
-    return 0;
-}
-
-static inline int kvmppc_enable_cap_large_decr(PowerPCCPU *cpu, int enable)
-{
-    return -1;
-}
-
-static inline int kvmppc_has_cap_rpt_invalidate(void)
-{
-    return false;
-}
-
-static inline bool kvmppc_supports_ail_3(void)
-{
-    return false;
-}
-
-static inline int kvmppc_enable_hwrng(void)
-{
-    return -1;
-}
-
-static inline int kvmppc_put_books_sregs(PowerPCCPU *cpu)
-{
-    abort();
-}
-
-static inline PowerPCCPUClass *kvm_ppc_get_host_cpu_class(void)
-{
-    return NULL;
-}
-
-static inline uint32_t kvm_ppc_host_compat_pvr(void)
-{
-    return 0;
-}
-
-static inline void kvmppc_check_papr_resize_hpt(Error **errp)
-{
-}
-
-static inline int kvmppc_resize_hpt_prepare(PowerPCCPU *cpu,
-                                            target_ulong flags, int shift)
-{
-    return -ENOSYS;
-}
-
-static inline int kvmppc_resize_hpt_commit(PowerPCCPU *cpu,
-                                           target_ulong flags, int shift)
-{
-    return -ENOSYS;
-}
-
-static inline bool kvmppc_pvr_workaround_required(PowerPCCPU *cpu)
-{
-    return false;
-}
-
-#define kvmppc_eieio() do { } while (0)
-
-static inline void kvmppc_dcbst_range(PowerPCCPU *cpu, uint8_t *addr, int len)
-{
-}
-
-static inline void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len)
-{
-}
-
-#endif  /* CONFIG_KVM */
+void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len);
 
 #endif /* KVM_PPC_H */
diff --git a/target/ppc/meson.build b/target/ppc/meson.build
index d4ebbaf0a1..e00b8995d8 100644
--- a/target/ppc/meson.build
+++ b/target/ppc/meson.build
@@ -51,7 +51,7 @@ ppc_system_ss.add(when: 'CONFIG_TCG', if_true: files(
 ), if_false: files(
   'tcg-stub.c',
 ))
-ppc_system_ss.add(when: 'CONFIG_KVM', if_true: files('kvm.c'))
+ppc_system_ss.add(when: 'CONFIG_KVM', if_true: files('kvm.c'), if_false: files('kvm-stub.c'))
 
 ppc_system_ss.add(when: 'TARGET_PPC64', if_true: files(
   'compat.c',
-- 
2.55.0


