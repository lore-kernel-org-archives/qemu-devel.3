Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E12606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LUzRBNaD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdiKY-00057O-RN; Wed, 16 Dec 2026 01:17:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdiKW-00057A-Fv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 01:17:36 -0500
Received: from mail-westusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c001::5] helo=BYAPR05CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdiKT-0000kQ-Na
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 01:17:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t+UH3ZI+YCHd39F+Ufn0TiRwTesGCqNg8viNV9y/K8dLhkGPWE/IhksF0JZkLmEzMYZa5GqXj7dNpzVhC3k9UWeoLWocn4MD0Pg8viy1cE4uDD5x1HbTHWhqaqC/5Y12ECefVOO4vktTRAcPlKXnNRhrUrvEnROc9+ESVvIawp98ZTzWT3lm+AAsnGLXRsoyvu7W+Q0Dr7wi3Yk3RB0mDD8fxsFk/SVgfduV8RigOppLIWsDhv+mqaFvj/uPBk+KbwCut8OmrRcBEbUCI1zUiHfM1jUIAFk60/PgNOTtgmPLXoRLE+QCt58v69IJ1bFlX7knoy+rx/1hpgAZ1lYlcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j7wcyfBmbRIvW2IAywwVkIvKWeCW1AYD2c3pLFfGk1I=;
 b=ExduLC7z+W0e6+hFCFM2m+d3OsZm5ENqUlGQneg78f0pfst2YHN6T6FhFkU7fQu8zKyGOnP/G3u3WfVwfJvK4C+DEuiidPO53Kn8XGHIyWq1Y7NfuVbCcu8ChbsQFXr7lN1gQq2z0kWr8We4MJivh65CqeTWGwlClczOSoYeVfy+cR+N6fKGMnqSaRJ1vPB6c755H5oe4zK8dT8Fd0hYRnaBWGtpjAVf7xx2/NHcLzpiUmu0EUoI6iV60oszZrGyrtjhJC2p+pVw4Vv6Ac2x1v1Ys6gBTUwR0U2JKbj+k0d1XSfPGlePEKCvM9U6ZAKShei6KFB2Ful3146bdwJ9lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j7wcyfBmbRIvW2IAywwVkIvKWeCW1AYD2c3pLFfGk1I=;
 b=LUzRBNaDdo52lBgaEigAfARNtvMlioOnd4ndc5oajkH5RSJXZ1mDMB4JmaIDIU/34Qo7SvSdzxIppVVGbvWJsgtgFV8d/k3jXleB0y0O7tCpXYOJRN9FqZlgtxQLQblIfwIk7DWyhwFo6m3Z2nhhQyk4tEMTrTGwjq/T/NdQBFM=
