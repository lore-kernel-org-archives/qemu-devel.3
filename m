Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB7E606A682
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IWFS27Fj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJya-0000vD-LK; Thu, 17 Dec 2026 17:29:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeEa1-0001EX-TJ; Thu, 17 Dec 2026 11:49:10 -0500
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeEZj-0003Li-Rv; Thu, 17 Dec 2026 11:43:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797525797; bh=D/y1rsMA5ogQMlHmR6/MSxhegQv++l+8ksUui1X54nc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IWFS27FjRkRfL3Jg3uxGe5c9J3NCgvgN36u4LYRxo8ZHl0i3ilCADrLuF9VfhXbax
 ItzmQCx7hxJb8eUbXszY+gMUWm+ghIozxxcPoUCDO/ALL0JP+ldD5PzoP58Nbz5+BZ
 Z1JOIt95MPRm1Qb1RFxyoDR3QrDEAVJ46nDOF7ns=
Received: from localhost.localdomain ([240e:325:6ab:c700:97a1:c6cb:d1e3:4d5f])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 8D82844F; Thu, 17 Dec 2026 23:35:24 +0800
X-QQ-mid: xmsmtpt1797521774t6ho4o9co
Message-ID: <tencent_8FD7EBE47512965A2E90A20B9D640CB3C905@qq.com>
X-QQ-XMAILINFO: M90TRUl3nOQ4efD7Osnu/GfvmgmEZyueNN3XV/fWALyG/L5QdqancsDHIGoGGJ
 KlUghcPxNBO4g1VI8XXLScGctBDwbJ1Q4i9rKW3K+VxouAbha+glQvQZDsPpbKhAT5ORTiWrJ5H9
 rZP7W1Du49UvWUZpFOdp7Jpvvg4yU3rexfKhNTNBTLb8V9Aov+GXcP+zkp9RsdHIROE/pN8hUMhl
 mcxH4p0iYtl/6xOF7HNJRQx0RdWhqS+y6nAa0NCAaMlvvpj9QmsMIchVR35DS2aiowuaHSEz5cuv
 NgjYWkfMiBW8bY44bm1w2CPk/9MFhRHRdaFrZoVaa3pT9phi8vWIqhy2U16hqADe5Om2a0VZ3O8y
 i0DsyVQk+qWz84etzutAabO2CrDGeOlEequHe7nukB5auUDfO/0wZg7XTzJZxZl9nL2qKkkCIiLw
 TCi1E49Ktgy2Vr5ORC7fBup1h72oQh2xG/ZPaIhj/xmW/2/vCwkANpoh58vprcJCbpmE6BCy93Ts
 pRO/5abaM2cvbYeM+Nj4UdilR8H4BcXITGaQWNmVkbBappahxqHh1VNhH1ATo9ouUatoIfLMvOMo
 bmfj7RYy/RVHA5IUGb8uTHIVKthrHnkyPJqrfwyMm3c7q22fnhtCe8rreEAyy1V8yCXTa284/8Eh
 PUsorANx++gH2jrUPS6Pm5gHSHoMjbQBiU5en2mC9ZlEA69zlSZyUki1aDZ5PrHWqzXcSBasVBh8
 jDBgWSrUVNm6LRiQMpjvCLMdvkk90zjXRPiGgflAgtXvgl4AU1kfPxtpz7nnF7VvoK+B/6V2mYkY
 6ShKvmz1unWI/264HCyCCkF5p6V96GsDMFYwSq888noSX+zqDktRPMcEpDdVElP3zeHdnO+mSLBx
 eeTfbrEtKX8uCEWFLwHcECS6JOrw4yup2L56V6bL2h0PxgNIhKCC8MMxBpFgwvZUJgATQh0+LT4k
 qwQ76TQyq0LpOoz+jkrJZp90Rp3hYhra/8GMG9Y7RR3t5yW/Zlx2+vQhLIC7vjN90db+gjEaQZy3
 0RvrAx35SSN7L6d1fPZ88RMrGc9LqtGxCWRlBtKAAYQunLPqspoGum72OCgLxPqNFSt7d1PwuqO6
 W3x5J3VNXUWSY0qeM9as72vmSO5jdNLINMc7NWAdiZzfvz09+DczFSOam0iQ3xDnI7id/ZyG2tV9
 NE2vW49/lfM2a4zqi2mLAJQPD9
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Paolo Bonzini <pbonzini@redhat.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH 2/4] hw/riscv: Add the SpacemiT MusePi Pro machine
Date: Thu, 17 Dec 2026 23:35:18 +0800
X-OQ-MSGID: <20261217153520.3034154-3-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217153520.3034154-1-2799485837@qq.com>
References: <20261217153520.3034154-1-2799485837@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.87; envelope-from=2799485837@qq.com;
 helo=out162-62-57-87.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:29:59 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Model eight generic RV64 harts in two clusters of four on the
