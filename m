Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81D1606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=mYL0V4o0;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Rs28zBK/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYrD-000538-66; Fri, 18 Dec 2026 09:22:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYql-0004tj-Sy; Fri, 18 Dec 2026 09:22:36 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYqj-0007jX-Hk; Fri, 18 Dec 2026 09:22:23 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgeKY1042193; Fri, 18 Dec 2026 06:22:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=DCcQx/QGjnsWmsj0BXxa20Qrmr1efQJwdRtGjvrv4
 NE=; b=mYL0V4o0BS9kMD/Nxn5c+9iqi9PeQIGyJGi6w6lzrrUC1OYTc+4UJm4pT
 ZLGfz+gXqiTBYLiQiVCjEZRL8OpQjz/aexlmK36lwcu6ppRmEpr49Ms4YDM5TdMz
 Y3tWX/BlyKwnkLi/irlVjDcxiLyZCMhssdhyOboyFPI9/qEzT88X70alCs7SY1Wh
 4YKH5X5j5/0sp1wlZxBLBczyzp1C0xn4MRqGrKwPm8Bsf7Ob602d1xaiym4Kze/3
 NTPvOGyIRgXxoTb4F6fmK7JgI8mHBlgSDyj5082o05dqpZUzVbF8X85wwCShszEE
 +5zrcz3z1wa3zOGOjBDL4mvF2MiYQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11020109.outbound.protection.outlook.com [52.101.61.109])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn2cf8fn1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YcacPKsMKF1VjV3AcxowMWQ5jS4p+HSJZb3ZMjsn0XBu5O5+32Cm7JUi8gN+Mjbo8cvQYkj0e2AX21poib55I+c/v9XbCCg3nW/lEB+WQMOTDGwN0oZ9ny0A6f0jozbWtjE3rGwYu2UvDs7BccXiX6t9msPrfsDCv8zCurxHCVgrMNhKMXomCcW7YkFI39C6ZCow3INkNcq1QYMK8rpD+WQQOsiVnxzMg9JhnYF3t5+tuyKJU3jrQWU0i+wfnHHOVtmETR3G19t2hZ0D7la2udmDuim8rhHLAqlR/ar9r8Jp/IxUbGYrFp3CrBhds7tc2kADjcn5crZGnxrj+8woxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DCcQx/QGjnsWmsj0BXxa20Qrmr1efQJwdRtGjvrv4NE=;
 b=jERdd17vgb0RxKveu5hZhf+Vg9D9GzxiQXJaBtoSvsUncyGcMER8QJkB49hi2y2S7ZdF0G7sbiumDKB53Rho8CB/foBukyvRJWv1TGnMW2sl8I0Yz5zHznEGAhnt91YheCxMfmI3Hq8TTKQPzStv08D6kivb5Ppx3snc1pN0awGgbHrFY8QM/xnmzVJmDvzhBGFPYXZiRMeHK0Z5aEDVPHJikwCoR3+D/NAIymTltDAZeikIdaAP8GIYFrwqj5qlj/9Jx5G8JvL5qP8/DuyTcW+QAoUazqSBCtbWazAZv3Y2HMgYyedUCWguXVon88sDY8JFyA96MeuFwLLcubsGlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DCcQx/QGjnsWmsj0BXxa20Qrmr1efQJwdRtGjvrv4NE=;
 b=Rs28zBK/p7+0ccw/NFgiujfHNPhxJXAtoqYcJuSD4GipjI8X20ect6XcrJJ6340eIMlGxRyjB//p3Xq3VAJaQdPLP4yRwmE5TkCeAti1GpZFONkcMHASEzjRBN4mQpPzmVE4QeAP6mX2fyNe6aXUwnvQetZieY32ExP1jwRA/bt+HpAu7VU3APFRZHhoyaMTocwjx+cGor6yGtezxcJ/bPYwRh3MYX866EdaGEtKNYgQcnRnyDxln6nKwPXCruz/tWx0waee02fJT8sa/3RWR5FQIetgLfzEJKA8fLCOPvB7IxSfc8HDmRqBDBZYwzgZVdhgJtz2q2NwTft7tzGGfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ2PR02MB10121.namprd02.prod.outlook.com (2603:10b6:a03:558::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 14:21:58 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:21:58 +0000
