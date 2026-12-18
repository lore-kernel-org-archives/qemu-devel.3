Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC6606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=xpYmWOKK;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=RVKdvWuM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYXm-00014o-GL; Fri, 18 Dec 2026 09:02:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYXc-00013Y-Ik; Fri, 18 Dec 2026 09:02:37 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYXY-0003aK-Ul; Fri, 18 Dec 2026 09:02:35 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfP4X1768084; Fri, 18 Dec 2026 06:02:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=MMW6ab3wuaOa69VH27AwucnCVxA/ckdGLQNiW0nxo
 I0=; b=xpYmWOKKgMj0T+/aIGLIanmXBFsLlKp9PE1QUOW5DiY3JacwDagoUHpNf
 4oWqVMxg/O1tlKELNZ7UmNItPp557vcuOYGpBFReuX5HL1d8Df1qfDrxwqUN6yVW
 veK1eZ3WI5ofhFKE177U51lVBIGwNAcXjrAQaqZlRo6Acl20o/e7mI3/vix3DeoU
 bQnsXlzSy61qF4vK/CRLml2aZcACtfOaNCpBKCs24t9baHUhaQavkXJAWEKIMsjV
 R+yNP2TVL1TJiCVMUVXaF/IMHX3u2b9QB9isyHdFdNtpyWIgy4sNOOYLL+Gn/ASq
 VcMxLuqkndR65wms/pnx2Eq1++fWQ==
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11020139.outbound.protection.outlook.com
 [40.93.198.139])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmj6daq50-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:02:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LTUSXguGKuctdQNugLIYRPHVZ/56cizzOa3Qur8KHzHaI6WgShQ9zdBcnNs3HooFKNMBSIfP93QOB+rgs5M6YjdUDOhp7a2x9hkoi4UcA0G5UWbnaYiKgHyOwzbJC74kF5FwmP+ayVCxdyzLfGQJ7lb8B06SCACkwoE2+RdANNh/DYVmojMQnxquF/+gKjLZbJcXUpkqQVchafHQKKsLYrfAZxGAG+a3otSNieNOOp/9z6i8/VluAnbHWJUWZlyvWo9q9c7xiAD41kC+mh7+7bKCvSFVEnhllnDCZ1JLAC1FtfkH6/O6ikrUZHDsrN2JJiTucEPQijI2yBQY0vIzLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MMW6ab3wuaOa69VH27AwucnCVxA/ckdGLQNiW0nxoI0=;
 b=Du4Lc/kIrZPF26FtWk89UoWh8AYddZVcMsYE3SWoqBbWTp82yM9h2Fjdpjru/ZeULKCiJj9uf2eOKT55vVC28IsAfjaEjGIOp3YpjMgTpaBb4kk7sNRgzF4O9IPwjDisR20bV6kFMLrPbGbL+7PRqutNzBfwv/KatL5VI8Jdqy0tyR+Py3OZBO9fo64WwItlgmfSuMH77R7TdwzqicjZzrkAKGEfZcFY1N4EZXG/XbQp8fp4UckgpJ622ZFpsgNLXfz8Rxt3nBvobQSmApsG4CyTAdVqrFaUPEeGvrO8TxppdnrvA6IxSj/Qj7+kxl6aAF/bobAl+T+zkUt1s6NWYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MMW6ab3wuaOa69VH27AwucnCVxA/ckdGLQNiW0nxoI0=;
 b=RVKdvWuMxf7GO7vsUCF7iCF2clH1cOg00QYUowJd2g0qxOx+L0wZTRUFiy3GZ8oyuAww2rO6ss2L1cwh4hwl4IFtu0F56HgnurjPWWQuw5gTMVpRkOPpFPreE3fjDPe4QH6N2lnZVKtikW8pIjhryGoHNd38HleL1CIfs7mFlvMgBIqcQV9Ulw0Xx6DJdbiYT/VQnOGQg8afalXd8zl2hcc+dAq6i6TSs2FQgCAgNkhii8f4mWduVwHzZIa/t91eCWOJVxlivybYsNsupbz2R43pAyOsZTd6MGSjEhVDqZ0EwtfADLagqDPPJ1GdhjCw6Uyqepr+HNhr5Jw/YswHbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by LY0PR02MB362797.namprd02.prod.outlook.com (2603:10b6:404:210::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 14:02:09 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:02:09 +0000
Message-ID: <a8e31c51-f2ac-4732-a04d-beeca11d6a9e@nutanix.com>
Date: Fri, 18 Dec 2026 14:02:03 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/27] hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO
 devices
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-26-mark.caveayland@nutanix.com>
 <reevu.1796840255.535904000.40792.28@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535904000.40792.28@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3P189CA0051.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:53::26) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|LY0PR02MB362797:EE_
