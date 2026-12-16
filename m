Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929E6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Qbmf9+DO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSX-0007SF-CX; Wed, 16 Dec 2026 02:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS8-00073K-FO; Wed, 16 Dec 2026 02:29:32 -0500
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS1-0003bX-RZ; Wed, 16 Dec 2026 02:29:32 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=gRP44suSLDifUJMQ0AOEhYxsPqCNcNciMbftVaU5txI=;
 b=Qbmf9+DOAMmNzRldBeGTWfw7AKMFj9qW/kp32dQodFkGlnAiOwzMIt1/xueBb2WpcM6f6LaLV
 QMdb62VhMLXVgTYRyKYuWKMEMJOaF/IzE1GWU7Hhx11K5ZkmdXrWGr3X94BrPB3Y9fIcnvJTE/T
 whQ4/CPpZ6snWqHq9owVBTU=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jq59K5ytmz1prKr;
 Wed, 16 Dec 2026 15:27:49 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 22A1820333;
 Wed, 16 Dec 2026 15:29:22 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:21 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 19/31] hw/arm/virt: Add the mpam machine property
Date: Wed, 16 Dec 2026 15:29:05 +0800
Message-ID: <20261216072917.1129052-20-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.219;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout04.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the mpam=on machine property, which enables MSC emulation for the
virt board.  Alongside the property itself this reserves the MSC MMIO
window (16 KiB per MSC, 256 slots at 0x0b006000).  MSC creation
arrives with the later patches.

The MPAM ACPI table cross-references PPTT cache nodes by Cache ID, so
with mpam=on and no -smp-cache topology given, the board picks a
default cache topology (per-core L1/L2, L2 at cluster level when the
machine has more than one cluster, per-socket L3) that the PPTT and
the cache MSCs agree on.  The property is documented in
docs/system/arm/virt.rst.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- A default cache topology is picked when the user did not describe
  one, so the MPAM table's cache references match the PPTT.
---
 docs/system/arm/virt.rst | 10 ++++++
 hw/arm/virt.c            | 75 ++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/virt.h    |  2 ++
 3 files changed, 87 insertions(+)

diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
index 5f6dd17978..d6cd701c0c 100644
--- a/docs/system/arm/virt.rst
+++ b/docs/system/arm/virt.rst
@@ -120,6 +120,16 @@ mte
   Set ``on``/``off`` to enable/disable emulating a guest CPU which implements the
   Arm Memory Tagging Extensions. The default is ``off``.
 
+mpam
+  Set ``on``/``off`` to enable/disable the Arm Memory System Resource
+  Partitioning and Monitoring (MPAM) emulation. The default is ``off``.
+  Enabling MPAM adds a set of memory-system components (MSCs) to the machine
+  and describes them in the ACPI MPAM table, so it is only usable with ACPI
+  firmware; a device-tree boot does not describe them. If no ``-smp-cache``
+  topology is given, a default cache topology of per-core L1 and L2 (L2 at
+  cluster level when the machine has more than one cluster) and per-socket L3
+  is assumed so that the MPAM table's cache identifiers match the PPTT.
+
 highmem
   Set ``on``/``off`` to enable/disable placing devices and RAM in physical
   address space above 32 bits. The default is ``on`` for machine types
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..b6b85bbb50 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -89,6 +89,7 @@
 #include "hw/virtio/virtio-md-pci.h"
 #include "hw/virtio/virtio-iommu.h"
 #include "hw/char/pl011.h"
+#include "hw/arm/mpam.h"
 #include "hw/core/cpu.h"
 #include "hw/cxl/cxl.h"
 #include "hw/cxl/cxl_host.h"
@@ -211,6 +212,7 @@ static const MemMapEntry base_memmap[] = {
     [VIRT_SECURE_GPIO] =        { 0x090b0000, 0x00001000 },
     [VIRT_ACPI_PCIHP] =         { 0x090c0000, ACPI_PCIHP_SIZE },
     [VIRT_MMIO] =               { 0x0a000000, 0x00000200 },
+    [VIRT_MPAM_MSC] =           { 0x0b006000, MPAM_SIZE * MPAM_MSC_SLOTS },
     /* ...repeating for a total of NUM_VIRTIO_TRANSPORTS, each of that size */
     [VIRT_PLATFORM_BUS] =       { 0x0c000000, 0x02000000 },
     [VIRT_SECURE_MEM] =         { 0x0e000000, 0x01000000 },
@@ -2888,6 +2890,45 @@ static void virt_post_cpus_gic_realized(VirtMachineState *vms,
     }
 }
 
