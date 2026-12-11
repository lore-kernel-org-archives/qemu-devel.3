Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A091606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4ef-0002Oj-7b; Fri, 11 Dec 2026 12:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eK-00029b-3y; Fri, 11 Dec 2026 12:43:17 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eH-0001L7-7q; Fri, 11 Dec 2026 12:43:15 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id D9446C9378; Sat, 12 Dec 2026 02:43:11 +0900 (JST)
Message-ID: <682abf8f08b9f8832777810add25632a845ae12d.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:13 +0900
Subject: [PATCH 09/10] target/ppc: Set MSR[HV] on interrupts when LPES1=0
 before ISA 2.06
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

Power ISA 2.02 Book III 5.5, Figure 35, has the Data Storage, Data
Segment, Instruction Storage, Instruction Segment, Alignment, Program,
Floating-Point Unavailable, Decrementer, Trace and Performance Monitor
interrupts set MSR[HV] when LPES1=0 and leave it alone otherwise, and
has System Call set it when LEV=1 or LPES1=0.  System Reset, Machine
Check and Hypervisor Decrementer always set it, and External follows
LPES0; QEMU already does both.  2.02 has no Vector Unavailable
interrupt, but the 970 has one at 0xF20, and 2.06 Figure 44 marks it
the same way as the others.

QEMU sets HV from LPES1 for none of them, so on a 970 or POWER5+ with
LPES1=0, a supervisor that has been entered with rfid takes its
interrupts in supervisor state, where the hypervisor should get them.
That includes mac99, which keeps LPES at 0: there, as on Apple's
machines, any of these interrupts now returns the CPU to hypervisor
state.

Set HV for these interrupts in the 970 exception model when LPES1=0.
Under a virtual hypervisor spapr sets LPES1, and the CPU has no HV in
its msr_mask, so pseries is not affected.

The test enters hypervisor state with 'sc 1', sets LPES, returns to
supervisor state with rfid and executes an illegal instruction.  On
the 970 the Program interrupt must set HV with HID4 LPES = 00 and 10
but not with 01, and on the POWER5+ with LPCR LPES = 10 but not with
11.  Another 970 test sets LPES1 through HID4, resets the machine, and
checks that the interrupt sets HV again, as HID4 and the LPES copied
from it are reset together, and a third checks that writing HID4 in
supervisor state takes a Privileged Instruction type Program interrupt.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 target/ppc/excp_helper.c  |  35 +++++++
 tests/qtest/ppc-hv-test.c | 208 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 237 insertions(+), 6 deletions(-)

diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 13c2d07018..81ef819756 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -1409,6 +1409,36 @@ static bool is_prefix_insn_excp(PowerPCCPU *cpu, int excp)
 }
 #endif
 
+/*
+ * Power ISA 2.02 Book III 5.5, Figure 35: with LPES1=0 these interrupts
+ * set MSR[HV] ("m"), and so does sc whatever its LEV ("s").  2.02 has
+ * no Vector Unavailable interrupt; 2.06 Figure 44 marks it "m" too.
+ */
+static bool books_970_lpes1_sets_hv(CPUPPCState *env, int excp)
+{
+    if (env->spr[SPR_LPCR] & LPCR_LPES1) {
+        return false;
+    }
+
+    switch (excp) {
+    case POWERPC_EXCP_DSI:
+    case POWERPC_EXCP_DSEG:
+    case POWERPC_EXCP_ISI:
+    case POWERPC_EXCP_ISEG:
+    case POWERPC_EXCP_ALIGN:
+    case POWERPC_EXCP_PROGRAM:
+    case POWERPC_EXCP_FPU:
+    case POWERPC_EXCP_DECR:
+    case POWERPC_EXCP_SYSCALL:
+    case POWERPC_EXCP_TRACE:
+    case POWERPC_EXCP_PERFM:
+    case POWERPC_EXCP_VPU:
+        return true;
+    default:
+        return false;
+    }
+}
+
 static void powerpc_excp_books(PowerPCCPU *cpu, int excp)
 {
     CPUPPCState *env = &cpu->env;
@@ -1693,6 +1723,11 @@ static void powerpc_excp_books(PowerPCCPU *cpu, int excp)
         break;
     }
 
