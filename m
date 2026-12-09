Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F40606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:07:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbM47-0007je-Az; Wed, 09 Dec 2026 13:06:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xbM44-0007jM-0i; Wed, 09 Dec 2026 13:06:52 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xbM42-0004JI-0h; Wed, 09 Dec 2026 13:06:51 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id E970BC92FE; Thu, 10 Dec 2026 03:06:46 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] hw/ppc/spapr: Match the CAS PVR list terminator as PAPR
 requires
Date: Thu, 10 Dec 2026 01:57:26 +0900
Message-ID: <1796835446.2.cas-v2@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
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

cas_check_pvr() stops at the first entry whose value has bits outside
its mask, before comparing that entry with the processor's PVR.  PAPR
has the PVR list processed "until either a List-entry allows the
process to continue, or the Terminator-list-entry has been processed",
and both of its "List-entry values of special interest", 0x00000000
0xFFFFFFFF ("matches any PVR value") and 0xFF000000 0x0FFFFFFF, are
terminators (B.6.2.3 in PAPR v10.60; the same text is in B.5.2.3 of
LoPAR 2.9 and B.6.2.3 of LoPAPR 1.1).  The terminator takes part in
the match like any other entry.

The check came after the comparison until commit 152ef803ceb1
("pseries: Rewrite CAS PVR compatibility logic") moved it in front.
That commit describes a change in how the compatibility mode is
chosen, not this one.

A client whose only entry for the processor is the terminator gets
"Couldn't negotiate a suitable PVR during CAS" today, and CAS returns
H_HARDWARE before the option vectors are parsed.  The ofwboot of an
out-of-tree NetBSD pseries port ends its list with 0xffff0000
0x0080ffff to cover Power10.  On -cpu power10 its request for XIVE in
vector 5 is ignored this way, and the guest stays on XICS.

Compare the entry first, and only then stop at a terminator.

Linux ends its list with a logical PVR that doubles as the terminator:
0xfffffffe 0x0f000001 (2.04 and earlier) in v6.1, and 0xfffffffd
0x0f000002 (2.05) now.  That entry now counts towards best_compat too.
Linux lists higher levels before it, so unless max-cpu-compat rules
those out the result does not change: with a Debian 6.1 kernel,
explicit_match and best_compat came out the same before and after
on POWER8, POWER9 and Power10.

Fixes: 152ef803ceb1 ("pseries: Rewrite CAS PVR compatibility logic")
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2, after Amit Machhiwal's review:
- The comment at the terminator check is Amit's wording.
- The commit message names the out-of-tree port, says what is lost
  (H_HARDWARE, so the XIVE request is ignored), and says what the
  change does to Linux's list.

v1: https://lore.kernel.org/qemu-devel/20261028194120.C7B72C9296@bambi.snowrabbit.org/

Tested under TCG on master 3c061218fc with -cpu power10 and the port's
ofwboot: CAS succeeds with new=0xf000006 by default and new=0xf000005
with max-cpu-compat=power9, and the kernel takes XIVE in both.  It
applies to current master as well.

 hw/ppc/spapr_hcall.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/hw/ppc/spapr_hcall.c b/hw/ppc/spapr_hcall.c
index 708902934c..22a8ec9f58 100644
--- a/hw/ppc/spapr_hcall.c
+++ b/hw/ppc/spapr_hcall.c
@@ -1151,10 +1151,6 @@ static uint32_t cas_check_pvr(PowerPCCPU *cpu, uint32_t max_compat,
         pvr = ldl_be_phys(&address_space_memory, *addr + 4);
         *addr += 8;
 
-        if (~pvr_mask & pvr) {
-            break; /* Terminator record */
-        }
-
         if ((cpu->env.spr[SPR_PVR] & pvr_mask) == (pvr & pvr_mask)) {
             explicit_match = true;
         } else {
@@ -1162,6 +1158,14 @@ static uint32_t cas_check_pvr(PowerPCCPU *cpu, uint32_t max_compat,
                 best_compat = pvr;
             }
         }
+
+        if (~pvr_mask & pvr) {
+            /*
+             * Terminator record: matched above like any other entry and
+             * acts as the end of the PVR list marker.
+             */
+            break;
+        }
     }
 
     if (explicit_match && kvm_enabled()) {
-- 
2.54.0 (Apple Git-157)


