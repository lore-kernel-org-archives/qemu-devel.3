Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECC9606A320
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0Rner+UA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7HK-00032H-0o; Tue, 08 Dec 2026 21:19:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HH-000322-B3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:31 -0500
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HE-000629-Fc
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b0dQi67eBV6FPRPKJfo0K4yS93AdhBFz9pDeHk8Y1l9GPZcFTM4OIEbB1UJyyZ4WDyH26APE5MW7J/wkOzt1jHpLYgcnSbez/RxdHvXT36o71FWIAlHKHMnfxb4/7WFgL0j9JCvrIzi9oPaokraiDa4l5qyiMEthCh7R0MfcWX8BWC9OHBDlFcsT/24DVlSuQAACcvRXkCv5FIVKn77THuiL83vE4mGTtB6a7oKUp3/o3NzCy7QpRMp/jrYD/CZxsGSE7h1Vqu1/eAwD/Dqsv+bmhpf/63Jo0h3l0Wty5VaViSKQQVAH+32yFGekNt2CLdYeOU5mPR0Xek1Sf4/ztA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBKL5j8CwpR6Sa7iyIffe9ORsa3EdnsKnPkOTAYM8bs=;
 b=fLGdyo6JIkCCyMmLEQA9r20XT4tjor362xFJS65b35Ukc1kri6zaklpg2+Hyo/Cj4yspMOfH0GV7FBIeVTCfAuV5YQ3TGx3lJXzQZoD917m/FILnljG/B5fbqxL+UBHGvzfnzoUd7A7ol/v+tivJS4Bdc+MM2RydAWYnFTW+qIQqG1F8Y5SiC0Zac30Lmfh8TH7kstlUyys+3jI6jhScgMBST4V9Ld0AoOIcr1ZbL/FTMnscUu3pjk7XvZ/Ste8TWNct0BVSaqyE96JuhpH2wg0xP/UQmIT/+l4wFRoNysbyyYxCp2iqhu7fhxmQBph+Nrm8csRJQghCA7JY/3ueuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBKL5j8CwpR6Sa7iyIffe9ORsa3EdnsKnPkOTAYM8bs=;
 b=0Rner+UAlPaox/nd1JBO4YKCTU6ksJ/2Cgp+W+J7FAFmUCWf7gM5RzHZX4qXsZCAKGV9TkT8grMx1OesvnWK0zl95lhDNLZCSwzW8RR1t2iOkWO8an0qsbmwC8pZ2uT/Jtj9r5rd3UxkNBLQuwqVZpSxa/m7zbaTi0jSNQOK/n4=
Received: from CY8PR12CA0042.namprd12.prod.outlook.com (2603:10b6:930:49::21)
 by IA1PR12MB7664.namprd12.prod.outlook.com (2603:10b6:208:423::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:19:23 +0000
Received: from CY5PEPF00000E83.namprd05.prod.outlook.com
 (2603:10b6:930:49:cafe::84) by CY8PR12CA0042.outlook.office365.com
 (2603:10b6:930:49::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E83.mail.protection.outlook.com (10.167.247.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:22 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:20 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 2/5] virtio-gpu: Add ROCm capability support
Date: Wed, 9 Dec 2026 10:18:58 +0800
Message-ID: <20261209021901.2040375-3-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209021901.2040375-1-honghuan@amd.com>
References: <20261209021901.2040375-1-honghuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E83:EE_|IA1PR12MB7664:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f01b0c7-b288-4318-4175-08df559ad6c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: LcWB589g9k1Ca4Vlc77TByuf6HlmtH/wjZgR1MT8zGOdkBSQVMdTxRqi7QUJaTcgVx+DyTaKI7ZTVWP7eREwp7RYB55DEZmoyUi76MZgW8xM4fl6tTs0Y+0Quq+wmEiTZSdeb/LK9w9CyhGxPnNDQeI37rs6+5TWHtP6BVsd+A7HxApcFn+tU1Tbv3Jjk9L01ZNtosbCPZBoCZnfVc7QuiUVfRQUvPXpvDGP21lykUdAKy2lWhG5NhvqY1j9xb9lAraBILct/MOTJVCUvSJYPFw7nxdIWiLXKINX1tHDTXmxHhMImCGFAVm4XjAKG7L8gyggX5D0oRbZrdXTlQjnLFBXE0ng874Au9wbeKKOQjaep9fLW/xBqIF0aiLb7uBJKDidUVvnZ578S2TeiGgq3+CeQqlMZn4z3/akNQD4Cek3nVhTllVWUqtnJHffn/46Bw1MPp/vMpf4g3sd6ODin1jQBHmy8lzT/yniVNKyHfI6sq90DexoRqWhidR3eQw/Ndt95kyinckO5SSOPs4NP6XQ6nKQdsKh43n31oEiSyACGzOWewtCiNqNA4iuhmV4NBnIti4ZXVv56PUtajMTURiRftjeFJlSNrJHd41ACSY/4KVPFwkfa46TIzzFah+xRu3czCvG/47wQ1OvDPoBDa1prlZPukE727CZjstA8hk17I0BpfaciNutuuuZ0f/1TD0J019Iiin/ArCT0mgazw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: riTsHozRmY8wTQq0nXJZXiSjU/ZgtCWhJppGXCk78pXBM+Bje0yO+2MW2xMsUg+SI1PiX+RlcDfcIHNs4pt7mP7KroCjp3O48ZeonOPt28Ywjn5bjzLL+XIcbJX32Z3jvBv3PESbBJkgzXYWHwkXW6MT5SGAiCFHJo7QaZBzJwYg5JEpzOVGSNqUtO/SI954qtNXGBf0zvtE1diNkumbOtc+N79FFA7OtWLL5EbUAi/GSZgEEgSxJ00xdfQ4qJVvX1gU8v1TXq0hcsJRUF4lsnL3j99nEkhSijvgowjo9lKmPdlvAeeE6EqQuDt9CU0doqkChmoC8MyB692VMF7CBthKfKkTM7cwHIwYrNjIfmLIHw5/Ky4sCH5vnEt0btnfBe9ZY5tJbRG+sA43WtCVURxYo4oO6jRqcrWWNtggaa8e6nRSfir2a/Xz9x8Wy2ov
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:22.5580 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f01b0c7-b288-4318-4175-08df559ad6c1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E83.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7664
Received-SPF: pass client-ip=2a01:111:f403:c110::3;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BN8PR05CU002.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


