Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662FD606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bsl4ThuZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXySy-0003h2-EU; Mon, 30 Nov 2026 05:18:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xXySn-0003Uh-Hb
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:18:27 -0500
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xXySa-0000x0-1K
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:18:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dk16lAHQF7xK730117aZn7r4hQNFCDgP9lpz7tSAS8hAXUD8vjFQl3Ue1eqkrx9WPOwDFLv7sggXj4hP3/WJD+wC16KlYfBzMvCOMtwv3xT9339xNBgWtuFcxS+dwOKqEFsbPIIql7CjWUihUe/Dxq9l0H0hs7d4QX3E1dUkIy1N8HHG+Bmp2aG5XLmoeCvezLZWvueQshBS0mf/fPENT8qycjf7l49HX9M54xMOmEYTLH4QTWXVVwBOTRcZqxNNKhZ1w9pP2nVoOSY8iosNFQXYbXGnvUHuBqDtEVrBiPQABexY59IVdDd1JFEziVVCk8+OvEbNorI4K73xWxkwUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=noisuYUgb3VP+4h3nMxsoYxrfbo2w4YtIr0J8rg+3so=;
 b=ZFU71iXS8PiOIZrkx+5K+RvS0hVPKkVUMKgHrcS2ojdnGWNNDgHMcuECP7GqxnGyFpgbXh46t921X+htxmwoEZukkFrGPoeCk5RIpyBMaKE5iPLTpwzb5NYLp5MplpIB9jjL9ugo+KnXFaNN3rUz9chJ0PS8iMmQc2NYCSmtAnN0/t0mDGJlSZieG50GaGYmm9Ozpk0rzS2iHnqzbt3CwIDwtnMErsE+3L+4WuQOPDlT6LUmPgDROpNE1fFTd8vWWGrpHsMkdOIIuh1+m3Mkm+QOWaie1IsQHz7CXIdmAjiijiFPcfB1GlfHHrnDbaZbJ+iCsP3LO3BqT3rDQApBZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=noisuYUgb3VP+4h3nMxsoYxrfbo2w4YtIr0J8rg+3so=;
 b=Bsl4ThuZwzSgGAGfCgMEJuptVFgDVAlu7ecI+SkK7W9s+FisFcF0jz54Gk2cv2qQ+ApKlSYCCnXzjE/mBcE/vtpobgc8z6TiScJQ5son25DmEES4CutcH7BANgSYdYkrXf2omoyI470mSgHJKK2nNbnlY2Knt5d9Ov2h6eSxLdE=
