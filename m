Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05596606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4eg-0002PL-75; Fri, 11 Dec 2026 12:43:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eG-00027c-S7; Fri, 11 Dec 2026 12:43:12 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eE-0008JE-SP; Fri, 11 Dec 2026 12:43:12 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id C330DC9377; Sat, 12 Dec 2026 02:43:09 +0900 (JST)
Message-ID: <8bfb6917acd9d1c28784c80a6e9d65e6baec3d05.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:12 +0900
Subject: [PATCH 08/10] target/ppc: Give POWER7 its MSR[HV]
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

POWER7 leaves MSR[HV] out of its msr_mask while QEMU gives it an LPCR,
an HDEC and the hypervisor SPRs of register_book3s_ids_sprs(), which
mean nothing without the bit.  'sc 1' outside a virtual hypervisor
sets MSR[HV] in the new MSR and powerpc_set_excp_state() asserts, as
it did on the 970.

Add HV to the mask.  This changes TCG pseries guests on POWER7: a
virtual hypervisor clears HV from the mask, but has_hv_mode is now
true, and hreg_compute_hflags() gives HFLAGS_HV only to a CPU without
hypervisor mode or in hypervisor state.  The guest CPU no longer runs
with HFLAGS_HV, so the SPRs registered with spr_register_hv(), such as
the LPCR, SDR1 and the time base write registers, and the instructions
behind CHK_HV, such as tlbsync, are no longer available to it.  That
is how a POWER8 pseries guest already runs.

The test runs 'sc 1' on POWER7 as well.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/cpu_init.c     | 1 +
 tests/qtest/ppc-hv-test.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 8c0a372283..d091da80fc 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6204,6 +6204,7 @@ POWERPC_FAMILY(POWER7)(ObjectClass *oc, const void *data)
                         PPC2_FP_TST_ISA206 | PPC2_FP_CVT_S64 |
                         PPC2_PM_ISA206 | PPC2_MEM_LWSYNC | PPC2_BCDA_ISA206;
     pcc->msr_mask = (1ull << MSR_SF) |
+                    (1ull << MSR_HV) |
                     (1ull << MSR_VR) |
                     (1ull << MSR_VSX) |
                     (1ull << MSR_EE) |
diff --git a/tests/qtest/ppc-hv-test.c b/tests/qtest/ppc-hv-test.c
index 4ace8cad06..ff2a459003 100644
--- a/tests/qtest/ppc-hv-test.c
+++ b/tests/qtest/ppc-hv-test.c
@@ -30,6 +30,7 @@ static const struct {
 } cpus[] = {
     { "970", false },
     { "power5+", false },
+    { "power7", true },
 };
 
 static const uint8_t prog_sc1[PROG_SIZE] = {
-- 
2.54.0 (Apple Git-157)


