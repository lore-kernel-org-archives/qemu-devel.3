Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921CF606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=dpnaudgg;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=V1iemg1h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd99Q-0005dJ-Nl; Mon, 14 Dec 2026 11:43:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd99J-0005bY-6e
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:43:41 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd99H-0000um-FO
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:43:40 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBCLW4070217; Mon, 14 Dec 2026 08:43:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=lKJp82T5LP7/NUm9QHjHx7R1X9G39ssVfVD2mxlUL
 Ms=; b=dpnaudgg9hXridL4uHfROBGg/zVjc9iQYHZc2qR7qRgAxseLcWnWo+6ob
 pOYUfVBMEnExPZ95ZXzAbn7UU7yO7jOMg2hjWQaH4h4lTIf1goI62por/pGuLx7M
 XBT3qdV++degeEAa38ARLrk2xgUPsRrlCISYTywiX5nhrJaLM+wZXAMZqGOKlHP+
 pB7THnWEjkZ95gXOqm32V02XKKELNxchZ54grcEBUUNvoYTk/BRuiX/13+5F8eQu
 juUgkxbLqv8DFGGhVEycPCMmqfuSDKg4YfuEmyGfU4Y9RCsdf8lKpwc6bY1q7CoQ
 Ukpb6EThi8n73GF0lmnFpOVK1qD+w==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020141.outbound.protection.outlook.com [52.101.201.141])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6ffkucn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:43:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jw9C3+lffhferR9P+GABGQBKS2RAY0xmo9CQV9RIfTX4ZdBJEkfx6UeByjrqamHY8VlcB3qeEN9sKg2p3XSQz952DJ1DKoMWL1sZKWR8KJmQTTKjTfF12SVsfyuis0wb2MKQhG/jV3yswWWsQe3xUfesIybrDSoHxTskEFDo2WH1oilLMBL7kmmu0maQvPRDZTxqoqUaMMHLLDbDuTTpxZlaUXc+wEO0B8+Y78yU8P4weptpjOdQxNSnGNH3BsqySmvZjDjm6CNKfktzsBvGLoK7Qdj+U4dwPdqVJzj+0TKX58fwcWwkRVX4NDNPNfWRuILHzvhEKzCQGPFeczpm0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKJp82T5LP7/NUm9QHjHx7R1X9G39ssVfVD2mxlULMs=;
 b=G5vYAZE+dnohoYBjjAShKNC4L67h4QzWNhu4PPF//+fZDbTuuMjRReqbzs/5rHMeTXVUrBNpyYY2wK4I4lnx5OVHDlcforcadm9ky8SPAS0s7OZBG37IemP5rjaXkobHOSzmHSx22tkj5iyn9lHxj2IJLIRYSZ16M08+8Z9jqxHF3GkH/mApnmTu7AVRzs+wm257T96vDaQfFk3h7ylY3O6sI6pz8bCO4eJ00C4ubPjlg6ZIDN2MktQWCtpCaKxCOLzlgEEtyYQ/E1apD9mC8qwU7PopXnnjfw1TxPS9f+COQsgx6T2K4GZN+UZmKv7xGlidRatiLpx96YOUcAkO8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lKJp82T5LP7/NUm9QHjHx7R1X9G39ssVfVD2mxlULMs=;
 b=V1iemg1hf3PoN7x01jHVxDg3faedYd+PRZr9GEKhxD+O46GDAzDKWDUfj3w9kKQKWMtAwMeJWcNKegfvkVwDWE07Qm1vZ1QhuuGMAT5ZHuyKJxL9tLiPzxC7kbHGrrrjslgkx4/344mw95oU+F/JHyDoMMdjck/UWD73BFCqIZqU67ujXOViJIABpV0SM+eBF8T/RbzJOuba5KV0Yb5HM0GjQ+H5oZ/h/gUpZcoWEyL6fmF7oNRL8Y9oC2oGJK5Ighp5+tVDrJrSLZmHnw2ecdVue5KiHHwHi9XgTfIEJH3whRzuADPQ+BAV6bv99reqvGJF+CoI9/d94YC1FKCxdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by SA6PR02MB10502.namprd02.prod.outlook.com (2603:10b6:806:406::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:43:36 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:43:36 +0000
Message-ID: <5a87bf3b-9bc3-45d5-a482-c4381df6d272@nutanix.com>
Date: Mon, 14 Dec 2026 16:43:32 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 6/8] vfio/pci: Rename
 vfio_sub_page_bar_update_mappings() function
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-7-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-7-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0652.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::13) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|SA6PR02MB10502:EE_
X-MS-Office365-Filtering-Correlation-Id: 0eb338f3-5d60-4ee0-e810-08df5a0165f7
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|56012099006|4143699003|6133799003|22082099003|18002099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MQx8PVreF0tzxXuwjFTsrirzMy+ZqCAPJGvbzmgmCLNinKfVDT51X+ObYbE9yRMX5wLguzdCoSgQaGYQ/tUZgjX8PHdDVugRnvyUJpfArrvseImKZG+pfVKK2QfKKj9qkH4Foer+FvhW2yJGSwmn1L+0REfOtC1cwjWOqcxX8dGSkQs6Hh/df0DeKA49nC84WZoHTV/qFIHGvtQ8eelylsw1FaDXO+in+T6BoSYfg1O5MZ5L4h3zq2a9Rr1k1qhZc6oTkpKf7vaEeqRr6Wgce594Ax6+iGVK2FvKGYNmAfGH3Z4d9inU8ZSiWKsX24cFg448WYu0Cnql6a1VVD9QiqdVVm1TqJ1oWxOhzwv5Lntpk5eo1bmjumSFlSkpFA17lf8oC0WIDfvVF18FDiXjAQ4Szqm+PaP4l4wZlJY88nD5Em7vzB3HDvzoiV6gOT+I0m69sMFAHZk1D1aUfziPFWgfhqZ+znRssvsdoijLWef2ib6t31BITsAUY62ap8QhVbl4va6cQoq3xO/yiYSS4e9RrlmKJwnkEoror08NBv8jwgi/3kaHDY/UJuBA3kJADYDnKaANy1b7oc4BS/aOaFN3LOg/5vlLb+8q6ndxTm1ESAx1UUrLJBLT+SnwD/2g0B4GToq1gdsk+vTNpPcewJ/c2fmjRfOLWyou/LTlNBk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZlRhdFcvMjVyWExoR2p3b2lCOFdvMktSVjBEV2p0eWpJbFVSdE90YXRTaXFZ?=
 =?utf-8?B?dnRkY2pHUkkwMU1ueEtxaVNnakF1aWRvenhWSFF4QlhPVTh5c0VKVVp5U0pU?=
 =?utf-8?B?Njgvb1NMS1Q3RDV0cmc0aEVuRjdINUJWNHg5ZGt2TGZpMG9ObEdMVVIzZmZH?=
 =?utf-8?B?ZUFPWi8zVkRrZ1BmWXd3YlBrbit0Z3lVTzQyVGxxc1E1RDZpUkNTelAwQ3c4?=
 =?utf-8?B?ZHA2N1JIL2krdVBTdmR3dlNjVTBQUjUxK2JCY1pyUWhjT29oajRHMDlMR1B3?=
 =?utf-8?B?Z2xHU05RVU5CNjFJYkFTMTE4OUxLQ2p0R2ZwS3VEc2JkNlpGRTRJc3U0VWFL?=
 =?utf-8?B?VGtGU3VuaW5renpvMkhld0FPZnVWRGRhZzBnUlZkZjU5R3Mrb1FFUzR4cys2?=
 =?utf-8?B?dkUrRWJMU25WckZyMCtPU08vVmV1Tm1vdFBWV1pvUzV6aDZ1dTgwbStsRkpy?=
 =?utf-8?B?MXlXWC9LTFkwdDR0dUVLTFRyZXB5cHRHN3lFbGgvSDYvc2R6K01CUmgzL1E1?=
 =?utf-8?B?NVRyeVk4aGFEcFN0UEh2MU5NU1VpOTBqR3FyRGQvbkJYM2YzZVBXOC9ISjhl?=
 =?utf-8?B?ODBkNXg0cVZyay9pYzlLWURmZFN1MW51aUhSZTZuYTNkMjZSTHNDQUhtYmMw?=
 =?utf-8?B?RFpuQVpWZFkwMmJRNDdkZk5WNDd4ZFNaWEZYQlJ5cXA2NXR2bndFeVhHclhj?=
 =?utf-8?B?dzhKZExpZ3MrbE9QMSs1VkxVS2d1SjhCTEdYVHhOSlE0Y0JnTjk2VmU5a2Ew?=
 =?utf-8?B?UERCU3RuMHBENEpzajQwTDNrR2d6aHFVMTFxM3hpVkJ1ajJSWHdrc0h2blB6?=
 =?utf-8?B?NEJmS29ySVc1UTJ4L05hTk9STUNwNFcyNGMxYVJLcHpQcXZML3BWZmJPck96?=
 =?utf-8?B?bDBoSG55WGloeHhKMnJXdXN2QkY2WXg5YmplNjJJaDJPSWgrWXNxT2UxajM2?=
 =?utf-8?B?dmVIVnhCTlo3clVNQVdCYkFzWXhCNDFZV1hWNDdiN0FZRTduTVNoVTNwSklB?=
 =?utf-8?B?a0JaVStMNUFRaWI0a1Fsb0UyN1paUzVnNzAwbHFTMDFkTDlSaVd3QWo4VXk3?=
 =?utf-8?B?ZG9SR2w5Q0RyUjFqNkF6VEs0Y00xaVVaWDNTdHNMc1BLQUNTTERyZmJIK2lh?=
 =?utf-8?B?MjVOWXY1WUg3dE9KM3B2VlVQNU9Hc0tPbnA2Z0VnL1daeHNtT2lmMCtQTFZG?=
 =?utf-8?B?RTVjaENxVXRHeko5OHlRWTVYY1lzV1VsR1R0dkJxVndNWGdtQ3VKak1PbytP?=
 =?utf-8?B?SkhYT0NmOFh2a0NEcXFMcDF6TkZrSzc2ZlhmN0lRelVuc3JJQ3FpV2EyYTBs?=
 =?utf-8?B?R2xDUUpyanlQZ1IvejlVaWk4WW5tN2RLejRoTGdlZktxTWhoNGJqV2NwbE56?=
 =?utf-8?B?Z1U1QzdFK2xseGNvR1ZwZW5zMnpzckVBemQ5WmJ6ck1JUW1CMUM2bmpnK0x0?=
 =?utf-8?B?UHJKYnl1ZkMvc2xRTUlSZXhjVUpsQmFOdlYyT09EUW1yMUpDaERoNkRvcG1w?=
 =?utf-8?B?K2FDZ1BJQ1FkU3ZFMGVZUmRNTGd4ZFdJbklnbFVQQWRoYWRJYVFCekxEUlNy?=
 =?utf-8?B?QTA3NGxFMkpvSDFteW45NGZreDJtQWdVY2pkTk1RLzAwTTVQTUQ4b0RRT1Zi?=
 =?utf-8?B?VEQ5bFg1ci93TGkrNzBqOGxlT2lQYXh1N3JiZE1CWFNDSjV0YllzYTJQUnRE?=
 =?utf-8?B?OHdJS0Z3d2IyejNmYUE4L0JKNmQxUXQ5cTJRMlJzSFMxVGtydVhtdkVHSk1P?=
 =?utf-8?B?bXF4N3V2TmhpZm9rTVF5N1hGZ3FqWldIV1VXTHgybzg3TDZ2QTlPUElpYnRn?=
 =?utf-8?B?VXdvbmoxS1kzaGZrR2E0RUJLMWo4MDBXdXRDWndSWTlaT05QQkMyM3hqNzBy?=
 =?utf-8?B?b2NadHpDNVhEa09YSGp6NktXMkdxS25LdWlpa1JrQVdMaytOais2QVg2TkxC?=
 =?utf-8?B?bnFBbmR3ZitjdHFCMmNWeElzbGszZWt5V0ZlNHIvNnpJbkMwWkhWb3ZlSXdn?=
 =?utf-8?B?T0FscjJ1K1FZNmdtWXlSWStuTGlPTUNDN0JtQmY4bkphall3MEphekkzTDR1?=
 =?utf-8?B?ZGY5dkx0RUtSczIwQlhUclJTa0FXQWpxQU1JTGczNlQrM043aitOMG1VUDZw?=
 =?utf-8?B?MFZwazN6WFR4eFoycE5jd3ZsQkQrUTVxTUd4VFA4WTlCWU55SDdtL0dVUFhK?=
 =?utf-8?B?ZFZ3RFg0cXFleWtiVzd2cTEyVVd5V2MzT2c0ZE1FdGMwbmxSRG1QTFZJZWpL?=
 =?utf-8?B?Q283MnpndGFaNEhtL0pNaU1RMnpDa1pqTmE0dkF4djhjRlJMYzMycUxubS9W?=
 =?utf-8?B?dTZBSTlWLzRZaTZLbkNyYnFkSlpiRDl3MEdnNXlwdWpLZGViVmNXUExTc0J0?=
 =?utf-8?Q?EafCCRLxn+uiKAxE=3D?=