Received: from BN9PR03CA0224.namprd03.prod.outlook.com (2603:10b6:408:f8::19)
 by SN7PR12MB6982.namprd12.prod.outlook.com (2603:10b6:806:262::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 06:17:28 +0000
Received: from BN2PEPF0000A804.namprd02.prod.outlook.com
 (2603:10b6:408:f8:cafe::62) by BN9PR03CA0224.outlook.office365.com
 (2603:10b6:408:f8::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 06:17:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN2PEPF0000A804.mail.protection.outlook.com (10.167.245.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 06:17:27 +0000
Received: from [192.168.1.47] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 00:17:23 -0600
Message-ID: <48424963-af2e-4194-84dd-aaec61486a02@amd.com>
Date: Wed, 16 Dec 2026 11:46:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, Alejandro Jimenez <alejandro.j.jimenez@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, Fabiano Rosas
 <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, Igor Mammedov
 <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH v2 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
Content-Language: en-US
To: Ankit Soni <Ankit.Soni@amd.com>, <qemu-devel@nongnu.org>
References: <cover.1796205050.git.Ankit.Soni@amd.com>
 <b11009278018bdd885f35b9e5b8b6d0852fd5446.1796205050.git.Ankit.Soni@amd.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <b11009278018bdd885f35b9e5b8b6d0852fd5446.1796205050.git.Ankit.Soni@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A804:EE_|SN7PR12MB6982:EE_
X-MS-Office365-Filtering-Correlation-Id: b83c96af-eca2-4bf2-eb3d-08df5b3c421d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|4143699003|11063799006|261021135927099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|13003099007|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ObatPj/nh4q1+Z78ovtHdWflPg70vQkBS1tV+Lo2khi06p2UrCC12jrPjNljnK71xPWNfALM3COOd53jFjMXqsUffF+15ZPsiaprmmWlfknvTqyXvkVDOS45UjqsPgqqnC51z4hoW0D2G9mYb6+ZYpaQt4pfIKLjzqlAqH48l9ukgbCjNr2vP4gbNroDo30U2EU4ASVFUvsyL5ZuRG24jGj0M667LThkR4wel6V6z3gwYaog6jXfJOJYTxXF1V88l1kVaNqd1wm9hpaCtLG10I6GKslGXzf1QlI0Qjee5z4Wx4kFNWt/Vgp6W5pu8x55dchIuR5e2Sb72DYztewkwC5Yd3s+fOgj63NQFBkxbNqWFSbmhEbwueMzSjuc1HvUGc7MuKddxAWroiGlkRWdI41Af0+uj5RaI7Km7ldeO6hXP+89eeDaNwcERb81qW9UQ4F5tY4QxuEe1XqPqP4VCTGoe4LVtLeaBJPEK8OT4jJDq5pis8RcccnbuJfhoUaioRAVv11bcm4iyHTA1kbtOhLUOHpLsUiKAdATprq00g99cLgMDnwv4sEkuRBVxBOeJsjZn1JZYTRzObdvONsIlhbdG3STllavOpKW4kecwTQtlWZ/C4KEt6tLHYgN/UTRnJiL3BbrT1ZY31PId82zAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(4143699003)(11063799006)(261021135927099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(13003099007)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FPVK2fkVoV5Wr7oJ6mhOw4eH6FDCPU0aWGjQIOtWrRn/2prE5I4sfOCLv7CfmXspOk1R4OY0+/X69zKuWynzA3DnrCfumkXQNnwKoyO3W5lrrnAoxff728WgnLCJDKVVofiqMeNPRGy1cWDp5wee1fkA1ICvbkxMDxhrR2wJDV9xjQ2DKEggKp3eTpSVIZF8a2M39XSsIl5AnQ42ggEAajLvT9pn0OkEPOiM3eooDH6HJjG1CmdLrMUWSXHMrnr3FWNa2J4kjE6CT4hYXMVfKA67h25eYFOLplQMV8cBzx91XA9wYIKfiA5484Ggk/RznQuILeTppbTma+enciAJ2yajrz94yzOeVFeC/ZtkH/SbeeMXuTczdil6WQsqpyclqU+Yvv2dWyo33crAjLCWg4GmylrvYqI4dvmVHMfj7mNMq15wCPEbOOts6uFePcIR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:17:27.4887 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b83c96af-eca2-4bf2-eb3d-08df5b3c421d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A804.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6982
Received-SPF: pass client-ip=2a01:111:f403:c001::5;
 envelope-from=Sairaj.K@amd.com;
 helo=BYAPR05CU005.outbound.protection.outlook.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 8:16 PM, Ankit Soni wrote:
> QEMU IVRS type 0x48 names 00:14.0 as the southbridge IOAPIC SID.
> q35 puts the ICH9 southbridge at 00:1f.x, and the PCI class at
> 00:14.0 is empty.
> 
> The Linux driver takes the SID from IVRS and reads PCI class at
> that address [1]. SMBus or ISA bridge there means a valid FCH.
> Any other class, including an empty slot (0xffff), fails.
> QEMU leaves that SID empty, so the guest fails the check and
> interrupt remapping stays off. Linux does that because a wrong
> SID with remapping left on panics the timer at boot [2].
> 
> When amd-iommu is realized, create an SMBus-class PCI stub at
> 00:14.0 with no BARs. Use vendor/device 1022:790b, the FCH SMBus
> at 00:14.0 on AMD hardware. Do that before AMDVI-PCI auto-assign.
> 
> Only one stub can exist at 00:14.0. If the stub is already there,
> for example made for an earlier amd-iommu instance, reuse it.
> 
> If another device is already at 00:14.0, adding the FCH stub fails.
> That makes amd-iommu realize fail with a "not available" error from
> PCI. Move the other device or remove it to start the machine.
> 
> Leave ICH9 at 00:1f.x. q35 still needs it for ISA, ACPI, and
> GSI. Replacing it with an FCH would be a new machine type.
> 
> [1] https://git.kernel.org/linus/16f52863b2ec
>     ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI
>     config space")
> [2] https://git.kernel.org/linus/c2ff5cf5294b
>     ("iommu/amd: Work around wrong IOAPIC device-id in IVRS
>     table")
> 
> Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
> Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
> ---
>  hw/i386/amd_iommu.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
>  hw/i386/amd_iommu.h |  2 ++
>  2 files changed, 67 insertions(+)
> 
> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> index be4b9b28ef60..f1b446db0870 100644
> --- a/hw/i386/amd_iommu.c
> +++ b/hw/i386/amd_iommu.c
> @@ -2725,6 +2725,35 @@ out:
>      return bus;
>  }
>  
> +/*
> + * IVRS names 00:14.0 as the southbridge IOAPIC SID. That is an FCH
> + * function on AMD. q35 still has ICH9 LPC/SMBus at 00:1f.x for ISA
> + * and ACPI.
> + *
> + * Guest software treats this SID as the southbridge IOAPIC only when
> + * PCI class is SMBus or ISA bridge. Put an SMBus-class stub here with
> + * AMD FCH SMBus ids and no BARs.
> + *
> + * Only one stub can exist at 00:14.0. If an earlier IOMMU instance
> + * already created it, reuse it. Any other device at 00:14.0 still
> + * fails realize.
> + */
> +static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
> +{
> +    PCIDevice *existing = pci_find_device(bus, pci_bus_num(bus),
> +                                          PCI_DEVFN(0x14, 0));
> +    PCIDevice *stub;
> +
> +    if (existing &&
> +        object_dynamic_cast(OBJECT(existing), TYPE_AMDVI_FCH_STUB)) {
> +        return true;
> +    }
> +
> +    stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
> +
> +    return pci_realize_and_unref(stub, bus, errp);
> +}
> +
>  static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>  {
>      DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
> @@ -2734,6 +2763,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>      X86MachineState *x86ms = X86_MACHINE(ms);
>      PCIBus *iommu_bus;
>  
> +    /*
> +     * Claim 00:14.0 before AMDVI-PCI is realized. That PCI function
> +     * is auto-assigned; fixed DEVFN devices, then auto-assign.
> +     */
> +    if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
> +        return;
> +    }
> +
>      if (s->pci_id) {
>          PCIDevice *pdev = NULL;
>          int ret = pci_qdev_find_device(s->pci_id, &pdev);
> @@ -2878,6 +2915,33 @@ static const TypeInfo amdvi_pci = {
>      },
>  };
>  
> +static void amdvi_fch_stub_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(klass);
> +    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
> +
> +    k->vendor_id = PCI_VENDOR_ID_AMD;
> +    k->device_id = 0x790b; /* FCH SMBus at 00:14.0 */
> +    k->class_id = PCI_CLASS_SERIAL_SMBUS;
> +    k->revision = 0;
> +
> +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> +    dc->desc = "AMD FCH identity stub at 00:14.0";
> +    dc->user_creatable = false;
> +    dc->vmsd = &vmstate_pci_device;
> +}
> +
> +static const TypeInfo amdvi_fch_stub = {
> +    .name = TYPE_AMDVI_FCH_STUB,
> +    .parent = TYPE_PCI_DEVICE,
> +    .instance_size = sizeof(PCIDevice),
> +    .class_init = amdvi_fch_stub_class_init,
> +    .interfaces = (const InterfaceInfo[]) {
> +        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
> +        { },
> +    },
> +};
> +
>  static void amdvi_iommu_memory_region_class_init(ObjectClass *klass,
>                                                   const void *data)
>  {
> @@ -2897,6 +2961,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
>  static void amdvi_register_types(void)
>  {
>      type_register_static(&amdvi_pci);
> +    type_register_static(&amdvi_fch_stub);
>      type_register_static(&amdvi_sysbus);
>      type_register_static(&amdvi_iommu_memory_region_info);
>  }
> diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
> index 008e882724c1..f91cb9734e49 100644
> --- a/hw/i386/amd_iommu.h
> +++ b/hw/i386/amd_iommu.h
> @@ -313,6 +313,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
>  #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
>  OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
>  
> +#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
> +
>  #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
>  
>  typedef struct AMDVIAddressSpace AMDVIAddressSpace;

Hi ankit,

While rebasing my patches on top of this, I realised that its better to
have amdvi_realize_fch_stub() after sysbus_realize has handled all PCI
and topology related errors...

s->root_bus = get_root_bus(iommu_bus, errp);
if (!s->root_bus) {
     return;
}

if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
     return;
}

Thanks
Sairaj