+    if (env->excp_model == POWERPC_EXCP_970 && (env->msr_mask & MSR_HVB) &&
+        books_970_lpes1_sets_hv(env, excp)) {
+        new_msr |= (target_ulong)MSR_HVB;
+    }
+
     if (ppc_interrupts_little_endian(cpu, !!(new_msr & MSR_HVB))) {
         new_msr |= (target_ulong)1 << MSR_LE;
     }
diff --git a/tests/qtest/ppc-hv-test.c b/tests/qtest/ppc-hv-test.c
index ff2a459003..23ec33de70 100644
--- a/tests/qtest/ppc-hv-test.c
+++ b/tests/qtest/ppc-hv-test.c
@@ -11,18 +11,36 @@
  * MSR[HV] set.  On the CPUs before Power ISA 2.06, which have MSR[HV]
  * but no Hypervisor Emulation Assistance interrupt, an illegal
  * instruction must take the Program interrupt at 0x700 instead.
+ *
+ * Power ISA 2.02 Book III 5.5, Figure 35, has a Program interrupt set
+ * MSR[HV] when LPES1=0 and leave it alone otherwise.  The handler for
+ * 'sc 1' writes LPES into HID4 on the 970 or into the LPCR on the
+ * POWER5+, and returns with rfid to 0x200 with HV clear.  There the MSR
+ * is stored at 0x110 and an illegal instruction is executed.
  */
 
 #include "qemu/osdep.h"
 #include "libqtest.h"
+#include "qemu/bswap.h"
 
 #define MSR_HV          (1ull << 60)
 #define SRR1_ILLEGAL    (1ull << 19)    /* Power ISA 2.02 Book III 5.5.9 */
+#define SRR1_PRIV       (1ull << 18)
 
 #define PROG_SIZE       0x1000
 #define DONE            0x100
 #define DONE_MAGIC      0x1234
 #define RESULT          0x108
