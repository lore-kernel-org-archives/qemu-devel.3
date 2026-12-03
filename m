Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B335606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FqILWwxl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7R3-0000Kx-WC; Thu, 03 Dec 2026 09:05:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pg-0007H8-BB; Thu, 03 Dec 2026 09:03:58 -0500
Received: from smtp47.tsinghua.edu.cn ([101.6.4.71] helo=tsinghua.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pd-0000rj-CN; Thu, 03 Dec 2026 09:03:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=zDNwvy+65DkZUg+C2Nlg4f/J+u99wWjook
 FRirWVl30=; b=FqILWwxlLguYwGXp6VJ8yin6/LqynztPYSS4Zf6u0mlIzo9Tf8
 A3TTIKz0F2rO8ET+FJkJ9Q0xIn1qUJsbrFQHtFDrfGjxxrt2DmeDXH8PatJu2DB2
 z7hmF9TJjXvPH0uMSA10ybwQcMuzmnmkOai5htrsNJicStb68YnjFX234=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S18;
 Thu, 03 Dec 2026 22:03:45 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 16/22] hw/arm: add Radxa ROCK 5B board
Date: Thu,  3 Dec 2026 22:02:50 +0800
Message-ID: <423c00577ce5942be681c084d00a7a90440dd584.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S18
X-Coremail-Antispam: 1UD129KBjvJXoW3Xw1ktrWUXFWDGr15ur47twb_yoW3ZFy8pF
 15C3s7WrZ7WF4a9w4fXFyj9a15Xw4v9a4jqr1fu3sYyF9rtr1j9r48t3yFka9rWr4qya15
 CrZ3Xr1Sq3W5XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
 6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7
 CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCa
 FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
 Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j
 6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rV
 WUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWx
 JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8cVy7UUUUU==
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=101.6.4.71;
 envelope-from=w-yf22@mails.tsinghua.edu.cn; helo=tsinghua.edu.cn
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Add initial support for the Radxa ROCK 5B board, which uses the RK3588
SoC and 128 MiB to 16 GiB of DRAM. Support direct Linux booting.

The first -serial option drives UART2, the debug console on the ROCK 5B
header. Further -serial options connect to UART1 and UART3 through UART9
in that order.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS        |   1 +
 hw/arm/Kconfig     |   6 ++
 hw/arm/meson.build |   1 +
 hw/arm/rock-5b.c   | 200 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 208 insertions(+)
 create mode 100644 hw/arm/rock-5b.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 442d88eaac..3cb4487775 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1063,6 +1063,7 @@ M: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
 L: qemu-arm@nongnu.org
 S: Maintained
 F: hw/arm/rk3588.c
+F: hw/arm/rock-5b.c
 F: hw/misc/rockchip_cru.c
 F: hw/misc/rockchip_otp.c
 F: hw/misc/rk3588-scmci.c
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index eaa55eae29..40f7de823c 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -783,3 +783,9 @@ config RK3588
     select REGISTER
     select ROCKCHIP_SFC
     select UNIMP
