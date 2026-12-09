Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42964606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=q+WDtOn4;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=dagekGdQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGk7-00062e-0m; Wed, 09 Dec 2026 07:25:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbGk5-00062V-Nu
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:25:53 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbGk3-00049E-Ad
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:25:53 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ARv512008022; Wed, 9 Dec 2026 04:25:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=ATPSLSNuXlXAwD+TcVPRs4i2CuN75B+mu+NG1tsEz
 b4=; b=q+WDtOn4tcSX71SweCu3A3BhqwRl+10Yoc1Ec7XS8szOp+d3TnZd5M3GI
 ZlLPXUBJaYfY1R2y4UiFwm9ZpINgsgiaBYEMnZltdFRk5CB/xaiyfgVWWCzyQeRy
 9gZv3TvsNvd3WuLwNyTUkIbK5ytFT0AAx5QOjBdr9MYZ9DgI41MvD9ZxFHSNbeUe
 PR8Ug3t200MuLpMjwpZwCI908PwZ2Cay+bb6iP+NxnQKMuCkrCL0P8rcEeyGLhVf
 3Vk1tKn1NSqJElNXx7LxzB/WT+OY05VDu7BSX+NKd/1YBOqhWMXJuikPDCroXMRf
 VOguD6Rvi/UIRBg33Igw80AITaEfw==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020137.outbound.protection.outlook.com [52.101.46.137])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqmbrd3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 04:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NYAtLz28tefVwKyJhM6EpCB6pfUJw9dsj+7BSGEYOKENDSSqzEIy4DKTg6yez0ACHXD1ITMJEsxyNWF5VDcGtY1yq9vIkfL4sOR82AN1JdbZN5+LungXo2HfO1KhZfcNKZHWohN94MSKnLzsvy7P6aMCaRADU8uGzCjBkny0kPW6AfhKLNTUdBUH0KlTh4UQLNbIVeZI6uDKqvIMokH0Vn1u+i/HQFr6b94qeB6K5jb3BRQ7mAzC4eK/l02ZrGzS9crDamtjP8q4Cee50yJeyd3cIzvbB9X1AS35OKtAcKra1o5UT/6kXTgfeW+xbwZ5Gbz4Ja+d84oqy98NB4AtEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ATPSLSNuXlXAwD+TcVPRs4i2CuN75B+mu+NG1tsEzb4=;
 b=htJsmtCMXP/+oCFA9QyHT2j++H7HPB5WBGvz3KJN6puw0Ey5BdHxZ0Z7SALvm0ffI+MpIEte+z97uL09r5/UiWNFQZ8S/4k3sP2N877imF6idR+yBT19uiiUKqtl3IuaYReNMEZp9Wo1CvX88ZFuD7f7CPog5EtC2YON3Znk9AiSff30HL0pofdUmI27VGf2wVK/EjwNCI3C4M1UBCZmLivTtWAaQ/rFyWLO1CgaQepVRk60d6k34rjxyYWsLQCneEHxk9VxyVKW+8YpMIN2dtSQ0IEGA4bqQQI71F2UcFJTsesxH3tsFqeKCiRk4yk66yIuJwP5XTe2Xc2xUkiLDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ATPSLSNuXlXAwD+TcVPRs4i2CuN75B+mu+NG1tsEzb4=;
 b=dagekGdQDhX6D2KeajZEVCXoSzRYytr6g/xJ3vcZtj+HN4UoeKJRwEUNW4bfkDYmcRNsxC9gXgPec6KK/mZvVim3eAS/X8evaaDxl9SiTkKlO/5AtfdY+LXlAkAy9WqE/tO3LhQ4/Rd5CpVKl9xokbrZ6I9t+42ixZbpc3W8lb5dwIijuduzQyoio2cJwn+d/B8qmtHR9/4FUueMJP3XretSlTdhWy4SQg5YSYdfu4QH0DZRivy3AajM5fuQkJZi1JFzM5+Gh3FjUVIjo/EZw3PIS/mNWJR91fRCp8wXYUEsJsDLmAddFUQK8E43vRuJdOWngtVgygd4aS8c3hJzOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA3PR02MB222700.namprd02.prod.outlook.com (2603:10b6:208:710::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:25:45 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:25:45 +0000
Message-ID: <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
Date: Wed, 9 Dec 2026 12:25:40 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB8PR06CA0062.eurprd06.prod.outlook.com
 (2603:10a6:10:120::36) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA3PR02MB222700:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b1d99b2-e5c9-409b-6c2b-08df55ef8c87
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261021130227099003|261009223027099003|261021135927099003|261021133027099003|261021121427099003|4133799003|18002099003|22082099003|56012099006|261102123227099003|261026135527099003|261022115727099003|261026121527099003|261022105027099003|261026130827099003|261022113327099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6TABmRBeGQdD39GndcRSXn1OPiEJEUZ8aiRaRGlWOjdFNJ/fEKb4nyp9yXXoF8bXrUeK2qYct8OHhsY+LtDNagM/GjYlso34truvPY5Q33pmCcE+wROBR4gmbJf7JXkqHzN9cYuthifeCohND4V4hdSMhfiqD8Kh+fb2V83Z5/3T2t+z8V/bvYe2USalTRQGCXVtMzziQiWbgc01ruKsi6pryH7fxSJT+8WXGgWq/pC8bPJf6Ih5kIpgghZzIXYTC8C+QnyqZlTVPJwAV+js122axG+my7SivSyDjhpoqwaO0e2lO5qOy0KdgSOGZmBE1LjpPXbmdLsSLOjQVIFy7nd5OMoekBvGY+udL2JfCOk7MxiOyhQJzetUS0BH4kHO+1Al8UxPaqtmzX5ayJKYS8rBnvayRFo8KFzklTT+42vLsT9yZDpOng92+XET63YLCj4ggM8kOYgiUrPqd0wcdj23gZqhtamJC0KaZ5F7HDpWXIo5iL5K3wJi2GdzXTDHerRu/rCLgwFePnlTjKBuPWDHEs1rJKaPlXqvgGXFyTQqQmJrtpGDkGpau3hvBCeWkJTKLHSOyOqZE7ck0FSX1H9uaTfu3oPg9nUFYxN3/eOrCjQB8FZ021grheTvOJtf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261021130227099003)(261009223027099003)(261021135927099003)(261021133027099003)(261021121427099003)(4133799003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026135527099003)(261022115727099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022113327099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzZONjBUTmNPbC9XS2paRUF2aEpQYXdBVnJjNGo0WWticlJmenVOejBvbUlM?=
 =?utf-8?B?R3lqd1JDdUZtbmlEU2pHWnNndGp5YjlaTmtKTkdtcHp6OFpqZ2xTTnh5MFAx?=
 =?utf-8?B?Nm1KcVhTUUZjN3hKbXY2WGhzaGE2Tzg1REtaSUVoZjRraXZ1UFFwSGZYWGFu?=
 =?utf-8?B?c0dSaVlqMzhNMzVEbWVmd2YzTDlmZUhZeXNGaXZUUURGM2tzYW5EeTRnSFpO?=
 =?utf-8?B?UDZTL0NxV2ZRZDRFOHNHZTZNbW9LSDNVYWt5M0lXMzAzNGdWbnhwZnZKNHdQ?=
 =?utf-8?B?bTJqVHI4bjZTbCtKNDFVRUpBaVM4L0RXOGVldmRGOWNoTzdCMlpGaHhkQ2Fj?=
 =?utf-8?B?NjlhOFN2cGRMeG03Q3JZTUVjSWcrczJJQ3o4VmFYQUsyQUsrTlV2VG0xUmEw?=
 =?utf-8?B?MVVLOXQ2bkxKRHJrZnVlTUJiYndabkowb2xXUXpnWXRkQkswSXhtbjI0UHNV?=
 =?utf-8?B?YmlWaDhrV3dvQm01bDBFSDF5a00wSFFXSU9mcFE1cHl1UDM0MVNoSjFFT3Ax?=
 =?utf-8?B?WklaT1psaENzT3N5M2xDWWQ4aGpVSGszWFJOdlZLV3R6RFZ4SC84eHlHamlB?=
 =?utf-8?B?THR0VnNLSWlkQnB6RjVySjJQamF5VDErd2doVXlwOVVjOU5tMjYxTFhBcTNr?=
 =?utf-8?B?dVkySWpkd2hQQ3RQKzVOOFhBZzlhYnlxNUlKUk5pUW8rN3Bqam5YVFNlRDdC?=
 =?utf-8?B?NHJXWitaek40RHhpQTFTckdpYjhUbzNwNUkyU2tVNTJzSzIrNlZDUG9CYkJ2?=
 =?utf-8?B?R1ZTK2hSOWFTRTJ5dFJkaG4wQ21TZnJ5WDNyOW5KTlRPcXByakFaZXd4RjU3?=
 =?utf-8?B?WVdLMG05d2U5S3RqeHhYeCt3Z3pHclFySUpyRzJWRmI4NTIxQmhlZ2NjckxJ?=
 =?utf-8?B?UkdJMCs5dllHcFRDV3NGNUNVK2RsaEVmZVQyamtLQ1dITVRJOTZNd05kNDFr?=
 =?utf-8?B?U25MS2FSZXFOcXBvOHZlYXVDbjlIUEZja3g4cHY3ZHJCNzc5b3p2cHM0d3dU?=
 =?utf-8?B?dkhYWU1IbXB6cG5HVzdvYUM4RVkwdERZL0ZkU0pudGd4YkFHL3VLQ0ZlRUVH?=
 =?utf-8?B?QkJQM2Z2VXNwanJtdmR4Vi9KcE92MGJxbkRtNHFqay85N3ZzSWRQSTFVS3Jy?=
 =?utf-8?B?Mnh2b2pwSk9kcUREaktpdEVRdWJ3YW5wVzRSQnNzRTJjWWVmUkJGUXhYTGhn?=
 =?utf-8?B?ODRDWGFmbWJWUnV4WFNySUVKYmY5VkVGa3I3LzM4N1hpSEFiRUdqNm5WMEZP?=
 =?utf-8?B?STN6ajNLNUROZXJ6OUtKZDdtMGlhdFpyTjhaQmUzVis0U1ZQSlR6MDhlSzdB?=
 =?utf-8?B?a3ZLQ2UxQWFWY09IZXNQWHRYUHRxNUsvRmFLYWxJbEx4dWNGNURvc3l4NzhG?=
 =?utf-8?B?SHlvYTdWV01uY1orOVdaRDNVWStMOE5ZRUJzbDA1NWFHejFqSTliTzRBcEdB?=
 =?utf-8?B?RVBWRGxDTThORHNKYnV4WHhIdlB0cnJTTzFFK3pCQ1UyMkpiQ1owcG5jd1l2?=
 =?utf-8?B?QXNZSjVzaFdyZzZtQ3ZxcHJRQXlsKzNpUmxBNWt2Tjl1ck1CQlowQTBVc2w0?=
 =?utf-8?B?TUExdjg1U0Z3STgreUxaZkhhQWZteC9IeUZ2UWl0SUVKa1RhWGpmS2d2Sm1K?=
 =?utf-8?B?Q2FwUVp0MkhCWlRnSGdWWHdKc1pTTjgxM3FXYnd3TFZGUDFFNlhEeHk3TEVq?=
 =?utf-8?B?Tk50L2NwSEZsLzcvSk5naDVHdlBYR3I1QzZyRUlvZVpENnRWbzlqYkdLZWhp?=
 =?utf-8?B?VWYwb0Q4NFUraDd5bkNDdjFQV0lHekZtVFRYWVMra3J6eU50Rkg4SzVXU01q?=
 =?utf-8?B?MmpQLzRMWkVlKzMya1pCM3ROTHBrRytDMnZibURPb3NGVVBwL21scFlzQnpZ?=
 =?utf-8?B?WDg5YzJTZFNEemxQbkg4TjFQTU9jZVNHcE5FVWlLVlpDWlo1NnIzTThZeHJB?=
 =?utf-8?B?RDVrVnNTaStLOTRrQThNbnU4cEJnY0lZSGN6Sk5iOC90YitvbHVuU2lwb3ZX?=
 =?utf-8?B?Uk9SSjhhRDljbTFUUmtrRjR5dlpPWTlNUzRuUFBCWFZMOHdwZE02SEZ0Q1hZ?=
 =?utf-8?B?M1ZGdzdRVWk1NmFraWpPOGVSVFliWkJDVXBuVDE3S0xqcVdGeWI2a05XZVYx?=
 =?utf-8?B?M0x5blhrK2crZ2lqQ3VudDFOMDJuT0xjRHYxSzVzRDhRVmxpQU42MnRhb05M?=
 =?utf-8?B?RE9kQU5XS3RHdnlKbHJYRjlENjFCL1NpN3ZOSUEvOTF3Y2lnSjVRZUZXUXJm?=
 =?utf-8?B?Y1pQaFBuemQvODBHWDNPRjllQjhFWHBIdzM3VWQvdGhqZW1MRkZFY2VSU0xL?=
 =?utf-8?B?QUJRSWpmUFJCaXlHN1hvclNpZnpCeklmV3h3MkJ2bmlBTHdFZXhNdHR4Tnho?=
 =?utf-8?Q?GPhc/W7XDU8zVQvI=3D?=
X-Exchange-RoutingPolicyChecked: NOG1kyLFiQd1fy1UnZSJfW61RxmKujKvmd5X6jmNuFt8NFLPYhTPcpKuOHBCiumeJTmOVqQK657TJNg4rGnLSzYRBoGKELOaWkUgfId3pl8iM7A4sber1ibAOStNOKGZvj8p5wKuK5YJ6zRCWmsxW3+7rw7l4G8d8rG8h8vXyrpKuAckX1GUy4UL7VAmRbUJ+ZTIiqqT30EC3XaxZVjj6MZCljxFqxdLj8UcdGCT4QEod1E4SG0ENdg1lpheuUyM3a5JOK1pL6+iJksTniOHZXq+RSToguC942sBUBpQJrfDEZfUMUcFVX9iCO2h4VIqJUknNxNQneKAQgCapg6RVA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b1d99b2-e5c9-409b-6c2b-08df55ef8c87
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:25:45.4419 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WcsyBdZiWZfRNvi5is1EycYkKEtut5y6D7HuY4Z50jKZCjZAEI2wF1tBgmUisgPUyxWeKRhfbc+2m04hoioN8ygnsMF+8iY9Jtp08BU6xTo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR02MB222700
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NiBTYWx0ZWRfX4Gv1lYZM6asD
 23a8YF7PnS/E56Fcb+ns3aeRsZZjzY01WfX4U3ECJDHhgf2Yk1dJXSXaKZ8yJx+YpzfArCe2vJv
 z1+ZwfZPMwjgiUoXN8zcERtEYYKj09G5Qcl/KVhmzzFnQ5WsLZoCXPm9DA0VmOatSYgPyzZutj4
 fVtlqVueDjRIWmMfSUsWx3l+go15BZtMRll/76HgkasiU1QTAs73ImkfPgEaHCidMGvXhgtNTeH
 mk6bhQo5dKCc7NkRKI6Sq2NhD8Lptay50ugyVcGCr5iUjXP6AjkHRFkAd1oj3e1ueJbCHMFfuke
 /4ZTPLc8C1H/lH4prZiudd3W6brTLHNSwcn9oYLHvA4M97V80g1fkZwB0SuO7GfMQzCgiOoUuY9
 AsDhZDKNIEpGvYnl6esM92hMH5/JNKCEaRGybFqK3XRN0KMohm+77WkJbCt2VqoQKcH5CoOEypU
 K4J1fl1FiQtLDN8WHpw==
X-Proofpoint-ORIG-GUID: hcizfLylt1zKMa84vSfxL7R7OfNY3VJO
X-Proofpoint-GUID: hcizfLylt1zKMa84vSfxL7R7OfNY3VJO
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b1948cb cx=c_pps
 a=wDAJpOYZAHWe0dylTDiVZg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=vNBqLcRhGkyw4bauBdkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NiBTYWx0ZWRfXxU/SqkpQAp7K
 +vZoQxtkpBB87pJZ07eVGfOxHQTj1VTLA+sZi69ibOramPSJfPvBM8eCis2A74DCgiBnwgPRlRL
 nxiuomBgmQAdwPqgxypoNefOtkM/4bc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 22:57, Pierrick Bouvier wrote:

> This series is the first step to remove address_space_memory and
> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
> there is no notion of global memory anymore.
> The long term goal is to get rid of get_system_memory also.
> 
> The plan will be the following:
> - create a private address space for each device access global memory.
> - When device is non user creatable, pass global memory region as a mandatory
>    property. When device is user creatable, keep a fallback to create the address
>    space from get_system_memory().
> - Once all the devices converted, we can add a safeguard in get_system_memory()
>    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>    global memory is not set, you just get an empty address space.

FWIW I think that this is moving in the right direction, although I'm 
interested to debate whether each individual device needs its own 
AddressSpace.

During some of my previous modelling work, I've been thinking about 
whether a BusState should always have its own AddressSpace which should 
be inherited by each device (DeviceState) that is connected to it. This 
was in the context of PCI and ISA buses on x86 but the same principle 
should apply everywhere.

Where this gets interesting is when IOMMUs get involved: should this be 
handled dynamically via a routing function during DMA memory accesses, 
or should configuring the IOMMU update the corresponding per-device 
AddressSpace directly in DeviceState?

I appreciate that this isn't directly relevant to your series, but I 
think you've planted the seed of an idea for improving what we already have.

> For inspiration:
> - https://urldefense.proofpoint.com/v2/url?u=https-3A__lore.kernel.org_qemu-2Ddevel_CAFEAcA8LnnAnTqSw5Mm-5F01KAORn9qVnNsWbouXpJ6X-5FB-3DsZ0hw-40mail.gmail.com_&d=DwIDaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=zol7nrwEVrmjbKJCo1dbFpg-z8rCie2XI0FG_SOAzatjDI0Pjg7U8pFPMgAxjMlf&s=VKfV8r6MZPyT8jdft6NClBtQr_nN0DTl1h_N8PcS0_Y&e=
>    From Peter Maydell:
>    ```
>    If you find the SoC device models you're using hardcode use of
>    system_memory or address_space_memory you should treat those as
>    bugs to be fixed.
>    ```
> - hw/sd/sdhci.c is an example of a device which already adopted this pattern.
> 
> Let's start small and cover hw/dma folder as an introduction.
> 
> Pierrick Bouvier (15):
>    hw/dma/k230_gsdma: use own AddressSpace for DMA
>    hw/dma/k230_gsdma: add a mandatory dma link property
>    hw/dma/pl330: always create an AddressSpace for DMA
>    hw/dma/xlnx_dpdma: use own AddressSpace for DMA
>    hw/dma/xlnx_dpdma: add a mandatory dma link property
>    hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
>    hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
>    hw/dma/i8257: use own AddressSpace for DMA
>    hw/dma/i8257: add a mandatory dma link property
>    hw/dma/sifive_pdma: use own AddressSpace for DMA
>    hw/dma/sifive_pdma: add a mandatory dma link property
>    hw/dma/rc4030: use own AddressSpace as DMA translation target
>    hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030DMA
>    hw/dma/rc4030: add a mandatory memory link property
>    hw/dma/soc_dma: use own AddressSpace for DMA
> 
>   hw/arm/xilinx_zynq.c              |  2 ++
>   hw/arm/xlnx-zynqmp.c              |  2 ++
>   hw/dma/i82374.c                   |  3 ++-
>   hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
>   hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
>   hw/dma/omap_dma.c                 |  9 ++++---
>   hw/dma/pl330.c                    | 26 ++++++++++---------
>   hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
>   hw/dma/sifive_pdma.c              | 34 ++++++++++++++++++++----
>   hw/dma/soc_dma.c                  | 14 +++++-----
>   hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
>   hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
>   hw/i386/isapc.c                   |  2 +-
>   hw/isa/lpc_ich9.c                 |  2 +-
>   hw/isa/piix.c                     |  3 ++-
>   hw/isa/vt82c686.c                 |  3 ++-
>   hw/mips/jazz.c                    |  6 ++---
>   hw/riscv/k230.c                   |  2 ++
>   hw/riscv/microchip_pfsoc.c        |  2 ++
>   hw/riscv/sifive_u.c               |  2 ++
>   include/hw/dma/i8257.h            |  5 +++-
>   include/hw/dma/k230_gsdma.h       |  2 ++
>   include/hw/dma/sifive_pdma.h      |  2 ++
>   include/hw/dma/soc_dma.h          |  4 ++-
>   include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
>   include/hw/dma/xlnx_dpdma.h       |  2 ++
>   include/hw/mips/mips.h            |  5 ++--
>   27 files changed, 251 insertions(+), 73 deletions(-)


ATB,

Mark.


