Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1032606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FYU5PB8d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7I7-0003J7-F2; Tue, 08 Dec 2026 21:20:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HP-00032z-C5
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:40 -0500
Received: from mail-northcentralusazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c105::5] helo=CH5PR02CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HL-0006we-Uj
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=asMeDl+JSE2udP1n9sIE5JTbCBXgn4nbmBoDq63NFF9qwaQ87YaKqYj56rvT193KDDsTs6xm4mAeodauIm1+0keHXpXttRpUivu7iVDvNJsYMexwcT8anEeAOydcmdg4TBLXz4RFOgyWJF/sCmTrP34sOpMBFbm7myz7nG0cm7/rKCtX35ejg3RGWIFgRdxhN+ohtHHa71Utpy2f3KVsh3n5bwaxpYeJsEgLYdNugMVghFt8Bnp2DVLwjpWAMBpcOOm11HJVs8qyLYI5CTSWqIngRY3EWgd4kReOKuRD2tuZehOp/819sUz0rVEma0Bfoui5bt8oMhswxBEswooSng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bUE3+p094kPju1bre4/i/6VdpSeAZPX9trELL/Xkmys=;
 b=Sxuf1VR8uMggxN6KilbAduPlXvHYdHfVzhKPjhtJCxiM9e3+y7L65+LGBsj3b+ZD7Ovbi2Jnsr3Q7LBhjU7amys0Oubs0Q6k0NAS8S+mV76ORV48y7gfKUjvcwxqbFzTCnCiR3KmRXKCzd7wXKRW5UqpltT8GoAodNqsNkz3iWc+Qq+3gImGx2RfK6JxCeTgHFIUAltuhHil0gxWmUSzZqaLd7DhdQiRwiO6eOG10/uNLGNrUNVrZSWCI0Pod5eyp7N+pMhLNm1Fy5rwAmzRHwjoZCyQhkugi2GSimpJxJzMoVDMddEGch901BjjpJpHa4zmoNC9yXW8QDNRYIHlUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUE3+p094kPju1bre4/i/6VdpSeAZPX9trELL/Xkmys=;
 b=FYU5PB8dvlqueF7QzVnTgy/r+LL57Fyk3zauBcRw+yXtvCtXJ4OXPmSeo7pOIEexSgriuXKeVNcjvXejPqwfv8w5WDMCt2Oza5uetrE51oa7AgpydDq1RCaLyFHbaZ4Mg5zP5JFcCldBddcQr/VEDjJMdeLULMDeVXNLhdTxlkw=
