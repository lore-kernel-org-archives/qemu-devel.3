Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38224606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:20:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5Q4-000254-K2; Tue, 08 Dec 2026 19:20:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xb5Q3-00024U-HA; Tue, 08 Dec 2026 19:20:27 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xb5Q1-0000c8-0q; Tue, 08 Dec 2026 19:20:27 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 4E786C92FC; Wed,  9 Dec 2026 09:20:23 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Aniket Sahu <asahu1x@linux.ibm.com>,
 ritesh.list@gmail.com, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] hw/ppc/spapr: Implement H_CLEAR_MOD and H_CLEAR_REF for TCG
Date: Wed, 09 Dec 2026 09:19:35 +0900
Message-ID: <1796775575.46937.2.hclear-v2@snowrabbit.org>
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

The pseries machine advertises hcall-pft, and PAPR makes H_CLEAR_MOD
and H_CLEAR_REF mandatory parts of that function set (14.5.4.1.4 and
14.5.4.1.5 in PAPR v10.60).  Under KVM they are turned on with
kvmppc_enable_clear_ref_mod_hcalls(), but the TCG MMU never registered
them, so a guest gets H_FUNCTION.

Implement both.  They return the second doubleword of the PTE as it
was and clear C or R.  C is cleared with the general PTE update
sequence that h_protect() uses.  R is cleared with the shorter
"Resetting the Reference Bit" sequence instead (Power ISA 2.07 Book
III-S 5.10.1.2), which leaves V set and stores only the byte R is in,
so a C that another vCPU sets meanwhile is kept.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2, after Chinmay Rath's review:
- H_CLEAR_REF stores only the byte R is in, then marks the entry
  with HPTE64_V_HPTE_DIRTY.  v1 wrote the whole doubleword back and
  could lose a C set by another vCPU.
- One routine for each hcall, h_clear_mod() and h_clear_ref().
- The comment says that ZeroOnTarget is ignored.
- Against master 3c061218fc.

v1: https://lore.kernel.org/qemu-devel/179506024552.1941.3792670534300160146@snowrabbit.org/

I have not carried Aniket's Tested-by, because the H_CLEAR_REF path he
tested has changed.

Tested with a NetBSD pseries kernel I am working on, under TCG with
-cpu power9 and power10 and -smp 2.  It boots multi-user from disk and
runs an xz round trip.  With -m 1024 the kernel never asks to clear an
R that is set, so I also ran it with -m 256 and a process that uses up
the memory.  Then I migrated it to a second qemu over a unix socket
while that process was running; the guest carried on at the
destination, and xz round trips under the same memory pressure passed
there.

On power9 I repeated the migration with a debug build that reads the
PTE back after the stores.  It saw more than 45000 calls that found R
set on the source, 18839 of the first 45000 on an entry the migration
had already marked clean, and more than 25000 on the destination.
Each cleared R, left the entry marked dirty, and left the rest of both
doublewords, C included, as it was read.

Not tested: the branch for a hash table kept by KVM (no spapr->htab),
which is the v1 code.

 hw/ppc/spapr_vhyp_mmu.c | 90 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/hw/ppc/spapr_vhyp_mmu.c b/hw/ppc/spapr_vhyp_mmu.c
index 9cc3aeb2a2..498f105dcd 100644
--- a/hw/ppc/spapr_vhyp_mmu.c
+++ b/hw/ppc/spapr_vhyp_mmu.c
@@ -266,6 +266,94 @@ static target_ulong h_protect(PowerPCCPU *cpu, SpaprMachineState *spapr,
     return H_SUCCESS;
 }
 
