Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2DF606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XIHVBX6L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvsf-0002kx-GC; Wed, 02 Dec 2026 20:45:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvsI-0002dy-D3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:42 -0500
Received: from mail-westusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c001::5] helo=BYAPR05CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvsF-0003p4-5W
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:42 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lng8CCmjtWJb45Br96NKj6WVrGfqGMsN+dsRaOsqfArhLMJHzzqbRPVC3ZRnWkni4VHPaSenJ7KFpOKhJoWQrsqkv9g2ccH+jURmd7WJAOJHUkOuCUng9yOXyW61lpRkqp+nYgUhEXJiS7zRU41nsBZp7AaRlIocdYdvQeJ0a1Q8TV8t+s8Ob7i/j7p8yBsJVS0lBWcQVeMvaA+/8tC/GE3UH0j2at/m5qiNh6+Avncr7bVmU8dIPB5LYeJDeJ4gmMp1fqPnOqGphNMIzD6ga4fi5c7qJIIs3yv5cArYFtiZymJad8X5+hnsB4ICTTz95sjFOt21v+z/Ok/rJ2+RhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oUo/HvCyiTbLcjAnKbEfzs7t+/ZwRc9ViPqWkeabQIo=;
 b=Ts0ES5kSk/GDp8hKfjhDYa3SwpsRro4fSz8bi66xYAPFuZzYzXRn43aQjlbZ+ze9vKxn2EfEcq9A/nXnuesIr+3QTe3xkpxhnfaB9O2uojMTEd2HbOUdGXUsh0dvzm73bVlbVVQCCynnxcPYI4W3YDkH2RKK/6kurNRWEzI6X0kmKFIxcGO6Z9ZCWhPXrvb9kpSkckq2P2P46GD/RF1qdkIrS9Zo2zptWeqZkvtEUkcn1IOqpBk9x4VlmqS3PLYKDNTClQCm6+KhxOpB24PZa3SC0JfdJk5XGYhRWFvmMCdZDpuQrd5FqHnMSjn0Mvij7vhyUpBlCQFSh+Ce4VnWDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oUo/HvCyiTbLcjAnKbEfzs7t+/ZwRc9ViPqWkeabQIo=;
 b=XIHVBX6LRdzjQxttIJ9wqktngAjWzcwUHwGWv/yKLqrI/cZRlHz7Es/WLBrIic6OGvLGZk4DEVFxsc461GLFTdIxL9bOnUpWlYaKkaFa6HcC62e0+zdaglbw4ARDqZGkTAACAHEK1fmUtQzRScHsJx+6l7HV0HnA1pLW/B5NcV0=
Received: from SJ0PR03CA0053.namprd03.prod.outlook.com (2603:10b6:a03:33e::28)
 by MW4PR12MB6949.namprd12.prod.outlook.com (2603:10b6:303:208::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 01:44:33 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:33e:cafe::3e) by SJ0PR03CA0053.outlook.office365.com
 (2603:10b6:a03:33e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Thu, 3
 Dec 2026 01:44:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 01:44:32 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 19:44:29 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v8 5/5] virtio-gpu: advertise readonly blobs
Date: Thu, 3 Dec 2026 09:43:52 +0800
Message-ID: <20261203014352.1792475-6-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203014352.1792475-1-honghuan@amd.com>
References: <20261203014352.1792475-1-honghuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|MW4PR12MB6949:EE_
X-MS-Office365-Filtering-Correlation-Id: 00025db9-a6b7-4e4b-7422-08df50defa88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009221227099003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: kG24qdDm6WsIBAsyJV18WDhR/6HC+838ZxxFIQUDehOoyppeSE30YXJ9BwnkYzceLyyaNoQW153sXIwmvyrRPnqwSkpvK1DIKmzBEPOs9sVCnHWGpC8nJ3dKMt7HQS6dcDqhmKBfhNUoJRNWeFcmrPkntjJaQV1s9jQUw0Qk9RZFZmdhCJ9DJLoTeopMGiSIyoNdnTfe4qnK3ri2UYDHrSofUyG9llJ1NnRG0ILFia5yWNaKJ/JTF2/Ikq9vwcoyAi2ksDlDR9m+nwSfW0vMcV6W2T9b54edcAZlbxVjKR/I4FjrFmodgHBeDeTdDCFgaI3mvaMO/z4eeHqfHQyke6x9nrDkWvfc1UzID20YF0t4frvOCgKi3lJKJfqZMznYlYAVHnCQOEoRYynrG1as+hwxr7uJwOJIIUnHUddiG4rZOOr9LOTFTnag9tW0prH72vGDQNb9Qu3Cy20uWNAAh2nXzkDv6vGD9M9aMieXMJKjSM1Uzqf3PzPS4lrrv82uhZVzxH7O2oXr0OfF2fcWFQ1XgDhR8vdQgCTw66FDyx8lWYVNRSflVejkaGsZSXH5jVnq1By7AMpATveQSzuiPtFjglU7Ds3ZfN9upbj3nzSFho2lhG0vg9DUykljzlAyp9WWNCsvFI5OwkcvRqF3ghp2DKyNHRvxb0txjV41b+dmH/66ofu5eMyzwXBL5l35CacysD66LfGCN7wb+uohDQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: f+GNkjAgbMR8+mt6l6K8BDJvgs0M6aQGXJUJFveJCiTf7GGgF4CgQ2Rrs042yO0iFoVin01N/SNEEq3ZWy08x3Ot6OGB7oDodXA374xQdJSKjUYQw6JvwsSHm69ncg3rmDkH94BHD2GkGQy8WxToWmwFeomKqRAFwVZt8HxnpQl2dA4TwL5sJNdFO/5XjLQtiHVuv5QXPJemn/diPaBcaeKd9Swk/xkV+yowYmmbXOg7qAKbtTcXq+BABxKWz1gKugoOK31qQZoVlfMdKyIkyKfVKPdqFmFi24YyXv4kiS/+lYQE7kICUTvpJGJgSW5NlJotoLWpe+KgMw+uqzUaKcEpihMrhXkptmCF1gKUxazdw/N43HxQa+p2bRhHszwUs0oxWYJmNMXqD2V469gjQe7Bgw6DKPBNA/WzBNJHCFSxHpwM6+SueB3sBNPABtEV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:44:32.4774 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00025db9-a6b7-4e4b-7422-08df50defa88
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6949
Received-SPF: pass client-ip=2a01:111:f403:c001::5;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BYAPR05CU005.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Advertise VIRTIO_GPU_F_BLOB_READONLY whenever blob resources are
enabled. The flag is generic: VIRTIO_GPU_BLOB_FLAG_USE_READONLY is
passed to the renderer with the other blob flags, and each context type
decides how to honour it.