Received: from CY8PR10CA0024.namprd10.prod.outlook.com (2603:10b6:930:4f::18)
 by DM4PR12MB6374.namprd12.prod.outlook.com (2603:10b6:8:a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:19:28 +0000
Received: from CY5PEPF00000E84.namprd05.prod.outlook.com
 (2603:10b6:930:4f:cafe::19) by CY8PR10CA0024.outlook.office365.com
 (2603:10b6:930:4f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E84.mail.protection.outlook.com (10.167.247.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:27 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:25 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 4/5] virtio-gpu: advertise readonly blobs
Date: Wed, 9 Dec 2026 10:19:00 +0800
Message-ID: <20261209021901.2040375-5-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E84:EE_|DM4PR12MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: c68f28fd-5793-4036-ba72-08df559ad9f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|5023799004|11063799006|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: OAoI0wIyXc4wH8cyWVsFaVubNTztXmyKo57tF25TPwAZ2E9Z8askLZ1sQ9+nkzhBzlC1AQSJcaKVu54MTwyZYGIAHCDvlus+gNewIfkwdcdUKVBfUB6HzXZAR7Xnsr8pbhTb5dQ/cYO/YZrfRV3McApNw8WkQ1h16OmNTtAlik1MCoULjA/RJwiIDLG1cSqALSbb866XCIXU6YZrl0VoCK4Z374KqI4U5oP8T5Oywol1WlZ4unNtyuhOq1z9/K8Uorg84VK18kUXRHFOkZdf6an3CoN5Yj2tPlneduxKSSvgrR7i/QtuB2ObrWTJ39Ph+1s67qjlcAW29vbZFoVfF0mwP2XH9J12rnUN/Y8DUUCYUstC2uKd/yCJ90cwCsXRMY2Cn6bjyo3nwPaGSpHvl/zxwiQt13DLiihE9yPVY0vv+rv1+kIIZWu+jsn/icd2lGK3kx4b7bMrVQSiL+/t0Cw3d8dYfaYh/oWVLEFaCOvgiQk70615R6V13dEaR1XqBZp0ZpfXbPFSWc4FP3DYzzdYTCAL9NiyBcC/eLOZkPLEiuVcuBrEzYnjI8lmSxAdbV2CH+5bbFNXZEYSxX3FXQqJ5Z/mV838TEXfUL37xIqMhYGcsUh8F5tEOba0JSA5A30hzLqtomMuLc9U3CPDKVzv20n8LI/bi/iRb+7CL1ZIm7dVbxaiIugcPQTS6P58rJO13wR+Ga1UHF+cTGlTSQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(5023799004)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261009221227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: crXAAaaXyVafqXlT0HFEwbHA3+2ZbtWmpWDZ1eZBxOu2387AttMakvxYoaYpyoD5nWjoSADYzR1Y157ZIlgVGjTYTccwDyTbiZDIBju/1E6CctQP7z/5TvFVMPlLrJb36rSc+OZMmEn+CZIPhHY2itAOU0x/qD8flks2kmhen2oSU+M3ZayUSqi0tlTbl9kn2nYjBu5PJ9h/ZrdVA5S3R2jadVtNNI6bAbsdh/mq64qJ/fhnh07mSQRpiKY9bPznMhQeN5suG/rrNLKxFb8ZZcJH5KKZeV6eeZEosnpq8gVYg80ywNU06OdwgcyBpXv1msn2tJA0bP8XgGLCVRoQql7KJDWLHI35i1aRuGxID+LGHlrV520/Hs7RBGAnG/ZVoPyWwxXw2WolxhDtfav6tLuviUO3MiUfxL/napY9zt3qk39TuY090aMUqztMC10w
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:27.8901 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c68f28fd-5793-4036-ba72-08df559ad9f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E84.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6374
Received-SPF: pass client-ip=2a01:111:f403:c105::5;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CH5PR02CU005.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add VIRTIO_GPU_F_BLOB_READONLY. The VIRTIO_GPU_BLOB_FLAG_USE_READONLY
flag is generic and each context type decides how to handle it:
virglrenderer passes it to the context type and does not give a
read-only resource to a context type that cannot handle it.

Offer the feature on virtio-gpu-gl when virglrenderer defines
VIRGL_RENDERER_BLOB_FLAG_USE_READONLY, as older versions ignore the
flag. The 2D device and rutabaga do not offer it.

Reject a CREATE_BLOB request that sets the flag without negotiating the
feature in the 2D, virgl and rutabaga backends, so the 2D device and
rutabaga reject every such request.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 hw/display/virtio-gpu-base.c     | 3 +++
 hw/display/virtio-gpu-gl.c       | 4 ++++
 hw/display/virtio-gpu-rutabaga.c | 7 +++++++
 hw/display/virtio-gpu-virgl.c    | 7 +++++++
 hw/display/virtio-gpu.c          | 7 +++++++
 include/hw/virtio/virtio-gpu.h   | 3 +++
 6 files changed, 31 insertions(+)

diff --git a/hw/display/virtio-gpu-base.c b/hw/display/virtio-gpu-base.c
index 270fbaae102..9c681876776 100644
--- a/hw/display/virtio-gpu-base.c
+++ b/hw/display/virtio-gpu-base.c
@@ -269,6 +269,9 @@ virtio_gpu_base_get_features(VirtIODevice *vdev, uint64_t features,
     }
     if (virtio_gpu_blob_enabled(g->conf)) {
         features |= (1 << VIRTIO_GPU_F_RESOURCE_BLOB);
+        if (virtio_gpu_blob_readonly_enabled(g->conf)) {
+            features |= (1 << VIRTIO_GPU_F_BLOB_READONLY);
+        }
     }
     if (virtio_gpu_context_init_enabled(g->conf)) {
         features |= (1 << VIRTIO_GPU_F_CONTEXT_INIT);
diff --git a/hw/display/virtio-gpu-gl.c b/hw/display/virtio-gpu-gl.c
index d1f11a5bb92..da40679edaf 100644
--- a/hw/display/virtio-gpu-gl.c
+++ b/hw/display/virtio-gpu-gl.c
@@ -141,6 +141,10 @@ static void virtio_gpu_gl_device_realize(DeviceState *qdev, Error **errp)
 #if VIRGL_VERSION_MAJOR >= 1
     g->parent_obj.conf.flags |= 1 << VIRTIO_GPU_FLAG_CONTEXT_INIT_ENABLED;
 #endif
+#ifdef VIRGL_RENDERER_BLOB_FLAG_USE_READONLY
+    /* Each virglrenderer context type handles read-only blobs itself. */
+    g->parent_obj.conf.flags |= 1 << VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED;
+#endif
 
 #if !defined(CONFIG_WIN32)
     if (virtio_gpu_hostmem_enabled(b->conf)) {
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
index 241f3cb8a27..1a09df45301 100644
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
diff --git a/include/hw/virtio/virtio-gpu.h b/include/hw/virtio/virtio-gpu.h
index 3c5119ce0e4..dacf70b41a6 100644
--- a/include/hw/virtio/virtio-gpu.h
+++ b/include/hw/virtio/virtio-gpu.h
@@ -113,6 +113,7 @@ enum virtio_gpu_base_conf_flags {
     VIRTIO_GPU_FLAG_RESOURCE_UUID_ENABLED,
     VIRTIO_GPU_FLAG_DRM_ENABLED,
     VIRTIO_GPU_FLAG_ROCM_ENABLED,
+    VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED,
 };
 
 #define virtio_gpu_virgl_enabled(_cfg) \
@@ -139,6 +140,8 @@ enum virtio_gpu_base_conf_flags {
     (_cfg.flags & (1 << VIRTIO_GPU_FLAG_DRM_ENABLED))
 #define virtio_gpu_rocm_enabled(_cfg) \
     (_cfg.flags & (1 << VIRTIO_GPU_FLAG_ROCM_ENABLED))
+#define virtio_gpu_blob_readonly_enabled(_cfg) \
+    (_cfg.flags & (1 << VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED))
 
 struct virtio_gpu_base_conf {
     uint32_t max_outputs;
-- 
2.34.1


