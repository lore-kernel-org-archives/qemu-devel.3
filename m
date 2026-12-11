Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABE2606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4fB-0003Gr-PJ; Fri, 11 Dec 2026 12:44:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eM-0002AX-SW; Fri, 11 Dec 2026 12:43:21 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eJ-0001do-Ps; Fri, 11 Dec 2026 12:43:18 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id EF2D2C937B; Sat, 12 Dec 2026 02:43:13 +0900 (JST)
Message-ID: <70fd28304aadfcb5f5101fe3a9f7e2853b3951c8.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:14 +0900
Subject: [PATCH 10/10] tests/qtest/ppc-hv-test: Cover LE and External
 interrupt changes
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

Two of the earlier changes had no test.

The first has an interrupt that sets MSR[HV] clear MSR[LE] before ISA
2.07, instead of copying HID0 bit 19, which is HILE only on POWER8.
The test sets that bit on POWER7 and takes 'sc 1'.  The handler starts
with a word that branches when fetched big-endian and is a no-op when
fetched little-endian, so a little-endian entry stores a different
value and fails at once.  The 970 and POWER5+ cannot be used: QEMU
writes their HID0 with spr_write_clear(), so bit 19 cannot be set.

The second takes the 970's External interrupt as Power ISA 2.02 Book
III 5.5.7 has it.  The test returns to supervisor state with EE=0 and
LPES0=0, raises the 970's interrupt input through qtest, checks that
nothing is taken while EE=0, then sets EE and checks that the interrupt
saved its state in SRR0 and SRR1, left HSRR0 alone, and set MSR[HV].

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 tests/qtest/ppc-hv-test.c | 161 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/tests/qtest/ppc-hv-test.c b/tests/qtest/ppc-hv-test.c
index 23ec33de70..aa02e4b47f 100644
--- a/tests/qtest/ppc-hv-test.c
+++ b/tests/qtest/ppc-hv-test.c
@@ -22,6 +22,8 @@
 #include "qemu/osdep.h"
 #include "libqtest.h"
 #include "qemu/bswap.h"
+#include "qobject/qdict.h"
+#include "qobject/qlist.h"
 
 #define MSR_HV          (1ull << 60)
 #define SRR1_ILLEGAL    (1ull << 19)    /* Power ISA 2.02 Book III 5.5.9 */
@@ -157,6 +159,93 @@ static const uint32_t prog_reset_c00[] = {
     0x48000000,     /* b . */
 };
 
+/*
+ * Power ISA 2.02 Book III 5.5, Figure 35: an interrupt that sets MSR[HV]
+ * sets MSR[LE] to 0.  On its first entry the 'sc 1' handler sets HID0
+ * bit 19, which QEMU reads as HILE on POWER8, and calls 'sc 1' again.
+ * This runs on POWER7: the 970 and POWER5+ HID0 can only be cleared by
+ * mtspr in QEMU.  The handler starts with a word that is 'b .+8' when
+ * fetched big-endian and a no-op (tdi 0,r0,0x48) when fetched
+ * little-endian; the little-endian path stores 0x5678 at DONE, so that
+ * the test fails at once instead of waiting.
+ */
+static const uint32_t prog_le_c00[] = {
+    0x48000008,     /* b .+8, or tdi 0,r0,0x48 little-endian */
+    0x5c000048,     /* little-endian: b .+0x5c */
+    0x80c02000,     /* lwz r6,0x2000(0) */
+    0x2c060000,     /* cmpwi r6,0 */
+    0x40820024,     /* bne 0xc34 */
+    0x38c00001,     /* li r6,1 */
+    0x90c02000,     /* stw r6,0x2000(0) */
+    0x38600001,     /* li r3,1 */
+    0x786364c6,     /* sldi r3,r3,44 */
+    0x7c70fba6,     /* mtspr 1008,r3 */
+    0x4c00012c,     /* isync */
+    0x44000022,     /* sc 1 */
+    0x48000000,     /* b . */
+    0x7ca000a6,     /* 0xc34: mfmsr r5 */
+    0xf8a00108,     /* std r5,0x108(0) */
+    0x38801234,     /* li r4,0x1234 */
+    0x90800100,     /* stw r4,0x100(0) */
+    0x48000000,     /* b . */
+};
+
+static const uint32_t prog_le_c60[] = {
+    0x78568038,     /* little-endian: li r4,0x5678 */
+    0x00018090,     /* little-endian: stw r4,0x100(0) */
+    0x00000048,     /* little-endian: b . */
+};
+
+/*
+ * Power ISA 2.02 Book III 5.5.7: an External interrupt is taken only
+ * when MSR[EE]=1, saves the state in SRR0 and SRR1, and with LPES0=0
+ * sets MSR[HV].  The handler for 'sc 1' puts a marker into HSRR0 and
+ * returns to 0x200 in supervisor state with EE=0, which stores 1 at
+ * STOPPED and waits for the test to store 1 at PASS before setting EE.
+ */
+#define HSRR0_MARK      0xd00
+#define EXT_SRR1        0x110
+#define EXT_HSRR0       0x118
+#define EXT_MSR         0x120
+#define MSR_EE          (1ull << 15)
+#define PPC970_INPUT_INT 5
+
+static const uint32_t prog_ext_c00[] = {
+    0x38600d00,     /* li r3,0xd00 */
+    0x7c7a4ba6,     /* mtspr HSRR0,r3 */
+    0x38600200,     /* li r3,0x200 */
+    0x7c7a03a6,     /* mtsrr0 r3 */
+    0x38800000,     /* li r4,0 */
+    0x7c9b03a6,     /* mtsrr1 r4 */
+    0x4c000024,     /* rfid */
+};
+
+static const uint32_t prog_ext_200[] = {
+    0x38c00001,     /* li r6,1 */
+    0x90c02004,     /* stw r6,0x2004(0) */
+    0x80c02000,     /* 0x208: lwz r6,0x2000(0) */
+    0x2c060000,     /* cmpwi r6,0 */
+    0x4182fff8,     /* beq 0x208 */
+    0x38e00000,     /* li r7,0 */
+    0x60e78000,     /* ori r7,r7,0x8000 */
+    0x7ce10164,     /* mtmsrd r7,1 */
+    0x48000000,     /* 0x220: b . */
+};
+
+static const uint32_t prog_ext_500[] = {
+    0x7cba02a6,     /* mfsrr0 r5 */
+    0xf8a00108,     /* std r5,0x108(0) */
+    0x7cbb02a6,     /* mfsrr1 r5 */
+    0xf8a00110,     /* std r5,0x110(0) */
+    0x7cba4aa6,     /* mfspr r5,HSRR0 */
+    0xf8a00118,     /* std r5,0x118(0) */
+    0x7ca000a6,     /* mfmsr r5 */
+    0xf8a00120,     /* std r5,0x120(0) */
+    0x38801234,     /* li r4,0x1234 */
+    0x90800100,     /* stw r4,0x100(0) */
+    0x48000000,     /* b . */
+};
+
 static void put_insns(uint8_t *mem, uint32_t addr, const uint32_t *insns,
                       size_t n)
 {
@@ -174,6 +263,14 @@ static void wait_for(QTestState *qts, uint32_t addr, uint32_t val)
     g_assert_cmphex(qtest_readl(qts, addr), ==, val);
 }
 
