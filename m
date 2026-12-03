Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A01606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=V6x3Fty3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7QW-0007VS-Tb; Thu, 03 Dec 2026 09:04:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PE-0007DR-0r; Thu, 03 Dec 2026 09:03:31 -0500
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net ([46.101.248.176])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PB-0000me-SP; Thu, 03 Dec 2026 09:03:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=Kx2D5/U/urXnttfV9fYGtsg9QZZgu+0e8B
 MvS6tx+fc=; b=V6x3Fty3hLmEQQovvxrvwOclWlB5ciXRrisMuiGbgR/k6Y0ITe
 QM+aZ2k2hV8sTUNHcZmUgcvftGlfWNSmG1UENrYYv8p3nDhLQyco+RbQZsaunWXb
 BaQE6+E018I2n6oK/4ti04wUuc1UsV0vmTp7OltTiKaEXqpZjgB025TuM=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S8;
 Thu, 03 Dec 2026 22:03:20 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 06/22] hw/arm: add the Rockchip RK3588 SoC
Date: Thu,  3 Dec 2026 22:02:40 +0800
Message-ID: <6a45144e32b67c3ae84e5aaa256077402c33379b.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S8
X-Coremail-Antispam: 1UD129KBjvJXoW3JFWrJw1kJFykJr17WFy7trb_yoW3XFW8pF
 1DCr98GFWkKFW3A3ySqr4SqF1rJan2grWjqay7ur9Iyay3tw1jyr12vF43Ca47WrsrCr15
 G39Iqw4Ygrs8XF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmmb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
 6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7
 CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCa
 FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
 Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I
 6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r
 1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
 YxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=46.101.248.176;
 envelope-from=w-yf22@mails.tsinghua.edu.cn;
 helo=zg8tndyumtaxlji0oc4xnzya.icoremail.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

Add the RK3588 SoC container with four Cortex-A55 and four Cortex-A76
CPUs, the system memory link and on-chip SRAM.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS             |   8 +++
 hw/arm/Kconfig          |   4 ++
 hw/arm/meson.build      |   2 +
 hw/arm/rk3588.c         | 149 ++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/rk3588.h |  51 ++++++++++++++
 5 files changed, 214 insertions(+)
 create mode 100644 hw/arm/rk3588.c
 create mode 100644 include/hw/arm/rk3588.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 423e904c41..696d55341f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1057,6 +1057,14 @@ F: include/hw/intc/realview_gic.h
 F: docs/system/arm/realview.rst
 F: tests/functional/arm/test_realview.py
 
+Rockchip RK3588
+M: Chao Liu <chao.liu@processmission.com>
+M: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
+L: qemu-arm@nongnu.org
+S: Maintained
+F: hw/arm/rk3588.c
+F: include/hw/arm/rk3588.h
+
 SABRELITE / i.MX6
 M: Peter Maydell <peter.maydell@linaro.org>
 R: Jean-Christophe Dubois <jcd@tribudubois.net>
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..79b66de041 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -774,3 +774,7 @@ config AXIADO_EVK
     default y
     depends on TCG && ARM
     select AXIADO_SOC
