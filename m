Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621EB606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OZiVov2h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyRd-000201-TB; Mon, 30 Nov 2026 05:17:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xXyRb-0001wZ-4S
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:17:11 -0500
Received: from mail-westcentralusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c112::5] helo=CY7PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xXyRY-0000uD-EK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:17:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KUSIvazkB+64G3UNPDPjgxQR2Sgv5COM5rPtj6aN85a8j+78veweA36oLkTENGL0xnRBjuhbWOY6FKZV34cYedyXIWq/7AnuJ5OJWGEdlyCE4VVVTI2wEiwBzSLImBP1JMm7FfOCMzFJCzSNuka8/vnsWcIQCzpxw/tZ8apyNIm6QGtaHhQ4ZGyzQ6KFxjRh/Zf6i2r0canj1MCw6ZUiViaH+zG0muyQPqEylDaCRE4z2fXtgk5W6UGm+RDiAsZZtw6vBDkZ9Wcb0iRJj0zHkFzY8lA/zDqvubk2ZfuS57ukUwuR77tcFzqmwkxAkU83BuNvmxKmlJUhajjUcM+NjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zg2RxlA2QqIkuOl630aQcP+HJ7J0SAfDQ5YBuWSs3Is=;
 b=ZymC92IB9rXk+Atm/hHvzag0rhf2WrINk9k6X83hVeX1rmnMENXsEJAHGbjXpUei4Rnt2fjTTMGtbhEqawjPskC/6ZI5+ve3ZITk1Kut2j6S4unH8h0CiBo8ztkk9MBBDbFk0R89g4Zpex1flg6r1Yjfo40gUTKVXQN61Y1Jjgw9AGBBkluhUtexpZuwc8kkgR4NR+q7AiRGqnTLFidddxeNpbsCU7sHjLig9QjFWGHl9l2QVIG1mmMZYjlYgGHWuzPfySt1Zoq7t7z560Utd6ewbf8vI1TR77YfiEZjSAQbf+6lDsh2VxItgRXzhpWoijEiEqvEGIgTXJBhEdbedQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zg2RxlA2QqIkuOl630aQcP+HJ7J0SAfDQ5YBuWSs3Is=;
 b=OZiVov2hECbeank3Wk6WBuRahLJ+XYbYWq+38xcNhUIvQ+35qlj65dcHL+axGJ9t6Es1E1LD3qBJ/OdgukV6zRui2Xa+5ZG+R4Bq+gqLoDojDMhWz7eWz7JYufBkPGmo6w5mon+tQIF/jHVDJWTN2NsQEgoNqYraEG6sdP1s6CA=
