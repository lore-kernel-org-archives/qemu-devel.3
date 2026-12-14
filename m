Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EAA606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUjhXKGz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczUo-0005k5-GZ; Mon, 14 Dec 2026 01:25:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xczUm-0005jq-7I
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:25:12 -0500
Received: from mgamail.intel.com ([192.198.163.16])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xczUj-0000Rm-Q3
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:25:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797229510; x=1828765510;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=qLW/l1eLSGbt2oc9esiWznvY+mT9Ol68XLRXbqdNvYM=;
 b=cUjhXKGzTQrU0It4lhFWEbXeFGTWuOCt92S7qpQq95At/0BC/8SJZwGF
 6CKqzZUVLwb7BXV3WR4rxU+nexi4F4zbp48ZskDJiRA1A7ZG/EaIZdHG1
 DqC1trWv5LsQM2K9A502sxtwlu0DvCJDkmMs317KCBLkp9cGFbvNnxgZL
 dWyaN2J0X7H4Zls7oAKGJnJAP16MMfLmEuWaz2BTJOaVZyZZNguH6zQBy
 hoGQs7Y6gQWhm3XkpLYKpdI2bqANy2GqlRM12KeEPCVCXMF8aDhFQNSBq
 3o3+OvKwoAPKCHmtVu8NdQxzl+3t1w0b3fmE6Is2VkR8mUDzoxByh77iL Q==;
