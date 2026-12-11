Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB38606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:46:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4fh-00044L-CZ; Fri, 11 Dec 2026 12:44:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4ep-0002kN-M6; Fri, 11 Dec 2026 12:43:48 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4en-0002sy-4Y; Fri, 11 Dec 2026 12:43:47 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 51D96C9389; Sat, 12 Dec 2026 02:43:22 +0900 (JST)
Message-ID: <563d5079b6c27d857aa56a4b12ccad632e4381b2.1797010864.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010864.git.zakinko@snowrabbit.org>
References: <cover.1797010864.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:18 +0900
Subject: [PATCH 3/3] target/ppc: Flush the TLB when mtsr changes a 64-bit
 bridge segment
To: qemu-ppc@nongnu.org
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, zakinko@snowrabbit.org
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

Power ISA 2.02 Book III chapter 7 asks for context synchronisation
around mtsr and mtsrin, before and after them for data access (Table
1) and after them for instruction fetch (Table 2), and for no slbie:
the slbie that note 13 requires applies to slbmte.  On a CPU with an
SLB, mtsr goes through ppc_store_slb(), which leaves QEMU's TLB alone,
so after mtsr and isync a load through that segment still reads the
page the old VSID mapped.

Ask for a local flush when the entry changes, as slbie does, so that
the next isync drops the old translations.  The test reads segment 1
through one VSID, moves it to a second VSID with mtsr between two
isyncs, and checks that the next load reads the second VSID's page.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/mmu_helper.c          |  9 +++++
 tests/qtest/ppc-bridge-sr-test.c | 68 ++++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 54e815740b..ff3c4dd56c 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -366,6 +366,15 @@ void HELPER(store_sr)(CPUPPCState *env, target_ulong srnum, target_ulong value)
         vsid = (value & 0x7ffffff) << SLB_VSID_SHIFT;
         vsid |= ((value >> 27) & 0xf) << 8;
 
+        /*
+         * Power ISA 2.02 Book III chapter 7 asks for no slbie around
+         * mtsr, only context synchronisation: before and after it for
+         * data access (Table 1), after it for instruction fetch (Table
+         * 2).  So the old translations of the segment go here.
+         */
+        if (env->slb[srnum].esid != esid || env->slb[srnum].vsid != vsid) {
+            env->tlb_need_flush |= TLB_NEED_LOCAL_FLUSH;
+        }
         ppc_store_slb(cpu, srnum, esid, vsid);
     } else
 #endif
diff --git a/tests/qtest/ppc-bridge-sr-test.c b/tests/qtest/ppc-bridge-sr-test.c
index e4aae4fbd8..47ab34ffde 100644
--- a/tests/qtest/ppc-bridge-sr-test.c
+++ b/tests/qtest/ppc-bridge-sr-test.c
@@ -8,6 +8,9 @@
  * at 0 of a machine with no firmware and started there; 'sc 1' takes it
  * to 0xc00 in hypervisor state, where it switches to 32-bit mode, runs
  * the test and stores 0x1234 at DONE when it has stored its results.
+ *
+ * Hypervisor state is needed for SDR1, which is a hypervisor resource
+ * on a CPU with MSR[HV].
  */
 
 #include "qemu/osdep.h"
@@ -73,6 +76,54 @@ static const uint32_t prog_mfsr[] = {
     0x91e01000,     /* stw r15,0x1000(0) */
 };
 
+/*
+ * Segment 1 is read through VSID_A, moved to VSID_B with mtsr and read
+ * again.  The hash table has one 4 KB page for each VSID.
+ */
+#define HTAB        0x40000     /* SDR1 HTABORG, HTABSIZE 0: 256 KB */
+#define PAGE_A      0x20000
+#define PAGE_B      0x21000
+#define VSID_A      0x123
+#define VSID_B      0x456
+
+static const uint32_t prog_flush[] = {
+    0x38000000,     /* li r0,0 */
+    0x7c000164,     /* mtmsrd r0 */
+    0x4c00012c,     /* isync */
+    0x3c600004,     /* lis r3,4 */
+    0x7c7903a6,     /* mtsdr1 r3 */
+    0x38800123,     /* li r4,0x123 */
+    0x7c8101a4,     /* mtsr 1,r4 */
+    0x38a00010,     /* li r5,0x10 */
+    0x7ca00164,     /* mtmsrd r5 */
+    0x4c00012c,     /* isync */
+    0x3cc01000,     /* lis r6,0x1000 */
+    0x80e60000,     /* lwz r7,0(r6) */
+    0x39000456,     /* li r8,0x456 */
+    0x4c00012c,     /* isync */
+    0x7d0101a4,     /* mtsr 1,r8 */
+    0x4c00012c,     /* isync */
+    0x81260000,     /* lwz r9,0(r6) */
+    0x7c000164,     /* mtmsrd r0 */
+    0x4c00012c,     /* isync */
+    0x90e01000,     /* stw r7,0x1000(0) */
+    0x91201004,     /* stw r9,0x1004(0) */
+};
+
+/*
+ * Power ISA 2.02 Book III 4.5.3: for a 4 KB page the primary hash is
+ * the low 39 bits of the VSID XORed with the 16-bit page index, and
+ * HTABSIZE 0 takes its low 11 bits as the PTEG index.  Figure 23: the
+ * AVPN is the VSID followed by EA bits 36:40 (zero here).
+ */
+static void put_pte(uint8_t *mem, uint64_t vsid, uint64_t ra)
+{
+    uint32_t pteg = HTAB + (vsid & 0x7ff) * 128;
+
+    stq_be_p(mem + pteg, (vsid << 12) | 1);          /* AVPN, V */
+    stq_be_p(mem + pteg + 8, ra | 0x180 | 2);        /* R, C, PP=RW */
+}
+
 static void put_insns(uint8_t *mem, uint32_t addr, const uint32_t *insns,
                       size_t n)
 {
@@ -130,6 +181,22 @@ static void test_mfsr(void)
     qtest_quit(qts);
 }
 
+static void test_flush(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts;
+
+    put_pte(mem, VSID_A, PAGE_A);
+    put_pte(mem, VSID_B, PAGE_B);
+    stl_be_p(mem + PAGE_A, 0x1111);
+    stl_be_p(mem + PAGE_B, 0x2222);
+
+    qts = run_prog(mem, prog_flush, ARRAY_SIZE(prog_flush));
+    g_assert_cmphex(qtest_readl(qts, RESULT), ==, 0x1111);
+    g_assert_cmphex(qtest_readl(qts, RESULT + 4), ==, 0x2222);
+    qtest_quit(qts);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -137,6 +204,7 @@ int main(int argc, char **argv)
     if (qtest_has_accel("tcg") && qtest_has_cpu_model("970")) {
         qtest_add_func("/ppc/bridge/mtsr", test_mtsr);
         qtest_add_func("/ppc/bridge/mfsr", test_mfsr);
+        qtest_add_func("/ppc/bridge/flush", test_flush);
     }
 
     return g_test_run();
-- 
2.54.0 (Apple Git-157)


