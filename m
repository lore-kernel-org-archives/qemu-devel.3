Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475EE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=snJYR1go;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=kD5a4oMW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYit-00015k-Hu; Fri, 18 Dec 2026 09:14:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYim-0000vf-0W; Fri, 18 Dec 2026 09:14:08 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYik-0006Um-14; Fri, 18 Dec 2026 09:14:07 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfZjl3556011; Fri, 18 Dec 2026 06:13:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=M12onWgNZ2u4THgr4FqGINJ/fNK0gnYlak7RROCNY
 74=; b=snJYR1go7ot8V8BI2EoZDo87fBYfm3xV8hmLsF543KjM5Iq/NhwBG6Jvu
 wOKZ9Aw9AxqJkB8uzo5YIwTblT7EfSC2Hy5F3J9NvP+qSSDGjsUsGcbotim6zHo1
 nCLzQ5pZhyEB1yqymq52dVCIZiJiYP9xfEkIjAZpApJG1DoBzEWraW2NRLuU39Qv
 7MPEUvPKK6DxMO3FyJcpsldVy0PKaWFMMTDfL6SnO2yHIdx6JsQTat4dP+p8vw8A
 1yC//1caaufh74p559mSudflXQtVdrVH8fMhYVcHbQ9S68ZyLM81dczF9KTT3Axv
 MCmc4WNrLdkyCk85J+vre1rUQ5Itg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021073.outbound.protection.outlook.com
 [40.93.194.73])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkh56-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MUuLjMRlLQ4K6OGNyOVZfvo5mpn1E7djcqoZ5rZuUCGGXk9GqHqFGM99AMytGzWhpRKGZqVWOnqbRB8DeDpt2FEZIA/mL3YT0cuYvVKiDYRvZCn5R9LV8hP2KE3vL+NW4Y8L38h4aAjI5kbQNTNtclRtC245M8YUVB5Km62s27XlFVVbsR6H/yrP+nbGnMK4QETqbpW17pZVqXdF6pHEDuHWll2HGLv9S6Ak1gVlbiBRYv86ESPZ4MIllsgVZkT8XRtuFhx0tgmtBuwbLcs5Lz6iZKVD21u/QQD7cxtECXsZGb0k4PSDlfQSr37qdOe6g9pnrTRCUaQoG0shDQUXGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M12onWgNZ2u4THgr4FqGINJ/fNK0gnYlak7RROCNY74=;
 b=SBvq7gsm9cn1NFszJ+1Myt2LuJLQyD4lDx8f5hzVbR8Gf3o2Xy/JuMWqLFcN5WzimEW4iumQOaYFxA4yaYzDK6cRYzI9SEiepsL3VMYWXZevOL19VfDsO7cEIvaJzx/SB63IASd1rVIDaworM5xNJWcYpvJiGQYblrZ0RWRBM7ZKa+g+H0WViMHWYvCmDauQgO+PnmtaMP/xI4kPS3sF2/TN9V2oJBtaG64e/S7lws9Fwetj01zVuNRExygoFnvNoWd/pLgOV3MVnj1IWtDv6OHBeyLoPzTmQCh7ccFEfQ+xWlz15uE4s48FGIFpQBDJ5+YboIYBxHXo4ePmIzFf0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M12onWgNZ2u4THgr4FqGINJ/fNK0gnYlak7RROCNY74=;
 b=kD5a4oMWw1wz9oGuTAKv1CL2PG3v16VgEVq3sV4boLcMk/8fEw2bAwr5xhFzlAT81ii1rdkQSZo6fuzSR4I9oCtgY7hhERwtqono6jp1dDycl1wYOnA2Yj1PG6KQ2Aete8n0FzUap7e7vGvRDCObn4U+EwDldcE0lucgPMqAwJ/CMOnXo1j9eUphENNiXWQzQ2OZt1uOrJATO9kKXbsjxGILiKx7H+FeekGnr8VrlwhHtkXK8szheRt/r2D2HQ2HZONEEwdu7DBdaPKly/vMNO8iyx1ifypHpL+gzx3Vzf4oeVB1MCw1DiX+mi/QTrQjerFwQs6XQxy7Ok79N25ozA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:13:47 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:13:46 +0000
