Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28F8606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=soOxm3jS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYlcj-000259-FW; Wed, 02 Dec 2026 09:48:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlcS-00022p-5I
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:47:44 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYlcO-0002M7-Tp
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:47:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=isQ5VDx56O9/m/SuOiK34re1XOCSEowGNbCxU/JZxgZ3qgzxwfMWHZ9BZ0a8gyaIaLbdlp4cxJMp12d7w6jTvlgu7HJrBodnNC36gGnhhlf98iBxUKCLyA/8A+mFGuW806ZS2ZHLPiy0Ts5xNN6la8aaxWKRGKNn0PxRBtO2paGx6WdcDTX4RVCAR3+TIQ0UyOseU9MawhkZQWFA69m6GTlFQjUudhy1wJOTE97razzt5nIfmNHphCgciI60nsg6rIEnaR2SX2uvmK2L9ETj0mDOcVcIr6ZE6V1tyoUV/6w5Xut3g3mvOQy3Swy+b4B7Q8QtIzCSXBOuqLtpqy5DKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KvicDeSYJfZO1Gd8vojlvjT51H4KOZ962GyGR32u/hY=;
 b=gn9QfQrftE72DC03CIBuM3PYx0RtwgvggdXmEFmex4nzLSYW++PzUTM3JMfs8nh/olKnW90CKZ/rxyrGUT9pUloWn2taHxxBoAqeudCTtgPn/IyYzUcsYpMUQmMkj0yacN0F4Q7PTZpEj7skHDo7FvSyeUXWX4qRQGtBaFLYBHm5IzDS+4DQgZycd23/WVXOHCXQltASxMop1XI30bTZJgLeFpEK5y6upgWwDaKH4JaEAcwZN9tBJeqbm1N9u6Ky1ihGpMZePWBQ5/tPa/mmFPL4Glkaqcatst0wPjvjB2+lnksRpku7KHKYisVlAfvMRtvBrTQ5g5zP8bIBs73U4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KvicDeSYJfZO1Gd8vojlvjT51H4KOZ962GyGR32u/hY=;
 b=soOxm3jS3SN5GtdmMc0a04W5KzrGMcgB6TB5H/22jDSs+iE5UTR0DkbsW0hhJAPumwW9hZLnsQdo4oWzCNDM+v3qqMqge64FZnlFGsrUndChxGt96JOsABMUpScYwDU0SR7JU/xmP/OmadTGvay2j9t0x7wZ20L0Pm8Fbx98dSs=
