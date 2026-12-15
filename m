Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C852E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QAjFFEa3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVFl-000886-H1; Tue, 15 Dec 2026 11:19:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFe-00084R-Mw
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:45 -0500
Received: from out-50.mta1.migadu.com ([2001:41d0:203:375::32]
 helo=mta1.migadu.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFZ-0005sX-7U
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:42 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=RCLXe2z6px4F8XHhr/h61b3JGWhsQSAlpZYIzUETmTo=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797351573; v=1; x=1797956373;
 b=QAjFFEa39suQ0p7eWvd3Tu5nXIny8s1hrn2vaQS7v/awXB2cU69SO5ZXLLwKx0X32LS/OxrU
 AeyjB7hdbMK4jU4sePLgb8qbpJHUD+IFfOh5uP2K7Vchj7U9z3aMz53nAhCENvQ8lUdZqjxpm/t
 IyFl7xmNLZbgsmPQWluwpQB4=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id 4003a828f1c2c98c;
 Tue, 15 Dec 2026 16:19:32 +0000
X-Mizu-Trace-ID: 4003a828f1c2c98c
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Subject: [PATCH 2/2] tests/tcg/aarch64: Add a test for the GICv3 running
 priority
Date: Tue, 15 Dec 2026 16:19:30 +0000
Message-ID: <20261215161930.243705-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215161930.243705-1-fuad.tabba@linux.dev>
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:203:375::32;
 envelope-from=fuad.tabba@linux.dev; helo=mta1.migadu.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Add a test checking that ICC_RPR_EL1 reads the priority of an interrupt
acknowledged with the binary point set to its maximum, on the physical
and the virtual CPU interface.

AI-used-for: tests
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tests/tcg/aarch64/system/gicv3-cpuif.c | 244 +++++++++++++++++++++++++
 tests/tcg/aarch64/system/meson.build   |   7 +
 2 files changed, 251 insertions(+)
 create mode 100644 tests/tcg/aarch64/system/gicv3-cpuif.c

diff --git a/tests/tcg/aarch64/system/gicv3-cpuif.c b/tests/tcg/aarch64/system/gicv3-cpuif.c
new file mode 100644
index 0000000000..68a05566fc
--- /dev/null
+++ b/tests/tcg/aarch64/system/gicv3-cpuif.c
@@ -0,0 +1,244 @@
+/*
+ * GICv3 CPU interface tests
+ *
+ * Acknowledge an interrupt with the binary point set to its maximum, on
+ * the physical CPU interface at EL2 and on the virtual one at EL1, and
+ * check that ICC_RPR_EL1 reads the interrupt's priority. On the virtual
+ * CPU interface, also check that the EOI deactivates the interrupt in
+ * the list register.
+ *
+ * Copyright (c) 2026 Google LLC
+ * Author: Fuad Tabba <fuad.tabba@linux.dev>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <minilib.h>
+
+/* from Linux's include/linux/stringify.h */
+#define __stringify_1(x...) #x
+#define __stringify(x...)   __stringify_1(x)
+
+#define read_sysreg(r) ({                                           \
+            uint64_t __val;                                         \
+            asm volatile("mrs %0, " __stringify(r) : "=r" (__val)); \
+            __val;                                                  \
+})
+
+#define write_sysreg(r, v) do {                     \
+        uint64_t __val = (uint64_t)(v);             \
+        asm volatile("msr " __stringify(r) ", %x0"  \
+                 : : "rZ" (__val));                 \
+} while (0)
+
+/* virt machine, GICv3 */
+#define GICD_BASE           0x08000000UL
+#define GICR_SGI_BASE       0x080b0000UL
+#define GICD_CTLR           0x000
+#define GICD_CTLR_ENGRP1NS  (1U << 1)
+#define GICD_CTLR_ARE_NS    (1U << 4)
+#define GICR_IGROUPR0       0x080
+#define GICR_ISENABLER0     0x100
+#define GICR_IPRIORITYR     0x400
+
+#define HCR_FMO             (1UL << 3)
+#define HCR_IMO             (1UL << 4)
+#define HCR_RW              (1UL << 31)
+#define ICC_SRE_SRE         (1UL << 0)
+#define ICC_SRE_ENABLE      (1UL << 3)
+#define ICH_HCR_EN          (1UL << 0)
+#define ICH_VMCR_VENG1      (1UL << 1)
+#define ICH_VMCR_VBPR1(x)   ((uint64_t)(x) << 18)
+#define ICH_VMCR_VPMR(x)    ((uint64_t)(x) << 24)
+#define ICH_LR_PRIORITY(x)  ((uint64_t)(x) << 48)
+#define ICH_LR_GROUP        (1UL << 60)
+#define ICH_LR_PENDING      (1UL << 62)
+#define ICH_LR_STATE        (3UL << 62)
+#define ESR_EC_HVC64        0x16
+
+#define TEST_SGI            0
+#define TEST_VINTID         32
+/* A multiple of 16: a GIC must implement the top 4 priority bits */
+#define TEST_PRIO           0x70
+#define MAX_BPR             7
+#define IDLE_PRIO           0xff
+
+struct ack_eoi {
+    uint64_t intid;         /* ICC_IAR1_EL1 */
+    uint64_t rpr_active;    /* ICC_RPR_EL1 after the acknowledge */
+    uint64_t rpr_idle;      /* ICC_RPR_EL1 after the EOI */
+};
+
+#define ACK_EOI                         \
+    "mrs     x1, icc_iar1_el1\n"        \
+    "isb\n"                             \
+    "mrs     x2, icc_rpr_el1\n"         \
+    "msr     icc_eoir1_el1, x1\n"       \
+    "isb\n"                             \
+    "mrs     x3, icc_rpr_el1\n"
+
+static void ack_eoi_el2(struct ack_eoi *res)
+{
+    register uint64_t intid asm("x1");
+    register uint64_t rpr_active asm("x2");
+    register uint64_t rpr_idle asm("x3");
+
+    asm volatile(ACK_EOI
+                 : "=r" (intid), "=r" (rpr_active), "=r" (rpr_idle));
+
+    res->intid = intid;
+    res->rpr_active = rpr_active;
+    res->rpr_idle = rpr_idle;
+}
+
+/* Runs ACK_EOI at EL1 and returns the ESR_EL2 of the exception back to EL2 */
+static uint64_t __attribute__((noinline)) ack_eoi_el1(struct ack_eoi *res)
+{
+    register uint64_t intid asm("x1");
+    register uint64_t rpr_active asm("x2");
+    register uint64_t rpr_idle asm("x3");
+    uint64_t esr;
+
+    asm volatile("adr     x9, 1f\n"
+                 "msr     elr_el2, x9\n"
+                 "mov     x9, #0x3c5\n"         /* EL1h, DAIF masked */
+                 "msr     spsr_el2, x9\n"
+                 "isb\n"
+                 "eret\n"
+                 "1:\n"
+                 ACK_EOI
+                 "hvc     #0\n"
+                 "el1_return:\n"
+                 "mrs     %3, esr_el2\n"
+                 : "=r" (intid), "=r" (rpr_active), "=r" (rpr_idle),
+                   "=r" (esr)
+                 : : "x9", "cc", "memory");
+
+    res->intid = intid;
+    res->rpr_active = rpr_active;
+    res->rpr_idle = rpr_idle;
+    return esr;
+}
+
+/* Every exception taken to EL2 resumes ack_eoi_el1() */
+asm(
+"    .text\n"
+"    .balign 2048\n"
+"el2_vectors:\n"
+"    .rept   16\n"
+"    b       el1_return\n"
+"    .balign 128\n"
+"    .endr\n"
+);
+
+static inline void mmio_write32(uintptr_t addr, uint32_t val)
+{
+    /* GIC registers: MMIO, MMU off at EL2 */
+    *(volatile uint32_t *)addr = val;
+}
+
+static inline void mmio_write8(uintptr_t addr, uint8_t val)
+{
+    /* GICR_IPRIORITYR<n> is byte-accessible */
+    *(volatile uint8_t *)addr = val;
+}
+
+/*
+ * The running priority is the group priority of the active interrupt
+ * for the minimum binary point, whatever the binary point was when the
+ * interrupt was acknowledged.
+ */
+static int check_rpr(const char *name, const struct ack_eoi *res,
+                     uint64_t intid)
+{
+    ml_printf("%s: INTID=%ld RPR=%lx, after EOI RPR=%lx\n", name,
+              res->intid, res->rpr_active, res->rpr_idle);
+
+    if (res->intid != intid) {
+        ml_printf("FAIL: %s: acknowledged INTID %ld, expected %ld\n", name,
+                  res->intid, intid);
+        return 1;
+    }
+    if (res->rpr_active != TEST_PRIO) {
+        ml_printf("FAIL: %s: running priority %lx, expected %x\n", name,
+                  res->rpr_active, TEST_PRIO);
+        return 1;
+    }
+    if (res->rpr_idle != IDLE_PRIO) {
+        ml_printf("FAIL: %s: EOI didn't drop the priority\n", name);
+        return 1;
+    }
+    return 0;
+}
+
+static int test_physical(void)
+{
+    struct ack_eoi res;
+
+    mmio_write32(GICD_BASE + GICD_CTLR, GICD_CTLR_ARE_NS | GICD_CTLR_ENGRP1NS);
+    mmio_write32(GICR_SGI_BASE + GICR_IGROUPR0, 1U << TEST_SGI);
+    mmio_write8(GICR_SGI_BASE + GICR_IPRIORITYR + TEST_SGI, TEST_PRIO);
+    mmio_write32(GICR_SGI_BASE + GICR_ISENABLER0, 1U << TEST_SGI);
+
+    write_sysreg(icc_pmr_el1, IDLE_PRIO);
+    write_sysreg(icc_bpr1_el1, MAX_BPR);
+    write_sysreg(icc_igrpen1_el1, 1);
+    /* TEST_SGI to this CPU: Aff3.Aff2.Aff1 are 0, target list bit 0 */
+    write_sysreg(icc_sgi1r_el1, ((uint64_t)TEST_SGI << 24) | 1);
+    asm volatile("isb");
+
+    ack_eoi_el2(&res);
+
+    return check_rpr("physical", &res, TEST_SGI);
+}
+
+static int test_virtual(void)
+{
+    struct ack_eoi res;
+    uint64_t vectors, esr, lr;
+
+    asm("adrp %0, el2_vectors\n"
+        "add %0, %0, :lo12:el2_vectors" : "=r" (vectors));
+    write_sysreg(vbar_el2, vectors);
+    write_sysreg(hcr_el2, read_sysreg(hcr_el2) | HCR_RW | HCR_IMO | HCR_FMO);
+    write_sysreg(ich_vmcr_el2, ICH_VMCR_VPMR(IDLE_PRIO) |
+                               ICH_VMCR_VBPR1(MAX_BPR) | ICH_VMCR_VENG1);
+    write_sysreg(ich_lr0_el2, ICH_LR_PENDING | ICH_LR_GROUP |
+                              ICH_LR_PRIORITY(TEST_PRIO) | TEST_VINTID);
+    write_sysreg(ich_hcr_el2, ICH_HCR_EN);
+    asm volatile("isb");
+
+    esr = ack_eoi_el1(&res);
+    if ((esr >> 26) != ESR_EC_HVC64) {
+        ml_printf("FAIL: virtual: unexpected exception, ESR_EL2=%lx\n", esr);
+        return 1;
+    }
+    if (check_rpr("virtual", &res, TEST_VINTID)) {
+        return 1;
+    }
+
+    lr = read_sysreg(ich_lr0_el2);
+    if (lr & ICH_LR_STATE) {
+        ml_printf("FAIL: virtual: EOI didn't deactivate, ICH_LR0_EL2=%lx\n",
+                  lr);
+        return 1;
+    }
+    return 0;
+}
+
+int main(void)
+{
+    int ret;
+
+    ml_printf("GICv3 CPU interface test\n");
+
+    write_sysreg(icc_sre_el2, read_sysreg(icc_sre_el2) |
+                              ICC_SRE_SRE | ICC_SRE_ENABLE);
+    asm volatile("isb");
+
+    ret = test_physical();
+    ret |= test_virtual();
+
+    return ret;
+}
diff --git a/tests/tcg/aarch64/system/meson.build b/tests/tcg/aarch64/system/meson.build
index a3cc77c1a0..9bed7ae4c9 100644
--- a/tests/tcg/aarch64/system/meson.build
+++ b/tests/tcg/aarch64/system/meson.build
@@ -79,6 +79,13 @@ tests += {
                   '-semihosting-config', 'enable=on,arg=2',
                   qemu_base_args]
   },
+  'gicv3-cpuif.c': {
+    'cflags': cflags,
+    'qemu_args': ['-M', 'virt,virtualization=on,gic-version=3',
+                  '-cpu', 'max', '-smp', '1',
+                  '-semihosting-config', 'enable=on,arg=2',
+                  qemu_base_args]
+  },
   'ttbr-baddr.c': {
     'cflags': cflags,
     'qemu_args': ['-M', 'virt,virtualization=on', '-cpu', 'max',
-- 
2.47.3