Received: from SJ0PR03CA0264.namprd03.prod.outlook.com (2603:10b6:a03:3a0::29)
 by SA1PR12MB8888.namprd12.prod.outlook.com (2603:10b6:806:38a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:17:02 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::62) by SJ0PR03CA0264.outlook.office365.com
 (2603:10b6:a03:3a0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:17:01 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:17:01 +0000
Received: from BLR-L1-SARUNKOD.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:16:56 -0600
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
Subject: [PATCH 3/6] acpi-build: i386/pc: Track vIOMMUs in a list
Date: Mon, 30 Nov 2026 15:42:34 +0530
Message-ID: <20261130101237.1416-4-sarunkod@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|SA1PR12MB8888:EE_
X-MS-Office365-Filtering-Correlation-Id: 62e6cd3c-ef82-4743-5560-08df4ecb1312
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|921020|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: DQia0VGX2xOscG95gbq5TKkySTflPg+WqLrFpewYhYgERzQ6d98wGT2a3Tpqd9YQ0N0cR7nmE7e9vhfBJ0SAhKpoWqir7Fj2OulCYZNAESC3ZvEs0H4e6vZJAlCCpDEnU9r2jmEJgq2rfDYJZsbO/9PMAeuftdfFux8tEZoqykB6CPYIZlpm1FJs6gqhtwa/JgkIsxRpDxyBYX4xlcBIqteTUKBtkxS5HQcq0bC/58EcHOqL8FiBTUXnw/vC5VOBN+Pzpm1F6nHuRyecV4rlTvqhlRALP8xtfEQUjaRpqxAv4cjfAy41434ox28uSWIB1XHXm0XBmAxzQcFF/aPTAil41jDnW6/g0sThREufUsMSI7Ro7NxMPIMwQXQUYKSt8iH3cmF08kCStNpX3pb1Z55DpKgRk6XS62oDJkYcNFQ7H2m+3thBhc/y4+X8av/5J3ZxmqpXRCB+jR0PFzpxve9XBdL8aax3hXKvC+Eq5oO6Hm3WPhKpUMKm7e0gMsUajRsLeSSigCNvMaA3tVy01kBDA4AotDH7ITs6m+iZ63lSpRSsyOW1s2x/IZKIqUiuKBNarc/i8ZPDFgf2qfkqW4l2wZ/4HJtfgvXby5NEW9zKhlzMtcXrHg50dwjIRCQv0e7cf716sXC/E+rTIwTaCfl64f4c47D0Uk6zR425WbRDkX6U05ad9Zfg/3GLBn6dzTNizJtLjZc0ycaI+J+7BytHyfKs/a6cQNdUTEm3tO/tC1uMy2FGvMN9SVqAy6Cv
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /U9pHN80Nxjip5yEty1NsZgS/NPeHlXFkvaQgYq8CgyL82D9O/z4NLbhoqiaa9BDJWqpwueyh594e94I2uAv4bB5sDo4UhmuYcJnbSrzhVl/2w3j/3PYJqpsseVFEOZxT5TpHo5LJ7DrW2qYg5VJNFBHKaYH0SCxOgbpne82jaNMx/B9s0XRZuhmEG+A/fjati27P5+VrfYknuPItWYN6CZLcCBSKf4RUXoaH3wlo2ige7B1Rn/x1kOgB69tJyWDAh/MTB19jK9JshAq94TTfbyKS7k+737a+HR4eR96KJGCxxWYwW1FjWGVY+98qYWI4gFZm92Fr57ZK6LNL1Ey2Zxtd/6/eNlf3+B4QNiAAKXcf3i550UG3kG9OI9cTswVRJCYw3azss9hftWjFIdk8nqCU56A693lEw6csVthYlPvzAbtMauGPgmRv/BuDeeH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:17:01.4181 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62e6cd3c-ef82-4743-5560-08df4ecb1312
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8888
Received-SPF: pass client-ip=2a01:111:f403:c112::5;
 envelope-from=Sairaj.K@amd.com;
 helo=CY7PR03CU001.outbound.protection.outlook.com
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

Hardware accelerated vIOMMU on AMD requires one vIOMMU per host IOMMU
that backs assigned devices, so a guest needs multiple vIOMMUs.

Replace the single pcms->iommu pointer with a list of vIOMMUs in
creation order, so that the following patches can iterate over it to
build the IVRS IVHD entries per IOMMU. Replace the
x86_iommu_get_default() with the first IOMMU in the list to create ACPI
tables.

Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 hw/i386/acpi-build.c        | 13 +++++++++----
 hw/i386/pc.c                | 31 +++++++++++++++++++++++--------
 hw/i386/x86-iommu-stub.c    |  5 -----
 hw/i386/x86-iommu.c         | 13 -------------
 include/hw/i386/pc.h        |  9 ++++++++-
 include/hw/i386/x86-iommu.h |  7 +------
 6 files changed, 41 insertions(+), 37 deletions(-)

diff --git a/hw/i386/acpi-build.c b/hw/i386/acpi-build.c
index a2a04de15ba1..0aa31af8de5f 100644
--- a/hw/i386/acpi-build.c
+++ b/hw/i386/acpi-build.c
@@ -1650,7 +1650,8 @@ build_dmar_q35(GArray *table_data, BIOSLinker *linker, const char *oem_id,
     /* Root complex IOAPIC uses one path only */
     const size_t ioapic_scope_size = 6 /* device scope structure */ +
                                      2 /* 1 path entry */;
-    X86IOMMUState *iommu = x86_iommu_get_default();
+    PCMachineState *pcms = PC_MACHINE(qdev_get_machine());
+    X86IOMMUState *iommu = X86_IOMMU_DEVICE(QTAILQ_FIRST(&pcms->iommus)->dev);
     IntelIOMMUState *intel_iommu = INTEL_IOMMU_DEVICE(iommu);
     GArray *scope_blob = g_array_new(false, true, 1);
 
@@ -1883,9 +1884,11 @@ static void
 build_amd_iommu(GArray *table_data, BIOSLinker *linker, const char *oem_id,
                 const char *oem_table_id)
 {
-    AMDVIState *s = AMD_IOMMU_DEVICE(x86_iommu_get_default());
+    PCMachineState *pcms = PC_MACHINE(qdev_get_machine());
+    PCIOMMUEntry *first = QTAILQ_FIRST(&pcms->iommus);
+    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(first->dev);
+    AMDVIState *s = AMD_IOMMU_DEVICE(x86_iommu);
     GArray *ivhd_blob = g_array_new(false, true, 1);
-    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(s);
     X86MachineState *x86ms = X86_MACHINE(qdev_get_machine());
     AcpiTable table = { .sig = "IVRS", .rev = 1, .oem_id = oem_id,
                         .oem_table_id = oem_table_id };
@@ -2050,7 +2053,8 @@ void acpi_build(AcpiBuildTables *tables, MachineState *machine)
 {
     PCMachineState *pcms = PC_MACHINE(machine);
     X86MachineState *x86ms = X86_MACHINE(machine);
-    DeviceState *iommu = pcms->iommu;
+    PCIOMMUEntry *iommu_entry = QTAILQ_FIRST(&pcms->iommus);
+    DeviceState *iommu = iommu_entry ? iommu_entry->dev : NULL;
     GArray *table_offsets;
     unsigned facs, dsdt, rsdt;
     AcpiPmInfo pm;
@@ -2177,6 +2181,7 @@ void acpi_build(AcpiBuildTables *tables, MachineState *machine)
         build_mcfg(tables_blob, tables->linker, &mcfg, x86ms->oem_id,
                    x86ms->oem_table_id);
     }
+    /* All vIOMMUs have the same type, so the first one selects the table */
     if (object_dynamic_cast(OBJECT(iommu), TYPE_AMD_IOMMU_DEVICE)) {
         acpi_add_table(table_offsets, tables_blob);
         build_amd_iommu(tables_blob, tables->linker, x86ms->oem_id,
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index f36fd02e9823..1b1101af0c79 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -1318,6 +1318,27 @@ static void pc_sp_mem_plug(const HotplugHandler *hotplug_dev,
     e820_add_entry(addr, size, E820_SOFT_RESERVED);
 }
 
+static void pc_iommu_pre_plug(PCMachineState *pcms, DeviceState *dev,
+                              Error **errp)
+{
+    PCIOMMUEntry *entry;
+
+    if (!QTAILQ_EMPTY(&pcms->iommus)) {
+        error_setg(errp, "QEMU does not support multiple vIOMMUs "
+                   "for x86 yet.");
+        return;
+    }
+
+    if (object_dynamic_cast(OBJECT(dev), TYPE_X86_IOMMU_DEVICE)) {
+        X86_IOMMU_DEVICE(dev)->index = pcms->nr_iommus;
+    }
+
+    entry = g_new0(PCIOMMUEntry, 1);
+    entry->dev = dev;
+    QTAILQ_INSERT_TAIL(&pcms->iommus, entry, next);
+    pcms->nr_iommus++;
+}
+
 static void pc_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
                                           DeviceState *dev, Error **errp)
 {
@@ -1343,14 +1364,7 @@ static void pc_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
 
     if (object_dynamic_cast(OBJECT(dev), TYPE_X86_IOMMU_DEVICE) ||
         object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI)) {
-        PCMachineState *pcms = PC_MACHINE(hotplug_dev);
-
-        if (pcms->iommu) {
-            error_setg(errp, "QEMU does not support multiple vIOMMUs "
-                       "for x86 yet.");
-            return;
-        }
-        pcms->iommu = dev;
+        pc_iommu_pre_plug(PC_MACHINE(hotplug_dev), dev, errp);
     } else if (object_dynamic_cast(OBJECT(dev), TYPE_HV_BALLOON)) {
         pc_hv_balloon_pre_plug(hotplug_dev, dev, errp);
     }
@@ -1621,6 +1635,7 @@ static void pc_machine_initfn(Object *obj)
     pcms->vmport = ON_OFF_AUTO_OFF;
 #endif /* CONFIG_VMPORT */
     pcms->max_ram_below_4g = 0; /* use default */
+    QTAILQ_INIT(&pcms->iommus);
     pcms->smbios_entry_point_type = pcmc->default_smbios_ep_type;
     pcms->south_bridge = pcmc->default_south_bridge;
 
diff --git a/hw/i386/x86-iommu-stub.c b/hw/i386/x86-iommu-stub.c
index b0383d2290b1..c32d8266bdf6 100644
--- a/hw/i386/x86-iommu-stub.c
+++ b/hw/i386/x86-iommu-stub.c
@@ -27,11 +27,6 @@ void x86_iommu_iec_register_notifier(X86IOMMUState *iommu,
 {
 }
 
-X86IOMMUState *x86_iommu_get_default(void)
-{
-    return NULL;
-}
-
 X86IOMMUState *x86_iommu_device_get(PCIDevice *dev)
 {
     return NULL;
diff --git a/hw/i386/x86-iommu.c b/hw/i386/x86-iommu.c
index 601db5cfea09..160bdf9df93a 100644
--- a/hw/i386/x86-iommu.c
+++ b/hw/i386/x86-iommu.c
@@ -78,19 +78,6 @@ void x86_iommu_irq_to_msi_message(X86IOMMUIrq *irq, MSIMessage *msg_out)
     msg_out->data = msg.msi_data;
 }
 
-X86IOMMUState *x86_iommu_get_default(void)
-{
-    MachineState *ms = MACHINE(qdev_get_machine());
-    PCMachineState *pcms =
-        PC_MACHINE(object_dynamic_cast(OBJECT(ms), TYPE_PC_MACHINE));
-
-    if (pcms &&
-        object_dynamic_cast(OBJECT(pcms->iommu), TYPE_X86_IOMMU_DEVICE)) {
-        return X86_IOMMU_DEVICE(pcms->iommu);
-    }
-    return NULL;
-}
-
 X86IOMMUState *x86_iommu_device_get(PCIDevice *dev)
 {
     PCIBus *iommu_bus;
diff --git a/include/hw/i386/pc.h b/include/hw/i386/pc.h
index 844ae835784f..278a28e56d5a 100644
--- a/include/hw/i386/pc.h
+++ b/include/hw/i386/pc.h
@@ -16,6 +16,11 @@
 
 #define MAX_IDE_BUS 2
 
+typedef struct PCIOMMUEntry {
+    DeviceState *dev;
+    QTAILQ_ENTRY(PCIOMMUEntry) next;
+} PCIOMMUEntry;
+
 /**
  * PCMachineState:
  * @acpi_dev: link to ACPI PM device that performs ACPI hotplug handling
@@ -35,7 +40,9 @@ typedef struct PCMachineState {
     I2CBus *smbus;
     PFlashCFI01 *flash[2];
     ISADevice *pcspk;
-    DeviceState *iommu;
+    /* vIOMMUs in creation order; all of them have the same type */
+    QTAILQ_HEAD(, PCIOMMUEntry) iommus;
+    unsigned int nr_iommus;
     BusState *idebus[MAX_IDE_BUS];
 
     Object *alias_pcspk;
diff --git a/include/hw/i386/x86-iommu.h b/include/hw/i386/x86-iommu.h
index 32cae9facfcd..05feff5c925c 100644
--- a/include/hw/i386/x86-iommu.h
+++ b/include/hw/i386/x86-iommu.h
@@ -66,6 +66,7 @@ struct X86IOMMUState {
     bool dma_translation;       /* Whether vIOMMU supports DMA translation */
     QLIST_HEAD(, IEC_Notifier) iec_notifiers; /* IEC notify list */
     bool notify_list_inited;    /* Whether IEC notifier is initiated*/
+    unsigned int index;         /* Instance number, set by the machine */
 };
 
 bool x86_iommu_ir_supported(X86IOMMUState *s);
@@ -129,12 +130,6 @@ struct X86IOMMU_MSIMessage {
     };
 };
 
-/**
- * x86_iommu_get_default - get default IOMMU device
- * @return: pointer to default IOMMU device
- */
-X86IOMMUState *x86_iommu_get_default(void);
-
 /**
  * x86_iommu_device_get - get IOMMU device for given PCI device
  * @return: pointer to default IOMMU device
-- 
2.34.1


