Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C394760A2611
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4eL-00028b-BK; Fri, 11 Dec 2026 12:43:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eG-00026U-6V; Fri, 11 Dec 2026 12:43:12 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eD-00007n-2f; Fri, 11 Dec 2026 12:43:11 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id AAD19C9375; Sat, 12 Dec 2026 02:43:07 +0900 (JST)
Message-ID: <511ff0f99a73c50d39884f83f6f370e8c8c4d119.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:11 +0900
Subject: [PATCH 07/10] target/ppc: Give the 970 and POWER5+ their MSR[HV]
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

These two leave MSR[HV] out of their msr_mask.  For the 970, a comment
explains it as an "Apple mode" with all hypervisor facilities disabled
by strapping.  The 970FX User's Manual has MSR[HV] as bit 3, set only
by sc and some interrupts (Table 4-5), with LPES in HID4 and HSRR0/1,
HSPRG0/1, HDEC and HRMOR alongside, and Apple's 970 runs with MSR[HV]
set rather than without it; mac99 now models that.  The POWER5+
already has an LPCR and an HDEC in QEMU, which mean nothing without
the bit.

The missing bit is also a crash.  'sc 1' sets MSR[HV] in the new MSR
unless a virtual hypervisor takes the call, and powerpc_set_excp_state()
then asserts.  With -M none -cpu 970 and the instruction at 0:

  Assertion failed: ((msr & env->msr_mask) == msr), function
  powerpc_set_excp_state, file excp_helper.c, line 376.

Add HV to the two masks.  A virtual hypervisor still clears HV from
the mask, and spapr sets LPES0 and LPES1, so pseries guests take their
interrupts as before.  But has_hv_mode is now true, and
hreg_compute_hflags() gives HFLAGS_HV only to a CPU without hypervisor
mode or in hypervisor state.  A pseries guest on a 970 or POWER5+ so
loses it: the SPRs registered with spr_register_hv(), such as SDR1,
the time base write registers, HID4 and the POWER5+ LPCR, and the
instructions behind CHK_HV, such as tlbsync, are no longer available
to it.  That is how a POWER8 pseries guest already runs.

A 970 guest migrated from a QEMU that kept no LPCR for it would arrive
with LPES0=0 and abort on its first External interrupt, so set them
again on load.

Before Power ISA 2.06 there is no Hypervisor Emulation Assistance
interrupt; 2.02 Book III Figure 36 leaves 0xE00-0xEFF reserved.
powerpc_excp_books() turns it into a Program interrupt only for a CPU
without MSR[HV], so with the bit an illegal instruction on a 970 or
POWER5+ would abort QEMU:

  qemu: fatal: Raised an exception without defined vector 96

Take the Program interrupt for the 970 exception model as well.

Not modelled for the 970: HDEC and HDICE in HID0, HRMOR in HID5, and
RMLR, RMOR and LPID in HID4.

The test runs 'sc 1' on both CPUs and checks that the handler sees
MSR[HV], and runs an illegal instruction and checks that it reaches
0x700 as an Illegal Instruction type Program interrupt.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 MAINTAINERS               |   1 +
 target/ppc/cpu_init.c     |   7 +--
 target/ppc/excp_helper.c  |   8 ++-
 target/ppc/machine.c      |   6 ++
 tests/qtest/meson.build   |   1 +
 tests/qtest/ppc-hv-test.c | 118 ++++++++++++++++++++++++++++++++++++++
 6 files changed, 135 insertions(+), 6 deletions(-)
 create mode 100644 tests/qtest/ppc-hv-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..dbaa39ba1d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -359,6 +359,7 @@ F: docs/system/target-ppc.rst
 F: tests/tcg/ppc*/*
 F: tests/functional/ppc*/meson.build
 F: tests/functional/ppc/test_74xx.py
+F: tests/qtest/ppc-hv-test.c
 
 RISC-V TCG CPUs
 M: Palmer Dabbelt <palmer@dabbelt.com>
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index f3d18d3d64..8c0a372283 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6006,6 +6006,7 @@ POWERPC_FAMILY(970)(ObjectClass *oc, const void *data)
                        PPC_SEGMENT_64B | PPC_SLBI;
     pcc->insns_flags2 = PPC2_FP_CVT_S64 | PPC2_MEM_LWSYNC;
     pcc->msr_mask = (1ull << MSR_SF) |
+                    (1ull << MSR_HV) |
                     (1ull << MSR_VR) |
                     (1ull << MSR_POW) |
                     (1ull << MSR_EE) |
