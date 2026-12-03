Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B89606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z+eIQuiM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvsI-0002dw-J5; Wed, 02 Dec 2026 20:44:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvsA-0002cG-59
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:35 -0500
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvs7-0003UP-Po
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jnERZH+hLkYd8R+AeM24Z3t+i78PKCgA2nOAqlxfQrxXmEBW8bzB4cluxI/LCRKceBJTaasjffZRST+0LUKD1NOrbUfqyAWKgvCuiSN5zt8sa/gnURjZSnm3lRKBdFrZLoRd5yfdnNGRTjQ+f4LgBNdMi+LXXionIYmbtDBhEbLDtIBXT8s/nBkrTndLMUAx2A7FvWf5Er6IwcMz9vuVeNxEyKg1z5cD+x/NwvdJ91w3hy2/ZawlY8ISIhjdEbAYkuly8RRsHejtA+/blU4P9o/tMAzWXiwzdbuJLuZiZz/cVs54G7CUj4cpIH4bInKIGdGjr5MI6xuRzCQhXAIvFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBKL5j8CwpR6Sa7iyIffe9ORsa3EdnsKnPkOTAYM8bs=;
 b=rhF0Nxb3U/qPwuceh+uwCw7C64O/6HauAf7Xqh9LJZMHhFRjLkm/2CaN2l5v3WXHi+iWuUA68Ftc746hrL2RBl2GN5ZGHTVvTEsLxCGF/ifvtPWSnWVwd1Bpf9uBGMQbZhjun1Zjh0h6v0yAi5nkViWlcN3oROLWvaym0QIPuS7Ngn1T8iFLp0rngIhjzZ4IMy7p3V9yY7EkY57Z9oPnfPi67lRQvq7IRfHP0jR0cOqUvm1ai/OSfhoZFE51hZ0OGu6WBkzipp9kh8qOTRZ57MLlSEeq9LL3C22yinh6znyz2tSDqveD8fuhZyWQAvjViDaL9YO+Ogd5O1tNKg0rdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBKL5j8CwpR6Sa7iyIffe9ORsa3EdnsKnPkOTAYM8bs=;
 b=Z+eIQuiMtE+mfhXAAhmWibYuLQNTQhZ3p6ZjIIX3NrFvsn/xciLd/5J/fD7b7aOKhUuCLDHG/D7Ui13vWLpjQJwIWfJQif/s0jI+aDwlkasiU7kqAHk3NziffxLSA2Eo6NRccT0BAq/u+T2p3x8JI4uYSqe0BA7x9n/e6c79RcI=
Received: from SJ0PR03CA0051.namprd03.prod.outlook.com (2603:10b6:a03:33e::26)
 by SJ0PR12MB7033.namprd12.prod.outlook.com (2603:10b6:a03:448::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 01:44:25 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:33e:cafe::2a) by SJ0PR03CA0051.outlook.office365.com
 (2603:10b6:a03:33e::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Thu, 3
 Dec 2026 01:44:25 +0000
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
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 01:44:24 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 19:44:21 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v8 2/5] virtio-gpu: Add ROCm capability support
Date: Thu, 3 Dec 2026 09:43:49 +0800
Message-ID: <20261203014352.1792475-3-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|SJ0PR12MB7033:EE_
X-MS-Office365-Filtering-Correlation-Id: 6609fdbd-1c16-4e03-0343-08df50def608
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0hPdzGbIpJGD1FiMOEmNgVxkAirfQobpWvHdKVeb2PSqtUfagyiugdiSEobS+IoUvPHShR6uiPYkxL5oN7YwyPR5I5AFCmm8k3YJCC0/irnBPerijxtbnGf0vKRzUkc/jKGSYOoEqJydfc/GlzxpgkfBPflxxfgAzD5Qic9fDJ2ZJBAmEg3F1DEArp6ut4DlkVrwEeIAlUAIiM/nxsIoHBInaSZqZxcDvuP+OEgSEZG2xTVAWMfQXACbFkgSvN7iBPipAeV64gwWZHH2qvimEohPm1n5pMtMOWyM5mX8375+IUa2eAxjbNhrS2ApvCW2HDV5C8y88if9MEAjoTn/Ha7s6j8F64xrsFhadt2AbTn6tcBZIQbY6pfJsBqUNhgAgCPmUM3dshmo6tyuiSnJUEKWudNNra8Q4tj+vb+H28P5QY2Mgr5cAGdQOsVFYfvklD5uFi7RjRtJfJV2BWXj2IOxxG0i/ZW94OqFjwUj+e0hNwsjMivz5fHJrPM42WMj14rqHVAWKkUhqaRZlpeW++TxjjdcTuZI5lamB7Pjn5/A9FYp5jHnR1SmaByo0oUFX/CBfGN8exGKsSbAyJsfkIylXDNXDvAw68G9QlUUh+9LaWaro1qP3yojbzYktuHJj/gF3hkX7KcTrr7a0zs7S/CKteO/ija3K3T19O+r+LqnOP2e3yye4PRNDlj9+TvbN4QrjoTd6DuBnyNBNblY9w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q8waCrLYPpMFwegv33p8y+q14pKIHz6y6EnqkHwi/TUFVAiTuFk8A3qweq1A5igy8i0pc9Pi72Uxn7kfxGQ3fI+JX/gX8KxoZ5KZrAIJiQxBSv5nJE07L3kQ4w6gzoLncdXcDhVv8yv5cG9EjE4yBkDl9KDU/PEbu7hEn+759nNvD7YjGRyeMNvRkFb+vZ0GnROWOPxrlkoP9kVxWa3g6mMVwVGv4UT/5ntiK5pm5V4enuZx34aIKw+vdhBjgnu/tNrg5b483pWXB06li8djF5BYgG4DxELR2fLXpruAXaDCWOtjDCTSoNzECS5JyyaQ+2DA3hhpJjt+J+LACF4wi9K+LB0XOpPV3oagrliaXiZnK3XKsJ584nF18G5d1fCTmFcI0hT0NKFsEUfk8mbOM6Qiu80IkcWXnawb84fBb5PcKfWQ2PaUqXthkJ5QAKpV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:44:24.9492 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6609fdbd-1c16-4e03-0343-08df50def608
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7033
Received-SPF: pass client-ip=2a01:111:f403:c105::7;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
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

