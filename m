Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBC1606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4e9-0001sY-LO; Fri, 11 Dec 2026 12:43:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e5-0001jn-Cy; Fri, 11 Dec 2026 12:43:03 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e3-0007oe-1q; Fri, 11 Dec 2026 12:43:00 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 3E80FC9311; Sat, 12 Dec 2026 02:42:57 +0900 (JST)
Message-ID: <15bd6319bc96e6c92af84c480527965ba1099eff.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:06 +0900
Subject: [PATCH 02/10] target/ppc: Take the 970's External interrupt as Power
 ISA 2.02 has it
To: qemu-ppc@nongnu.org
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, zakinko@snowrabbit.org
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Power ISA 2.02 Book III 5.5.7 saves the state of an External interrupt
in SRR0 and SRR1, and takes it only when MSR[EE] is set; LPES0=0 only
makes it set MSR[HV] (Figure 35).  Saving it in HSRR0 and HSRR1, and
taking it with EE clear when LPES0=0 and the CPU is not in hypervisor
state, came with 2.06 (6.5.7.1), which QEMU follows for every server
CPU.

The 970 and the POWER5+, which share POWERPC_EXCP_970, have not reached
this path so far, as without MSR[HV] has_hv_mode is false.  Follow 2.02
for them before they get the bit.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/excp_helper.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 76ac41e964..1a798b29d0 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -1490,6 +1490,13 @@ static void powerpc_excp_books(PowerPCCPU *cpu, int excp)
         lpes0 = !!(env->spr[SPR_LPCR] & LPCR_LPES0);
         if (!lpes0) {
             new_msr |= (target_ulong)MSR_HVB;
+            /*
+             * Power ISA 2.02 Book III 5.5.7 saves the state in SRR0/1
+             * whatever LPES0 is; HSRR0/1 came with 2.06.
+             */
+            if (env->excp_model == POWERPC_EXCP_970) {
+                break;
+            }
             new_msr |= env->msr & ((target_ulong)1 << MSR_RI);
             srr0 = SPR_HSRR0;
             srr1 = SPR_HSRR1;
@@ -2224,10 +2231,13 @@ static int ppc_next_unmasked_interrupt(CPUPPCState *env)
     if (pending_interrupts & PPC_INTERRUPT_EXT) {
         bool lpes0 = !!(lpcr & LPCR_LPES0);
         bool heic = !!(lpcr & LPCR_HEIC);
+        /* Power ISA 2.02 Book III 5.5.7 gates it on MSR[EE] alone */
+        bool ee_only = env->excp_model == POWERPC_EXCP_970;
         /* HEIC blocks delivery to the hypervisor */
         if ((async_deliver && !(heic && FIELD_EX64_HV(env->msr) &&
             !FIELD_EX64(env->msr, MSR, PR))) ||
-            (env->has_hv_mode && !FIELD_EX64_HV(env->msr) && !lpes0)) {
+            (env->has_hv_mode && !ee_only &&
+             !FIELD_EX64_HV(env->msr) && !lpes0)) {
             return PPC_INTERRUPT_EXT;
         }
     }
-- 
2.54.0 (Apple Git-157)


