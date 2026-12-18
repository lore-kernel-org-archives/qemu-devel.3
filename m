Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6037460A2616
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=tIUlOvy1;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=DxMQD4s8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYm1-0003fQ-L4; Fri, 18 Dec 2026 09:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYlz-0003dd-L3; Fri, 18 Dec 2026 09:17:27 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYlx-0001FN-TT; Fri, 18 Dec 2026 09:17:27 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgAmK1041601; Fri, 18 Dec 2026 06:17:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=O4xkgJpj/H2qjzL1yItRRsVoag776RxhE9U1NV/LD
 x4=; b=tIUlOvy1YlJQ3w/4ssosqYqOoUNRXqQb1DiI7BORJgr8itAWNfqUIPc9h
 Q0xNe5UD8BvA4Tmdpe+ZN8beeCNyT6hmjJWZvPSJPgIfXMPIKZnU2N7MDazSIT5i
 db8SEF989VZZM783cJePd6SVovkXSglFzyUJonkIOD5TYD/gmx0CqNeQfGNWBKty
 +Ylh7dzHSexfbzWUiOese7iiEV0r01e4QJEculO4znVNg4uNXtA4BgDnjwkUv6M1
 bLigPwJ80MkYgdCQHliEQxN2KPhDdy7tKFk665CxkKdnZoicuynJ/di8LybegvQe
 iADiWrY6FpfWmwnj4VQslXkkq5SVw==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020091.outbound.protection.outlook.com [52.101.46.91])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn2cf8fbr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P4Ro08kMd8l7nIyrUD22od1nT45JypDTs/2Dst/nBveGzNNmWdApCNiV/eILu+zINTTZNOY5JQsmV0hiFQgsaUsDxEtdTACvY55afGgeke9Mya5xRkS0OFgz1nIoE+lLZUxX70wnOj302saXc4da32BT1uaPjh+/jLgceLzSSjIpkkSSr6FPUbw1ERblfZQrQncxQw4V+s1vqlffjeDMcqZEB/IxiZx/nk69HiA/dp6iRZFMG+ipNJJbY/YKQoT8p7Ej3YbULLOI8LVfbYMaFDgxA1wqaWW0M6Rmzkyh8j4z9eEHDXi9r1NSEW0gE/bYflDyS59lTFU+gRy0H+u+kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4xkgJpj/H2qjzL1yItRRsVoag776RxhE9U1NV/LDx4=;
 b=zPdKqvlPACE8or+a2OuGklYKMmrfvScsqjGfW9njcO29CgmW0rH93M9CwNgGkxDV2zP1oiaUSLHS7bWR413vJ1yITIMda+c7NHihKWoMXlTCalRJy2uD8c9RHGhu7Usbb3JgP9jeK9r3HKCO+tEO6p+DE2m/6iVCeThRy7wR32sivii5dRDC65YTRQR9YSahKMhpttbZcsZHz+ebYyiSAKwjTdXPNQYkTZ1utMchqOs5aTFxcYWNymecYsXh7gBz2S/qgaMg3SCoSkGBAe+1+FOZ61zQtPxlHt4oqZIPOU3rQTI6uve7yTN0EoX8FCbMsKEwVc6YEanC98n42seJMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4xkgJpj/H2qjzL1yItRRsVoag776RxhE9U1NV/LDx4=;
 b=DxMQD4s8/BItpXpPdgUb9cbgYdxc1bcQmIjThs56QRGW72en9tkuebkijHtJ4VzZNsrw0Djco58k0aWJSufpuLyQ3FWqq+ZCXzz2IPGngaHNY8KWOzEcS+eIgRqgoa3mnMPw76uc07tNFLvx3IywUT5WzWq/q1w3dTvn2zTBY9BV9p2cq4oKERIie2BgKeKgE6/WAvF8dEer12i/6UOILXCoVpbY2lN3ypndG7xDSd+IDO9SqBfUP0nJNQTMdXlPxZnWXVpdXyRGL60thxZYMFeic6xGkgaTnoIV1+8d4KPoqbDdeaUw66G3g6wAhm9aQBM9WxnAjzWQnAMnGI4imQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ2PR02MB10121.namprd02.prod.outlook.com (2603:10b6:a03:558::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 14:17:01 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:17:00 +0000
Message-ID: <39cd22a5-e02a-4170-9464-a53a3abae8e2@nutanix.com>
Date: Fri, 18 Dec 2026 14:16:55 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/27] hw/gpio/pca9552.c: add read_reg function pointer to
 PCA95xxClass
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-8-mark.caveayland@nutanix.com>
 <reevu.1796840255.534165000.40792.18@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.534165000.40792.18@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR1P264CA0159.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:347::9) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ2PR02MB10121:EE_
