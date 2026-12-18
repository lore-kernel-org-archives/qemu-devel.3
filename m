Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D067A606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Stxok0cw;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=MAB+ZmKt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYaZ-00026o-6A; Fri, 18 Dec 2026 09:05:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYaM-0001xW-By; Fri, 18 Dec 2026 09:05:27 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYaK-00018x-9u; Fri, 18 Dec 2026 09:05:26 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfZj63556011; Fri, 18 Dec 2026 06:05:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=zir0dA1eBpmrOp2+qWWxZzBSFR4iNBpSzaD2GcmeO
 Co=; b=Stxok0cw590NX/bCFUhNZ0Uo6QpbPWeN5nVe9YBAvixlCP7K9GBueiIlc
 Sqt8IyEwxYHEfc1S65yyObZnImO9YPqbJaGsoR3iVgGIlT2/Ey5CT8HEHnLKszdY
 Z130gKsqOZ2CW1RVdsnUobyXAtpRhi1EdUgAyVYFP0S9iUxJ/b1r+6UGQuVXg7fV
 fK522ijG2j2UCApz+yomYVieHhQYC4A8HyzzXOFTvI17mkKKs3u6CT+udRHeWUlq
 MlQBEsxZziVGoHuMH6YqsaaUMqWgPL8GynEo4AGeqMU9DHW6iWW3h7pqt/2NQ7sT
 uMZlmM3NJ9LVtC5NCt8sKqQPNMktw==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020094.outbound.protection.outlook.com [52.101.201.94])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkgjy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:05:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pGqevqlG4Gxkd47WXZ6X+tTh1ZzlI2PHFpnGo04KZ4v//qjxj9TqWUGMThOqmEyukCh5udp6FhRLnIdPBepb1yhjYoAxsI+zRt0sBbjOnKLCHy1RLg81BjsO5MiRcSMgaMW0hvZigt41R4oSB2uVOJppvJsA4wfab8Zn/qhOSCnKIJfjyj+UFcOES54IW55cWc8O2zHceSHfmWWtD2OTn2QSewkTgxlT/rQU34YqbjJWjpne1bVsokMcI1DRLN4vjlrHsZoiihkncKugW/OZnsPjMdCJ1q4cuviP3xu+PzoMfmoSHXP6LHj26+I12D2XKWO6at7RtnF2mzoBLVb6Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zir0dA1eBpmrOp2+qWWxZzBSFR4iNBpSzaD2GcmeOCo=;
 b=RpZ553qhU5kBXCFtJZNw9y9ZSjzLqZnMfQbRQYkX//40ldQXxyoBob/nyddaL46t7xzOemusZtXSWBuCS24jQ27M9j4zuW5wVN6O3HZ8oOanPTPkbA89X6ZEIqhp1TuBHk4VWgR5FuzVYfW4M211t0z0H6L15jlGyOIA2/zUP1zNVixo3fRYefp92VQKt8mfzWDH+uijQl70/k3j3E5OEBx7fKTDHqyfsg73+UqvSi68PZecBs8PMuwoFi1jS1O2Vj+JCKWK9Mn5WUAvrcMTyVRC8Akj7bbGzzfNH7yCd++BtmBFviApoUfelgzT7tvrB+PqLnFVkWE0f9y8AdM1Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zir0dA1eBpmrOp2+qWWxZzBSFR4iNBpSzaD2GcmeOCo=;
 b=MAB+ZmKt1Ts8LoYaaROdRDwD+x0qym1MIueiflIj+REYiATbEG2GWLDq5Hv3i5YkXTISkeFZ99IFYVQbTGWb8daKJGEi/fUEf41AudNLour9RbVelgErYjvyN+LJ7fCuy4O5WogmplybUP8WqzCldcmozEOuTtOt9UuexZYC4mYvX5JdUYd5XEoawA9WJoATM7zSsD/b6ofvFC06mIHW5bkdhmBjSUQwnYt3tlmuJwOi/2nVNn1Ah/OBscuZ9eKARtQr6xzR9drLwk9PCuPwS4z0V1g8b37DaX3J2SJgGZvJ8CNuC73AlVw8n2Jl8uSMxAidH+CgZSKAV6uSj97IZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by LY0PR02MB362797.namprd02.prod.outlook.com (2603:10b6:404:210::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 14:05:03 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:05:03 +0000
Message-ID: <da40980e-480b-4c7c-8f02-c6fedaf63c91@nutanix.com>
Date: Fri, 18 Dec 2026 14:04:58 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 22/27] hw/gpio/pca9552.c: rename PCA9552_LED_ prefix
 constants to PCA95XX_LED_
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-23-mark.caveayland@nutanix.com>
 <reevu.1796840255.535552000.40792.26@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535552000.40792.26@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO6P123CA0047.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::16) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|LY0PR02MB362797:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ccd60b7-5fb6-4f7a-34f3-08df5d0fe98e
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|6133799003|18002099003|22082099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: OpC0xs6ki4uatI0vf6iCMH6RaZunSVuAnPg93jQII4TWEmORd5AoaBMuswIA/mzleqncITIlMZetWKiyEV5ijue9YKvWz1UOwP1AzkSAe1dz4Nhq+602NXPiYiteqV97/NA+yCGhDrXWagy13JXQxpbeyQhi4NR+PLXdbcwyh/HI/RV41/1HBiEM+Qh6pW+sRef9pWLTiALUbgbK7Vzr8IiBa0DW5o1JkTQhzRauc2LKXrQsYxC3Pw1Kll5ZVBmaM19kJ/W3zgyWVIA5PZZGWBNwPFbC980N5Z9xuSYlL6XITrGGDgmp5ldztqU3J1FGVpZbkd8KqCu/HgcdGzaRXwLZjMPz4vBMSZ41DPuntUSmCvTTLo0yKMpxC7VOTunVs4cnT6foXhFM4xcWA4ZpuCQBWeFeowA6Y0A4bHva5+Zdj2ht5W31fUkFG7bII/bVYI3U3tZ6Ejf1Al0e3s/Qy+UW2L7GdAV1YJF/mPE1fm6lpeWXXnXkWv0BE5D39gie40elnvhzurNRMLVQ/NaPZKFmrYLr0aIlEWup47awkh6hqZTkIht52LOli2DV8jHUd8AzustpauUrqva73My1DdAovyZ1qf8E+z7ZVlo7+kMdzjbeckxpHV0suamp4wsDk2HiuYRGVpfAfenWJjIKN64eKpKraVhf6DHPUpKsaRki6A+1sqH8aae+ajcbm2b0D72ROAKZqfCsHVM3VC/1Hi1hU9jJ/AEoerOMp50oi84=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFU1d2xLRjN4U1M5aHJwMm95bStkSGNjcGxaaVB4VlN4cUtUUU9jL3pNZ1Vi?=
 =?utf-8?B?RXBvV3NnK0MrOFBaYTJlcGY1dUZzN1V6VEV5QUFpMEdWSkZodk16MlBQd3Vj?=
 =?utf-8?B?Z2JkS0FlNnB2cGlVOGMyVy9abnF3eElRMFNiZEZ3WXY0VmswZ0ZFNCszWGtC?=
 =?utf-8?B?TjNHVUZ5V3g0RHpWWHhzbzlvOWVhNmNkNWo3TExlY05XUDFEeE9LbzR3TXRH?=
 =?utf-8?B?ekIyVUdxa2U4Rms4elRvK3B2VzBTWUExQ3V0cCtHVUtxeTFOOHNjMFNadzdV?=
 =?utf-8?B?Z1dsU0FpV0E1MG16Y3JaMlVGaWtBWE5vL0U4TWNYeEZuZ1NSd2tIWVR1RjF2?=
 =?utf-8?B?cXNhRjA4MHdQOHlpaHNtWDgyZzdCbE9GWXdSRXc0RDVWdCtkNmU2YVdBTkxy?=
 =?utf-8?B?cW51MGEwNFQ5NU1RaVJKRmZsOFdjTzhtMjdlVEduMGRyZWgvVnJyNkdEeVVH?=
 =?utf-8?B?amZ5NzdGbWEvZ01IWTFIVHJiSG1lOXhIVjMyOUtISE4xMDB1MytIZ2ZVeTRn?=
 =?utf-8?B?bnFVem9IY2xCSjZ2bVRaU3RhU0VuZEFKa2hXc3FQamdMMUV2OG5aVEJGY0hl?=
 =?utf-8?B?M2NDb0xicjlORzVzMHRNUVJjRWlMMFlDSFVDNXRqWGFTcnFSN0poa1hNNS9m?=
 =?utf-8?B?UG5tbU1jN3JzSzhtaTdNYkttbkZoWUtrdkhkY1BHMG5qN05OSWE4SllrWmpy?=
 =?utf-8?B?ejRpMjJ5dURSMmcrQUxSVDg4d013K0ZHbUhEWldUUzduRnkyR0l6TStkdFBl?=
 =?utf-8?B?NUNrWlpjdjlLdWNUU2dLaXA2cmx3c1p1dnJkRmRaTW9GTVUrdCswR2JuODJC?=
 =?utf-8?B?REk1QXJ1Q1E3K2xoQzU1MGR2MUk5R2VLalZBTzFEVldqYTMyenBnd2V5RDQ5?=
 =?utf-8?B?Rm5YM3VIQlAwSXNVaTRvTXROMUJ6T0NRS2V6RXhmUzlIVUU0MEhpbWV3ZHA1?=
 =?utf-8?B?NDFCeVc4RGhxZVhRZG9EQ0FUSmUvbHZIUGdTWWprVWRYMjM5Z3ozeitJRHVy?=
 =?utf-8?B?UDJNMEppak1oVnpTbCt1czJrV2NkVnNqZ0Rvd24xbGU3bFJFenlMV00wL0dF?=
 =?utf-8?B?SmRSWHZCRzI2R2lENWwyVGdXb1B4TWJNZTZ4YnNNR1A3TStSWFo3SHgrRUkx?=
 =?utf-8?B?QzlBdDVHbWJ4Ym9tKzhldDNFU01kQUhhZ3FuWkVRczFlL2s4dlgwcVF3dDNC?=
 =?utf-8?B?WWhNdDNwYXR6aGtITlNBYVA0VmZyL3NwTmhHZjFrbTROekJiMVVTVDFvbjIy?=
 =?utf-8?B?bU1lVjI1K3Z1ZlBlQ2xtVlZnUXVZMGVqZ3JpYlJsTk1TeEl1WHc1ZGlHSjVh?=
 =?utf-8?B?RG9nd2poNk5CTnk1cWZUeDlQVTBCNHUva05WeUcvZkdtRmlmSlFvOEdBbWZa?=
 =?utf-8?B?WldhcFhpRXVUeDE1Y3k5MHIxdHNoVzVKWDFwSi80Uzl1bEx2ekxUTFo5REV1?=
 =?utf-8?B?OGxMNGJvWU00TC9VNjc1dWxxNXhFNXNMOWMxTGVIaElrcld0TjB5VVczcXJ0?=
 =?utf-8?B?VFJqVnhPK2c2QXBVUElhdm55OG9DbzVQRjR1WHRVUE9aektTelIzV1RuVGpS?=
 =?utf-8?B?V205eUJEQzBvTmxSbStDemNna2p4bGZoTFFHallCem1sZm5lOWZXT3BJQWQ5?=
 =?utf-8?B?WGpYSFJXN0t6WEFHSXhBU2RwMjUyaEc2TVM2SDQxYlArRFhrcHhsbEx3V2hY?=
 =?utf-8?B?WG5aYVdkT0ZRNFBDTFRJemJYQmt5OWc4K3dwY2ZiQURVYmlYQi9wMFphRkNk?=
 =?utf-8?B?SDVVc1JqYTdmZUNvcHNxYW1VVk9lbDlVNWZxcnA1U3c3RmxwcmorN1hKbDBi?=
 =?utf-8?B?V0pnWEUwdTkrQjJHTlVxcmdBeFREQWoxSmF6NmV1L2dFQlJkbWtTbG1rS2pC?=
 =?utf-8?B?YXdOY0FSTGxOYkpyN1FJaGU0aG80eHdIa1MxREViSjdpbWxhKzJtUU1RV0dK?=
 =?utf-8?B?aVdGYVlwc1l3QWtMVXNzRUhsVnZlV3pSNmlycm5mTVFLc2xBVWN2U1FMRzRm?=
 =?utf-8?B?bWptODBGZnd3UW5xU2ltWm84RkhndnRCdkJHV3d1OXlXdGk4U05yaHFQeWlp?=
 =?utf-8?B?RWF3RTRQNWdySjZjREZYV3p1SlNoakhCaXNheUVhZVZacmlzNjB6cmg1b3Rz?=
 =?utf-8?B?Z3hraVVKWXFJN0VRNXFhVXRRZjlMU0o2YlN2bFpYdk5yWXV4VkdKMWNvTkd6?=
 =?utf-8?B?RDNSVWVac05pZnNGaUVVbzNnZUFvbzV4emRmcnFFcFErbmgzVU42QStVOENR?=
 =?utf-8?B?dEFCbUdmT29FRUY4bG16cm9UdGtLaktiNUlxZGplTUtkRGlNR2FBaWk4NjE2?=
 =?utf-8?B?TXhJNW00UjFZY3VQNWZCRHJPbW1XM0RrWmo0LzBQQmxkYlZEcG5BSmRieG5Y?=
 =?utf-8?Q?bW82DQVB0/LFrjoE=3D?=
