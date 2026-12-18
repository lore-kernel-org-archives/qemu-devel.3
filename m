Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7552C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Fk64oSq8;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=AkAT8khD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYku-0002nN-8y; Fri, 18 Dec 2026 09:16:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYks-0002ml-Ab; Fri, 18 Dec 2026 09:16:18 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYkq-0004Nn-MY; Fri, 18 Dec 2026 09:16:18 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg7j71772498; Fri, 18 Dec 2026 06:15:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=NA+WlC8VrXFUEQ/1tsolbfskqHCmiSsV8kZH03tAL
 x4=; b=Fk64oSq86bRfMGGgn4BChtSQEDDaYCPTCUPkyT714l9i+S9yWNecLgKcm
 kZzgejS7ZZJzOh/JGDsurqKh/MFzuJPp07RfX1ZLC8+UtHpyXywvghwAd8Y+SFuy
 4/uLg2ZyAJ27kAlvTBCnbQE1E4K7j2SQdmbsFOdSqGAMoEMMFMYL8YCVXx9RgtDy
 BnJ0unDbUm0L3aNPpLka+36WsZq9wvnVFkaDpZygrvUEvvq+Fdmys5mYdct6cXrt
 3LZW7bV/zqwQiTjoM8G4Ffr3kE/JjnTpXg/MFvZ+qtVxIxJJjEi7UaN6Vwt/C5NU
 8STBfSQP7ZouJ1a8OY4McMCjcTa0A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021113.outbound.protection.outlook.com
 [40.93.194.113])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmj6dar0v-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAfr+H5SCZhxSCwOhjgYFVw/BH2cllHGq4NNqpQNEue52Z8waEpVOrEBtAvrdjVhWwBTR9V0xXkmT8nWWLDQKvMYMuOw44Rfdy/Cj5W0bL2XJUOzOfTT60QXRSs4UM1GYzT+teFP+kxL6Nhqt0AXI0ezPdfoNERXfPGHFKgle7lhczswXbAwRGRGtP5YNQsZ8o8qtyrFXvKqi2hkNKn46C5wWh3KMBtr8VPmINVMuG2Vkt2zNHGIscUSPIVmaLfdgPu8IwAsvVRWNDuWCWpQ0/6xQaaN0DX59JYJwe4lFWFLnYZ5Le4bJXF2wz1zD87kwVrLAX3yyiK8+BDgJSGNlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NA+WlC8VrXFUEQ/1tsolbfskqHCmiSsV8kZH03tALx4=;
 b=rD5chTZa39kAXpQTMJ2KVzbP9BcPbwTTHaulrTr8IPd77vpxyhknx1OxFLf+vt2wmedFg4K1QeuwCDt1R7+Q/JiadF7+HhhEZ65lZurymJRbw1EhWN0UZUAdXYhOBRtrSr/s6mLwhx1C9YxqmyHccPIM4Edui4eqsrLGhLPk9myph9TT+dssbgeHBVsvt4Fpc0SBbbJP2CTb63M4ucntQ0XrTWGy8JzucD1jLI3lWD7+qBF9z1x3nNZySStpMy298NCH7oxRgU0LbE34QLXAlQhdOkoG39rlc9jSDYod4i4FUvS3/kpz4QDdJhEUT8QX4FImkahQsxm4tps9fWq1XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NA+WlC8VrXFUEQ/1tsolbfskqHCmiSsV8kZH03tALx4=;
 b=AkAT8khDGQioCBmMTAxznTuep08845Guhxf3lziIXE2xZlyxozzIggtL9em1a/1OYYJ17erq27xiMPhRqS6j7mVr/KDW49GF4g22/LPMDCdvKCYNDPlo6rrcmh0F2KC1ZjkP2vKXPXZYqeBDPHfPWdp8nNK45rIWdlvEtjX28zBlqFja5PB14MOolBdgDUSfGK/IJY3XGuFKWdxKZNXaM/8WziS8NrVVRajdrzbbamkyiWRP3qj8EQZmoXtG5bv0lTdlPFgtRAOMMQYnYGAWC0yj9Iox/af6gMEr6KfkmNDEGwe4QZb9coiPfuFitlWOZuIsrp2hRvEShFPxAiHMsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:15:57 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:15:56 +0000
