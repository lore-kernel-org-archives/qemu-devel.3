Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADE606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:47:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4fD-0003Ml-4S; Fri, 11 Dec 2026 12:44:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4ek-0002Yq-FR; Fri, 11 Dec 2026 12:43:42 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4ei-0002HA-3S; Fri, 11 Dec 2026 12:43:42 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 27B6DC9380; Sat, 12 Dec 2026 02:43:18 +0900 (JST)
Message-ID: <02a07123edb2376f0981fe7bd669c09c51f3de5e.1797010864.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010864.git.zakinko@snowrabbit.org>
References: <cover.1797010864.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:16 +0900
Subject: [PATCH 1/3] target/ppc: Keep mtsr's L bit out of the 64-bit bridge's
 VSID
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

Power ISA 2.02 Book III 9.1 (Figure 42 and mtsr) loads VSID25:51 of the
SLB entry from (RS)37:63, the low 27 bits, and Ks, Kp, N and L from
(RS)33:36.  On a CPU with an SLB, helper_store_sr() takes the low 28
bits into the VSID, so the L bit also lands in VSID bit 24.  Software
must give L as 0, but then the VSID is wrong as well as the page size.

Take 27 bits.  The test sets segment 2 with Ks, Kp, N and L and a VSID
of 27 bits on a 970, and reads the entry back with slbmfev.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 MAINTAINERS                      |   1 +
 target/ppc/mmu_helper.c          |   8 ++-
 tests/qtest/meson.build          |   1 +
 tests/qtest/ppc-bridge-sr-test.c | 119 +++++++++++++++++++++++++++++++
 4 files changed, 126 insertions(+), 3 deletions(-)
 create mode 100644 tests/qtest/ppc-bridge-sr-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index dbaa39ba1d..1152ada1e5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -359,6 +359,7 @@ F: docs/system/target-ppc.rst
 F: tests/tcg/ppc*/*
 F: tests/functional/ppc*/meson.build
 F: tests/functional/ppc/test_74xx.py
+F: tests/qtest/ppc-bridge-sr-test.c
 F: tests/qtest/ppc-hv-test.c
 
 RISC-V TCG CPUs
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 5a3e3a7bea..b7f7a4ed02 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -352,9 +352,11 @@ void HELPER(store_sr)(CPUPPCState *env, target_ulong srnum, target_ulong value)
         /* ESID = srnum */
         esid = ((uint64_t)(srnum & 0xf) << 28) | SLB_ESID_V;
 
-        /* VSID = VSID */
-        vsid = (value & 0xfffffff) << 12;
-        /* flags = flags */
+        /*
+         * Power ISA 2.02 Book III 9.1: (RS)37:63 is the low 27 bits of
+         * the VSID, and (RS)33:36 are Ks, Kp, N and L.
+         */
+        vsid = (value & 0x7ffffff) << SLB_VSID_SHIFT;
         vsid |= ((value >> 27) & 0xf) << 8;
 
         ppc_store_slb(cpu, srnum, esid, vsid);
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 121cdc51c6..42529850d8 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -203,6 +203,7 @@ qtests_ppc64 = \
   (config_all_devices.has_key('CONFIG_PSERIES') ? ['numa-test'] : []) +                      \
   (config_all_devices.has_key('CONFIG_PSERIES') ? ['rtas-test'] : []) +                      \
   (slirp.found() ? ['pxe-test'] : []) +              \
+  (config_all_accel.has_key('CONFIG_TCG') ? ['ppc-bridge-sr-test'] : []) +                   \
   (config_all_accel.has_key('CONFIG_TCG') ? ['ppc-hv-test'] : []) +                          \
   (config_all_devices.has_key('CONFIG_USB_UHCI') ? ['usb-hcd-uhci-test'] : []) +             \
   (config_all_devices.has_key('CONFIG_USB_XHCI_NEC') ? ['usb-hcd-xhci-test'] : []) +         \
