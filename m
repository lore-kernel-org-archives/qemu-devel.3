Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB36606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=WVJcE0lK;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=TgLn6KDy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdA1h-0007ik-9i; Mon, 14 Dec 2026 12:39:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdA1P-0007fF-2G
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:39:38 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdA1L-0004I2-ON
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:39:34 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGDNPt1587834; Mon, 14 Dec 2026 09:39:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=NwxAk6/iNt+MR++BEjB6X/M9hBhxf7f+VGYHFLcvc
 dM=; b=WVJcE0lKHlITfi31+smT8BFb9eIYFbbLNjK//Fzax0OQpBoamJnCezAaR
 U0eNbxL03GHovAA8YZTCy0mLU77/yDTWvLOy/OpP3jhT0WDolsUMvRfHzLhsSe+1
 7XjkPgTDI7I7Nwbz2zDn2OAPsERrMIcYGDPtL8xNEScVrUNIVfFtT7bPkRcf4AuT
 xpA2+MsWi3MxS+xaGhqpbOWhkUaJ07Mog5q9Rz3PbrC+kvVyMHs7iAqD2+2koFwv
 jnllrKdgSbvzjZWbHsrnvvGkxAL0hPUTrpgruqcEE0ZmappGPAFu3ZEV9gzuRJm+
 BmEiwz06xCqlu3gN+PdQiOswj513A==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020073.outbound.protection.outlook.com [52.101.56.73])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6q13xgn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 09:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LUigK/nas2Fe5nYQ5mP8KaXrNb3b1zEimzf8HBTV9BW/Yd8xYHyJFcGBqASq83qOas7DYaIYYSlc7cbCfFfCl8d+gqYGiyh/y0Q63I2LeHXGBHXG/unYp0Nlexfz6lvOZujFwJ+Ue84PIdj/yThnefQ1i8PKhJGTeaWtDEBdtXax7c2WzUrzm4aGK+SmqqASmzipKIO5O0ok6S4GuFaqiz5PqQfn6PpCFJyLLu4jSEQAnJmAI9a9R9xq46GOd6AjE4hYdTyKGZ1cxxV+XD+aH7D/hYmbFpwVn19feUiVDQiYrZAyx0ytw8sI8yROHREp2Ih+ezKXN+uiSh9KWvLTHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NwxAk6/iNt+MR++BEjB6X/M9hBhxf7f+VGYHFLcvcdM=;
 b=OmH3HJJFkG662MZoW+JpRCLOKcURBv1PspOzz62y6ENdU79sUU0GKVgR301dWFO9PzEiUNGLE9WzRiuJDKte+VKgG9oT8wRi1pf8B82bKwYDGFUYKhCM+uJJ4RiU13UVCtb6+o5BDp7pHQrRgfhPwEXA7roqLx6/TfpVArCP3Q5HqkuWsSQGWHZuXtYX1CdVIZGNferO0Lk0R/EpBlG7vHDa5YStAfLb+wPqv5tUHpSn2xY2JbSX+W27NPCA76O+VQF6rGqnrT4Fd7XCia/kr9rRfU74eHZ2uyuhVMpb28PrYr3N6OJpWPxe2PaJoICCxQDzNmYHCJm8uKocQTxqWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NwxAk6/iNt+MR++BEjB6X/M9hBhxf7f+VGYHFLcvcdM=;
 b=TgLn6KDy6o7YEXmiHHIuUy1JsrWzuCVwvp0l4HtBKyMtiQXa/xzuTFFk08c90wkwUlTGLRHT1uO4pdlHLdDzzLs60o8UDKE6mQey7p7eoAPxVsZURYd6OsEvXiS5waomx9sQBtxGHoChTUIk4Md0HUq6IKNEDGCmKPFXR25nGt5SvUIJYGJ7uGaZqKWwP649DXReXVLyHqjY7X752h6zV1EqBoKdFX8Bd7LBgCIY2hPrp6+rinaxx4ic7Nf3UmMAV0CsYtrEv9rkMhxkjgYr183qu8iJKDmgEUwUCDZxqRpk70hiVmD/jd3bJck1MpBpy/94uu5Nyr3VA8FjWi67dA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by DS4PR02MB11190.namprd02.prod.outlook.com (2603:10b6:8:32a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:39:17 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:39:16 +0000
Message-ID: <7dca4695-b20c-4c60-828c-19c1ddf066fd@nutanix.com>
Date: Mon, 14 Dec 2026 17:39:13 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] vfio: fix memory leaks during realize failures
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214073316.3307800-1-clg@redhat.com>
 <20261214073316.3307800-3-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214073316.3307800-3-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0223.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::18) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|DS4PR02MB11190:EE_