Message-ID: <6343410a-671b-413b-a072-c3bd25a5bb7a@nutanix.com>
Date: Fri, 18 Dec 2026 14:15:51 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/27] hw/gpio/pca9552.c: remove dependence of
 pca955x_cmd_reg() on has_led_support
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-11-mark.caveayland@nutanix.com>
 <reevu.1796840255.534516000.40792.20@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.534516000.40792.20@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0033.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34b::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ca9f4b7-17e0-4736-ee23-08df5d116ee6
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|18002099003|22082099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: w9Y6M+yav8maXbHF0+fvOZ20bvTej+16XwLxud/mII6QJdbnRzj0mSjndjRnGRHAcD8sMFDdHFmNdzez/BoHYHpF+Qazx8OfJB0lwZGHOdTXY9NKOSFynM87WxmB4s1z0acu26bvzV51gsSdJcCaMWMW2od/s74JMywA3t14zWrphLXvZUbb9kOJpWmacFHMid6DPcn4dtN6i1uJJGQcfiM80AF4/W7zf7oF7VxuvlPPeqrxE3KnoJJMkRvESuyaFU7wrOQZyHV4oKz7t2C3n65T/pDXpyh5XopvLC7Kxs0ccNm7MTdEfglP0k9KKJo0OJwNNsjGGMYg+vJM2dHzaAv7soh/7nplCAvIrGYjHuewYrCnaujMZLhXicRrQ3f55Ww3GbjCKHKp2s/jz1ZpEcMrj3jdPfO7sm4e6hHhZ8mpJxY0FW+XaO8LdN/59uwySbbzxCgY/w4+CJTohiWzyzFaTlE9XVukogtD1X6Yzl/OQE2yuRkFiZAJGPIXNakQij5q8w7fIhdsmYIHpmgnSOcOO8SxfKrDs9gPsFF5Mz2K6DET7oLbEBCYamrRfuWfYwbPhHgaa08X++S/AJlVbPz3sI2+qP94b+b2Jy197qfy9FZUY5W1DadIz3Z+J8EmsQqDxoHvHSkf4jA1Y5fDVoOSns8960bgCos//qx6K9CpQJu2tO7V0YCgUTgmopESl2x5wvuNlUhjIghd8gCq0Mw7iFDppfksAbx6nLGuXzM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0w5Ni8yWUt1ZmxVMGh2ZzF1cHpQSHcrWGhyVGNLUFlocnFPVi9DbzJOU2Fq?=
 =?utf-8?B?RjlCdFl2RzhmQ1Brdmw2dGQvZXlVd2kxQ3JDREdTbWVlMWxJMS9VaHdUaXR1?=
 =?utf-8?B?aUM3ZGE0UW42bWlJbGNSYzZldGNWcU91V21oZzlpZmNvdWZJL0tGYUtNcXcw?=
 =?utf-8?B?NnZnMVV3T0kvcXhlOWZlNlN0SWlvTzBZQWdrSFZ0VGt6enZnTTRYdC9pOXhQ?=
 =?utf-8?B?U29tOHNzU2kyMXZtbXgwY0ZuNk9iNEdqRXZNcGZnNmxlOHhlVzNLNGIzMWdo?=
 =?utf-8?B?WTlTSE55L3VoOHNYamVtbWFacGhpS2kxUlJRdUU4cFA2S29HTGt2aWFFS1FD?=
 =?utf-8?B?ZUFaL1RyUUZLRFl4ZDlKd0NRWmRZYzdoMUpUdU5teE0xQm55NlBDZTI4QURj?=
 =?utf-8?B?MXRUaXFmbS9yYWkrODFjT2xKZ0hYMndhMndBUnBMcnd2S2cwL293LzJVSExB?=
 =?utf-8?B?OWFXQkpwNER5ZktEbE9TMk5ZWDRMbEIzM3NLMXhHcWZEWldTZjJVeThiMVpu?=
 =?utf-8?B?Y2piOWZwSnc4OHpUam5hWWpxWXI2K0lnSnhuOXdXZGJUa1BkbzJpT2RXcTZh?=
 =?utf-8?B?dnE1RGZvYzYrczBtTmZnRlpMK3BxWEJnSVN5VmNBYkF4ZldOaWNVYnZrUHZL?=
 =?utf-8?B?WG5zWlZ0TFpzK09teHNPSGJSaWprWThja1hQdGQ5SldoODQrYXErZ1dTUjRL?=
 =?utf-8?B?NmMzOVFiTkl0ak15WVBOSU1WTnRmQ255Zk9FTnpZV0dCaHUzNXRnbkJXelJ5?=
 =?utf-8?B?djQrZVVkUVc0UUVMVVMxWDIvOUhCV3FUNlg4TlFMc0FPUkxFanhwZUZuTXpM?=
 =?utf-8?B?c0lTWUFKM04yYmh3cGN4MXd3V3VrTTBTdXZCM2JsZ1N2djRvYkRnbU50VUVl?=
 =?utf-8?B?RGN6VVNrMXJKSVdZQWZsUFozRUdlU2VOaDhCMklzQm1FZWh4TnFsOWdzblNH?=
 =?utf-8?B?R01PRExOV2I0RVJ1TytvdkQ5bFZ6Yi8vSzJmeVphd0lXLzQybHRHYU1odVUy?=
 =?utf-8?B?elJ0a052VFpEWlVPWFlZQ016THowMlZpdVIza0NCUDlqNTZyaG83aFphQ0pv?=
 =?utf-8?B?MG5BLy9MMmQ3dURvQlVNQXpiZkFrZ2Y2U1VDUkxOK2pGUlE4dmFRTWV3WW0w?=
 =?utf-8?B?OUd1TWNRcUdNUFdOQzZ6VlBnQWdJYzdmK3U2aGdFR3hMVkEvNWRqSGFpVTJy?=
 =?utf-8?B?bFBLY05wMzNWU1I3RndLVjJhQnRXSFl3Yk1jdVQwQjR5ak9mWXNETjlVLzZj?=
 =?utf-8?B?KzZuZ09NbWNXTDl0cHZQSWVTRmZjcmtFVGR1R2hzQUpNcUVCbTZnREV4ZzlU?=
 =?utf-8?B?cnpTdlZCUitHTUdUcDhzV0JiZFZWc0krc2ZrQ0NvZTNYWEEyc24vT0FrQ3ls?=
 =?utf-8?B?Z0RDZVFVV29oQWIvUmdpbC9mSmpHRlNJR2M3R01BRzMxWFBLbWNXZlNBYWxJ?=
 =?utf-8?B?VFMrMis3ZmVnaXBXUnFVbnBzWHc1NGtueFpZQTlpK1pEeWh3aTh0YjhVaUVK?=
 =?utf-8?B?ZEZia2MwQW5uQXJLSDA5cHZzakdhRkpnVlg1ZGwvWmtodTFjRFgxcHp6Y2lv?=
 =?utf-8?B?YlZEMU1jNUdsS0NTUVdNU2UvTTB5TUNWWThyTVVCb2FxY3VXUHRPL3k3UUM4?=
 =?utf-8?B?VUhKWlFwUSt2aVA0SDZIRjBUUHp6UGhkdDlHUlJLWE5lTW5iTWFvRURodTN6?=
 =?utf-8?B?Tjd4YXErbkVsN0txNXZpVXdMNFVleE5FQ24wTWZRM2U5V2QwTHF5eVMwYUx3?=
 =?utf-8?B?OFRtdEhjRkdlMnFjQTBKYXVDdEdnYW1UdTJQZ1Vnd1RGekladVI2aGJlc0R5?=
 =?utf-8?B?am5KejRzQk13bERBR0o0SC83aWNCbmpLWmx0bGZIeG1pNG4wMGxjSE1UeDRw?=
 =?utf-8?B?dnZNNFYrV3hyZldId2htN1ZLbGhjQnJOU0VQbS9lRVBWclRZelMvVWNjeC9I?=
 =?utf-8?B?eXN1RWljYzhZWUlVSDMvalpHUzhEd0dQZ2lGcG5xUWowTW94WlFZaW9TcDJL?=
 =?utf-8?B?QmpHdzJIelpZKzRjQ0lWbFN5Z29BZzh1Z2lJVHpkSTc2S0xHdjhld1dDaXBV?=
 =?utf-8?B?NlNXc1k3YjlSLzFNQkxUZ2daeUhHRFliSGUyczhiUkRjQXhTVnVTMGVJSnEv?=
 =?utf-8?B?Nk9WUHdlN2hlZWoyRGpKc1V0dWxOcmd2MUZNTmdCYlpmRTY4eHpyWVpHSUVj?=
 =?utf-8?B?RXdyYm40WDZVOWcxRVZNRFV3T2JKY1lrUmlLUy94R3NhOEVaS2hrTjlubVlX?=
 =?utf-8?B?dlRkSitqendmOGxoWlI2L1JRSVBaZUxxMEF4KzFuNzJLRlRtYlNWdlFXM3dQ?=
 =?utf-8?B?VHpWWFZWcm9nSUt2MzY0emFINmxoK1ErUGJlZDJ6QkRoNFZlWDlsS3liWWVr?=
 =?utf-8?Q?n1hOlpBquv/MspL8=3D?=
