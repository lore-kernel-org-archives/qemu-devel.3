Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF18606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KqZ2oaRh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7R7-0000Q0-JV; Thu, 03 Dec 2026 09:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pn-0007IS-Pw; Thu, 03 Dec 2026 09:04:07 -0500
Received: from azure-sdnproxy.icoremail.net ([52.237.72.81])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pj-0000tO-Hw; Thu, 03 Dec 2026 09:04:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=j7kp2rpTkG/hk4ivX5smnIZYtr6Msjfwt9
 2s35fD/xw=; b=KqZ2oaRhaE6mYR7z8BlzwrxjDeRPqRlOzjgJG8MQZ9O9dRlCu4
 iLwrCF6NJ4Im8UjllpchOzmO4Y2o83UypRRvyJRYjubR09+TxSEkwbo89nJZKK7a
 MQqAtWxjIi5eXCx10rA5t6iRwgmOPrG4BnIL+RV9HCXZlsByasH8AnZTI=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S21;
 Thu, 03 Dec 2026 22:03:53 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 19/22] hw/misc: add RK3588 CPU power control
Date: Thu,  3 Dec 2026 22:02:53 +0800
Message-ID: <8d6ed260f344bcf5172d242bcf291f657ba29b2d.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S21
X-Coremail-Antispam: 1UD129KBjvAXoW3Kw13XF1DJFyUKr1xCrW3Jrb_yoW8WF4kGo
 WIgr4rtryxKr4IvrsY93Wjyw129r1qyry5Ja9akF4Y93W3u3y8Xa4kt393Ja43ArWFy348
 Xr4rtw13Xw1kAr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
Received-SPF: pass client-ip=52.237.72.81;
 envelope-from=w-yf22@mails.tsinghua.edu.cn; helo=azure-sdnproxy.icoremail.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Model CPU power control, PMU SRAM boot remapping and AArch64 warm reset,
and connect them to the RK3588 CPUs for TF-A BL31.

Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS                  |   2 +
 hw/arm/rk3588.c              |  38 ++++
 hw/misc/meson.build          |   1 +
 hw/misc/rk3588-pmu.c         | 394 +++++++++++++++++++++++++++++++++++
 include/hw/misc/rk3588-pmu.h |  18 ++
 5 files changed, 453 insertions(+)
 create mode 100644 hw/misc/rk3588-pmu.c
 create mode 100644 include/hw/misc/rk3588-pmu.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 9a5c45f969..7b3ca148da 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1067,11 +1067,13 @@ F: hw/arm/rock-5b.c
 F: hw/misc/rockchip_cru.c
 F: hw/misc/rockchip_otp.c
 F: hw/misc/rk3588-grf.c
+F: hw/misc/rk3588-pmu.c
 F: hw/misc/rk3588-scmci.c
 F: hw/ssi/rockchip_sfc.c
 F: hw/timer/rockchip-hptimer.c
 F: include/hw/arm/rk3588.h
 F: include/hw/misc/rk3588-grf.h
+F: include/hw/misc/rk3588-pmu.h
 F: include/hw/misc/rk3588-scmci.h
 F: include/hw/timer/rockchip-hptimer.h
 
diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
index b99c5fd7e5..9b800ad4c7 100644
--- a/hw/arm/rk3588.c
+++ b/hw/arm/rk3588.c
@@ -20,6 +20,7 @@
 #include "hw/core/sysbus.h"
 #include "hw/cpu/cluster.h"
 #include "hw/misc/rk3588-grf.h"
+#include "hw/misc/rk3588-pmu.h"
 #include "hw/misc/rk3588-scmci.h"
 #include "hw/misc/unimp.h"
 #include "hw/timer/rockchip-hptimer.h"