X-MS-Office365-Filtering-Correlation-Id: f054083b-693f-4357-8f88-08df5a092cfb
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|56012099006|4143699003|261009223027099003|6133799003|4133799003|18002099003|22082099003|261026130827099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261026135527099003|261021130227099003|261022105027099003|261022113327099003|261022115727099003|261022075727099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: hXZ/lXHzgdQeeco9iCMCnqyorYPcu660mHosTH18pO7RksbRTQQePeAHJcHhYz34OKS9RpAWKGdEZRF/SoONE1v2qEpYIDunXh4vC8mLZjN3M3CG/EBJbOujKJ1fqLICAYM1oBYClyzQQYAMkEV19jF+chU8DBS285Mn9pCz/7D0XjICFHSVEXQnfoevK0sAk3GQXtWRDjbxgprbeScgOcr4dswop/UQatF90nnNZmWPuV/AXyh2Zyur5qoV1CMbuT9VXE0jKdzKRUYKAojhxOZx+6k87tIPfVnU2agiW++oWyLsFAufV7pxs458Bgf4LkxH5ZNngG00crjlcZyVC3CHppL5pAiYGejgrPaI3XshlYDfpLO5YyL+6W+OPby9JLbxQIn8LNwmIGqcbN7b+cFm5Tksdal/Fhbps48aV0joFijs3mnxTm2w8+AwGVxUgr/AMk5Brpz9Zd2DMXvsS+kbS/B1qXJfFNgXMthwP7LqcL7BuX8o9gYXxmkcQuC5vBnj+/95LAT9a8DbQnysnMJJ1nVZF7AQHilhSqKuZHcnwevDRjNUwY02OWTEX/zIRL22RqF9/2WRCLEg2PYe4v6ALp9ynpM7Cbqq8woUX408f1oItVXRkHyRyQFtBymP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(4143699003)(261009223027099003)(6133799003)(4133799003)(18002099003)(22082099003)(261026130827099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261026135527099003)(261021130227099003)(261022105027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ODBtZExWa1p2bkhLYlpCc0ZlS1JWL0FsWUZqUzhkcGk3QkU2b0R1dkpuL29N?=
 =?utf-8?B?M0drNkNydFVjaFFML3lHSmpQbEFHOUZqdDFPSjJ2SURSRUEyOW5yV3F2WFhR?=
 =?utf-8?B?S2tYWUREamxtRHFiZi9LZHdhWi9BRTZKcDVPMUY0SHI1NGFWb09tTUhQNVJD?=
 =?utf-8?B?cExpdlhYNEMxQlVpNGRTcjFrTjQybjhaOXJBN2R5Ui95cThDQTAvRldXUWxK?=
 =?utf-8?B?dTRSQXJrS255OVVTcTZFbXpFZVVoUndldGpGWktrU3dFd2NzYmxoWUZXWlpn?=
 =?utf-8?B?QkF4Y2o3WS81ZElDbS8vTU1CUWpySEVsdExFemlSc2tyUkdZYUVELzB6MGNs?=
 =?utf-8?B?RjVnaE9pelZvbThOeUJQUVR5L3d2bVFmZWcyaTA0ZWtqVzc1aHBYOWtEclpX?=
 =?utf-8?B?WEQvTmZ3L2ZmVWpqK1R2bkQ2ckw1bm03ZThia1BzeGpsbFo2K3FxeDB0aTRF?=
 =?utf-8?B?Vm5wRXhjNHRLUlR5bFBUNzhyei9SWnkzSVY3V2dPL2VaR0lCREhmbi83eDly?=
 =?utf-8?B?WWdXS3loZEtrOGFuQkY4Z09pQVJyZWMwUnFNbEJwcTVhMk0vVVI5cTlHblNM?=
 =?utf-8?B?eTJocVFiQnRMZEE0YmZNN3FVZG5jOHI3bnQvdTNZOG83REZyN1FqbGJuNFo2?=
 =?utf-8?B?c2VpNUNKOElRSVo0ZzNYQVhnSHBtT0M2eHdXZ21IZ1lQZjdMaytHb1d4eFpP?=
 =?utf-8?B?ME1XTXJGMHZ6d2NSbTNHelNzcXYwTmxLMU1zWVhNbCtVUk1OOU1FbGs4d3pF?=
 =?utf-8?B?ait0VElDRHRrYndLOVNTQ2hpa2hhc0pWMkROZ0VYbWh1Y3lNTDEwOU1qaUY2?=
 =?utf-8?B?ckpSVGE2ZklJbThrRThTZUdqaXpGZ3N1QnhXZGNrRmdRKzh3VzNQcnpGU3Ex?=
 =?utf-8?B?WWYyL0lUcDB0N0xkelpDTXppd3U3Vml3akJFTFMwNGVmMEhlQ0RMbk90d29C?=
 =?utf-8?B?bFBZK2d6OWtnbkdCNEZxWmxaZVdDZGFNQUxIa1NPcXJlSHQ4TW91blZIOFNj?=
 =?utf-8?B?V3VaOUhGakJyOHUzTDJGL0VJYU1Ub2N6UzlpTm5JV2FhWVZBb1BYTEFLS3hp?=
 =?utf-8?B?UjQ5bGd1UVgzU1ZlYVVKZmZUcTNSWHpUQkxzTlpuUU9VdnNuUnVDT3I4NHNN?=
 =?utf-8?B?L2FuMDRGa1cyOXN3dXJ3c201UFBkUHJoUW9nOFEwUXhYV0lrZTRYdjB2cFpv?=
 =?utf-8?B?UGhoa05BZU1ZR2hvMzdDMVpjZTJnVGRzMXorNWF6cmxsMndsVEpNRlBxWVRW?=
 =?utf-8?B?aHlidDFWRGFreHFiUDRHMUx2SEx2eWVrMG1UYUJFRGhvUjYyam5hOTd2L0xv?=
 =?utf-8?B?VElCK25veENMOHR0ZWpGUHc2NitQV0YzNk96UGFoeUNlUU84UWFxWit3ZTZv?=
 =?utf-8?B?V2s4dDdaY0pEVkZKUG1HRVgzd0x1aVRaVWhwcmR3QWxjRE9qQXVQQ0R3dGd5?=
 =?utf-8?B?Tk1tZFR5TDMxSzJvVnZYK0pCbG0vdlREWmxmdnJVZllrYjVXVGZZaldmVkRI?=
 =?utf-8?B?QmdxTU5yNUdLYUVJejlDVzJKSkxoc0NxSnorY3l2VEM5cHlUbWMxVmIyNjZ5?=
 =?utf-8?B?cm1WZEtRNHJuMHB5a2g3VzZJYTdjdkRRTmVjZnZUM0pzcFBmWWVVaURzQWxM?=
 =?utf-8?B?VGFhUFYwM1VTa2NrQ1RkOVJ6MklKRXp1ZHlVS2VrYkVGRXZaZTBHWUIxbnd4?=
 =?utf-8?B?bEpRVnZscXoza1FzeGZ1aDZGWDRGUUcwL0Vzam1vS3BoaC9DaXo2Wk10UGZu?=
 =?utf-8?B?cndYdW1heGEwTzI5MXN6Z1NwbG52SjN3M3pqVUUrUXNucDNkWm9mNFRMNjJK?=
 =?utf-8?B?VGpCWkxrcFl5Rjd4MFBOa1p3NnM1NXlucndOWEtUZ0Z1SUJOeFlEeU12NzlQ?=
 =?utf-8?B?ZDJFVlhxaVRUenFaK2xuNXRQaWQ5cE9OU2RpelBLdndnQ1ZWUWw2emlsMFFY?=
 =?utf-8?B?bFk3b2VJdmVpc2Z6SjI0QVRaampBd0Y0b2U5b2thZDF5MHJreUd6R2ZqWWJu?=
 =?utf-8?B?Q1p5VmZDeXdHelFVMFpxWHhMbHhBSXJxMWdqdEN1bVN1S3phNTNxa1Nxekxa?=
 =?utf-8?B?N3YrMVFhbFdvejcwM2ZYWUx4TmhsRnBYSXcrd0gxSEpzZnFONjErQXRWYTZN?=
 =?utf-8?B?UFNmOHhTemFzUko1bHNQKzZ4bjhkYmY3R2JrNzUyalVKZCtsZHh5QWI4cENI?=
 =?utf-8?B?RVJRY3N5WHJkZVRZTG1zM2VVcHExZXBWWm5QOTBzNlRhVmQ2NEdRRk5VQXgz?=
 =?utf-8?B?VVBrbnNCdmxoMHhDKzJlS0RHUHdhOGtxZDRvQ1E1bU9PZllRdlIrV3drVlh5?=
 =?utf-8?B?Y1VNNm1jY0lkaHQxV0k0SUpFRWprWk9WZVhBYVl1YzhvVEh1RGV2cUM5aWdU?=
 =?utf-8?Q?G1hucTkinB20CAyA=3D?=
X-Exchange-RoutingPolicyChecked: mFJoJAqQNt25PzC6Km7wRkKbMJKlSR+IOONrrpgQr1FyeK+3ynaAz9hT/dDrV+MDstwLcRS1DkC1+niheg8lF/fxuklcxT2xIW2KhBWiKVLofaw9iUPdr13ElMElkrLKFe0sjZch01X7xEo39VAxcTFir2r8G9ca6TF6qGRABbGradWenvGvLxxlBcOz0k4GOYvHKrN2ZBXMG2Aql3Sv6fdxErUJZlfBjUSc4CcOejesiIgcvfKTdc1l0OL9V75St5Y1iWSEpuu8Ew86FvNcxkbBpfh/Cr11472DDPuey8JjmSsZ5rE83mVMmLfFNlnd8k1yWJlRo0S0EJGt7Lrzrw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f054083b-693f-4357-8f88-08df5a092cfb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:39:16.7039 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cmb44VD7q9Wm0MfmJtnYSIkBedJyFse1gELoxt7eIeTGvurbkOUsbFUn44f9528ipYAeM/akG6QCF1azD1Qe7SEfSVqJZNiMIhUplgF2CtI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR02MB11190
X-Authority-Analysis: v=2.4 cv=eNKGH3p1 c=1 sm=1 tr=0 ts=6b2029c7 cx=c_pps
 a=jbJ28DYoiqYHDHWWOYDcbA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=VwQbUJbxAAAA:8 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=yKgPwh9b75YBcxdut64A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QdDMjSvH06qCPYL1imwXgu0VDsSNV52u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX1wPEgePRBjD+
 tjkSJDKRiMzOWcjlW46XI3KbO4be6MPiXfGErR/QUvJGXMtrbwYJkfqdXig3d3jgKI3hCAaz0bD
 h3hENnLeEDpXN/mFyazwyQX0XOKvNyQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX+P6r3Z02vWU7
 MO+F2MbPONNQhKkX0NZOPcvyP47JASDvctGnm3mkU2G9T1dJJI54WpoCpdqE+nCv1oEuYi6QRJE
 dGUNUtQzdXPePMBIEIMZ11rtbCR21rplt99JMnRCop78vSf3numQSfVcYMxXGD2IFReBIyzuNsV
 zd/28hAbDSR/h0+5eHv2One6+d4H2cDSD6ottIgOnbjJB1seelTEAw522r5tv5RFZF4KQlt36bI
 OBJIdm2GjjQyPgWN+bGlZocpLN2TZELyffxtrkhmnq0iZW+fbq9AMURA4dN4KruLXpyolZc0FSu
 DBhOhJDD0YINuR4tni02i2A6kAIv5l0YkD3Bh3w1UcSdG2+r4eqN8b8/U6XXwsmcOTPHXIqE7h0
 2l3FwmxRiU7/c/7QYJZUG381DyY0nw==
X-Proofpoint-GUID: QdDMjSvH06qCPYL1imwXgu0VDsSNV52u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

On 14/12/2026 07:33, Cédric Le Goater wrote:

> From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> Both VFIOBAR and VFIORegion allocate a new MemoryRegion for use with the owner
> being the vfio-pci device itself. In the normal case where the vfio-pci device
> is finalized, the refcount on these MemoryRegions is decremented as normal
> causing them to be removed.
> 
> Unfortunately this doesn't work if the vfio-pci device realize() function
> itself fails: in this case the vfio-pci device is never finalized leaving
> these MemoryRegions still allocated when the QEMU process terminates.
> 
> Ensure that these MemoryRegions are always removed by manually unparenting
> them in the corresponding vfio_bars_finalize() and vfio_region_finalize()
> functions.
> 
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> Link: https://urldefense.proofpoint.com/v2/url?u=https-3A__lore.kernel.org_qemu-2Ddevel_20261112094802.2904005-2D1-2Dmark.caveayland-40nutanix.com&d=DwIDaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=Jj9WRkp2iJy4o3hrzWXks9e8SJn4gjzWQSNF-kPgCWoxdBPoA3RTzICgDZl-bbZI&s=u736BViGxBzxEAdx8zfbVC_uOQe1NT0yUWheSOrJH28&e=
> [ clg: also unparent region->mmaps[i].mem as in vfio_subregion_unmap() ]
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.c    | 1 +
>   hw/vfio/region.c | 2 ++
>   2 files changed, 3 insertions(+)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 182d875baa71..c7795fb02f0d 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -419,6 +419,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>           vfio_region_finalize(&bar->region);
>           if (bar->mr) {
>               assert(bar->size);
> +            object_unparent(OBJECT(bar->mr));
>               g_free(bar->mr);
>               bar->mr = NULL;
>           }
> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
> index 8de26f3d9b59..93ea3b11fe1d 100644
> --- a/hw/vfio/region.c
> +++ b/hw/vfio/region.c
> @@ -519,10 +519,12 @@ void vfio_region_finalize(VFIORegion *region)
>   
>       for (i = 0; i < region->nr_mmaps; i++) {
>           if (region->mmaps[i].mmap) {
> +            object_unparent(OBJECT(&region->mmaps[i].mem));
>               munmap(region->mmaps[i].mmap, region->mmaps[i].size);
>           }
>       }
>   
> +    object_unparent(OBJECT(region->mem));
>       g_free(region->mem);
>       g_free(region->mmaps);

LGTM - thanks for updating the patch. Out of curiosity what is your test 
case for vfio subregions?

Regardless:

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