X-MS-Office365-Filtering-Correlation-Id: 741df11d-909f-44b0-2216-08df5d119511
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|22082099003|18002099003|261009223027099003|10067099003|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: Y/vIFl8QiGTTjQm7WSs8ZKxXd+Xay3S7j2nKF6d6d7gst4E0iMZGDqR9OrT50mvzqeokhxr2H99lYm1zURpUYxIzypaPhfkUc/4CKumMKwMGmgS9MnHcQsvx5Z78HSgScXxvRfcT50vxfKeN4DZ8sVuqDtIUvU2LJn9kdQhuVlckHnyLLZrePFs6YmzSNQtDPHKFuMbKq3oUBFT3cIgbVphEB9xwIwvLaRmFTE3V8IwAMqUhQuZHCN0GjK6n1wZ6AUjzi6JkLTwMN4CDVDdHbJtXL5JvS5K/aHtsQvY2YEGw6QhIdYiSeG2NWX+8fDfJmET6K6Jl2DY0lI1Ql9Ipc/s4LuWxMgCfh7XYkDUayClWKtMn81vlrJIpg/KNpINBP9fTnwMY2eLK5VszjNFqWubqAb/vj9aDDW5ZTqCztSGoTLzZpttKOFtXFNnkaQVmu0N5NR8KlQh50DB73xix0B3lT3dGAszU/C592OGq8Ih+i7oVSBK6UZRc/ZYjZM6O+03mDS3dxxouAMeKgg+0yMN0k06GSoZ9DqIL6Qs4GlYmE97jKwjgsnWL3NqJfhEPMsMcUYwdC+GHOfX5uLaoqnNqBNVi7CL+Vv2Jv94/TexV0oCF/qu3xgmNOiTbXsozd0Nlcngovxl1XNIlVxb78TGaPCCrrOIDBH2FpOX0vIYL9WSW8NEm/a3/hQN4YQ/fEihboR+YDmzJB5MgIH0asiQte5vHXOYSQcFyeSY1yz8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261009223027099003)(10067099003)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEE1c2MyUkxMbUc2MStrOStLOFZKdnFKdzloeG9hbFVHcWFVcUs1S3I3eW1D?=
 =?utf-8?B?dEZ1ZUdBcHFWSk1rRnRGa2ZQR1FnRE4zTkpYR3dmQ3lvWEdmdmR3RWN1V0Q5?=
 =?utf-8?B?c2pBYXZTQmlzR1Vwd0pwWUxackRvZ0lPZUZFaUQyUDlSNzBqRHpCZk5HSDZr?=
 =?utf-8?B?SXU1ZkZjbXpSY0NZV0I0MWxGZGVCYnhqZUVFTXZ2YVZJV1B3MklRYlIwWXVK?=
 =?utf-8?B?YVhLWlVtajhBRkZabEN3UnJ4WlNJQ2VmeENUTHpaa0tIZG1zTjdweFRkbkxC?=
 =?utf-8?B?aUNWRDlhWnBQQUFLUGZGNnZNQjVvTWQxbnljTzVPYkxSMkQzRVlQRWg4U2pu?=
 =?utf-8?B?dmFLWm1tVExBU0pyc3lrWExQYXRja0dpWmRGUVNXZUNpVllvRkp2aGNVQ1A2?=
 =?utf-8?B?b3FLd0VsZGNDdThTNXBGSU5DZ3JyMFZ0VU5nMXdYR0hSbzByQnBONHA5VHhU?=
 =?utf-8?B?cVg2K0pWYlJMV0dXNHpTR3Rid0dXZ3pBRFpwWWpXeGpjT0pQbDkxeVhGQ3pK?=
 =?utf-8?B?blVPYkJsQS92aituRmt6bUxSTFY1MDFLd0JHODhYdWp6U0pMRnRBbkFKOHd6?=
 =?utf-8?B?QTFRVHZoeVk0ampoeDRvV0ozTmxRb054M1FNaVVnekZqNFVhdElwM0VPOGVa?=
 =?utf-8?B?NVVSYWVkMXNrRmM5NkZ3Sy9kZU9ueThvbG51WklndzQ1aVZ2ZHY2OTYxSHlz?=
 =?utf-8?B?Tmc2L0tYd0krQ2lNNFA5djhJeUZpWkJldERiTFBYOEFlU2YzTThHbE9BVmNC?=
 =?utf-8?B?R0dHVW9JVjVOamJkcVN4T1lRckR3dVdhelFkT1hYNDRZQnFDTFlhSG1RQkox?=
 =?utf-8?B?b3Jhc1huY085eEZTeWcrMC9OZHF6Zzg5K2k2a2s3eGd6U1J6OVo0a1dRWlBt?=
 =?utf-8?B?RjBYVVBiMjRWTm5ZWjlLUlpGRzRCWlRYMDFJdUxGbkxoblBBZ09vTHd6eFRO?=
 =?utf-8?B?M21yZFFPbWlBcTF5STVQOW03VXJiV2dTZnpEOFd6dzExTHlCR1N4VE1pN0N5?=
 =?utf-8?B?ZjVxUXQ4ODZmTVdLdkN4VnRwSlpoVjBKQkw4cjY4WmVQZkE0NElwMW5lMjJ4?=
 =?utf-8?B?OGpRSFEwY2JkS3lNU0x6Ny9YVitjRmlXaTZrd3FDRmJLNkZKL2ZmZSs1UEFz?=
 =?utf-8?B?dXRsRDZ4Yytrc2RzejAwWkFQay9KbVJta2V0b29mY1AvanpqY3pPM3dzQ2dh?=
 =?utf-8?B?Q2NGdnFwOTZJckNmcWpqbXhsRlFJNzVNS3pHamNpaTdOM05xWi8zR2pscEdy?=
 =?utf-8?B?Z2ViZVFaQ2lPVm8xRjBxMVNvU2wvajNIbXVsUXBJVVNlLzZObDlaLzQ2UW9t?=
 =?utf-8?B?bkZYSW50Q3VZK3R4d01Kb3UrdU9jVDRNWXFhLzFxTXBFN0hSelZHS3QxVlZL?=
 =?utf-8?B?UDBGNllHZFdONEgxKzR3SVg4cUVxdmxqYS84WWRwRDlVTzVhVHd0N2ZiSmdz?=
 =?utf-8?B?VlB1dkovNTdxZlBRbHRnR3o5K2Fxcm5CVldWWWlIQkxaZFV4by9ISHpnSkdW?=
 =?utf-8?B?MG1ENU55QUZhQnNmbTBrcGdLcXpJSENFYzFXelpwY29oK2FIZXR2ZlorNzlw?=
 =?utf-8?B?NHM3b1kvajR4bnZqdktSQzR2dlhQQXdVWkFiak95ejF4cHZUZ0xSVGw3YWtn?=
 =?utf-8?B?bUJDSWlwb0x5QkNSOEsvRkpRbU9NT2RaaEpGZ0IwL01SMUxsSnJHV001NXFJ?=
 =?utf-8?B?VmlHelM4N3FrN3A4WncrU3hJcVp6NFd2RTR1OXJUdjh3bG9UR29IYTdKWU9u?=
 =?utf-8?B?MS9jOUV5L1A5YVVWL3E0UFR3U2YzdkJudG5DaTVIeWR5ZVZyYS9aRHNmOFZj?=
 =?utf-8?B?VUJFOFQvRVc2ejA5di91STVWOW9IUVRvSmZKNEhlSHVnTWhkWkR1bldNMklS?=
 =?utf-8?B?ZDVzVHQ1U0lyVzE0VWNXTTU5VFdxQ09QS0xORTRFby9wY1pQZzUzNXhMVWN2?=
 =?utf-8?B?ckJiR2FqbXVCekFEUnBMSy9rdTFjSW9mcUxTWlZieHI1bW9wUUZ2VWhQK0dx?=
 =?utf-8?B?WWVQdy91dDZpNGhyT2JDS2tYeitOZGg0NmV6SE9kY0ZDWW0vSVo5Vk1YSDhq?=
 =?utf-8?B?MHEyYVprYTRhd1IyVml5QlVLTXMxaExSTDM0LytTUldyR1c0MXltY3p6d093?=
 =?utf-8?B?SWI5ZU1FbElFTk5CMWxxOFNRSm1VUlJEL1dua01Nd1gxbmJFUmlueW5sRWNx?=
 =?utf-8?B?b1hGNmhHU1dFd3ZNS3cvSlBkeEVMbm5hOHNHdGovN004VSsvZ0Y2T2RiR0sw?=
 =?utf-8?B?MTlKZDNicDV1RjlDVldmREthZk56U1FNY0pMMG9oMDk0OG9mZStMdTRRRWlq?=
 =?utf-8?B?OXUzZnUvbWFLc2w2VjBmZTFoMWJmVnJOY3Y4bkNPWnRaclFLcnJLY1hXMzMz?=
 =?utf-8?Q?WUwkttx1bILPpChA=3D?=
