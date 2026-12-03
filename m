Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66819606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GUnroRx1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvsV-0002hF-L2; Wed, 02 Dec 2026 20:44:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvsC-0002d1-J8
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:36 -0500
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvsA-0003oP-Qb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:44:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=keeD6AT1bqLijjcPTr1SmYbQzz4NcGMy2LaIvR1Ov39EyQNbR6fZOWCZtPICnUn7xeUy1JOOh2nOc7fNSCgNJUoO0ImuSeV9ixXRGKuz1TWXosawLjvjua4GD2kD20CMNPu0SmbirIr3oN58F+iRIgpM3wHKQKStdneTwLbG4263oHqOM+EeB2upvW378rVxfSz4D/NhxzCd7WYSFkfwvVKgncISNVB7oBZp/OP2A5FeUadHhrWS9bvZH+4ZJY6Fe2VzM8Pqkww+Z26sVZin4m0iN3e4O3MpZtmjCUuDBFPHhL5nnRPaElKiA4xxGFjqe/5g7rIczVOtVCtzcWJEEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lb579ugleIsqIi2aV614Acmy7ixs4ZbQLBUzkpLspBE=;
 b=WNjqAGFtAkt5fo0CuRJX8jsEk7CuNVPMx1QVao1gDPhQ74IEOWZj8ngxirrX9xYhXDMrAFzMp23k6jrSvF3ggL4bLYs2YASkUnZAaerC+l3Lwa6bX5uNT7QsXtwgxv8Cj5o+FXhnp6+Z7f579ItYumRC5oKMKxuMkWa68UdOlV5lTiVLsu0tvIVPJFVHIWuXI5SSJgHYvOH2Wme3C+i3FfJ86P0CtkuAtv2em1zsWirDhQUPqxywMsyPNG36kuEUD+/Lh9GYeicCsHyzKANr1CcY12/e0RC0NDtEkfuVF1UsKBB0uKH7YWhWnO1OQsQ7GVrXFeMV3MEfNccpygNqsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lb579ugleIsqIi2aV614Acmy7ixs4ZbQLBUzkpLspBE=;
 b=GUnroRx10LtGYTPjkrMM17fEJgwfDF6uGGrRWnFSTtQ49E5tvw5LBgS2CaoAjgiyWZDooOfjJk91YvPWL+ln9r4X1KVVrG66csW5MbGeqh0wtRNCX5sQQqjzXrEAkPzCgUUud6O49nKBF3B+XOS3HquIVP4+d+wz0/Wje24bj3I=
Received: from SJ0PR03CA0046.namprd03.prod.outlook.com (2603:10b6:a03:33e::21)
 by SJ0PR12MB6926.namprd12.prod.outlook.com (2603:10b6:a03:485::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:44:29 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:33e:cafe::4d) by SJ0PR03CA0046.outlook.office365.com
 (2603:10b6:a03:33e::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Thu, 3
 Dec 2026 01:44:29 +0000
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
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 01:44:29 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 19:44:26 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v8 4/5] linux-headers: Update to v7.4-rc2-userptr-v11 for
 readonly blob (!UPSTREAM)
Date: Thu, 3 Dec 2026 09:43:51 +0800
Message-ID: <20261203014352.1792475-5-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|SJ0PR12MB6926:EE_
X-MS-Office365-Filtering-Correlation-Id: 105127a4-cb97-4cc8-f831-08df50def8c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261009221227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: d5/amkLbgzCTXIXfxsnbMFw8rriXiMJQMUD3nq6+CXoUkTASLOdBWLYgB6h54KYnPjFTLYFVDdISxb6EfGK8dNEjLngXRv9XkTNNV9zTOB0ypEfVoC2TRkr1qc2hJ9ICo6der4gyz238wX+9DiuzMzEuHs6NYomOQmPSTZg7Us4R8nQhIoJ4yjgVrVoaWt7nxgDHKrZJjaFLMMLQKBZrr7gk8djaqY0mCRdd3ASP8NbnmPOSM6FEiei44kdaR5jsF+t+ERoqf+6uVkm+I/AneuBgHnbm5bArIZjaSMywy8J8G9O62a5ehFM79XuBNvcNUM6qiPjUej0YUL44t2rul7hw10MjjeahfjB3PZsgqH6s4TVXpwiBEEA9QcVoFkxoBCbVmuFxhIW2+ajplBFj9oC7mj8GaHKohvkZKjQyBkVVCfcOl0vl9WS0GLPV2NU66pmYhoEIxYUTPb+GT5odIq7Ulf/ryftbn/PqvYcARtAHFOj0tHBlY6i8lFNrahdOrNbLDJShPK8ZD7Eer9sgSbfpbnzOUGnAOJjstqOU8esfH+g3tnxwhCDcaI4brVP/q0Fj7syiR8og2MgkrmLJpmXQLG6hzwSKjCvousn+ijGjfr7cRpl2bsjHwsH/PMi/FTbxsieJ42mrGx8wnYaPdFY2nPRBzQputcuoeEbUWZI=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261009221227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ivo2/LGvg1tvUoIW3bnEhH3iwqMy+ZImZ0UdKwshUTna7IccL1bEKL7Kpi6pK6kISOajAFj5whKMy1gBcSlbkU9rQmEO500xtDHMmbAPyJSkgwmXQ6RBjl3oacylz+zaQ92AZyzZN4bLW8WLIvCcOPqUXMeKvHTEcgSVf/FOLofh8P6b3Om+i8Aexld9veojBBKdOGwQ+e7d0O0fmaf9oFXAiUpYCkUdYCgLeBpq7+KJx1W+NdnykMRW/QS+yOecAc9ihWTSSWc1COXRC8vMFOutFtmpwLg48OzzgKHphkvU2BA1lRsHd9y8S0Aw4XkaGDX6DsDX6Wa9q4IczVsvcUr8ji/TcEAvZKVp7uOxFdxCIlJ0WHVcj5tITW/gUD7MPe/mfcY9m/PFvg8/t1BhRycPyUEdIuqgqa0nHd2q7p9v9vPIbN7CYce+6RLFA+Co
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:44:29.5382 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 105127a4-cb97-4cc8-f831-08df50def8c7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6926
Received-SPF: pass client-ip=2a01:111:f403:c112::7;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CY3PR05CU001.outbound.protection.outlook.com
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

Add VIRTIO_GPU_F_BLOB_READONLY and VIRTIO_GPU_BLOB_FLAG_USE_READONLY
to the imported virtio-gpu header.

The kernel series adding them is not merged yet:
https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 include/standard-headers/linux/virtio_gpu.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standard-headers/linux/virtio_gpu.h
index 976bd225875..95819d4a24c 100644
--- a/include/standard-headers/linux/virtio_gpu.h
+++ b/include/standard-headers/linux/virtio_gpu.h
@@ -72,6 +72,10 @@
  * must be aligned to that value.
  */
 #define VIRTIO_GPU_F_BLOB_ALIGNMENT      5
+/*
+ * VIRTIO_GPU_BLOB_FLAG_USE_READONLY
+ */
+#define VIRTIO_GPU_F_BLOB_READONLY       6
 
 enum virtio_gpu_ctrl_type {
 	VIRTIO_GPU_UNDEFINED = 0,
@@ -415,6 +419,7 @@ struct virtio_gpu_resource_create_blob {
 #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
 	/* zero is invalid blob mem */
 	uint32_t blob_mem;
 	uint32_t blob_flags;
-- 
2.34.1


