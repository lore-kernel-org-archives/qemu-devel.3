Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB0C606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z+ejqUpq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7Hb-00033C-FO; Tue, 08 Dec 2026 21:19:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HL-00032c-AB
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:36 -0500
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HJ-0006n6-6j
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKmBi3FXPn25ya7KgsoWfVSHwjGr9TVsr0705g0voCri8d3s4VfgzORdtJm9OrQjCxXFoyt9TQnJYK75LiDvExZryZvbsl18ppgKssbnsvXXmTVqMnpU7lXeFacKEeQAe7L5EQcEzLIoXNp6B7jHuFlg7MkqIvLnqUWc/rbiII6D6LOonK4EnVT3LEduQYzDM1OmexpBhNZDqMn8PDTpJQiVniMBPRl+V61mMo9EHyMfJ2fMA5HBRwaldP91OIPqYhOTG5k9pt1+AL9EGkR9zRtnkP4P+IedILU0RJ/a/muRd2ZTUaWWHnMMU1XyOYR4+Boanf+zshsWhJhoq+Sn/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cFfr/kwBfIiiVbF5NM8YyDLLkt3yWSLbmq7NC5AMha4=;
 b=W9fQ90co82Phvxv3u2ATNsnUpcCPEV0rBayTb0Iagh5FEHdEJfodvIp0q7wqfu60SNImkFnQAsrjtGjv2omAxmZT0epplEV/5Ri08OO8fVIBqbtfFUQJdaIR9328UuCxGsaNbVDU6t4pj8C45gUhx4t/N4B+JusFeb8gY+yWW5Po+HTm8FybYmSsuoVKpDIM44Yxh36WEqmCVvqzgEdA2QFfrmXbVwe6udDV/GqnJtPSllE68E0eTMK5jn99TmNWRZfJbmNyxK9Pbg79qSTkceAwuiWmwI2JbtCKvNeu0b9RJxm4yLZkzuMx3wNCX1FBoT5+iSjK5QZR6EdKDk1j3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cFfr/kwBfIiiVbF5NM8YyDLLkt3yWSLbmq7NC5AMha4=;
 b=Z+ejqUpqZ66bahdcKwCIMlmBpOj+s2W0hOpaptBxDZzvcufG+aOmA4fuYHeQW5+9Z4rh7ie3uFipbA0Y2aXsbI1lhC7/39AjNeB1Mt2aoQ1JIc2PYWcpMJlqwsSZgqFVerNfMqpIYDW9EOuMTe83jJp4R26gNGyAo/PPZILriM8=
Received: from CY8PR12CA0036.namprd12.prod.outlook.com (2603:10b6:930:49::29)
 by MW4PR12MB7440.namprd12.prod.outlook.com (2603:10b6:303:223::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 02:19:21 +0000
Received: from CY5PEPF00000E83.namprd05.prod.outlook.com
 (2603:10b6:930:49:cafe::77) by CY8PR12CA0036.outlook.office365.com
 (2603:10b6:930:49::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:21 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:21 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:17 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 1/5] linux-headers: Update to v7.4-rc2-userptr-v11
 (!UPSTREAM)
Date: Wed, 9 Dec 2026 10:18:57 +0800
Message-ID: <20261209021901.2040375-2-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E83:EE_|MW4PR12MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: e9702ef2-c578-4a32-9b31-08df559ad622
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|261009221227099003|56012099006|261026121527099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|22082099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: mlBxQ2AP/HMlcLWC+3k4yMONI9zJlQtpDkyMlYeYvgNKa8BrcyG50d+JDGfVWf//+rtS8jJ/FcP/7179GWXtUrpWciP8OOtvEQ1kbELvq9Yx0g6H4NmSvP0PCvbGpqqCJ72rRj4/zYSdhG88XAva9tyaPV/gEG361+cC5LGFWLnrobL3k2oKNyZiaty27Y6KkbXcXCcpvqd15zbWMwMT8ArpgTlekO3lOCq12uQ6zdpDzvrODAMByOHnKLF/FLlyhlB1HzcOXQLVniTrtF9+sJRHanuHymBRLK7fPyl9itKimT1VrAIUXzF5lWtTuvDwcbo3KoL+i4+EJkpLWeyXl/eiG5Xsz5ZsGT312C+2JA/mSaFdyVEZoc382eMgLKUaFwtxwLr2CjHhGdnFxhod4ic1qH1RgI0SNnGU0oRi8566EY3Y1rO54rUIBiEBuzMzFzPo40KL2jKDAExdWSfos4FBlRSXQhhDcFXVv8YZTxXoEnQ+P2AX5zrMz9GgBjUUKNiWvjxGPM8lOfVzc2OYgmKkjvpMs3MsDth4cD1VLAl2bMhJBWaGBcUHy4b/NvmWnOr+g7fniEGkMkJ7Wb2cqT4CNb+b6mcJaV0g2otGy3mqAz7VPZMAPErIDgi0f6zBF+dyEza3j26xSRsjoVPoPQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(261009221227099003)(56012099006)(261026121527099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(22082099003)(18002099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ebG8V2SCB9QlAms1OEghfAiga8/OigO1W/ETHaCxWv1Mr28Oh2kYDEfXYfUDUkn+mHGK6KZlitExX445csM6mKDebxMDKRmkQ7iezQbIwyNHbx1ZKB0vx4Y1NGxd9B79y4pgrK73zPyV9G8WXBgcVzwLn8Frm7LaqHgM0VZrFClRTzwBg3U1q4D2bMmDNx6ceUwGaJkHMnRheszwAUncjC7AKzlU4dCF3u/Ti6HvbFiOeEW4v7krd2fFefTfyc6J0ENCMy2BNc9Q+pr338uwFTDFUkp6cxt2TPg/hyYDl0fGN6KrAZPL4sSD+RkglX4jJSuXRl8rXCeiNZkyRw43shUL/wiPjmchqWfCUP8fGQaVfzQmIvB6UM4fGvxY5WAjzmW78CGPDlVgNYpcFoz9jLl1bVxG0cMv6/eiNzQZk1TsBlDPv7Z60Tb4YB238IM4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:21.4932 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9702ef2-c578-4a32-9b31-08df559ad622
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E83.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7440
Received-SPF: pass client-ip=2a01:111:f403:c005::5;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CO1PR03CU002.outbound.protection.outlook.com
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

Add VIRTIO_GPU_CAPSET_ROCM, VIRTIO_GPU_F_BLOB_READONLY and
VIRTIO_GPU_BLOB_FLAG_USE_READONLY to the imported virtio_gpu.h.

The kernel series adding them is not merged yet:
https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 include/standard-headers/linux/virtio_gpu.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standard-headers/linux/virtio_gpu.h
index c67f50f56cd..95819d4a24c 100644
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
@@ -321,6 +325,7 @@ struct virtio_gpu_cmd_submit {
 #define VIRTIO_GPU_CAPSET_VENUS 4
 #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
 #define VIRTIO_GPU_CAPSET_DRM 6
+#define VIRTIO_GPU_CAPSET_ROCM 10
 
 /* VIRTIO_GPU_CMD_GET_CAPSET_INFO */
 struct virtio_gpu_get_capset_info {
@@ -414,6 +419,7 @@ struct virtio_gpu_resource_create_blob {
 #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
 	/* zero is invalid blob mem */
 	uint32_t blob_mem;
 	uint32_t blob_flags;
-- 
2.34.1