X-MS-Office365-Filtering-Correlation-Id: cfc47acf-8c5a-4311-d90b-08df5d0f81ee
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|261022075727099003|261009223027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 48YI0EAhVqZomDXq991TGwmChf7751jerPpXfDXUXg1PekVNGsTP1CIoplPF5PmTUAW/W0YZ4ABCeuWuibnBr7Iirzm1MQLkIF5RLYO4fCZgJKN4en8Kft7i8P9qWPjcx3D9pNl7TagH/9CPgfxPtTG19rR4fP9zIN/Pju8GhAaoAhBzADTuBnZBQOWYgKjUph/s8eqA8VBAvTth18XgK9lSEFgL6iILbVYdHxQKU0pxi7sHx7MnZ6276B74hTKulTR/Elodl+Q4QbMDb5JAJnn17MBdnJINef7e9kit1+fWZPzoKAAO3HjHxto7MG+rcxmmHdKuRY3BUdWHgzxG5j6LxZYEKIx+DPKDx0XT7u6yZfATZZI8m5Ig1QhqTv+YsARqa9zbU2IAghkwrFekl/XtCzXC02yD++FuV36mRwve3QKXFjX0qhEz964X5lJIt90qxYnGT+WBpHQDEpAH6T+6oTq5JBgoduCBY8x4Kg++8BxONdilOSyZDTJQ2SOwLUy/Vm0/Ub0TyoqC3tWE1ZMt6ihir1W3bH5wuoHaNdipa3jga8YGLzLymZGdW8qeaU8vP32SPH5EEZS8rix0v3COICdfJxo2JV1rNy8xZNBmYByp5qpW8Wh4+MEK8My5lwmDqzHUpvEV1aOKiFKc8Eic8Morfm1rwND4O9pPgNJr1HijqZAgFf7wgxMU4O2rdmJSKTk6krzN5r7WQwDo6ZvXmjqThFEy27xvN64tLWk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mml1alFET1ZrK29ScS9FbDFpU0hNamJ0RlMvWlhHSnN0ZWlkUWpqelV4SU41?=
 =?utf-8?B?RGZDMU1YOFRVM1NMd0R6Wm12VWlRMjdZRWJ4ZDZZbzFUL3E1MlhOOUZXWmc5?=
 =?utf-8?B?amlkR3Erd3hhc2MzbkhlSjlFY2djdkRGZFIxNTlQdHQzZ002RWVEUGVaRHJJ?=
 =?utf-8?B?R2xUMHdibkovaUxUOFNaMTE2Y1kvSTcrd0JDSkViZExwMEVpdDdRVy8rNURm?=
 =?utf-8?B?RHgrdFJ6aGJTdWYyYVNwQmZyT1R4Zzd0K2JMa2NYN21jVEtyZkpGbFc4SS9a?=
 =?utf-8?B?RGp3VjZCOXlIdENiTmdRUnREaGN4bHR5OGx2R3k4K3hPdTc3cTRpc0NpejlS?=
 =?utf-8?B?NmtDWkhzTzJVRU9RcTNETTVSODE0NzVEZjJZRnJxQnhjVS9wK044dnBTdi9O?=
 =?utf-8?B?NjFlSlpvOU5oNk5naUl4S01CclJ1Z2czRGI4RTVJNzFBRHZtUmszNFExcnJs?=
 =?utf-8?B?MDBXSEZ3dUthdmtZUDI5NFdacFRoaWFkN1NYaVQvUk1LcTNQNDdvZWdUNGQr?=
 =?utf-8?B?MHRPV3EvVE9RbFEybnJJamdoY2hEV2JNY1VpL3FtTU1zUUd3dmNGMkh2UGFJ?=
 =?utf-8?B?Y0hrOXoyeHRFcWFBNDIxUEpvV2xKelFDWnlCcW0xOGRrdTZkNVUzNjhkbmtB?=
 =?utf-8?B?RU9jaDR2RGUwTFdFUERWY2ZYSU9sbGo0ZUluaFVwbTIrY0dxUUZhR01sT1Fv?=
 =?utf-8?B?WUZqM2tiVk9LRFMzY0pSTnNPS2N5UHpqdTJBenFCTU95VEFIbVRMaldTaEt6?=
 =?utf-8?B?ek9rZG1VcTdRa1MxaXV6YjVFbEYzdlhtOFIyckJla3JQZjN5d3FMeFo1SklE?=
 =?utf-8?B?WjdVYlVFQ1NYblZ3VnV1RlBBUkYrYUh1aGY5T0h5Nk04S1NVRGhGTGpDNC9M?=
 =?utf-8?B?YjhsL3VVQW1GLzd0ai9FSXdIcTc5ckxMSjVjOWtWeWtzUW94bkNFNUNuTUVS?=
 =?utf-8?B?aHBZSXZNVVgwVzN2clM1Sno3UlpNaU9jcnFBaGRIVTd6MUhDeHZnNnQ0L0xT?=
 =?utf-8?B?R3FaUzlJOVJUeittb1VtUXRRK1hDYTBxelZOYWowMVdGUERYOHQ1eVJ2N2dp?=
 =?utf-8?B?S1U0MFlZRXJGZGxQQTQyR3BmVVBQKzE3dEZNL0dDNDdKYUxad203RkxsK1NC?=
 =?utf-8?B?N0hCcVE0TldUUFFzRkIrNEpSNmhueXhtZzI5YVV6ZzIzSjNoVXB4NVdyMk1q?=
 =?utf-8?B?dzFPMVBIRlJPQXlkNmRYMldoeGlBYmNCWmc4Y2t0clh5Y1dzbFNPZS9rc1JH?=
 =?utf-8?B?cGpucWF4VUFVTGd4MHcweENUbTAzbkZqRlg5b0RxZ25aN0lGUTdwNDBKQmVk?=
 =?utf-8?B?Vks4d3JDUll4QVV2MUl4THIxSEVQT05iL1Z0T2FkS011bmlZbEk4dCs0aFRN?=
 =?utf-8?B?UEdlUmxZWHMxVlErTFY1RnhnQkcwMTEvV1BJdDVid3l6eCtxZDYrOEFma2Mw?=
 =?utf-8?B?Z2RJOE9idTFhcG8xcnBBNzNsd0JrZ2JGY1h6NlFEQzhCRDVUbE8wSnFJWkxO?=
 =?utf-8?B?SHZIVGkvYUNjRnppVzIzVWRlRjliZ2tkNTRzWUdubktyVG1IcmoyV2htMDQw?=
 =?utf-8?B?cStaYk05SEtyakFISFhGYmw0SUNOUFN6NGozY0hndTVVYmR3MDBhNUdoTXhx?=
 =?utf-8?B?NjlBYkhxS0xUaGNlZmM5bXI1NlRXaUdwMUs2YVdlM1FTeE9DRk93N2hGUlVN?=
 =?utf-8?B?T3RBZFdKanZCL01tNjNlM3gyYzNrMktkRXpxVjIzWVcwSEtwL1BWQkVxc2Q2?=
 =?utf-8?B?YXJoUnl4U052cUJabS9pdnFMSUY4NUhsSW1JcCtTWWdmeWJCYUpodmFQZ2lo?=
 =?utf-8?B?dkVlQ3ZOWnlkNEtrN0ttSlR3bGNyRldpWkw0WUxaSUduZ2FWSTBDeFZXS0Rr?=
 =?utf-8?B?VkZ2dEVxRXh4blMrcDErQkRlVXlUcXNmQmw1ZE5RaTdRSVpVM2pnc05QYWY5?=
 =?utf-8?B?eFI5ZHh0d0owNjdBSXl6S0xNaVlBRzc2YVZla29vbUF6TmxacThwSERBM2tM?=
 =?utf-8?B?Y3dvaVdTZnpiY1lkYmRnWlZZdXE1eVQ2a2ZWZEdwY0ZqNlhPb2lEMHJGbTcy?=
 =?utf-8?B?OXhuRTZ1RFAvVzBHelBnRFIyMjU3cVg4aVI2NEd1MTlkVk9EUVNXRnBiWHUy?=
 =?utf-8?B?clAvMml5bHBVS0VRNGNqbjVOTFVXTytzR3BvSHNWaEgvTlB5MmMxZ0hxUmFR?=
 =?utf-8?B?cnZiL2lzR2k5ZFpoVkdyRGJBeXBESTJ5WU8wWHNlRC9HcVlISmJEeFJsZXd0?=
 =?utf-8?B?cjQ4K215MGFTbTFXSzVjeDN4d0xWa29mSXZUaHBQRzljS2N4eE9aZ0tCVHF1?=
 =?utf-8?B?L2MyRWI5THlUS2wxak9RZE5hN3o4UWVma2pRckI4Ym9ua2tHajE0cGMvMjNU?=
 =?utf-8?Q?1dlCIG3tnRJ8CIh0=3D?=