SpacemiT K1 SoC. Implement the memory layout, PLIC, ACLINT and
UART0 to support booting Linux with OpenSBI.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                    |  10 +
 hw/riscv/Kconfig               |  10 +
 hw/riscv/meson.build           |   1 +
 hw/riscv/spacemit-k1.c         | 643 +++++++++++++++++++++++++++++++++
 include/hw/riscv/spacemit-k1.h |  52 +++
 5 files changed, 716 insertions(+)
 create mode 100644 hw/riscv/spacemit-k1.c
 create mode 100644 include/hw/riscv/spacemit-k1.h

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4..160f8a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1913,6 +1913,16 @@ F: include/hw/riscv/cv1800b.h
 F: tests/functional/riscv64/test_milkv_duo.py
 F: tests/qtest/milkv-duo-test.c
 
+SpacemiT MusePi Pro
+M: Chunyao Li <2799485837@qq.com>
+L: qemu-riscv@nongnu.org
+S: Maintained
+F: docs/system/riscv/spacemit-k1.rst
+F: hw/riscv/spacemit-k1.c
+F: include/hw/riscv/spacemit-k1.h
+F: tests/functional/riscv64/test_spacemit_k1.py
+F: tests/qtest/spacemit-k1-test.c
+
 RX Machines
 -----------
 rx-gdbsim
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaa..dd77d25 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -133,6 +133,16 @@ config SIFIVE_U
     select SSI_SD
     select UNIMP
 
+config SPACEMIT_K1
+    bool
+    default y
+    depends on RISCV64
+    select CPU_CLUSTER
+    select DEVICE_TREE
+    select RISCV_ACLINT
+    select SERIAL_MM
+    select SIFIVE_PLIC
+
 config SPIKE
     bool
     default y
