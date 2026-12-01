Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZCdH9+45
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYJkB-00061I-1M; Tue, 01 Dec 2026 04:01:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYJk5-00060x-Rw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:01:42 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYJk2-0001X0-QC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:01:41 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VSMw9phBp4fmViAY8meq1fL1Wn73IzWswHxwwsXyUDzXdK5YCesls2QPQfnMvCfv8ARRcKlnUsMdOP2HdJRABpBSva9TIeX/3zK9C65rwH2LmmgyM9NH0GbfMfDDOZBSjkeDHuowTC9UCWPLQqEyoc65PXs6b0ICKI3/aNzDOcp7mdmoB94N/98brTwRrqNkfgG1CEgrxYZSVs/4MSwTo0Gk/uIva22Xn2xg1ZpUQDlCJ6Sh/UTEemULo6skFWgx3AWXRDKGcPVzBG6tZlyxqnoHis9rohoykUwu3mmKTr2oZTNyMybPfbSH4JsCS3GBSQ//bQ9el4fByUf5e7S/HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IQ01Y2VfPpWL+jA0oPansZ3MD9MYZ5Tv4y3H3vxUW+g=;
 b=XcmC3azXMy9VXl7MfvXEEKiaF/k+kmgHCfBL2I6KPVU2D5RNfwwAYz4CoyjkAKOrx0iGP1Vm3tO1ydVmTOJnAe286EJOzN+Khj0KBcw18fezVl8+RmnynOhk0BTdpS31PMCCsekzJK7afTfkwWWcc/x86It9tzrDg2fdF+gzFpOMLnx25pNcvYOQ4Dl+LJLw1XinT+Hq1wrjKf4LgwqWO/9/pERLlUYBnyKVqyEJwRuSucvxUKFyMhHagdmrW/Sha9+T0qGtSCDRL6iY7h7epA4KPmiuLS0VBx3RZAO/xSez3y4tqFX+ywd9oqx/gJTU6PjY/tKT39M1eBt+i4sB0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IQ01Y2VfPpWL+jA0oPansZ3MD9MYZ5Tv4y3H3vxUW+g=;
 b=ZCdH9+45+uHduMCCCyG2VoNKGLHWor9PigS+QFC3kMS6nZ2Ta99qz7bHLPZHJfpnHe6Jxl3xIlVPvAbYLEAq8JFyAbLrBWNnVn3Ab6R6u7QGq2zDRalwebkm7CGHYvkP5/5kj9pr8Orf23W9XYTUbkA6iTbkZbWngpHmpTwf34k=
