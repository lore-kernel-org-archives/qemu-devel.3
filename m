Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF01606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HE1OHswf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvx1-00052R-Nm; Wed, 02 Dec 2026 20:49:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvwz-00051I-07
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:49:33 -0500
Received: from mail-eastus2azon11011066.outbound.protection.outlook.com
 ([52.101.57.66] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xYvwx-0000Qh-0j
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:49:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q57OzkoPgb5R3zZet7JFZsYoWnExYwDOwgXBkgo0PyyqBtRYdH8mIuHjnfzTV/jH7Oxv2amTwN8Ztb2Om8N9Z5aOUQpaDlQDPxAv2cp/hve+FBFqZMFY8Xcj8/SpJptmgmtB0qjomgjtGcOQpwVoobXUOHk/6uowqHJvC0VaySRsQzPRWpqpXpyw31eqjE58NscpvJRVDCdU156CFY68Zh9+WjjnH8ZSk23DQfLhzbAKboDffzpU9zogRZdXaeBblXEoYgfbxD68kb7QG/WJmGUByptPzFJlVujCDTl1Gv/NJrnFwzxJR9RC1MWGTHeRxy6S8sPdmaP3ogpGCPJdaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w3j/LBYFjIDVxtN1QY0H7AGDaKz6AJJRVww7ugzBEaA=;
 b=ZOqUXGV+m/1QjtaQcquzD+iBYxwjg4BABakW4fYKxvGjYrEXUvQSjplpvJtsNQ/6B4dokEMvO6TVZVDSwcuGUO1DhmWrLWefwLKwl0Myhv4alQHJMC5BZIGce4kOLAcbjbo7TWXLaGDPP7EKgpy+k20epX+q+D6YDdA1Fk0K+uSz1tevU0/BLNXtn/ENNHRK4AVKoppf9qOpSnsESCO+2VtmihtBqM0UCnjsBuKW/kY76duacBPdtxBfVJETFPCPZU9LuERzft6tsrIODzDl6rYL4mlCHfO9XPmzxFRRbXJC+nHR4BnSiHd3v48Eqdvr3KFu6O2fXvI/SEu8ARleTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w3j/LBYFjIDVxtN1QY0H7AGDaKz6AJJRVww7ugzBEaA=;
 b=HE1OHswfWIUTLK5xbXEcvinL3zBP7EPAR64lysXBAjPuSzYHYtgFW7epnCLSINcgIjeyjNmtmRkfxPEU9EG6+ekFYrbeXd/4msaW3jMZcqXQp/u6flHd7d3yYVVSHJoIn/Wf3gybKZfmvJSoV1LJCRw5M/me5LG9HWOxcR/G0tw=
Received: from BY1P220CA0032.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:4ba::13)
 by SJ0PR12MB8614.namprd12.prod.outlook.com (2603:10b6:a03:47d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:44:23 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:4ba:cafe::53) by BY1P220CA0032.outlook.office365.com
 (2603:10b6:a03:4ba::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 01:44:22 +0000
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
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 01:44:21 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 19:44:19 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v8 1/5] linux-headers: Update to v7.4-rc2-userptr-v11 for
 ROCm capset (!UPSTREAM)
Date: Thu, 3 Dec 2026 09:43:48 +0800
Message-ID: <20261203014352.1792475-2-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|SJ0PR12MB8614:EE_
X-MS-Office365-Filtering-Correlation-Id: 4693d9cd-4dde-437f-d168-08df50def447
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|18002099003|22082099003|13003099007|56012099006|261022105027099003|11063799006|10067099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: q225ElqWMAEw4ZNAWiWr8FJz3ew2BbdED+BMwNuAjBEw42wNfaus2H1tOyEamjtb9BjS1GOL8KfOeelyroHaLeknbThil8srnYz/hZ+dSilvQn1H57QLYlNnLG8sL+IU9wS/4FrP/hkZ5l1uRxoMXXAIPMyuBwqV3FFd4M9F+O5jYmOjD51bID6WL388Ou0fnkVHyIL/26Ldo2HJIJyDIYvwHXeXXjstzDgfEawIbQfOvw+KMNDxdUz3W18JpB6/koyQQCNEQ7U1JfcjxBM1MaUm2ZrCS1//l1PoTYmZGPCDdtqXOe/W/Cny+IDZbRTtdAUz+JW6xAAqLoxTtb8ZZpY19ZX4GAX0MaDMhuCXS/90SlddDF5BFe5f802g7M6SDcr3Es34LMgUuYL7oqCCcx3wO7FTBog4zFi7IiWigOg6gmO2iDROv8RG6UPcmXK/vwfI6nDKtH8O10tY84saVDVkLcocUj32DtS292sei+9uvhPQQOcEJ5ss3AgpHbZpmueYoUCk566FBX2bi3Zx71vcugtR7h6pkIGG6emZ3sS7mnEEK+bAFyblTLmtkbgkTkUpBoHpQjLAfTGnoHU6T+c++p2YL7my7xPAiywc3gXG3mlVQVY1V6EnZFfOHdAWmwssCLJqsCIzttT9rqpgTY+6uiorDcdfZxLmEaXalmE=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(18002099003)(22082099003)(13003099007)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sNpUMx4nfEqLKTGjNKkTF0A+weVnJXpF7DxDkLDs1xqgXXhFohUsYh5I5GFyKR2X/lV8fZmUZo+iqdIi/8NJ92T26/8HCtwjVGCHGe/hriDRrEhgxep435bCUoEyIOU8pI/h92R5rtKqrRMqr68U8TnLOC5kb457XddgEyWg4ucaWw2eFQV2byAyyIxUrSplak+4Rsys75JqWyZ5LJM9plg7Rb2R7hJnivUUHlj9ZkKz8kDEiDHAZWKlA0F4El/WoK0Dxw3/Wl7NM1c2g6yfeS30P2M0gy55zfpuk1q5o9AId02hLKN0oPQURPTEHkGzlX85mjmrQilhO37SOWwyvUgfQs0ZS6BFANkum7o7FuCaQzPJubVlCqcvYJw0rMJce95Hbb+43Ix9zBrCFhCTGc03O0KANjuaVODq9ARkLZox3oAVqhIKWkyo91ubEfg6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:44:21.9849 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4693d9cd-4dde-437f-d168-08df50def447
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8614
Received-SPF: permerror client-ip=52.101.57.66;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BN8PR05CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

Add VIRTIO_GPU_CAPSET_ROCM to the imported virtio_gpu.h so the device
can advertise the ROCm capability set to the guest.

The kernel series adding it is not merged yet:
https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 include/standard-headers/linux/virtio_gpu.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standard-headers/linux/virtio_gpu.h
index c67f50f56cd..976bd225875 100644
--- a/include/standard-headers/linux/virtio_gpu.h
+++ b/include/standard-headers/linux/virtio_gpu.h
@@ -321,6 +321,7 @@ struct virtio_gpu_cmd_submit {
 #define VIRTIO_GPU_CAPSET_VENUS 4
 #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
 #define VIRTIO_GPU_CAPSET_DRM 6
+#define VIRTIO_GPU_CAPSET_ROCM 10
 
 /* VIRTIO_GPU_CMD_GET_CAPSET_INFO */
 struct virtio_gpu_get_capset_info {
-- 
2.34.1


