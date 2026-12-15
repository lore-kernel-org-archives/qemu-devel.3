Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB98606A32E
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XiVFjAcL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVFd-00083L-Ve; Tue, 15 Dec 2026 11:19:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFb-00081g-8Q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:39 -0500
Received: from out-16.mta0.migadu.com ([2001:41d0:1004:224b::10]
 helo=mta0.migadu.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFY-0005kv-ND
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:38 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=EbJVS2Q9tFUUidOh89sgqXtRXwtKu2JhUE6TbQxxRKY=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797351571; v=1; x=1797956371;
 b=XiVFjAcLXmpwmRJUXSHPaIcK+xtSz6Daov4QE09X9P5LtggbdFSUgPaOUI4i3S3BfnUrhgje
 VRdMudcKPqAbGobE0wgixo7MNIaJPMdgIQw7LbYcNN9TR4JOyASrauRw+dxlFu6U/zUbe4LAs1m
 dQNoTIleKc5YGN9JY9DwZWUE=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id 450b93f2d037495c;
 Tue, 15 Dec 2026 16:19:31 +0000
X-Mizu-Trace-ID: 450b93f2d037495c
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Subject: [PATCH 1/2] hw/intc/arm_gicv3_cpuif: Record the active priority at
 the minimum BPR
Date: Tue, 15 Dec 2026 16:19:29 +0000
Message-ID: <20261215161930.243705-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215161930.243705-1-fuad.tabba@linux.dev>
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:1004:224b::10;
 envelope-from=fuad.tabba@linux.dev; helo=mta0.migadu.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an interrupt is acknowledged, QEMU sets the bit in the Active
Priority Registers for the interrupt's priority masked with the current
binary point. The GICv3 architecture specification defines ICC_RPR_EL1
and ICV_RPR_EL1 as "the group priority as if the BPR for the current
Exception level and Security state was set to the minimum value of
BPR".

A guest that sets BPR above its minimum and acknowledges an interrupt
can therefore read a higher priority from ICC_RPR_EL1 than the
interrupt's. QEMU can also fail to signal a pending interrupt of higher
priority than the active one, if the pending interrupt's group has a
lower binary point than the one the active interrupt was acknowledged
with.

Set the bit for the priority at the minimum binary point.
icv_eoir_write() compares the dropped priority with the priority in the
list register, which it masks with the current binary point. Mask it
with the minimum binary point instead.

Reported-by: Xuheng Li <xuheng@cs.columbia.edu>
Fixes: 227a8653669a ("hw/intc/arm_gicv3: Add IRQ handling CPU interface registers")
Fixes: b3b48f529fe8 ("hw/intc/arm_gicv3: Implement ICV_ registers EOIR and IAR")
Fixes: c3f21b065a41 ("hw/intc/arm_gicv3_cpuif: Support vLPIs")
Cc: qemu-stable@nongnu.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 hw/intc/arm_gicv3_cpuif.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 02e1e7c254..c43faa9715 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -769,8 +769,7 @@ static void icv_activate_irq(GICv3CPUState *cs, int idx, int grp)
      * by moving it from Pending to Active state, and update the
      * Active Priority Registers.
      */
-    uint32_t mask = icv_gprio_mask(cs, grp);
-    int prio = ich_lr_prio(cs->ich_lr_el2[idx]) & mask;
+    int prio = ich_lr_prio(cs->ich_lr_el2[idx]);
     bool nmi = cs->ich_lr_el2[idx] & ICH_LR_EL2_NMI;
     int aprbit = prio >> (8 - cs->vprebits);
     int regno = aprbit / 32;
@@ -788,8 +787,7 @@ static void icv_activate_irq(GICv3CPUState *cs, int idx, int grp)
 
 static void icv_activate_vlpi(GICv3CPUState *cs)
 {
-    uint32_t mask = icv_gprio_mask(cs, cs->hppvlpi.grp);
-    int prio = cs->hppvlpi.prio & mask;
+    int prio = cs->hppvlpi.prio;
     int aprbit = prio >> (8 - cs->vprebits);
     int regno = aprbit / 32;
     int regbit = aprbit % 32;
@@ -1161,8 +1159,7 @@ static void icc_activate_irq(GICv3CPUState *cs, int irq)
     /* Move the interrupt from the Pending state to Active, and update
      * the Active Priority Registers
      */
-    uint32_t mask = icc_gprio_mask(cs, cs->hppi.grp);
-    int prio = cs->hppi.prio & mask;
+    int prio = cs->hppi.prio;
     int aprbit = prio >> (8 - cs->prebits);
     int regno = aprbit / 32;
     int regbit = aprbit % 32;
@@ -1626,7 +1623,7 @@ static void icv_eoir_write(CPUARMState *env, const ARMCPRegInfo *ri,
     } else {
         uint64_t lr = cs->ich_lr_el2[idx];
         int thisgrp = (lr & ICH_LR_EL2_GROUP) ? GICV3_G1NS : GICV3_G0;
-        int lr_gprio = ich_lr_prio(lr) & icv_gprio_mask(cs, grp);
+        int lr_gprio = ich_lr_prio(lr) & (~0U << (icv_min_vbpr(cs) + 1));
         bool thisnmi = lr & ICH_LR_EL2_NMI;
 
         if (thisgrp == grp && (lr_gprio == dropprio || (thisnmi & nmi))) {
-- 
2.47.3


