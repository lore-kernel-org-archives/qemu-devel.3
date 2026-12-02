Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBC1606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=btAdc0Z2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYldb-0002Zx-Ir; Wed, 02 Dec 2026 09:48:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlcn-00027p-Dg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:48:08 -0500
Received: from mail-westusazlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlck-0005cy-HJ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:48:00 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q3UTN5d8Jxm2hJFQgVRl/xR7adc8W0KhP5vP3lj8n03yaCytJ1JX65+5U8GD1ZKS4GGsvBoDhatKPcqpxIjJPMMPLeD8FWTVtUC7HCTxv44WGMX3uNUInlC/kyGxcQQjoPFt6avINgQnYSiu7EmPwNdmXiVfsMeaxsqqDDd1jJmNbLPAgS3M6NYWV0lJDHrdYFTd6q/brItvhY9daombrrF9wFXz86YMO/iAhiOC1GVyK4yNpJsr7vhPm02KK4TGezXcF2di4nEi3SvxmaXBiPP7VJFbUg5A5X99UFXGUWEJ5/Pok0yN11RQj9QN6OFKnNEQe0V/W84NsvCvegSKJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5pyDd+2fQ40ZZXwI0lMnseTjUb5wlOZSwok5Aqx9lXY=;
 b=C90bBZ30nbseeb6L4vAd+RTcIWw78zC+s8cx0JA+mDPXnEtsdI5ZTVbzPypGQcTJOOCim1qeBmhieKqEM5HiN8oX73dQxkMBX5f7V2tYcC3UT5I3V9zee7v+ByqzrVlBkA37u3IjT2gGBfBDOFBFo3v7BSEIwQXUuo0sq+nAHpa3nvlNEHrGp17eOqY89Y9urkmUjHhKoIWDH3MaXH8SoNYDWVfcVw107orYlOwYHyaCaPPiuI4+aUNClwUvyOn0WYl1aj82N9Oa7jgLLFJt7q3l52EHP0uEygItHpKkRLEvavO7Vid/KXoDUCJ+KipHLmbNd3X9laVmwCcQbt9Ixg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5pyDd+2fQ40ZZXwI0lMnseTjUb5wlOZSwok5Aqx9lXY=;
 b=btAdc0Z26bLgR4CGMQop/USgZ5gmzSwHnWWiPBfZtiNMLk+rKb9b+Qfjde5+nNFmeEyPVrKyfcnqc64lcrZCb9XbKtSg3Jnkmo0yq2yKRul2KBg6vV2Uan/T26YFXryqk/rbJDx87VVKit9tnAF0sbWlQZUCvgtlc9oLaixkza4=