@@ -6086,6 +6087,7 @@ POWERPC_FAMILY(POWER5P)(ObjectClass *oc, const void *data)
                        PPC_SEGMENT_64B | PPC_SLBI;
     pcc->insns_flags2 = PPC2_FP_CVT_S64 | PPC2_MEM_LWSYNC;
     pcc->msr_mask = (1ull << MSR_SF) |
+                    (1ull << MSR_HV) |
                     (1ull << MSR_VR) |
                     (1ull << MSR_POW) |
                     (1ull << MSR_EE) |
@@ -7434,10 +7436,7 @@ static void ppc_cpu_instance_init(Object *obj)
      * Mark HV mode as supported if the CPU has an MSR_HV bit in the
      * msr_mask. The mask can later be cleared by PAPR mode but the hv
      * mode support will remain, thus enforcing that we cannot use
-     * priv. instructions in guest in PAPR mode. For 970 we currently
-     * simply don't set HV in msr_mask thus simulating an "Apple mode"
-     * 970. If we ever want to support 970 HV mode, we'll have to add
-     * a processor attribute of some sort.
+     * priv. instructions in guest in PAPR mode.
      */
 #if !defined(CONFIG_USER_ONLY)
     env->has_hv_mode = !!(env->msr_mask & MSR_HVB);
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 1a798b29d0..13c2d07018 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -1437,9 +1437,13 @@ static void powerpc_excp_books(PowerPCCPU *cpu, int excp)
      * We don't want to generate a Hypervisor Emulation Assistance
      * Interrupt if we don't have HVB in msr_mask (PAPR mode),
      * unless running a nested-hv guest, in which case the L1
-     * kernel wants the interrupt.
+     * kernel wants the interrupt.  The 970 and POWER5+ have HV but
+     * no such interrupt: Power ISA 2.02 Book III Figure 36 leaves
+     * 0xE00-0xEFF reserved.
      */