+
+config ROCK5B
+    bool
+    default y
+    depends on TCG && AARCH64
+    select RK3588
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index 70c835814f..9af1e01037 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -121,5 +121,6 @@ arm_common_ss.add(when: ['CONFIG_AXIADO_EVK', 'TARGET_AARCH64'], if_true: files(
 arm_common_ss.add(files('boot.c'))
 
 arm_common_ss.add(when: 'CONFIG_RK3588', if_true: files('rk3588.c'))
+arm_common_ss.add(when: 'CONFIG_ROCK5B', if_true: files('rock-5b.c'))
 
 hw_common_arch += {'arm': arm_common_ss}
diff --git a/hw/arm/rock-5b.c b/hw/arm/rock-5b.c
new file mode 100644
index 0000000000..7906d53175
--- /dev/null
+++ b/hw/arm/rock-5b.c
@@ -0,0 +1,200 @@
+/*
+ * Radxa ROCK 5B Board emulation
+ *
+ * Copyright (C) 2026 Process Mission
+ *
+ * Authors:
+ *    Chao Liu <chao.liu@processmission.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/error-report.h"
+#include "qemu/module.h"
+#include "qemu/units.h"
+#include "qapi/error.h"
+#include "hw/arm/boot.h"
+#include "hw/arm/rk3588.h"
+#include "hw/core/boards.h"
+#include "hw/core/qdev-properties-system.h"
+#include "system/address-spaces.h"
+#include "system/device_tree.h"
+#include "system/kvm.h"
+#include "system/qtest.h"
+#include "system/system.h"
+
+#define TYPE_ROCK5B_MACHINE MACHINE_TYPE_NAME("rock-5b")
+OBJECT_DECLARE_SIMPLE_TYPE(Rock5BMachineState, ROCK5B_MACHINE)
+
+enum {
+    ROCK5B_LOW_RAM,
+    ROCK5B_HIGH_RAM,
+};
+
+static const MemMapEntry rock5b_memmap[] = {
+    [ROCK5B_LOW_RAM]  = { 0x000000000, 0x0f0000000 },
+    [ROCK5B_HIGH_RAM] = { 0x100000000, 0x310000000 },
+};
+
+/* Match the low-memory reservation made by Rockchip U-Boot for BL31. */
+#define ROCK5B_FIRMWARE_RESERVED_SIZE (2 * MiB)
+/* UART2 drives the board's debug header. */
+#define ROCK5B_CONSOLE_UART 2
+
+struct Rock5BMachineState {
+    MachineState parent_obj;
+
+    RK3588SoCState soc;
+    MemoryRegion low_ram;
+    MemoryRegion high_ram;
+    uint64_t low_ram_size;
+    uint64_t high_ram_size;
+    struct arm_boot_info binfo;
+};
+
+/*
+ * The first -serial option drives the debug console; further options
+ * connect to the remaining UARTs in index order.
+ */
+static void rock5b_connect_serial(Rock5BMachineState *s)
+{
+    unsigned int hd = 1;
+
+    /* UART0 in the PMU power domain is not modeled. */
+    for (unsigned int i = 1; i < RK3588_NUM_UARTS; i++) {
+        g_autofree char *prop = g_strdup_printf("uart%u-chardev", i);
+
+        qdev_prop_set_chr(DEVICE(&s->soc), prop,
+                          serial_hd(i == ROCK5B_CONSOLE_UART ? 0 : hd++));
+    }
+}
+
+/*
+ * arm_load_dtb() replaces the memory nodes with a single node for low RAM;
+ * add the RAM above the peripheral hole.
+ */
+static void rock5b_modify_dtb(const struct arm_boot_info *binfo, void *fdt)
+{
+    const Rock5BMachineState *s = container_of(binfo, Rock5BMachineState,
+                                               binfo);
+    hwaddr base = rock5b_memmap[ROCK5B_HIGH_RAM].base;
+    g_autofree char *node = NULL;
+    uint32_t acells, scells;
+
+    if (!s->high_ram_size) {
+        return;
+    }
+
+    acells = qemu_fdt_getprop_cell(fdt, "/", "#address-cells", NULL,
+                                   &error_fatal);
+    scells = qemu_fdt_getprop_cell(fdt, "/", "#size-cells", NULL,
+                                   &error_fatal);
+    node = g_strdup_printf("/memory@%" HWADDR_PRIx, base);
+    qemu_fdt_add_subnode(fdt, node);
+    qemu_fdt_setprop_string(fdt, node, "device_type", "memory");
+    if (qemu_fdt_setprop_sized_cells(fdt, node, "reg", acells, base,
+                                     scells, s->high_ram_size) < 0) {
+        error_report("rock-5b: device tree cells cannot describe RAM "
+                     "above 4 GiB");
+        exit(EXIT_FAILURE);
+    }
+}
+
+/*
+ * arm_load_kernel() enters Linux at EL2, keeps the SMC PSCI conduit and
+ * registers the CPU reset handlers.
+ */
+static void rock5b_direct_boot(Rock5BMachineState *s)
+{
+    s->binfo.ram_size = s->low_ram_size - ROCK5B_FIRMWARE_RESERVED_SIZE;
+    s->binfo.loader_start = ROCK5B_FIRMWARE_RESERVED_SIZE;
+    s->binfo.board_id = -1;
+    s->binfo.psci_conduit = QEMU_PSCI_CONDUIT_SMC;
+    s->binfo.modify_dtb = rock5b_modify_dtb;
+    arm_load_kernel(&s->soc.cpu[0], MACHINE(s), &s->binfo);
+}
+
+static void rock5b_init(MachineState *ms)
+{
+    Rock5BMachineState *s = ROCK5B_MACHINE(ms);
+
+    if (ms->ram_size < 128 * MiB || ms->ram_size > 16 * GiB) {
+        error_report("rock-5b: memory size must be between "
+                     "128 MiB and 16 GiB");
+        exit(EXIT_FAILURE);
+    }
+
+    if (kvm_enabled()) {
+        error_report("rock-5b: KVM is not supported");
+        exit(EXIT_FAILURE);
+    }
+
+    if (ms->firmware) {
+        error_report("rock-5b: -bios is not supported");
+        exit(EXIT_FAILURE);
+    }
+    if (ms->kernel_filename) {
+        if (!ms->dtb) {
+            error_report("rock-5b: direct Linux boot requires -dtb");
+            exit(EXIT_FAILURE);
+        }
+    } else if (!qtest_enabled()) {
+        error_report("rock-5b: supply a Linux kernel with -kernel");
+        exit(EXIT_FAILURE);
+    }
+
+    /* Initialize the SoC object. */
+    object_initialize_child(OBJECT(s), "soc", &s->soc, TYPE_RK3588_SOC);
+    object_property_set_link(OBJECT(&s->soc), "memory",
+                             OBJECT(get_system_memory()), &error_abort);
+    rock5b_connect_serial(s);
+    qdev_realize(DEVICE(&s->soc), NULL, &error_fatal);
+
+    s->low_ram_size = MIN(ms->ram_size,
+                          rock5b_memmap[ROCK5B_LOW_RAM].size);
+    s->high_ram_size = ms->ram_size - s->low_ram_size;
+    memory_region_init_alias(&s->low_ram, OBJECT(s), "rock-5b.low-ram",
+                             ms->ram, 0, s->low_ram_size);
+    memory_region_add_subregion(get_system_memory(),
+                                rock5b_memmap[ROCK5B_LOW_RAM].base,
+                                &s->low_ram);
+    if (s->high_ram_size) {
+        memory_region_init_alias(&s->high_ram, OBJECT(s),
+                                 "rock-5b.high-ram", ms->ram,
+                                 s->low_ram_size, s->high_ram_size);
+        memory_region_add_subregion(get_system_memory(),
+                                    rock5b_memmap[ROCK5B_HIGH_RAM].base,
+                                    &s->high_ram);
+    }
+
+    rock5b_direct_boot(s);
+}
+
+static void rock5b_class_init(ObjectClass *oc, const void *data)
+{
+    MachineClass *mc = MACHINE_CLASS(oc);
+
+    mc->desc = "Radxa ROCK 5B";
+    mc->init = rock5b_init;
+    mc->default_ram_size = 2 * GiB;
+    mc->default_ram_id = "rock-5b.ram";
+    mc->min_cpus = RK3588_NUM_CPUS;
+    mc->default_cpus = RK3588_NUM_CPUS;
+    mc->max_cpus = RK3588_NUM_CPUS;
+    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-a55");
+}
+
+static const TypeInfo rock5b_typeinfo = {
+    .name = TYPE_ROCK5B_MACHINE,
+    .parent = TYPE_MACHINE,
+    .instance_size = sizeof(Rock5BMachineState),
+    .class_init = rock5b_class_init,
+};
+
+static void rock5b_register_types(void)
+{
+    type_register_static(&rock5b_typeinfo);
+}
+
+type_init(rock5b_register_types)
-- 
2.53.0


