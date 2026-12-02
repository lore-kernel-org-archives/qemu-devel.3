Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203A7606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z/uJbPQW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjh5-0000KL-2q; Wed, 02 Dec 2026 07:44:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Wendy.Liang@amd.com>)
 id 1xYf1u-0001Nt-Da
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:45:30 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Wendy.Liang@amd.com>)
 id 1xYf1s-0006zG-1g
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:45:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iemtBcS6rQlq3kDLmyfzPYIhDaOdkK8O6uD6AVedMI/w6ZQzyvFmkMDaJhiwn9VKYEvC6R9I9Aov83gSpsX8AryoBJPQfqCqRO76646omL4sXtLz8YPaZ0BTEOaHrm9RmQlQMth6FQIzJAGaLyCX8cpAvrBBDxPIPQ0zbwRbvZAAl0f/kIqKFX8DZfgGSFo5XyQ9937O1+50d4gWp8bKesFzLfWG+uZOSc2W2JinXYMdQD04cwbcLzS2dVjfHZiEiWIcbbRjwMKumMex/B6y8+sR0kruONrlV+rCwsdPqWdcZz0y624/Zs5tWo0T1gUTKuqua/+uCLp9mapljTi8mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B8cMIHtYfd/lbAf9x7jBJvstVUEs0llqKFt9zJzQ+YU=;
 b=SSTkVtolYsuGKH7e05MBNiCN1aBBJk6YQR3fd3kl2X2r3rkbXbruAcYz1bf3MMFL/s5z5mlZK6TH+a99oUH/qz/K0Md4e5A5tIZpFjx2Wes05dJ6wXOggkvdSorZvjzKDTNg38DPlH4fiIUZWJx1JBaR1L1s3ZV/3Bs+5Htt/WfvU7CQps6gsqlIln67znWjzfisvwhjEhCs7Qsa+8zXkRpbWSPqf2IuVcEWSvW8kwXudpxeIBXMXcXatPFdxo9vmnA8mrF9w5Dt9iBhmQr2mHKKNpHJ57wdBziCxRMyPqsE1hu63x/qYYU2X99tW8+FPplpIVKEE5cxrZApH+OCeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B8cMIHtYfd/lbAf9x7jBJvstVUEs0llqKFt9zJzQ+YU=;
 b=Z/uJbPQW9WpKYMKuUWLTJbxmDSjRUwM9dYNHvfhJUtELt6kqUZ8rkzPGr+J+hwmf6rOqL6pYzP413VwzNEhHyrZIgSX+5r4s8yGn5+psKN2W2FC46Wx1/iaeeDOdw3EUrZc3x4qVYB1kO4CGmhRMB+IF92TnoWOC3sUgWQZrgI0=
