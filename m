Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47597606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E7gGRbpz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc1Z4-00066d-Ls; Fri, 11 Dec 2026 09:25:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tdave@nvidia.com>)
 id 1xc1Z0-000608-Tk; Fri, 11 Dec 2026 09:25:35 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tdave@nvidia.com>)
 id 1xc1Yy-000708-0d; Fri, 11 Dec 2026 09:25:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ww19w0hkKEdFmbpREgHZ1mblA9EDOT/sjpj+oTEyHKiZuhKF0eqqw8WeqGtBAG1UGaluKLYjQnPRkBc+wzHfddoyKhXS31bUZkYuSfGBMlH8sBXSV0VUGI26rzEgiXxL2Nzel/dXTdbjxcxY+gU4zIs776yuvzZrvxWCSTXRVMgfkLKnCfdcCYuTA5VoM8CYEYmmH1KV8U5xJWQRG0zSU5Yr6MpvCttiym8wAEfpL6uQGnhmt7ADudB/bpnHnnaVL3H4f6sYrLnoT0g2DeS1EQmFj720XenWgbsCIWIvoiH9aFYfipp3jA/9xEx+3oXCwqWxZrHq+Vx+MogQ3u1QKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ApzwDh8MKT8HW/+uxGxo5QZ1zHTMxZzCwY4MaXWLvNs=;
 b=H3jiwHoYr7xkwYI0nLNxFwASHnujomezQ3dD7GNe00KyJ12HNKcdnTfS5+N56X3lNSSy2t2rU59oTBrmdYONy+5N8K9xgCpwj5tz4gfj+WHEVfumCTRF7AaufiYH4oKe6dMV5hjvTG6Nz4RvRc8b+LAoGGWWASuxfNOGiHIE8bRONrolhhYtNUs504pm6+Fbl1Bi/rpqfrtmjGDWwYPfWUSmX8YC4yEFRY59DuGJ0wO6Po+QJ6RPMURrMq7zmK+fS1Jr4tpcxubWCGVnL7mZEZoLCUrEdh3A93KeLkJw/vBS3N4mY2zBJ+9miLnOhRdhd8k3IS7oJLSEmGjENYam5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ApzwDh8MKT8HW/+uxGxo5QZ1zHTMxZzCwY4MaXWLvNs=;
 b=E7gGRbpzNOK7lmfMZ2qIsAqBR3qn82RjUdoEaAE5vsjDG3omKkihQBO+3AmWvYU9wT/CTK2/92xec7Dr22poir8PKeDhXXEGwcC9gVXgrJPdapKcFYCj2tHuoRNGtZqaqwCJGCW+5Rd7v7owKAzTuyeFZdLmOUbEIhKouBg+FmJj19wm+diUlRllaIZGWhtbclK1qiYN6EE+KxkcnM3GYNTMCST+7KkizJSN5dtBVNM6thUBvD8QBFE7h0JqgjijIM9jzDQ9m2PGh75YQNis+ddJ7a3SlJ9gLPHSoNTXKfpp1UvxoghTJle52izsStOrmZFUVkIea5fKCfZZIvP/FA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA3PR12MB923065.namprd12.prod.outlook.com
 (2603:10b6:208:627::17) by LV0PR12MB659346.namprd12.prod.outlook.com
 (2603:10b6:408:608::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:25:24 +0000
Received: from IA3PR12MB923065.namprd12.prod.outlook.com
 ([fe80::1c83:bf47:4202:50b1]) by IA3PR12MB923065.namprd12.prod.outlook.com
 ([fe80::1c83:bf47:4202:50b1%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:25:24 +0000
Message-ID: <66510f78-cbd5-4ca8-abba-e7cd92ef78e6@nvidia.com>
Date: Fri, 11 Dec 2026 08:25:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed PCI BAR
 placement
To: Varshit Pandya <Varshit.Pandya@arm.com>,
 "devel@edk2.groups.io" <devel@edk2.groups.io>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "mst@redhat.com" <mst@redhat.com>, "marcel@redhat.com" <marcel@redhat.com>,
 "alwilliamson@nvidia.com" <alwilliamson@nvidia.com>,
 "jgg@nvidia.com" <jgg@nvidia.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "ardb@kernel.org" <ardb@kernel.org>, "kraxel@redhat.com"
 <kraxel@redhat.com>, "clg@redhat.com" <clg@redhat.com>
References: <20261123221105.37029-1-tdave@nvidia.com>
 <001f2abe-0f47-4631-bd6e-ba9c5e652cdc@nvidia.com>
 <AS4PR08MB780660251F37FC1D7C4B697485532@AS4PR08MB7806.eurprd08.prod.outlook.com>
From: Tushar Dave <tdave@nvidia.com>
Content-Language: en-US
In-Reply-To: <AS4PR08MB780660251F37FC1D7C4B697485532@AS4PR08MB7806.eurprd08.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0002.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::7) To IA3PR12MB923065.namprd12.prod.outlook.com
 (2603:10b6:208:627::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB923065:EE_|LV0PR12MB659346:EE_
X-MS-Office365-Filtering-Correlation-Id: 67fa2f08-0ff2-4566-19fa-08df5792985c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|4022899009|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|18002099003|56012099006|6133799003|13003099007|22082099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|10067099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: xqy0y/RVUVEpmNXYxNliTyZQltKlXoPKYa7yk/2ewUS734Yf1KPRWvTsw6eiQKEQMNwrOXkynIfOJtefvj/0VpFjPqlLEmlf8ZMpUx7OivsfGVm1/9ds8H/VCaTlNyqvXZ9OPhXaXsTNHCkniw5m+yAJ4Y78EaXntyJlsSc3YNYu/gRIaRK28HsWMVZf2vfyH10XpeXKXEiqeZ+uLVxcsstGFB2pyxK8cFZqSuvxRw8IJkrUMW8eS3nY96v6p3QQerQJhJdbz/C1leqa1FRBPJCn6UDJk6SE+seb+A5aduxRkZ4pjO08gGIffqITNVOWQ0prNLRFiEXXn/OmA/x8MdEGtmKn4l98a90Mrdu+f3b+iE/+KW6Lc4iwHax9WFUYh/7hgdJI+MyXRXuhIvx4bDefW351oNqPo3ZrZ686Y5EhBrgc+hEAv65Vr3olFq9LF3Kl1rvh8onpTtsh8JgXpIlv/r6b+jpsk63q8FDWEEEKrT3w7icbKhid+RHud/TcGPGxYp1EQWfutIvVAQ9Va2wFrY/5jNk1nO7grTHrr9B8bHCg8Nruz/qKO7vQryg6nB4FD6fKR52uZdA4ocoqFGgUXL0lG/14Ta/wchpXIl1MTciGqKOfcJwLkYiz2aIbOKZcMqBYjquRnKPRV2xof08zMTfTNmVwNa/dzKik2qw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR12MB923065.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(4022899009)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(18002099003)(56012099006)(6133799003)(13003099007)(22082099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(10067099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1BUc3UwOTFxMXkvcDMwSU90ZDdHdHR0bm5DSWU3TzNKZVFqc1BkYXNJZzRa?=
 =?utf-8?B?QVhtL1JlRlpkRnJuSkFVa0hhdzF3UDIyYmRNdDMzcHFBVTFiZVRWT2tGcjdI?=
 =?utf-8?B?dG8wN1JodXh6RWxJSWE3SFJVeWNVTWE0c3R3VlNRNzRuRWhUdmxES09Yc0lF?=
 =?utf-8?B?Nnp3VjkwK3dKUEVGNHdFMEZhRUMzaFBvR00rYnF1bm56SjNwa2oyVnFia2xi?=
 =?utf-8?B?QzBZQW1KRjZsSjk1REx5Rk5jOWJlNlBFV3ovWGFDTnRrSG5keWhGN09oSHdQ?=
 =?utf-8?B?eGxpa2hvbzhJN3l5MGdKR3lwaERJcWk1TE00V3JEakhrUWhCM2pCekg2ZUJI?=
 =?utf-8?B?S1pCQWhvMkhpZTdJL2xRelBHbVRqSmxNU3plWmxRSDBGaGlwUnlqTlorRWNM?=
 =?utf-8?B?REZIUzJVS2pwRThkMThaZE1KV3d3WlJra2JTU1d4ekszanRrNlBLaFVKRWdY?=
 =?utf-8?B?ZGRmZ2EvNmRUYVkyNDZQd1QyMzJLVEpaV1Y1RDlyNkYxUm0vZmpSUFdFUFIr?=
 =?utf-8?B?bGhJL0xFNXBSdzVDa2tvTzQ5WnVDRmczR3RNeXpjcUQzYUlCQU5sMmozblhy?=
 =?utf-8?B?Mkw5eDVUNVpDR2xOQVIzeVBReUc2Q2dvL0VQb0c4emFBSzF0eU1EWnQ5MmIr?=
 =?utf-8?B?ci9RV1ZwWUhmVWsrdDcwZzNoUXErWm1HQWZ1V3B6bTExZlk4VnlwK1d2aWRk?=
 =?utf-8?B?aXBPM3VRTVhzN21kNEJxTmtGRk1OS2RuVS8rOFVOL3Nya2dKRnRVNFBJWm5M?=
 =?utf-8?B?WFhHbjEvbWsxVHdkOHkwVU00SGhNc081SjdsVXR0dGQyM05IMzJyeSt5UnhT?=
 =?utf-8?B?aWV1TkZHc3kwSFpzOG0zZmIwSkQ4V241V3ZCbGwwT0NBTlQyMmp1a1dGdGZm?=
 =?utf-8?B?d3lWTWord3BZN2ZSQVFGckZLYjU1VSt0UW9rZC9mbGQ3OGE3MzZra1cyU2xq?=
 =?utf-8?B?WURkcUR0dGdrMUxOU2dXZXpYMjJ4Y0ZadkY3NDUyelBvelh4RmVmVTIxbmg5?=
 =?utf-8?B?WnhiMVBZcHFad2pvWGxWeklYMW5lNDFrTkVzZWFoeFdFOXpwVEVLNGlCWlpX?=
 =?utf-8?B?QWpuNW1ZNlp0citkYTFDQzgzNUx4WmNBaFFFc25iR3NDTEZjdkFnWmZoa0Nj?=
 =?utf-8?B?MjNwMDZsNGwwaEZ4WTE5bHZrekRCTmR4Z3lHZDZRdVlJMS9sVVRSYjZaNW1C?=
 =?utf-8?B?ZmpBdVBoZDhzSFdwN1luS0I4aUZQOVZFTFZWZlZkWVFteE1ObDFydGVlK0VL?=
 =?utf-8?B?L3AzL2NwNUZxdTZJRU1LaUFGVlcrY0ZyOUdkeFRvMExua0dPRjh2L3FFOWgz?=
 =?utf-8?B?WGE1V3JVNGk5ZXpldE11N1lKMW1UWENUbDlVMU4xMk1ZY0k2OFBUcEtLN0gy?=
 =?utf-8?B?OVJKYnEvWkxoREdwNVNYU1hGdUdGQ1pxUUtBUUpSNGlPeWc2YXV6RWU1OTJk?=
 =?utf-8?B?Tk41b1ArYkp3SjlFZ3J1Z0FDa3lISm9QKzlOdVdVa1dyaXJkZEM5ZS9KQ3FM?=
 =?utf-8?B?bVVqODRPaGJHNTlWNUxhWG9zeDkwN3RqTDUwbGJrQ0l3KzZzOWdicHRNamwz?=
 =?utf-8?B?VVNYQU5JOWxhWXRabEtIanRkU3l5MTBDdng1alBIaUlMdmRGL3YrTzFlanNK?=
 =?utf-8?B?b2tKek5PbzI3emIwUkF2SzhFd1lScnNQNnBrU0sycUFGelRsbkpBbW5EcTdj?=
 =?utf-8?B?UjB4eXV1eHNuUWYxdzgxdmRiSElxR0hNcDZ0UjFJZUczSFEwM3NJbmtkb3JJ?=
 =?utf-8?B?dXQ4QU9ROTFMclJPMWttL1Ryakw4K2VBUjdRQ2o1YS9yUzErNVRKMUt0K3Zq?=
 =?utf-8?B?T0pHMmpFbEFmWjcweDczcUVUdkZJUTNIVVE0Q1dMdXEyWlBncmxyVWxqdkZs?=
 =?utf-8?B?SHpyY0dsMHhYNzZmdW1FRk1DR0szTGUxdUpTVlhKYS9lQnhjUGZTamNHa01l?=
 =?utf-8?B?cklqbE40bmRKbEJEV296cmlwOHpRZ2NyeHVJam1WMUZONk9ENlZqSnNMRlQ2?=
 =?utf-8?B?N3NTV0hyWGUzUUZ5cVJHWnJ1UWRPdjhqWm04clNiREt4NS9RZ0R6eFRyOTlp?=
 =?utf-8?B?WGF4eE8yM2FGTERDQnc3MHU0N29FM3FDMHNuRWZxbWllVCt2aHNvMEdUQlJH?=
 =?utf-8?B?ZkE0TDV4WEhXNC9HeTFlSEVQV2IxaXcwUEN6WVorRnNFWGVEMTBpbGx4OXdq?=
 =?utf-8?B?RkZFR3hYWHBtbkc0YmZJUHhsU09zcWszRVIxZnBkcHpqV09PK3VVaHZvK3VC?=
 =?utf-8?B?MUxDU25xNnlYVlRFL3J1OXdmSmhibGVPZzZ4SFpBTEdKNWQwbmNsNDl3Z3VP?=
 =?utf-8?B?Z0Q4Tkc4TVlLZU5HKzVDVGFFQ3RHNVg0emljZUUvdVUwU1BpU1JmUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67fa2f08-0ff2-4566-19fa-08df5792985c
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB923065.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:25:24.4616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dEYMlcXPeUWjvsAw4C5tG/BX2BMI44e+/EdRyFUaznJF6/litCerXOu2PdxVWMnS3NyeGW59B0nKRTSTnsbaBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB659346
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=tdave@nvidia.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 4:55 AM, Varshit Pandya wrote:
> Hello Tushar,
> 
> Please raise a GitHub PR for the changes since we use that workflow now.
> The corresponding reviewers and maintainers for your changes would be
> automatically added.
> This link should help https://www.tianocore.org/tianocore-
> wiki.github.io/development/contribution-guides/github_pr_tips.html
> <https://www.tianocore.org/tianocore-wiki.github.io/development/
> contribution-guides/github_pr_tips.html>


There are no separate EDK2 changes needed with v3, as opposed to the
previous series. In v2, QEMU passed the fixed BARs through an fw_cfg
blob (etc/fixed-bars), which needed a matching change in EDK2's EFI
IncompatiblePciDeviceSupportDxe.

With v3, QEMU describes the fixed BARs with an Enhanced Allocation
capability, and EDK2 reads the addresses from that capability. EDK2
already has EA support with PR 13186 (merged 2026-10-27), so stock EDK2
works.

-Tushar


> 
> Thanks,
> Varshit.
> 
> *From: *Tushar Dave via devel <tdave=nvidia.com@groups.io>
> *Date: *Tuesday, 8 December 2026 at 21:13
> *To: *qemu-devel@nongnu.org <qemu-devel@nongnu.org>
> *Cc: *qemu-arm@nongnu.org <qemu-arm@nongnu.org>;
> peter.maydell@linaro.org <peter.maydell@linaro.org>; mst@redhat.com
> <mst@redhat.com>; marcel@redhat.com <marcel@redhat.com>;
> devel@edk2.groups.io <devel@edk2.groups.io>; alwilliamson@nvidia.com
> <alwilliamson@nvidia.com>; jgg@nvidia.com <jgg@nvidia.com>;
> skolothumtho@nvidia.com <skolothumtho@nvidia.com>; ardb@kernel.org
> <ardb@kernel.org>; kraxel@redhat.com <kraxel@redhat.com>; clg@redhat.com
> <clg@redhat.com>
> *Subject: *Re: [edk2-devel] [PATCH v3 0/5] hw/pci, hw/arm/virt: fixed
> PCI BAR placement
> 
> 
> 
> On 11/23/2026 4:11 PM, Tushar Dave wrote:
>> This patch series introduces a mechanism to specify Guest Physical
> Addresses
>> (GPAs) for PCI BARs, allowing explicit placement of guest MMIO BAR
> addresses
>> to match host physical addresses for assigned devices.
> 
> Gentle ping on v3. I would appreciate your review. Thank you.
> 
> -Tushar
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Groups.io Links: You receive all messages sent to this group.
> View/Reply Online (#122302): https://edk2.groups.io/g/devel/
> message/122302 <https://edk2.groups.io/g/devel/message/122302>
> Mute This Topic: https://groups.io/mt/122425453/8778942 <https://
> groups.io/mt/122425453/8778942>
> Group Owner: devel+owner@edk2.groups.io
> Unsubscribe: https://edk2.groups.io/g/devel/unsub <https://
> edk2.groups.io/g/devel/unsub> [varshit.pandya@arm.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
> IMPORTANT NOTICE: The contents of this email and any attachments are
> confidential and may also be privileged. If you are not the intended
> recipient, please notify the sender immediately and do not disclose the
> contents to any other person, use it for any purpose, or store or copy
> the information in any medium. Thank you.