X-Exchange-RoutingPolicyChecked: beUb3jREgJaWHKtD9k+dBFoBcot2tMIl1Qu72gRx5dp0aBIror4kQiFGrNbPthzEqPNGBJr6W5pPNA0qUskeULQDPg1pHbsldjtUXLgezxQ/dI3VmBhKf+Jgu9R79EOFvzGYn2JQLdKCj+ZOdvgtNfo0ldX6ubyBsAla0x2gp2BmIkGN9RdwRWhJZ3sG8xEbOMvS6/GZr21eakdfb6voRkLEdcNObXDjS4yEKapf123nKbW1hJIlRD3q7lU/0jY8Cj3Hzox+oNpdviXWx7paNDjYuiHC28yHVa4Pynd7SmKmwP5j8yTJNYD3J1z1gzMLjk1jrEyzSfcuh07ASt2k4Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 741df11d-909f-44b0-2216-08df5d119511
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:17:00.8131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TrmIgs5WTCca0153E8PuRxW0XowaO4MQgyPPsKgBFM7xoQx8r0m0W7oxe2Y0ZoUNT6bCTcfPNlKo3Lw4WqPVyaggOedZ8/IeuWmp8EEzvZw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR02MB10121
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX3Ia8ZLumKaP2
 Alc0e5twtEBdcefuQ4V8U99bM9NBtnrLgXjRQhUk6V+9EaC4AtQt/bkX/yhAUeBk99q5HO21+2K
 sMWioL7WJFGn+Ada4e05h61l6hdGEXLlolcb3OJ8XQOjQHwGmHUAyfWjX9G7vQIvEnGZf+qwwY1
 c9+u/PUTQvVJ+214tSD/zlgiAuZwnMr7k21G2gjnim1pS+x84Hx7dPAaOgIxz4NnB9AdSX0fPZd
 abTou0RE/PQUTUh7oyeLQOhhjII3/1VKcDBHyZ9i2feP6Q2dve+0VNKftSWCO91bEGKtcwI0s1w
 0+uWFRxBtndQkv5sVd6wwfQGPEiHgqFm3mTTY92Y7jTuNwoFyMRyxEyIypQqdyCrVB69qbZsuor
 IO2sPizgtHGw6d1pjb4il7aCtRLDmvXXBLqypA/k6UTzifQVHPQtmyOguRgz6FlvW51RTx/tfaW
 HlTrLyaw7BPkKt5KNsg==