+static bool is_default_topo_level(MachineState *ms, CacheLevelAndType c)
+{
+    return machine_get_cache_topo_level(ms, c) == CPU_TOPOLOGY_LEVEL_DEFAULT;
+}
+
+/*
+ * The MPAM ACPI table cross-references PPTT cache nodes by Cache ID.  If the
+ * user did not describe the cache topology, PPTT is built without cache
+ * nodes, so the cache MSCs created below would point at IDs that do not
+ * exist and the guest would fail to probe the whole MPAM device.  Pick a
+ * topology that matches the MSCs the board creates.
+ */
+static void virt_mpam_default_cache_topo(VirtMachineState *vms)
+{
+    MachineState *ms = MACHINE(vms);
+
+    if (!vms->mpam) {
+        return;
+    }
+
+    if (!is_default_topo_level(ms, CACHE_LEVEL_AND_TYPE_L1D) ||
+        !is_default_topo_level(ms, CACHE_LEVEL_AND_TYPE_L1I) ||
+        !is_default_topo_level(ms, CACHE_LEVEL_AND_TYPE_L2) ||
+        !is_default_topo_level(ms, CACHE_LEVEL_AND_TYPE_L3)) {
+        return;
+    }
+
+    machine_set_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L1D,
+                                 CPU_TOPOLOGY_LEVEL_CORE);
+    machine_set_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L1I,
+                                 CPU_TOPOLOGY_LEVEL_CORE);
+    machine_set_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L2,
+                                 ms->smp.clusters > 1 ?
+                                 CPU_TOPOLOGY_LEVEL_CLUSTER :
+                                 CPU_TOPOLOGY_LEVEL_CORE);
+    machine_set_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L3,
+                                 CPU_TOPOLOGY_LEVEL_SOCKET);
+}
+
 static void machvirt_init(MachineState *machine)
 {
     VirtMachineState *vms = VIRT_MACHINE(machine);
@@ -2906,6 +2947,13 @@ static void machvirt_init(MachineState *machine)
 
     possible_cpus = mc->possible_cpu_arch_ids(machine);
 
+    /*
+     * Must happen before create_fdt() and the ACPI/PPTT build: the MPAM
+     * table points at PPTT Cache IDs, so a default topology is needed
+     * whenever MPAM is enabled but the user did not describe the caches.
+     */
+    virt_mpam_default_cache_topo(vms);
+
     /*
      * In accelerated mode, the memory map is computed earlier in kvm_type()
      * for Linux, or hvf_get_physical_address_range() for macOS to create a
@@ -3069,6 +3117,14 @@ static void machvirt_init(MachineState *machine)
             object_property_set_bool(cpuobj, "has_el2", false, NULL);
         }
 
+        /*
+         * Advertise FEAT_MPAM only when the machine also exposes the
+         * memory-system components it describes.
+         */
+        if (vms->mpam && object_property_find(cpuobj, "has_mpam")) {
+            object_property_set_bool(cpuobj, "has_mpam", true, NULL);
+        }
+
         if (vmc->no_kvm_steal_time &&
             object_property_find(cpuobj, "kvm-steal-time")) {
             object_property_set_bool(cpuobj, "kvm-steal-time", false, NULL);
@@ -3515,6 +3571,20 @@ static void virt_set_virtio_transports(Object *obj, Visitor *v,
     vms->virtio_transports = transports;
 }
 
+static bool virt_get_mpam(Object *obj, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    return vms->mpam;
+}
+
+static void virt_set_mpam(Object *obj, bool value, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    vms->mpam = value;
+}
+
 static bool virt_get_dtb_randomness(Object *obj, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
@@ -4317,6 +4387,11 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
                                           "guest CPU which implements the ARM "
                                           "Memory Tagging Extension");
 
+    object_class_property_add_bool(oc, "mpam", virt_get_mpam, virt_set_mpam);
+    object_class_property_set_description(oc, "mpam",
+                                          "Set on/off to enable/disable "
+                                          "emulation of MPAM MSCs");
+
     object_class_property_add_bool(oc, "its", virt_get_its,
                                    virt_set_its);
     object_class_property_set_description(oc, "its",
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 22e66d1a11..35374c8bfb 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -81,6 +81,7 @@ enum {
     VIRT_SMMU,
     VIRT_UART0,
     VIRT_MMIO,
+    VIRT_MPAM_MSC,
     VIRT_RTC,
     VIRT_FW_CFG,
     VIRT_PCIE,
@@ -177,6 +178,7 @@ struct VirtMachineState {
     bool ras;
     bool mte;
     bool dtb_randomness;
+    bool mpam;
     bool second_ns_uart_present;
     OnOffAuto acpi;
     VirtGICType gic_version;
-- 
2.34.1


