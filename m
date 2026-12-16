Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F09606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZN90SlAA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSY-0007Ts-SV; Wed, 16 Dec 2026 02:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSB-00075p-4K; Wed, 16 Dec 2026 02:29:36 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS4-0003no-Oz; Wed, 16 Dec 2026 02:29:34 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=rzqu/22qRE3CwUrt26xcFFeOKLlERghB3WvJczL+nzg=;
 b=ZN90SlAAdDOO9AgVvYTzU9vJJgcC7AKKVAeH6UtwvLj12VKvXvdLeiNPhx6E5v0Gi55XGraU4
 /+lanYjN1Sd3nhTHk37uPsI/Yf7LB82MCmVKFUOunM83LEYjG4lJ44jBnaRmqIqhWvTaxE1cVHn
 5lTBuvETZWT7t0JQONDjFB0=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jq59K73PgzKmWD;
 Wed, 16 Dec 2026 15:27:49 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id AB6C440565;
 Wed, 16 Dec 2026 15:29:23 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:22 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 22/31] hw/acpi: Add the MPAM ACPI table
Date: Wed, 16 Dec 2026 15:29:08 +0800
Message-ID: <20261216072917.1129052-23-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Add the DEN0065 MSC node builders and assemble the table when
vms->mpam is set.

Each node has a fixed 72-byte header plus one 24-byte resource node
per RIS, with MAX_NRDY_USEC 100.  Interrupt entries use flags 0
(wired, level; GSIV 0 means not present).  Memory-controller nodes
locate their MSC by proximity domain, cache-controller nodes by PPTT
cache id.

Walk the QOM tree for the board-created MSCs and emit each as a
memory-controller or cache-controller node with its MMIO base, wired
interrupt GSIVs and per-RIS locators.  Per-node instances scope their
locator to their own NUMA node, single-MSC instances span every memory
node, and cache nodes carry the PPTT-referencing cache id.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC; drop his Reviewed-by accordingly.
---
 hw/arm/virt-acpi-build.c | 194 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 194 insertions(+)

diff --git a/hw/arm/virt-acpi-build.c b/hw/arm/virt-acpi-build.c
index 5670d1eca7..89020f57f3 100644
--- a/hw/arm/virt-acpi-build.c
+++ b/hw/arm/virt-acpi-build.c
@@ -52,6 +52,7 @@
 #include "hw/pci/pci_bus.h"
 #include "hw/pci-host/gpex.h"
 #include "hw/arm/virt.h"
+#include "hw/arm/mpam.h"
 #include "hw/intc/arm_gicv3_its_common.h"
 #include "hw/mem/nvdimm.h"
 #include "hw/core/platform-bus.h"
@@ -855,6 +856,194 @@ build_srat(GArray *table_data, BIOSLinker *linker, VirtMachineState *vms)
     acpi_table_end(linker, &table);
 }
 