Received: from MW4PR03CA0016.namprd03.prod.outlook.com (2603:10b6:303:8f::21)
 by SA3PR12MB214768.namprd12.prod.outlook.com (2603:10b6:806:53d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:47:31 +0000
Received: from MWH0EPF000A6732.namprd04.prod.outlook.com
 (2603:10b6:303:8f:cafe::2a) by MW4PR03CA0016.outlook.office365.com
 (2603:10b6:303:8f::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:47:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6732.mail.protection.outlook.com (10.167.249.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:47:30 +0000
Received: from BLRANKISONI.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 08:47:25 -0600
From: Ankit Soni <Ankit.Soni@amd.com>
To: <qemu-devel@nongnu.org>
CC: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, Sairaj Kodilkar
 <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: [PATCH v2 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
Date: Wed, 2 Dec 2026 14:46:39 +0000
Message-ID: <b11009278018bdd885f35b9e5b8b6d0852fd5446.1796205050.git.Ankit.Soni@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6732:EE_|SA3PR12MB214768:EE_
X-MS-Office365-Filtering-Correlation-Id: 5182b25a-3d71-41e9-875a-08df5083315a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|13003099007|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021135927099003|261021121427099003|261026121527099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: XWLu1es16lasV+5WroxeTGeD4/mcp5twbJDEIZMaqpnS57afhS5mpIvL0wskZnXlyJ67BsgHwbrVEp3C73OYlcT0Eq9/XORDovv3vD9tx1RXST/DM8XtbBX61Ngv6DYU4cM7mVER0DDByLn837FkZgMpn76F54wVq005ZeHnrR6kk2ZuE2NxDzYxyWiLUCrSbxJwBsPr1zMH2SV50j3QXe1RjOpzsjSiN+qwhjUoKBEU/6ro5cmpQb1VwDFg3QFhoU7atLr9sjAiGawlsHSEO0sADM9/ss7lpJVKQMXz7JD4cVikg74s+LSbBjIOFpefg4ALDJeSBl8ZSVfNVG3r0du3MmBgUaTLZCJg5DNx6zJ1OXeVpz9Vp/T2ouLJah+F6u1IldmUzOrKUC1mZJPIXJga6rwN+AL9Z3vB9+6Vs0I13IA+FicAXq1iByRlddDrtSpiQFBjaKexaORUhZemHkDaTbkxmJK4khyOOMlTPCw+unUzlBcn6dL+LGzVyeUFp5RW1UdDg0v/die7IJAjr0f1ZRj+G5nAs4647Qh6obyhEbsKDF01jd7HNV8DWV8p2exXEEGrZXnvNPpHbsgP/TpA9J6yihjlHg4sIv4Fb0I9J6FT+vjAwmkJZSGKTBDSO0PGDRYx4JbpaGg9UK3Qbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QLZ8k8OgLvGwCScXaqozMy0KS1+bffH3H1FR8lmaDasczQsIZ2vLeEVAiY0HMmbAbqW+4ia3Fhq1s/KkSHcmSAmN1QyR7lpWogNRVFPRYZ/vmBsVz45H4sCT//PWKL1+ivbq0Rd/xOJTo38D0FzLh2CEx0UCZueRjUVOS7UEL/fNIlYKDmg4v0/YZqODcX9Y4m5NLaoTP4zibCCYSYTuJlKFB9CN3guz5Zl1vMpk2GD0df9IIibUxt0PuV/gh1L28Dq9L+AKUOiyyM1AkoUlpIoDrnx3H7QkN02gpceap5S0bcu3ssIGpJLL9TZs7FOAY7nCphxmSrPvAMEkqy3wxEIsUZxCQJOcDtP0nUTBD03A29nuu+Jn4a6PW1JzLQ8rwnYHLeZV00pf4KKxCbDDJtVS0lB0F6myZ3Kh8brAsydSi1NpuOCnxobmBpyLpjeI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:47:30.7485 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5182b25a-3d71-41e9-875a-08df5083315a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A6732.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB214768
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=Ankit.Soni@amd.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU IVRS type 0x48 names 00:14.0 as the southbridge IOAPIC SID.
q35 puts the ICH9 southbridge at 00:1f.x, and the PCI class at
00:14.0 is empty.

The Linux driver takes the SID from IVRS and reads PCI class at
that address [1]. SMBus or ISA bridge there means a valid FCH.
Any other class, including an empty slot (0xffff), fails.
QEMU leaves that SID empty, so the guest fails the check and
interrupt remapping stays off. Linux does that because a wrong
SID with remapping left on panics the timer at boot [2].

When amd-iommu is realized, create an SMBus-class PCI stub at
00:14.0 with no BARs. Use vendor/device 1022:790b, the FCH SMBus
at 00:14.0 on AMD hardware. Do that before AMDVI-PCI auto-assign.

Only one stub can exist at 00:14.0. If the stub is already there,
for example made for an earlier amd-iommu instance, reuse it.

If another device is already at 00:14.0, adding the FCH stub fails.
That makes amd-iommu realize fail with a "not available" error from
PCI. Move the other device or remove it to start the machine.

Leave ICH9 at 00:1f.x. q35 still needs it for ISA, ACPI, and
GSI. Replacing it with an FCH would be a new machine type.

[1] https://git.kernel.org/linus/16f52863b2ec
    ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI
    config space")
[2] https://git.kernel.org/linus/c2ff5cf5294b
    ("iommu/amd: Work around wrong IOAPIC device-id in IVRS
    table")

Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 hw/i386/amd_iommu.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
 hw/i386/amd_iommu.h |  2 ++
 2 files changed, 67 insertions(+)

diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b28ef60..f1b446db0870 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -2725,6 +2725,35 @@ out:
     return bus;
 }
 
+/*
+ * IVRS names 00:14.0 as the southbridge IOAPIC SID. That is an FCH
+ * function on AMD. q35 still has ICH9 LPC/SMBus at 00:1f.x for ISA
+ * and ACPI.
+ *
+ * Guest software treats this SID as the southbridge IOAPIC only when
+ * PCI class is SMBus or ISA bridge. Put an SMBus-class stub here with
+ * AMD FCH SMBus ids and no BARs.
+ *
+ * Only one stub can exist at 00:14.0. If an earlier IOMMU instance
+ * already created it, reuse it. Any other device at 00:14.0 still
+ * fails realize.
+ */
+static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
+{
+    PCIDevice *existing = pci_find_device(bus, pci_bus_num(bus),
+                                          PCI_DEVFN(0x14, 0));
+    PCIDevice *stub;
+
+    if (existing &&
+        object_dynamic_cast(OBJECT(existing), TYPE_AMDVI_FCH_STUB)) {
+        return true;
+    }
+
+    stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
+
+    return pci_realize_and_unref(stub, bus, errp);
+}
+
 static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
 {
     DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
@@ -2734,6 +2763,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
     X86MachineState *x86ms = X86_MACHINE(ms);
     PCIBus *iommu_bus;
 
+    /*
+     * Claim 00:14.0 before AMDVI-PCI is realized. That PCI function
+     * is auto-assigned; fixed DEVFN devices, then auto-assign.
+     */
+    if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
+        return;
+    }
+
     if (s->pci_id) {
         PCIDevice *pdev = NULL;
         int ret = pci_qdev_find_device(s->pci_id, &pdev);
@@ -2878,6 +2915,33 @@ static const TypeInfo amdvi_pci = {
     },
 };
 
+static void amdvi_fch_stub_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+
+    k->vendor_id = PCI_VENDOR_ID_AMD;
+    k->device_id = 0x790b; /* FCH SMBus at 00:14.0 */
+    k->class_id = PCI_CLASS_SERIAL_SMBUS;
+    k->revision = 0;
+
+    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
+    dc->desc = "AMD FCH identity stub at 00:14.0";
+    dc->user_creatable = false;
+    dc->vmsd = &vmstate_pci_device;
+}
+
+static const TypeInfo amdvi_fch_stub = {
+    .name = TYPE_AMDVI_FCH_STUB,
+    .parent = TYPE_PCI_DEVICE,
+    .instance_size = sizeof(PCIDevice),
+    .class_init = amdvi_fch_stub_class_init,
+    .interfaces = (const InterfaceInfo[]) {
+        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
+        { },
+    },
+};
+
 static void amdvi_iommu_memory_region_class_init(ObjectClass *klass,
                                                  const void *data)
 {
@@ -2897,6 +2961,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
 static void amdvi_register_types(void)
 {
     type_register_static(&amdvi_pci);
+    type_register_static(&amdvi_fch_stub);
     type_register_static(&amdvi_sysbus);
     type_register_static(&amdvi_iommu_memory_region_info);
 }
diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
index 008e882724c1..f91cb9734e49 100644
--- a/hw/i386/amd_iommu.h
+++ b/hw/i386/amd_iommu.h
@@ -313,6 +313,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
 #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
 OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
 
+#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
+
 #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
 
 typedef struct AMDVIAddressSpace AMDVIAddressSpace;
-- 
2.43.0


