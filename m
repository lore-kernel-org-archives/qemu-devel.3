Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E60606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D1Lw9/5d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYlcj-000256-DZ; Wed, 02 Dec 2026 09:48:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlcB-0001zs-Pw
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:47:33 -0500
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlcA-0000C3-02
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:47:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f1JM+TueBQvZEjy1UFPSEUdwGZWubt4TsrEuCvBhNwyii/shYdJScPMY+Vv8L/wJY6WuMpgsBTBBDajdCoi4VmW1KJoLPPiAM1+p6rGmJudwo8CeFOTNBmm4lj+NfEoyCrSBVC4HDsa2knu6se2Ix8L5kp31pkd0jeLZJw//RGTXDXvGVwRfoTqAyXL8sW6i6zNkg5gzjfOAXbck6B8jJJzXNNYfU0ziE9n3TV/7PNIEvrohdLpOwsuSF/QwEDzB7hKwA8rdY3vqPUh1oTAdYWYTnlkW/Cqr1oHcAu4qaYz3ZlWE7rCX6ceTteX6IQ1zuSvvKMYrU/ipEZAqhAbKTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c/bF+2s6db3t4IrOaV82zsSDJZLU5y3MYR+Alv34OCo=;
 b=azD0PdSH7QnLj2esO6CzDiijKTwIq+MNVeoDQqBVtPovEo9AteOcql0OAMi+Z7l4zwC74EbFfoB/Iw8SmymkRqV3OppdLR/Gsc5uE0AZrUBhhB/rqLJPzLq1qlYFaRuo0uQw7CcCaaPizPT+B/1FXWf/qxWwrsGgRTI79mv8EbHCFQoBsySqxzd50V8WIr3yGSYnCm+to375xFPvop0w4HIOFda4Ee9vQC4BmgIJNz8ZhZaa9qZ1xFd5IeXMNZObxp7UFrOwG3jCjxj7bcQ3lqrRaOTT07WlV+V5YHZkEFqVUUjfJee+erO0ggh6qDvta5pQmmv65uRk8EdQju72ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/bF+2s6db3t4IrOaV82zsSDJZLU5y3MYR+Alv34OCo=;
 b=D1Lw9/5dvmuZo7/WOWZEiIC1BQX7c5xl2VwGbSaMrx3DbEPdO3po+rYNiSledAyfBceGfEYlYGT2h1S2h/TtQxOngj4Ea/YLMS9qbpY+h/+lIibDmVIiEEsq8KjWy3kY00DXaerXotBLZPB7Vq0maMFv5+k37QWHuHWtDdry9Jo=
Received: from PH7P221CA0031.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::26)
 by IA0PR12MB8375.namprd12.prod.outlook.com (2603:10b6:208:3dd::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:47:14 +0000
Received: from MWH0EPF000A672F.namprd04.prod.outlook.com
 (2603:10b6:510:33c:cafe::68) by PH7P221CA0031.outlook.office365.com
 (2603:10b6:510:33c::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:47:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A672F.mail.protection.outlook.com (10.167.249.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:47:12 +0000
Received: from BLRANKISONI.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 08:47:08 -0600
From: Ankit Soni <Ankit.Soni@amd.com>
To: <qemu-devel@nongnu.org>
CC: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, Sairaj Kodilkar
 <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: [PATCH v2 1/4] tests/acpi: allow q35 IVRS DSDT/IVRS blob updates
Date: Wed, 2 Dec 2026 14:46:38 +0000
Message-ID: <4b017d691f171da4aa96ac91c4f92c005e2d06df.1796205050.git.Ankit.Soni@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796205050.git.Ankit.Soni@amd.com>
References: <cover.1796205050.git.Ankit.Soni@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A672F:EE_|IA0PR12MB8375:EE_
X-MS-Office365-Filtering-Correlation-Id: 2aca43e8-9284-46cd-9564-08df50832652
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: JRIQM+zYeq8goizWkwelK4Y6wP0eMf6/vjtcVmspNj/AR4s6D+hfNLt/IRr+lV0/A5YJtFCNjdnbBN4WO4u9+pT/VNeUntl/j79LbKN6mWjXAigRoY2eX+kYvradUDqM5jpl4XMqIzEYIE3sAsnSv7HMTstG85MQBwvyJlqNbG+chmwf+QTNPoIwzIUW5MXSxEIqJB1tp1Q1y63RBqSKj+kKY919XlecCuL2rguFvYGRNJRzfRU35mpgEWIaL0y4eizBQZUPVJta0bVZnmzCOcNaocuFC1rT9g6o3ZB7eoDsLcDE3zExPbo5tm6+Z4sOOb3JtGt62ova64wwFe1WcZAjjb0wvUvxvHtit/O+ME8QLrlAm3VJZiQxBshk8Kq9p0Si5VSA0CS0FsomiycQeKtbxQNT16Yuxv33dYU1YWjuEbyzxywNK6Dauocw7eiNOMrsyYp+oUS3qYf8oefqzfLOClOV+o6vZ+MwRxlnXuq2iPfEGpVABxjaXBw4mYI9nN0EdhndjM8gjawED0nK4jiEGYR1UHx8570NNEkSTL5pDISzMS7c7YpLuvIsrDTRoQwqWVbhYY4kokvbhWDNiwxV2iNR9kIaZEdoayVjg67KdcDv0Cwx3koh9WbiGzXSn2K6xhHwA7tccyrUphprsyA3KmElEdwQKo8fXAsy/nMgyJnvR2nl3aETVUTj1mCFTZcZ2gwipbXZcY734bJfyg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bQ24VAZu/RiT71R/HTZfF2wKhoo7snmh6uj8S8ooX4EBdLnVm8MV3su/Qr+aTO7MbqgKzxcsdU0IxnOaIxOfQ56715CVww8VkKDmPBJIQruF3GVkSkiahDwoVI6nAlRKuN25FADH8i2r641mPOQbV5yh99c+wdI6X8xLmKJEqgSiFDrgi0W4LdtFBxGwaEc/azPGn3+T6FAKF294mIqo12T9ddxChaj/N0qYAMjCjuzvfGe3s/gy513ADMP+kmQt5vn69sI/8VpBUjQMyf9o4eFHWsFx1CuRMuy7hsbOahEMwbcxzAcO+sk6n4fALSx6Z0Gi/c63mzst8C8MycTojxjP4qg3YdVyE1m/yEziNLQxiVO9iDaEEPql3Kk/hG0bZWTt0Hf93U3oXUT4wicSmmrwzDK7WZn/CSJlG26OwmZU1qgdMuauU9G+u2SikPJ/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:47:12.2694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2aca43e8-9284-46cd-9564-08df50832652
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A672F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8375
Received-SPF: pass client-ip=2a01:111:f403:c112::7;
 envelope-from=Ankit.Soni@amd.com;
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

The next patch adds an FCH PCI stub at 00:14.0. That changes the
q35 IVRS test tables.

Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
---
 tests/qtest/bios-tables-test-allowed-diff.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index dfb8523c8bf4..9803ce61b971 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1 +1,3 @@
 /* List of comma-separated changed AML files to ignore */
+"tests/data/acpi/x86/q35/DSDT.ivrs",
+"tests/data/acpi/x86/q35/IVRS.ivrs",
-- 
2.43.0


