Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD43606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZbCH6LqG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdokN-0003a4-BE; Wed, 16 Dec 2026 08:08:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdokJ-0003Yt-5g
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:08:39 -0500
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdokG-0001uA-JR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:08:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yxQueUDBkz21qHoHfHVm0IrIB9Dz87wqLupZVo+iRZhiyR7jSaKJYIAeYV3q2u4qCrpzGjg0oxAn2Z2v5A+BD9LyRxgRejNi3NgE3hpIrbaVXuw648ESBmIFSJAm3RwI8ET7sqEyvzik6U39m59dEqSGrxNhXq7MVOdE8OTWAaw+rUIlhPgy9IbDTYH9lBLR+xcVXVJP0PMhtpwW/LWQkEJ1loy4+gUd6PzBmTeHkUp1o6qn78xHolZQu2WB1sQyPrZhkqOgPp8OBesjGnjHBTJtW/3KHg+NzW5h252P91kl6Tum3eyjsKtnM3APr3pcvddjV1BzKEdD5lXu/yyE+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dabfifDdQeeRJaL/lG/JGbBPeheusqB4bO2NHCvN05I=;
 b=wJktNG7s9zCVsmhdCLW9oycnU2GtkUcaXcVeqe5+rqWuYH8lNPielLwx3rhhe3UAVqeMD2/I5Tg7aobp34eo8HLkzhHdkc5xS53whf70D9huz7xO4FldlR8xaSb+HlHpmy6x+3Dgn46R5QM4AIwkioZpwlG7LdpL5wcS7c+bVx/ztKAQmnRmwByrjBPvXZ4AD3qr5rhY0azsAi327lJ9BV0/ImQPwjKid6E/thZNteOa0XdQgqSF5Txo5F1dKIdY+ifKAOcTF/ukkSvV5Q7HmlpaFkXPkwT4v0BVa0lj7jUncoObm+RH5wNTXk/69+2uf64S8jPTF2Fpyk9AZffXzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dabfifDdQeeRJaL/lG/JGbBPeheusqB4bO2NHCvN05I=;
 b=ZbCH6LqG0E1q4fWZkt43ge2H6ZHXtb7AJp/5w5pYTk1LcyFlcsPPPq47dN99I2WT8nQvMdNToc9OP1c1ZGQYnoY7dPo6dW9THFI/fjQtdJhZiL/9Jl+0ROAGSSRUCz6llT8GSbBtFXmvr7mIkWYfnV6BQd57bb/xGR+fyl1dP/c=
