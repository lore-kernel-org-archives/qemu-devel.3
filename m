Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE969606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hWkRFMPw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7R8-0000SN-I6; Thu, 03 Dec 2026 09:05:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pl-0007Hx-Qr; Thu, 03 Dec 2026 09:04:03 -0500
Received: from smtp47.tsinghua.edu.cn ([101.6.4.71] helo=tsinghua.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Ph-0000sq-6p; Thu, 03 Dec 2026 09:04:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=i8L0zWX8yLghFmmkRMu2VjvTkbNLERo2lA
 eGxPg3vng=; b=hWkRFMPwW1YzjAMJlPa3DOA09RunZGoPaZ7KA85AFnxCRRvpJd
 nKGX0i+yNF1CtSc+e+sil1d1VCA+2q9g0w1J4wL9j9EaW9h351p8IpoeIDjz1qcy
 1hwChTEVgvRqW3DkiGqR1gYiuReZr64p28eh5mVZpMAyWuu8iwoygphh8=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S20;
 Thu, 03 Dec 2026 22:03:51 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 18/22] hw/misc: add RK3588 general register files
Date: Thu,  3 Dec 2026 22:02:52 +0800
Message-ID: <e6147a089d424d2a1286e5cc92da2d427af88568.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S20
X-Coremail-Antispam: 1UD129KBjvAXoW3uw1UuFyfZr4DGryrtw48Xrb_yoW8XrW7Go
 Z8K3WUJF4fKr1kZrykur17JrnxWry0kayxtF9xC34UCF93t392ga17KrZ5Zws8Ary8AFyx
 Zw4SqayrXw1kAr97n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
 1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8
 JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj4
 0_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_
 Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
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

Model PMU0_GRF, PMU1_GRF and SYS_GRF register access and reset behavior,
and map them into the RK3588 SoC.

Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS                  |   2 +
 hw/arm/rk3588.c              |  32 ++++
 hw/misc/meson.build          |   1 +
 hw/misc/rk3588-grf.c         | 282 +++++++++++++++++++++++++++++++++++
 include/hw/misc/rk3588-grf.h |  22 +++
 5 files changed, 339 insertions(+)
 create mode 100644 hw/misc/rk3588-grf.c
 create mode 100644 include/hw/misc/rk3588-grf.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3cb4487775..9a5c45f969 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1066,10 +1066,12 @@ F: hw/arm/rk3588.c
 F: hw/arm/rock-5b.c
 F: hw/misc/rockchip_cru.c
 F: hw/misc/rockchip_otp.c
+F: hw/misc/rk3588-grf.c
 F: hw/misc/rk3588-scmci.c
 F: hw/ssi/rockchip_sfc.c
 F: hw/timer/rockchip-hptimer.c
 F: include/hw/arm/rk3588.h
+F: include/hw/misc/rk3588-grf.h
 F: include/hw/misc/rk3588-scmci.h
 F: include/hw/timer/rockchip-hptimer.h
 
diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
index f4ebb59d36..b99c5fd7e5 100644
--- a/hw/arm/rk3588.c
+++ b/hw/arm/rk3588.c
@@ -19,6 +19,7 @@
 #include "hw/core/qdev-properties.h"
 #include "hw/core/sysbus.h"
 #include "hw/cpu/cluster.h"
+#include "hw/misc/rk3588-grf.h"
 #include "hw/misc/rk3588-scmci.h"
 #include "hw/misc/unimp.h"
 #include "hw/timer/rockchip-hptimer.h"
