Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA12606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VD9pPCIV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYckl-0007e8-81; Wed, 02 Dec 2026 00:19:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYckj-0007e0-VG
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:19:37 -0500
Received: from mail-eastus2azon11011024.outbound.protection.outlook.com
 ([52.101.57.24] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xYckh-0001Jp-Tu
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:19:37 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+VM/Tpzc6XLVQR5cHRUUiLBzmVv8h1CuloMdt71ppumcrQfEINzIQkkT24G/JvNs04GtYs5L9e+wpaMZDBcK6uU+gO9f4DWkESd21n+2JHsqwLh6UvvlgtdMPTZnNdVc9xVFUFrrNk57bM3YJdTwv4kaxcoDzol8VfMP1T2JiJTPDb4Mf0ZjNBlaitYv4F3OqLz+D4XDtHyW4rmB1X9k5QsvKmtEc3Sc87g4CZFcNMk7jjBZ2K5+3mPH8ykPval2UVBMyOW+4TWsYFKp9R4IGwoSKYKbiDD8DwY8PRm3g6O0KXiuhrSCXQyM09ruu79ZBhfkoilyghInpKBD6auZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nLEuDotbmT15e/hEFHwRetIxq5C/EkEsQKsMxxdpvx4=;
 b=VEsn4V9j1n9QGHl8zN4CFzLXkZ3apfRR34qn3NA3C/BUy6wv37ia9/pN9186V/QKB8X6CLOw1bTJjZHRzNVUraT6ojnnOxLqmcrxf1kYGfn7AJ+UUilSTl3OlMoC0YRAUzdwJoZfdPWD8mAnAMIqdKAP3Kpmj6SehpleiIwd6lxAtvWJ28vi94RcEOny90p/UpUpzp37+3SHmH29bQBcR9bHPtvKJ9P1T+vQLYhxvijp6VrCUlvbSOMHyWmlxng326M8VtDktFnG3F5qt9rYd6m/vFuyH5zbnKOChsCdxxS+T13rE0n3KUiCpEnKwgI01X3rNJ0MDzNl3Yir5aYTQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nLEuDotbmT15e/hEFHwRetIxq5C/EkEsQKsMxxdpvx4=;
 b=VD9pPCIVKfLMT7R7FFwTltLIgm9A52rGwZ5aztUNym5dcCGwMJ0VMoJGzUK3GbICBVH7zSUYezmP/qxY2lnRz9LVJ2LxiEZY2nxCoI/+51IgcwEUp613J4s99Z3LgsJBiI6f7fCxXB9PtroTElsCcN0cwBssYePtoXRxAFhB/ic=
Received: from CH2PR11CA0002.namprd11.prod.outlook.com (2603:10b6:610:54::12)
 by DS2PR12MB9799.namprd12.prod.outlook.com (2603:10b6:8:270::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 05:14:28 +0000
Received: from MN1PEPF000793FE.namprd05.prod.outlook.com
 (2603:10b6:610:54:cafe::6) by CH2PR11CA0002.outlook.office365.com
 (2603:10b6:610:54::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 05:14:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FE.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 05:14:27 +0000
Received: from [192.168.1.4] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 23:14:25 -0600
Message-ID: <6f8a09b5-6860-4448-8982-902fa738b4e1@amd.com>
Date: Wed, 2 Dec 2026 10:44:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, Alejandro Jimenez <alejandro.j.jimenez@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Richard Henderson
 <richard.henderson@linaro.org>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 1/4] hw/i386/amd_iommu: Convert to Resettable interface
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
References: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
 <20261201-i386-resettable-v1-1-b814eea0bed1@gmail.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <20261201-i386-resettable-v1-1-b814eea0bed1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FE:EE_|DS2PR12MB9799:EE_
X-MS-Office365-Filtering-Correlation-Id: 04a175f4-1f84-41b6-6b6d-08df50332376
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|13003099007|261021121427099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: CgpEuSxrJXi1fwVAgZcUjpoAU/L9ztn6xe8hBoWgo22z3qJSRBL+Qk6lCkpJkpCEGSLDDFHvjrfIGvG28TKikOua1JUJ8D+Si6HmeJRfegBRSsS8eztZZyem2pgYvzeM8Ko/0XNNVRBF0n889LI871ZSY4mgA62EWOl7tUCvSjrozWZozmwxg37oAcW9FOcodhStV+L/I2E3Po91tEJs9/J9fHv+fKTGqukDzOioRH6LxT25VmfP1FenIGYWvXCVGNFDm7pddGjjvRjKNeMkJr4xEyp0AhGBlYnA4NE3bOMYPEKMkhFptJZFYZ4DU/zadRPByu6RmG94BXv4+aC5Bf1iCOQaZl35hzDVGyETFEx/Ygl66/Z4FidxQNGlYPo0XPds8X7IFotGwHE2R+KdWND1lE2MZjTjfZqukFcQyKxhmBBxSEglacQiJPgl/9s6qxrcI5r+bz7CLbxSMPMO89qq9UqeZ4n8t8Tvz5nc50Iwnp3Zd1b4ZrlX+0z05dhZZa24sibqHYLZ+kXH4GdX/DCIVIP7p06siFZMhO5faoX3dUJIu7XyOlu4XP07Cbo/eD5QJEmAbvtL9A6Wf1tn3T3kRdDmQhTcu2iGcZqWTv0Ag7zy0IOwQHjKAVfltUny8EgUiRWYTiSeAmqFKisXOqWDK6GBHvJUMoTgkmvb2FjI5MzqaUDLBxO2EpIhgHhQLewQjxNly19JEP9I+tgtcQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(13003099007)(261021121427099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8ghQUbR0hnOgh53O2MuLMefxidYcxDGmtJLNDNKh/FL13iGdCkoUABbfSLJ6VDzk5beuRPZkMUworGZf0oXb6WWegzEGmMs8eP/ky9qSl2nYBtBzLa582hrRS6gl9FuKdHOZEQExcoRPg7oDn9r0pAmsRZ+9LR0/2etPh7olKbdWxUBHJaEracFclxrUR+wmkk7j91PnIOSEgaEZNDgNdrLCCsWrH4E9bbF+jhlhBG+Os+unqJ7S4yeuZH74gOM44YfobQwRq4q1eyUGD4Ng1d6sq9ouml+IWvnsEvM3QRYhOZC8psa+GxbhNckVDS7kBS6dppiI6J16C6DgqGNd01NB9NNyqhF6/ZrIgZntwEGmCQ7OFIbSC3XrwNTASBaswfsv2JVL7OAY1NxZZKANei7jWyFuxlDBPWrbYGeocj3LKnic4nhoIMJAXdgteHAb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:14:27.7976 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 04a175f4-1f84-41b6-6b6d-08df50332376
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9799
Received-SPF: permerror client-ip=52.101.57.24; envelope-from=Sairaj.K@amd.com;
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 11:57 PM, Oscar Alejandro Sánchez Lucero wrote:
> [You don't often get email from aleszlucero@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> amdvi_sysbus_reset_hold().
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/i386/amd_iommu.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> index be4b9b2..ad0e5bf 100644
> --- a/hw/i386/amd_iommu.c
> +++ b/hw/i386/amd_iommu.c
> @@ -2607,9 +2607,9 @@ static void amdvi_pci_realize(PCIDevice *pdev, Error **errp)
>              AMDVI_PA_SIZE_52 | AMDVI_GVA_SIZE_48 | AMDVI_VA_SIZE_64);
>  }
> 
> -static void amdvi_sysbus_reset(DeviceState *dev)
> +static void amdvi_sysbus_reset_hold(Object *obj, ResetType type)
>  {
> -    AMDVIState *s = AMD_IOMMU_DEVICE(dev);
> +    AMDVIState *s = AMD_IOMMU_DEVICE(obj);
> 
>      msi_reset(&s->pci->dev);
>      amdvi_init(s);
> @@ -2833,8 +2833,9 @@ static void amdvi_sysbus_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc = DEVICE_CLASS(klass);
>      X86IOMMUClass *dc_class = X86_IOMMU_DEVICE_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
> 
> -    device_class_set_legacy_reset(dc, amdvi_sysbus_reset);
> +    rc->phases.hold = amdvi_sysbus_reset_hold;
>      dc->vmsd = &vmstate_amdvi_sysbus;
>      dc->hotpluggable = false;
>      dc_class->realize = amdvi_sysbus_realize;
> 
> --
> 2.53.0
> 

Hi Oscar,

I think reset should happen in exit phase instead of hold phase.
See the following lines in docs/devel/reset.rst. I understand that
device_class_set_legacy_reset() uses hold phase to reset device but
Since you're removing it, we can take this opportunity to align the 
implementation with what the documentation recommends.

"
DMA capable devices are expected to cancel all outstanding DMA operations
during either 'enter' or 'hold' phases. IOMMUs are expected to reset during
the 'exit' phase and this sequencing makes sure no outstanding DMA request
will fault.
"

Thanks
Sairaj