X-Exchange-RoutingPolicyChecked: OJP9dci0IYI4xumeTzSOI1Mi9KZWBIEzgc7xohaBp1Qe0axGwnzx9G+Ju2FNNAzYlRDDAnZzyKinpA7hPqiCvSiPhxPdIX8oDgPOkn4/IGG8WlhFtiBGrdM9ntLJTw90Zk2zoiSiTuZMiKX+6baUCY1ASf4IO0Vy6jKEx+T8xCfZrZoDLEdEbpL93DCSsNOgbHbTzCKfvIE2iyjEWPDmdb8S3so+p3zGgCLAi1gk/gjp/8EXppohPw+RJn7FeH9Xat8BrESf/3ZlbPh/e2odA12sBAm1+Gr51xSSKmY1aqeUdMKS9onWn8eEwWTJuSUog0HYbujdXPHATbiFKAb7FQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ca9f4b7-17e0-4736-ee23-08df5d116ee6
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:15:56.9029 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dLwO34gSCCfdEd2AcYlClGnNQj0vGTqNVX/EteNcIx9XnkzZHDEzVaCjwTCpXEWPKztSWtauxZ+U8oChT26Ym2fbBWWF/xyXRFuuHXSgM8I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-GUID: dEqPA213RK9IzyQW1Cd-KYBekU3lw-vs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXzc/oW88Z2tur
 48r74gyihR6vZtYqZqOevJgBhcJfOnSWjVTj8gG8ShMNLuFOKPCa46cCaH5Do/1QSVOGmRrvRvC
 UHVzLngT9JSFyZFIl+PaSAptZoB2lTH/JBYPbgx9hzW0gTtUM9iR+5LEWMLCziNLzPexS22MLly
 feuwNxKa3CS4WlLt6fKPV2pkYbk/mE0XD2NMqF/Sn3zrvJVNli8M2i59wPwCZ8C7j43EuhW/1ra
 jmST21XLq1rKdMdy3DSradweiOoaI7b4BWFzISN5D8snX2a0TFwqKxqnrsfumaSLV1pz4MEaz/5
 sIFh5oizL4sb/ItOido97GtMnZHf7pLH/pq53aJqIOdXjr5TL0X0NQU70M3nZbp0X1rik3P4AaP
 EUE3sffKE4ub1fWuvxych3oTw5fyj4lwQ0PhSp1FODazIyErl5T4fwOj0l69Jl77cWKgTEsL3F6
 Tb4zini5K8ac27jyU6w==