+
+config RK3588
+    bool
+    select CPU_CLUSTER
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index f3c1b0e00f..70c835814f 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -120,4 +120,6 @@ arm_common_ss.add(when: ['CONFIG_AXIADO_EVK', 'TARGET_AARCH64'], if_true: files(
 
 arm_common_ss.add(files('boot.c'))
 
+arm_common_ss.add(when: 'CONFIG_RK3588', if_true: files('rk3588.c'))
+
 hw_common_arch += {'arm': arm_common_ss}
diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
new file mode 100644
index 0000000000..1e6f44433c
--- /dev/null
+++ b/hw/arm/rk3588.c
@@ -0,0 +1,149 @@
+/*
+ * Rockchip RK3588 SoC
+ *
+ * Copyright (C) 2026 Process Mission
+ *
+ * Authors:
+ *    Chao Liu <chao.liu@processmission.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/module.h"
+#include "qemu/units.h"
+#include "qapi/error.h"
+#include "hw/arm/rk3588.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/sysbus.h"
+#include "hw/cpu/cluster.h"
+#include "migration/vmstate.h"
+
+/* MPIDR Aff0 values per Aff1: 1 (one CPU per RK3588 cluster). */
+#define RK3588_MPIDR_AFF0_PER_AFF1   (1)
+
+#define RK3588_CNTFRQ                24000000
+
+/* The RK3588 CPU map has one A55 quad cluster and two A76 dual clusters. */
+static const struct {
+    unsigned int num_cpus;
+    const char *cpu_type;
+} rk3588_cpu_clusters[] = {
+    [RK3588_CLUSTER_A55] = {
+        .num_cpus = RK3588_A55_CPUS,
+        .cpu_type = ARM_CPU_TYPE_NAME("cortex-a55"),
+    },
+    [RK3588_CLUSTER_A76_0] = {
+        .num_cpus = RK3588_A76_CPUS_PER_CLUSTER,
+        .cpu_type = ARM_CPU_TYPE_NAME("cortex-a76"),
+    },
+    [RK3588_CLUSTER_A76_1] = {
+        .num_cpus = RK3588_A76_CPUS_PER_CLUSTER,
+        .cpu_type = ARM_CPU_TYPE_NAME("cortex-a76"),
+    },
+};
+
+G_STATIC_ASSERT(ARRAY_SIZE(rk3588_cpu_clusters) == RK3588_CLUSTER_COUNT);
+
+static void rk3588_soc_realize(DeviceState *dev, Error **errp)
+{
+    RK3588SoCState *s = RK3588_SOC(dev);
+
+    if (!s->memory) {
+        error_setg(errp, "rk3588: memory link is required");
+        return;
+    }
+
+    for (unsigned int c = 0; c < RK3588_CLUSTER_COUNT; c++) {
+        if (!qdev_realize(DEVICE(&s->cluster[c]), NULL, errp)) {
+            return;
+        }
+    }
+
+    for (unsigned int n = 0; n < RK3588_NUM_CPUS; n++) {
+        ARMCPU *cpu = &s->cpu[n];
+        uint64_t mpidr = arm_build_mp_affinity(n, RK3588_MPIDR_AFF0_PER_AFF1);
+
+        CPU(cpu)->cpu_index = n;
+        object_property_set_int(OBJECT(cpu), "mp-affinity", mpidr,
+                                &error_abort);
+        object_property_set_int(OBJECT(cpu), "cntfrq", RK3588_CNTFRQ,
+                                &error_abort);
+        object_property_set_link(OBJECT(cpu), "memory",
+                                 OBJECT(s->memory), &error_abort);
+        if (n > 0) {
+            object_property_set_bool(OBJECT(cpu), "start-powered-off", true,
+                                     &error_abort);
+        }
+
+        if (!qdev_realize(DEVICE(cpu), NULL, errp)) {
+            return;
+        }
+    }
+
+    if (!memory_region_init_ram(&s->sram, OBJECT(s), "rk3588.sram",
+                                MiB, errp)) {
+        return;
+    }
+    memory_region_add_subregion(s->memory, RK3588_SRAM_BASE, &s->sram);
+}
+
+static void rk3588_soc_instance_init(Object *obj)
+{
+    RK3588SoCState *s = RK3588_SOC(obj);
+    unsigned int n = 0;
+
+    for (unsigned int c = 0; c < RK3588_CLUSTER_COUNT; c++) {
+        g_autofree char *cluster_name = g_strdup_printf("cluster%u", c);
+
+        object_initialize_child(obj, cluster_name, &s->cluster[c],
+                                TYPE_CPU_CLUSTER);
+        qdev_prop_set_uint32(DEVICE(&s->cluster[c]), "cluster-id", c);
+
+        for (unsigned int i = 0; i < rk3588_cpu_clusters[c].num_cpus; i++) {
+            g_autofree char *name = g_strdup_printf("cpu%u", n);
+
+            object_initialize_child(OBJECT(&s->cluster[c]), name,
+                                    &s->cpu[n],
+                                    rk3588_cpu_clusters[c].cpu_type);
+            n++;
+        }
+    }
+}
+
+static const Property rk3588_soc_properties[] = {
+    DEFINE_PROP_LINK("memory", RK3588SoCState, memory, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
+static const VMStateDescription vmstate_rk3588_soc = {
+    .name = TYPE_RK3588_SOC,
+    .unmigratable = true,
+};
+
+static void rk3588_soc_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    dc->realize = rk3588_soc_realize;
+    dc->desc = "Rockchip RK3588";
+    dc->vmsd = &vmstate_rk3588_soc;
+    dc->user_creatable = false;
+    device_class_set_props(dc, rk3588_soc_properties);
+}
+
+static const TypeInfo rk3588_soc_typeinfo = {
+    .name = TYPE_RK3588_SOC,
+    .parent = TYPE_DEVICE,
+    .instance_size = sizeof(RK3588SoCState),
+    .class_init = rk3588_soc_class_init,
+    .instance_init = rk3588_soc_instance_init,
+};
+
+static void rk3588_soc_register_types(void)
+{
+    type_register_static(&rk3588_soc_typeinfo);
+}
+
+type_init(rk3588_soc_register_types)
diff --git a/include/hw/arm/rk3588.h b/include/hw/arm/rk3588.h
new file mode 100644
index 0000000000..450af3d282
--- /dev/null
+++ b/include/hw/arm/rk3588.h
@@ -0,0 +1,51 @@
+/*
+ * Rockchip RK3588 SoC
+ *
+ * Copyright (C) 2026 Process Mission
+ *
+ * Authors:
+ *    Chao Liu <chao.liu@processmission.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ */
+
+#ifndef HW_ARM_RK3588_H
+#define HW_ARM_RK3588_H
+
+#include "qom/object.h"
+#include "target/arm/cpu.h"
+#include "hw/core/qdev.h"
+#include "hw/cpu/cluster.h"
+#include "system/memory.h"
+
+#define TYPE_RK3588_SOC "rockchip.rk3588.soc"
+OBJECT_DECLARE_SIMPLE_TYPE(RK3588SoCState, RK3588_SOC)
+
+#define RK3588_A55_CPUS              (4)
+#define RK3588_A76_CPUS_PER_CLUSTER  (2)
+
+typedef enum RK3588CpuClusterId {
+    RK3588_CLUSTER_A55,
+    RK3588_CLUSTER_A76_0,
+    RK3588_CLUSTER_A76_1,
+    RK3588_CLUSTER_COUNT,
+} RK3588CpuClusterId;
+
+#define RK3588_NUM_CPUS (RK3588_A55_CPUS + \
+    RK3588_A76_CPUS_PER_CLUSTER * (RK3588_CLUSTER_COUNT - 1))
+
+#define RK3588_SRAM_BASE             0xff000000
+
+struct RK3588SoCState {
+    /*< private >*/
+    DeviceState parent_obj;
+
+    /*< public >*/
+    ARMCPU cpu[RK3588_NUM_CPUS];
+    CPUClusterState cluster[RK3588_CLUSTER_COUNT];
+    MemoryRegion *memory;
+    MemoryRegion sram;
+};
+
+#endif /* HW_ARM_RK3588_H */
-- 
2.53.0