Received: from CH0PR03CA0096.namprd03.prod.outlook.com (2603:10b6:610:cd::11)
 by PH7PR12MB7017.namprd12.prod.outlook.com (2603:10b6:510:1b7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:08:26 +0000
Received: from CH1PEPF0005BD61.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::62) by CH0PR03CA0096.outlook.office365.com
 (2603:10b6:610:cd::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 13:08:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD61.mail.protection.outlook.com (10.167.244.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 13:08:26 +0000
Received: from [192.168.1.47] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 07:08:22 -0600
Message-ID: <a907ee76-bfc7-4b9f-b468-d8a7ba9758d0@amd.com>
Date: Wed, 16 Dec 2026 18:38:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, <qemu-devel@nongnu.org>, Alejandro Jimenez
 <alejandro.j.jimenez@oracle.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Richard Henderson
 <richard.henderson@linaro.org>, Fabiano Rosas <farosas@suse.de>, "Laurent
 Vivier" <lvivier@redhat.com>, Igor Mammedov <imammedo@redhat.com>, Ani Sinha
 <anisinha@redhat.com>
Subject: Re: [PATCH v2 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
Content-Language: en-US
To: Ankit Soni <Ankit.Soni@amd.com>
References: <cover.1796205050.git.Ankit.Soni@amd.com>
 <b11009278018bdd885f35b9e5b8b6d0852fd5446.1796205050.git.Ankit.Soni@amd.com>
 <48424963-af2e-4194-84dd-aaec61486a02@amd.com>
 <fvmihn6qbx4aormwto5yfp4ltpowisbfag4oyxhvrpcjuivmam@eagmd52lhnd5>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <fvmihn6qbx4aormwto5yfp4ltpowisbfag4oyxhvrpcjuivmam@eagmd52lhnd5>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD61:EE_|PH7PR12MB7017:EE_
X-MS-Office365-Filtering-Correlation-Id: 134996eb-353a-4509-59df-08df5b75abc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|56012099006|4143699003|11063799006|6133799003|13003099007|18002099003|22082099003|261026140227099003|261021135927099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: SrE+I9Mq+2Nu/009cxvN8LgWUfH/G6mwmUQAO+vRuYfqP9DwwnE/VmxN61Tqo4+cStYLFpSvq/1BiL7W0TCqBHrjGvrnlH+JKwWiZ0AbkcD//lWFC+CLWj7pwnkvRBp4wcPMVTOd5CUbCzXFvAalxSi9RW9L0e6cXTw0cTXylogDzMDxMiDuEgF9oyXwNJEI979vJANeEFZse+ZQoLG9R5QSCuR9W3Ri/X7fYe8CG89CI1DAupU3TM69tWUUlVMGqBOZxCjVEkwtec5QyX5g8MEy3H52zpiBXI/QFKXo2pclo43Je3jyYGGO1HkviLZ+f2FQVp90aaV+2TokRWAG1FJBfzD5TRTyUqexARyJp8uLQwjf9LqCkEDWjOHoyrpaMHZdWyVQI+S997MpO38zi9uaO2lNqREmicGa1MXr3ZRkFakKEjvMaVG4SODLdtBFoLOs8LljQs+Yd1zt3+9Oe5/Wpx0Af/xva6pglk3mAMVwna0fthH+FnnjUpPEOWQONGAiUordLxW0/5Tn6tuLzKWmg4p7dxshTTdOcQ162ElujrH+oZVIlbT1z6iPZQaq/Ka6gMw0P1eQdry6h6Go0J1PpdV7NWiFY8ZACi9UdGMH2QU6X/i9p/+p5JcfUV5bfAQcZ7z66/KWNo2vXlwb4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(13003099007)(18002099003)(22082099003)(261026140227099003)(261021135927099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kPsPOu7ZqwSkHPaWzznfpo5a8WAGQ/qe29uyolx0Wlg+loVnbm0/WOJRtzF1T5+pdkrAEhjAU7ztORNZyRE1F+idZfR53exDmAvrY7OGjj8KFsQHMBlcB5TJc+xdKTJ8NslEtOFx2Vss32QNJlhh4lZzl86kUtbPW7h4lT0080SiS6cREUOcrRQGt/P4uvW8g6BkFYmWU7nrel9V6jJkTcBWI9wBEEBR0Hy8cHQAgdgAFpq3xttWMI+QQg6OeSJNcGTFrxUQwkEcJzApJ0aHbZMS/7Ml7EGJ//S86/cdksJUfX6HNwIJ8ZM1LKHoQNDQxXxU8TrPS1sLkTKjUAo5tmWOTPQSH58jfe+tAUfbVzQD+ujiUSfur7B3WFySxqfsq41cO6EZ0e8sIWJLCTB3+GZZt/3pUFMbo/RcEi6NjGrfeiKvKDywxBnLR2i1x0hR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:08:26.0601 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 134996eb-353a-4509-59df-08df5b75abc3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD61.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7017
Received-SPF: pass client-ip=2a01:111:f403:c007::2;
 envelope-from=Sairaj.K@amd.com;
 helo=MW6PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 4:23 PM, Ankit Soni wrote:
> On Wed, Dec 16, 2026 at 11:46:55AM +0530, Sairaj Kodilkar wrote:
>>
>>
>> On 12/2/2026 8:16 PM, Ankit Soni wrote:
>>> QEMU IVRS type 0x48 names 00:14.0 as the southbridge IOAPIC SID.
>>> q35 puts the ICH9 southbridge at 00:1f.x, and the PCI class at
>>> 00:14.0 is empty.
>>>
>>> The Linux driver takes the SID from IVRS and reads PCI class at
>>> that address [1]. SMBus or ISA bridge there means a valid FCH.
>>> Any other class, including an empty slot (0xffff), fails.
>>> QEMU leaves that SID empty, so the guest fails the check and
>>> interrupt remapping stays off. Linux does that because a wrong
>>> SID with remapping left on panics the timer at boot [2].
>>>
>>> When amd-iommu is realized, create an SMBus-class PCI stub at
>>> 00:14.0 with no BARs. Use vendor/device 1022:790b, the FCH SMBus
>>> at 00:14.0 on AMD hardware. Do that before AMDVI-PCI auto-assign.
>>>
>>> Only one stub can exist at 00:14.0. If the stub is already there,
>>> for example made for an earlier amd-iommu instance, reuse it.
>>>
>>> If another device is already at 00:14.0, adding the FCH stub fails.
>>> That makes amd-iommu realize fail with a "not available" error from
>>> PCI. Move the other device or remove it to start the machine.
>>>
>>> Leave ICH9 at 00:1f.x. q35 still needs it for ISA, ACPI, and
>>> GSI. Replacing it with an FCH would be a new machine type.
>>>
>>> [1] https://git.kernel.org/linus/16f52863b2ec
>>>     ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI
>>>     config space")
>>> [2] https://git.kernel.org/linus/c2ff5cf5294b
>>>     ("iommu/amd: Work around wrong IOAPIC device-id in IVRS
>>>     table")
>>>
>>> Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
>>> Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
>>> ---
>>>  hw/i386/amd_iommu.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
>>>  hw/i386/amd_iommu.h |  2 ++
>>>  2 files changed, 67 insertions(+)
>>>
>>> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
>>> index be4b9b28ef60..f1b446db0870 100644
>>> --- a/hw/i386/amd_iommu.c
>>> +++ b/hw/i386/amd_iommu.c
>>> @@ -2725,6 +2725,35 @@ out:
>>>      return bus;
>>>  }
>>>  
>>> +/*
>>> + * IVRS names 00:14.0 as the southbridge IOAPIC SID. That is an FCH
>>> + * function on AMD. q35 still has ICH9 LPC/SMBus at 00:1f.x for ISA
>>> + * and ACPI.
>>> + *
>>> + * Guest software treats this SID as the southbridge IOAPIC only when
>>> + * PCI class is SMBus or ISA bridge. Put an SMBus-class stub here with
>>> + * AMD FCH SMBus ids and no BARs.
>>> + *
>>> + * Only one stub can exist at 00:14.0. If an earlier IOMMU instance
>>> + * already created it, reuse it. Any other device at 00:14.0 still
>>> + * fails realize.
>>> + */
>>> +static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
>>> +{
>>> +    PCIDevice *existing = pci_find_device(bus, pci_bus_num(bus),
>>> +                                          PCI_DEVFN(0x14, 0));
>>> +    PCIDevice *stub;
>>> +
>>> +    if (existing &&
>>> +        object_dynamic_cast(OBJECT(existing), TYPE_AMDVI_FCH_STUB)) {
>>> +        return true;
>>> +    }
>>> +
>>> +    stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
>>> +
>>> +    return pci_realize_and_unref(stub, bus, errp);
>>> +}
>>> +
>>>  static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>>>  {
>>>      DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
>>> @@ -2734,6 +2763,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>>>      X86MachineState *x86ms = X86_MACHINE(ms);
>>>      PCIBus *iommu_bus;
>>>  
>>> +    /*
>>> +     * Claim 00:14.0 before AMDVI-PCI is realized. That PCI function
>>> +     * is auto-assigned; fixed DEVFN devices, then auto-assign.
>>> +     */
>>> +    if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
>>> +        return;
>>> +    }
>>> +
>>>      if (s->pci_id) {
>>>          PCIDevice *pdev = NULL;
>>>          int ret = pci_qdev_find_device(s->pci_id, &pdev);
>>> @@ -2878,6 +2915,33 @@ static const TypeInfo amdvi_pci = {
>>>      },
>>>  };
>>>  
>>> +static void amdvi_fch_stub_class_init(ObjectClass *klass, const void *data)
>>> +{
>>> +    DeviceClass *dc = DEVICE_CLASS(klass);
>>> +    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
>>> +
>>> +    k->vendor_id = PCI_VENDOR_ID_AMD;
>>> +    k->device_id = 0x790b; /* FCH SMBus at 00:14.0 */
>>> +    k->class_id = PCI_CLASS_SERIAL_SMBUS;
>>> +    k->revision = 0;
>>> +
>>> +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
>>> +    dc->desc = "AMD FCH identity stub at 00:14.0";
>>> +    dc->user_creatable = false;
>>> +    dc->vmsd = &vmstate_pci_device;
>>> +}
>>> +
>>> +static const TypeInfo amdvi_fch_stub = {
>>> +    .name = TYPE_AMDVI_FCH_STUB,
>>> +    .parent = TYPE_PCI_DEVICE,
>>> +    .instance_size = sizeof(PCIDevice),
>>> +    .class_init = amdvi_fch_stub_class_init,
>>> +    .interfaces = (const InterfaceInfo[]) {
>>> +        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
>>> +        { },
>>> +    },
>>> +};
>>> +
>>>  static void amdvi_iommu_memory_region_class_init(ObjectClass *klass,
>>>                                                   const void *data)
>>>  {
>>> @@ -2897,6 +2961,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
>>>  static void amdvi_register_types(void)
>>>  {
>>>      type_register_static(&amdvi_pci);
>>> +    type_register_static(&amdvi_fch_stub);
>>>      type_register_static(&amdvi_sysbus);
>>>      type_register_static(&amdvi_iommu_memory_region_info);
>>>  }
>>> diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
>>> index 008e882724c1..f91cb9734e49 100644
>>> --- a/hw/i386/amd_iommu.h
>>> +++ b/hw/i386/amd_iommu.h
>>> @@ -313,6 +313,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
>>>  #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
>>>  OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
>>>  
>>> +#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
>>> +
>>>  #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
>>>  
>>>  typedef struct AMDVIAddressSpace AMDVIAddressSpace;
>>
>> Hi ankit,
>>
>> While rebasing my patches on top of this, I realised that its better to
>> have amdvi_realize_fch_stub() after sysbus_realize has handled all PCI
>> and topology related errors...
>>
>> s->root_bus = get_root_bus(iommu_bus, errp);
>> if (!s->root_bus) {
>>      return;
>> }
>>
>> if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
>>      return;
>> }
> 
> PCI auto-assign can give 00:14.0 to any device that is realized before the
> stub. If the stub is created after AMDVI-PCI, AMDVI-PCI can take 00:14.0.
> Then the FCH stub cannot be created, and amd-iommu realize fails.
> 
> Could you tell me the specific case you have in mind for moving the call?

Oh got it. My argument was related to error handling, I wanted to keep
all the topology related failures before creating FCH stub (bailing out
early).

I think your arguement is valid. You can ignore this comment

Thanks
Sairaj
> 
> 
>>
>> Thanks
>> Sairaj