-    if (excp == POWERPC_EXCP_HV_EMU && !(env->msr_mask & MSR_HVB) &&
+    if (excp == POWERPC_EXCP_HV_EMU &&
+        (!(env->msr_mask & MSR_HVB) ||
+         env->excp_model == POWERPC_EXCP_970) &&
             !books_vhyp_handles_hv_excp(cpu)) {
         excp = POWERPC_EXCP_PROGRAM;
     }
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 569536bd02..0d6fb3eb8c 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -256,6 +256,12 @@ static int cpu_post_load(void *opaque, int version_id)
 
     if (!cpu->vhyp) {
         ppc_store_sdr1(env, env->spr[SPR_SDR1]);
+    } else if (env->excp_model == POWERPC_EXCP_970) {
+        /*
+         * A QEMU whose 970 had no MSR[HV] kept no LPCR for it, and
+         * LPES0=0 would send external interrupts to the hypervisor.
+         */
+        ppc_store_lpcr(cpu, env->spr[SPR_LPCR] | LPCR_LPES0 | LPCR_LPES1);
     }
 
     if (!cpu->rtas_stopped_state) {
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..121cdc51c6 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -203,6 +203,7 @@ qtests_ppc64 = \
   (config_all_devices.has_key('CONFIG_PSERIES') ? ['numa-test'] : []) +                      \
   (config_all_devices.has_key('CONFIG_PSERIES') ? ['rtas-test'] : []) +                      \
   (slirp.found() ? ['pxe-test'] : []) +              \
+  (config_all_accel.has_key('CONFIG_TCG') ? ['ppc-hv-test'] : []) +                          \
   (config_all_devices.has_key('CONFIG_USB_UHCI') ? ['usb-hcd-uhci-test'] : []) +             \
   (config_all_devices.has_key('CONFIG_USB_XHCI_NEC') ? ['usb-hcd-xhci-test'] : []) +         \
   qtests_pci + ['migration-test', 'cpu-plug-test', 'drive_del-test']
diff --git a/tests/qtest/ppc-hv-test.c b/tests/qtest/ppc-hv-test.c
new file mode 100644
index 0000000000..4ace8cad06
--- /dev/null
+++ b/tests/qtest/ppc-hv-test.c
@@ -0,0 +1,118 @@
+/*
+ * QTest testcase for hypervisor state on Book3S CPUs before ISA 2.06
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Each program is loaded at 0 of a machine with no firmware and started
+ * there.  The handler that ends it stores the MSR, or SRR1, at 0x108 and
+ * then 0x1234 at 0x100.
+ *
+ * 'sc 1' enters hypervisor state, so its handler at 0xc00 must see
+ * MSR[HV] set.  On the CPUs before Power ISA 2.06, which have MSR[HV]
+ * but no Hypervisor Emulation Assistance interrupt, an illegal
+ * instruction must take the Program interrupt at 0x700 instead.
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+
+#define MSR_HV          (1ull << 60)
+#define SRR1_ILLEGAL    (1ull << 19)    /* Power ISA 2.02 Book III 5.5.9 */
+
+#define PROG_SIZE       0x1000
+#define DONE            0x100
+#define DONE_MAGIC      0x1234
+#define RESULT          0x108
+
+static const struct {
+    const char *cpu;
+    bool hv_emu;    /* has the Hypervisor Emulation Assistance interrupt */
+} cpus[] = {
+    { "970", false },
+    { "power5+", false },
+};
+
+static const uint8_t prog_sc1[PROG_SIZE] = {
+    [0x0] = 0x44, 0x00, 0x00, 0x22,     /* sc 1 */
+            0x48, 0x00, 0x00, 0x00,     /* b . */
+    [0xc00] = 0x7c, 0xa0, 0x00, 0xa6,   /* mfmsr r5 */
+              0xf8, 0xa0, 0x01, 0x08,   /* std r5,0x108(0) */
+              0x38, 0x80, 0x12, 0x34,   /* li r4,0x1234 */
+              0x90, 0x80, 0x01, 0x00,   /* stw r4,0x100(0) */
+              0x48, 0x00, 0x00, 0x00,   /* b . */
+};
+
+static const uint8_t prog_illegal[PROG_SIZE] = {
+    [0x0] = 0x00, 0x00, 0x00, 0x00,     /* illegal */
+    [0x700] = 0x7c, 0xbb, 0x02, 0xa6,   /* mfsrr1 r5 */
+              0xf8, 0xa0, 0x01, 0x08,   /* std r5,0x108(0) */
+              0x38, 0x80, 0x12, 0x34,   /* li r4,0x1234 */
+              0x90, 0x80, 0x01, 0x00,   /* stw r4,0x100(0) */
+              0x48, 0x00, 0x00, 0x00,   /* b . */
+};
+
+static QTestState *run_prog(const char *cpu, const uint8_t *code)
+{
+    g_autofree char *path = NULL;
+    QTestState *qts;
+    ssize_t written;
+    int fd;
+
+    fd = g_file_open_tmp("qtest-ppc-hv-XXXXXX", &path, NULL);
+    g_assert(fd != -1);
+    written = write(fd, code, PROG_SIZE);
+    close(fd);
+    g_assert_cmpint(written, ==, PROG_SIZE);
+
+    qts = qtest_initf("-M none -m 16M -cpu %s -accel tcg "
+                      "-device loader,file=%s,addr=0,cpu-num=0", cpu, path);
+    unlink(path);
+
+    /* Wait at most 600 seconds, as prom-env-test does */
+    for (int i = 0; i < 60000 && qtest_readl(qts, DONE) != DONE_MAGIC; i++) {
+        g_usleep(10000);
+    }
+    g_assert_cmphex(qtest_readl(qts, DONE), ==, DONE_MAGIC);
+    return qts;
+}
+
+static void test_sc1_hv(const void *data)
+{
+    QTestState *qts = run_prog(data, prog_sc1);
+
+    g_assert_cmphex(qtest_readq(qts, RESULT) & MSR_HV, ==, MSR_HV);
+    qtest_quit(qts);
+}
+
+static void test_illegal(const void *data)
+{
+    QTestState *qts = run_prog(data, prog_illegal);
+
+    g_assert_cmphex(qtest_readq(qts, RESULT) & SRR1_ILLEGAL, ==,
+                    SRR1_ILLEGAL);
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (!qtest_has_accel("tcg")) {
+        return g_test_run();
+    }
+    for (int i = 0; i < ARRAY_SIZE(cpus); i++) {
+        const char *cpu = cpus[i].cpu;
+        g_autofree char *sc1 = g_strdup_printf("/ppc/hv/sc1/%s", cpu);
+        g_autofree char *illegal = g_strdup_printf("/ppc/hv/illegal/%s", cpu);
+
+        if (!qtest_has_cpu_model(cpu)) {
+            continue;
+        }
+        qtest_add_data_func(sc1, cpu, test_sc1_hv);
+        if (!cpus[i].hv_emu) {
+            qtest_add_data_func(illegal, cpu, test_illegal);
+        }
+    }
+
+    return g_test_run();
+}
-- 
2.54.0 (Apple Git-157)