+#define LPES_VALUE      0x180
+#define RESULT_BEFORE   0x110
+
+#define HID4_LPES0      (1ull << 63)    /* 970MP User's Manual 2.1.2.2 */
+#define HID4_LPES1      (1ull << 6)
+#define LPCR_LPES0      (1ull << 3)
+#define LPCR_LPES1      (1ull << 2)
+
+#define MTSPR_HID4_R3   0x7c74fba6      /* mtspr 1012,r3 */
+#define MTSPR_LPCR_R3   0x7c7e4ba6      /* mtspr 318,r3 */
 
 static const struct {
     const char *cpu;
@@ -52,7 +70,111 @@ static const uint8_t prog_illegal[PROG_SIZE] = {
               0x48, 0x00, 0x00, 0x00,   /* b . */
 };
 
-static QTestState *run_prog(const char *cpu, const uint8_t *code)
+typedef struct LpesCase {
+    const char *name;
+    const char *cpu;
+    uint32_t mtspr;
+    uint64_t lpes;
+    bool hv;        /* the Program interrupt sets MSR[HV] */
+} LpesCase;
+
+static const LpesCase lpes_cases[] = {
+    { "970/00", "970", MTSPR_HID4_R3, 0, true },
+    { "970/10", "970", MTSPR_HID4_R3, HID4_LPES0, true },
+    { "970/01", "970", MTSPR_HID4_R3, HID4_LPES1, false },
+    { "power5+/11", "power5+", MTSPR_LPCR_R3, LPCR_LPES0 | LPCR_LPES1, false },
+    { "power5+/10", "power5+", MTSPR_LPCR_R3, LPCR_LPES0, true },
+};
+
+static const uint32_t prog_lpes_0[] = {
+    0x44000022,     /* sc 1 */
+    0x48000000,     /* b . */
+};
+
+static const uint32_t prog_lpes_200[] = {
+    0x7ca000a6,     /* mfmsr r5 */
+    0xf8a00110,     /* std r5,0x110(0) */
+    0x00000000,     /* illegal */
+};
+
+static const uint32_t prog_lpes_700[] = {
+    0x7ca000a6,     /* mfmsr r5 */
+    0xf8a00108,     /* std r5,0x108(0) */
+    0x38801234,     /* li r4,0x1234 */
+    0x90800100,     /* stw r4,0x100(0) */
+    0x48000000,     /* b . */
+};
+
+static const uint32_t prog_lpes_c00[] = {
+    0xe8600180,     /* ld r3,0x180(0) */
+    0,              /* mtspr HID4 or LPCR,r3 */
+    0x4c00012c,     /* isync */
+};
+
+static const uint32_t prog_lpes_rfid[] = {
+    0x38600200,     /* li r3,0x200 */
+    0x7c7a03a6,     /* mtsrr0 r3 */
+    0x38800000,     /* li r4,0 */
+    0x7c9b03a6,     /* mtsrr1 r4 */
+    0x4c000024,     /* rfid */
+};
+
+/*
+ * HID4 holds LPES, a hypervisor resource.  Power ISA 2.02 Book III 1.7.5
+ * lets mtspr to one in supervisor state be a no-op or a Privileged
+ * Instruction type Program interrupt; QEMU takes the interrupt.
+ */
+static const uint32_t prog_hid4_200[] = {
+    MTSPR_HID4_R3,  /* mtspr 1012,r3 */
+};
+
+static const uint32_t prog_srr1_700[] = {
+    0x7cbb02a6,     /* mfsrr1 r5 */
+    0xf8a00108,     /* std r5,0x108(0) */
+    0x38801234,     /* li r4,0x1234 */
+    0x90800100,     /* stw r4,0x100(0) */
+    0x48000000,     /* b . */
+};
+
+/*
+ * The first pass, with 0 at PASS, writes LPES1 into HID4 and stores 1
+ * at PASS and at STOPPED.  The second, after a system reset, leaves HID4
+ * alone, so it must run with LPES1=0 again.
+ */
+#define PASS            0x2000          /* outside the loaded program */
+#define STOPPED         0x2004
+
+static const uint32_t prog_reset_c00[] = {
+    0x80c02000,     /* lwz r6,0x2000(0) */
+    0x2c060000,     /* cmpwi r6,0 */
+    0x40820020,     /* bne 0xc28 */
+    0x38c00001,     /* li r6,1 */
+    0x90c02000,     /* stw r6,0x2000(0) */
+    0xe8600180,     /* ld r3,0x180(0) */
+    MTSPR_HID4_R3,  /* mtspr 1012,r3 */
+    0x4c00012c,     /* isync */
+    0x90c02004,     /* stw r6,0x2004(0) */
+    0x48000000,     /* b . */
+};
+
+static void put_insns(uint8_t *mem, uint32_t addr, const uint32_t *insns,
+                      size_t n)
+{
+    for (size_t i = 0; i < n; i++) {
+        stl_be_p(mem + addr + i * 4, insns[i]);
+    }
+}
+
+static void wait_for(QTestState *qts, uint32_t addr, uint32_t val)
+{
+    /* Wait at most 600 seconds, as prom-env-test does */
+    for (int i = 0; i < 60000 && qtest_readl(qts, addr) != val; i++) {
+        g_usleep(10000);
+    }
+    g_assert_cmphex(qtest_readl(qts, addr), ==, val);
+}
+
+static QTestState *start_prog(const char *cpu, const uint8_t *code)
 {
     g_autofree char *path = NULL;
     QTestState *qts;
@@ -68,12 +190,14 @@ static QTestState *run_prog(const char *cpu, const uint8_t *code)
     qts = qtest_initf("-M none -m 16M -cpu %s -accel tcg "
                       "-device loader,file=%s,addr=0,cpu-num=0", cpu, path);
     unlink(path);
+    return qts;
+}
 
-    /* Wait at most 600 seconds, as prom-env-test does */
-    for (int i = 0; i < 60000 && qtest_readl(qts, DONE) != DONE_MAGIC; i++) {
-        g_usleep(10000);
-    }
-    g_assert_cmphex(qtest_readl(qts, DONE), ==, DONE_MAGIC);
+static QTestState *run_prog(const char *cpu, const uint8_t *code)
+{
+    QTestState *qts = start_prog(cpu, code);
+
+    wait_for(qts, DONE, DONE_MAGIC);
     return qts;
 }
 
@@ -94,6 +218,65 @@ static void test_illegal(const void *data)
     qtest_quit(qts);
 }
 