X-Exchange-RoutingPolicyChecked: fvME5HyZ0NgshcY7gywV3BB61XwDd7/qXYOsoaoN4d/cby7OiuSa6MA2suLJSaq97okTS0Ug6STDqsYOo2QJr51uNrTO1k9+PyuxiORoQHg4k74YBms3Wpoy36DCntk6GuroQttbyFcRI5UDGjiXFRONm+xW+HQexhdu/Fxv0Mf+Dh6ASRBZsHhFu+Zvqc4Mi3TsF39cx9iO2m9pEaIMlI2HK6Az2z9xFvfRqxpeHNmRCj5uBcE1WDwd1dFy3ly8Npimq03pB1Iw8eeJirWNfOqMEbgo8rWRsXwf/6LyV5xw0+EgjtWkbk8EF3+2XP1BFMBDs+aoa5pqtLNrYmGtog==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ccd60b7-5fb6-4f7a-34f3-08df5d0fe98e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:05:03.5746 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0G3mBtyWY2GxJQA+Teg4USvn70J0Xrg2ZyMYb3lelGIea8QtzdsrXSBfOYf3Q7/P3poQ1h45XUiD0XBTi6ozWpeVzC5eTlPGPI9Atw7FWP4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR02MB362797
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXxxfh4XOBSFjb
 AolYIBrxEcJT6o+uVKxSYbP/Ot2JQ8rKwF5fW+fDtzi9nw6Tl/Jx/rC5IUDPJrNnqnF2bQoBUj3
 ZVvd3DZjAZiQQFsTC2fVEY7Suzzd0ek=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b253d91 cx=c_pps
 a=kY7+ARxjZaw2emjx7UhNUA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=aIrKe0_MAYkBpLcpefkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 6wBQ_exrVwuT3vefAA5BoC1iTstYELQJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX4kAo7MKK+hZU
 ffxgFFggOGl5raLh4pUtxwFkqUCy3QTsQnz1gR441zIJlT+0qc8MMxlKtCaEwIldVNqjN3XVvhA
 O4K29NnGAF2VRBUxi6cuAMuDGGKqSRk4BRV+l+3i2arjqhpF2yQKdJlpyPRjfMFsTaGUuDBz2fh
 qHc6KBOdZDM96uG6u5JcAWMsCiO6HFc6WjGuWiixlMrf4AMKYVx/GOxfm1VC4dG+EkSFOo6H8QV
 HZ0XxIRslqnXcOBY3fPDjxii3TLiBPvwre+bvGr11Z4+jOHy1xDFUlHwmijxZNanRVSEbBaYoIc
 Yn7G/JG+4GOAlHEsJpatyeLueFQHXExSJvUOhen++ayp/kBg9ytTetA1Mqjo6u9nrgg5d3SdMlK
 FCx1MaehppoLTd2lzQ+0VmqM1iPUPVo7gq6yOoRS77cvW3aeXJkjv1z1CURjCuoByTS3ndPN4L8
 bEse8lXCQSYyzn5rKEg==
X-Proofpoint-GUID: 6wBQ_exrVwuT3vefAA5BoC1iTstYELQJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:19 +0000, Mark Cave-Ayland wrote:
>> This more accurately reflects that they can be used by other members of the
>> PCA95XX family.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 378eff1a72..7a0de62734 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -64,10 +64,10 @@ struct PCA95xxClass {
>>    * Note:  The LED_ON and LED_OFF configuration values for the PCA955X
>>    *        chips are the reverse of the PCA953X family of chips.
>>    */
>> -#define PCA9552_LED_ON   0x0
>> -#define PCA9552_LED_OFF  0x1
>> -#define PCA9552_LED_PWM0 0x2
>> -#define PCA9552_LED_PWM1 0x3
>> +#define PCA95XX_LED_ON   0x0
>> +#define PCA95XX_LED_OFF  0x1
>> +#define PCA95XX_LED_PWM0 0x2
>> +#define PCA95XX_LED_PWM1 0x3
> 
> Aren't LED & PWM support PCA9552-specific features? Do we really want to
> rename them as generic constants?
I was working on the assumption that there are more LED driver devices 
in this family, or is that not the case?


ATB,

Mark.