X-Exchange-RoutingPolicyChecked: gkfVpk6ivCIFn2MGC32vTNpd9aBQkhU1SOzyesZ71hvPFZhcCkgdgyhbpjBVfVhUCTTO0ciKpm9w9P+pz7XnLc3UGWIxStZbJrPyCIkwbht2zJ1k5zfrlOWbPsyqlM/tdcM+U7Tz9b2XA3+YS5LGood7ABtEp5e+Ui+/0xbNgmQiEXqW4UU0IB482uTbjCubIRjMmc6LgZcAHDjixMb7hu03OYpo+As9luK4IgUpKvm0Mncs8tWP51KPy+ndzjaOCzrMHElxWDAHeNbOcsSIVlGmVHN407NnkofbcMqzZNIGQLA7LV5oWHOb4w1k3MENDdOkLJnoZSyrq0lU68bmgg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb338f3-5d60-4ee0-e810-08df5a0165f7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:43:36.4436 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mi7Nz/z/t+v+sQQwzcfpjWyhqEcGfcYc8qalz3KbaeBgcVMoNk2qKXjSbIqYoNYmwPIU4efzac1gT4ApHcSAC3vkeZCOd/jGa3EGVzYizi0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR02MB10502
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX7Jq2v/Zm3RAF
 vgZztGdBhpPoDMkF3HOUNRT2/atG/E1opicID963rl9qy/lIkVOp0s4hrVgHzjaHKq8kWgqEubz
 Uu5RuDb4CcDc2vJLmrBTnYhMlJq0Bxc=
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b201cba cx=c_pps
 a=QyNrOpZ8ttbodQqJgga0rw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=PIaADP7RtA7g19zrxBwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: r5mBBNrvrs20YshSHlOsCWs20zHzJXt8