X-Authority-Analysis: v=2.4 cv=Vf1ir1p9 c=1 sm=1 tr=0 ts=6b25401e cx=c_pps
 a=+jjOclGHkOGhuepu6R0Llw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=V0JwXCdvOQvZFgX3WFEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: dEqPA213RK9IzyQW1Cd-KYBekU3lw-vs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX0JwOkYzJ8Pzn
 y/xLpchbZtVKONLrbyc6jYcPXmBAguqZO63qFVzG8qQYLjTB4yXFO8x+QxH7z9TWIveD4X9CrIJ
 b7/FZVqcEq+U0SB9amLmqjD2TaYXXmU=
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:07 +0000, Mark Cave-Ayland wrote:
>> The register mask in pca955x_cmd_reg() can be calculated as the next power-of-2
>> from the maximum register minus one.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 6852cf2826..84a9eeb053 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -296,7 +296,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
>>   {
>>       PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>>   
>> -    return s->pointer & (k->has_led_support ? 0xf : 0x7);
>> +    return s->pointer & (pow2ceil(k->max_reg) - 1);
> 
> This formula would fail if max_reg is already a power-of-two.
> I think it should be 'pow2ceil(k->max_reg + 1) - 1'.
I've checked the behaviour of QEMU's implementation of pow2ceil() and it 
works as expected here for a power-of-two? Even if this behaviour were 
implementation-specific, the QEMU implementation would need to keep this 
behaviour for compatibility reasons.


ATB,

Mark.


