Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C4606A33E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:46:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4fN-0003fG-6W; Fri, 11 Dec 2026 12:44:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4el-0002ez-Gy; Fri, 11 Dec 2026 12:43:46 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4ej-0001L7-92; Fri, 11 Dec 2026 12:43:43 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 3C128C9387; Sat, 12 Dec 2026 02:43:20 +0900 (JST)
Message-ID: <964bddf7451e415842fb9fd7e5a3f45159c8d687.1797010864.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010864.git.zakinko@snowrabbit.org>
References: <cover.1797010864.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:17 +0900
Subject: [PATCH 2/3] target/ppc: Read the 64-bit bridge's segment registers
 with mfsr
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

On a CPU with an SLB, helper_load_sr() returns 0 under an "XXX"
comment, so mfsr and mfsrin always read 0.  Power ISA 2.02 Book III 9.1
has them return the low 27 bits of the VSID in RT37:63 and Ks, Kp, N
and L of the SLB entry in RT33:36, with RT32 set to 0: the inverse of
what mtsr and mtsrin store.

NetBSD and OpenBSD/macppc on a 970 save Open Firmware's segment
registers with mfsrin and load them back with mtsrin around every
firmware call, so they loaded VSID 0 into all sixteen segments and the
first fetch after turning translation back on took an ISI that nothing
could satisfy; the kernels hang right after the boot loader hands over.

Return what mtsr stored.  The test sets segment 3 with Ks, Kp and N
and a VSID with mtsr in 32-bit mode on a 970 and reads it back with
mfsr.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/mmu_helper.c          | 11 +++++++++--
 tests/qtest/ppc-bridge-sr-test.c | 24 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index b7f7a4ed02..54e815740b 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -332,8 +332,15 @@ target_ulong HELPER(load_sr)(CPUPPCState *env, target_ulong sr_num)
 {
 #if defined(TARGET_PPC64)
     if (mmu_is_64bit(env->mmu_model)) {
-        /* XXX */
-        return 0;
+        /*
+         * Power ISA 2.02 Book III 9.1: RT37:63 gets the low 27 bits of
+         * the VSID and RT33:36 Ks, Kp, N and L of SLB entry sr_num, the
+         * inverse of what mtsr stores; RT32 is 0.
+         */
+        ppc_slb_t *slb = &env->slb[sr_num & 0xf];
+
+        return ((slb->vsid >> SLB_VSID_SHIFT) & 0x7ffffff) |
+               (((slb->vsid >> 8) & 0xf) << 27);
     }
 #endif
     return env->sr[sr_num];
diff --git a/tests/qtest/ppc-bridge-sr-test.c b/tests/qtest/ppc-bridge-sr-test.c
index 7e84a27d98..e4aae4fbd8 100644
--- a/tests/qtest/ppc-bridge-sr-test.c
+++ b/tests/qtest/ppc-bridge-sr-test.c
@@ -59,6 +59,20 @@ static const uint32_t prog_mtsr[] = {
     0xf9801000,     /* std r12,0x1000(0) */
 };
 
+/* Segment 3 gets Ks, Kp, N and VSID 0xabcdef; mfsr reads it back */
+#define MFSR_VALUE  (SR_KS | SR_KP | SR_N | 0xabcdef)
+
+static const uint32_t prog_mfsr[] = {
+    0x3dc070ab,     /* lis r14,0x70ab */
+    0x61cecdef,     /* ori r14,r14,0xcdef */
+    0x38000000,     /* li r0,0 */
+    0x7c000164,     /* mtmsrd r0 */
+    0x4c00012c,     /* isync */
+    0x7dc301a4,     /* mtsr 3,r14 */
+    0x7de304a6,     /* mfsr r15,3 */
+    0x91e01000,     /* stw r15,0x1000(0) */
+};
+
 static void put_insns(uint8_t *mem, uint32_t addr, const uint32_t *insns,
                       size_t n)
 {
@@ -107,12 +121,22 @@ static void test_mtsr(void)
     qtest_quit(qts);
 }
 
+static void test_mfsr(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts = run_prog(mem, prog_mfsr, ARRAY_SIZE(prog_mfsr));
+
+    g_assert_cmphex(qtest_readl(qts, RESULT), ==, MFSR_VALUE);
+    qtest_quit(qts);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
 
     if (qtest_has_accel("tcg") && qtest_has_cpu_model("970")) {
         qtest_add_func("/ppc/bridge/mtsr", test_mtsr);
+        qtest_add_func("/ppc/bridge/mfsr", test_mfsr);
     }
 
     return g_test_run();
-- 
2.54.0 (Apple Git-157)


