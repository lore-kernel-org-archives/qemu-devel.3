Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2943606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4e9-0001sQ-IP; Fri, 11 Dec 2026 12:43:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e5-0001jl-Cs; Fri, 11 Dec 2026 12:43:03 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e1-0007cL-II; Fri, 11 Dec 2026 12:42:59 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 295BDC92FE; Sat, 12 Dec 2026 02:42:55 +0900 (JST)
Message-ID: <cc20aaf4740f517954aa2f09e3f68b2949ce2a98.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:05 +0900
Subject: [PATCH 01/10] target/ppc: Clear MSR[LE] on hypervisor interrupts
 before POWER8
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

ppc_interrupts_little_endian() takes the endianness of an interrupt
that sets MSR[HV] from HID0_HILE on every CPU before ISA v3.0, but that
bit is a POWER8 one.  Power ISA 2.02 Book III 5.5 (Figure 35) has such
an interrupt clear MSR[LE].  2.06 copies LE from a HILE bit whose
location it leaves to the implementation, and no POWER7 document at
hand says where it is.  On the 970, HID0 bit 19 is ext_tb_en (970FX
User's Manual 2.1.3.2).

Only POWER8 and later have reached this path so far, being the only
server CPUs with MSR[HV] in their msr_mask.  Use HILE from ISA 2.07 on
and clear LE before it, ahead of giving the older CPUs their HV bit.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/cpu.h | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 0f44096bad..762879910e 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -3059,8 +3059,16 @@ static inline bool ppc_interrupts_little_endian(const PowerPCCPU *cpu, bool hv)
     if (hv && env->has_hv_mode) {
         if (is_isa300(pcc)) {
             ile = !!(env->spr[SPR_HID0] & HID0_POWER9_HILE);
-        } else {
+        } else if (pcc->insns_flags2 & PPC2_ISA207) {
             ile = !!(env->spr[SPR_HID0] & HID0_HILE);
+        } else {
+            /*
+             * Power ISA 2.02 Book III 5.5 has an interrupt that sets
+             * MSR[HV] clear MSR[LE].  2.06 copies LE from HILE, whose
+             * location is implementation-dependent and not documented
+             * for POWER7; HID0 bit 19 is something else on the 970.
+             */
+            ile = false;
         }
 
     } else if (pcc->lpcr_mask & LPCR_ILE) {
-- 
2.54.0 (Apple Git-157)