X-Exchange-RoutingPolicyChecked: jCbwpQmsmySPQKz5Cx4mXaWtNBicdxeE6nrkOtGKNJ5MTvxfWsODVPxO0HjCH+LztKmDMN8cLyRePlorRGqiSc5Ws1IkMCr1yYCCedj/qsBbFt5jCG9OF2hK40LfcUXis/KysnRQO5blD/3RVCKf8K2GelGwLSRd1Hkg8s/jQ4sRsLrsNpKqvAfwHZbIisDURiV/y32HB/dRXCREJIoN+S54bcBt6WyvssJ08527RjJFS5NMj1p8VtDiIlNrjC/WGL3h7YJLLnSY8G6lND/Od9gO/22MvKPbd9OnSRdJxRZ4tI9OBXZZ37OUl7mII3p9urcsYVS2NKHY49LDigXU9Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfc47acf-8c5a-4311-d90b-08df5d0f81ee
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:02:09.6849 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ia4oYmWye4rqKAK4EAmVJ91JiVcL186wIsHIHOU8HXfeqAIx9bQ6gVgVOwCoAAp0zDxDejbZoutGD+SNtsVQUgFRGAqPOyIkOc55xh3fVwg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR02MB362797
X-Proofpoint-GUID: VmK0FffsPWwE-rA9GIoG_CbP9LBiv7tZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX2/FFyDns547/
 T+Sif8i5v/nJd9iK3KB7ab6J11IKBAdqtRtrxnZU7RbDBhukVY7K2wnS88sPqYpwDUyrSKtmOQJ
 zV/dNvzHsSdEyiHvx+0TcT8xL6kI4BkcMp072KY2u4d3i9EdCDXGXqmu3wmQboU/IgIcFh5XTUj
 JxiW5ILZ4ZIzT+aWl6oDYLjgZya0Iq6qJvcvutytcZI6FkxvXCMQQTd3sgjGrNCTT0C6NW9rPCC
 9L8bHC+k4ZINPAPX+7kX4nbYEp0jXNuGyBe9sXVeAJmoH/oUFB01UG3XVwSz0hDMmEJY8IEgMTS
 qdai3mhuddla3bs1u5CmRUFj2P3TaW1aMjssd1ERm/0BpVwhKl1VVEA9VVL5zJdk/22QyLJSmYl
 R2kqKDQYtPglXITyvlI3nIiwzlR5+Epk9KTYBAy3/vJApkpDou+zifN+EcKmE7su86bybPL2Lc0
 YyAZmZAM/JycDPlmR+A==
