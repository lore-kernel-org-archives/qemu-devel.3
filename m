Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A180F606A68A
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eD3WwN+d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawRi-0007V3-2x; Tue, 08 Dec 2026 09:45:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tdave@nvidia.com>)
 id 1xawRg-0007SN-Kd; Tue, 08 Dec 2026 09:45:32 -0500
Received: from mail-eastusazon11012049.outbound.protection.outlook.com
 ([52.101.53.49] helo=BL0PR03CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tdave@nvidia.com>)
 id 1xawRe-0005jn-Uk; Tue, 08 Dec 2026 09:45:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqt6GAe81JT43vZVeJ30ykHMvockqth+aTR2YiSRFR7TYfXT9cV5pEfGxExt/CZy/TjI/PgKn4iRZNeJOLfQ4jsaM7tKVt+phIZSK4lj533mjznDv4mfWe65gornPNj7LlnvGS/TVGuxDv+mtNFROX2/anIvvOMsPmX13uCoYMZkqk1JM2JBx0DIp2PfpNZ9S8D/Hy5u9TLZ0eM06yyxMVhzD8wAvvYkzjVwF5EKBmspdn1ZM7hi0G2gaNzBYUA7ifWHM/RRMJXqW+RCvjEPHjcUIO1xFqhe1PwHABQgqP9aXVRd9xWaWue+xEzxQqQRkEdNwGP7BUmd9dPZ2L/KBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4gcaOVKjA2Eh19V+3PrqZiPQlxYs6KmNjO7Av2/ILzE=;
 b=DWYQ8QO6JoERWVgVQolzjt+YarngfwlHVPsDc/9ijvlmBkAB9oFgGbupbOMgjKtBPj7y3fPh+srA6YZarX2ZnQAPbLtZ1Z0EUFF1faXrM2QAo7FqPKx4gK5JMb4o5IO7GJQYMEfZfnlgou+w18Agxnrn8Xj+DFDV0nhuVIFcbBefI2BKVT9bKEvyeego86r6ekjbR//fYv9wYI2f2w28307vPCYU6bcXLtnoBQ/6MZ8YzSVY5hEEe0svVq/2EvVbU+8dP30Xmhw1rhYFDGtq82JtXhc22siLZHN/s5d+9b7pfmQUS5KBdrb5cOXQClTGNu7LkilqgCScmcQZYTr33w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4gcaOVKjA2Eh19V+3PrqZiPQlxYs6KmNjO7Av2/ILzE=;
 b=eD3WwN+dTYPq7OydSPvMbgVCJvXL8EklRt1dE8zOaOW/F42154DjtaT6GuyRAv/8+XT/V7fHUM2SAO0mBDyVXLJtKGhM0Fwgp/MxFWAY1lZbVrHTA6xh3gyda3T06m/jOqipVLdxiRf2Tsfv1N9AQD9wvkVDwM1n4D1puK/sBp/XdJZPqNWWRxwT3FXe4Ob6Lmr9WlPYyeLSzy7tJ61NmsTL54Ck13Kj+dqLIzZ0FL7WIArQ1zcHTis5ApQoI2nTJNrh976RBhUtqu9Mj/HagL45NNUAt4fFE4xDjcUSoXd0Fjowhu+T0O97v1hMMMUCCQAjN1WGJqXd/Uxy4EZTxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA3PR12MB923065.namprd12.prod.outlook.com
 (2603:10b6:208:627::17) by SJ0PR12MB7067.namprd12.prod.outlook.com
 (2603:10b6:a03:4ae::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:40:14 +0000
Received: from IA3PR12MB923065.namprd12.prod.outlook.com
 ([fe80::1c83:bf47:4202:50b1]) by IA3PR12MB923065.namprd12.prod.outlook.com
 ([fe80::1c83:bf47:4202:50b1%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:40:12 +0000
Message-ID: <001f2abe-0f47-4631-bd6e-ba9c5e652cdc@nvidia.com>
Date: Tue, 8 Dec 2026 08:40:08 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed PCI BAR placement
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, mst@redhat.com,
 marcel@redhat.com, devel@edk2.groups.io, alwilliamson@nvidia.com,
 jgg@nvidia.com, skolothumtho@nvidia.com, ardb@kernel.org, kraxel@redhat.com,
 clg@redhat.com
References: <20261123221105.37029-1-tdave@nvidia.com>
From: Tushar Dave <tdave@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261123221105.37029-1-tdave@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0284.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::19) To IA3PR12MB923065.namprd12.prod.outlook.com
 (2603:10b6:208:627::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB923065:EE_|SJ0PR12MB7067:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f62b41f-39e2-4f87-28b8-08df55392a8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|22082099003|18002099003|56012099006|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: OvGYWO2W74/n0EeAg7gsQLcmf4PeLT27HLP6vLXRzjl7W3w97ix5tcq3CuOVhuRGDsnQg6mUw+o/3dsmQPDCwhKrFuD2bfWz71Aem3s96ippLJSEut45OtpCbRPo3ejkVFLpf9uyzRvoDfQ7c7f8lSFVlea4tM8VfOxReEOUNP53/O/ki8OX3+9buKP1S/c2P43TZ30Nb6cp9s/SAS5OrcRP2aIv2UU6JML4sAeR9xt/wPor/GFKnuLlLIzmP42Z2s0aeA347Sz3Od8KNhTzXPoThzrNqaudRVewIpX9vAazlHsXzQLqWOFO+928OSYmC09QAea0q8ojuUdGRu8HHu1A0DJNBBseqCb65/WFSF8MerxKK+M+YJlSycAVSP2WSw9XKYchUDkg2YOVydy6NDcGLO1mfA8PNF9TIr/dFGhHGAEuxwqeQB41VCYmF4+gAwWqH291B2ijVOsZzBVbuTgiraNKkMhFrNTGHY3VKieG3BroIlFSdD4mnP6UgfvlLclApLU+jlw4wPDZnjv0v973ZaHXgnL2qI000bc/V2Ym82UBbwGnnZd17m7wGe0z/lF2XHXpbvB1DS9UPouxzNeIhZiefe9nAL0wONAV2q2l5Sbx4uirSoFyuiMOQL3xDEXpP4y+JnBu+/RMEAEcGOCGymlsmKIRxHpAC/rU4iM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR12MB923065.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S25hbzNXRXJza1g2YVhXRXdFcTU2ZlpLUFY2Rmw1d2NsN3NnQlpSbUpUci8w?=
 =?utf-8?B?cW84QW9QcGp4VS90V2c5VWM5WWRpZEpkbk51ZlBJSGpCeWUvVWcvaGxtMDVn?=
 =?utf-8?B?bEN6c2RPT005V25yODlZSUdlLzZzeFd4YVI1d2F4UUZNTzZ2ZWNrMHdLYkdZ?=
 =?utf-8?B?NHNUOVlHRDREUnNNNVNzK3lnT05PNmU0Y2g1WC9ONHlJWFVBYXc2eS9FaEZj?=
 =?utf-8?B?WW0zdm5LbGVEV0hSNWNUSkJjUTdlVC9URmVBMGM1UFU1VVBPckd2aWd0UGVi?=
 =?utf-8?B?bjc2WkVqUTdzMTRHY3BqcnBncFYraWdsMlhKd2NRZE51NlRXVDZvelpDVlg2?=
 =?utf-8?B?YU04RGxiY01rcXZYYmdRU0JybEdDaUhRZ0VISHNaTExMU0x2TTdYVGJURFZq?=
 =?utf-8?B?NDhiVDRjN05vWVQ2Qm9qd09pMnRqbFArOHVuS1BKUWgyaklJb1BWR0xwNk4v?=
 =?utf-8?B?Ly82cW94TEM1aXdLV2Mxak9qSWlzc1pQTmh3OGM1ZUJIQ1NZSDRyVFpOYnlK?=
 =?utf-8?B?MzRVdjBkQ2ptc3F0QXViUzZ6dlByUmdnaTl6WlF2MlpGUlRqNUxUYkJFRjBW?=
 =?utf-8?B?b01kUGlKNDRxSnNHbWtUaTM0dUtIdGI2TVE0K2hYT0ZjY3lIREU4ZjlrWkhR?=
 =?utf-8?B?Vmw1K09DWWpoTVc5ekN5NTlmWWIxbUxjbW5GRVYxWFh3NVNTUlI2TXpQU3pH?=
 =?utf-8?B?UWY0OFpRVzdWTVRza2thZU51Q0cyRmxyTkp6UnNmeEp4RitITEdjNlZBSjNB?=
 =?utf-8?B?UlhwSUhKeWIyWW1YNGZFMiswTDNwSWVGRXJOM3QyaTl4QU9lR3F0ejMwd3Ev?=
 =?utf-8?B?Z0pLaWlXbWtzL3FmTmx0MEJFQ2lWeUk5eVlBcEFPd1RjelFuc1ZjWUh2Y1gx?=
 =?utf-8?B?NXVhOE9kYTBuME1LVTVjdm5mTHcyNklNMGZ3VUxxVFZiWjlOVEVRRlNDbTJj?=
 =?utf-8?B?aHlPT3UrZVZLSWZIbk9vQ1BzNExCRnQrSkI1SldIQ1NOVStVVEdsN05ReXN4?=
 =?utf-8?B?VDk0YjVHeDc4aFd6dE1VcnJubmJjVnNpM01JeEwxM2Y3RkdlY016WHZtU3FV?=
 =?utf-8?B?Nlh1Q2gyaWYrU3NBSHBHa3FYaVovOFpubGJDSC9TTklHaDBna0ViWFNKR0pU?=
 =?utf-8?B?RWNOM0xITlpFdnVnamQwSXlUbGFobzB0d3QrV2hZdEtMeHRYcXFCWnZ6elJP?=
 =?utf-8?B?SFhKdVpualh0SmMwZVpyQ1lSb244eVRoUDdrZFVPcys2ZTdsMVB6Z0VFOUFy?=
 =?utf-8?B?OWlra2ZDUWtvV0pJM3lJZ1FwTTdCMkRLeSthbVRJMTdEeHdyNUZVYlFiY0da?=
 =?utf-8?B?NU5nM3FDcUNIZEhLcGgyN1VEY2E2WGhiQTJGWkRFYnJ2T1JhRnROMnZyRStQ?=
 =?utf-8?B?Y2hFbFlnemhOZldGTUd6U3ZEQm8ycWYzUnNFMnJBdzNHS3FTeE5RdGp5ZkRz?=
 =?utf-8?B?cFVoWjVaMERTLzJIMjNMOVF0NWFaSzdNa1F2YkVGOWxhenI2bkVUcjZFbXdn?=
 =?utf-8?B?ZXdESnFvandRTHdiRS9zc2dPenpHc0JnWUJSS2gvWndrYURCWE5WTGh1Zzds?=
 =?utf-8?B?Q3luOGhHeWY5LytCVjFDSjRreERuclBXOUJCbWhJOUgwY3g1dkl4QWJWZjMv?=
 =?utf-8?B?TXZKTklTQzFMRkZIYVB4UDJoSG4yVTZyWExucG9mSUlONk9CZnArVGt1UG9u?=
 =?utf-8?B?UTROMDVxcnV1VVlqUzZXVUkxQzdvT2FReXZHNjhJMDF6LzBiTTh6dG9tRWZL?=
 =?utf-8?B?RjNIYTk3dlVQVzNnS0dSMDVLM2tSVVl5RytpYTBFQVE5UmdZSVN4MFM5UEh3?=
 =?utf-8?B?ZGs1cStOK3VTMkZnOXY5Uy8zekJEZ3hXR3puVWxWaTZscEJTZ1JlSS8vZXN3?=
 =?utf-8?B?V0lUd0tFUCtQQ3RPdVNXS1l1OVpHZ2UzOUc0dUtYQTdwaGozT1FTYjdkRTMy?=
 =?utf-8?B?dmhGc3ZPWVhZdUpEeWFhanJ3WDhqM3ltUDRHMWhMUmZFaVp6R1FqY1Jib2h4?=
 =?utf-8?B?WDRpUENSeDJ4MXlSOHNvbVBPOUJseTdaajZ1SU5JUlduY2wxUHFzQTAvdkxQ?=
 =?utf-8?B?MVBDamlVZm0veUpHSGF2N2s1VlAvdlQxVGhJNVVjNm1TSEZPM3dNSllYdWU4?=
 =?utf-8?B?VFJEakdhLzY4ZW1UMWdjeG5qem5kVGVUQUl3SkZFSXJkZnZnU3R4NDcybThK?=
 =?utf-8?B?QW0vUjJUVEhGS1VScFJoL0dYQWc4ZWlYSW43U1pRcXRvc0NSNXcvMzJZVFNN?=
 =?utf-8?B?RXVKZkFmSE1pdHVmOUpLblVWWnFLaHVFR1pwSE5WbXVSaDgzY0hwRWVVYzRV?=
 =?utf-8?B?VGFZdWVUd1NlY0pXdHQ2S2NNUElMLzFzb2xNK2dBcDlCMEhwcTBTZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f62b41f-39e2-4f87-28b8-08df55392a8c
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB923065.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:40:12.7215 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2XXj25Z4q1FKD7khOKLirgGyuhFHCGoRY5TGeX1jOwHys777lCy/EZtBXLD69xgMXrl7rMWTUnRfpGS5i5fQNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7067
Received-SPF: permerror client-ip=52.101.53.49; envelope-from=tdave@nvidia.com;
 helo=BL0PR03CU003.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/2026 4:11 PM, Tushar Dave wrote:
> This patch series introduces a mechanism to specify Guest Physical Addresses
> (GPAs) for PCI BARs, allowing explicit placement of guest MMIO BAR addresses
> to match host physical addresses for assigned devices.

Gentle ping on v3. I would appreciate your review. Thank you.

-Tushar

