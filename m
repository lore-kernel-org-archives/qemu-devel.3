Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02328606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4eB-0001xg-DS; Fri, 11 Dec 2026 12:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e8-0001q2-0m; Fri, 11 Dec 2026 12:43:04 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e5-00080n-FI; Fri, 11 Dec 2026 12:43:03 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 5406DC935F; Sat, 12 Dec 2026 02:42:59 +0900 (JST)
Message-ID: <e5875cea9b59c444f5087d3573874ba3c9b61818.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:07 +0900
Subject: [PATCH 03/10] target/ppc: Carry the 970's LPES from HID4 into the LPCR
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

The 970 has no LPCR.  Its LPES0 and LPES1, which decide which
interrupts set MSR[HV], are HID4 bits 0 and 57 (970MP User's Manual
2.1.2.2, HID4 Bit Functions).  Linux agrees: reg.h has HID4_LPES0 as
bit 0 and HID4_LPES1 as bit 57, and cpu_setup_ppc970.S clears bit 0
and sets bit 57 to ask for LPES = 01.  The 970FX User's Manual
contradicts itself here: its Table 2-9 names bit 0 lpes1 and bit 57
lpes0, while the description of bit 0 calls it "LPAR environment
selector bit [0]".  ppc_hash64_xlate() already says that "our special
variant of store_spr copies relevant fields into env->spr[SPR_LPCR]",
but there is no such variant and HID4 is a plain register.

Give the 970 an lpcr_mask of LPES0 and LPES1, so that pseries can set
them through ppc_store_lpcr() as it does for later CPUs, and copy the
two bits from HID4 when it is written.  Under a virtual hypervisor the
machine owns LPES, so a guest writing HID4 does not change them.  RMLR,
RMOR and LPID, which HID4 also holds, are not carried over.

HID4 becomes a hypervisor resource, as LPES must not be changed from
supervisor state.  The LPCR is not a registered SPR on the 970, so
CPU reset does not clear it along with HID4; clear it there.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/cpu.h        |  4 ++++
 target/ppc/cpu_init.c   | 19 +++++++++++++------
 target/ppc/helper.h     |  1 +
 target/ppc/mmu-hash64.c | 21 +++++++++++++++++++++
 target/ppc/spr_common.h |  1 +
 target/ppc/translate.c  |  6 ++++++
 6 files changed, 46 insertions(+), 6 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 762879910e..0223df9da3 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -2406,6 +2406,10 @@ void ppc_compat_add_property(Object *obj, const char *name,
 #define HID0_ENABLE_ATTN    PPC_BIT(31) /* POWER8 */
 #define HID0_POWER9_ENABLE_ATTN PPC_BIT(3)
 
+/* 970 HID4 bits, 970MP User's Manual 2.1.2.2 */
+#define HID4_970_LPES0      PPC_BIT(0)
+#define HID4_970_LPES1      PPC_BIT(57)
+
 /*****************************************************************************/
 /* PowerPC Instructions types definitions                                    */
 enum {
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903..870716e7d9 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -5413,14 +5413,13 @@ static void register_970_lpar_sprs(CPUPPCState *env)
 #if !defined(CONFIG_USER_ONLY)
     /*
      * PPC970: HID4 covers things later controlled by the LPCR and
-     * RMOR in later CPUs, but with a different encoding.  We only
-     * support the 970 in "Apple mode" which has all hypervisor
-     * facilities disabled by strapping, so we can basically just
-     * ignore it
+     * RMOR in later CPUs, but with a different encoding.  Only LPES
+     * is carried over into the LPCR; RMLR, RMOR and LPID are not.
      */
-    spr_register(env, SPR_970_HID4, "HID4",
+    spr_register_hv(env, SPR_970_HID4, "HID4",
                  SPR_NOACCESS, SPR_NOACCESS,
-                 &spr_read_generic, &spr_write_generic,
+                 SPR_NOACCESS, SPR_NOACCESS,
+                 &spr_read_generic, &spr_write_970_hid4,
                  0x00000000);
 #endif
 }
@@ -6014,6 +6013,7 @@ POWERPC_FAMILY(970)(ObjectClass *oc, const void *data)
                     (1ull << MSR_DR) |
                     (1ull << MSR_PMM) |
                     (1ull << MSR_RI);
+    pcc->lpcr_mask = LPCR_LPES0 | LPCR_LPES1;
     pcc->mmu_model = POWERPC_MMU_64B;
 #if !defined(CONFIG_USER_ONLY)
     pcc->hash64_opts = &ppc_hash64_opts_basic;
@@ -7343,6 +7343,13 @@ static void ppc_cpu_reset_hold(Object *obj, ResetType type)
         }
         env->spr[i] = spr->default_value;
     }
