Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FAD606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=TQFz6DAk;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=qDuskA0G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd950-0003gz-0g; Mon, 14 Dec 2026 11:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd94u-0003g2-Dj
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:39:08 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd94s-00017Q-Ew
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:39:08 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGDNJT1587835; Mon, 14 Dec 2026 08:39:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=h1XV1QnGpnZJ//IUad7JuAkdQUnNuQxG/XGWfgGV1
 TE=; b=TQFz6DAkk3RQKSHsLx2cBilOVKWyXJ1kQPp2D9vTjAcA2HZIVTwlodnO6
 eIG6cKw1HskP6U+v63QYGxheB0zh1PZWwNI9TNoIkXL2yybLZmGmpZPFeo5NW1Ae
 txlC/IZu9daVaxScoyD/Pd3j4z5BtwOPE5N9LE6ASroEoRUem2hYJ0UnlC+jOKAK
 7dP6bEUHtmmPdKVhcL4tU5Lcj6C/amIYnNQ7F7KlXFHexr5Q2xBNoguYd423WaBz
 JL7g8jP28dubK+JMPUyvgBN3MkzLtirvSStuti/1zXGtv2C0DeB7JvzA4r2Nxkih
 GmH8FnPc8FM8kZCjtIoXo2w8nMrJg==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022142.outbound.protection.outlook.com
 [40.107.200.142])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6q13st5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:39:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UECXLE/aaSRp/WuyJzCy3TDoYzmeW0xe8QM2bDiWRMMuyiTh+97m32N6q8wzCt5gSM32euXU46E99um46Gylp2CvYcjJi+zh3aghkhbHjCcbbJZzojkR0c5Ode88FWsGraR9Q5/VnwFEw9iz5lL8dalzLIzOGizW/IpBv6eRh6s8HvStcXBH15x6KcWwze2vjfCvDub4OXDGwLpzU64S+blu551ovqpKILhjdYiqZ+7kZlvfcIH1e/3kwPUf8OzzamHQmJOR8UEUlki414ZALojkOdnGjy9JryG+VPEXXS0eaO5ipSaeNr9IQH/RL0yeFFVheBEHZv0GeD5SrWWFpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1XV1QnGpnZJ//IUad7JuAkdQUnNuQxG/XGWfgGV1TE=;
 b=BzjgMCGrJfgtBMDoga99JaOkQyMODHzJiBXwyfdpLZHL12kcDmZhKPcAcBN6CG6Nm405lLEtN3siJK2RD5loJVUq8TT1v9IAxQvC3hxXx30/B2N7JeaFRDC949zrU8BL4IsId4a3egMX/fx4dTPFEIACk4es9nSf3lMCOuSFsvUomQANZLCn6rhnKhc7v+mDxAt+scvMvinpLosLnwBiuGDzw6LhCEXvA0ehFkOntuntVY0lWJBvq1CH728pZh50Ie0IUWocj3+Wj1JIIcMhjxbWUaRkQmYSvE6hrXCtS1xhkB34FwRNuuRjMUXkQ/9RO9YEkfvoheRL8IN50t4kww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1XV1QnGpnZJ//IUad7JuAkdQUnNuQxG/XGWfgGV1TE=;
 b=qDuskA0GnlKnv26VNTKdHgGJ9LbFICBlUqN/J50GdaonIOakU8axq6kYP3ubO7zEnXn9B0QOHfeBQoxaL3Y52xsPddQSF8YH2f9+1Yia3S2/PGOm8/WGVTzeH2PKCLwpDSwvAvKP/JZVnXj7u35tgD5fm8ZX2a22PzWagQJwhCfheQIUhf8PNI4wnt8uHm8p6nAr1KKHTBgysZ3f4t7g13hpCd/We4gaNNYrIHuLoBwxahvrGztEik9qim+VC/TlCxt/NDslO3S8iE/CAC5WFo20qCHYE6QXBjDq17RUD1auMLmLroxBfYDNOJ2m28ow83qeIZEtjDkl0Q64R6EGHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by CC6PR02MB560386.namprd02.prod.outlook.com (2603:10b6:170:203::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:38:56 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:38:55 +0000
Message-ID: <0af21865-fae9-4ad0-92f3-d740d45531e9@nutanix.com>
Date: Mon, 14 Dec 2026 16:38:51 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 3/8] vfio/pci: Replace deprecated g_memdup()
 with g_memdup2()
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-4-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-4-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0096.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bc::14) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|CC6PR02MB560386:EE_
X-MS-Office365-Filtering-Correlation-Id: e910dd6a-87ee-4ea8-3e8f-08df5a00be6d
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NWK9ZTfj8QcKvY2PVyy0H+H5GWbFZuSOjuIBryQM4FhGQU1CiJjZGv72qZzN2DNV5wSYE6SrRyux/tA1/zi4s90rNj9A4TLKIwTLiuVgY8TvdWOU89Io+6rxLyUs0cpfOZ6M+Uej/BuWzxQPuzrPkeRwrXekbyIdUn//QccXYTZXVSgb0aBctwK4347LidFiThCnHi2RJtaB6whhfa6Ead1pAcYg2aWeWPtIaaZ7UUEJAl2PSxRO1QQtk49fRAvr6N29S7gUFK6Wa5hyPYiKB0z2ZyOcqJ1hYE/8PcDnsTcFV4NKxMpKKgLcPs/RH84JuEVjnrbQNTC8qgmayL3PQOx6E8eA7l2m2SheyZ74ENA/XuPPhzHS5qpAPolrkA9H5UzZ/Jsy8xUpAzwF3uaD1DiAcHD83Yjp0vjJlGyFF7GWpguy63ALYcXFnnPvNk7Kkvefvbstnn8O2qdIq5yC35i6YctUM394KFSh6LWw2HZQbv7FcP6Eql3S5lyGWA18A0r8U3Kxq8JXU+BC+rpFZnCKeEyW5gUoDUJ8eRDovHdBP9rP2URVZRX+9VMFvsRrTYldNsIREvtuQB4aMp9XfEFi4HWTO7ZejfHlATRy3xPYSrYrkPhunD6XnXIZT8y455Jalbd3ITZeV4IXviMZnA18p6scqxMhDPLIwIkSezE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHA2Vy8yc1VDT0hLaFVXS2NDQ25sYjBvOXRla0VpeUs0aVN2aHh5R1ZWWVNG?=
 =?utf-8?B?YWpPVEtqVnIwdVlyZ3g2WmxaaUEwUGUydk94ZVZzcHFwczJyL3ZPV283SFpw?=
 =?utf-8?B?NzdYU0hXZDd2Zkt0QzJpL1VseXlMeHZNSGhNL3VEYUpzNlZHUS9kaWR5cXh2?=
 =?utf-8?B?cU0vNzMyektxeHJHNXVOWlZWZHhPQVAwUk1lRVk0WEh6eXNFN2JFV0tHUjJn?=
 =?utf-8?B?ZzJDS2dmamxwbTM4Y3NMRGZneStPYzkwSTRFOGZ3dlROUWJpeDEva2tQQzBm?=
 =?utf-8?B?QmZBWEZQMkRheEJpWTFXQ1prcHRqVCt5RUg1T1I2UFNSa3R4ZlUzU3cyMU9E?=
 =?utf-8?B?R3RabEd2VUJsNnFOcURQTXp6eW03aEtERUI0QW53S3J1SXdvYWZZTzV5Zk54?=
 =?utf-8?B?SDFRQUxUOE9MSVpWY1R5OThJaCtJRlo2LzdFbFNkSDFKVkpNUlBRbU5kYlVF?=
 =?utf-8?B?dy9vcVlxRkZ1V1o0UDBKRm9qME9Ta2hNL00zQ21pS2gxVVVqOXA0Y01LUlN4?=
 =?utf-8?B?bXlIWVc4eFBaTVZRN0xDOWFhcHpjWCtjQ2RhODdrcmZnU2NvbFcrUEtheE1P?=
 =?utf-8?B?UTRNWVZhWTRlVGRxK08vY3JMQTJieGVFUnhVM3lib0lNRGtHOUxib1JPVFpC?=
 =?utf-8?B?V2x5THo3bWt4djI1dUFlTlZkb1FOTG10UE03Q1dZTGxrQ1RHU21FN09SVXN0?=
 =?utf-8?B?TDcreUFDeHZlck9FRHc5WjBrMnU5aWtSVjJCakRITEVXd1RDemsvTW5pYkdv?=
 =?utf-8?B?YkdmVmxTWndUbUs1Ukd1RmJScTMyZXNUUXZrOWo5Qm1IakVTQVo4YllFcGp0?=
 =?utf-8?B?dktlaGduUVoxeFJqR2pxTGhJMldxYktjblloNlBYNzhRaHA3ZmgxRWEyMW84?=
 =?utf-8?B?cTdUc3FQVzZDQlFxK01xMi9FVWEwQy9sNFB5V2VxbXJPWGpJYThOQ2VpQVVC?=
 =?utf-8?B?T3l1MTBmUndMR1N1cVBBZ2VjRzBNMVBtU2tLYmQrMWJnY2s2YjU1NG80NWxQ?=
 =?utf-8?B?cjFSSC84V25UNXpOaEk1b0p4SjkyS2kzNDJUMVBheWlRL1hkSkVzcnV1UVIr?=
 =?utf-8?B?Nkc5bTVramhKdnNTMlc4U3cxSmNGUXlqbnBIWUdyUktDTVdFUmNCbFFZN0Ux?=
 =?utf-8?B?aWlqYWRrS2EwVG5KK3drRHVncFdaeXN3Ty9IRlBKeVlGN3E1MUpnSmNHVFdC?=
 =?utf-8?B?aDU0VzRGL0FsRkJWU1dZUHlpS2JDYmd2SVpzbXVJQnU5QWZpZjVBRWtBQVg0?=
 =?utf-8?B?K2VjczlzVVRIUkduSDBJMVMwMmltVmUwdXJOSDhVZVAyU2JnSlJpUjlrd1cz?=
 =?utf-8?B?MXVCWm5qRkFMWUlVYWpZRUgyNmNwM1VqZHhZeTEwbWh0NVBwQkFjdXVGNmVu?=
 =?utf-8?B?T2p3RC9SaUk1dHE3cGRDVHpTWGdTNjJST3I1dWhpdGxETW41M0N4OXE2a3hO?=
 =?utf-8?B?ejVFblg1ay9QWElvRWFCNzhLdWw4RXRlZ2pVMXNMNUFSV0FEcERIaXlPZHAy?=
 =?utf-8?B?eGY1Z3l3Mkxac0gxd1VVc0xTZGtJUDNvRFkrYWZWTW95VjI0OUxiNnA5QTZl?=
 =?utf-8?B?YXk4ejdNM2NNTXA4ZkFzY2JSZjNrVFYxUWRxNjdYMzBndjZjVytqM0pmSGtJ?=
 =?utf-8?B?TFNKdHBQb1BJWVViaUhmdHBVaUs4L2NyYkxvUlIvTDMrOCtSRjQwQzJDVlRx?=
 =?utf-8?B?djdZNXdXczlsUVIxUk5XRk80TGo1R0VrNzF6YjFERlEvSGU2cnJNcndzeVBE?=
 =?utf-8?B?VndHbkJFbE5RUlpPNEcra1FmOGo0ODJsS0w2MExiamowYkZ2SHBUZW12VlRB?=
 =?utf-8?B?WnMwaFZZUzF4dVFKVThJV1ZJakpUVlNaeHNuSVV1TGJmTkNNLzdpNUV0eDQ3?=
 =?utf-8?B?dEF2RmtzTENqK2s0dUp2aVVvVnQrODd0QXorTGNoYVBESWtBWGo1bVgrU2Za?=
 =?utf-8?B?R3RnbVFyYW0rOENvNm5LRE90Sk1hQWlDbkdqa3VZdFVzN2pYL1VTaWUyQkVF?=
 =?utf-8?B?WDYvS2FUa1Z2RjNEOHNRcUhqWllEMUhlc3k4ZE1pdEcvRENMTEVmWCtPVmE3?=
 =?utf-8?B?Uml2bDVERTY4bmZvS2ErNTZvQ1dtVTBuZklvdVRocDhheEs3eXZqU213VE5Z?=
 =?utf-8?B?Mm9Zd3ovM2xId0RocUs5enRRMk54RXYxZW9tQ0M5ZlBGL0g2MUQzTXVNcTFU?=
 =?utf-8?B?dGh6UFV1NVlUazhZR1lmcUprWitnUmo3S0dqTVdxaXg3U0FlWFF0dUxXRnZL?=
 =?utf-8?B?TmZEWlFwTk4ydDRqZThHSFhuRGNIQmdWbHpkUytsQmRyT05OZ0tUN0F3TlRK?=
 =?utf-8?B?T0wzN1pucURPcTE2bDh6eFQzb25IOVZsSUw4V21vK3BiaFhpdTYzZ2FCREZ6?=
 =?utf-8?Q?xIUJhKDgXhWCzigk=3D?=