diff --git a/tests/qtest/ppc-bridge-sr-test.c b/tests/qtest/ppc-bridge-sr-test.c
new file mode 100644
index 0000000000..7e84a27d98
--- /dev/null
+++ b/tests/qtest/ppc-bridge-sr-test.c
@@ -0,0 +1,119 @@
+/*
+ * QTest testcase for the 64-bit bridge's segment registers
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Power ISA 2.02 Book III 9.1 lets a 64-bit CPU running in 32-bit mode
+ * use mtsr and mfsr on the first 16 SLB entries.  Each program is loaded
+ * at 0 of a machine with no firmware and started there; 'sc 1' takes it
+ * to 0xc00 in hypervisor state, where it switches to 32-bit mode, runs
+ * the test and stores 0x1234 at DONE when it has stored its results.
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+#include "qemu/bswap.h"
+
+#define PROG_SIZE   0x80000
+#define RESULT      0x1000
+#define DONE        0x1100
+#define DONE_MAGIC  0x1234
+
+/* Figure 42: (RS)33:35 are Ks, Kp and N, (RS)36 is L */
+#define SR_KS       (1u << 30)
+#define SR_KP       (1u << 29)
+#define SR_N        (1u << 28)
+#define SR_L        (1u << 27)
+#define SR_VSID     0x7ffffff
+
+/* Figure 33: slbmfev returns the VSID in RT0:51, then Ks Kp N L C */
+#define SLB_VSID_SHIFT  12
+#define SLB_KS          (1ull << 11)
+#define SLB_KP          (1ull << 10)
+#define SLB_N           (1ull << 9)
+#define SLB_L           (1ull << 8)
+
+static const uint32_t prog_start[] = {
+    0x44000022,     /* sc 1 */
+    0x48000000,     /* b . */
+};
+
+static const uint32_t prog_done[] = {
+    0x38801234,     /* li r4,0x1234 */
+    0x90801100,     /* stw r4,0x1100(0) */
+    0x48000000,     /* b . */
+};
+
+/* Segment 2 gets Ks, Kp, N, L and VSID 0x6654321; slbmfev reads it */
+#define MTSR_VALUE  (SR_KS | SR_KP | SR_N | SR_L | 0x6654321)
+
+static const uint32_t prog_mtsr[] = {
+    0x3d607e65,     /* lis r11,0x7e65 */
+    0x616b4321,     /* ori r11,r11,0x4321 */
+    0x38000000,     /* li r0,0 */
+    0x7c000164,     /* mtmsrd r0 */
+    0x4c00012c,     /* isync */
+    0x7d6201a4,     /* mtsr 2,r11 */
+    0x39a00002,     /* li r13,2 */
+    0x7d806ea6,     /* slbmfev r12,r13 */
+    0xf9801000,     /* std r12,0x1000(0) */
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
+static QTestState *run_prog(uint8_t *mem, const uint32_t *insns, size_t n)
+{
+    g_autofree char *path = NULL;
+    QTestState *qts;
+    ssize_t written;
+    int fd;
+
+    put_insns(mem, 0, prog_start, ARRAY_SIZE(prog_start));
+    put_insns(mem, 0xc00, insns, n);
+    put_insns(mem, 0xc00 + n * 4, prog_done, ARRAY_SIZE(prog_done));
+
+    fd = g_file_open_tmp("qtest-ppc-bridge-XXXXXX", &path, NULL);
+    g_assert(fd != -1);
+    written = write(fd, mem, PROG_SIZE);
+    close(fd);
+    g_assert_cmpint(written, ==, PROG_SIZE);
+
+    qts = qtest_initf("-M none -m 128M -cpu 970 -accel tcg "
+                      "-device loader,file=%s,addr=0,cpu-num=0", path);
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
+static void test_mtsr(void)
+{
+    g_autofree uint8_t *mem = g_malloc0(PROG_SIZE);
+    QTestState *qts = run_prog(mem, prog_mtsr, ARRAY_SIZE(prog_mtsr));
+
+    g_assert_cmphex(qtest_readq(qts, RESULT), ==,
+                    ((uint64_t)(MTSR_VALUE & SR_VSID) << SLB_VSID_SHIFT) |
+                    SLB_KS | SLB_KP | SLB_N | SLB_L);
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (qtest_has_accel("tcg") && qtest_has_cpu_model("970")) {
+        qtest_add_func("/ppc/bridge/mtsr", test_mtsr);
+    }
+
+    return g_test_run();
+}
-- 
2.54.0 (Apple Git-157)