Received: from MW4PR04CA0244.namprd04.prod.outlook.com (2603:10b6:303:88::9)
 by CYYPR12MB8751.namprd12.prod.outlook.com (2603:10b6:930:ba::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 14:47:50 +0000
Received: from MWH0EPF000A672F.namprd04.prod.outlook.com
 (2603:10b6:303:88:cafe::6a) by MW4PR04CA0244.outlook.office365.com
 (2603:10b6:303:88::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:47:50 +0000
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
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:47:50 +0000
Received: from BLRANKISONI.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 08:47:43 -0600
From: Ankit Soni <Ankit.Soni@amd.com>
To: <qemu-devel@nongnu.org>
CC: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, Sairaj Kodilkar
 <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: [PATCH v2 3/4] tests/qtest: amd-iommu: test FCH stub at 00:14.0
Date: Wed, 2 Dec 2026 14:46:40 +0000
Message-ID: <921c97084dd8fc9aaaef20aa917d27e324b37054.1796205050.git.Ankit.Soni@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A672F:EE_|CYYPR12MB8751:EE_
X-MS-Office365-Filtering-Correlation-Id: 572c6dad-d6d4-4589-aa86-08df50833d08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: sYe2rlWiCy1b5C/+nM0wQikQQLQaX9AGlZCGCR7U0aIfO7gqHoAvQeyqJGJ5IiJOgPY3tc23zPdTVRHlaSa9HfgclN91OmXfH+X1aYH3SRVhWQDM9BYSLW4mzT/Yg/zqVkf6xnXacNMbJ0uoEdH+uEZv4UedhM+D8QD6eqmIQ4iSQPm+nG0UODB3Rd4vMPdrS2bnaNNt/BSZKO+42vK879m2GhWUs8BwGxKY8IZzRAbY6l7YyUM+N3RQ9YIYPagM0R/SV0s8W1nNVZlGl8IG5yjUFrW11YW/x2W92fRXhVNVGac9gd5P1dTHMYYqH4m6m/VGqKUq3OgBqQSeki1ppnSng6IUw78jVs2nUGGX6ciNA76Qle8gP+M3DoJenagB6czZ91GVIpnboUyvrRDaypn0eeZRbFgicTk8TQ7tOz3QZkDDL1oDMkg5MT2KzyHljvrCLfMujhh8O8FSGz7kQuJ2ueiLHKDhyW76IrpXXQDL8JsHRHKv6MpazGpnxVu7i/JuCTPju5XNqrsjUn+WNip1oX/zQ5+BkRQ9h+7gFuz/kEL8PqzFb53xIilqGqdDybLGN+wg2Pxcd1x7DJjxZ6jLvXIw9mDHsFDrHNkBrL7jyoS9mJ1GwXRsJC8o5z0M9HskhnCmIeIUpDsjGDqFjHHhHss8OtiALVvlLxqzB+v6gW6SbAAj1Px5VVnyv7+E74XmAbpoCjyYgwzr+hVlfw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Osypr4NSRj7iMpSWEyvgReaNRvw3U1i5pbc3i+wdq19bTk6/O6TKQSj8a0ZW6dl5/cuWMUqbfqrVhXe2lAB3tv4wc12594g7ii3oFPI0oAtc4UlJcI3nVw9rarkGQt5HIFl0y0QVxkSN/qfgaSOGumjLDEpnijIFx9beibzpvKBlOSKqslAma3amf+K84pUXZ/GlCA7I3CtUBw/9aijJ/ngK5RAevgOksrSUqiQZh/MnA/fLl+4J6dk6WVbApjiu45YxqDAjVM9WpxcMuRlXSlcn0kGCuH54fvbOVQw5Y/SODjkk01XbGDIZktUmnX+7YnVU3fTklcR9p8/Stx/FiCNNTIEJi4RfqCw8G4vAtKI4ca9oKJiKUpL+3OpAEXFs4GRYGsMWa5SHBK20zO/iiMKhWW3hmgrfFph2m03GArOH4M/L6GIZ1AGcI5Cq9LRP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:47:50.3474 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 572c6dad-d6d4-4589-aa86-08df50833d08
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A672F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8751
Received-SPF: pass client-ip=2a01:111:f403:c001::2;
 envelope-from=Ankit.Soni@amd.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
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

Check that q35 with amd-iommu has the FCH stub at 00:14.0: AMD
vendor ID, device ID 0x790b, and SMBus class.

Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 tests/qtest/amd-iommu-test.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/tests/qtest/amd-iommu-test.c b/tests/qtest/amd-iommu-test.c
index fb28511588be..8463fb6e63f1 100644
--- a/tests/qtest/amd-iommu-test.c
+++ b/tests/qtest/amd-iommu-test.c
@@ -4,6 +4,8 @@
 
 #include "qemu/osdep.h"
 #include "libqtest.h"
+#include "libqos/pci.h"
+#include "libqos/pci-pc.h"
 #include "hw/i386/amd_iommu.h"
 
 #define CMDBUF_ADDR       0x200000
@@ -68,9 +70,37 @@ static void test_cmdbuf_head_wrap(void)
     qtest_quit(s);
 }
 
+static void test_fch_stub(void)
+{
+    QTestState *s;
+    QPCIBus *bus;
+    QPCIDevice *dev;
+
+    if (!qtest_has_machine("q35")) {
+        g_test_skip("q35 machine not available");
+        return;
+    }
+
+    s = qtest_init("-M q35 -device amd-iommu");
+    bus = qpci_new_pc(s, NULL);
+    dev = qpci_device_find(bus, QPCI_DEVFN(0x14, 0));
+    g_assert_nonnull(dev);
+
+    g_assert_cmphex(qpci_config_readw(dev, PCI_VENDOR_ID), ==,
+                    PCI_VENDOR_ID_AMD);
+    g_assert_cmphex(qpci_config_readw(dev, PCI_DEVICE_ID), ==, 0x790b);
+    g_assert_cmphex(qpci_config_readw(dev, PCI_CLASS_DEVICE), ==,
+                    PCI_CLASS_SERIAL_SMBUS);
+
+    g_free(dev);
+    qpci_free_pc(bus);
+    qtest_quit(s);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
     qtest_add_func("/q35/amd-iommu/cmdbuf-head-wrap", test_cmdbuf_head_wrap);
+    qtest_add_func("/q35/amd-iommu/fch-stub", test_fch_stub);
     return g_test_run();
 }
-- 
2.43.0