Received: from PH5P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:34b::14)
 by CYYPR12MB8750.namprd12.prod.outlook.com (2603:10b6:930:be::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 07:45:21 +0000
Received: from PH2PEPF00048915.namprd05.prod.outlook.com
 (2603:10b6:510:34b:cafe::72) by PH5P222CA0009.outlook.office365.com
 (2603:10b6:510:34b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 07:45:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH2PEPF00048915.mail.protection.outlook.com (10.167.243.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 07:45:21 +0000
Received: from xsjwendlian51.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:45:18 -0600
From: Wendy Liang <wendy.liang@amd.com>
To: <qemu-devel@nongnu.org>
CC: Wendy Liang <wendy.liang@amd.com>, Akihiko Odaki
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, =?UTF-8?q?Alex=20Benn=C3=A9e?=
 <alex.bennee@linaro.org>, =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?=
 <berrange@redhat.com>, Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 "Lizhi Hou" <lizhi.hou@amd.com>, =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?=
 <marcandre.lureau@redhat.com>, Max Zhen <max.zhen@amd.com>, "Michael S.
 Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Pierrick
 Bouvier" <pierrick.bouvier@oss.qualcomm.com>
Subject: [RFC PATCH 2/2] hw/display/virtio-accel: add host-memory blob mapping
Date: Tue, 1 Dec 2026 23:44:55 -0800
Message-ID: <8f9d98c647b36481f96bcbb6abad42ff564d7fe0.1796196350.git.wendy.liang@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796196350.git.wendy.liang@amd.com>
References: <cover.1796196350.git.wendy.liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048915:EE_|CYYPR12MB8750:EE_
X-MS-Office365-Filtering-Correlation-Id: 147667bf-d4b1-4e75-df5b-08df504837ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|261102123227099003|260925022911599003|10067099003|56012099006|260925021311599003|260925021911599003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261009221227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: Ixd5717jkerylmUtr4SCWKSAlBiykb42o3et/CLcNEFtsDchVh+6wfi9+x2uDdbnQnkx9kw+3p2yjTapY7f94Nd2fsSDbPmoHiy03oCouwfT3eUxqZWzjkdsSoTgd/TqWjwTiRuxa+Afnr4+81jN3CRbxM9eb8JG9JYn+jpvoIotmon8OfVIo3Z4DdkUhXzH2CnXHZ/GULL/ccSsN7QYQBvwHdPrNa2jsrE0ngZsQVlkoZZM3ZkcrskfJHRPyDp5ADRBdQ+l8XSbdlqQojXlrbgkkixRvHgW8+0qmhFG6R1QZ+h7ibsChI7qDxRmFJyX8JErsSzSUT9+VS+F+kvqHNihGtnDc6TCzQ74mdjPNnkmwdcT/D2dfNQIkPLzER8ovXJrHrRCMTtwJGXW4zVtcVrtIK5/ELqTut3ERkVR5utbFwlLYKr91MK2/yapjGmHKQ4c94uhXjUWZp/oeKws52nTl1j7cPa3RIlP54D9w1nU34ybcmj2C8R4ofY9zMuhAwh70g8NbzOnJjos0lcx0tVzne6x6frIPUle4cxpBk7PuqXHJHfNCid17km4wDOm1DsQC0b1gYAtYs2rUWV430gZHwxdZPXSiGz+TvMamsY0hYoq4IrlQ95ujv8sy+h4vNH7fVgYu7EvSyOs4Kpt8wPXgrX9LOaYA5kWp8irvTLpcd7+1FDrBXDx8PSewNkibJkxqGbXw3AvQEzVm/zlTg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(261102123227099003)(260925022911599003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YFU/KO2cNn+kLTLndH27+L9rec9wEG5yIYmMbK4h0tBviRq96ZX6WKxhzmfVygkLboosx4qidk0wVRgBNvQWGlRvx1UvlCUBqvrzoraJjn5bvtCEtkzYCFKnO2BAE1vbdlxXukbBVWLHgo1JOuWNEXfpSBuf1EJyEtbDzsiyWXnjfLVeUue9gv3cHb3aI5PsT5v6f8Hi4iAVJIr5HyYQUNEf/jlsbqVUFuqANX/30IRIAhrCYK7OkS8ekgxPp5yRDEog7Nm0J2NRXIKdO6wolo9/6vfWCSP92u1Ce0PZDyz2++dt+ND8fNZlXuDmWsJ66HmDj6M8jYSw3VrwXlsA52pE5pTrSbR3sqSo6UeNr9o8h86Ey2oaCT9rBZtaZtRuKm2W3tYRUZyKBP2oGlCt2PcpaISKrRG1ZZMcrCMCQWTFV14dqq0W9tRLCZgfcJtN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:45:21.1196 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 147667bf-d4b1-4e75-df5b-08df504837ae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048915.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8750
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=Wendy.Liang@amd.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2026 07:44:08 -0500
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement host memory resource blob map and unmap. The virtio-accel device
retrieves a GEM buffer with libvxdna, maps it into QEMU's address space, and
then wraps it in a memory region and puts it in virtio-accel's hostmem BAR
so that the guest can access the memory directly via the virtio-gpu blob
mechanism. The unmap blob operation removes the memory region and unmaps the
buffer.

To use host-memory, add "hostmem=" to the device options:
  -device virtio-accel-pci,accel-node=accel0,hostmem=8G

Signed-off-by: Wendy Liang <wendy.liang@amd.com>
---
 hw/display/trace-events   |   2 +
 hw/display/virtio-accel.c | 185 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 186 insertions(+), 1 deletion(-)

diff --git a/hw/display/trace-events b/hw/display/trace-events
index 7123b7c2c3a..3293795539b 100644
--- a/hw/display/trace-events
+++ b/hw/display/trace-events
@@ -65,6 +65,8 @@ virtio_accel_cmd_ctx_create(uint32_t ctx_id, uint32_t nlen, const char *name, co
 virtio_accel_cmd_ctx_destroy(uint32_t ctx_id) "ctx=0x%x"
 virtio_accel_cmd_resource_create_blob(uint32_t resource_id, uint32_t ctx_id, uint64_t blob_id, uint32_t blob_flags, uint32_t blob_mem, uint64_t size) "resource_id=0x%x ctx_id=0x%x blob_id=0x%" PRIx64 " blob_flags=0x%x blob_mem=0x%x size=0x%" PRIx64
 virtio_accel_create_blob(uint32_t resource_id, uint32_t blob_mem, uint32_t nr_entries, uint64_t size, uint32_t ctx_id) "resource_id=0x%x blob_mem=0x%x nr_entries=%u size=0x%" PRIx64 " ctx=0x%x"
+virtio_accel_cmd_resource_map_blob(uint32_t resource_id, uint64_t offset, uint64_t size) "resource_id=0x%x offset=0x%" PRIx64 " size=0x%" PRIx64
+virtio_accel_cmd_resource_unmap_blob(uint32_t resource_id) "resource_id=0x%x"
 
 # qxl.c
 qxl_io_write_vga(int qid, const char *mode, uint32_t addr, uint32_t val) "%d %s addr=%u val=%u"
diff --git a/hw/display/virtio-accel.c b/hw/display/virtio-accel.c
index 3de2ada5ca9..65a4d415b94 100644
--- a/hw/display/virtio-accel.c
+++ b/hw/display/virtio-accel.c
@@ -20,6 +20,30 @@
 
 #include <vaccel.h>
 
+struct accel_resource {
+    struct virtio_gpu_simple_resource base;
+    MemoryRegion *region;  /* For host memory mapping */
+};
+
+static inline struct accel_resource *
+to_accel_res(struct virtio_gpu_simple_resource *res)
+{
+    return container_of(res, struct accel_resource, base);
+}
+
+static struct accel_resource *
+accel_find_resource(VirtIOGPU *g, uint32_t resource_id)
+{
+    struct virtio_gpu_simple_resource *res;
+
+    res = virtio_gpu_find_resource(g, resource_id);
+    if (!res) {
+        return NULL;
+    }
+
+    return to_accel_res(res);
+}
+
 static int accel_get_drm_fd(void *opaque)
 {
     VirtIOGPU *g = opaque;
@@ -268,7 +292,7 @@ accel_cmd_resource_create_blob(VirtIOGPU *g,
         return;
     }
 
-    res = g_new0(struct virtio_gpu_simple_resource, 1);
+    res = &((struct accel_resource *)g_new0(struct accel_resource, 1))->base;
     res->resource_id = cblob.resource_id;
     res->blob_size = cblob.size;
 
@@ -320,11 +344,153 @@ cleanup_mapping:
     return;
 }
 
+/*
+ * Tear down a blob's host mapping. Disabling and removing the MemoryRegion are
+ * batched into one memory transaction, so a single transaction commit drops the
+ * KVM memslot (one EPT/NPT flush instead of two). The commit still completes
+ * before vaccel_resource_unmap() munmaps the backing, so a concurrent vCPU can
+ * no longer reach it once the backing is freed. Returns the
+ * vaccel_resource_unmap() result.
+ */
+static int accel_resource_unmap_region(VirtIOGPU *g,
+                                       struct accel_resource *vres)
+{
+    VirtIOGPUBase *b = VIRTIO_GPU_BASE(g);
+    MemoryRegion *mr = vres->region;
+
+    memory_region_transaction_begin();
+    memory_region_set_enabled(mr, false);
+    memory_region_del_subregion(&b->hostmem, mr);
+    memory_region_transaction_commit();
+    object_unparent(OBJECT(mr));
+    vres->region = NULL;
+
+    return vaccel_resource_unmap(g, vres->base.resource_id);
+}
+
+static void
+accel_cmd_resource_map_blob(VirtIOGPU *g, struct virtio_gpu_ctrl_command *cmd)
+{
+    struct virtio_gpu_resource_map_blob mblob;
+    struct accel_resource *vres;
+    MemoryRegion *mr;
+    int ret;
+    void *data;
+    uint64_t size;
+    struct virtio_gpu_resp_map_info resp;
+    VirtIOGPUBase *b = VIRTIO_GPU_BASE(g);
+
+    VIRTIO_GPU_FILL_CMD(mblob);
+    virtio_gpu_map_blob_bswap(&mblob);
+
+    if (mblob.resource_id == 0) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource id 0 is not allowed\n",
+                      __func__);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    if (!virtio_gpu_hostmem_enabled(b->conf)) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: hostmem disabled\n", __func__);
+        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+        return;
+    }
+
+    vres = accel_find_resource(g, mblob.resource_id);
+    if (!vres) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource does not exist %d\n",
+                      __func__, mblob.resource_id);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+    if (vres->region) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource already mapped %d\n",
+                      __func__, mblob.resource_id);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    ret = vaccel_resource_map(g, vres->base.resource_id, &data, &size);
+    if (ret) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource map error: %s\n",
+                      __func__, strerror(-ret));
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    if (size > b->conf.hostmem || mblob.offset > b->conf.hostmem - size) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: map offset 0x%" PRIx64 " size 0x%" PRIx64
+                      " exceeds hostmem window 0x%" PRIx64 "\n",
+                      __func__, mblob.offset, size, b->conf.hostmem);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        vaccel_resource_unmap(g, vres->base.resource_id);
+        return;
+    }
+
+    vres->region = MEMORY_REGION(object_new(TYPE_MEMORY_REGION));
+    mr = vres->region;
+
+    memory_region_init_ram_ptr(mr, OBJECT(mr), "blob", size, data);
+    memory_region_add_subregion(&b->hostmem, mblob.offset, mr);
+
+    memset(&resp, 0, sizeof(resp));
+    resp.hdr.type = VIRTIO_GPU_RESP_OK_MAP_INFO;
+    vaccel_resource_get_map_info(g, mblob.resource_id, &resp.map_info);
+    trace_virtio_accel_cmd_resource_map_blob(mblob.resource_id, mblob.offset,
+                                             size);
+    virtio_gpu_ctrl_response(g, cmd, &resp.hdr, sizeof(resp));
+}
+
+static void
+accel_cmd_resource_unmap_blob(VirtIOGPU *g,
+                              struct virtio_gpu_ctrl_command *cmd)
+{
+    struct accel_resource *vres;
+    struct virtio_gpu_resource_unmap_blob ublob;
+    int ret;
+
+    VIRTIO_GPU_FILL_CMD(ublob);
+    virtio_gpu_unmap_blob_bswap(&ublob);
+
+    if (ublob.resource_id == 0) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource id 0 is not allowed\n",
+                      __func__);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    vres = accel_find_resource(g, ublob.resource_id);
+    if (!vres) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource does not exist %d\n",
+                      __func__, ublob.resource_id);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    if (!vres->region) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource already unmapped %d\n",
+                      __func__, ublob.resource_id);
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        return;
+    }
+
+    trace_virtio_accel_cmd_resource_unmap_blob(vres->base.resource_id);
+    ret = accel_resource_unmap_region(g, vres);
+    if (ret) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: resource unmap error: %s\n",
+                      __func__, strerror(-ret));
+        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+        return;
+    }
+}
+
 static void accel_cmd_resource_unref(VirtIOGPU *g,
                    struct virtio_gpu_ctrl_command *cmd)
 {
     struct virtio_gpu_resource_unref unref;
     struct virtio_gpu_simple_resource *res;
+    struct accel_resource *vres;
     struct iovec *res_iovs = NULL;
     uint32_t num_iovs = 0;
 
@@ -339,6 +505,17 @@ static void accel_cmd_resource_unref(VirtIOGPU *g,
         return;
     }
 
+    /*
+     * Do not trust the guest to unmap before unref: a still-mapped blob leaves
+     * a MemoryRegion in the hostmem window backed by memory that the destroy
+     * below frees, which the guest could then reach through its BAR. Tear the
+     * mapping down first.
+     */
+    vres = to_accel_res(res);
+    if (vres->region) {
+        accel_resource_unmap_region(g, vres);
+    }
+
     vaccel_detach_resource_blob(g, unref.resource_id,
                                        &res_iovs,
                                        &num_iovs);
@@ -426,6 +603,12 @@ virtio_accel_process_cmd(VirtIOGPU *g,
     case VIRTIO_GPU_CMD_RESOURCE_CREATE_BLOB:
         accel_cmd_resource_create_blob(g, cmd);
         break;
+    case VIRTIO_GPU_CMD_RESOURCE_MAP_BLOB:
+        accel_cmd_resource_map_blob(g, cmd);
+        break;
+    case VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB:
+        accel_cmd_resource_unmap_blob(g, cmd);
+        break;
     case VIRTIO_GPU_CMD_CTX_ATTACH_RESOURCE:
         break;
     case VIRTIO_GPU_CMD_CTX_DETACH_RESOURCE:
-- 
2.53.0


