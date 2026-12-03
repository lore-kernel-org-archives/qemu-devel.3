Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F3A606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kY+Xzy18
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7Qq-00088w-1P; Thu, 03 Dec 2026 09:05:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pq-0007Io-2t; Thu, 03 Dec 2026 09:04:09 -0500
Received: from smtp46.tsinghua.edu.cn ([101.6.4.70] helo=tsinghua.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pm-0000ta-Ea; Thu, 03 Dec 2026 09:04:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=vr+WapsZOaiBk9MxhVap5Moe4NeB950ugw
 xu7OAmEcE=; b=kY+Xzy18qllcyKnM8o+BNOFjIMOtGM4T1vQxcie87ksdcLZRYU
 FokZk1cjdTr/rl6fCceg2NqD3vnrpwzuEtPdum0/DaS0bQpeeBSc2ARFcbDMNyq+
 ug/5OVaUY8ky5olr5T8hgoBR7CA3aRsSJZ4FvhY1ADveQYMKvQGhjrfeg=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S22;
 Thu, 03 Dec 2026 22:03:55 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 20/22] hw/arm/rock-5b: add firmware booting
Date: Thu,  3 Dec 2026 22:02:54 +0800
Message-ID: <bca2bea747cdf5017e720d496fd25019cf4766f2.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S22
X-Coremail-Antispam: 1UD129KBjvAXoW3Zr4kWFWkJr17AF4DtFW7twb_yoW8GrW8Ko
 WxGF1Fy3yFgr4xur4v9a4xXrWUAr1DK3srX3y5uFsIg3W7Aw1Ut3WrKws5Wan3trWFy348
 Xr4FvryIqa42vryfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UjIYCTnIWjp_UUUOf7k0a2IF6F4UM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
 x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
 I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2
 F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjx
 v20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
 z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
 IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv
 7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMx
 kF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5XwCF04k20xvY0x0EwIxGrwCFx2IqxVCF
 s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
 1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5
 JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj4
 0_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_
 Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=101.6.4.70;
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

Load U-Boot SPL at address zero with -bios and start it at EL3. SPL
loads TF-A BL31 and U-Boot from SPI NOR, with BL31 providing firmware
services. Keep QEMU PSCI and SCMI services for direct Linux boot only.

Initialize DRAM handoff data from the configured RAM size, and restore
it with the SPI boot-source and HPTIMER state on reset.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 hw/arm/rk3588.c         |  22 ----
 hw/arm/rock-5b.c        | 240 +++++++++++++++++++++++++++++++++++++---
 include/hw/arm/rk3588.h |   3 +-
 3 files changed, 227 insertions(+), 38 deletions(-)

diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
index 9b800ad4c7..f26f4bb039 100644
--- a/hw/arm/rk3588.c
+++ b/hw/arm/rk3588.c
@@ -21,7 +21,6 @@
 #include "hw/cpu/cluster.h"
 #include "hw/misc/rk3588-grf.h"
 #include "hw/misc/rk3588-pmu.h"
-#include "hw/misc/rk3588-scmci.h"
 #include "hw/misc/unimp.h"
 #include "hw/timer/rockchip-hptimer.h"
 #include "migration/vmstate.h"
@@ -32,7 +31,6 @@
 #define RK3588_MPIDR_AFF0_PER_AFF1   (1)
 
 #define RK3588_CNTFRQ                24000000
-#define RK3588_SCMI_SHMEM_BASE       0x0010f000
 #define RK3588_SFC_SPI               206
 #define RK3588_GIC_NUM_IRQS          512
 
@@ -267,21 +265,6 @@ static bool rk3588_soc_create_sfc(RK3588SoCState *s, Error **errp)
     return true;
 }
 