diff --git a/hw/riscv/meson.build b/hw/riscv/meson.build
index b601087..a8cb822 100644
--- a/hw/riscv/meson.build
+++ b/hw/riscv/meson.build
@@ -9,6 +9,7 @@ riscv_ss.add(files('riscv_hart.c'))
 riscv_ss.add(when: 'CONFIG_OPENTITAN', if_true: files('opentitan.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_VIRT', if_true: files('virt.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_SERVER_PLATFORM_REF', if_true: files('server_platform_ref.c'))
+riscv_ss.add(when: 'CONFIG_SPACEMIT_K1', if_true: files('spacemit-k1.c'))
 riscv_ss.add(when: 'CONFIG_SHAKTI_C', if_true: files('shakti_c.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_E', if_true: files('sifive_e.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_U', if_true: files('sifive_u.c'))
diff --git a/hw/riscv/spacemit-k1.c b/hw/riscv/spacemit-k1.c
new file mode 100644
index 0000000..8246763
--- /dev/null
+++ b/hw/riscv/spacemit-k1.c
@@ -0,0 +1,643 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * SpacemiT MusePi Pro machine
+ *
+ * This machine models the Linux boot path used by the eight-hart K1 SoC.
+ * It intentionally uses QEMU's generic RV64 CPU rather than an X60 CPU model.
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/error-report.h"
+#include "qemu/units.h"
+#include "hw/core/loader.h"
+#include "hw/intc/riscv_aclint.h"
+#include "hw/intc/sifive_plic.h"
+#include "hw/riscv/boot.h"
+#include "hw/riscv/spacemit-k1.h"
+#include "system/address-spaces.h"
+#include "system/device_tree.h"
+#include "system/memory.h"
+#include "system/system.h"
+#include "target/riscv/cpu.h"
+#include "target/riscv/cpu-qom.h"
+
+#include <libfdt.h>
+
+#define TYPE_MUSEPI_PRO_MACHINE MACHINE_TYPE_NAME("musepi-pro")
+OBJECT_DECLARE_SIMPLE_TYPE(MusePiProMachineState, MUSEPI_PRO_MACHINE)
+#define MUSEPI_PRO_UART0_PATH "/soc/dma-bus/serial@d4017000"
+
+#define MUSEPI_PRO_DEFAULT_RAM_SIZE         (8 * GiB)
+#define MUSEPI_PRO_LARGE_RAM_SIZE           (16 * GiB)
+
+enum {
+    MUSEPI_PRO_DEV_LOW_DRAM,
+    MUSEPI_PRO_DEV_HIGH_DRAM,
+    MUSEPI_PRO_DEV_NUM,
+};
+
+static const MemMapEntry musepi_pro_memmap[MUSEPI_PRO_DEV_NUM] = {
+    [MUSEPI_PRO_DEV_LOW_DRAM] = { .base = 0, .size = 2 * GiB },
+    [MUSEPI_PRO_DEV_HIGH_DRAM] = { .base = 4 * GiB, .size = 0 },
+};
+
+const MemMapEntry spacemit_k1_memmap[K1_DEV_NUM] = {
+    [K1_DEV_SRAM] = { .base = 0xc0800000, .size = 0x40000 },
+    [K1_DEV_UART0] = { .base = 0xd4017000, .size = 0x100 },
+    [K1_DEV_PLIC] = { .base = 0xe0000000, .size = 0x4000000 },
+    [K1_DEV_CLINT] = { .base = 0xe4000000, .size = 0x10000 },
+};
+
+struct MusePiProMachineState {
+    MachineState parent_obj;
+
+    SpacemitK1SoCState soc;
+    MemoryRegion low_ram;
+    MemoryRegion high_ram;
+    int fdt_size;
+};
+
+static RISCVCPU *musepi_pro_hart(MusePiProMachineState *s,
+                                 unsigned int hartid)
+{
+    unsigned int cluster = hartid / SPACEMIT_K1_HARTS_PER_CLUSTER;
+    unsigned int index = hartid % SPACEMIT_K1_HARTS_PER_CLUSTER;
+
+    return &s->soc.cpus[cluster].harts[index];
+}
+
+static bool musepi_pro_fdt_check_reg(void *fdt, int node,
+                                     const char *device,
+                                     uint64_t base, uint64_t size,
+                                     Error **errp)
+{
+    const fdt32_t *reg;
+    uint64_t fdt_base, fdt_size;
+    int len;
+
+    reg = fdt_getprop(fdt, node, "reg", &len);
+    if (!reg || len != 4 * sizeof(*reg)) {
+        error_setg(errp, "MusePi Pro DTB has an invalid %s reg property",
+                   device);
+        return false;
+    }
+
+    fdt_base = ((uint64_t)fdt32_to_cpu(reg[0]) << 32) |
+               fdt32_to_cpu(reg[1]);
+    fdt_size = ((uint64_t)fdt32_to_cpu(reg[2]) << 32) |
+               fdt32_to_cpu(reg[3]);
+    if (fdt_base != base || fdt_size != size) {
+        error_setg(errp, "MusePi Pro DTB %s must be at 0x%" PRIx64
+                   " with size 0x%" PRIx64, device, base, size);
+        return false;
+    }
+
+    return true;
+}
+
+static bool musepi_pro_fdt_set_memory(MachineState *machine, Error **errp)
+{
+    void *fdt = machine->fdt;
+    const MemMapEntry *low_dram = &musepi_pro_memmap[MUSEPI_PRO_DEV_LOW_DRAM];
+    const MemMapEntry *high_dram =
+        &musepi_pro_memmap[MUSEPI_PRO_DEV_HIGH_DRAM];
+    const fdt32_t reg[] = {
+        cpu_to_fdt32(low_dram->base >> 32),
+        cpu_to_fdt32((uint32_t)low_dram->base),
+        cpu_to_fdt32(low_dram->size >> 32),
+        cpu_to_fdt32((uint32_t)low_dram->size),
+        cpu_to_fdt32(high_dram->base >> 32),
+        cpu_to_fdt32((uint32_t)high_dram->base),
+        cpu_to_fdt32((machine->ram_size - low_dram->size) >> 32),
+        cpu_to_fdt32((uint32_t)(machine->ram_size -
+                                low_dram->size)),
+    };
+    const fdt32_t *prop;
+    int root = 0;
+    int node = -1;
+    int child;
+    int len;
+    int ret;
+
+    fdt_for_each_subnode(child, fdt, root) {
+        const char *device_type = fdt_getprop(fdt, child, "device_type", &len);
+
+        if (device_type && len == sizeof("memory") &&
+            !strcmp(device_type, "memory")) {
+            if (node >= 0) {
+                error_setg(errp, "MusePi Pro DTB has multiple memory nodes");
+                return false;
+            }
+            node = child;
+        }
+    }
+
+    if (node < 0) {
+        node = fdt_add_subnode(fdt, root, "memory@0");
+        if (node < 0) {
+            error_setg(errp, "cannot add MusePi Pro memory node: %s",
+                       fdt_strerror(node));
+            return false;
+        }
+    }
+
+    ret = fdt_setprop_string(fdt, node, "device_type", "memory");
+    if (ret < 0) {
+        error_setg(errp, "cannot set MusePi Pro memory device_type: %s",
+                   fdt_strerror(ret));
+        return false;
+    }
+
+    prop = fdt_getprop(fdt, node, "reg", &len);
+    if (!prop || len != sizeof(reg) || memcmp(prop, reg, sizeof(reg))) {
+        ret = fdt_setprop(fdt, node, "reg", reg, sizeof(reg));
+        if (ret < 0) {
+            error_setg(errp, "cannot set MusePi Pro memory map: %s",
+                       fdt_strerror(ret));
+            return false;
+        }
+    }
+
+    return true;
+}
+
+static bool musepi_pro_validate_fdt(MusePiProMachineState *s, Error **errp)
+{
+    MachineState *machine = MACHINE(s);
+    void *fdt = machine->fdt;
+    const fdt32_t *prop;
+    int len;
+    int cpus;
+    int plic;
+    int clint;
+    int uart0;
+    int cpu_child;
+    unsigned int cpu_count = 0;
+    unsigned int hartid;
+    const MemMapEntry *plic_map = &spacemit_k1_memmap[K1_DEV_PLIC];
+    const MemMapEntry *clint_map = &spacemit_k1_memmap[K1_DEV_CLINT];
+    const MemMapEntry *uart0_map = &spacemit_k1_memmap[K1_DEV_UART0];
+
+    if (fdt_node_check_compatible(fdt, 0, "spacemit,musepi-pro") ||
+        fdt_node_check_compatible(fdt, 0, "spacemit,k1")) {
+        error_setg(errp, "MusePi Pro requires a DTB compatible with "
+                   "spacemit,musepi-pro and spacemit,k1");
+        return false;
+    }
+
+    prop = fdt_getprop(fdt, 0, "#address-cells", &len);
+    if (!prop || len != sizeof(*prop) || fdt32_to_cpu(*prop) != 2) {
+        error_setg(errp, "MusePi Pro DTB root must use two address cells");
+        return false;
+    }
+    prop = fdt_getprop(fdt, 0, "#size-cells", &len);
+    if (!prop || len != sizeof(*prop) || fdt32_to_cpu(*prop) != 2) {
+        error_setg(errp, "MusePi Pro DTB root must use two size cells");
+        return false;
+    }
+
+    cpus = fdt_path_offset(fdt, "/cpus");
+    prop = cpus >= 0 ? fdt_getprop(fdt, cpus, "timebase-frequency",
+                                   &len) : NULL;
+    if (!prop || len != sizeof(*prop) ||
+        fdt32_to_cpu(*prop) != SPACEMIT_K1_TIMEBASE_FREQ) {
+        error_setg(errp, "MusePi Pro DTB must specify a 24 MHz timebase");
+        return false;
+    }
+
+    for (hartid = 0; hartid < SPACEMIT_K1_NUM_HARTS; hartid++) {
+        g_autofree char *node = g_strdup_printf("/cpus/cpu@%x", hartid);
+        int offset = fdt_path_offset(fdt, node);
+        const fdt32_t *reg;
+        const char *device_type;
+        const char *status;
+
+        if (offset < 0) {
+            error_setg(errp, "MusePi Pro DTB is missing hart %u", hartid);
+            return false;
+        }
+        reg = fdt_getprop(fdt, offset, "reg", &len);
+        if (!reg || len != sizeof(*reg) || fdt32_to_cpu(*reg) != hartid) {
+            error_setg(errp, "MusePi Pro DTB hart %u has an invalid reg",
+                       hartid);
+            return false;
+        }
+        device_type = fdt_getprop(fdt, offset, "device_type", &len);
+        if (!device_type || len != sizeof("cpu") ||
+            strcmp(device_type, "cpu")) {
+            error_setg(errp, "MusePi Pro DTB hart %u must have "
+                       "device_type cpu", hartid);
+            return false;
+        }
+        status = fdt_getprop(fdt, offset, "status", &len);
+        if (status &&
+            !((len == sizeof("okay") && !strcmp(status, "okay")) ||
+              (len == sizeof("ok") && !strcmp(status, "ok")))) {
+            error_setg(errp, "MusePi Pro DTB hart %u must be enabled",
+                       hartid);
+            return false;
+        }
+        riscv_isa_write_fdt(musepi_pro_hart(s, hartid), fdt, node);
+
+    }
+
+    fdt_for_each_subnode(cpu_child, fdt, cpus) {
+        const char *name = fdt_get_name(fdt, cpu_child, NULL);
+        int type_len;
+        const char *device_type = fdt_getprop(fdt, cpu_child, "device_type",
+                                              &type_len);
+
+        if ((name && g_str_has_prefix(name, "cpu@")) ||
+            (device_type && type_len == sizeof("cpu") &&
+             !strcmp(device_type, "cpu"))) {
+            cpu_count++;
+        }
+    }
+    if (cpu_count != SPACEMIT_K1_NUM_HARTS) {
+        error_setg(errp, "MusePi Pro DTB must describe exactly eight harts");
+        return false;
+    }
+
+    plic = fdt_node_offset_by_compatible(fdt, -1, "spacemit,k1-plic");
+    if (plic < 0 ||
+        !musepi_pro_fdt_check_reg(fdt, plic, "PLIC", plic_map->base,
+                                  plic_map->size, errp)) {
+        if (plic < 0) {
+            error_setg(errp, "MusePi Pro DTB is missing the K1 PLIC");
+        }
+        return false;
+    }
+    prop = fdt_getprop(fdt, plic, "riscv,ndev", &len);
+    if (!prop || len != sizeof(*prop) || fdt32_to_cpu(*prop) != 159) {
+        error_setg(errp, "MusePi Pro DTB PLIC must expose 159 sources");
+        return false;
+    }
+
+    clint = fdt_node_offset_by_compatible(fdt, -1, "spacemit,k1-clint");
+    if (clint < 0 ||
+        !musepi_pro_fdt_check_reg(fdt, clint, "CLINT", clint_map->base,
+                                  clint_map->size, errp)) {
+        if (clint < 0) {
+            error_setg(errp, "MusePi Pro DTB is missing the K1 CLINT");
+        }
+        return false;
+    }
+
+    uart0 = fdt_path_offset(fdt, MUSEPI_PRO_UART0_PATH);
+    if (uart0 < 0) {
+        error_setg(errp, "MusePi Pro DTB is missing UART0");
+        return false;
+    }
+    if (fdt_node_check_compatible(fdt, uart0, "ns16550a") &&
+        fdt_node_check_compatible(fdt, uart0, "spacemit,k1-uart")) {
+        error_setg(errp, "MusePi Pro DTB UART0 must use a supported UART");
+        return false;
+    }
+    if (!musepi_pro_fdt_check_reg(fdt, uart0, "UART0", uart0_map->base,
+                                  uart0_map->size, errp)) {
+        return false;
+    }
+    prop = fdt_getprop(fdt, uart0, "interrupts", &len);
+    if (!prop || len != sizeof(*prop) ||
+        fdt32_to_cpu(*prop) != SPACEMIT_K1_UART0_IRQ) {
+        error_setg(errp, "MusePi Pro DTB UART0 must use interrupt 42");
+        return false;
+    }
+    prop = fdt_getprop(fdt, uart0, "reg-shift", &len);
+    if (!prop || len != sizeof(*prop) || fdt32_to_cpu(*prop) != 2) {
+        error_setg(errp, "MusePi Pro DTB UART0 must use reg-shift 2");
+        return false;
+    }
+    prop = fdt_getprop(fdt, uart0, "reg-io-width", &len);
+    if (!prop || len != sizeof(*prop) || fdt32_to_cpu(*prop) != 4) {
+        error_setg(errp, "MusePi Pro DTB UART0 must use 32-bit accesses");
+        return false;
+    }
+
+    if (!musepi_pro_fdt_set_memory(machine, errp)) {
+        return false;
+    }
+
+    if (fdt_path_offset(fdt, "/chosen") < 0 &&
+        fdt_add_subnode(fdt, 0, "chosen") < 0) {
+        error_setg(errp, "cannot add MusePi Pro /chosen node");
+        return false;
+    }
+
+    uart0 = fdt_path_offset(fdt, MUSEPI_PRO_UART0_PATH);
+    prop = fdt_getprop(fdt, uart0, "clock-frequency", &len);
+    if (!prop || len != sizeof(*prop) ||
+        fdt32_to_cpu(*prop) != SPACEMIT_K1_UART0_CLOCK_FREQ) {
+        error_setg(errp, "MusePi Pro DTB UART0 must use a 1.8432 MHz clock");
+        return false;
+    }
+
+    return true;
+}
+
+static void musepi_pro_map_memory(MusePiProMachineState *s)
+{
+    MachineState *machine = MACHINE(s);
+    MemoryRegion *system_memory = get_system_memory();
+    const MemMapEntry *low_dram =
+        &musepi_pro_memmap[MUSEPI_PRO_DEV_LOW_DRAM];
+    const MemMapEntry *high_dram =
+        &musepi_pro_memmap[MUSEPI_PRO_DEV_HIGH_DRAM];
+    uint64_t low_size = MIN(machine->ram_size, low_dram->size);
+    uint64_t high_size = machine->ram_size - low_size;
+
+    memory_region_init_alias(&s->low_ram, OBJECT(machine),
+                             "musepi-pro.low-ram", machine->ram,
+                             0, low_size);
+    memory_region_add_subregion(system_memory, low_dram->base, &s->low_ram);
+
+    if (high_size) {
+        memory_region_init_alias(&s->high_ram, OBJECT(machine),
+                                 "musepi-pro.high-ram", machine->ram,
+                                 low_size, high_size);
+        memory_region_add_subregion(system_memory, high_dram->base,
+                                    &s->high_ram);
+    }
+}
+
+static bool musepi_pro_validate_machine(MachineState *machine)
+{
+    const CpuTopology *smp = &machine->smp;
+
+    if (machine->cpu_type &&
+        strcmp(machine->cpu_type, TYPE_RISCV_CPU_BASE64)) {
+        error_report("musepi-pro requires the generic rv64 CPU model");
+        return false;
+    }
+
+    if (smp->cpus != SPACEMIT_K1_NUM_HARTS ||
+        smp->max_cpus != SPACEMIT_K1_NUM_HARTS ||
+        smp->sockets != 1 ||
+        smp->clusters != SPACEMIT_K1_NUM_CLUSTERS ||
+        smp->cores != SPACEMIT_K1_HARTS_PER_CLUSTER ||
+        smp->threads != 1) {
+        error_report("musepi-pro requires "
+                     "cpus=8,sockets=1,clusters=2,cores=4,threads=1,maxcpus=8");
+        return false;
+    }
+
+    if (machine->ram_size != MUSEPI_PRO_DEFAULT_RAM_SIZE &&
+        machine->ram_size != MUSEPI_PRO_LARGE_RAM_SIZE) {
+        error_report("musepi-pro supports 8 GiB or 16 GiB of RAM");
+        return false;
+    }
+
+    return true;
+}
+
+static void spacemit_k1_soc_realize(DeviceState *dev, Error **errp)
+{
+    SpacemitK1SoCState *s = SPACEMIT_K1_SOC(dev);
+    MachineState *machine = MACHINE(qdev_get_machine());
+    const MemMapEntry *sram = &spacemit_k1_memmap[K1_DEV_SRAM];
+    const MemMapEntry *uart0 = &spacemit_k1_memmap[K1_DEV_UART0];
+    const MemMapEntry *plic = &spacemit_k1_memmap[K1_DEV_PLIC];
+    const MemMapEntry *clint = &spacemit_k1_memmap[K1_DEV_CLINT];
+    unsigned int cluster;
+    g_autofree char *plic_hart_config = NULL;
+
+    if (!memory_region_init_ram(&s->sram, OBJECT(dev), "spacemit-k1.sram",
+                                sram->size, errp)) {
+        return;
+    }
+    memory_region_add_subregion(get_system_memory(), sram->base, &s->sram);
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        qdev_prop_set_string(DEVICE(&s->cpus[cluster]), "cpu-type",
+                             machine->cpu_type);
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->cpus[cluster]), errp)) {
+            return;
+        }
+    }
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        if (!qdev_realize(DEVICE(&s->clusters[cluster]), NULL, errp)) {
+            return;
+        }
+    }
+
+    plic_hart_config = riscv_plic_hart_config_string(SPACEMIT_K1_NUM_HARTS);
+    s->plic = sifive_plic_create(get_system_memory(),
+        plic->base, plic_hart_config, SPACEMIT_K1_NUM_HARTS, 0,
+        SPACEMIT_K1_PLIC_NUM_SOURCES,
+        SPACEMIT_K1_PLIC_NUM_PRIORITIES,
+        0x0, 0x1000, 0x2000, 0x80, 0x200000, 0x1000,
+        plic->size);
+
+    s->swi = riscv_aclint_swi_create(get_system_memory(), clint->base, 0,
+                                     SPACEMIT_K1_NUM_HARTS, false);
+    s->mtimer = riscv_aclint_mtimer_create(get_system_memory(),
+        clint->base + RISCV_ACLINT_SWI_SIZE,
+        RISCV_ACLINT_DEFAULT_MTIMER_SIZE, 0, SPACEMIT_K1_NUM_HARTS,
+        RISCV_ACLINT_DEFAULT_MTIMECMP, RISCV_ACLINT_DEFAULT_MTIME,
+        SPACEMIT_K1_TIMEBASE_FREQ, true);
+
+    memory_region_init(&s->uart0_mem, OBJECT(dev), "spacemit-k1.uart0",
+                       uart0->size);
+    memory_region_add_subregion(get_system_memory(), uart0->base,
+                                &s->uart0_mem);
+    s->uart0 = serial_mm_init(
+        &s->uart0_mem, 0, 2,
+        qdev_get_gpio_in(s->plic, SPACEMIT_K1_UART0_IRQ),
+        115200, serial_hd(0), DEVICE_LITTLE_ENDIAN);
+}
+
+static void musepi_pro_machine_init(MachineState *machine)
+{
+    MusePiProMachineState *s = MUSEPI_PRO_MACHINE(machine);
+    const MemMapEntry *low_dram =
+        &musepi_pro_memmap[MUSEPI_PRO_DEV_LOW_DRAM];
+    const MemMapEntry *sram = &spacemit_k1_memmap[K1_DEV_SRAM];
+    RISCVBootInfo boot_info;
+    hwaddr firmware_load_addr = 0;
+    hwaddr firmware_end_addr;
+    hwaddr fdt_load_addr = 0;
+    uint64_t kernel_entry = 0;
+    Error *local_err = NULL;
+
+    if (!musepi_pro_validate_machine(machine)) {
+        exit(EXIT_FAILURE);
+    }
+
+    musepi_pro_map_memory(s);
+    if (!qdev_realize(DEVICE(&s->soc), NULL, &local_err)) {
+        error_report_err(local_err);
+        exit(EXIT_FAILURE);
+    }
+
+    riscv_boot_info_init_discontig_mem(
+        &boot_info, &s->soc.cpus[0], low_dram->base, low_dram->size);
+
+    if (machine->dtb) {
+        machine->fdt = load_device_tree(machine->dtb, &s->fdt_size);
+        if (!machine->fdt) {
+            error_report("failed to load MusePi Pro device tree");
+            exit(EXIT_FAILURE);
+        }
+        if (!musepi_pro_validate_fdt(s, &local_err)) {
+            error_report_err(local_err);
+            exit(EXIT_FAILURE);
+        }
+    } else if (machine->kernel_filename || !machine->firmware ||
+               strcmp(machine->firmware, "none")) {
+        error_report("musepi-pro firmware and Linux boot require -dtb");
+        exit(EXIT_FAILURE);
+    }
+
+    firmware_end_addr = riscv_find_and_load_firmware(
+        machine, &boot_info, riscv_default_firmware_name(&s->soc.cpus[0]),
+        &firmware_load_addr, NULL);
+    if (firmware_end_addr > low_dram->base + low_dram->size ||
+        firmware_end_addr < firmware_load_addr) {
+        error_report("MusePi Pro firmware must fit in the low 2 GiB RAM bank");
+        exit(EXIT_FAILURE);
+    }
+
+    if (machine->kernel_filename) {
+        if (machine->firmware && !strcmp(machine->firmware, "none")) {
+            error_report("musepi-pro Linux boot requires OpenSBI firmware");
+            exit(EXIT_FAILURE);
+        }
+        riscv_load_kernel(machine, &boot_info,
+                          MAX(riscv_calc_kernel_start_addr(&boot_info,
+                                                           firmware_end_addr),
+                              low_dram->base),
+                          true, NULL);
+        if (boot_info.image_low_addr < firmware_end_addr ||
+            boot_info.image_high_addr > low_dram->base + low_dram->size ||
+            boot_info.image_high_addr < boot_info.image_low_addr) {
+            error_report("MusePi Pro Linux image overlaps firmware or "
+                         "does not fit in the low RAM bank");
+            exit(EXIT_FAILURE);
+        }
+        if (boot_info.initrd_size &&
+            (boot_info.initrd_start < boot_info.image_high_addr ||
+             boot_info.initrd_start + boot_info.initrd_size >
+                 low_dram->base + low_dram->size ||
+             boot_info.initrd_start + boot_info.initrd_size <
+                 boot_info.initrd_start)) {
+            error_report("MusePi Pro initrd overlaps the Linux image or "
+                         "does not fit in the low RAM bank");
+            exit(EXIT_FAILURE);
+        }
+        kernel_entry = boot_info.image_low_addr;
+    }
+
+    if (machine->fdt) {
+        fdt_load_addr = riscv_compute_fdt_addr(
+            low_dram->base, low_dram->size, machine, &boot_info);
+        if (fdt_load_addr + fdt_totalsize(machine->fdt) >
+                low_dram->base + low_dram->size) {
+            error_report("MusePi Pro DTB does not fit in the low RAM bank");
+            exit(EXIT_FAILURE);
+        }
+        if ((boot_info.kernel_size &&
+             boot_info.image_high_addr > fdt_load_addr) ||
+            (boot_info.initrd_size &&
+             boot_info.initrd_start + boot_info.initrd_size >
+                 fdt_load_addr)) {
+            error_report("MusePi Pro DTB overlaps the Linux image or initrd");
+            exit(EXIT_FAILURE);
+        }
+        riscv_load_fdt(fdt_load_addr, machine->fdt);
+    }
+
+    riscv_setup_rom_reset_vec(machine, &s->soc.cpus[0], firmware_load_addr,
+                              sram->base, sram->size,
+                              kernel_entry, fdt_load_addr);
+}
+
+static void musepi_pro_machine_instance_init(Object *obj)
+{
+    MusePiProMachineState *s = MUSEPI_PRO_MACHINE(obj);
+    MachineState *machine = MACHINE(obj);
+
+    object_initialize_child(obj, "soc", &s->soc, TYPE_SPACEMIT_K1_SOC);
+    machine->smp.cpus = SPACEMIT_K1_NUM_HARTS;
+    machine->smp.max_cpus = SPACEMIT_K1_NUM_HARTS;
+    machine->smp.sockets = 1;
+    machine->smp.clusters = SPACEMIT_K1_NUM_CLUSTERS;
+    machine->smp.cores = SPACEMIT_K1_HARTS_PER_CLUSTER;
+    machine->smp.threads = 1;
+}
+
+static void spacemit_k1_soc_instance_init(Object *obj)
+{
+    SpacemitK1SoCState *s = SPACEMIT_K1_SOC(obj);
+    unsigned int cluster;
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        g_autofree char *cluster_name = g_strdup_printf("cluster%u", cluster);
+
+        object_initialize_child(obj, cluster_name, &s->clusters[cluster],
+                                TYPE_CPU_CLUSTER);
+        object_initialize_child(OBJECT(&s->clusters[cluster]), "cpus",
+                                &s->cpus[cluster], TYPE_RISCV_HART_ARRAY);
+        qdev_prop_set_uint32(DEVICE(&s->clusters[cluster]), "cluster-id",
+                             cluster);
+        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "num-harts",
+                             SPACEMIT_K1_HARTS_PER_CLUSTER);
+        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "hartid-base",
+                             cluster * SPACEMIT_K1_HARTS_PER_CLUSTER);
+        qdev_prop_set_uint64(DEVICE(&s->cpus[cluster]), "resetvec",
+                             spacemit_k1_memmap[K1_DEV_SRAM].base);
+    }
+}
+
+static void musepi_pro_machine_class_init(ObjectClass *oc, const void *data)
+{
+    MachineClass *mc = MACHINE_CLASS(oc);
+    static const char *const valid_cpu_types[] = {
+        TYPE_RISCV_CPU_BASE64,
+        NULL,
+    };
+
+    mc->desc = "SpacemiT MusePi Pro (K1 Linux boot subset)";
+    mc->init = musepi_pro_machine_init;
+    mc->min_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->max_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->default_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->default_cpu_type = TYPE_RISCV_CPU_BASE64;
+    mc->valid_cpu_types = valid_cpu_types;
+    mc->default_ram_size = MUSEPI_PRO_DEFAULT_RAM_SIZE;
+    mc->default_ram_id = "musepi-pro.ram";
+    mc->smp_props.clusters_supported = true;
+}
+
+static const TypeInfo musepi_pro_machine_type = {
+    .name = TYPE_MUSEPI_PRO_MACHINE,
+    .parent = TYPE_MACHINE,
+    .instance_size = sizeof(MusePiProMachineState),
+    .instance_init = musepi_pro_machine_instance_init,
+    .class_init = musepi_pro_machine_class_init,
+};
+
+static void spacemit_k1_soc_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    dc->realize = spacemit_k1_soc_realize;
+    dc->user_creatable = false;
+}
+
+static const TypeInfo spacemit_k1_soc_type = {
+    .name = TYPE_SPACEMIT_K1_SOC,
+    .parent = TYPE_DEVICE,
+    .instance_size = sizeof(SpacemitK1SoCState),
+    .instance_init = spacemit_k1_soc_instance_init,
+    .class_init = spacemit_k1_soc_class_init,
+};
+
+static void musepi_pro_machine_register_types(void)
+{
+    type_register_static(&spacemit_k1_soc_type);
+    type_register_static(&musepi_pro_machine_type);
+}
+
+type_init(musepi_pro_machine_register_types)
diff --git a/include/hw/riscv/spacemit-k1.h b/include/hw/riscv/spacemit-k1.h
new file mode 100644
index 0000000..4d1b82b
--- /dev/null
+++ b/include/hw/riscv/spacemit-k1.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * SpacemiT K1 SoC
+ */
+
+#ifndef HW_SPACEMIT_K1_H
+#define HW_SPACEMIT_K1_H
+
+#include "exec/hwaddr.h"
+#include "hw/char/serial-mm.h"
+#include "hw/core/boards.h"
+#include "hw/cpu/cluster.h"
+#include "hw/riscv/riscv_hart.h"
+#include "system/memory.h"
+
+#define SPACEMIT_K1_NUM_CLUSTERS       2
+#define SPACEMIT_K1_HARTS_PER_CLUSTER  4
+#define SPACEMIT_K1_NUM_HARTS          8
+
+#define SPACEMIT_K1_TIMEBASE_FREQ       24000000
+#define SPACEMIT_K1_PLIC_NUM_SOURCES    160
+#define SPACEMIT_K1_PLIC_NUM_PRIORITIES 7
+#define SPACEMIT_K1_UART0_IRQ           42
+#define SPACEMIT_K1_UART0_CLOCK_FREQ    1843200
+
+enum {
+    K1_DEV_SRAM,
+    K1_DEV_UART0,
+    K1_DEV_PLIC,
+    K1_DEV_CLINT,
+    K1_DEV_NUM,
+};
+
+extern const MemMapEntry spacemit_k1_memmap[K1_DEV_NUM];
+
+#define TYPE_SPACEMIT_K1_SOC "spacemit.k1.soc"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK1SoCState, SPACEMIT_K1_SOC)
+
+struct SpacemitK1SoCState {
+    DeviceState parent_obj;
+
+    CPUClusterState clusters[SPACEMIT_K1_NUM_CLUSTERS];
+    RISCVHartArrayState cpus[SPACEMIT_K1_NUM_CLUSTERS];
+    MemoryRegion sram;
+    MemoryRegion uart0_mem;
+    DeviceState *plic;
+    DeviceState *swi;
+    DeviceState *mtimer;
+    SerialMM *uart0;
+};
+
+#endif
-- 
2.34.1