Received: from SJ0PR03CA0270.namprd03.prod.outlook.com (2603:10b6:a03:3a0::35)
 by PH7PR12MB9075.namprd12.prod.outlook.com (2603:10b6:510:2f0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:18:05 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::7c) by SJ0PR03CA0270.outlook.office365.com
 (2603:10b6:a03:3a0::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:18:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:18:04 +0000
Received: from BLR-L1-SARUNKOD.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:18:00 -0600
From: Sairaj Kodilkar <sarunkod@amd.com>
To: =?UTF-8?q?Cl=C3=A9ment=20Mathieu--Drif?= <clement.mathieu--drif@bull.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Alejandro Jimenez
 <alejandro.j.jimenez@oracle.com>, Ani Sinha <anisinha@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Jason Wang <jasowangio@gmail.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Richard
 Henderson" <richard.henderson@linaro.org>, Sairaj Kodilkar
 <sarunkod@amd.com>, Yi Liu <yi.l.liu@intel.com>, <kvm@vger.kernel.org>,
 <qemu-devel@nongnu.org>
CC: <Vasant.Hegde@amd.com>, <Suravee.Suthikulpanit@amd.com>
Subject: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Date: Mon, 30 Nov 2026 15:42:37 +0530
Message-ID: <20261130101237.1416-7-sarunkod@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101237.1416-1-sarunkod@amd.com>
References: <20261130101237.1416-1-sarunkod@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|PH7PR12MB9075:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3be912-e85e-4884-f66c-08df4ecb38f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|7416014|23010399003|18002099003|22082099003|921020|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: uTSCM5lJdFb33NTBmDi9wosEOVmkn8HmjG3muLNC1AMxGeGmo84K0bS1rnXgjXvH1TUWB+n1tYyhHUqB+717FQasqYcfOHnOhHrwuEVCU73c5alytMmE1wtShTE9LIwONGM01xn55NCcPKop4YjClfZtVn3XDZHMEP2gr+yqkmzB+ft5T93KuKZWAmzjTJCKuCnD5XX3RFdiHz9xtyHGnFsaM98Fc2hf11aAc3iE1MRbTDczdPG9BIzrF7E2QS8//hvp9EG5h+8OFbZfo4MoS4viSnyBdTMzWPAMjEqbTaJxGnARccgLcLr9Xt4lxnbpRFsqmjx4F+f4s0lXYfacgolCQwleFIBa+R0BD0u4gOcmSV1RR2ZeNm6v9kxDcbPpPu+fWk25rI1C0M30Rh/W+kCFAPRLIhNtSCp6smM7iOHgoVH8FuZ8HQhS1DwkF7WKYGAbJf4MyQ1N3Tq2RgpIvoTCZ/m4hh2wozI6AS/5TylUfjYBvW7fd+GNckjpPYSiijJXKswqyvbbdX3xVj/pb8eCULTg8uAyjNBW2IQxpoPtt8hcS7jduoCKhivvw8G4a3nuXYpVvbvAewsZ4Iqa8lVKgK+kU7+m/L109Bal+ToNsIK7Zmbro9t9sdDw1BMCDDNAulEKBGaBFGLTSX8oV3Ep3xlicW6PfgjLYsREYTq6+xUTxX/i2vUPzDIKLn7JAf1UQ27r4kPnPiDqZJ0izi9gMR3ayzuszWEqoqvCYQ0jGcDMjn/zQjL8fnYpi3wk
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fcy3RE8woMuvs7FmKw5RzyaFx8/ZV5+99GjAoEYUqiTiu1lAONh/yXjgX6h+eyM33WcGkDuBeLcUFf6MGteW61+1x7E111P4BkFNCef41aWsDU56DmQoTuEV6J1mtDj1IKcmpjvLtbCFZYqpSXDhZ48SEImo0bf4NjfuiAxr3wXy1s90aLK9gDuvJA5eiFASYGkv4Y1V2EvDwYGr39Bo9LWAvP/bVD2Q3EJI1Ii/OAdt6puqqg3KvhKsIA9psAm3VexJpUVNQr2qNOAQ5p/PS4EcXqYhjtu8Sstfj970D8VntzJ13OXvT4YNkj1J9njIIzqaK2AaKik8/G7Um187xpLxJftzd7BKbvRSWecqUlMh2aWaGzUNZ2vN+Ox/hl/3Ngc0IE50sP4m4q3sTteA3xr7bJoVZghEA7DVMnsaOV0GjdMss8JPSRGgiV2efx5W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:18:04.9406 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3be912-e85e-4884-f66c-08df4ecb38f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9075
Received-SPF: pass client-ip=2a01:111:f403:c110::1;
 envelope-from=Sairaj.K@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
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

pc_iommu_pre_plug() used to reject any second vIOMMU unconditionally.
Relax that for TYPE_AMD_IOMMU_DEVICE so several AMD IOMMU instances can
be plugged into the machine.

The check looks at the first vIOMMU as well as the new one, so an AMD
IOMMU cannot be combined with an Intel or virtio IOMMU in either order.
Intel and virtio vIOMMUs are still limited to a single instance.

Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 hw/i386/pc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index 1b1101af0c79..21135f984e8c 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -56,6 +56,7 @@
 #include "hw/cxl/cxl_host.h"
 #include "hw/usb/usb.h"
 #include "hw/i386/intel_iommu.h"
+#include "amd_iommu.h"
 #include "hw/net/ne2000-isa.h"
 #include "hw/virtio/virtio-iommu.h"
 #include "hw/virtio/virtio-md-pci.h"
@@ -1321,11 +1322,14 @@ static void pc_sp_mem_plug(const HotplugHandler *hotplug_dev,
 static void pc_iommu_pre_plug(PCMachineState *pcms, DeviceState *dev,
                               Error **errp)
 {
+    PCIOMMUEntry *first = QTAILQ_FIRST(&pcms->iommus);
     PCIOMMUEntry *entry;
 
-    if (!QTAILQ_EMPTY(&pcms->iommus)) {
-        error_setg(errp, "QEMU does not support multiple vIOMMUs "
-                   "for x86 yet.");
+    if (first &&
+        !(object_dynamic_cast(OBJECT(dev), TYPE_AMD_IOMMU_DEVICE) &&
+          object_dynamic_cast(OBJECT(first->dev), TYPE_AMD_IOMMU_DEVICE))) {
+        error_setg(errp, "QEMU supports multiple vIOMMUs for x86 only with "
+                   "AMD IOMMU, and they cannot be mixed with other types");
         return;
     }
 
-- 
2.34.1