+/*
+ * PAPR v10.60 14.5.4.1.4.  ZeroOnTarget, the one flag it takes, asks for
+ * the page to be zeroed on the target of a partition migration; it is
+ * ignored.
+ */
+static target_ulong h_clear_mod(PowerPCCPU *cpu, SpaprMachineState *spapr,
+                                target_ulong opcode, target_ulong *args)
+{
+    CPUPPCState *env = &cpu->env;
+    target_ulong ptex = args[1];
+    const ppc_hash_pte64_t *hptes;
+    target_ulong v, r;
+
+    if (!ppc_hash64_valid_ptex(cpu, ptex)) {
+        return H_PARAMETER;
+    }
+
+    hptes = ppc_hash64_map_hptes(cpu, ptex, 1);
+    v = ppc_hash64_hpte0(cpu, hptes, 0);
+    r = ppc_hash64_hpte1(cpu, hptes, 0);
+    ppc_hash64_unmap_hptes(cpu, hptes, ptex, 1);
+
+    if ((v & HPTE64_V_VALID) == 0) {
+        return H_NOT_FOUND;
+    }
+
+    args[0] = r;
+    if ((r & HPTE64_R_C) == 0) {
+        return H_SUCCESS;
+    }
+
+    spapr_store_hpte(cpu, ptex,
+                     (v & ~HPTE64_V_VALID) | HPTE64_V_HPTE_DIRTY, 0);
+    ppc_hash64_tlb_flush_hpte(cpu, ptex, v, r);
+    check_tlb_flush(env, true);
+    /* Don't need a memory barrier, due to qemu's global lock */
+    spapr_store_hpte(cpu, ptex, v | HPTE64_V_HPTE_DIRTY, r & ~HPTE64_R_C);
+    return H_SUCCESS;
+}
+
+/* PAPR v10.60 14.5.4.1.5.  ZeroOnTarget is ignored, as in h_clear_mod(). */
+static target_ulong h_clear_ref(PowerPCCPU *cpu, SpaprMachineState *spapr,
+                                target_ulong opcode, target_ulong *args)
+{
+    CPUPPCState *env = &cpu->env;
+    target_ulong ptex = args[1];
+    const ppc_hash_pte64_t *hptes;
+    target_ulong v, r;
+
+    if (!ppc_hash64_valid_ptex(cpu, ptex)) {
+        return H_PARAMETER;
+    }
+
+    hptes = ppc_hash64_map_hptes(cpu, ptex, 1);
+    v = ppc_hash64_hpte0(cpu, hptes, 0);
+    r = ppc_hash64_hpte1(cpu, hptes, 0);
+    ppc_hash64_unmap_hptes(cpu, hptes, ptex, 1);
+
+    if ((v & HPTE64_V_VALID) == 0) {
+        return H_NOT_FOUND;
+    }
+
+    args[0] = r;
+    if ((r & HPTE64_R_R) == 0) {
+        return H_SUCCESS;
+    }
+
+    /*
+     * Power ISA 2.07 Book III-S 5.10.1.2, Resetting the Reference Bit:
+     * store only the byte R is in.  Another vCPU can set C in the byte
+     * after it at any time, and writing the doubleword back would lose
+     * that.  Then mark the entry for migration, as spapr_store_hpte()'s
+     * callers do.
+     */
+    if (spapr->htab) {
+        void *hpte = spapr->htab + ptex * HASH_PTE_SIZE_64;
+
+        stb_p(hpte + HPTE64_DW1_R, (r >> 8) & 0xfe);
+        stq_p(hpte, v | HPTE64_V_HPTE_DIRTY);
+    } else {
+        spapr_store_hpte(cpu, ptex, v | HPTE64_V_HPTE_DIRTY,
+                         r & ~HPTE64_R_R);
+    }
+    ppc_hash64_tlb_flush_hpte(cpu, ptex, v, r);
+    check_tlb_flush(env, true);
+    return H_SUCCESS;
+}
+
 static target_ulong h_read(PowerPCCPU *cpu, SpaprMachineState *spapr,
                            target_ulong opcode, target_ulong *args)
 {
@@ -602,6 +690,8 @@ static void hypercall_register_types(void)
     spapr_register_hypercall(H_REMOVE, h_remove);
     spapr_register_hypercall(H_PROTECT, h_protect);
     spapr_register_hypercall(H_READ, h_read);
+    spapr_register_hypercall(H_CLEAR_MOD, h_clear_mod);
+    spapr_register_hypercall(H_CLEAR_REF, h_clear_ref);
 
     /* hcall-bulk */
     spapr_register_hypercall(H_BULK_REMOVE, h_bulk_remove);
-- 
2.54.0 (Apple Git-157)