-static bool rk3588_soc_create_scmi(RK3588SoCState *s, Error **errp)
-{
-    SysBusDevice *scmi = SYS_BUS_DEVICE(s->scmi);
-
-    if (!sysbus_realize(scmi, errp)) {
-        return false;
-    }
-
-    memory_region_add_subregion_overlap(s->memory,
-        RK3588_SCMI_SHMEM_BASE,
-        sysbus_mmio_get_region(scmi, 0), 1);
-
-    return true;
-}
-
 static bool rk3588_soc_create_uart(RK3588SoCState *s, Error **errp)
 {
     for (unsigned int i = RK3588_FIRST_UART; i < RK3588_NUM_UARTS; i++) {
@@ -412,7 +395,6 @@ static void rk3588_soc_realize(DeviceState *dev, Error **errp)
         !rk3588_soc_create_cru(s, errp) ||
         !rk3588_soc_create_otp(s, errp) ||
         !rk3588_soc_create_sfc(s, errp) ||
-        !rk3588_soc_create_scmi(s, errp) ||
         !rk3588_soc_create_uart(s, errp) ||
         !rk3588_soc_create_grf(s, errp) ||
         !rk3588_soc_create_hptimer(s, errp)) {
@@ -476,10 +458,6 @@ static void rk3588_soc_instance_init(Object *obj)
     object_property_add_child(obj, "sfc", OBJECT(s->sfc));
     object_unref(OBJECT(s->sfc));
 
-    s->scmi = qdev_new(TYPE_RK3588_SCMCI);
-    object_property_add_child(obj, "scmi", OBJECT(s->scmi));
-    object_unref(OBJECT(s->scmi));
-
     s->hptimer = qdev_new(TYPE_ROCKCHIP_HPTIMER);
     object_property_add_child(obj, "hptimer", OBJECT(s->hptimer));
     object_unref(OBJECT(s->hptimer));
diff --git a/hw/arm/rock-5b.c b/hw/arm/rock-5b.c
index abc898c50c..210325a860 100644
--- a/hw/arm/rock-5b.c
+++ b/hw/arm/rock-5b.c
@@ -10,22 +10,29 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/datadir.h"
 #include "qemu/error-report.h"
+#include "qemu/host-utils.h"
 #include "qemu/module.h"
 #include "qemu/units.h"
 #include "qapi/error.h"
 #include "hw/arm/boot.h"
 #include "hw/arm/rk3588.h"
 #include "hw/core/boards.h"
+#include "hw/core/loader.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
+#include "hw/core/sysbus.h"
+#include "hw/misc/rk3588-scmci.h"
 #include "hw/ssi/ssi.h"
+#include "hw/timer/rockchip-hptimer.h"
 #include "system/address-spaces.h"
 #include "system/block-backend.h"
 #include "system/blockdev.h"
 #include "system/device_tree.h"
 #include "system/kvm.h"
 #include "system/qtest.h"
+#include "system/reset.h"
 #include "system/system.h"
 
 #define TYPE_ROCK5B_MACHINE MACHINE_TYPE_NAME("rock-5b")
@@ -41,11 +48,31 @@ static const MemMapEntry rock5b_memmap[] = {
     [ROCK5B_HIGH_RAM] = { 0x100000000, 0x310000000 },
 };
 
+#define ROCK5B_SPL_ADDR   0x00000000
+#define ROCK5B_SPL_SIZE   (4 * MiB)
+#define ROCK5B_BOOTSOURCE_ADDR (RK3588_SRAM_BASE + 0x10)
+#define ROCK5B_BOOTSOURCE_ID  3 /* BROM_BOOTSOURCE_FSPI_M0 */
 #define ROCK5B_FLASH_SIZE (16 * MiB)
 /* Match the low-memory reservation made by Rockchip U-Boot for BL31. */
 #define ROCK5B_FIRMWARE_RESERVED_SIZE (2 * MiB)
 /* UART2 drives the board's debug header. */
 #define ROCK5B_CONSOLE_UART 2
+#define ROCK5B_ATAGS_ADDR  (2 * MiB - 8 * KiB)
+#define ROCK5B_SCMI_SHMEM_BASE 0x0010f000
+#define ROCKCHIP_ATAG_CORE 0x54410001
+#define ROCKCHIP_ATAG_DDR_MEM 0x54410052
+
+/* Rockchip DDR firmware's ATAG_DDR_MEM layout, in little-endian order. */
+typedef struct RockchipDDRMemTag {
+    uint32_t size;
+    uint32_t magic;
+    uint32_t count;
+    uint32_t version;
+    uint64_t bank[20];
+    uint32_t flags;
+    uint32_t data[2];
+    uint32_t hash;
+} RockchipDDRMemTag;
 
 struct Rock5BMachineState {
     MachineState parent_obj;
@@ -58,6 +85,135 @@ struct Rock5BMachineState {
     struct arm_boot_info binfo;
 };
 
+/* Round down to a power-of-two capacity or its 3/4-density counterpart. */
+static uint64_t rock5b_ddr_capacity_floor(uint64_t size)
+{
+    uint64_t capacity = pow2floor(size);
+
+    if (size >= capacity + capacity / 2) {
+        capacity += capacity / 2;
+    }
+    return capacity;
+}
+
+static void rock5b_ddr_encode_group(uint64_t size, uint32_t regs[2])
+{
+    bool row_3_4 = !is_power_of_2(size);
+    uint64_t geometry = row_3_4 ? size / 3 * 4 : size;
+    unsigned channels = geometry >= 128 * MiB ? 2 : 1;
+    unsigned row = ctz64(geometry) - (channels == 2) - 10 - 3 - 1;
+    /* Rockchip's format uses row code 7 for 12 row bits. */
+    unsigned row_code = row == 12 ? 7 : row - 13;
+    uint32_t channel;
+
+    /* One rank, 10 column bits, 8 banks and 16-bit channels/SDRAM devices. */
+    channel = 1 << 9;                  /* Column bits minus 9. */
+    channel |= (row_code & 3) << 6;    /* CS0 row bits, low two bits. */
+    channel |= 1 << 2;                /* Channel width: 16 bits. */
+    channel |= 1;                     /* SDRAM device width: 16 bits. */
+    regs[0] = (channels - 1) << 12;    /* Channel count minus 1. */
+    regs[1] = (3U << 28) | (1 << 12); /* Format version 3, LPDDR4X. */
+    for (unsigned ch = 0; ch < channels; ch++) {
+        unsigned shift = 16 * ch;
+
+        regs[0] |= 1U << (28 + ch);   /* Channel present. */
+        regs[0] |= channel << shift;
+        regs[0] |= (uint32_t)row_3_4 << (30 + ch);
+        regs[1] |= (row_code >> 2) << (5 + 2 * ch); /* CS0 row high bit. */
+        regs[1] |= 1 << (2 * ch);     /* CS1 column bits minus 9. */
+    }
+}
+
+static void rock5b_ddr_encode(uint64_t ram_size, uint32_t regs[4])
+{
+    uint64_t best_size = 0, first = 0, second = 0;
+
+    /* Each OS_REG pair describes up to two channels. Prefer an even split. */
+    for (uint64_t geometry = 64 * MiB; geometry <= 8 * GiB; geometry *= 2) {
+        for (unsigned quarters = 3; quarters <= 4; quarters++) {
+            uint64_t a = geometry / 4 * quarters;
+            uint64_t b;
+
+            if (a > ram_size / 2) {
+                continue;
+            }
+            b = rock5b_ddr_capacity_floor(MIN(ram_size - a, 8 * GiB));
+            if (a + b >= best_size) {
+                first = a;
+                second = b;
+                best_size = a + b;
+            }
+        }
+    }
+
+    rock5b_ddr_encode_group(first, regs);
+    rock5b_ddr_encode_group(second, regs + 2);
+}
+
+static void rock5b_ddr_handoff(Rock5BMachineState *s)
+{
+    struct {
+        uint32_t core[5];
+        RockchipDDRMemTag ddr;
+        uint32_t end[2];
+    } QEMU_PACKED tags = { 0 };
+    uint32_t regs[RK3588_PMU1GRF_DDR_REGS];
+    unsigned count = s->high_ram_size ? 2 : 1;
+    uint32_t hash = 0x47c6a7e6;
+    const uint8_t *bytes = (const uint8_t *)&tags.ddr;
+
+    /* OS_REG bounds early relocation; DDR_MEM describes all usable RAM. */
+    rock5b_ddr_encode(MACHINE(s)->ram_size, regs);
+    for (unsigned i = 0; i < ARRAY_SIZE(regs); i++) {
+        address_space_stl_le(&address_space_memory,
+                             RK3588_PMU1GRF_OS_REG2 + i * sizeof(uint32_t),
+                             regs[i], MEMTXATTRS_UNSPECIFIED, NULL);
+    }
+
+    tags.core[0] = cpu_to_le32(ARRAY_SIZE(tags.core));
+    tags.core[1] = cpu_to_le32(ROCKCHIP_ATAG_CORE);
+    tags.ddr.size = cpu_to_le32(sizeof(tags.ddr) / sizeof(uint32_t));
+    tags.ddr.magic = cpu_to_le32(ROCKCHIP_ATAG_DDR_MEM);
+    tags.ddr.count = cpu_to_le32(count);
+    /* Bank start addresses precede bank sizes. */
+    tags.ddr.bank[0] = cpu_to_le64(rock5b_memmap[ROCK5B_LOW_RAM].base);
+    tags.ddr.bank[count] = cpu_to_le64(s->low_ram_size);
+    if (s->high_ram_size) {
+        tags.ddr.bank[1] = cpu_to_le64(rock5b_memmap[ROCK5B_HIGH_RAM].base);
+        tags.ddr.bank[count + 1] = cpu_to_le64(s->high_ram_size);
+    }
+    for (size_t i = 0; i < offsetof(RockchipDDRMemTag, hash); i++) {
+        hash ^= (hash << 5) + bytes[i] + (hash >> 2);
+    }
+    tags.ddr.hash = cpu_to_le32(hash);
+    address_space_write(&address_space_memory, ROCK5B_ATAGS_ADDR,
+                        MEMTXATTRS_UNSPECIFIED, &tags, sizeof(tags));
+}
+
+static void rock5b_reset(void *opaque)
+{
+    Rock5BMachineState *s = opaque;
+
+    /* Restore the firmware handoff state before entering SPL. */
+    rock5b_ddr_handoff(s);
+    address_space_stl_le(&address_space_memory, ROCK5B_BOOTSOURCE_ADDR,
+                         ROCK5B_BOOTSOURCE_ID, MEMTXATTRS_UNSPECIFIED, NULL);
+    address_space_stl_le(&address_space_memory,
+                         RK3588_HPTIMER_BASE + ROCKCHIP_HPTIMER_CTRL,
+                         ROCKCHIP_HPTIMER_ENABLE, MEMTXATTRS_UNSPECIFIED, NULL);
+
+    for (unsigned int i = 0; i < RK3588_NUM_CPUS; i++) {
+        ARMCPU *cpu = &s->soc.cpu[i];
+
+        cpu_reset(CPU(cpu));
+        arm_emulate_firmware_reset(CPU(cpu), 3);
+        arm_rebuild_hflags(&cpu->env);
+        if (i == 0) {
+            cpu_set_pc(CPU(cpu), ROCK5B_SPL_ADDR);
+        }
+    }
+}
+
 /*
  * The first -serial option drives the debug console; further options
  * connect to the remaining UARTs in index order.
@@ -128,6 +284,36 @@ static void rock5b_modify_dtb(const struct arm_boot_info *binfo, void *fdt)
     }
 }
 
+static void rock5b_firmware_boot(Rock5BMachineState *s)
+{
+    MachineState *ms = MACHINE(s);
+
+    for (unsigned int i = 0; i < RK3588_NUM_CPUS; i++) {
+        object_property_set_int(OBJECT(&s->soc.cpu[i]), "psci-conduit",
+                                QEMU_PSCI_CONDUIT_DISABLED,
+                                &error_abort);
+    }
+
+    if (ms->firmware) {
+        g_autofree char *filename = qemu_find_file(QEMU_FILE_TYPE_BIOS,
+                                                  ms->firmware);
+        ssize_t size;
+
+        if (!filename) {
+            error_report("rock-5b: cannot find SPL '%s'", ms->firmware);
+            exit(EXIT_FAILURE);
+        }
+        size = load_image_targphys(filename, ROCK5B_SPL_ADDR,
+                                   ROCK5B_SPL_SIZE, &error_fatal);
+        if (size <= 0) {
+            error_report("rock-5b: SPL image is empty");
+            exit(EXIT_FAILURE);
+        }
+    }
+    /* Restore the firmware handoff state after device reset. */
+    qemu_register_reset(rock5b_reset, s);
+}
+
 /*
  * arm_load_kernel() enters Linux at EL2, keeps the SMC PSCI conduit and
  * registers the CPU reset handlers.
@@ -142,6 +328,19 @@ static void rock5b_direct_boot(Rock5BMachineState *s)
     arm_load_kernel(&s->soc.cpu[0], MACHINE(s), &s->binfo);
 }
 
+static void rock5b_create_scmi(Rock5BMachineState *s)
+{
+    DeviceState *dev = qdev_new(TYPE_RK3588_SCMCI);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+
+    object_property_add_child(OBJECT(s), "scmi", OBJECT(dev));
+    object_unref(OBJECT(dev));
+    sysbus_realize(sbd, &error_fatal);
+    memory_region_add_subregion_overlap(get_system_memory(),
+                                        ROCK5B_SCMI_SHMEM_BASE,
+                                        sysbus_mmio_get_region(sbd, 0), 1);
+}
+
 static void rock5b_init(MachineState *ms)
 {
     Rock5BMachineState *s = ROCK5B_MACHINE(ms);
@@ -157,24 +356,12 @@ static void rock5b_init(MachineState *ms)
         exit(EXIT_FAILURE);
     }
 
-    if (ms->firmware) {
-        error_report("rock-5b: -bios is not supported");
-        exit(EXIT_FAILURE);
-    }
-    if (ms->kernel_filename) {
-        if (!ms->dtb) {
-            error_report("rock-5b: direct Linux boot requires -dtb");
-            exit(EXIT_FAILURE);
-        }
-    } else if (!qtest_enabled()) {
-        error_report("rock-5b: supply a Linux kernel with -kernel");
-        exit(EXIT_FAILURE);
-    }
-
     /* Initialize the SoC object. */
     object_initialize_child(OBJECT(s), "soc", &s->soc, TYPE_RK3588_SOC);
     object_property_set_link(OBJECT(&s->soc), "memory",
                              OBJECT(get_system_memory()), &error_abort);
+    qdev_prop_set_bit(DEVICE(&s->soc.gic), "has-security-extensions",
+                      ms->firmware != NULL);
     rock5b_connect_serial(s);
     qdev_realize(DEVICE(&s->soc), NULL, &error_fatal);
 
@@ -197,7 +384,30 @@ static void rock5b_init(MachineState *ms)
 
     rock5b_create_flash(s);
 
-    rock5b_direct_boot(s);
+    if (ms->kernel_filename) {
+        if (ms->firmware) {
+            error_report("rock-5b: -bios and -kernel cannot be combined");
+            exit(EXIT_FAILURE);
+        }
+        if (!ms->dtb) {
+            error_report("rock-5b: direct Linux boot requires -dtb");
+            exit(EXIT_FAILURE);
+        }
+        rock5b_create_scmi(s);
+        rock5b_direct_boot(s);
+    } else {
+        if (!ms->firmware && !qtest_enabled()) {
+            error_report("rock-5b: supply a U-Boot SPL image with -bios "
+                         "or a Linux kernel with -kernel");
+            exit(EXIT_FAILURE);
+        }
+        if (ms->dtb) {
+            error_report("rock-5b: -dtb requires -kernel; U-Boot proper "
+                         "passes the device tree from the FIT");
+            exit(EXIT_FAILURE);
+        }
+        rock5b_firmware_boot(s);
+    }
 }
 
 static void rock5b_class_init(ObjectClass *oc, const void *data)
diff --git a/include/hw/arm/rk3588.h b/include/hw/arm/rk3588.h
index f85242f464..79d414e145 100644
--- a/include/hw/arm/rk3588.h
+++ b/include/hw/arm/rk3588.h
@@ -42,6 +42,8 @@ typedef enum RK3588CpuClusterId {
 
 #define RK3588_SRAM_BASE             0xff000000
 #define RK3588_HPTIMER_BASE          0xfd8c8000
+#define RK3588_PMU1GRF_OS_REG2       0xfd58a208
+#define RK3588_PMU1GRF_DDR_REGS      4
 
 struct RK3588SoCState {
     /*< private >*/
@@ -55,7 +57,6 @@ struct RK3588SoCState {
     DeviceState *cru;
     DeviceState *otp;
     DeviceState *sfc;
-    DeviceState *scmi;
     MemoryRegion *memory;
     MemoryRegion sram;
     DeviceState *hptimer;
-- 
2.53.0