Message-ID: <fccb599e-db22-4dce-a841-fc1461dfec56@nutanix.com>
Date: Fri, 18 Dec 2026 14:21:53 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/27] hw/gpio/pca9552.c: rename QOM type from PCA955X to
 PCA95XX
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-4-mark.caveayland@nutanix.com>
 <reevu.1796840255.533809000.40792.16@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.533809000.40792.16@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0458.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:398::15) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ2PR02MB10121:EE_
X-MS-Office365-Filtering-Correlation-Id: c4ce1aa5-5ecf-417b-3573-08df5d124694
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|22082099003|18002099003|261009223027099003|10067099003|261102123227099003|261021121427099003|6133799003|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: 7O+aA/BZCI7Fk+OchJ7ckxVWpDJcgqPr3vRyapCF3QD+yKkbe4NpaoLG/dwNjMLDeNl2mRwZIOlvq4Q18+AppNU8evkhPI9Kf1vlGTDWcN4o97NyXQigufaZ98Zo0kPUjhnKi43wudK97cHqswEt8SkShXV3Xnd7L4FqI5bA4KVuJzpHwepAg4FfL5hMYdLuHSEyR42trQk98u1mMlVSGYBQkdkORdQHzJve6ybIIHCWHYkgMVc8cEYmpdUbvEEISzy5EFMO1x6/t1sAElKKIPTNqcIvBRJ7x1iPnWJ/h0QOjfrpUcbI3PmFXHXok9BeY4hfwd3s/3z9Md/BA+hMbU0lIj/OVgniVrzBtqxDF91WXqjO/3dkVvCJYQf2qYUjjLdNRBQOeVlvonP/4mKu1q+RN6vEhlGX9VBREO7homCxgQZVOHnyoK7TFoPu2aQGlzxwUFPUVmMdGNni5pL9cJRV0509ZVMvyl0fyUGGmyR4GsizhCk8JcFFJ5Vy5H+ufiuVDej/h2vowwA32fWBYP44sYKaik7M7XT4GC410N2qDXduwCbAJHD2beBK935CcC0nQJDL46TEWsYWyQgTpv7AlMDRIxh5zCXw2aiR0ea+wQka14SWy5i1cPQPZ2DSoOsExTibNNh7bS0IyrdNNifQrQd1jdP4ikOi7sooCezhYyP+xqeLBJlGauVr917y1yeealP1ce3x9/EHYrtF2A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261009223027099003)(10067099003)(261102123227099003)(261021121427099003)(6133799003)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDdGTnNnN0JhSjY2NXVsUUZPSEZyVHc1eW9OT2ZSVVNBZExRR2laNW8relNB?=
 =?utf-8?B?aUs4V25LbkZqcWJSYzRkUE5ya09tRDlnQzRMZjl5bUkvaHNpdmpmMHA1MkZ1?=
 =?utf-8?B?VjF3dVg2cmRzSW5Sd3YzSVJTNFpMWmxrOG5jNURCbXp2Y1l1WXRPMEtQSFVT?=
 =?utf-8?B?Q3dIUHJsZkc1aVlVdGVFVnFaU3IwZW9ORkJFSzRlOXpHQ0NyTmowSFFuUjR5?=
 =?utf-8?B?bTgwY3lkUmdhTjVUZEMzSGlQT3c0eUFCUjRkQ0JLTGlqUkY0MDMrQlUzQnBj?=
 =?utf-8?B?SVRibm5RSDI3djhJbUdBa3k1TVA3NVREazFjSEs4czFTM1RaUzZzc3RNMkNZ?=
 =?utf-8?B?MVhqSExrUlhRbEt2OVZtQ1VyQ1kwNG1sa21sNDlJYzFHcjFHOWg3Z3BwUmRV?=
 =?utf-8?B?U2RaZFRBa3pRbE1oZGVKdHRUNzhZRHVtaVp6aDNkdGx2ZjZmQWExOUdxblVo?=
 =?utf-8?B?MGxIOS93azBDUDVLWG1IYzE0dy83aGIyS28wK0hlcWZGUm01NmVZMlZjd3hs?=
 =?utf-8?B?WlNaZHlBNWVyeFY0RUJ5TEVNQnRORVBHdG0wME4rVmhQVjJLbDdtRlhlRnV5?=
 =?utf-8?B?cnExY1BrOGY4L0pEZFhHV1VKMXdVRmN1K3VTczludHFNR3ZyVDRIanlaWThL?=
 =?utf-8?B?Wit5bC9CUTFQZTBKM1hLT0l6czN6R3lIN0dRbklDMUZiblVxUWo5cTd1TEQ1?=
 =?utf-8?B?WFpDQzhkaXFjTFJDK09pT1BBNVpKa0FZRTJ1ZU1OQXlSVTBLMHpNdS9vNWI3?=
 =?utf-8?B?V2dKeUo3c0dRYWI3NTIyM3YveU1ycjg4Ui9WeW45ekxwd2FyZXQ2TUJLUU1H?=
 =?utf-8?B?WVMzdTRVN2h5WjBJcWx6OGZ4Y3NQZmFSMGkrbDJRRU1FU3JvYWtHZlU3NlNq?=
 =?utf-8?B?Zm9FZXdrZ283N090Zi9NR3lxMHhMOWZRUEV2RXNuS3V6eXRJNlZCQ0pEOXJV?=
 =?utf-8?B?aXRGVlV2V05VakhoVjVOck1WMHZleldaYnRTcTU2cVh5OEFISUJ5N29aMlVs?=
 =?utf-8?B?aVNJc0ZPSVpHM2FVRVBuQmNZdHI1dnZIa0NMMHZZalN0bERKakVnSWxXdjNY?=
 =?utf-8?B?OWI5VWg2TTQxK3I5RTYreDIrbVVFd251YUZqQ0liSFl5dTB0dGlOVUhPRWtM?=
 =?utf-8?B?N0kxR1MyVGlRNGJCK1h1UWlhMkdWcEttbEN3K21vQzY4dHBWVVlQQk5ybkdx?=
 =?utf-8?B?SWQ0cHNWYnA2QUExRW4rbjhlR3prT1pYOExEOGkwRDdGNDZkZEdGR2lCY25p?=
 =?utf-8?B?RGJqZ1JJdXBSV21Hb3k1dmkvNDB1SHJsbEtTVlVMdkZKZUgzd1dZZEVwaFFI?=
 =?utf-8?B?KzBFa0h4bzRvclJyZUJ5SkdTZlU5bkptckROWHFqMFhwSUZlaURsdjJCOWNt?=
 =?utf-8?B?cVFHMG5FRHpxL29nVW5IMmZicW9YbkYrVkxYWjBQdENmcmxMeThkSWk3cDFt?=
 =?utf-8?B?eDlpazRkcmpONkhWVW15OXJyUm5PYlJTRkJqVGVmQ25sbG56S2ZqVStYZUxr?=
 =?utf-8?B?NEZBMldvOFlsUXp1RVVoZGRkSkJkdUtiZjhZZk5GWUNjeFVUUy9zVzVJTlI4?=
 =?utf-8?B?M0NuRTRYbW52alQva0IzVEMrS2d5Q2tUOExSM0VFZy9SelRtTENOSXAyR0dp?=
 =?utf-8?B?N3B3YWw0anEwcXdtd2hiOXJ3VVgzd1U2eTExS0wvcUFLVWYwRGNqNW90eDl2?=
 =?utf-8?B?L3dqMUpSL0hZWENjTG1Zam1zMlpLeXV6MVg1M2ZwTmJtRHdkU1E4RE54cXkz?=
 =?utf-8?B?dUtTUmlSQUxITm5nRlpUcThNMGt1My8zYlBENjRPSnBoM045MmVIRTFuYW4z?=
 =?utf-8?B?TDlLQ0JZRXZEcmRJZjRYUFpCNXJ1aDVpbjRjZGI3Q1hFY1NNcGFueXVUOSs5?=
 =?utf-8?B?VUNONldwTXBNUENvcWtvSnVpdndObUJNQVFyUVpKUkpIZVdMWVhhbVBXYXB1?=
 =?utf-8?B?dmtjWXJWRHQwQlBIcE0vSDlIQ0hlNkhLZk9zTit3TURsZExGaTJTL3pTeERO?=
 =?utf-8?B?aGwvVUhwQWFwd3dBVklVY25mSmpxUTZ4VU55bjVFZVpZaEJ4WVRQSTdNNHNh?=
 =?utf-8?B?dVVxSnd4aXMzZFpzR3hNOXo5bUhSRk0xUFJveXFLS2FaMFJwNUNLU0pBVERI?=
 =?utf-8?B?V0VPY25hZTB6bTkySWxwc2tybjhoL05tSEdERFJZTU40aGpJbWxXekR1UzBs?=
 =?utf-8?B?d3VCQW5XV1BYVHVBOE50OGdXekh1d0NlOHhCR1hpTTlLb3hVZThiSWRkZHlw?=
 =?utf-8?B?R2U2MGNNTVI0RkdFcG9jVkQ4VjFYTWE1N0xzME1ubWxscUZQcHhWNElaUlZO?=
 =?utf-8?B?Lyt1K0VOR1RwRVFDNzlOanBFdnpSbStLc2tYdHY3V3k1bE5PNm4wU21NV1M3?=
 =?utf-8?Q?qyYvAvreNB4yaZXo=3D?=