X-Exchange-RoutingPolicyChecked: Ek2kQXu3Ung6HFxYZGLo5RWN/tLvjD+zT79v8D14NNu0q4PSQ/jxmrDo2XI/K25QdM4/temiDFbtDM4MaUIEP0LGYyOwZSJbsYpy+EmH8qCpoHGN8YkqOsDDfvMOWO+fFrU8oxpHsHKaWrWiJ50hc+6qzDN/RQp/0wdPcyXAHdYdMuqBODLiDkagmXC+dE1sc29NDbWhnvJl///BRUstMjR2RMufzp1VBIybZiKkUOtdz+Y8oyLsizKQUkWAsxAVrAhhdEDnvKM3Wz6kycgUZ/dVlSUz2UrmflG382XtXEhwhnvftFT41rmvX88xCPfrltmFcNi5BqtGv/7hUK028A==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e910dd6a-87ee-4ea8-3e8f-08df5a00be6d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:38:55.3729 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GahiDnCdwMQ99XlK+oFbKFym6I414MeBiH2G8a5rfILE+E1aXVcVEMgYqAxmLgYU3kevf/gIdOzRY6KC+/87PY28AdrYVevx1t4D5ur91CA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR02MB560386
X-Authority-Analysis: v=2.4 cv=eNKGH3p1 c=1 sm=1 tr=0 ts=6b201ba8 cx=c_pps
 a=ZYZ/Q8NX4HZ9jJqYi7XSpw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=Z_X5gE3G99sHRyFUOWUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: APtbB2tGW5i_E13f8e6C2kau-w36D9ql
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX29/idGXuIxdN
 pqEFvdnthzazkG/fle3YNnhivBxfoXgZdrE3uallICtLuiu80cUFLq41kmJdfDoeHrX+A9BalHd
 tfzxKEg6vJBsf0Cw5dkqhibceYrE5fA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX8n6pPR8k3tel
 UB5Dj3yZ4at9EtqWEUZDmXXbi6tdDmskjFPlhuyxVdxu1ybX+s2Ee02hZ6RsGQDeN+CJSBJVydB
 Tx98AGhneJL4uLNUuWwNzya+yPlz4/1IOAjBRjqqaMqeBI+R5u+NFe/WQxU1JEgqiHZtRdnx76Q
 A6RpeA7hmKrpVAHlRMfDOdN+BtQpaj1ZaH+CSURbYnS8aI3Sy2okg/tOatsU5mM411/M3be7thz
 sVaWCwzhmuJg3ZApBje3/f06MCcCQ1r3CJpir0HKu05aKwrkwPIDge+cuufMZhTS/cC1NguDWQm
 jN3VrNdNEuhiQNePkoJyJKHCYhgx0PoAkldVJxgzlH/0pl9Xy2q6dK5eNSVeCdqfRwA5FFg8TQ5
 8UADR+fO1kd4lAlaTQv/IVc1+yvNrtkvdOvlVBrfeWeN+KOoka6trM/tae8kRrujcKjat0UGpO3
 04vDKb0PNvK6kKUyRvw==
X-Proofpoint-GUID: APtbB2tGW5i_E13f8e6C2kau-w36D9ql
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

On 14/12/2026 07:25, Cédric Le Goater wrote:

> g_memdup() is deprecated since GLib 2.68. Use g_memdup2() instead.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index e13ea6d62efd..113072c3cb60 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1225,7 +1225,7 @@ static void vfio_add_ext_cap(VFIOPCIDevice *vdev, bool ats_needed)
>        * physical device, we cache the config space to avoid overwriting
>        * the original config space when we parse the extended capabilities.
>        */
> -    config = g_memdup(pdev->config, vdev->config_size);
> +    config = g_memdup2(pdev->config, vdev->config_size);
>   
>       /*
>        * Extended capabilities are chained with each pointing to the next, so we

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


