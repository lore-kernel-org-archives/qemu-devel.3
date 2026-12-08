Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE630606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HLndiMAx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamMG-0008GQ-DZ; Mon, 07 Dec 2026 22:59:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLM-00080L-Ry; Mon, 07 Dec 2026 22:58:21 -0500
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLJ-0002A7-Sn; Mon, 07 Dec 2026 22:58:20 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=d51t2FHAhfwJzTOa0ffk7P+nrhHh9WqrkBRDoFbje5g=;
 b=HLndiMAxeS4yBqMTSqusq9PRRWQdBoDLwZhTCZfT0IHbuC5a1YePL8NrhyFAYLsu76zZtocBm
 PP9WuApNv5hzbQUshPCrXAdVfMr6Is3aMiXKbGWLFmmzkockUXCn1+9z0Sb8QvghyH48fOR/4lH
 SILGNMgIjwsBKBj5hyKj16E=
Received: from mail.maildlp.com (unknown [172.19.163.163])
 by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jk4tL2ksFznTWL;
 Tue,  8 Dec 2026 11:57:30 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id F28CC40563;
 Tue,  8 Dec 2026 11:58:11 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:58:11 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
Subject: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for MPAM
 cross-references
Date: Tue, 8 Dec 2026 11:57:49 +0800
Message-ID: <20261208035813.3983305-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.227;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout12.his.huawei.com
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

The MPAM ACPI table points at cache MSCs via a cache_reference that
is resolved against a PPTT cache node carrying a Cache ID (only
present in PPTT revision 3, with the Cache ID valid flag).  Without
it, cache MSCs cannot be associated with caches and are rejected.

Bump the PPTT to revision 3 and give every cache node an ID. The
encoding is implementation defined, build a 32-bit ID as below:

  bits 31:24  cache type
  bits 23:16  cache level
  bits 15:0   index of the first CPU in the cache's topology container

The MPAM table builder packs its cache locators the same way, so they
resolve to the matching PPTT node.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/acpi/aml-build.c         | 31 ++++++++++++++++++++++---------
 include/hw/acpi/aml-build.h |  8 ++++++++
 2 files changed, 30 insertions(+), 9 deletions(-)

diff --git a/hw/acpi/aml-build.c b/hw/acpi/aml-build.c
index 990abc64cd..2e09a39522 100644
--- a/hw/acpi/aml-build.c
+++ b/hw/acpi/aml-build.c
@@ -2185,16 +2185,16 @@ void build_spcr(GArray *table_data, BIOSLinker *linker,
  * 5.2.29.2 Cache Type Structure (Type 1)
  */
 static void build_cache_nodes(GArray *tbl, CPUCoreCaches *cache,
-                              uint32_t next_offset)
+                              uint32_t next_offset, uint32_t cache_id)
 {
-    const uint8_t node_length = 24;
+    const uint8_t node_length = 28;
     int start_len = tbl->len;
     int val;
 
     build_append_byte(tbl, 1);                         /* Type 1 - cache */
     build_append_byte(tbl, node_length);               /* Length */
     build_append_int_noprefix(tbl, 0, 2);              /* Reserved */
-    build_append_int_noprefix(tbl, 0x7f, 4);           /* Flags */
+    build_append_int_noprefix(tbl, 0xff, 4);           /* Flags */
     build_append_int_noprefix(tbl, next_offset, 4);    /* Next Level of Cache */
     build_append_int_noprefix(tbl, cache->size, 4);    /* Size */
     build_append_int_noprefix(tbl, cache->sets, 4);    /* Number of sets */
@@ -2213,6 +2213,7 @@ static void build_cache_nodes(GArray *tbl, CPUCoreCaches *cache,
     }
     build_append_byte(tbl, val);                        /* Attributes */
     build_append_int_noprefix(tbl, cache->linesize, 2); /* Line size */
+    build_append_int_noprefix(tbl, cache_id, 4);        /* Cache ID (v1) */
     g_assert(tbl->len == start_len + node_length);
 }
 