X-Exchange-RoutingPolicyChecked: Ww8BE5PX7uK1xsshE5lsLz+Bz0Wi2FxR/DYZvumA6MFoCShYZApLWPu5l8Jy/6JVsNx3YqRskI+R/7NuVkXERV3NYth7ozP2AC5xOmUo1OUl4gg2MqKme700xgjSFFxj/ZOqdxjHVlfHnk0s9g+eooMHtutafuTsqSSiBncnk1sNol5rxsBG5EMTzvLiCjMxNdkEzoWChXXjMRHGAZOJcvjprjAyDn3fuTHce+V8bfLIMBsSPLVGFbNuEhvG8iuPBy4Z6j6xcycZ0VKC2SWbfkxm0ykLMaXQN/Orw/MFDNBs6mWdoB48GEqifoN01ynBPHcWSJIfOSMoVKEViPuXeQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4ce1aa5-5ecf-417b-3573-08df5d124694
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:21:58.5529 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kyI8nJQDMBXDUliEz9nh7jljT0KmVrJ0mQ3UwBf3E/I/UzWkLIdSnTe2PP25Q8j9PQOYTzy4/Of5tx/D6O/IOFCe2wZioaazJbHvG1j2I1Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR02MB10121
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX1vfc0nrbPWuU
 FTdnVOkC34kALzudyJV5yWbEzLBWXSIE6Z6V5aTi2cAqSApcyeF/l27HlL1Z8DB3JrtgxE1EbTl
 wqfl0+XIMBCUbKV4qKPEXth5Sfvyy9c6JjJ4FlNGPR8Dv39as7iLk9jxSnDcAxV/nPpPjA1eSVl
 yTuVguBg32h3K0GgUIhZtEz6L+nOOZD+JMwTGEyRTI4gqpD6tSF/pl2EvfvaZ2OX+p/Fs+LsfGD
 Y8FPbEchEQykwJ/jfUyGcAZpXkQARaZg17KojlcatQohEy8qjhVi86o3r/8CPY1YTZTS2BCOfsG
 eO5ZDqV1GpoUGb/MxdZXUpL8uTaCBpg2fVFxMwGIf9rqkRCpuwXFJfMlloUyfhmxqyn+ihB3Sqp
 YKBMOc6oFaSayf25MvY/XEnkrE0VR8G94pFgiq66xtrbnkmGz7oGvtZU5umKukPt3flEwTp/8AL
 8gbPM1TX9dIS1FAmXQA==
