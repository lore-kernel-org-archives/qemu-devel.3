Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2008F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4l02cnBT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYJmU-0006Yy-DL; Tue, 01 Dec 2026 04:04:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYJmT-0006Yo-HV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:04:09 -0500
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYJmR-0005EG-J9
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:04:09 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XX147PXtNsRxJIUIm5opIjD+Ui9Z/KTvbtnSqaJUCHWsO1czHit5F1U4SsgXIc2RuKUaLjm3h9gpnTBE3JIxBUnwt1Eh0jo25yq9AnypZG9GLgn5iXFWyU7/Oz9TrWkLz9VZIsHe+Sq2EFTXLANxI8GWxqo+oVT6h63rEFD9uVaOv9wu/17wTCbjrLQsWDqD+slpCbnus97KLDF3sN9wjei1rqi38PkoZT0XrFqWI4x8CfgQXWp9q3IX1zyc4+5cKei5vrWyjA0wtvKoDzHjB52SZ5WNRMYm44sSZxWUQ4ICVrNH6mGkeuytDAK9kPSLbV6jwH1vbyulU3AC6CVX7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eacG/sbScoMJ1nWvDn8U4TxVWc2HHFBcCDu7ig/zMIQ=;
 b=Ym8oSwxSzTlEeuMYUym/AF0lxr25LUgfB6BumfFqSGovjaVyFLbplQi/AgmLSXIR7kZtfIyjOMdsDmOhusy1UCp2JF2Axi7+/70XTPd+98RbuY+kjLMYBnAzK/VANHwTr2wbSVwsHgqQxg3s6B4cWwOn+4AD8xIxy6gnlXQFRFH0Y5LFdc6AeqYZgHMkYM8AJzGQPvR55alEo39OKufA72dcBc8GqTSkEphHB/mkHJSzaVLtBpV8aCKkdDE11zBmUkToEGBYFygcilenIYmt4rhwpeVqqD36Ny1C8YzrU5y99e3q9ydyPR+qdxRd2ZMUhroMUxBQLoOYjKtE+naj2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eacG/sbScoMJ1nWvDn8U4TxVWc2HHFBcCDu7ig/zMIQ=;
 b=4l02cnBTomjV9wN7oVPpOwufh36Z5rbeiMS8K5KMbDtJAnpoGdBEwYKwfFJUJwqbsOR/wm2d9nBJbURj52MyNm7LUf+aiBcYQMyjHpUNl3qAP8nez4pmw2JUgBK/q51Mf1U00RqlR+Ty8u2kPuTJt9f9La9OkVSmRa79z70mu+8=
