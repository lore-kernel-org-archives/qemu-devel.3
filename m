Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97A7606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dbWE17n/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7I2-0003A3-2P; Tue, 08 Dec 2026 21:20:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HS-00033P-UP
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:47 -0500
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HN-0007RC-AZ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:40 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XgXY8iYWqxMAlE0sKH5LI/PKX5hVK00MH5u/il3UM2lfgTKPwFRPYxtogv20NsFnqojvfxpRHWrdn+IklvDcgOe1cRjfo2AjbAeLSm6RHrFg3PX2Qf17OJUP0irAuFDCcOX2/ZKZCOrxt7cihfj3Ft5Fi6RqFXCIGCBzFEQBF5Gq3tTJU5JLnJ7swHZ+tNC3HwYx4m7TMudsyWMxeYxRZeTvkEb1n+uwGVu/rH/KZjv0ECkJi5jAiPGCLUiv0rUT7r0NtmYFZclinGH6xIqY/+M2ABPnBNHjq0mg6C4vLUhFGNx3KXzpWrqlAAkENlCmo+xMpF9Nkq8MsoQEClRtkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VUt2Q7RgQ/KPtqzImWAp7jb6BpNweAMLjmiYEKEaJxM=;
 b=AQZ1RtRx9EmtG7uyIN5BtChlxmTNiQt+zjc6CL76pY3tWgo8e4BTPssBXPcrzGLz6Yw4PLu17B/Wmgj5C9hByYmh61aRok3evdcf5QzHj1ipscQW881baSncBs5GYzlS3uysHbPYu4H+EjMCs6MRDBjXIGxKX74A1xfyYR+cu7CD+bZCsHONw9JvQuuoCJxa6OUN56oB7buES+JmmWQb6e26fIJ3t014Z7XKZT1DpHNuWZcBrnyLgI58I7uQLkfXH1+p3J5qtApnO7AopidLaQd9pfMHcWS3UoWgbV6PUnuM7WJ3zQIFi62KaLXlzoGOnfjDVQkJ9len18XoNBbjnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VUt2Q7RgQ/KPtqzImWAp7jb6BpNweAMLjmiYEKEaJxM=;
 b=dbWE17n/ybuCdkbcSZrux4/TyaqReLVJuJD1F3JkmY4VDvPBBZIXm1vvFU56yyv12oTUUYGZ6pqet7sNHApwNamAV6zk94WqvWb8dJKZ8Q6BGEHK9IyHu0cgfbfjBad7wElIoiIvoTdA5Mcp5tHlhA17XTmAVPZVxFYdrgP41Qg=
