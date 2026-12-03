Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36BF606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZN3m64BH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7RK-00014j-Ri; Thu, 03 Dec 2026 09:05:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PU-0007FI-BV; Thu, 03 Dec 2026 09:03:46 -0500
Received: from fraori-sdnproxy-3.icoremail.net ([132.226.202.154])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PR-0000pK-8b; Thu, 03 Dec 2026 09:03:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=Ti7tnhd48328m2yUQ49f/ilr/nuVEAOwiy
 8QvG4cU9Q=; b=ZN3m64BHYcWDJtPyaegWCmiwVtUSHAyCIHsTTKdEkQbyb8OTwS
 NyTr4CdLHgmm7AdbVUxtLIAUJlG83eae2P1we5DAHhxE+mCCiX6gs0xsgL6wOL95
 lSHEjjGfTbNidSoxGuuhO+1McG25enWDfOtW2w016aDObrUNJF/KeJ3Xk=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S13;
 Thu, 03 Dec 2026 22:03:33 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 11/22] hw/misc: add the RK3588 clock and reset unit
Date: Thu,  3 Dec 2026 22:02:45 +0800
Message-ID: <36bdb3b120f774ab7a151c725887319deb4e9bb4.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S13
X-Coremail-Antispam: 1UD129KBjvAXoW3Cr48CFW5GFW5ZrW8Jw43Wrg_yoW8Gr1kKo
 WvgF43Gw4rKr4xZFyFgw1jvF1xCr4vyw1kWFnxCF43Ca43Aw43G34kA3yvq3WSyryjyFs5
 Xa9Yyw1fXa48A3y8n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UjIYCTnIWjp_UUUO-7k0a2IF6F4UM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
 x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
 I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2
 F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjx
 v20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
 z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
 IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv
 7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMx
 kF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5XwCF04k20xvY0x0EwIxGrwCFx2IqxVCF
 s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
 1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8
 JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rV
 WUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4U
 JbIYCTnIWIevJa73UjIFyTuYvjxU2YhFUUUUU
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=132.226.202.154;
 envelope-from=w-yf22@mails.tsinghua.edu.cn;
 helo=fraori-sdnproxy-3.icoremail.net
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Model PLL parameters, clock selections and PLL lock status, using
Rockchip high-word write masks where applicable. Support system reset
through the two global reset registers. Other registers read as zero
and log as unimplemented.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS             |   1 +
 hw/arm/Kconfig          |   1 +
 hw/arm/rk3588.c         |  33 ++++--
 hw/misc/meson.build     |   2 +
 hw/misc/rockchip_cru.c  | 250 ++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/rk3588.h |   1 +
 6 files changed, 278 insertions(+), 10 deletions(-)
 create mode 100644 hw/misc/rockchip_cru.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 2b86c0ad38..edd12ddb34 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1063,6 +1063,7 @@ M: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
 L: qemu-arm@nongnu.org
 S: Maintained
 F: hw/arm/rk3588.c
+F: hw/misc/rockchip_cru.c
 F: hw/timer/rockchip-hptimer.c
 F: include/hw/arm/rk3588.h
 F: include/hw/timer/rockchip-hptimer.h
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index b22d0ce4f6..902c4ba377 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -780,4 +780,5 @@ config RK3588
     select ARM_GIC
     select CPU_CLUSTER
     select DW8250
+    select REGISTER
     select UNIMP
diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
index 3dbd579806..6e7cafea1c 100644
--- a/hw/arm/rk3588.c
+++ b/hw/arm/rk3588.c
@@ -41,6 +41,7 @@
 enum {
     RK3588_DEV_GIC_DIST,
     RK3588_DEV_GIC_REDIST,
+    RK3588_DEV_CRU,
     RK3588_DEV_UART1,
     RK3588_DEV_UART2,
     RK3588_DEV_UART3,
@@ -56,6 +57,7 @@ enum {
 static const MemMapEntry rk3588_memmap[] = {
     [RK3588_DEV_GIC_DIST]   = { 0xfe600000, 0x00010000 },
     [RK3588_DEV_GIC_REDIST] = { 0xfe680000, 0x00100000 },
+    [RK3588_DEV_CRU]        = { 0xfd7c0000, 0x0005c000 },
     [RK3588_DEV_UART1]      = { 0xfeb40000, 0x00010000 },
     [RK3588_DEV_UART2]      = { 0xfeb50000, 0x00010000 },
     [RK3588_DEV_UART3]      = { 0xfeb60000, 0x00010000 },
@@ -89,12 +91,6 @@ static const UnimplementedDeviceConfig rk3588_unimpl_devices[] = {
     RK3588_UNIMPLEMENTED("vccio2-ioc", 0xfd5fb000, 4 * KiB),
     RK3588_UNIMPLEMENTED("vccio6-ioc", 0xfd5fc000, 4 * KiB),
     RK3588_UNIMPLEMENTED("emmc-ioc", 0xfd5fd000, 4 * KiB),
-    RK3588_UNIMPLEMENTED("cru-ns", 0xfd7c0000, 32 * KiB),
-    RK3588_UNIMPLEMENTED("php-ppll-cru", 0xfd7c8000, 32 * KiB),
-    RK3588_UNIMPLEMENTED("pmu1-cru", 0xfd7f0000, 64 * KiB),
-    RK3588_UNIMPLEMENTED("bigcore0-cru", 0xfd810000, 8 * KiB),
-    RK3588_UNIMPLEMENTED("bigcore1-cru", 0xfd812000, 8 * KiB),
-    RK3588_UNIMPLEMENTED("dsu-cru", 0xfd818000, 16 * KiB),
     RK3588_UNIMPLEMENTED("i2c0", 0xfd880000, 64 * KiB),
     RK3588_UNIMPLEMENTED("gpio0", 0xfd8a0000, 64 * KiB),
     RK3588_UNIMPLEMENTED("pwm0", 0xfd8b0000, 64 * KiB),
@@ -206,6 +202,21 @@ static bool rk3588_soc_create_gic(RK3588SoCState *s, Error **errp)
     return true;
 }
 
+static bool rk3588_soc_create_cru(RK3588SoCState *s, Error **errp)
+{
+    SysBusDevice *cru = SYS_BUS_DEVICE(s->cru);
+
+    if (!sysbus_realize(cru, errp)) {
+        return false;
+    }
+
+    memory_region_add_subregion(s->memory,
+        rk3588_memmap[RK3588_DEV_CRU].base,
+        sysbus_mmio_get_region(cru, 0));
+
+    return true;
+}
+
 static bool rk3588_soc_create_uart(RK3588SoCState *s, Error **errp)
 {
     for (unsigned int i = RK3588_FIRST_UART; i < RK3588_NUM_UARTS; i++) {
@@ -279,14 +290,12 @@ static void rk3588_soc_realize(DeviceState *dev, Error **errp)
     }
 
     if (!rk3588_soc_create_gic(s, errp) ||
+        !rk3588_soc_create_cru(s, errp) ||
+        !rk3588_soc_create_uart(s, errp) ||
         !rk3588_soc_create_hptimer(s, errp)) {
         return;
     }
 
-    if (!rk3588_soc_create_uart(s, errp)) {
-        return;
-    }
-
     create_unimplemented_devices(OBJECT(s), s->memory, rk3588_unimpl_devices);
 
     if (!memory_region_init_ram(&s->sram, OBJECT(s), "rk3588.sram",
@@ -329,6 +338,10 @@ static void rk3588_soc_instance_init(Object *obj)
                                   "chardev");
     }
 
+    s->cru = qdev_new("rockchip-cru");
+    object_property_add_child(obj, "cru", OBJECT(s->cru));
+    object_unref(OBJECT(s->cru));
+
     s->hptimer = qdev_new(TYPE_ROCKCHIP_HPTIMER);
     object_property_add_child(obj, "hptimer", OBJECT(s->hptimer));
     object_unref(OBJECT(s->hptimer));
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 7a071af82b..374af9331b 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -182,3 +182,5 @@ system_ss.add(when: 'CONFIG_AXIADO_CLK', if_true: files('axiado_clk.c'))
 
 # Qualcomm Hexagon DSP subsystems
 system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp6ss-clk.c'))
+
+system_ss.add(when: 'CONFIG_RK3588', if_true: files('rockchip_cru.c'))
diff --git a/hw/misc/rockchip_cru.c b/hw/misc/rockchip_cru.c
new file mode 100644
index 0000000000..403a403c92
--- /dev/null
+++ b/hw/misc/rockchip_cru.c
@@ -0,0 +1,250 @@
+/*
+ * Rockchip RK3588 clock registers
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
+#include "qemu/bitops.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "hw/core/register.h"
+#include "hw/core/sysbus.h"
+#include "qom/object.h"
+#include "system/runstate.h"
+
+#define TYPE_ROCKCHIP_CRU "rockchip-cru"
+OBJECT_DECLARE_SIMPLE_TYPE(RockchipCRUState, ROCKCHIP_CRU)
+
+#define ROCKCHIP_CRU_SIZE 0x5c000
+#define ROCKCHIP_CRU_NUM_PLL_REGS (5 * 3 + 5 * 4)
+#define ROCKCHIP_CRU_NUM_REGS (ROCKCHIP_CRU_NUM_PLL_REGS + 13)
+
+struct RockchipCRUState {
+    SysBusDevice parent_obj;
+    MemoryRegion iomem;
+    RegisterInfo regs_info[ROCKCHIP_CRU_NUM_REGS];
+    uint32_t regs[ROCKCHIP_CRU_NUM_REGS];
+};
+
+#define PLL_POWER_DOWN BIT(13)
+#define PLL_LOCKED BIT(15)
+#define CRU_GLB_SRST_FST_VALUE 0x0c08
+#define CRU_GLB_SRST_SND_VALUE 0x0c0c
+
+static uint64_t rockchip_cru_masked_write(RegisterInfo *reg, uint64_t value)
+{
+    uint32_t old = *(uint32_t *)reg->data;
+    uint16_t mask = value >> 16;
+
+    return (old & ~mask) | (value & mask);
+}
+
+static void rockchip_cru_global_reset(RegisterInfo *reg, uint64_t value)
+{
+    uint16_t key = reg->access->addr == CRU_GLB_SRST_FST_VALUE ?
+                   0xfdb9 : 0xeca8;
+
+    if (value == key) {
+        qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
+    }
+}
+
+static RegisterInfo *rockchip_cru_register(RockchipCRUState *s, hwaddr offset)
+{
+    for (unsigned int i = 0; i < ARRAY_SIZE(s->regs_info); i++) {
+        if (s->regs_info[i].access->addr == offset) {
+            return &s->regs_info[i];
+        }
+    }
+    return NULL;
+}
+
+static uint64_t rockchip_cru_pll_lock(RegisterInfo *reg, uint64_t value)
+{
+    RockchipCRUState *s = ROCKCHIP_CRU(reg->opaque);
+    hwaddr base = reg->access->addr - 0x18;
+    uint32_t con0 = *(uint32_t *)rockchip_cru_register(s, base)->data;
+    uint32_t con1 = *(uint32_t *)rockchip_cru_register(s, base + 4)->data;
+    bool powered = !(con1 & PLL_POWER_DOWN);
+    bool configured = (con0 & 0x3ff) >= 64 &&
+                      (con1 & 0x3f) &&
+                      extract32(con1, 6, 3) <= 6;
+
+    /* PLL settling is synchronous after configuration and power-up. */
+    return powered && configured ? PLL_LOCKED : 0;
+}
+
+#define CRU_PLL_CON0(label, base) \
+    { .name = label "_CON0", .addr = base, \
+      .pre_write = rockchip_cru_masked_write }
+
+#define CRU_PLL_CON1(label, base) \
+    { .name = label "_CON1", .addr = base + 4, \
+      .pre_write = rockchip_cru_masked_write }
+
+#define CRU_PLL_CON2(label, base) \
+    { .name = label "_CON2", .addr = base + 8, .ro = 0xffff0000 }
+
+#define CRU_PLL_CON6(label, base) \
+    { .name = label "_CON6", .addr = base + 0x18, .ro = UINT32_MAX, \
+      .post_read = rockchip_cru_pll_lock }
+
+#define CRU_CLOCK(label, offset) \
+    { .name = label, .addr = offset, .pre_write = rockchip_cru_masked_write }
+
+static const RegisterAccessInfo rockchip_cru_pll_regs[] = {
+    CRU_PLL_CON0("B0PLL", 0x50000),
+    CRU_PLL_CON1("B0PLL", 0x50000),
+    CRU_PLL_CON6("B0PLL", 0x50000),
+    CRU_PLL_CON0("B1PLL", 0x52020),
+    CRU_PLL_CON1("B1PLL", 0x52020),
+    CRU_PLL_CON6("B1PLL", 0x52020),
+    CRU_PLL_CON0("LPLL", 0x58040),
+    CRU_PLL_CON1("LPLL", 0x58040),
+    CRU_PLL_CON6("LPLL", 0x58040),
+    CRU_PLL_CON0("V0PLL", 0x00160),
+    CRU_PLL_CON1("V0PLL", 0x00160),
+    CRU_PLL_CON2("V0PLL", 0x00160),
+    CRU_PLL_CON6("V0PLL", 0x00160),
+    CRU_PLL_CON0("AUPLL", 0x00180),
+    CRU_PLL_CON1("AUPLL", 0x00180),
+    CRU_PLL_CON2("AUPLL", 0x00180),
+    CRU_PLL_CON6("AUPLL", 0x00180),
+    CRU_PLL_CON0("CPLL", 0x001a0),
+    CRU_PLL_CON1("CPLL", 0x001a0),
+    CRU_PLL_CON2("CPLL", 0x001a0),
+    CRU_PLL_CON6("CPLL", 0x001a0),
+    CRU_PLL_CON0("GPLL", 0x001c0),
+    CRU_PLL_CON1("GPLL", 0x001c0),
+    CRU_PLL_CON2("GPLL", 0x001c0),
+    CRU_PLL_CON6("GPLL", 0x001c0),
+    CRU_PLL_CON0("NPLL", 0x001e0),
+    CRU_PLL_CON1("NPLL", 0x001e0),
+    CRU_PLL_CON6("NPLL", 0x001e0),
+    CRU_PLL_CON0("PPLL", 0x08200),
+    CRU_PLL_CON1("PPLL", 0x08200),
+    CRU_PLL_CON2("PPLL", 0x08200),
+    CRU_PLL_CON6("PPLL", 0x08200),
+    CRU_PLL_CON0("SPLL", 0x18220),
+    CRU_PLL_CON1("SPLL", 0x18220),
+    CRU_PLL_CON6("SPLL", 0x18220),
+};
+
+static const RegisterAccessInfo rockchip_cru_clock_regs[] = {
+    CRU_CLOCK("MODE_CON0", 0x00280),
+    CRU_CLOCK("SBUS_MODE_CON0", 0x18280),
+    CRU_CLOCK("CLKSEL_CON8", 0x00320),
+    CRU_CLOCK("CLKSEL_CON9", 0x00324),
+    CRU_CLOCK("CLKSEL_CON38", 0x00398),
+    CRU_CLOCK("CLKSEL_CON78", 0x00438),
+    CRU_CLOCK("CLKSEL_CON165", 0x00594),
+    CRU_CLOCK("CLKGATE_CON19", 0x0084c),
+    CRU_CLOCK("BIGCORE0_MODE_CON0", 0x50280),
+    CRU_CLOCK("BIGCORE1_MODE_CON0", 0x52280),
+    CRU_CLOCK("DSU_MODE_CON0", 0x58280),
+    { .name = "GLB_SRST_FST_VALUE", .addr = CRU_GLB_SRST_FST_VALUE,
+      .ro = 0xffff0000, .post_write = rockchip_cru_global_reset },
+    { .name = "GLB_SRST_SND_VALUE", .addr = CRU_GLB_SRST_SND_VALUE,
+      .ro = 0xffff0000, .post_write = rockchip_cru_global_reset },
+};
+
+G_STATIC_ASSERT(ARRAY_SIZE(rockchip_cru_pll_regs) +
+                ARRAY_SIZE(rockchip_cru_clock_regs) == ROCKCHIP_CRU_NUM_REGS);
+
+static uint64_t rockchip_cru_read(void *opaque, hwaddr offset, unsigned size)
+{
+    RockchipCRUState *s = opaque;
+    RegisterInfo *reg = rockchip_cru_register(s, offset);
+
+    if (reg) {
+        return register_read(reg, UINT32_MAX, TYPE_ROCKCHIP_CRU, false);
+    }
+    qemu_log_mask(LOG_UNIMP, "rockchip-cru: unimplemented read at 0x%"
+                  HWADDR_PRIx "\n", offset);
+    return 0;
+}
+
+static void rockchip_cru_write(void *opaque, hwaddr offset, uint64_t value,
+                               unsigned size)
+{
+    RockchipCRUState *s = opaque;
+    RegisterInfo *reg = rockchip_cru_register(s, offset);
+
+    if (reg) {
+        register_write(reg, value, UINT32_MAX, TYPE_ROCKCHIP_CRU, false);
+        return;
+    }
+    qemu_log_mask(LOG_UNIMP, "rockchip-cru: unimplemented write at 0x%"
+                  HWADDR_PRIx " = 0x%" PRIx64 "\n", offset, value);
+}
+
+static const MemoryRegionOps rockchip_cru_ops = {
+    .read = rockchip_cru_read,
+    .write = rockchip_cru_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid.min_access_size = 4,
+    .valid.max_access_size = 4,
+};
+
+static void rockchip_cru_reset(DeviceState *dev)
+{
+    RockchipCRUState *s = ROCKCHIP_CRU(dev);
+
+    for (unsigned int i = 0; i < ARRAY_SIZE(s->regs_info); i++) {
+        register_reset(&s->regs_info[i]);
+    }
+}
+
+static void rockchip_cru_init(Object *obj)
+{
+    RockchipCRUState *s = ROCKCHIP_CRU(obj);
+
+    /* Keep sparse CRU addresses in a compact RegisterInfo array. */
+    for (unsigned int i = 0; i < ARRAY_SIZE(s->regs_info); i++) {
+        const RegisterAccessInfo *access;
+        unsigned int pll_regs = ARRAY_SIZE(rockchip_cru_pll_regs);
+
+        if (i < pll_regs) {
+            access = &rockchip_cru_pll_regs[i];
+        } else {
+            access = &rockchip_cru_clock_regs[i - pll_regs];
+        }
+        s->regs_info[i] = (RegisterInfo) {
+            .data = &s->regs[i],
+            .data_size = sizeof(s->regs[i]),
+            .access = access,
+            .opaque = s,
+        };
+    }
+    memory_region_init_io(&s->iomem, obj, &rockchip_cru_ops, s,
+                          TYPE_ROCKCHIP_CRU, ROCKCHIP_CRU_SIZE);
+    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->iomem);
+}
+
+static void rockchip_cru_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    device_class_set_legacy_reset(dc, rockchip_cru_reset);
+}
+
+static const TypeInfo rockchip_cru_type_info = {
+    .name = TYPE_ROCKCHIP_CRU,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(RockchipCRUState),
+    .instance_init = rockchip_cru_init,
+    .class_init = rockchip_cru_class_init,
+};
+
+static void rockchip_cru_register_types(void)
+{
+    type_register_static(&rockchip_cru_type_info);
+}
+
+type_init(rockchip_cru_register_types)
diff --git a/include/hw/arm/rk3588.h b/include/hw/arm/rk3588.h
index 61fa616795..18c66b6bae 100644
--- a/include/hw/arm/rk3588.h
+++ b/include/hw/arm/rk3588.h
@@ -52,6 +52,7 @@ struct RK3588SoCState {
     CPUClusterState cluster[RK3588_CLUSTER_COUNT];
     GICv3State gic;
     DW8250State uart[RK3588_NUM_UARTS];
+    DeviceState *cru;
     MemoryRegion *memory;
     MemoryRegion sram;
     DeviceState *hptimer;
-- 
2.53.0