@@ -46,6 +47,9 @@ enum {
     RK3588_DEV_CRU,
     RK3588_DEV_OTP,
     RK3588_DEV_SFC,
+    RK3588_DEV_PMU0_GRF,
+    RK3588_DEV_PMU1_GRF,
+    RK3588_DEV_SYS_GRF,
     RK3588_DEV_UART1,
     RK3588_DEV_UART2,
     RK3588_DEV_UART3,
@@ -64,6 +68,9 @@ static const MemMapEntry rk3588_memmap[] = {
     [RK3588_DEV_CRU]        = { 0xfd7c0000, 0x0005c000 },
     [RK3588_DEV_OTP]        = { 0xfecc0000, 0x00000400 },
     [RK3588_DEV_SFC]        = { 0xfe2b0000, 0x00004000 },
+    [RK3588_DEV_PMU0_GRF]   = { 0xfd588000, 0x00001000 },
+    [RK3588_DEV_PMU1_GRF]   = { 0xfd58a000, 0x00001000 },
+    [RK3588_DEV_SYS_GRF]    = { 0xfd58c000, 0x00001000 },
     [RK3588_DEV_UART1]      = { 0xfeb40000, 0x00010000 },
     [RK3588_DEV_UART2]      = { 0xfeb50000, 0x00010000 },
     [RK3588_DEV_UART3]      = { 0xfeb60000, 0x00010000 },
@@ -306,6 +313,30 @@ static bool rk3588_soc_create_hptimer(RK3588SoCState *s, Error **errp)
     return true;
 }
 
+static bool rk3588_soc_create_grf(RK3588SoCState *s, Error **errp)
+{
+    DeviceState *dev = qdev_new(TYPE_RK3588_GRF);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+    static const unsigned regions[] = {
+        [RK3588_GRF_PMU0] = RK3588_DEV_PMU0_GRF,
+        [RK3588_GRF_PMU1] = RK3588_DEV_PMU1_GRF,
+        [RK3588_GRF_SYS] = RK3588_DEV_SYS_GRF,
+    };
+
+    object_property_add_child(OBJECT(s), "grf", OBJECT(dev));
+    object_unref(OBJECT(dev));
+    if (!sysbus_realize(sbd, errp)) {
+        return false;
+    }
+    for (unsigned bank = 0; bank < ARRAY_SIZE(regions); bank++) {
+        hwaddr base = rk3588_memmap[regions[bank]].base;
+
+        memory_region_add_subregion(s->memory, base,
+                                    sysbus_mmio_get_region(sbd, bank));
+    }
+    return true;
+}
+
 static void rk3588_soc_realize(DeviceState *dev, Error **errp)
 {
     RK3588SoCState *s = RK3588_SOC(dev);
@@ -348,6 +379,7 @@ static void rk3588_soc_realize(DeviceState *dev, Error **errp)
         !rk3588_soc_create_sfc(s, errp) ||
         !rk3588_soc_create_scmi(s, errp) ||
         !rk3588_soc_create_uart(s, errp) ||
+        !rk3588_soc_create_grf(s, errp) ||
         !rk3588_soc_create_hptimer(s, errp)) {
         return;
     }
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 8f13f5da77..efc4e02fa4 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -185,5 +185,6 @@ system_ss.add(when: 'CONFIG_AXIADO_CLK', if_true: files('axiado_clk.c'))
 system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp6ss-clk.c'))
 
 system_ss.add(when: 'CONFIG_RK3588', if_true: files(
+  'rk3588-grf.c',
   'rockchip_cru.c',
   'rockchip_otp.c'))
diff --git a/hw/misc/rk3588-grf.c b/hw/misc/rk3588-grf.c
new file mode 100644
index 0000000000..fe837c12ef
--- /dev/null
+++ b/hw/misc/rk3588-grf.c
@@ -0,0 +1,282 @@
+/*
+ * Rockchip RK3588 General Register Files
+ *
+ * Copyright (c) 2026 Process Mission
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * PMU0_GRF, PMU1_GRF and SYS_GRF registers follow RK3588 TRM v1.0,
+ * Part 1, sections 6.3--6.5. Clock, reset, memory tuning and pin control
+ * outputs are not connected. External status inputs and SD detection
+ * are not modeled; status registers retain their reset values.
+ */
+
+#include "qemu/osdep.h"
+#include "hw/core/register.h"
+#include "hw/core/sysbus.h"
+#include "hw/misc/rk3588-grf.h"
+#include "migration/vmstate.h"
+#include "qemu/module.h"
+
+REG32(PMU1_RST_STS, 0x230)
+REG32(PMU1_RST_CLR, 0x234)
+REG32(PMU1_SD_DETECT_STS, 0x390)
+REG32(PMU1_SD_DETECT_CLR, 0x3a0)
+REG32(SYS_CHIP_ID, 0x600)
+
+#define RK3588_GRF_REG_WORDS (R_SYS_CHIP_ID + 1)
+
+struct RK3588GRFState {
+    SysBusDevice parent_obj;
+
+    RegisterInfoArray *reg_array[RK3588_GRF_COUNT];
+    RegisterInfo regs_info[RK3588_GRF_COUNT][RK3588_GRF_REG_WORDS];
+    uint32_t regs[RK3588_GRF_COUNT][RK3588_GRF_REG_WORDS];
+};
+
+static uint64_t rk3588_grf_hiword_pre_write(RegisterInfo *reg, uint64_t value)
+{
+    uint32_t old = *(uint32_t *)reg->data;
+    uint32_t mask = value >> 16;
+
+    return (old & ~mask) | (value & mask);
+}
+
+static void rk3588_grf_rst_clear(RegisterInfo *reg, uint64_t value)
+{
+    RK3588GRFState *s = RK3588_GRF(reg->opaque);
+
+    s->regs[RK3588_GRF_PMU1][R_PMU1_RST_STS] &= ~value;
+    s->regs[RK3588_GRF_PMU1][R_PMU1_RST_CLR] = 0;
+}
+
+static void rk3588_grf_sd_clear(RegisterInfo *reg, uint64_t value)
+{
+    RK3588GRFState *s = RK3588_GRF(reg->opaque);
+
+    s->regs[RK3588_GRF_PMU1][R_PMU1_SD_DETECT_STS] &= ~value;
+    s->regs[RK3588_GRF_PMU1][R_PMU1_SD_DETECT_CLR] = 0;
+}
+
+/* Preserve the upper write enables until pre_write applies the HIWORD mask. */
+#define GRF_HIWORD(reg, offset, mask, rst) { \
+    .name = #reg, .addr = offset, .reset = rst, \
+    .ro = (uint16_t)~(mask), .pre_write = rk3588_grf_hiword_pre_write, \
+}
+#define GRF_RW(reg, offset, mask, rst) { \
+    .name = #reg, .addr = offset, .reset = rst, .ro = (uint32_t)~(mask), \
+}
+#define GRF_RO(reg, offset, rst) GRF_RW(reg, offset, 0, rst)
+
+static const RegisterAccessInfo rk3588_pmu0_grf_regs[] = {
+    GRF_HIWORD(SOC_CON0,    0x000, 0xc761, 0x0001),
+    GRF_HIWORD(SOC_CON1,    0x004, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON2,    0x008, 0x3fff, 0x1410),
+    GRF_HIWORD(SOC_CON3,    0x00c, 0x07ff, 0x0000),
+    GRF_HIWORD(IO_RET_CON0, 0x020, 0x00ff, 0x0000),
+    GRF_HIWORD(IO_RET_CON1, 0x024, 0x00ff, 0x0000),
+    GRF_RW(OS_REG8,  0x080, UINT32_MAX, 0),
+    GRF_RW(OS_REG9,  0x084, UINT32_MAX, 0),
+    GRF_RW(OS_REG10, 0x088, UINT32_MAX, 0),
+    GRF_RW(OS_REG11, 0x08c, UINT32_MAX, 0),
+};
+
+static const RegisterAccessInfo rk3588_pmu1_grf_regs[] = {
+    GRF_HIWORD(SOC_CON0,  0x000, 0x0b7f, 0x0210),
+    GRF_HIWORD(SOC_CON1,  0x004, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON2,  0x008, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON3,  0x00c, 0x0011, 0x0000),
+    GRF_HIWORD(SOC_CON4,  0x010, 0xf00f, 0x000f),
+    GRF_HIWORD(SOC_CON5,  0x014, 0xf00f, 0x0000),
+    GRF_HIWORD(SOC_CON6,  0x018, 0xffff, 0x0ff0),
+    GRF_HIWORD(SOC_CON7,  0x01c, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON8,  0x020, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON9,  0x024, 0x00ff, 0x0000),
+    GRF_HIWORD(SOC_CON10, 0x028, 0xfff0, 0x0ff0),
+    GRF_RW(SOC_CON11, 0x02c, UINT32_MAX, UINT32_MAX),
+    GRF_HIWORD(BIU_CON, 0x050, 0x000c, 0x0000),
+    GRF_RO(BIU_STS, 0x054, 0),
+    GRF_RO(SOC_STS, 0x060, 0),
+    GRF_HIWORD(MEM_CON0, 0x080, 0xffff, 0x1410),
+    GRF_HIWORD(MEM_CON1, 0x084, 0xffff, 0x1410),
+    GRF_HIWORD(MEM_CON2, 0x088, 0xffff, 0x8010),
+    GRF_HIWORD(MEM_CON3, 0x08c, 0x01ff, 0x0010),
+    GRF_RW(OS_REG0, 0x200, UINT32_MAX, 0),
+    GRF_RW(OS_REG1, 0x204, UINT32_MAX, 0),
+    GRF_RW(OS_REG2, 0x208, UINT32_MAX, 0),
+    GRF_RW(OS_REG3, 0x20c, UINT32_MAX, 0),
+    GRF_RW(OS_REG4, 0x210, UINT32_MAX, 0),
+    GRF_RW(OS_REG5, 0x214, UINT32_MAX, 0),
+    GRF_RW(OS_REG6, 0x218, UINT32_MAX, 0),
+    GRF_RW(OS_REG7, 0x21c, UINT32_MAX, 0),
+    GRF_RO(RST_STS, A_PMU1_RST_STS, 0),
+    {
+        .name = "RST_CLR", .addr = A_PMU1_RST_CLR,
+        .ro = 0xffffff80,
+        .post_write = rk3588_grf_rst_clear,
+    },
+    GRF_HIWORD(SD_DETECT_CON, 0x380, 0x0003, 0x0000),
+    GRF_RO(SD_DETECT_STS, A_PMU1_SD_DETECT_STS, 0),
+    {
+        .name = "SD_DETECT_CLR", .addr = A_PMU1_SD_DETECT_CLR,
+        .ro = 0x0000fffc,
+        .pre_write = rk3588_grf_hiword_pre_write,
+        .post_write = rk3588_grf_sd_clear,
+    },
+    GRF_RW(SD_DETECT_CNT, 0x3b0, 0x003fffff, 0x000003e8),
+};
+
+static const RegisterAccessInfo rk3588_sys_grf_regs[] = {
+    GRF_HIWORD(WDT_CON0,     0x000, 0x0001, 0x0000),
+    GRF_HIWORD(UART_CON0,    0x010, 0x01ff, 0x0000),
+    GRF_HIWORD(UART_CON1,    0x014, 0x01ff, 0x0000),
+    GRF_HIWORD(GIC_CON0,     0x0c0, 0xff02, 0x0002),
+    GRF_HIWORD(MEMCFG_CON0,  0x200, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON1,  0x204, 0xffff, 0x8010),
+    GRF_HIWORD(MEMCFG_CON2,  0x208, 0x0007, 0x0000),
+    GRF_HIWORD(MEMCFG_CON3,  0x20c, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON4,  0x210, 0x00ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON5,  0x214, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON6,  0x218, 0xffff, 0x8010),
+    GRF_HIWORD(MEMCFG_CON7,  0x21c, 0x0007, 0x0000),
+    GRF_HIWORD(MEMCFG_CON8,  0x220, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON9,  0x224, 0x00ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON10, 0x228, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON11, 0x22c, 0xffff, 0x8010),
+    GRF_HIWORD(MEMCFG_CON12, 0x230, 0x0007, 0x0000),
+    GRF_HIWORD(MEMCFG_CON13, 0x234, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON14, 0x238, 0x00ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON15, 0x23c, 0x00ff, 0x0008),
+    GRF_HIWORD(MEMCFG_CON16, 0x240, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON17, 0x244, 0x07ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON18, 0x248, 0xffff, 0x8010),
+    GRF_HIWORD(MEMCFG_CON19, 0x24c, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON20, 0x250, 0x00ff, 0x0008),
+    GRF_HIWORD(MEMCFG_CON21, 0x254, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON22, 0x258, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON23, 0x25c, 0x00ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON24, 0x260, 0xffff, 0x2010),
+    GRF_HIWORD(MEMCFG_CON26, 0x268, 0xffff, 0x8010),
+    GRF_HIWORD(MEMCFG_CON27, 0x26c, 0x01ff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON28, 0x270, 0xffff, 0x1410),
+    GRF_HIWORD(MEMCFG_CON29, 0x274, 0xffff, 0x0010),
+    GRF_HIWORD(MEMCFG_CON30, 0x278, 0x00ff, 0x0011),
+    GRF_HIWORD(MEMCFG_CON31, 0x27c, 0xffff, 0x2010),
+    GRF_HIWORD(SOC_CON1,  0x304, 0xfc03, 0x0000),
+    GRF_HIWORD(SOC_CON2,  0x308, 0xfff0, 0x8000),
+    GRF_HIWORD(SOC_CON3,  0x30c, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON6,  0x318, 0xffc7, 0x4600),
+    GRF_HIWORD(SOC_CON7,  0x31c, 0xffff, 0x0a00),
+    GRF_HIWORD(SOC_CON8,  0x320, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON9,  0x324, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON10, 0x328, 0xffff, 0x0300),
+    GRF_RW(SOC_CON11, 0x32c, UINT32_MAX, 0x00092820),
+    GRF_HIWORD(SOC_CON12, 0x330, 0xffff, 0x0000),
+    GRF_HIWORD(SOC_CON13, 0x334, 0xffff, 0x0000),
+    GRF_RO(SOC_STATUS0, 0x380, 0),
+    GRF_RO(SOC_STATUS1, 0x384, 0),
+    GRF_RO(SOC_STATUS2, 0x388, 0),
+    GRF_RO(SOC_STATUS3, 0x38c, 0),
+    GRF_RO(OTP_KEY08, 0x500, 0),
+    GRF_RO(OTP_KEY0D, 0x504, 0),
+    GRF_RO(OTP_KEY0E, 0x508, 0),
+    GRF_RO(CHIP_ID, A_SYS_CHIP_ID, 0x3588),
+};
+
+#undef GRF_HIWORD
+#undef GRF_RW
+#undef GRF_RO
+
+static const MemoryRegionOps rk3588_grf_ops = {
+    .read = register_read_memory,
+    .write = register_write_memory,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static void rk3588_grf_reset_enter(Object *obj, ResetType type)
+{
+    RK3588GRFState *s = RK3588_GRF(obj);
+
+    for (unsigned bank = 0; bank < RK3588_GRF_COUNT; bank++) {
+        RegisterInfoArray *array = s->reg_array[bank];
+
+        for (unsigned i = 0; i < array->num_elements; i++) {
+            register_reset(array->r[i]);
+        }
+    }
+}
+
+static const VMStateDescription vmstate_rk3588_grf = {
+    .name = TYPE_RK3588_GRF,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32_2DARRAY(regs, RK3588GRFState,
+                              RK3588_GRF_COUNT, RK3588_GRF_REG_WORDS),
+        VMSTATE_END_OF_LIST(),
+    },
+};
+
+static void rk3588_grf_init(Object *obj)
+{
+    RK3588GRFState *s = RK3588_GRF(obj);
+    static const struct {
+        const char *name;
+        const RegisterAccessInfo *regs;
+        unsigned count;
+    } banks[] = {
+        [RK3588_GRF_PMU0] = {
+            "rk3588.pmu0-grf", rk3588_pmu0_grf_regs,
+            ARRAY_SIZE(rk3588_pmu0_grf_regs),
+        },
+        [RK3588_GRF_PMU1] = {
+            "rk3588.pmu1-grf", rk3588_pmu1_grf_regs,
+            ARRAY_SIZE(rk3588_pmu1_grf_regs),
+        },
+        [RK3588_GRF_SYS] = {
+            "rk3588.sys-grf", rk3588_sys_grf_regs,
+            ARRAY_SIZE(rk3588_sys_grf_regs),
+        },
+    };
+
+    for (unsigned bank = 0; bank < RK3588_GRF_COUNT; bank++) {
+        s->reg_array[bank] = register_init_block32(
+            DEVICE(obj), banks[bank].regs, banks[bank].count,
+            s->regs_info[bank], s->regs[bank], &rk3588_grf_ops, false, 0x1000);
+        s->reg_array[bank]->prefix = banks[bank].name;
+        sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->reg_array[bank]->mem);
+    }
+}
+
+static void rk3588_grf_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
+    dc->desc = "RK3588 PMU0, PMU1 and SYS general register files";
+    dc->vmsd = &vmstate_rk3588_grf;
+    rc->phases.enter = rk3588_grf_reset_enter;
+}
+
+static const TypeInfo rk3588_grf_info = {
+    .name = TYPE_RK3588_GRF,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(RK3588GRFState),
+    .instance_init = rk3588_grf_init,
+    .class_init = rk3588_grf_class_init,
+};
+
+static void rk3588_grf_register_types(void)
+{
+    type_register_static(&rk3588_grf_info);
+}
+
+type_init(rk3588_grf_register_types)
diff --git a/include/hw/misc/rk3588-grf.h b/include/hw/misc/rk3588-grf.h
new file mode 100644
index 0000000000..474fbc822e
--- /dev/null
+++ b/include/hw/misc/rk3588-grf.h
@@ -0,0 +1,22 @@
+/*
+ * Rockchip RK3588 General Register Files
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef HW_MISC_RK3588_GRF_H
+#define HW_MISC_RK3588_GRF_H
+
+#include "qom/object.h"
+
+#define TYPE_RK3588_GRF "rk3588-grf"
+OBJECT_DECLARE_SIMPLE_TYPE(RK3588GRFState, RK3588_GRF)
+
+enum {
+    RK3588_GRF_PMU0,
+    RK3588_GRF_PMU1,
+    RK3588_GRF_SYS,
+    RK3588_GRF_COUNT,
+};
+
+#endif /* HW_MISC_RK3588_GRF_H */
-- 
2.53.0