Received: from CY5PR14CA0018.namprd14.prod.outlook.com (2603:10b6:930:2::18)
 by MN0PR12MB6004.namprd12.prod.outlook.com (2603:10b6:208:380::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:19:31 +0000
Received: from CY5PEPF00000E81.namprd05.prod.outlook.com
 (2603:10b6:930:2:cafe::56) by CY5PR14CA0018.outlook.office365.com
 (2603:10b6:930:2::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E81.mail.protection.outlook.com (10.167.247.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:30 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:27 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 5/5] docs/system: document ROCm native context for
 virtio-gpu
Date: Wed, 9 Dec 2026 10:19:01 +0800
Message-ID: <20261209021901.2040375-6-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209021901.2040375-1-honghuan@amd.com>
References: <20261209021901.2040375-1-honghuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E81:EE_|MN0PR12MB6004:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f01638a-f395-4403-8faa-08df559adb6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261021121427099003|261009223027099003|13003099007|261102123227099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: tZRY+YtNP5keQT08J11/ipfvWzgUigvaUn1VCA7vCA7jJMx0hBYaRAu6xcRD8JMrt7FUOChqNgHaD3MAg2cpjwlJgmKLxIRtK8LLzdI7JTNhquuxZ4v6mJzxL0Y3mU0oe3WmFzPolOui6nlxkAKVjPgDH1mlc1Z133bK+oSs83250D3baEuCgEJjb5OHNUdzCb3c8fGouF5BSwpl4sqwPg0DX1LrI+hCavHqjOuTgmRkijeZ1natH3L23n7T7eebogljiQ5hxw/G8c/5/3AvKjouox5+ACQSNduFypVt7waNwcuSXdC0pZQQm82uMYGVRQoQGdI8wIGPbWt6foO/I3O0LRabxpwIgvtv6aGA7IOP5EqvdPGhiFSe5aiaopET75GvK6f4VBzJMHVJfnCnPcsH9eQD9GxZLjXhNuJik4Tar/arXD55J1GVRyQvAMGp9nOxRWI0sYs78aKTBts1tI6pHvLXHBvEPMmcuiRT1IbwGNBmOqabyNELUelGYoQaP5qtPltKIUyiLynHiM85FPcPu2gvhYp/ZMkIzb8OTKHtg/NU4ijkCy6/PJWlRy++ibpqRr66ul8PP6wLvVaJjj+iT330bRVLC11MF6KJzSY8T7benFhKeel/vTE67szQ+XSXHcgBiepPxoYHR/Qr2g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261021121427099003)(261009223027099003)(13003099007)(261102123227099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6SoEi5zXbVJkwmzhJPMsr1/P0/s1UlEuuyKSoktNkYOUxyaf/v8rFCgWgaWT4QZiKjfv6ecixa13HVUrO3oO5BJfIi1EIStonTgH+x12N+sRy6F0TVjg6TUdb/qmauK+E72AEIsThQuuARKyr4U4G3lG314oM081tfuKYtBPOvexKcyewPZT8jRO/DTn5o4HerXf77NR6O/dIOeJGTD/RgpcYF8GC3dYaoyw3BvcES7JNDLPSzCB2jz5jDYwyB+qT18/QaGbk5X2vSvu2FFfzhwsdn+cfPe10Xfcgj6BR7CmClbar/1BQw5lqD0xHPZ4T2K1raBIUvcv/FCp+aCEpAdRnLICQ7KWhwR+4y25RKMr40Ss2Swy0uvobjGNPkARPP4qvi187UiT21RgoCM72CzQl/F4/3cW5Cc4A5CuHxgjPPf/TXmvpmv1WNe+/SEs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:30.3785 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f01638a-f395-4403-8faa-08df559adb6e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E81.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6004
Received-SPF: pass client-ip=2a01:111:f403:c112::7;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CY3PR05CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the "rocm" property of virtio-gpu-gl and its host and guest
requirements.

Suggested-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 docs/system/devices/virtio/virtio-gpu.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/docs/system/devices/virtio/virtio-gpu.rst b/docs/system/devices/virtio/virtio-gpu.rst
index d05f8cb8e3f..1f156d24578 100644
--- a/docs/system/devices/virtio/virtio-gpu.rst
+++ b/docs/system/devices/virtio/virtio-gpu.rst
@@ -116,6 +116,18 @@ of virtio-gpu host memory window. This is typically between 256M and 8G.
 
 .. _drm: https://gitlab.freedesktop.org/virgl/virglrenderer/-/tree/main/src/drm
 
+ROCm native context is supported by the ROCm backend of `virglrenderer`_.
+``ROCm`` virtio-gpu capability set ("capset") requires host blob support
+(``hostmem`` and ``blob`` fields) and should be enabled using ``rocm`` field.
+The ``hostmem`` field limits the GPU memory the guest can use, so size it for
+the compute workload; a too small ``hostmem`` makes GPU memory allocations in
+the guest fail with out of memory errors.
+
+.. parsed-literal::
+    -device virtio-gpu-gl,hostmem=32G,blob=on,rocm=on
+
+.. _mr1708: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708
+
 .. list-table:: Linux Host Requirements
   :header-rows: 1
 
@@ -144,6 +156,9 @@ of virtio-gpu host memory window. This is typically between 256M and 8G.
   * - Panfrost native context
     - Linux 6.13+
     - 1.3.0+
+  * - ROCm native context
+    - Linux 6.18+
+    - `mr1708`_
 
 .. _Downstream version: https://github.com/AsahiLinux/linux
 
@@ -174,6 +189,9 @@ of virtio-gpu host memory window. This is typically between 256M and 8G.
   * - Panfrost native context
     - Linux 6.14+
     - `mr36814`_
+  * - ROCm native context
+    - See `mr1708`_
+    - N/A
 
 .. _mr36814: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/36814
 
-- 
2.34.1