Message-ID: <2d09524c-97ea-4e18-bd02-9bd7c0ebdf30@nutanix.com>
Date: Fri, 18 Dec 2026 14:13:41 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/27] hw/gpio/pca9552.c: split pca954x_initfn() into gpio
 and led implementations
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-12-mark.caveayland@nutanix.com>
 <reevu.1796840255.534684000.40792.21@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.534684000.40792.21@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0038.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34b::14) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 85b7b3d7-d546-44b7-3a55-08df5d112182
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|18002099003|22082099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 4FiKEylcrgK/SRQuLruXqBBIRZ0OMndePCg+Ck3JmkiiTyXwsJ/b55xoUV1EHMbONHUNBEbaT4+b20kkvQRQ4BOtQmHqDiw2xjFtNB9rU9aWljsZdTq/R2GNAsEY0rZg+l3QjLWftEqsl/+gtE8U0nVDRp/QZ7Jq3njlvS2YZrjBzLxiFUCmDiKHSzOD8HgRvxPW3+hmzZBfNn/Nda6ywjew1gyRUKG15SzRhcVMDTKGpcSSKMXv77XbgH1hKA+aIFiVIREL0u3LgTQvtOz0dnnTjLGDa1AaSyrCfLmCKSYhJeJA34eLR2+Xia1pvDtp59ZVXhfbSMyE5VmXsGsHrmB+Gh22P1DmY4ubGRlwrIfVV5NLglQJ8On2FI9asQqbf7Q74GXgQZGLRims/p8BslWf+3AxPjJTFkpyzw9x07ZmcMiZzQZgx6RZ2CdNxJH+hEgy40k2McsB3asYgzwS3xiZ4A9Cbp9CRJeyBpGtk8Qry4rsDL1lCTruPkh3jCiXsfwm/A0GE0kIE34/iPYosCWlf8ofBloubKtttNVVFDE3cTda3b7jEZab5FLDMZicstpUwBzSQZ5koRrPkcbEoQh/10FKaKAiZ3y4g6XMoOpaGZ5C/i9PxUmVn1w8oOfq3FeSrQgE/blBsvQmHhSYW/OuMcygwcURMX+hkViy6vyQY+eTCrzibLpFTnwbw97kWEoCc2SqzBnjBHSoEnjLmCUl+E/lgO+R7+yjtva4z7k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkZSa3B0UUtZWWd3ZnUzdENQUzBsampQN1VlQ1psTFhtVkQ2QUQ4OHNGRUdz?=
 =?utf-8?B?SG92VnRpVG1ZOGZoNDJOOVVPazlJTGJIeW5BdWVDSzVQbEtHMzk0TDJubkFN?=
 =?utf-8?B?WmNWWGdOcGxhSUo1VnFaZld4QmxUR3lTYzNnMCtWL2dXcEFQZTkxeWxDVC9k?=
 =?utf-8?B?YjNoczF2N3kvVDMxOXN1VDdOUXh1eXMxWjh0NEhUM1REZnc3bnJibUtIdlNk?=
 =?utf-8?B?aElESUZVTEVoa01TdVpPYWpSWFljcWZUeU5jdVBVb3FEMDEzTlFNMG9TaTBK?=
 =?utf-8?B?NDRtRENrcWVKWFlkNW9hVGVUelUzcENOMFhXZ2ZvOU0wOWVRR0ZRZjQ5aXc3?=
 =?utf-8?B?Q1BZc2VtNURrSTdaa1F5cUxBcmZGN0FoZHNsZC85cEZESUpOdGdPdVplajRi?=
 =?utf-8?B?S0VwcmJrVXQ2MHRIckQ2VlYvRE5RVXBobFg4QjRFeEVQbWowOEdsVEl5VGdq?=
 =?utf-8?B?aXlNL2VXaTM0NGgrTjFocUtjdUROU3Rvc3VHeEtKdXo1Y0Flb243aVE3Tm5n?=
 =?utf-8?B?b3F2LzZEWnJ2RUVVcFV1SjBJcUpua1dEQ1V1U2lSYkV0NEI0K1h3emRwc3Ew?=
 =?utf-8?B?NmNrSWtZeFVMSjNWU2NzRW94RmxmZWdpTzNOSHhZb3d3QjRraEJGbXlwT0ZK?=
 =?utf-8?B?aW1UNzJVT0JwUjY0dC9YckYzRDlHblhHSmVHc1hSeGhnbklNN1R5U0Fwa2x4?=
 =?utf-8?B?RlR1SU1odVBrYXhMdkJyRHJWeWVKZ0JZTFhjNmkzYXdWYldtZ2ZjdC9LMkN2?=
 =?utf-8?B?UmlvdWtTRnlRQzZubDlCUHV3SlpRRHplSVQ3YkhmV2NCTzhSem5PbTJJYzFU?=
 =?utf-8?B?SmRKNXdiZkVtU2Q0N2NDUURiWUVEVENzaVFmeDc5anJUcSsralFwNUZRemMw?=
 =?utf-8?B?NWVLYUNSbjdWemRYb3UvU2FkY0VlRnpibUQ5SlNPQ0JreFUxUGxWV3NnUlRt?=
 =?utf-8?B?dC85L2JudjEwWXhTWjBRSTZpQ1RvVWZoS2NwYU9XcmdjS0ZNaDhJMzN6WGNU?=
 =?utf-8?B?cmFDb1E4RnFxbnNsUEdhdG5FdnN0ajFOM2FiWXcxTk9tTkwwSUFuanRRR0lR?=
 =?utf-8?B?VGwxTHFhQWhxdDYzK3RrZDMzNGw4SFpzeWtBUXZQbzAvYVVjTTBTWVF5SWJF?=
 =?utf-8?B?Vm9mSm1PT3dLVGdTMUlQenc5MER6WlRhVk42SWRyNnB3eEVtb2Z4L3p0Wmor?=
 =?utf-8?B?ZytHWDFTQ0Q5STdPZFZFOEV2bXpVVHQrRU90TmlTOFdWdGZRRWt6L1Y4djdY?=
 =?utf-8?B?SlR6dnlCSFFqOVkxSlBJeEJvVWYyM2pkSHUwV3BTQ0U3U3NDU1F1SDhRcml1?=
 =?utf-8?B?ZUtVandpN1QzZWtmRUlsT0hFL0gwZVZsYStuWHhvN3RMblF0WGd5bGZ6b29u?=
 =?utf-8?B?VlZ1c1dWTXVqenhLNWYwOGZqOHYyRlF4aCtUUGhYcEMrNHdEY2FzaWYwQVJs?=
 =?utf-8?B?NUYyTEpqVExqdFpMNXAwdXlaak96SnV1WS9laHVyQ3NENngzWnovZnM3Y1hz?=
 =?utf-8?B?VU1TclZDazBOeXRVU1c1dGlEZVVPNllhWVpvWS8yTFpsTURMMHJONGVtL2Z4?=
 =?utf-8?B?MXgvYVF0Nld0dFpWeDFiS0VzYmRtT3IwZmpIb3F0THh0Qm9OVTM4QmsySjJE?=
 =?utf-8?B?MDJlQXpNTGRLTW0xUk4ydSsrbkZJMDZuMHBXbGt3ZFZJSUoxc1lyb29Fdk4w?=
 =?utf-8?B?TTA2SUtZSm1TS045dkRXdE5KUFZmVFN2aFl5ZEFYakRyTFJHTGZxUGh3S2RL?=
 =?utf-8?B?OVFuSlhBcndFbmh5bjk4MXJlRUpUL3ZhKy9ndnlLOG5BVFRBYkVkaFk0OGRN?=
 =?utf-8?B?T0x2eFg2K1FmZlhtNDdHTE1jVk1NYjBTYjRLVzVrbldFWTlHSmJkKzVGZ1VI?=
 =?utf-8?B?Y3g5eU15aGloMXlZSmJDMGtWUktTWVUxNnUrdTRwVjg2V1grVDRna0htRGNo?=
 =?utf-8?B?azVsQjg3MC9pNjRNeE1wR1RnS3A5cVpOVmlYS2NiZHVrQytKb3QvYVUvM1Rt?=
 =?utf-8?B?ek93aVdGMnBZWHBnYU5ZL1N6bXpvUWZ4TFBMaXJxQXhDSjY2L3NNeXhBaVlG?=
 =?utf-8?B?cWlPZEdnb1c5clZpbVJxbWhwYVR0YkZ3RTgzWjArL080RGgwdCtzaEs3NHYx?=
 =?utf-8?B?SGJORFZCSXY0T1JDY0pjUUdrcndjUEk2dTNmd0RBbE1YMnBYOGljS2RKR0s1?=
 =?utf-8?B?L3ZPN3kySG9haEoxTi9GckUzeDgzQVFIT2pXa2RGQkUxV21KNm41aFhaOXhH?=
 =?utf-8?B?RWtacCtjZXBOTjg0Sk05UWs3WmFkTkVlcFNadDlYMGdWbzZUSGxBWE5sa2pD?=
 =?utf-8?B?d2FyOXlXMXNPMXBrbytHb0lJY0FKVkVWb20vdHNlWkxPRktkaVZEbnRGYy9G?=
 =?utf-8?Q?VDkdZ/OZ+PNlxlR8=3D?=