@@ -2230,7 +2231,8 @@ static bool build_caches(GArray *table_data, uint32_t pptt_start,
                          uint8_t level_high, /* Inclusive */
                          uint8_t level_low,  /* Inclusive */
                          uint32_t *data_offset,
-                         uint32_t *instr_offset)
+                         uint32_t *instr_offset,
+                         uint32_t base_cpu)
 {
     uint32_t next_level_offset_data = 0, next_level_offset_instruction = 0;
     uint32_t this_offset, next_offset = 0;
@@ -2240,10 +2242,20 @@ static bool build_caches(GArray *table_data, uint32_t pptt_start,
     /* Walk caches from top to bottom */
     for (level = level_high; level >= level_low; level--) {
         for (c = 0; c < num_caches; c++) {
+            uint32_t cache_id;
+
             if (caches[c].level != level) {
                 continue;
             }
 
+            /*
+             * MPAM cross-references caches from the MPAM table using
+             * this id. base_cpu identifies the topology container the
+             * cache belongs to (the id at which this call was made).
+             */
+            cache_id = PPTT_CACHE_ID(caches[c].type, caches[c].level,
+                                     base_cpu);
+
             /* Assume only unified above l1 for now */
             this_offset = table_data->len - pptt_start;
             switch (caches[c].type) {
@@ -2258,7 +2270,7 @@ static bool build_caches(GArray *table_data, uint32_t pptt_start,
                 next_offset = next_level_offset_instruction;
                 break;
             }
-            build_cache_nodes(table_data, &caches[c], next_offset);
+            build_cache_nodes(table_data, &caches[c], next_offset, cache_id);
             switch (caches[c].type) {
             case INSTRUCTION_CACHE:
                 next_level_offset_instruction = this_offset;
@@ -2316,7 +2328,7 @@ void build_pptt(GArray *table_data, BIOSLinker *linker, MachineState *ms,
     uint32_t num_priv = 0;
     bool cache_at_topo_level;
 
-    AcpiTable table = { .sig = "PPTT", .rev = 2,
+    AcpiTable table = { .sig = "PPTT", .rev = 3,
                         .oem_id = oem_id, .oem_table_id = oem_table_id };
 
     acpi_table_begin(&table, table_data);
@@ -2353,7 +2365,7 @@ void build_pptt(GArray *table_data, BIOSLinker *linker, MachineState *ms,
             if (cache_at_topo_level) {
                 build_caches(table_data, pptt_start, num_caches, caches,
                              top_node, bottom_node, &node_data_offset,
-                             &node_instr_offset);
+                             &node_instr_offset, n);
                 priv_rsrc[0] = node_instr_offset;
                 priv_rsrc[1] = node_data_offset;
                 if (node_instr_offset || node_data_offset) {
@@ -2384,7 +2396,8 @@ void build_pptt(GArray *table_data, BIOSLinker *linker, MachineState *ms,
                 if (cache_at_topo_level) {
                     build_caches(table_data, pptt_start, num_caches, caches,
                                  top_cluster, bottom_cluster,
-                                 &cluster_data_offset, &cluster_instr_offset);
+                                 &cluster_data_offset, &cluster_instr_offset,
+                                 n);
                     priv_rsrc[0] = cluster_instr_offset;
                     priv_rsrc[1] = cluster_data_offset;
                     if (cluster_instr_offset || cluster_data_offset) {
@@ -2423,7 +2436,7 @@ void build_pptt(GArray *table_data, BIOSLinker *linker, MachineState *ms,
             if (cache_at_topo_level) {
                 build_caches(table_data, pptt_start, num_caches, caches,
                              top_core, bottom_core, &core_data_offset,
-                             &core_instr_offset);
+                             &core_instr_offset, n);
                 priv_rsrc[0] = core_instr_offset;
                 priv_rsrc[1] = core_data_offset;
                 num_priv = core_instr_offset == core_data_offset ? 1 : 2;
diff --git a/include/hw/acpi/aml-build.h b/include/hw/acpi/aml-build.h
index eaff025d26..f64e04ec2f 100644
--- a/include/hw/acpi/aml-build.h
+++ b/include/hw/acpi/aml-build.h
@@ -501,6 +501,14 @@ void build_srat_acpi_generic_port(GArray *table_data, uint32_t node,
 void build_slit(GArray *table_data, BIOSLinker *linker, MachineState *ms,
                 const char *oem_id, const char *oem_table_id);
 
+/*
+ * PPTT rev 3 Cache ID (ACPI 6.5 Table 5.157): cache type and level in
+ * the high bytes, the first CPU of the topology container in the low
+ * half.  The MPAM table cache locator uses the same encoding.
+ */
+#define PPTT_CACHE_ID(type, level, cpu)                          \
+    (((uint32_t)(type) << 24) | ((uint32_t)(level) << 16) | (cpu))
+
 void build_pptt(GArray *table_data, BIOSLinker *linker, MachineState *ms,
                 const char *oem_id, const char *oem_table_id,
                 int num_caches, CPUCoreCaches *caches);
-- 
2.34.1