Reject a CREATE_BLOB request that sets the flag without negotiating the
feature in the 2D, virgl and rutabaga backends.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 hw/display/virtio-gpu-base.c     | 1 +
 hw/display/virtio-gpu-rutabaga.c | 7 +++++++
 hw/display/virtio-gpu-virgl.c    | 7 +++++++
 hw/display/virtio-gpu.c          | 7 +++++++
 4 files changed, 22 insertions(+)

diff --git a/hw/display/virtio-gpu-base.c b/hw/display/virtio-gpu-base.c
index 270fbaae102..f699648b9d5 100644
--- a/hw/display/virtio-gpu-base.c
+++ b/hw/display/virtio-gpu-base.c
@@ -269,6 +269,7 @@ virtio_gpu_base_get_features(VirtIODevice *vdev, uint64_t features,
     }
     if (virtio_gpu_blob_enabled(g->conf)) {
         features |= (1 << VIRTIO_GPU_F_RESOURCE_BLOB);
+        features |= (1 << VIRTIO_GPU_F_BLOB_READONLY);
     }
     if (virtio_gpu_context_init_enabled(g->conf)) {
         features |= (1 << VIRTIO_GPU_F_CONTEXT_INIT);
diff --git a/hw/display/virtio-gpu-rutabaga.c b/hw/display/virtio-gpu-rutabaga.c
index 1312a67d701..3cff87e25b8 100644
--- a/hw/display/virtio-gpu-rutabaga.c
+++ b/hw/display/virtio-gpu-rutabaga.c
@@ -633,6 +633,13 @@ rutabaga_cmd_resource_create_blob(VirtIOGPU *g,
     VIRTIO_GPU_FILL_CMD(cblob);
     trace_virtio_gpu_cmd_res_create_blob(cblob.resource_id, cblob.size);
 
+    if ((cblob.blob_flags & VIRTIO_GPU_BLOB_FLAG_USE_READONLY) &&
+        !virtio_vdev_has_feature(VIRTIO_DEVICE(g),
+                                VIRTIO_GPU_F_BLOB_READONLY)) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        return;
+    }
+
     CHECK(cblob.resource_id != 0, cmd);
 
     res = virtio_gpu_simple_resource_new_blob(cblob.resource_id, cblob.size);
diff --git a/hw/display/virtio-gpu-virgl.c b/hw/display/virtio-gpu-virgl.c
index f3512337d05..be38fc59cf2 100644
--- a/hw/display/virtio-gpu-virgl.c
+++ b/hw/display/virtio-gpu-virgl.c
@@ -866,6 +866,13 @@ static void virgl_cmd_resource_create_blob(VirtIOGPU *g,
     virtio_gpu_create_blob_bswap(&cblob);
     trace_virtio_gpu_cmd_res_create_blob(cblob.resource_id, cblob.size);
 
+    if ((cblob.blob_flags & VIRTIO_GPU_BLOB_FLAG_USE_READONLY) &&
+        !virtio_vdev_has_feature(VIRTIO_DEVICE(g),
+                                VIRTIO_GPU_F_BLOB_READONLY)) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        return;
+    }
+
     if (cblob.resource_id == 0) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: resource id 0 is not allowed\n",
                       __func__);
diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
index 79968dcf12f..4e05f1305e5 100644
--- a/hw/display/virtio-gpu.c
+++ b/hw/display/virtio-gpu.c
@@ -368,6 +368,13 @@ static void virtio_gpu_resource_create_blob(VirtIOGPU *g,
     virtio_gpu_create_blob_bswap(&cblob);
     trace_virtio_gpu_cmd_res_create_blob(cblob.resource_id, cblob.size);
 
+    if ((cblob.blob_flags & VIRTIO_GPU_BLOB_FLAG_USE_READONLY) &&
+        !virtio_vdev_has_feature(VIRTIO_DEVICE(g),
+                                VIRTIO_GPU_F_BLOB_READONLY)) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        return;
+    }
+
     if (cblob.resource_id == 0) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: resource id 0 is not allowed\n",
                       __func__);
-- 
2.34.1