X-Exchange-RoutingPolicyChecked: YlTYpY/cse+ay3h95mUxL75ADDdhYLdVA94hQ0rrPCemXcJbo02OG5NVxOlq82maOB8PjooNQrO8reC5GDYOfKVQqbbHLwob0Y0gT0aQ32EsRRkNm9BFI0cRVTWd8YyQLCtQnj+5yWpYTA7IOHchepsYiOinROhWxdeYl4Jafci1ln1chT/fbEmHEvPpispImu2R+51Z6d1BJ+yxOtqV+HXFuhRFby+Jh4x3ZMXgkqVNQvnlx5iqrjo97DImmCJdmUKFZACxyIKjxOzMdRK4p4wC5oL6DN8Cr95ZBGfLV3UsVR1xiWo0zlootac+gy5Hjv80yF1IGlzbF3IcRicfsw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85b7b3d7-d546-44b7-3a55-08df5d112182
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:13:46.9410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BqO1HlyW3R8fVmXQwTcFKHlN/WlDs8DbYb3D0AcgZ8h332H68ShHoL89huOB/aZbUI1igMfnnlO3eQwrGdY/vZwbnp/vq4MnB7ukRH51wSE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX7XA0DtsLNB80
 Ku182FjQw4hxWM74XmkGUmp5o7eRPxHY9uvYuPug/0bSbZ2oNwYuR0O0AGObJQptil9xeAOXxKE
 VPrWkJoTNHREIJh4zH7fzC2laiSLn50=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b253f9c cx=c_pps
 a=tL1cjTdHg3x6ttwi1NwRWw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=nMPuw_jITZgf43iE_dQA:9 a=QEXdDO2ut3YA:10 a=AqYkckc_seYA:10