X-Authority-Analysis: v=2.4 cv=SInXx+vH c=1 sm=1 tr=0 ts=6b254060 cx=c_pps
 a=5g1Slaqcz6OQozqf5DRlqw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=hdGyPkUpw-908oMH0YsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: cilxO473dIBIv2Um77AAeOVbPIvmvMgU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX/yXTz4U72WFX
 RceIOyfkbCGqrSWsUFJU0TO43tIR4Sr8eOBsKXEmPmRLBL9an2635AvEW0Muq/Na99HdbblyCPl
 1MwZF6n5ozBIhlGaBhaXOTDiAhuFKsY=
X-Proofpoint-GUID: cilxO473dIBIv2Um77AAeOVbPIvmvMgU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:04 +0000, Mark Cave-Ayland wrote:
>> Split the existing register read logic into a gpio variant pca95xx_gpio_read_reg()
>> and a led variant pca95xx_led_read_reg() and use it from pca95xx_read() which
>> has been renamed from pca955x_read().
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 12a2ca3248..b138627796 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -174,7 +175,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
>>               /*
>>                * The input register holds the raw pin logic level; the
>>                * polarity inversion register is only applied when the input
>> -             * port is read (see pca955x_read()).
>> +             * port is read (see pca95xx_read()).
> 
> nit: the polarity inversion is no longer applied in
> pca95xx_read(); it is applied in pca95xx_gpio_read_reg().
Fixed in v2.


ATB,

Mark.


