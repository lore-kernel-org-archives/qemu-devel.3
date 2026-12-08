Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B566606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=psouD4Ah
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamOK-0002jf-Py; Mon, 07 Dec 2026 23:01:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLU-000832-5i; Mon, 07 Dec 2026 22:58:29 -0500
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLQ-0002Bi-6C; Mon, 07 Dec 2026 22:58:27 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=y3Y1f+KoRs4nGn9AykPX0CY0wiP32XYU3aQZEzqsXX4=;
 b=psouD4AhkFIfYYq8UheIZ20wqCRm4jgiTd3HgZZEbp2Tdc/3as3q5f1B1pXOik+9voJo7bgkO
 +1z+Wey6y4HP5il9zNd+HsBxedbVguMBu+gYGLnQzshJYZe9YyTrSOxKJCMkSpkwBkbdu9xxI7m
 UhvqCGzzia7xS/X9G1KdEkY=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jk4sc2f8kz1K9ZW;
 Tue,  8 Dec 2026 11:56:52 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 8E429405A0;
 Tue,  8 Dec 2026 11:58:19 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:58:18 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
Subject: [PATCH v2 21/29] hw/arm/virt: Create L2/L3 cache MPAM MSCs
Date: Tue, 8 Dec 2026 11:58:05 +0800
Message-ID: <20261208035813.3983305-22-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.225;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout10.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Derive the L2/L3 cache MSCs from the smp cache topology: the
sharing step comes from machine_get_cache_topo_level() so L3
instances group per socket and L2 instances per cluster, and each
cache's id (cpu | level << 16 | type << 24) matches the PPTT cache
node the MPAM table will point at.

Create one MSC per level with one RIS instance per cache: a single
MSC covering several instances of a resource is the shape of
topology RIS exists for, with each RIS selected through
MPAMCFG_PART_SEL.RIS.  One MSC per level also takes one MMIO
window and one pair of wired interrupt SPIs instead of one per
cache; the GSIVs are recorded for the ACPI MPAM table.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/virt.c         | 62 +++++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/virt.h |  1 +
 2 files changed, 63 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index ee62baaf6d..b0944612ab 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2192,6 +2192,65 @@ static void mpam_msc_realize_and_wire(VirtMachineState *vms, DeviceState *dev,
     *base += MPAM_SIZE;
 }
 
+/*
+ * CPUs that share one cache instance at this level: the cache
+ * topology level decides the grouping, so the first CPU of cache
+ * instance i is i * the return value.  The MPAM table builder uses
+ * the same grouping to point each RIS locator at the matching PPTT
+ * cache node.
+ */
+int virt_cpus_per_cache(MachineState *ms, enum CacheLevelAndType cache_level)
+{
+    CpuTopologyLevel topo = machine_get_cache_topo_level(ms, cache_level);
+    const CPUArchIdList *cpu_list = ms->possible_cpus;
+    int step;
+
+    if (topo == CPU_TOPOLOGY_LEVEL_SOCKET && ms->smp.sockets > 0) {
+        step = cpu_list->len / ms->smp.sockets;
+    } else if (topo == CPU_TOPOLOGY_LEVEL_CLUSTER && ms->smp.clusters > 0) {
+        /*
+         * ms->smp.clusters is per socket; possible_cpus is ordered
+         * socket-major, so dividing by the total cluster count keeps
+         * each group inside one cluster.
+         */
+        step = cpu_list->len / (ms->smp.sockets * ms->smp.clusters);
+    } else {
+        step = ms->smp.threads;
+    }
+    return step < 1 ? 1 : step;
+}
+
+static void create_mpam_msc_cache(VirtMachineState *vms,
+                                  enum CacheLevelAndType level,
+                                  hwaddr *base, int *next_spi)
+{
+    MachineState *ms = MACHINE(vms);
+    const CPUArchIdList *cpu_list = ms->possible_cpus;
+    int step = virt_cpus_per_cache(ms, level);
+    int groups = (cpu_list->len + step - 1) / step;
+    int err_spi, oflow_spi;
+    DeviceState *dev;
+
+    /*
+     * One MSC per level, one RIS instance per cache: a single MSC
+     * covering several instances of a resource is the shape of
+     * topology RIS exists for; each RIS is selected through
+     * MPAMCFG_PART_SEL.RIS.
+     */
+    dev = qdev_new(TYPE_MPAM_MSC_CACHE);
+    object_property_set_uint(OBJECT(dev), "num-ris", groups, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "num-partid",
+                             MPAM_VIRT_NUM_PARTID, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "num-int-partid",
+                             MPAM_VIRT_NUM_INTPARTID, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "cache-level", level, &error_fatal);
+    object_property_set_uint(OBJECT(dev), "cache-type", UNIFIED_CACHE,
+                             &error_fatal);
+    object_property_set_uint(OBJECT(dev), "cpu", 0, &error_fatal);
+    mpam_msc_assign_irqs(dev, &err_spi, &oflow_spi, next_spi);
+    mpam_msc_realize_and_wire(vms, dev, err_spi, oflow_spi, base);
+}
+
 /* Create one mpam-msc-mem for the given NUMA node and wire it up. */
 static void create_mpam_msc_mem(VirtMachineState *vms, int node,
                                 hwaddr *base, int *next_spi)
@@ -2240,6 +2299,9 @@ static void create_mpam_msc(VirtMachineState *vms)
         create_mpam_msc_mem(vms, i, &base, &next_spi);
         count++;
     }
+
+    create_mpam_msc_cache(vms, CACHE_LEVEL_AND_TYPE_L3, &base, &next_spi);
+    create_mpam_msc_cache(vms, CACHE_LEVEL_AND_TYPE_L2, &base, &next_spi);
 }
 
 static void create_pcie(VirtMachineState *vms)
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 35374c8bfb..2e26fad570 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -232,6 +232,7 @@ bool virt_is_acpi_enabled(const VirtMachineState *vms);
 
 unsigned int virt_get_caches(const VirtMachineState *vms,
                              CPUCoreCaches *caches);
+int virt_cpus_per_cache(MachineState *ms, enum CacheLevelAndType cache_level);
 void set_cpu_cache(CPUCoreCaches *cpu_cache, enum CacheType cache_type,
                    int cache_level, bool is_i_cache);
 
-- 
2.34.1