Received: from PH7P220CA0157.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::23)
 by CH3PR12MB9080.namprd12.prod.outlook.com (2603:10b6:610:1a7::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:03:59 +0000
Received: from SJ1PEPF000037A5.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::ac) by PH7P220CA0157.outlook.office365.com
 (2603:10b6:510:33b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:03:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037A5.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:03:58 +0000
Received: from [192.168.1.3] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:03:53 -0600
Message-ID: <2a384ab2-19f3-4432-9fd1-b9f3d6ab0794@amd.com>
Date: Tue, 1 Dec 2026 14:33:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, "Vasant.Hegde@amd.com" <Vasant.Hegde@amd.com>,
 "Suravee.Suthikulpanit@amd.com" <Suravee.Suthikulpanit@amd.com>
Subject: Re: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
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
 <20261130101237.1416-7-sarunkod@amd.com>
 <380c6454d556d234ca52f8df2bc481177b9e28a6.camel@bull.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <380c6454d556d234ca52f8df2bc481177b9e28a6.camel@bull.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A5:EE_|CH3PR12MB9080:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c5c6176-db85-484a-c25d-08df4f8a092e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|13003099007|921020|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: HX4ifhC6pHlcL11tD/4A9liVLyYR4gr8MTcpSER2K/zIYpsthWLSPt97CQ01OEvKGvg8vB6wkD9nySdT5+PyvoAlXBeAYE8Hd8Cc9gMKSeWXp64Q7j1K75mmfQirkoY6KJXTOGUCz8nn69XfWPJaXXDyiCTujm1OmieAl7C3zvtQB6KyojeB16OSfhsh/twie9b38tVgo8o5oMkiON/dVD/VDfOK8C8w+8/7Fm44pbRYeXvE6vV1hJHHcC9OLFHdeoMcnjckdlaE0HrWufhSJsLhvKavhsHZMUXAU6sqA2DhrwTd8/rAEeq0w6p0JdffeeSQAKxng0ZNW5F/7ITDhsKHwNBJkDRwC+VPtPR39nDEYv0gAqzpimyDtVZPdUcy72aIsK5tk6UIo4sxEzPTgAi19bIthiHMOYldfbJA7avWERNiKVWnroT4/VfGr1bKdiWk1ZzaMFpT87XyioiEQMaK9ybcKGuqPoW4m5tsrqvdGUf6i7kivtIy451Bc9ncwE0qNC8wgdAuzuo1ZD7NNzKHM5mA9eS4KOVmmQfMqP8HbsRg5L/gsP7Ce1WepTKHB1Cr2xC+8NoknyQtlCXdKREph2zWsS79q195HtT78ggNr0WBXIXx/MoUEeKfDS8EZZRiWzILpoFDeskIjxGnSvw2qqG6KCUbcLV+pmN56CPG6flVDe0Gc91pbRLf70/PIyttXAuy2B6RhSLXkx/XgCKr5S21vvPDs4Nz/jdAdmpXZA18CL8AbAx2qbO6viiT
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(13003099007)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: g9lXjB3depepTdFlz/ju+FlfqFbJkYGF69Uj5bTkgtDN4kqdXUpI3dxBpjZVfAnCoxEqsCQLsQ84leAw/QXCI37ilN9PhDLFyBW+nEEQ0dM5jv1I18bf6xLfxAj/+K15MyKUpHW+WjkkEDYy/eRRa+dxLiAG9BwADKJZBRvgi8Ux6j9BLk1+FJv/674OxaHuyGKnDavJg/42FBcPFiN0Ii5wgC3+ns1FayihIG1cFISRp93R1Hy4y8bWAAdCPWXNDdoqRwjeFWke3JKkxpFGM1RYkL1jI6WQrWdKMgUmF40wsabPvgXore7yATHs1FtEAnQzueN4w/7nClWNDaeBv916frYE9WMMvLhGJ/mQsv4HHceNEB82tv8PlHdctziQIgFMGO351RmBkLCkC/NCRNTTuTDAluDHkcKva5xziUPe8072OVOieRFxNPoSgrdY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:03:58.7047 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c5c6176-db85-484a-c25d-08df4f8a092e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9080
Received-SPF: pass client-ip=2a01:111:f403:c112::7;
 envelope-from=Sairaj.K@amd.com;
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
> I think I would have split the error detection to avoid giving two error messages in once.
> I don't have strong argument for this.

Could you please clarify what you mean by split the error detection ?

Thanks
Sairaj

> 
> In any case
> 
> Reviewed-by: Clement Mathieu--Drif <clement.mathieu--drif@bull.com>
> 
> On Mon, 2026-11-30 at 15:42 +0530, Sairaj Kodilkar wrote:
>> Caution: External email. Do not open attachments or click links, unless this email comes from a known sender and you know the content is safe.
>>
>>
>> pc_iommu_pre_plug() used to reject any second vIOMMU unconditionally.
>> Relax that for TYPE_AMD_IOMMU_DEVICE so several AMD IOMMU instances can
>> be plugged into the machine.
>>
>> The check looks at the first vIOMMU as well as the new one, so an AMD
>> IOMMU cannot be combined with an Intel or virtio IOMMU in either order.
>> Intel and virtio vIOMMUs are still limited to a single instance.
>>
>> Signed-off-by: Sairaj Kodilkar <[sarunkod@amd.com](mailto:sarunkod@amd.com)>
>> ---
>>  hw/i386/pc.c | 10 +++++++---
>>  1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/hw/i386/pc.c b/hw/i386/pc.c
>> index 1b1101af0c79..21135f984e8c 100644
>> --- a/hw/i386/pc.c
>> +++ b/hw/i386/pc.c
>> @@ -56,6 +56,7 @@
>>  #include "hw/cxl/cxl_host.h"
>>  #include "hw/usb/usb.h"
>>  #include "hw/i386/intel_iommu.h"
>> +#include "amd_iommu.h"
>>  #include "hw/net/ne2000-isa.h"
>>  #include "hw/virtio/virtio-iommu.h"
>>  #include "hw/virtio/virtio-md-pci.h"
>> @@ -1321,11 +1322,14 @@ static void pc_sp_mem_plug(const HotplugHandler *hotplug_dev,
>>  static void pc_iommu_pre_plug(PCMachineState *pcms, DeviceState *dev,
>>                                Error **errp)
>>  {
>> +    PCIOMMUEntry *first = QTAILQ_FIRST(&pcms->iommus);
>>      PCIOMMUEntry *entry;
>>
>> -    if (!QTAILQ_EMPTY(&pcms->iommus)) {
>> -        error_setg(errp, "QEMU does not support multiple vIOMMUs "
>> -                   "for x86 yet.");
>> +    if (first &&
>> +        !(object_dynamic_cast(OBJECT(dev), TYPE_AMD_IOMMU_DEVICE) &&
>> +          object_dynamic_cast(OBJECT(first->dev), TYPE_AMD_IOMMU_DEVICE))) {
>> +        error_setg(errp, "QEMU supports multiple vIOMMUs for x86 only with "
>> +                   "AMD IOMMU, and they cannot be mixed with other types");
>>          return;
>>      }
>>
>> --
>> 2.34.1
>>


