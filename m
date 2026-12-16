Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517AA606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V9YA+6ZC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmie-0004yz-5p; Wed, 16 Dec 2026 05:58:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdmic-0004xR-7k
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:58:46 -0500
Received: from mgamail.intel.com ([192.198.163.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdmiY-000743-9v
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:58:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797418722; x=1828954722;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3JSjn9WST4cNTFma5vxyNc0p/TLXMJQGchgUX7yxA/4=;
 b=V9YA+6ZCCTFZaK2qfq+9/femorpkEpLJ5mEgky3fivdAihuOKLLAY+xE
 X9DtiEHr+1LxeoInZlH2OOHAswYjA4Nw18L/MFT9l3HD8eyOrb6h3L6u+
 fI1xOYpE4PxIUzSJ7eF2OCmnvUidXhZOnEdOdSFr4AAfaA1XZzal8aX9s
 J9kUyD8ZuoGSi//SNbwM/VEwN/fGcMQihmRiRhxR7Wm1Z9WdLIUpwtjxL
 D1p238tKGwu//Alz2ODAkuAWCUeLTC7o6M9EZ6VlWhiGo5nwTCoZyAwiV
 3S8GyXD2/BjW4BHwABS5dXlGXzbwu6gklIP/dhgFCbhP5IsAZUrLtW47P Q==;
X-CSE-ConnectionGUID: uDrcVzGgTZiJRD8VQ3mbVQ==
X-CSE-MsgGUID: cSSRzf/5RiSbrv3NtB1aHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6376681"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6376681"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:58:33 -0800
X-CSE-ConnectionGUID: QYlmqerORQ+wGw/tYg6NWw==
X-CSE-MsgGUID: 7+NIHhD7RgiFzDjYpAq7Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17071799"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:58:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:58:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:58:31 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.10) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:58:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bEhsK1xUDC/COWEPoJOQ3qNTQqaW2NVr/iTmL4Kws+7ob2vJHASbHXg+VbhMlN+F9L8eDCmo1fVHSISM4Wum47Akbr4JWpKX5G0Fb0fzJrJEtLRJQtb84x7VGjfwYftKFv8rkFQcQYZijp1mRINgnwSJN+8V8W+S2M9JHXME77fUsKHQ99dyoyS3gEKyRkVIZlK8l13ExkWjL9k5uH8FLSnFPAgBYhD9hU1QvFxpn6oq0QvEcM4AIm8ohnwjZ3RqIzOG4THobjsUk8ZnQVyKC1I/PoPAUNk5Rbv/hbTcMQwzsB/o0kUr4cbQYiteiAl9bMNa+uTdgVdsN6cZ7SOjqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3JSjn9WST4cNTFma5vxyNc0p/TLXMJQGchgUX7yxA/4=;
 b=TqeLEFtoO22GPHwkXBS3eFI/zgFMbD4KuO702oQu0LSEJZtEyIbUmL4J+/aINcpvKpQDVFJkrMsal+y03JL2uX9UQQkK8pklPiuFUiz+PBve1EoEIpGRZUOtw81Anw5KfoDurCLXFxTmqkAp4P77whjV+DvV11z/TXT4OppidoNQ/PLgfDL61M5i09EjOlxik0kiBhTmKuTsEj66k3pnVIvj7/O5k1dJSFlE5zknmdvuiUcSd/fSclcI2dDr16OwY/T0nmooHk0oirmfzAmIcge8EgBN59Ccl9+GnxGxUvY90iuaruHHOYrRQ4mI3STSRo2KPUoEpic2MywZXzko2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA0PR11MB4527.namprd11.prod.outlook.com (2603:10b6:806:72::17)
 by SA0PR11MB4749.namprd11.prod.outlook.com (2603:10b6:806:9a::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 10:58:27 +0000
Received: from SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe]) by SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:58:27 +0000
Message-ID: <9885bf48-9070-4d77-ab4a-4ac77e6e8835@intel.com>
Date: Wed, 16 Dec 2026 19:06:50 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
To: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 =?UTF-8?Q?Cl=C3=A9ment_MATHIEU--DRIF?= <clement.mathieu--drif@bull.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-2-yi.l.liu@intel.com>
 <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
 <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
 <DM6PR11MB40105B6DC83977E3E7B3E5F3925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Language: en-US
From: Yi Liu <yi.l.liu@intel.com>
In-Reply-To: <DM6PR11MB40105B6DC83977E3E7B3E5F3925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR02CA0005.apcprd02.prod.outlook.com
 (2603:1096:4:295::7) To SA0PR11MB4527.namprd11.prod.outlook.com
 (2603:10b6:806:72::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR11MB4527:EE_|SA0PR11MB4749:EE_
X-MS-Office365-Filtering-Correlation-Id: c91127bb-b8c3-4afb-e653-08df5b638308
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|42112799006|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: KTt09nr7MR4QJPeh5otW+P6VQMKzEqHg866Wy0gPxz4KfDvZf9cRIMR4TnSkHDw0DlpsDFUhGu3TOlQ6NgKdOSajbYTJ+2XJ6zB8UL1g8sn2RDDNghOBh8CvVgyNkyW5GgMbh5CpsDmmrd1NNQK7jGWk2Ip+NZihf48D/+q3NhApyzO0Dn41cbWDI+yiuBfzUoI5yQgE1eLE/LXcRtyLiYzc6Ql1Jw7V0Ywz7D4bIjlDk4Q3kPO6/aWKBMaOS3jV24w9jkMiLkPOGq79lIkKib8yCQcmOO5jtoYEHOAJiL3mryWKZGYCBpqYJGmIJjFTQi4L3K9ohWoU/DxE5e2MuLFrSZOavkgNkUCN88aTfySjKoED2gZHHESYlskdd/o6eiLgvpS7Q9b9hLZpCwu7vOgxSsmkDlgtUfi22z6CAwQA3Wh18+YEZI39Drxb91I9UeDN8NEqdqw9nYhOrhEjUfX7yn+1RnLkFz5V8MVViZOPoZA9YcckeJgxj7yrjJluRufO5aRDLvWmdlDYEigasbJX6JMuef4FsfA2KB6IStdhdIq0P6ITt8hujVvLMYdhdpMqi0e7Wjd9JOXUWZRA7uJoR+gbOWkXZtgOWTpQ9y065sGSt4OqsXRP8WJ/mgznYFKjU5AZqq5XqUK33bb79EWqM9erDp5aUsWHQyY7ZnA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR11MB4527.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWk1SE1IeUFwVEdjSHZsTHR5NURONXcvUWYxbWZXb3VlSTlGUEFwaXNtektt?=
 =?utf-8?B?NTZuQ0hjdkIwYTdJK2x4SW12VGZqTFJ6NWNha3M2NnlndThqTHVLU3BVb2N0?=
 =?utf-8?B?V1lKNndkWVhPRGRENzV3cHdsSmNlbFhSM2I2N1IzSnJnZEcxMHU3UHFxQlcw?=
 =?utf-8?B?NmJlbEwzK29UWERvUFVKY1ZnOUJrM0VEb3AwbUxEZW5nL3ExYTU1UkZqQVIx?=
 =?utf-8?B?RXB1Tm1DRXQzbXlrbE1qdkxGVXl2L0F6UlhyV0V2VUtoTE42NDhwN2FHU1pk?=
 =?utf-8?B?NFpQcmNqN1JJMFZsYVNGa1pMMkswRXZGNmZ6dXlCNFIxUHZITlR2d3BqZklO?=
 =?utf-8?B?NjB4Mk11NFFxL1JWMHU2MWV2ZjZVSG9kZDRkUks3bUdFUkZuRWM3R0RsV1BF?=
 =?utf-8?B?Z2s0ckEwOHVteThXTEZWUEhTSThpTExnL2tHRThaa1NjTzMwL28zbnl1MWw0?=
 =?utf-8?B?Vkwzay9GMlYzZmQrYkpZb1hmWWJ0M0dlbGd6QjRhNk1kdHd4c1FkdTVHeTkz?=
 =?utf-8?B?WnRqK2pIMUcrQmo4d2hXb1NJNFR0clM0LytwTmE3VnhoSE5USXBNdi9IM3lj?=
 =?utf-8?B?QzJKQW5FOGNZMjNRUzV3V0VnVm9XZUZwN2IvN3prbm9Ed2Q3bDFXUTZ5Z3g0?=
 =?utf-8?B?NzduZ3lUREFHeE1ZWTl0bDhzRklWdVc4d1NQM3UyeGlBN3lXWU85K1BIMHVK?=
 =?utf-8?B?RHRwRUFMdzNrSjlzaCtDb2pCY2NtdlZMcXdGWmZ5bkdIeElzRGxNOUtVeUxS?=
 =?utf-8?B?aDhTZnFKRWNnR0VoRTY0TUdORVhCTk5nVTNWMnlOZGFKYzVTWXY0YWlMUzhV?=
 =?utf-8?B?V1J1SmRBMVRwODhYSjBVMTFXTW5ERWhKV1hsMHJnVzFFZkdHZTd1L0ZoTTRT?=
 =?utf-8?B?YUdvRnlJNHZ2T2RiUmlCQWU2ODZveW16SXc5blRJdlhxejNsbWdScnRHL0sz?=
 =?utf-8?B?N1NUdElhbVBrRFRYb1VLeWw5NlJ2THVydk9tZDFWc2FoWFZGOEhzOEtXQkxs?=
 =?utf-8?B?WWc4cnRpNVlEWnhQZytpd2pCMnhDMUUyelI5bDhOQUo4K3I0R0hyNVl5OFYw?=
 =?utf-8?B?MHpzWkF2TU9nVFFYNlowZGxzSHVNWlAxNU1jc0NWZHNtT0hYdHBZM3NkTUd5?=
 =?utf-8?B?WkZrT3pQZktucExGSEQrOXd0NmVuMVR0YlFIK3ZmQyt1a3NBYmRwN0QyUnVI?=
 =?utf-8?B?UDZvRHFwRjkxK1hzcXJaZnVhWHU3OFplc3JHdkZBMFMvTE1NMERIdnF0SXFx?=
 =?utf-8?B?YUYvczVvK3hJK1JqU1JuNWM5ajlkMzEzeGFEWVB4VVI1RW84dTMyNmdKQlRs?=
 =?utf-8?B?Q3JTKzZiWGVuR1p5bEhNc1dTNWlZbnlnS1hSbHBtczR6WDZ4Vm16MTZ3R0wz?=
 =?utf-8?B?ZERkS0wzRktiVXRyaGVwMzVQbE43M1kxTzBrZUJ3WXpJUDZrREtHVm1lSjFo?=
 =?utf-8?B?eFlwV2VhaXJXMWVrVDRiNFkzVkJUNGNtV0RSMG0vczlqQTV4RTZsK0d3cTQr?=
 =?utf-8?B?ZHNKUkhMYkdwdEJLOW1oVnprQWt1SDZ6a2o2ZldRaGh3M29na0toQVYyRlVJ?=
 =?utf-8?B?TVFnNnFXc0RITEQxeTlaWlJFRno5elhPN09ucWNRM1VXUkJnQUNoRGxYYndp?=
 =?utf-8?B?TThOa0NpditTSGpZKzRmbkE2Y0p1KzZtdHljS0lVK2lkcHM0WFlwZGdkUWRu?=
 =?utf-8?B?eEFyQ2t2U0J2a1hsS3ZjeHRZQnl2a1ZjaGd1R1NmTVYyT0RrNVRGZ1lYVEJM?=
 =?utf-8?B?bURLNWFRSnNPZlhpckpRUEw3Qi95cWhldFY2NTRzN1ZuN1RydUsxbC9oYVMr?=
 =?utf-8?B?Sk9GbW1uWkhwa0lUMGN4b1M5TStZZTF2blFyVmNRVWhzY3RRVHl3bG1Jckov?=
 =?utf-8?B?TUp6QVN0U1JuNmtjVmdUQkhuUUhtbllQQkZYYW94UVFOQmZYbjF5NHV4dGpJ?=
 =?utf-8?B?SzhqOXdXNmozUCtrdU52TDFKM0dsY2IrTmtMWk92MVhybWw4RzhRVUUwYnlz?=
 =?utf-8?B?Tmcva1dqTDNvTWxzMElpd0U1bTRycjVoNnZJYWFrUm9iV1VISjhmTE1TWER0?=
 =?utf-8?B?YWJsVCsxcEdFM2VjbDZqOVc4QTE3VHYvVGRvaVpOVE9GMU5sd1pTc0QweGtJ?=
 =?utf-8?B?MVRHRitUUS8yZmhjaTllSjAzZHJZNHp6dG5OVGdVNUxXTjFuVi9rUWVMMmlS?=
 =?utf-8?B?K1psNjJvVG1JaEI2azgyNHhmcW85M0JDM0JJUi9SVFZDUFREMytyTjhwOU5y?=
 =?utf-8?B?bVBDTEtJaEVLcm1UU2FDeTM1LzBEeGRESFVRZ1lENnJJTlJheDc1MmZXNGZY?=
 =?utf-8?B?V0pJRGtvZ3dla3BMM3NrcTkveGN2MFdOMmxMU2RuOVFNa0EwWUYwQT09?=
X-Exchange-RoutingPolicyChecked: lJzM2DAxPf8m0vQjJWYtPT3kk76uUqMfIpQDSLrubYuQ/65xR9lj137OY8wZ9sV1olY7hcqMESrx0BkYuRoTQr3GFOJMCMT/3YZYZU5gACFTKIIoWBFZpfyeANnRRWcbC2l6OD4KfMU57arAzQLcj5OzAGSdwnMg7lped6DXUSvfApO36xp77/vlknfqrqKYE0Bu8BydGc2ImJi87ahUlUi6LOmXDuPTalqSeeg3e4h0Zv8SZZxCcz3XaJa0aLuM1dasIU+V/Sqf5a8W2GdpLF8Wh5uc+m5fk14yo3eXUSw6VQMlAxBowbKRboUTNqe5S1XIaBQi8KozZAN6ZtzLKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c91127bb-b8c3-4afb-e653-08df5b638308
X-MS-Exchange-CrossTenant-AuthSource: SA0PR11MB4527.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:58:27.1739 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tFvyXdQsfSo24j+UcwJnrueEkcByeTFQP/StOLnGf0GMoYBPfDiNbogOz4S/l18kxmGn+f1TD7qWeiG1AFYzVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4749
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.9; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 13:23, Duan, Zhenzhong wrote:
> 
> 
>> -----Original Message-----
>> From: Liu, Yi L <yi.l.liu@intel.com>
>> Subject: Re: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
>> reserved if no FS1GP support
>>
>> Hi Clement,
>>
>> On 12/14/26 01:08, Clément MATHIEU--DRIF wrote:
>>
>>> Why don't we set the bit in vtd_fpte_rsvd_large[3]?
>>> Is there a reason I missed?
>>
>> Good question. Setting the bit in vtd_fpte_rsvd_large[3] would indeed work.
>> Since we only reach this branch when PS=1, folding PS into the mask is
>> functionally equivalent to this patch's explicit check.
>>
>> I actually considered that, since it follows the same pattern as SNP
>> handling (conditionally clearing/setting bits in the pre-computed masks in
>> vtd_init()). I didn't go that way mainly for readability:
>> VTD_FPTE_LPAGE_L3_RSVD_MASK is meant to express "reserved bits in a valid
>> 1-GByte PDP entry", and PS is the very bit that decides whether we treat
>> the entry as large page in the first place. Folding it into that mask makes
>> a control-flow bit indistinguishable from the real reserved bits. So I went
>> with the current patch.
>>
>> No strong preference though, I'm happy to switch to the mask-based style in
>> v2 if you/others find it more consistent with the existing pattern.
> 
> We can say VTD_FPTE_LPAGE_L3_RSVD_MASK could also be a bit mask for an invalid
> PDP entry whose PS=1 while s->fs1gp=false, in which case we should set PS
> reserved in VTD_FPTE_LPAGE_L3_RSVD_MASK.
> 
> Since you have no strong preference, I'd vote for aligning this with
> the existing pattern in second stage to keep the code consistent😊
> 
> For example:
> #define VTD_FPTE_LPAGE_L3_RSVD_MASK(aw, fs1gp)

ok, then let me send a v2.

Regards,
Yi Liu