+static void test_lpes1(const void *data)
+{
+    const LpesCase *c = data;
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts;
+
+    put_insns(mem, 0, prog_lpes_0, ARRAY_SIZE(prog_lpes_0));
+    put_insns(mem, 0x200, prog_lpes_200, ARRAY_SIZE(prog_lpes_200));
+    put_insns(mem, 0x700, prog_lpes_700, ARRAY_SIZE(prog_lpes_700));
+    put_insns(mem, 0xc00, prog_lpes_c00, ARRAY_SIZE(prog_lpes_c00));
+    put_insns(mem, 0xc0c, prog_lpes_rfid, ARRAY_SIZE(prog_lpes_rfid));
+    stl_be_p(mem + 0xc04, c->mtspr);
+    stq_be_p(mem + LPES_VALUE, c->lpes);
+
+    qts = run_prog(c->cpu, mem);
+    g_assert_cmphex(qtest_readq(qts, RESULT_BEFORE) & MSR_HV, ==, 0);
+    g_assert_cmphex(qtest_readq(qts, RESULT) & MSR_HV, ==,
+                    c->hv ? MSR_HV : 0);
+    qtest_quit(qts);
+}
+
+static void test_hid4_priv(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts;
+
+    put_insns(mem, 0, prog_lpes_0, ARRAY_SIZE(prog_lpes_0));
+    put_insns(mem, 0x200, prog_hid4_200, ARRAY_SIZE(prog_hid4_200));
+    put_insns(mem, 0x700, prog_srr1_700, ARRAY_SIZE(prog_srr1_700));
+    put_insns(mem, 0xc0c, prog_lpes_rfid, ARRAY_SIZE(prog_lpes_rfid));
+    put_insns(mem, 0xc00, prog_lpes_c00, ARRAY_SIZE(prog_lpes_c00));
+    stl_be_p(mem + 0xc04, MTSPR_HID4_R3);
+
+    qts = run_prog("970", mem);
+    g_assert_cmphex(qtest_readq(qts, RESULT) & SRR1_PRIV, ==, SRR1_PRIV);
+    qtest_quit(qts);
+}
+
+static void test_lpes1_reset(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts;
+
+    put_insns(mem, 0, prog_lpes_0, ARRAY_SIZE(prog_lpes_0));
+    put_insns(mem, 0x200, prog_lpes_200, ARRAY_SIZE(prog_lpes_200));
+    put_insns(mem, 0x700, prog_lpes_700, ARRAY_SIZE(prog_lpes_700));
+    put_insns(mem, 0xc00, prog_reset_c00, ARRAY_SIZE(prog_reset_c00));
+    put_insns(mem, 0xc28, prog_lpes_rfid, ARRAY_SIZE(prog_lpes_rfid));
+    stq_be_p(mem + LPES_VALUE, HID4_LPES1);
+
+    qts = start_prog("970", mem);
+    wait_for(qts, STOPPED, 1);
+    qtest_system_reset(qts);
+    wait_for(qts, DONE, DONE_MAGIC);
+    g_assert_cmphex(qtest_readl(qts, PASS), ==, 1);
+    g_assert_cmphex(qtest_readq(qts, RESULT) & MSR_HV, ==, MSR_HV);
+    qtest_quit(qts);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -115,5 +298,18 @@ int main(int argc, char **argv)
         }
     }
 
+    for (int i = 0; i < ARRAY_SIZE(lpes_cases); i++) {
+        g_autofree char *path = g_strdup_printf("/ppc/hv/lpes1/%s",
+                                                lpes_cases[i].name);
+
+        if (qtest_has_cpu_model(lpes_cases[i].cpu)) {
+            qtest_add_data_func(path, &lpes_cases[i], test_lpes1);
+        }
+    }
+    if (qtest_has_cpu_model("970")) {
+        qtest_add_func("/ppc/hv/lpes1/970/reset", test_lpes1_reset);
+        qtest_add_func("/ppc/hv/hid4-priv/970", test_hid4_priv);
+    }
+
     return g_test_run();
 }
-- 
2.54.0 (Apple Git-157)