X-Proofpoint-GUID: r5mBBNrvrs20YshSHlOsCWs20zHzJXt8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX3HB7iNzlru6e
 IzWmCx0u9DF0C9Pz6j6pUnhv64CvHCMy8/+b3IKKMzxftOxoeyWCXHedO8rwyyDnSdbVbDECLZ5
 QgICJ5GMpfLd9xZl0Ma0HZLon976fkO42CFT0X6iw26aJIvY/N1PCInmmUqgrzRZ/Vvndr/Qwqc
 cxIfkNq5mnb7/4svlaS9fd0m8ZJMMOMgLyxAYdK0CF1qCuXIwu2E4MvXJ1fIY+AhY8JIXmRm8iD
 9+8qHNyHqhj+w+VFrxPs9KJkBLaRMdq4O/wDWSluTPMn4tYZ+iPCzJDCHNuLXtAxndej+N60yr+
 18Bq+mqnZGdvsuSWJqdQsB/DBkH3TFo7TXxmPT90zr9Ggk62uLTrTViHhFTO/VJTnsdIbEGbR9P
 vlwtbeFu6mIRyrP1zrZTj/i+2q+ZVQov9T4jWbln+4Mwo8aaqd9lHChDRv09rP7PZWn9TIo3TM0
 FS1TZ0SC3b/TLmUdBZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 07:25, Cédric Le Goater wrote:

> 
>    vfio_sub_page_bar_update_mappings -> vfio_pci_bar_update_sub_page_mappings
> 
> No functional change.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h | 2 +-
>   hw/vfio/cpr.c | 2 +-
>   hw/vfio/pci.c | 2 +-
>   3 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 774a6fe63453..5231dfee1da7 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -260,7 +260,7 @@ bool vfio_populate_vga(VFIOPCIDevice *vdev, Error **errp);
>   
>   /* BARs */
>   void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
> -void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
> +void vfio_pci_bar_update_sub_page_mappings(VFIOPCIDevice *vdev);
>   
>   /* Capabilities */
>   void vfio_pci_cap_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> diff --git a/hw/vfio/cpr.c b/hw/vfio/cpr.c
> index 3c1304781d76..152122c558c7 100644
> --- a/hw/vfio/cpr.c
> +++ b/hw/vfio/cpr.c
> @@ -116,7 +116,7 @@ static int vfio_cpr_pci_post_load(void *opaque, int version_id)
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int nr_vectors;
>   
> -    vfio_sub_page_bar_update_mappings(vdev);
> +    vfio_pci_bar_update_sub_page_mappings(vdev);
>   
>       if (msix_enabled(pdev)) {
>           vfio_pci_msix_set_notifiers(vdev);
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 6728b5e017fb..00371bdc5680 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -927,7 +927,7 @@ VFIOPCIDevice *vfio_pci_from_vfio_device(VFIODevice *vbasedev)
>       return NULL;
>   }
>   
> -void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev)
> +void vfio_pci_bar_update_sub_page_mappings(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int page_size = qemu_real_host_page_size();

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