X-Authority-Analysis: v=2.4 cv=SInXx+vH c=1 sm=1 tr=0 ts=6b25418a cx=c_pps
 a=qWtZlk1y+0YHnbN0PxcX1g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=_b1wzaXRYXqf86U9C58A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: RHByVqxddKXwkX06dWZqQumWQyjgC7Ad
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX6GWqYfLRwJF9
 naAHgQwODxbmBuhfPLVdjnqhci2p0HKFqgUQYTSeynMpHpJIkbWKOtt/4LikmNTVGvpkHOKf/TO
 Ep+YI0IRWfpUdZwiWcyDABMF8hslvnI=
X-Proofpoint-GUID: RHByVqxddKXwkX06dWZqQumWQyjgC7Ad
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:00 +0000, Mark Cave-Ayland wrote:
>> At the same time rename the register constants PCA955X_NR_REGS and
>> PCA955X_PIN_COUNT_MAX to match.
> 
> There are other changes, such as the property array. Maybe the "change
> pca955x_ prefix functions to use pca95xx_ prefix" commit might be a
> better fit for this.
> 
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
>> index 5299c13829..618b79b367 100644
>> --- a/include/hw/gpio/pca9552.h
>> +++ b/include/hw/gpio/pca9552.h
>> @@ -10,7 +10,7 @@
>>   #ifndef HW_GPIO_PCA9552_H
>>   #define HW_GPIO_PCA9552_H
>>   
>> -#define TYPE_PCA955X "pca955x"
>> +#define TYPE_PCA95XX "pca955x"
> 
> The macro changes, but the type name string is still "pca955x". Is it on
> purpose?
Fixed in v2.


ATB,

Mark.