X-Proofpoint-ORIG-GUID: iH-_Evm9qQrdbaKn_kskfJ6JszMDV6-S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+p+zs/2Kjk2l
 oyxPxF3gcFEVLFHkdj6tO4eqv5QgoaHxBwIWZqPQ6en4tK/3drXWX7SognAj6bbPWhHt3vIG0oI
 HEZ5oDUAkHMfwfjQTteupsXWGyUxYLdPZcL0j5q8TUFOB/pYw/0sBA+xNUN6unkG3qU8zfmwqyN
 neNbzC0tcvHRcv3uzpTDCK5uE+9KIzSK3xwn7K8t0H2Euss4dA59yvhCYgeXDFGUcIcBNJ4bZR0
 36c8xy3LgwLW/8ab499nFjS2MJ0bu+K/GnbivZP183lERp/IZ8faVb+AmQ9/9IzG82eHOYu10vX
 AK7AU41LurnSqexoHDL/0zL7i//xmMPNCA5Vg8bVb4AOu1d942N5nluyFyXCAK+NiLdbiUrfja6
 5nijmEzoQZMeE1kCIYMirZMabkhuCYQda/JAUWvZcoKw0pp7Vou6DJsejDVwlxh+I0CNq/FPOy+
 CJsi8BVkeqoiwF+U0Yg==
X-Proofpoint-GUID: iH-_Evm9qQrdbaKn_kskfJ6JszMDV6-S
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:08 +0000, Mark Cave-Ayland wrote:
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> nit: the function being split is pca955x_initfn(), not pca954x_initfn().
This is fixed in v2.


ATB,

Mark.