Add support for ROCm (Radeon Open Compute) capability in virtio-gpu.
This enables GPU compute workloads using AMD's ROCm platform through the
virtio-gpu interface.

Changes include:
- Add "rocm" property to virtio-gpu-gl device
- Define VIRTIO_GPU_FLAG_ROCM_ENABLED flag
- Enable VIRGL_RENDERER_USE_ROCM flag when ROCm is enabled
- Add virtio_gpu_rocm_enabled() helper macro

This allows guests to detect and utilize ROCm capabilities through the
virtio-gpu device when the feature is enabled.

Reviewed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 hw/display/virtio-gpu-gl.c     |  2 ++
 hw/display/virtio-gpu-virgl.c  | 17 +++++++++++++++++
 include/hw/virtio/virtio-gpu.h |  3 +++
 3 files changed, 22 insertions(+)

diff --git a/hw/display/virtio-gpu-gl.c b/hw/display/virtio-gpu-gl.c
index 2b7a41c4664..d1f11a5bb92 100644
--- a/hw/display/virtio-gpu-gl.c
+++ b/hw/display/virtio-gpu-gl.c
@@ -170,6 +170,8 @@ static const Property virtio_gpu_gl_properties[] = {
                     VIRTIO_GPU_FLAG_VENUS_ENABLED, false),
     DEFINE_PROP_BIT("drm_native_context", VirtIOGPU, parent_obj.conf.flags,
                     VIRTIO_GPU_FLAG_DRM_ENABLED, false),
+    DEFINE_PROP_BIT("rocm", VirtIOGPU, parent_obj.conf.flags,
+                    VIRTIO_GPU_FLAG_ROCM_ENABLED, false),
 };
 
 static void virtio_gpu_gl_device_unrealize(DeviceState *qdev)
diff --git a/hw/display/virtio-gpu-virgl.c b/hw/display/virtio-gpu-virgl.c
index f71f287d948..f3512337d05 100644
--- a/hw/display/virtio-gpu-virgl.c
+++ b/hw/display/virtio-gpu-virgl.c
@@ -1514,6 +1514,14 @@ static int virtio_gpu_virgl_init(VirtIOGPU *g)
             return -EINVAL;
         }
     }
+    if (virtio_gpu_rocm_enabled(g->parent_obj.conf)) {
+#ifdef VIRGL_RENDERER_USE_ROCM
+        flags |= VIRGL_RENDERER_USE_ROCM;
+#else
+        error_report("rocm requires a ROCm-enabled virglrenderer");
+        return -EINVAL;
+#endif
+    }
 #endif
 
     ret = virgl_renderer_init(g, flags, &virtio_gpu_3d_cbs);
@@ -1615,5 +1623,14 @@ GArray *virtio_gpu_virgl_get_capsets(VirtIOGPU *g)
         }
     }
 
+    if (virtio_gpu_rocm_enabled(g->parent_obj.conf)) {
+        virgl_renderer_get_cap_set(VIRTIO_GPU_CAPSET_ROCM,
+                                   &capset_max_ver,
+                                   &capset_max_size);
+        if (capset_max_size) {
+            virtio_gpu_virgl_add_capset(capset_ids, VIRTIO_GPU_CAPSET_ROCM);
+        }
+    }
+
     return capset_ids;
 }
diff --git a/include/hw/virtio/virtio-gpu.h b/include/hw/virtio/virtio-gpu.h
index 631dfc63a4d..3c5119ce0e4 100644
--- a/include/hw/virtio/virtio-gpu.h
+++ b/include/hw/virtio/virtio-gpu.h
@@ -112,6 +112,7 @@ enum virtio_gpu_base_conf_flags {
     VIRTIO_GPU_FLAG_VENUS_ENABLED,
     VIRTIO_GPU_FLAG_RESOURCE_UUID_ENABLED,
     VIRTIO_GPU_FLAG_DRM_ENABLED,
+    VIRTIO_GPU_FLAG_ROCM_ENABLED,
 };
 
 #define virtio_gpu_virgl_enabled(_cfg) \
@@ -136,6 +137,8 @@ enum virtio_gpu_base_conf_flags {
     (_cfg.flags & (1 << VIRTIO_GPU_FLAG_VENUS_ENABLED))
 #define virtio_gpu_drm_enabled(_cfg) \
     (_cfg.flags & (1 << VIRTIO_GPU_FLAG_DRM_ENABLED))
+#define virtio_gpu_rocm_enabled(_cfg) \
+    (_cfg.flags & (1 << VIRTIO_GPU_FLAG_ROCM_ENABLED))
 
 struct virtio_gpu_base_conf {
     uint32_t max_outputs;
-- 
2.34.1