Received: from PH0PR07CA0006.namprd07.prod.outlook.com (2603:10b6:510:5::11)
 by IA1PR12MB6212.namprd12.prod.outlook.com (2603:10b6:208:3e4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.13; Tue, 1 Dec
 2026 09:01:30 +0000
Received: from SJ1PEPF000037A7.namprd04.prod.outlook.com
 (2603:10b6:510:5:cafe::a6) by PH0PR07CA0006.outlook.office365.com
 (2603:10b6:510:5::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:01:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037A7.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:01:29 +0000
Received: from [192.168.1.3] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:01:24 -0600
Message-ID: <d613d275-6128-42d8-b4c8-41dbf57e818a@amd.com>
Date: Tue, 1 Dec 2026 14:31:16 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, "Vasant.Hegde@amd.com" <Vasant.Hegde@amd.com>,
 "Suravee.Suthikulpanit@amd.com" <Suravee.Suthikulpanit@amd.com>
Subject: Re: [PATCH 3/6] acpi-build: i386/pc: Track vIOMMUs in a list
Content-Language: en-US
To: =?UTF-8?Q?Cl=C3=A9ment_MATHIEU--DRIF?= <clement.mathieu--drif@bull.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Alejandro Jimenez
 <alejandro.j.jimenez@oracle.com>, Ani Sinha <anisinha@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Jason Wang <jasowangio@gmail.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Richard
 Henderson" <richard.henderson@linaro.org>, Yi Liu <yi.l.liu@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
References: <20261130101237.1416-1-sarunkod@amd.com>
 <20261130101237.1416-4-sarunkod@amd.com>
 <b200bedc8eec7b92ead2265f04a77d692c9ec053.camel@bull.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <b200bedc8eec7b92ead2265f04a77d692c9ec053.camel@bull.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A7:EE_|IA1PR12MB6212:EE_
X-MS-Office365-Filtering-Correlation-Id: 875ce1bd-b2f5-4492-3f48-08df4f89b074
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|376014|7416014|36860700016|23010399003|18002099003|22082099003|13003099007|921020|56012099006|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006|261028144727099003|261021121427099003|261022105027099003|261026140227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 5H/rLwqVHMd+NLy9tTX8aVEAZzALz4Y5sfva2iNXNSB8f2qyjrN2GUpMBbpg1tWaaBvr39KJnG6E0T/MpIfanII27IiRpjZO5u68Hk3PnzK7jcYuHLx5jnwUDjztniUs+b3CK9ugWaP2JM5vRfOoypnM/3Ushy3xd3/fAn31dfAWbp8cRwdyNOL3O3uLa6czooa8vnZmCbRRnoqsToCHrjfNdIl4zS86/gSOuNWeQK0PvIcA3VNl6y7rkLtCtZ1ge/hpWB3n69/BcOdlYqq/SMVqkt5DrHuhcIvCQIungzDbCJl0Y1j7R1+R3ZV1ftl/E/QyMJqUC7wulE4uD5n8GINKCFKV54NEV4CQMOHQUS3Rbl1Y8hDlvk43BphW036o6NPPj8/5mNK25GhZ3gP7mcr/z3QdHMQQElftf8uilCX6wSrIMqbzp/G+9kqiSuy1cQpbimSutkvzqfJ22/AldZyMtgoBWb6uXQcsAx1qQYIqof4iZxI7klnk7ZpMTsV585v6J8J9/bGU816xWFed4P88i6cubvjJjzSevm4m8/Htc5IP/8rTWTdBmmJ2xbzkzQCzvx3S3O1vMWC9QiHOyHQASng23x36xnjBbPnmbEC35FJzcz4dLDjbBC19zRspk5WqaXrSEewdIxUgxplyvl5TOZoOd+boErLeQ1k+oqrgfmHW7rp5vJIRu3N/t+gOjs32c/ZCXH0X8HPj5JLC1fJd34ezQKR5Oe6J/34s20XKXUENgVbrG0LAeYEuHY6h
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(376014)(7416014)(36860700016)(23010399003)(18002099003)(22082099003)(13003099007)(921020)(56012099006)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KDEKsEeIaIgVMuljKSINEK1XSLz//ETovpTTfIa9Ri6tAo7jgdV3VlO3FXUd5PkjgQYT0ZOv2rid9/hkcgUO6CV4ePNizVctN0YfzaxGz/QRPg2pvGaaDbM95sobzXNXU79eN5KzEKmmX45+kTAbHKFOzeidPMmSIufROV/Z1T2oz0UeIaR0noElMCINxhPZBFgMkCJFvM2nxqnaVHXrIJrtdmmzlQncnqVZbpi3UGXAt3pY1dJXpYnELy4x0ZghPTkxpmbiLacmVxVuSWNSrgxAPT71INaXfi6/cmTJBhpWdzwucyg1rvevYWkuPqgzl1etiei4xRooVUoajmU0PfidaTGeu95EN/ddMw7jjc89msaoXhKrxXgoWujd+e6V20n9gicdrZBxH75DvYM6qzvGzsUESLz7AQz205kiRXgINUg/0s/V+jcsNOuWzyYV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:01:29.8446 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 875ce1bd-b2f5-4492-3f48-08df4f89b074
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6212
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=Sairaj.K@amd.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 1:02 PM, Clément MATHIEU--DRIF wrote:
> [Some people who received this message don't often get email from clement.mathieu--drif@bull.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Maybe stupid question but why do we remove x86_iommu_get_default?
> What is the difference between your approach and another one that would return the first element of the list from the function?
> 

Using first element of the list allows the transition from single IOMMU
to multiple IOMMU. I think in multiple IOMMU environment
x86_iommu_get_default() can be misleading hence I eliminated it. Next
patch iterates over this list to populate IVRS.

Thanks
Sairaj

> On Mon, 2026-11-30 at 15:42 +0530, Sairaj Kodilkar wrote:
>> Caution: External email. Do not open attachments or click links, unless this email comes from a known sender and you know the content is safe.
>>
>>
>> Hardware accelerated vIOMMU on AMD requires one vIOMMU per host IOMMU
>> that backs assigned devices, so a guest needs multiple vIOMMUs.
>>
>> Replace the single pcms->iommu pointer with a list of vIOMMUs in
>> creation order, so that the following patches can iterate over it to
>> build the IVRS IVHD entries per IOMMU. Replace the
>> x86_iommu_get_default() with the first IOMMU in the list to create ACPI
>> tables.
>>
>> Signed-off-by: Sairaj Kodilkar <[sarunkod@amd.com](mailto:sarunkod@amd.com)>
>> ---
>>  hw/i386/acpi-build.c        | 13 +++++++++----
>>  hw/i386/pc.c                | 31 +++++++++++++++++++++++--------
>>  hw/i386/x86-iommu-stub.c    |  5 -----
>>  hw/i386/x86-iommu.c         | 13 -------------
>>  include/hw/i386/pc.h        |  9 ++++++++-
>>  include/hw/i386/x86-iommu.h |  7 +------
>>  6 files changed, 41 insertions(+), 37 deletions(-)
>>
>> diff --git a/hw/i386/acpi-build.c b/hw/i386/acpi-build.c
>> index a2a04de15ba1..0aa31af8de5f 100644
>> --- a/hw/i386/acpi-build.c
>> +++ b/hw/i386/acpi-build.c
>> @@ -1650,7 +1650,8 @@ build_dmar_q35(GArray *table_data, BIOSLinker *linker, const char *oem_id,
>>      /* Root complex IOAPIC uses one path only */
>>      const size_t ioapic_scope_size = 6 /* device scope structure */ +
>>                                       2 /* 1 path entry */;
>> -    X86IOMMUState *iommu = x86_iommu_get_default();
>> +    PCMachineState *pcms = PC_MACHINE(qdev_get_machine());
>> +    X86IOMMUState *iommu = X86_IOMMU_DEVICE(QTAILQ_FIRST(&pcms->iommus)->dev);
>>      IntelIOMMUState *intel_iommu = INTEL_IOMMU_DEVICE(iommu);
>>      GArray *scope_blob = g_array_new(false, true, 1);
>>
>> @@ -1883,9 +1884,11 @@ static void
>>  build_amd_iommu(GArray *table_data, BIOSLinker *linker, const char *oem_id,
>>                  const char *oem_table_id)
>>  {
>> -    AMDVIState *s = AMD_IOMMU_DEVICE(x86_iommu_get_default());
>> +    PCMachineState *pcms = PC_MACHINE(qdev_get_machine());
>> +    PCIOMMUEntry *first = QTAILQ_FIRST(&pcms->iommus);
>> +    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(first->dev);
>> +    AMDVIState *s = AMD_IOMMU_DEVICE(x86_iommu);
>>      GArray *ivhd_blob = g_array_new(false, true, 1);
>> -    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(s);
>>      X86MachineState *x86ms = X86_MACHINE(qdev_get_machine());
>>      AcpiTable table = { .sig = "IVRS", .rev = 1, .oem_id = oem_id,
>>                          .oem_table_id = oem_table_id };
>> @@ -2050,7 +2053,8 @@ void acpi_build(AcpiBuildTables *tables, MachineState *machine)
>>  {
>>      PCMachineState *pcms = PC_MACHINE(machine);
>>      X86MachineState *x86ms = X86_MACHINE(machine);
>> -    DeviceState *iommu = pcms->iommu;
>> +    PCIOMMUEntry *iommu_entry = QTAILQ_FIRST(&pcms->iommus);
>> +    DeviceState *iommu = iommu_entry ? iommu_entry->dev : NULL;
>>      GArray *table_offsets;
>>      unsigned facs, dsdt, rsdt;
>>      AcpiPmInfo pm;
>> @@ -2177,6 +2181,7 @@ void acpi_build(AcpiBuildTables *tables, MachineState *machine)
>>          build_mcfg(tables_blob, tables->linker, &mcfg, x86ms->oem_id,
>>                     x86ms->oem_table_id);
>>      }
>> +    /* All vIOMMUs have the same type, so the first one selects the table */
>>      if (object_dynamic_cast(OBJECT(iommu), TYPE_AMD_IOMMU_DEVICE)) {
>>          acpi_add_table(table_offsets, tables_blob);
>>          build_amd_iommu(tables_blob, tables->linker, x86ms->oem_id,
>> diff --git a/hw/i386/pc.c b/hw/i386/pc.c
>> index f36fd02e9823..1b1101af0c79 100644
>> --- a/hw/i386/pc.c
>> +++ b/hw/i386/pc.c
>> @@ -1318,6 +1318,27 @@ static void pc_sp_mem_plug(const HotplugHandler *hotplug_dev,
>>      e820_add_entry(addr, size, E820_SOFT_RESERVED);
>>  }
>>
>> +static void pc_iommu_pre_plug(PCMachineState *pcms, DeviceState *dev,
>> +                              Error **errp)
>> +{
>> +    PCIOMMUEntry *entry;
>> +
>> +    if (!QTAILQ_EMPTY(&pcms->iommus)) {
>> +        error_setg(errp, "QEMU does not support multiple vIOMMUs "
>> +                   "for x86 yet.");
>> +        return;
>> +    }
>> +
>> +    if (object_dynamic_cast(OBJECT(dev), TYPE_X86_IOMMU_DEVICE)) {
>> +        X86_IOMMU_DEVICE(dev)->index = pcms->nr_iommus;
>> +    }
>> +
>> +    entry = g_new0(PCIOMMUEntry, 1);
>> +    entry->dev = dev;
>> +    QTAILQ_INSERT_TAIL(&pcms->iommus, entry, next);
>> +    pcms->nr_iommus++;
>> +}
>> +
>>  static void pc_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
>>                                            DeviceState *dev, Error **errp)
>>  {
>> @@ -1343,14 +1364,7 @@ static void pc_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
>>
>>      if (object_dynamic_cast(OBJECT(dev), TYPE_X86_IOMMU_DEVICE) ||
>>          object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI)) {
>> -        PCMachineState *pcms = PC_MACHINE(hotplug_dev);
>> -
>> -        if (pcms->iommu) {
>> -            error_setg(errp, "QEMU does not support multiple vIOMMUs "
>> -                       "for x86 yet.");
>> -            return;
>> -        }
>> -        pcms->iommu = dev;
>> +        pc_iommu_pre_plug(PC_MACHINE(hotplug_dev), dev, errp);
>>      } else if (object_dynamic_cast(OBJECT(dev), TYPE_HV_BALLOON)) {
>>          pc_hv_balloon_pre_plug(hotplug_dev, dev, errp);
>>      }
>> @@ -1621,6 +1635,7 @@ static void pc_machine_initfn(Object *obj)
>>      pcms->vmport = ON_OFF_AUTO_OFF;
>>  #endif /* CONFIG_VMPORT */
>>      pcms->max_ram_below_4g = 0; /* use default */
>> +    QTAILQ_INIT(&pcms->iommus);
>>      pcms->smbios_entry_point_type = pcmc->default_smbios_ep_type;
>>      pcms->south_bridge = pcmc->default_south_bridge;
>>
>> diff --git a/hw/i386/x86-iommu-stub.c b/hw/i386/x86-iommu-stub.c
>> index b0383d2290b1..c32d8266bdf6 100644
>> --- a/hw/i386/x86-iommu-stub.c
>> +++ b/hw/i386/x86-iommu-stub.c
>> @@ -27,11 +27,6 @@ void x86_iommu_iec_register_notifier(X86IOMMUState *iommu,
>>  {
>>  }
>>
>> -X86IOMMUState *x86_iommu_get_default(void)
>> -{
>> -    return NULL;
>> -}
>> -
>>  X86IOMMUState *x86_iommu_device_get(PCIDevice *dev)
>>  {
>>      return NULL;
>> diff --git a/hw/i386/x86-iommu.c b/hw/i386/x86-iommu.c
>> index 601db5cfea09..160bdf9df93a 100644
>> --- a/hw/i386/x86-iommu.c
>> +++ b/hw/i386/x86-iommu.c
>> @@ -78,19 +78,6 @@ void x86_iommu_irq_to_msi_message(X86IOMMUIrq *irq, MSIMessage *msg_out)
>>      msg_out->data = msg.msi_data;
>>  }
>>
>> -X86IOMMUState *x86_iommu_get_default(void)
>> -{
>> -    MachineState *ms = MACHINE(qdev_get_machine());
>> -    PCMachineState *pcms =
>> -        PC_MACHINE(object_dynamic_cast(OBJECT(ms), TYPE_PC_MACHINE));
>> -
>> -    if (pcms &&
>> -        object_dynamic_cast(OBJECT(pcms->iommu), TYPE_X86_IOMMU_DEVICE)) {
>> -        return X86_IOMMU_DEVICE(pcms->iommu);
>> -    }
>> -    return NULL;
>> -}
>> -
>>  X86IOMMUState *x86_iommu_device_get(PCIDevice *dev)
>>  {
>>      PCIBus *iommu_bus;
>> diff --git a/include/hw/i386/pc.h b/include/hw/i386/pc.h
>> index 844ae835784f..278a28e56d5a 100644
>> --- a/include/hw/i386/pc.h
>> +++ b/include/hw/i386/pc.h
>> @@ -16,6 +16,11 @@
>>
>>  #define MAX_IDE_BUS 2
>>
>> +typedef struct PCIOMMUEntry {
>> +    DeviceState *dev;
>> +    QTAILQ_ENTRY(PCIOMMUEntry) next;
>> +} PCIOMMUEntry;
>> +
>>  /**
>>   * PCMachineState:
>>   * @acpi_dev: link to ACPI PM device that performs ACPI hotplug handling
>> @@ -35,7 +40,9 @@ typedef struct PCMachineState {
>>      I2CBus *smbus;
>>      PFlashCFI01 *flash[2];
>>      ISADevice *pcspk;
>> -    DeviceState *iommu;
>> +    /* vIOMMUs in creation order; all of them have the same type */
>> +    QTAILQ_HEAD(, PCIOMMUEntry) iommus;
>> +    unsigned int nr_iommus;
>>      BusState *idebus[MAX_IDE_BUS];
>>
>>      Object *alias_pcspk;
>> diff --git a/include/hw/i386/x86-iommu.h b/include/hw/i386/x86-iommu.h
>> index 32cae9facfcd..05feff5c925c 100644
>> --- a/include/hw/i386/x86-iommu.h
>> +++ b/include/hw/i386/x86-iommu.h
>> @@ -66,6 +66,7 @@ struct X86IOMMUState {
>>      bool dma_translation;       /* Whether vIOMMU supports DMA translation */
>>      QLIST_HEAD(, IEC_Notifier) iec_notifiers; /* IEC notify list */
>>      bool notify_list_inited;    /* Whether IEC notifier is initiated*/
>> +    unsigned int index;         /* Instance number, set by the machine */
>>  };
>>
>>  bool x86_iommu_ir_supported(X86IOMMUState *s);
>> @@ -129,12 +130,6 @@ struct X86IOMMU_MSIMessage {
>>      };
>>  };
>>
>> -/**
>> - * x86_iommu_get_default - get default IOMMU device
>> - * @return: pointer to default IOMMU device
>> - */
>> -X86IOMMUState *x86_iommu_get_default(void);
>> -
>>  /**
>>   * x86_iommu_device_get - get IOMMU device for given PCI device
>>   * @return: pointer to default IOMMU device
>> --
>> 2.34.1
>>


