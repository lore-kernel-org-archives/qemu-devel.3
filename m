Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B613A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JkUX018H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSp-0007rU-5f; Wed, 16 Dec 2026 02:30:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS8-00071n-2Z; Wed, 16 Dec 2026 02:29:32 -0500
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS1-0003fi-Jk; Wed, 16 Dec 2026 02:29:31 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=bsC+jkJT0S/9r+zOBYS8tCLLO/qExrHngsr385EaWU8=;
 b=JkUX018H8rbdtltUtJhpVs7eHHBbUoCJ/Au51XGtZx3jKCzRMYcxHhDyWPLzjLN82YUrrFl4J
 07DutLwRP5SfuYGLaIctN5zZV/jqg/UnKFgsw+Ua0RzqND1WEM2BYWF0LIICiyFOVIO6YTgl7Rz
 7fvLzKTufB40msFpLHDh/3I=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jq59K46fVzRhT5;
 Wed, 16 Dec 2026 15:27:49 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 9795D40579;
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
Subject: [PATCH v3 20/31] hw/arm/virt: Create memory-side MPAM MSCs
Date: Wed, 16 Dec 2026 15:29:06 +0800
Message-ID: <20261216072917.1129052-21-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.221;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout06.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

With mpam=on, create one mpam-msc-mem per NUMA node with memory
using 256 request PARTIDs narrowed to 32 internal PARTIDs.  Without
-numa, treat all RAM as one implicit node 0 and create a single
memory MSC for it.