+static void wait_nonzero(QTestState *qts, uint32_t addr)
+{
+    /* Wait at most 600 seconds, as prom-env-test does */
+    for (int i = 0; i < 60000 && !qtest_readl(qts, addr); i++) {
+        g_usleep(10000);
+    }
+}
+
 static QTestState *start_prog(const char *cpu, const uint8_t *code)
 {
     g_autofree char *path = NULL;
@@ -277,6 +374,66 @@ static void test_lpes1_reset(void)
     qtest_quit(qts);
 }
 
+static void test_hv_le(const void *data)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts;
+
+    put_insns(mem, 0, prog_lpes_0, ARRAY_SIZE(prog_lpes_0));
+    put_insns(mem, 0xc00, prog_le_c00, ARRAY_SIZE(prog_le_c00));
+    put_insns(mem, 0xc60, prog_le_c60, ARRAY_SIZE(prog_le_c60));
+
+    qts = start_prog(data, mem);
+    wait_nonzero(qts, DONE);
+    g_assert_cmphex(qtest_readl(qts, DONE), ==, DONE_MAGIC);
+    g_assert_cmphex(qtest_readq(qts, RESULT) & (MSR_HV | 1), ==, MSR_HV);
+    qtest_quit(qts);
+}
+
+static char *cpu_qom_path(QTestState *qts)
+{
+    QDict *resp = qtest_qmp(qts, "{ 'execute': 'query-cpus-fast' }");
+    QList *cpus = qdict_get_qlist(resp, "return");
+    QDict *cpu = qobject_to(QDict, qlist_peek(cpus));
+    char *path = g_strdup(qdict_get_str(cpu, "qom-path"));
+
+    qobject_unref(resp);
+    return path;
+}
+
+static void test_ext_970(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    g_autofree char *cpu = NULL;
+    QTestState *qts;
+    uint64_t srr0;
+
+    put_insns(mem, 0, prog_lpes_0, ARRAY_SIZE(prog_lpes_0));
+    put_insns(mem, 0x200, prog_ext_200, ARRAY_SIZE(prog_ext_200));
+    put_insns(mem, 0x500, prog_ext_500, ARRAY_SIZE(prog_ext_500));
+    put_insns(mem, 0xc00, prog_ext_c00, ARRAY_SIZE(prog_ext_c00));
+
+    qts = start_prog("970", mem);
+    wait_for(qts, STOPPED, 1);
+    cpu = cpu_qom_path(qts);
+    qtest_set_irq_in(qts, cpu, NULL, PPC970_INPUT_INT, 1);
+
+    /* Held while MSR[EE]=0, even with HV=0 and LPES0=0 */
+    g_usleep(500000);
+    g_assert_cmphex(qtest_readl(qts, DONE), ==, 0);
+
+    qtest_writel(qts, PASS, 1);
+    wait_for(qts, DONE, DONE_MAGIC);
+    srr0 = qtest_readq(qts, RESULT);
+    g_assert_cmphex(srr0, >=, 0x208);
+    g_assert_cmphex(srr0, <=, 0x220);
+    g_assert_cmphex(qtest_readq(qts, EXT_SRR1) & (MSR_EE | MSR_HV), ==,
+                    MSR_EE);
+    g_assert_cmphex(qtest_readq(qts, EXT_HSRR0), ==, HSRR0_MARK);
+    g_assert_cmphex(qtest_readq(qts, EXT_MSR) & MSR_HV, ==, MSR_HV);
+    qtest_quit(qts);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -309,6 +466,10 @@ int main(int argc, char **argv)
     if (qtest_has_cpu_model("970")) {
         qtest_add_func("/ppc/hv/lpes1/970/reset", test_lpes1_reset);
         qtest_add_func("/ppc/hv/hid4-priv/970", test_hid4_priv);
+        qtest_add_func("/ppc/hv/external/970", test_ext_970);
+    }
+    if (qtest_has_cpu_model("power7")) {
+        qtest_add_data_func("/ppc/hv/le/power7", "power7", test_hv_le);
     }
 
     return g_test_run();
-- 
2.54.0 (Apple Git-157)