X-Authority-Analysis: v=2.4 cv=Vf1ir1p9 c=1 sm=1 tr=0 ts=6b253ce3 cx=c_pps
 a=dNw5gGrGfw7lLk+3QxxirQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=q9YHJ1ANiYnvQi7j5h0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: VmK0FffsPWwE-rA9GIoG_CbP9LBiv7tZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX68tjxLFHkUDF
 0yzsBYWFX7FySQJmJyUOgHlV4WFKHArjtiohgA2SFlBh+2g5DE/7e7+Xwe5x33Op/N3vjMEpU/r
 JoNPVLaNvqsTFX8lFtlJVVnJmKjnFvo=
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

> On Tue, 8 Dec 2026 17:00:22 +0000, Mark Cave-Ayland wrote:
>> Merge the PCA9554 and PCA9536 devices from pca9554.c into pca9552.c so that
>> there is a single implementation for all of the GPIO/LED devices. Combine the
>> separate Kconfig PCA9552 and PCA9554 definitions into a single PCA955X
> 
> I believe it is PCA95XX, not PCA955X.

Fixed.

>> definition to reflect the updated nomenclature.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
>> index 01636937ab..5cf3c90d2d 100644
>> --- a/include/hw/gpio/pca9552_regs.h
>> +++ b/include/hw/gpio/pca9552_regs.h
>> @@ -46,4 +46,12 @@ typedef enum {
>>   #define PCA9535_CONFIG0     6 /* read/write configuration register 0 */
>>   #define PCA9535_CONFIG1     7 /* read/write configuration register 1 */
>>   
>> +/*
>> + * Bits [0:1] are used to address a specific register.
>> + */
>> +#define PCA9554_INPUT       0 /* read only input register */
>> +#define PCA9554_OUTPUT      1 /* read/write pin output state */
>> +#define PCA9554_POLARITY    2 /* Set polarity of input register */
>> +#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */
> 
> nit: typos

I've updated the spelling of outputs in v2.

>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 67d8a9ea8d..45aea7b87e 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -789,6 +828,24 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
>>       pc->pin_count = 16;
>>   }
>>   
>> +static void pca9554_class_init(ObjectClass *oc, const void *data)
>> +{
>> +    DeviceClass *dc = DEVICE_CLASS(oc);
>> +    ResettableClass *rc = RESETTABLE_CLASS(oc);
>> +    PCA95xxClass *pc = PCA95XX_CLASS(oc);
>> +
>> +    rc->phases.hold = pca9554_reset_hold;
>> +    dc->vmsd = &pca9554_vmstate;
>> +
>> +    pca95xx_gpio_class_init(oc);
>> +    pc->autoinc = NULL; /* PCA9554 has no auto-inc */
>> +    pc->pin_count = PCA9554_PIN_COUNT;
> 
> The old pca9554 model masked the command byte with 0x3, so register
> addresses 4-7 wrapped onto INPUT/OUTPUT/POLARITY/CONFIG.
> 
> This class_init doesn't set max_reg. It seems to default to
> PCA9535_CONFIG1 when a guest access to registers 4-7 hits regs[4..7].
> Those registers don't exist on PCA9554 and are not migrated by
> pca9554_vmstate, instead of wrapping as before.
> 
> Can you confirm the decode for the 8-pin and 4-pin variants still limits
> addresses to 0-3, or set max_reg = PCA9554_CONFIG here?

Yikes. Indeed, I forgot to set max_reg here, nice find!

>> +
>> +    object_class_property_add_bool_ptr(oc, "hw-dir",
> 
> Maybe document why "hw-dir", which used to be a qdev property, is
> replaced with a QOM bool_ptr property with OBJ_PROP_FLAG_READWRITE.

 From what I can see it is only to allow reverting to the previous buggy 
behaviour, so do we really want to keep it long term? Surely any driver 
that runs on real hardware would expect the correct behaviour, or else 
if something relies on QEMU-specific behaviour then it should be fixed. 
Anyhow I've added a comment with an explanation in v2.

> BTW, some *_class_init use a hardcoded 16 pincount, whereas other
> devices use a #define, and PCA9536_PIN_COUNT could be defined closer to
> the other constants.
That was deliberate to try and help restrict its use to the area of the 
file used for the class definitions i.e. to help avoid introducing 
per-device dependencies.


ATB,

Mark.