+/*
+ * DEN0065 4.0: an MSC node is a 72-byte fixed header plus one 24-byte
+ * resource node per RIS.  MAX_NRDY_USEC 100 is the default ready-time.
+ */
+#define MPAM_MSC_NODE_HDR_LEN    72  /* bytes */
+#define MPAM_MSC_RIS_ENTRY_LEN   24  /* bytes */
+#define MPAM_MSC_MAX_NRDY_USEC  100  /* microseconds */
+/* DEN0065 Table 12 locator types */
+#define MPAM_LOCATOR_TYPE_CACHE     0
+#define MPAM_LOCATOR_TYPE_MEMORY    1
+
+/*
+ * DEN0065 3.0 Table 5: interrupt flags bit0 = mode (0 level, 1 edge),
+ * bits[2:1] = type (00b wired), bit4 = affinity valid (must be 0 for an
+ * SPI).  The MSC model signals both interrupts level, so flags are 0.
+ * GSIV 0 means the interrupt is not present.
+ */
+static void build_msc_interrupt(GArray *table_data, uint32_t gsiv)
+{
+    build_append_int_noprefix(table_data, gsiv, 4);
+    build_append_int_noprefix(table_data, 0 /* wired, level */, 4);
+}
+
+/*
+ * DEN0065 MSC node: the fixed header plus one resource node per RIS.
+ * The locator type and its per-instance values are the only parts
+ * that differ between the memory-controller and cache-controller
+ * nodes.
+ */
+static void build_msc_controller(GArray *table_data, int identifier,
+                                 hwaddr base_addr, uint32_t mpam_id,
+                                 int num_ris, const uint64_t *ids,
+                                 uint8_t locator_type,
+                                 uint32_t oflow_gsiv, uint32_t err_gsiv)
+{
+    int length = MPAM_MSC_NODE_HDR_LEN + MPAM_MSC_RIS_ENTRY_LEN * num_ris;
+
+    build_append_int_noprefix(table_data, length, 2);
+    /* Interface Type */
+    build_append_int_noprefix(table_data, 0 /* MMIO */, 1);
+    /* Reserved */
+    build_append_int_noprefix(table_data, 0, 1);
+    build_append_int_noprefix(table_data, identifier, 4);
+    build_append_int_noprefix(table_data, base_addr, 8);
+    build_append_int_noprefix(table_data, MPAM_SIZE, 4);
+    /* Overflow interrupt */
+    build_msc_interrupt(table_data, oflow_gsiv);
+    /* Reserved */
+    build_append_int_noprefix(table_data, 0, 4);
+    /* Overflow Int Affinity */
+    build_append_int_noprefix(table_data, 0, 4);
+    /* Error interrupt */
+    build_msc_interrupt(table_data, err_gsiv);
+    /* More reserved */
+    build_append_int_noprefix(table_data, 0, 4);
+    /* Error Int Affinity */
+    build_append_int_noprefix(table_data, 0, 4);
+    /* MAX_NRDY_USEC */
+    build_append_int_noprefix(table_data, MPAM_MSC_MAX_NRDY_USEC, 4);
+    /* Linked Device _HID: zero when no device is linked */
+    build_append_int_noprefix(table_data, 0, 8);
+    /* _UID of the linked device: zero when no device is linked */
+    build_append_int_noprefix(table_data, 0, 4);
+    build_append_int_noprefix(table_data, num_ris, 4);
+    for (int i = 0; i < num_ris; i++) {
+        /* Identifier */
+        build_append_int_noprefix(table_data, mpam_id, 4);
+        /* RIS index */
+        build_append_int_noprefix(table_data, i, 1);
+        /* Reserved1 */
+        build_append_int_noprefix(table_data, 0, 2);
+        /* Locator type */
+        build_append_int_noprefix(table_data, locator_type, 1);
+        /* Locator part 1: proximity domain or PPTT cache id */
+        build_append_int_noprefix(table_data, ids[i], 8);
+        /* Locator part 2 reserved */
+        build_append_int_noprefix(table_data, 0, 4);
+        /* Num functional dependencies */
+        build_append_int_noprefix(table_data, 0, 4);
+    }
+}
+
+struct mpam_stat {
+    MachineState *ms;
+    GArray *table_data;
+    int identifier;
+    uint32_t mpam_id; /* Just needs to be unique */
+};
+
+static uint64_t mpam_msc_get_prop(Object *obj, const char *name)
+{
+    return object_property_get_uint(obj, name, &error_fatal);
+}
+
+static void mpam_add_msc_mem(Object *obj, struct mpam_stat *mpam_s)
+{
+    uint32_t oflow_gsiv = mpam_msc_get_prop(obj, "oflow-gsiv");
+    uint32_t err_gsiv = mpam_msc_get_prop(obj, "err-gsiv");
+    int num_ris = mpam_msc_get_prop(obj, "num-ris");
+    uint32_t node = mpam_msc_get_prop(obj, "node");
+    uint64_t *ids = g_new0(uint64_t, num_ris);
+    SysBusDevice *s = SYS_BUS_DEVICE(obj);
+    MachineState *ms = mpam_s->ms;
+
+    /*
+     * A per-node MSC sets "node" to its NUMA node, which is its only
+     * locator.  A single-MSC instance leaves "node" unset and gets one
+     * locator per memory-bearing node, one RIS each.
+     */
+    if (node != UINT16_MAX) {
+        ids[0] = node;
+    } else {
+        int j = 0;
+
+        for (int i = 0; i < ms->numa_state->num_nodes && j < num_ris; i++) {
+            if (ms->numa_state->nodes[i].node_mem) {
+                ids[j++] = i;
+            }
+        }
+    }
+
+    build_msc_controller(mpam_s->table_data, mpam_s->identifier,
+                         s->mmio[0].addr, mpam_s->mpam_id++, num_ris, ids,
+                         MPAM_LOCATOR_TYPE_MEMORY, oflow_gsiv, err_gsiv);
+    mpam_s->identifier++;
+    g_free(ids);
+}
+
+static void mpam_add_msc_cache(Object *obj, struct mpam_stat *mpam_s)
+{
+    uint8_t cache_level = mpam_msc_get_prop(obj, "cache-level");
+    int step = virt_cpus_per_cache(mpam_s->ms,
+                                   (enum CacheLevelAndType)cache_level);
+    uint8_t cache_type = mpam_msc_get_prop(obj, "cache-type");
+    uint32_t oflow_gsiv = mpam_msc_get_prop(obj, "oflow-gsiv");
+    uint32_t err_gsiv = mpam_msc_get_prop(obj, "err-gsiv");
+    int num_ris = mpam_msc_get_prop(obj, "num-ris");
+    uint16_t cpu = mpam_msc_get_prop(obj, "cpu");
+    uint64_t *ids = g_new0(uint64_t, num_ris);
+    SysBusDevice *s = SYS_BUS_DEVICE(obj);
+
+    /*
+     * One resource node per RIS instance: cache instance i's
+     * first CPU is cpu + i * step, and its locator points at
+     * the matching PPTT cache node.
+     */
+    for (int i = 0; i < num_ris; i++) {
+        ids[i] = PPTT_CACHE_ID(cache_type, cache_level, cpu + i * step);
+    }
+    build_msc_controller(mpam_s->table_data, mpam_s->identifier,
+                         s->mmio[0].addr, mpam_s->mpam_id++, num_ris, ids,
+                         MPAM_LOCATOR_TYPE_CACHE, oflow_gsiv, err_gsiv);
+    mpam_s->identifier++;
+    g_free(ids);
+}
+
+static int mpam_add_msc(Object *obj, void *opaque)
+{
+    struct mpam_stat *mpam_s = opaque;
+
+    if (object_dynamic_cast(obj, TYPE_MPAM_MSC_MEM)) {
+        mpam_add_msc_mem(obj, mpam_s);
+    } else if (object_dynamic_cast(obj, TYPE_MPAM_MSC_CACHE)) {
+        mpam_add_msc_cache(obj, mpam_s);
+    }
+
+    return 0;
+}
+
+static void
+build_mpam(GArray *table_data, BIOSLinker *linker, VirtMachineState *vms)
+{
+    AcpiTable table = {
+        .sig = "MPAM",
+        .rev = 1,
+        .oem_id = vms->oem_id,
+        .oem_table_id = vms->oem_table_id,
+    };
+    struct mpam_stat mpam_s = {
+        .ms = MACHINE(vms),
+        .table_data = table_data,
+    };
+
+    acpi_table_begin(&table, table_data);
+    object_child_foreach_recursive(object_get_root(), mpam_add_msc, &mpam_s);
+    acpi_table_end(linker, &table);
+}
+
 /*
  * ACPI spec, Revision 6.5
  * 5.2.25 Generic Timer Description Table (GTDT)
@@ -1387,6 +1576,11 @@ void virt_acpi_build(VirtMachineState *vms, AcpiBuildTables *tables)
     acpi_add_table(table_offsets, tables_blob);
     build_gtdt(tables_blob, tables->linker, vms, wdt && !has_wdat);
 
+    if (vms->mpam) {
+        acpi_add_table(table_offsets, tables_blob);
+        build_mpam(tables_blob, tables->linker, vms);
+    }
+
     acpi_add_table(table_offsets, tables_blob);
     {
         AcpiMcfgInfo mcfg = {
-- 
2.34.1