Each MSC gets its two interrupt output lines at realize, and the
board wires them to SPIs above the platform-bus range.  The MSC
device's node and wired-interrupt GSIV properties arrive here: the
board uses them to place each instance in the topology and to record
the interrupts for the ACPI MPAM table.  Cache MSC creation arrives
with the next patch.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 22 ++++++++++++
 hw/arm/virt.c | 95 +++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index e7b63c15fd..bc08438fee 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -264,6 +264,23 @@ typedef struct MPAMMSCState {
     uint32_t num_partid;
     uint32_t num_int_partid;
     uint8_t num_ris;
+
+    /*
+     * Wired-interrupt GSIVs the board assigned (INTID = SPI + 32).  Zero
+     * means "no wired interrupt"; the ACPI MPAM table reports them as-is.
+     */
+    uint32_t err_gsiv;
+    uint32_t oflow_gsiv;
+
+    /*
+     * Memory-MSC locator: the NUMA node this instance serves.  UINT16_MAX
+     * means unset (single-MSC mode covers every memory node instead).
+     */
+    uint16_t node;
+
+    /* Wired interrupt outputs: [0] error, [1] overflow (level) */
+    qemu_irq err_irq;
+    qemu_irq oflow_irq;
 } MPAMMSCState;
 
 /*
@@ -881,6 +898,8 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
                           MPAM_SIZE);
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
+    sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->err_irq);
+    sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->oflow_irq);
 }
 
 /*
@@ -1010,6 +1029,9 @@ static const Property mpam_msc_props[] = {
     DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
     DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
     DEFINE_PROP_UINT32("num-int-partid", MPAMMSCState, num_int_partid, 0),
+    DEFINE_PROP_UINT32("err-gsiv", MPAMMSCState, err_gsiv, 0),
+    DEFINE_PROP_UINT32("oflow-gsiv", MPAMMSCState, oflow_gsiv, 0),
+    DEFINE_PROP_UINT16("node", MPAMMSCState, node, UINT16_MAX),
 };
 
 static const Property mpam_msc_cache_props[] = {
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index b6b85bbb50..78422f6896 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2150,6 +2150,97 @@ static void create_virtio_iommu_dt_bindings(VirtMachineState *vms)
     }
 }
 
+/*
+ * Partitioning geometry for board-created MSCs: 256 request PARTIDs
+ * narrowed to 32 internal PARTIDs (enables HAS_PARTID_NRW).
+ */
+#define MPAM_VIRT_NUM_PARTID     256
+#define MPAM_VIRT_NUM_INTPARTID  32
+
+/*
+ * Hand a not-yet-realized MSC its two wired interrupt SPIs (error first,
+ * overflow second -- the sysbus_init_irq() order in hw/arm/mpam.c), and
+ * record the GSIVs (INTID = SPI + 32) the ACPI MPAM table must report.
+ */
+static void mpam_msc_assign_irqs(DeviceState *dev,
+                                 int *err_spi, int *oflow_spi, int *next_spi)
+{
+    if (*next_spi + 2 > NUM_IRQS) {
+        error_report("virt: out of SPIs for MPAM MSC interrupts");
+        exit(1);
+    }
+    *err_spi = (*next_spi)++;
+    *oflow_spi = (*next_spi)++;
+
+    object_property_set_int(OBJECT(dev), "err-gsiv", *err_spi + 32,
+                            &error_fatal);
+    object_property_set_int(OBJECT(dev), "oflow-gsiv", *oflow_spi + 32,
+                            &error_fatal);
+}
+
+/* Realize an MSC and wire its MMIO window and interrupt lines. */
+static void mpam_msc_realize_and_wire(VirtMachineState *vms, DeviceState *dev,
+                                      int err_spi, int oflow_spi, hwaddr *base)
+{
+    sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
+    sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, *base);
+    sysbus_connect_irq(SYS_BUS_DEVICE(dev), 0,
+                       qdev_get_gpio_in(vms->gic, err_spi));
+    sysbus_connect_irq(SYS_BUS_DEVICE(dev), 1,
+                       qdev_get_gpio_in(vms->gic, oflow_spi));
+    *base += MPAM_SIZE;
+}
+
+/* Create one mpam-msc-mem for the given NUMA node and wire it up. */
+static void create_mpam_msc_mem(VirtMachineState *vms, int node,
+                                hwaddr *base, int *next_spi)
+{
+    DeviceState *dev = qdev_new(TYPE_MPAM_MSC_MEM);
+    int err_spi, oflow_spi;
+
+    object_property_set_uint(OBJECT(dev), "node", node, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "num-ris", 1, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "num-partid",
+                             MPAM_VIRT_NUM_PARTID, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "num-int-partid",
+                             MPAM_VIRT_NUM_INTPARTID, &error_fatal);
+    mpam_msc_assign_irqs(dev, &err_spi, &oflow_spi, next_spi);
+    mpam_msc_realize_and_wire(vms, dev, err_spi, oflow_spi, base);
+}
+
+static void create_mpam_msc(VirtMachineState *vms)
+{
+    /*
+     * MSC wired interrupts start above the platform bus SPI range:
+     * two lines per MSC (error + overflow).
+     */
+    int next_spi = vms->irqmap[VIRT_PLATFORM_BUS] + PLATFORM_BUS_NUM_IRQS;
+    hwaddr base = vms->memmap[VIRT_MPAM_MSC].base;
+    MachineState *ms = MACHINE(vms);
+
+    /*
+     * With no -numa, all RAM is one implicit node 0: a single memory
+     * MSC with one RIS.  The ACPI locator keeps proximity domain 0 and
+     * no SRAT is fabricated, so the machine remains non-NUMA-aware.
+     */
+    int num_nodes = ms->numa_state->num_nodes ?: 1;
+
+    for (int i = 0, count = 0; i < num_nodes; i++) {
+        /* At most 16 mem MSCs (4-bit selector space, SPI budget) */
+        if (count >= MPAM_MSC_MAX_NUM_RIS) {
+            break;
+        }
+        /* Without -numa the implicit node owns all RAM. */
+        if (ms->numa_state->num_nodes &&
+            ms->numa_state->nodes[i].node_mem <= 0) {
+            continue;
+        }
+
+        create_mpam_msc_mem(vms, i, &base, &next_spi);
+        count++;
+    }
+}
+
 static void create_pcie(VirtMachineState *vms)
 {
     hwaddr base_mmio = vms->memmap[VIRT_PCIE_MMIO].base;
@@ -3278,6 +3369,10 @@ static void machvirt_init(MachineState *machine)
     create_pcie(vms);
     create_cxl_host_reg_region(vms);
 
+    if (vms->mpam) {
+        create_mpam_msc(vms);
+    }
+
     if (aarch64 && firmware_loaded && virt_is_acpi_enabled(vms)) {
         vms->acpi_dev = create_acpi_ged(vms);
         vms->generic_error_notifier.notify = virt_generic_error_req;
-- 
2.34.1