X-CSE-ConnectionGUID: 2jVFwCkeSCOI9HgdoDcbaQ==
X-CSE-MsgGUID: D85XOtYRR86wUQLKn+sCPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6249706"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6249706"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:24:13 -0800
X-CSE-ConnectionGUID: PqJNzegLQGOtuv3ShYYlug==
X-CSE-MsgGUID: 07lQVmglQ06kF46AAyBUYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18247702"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:24:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:24:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:24:12 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.58) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:24:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoyNodWjlRi1/SPvWk/XkIGyXigasWf/GRHjW6k7x4hj4uf8si26I1ieUezrWVc6VfZzk6tjbnYooSwB92bzsKeJOlYo6z/Tm7TyUv6VUsk0iapfsVsBzl9mdJ7YLgADtmPGPCtMK43sGQsdli2wZLMeS3CVY2X//nwriT74nVzkUkeJcQi9eCtlGaY+eV6O+P1bXCAzt1hpz/kSe1bSXtb4h2Jf4JeNz3AOvwPzwA7QzTK1enp7gPqsITNncpj9q9IkUOQ58BZjAAPajjm6qoWJ6vunOgUqHTa3IfOxJELxZ/B0z4N3Wd0jURD2rVj9d3/7cA2KarG0TIe1Bwg0/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qLW/l1eLSGbt2oc9esiWznvY+mT9Ol68XLRXbqdNvYM=;
 b=FkLB+k5j3h3QDC+QWN/hR0nRkM0WL0huT4VGiGZBFsMhdpB815awVs97AzFNsix1W21oqQL+e6RoN1PNyFvQzHNuJiQ6Kmdb5Q9p+49NIh6jV0dsAK2BhWaNOU/2243v7qMxhFG+qd+dSaRWMwkiP8y/9EjRWuwTrINhDr8uzFBS+JC5pqsY7Eq+Y4I0HZyNjrwxyV1KCH+o/3OmBo9h6SJRXYuchedT+6acx4aztHo7R/4/QQaZ9R4TJXXWO8aJYRGzCqBYP8l2CQpL8TRxr4Mem/Nz/8SvkAIhmcT9JX4BihPEiYfPzEsf8QOkyzfiI9hGbuCeez9132pRnQFElw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM6PR11MB4516.namprd11.prod.outlook.com (2603:10b6:5:2a5::22)
 by SA3PR11MB235483.namprd11.prod.outlook.com (2603:10b6:806:536::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:24:11 +0000
Received: from DM6PR11MB4516.namprd11.prod.outlook.com
 ([fe80::8026:e12a:4db1:b672]) by DM6PR11MB4516.namprd11.prod.outlook.com
 ([fe80::8026:e12a:4db1:b672%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:24:11 +0000
Message-ID: <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
Date: Mon, 14 Dec 2026 14:32:34 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Content-Language: en-US
To: =?UTF-8?Q?Cl=C3=A9ment_MATHIEU--DRIF?= <clement.mathieu--drif@bull.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "zhenzhong.duan@intel.com" <zhenzhong.duan@intel.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-2-yi.l.liu@intel.com>
 <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
From: Yi Liu <yi.l.liu@intel.com>
In-Reply-To: <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To DM6PR11MB4516.namprd11.prod.outlook.com
 (2603:10b6:5:2a5::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB4516:EE_|SA3PR11MB235483:EE_
X-MS-Office365-Filtering-Correlation-Id: 306e4b2b-4a30-4224-b0ee-08df59aadd9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|42112799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: MIH1vkYNhLk75o5zKHNxX5MWSxu+kRB2pnQKTrDzzVeXUTte16eaOJvbujaKgHklE2aobj3A7+P+BVixDlFHa9XkzK9tZtmq7mW+6Jr9L9MvTF0HSVm5RzJs/jSGB7+1z/2qmg05e+LvnS0/IvfEr8SxKwewiyMejV2qomdmL1nr+6Xvc8+CPzVCbFGxBcbq6yFgRauhM4McxBgj5kjE1UpOWNMPArN2Pu7jJ5UZ3VzOqiRFGVm7GbaEudK8ZF/rBCbKuP5Ezki/KHosCk/4abNf9bP8pfZlbe5cgq9qF75om7bmLu1ei8bQl0McN9q2zwDnS78YQAK1ewvDY6XqcWp9EAmwJH1GZ36x+qyn6nCfGNIIcx2R3yNXqCdN/GkLGQKJLiW00BCCpOtNbAZpXim0oc51aiBWID+tznDzKfqcu4Xf9Xym+p6nZRmblqDOwAM1hg6B7+mq4x5tt/Z93DOoclVqM/LPNegXyZxqxFEaPiOpe6T+u6VIVvJbH1Xa+FB2VKPJOEz5Jc59wu91E7FuhzGnwGPoAxghoejBMxdOFQazfosV5/D1aOXIiAIZy5vR877npfnSUlnlC79Ew4deccyCg/DNQxpLTVjeCDwgOke032IsdiEi3InQiSccobsgEJDYX12emitetpJXRBy2X4PhIpBmWbs2j65jQOM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4516.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(42112799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ny94Q2plVUg0ZDFXQWJSbGpxMFVqNVkrdFRKRTQvdGk5L0FST3Z0V1hwZU1x?=
 =?utf-8?B?ZnNWdVhIS2xxeWNheDlCZi90NkRGenh1VEU4VXVXbU5rSlBIaXFwN2s4UjhJ?=
 =?utf-8?B?UFJPUUoxTWxpanZMSFhWUEVQa3c1bS80R0V2d2Rnam95N2MyRHh3WTVobjNk?=
 =?utf-8?B?UXYzc0pjN05udkoyV3ZKckwxOFVOZE91ZVFCTlJ0eno4SFlFRVNDSlFjSEwz?=
 =?utf-8?B?VnNpN2srdnM0SHpuNEtQeDdBTVB3NnhIamRDcEk4bFZCL1BDbEtHZXIxdGZZ?=
 =?utf-8?B?eERnaTE2OXBXeWhvM1BWOWoyZVp2Tjc2b2tZVDM1T1MzekcyUkNlblk2bUlY?=
 =?utf-8?B?eThTWDU4YlJLWmNrSldhMzRWMjY4d2hCOEQyR01MTW0vMnpITGk3NUZsTmFH?=
 =?utf-8?B?bVovSVhabzc2R0NtSjV2eU5uT3FDcUllSUhWQ0lWQUZzOGs3SFdlemx4WXR6?=
 =?utf-8?B?VUZyVmx5cTZoTEFYRmtCSGxMVU44ZzYrM0YvcG5Qemh2d2toejEwamM4c0NC?=
 =?utf-8?B?RVFjL1NzL1V0WVE5ZEptK3dFemxMUlM5aTlOYytBRW5icTVaNUc4T1dBMWlD?=
 =?utf-8?B?YWN6TE9QQytHOVlDbytlbjRNUkZsZ2JDZFZndXpYd2lYZVc0QXZseXJZZ2tV?=
 =?utf-8?B?TVdlT0I4YUVmdUNsU0dlVlFrZ3p6VCtqTzIwY0pEcnJDWk1jVzgvY281RDM5?=
 =?utf-8?B?Z1R4Yk9VSGhQY2ppeFJ3OStKK3VaSmJ5anBiaVV4NHlDYjJqU0RMVjdtUGt4?=
 =?utf-8?B?K01HNEZ5VFA3VVlkRHNWWnB0TWNPVTNBeHFuV3pJVlVpdFJ1eUx1U2lpWU05?=
 =?utf-8?B?djFrTmFUdWpSemJWZkZ5N1lQcXdzdzJ1cXFlK3Rza3pNQUxualgzUEFnNVVH?=
 =?utf-8?B?blpFNCtDRnkxTVNQOTZoam1QdFJBTlVhN2dHTms3T3d3VkRoM1ZsMWxxNXRJ?=
 =?utf-8?B?Smg1NDZ0RnhQM1FFbUk1NUJ4K0ZmNjdWM1FpS0tNdjM3czYyMkhvbzlUei8x?=
 =?utf-8?B?QjZKSnI2SGRZUXQzUzZicHZrY1R2RW9hU0w4YjhQeFQ5ZXE3eUkzc1Zmc3oz?=
 =?utf-8?B?SnpnWG9SekFwL3N0Z01VcWF0RW95K3doMy9aYWVZMVFBcUJxVUJ4TEQrRTEx?=
 =?utf-8?B?TXMrVnp6c1NGcThVZW9ieDMwYlpOS2VERkZiRTJqb0tGYk9iRGdYQVI5VElU?=
 =?utf-8?B?QmE5bWZ0M2FDeG15Y2xPcG9US0ZTblBZeVJEMXhDdmNhQlJ4Y210dmxBcC84?=
 =?utf-8?B?Mko5ei8yRzVtLzRsUnJ6TFJiTEhYaDNFVkY2L2l1cXB0K3N6MHg3YWx3aklh?=
 =?utf-8?B?UHNMT1hrOWRQYmhqam1DR2JyQ0pLampyciszV1dIaUUxcCtVRHBQRzBGSFcw?=
 =?utf-8?B?UGZBZVFkcXpDazk5c1hNcHoxZzYzSWFFR0djVUdsK0V3TUk2Tm41UnZwZGQy?=
 =?utf-8?B?UHNKVTlPck9GWU1vYnBObHVnUUVwTDNqckhHR0d3NENSWVhUbHhHK0d1Ukdh?=
 =?utf-8?B?YklxN3owT3dwdmtaNDdkb1c2UEVETlo3WVlpQml6c0lIZWZMeFlLTVlIN0dw?=
 =?utf-8?B?NHppWVFSR1NsRDFZL2dQN2JrdkliWlU0N21HTW5OU3IycjFDbXVuWUMvc2VK?=
 =?utf-8?B?ZC9yVTViV1RQdFFZSnZtWGErcE5wdmJMdDdMZE90M0paOVA0VGdwQ3Zod3Bq?=
 =?utf-8?B?UlQ0QzNQeFVEUkNHWFd6SE52dlU5LzZyRkxqTTdBeWZiTWgyN1k1UjEwWU1R?=
 =?utf-8?B?L29aZElxN2Jlak9rT0dlMG9pWVU4eFJtSU1jb2xlQ1Z0b29UN1pTSnRobUhF?=
 =?utf-8?B?bGcxMjd4UWllK3FUcWNGYjcreU9WeDIzcGpCUi82TTk3dXk3UDF4NjBaZTlG?=
 =?utf-8?B?UkV6WENqMjNCOXZiQ3NGdUd6a0NuYmR5UnltdlR4dHdjQ0c1d29pRTBrM2JB?=
 =?utf-8?B?QmExQjIyamlmS2p6Z0t6S0VtWWZsMmEzeHg3WWlhWU5nMjFVTFJnaGpKZzVK?=
 =?utf-8?B?aCtLeEtueVc1THhnOG54MzlXRFd2QUZHc3ViS0crK3FRdEwvcGR5aTNHdlNG?=
 =?utf-8?B?U1IyT1RQc244am0wY3J0UDlsL1VGdGhnWWhweWtTZXRKOHpaMDJBWEljTE83?=
 =?utf-8?B?dEJDb2gwZUpDNStXNzQyZEYzODhON01wZWhGMFRxaEgvSFpOdHJjcWxXOXlN?=
 =?utf-8?B?S0p1cUliQlBRSVZOZTR4ckxDSXp1RXRrdnVCOCtGK0hSYTBobUE2MHhiU21K?=
 =?utf-8?B?aDBNSzc5ZGJQWWNoTzM4VE9BcDQySEJJQVhVZ1AvbThJSHo0UDVUY0x3R1Ay?=
 =?utf-8?B?QXhHVW9aelJwTVZkay9NbkFGdHRkRThhY0R6WS84OXZDdUhJNW05UT09?=
X-Exchange-RoutingPolicyChecked: bMCdxxBpqWcegwz23wMYsQRbHV02SfQk2ZSl8AVqL9fzat0ce8d0wXTOvsAO8PNCx/Bn3UNqs3Fwh/ROWkUIMfrKvAOBsALvoPcj2Lw8FB+Ub7844RAtgctAclRGRbeS6ImP95sPvDEz0QRk/hx77wcWtY/EDfTodwLEKTBbeJIg3b7ENhjD4LRSqnQXpNY/KkRgzgPk7TspR3QHXPiBgn43Dsm/wTP9ciCdXdZsiWsdxHUtTL8jb5mfAV0iwbvmlAbP81KFmu1G773uKecPzBVDx9U5z+9pCnr1yDAFSMkANds7pdjmNN6UJrYq3OuGmvIXByHrt8utJ7hagCXFpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 306e4b2b-4a30-4224-b0ee-08df59aadd9f
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4516.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:24:11.1020 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rRH6Ua6GfOtivr357XM3aydZFaJkPRUjjElOy3PaYuMAwS+IXQ9MSwEEKnODGXQE1o5sw534GRy6q8PSaIlS1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB235483
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.16; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Clement,

On 12/14/26 01:08, Clément MATHIEU--DRIF wrote:

> Why don't we set the bit in vtd_fpte_rsvd_large[3]?
> Is there a reason I missed?

Good question. Setting the bit in vtd_fpte_rsvd_large[3] would indeed
work. Since we only reach this branch when PS=1, folding PS into
the mask is functionally equivalent to this patch's explicit check.

I actually considered that, since it follows the same pattern as
SNP handling (conditionally clearing/setting bits in the pre-computed
masks in vtd_init()). I didn't go that way mainly for readability:
VTD_FPTE_LPAGE_L3_RSVD_MASK is meant to express "reserved bits in a
valid 1-GByte PDP entry", and PS is the very bit that decides whether we
treat the entry as large page in the first place. Folding it into that
mask makes a control-flow bit indistinguishable from the real reserved
bits. So I went with the current patch.

No strong preference though, I'm happy to switch to the mask-based
style in v2 if you/others find it more consistent with the existing
pattern.

Regards,
Yi Liu


> On Sun, 2026-12-13 at 07:36 -0700, Yi Liu wrote:
>> Caution: External email. Do not open attachments or click links, unless this email comes from a known sender and you know the content is safe.
>>
>>
>> Per the VT-d spec, the PS bit of a PDP-level First-Stage (FS) paging
>> entry is Reserved (must be 0) when the implementation does not support
>> First-Stage 1-GByte pages (FS1GP).
>>
>> s->fs1gp already controls whether VTD_CAP_FS1GP is advertised in the
>> capability register, but vtd_fspte_nonzero_rsvd() never checked it: a
>> guest could set the PS bit at the PDP level and use a 1-GByte page
>> even with fs1gp=off. Treat this as a reserved-bit violation.
>>
>> Fixes: d9d32478ed45 ("intel_iommu: Introduce a property to control FS1GP cap bit setting")
>> Signed-off-by: Yi Liu <[yi.l.liu@intel.com](mailto:yi.l.liu@intel.com)>
>> ---
>>   hw/i386/intel_iommu.c | 9 +++++++--
>>   1 file changed, 7 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
>> index 01befad9a5..df2fd6ff0d 100644
>> --- a/hw/i386/intel_iommu.c
>> +++ b/hw/i386/intel_iommu.c
>> @@ -1933,7 +1933,8 @@ static bool vtd_try_enable_pt_fast_path(IntelIOMMUState *s,
>>   static uint64_t vtd_fpte_rsvd[VTD_FPTE_RSVD_LEN];
>>   static uint64_t vtd_fpte_rsvd_large[VTD_FPTE_RSVD_LEN];
>>
>> -static bool vtd_fspte_nonzero_rsvd(uint64_t fspte, uint32_t level)
>> +static bool vtd_fspte_nonzero_rsvd(IntelIOMMUState *s, uint64_t fspte,
>> +                                   uint32_t level)
>>   {
>>       uint64_t rsvd_mask;
>>
>> @@ -1950,6 +1951,10 @@ static bool vtd_fspte_nonzero_rsvd(uint64_t fspte, uint32_t level)
>>
>>       if ((level == VTD_PD_LEVEL || level == VTD_PDP_LEVEL) &&
>>           (fspte & VTD_PT_PAGE_SIZE_MASK)) {
>> +        if (level == VTD_PDP_LEVEL && !s->fs1gp) {
>> +            return true;
>> +        }
>> +
>>           /* large page */
>>           rsvd_mask = vtd_fpte_rsvd_large[level];
>>       } else {
>> @@ -2047,7 +2052,7 @@ static int vtd_iova_to_fspte(IntelIOMMUState *s, VTDContextEntry *ce,
>>           if (is_write && !(fspte & VTD_FS_RW) && iommu_idx != VTD_IDX_ATS) {
>>               return -VTD_FR_SM_WRITE;
>>           }
>> -        if (vtd_fspte_nonzero_rsvd(fspte, *fspte_level)) {
>> +        if (vtd_fspte_nonzero_rsvd(s, fspte, *fspte_level)) {
>>               error_report_once("%s: detected fspte reserved non-zero "
>>                                 "iova=0x%" PRIx64 ", level=0x%" PRIx32
>>                                 "fspte=0x%" PRIx64 ", pasid=0x%" PRIX32 ")",
>> --
>> 2.43.0