@@ -87,6 +88,10 @@ static const MemMapEntry rk3588_memmap[] = {
 
 /* Peripheral windows from RK3588 TRM v1.0, Table 1-1. */
 static const UnimplementedDeviceConfig rk3588_unimpl_devices[] = {
+    RK3588_UNIMPLEMENTED("pmu1-sgrf", 0xfd582000, 8 * KiB),
+    RK3588_UNIMPLEMENTED("bus-sgrf", 0xfd586000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("firewall-dsu", 0xfe010000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("timer-s1", 0xfed30000, 64 * KiB),
     RK3588_UNIMPLEMENTED("firewall-ddr", 0xfe030000, 32 * KiB),
     RK3588_UNIMPLEMENTED("firewall-sysmem", 0xfe038000, 32 * KiB),
     RK3588_UNIMPLEMENTED("usb3-2", 0xfcd00000, 4 * MiB),
@@ -337,6 +342,36 @@ static bool rk3588_soc_create_grf(RK3588SoCState *s, Error **errp)
     return true;
 }
 
+static bool rk3588_soc_create_pmu(RK3588SoCState *s, Error **errp)
+{
+    DeviceState *dev = qdev_new(TYPE_RK3588_PMU);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+    static const hwaddr bases[] = {
+        [RK3588_PMU_REGS] = 0xfd8d0000,
+        [RK3588_PMU0_SGRF] = 0xfd580000,
+        [RK3588_DSU_SGRF] = 0xfd587000,
+        [RK3588_PMU_SRAM] = 0xff100000,
+        [RK3588_BOOT_REMAP] = 0xffff0000,
+    };
+
+    object_property_add_child(OBJECT(s), "pmu", OBJECT(dev));
+    object_unref(OBJECT(dev));
+    for (unsigned i = 0; i < RK3588_NUM_CPUS; i++) {
+        g_autofree char *name = g_strdup_printf("cpu%u", i);
+
+        object_property_set_link(OBJECT(dev), name, OBJECT(&s->cpu[i]),
+                                 &error_abort);
+    }
+    if (!sysbus_realize(sbd, errp)) {
+        return false;
+    }
+    for (unsigned i = 0; i < ARRAY_SIZE(bases); i++) {
+        memory_region_add_subregion(s->memory, bases[i],
+                                    sysbus_mmio_get_region(sbd, i));
+    }
+    return true;
+}
+
 static void rk3588_soc_realize(DeviceState *dev, Error **errp)
 {
     RK3588SoCState *s = RK3588_SOC(dev);
@@ -391,6 +426,9 @@ static void rk3588_soc_realize(DeviceState *dev, Error **errp)
         return;
     }
     memory_region_add_subregion(s->memory, RK3588_SRAM_BASE, &s->sram);
+    if (!rk3588_soc_create_pmu(s, errp)) {
+        return;
+    }
 }
 
 static void rk3588_soc_instance_init(Object *obj)
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index efc4e02fa4..a52da47975 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -188,3 +188,4 @@ system_ss.add(when: 'CONFIG_RK3588', if_true: files(
   'rk3588-grf.c',
   'rockchip_cru.c',
   'rockchip_otp.c'))
+specific_ss.add(when: 'CONFIG_RK3588', if_true: files('rk3588-pmu.c'))
diff --git a/hw/misc/rk3588-pmu.c b/hw/misc/rk3588-pmu.c
new file mode 100644
index 0000000000..4406fb0d75
--- /dev/null
+++ b/hw/misc/rk3588-pmu.c
@@ -0,0 +1,394 @@
+/*
+ * RK3588 CPU power control and boot remapping
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * CPU power controls follow TF-A's rk3588/drivers/pmu implementation.
+ * Boot remapping follows RK3588 TRM Part 1, section 1.1.
+ * The crypto-disable latch follows TF-A's cold boot sequence; crypto
+ * instruction gating is not modeled.
+ * Peripheral power domains, suspend and security firewalls are not modeled.
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "qemu/timer.h"
+#include "qemu/units.h"
+#include "qapi/error.h"
+#include "hw/arm/rk3588.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/sysbus.h"
+#include "hw/misc/rk3588-pmu.h"
+#include "migration/vmstate.h"
+#include "target/arm/arm-powerctl.h"
+#include "target/arm/cpregs.h"
+#include "target/arm/internals.h"
+
+#define PMU2_CPU_AUTO_PWR_CON0 0x8010
+#define PMU2_CLUSTER_ST       0x8080
+#define CORE_PM_EN            BIT(0)
+#define CORE_PM_INT_WAKEUP_EN BIT(1)
+#define CORE_PM_SFT_WAKEUP_EN BIT(3)
+#define CORE_PWRDN_EN        BIT(0)
+#define PMU0_SGRF_SOC_CON2    0x8
+#define DSU_SGRF_SOC_CON4     0x10
+#define DSU_CRYPTO_DISABLE    BIT(4)
+#define RK3588_BOOT_ADDR      0xffff0000
+#define RK3588_PMU_SRAM_SIZE  (8 * KiB)
+
+struct RK3588PMUState {
+    SysBusDevice parent_obj;
+    ARMCPU *cpu[RK3588_NUM_CPUS];
+    MemoryRegion pmu_regs;
+    MemoryRegion pmu0_sgrf;
+    MemoryRegion dsu_sgrf;
+    MemoryRegion pmu_sram;
+    MemoryRegion boot_remap;
+    QEMUTimer power_timer;
+    uint32_t cpu_auto[RK3588_NUM_CPUS];
+    uint32_t remap;
+    uint32_t crypto_disable;
+};
+
+static uint32_t rk3588_pmu_hiword(uint32_t old, uint32_t value, uint32_t mask)
+{
+    mask &= value >> 16;
+    return (old & ~mask) | (value & mask);
+}
+
+static void rk3588_pmu_update_remap(RK3588PMUState *s)
+{
+    memory_region_set_enabled(&s->boot_remap, s->remap == 1);
+}
+
+static void rk3588_pmu_powerdown(void *opaque)
+{
+    RK3588PMUState *s = opaque;
+    bool pending = false;
+
+    for (unsigned i = 0; i < RK3588_NUM_CPUS; i++) {
+        ARMCPU *cpu = s->cpu[i];
+
+        if (!(s->cpu_auto[i] & CORE_PM_EN) ||
+            (s->cpu_auto[i] & CORE_PM_INT_WAKEUP_EN) ||
+            cpu->power_state != PSCI_ON) {
+            continue;
+        }
+        /* Power removal follows the core's WFI acknowledgement. */
+        if ((qatomic_read(&cpu->env.cp15.c15_power_control) & CORE_PWRDN_EN) &&
+            qatomic_read(&cpu->env.halt_reason) == HALT_WFI) {
+            arm_set_cpu_off(arm_cpu_mp_affinity(cpu));
+        } else {
+            pending = true;
+        }
+    }
+    if (pending) {
+        /* Poll the core's acknowledgement at one-microsecond intervals. */
+        timer_mod(&s->power_timer,
+                  qemu_clock_get_us(QEMU_CLOCK_VIRTUAL) + 1);
+    }
+}
+
+static uint64_t rk3588_pmu_read(void *opaque, hwaddr addr, unsigned size)
+{
+    RK3588PMUState *s = opaque;
+    uint32_t value = 0;
+
+    if (addr == PMU2_CLUSTER_ST) {
+        for (unsigned i = 0; i < RK3588_NUM_CPUS; i++) {
+            if (s->cpu[i]->power_state == PSCI_OFF) {
+                value |= BIT(i);
+            }
+        }
+        return value;
+    }
+    if (addr >= PMU2_CPU_AUTO_PWR_CON0 &&
+        addr < PMU2_CPU_AUTO_PWR_CON0 + 4 * RK3588_NUM_CPUS) {
+        return s->cpu_auto[(addr - PMU2_CPU_AUTO_PWR_CON0) / 4];
+    }
+    qemu_log_mask(LOG_UNIMP, "%s: read at 0x%" HWADDR_PRIx "\n",
+                  TYPE_RK3588_PMU, addr);
+    return 0;
+}
+
+static void rk3588_pmu_write(void *opaque, hwaddr addr, uint64_t value,
+                             unsigned size)
+{
+    RK3588PMUState *s = opaque;
+
+    if (addr >= PMU2_CPU_AUTO_PWR_CON0 &&
+        addr < PMU2_CPU_AUTO_PWR_CON0 + 4 * RK3588_NUM_CPUS) {
+        unsigned i = (addr - PMU2_CPU_AUTO_PWR_CON0) / 4;
+        uint32_t old = s->cpu_auto[i];
+
+        s->cpu_auto[i] = rk3588_pmu_hiword(old, value,
+                                          CORE_PM_EN | CORE_PM_INT_WAKEUP_EN |
+                                          CORE_PM_SFT_WAKEUP_EN);
+        if ((s->cpu_auto[i] & ~old) & CORE_PM_SFT_WAKEUP_EN) {
+            arm_set_cpu_on_and_reset(arm_cpu_mp_affinity(s->cpu[i]));
+        }
+        timer_del(&s->power_timer);
+        rk3588_pmu_powerdown(s);
+        return;
+    }
+    qemu_log_mask(LOG_UNIMP, "%s: write at 0x%" HWADDR_PRIx
+                  " = 0x%" PRIx64 "\n", TYPE_RK3588_PMU, addr, value);
+}
+
+static uint64_t rk3588_pmu0_sgrf_read(void *opaque, hwaddr addr, unsigned size)
+{
+    RK3588PMUState *s = opaque;
+
+    if (addr == PMU0_SGRF_SOC_CON2) {
+        return s->remap;
+    }
+    qemu_log_mask(LOG_UNIMP, "rk3588-pmu0-sgrf: read at 0x%" HWADDR_PRIx "\n",
+                  addr);
+    return 0;
+}
+
+static void rk3588_pmu0_sgrf_write(void *opaque, hwaddr addr, uint64_t value,
+                                  unsigned size)
+{
+    RK3588PMUState *s = opaque;
+
+    if (addr == PMU0_SGRF_SOC_CON2) {
+        s->remap = rk3588_pmu_hiword(s->remap, value, 3);
+        rk3588_pmu_update_remap(s);
+        if (s->remap > 1) {
+            qemu_log_mask(LOG_UNIMP, "rk3588-pmu: boot remap mode %u\n",
+                          s->remap);
+        }
+        return;
+    }
+    qemu_log_mask(LOG_UNIMP, "rk3588-pmu0-sgrf: write at 0x%" HWADDR_PRIx "\n",
+                  addr);
+}
+
+static uint64_t rk3588_dsu_sgrf_read(void *opaque, hwaddr addr, unsigned size)
+{
+    RK3588PMUState *s = opaque;
+
+    if (addr == DSU_SGRF_SOC_CON4) {
+        return s->crypto_disable;
+    }
+    qemu_log_mask(LOG_UNIMP, "rk3588-dsu-sgrf: read at 0x%" HWADDR_PRIx "\n",
+                  addr);
+    return 0;
+}
+
+static void rk3588_dsu_sgrf_write(void *opaque, hwaddr addr, uint64_t value,
+                                 unsigned size)
+{
+    RK3588PMUState *s = opaque;
+
+    if (addr == DSU_SGRF_SOC_CON4) {
+        s->crypto_disable = rk3588_pmu_hiword(s->crypto_disable, value,
+                                             DSU_CRYPTO_DISABLE);
+        return;
+    }
+    qemu_log_mask(LOG_UNIMP, "rk3588-dsu-sgrf: write at 0x%" HWADDR_PRIx "\n",
+                  addr);
+}
+
+/* c15_power_control is otherwise unused by the RK3588's A55/A76 CPUs. */
+static uint64_t rk3588_cpupwrctlr_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    return qatomic_read(&env->cp15.c15_power_control);
+}
+
+static void rk3588_cpupwrctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                   uint64_t value)
+{
+    qatomic_set(&env->cp15.c15_power_control, value & CORE_PWRDN_EN);
+}
+
+static void rk3588_cpupwrctlr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    qatomic_set(&env->cp15.c15_power_control, 0);
+}
+
+static CPAccessResult rk3588_cpupwrctlr_access(CPUARMState *env,
+                                             const ARMCPRegInfo *ri, bool read)
+{
+    if (!read) {
+        int el = arm_current_el(env);
+
+        /* ACTLR_EL2 and ACTLR_EL3 are RAZ/WI in these CPU models. */
+        if (el < 2 && arm_is_el2_enabled(env)) {
+            return CP_ACCESS_TRAP_EL2;
+        }
+        if (el < 3 && arm_feature(env, ARM_FEATURE_EL3)) {
+            return CP_ACCESS_TRAP_EL3;
+        }
+    }
+    return CP_ACCESS_OK;
+}
+
+static uint64_t rk3588_rmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    return 1; /* Reset into AArch64. */
+}
+
+static void rk3588_cpu_warm_reset(CPUState *cs, run_on_cpu_data data)
+{
+    cpu_reset(cs);
+    /* A core warm reset leaves the CPU powered on. */
+    cs->halted = 0;
+    arm_set_cpu_power_state(ARM_CPU(cs), PSCI_ON);
+}
+
+static void rk3588_rmr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                             uint64_t value)
+{
+    if (value & 2) {
+        if (!(value & 1)) {
+            qemu_log_mask(LOG_UNIMP, "rk3588: AArch32 reset is unsupported\n");
+            return;
+        }
+        async_run_on_cpu(CPU(env_archcpu(env)), rk3588_cpu_warm_reset,
+                         RUN_ON_CPU_NULL);
+    }
+}
+
+#define PMU_OPS(name) \
+    static const MemoryRegionOps name##_ops = { \
+        .read = name##_read, .write = name##_write, \
+        .endianness = DEVICE_LITTLE_ENDIAN, \
+        .valid = { .min_access_size = 4, .max_access_size = 4 }, \
+    }
+
+PMU_OPS(rk3588_pmu);
+PMU_OPS(rk3588_pmu0_sgrf);
+PMU_OPS(rk3588_dsu_sgrf);
+
+#undef PMU_OPS
+
+static void rk3588_pmu_reset_enter(Object *obj, ResetType type)
+{
+    RK3588PMUState *s = RK3588_PMU(obj);
+
+    timer_del(&s->power_timer);
+    memset(s->cpu_auto, 0, sizeof(s->cpu_auto));
+    s->remap = 0;
+    s->crypto_disable = DSU_CRYPTO_DISABLE;
+}
+
+static void rk3588_pmu_reset_hold(Object *obj, ResetType type)
+{
+    rk3588_pmu_update_remap(RK3588_PMU(obj));
+}
+
+static void rk3588_pmu_realize(DeviceState *dev, Error **errp)
+{
+    RK3588PMUState *s = RK3588_PMU(dev);
+    const ARMCPRegInfo cpupwrctlr = {
+        .name = "CPUPWRCTLR_EL1", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 0, .crn = 15, .crm = 2, .opc2 = 7,
+        .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = rk3588_cpupwrctlr_access,
+        .readfn = rk3588_cpupwrctlr_read,
+        .writefn = rk3588_cpupwrctlr_write,
+        .resetfn = rk3588_cpupwrctlr_reset,
+    };
+    const ARMCPRegInfo rmr = {
+        .name = "RMR_EL3", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 6, .crn = 12, .crm = 0, .opc2 = 2,
+        .access = PL3_RW,
+        .type = ARM_CP_OVERRIDE | ARM_CP_IO | ARM_CP_NO_RAW,
+        .readfn = rk3588_rmr_read, .writefn = rk3588_rmr_write,
+    };
+
+    for (unsigned i = 0; i < RK3588_NUM_CPUS; i++) {
+        if (!s->cpu[i]) {
+            error_setg(errp, "rk3588-pmu: cpu%u link is required", i);
+            return;
+        }
+    }
+    if (!memory_region_init_ram(&s->pmu_sram, OBJECT(dev), "rk3588.pmu-sram",
+                                RK3588_PMU_SRAM_SIZE, errp)) {
+        return;
+    }
+    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->pmu_sram);
+    memory_region_init_alias(&s->boot_remap, OBJECT(dev), "rk3588.pmu-remap",
+                             &s->pmu_sram, 0, RK3588_PMU_SRAM_SIZE);
+    rk3588_pmu_update_remap(s);
+    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->boot_remap);
+
+    for (unsigned i = 0; i < RK3588_NUM_CPUS; i++) {
+        object_property_set_int(OBJECT(s->cpu[i]), "rvbar", RK3588_BOOT_ADDR,
+                                &error_abort);
+        define_one_arm_cp_reg(s->cpu[i], &rmr);
+        define_one_arm_cp_reg(s->cpu[i], &cpupwrctlr);
+    }
+}
+
+static void rk3588_pmu_init(Object *obj)
+{
+    RK3588PMUState *s = RK3588_PMU(obj);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(obj);
+
+    timer_init_us(&s->power_timer, QEMU_CLOCK_VIRTUAL, rk3588_pmu_powerdown, s);
+    memory_region_init_io(&s->pmu_regs, obj, &rk3588_pmu_ops, s,
+                          "rk3588.pmu", 64 * KiB);
+    sysbus_init_mmio(sbd, &s->pmu_regs);
+    memory_region_init_io(&s->pmu0_sgrf, obj, &rk3588_pmu0_sgrf_ops, s,
+                          "rk3588.pmu0-sgrf", 8 * KiB);
+    sysbus_init_mmio(sbd, &s->pmu0_sgrf);
+    memory_region_init_io(&s->dsu_sgrf, obj, &rk3588_dsu_sgrf_ops, s,
+                          "rk3588.dsu-sgrf", 4 * KiB);
+    sysbus_init_mmio(sbd, &s->dsu_sgrf);
+}
+
+static void rk3588_pmu_finalize(Object *obj)
+{
+    RK3588PMUState *s = RK3588_PMU(obj);
+
+    timer_del(&s->power_timer);
+}
+
+#define PMU_CPU_LINK(n) \
+    DEFINE_PROP_LINK("cpu" #n, RK3588PMUState, cpu[n], TYPE_ARM_CPU, ARMCPU *)
+
+static const Property rk3588_pmu_properties[] = {
+    PMU_CPU_LINK(0), PMU_CPU_LINK(1), PMU_CPU_LINK(2), PMU_CPU_LINK(3),
+    PMU_CPU_LINK(4), PMU_CPU_LINK(5), PMU_CPU_LINK(6), PMU_CPU_LINK(7),
+};
+
+#undef PMU_CPU_LINK
+
+static const VMStateDescription vmstate_rk3588_pmu = {
+    .name = TYPE_RK3588_PMU,
+    .unmigratable = true,
+};
+
+static void rk3588_pmu_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
+    dc->realize = rk3588_pmu_realize;
+    dc->desc = "RK3588 CPU power control and boot remapping";
+    dc->user_creatable = false;
+    dc->vmsd = &vmstate_rk3588_pmu;
+    rc->phases.enter = rk3588_pmu_reset_enter;
+    rc->phases.hold = rk3588_pmu_reset_hold;
+    device_class_set_props(dc, rk3588_pmu_properties);
+}
+
+static const TypeInfo rk3588_pmu_info = {
+    .name = TYPE_RK3588_PMU,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(RK3588PMUState),
+    .instance_init = rk3588_pmu_init,
+    .instance_finalize = rk3588_pmu_finalize,
+    .class_init = rk3588_pmu_class_init,
+};
+
+static void rk3588_pmu_register_types(void)
+{
+    type_register_static(&rk3588_pmu_info);
+}
+
+type_init(rk3588_pmu_register_types)
diff --git a/include/hw/misc/rk3588-pmu.h b/include/hw/misc/rk3588-pmu.h
new file mode 100644
index 0000000000..2398b7fbd4
--- /dev/null
+++ b/include/hw/misc/rk3588-pmu.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef HW_MISC_RK3588_PMU_H
+#define HW_MISC_RK3588_PMU_H
+
+#include "qom/object.h"
+
+#define TYPE_RK3588_PMU "rk3588-pmu"
+OBJECT_DECLARE_SIMPLE_TYPE(RK3588PMUState, RK3588_PMU)
+
+enum {
+    RK3588_PMU_REGS,
+    RK3588_PMU0_SGRF,
+    RK3588_DSU_SGRF,
+    RK3588_PMU_SRAM,
+    RK3588_BOOT_REMAP,
+};
+
+#endif
-- 
2.53.0


