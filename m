Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE720606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=woIt+1xp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdhQl-0003wL-6C; Wed, 16 Dec 2026 00:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdhQj-0003vK-Aq
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:19:57 -0500
Received: from mail-eastus2azon11011051.outbound.protection.outlook.com
 ([52.101.57.51] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdhQg-000732-LV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:19:57 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y4UtwPMZJXIkDmXMSM+XjrLAJ7mUD3paEQ0UfrN7exiSui6Bpi8AfYg9VCtBch2e6SX0sk4QHFP6gPfOwWqusyApYCzDQX/WlxohJafL2ZdpyUsIWHuhBlxl8aLDg6CTRCG96M91PXbAeQ8wLXYzuA2AOPG8qyd+YYOruWTAZBGKskt7FXv/eSP5M7fHbo9uFY0HpBqUQA3cRyNDpFYqczmwcVi9r4/I9ohj692KTUbCU4EANuE33xv3YsGcH6Kdae7pFy74CF309GtNmRMMk6ko/+Dfm9+bJzRKniLR2zXCXPePapSVyw9Mzvuql25o7fAHSs/eIUD2vo+q/yH6Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I23EqlJF4hwiI3MbIcGRDnlHc3PauYYwkvR2HqmOnns=;
 b=t3OoUSSXzjFsahY+jBMotuKZ2z1hQRxFpSmcitjT6kW6/Ggxs4sCqf4MTIsQZQcHlnH1l6GlIaoGFkpwfCpghiiYdVPOrryQoSh7bIzTnRpgzlgAfqzqiI2m0LzLUdbmGWNgvHC75Cwb/z4qZ/pc+VjVfxoSvMitUlTRNuUsxzO4z/6Hte6QyyOn5+Xt2Ws0yyR2xiota5zelu3z4EcQi+lJQr43yrNlR4F/hsOHL1gmYKBfwdeAUXFfWehMwGnCPY/vsRJEUuONoHKWy7vARecLYxcMbK22rlLjXKd2E9DYToV19ZmLdAy0a6CbQvtgH9j1J/K3giu8gXmEs//PMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I23EqlJF4hwiI3MbIcGRDnlHc3PauYYwkvR2HqmOnns=;
 b=woIt+1xp+KF+acfEhNXHCjljSmQyGKnMI8qKNRSi8RmomvuV62iq8ZqSYrxthZMBrl98eh5mleodUbI/hEO1ggWCPwlMpCA2sPoF7DU7WLqu6K24wCKyvM+0uhyPc/QA0HeEwTxcqDLGjkN8idebw2N+Re6TZGVlY7VyQewB4jQ=
Received: from CY5PR18CA0036.namprd18.prod.outlook.com (2603:10b6:930:13::21)
 by CH1PR12MB9624.namprd12.prod.outlook.com (2603:10b6:610:2b3::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 05:14:48 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:930:13:cafe::51) by CY5PR18CA0036.outlook.office365.com
 (2603:10b6:930:13::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 05:14:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 05:14:48 +0000
Received: from [192.168.1.47] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 23:14:45 -0600
Message-ID: <e55e5c13-614e-4530-aef8-363533159a5c@amd.com>
Date: Wed, 16 Dec 2026 10:44:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, Alejandro Jimenez <alejandro.j.jimenez@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Richard Henderson
 <richard.henderson@linaro.org>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH v2 1/4] hw/i386/amd_iommu: Convert to Resettable interface
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
References: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
 <20261202-i386-resettable-v2-1-b13c9f632711@gmail.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <20261202-i386-resettable-v2-1-b13c9f632711@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|CH1PR12MB9624:EE_
X-MS-Office365-Filtering-Correlation-Id: e7ff9356-cc40-43f2-1f88-08df5b338182
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|56012099006|4143699003|11063799006|261009223027099003|13003099007|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: M6Ai6sUek0iYC/lTutq2UBgTay2AGfKUjR4hfFwmch9QvxJW40WEKS5+0B9i1XaQsHRcqMvc25pigJq+WwlEGb3uf0qmW/zj8DlOt4cI2P5JvxP7ZbgZCFuDGxtFm/w6uM0Ye1veJtEfhdZJRrIy/6cEAVVWBYBV+K6SaAxHCTWePO+PTqLVQ+pMpoLDFMGzGPr3vdf2L75pPdndwcr9uvWqOgiMsdKHMwcofCLAu9+UdXBXn5nouTh1iLvP/1nfbEL+QCEgWTGH8LRtBBAtVnGjA0EznCKx+1lqBoIjveO2jW63j3Ppd/ci5qAQIYeFwIlPgRVJw5T1i/O6wdVG9IG+659oOaji9IFtd6dw2FrtTpRb5gJOuJ5a0BxKR2HJ4qWiYCetud68xPA3ix7yLbeZ6JHiwxEP3aC71iwcPp9CjIhT6eAvnmzbKmU/teWQVddf4vKDi9OXNfIX04D02ki8DRq3hd652QYeIIAR36FkLCJP18W41T/TwTrEomz6aXcuWVMBivlri/VgL0VOsW3tvxMl7JY0tXmHGPPSmexqr8EN7AZS/0NHb+Vn72FpBj207x5cvhUTD53g+k1cobke2G+ZZGEBhueyIK9RsIACxeFm5KF30ki9ndEQRF7I8MhxAk1zhmCKqF0j0m5Ke1BkusKsC3M47U6msk+0DryJIytxMuHcZ/ne2P3+WB/Ch9yIHerBZ6CrXOBGRTZHwA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(56012099006)(4143699003)(11063799006)(261009223027099003)(13003099007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CWF81uS1KziVedGV0YnCdT/kwWJSpAPdSPgbwcpbZMYQaLcUdCMvb0MGxqeiI+BAI3ssJsDajbBg02gvS2InRxLRggZQ8pbSyCUKcakXZd8ZFytXRilLz7Sz0FQ99Pj8HzLp/kxI+gTbl0tJ+OnXQx9p1gDZVcg0xH7rZiKTvkfStv0XTrYRIis4hkHhNAJto3G+fnR2xtb6QTCXLBZ0GhKCZOQUd39ti/TzCq1WAUa31C5RS1kL/ynJ+Z9tksE4pWE3dhUnXrQKPCe33iLJu97UMK/Sr4KLnrr+XgoABhoP/K9iwLxtKdQud6/sadZ2fW0q5PZqPj9mt6ZcCx9dZElK2JsAapi1OEFwkqYkJonHt9bn8t5XRwCLVB8jsBJzjLnS7QNicouGmAjMoU+Jb2GiypchYqPuxxvMxibxvHSruKgnRJDTZwUTkEwJxtZp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:14:48.2777 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7ff9356-cc40-43f2-1f88-08df5b338182
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9624
Received-SPF: pass client-ip=52.101.57.51; envelope-from=Sairaj.K@amd.com;
 helo=BN8PR05CU002.outbound.protection.outlook.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 2:20 PM, Oscar Alejandro Sánchez Lucero wrote:
> [You don't often get email from aleszlucero@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the exit phase in
> amdvi_sysbus_reset_exit(), as recommended by docs/devel/reset.rst
> for IOMMUs.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/i386/amd_iommu.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> index be4b9b2..56c4b7c 100644
> --- a/hw/i386/amd_iommu.c
> +++ b/hw/i386/amd_iommu.c
> @@ -2607,9 +2607,9 @@ static void amdvi_pci_realize(PCIDevice *pdev, Error **errp)
>              AMDVI_PA_SIZE_52 | AMDVI_GVA_SIZE_48 | AMDVI_VA_SIZE_64);
>  }
> 
> -static void amdvi_sysbus_reset(DeviceState *dev)
> +static void amdvi_sysbus_reset_exit(Object *obj, ResetType type)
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
> +    rc->phases.exit = amdvi_sysbus_reset_exit;
>      dc->vmsd = &vmstate_amdvi_sysbus;
>      dc->hotpluggable = false;
>      dc_class->realize = amdvi_sysbus_realize;
> 
> --
> 2.53.0
> 

Please use "amd_iommu" instead of "hw/i386/amd_iommu" in the subject.

Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
Tested-by: Sairaj Kodilkar <sarunkod@amd.com>

Thanks
Sairaj