+    /*
+     * The 970 has no LPCR to register; the LPES it keeps in HID4 are
+     * copied into env->spr[SPR_LPCR], which the loop above skips.
+     */
+    if (!env->spr_cb[SPR_LPCR].name) {
+        env->spr[SPR_LPCR] = 0;
+    }
 
 #if defined(TARGET_PPC64)
     bhrb_reset_state(env);
diff --git a/target/ppc/helper.h b/target/ppc/helper.h
index 80d6616bab..761280405d 100644
--- a/target/ppc/helper.h
+++ b/target/ppc/helper.h
@@ -24,6 +24,7 @@ DEF_HELPER_1(RFSCV, void, env)
 DEF_HELPER_1(HRFID, void, env)
 DEF_HELPER_2(rfebb, void, env, tl)
 DEF_HELPER_2(store_lpcr, void, env, tl)
+DEF_HELPER_2(store_970_hid4, void, env, tl)
 DEF_HELPER_2(store_pcr, void, env, tl)
 DEF_HELPER_2(store_ciabr, void, env, tl)
 DEF_HELPER_2(store_dawr0, void, env, tl)
diff --git a/target/ppc/mmu-hash64.c b/target/ppc/mmu-hash64.c
index e5238f0c24..9c3c781ff1 100644
--- a/target/ppc/mmu-hash64.c
+++ b/target/ppc/mmu-hash64.c
@@ -1226,6 +1226,27 @@ void HELPER(store_lpcr)(CPUPPCState *env, target_ulong val)
 
     ppc_store_lpcr(cpu, val);
 }
+
+void HELPER(store_970_hid4)(CPUPPCState *env, target_ulong val)
+{
+    PowerPCCPU *cpu = env_archcpu(env);
+    target_ulong lpcr;
+
+    env->spr[SPR_970_HID4] = val;
+
+    /* Under a virtual hypervisor the machine owns LPES, not the guest */
+    if (cpu->vhyp) {
+        return;
+    }
+    lpcr = env->spr[SPR_LPCR] & ~(LPCR_LPES0 | LPCR_LPES1);
+    if (val & HID4_970_LPES0) {
+        lpcr |= LPCR_LPES0;
+    }
+    if (val & HID4_970_LPES1) {
+        lpcr |= LPCR_LPES1;
+    }
+    ppc_store_lpcr(cpu, lpcr);
+}
 #endif
 
 void ppc_hash64_init(PowerPCCPU *cpu)
diff --git a/target/ppc/spr_common.h b/target/ppc/spr_common.h
index 84c910c440..50745193b8 100644
--- a/target/ppc/spr_common.h
+++ b/target/ppc/spr_common.h
@@ -206,6 +206,7 @@ void spr_write_hmer(DisasContext *ctx, int sprn, int gprn);
 void spr_read_tfmr(DisasContext *ctx, int gprn, int sprn);
 void spr_write_tfmr(DisasContext *ctx, int sprn, int gprn);
 void spr_write_lpcr(DisasContext *ctx, int sprn, int gprn);
+void spr_write_970_hid4(DisasContext *ctx, int sprn, int gprn);
 void spr_read_pmsr(DisasContext *ctx, int gprn, int sprn);
 void spr_write_pmcr(DisasContext *ctx, int sprn, int gprn);
 void spr_read_dexcr_ureg(DisasContext *ctx, int gprn, int sprn);
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index dccae25bb4..195d587e8a 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -1355,6 +1355,12 @@ void spr_write_lpcr(DisasContext *ctx, int sprn, int gprn)
     gen_helper_store_lpcr(tcg_env, cpu_gpr[gprn]);
 }
 
+void spr_write_970_hid4(DisasContext *ctx, int sprn, int gprn)
+{
+    translator_io_start(&ctx->base);
+    gen_helper_store_970_hid4(tcg_env, cpu_gpr[gprn]);
+}
+
 void spr_read_pmsr(DisasContext *ctx, int gprn, int sprn)
 {
     translator_io_start(&ctx->base);
-- 
2.54.0 (Apple Git-157)


