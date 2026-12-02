Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DB7606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=y0DXgHEp;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=YPkRhzWp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYiGz-00076S-TT; Wed, 02 Dec 2026 06:13:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xYiGy-000769-L5
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:13:16 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xYiGw-0001TW-T1
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:13:16 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26oh7v1337536; Wed, 2 Dec 2026 03:13:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=uZPoRDFH9mKMh
 /a+iCjmThXVCStEIyS05Lx/DKKCA0c=; b=y0DXgHEpwMaFWZ3wX5qNqdn4pAF5S
 8nck2e4hCcAmfeH/SEuS4Gj+6ijQT7VuUPNnpFUtJArSuxGh+qE6Wyf39s8nHnt2
 1WULgsP8AxK1PigDeA6PNClXTIGbWTmGKLfFgoMZy1zF+aXy/cUi6MDJuCzgldlh
 G1clVYoGLsKYjyHakWztyFIHfh9gdqWJTj4M/R4RoWqm9AsJkaQTQatgkGS8Pl1K
 viFAVD3LjXYWSCTwUuKEmVXiAKSNz5iBqW0SRNKayGYDgw0+xTcv6U3KF92C2Pcp
 NfZoWPFtskpgSP/LUNyXzadXjCt2X/wbd/gn4spGLPjRErjjIh2JPtgTA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023075.outbound.protection.outlook.com
 [40.107.201.75])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4j9wrjkftj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 03:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XIN3lS1jIeHOMrS35Ouea3B138I+K8NvS3/46MXeZvY2GqgpOo8NhjCevsuf6A9EXvVmE8n9yZ1Zw+pYe7Z7zfeJaAbcNVwReyPcDP2nU4F/P+sHI5HNBeV95wRX+l5cAwMIMrQBo/sDrMUug3G8WzTNoXuhNLKzvkMXnbUw8iLEgO7cJ8OBykCaXyD2nfPCzUfBY6F/NYOVf8f49diBDTgKNAGy8vwn3kCMWXupFohGYzZw77uonUjJ0YDPtxBfVe/1NN/HWAwsEn6Vk+A/u8LWO48D1gYdTA2RzzRjameUmCToS2LBSduc7LrrVWh/uLovFJVP83Rxr93ZmzUkAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZPoRDFH9mKMh/a+iCjmThXVCStEIyS05Lx/DKKCA0c=;
 b=qzn87LKqnoJH5UDnD0mvXZG7emn38o8ti/tzP3qprJSXpseaxLGeeaqoQTiosjiwcMepB3OglddC+GixJQOORQ4lG9tYh8P6vmrz/b1UzgztMuwY/79SXZl/M8Q+7Os+H95+7AJQ5seW6SdyJy+ncQrrBUirQWRScZZ1z4qz/IqAcszR7/2A91CgbyX4ErYDB7UjjFKoyG1qBURxlo1t5Bp1S+FIDbv3n32UltmdrynH/b/PvVuXsSoqjIpkpCQ32F7CoMpBcVcPBIPeIacv1V1QQh+isVh579WYF0dsJhvHR1c9+Pri9wi+NIp2z1lgB3Y2IF+1+uTbJ1nZEUwbbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uZPoRDFH9mKMh/a+iCjmThXVCStEIyS05Lx/DKKCA0c=;
 b=YPkRhzWpbfaiQNPvtGCUOZpQKSDxzPsbfrl35wsHWnHYvquuT8aR2saniXqjwFh9Kw6Tq8UpjHqZo5nK4ajHJ0tE9jF9q8oSULDXBwRk38k5z/XilDgR4+lzbjmo0hY7ICJ2/jUcaxEylcRuovkDu70nmS8USoW9biq6+4YxsT3XctOOJM3rzUTojHDrNuh6HgWvMwAuQqwEUlkM6Hi7M8meTsx3cSck4FNpp3fcN0CdwFZn0GuQ338EorffZsXBiiPRvnRTPF+4aE3cTN+iES2eTRNzGfVuVX0Qc66DXtcXeEjydpCArkCoIsXWBOwKD3BUInhil1fKV4vK6Pgr0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB8862.namprd02.prod.outlook.com (2603:10b6:a03:3fd::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:13:06 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:13:05 +0000
Message-ID: <c9bdc876-1e28-4e2a-8f02-76f37746f56a@nutanix.com>
Date: Wed, 2 Dec 2026 11:13:01 +0000
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: QEMU Developers <qemu-devel@nongnu.org>, emmanuel.blot@free.fr,
 Glenn Miles <milesg@linux.ibm.com>
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Subject: How to run the tests in tests/qtest/pca95*-test.c?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0343.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::29) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB8862:EE_
X-MS-Office365-Filtering-Correlation-Id: d48f4da0-f3dc-4f41-a31e-08df50653d0b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|18002099003|56012099006|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: oKa/HLhKNsBktiOKOdhKFZwYycrTBOPbexgchKCgyB4mbRYHJnFLz0jDe4apk8V3KiQP6aHMeYX1aE3k2I4HxXR/eePQOz52+fch3hihXS9uzDljisxPNbpmvoem05DjAmqpEuhJ+Qqe53b78wx8Bpl1jLe3rELp2857vLvO+fcoDTi1ghvzliIlaNUvWKpmxOHT5Q4VfjYf58SSgJFZFnBlMripwTqnuIPnvSZDGQ/hCG2bYk41Qu/AALk4B8U4TVa3Pb21ZLVj1z9Q0cxcLCzmXOtwHNJ5hiQ25u3/ZWZVWZIIg0tdKH3/j+hjvs3p+GSMHrTDmDkkU7c0MOiWkL+aoRHUaoGh8VbtsC0MB7NMayOUmG14xqii8Rek24dJhxgbtY+Pj+6N7EFOpwsrTnNWNd6jMPfPpkJNPmxNyPz7pWEnvz/+BBH8gcDsudbVecTnrg+UvPZ3gZmtggIJQ4hWbiOL50fLnFIl62xIivMYLjOKB8BVXm38Xmz6cmEp62dHiFxUK77YgoImFaLiXk1qDfXH7tGrmhl2X7eZX49PijNmWOUf+zwuenJ+T4/WYUlpvPqnkO89hpuQhnNxWhyBxIZn2CjeNZlv5WG2G/+L0vGWsfdQccdNGbyOPF1tPkl+bq2dtYCMjQ3Vep0jkKnBiktL9N3ABWHuPTHu0+DfX3Ly6T0Cn8e1Ut13vhLP9p+Fr6jCMFTyGWSH2d+ZssivVxQTy4YDL6agCWSoBTI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(18002099003)(56012099006)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THlFNFJzR01lbEYwNkhzSzR1aFBwRTkzb3NmWjJDcFdRa0Y5SmhRL1REaGRN?=
 =?utf-8?B?aFhnRVpuV0pieDhxcTdMU2ZSU1gvQ2U3em9FNlVlTmdkYTdzcTY0akdxajN6?=
 =?utf-8?B?WG5VZ01PUzhIMm1lbW5CSEdIVlR0N2VXL21HSlF4QlkxRFdRUHhlbWhJUWxi?=
 =?utf-8?B?U1NGMEliRXl2ZEFjTnNEVHpiVHNrVW00Nk92UW01NHViZzBSZi9NNVFhZ0R0?=
 =?utf-8?B?SjJxODlMaG8zV05QcVJmeTlodFNKNFNub0JvbjJJMHpkTHlYQnA4NUxDRlRa?=
 =?utf-8?B?UThHc2FtK2JyK1F2NHNlWGJtc3JicExVT0luc2tFQWZrM2VpMnVEWS92Rkc0?=
 =?utf-8?B?SUZuM3pIT3ZKczNCQmJOOEFzK3BwdG43ZnZMYUhJUTZpYWxiUTU4MHpNclU5?=
 =?utf-8?B?Z2tEOUZialBkWVp5K051WkQ3MUxMcHpSdUMzaElrSU4rWkpsUE1GQWJBNDdS?=
 =?utf-8?B?T1R1NlV0Z3VFeHA5djVwbXFWS2hlM0xObFRaNUJOYjNpMUxrTEQ4ZUdVei9T?=
 =?utf-8?B?aHRaVnNxM1Mwb0VGTjd5cEoxYThNQTIwaVZTTk9sMngzWVZwZWFURE1YRDFV?=
 =?utf-8?B?QW5BcTZzVGY5RnZvTEFHS0QwdnpqaDlGMS9tTkhxY3NoLzlKbWRIbk1sOFVs?=
 =?utf-8?B?U0tjeThRWmhRZjY0NU14RVJpdFM3blEyYzZnQVpVS3RGT2ZYQWM4VlhHQUth?=
 =?utf-8?B?cmNyMC9Wd0ltTkFMR1hCZTVzU2JrSStkT1BSZ1FXejdFekF0TjNxbm91ZHlh?=
 =?utf-8?B?M3I0OCt0K0xKU1UrY0kwanhuYkFMWTlSdm0zMTZ4Qm1uSWFUUEFBRzlXOGpV?=
 =?utf-8?B?QVpQQ05yb2RpOFJJZk5ac2VVWHZ3enoxMTdycWdLK0dUTThma0J2Nzl0REdv?=
 =?utf-8?B?R2xVTVBhbW4yNEQ1dXA4OU1VWEpGSVduSjlZSmxKc2xBbmlSeDJlOEhBbWlK?=
 =?utf-8?B?VFhia1NtNEIzdk54aEJzYWlrMUx2b2hmRXFVa1RSUHMyWU9XWGtJazNnQVVM?=
 =?utf-8?B?ZDFiME8yMVk0ZzlRNmdlTVdSZGJNNkE1Zld2cXVSRWNBU3Z1RDdoalpWRnpa?=
 =?utf-8?B?TXF6SGp3SVcyaDVOR1hVeDY1WmEwYWhrK0F2QjFYakdLRENpSWpxU0ZDaG8y?=
 =?utf-8?B?RGN0d3g1eWRlV2hWejhDRWZRaTJCejFUTlVXOHJCOGJzOVBJMEpzaTl1TUc0?=
 =?utf-8?B?RmFjN3pqd1JXTU9sa1g4aHdaeUtJeDd5Mm9nZlVOL3ZpWkZsemFwM0I4bmk3?=
 =?utf-8?B?RFlKWmxkQ0x2Z2l6emsyWmx0TDVJVXZacGhsMTU3MVB2L0F5SG1JclRod0pv?=
 =?utf-8?B?eUxQMnA4RTJ1TjR5MHh3VHF3Y0E4NDcyKy9nekE2N1NOR3QyNVMvV3A2dmls?=
 =?utf-8?B?clcrdG5vKzUyRVU0VnhWYmlKN2xYS2s0a01vWWRWME5ESWZoMjYwU3g0eXh2?=
 =?utf-8?B?cThMM3g0b25lemhJa3Bmb1NEbmFhQjJMV2c3ejZsUWg3RHhtaXdrQ0daR0Q5?=
 =?utf-8?B?MU5iTmRxcEkzdFk5MHBHamRMNXpjWGJiMlNnZU9SaFM4YXNNUlVkMHNwOGU0?=
 =?utf-8?B?N3VVUG4vYkJOVnpyQjhQRFc0eURnUGd4bDFVcDgvdG42T1lJdExzVDV1K2Va?=
 =?utf-8?B?R3E2eFpveEI0NkkzOXRhbS9QRnRBVnFrVmZ2UEZDbzU1WW5aUzh3Z3BQT3BN?=
 =?utf-8?B?Z0lmQ2lOREd6WlN6KzZrbWpQOFNzWXdOUThNcWZnN09xdDYzdHZFYVc4NDN3?=
 =?utf-8?B?ZXBKbXJndlluelJFNy85NXhEQmR2cm5CbldKZE1TRFljNFVjWWVvbFhLSTVo?=
 =?utf-8?B?QjdsSGhXOHZVd2M5Sm4xNVNVVGlzakxicnR2L2ZpZmxRN1RvbkpUeEhpT04v?=
 =?utf-8?B?b3pOcENxaGxNcHAzREtncytsZFBoWmt5QVY5R3JwTnZsTGhFV1dxaGZNdnZZ?=
 =?utf-8?B?KzdBc2hqb3huMnBUOVdORWpDK1gvYzJWaWMzaEFTTVoydHJ1VnRndHdnd0tJ?=
 =?utf-8?B?aWZlQmsvWmpuZVRwQm9SZ3VzbnRIR0laSnA2SUFpZkZrUmo4VE9LZitEYi9m?=
 =?utf-8?B?b1BDc21VejU0MXBwaSsvTi9hSXZvdThUbjd1K1M5UENvamNsdnQ0cUJianM4?=
 =?utf-8?B?REFtRlVpR1RpWVRXYXpPT0poQisybjNSZUVmRXU4ZC9qZndIV1hzdHBGd1pz?=
 =?utf-8?B?TmtEeis1WEx5U1JGRzZ6WG9tN3pIcW80eGVFcDY2T1BWc3l2Sy9oS0g2L3pI?=
 =?utf-8?B?U0N0K3ZrTWtUanNucVRwa29UNE1DY2tjK0M1ZTRuOG9GS05RZUltbTNiMGVV?=
 =?utf-8?B?b3FaZ2xmSUNyMG5zN3hNMExLUG5nOEFOQkJ2Q2ovempDQkJtS3NrajJYU3BW?=
 =?utf-8?Q?67RGePg7K8kTEL8Y=3D?=
X-Exchange-RoutingPolicyChecked: E5di5pZDOccvNe0AwFTJ7HGk0IxHYA8U/rUwXfALHaXfDTQ3I3gKom29HfEsRmFPU6uzk6IgBbGIxzfLMxBsycBdofjrQBW5jwB0y0AF6xTb4i9pIDB7eeEnJqs0xDojswLaKwo5xIB1T5uSezU7YcIuSSUm5Gvk1bQdIY4V5oadzhgVdT5YerFXUmBtcm/eF/zXrQtwG1Zdwyg0vQoB6koS5CDy8RbI/fRSZLcO415In9noZMYPOyDXjGDpYCFwcdzsg+kJBV19w0kxx9JZRmdPC6/NGVWLYorIq7PnKuyLXdTMRJPG4XywtBYrpWBJfZk0XuE8+qEFkoC7ry4Ptw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d48f4da0-f3dc-4f41-a31e-08df50653d0b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:13:05.8810 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L2V//IqU7X0mMXcqQmdkc5unRUUyDjLu2YuX4yAGQbHNoJSBfrsWQYqxsFJcwuFxMFltLRRZwOK5U3mRHqm+YB18hbIv0x5Ych6cAdkPxTc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB8862
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXxtbVYPZV/LGP
 rxUqHVfu+fO+jMQw6jY+4lw3NpY6zNhIr5gGBFWWQ9Tk457CSwZZFAcEbtm9CeibrHg+YC7xjS4
 rslLY0CLLciy0EfMRLPfS0IDxxCkP9bNBb1t+BQ//lbxmA4aXffE0J5pL9fzRwxpQe8pyk6srq1
 KbECbL6aknC4NTbTMRPDHP8paSC/BjNLrHCGHFOqya2vbb5C+cNf/+6tG2KI+ukJ/JnH5TUMgt4
 rF1TZous2KRFun6DKqaM+9jfoz5kDKRh3FlHDojCDDW0xsg4J/lT6/RSH0B1DktxCMORj47Qji2
 EAGS3q6eN3qyhwIU4xyqGfiMR87s1JqZG69g0rKMp9UVNpKgsX2Z/wFK5SwiEgNhnq7OmDElLh0
 SsBsXjBI+9ILKxxL4tgM6NMl3F4GisLDjRIY/vdyv+cAXfZ9xA0j9Fm0BaH1/u5Z8BXZBL45ebq
 rqLgvjBBUp21zwiCWuw==
X-Proofpoint-ORIG-GUID: oANT753pMb8kO2mOKxJ6Fnt5bP07MifQ
X-Authority-Analysis: v=2.4 cv=GIydgeNK c=1 sm=1 tr=0 ts=6b0ffd44 cx=c_pps
 a=CMChTFI+x3L+VPqXLnm0rg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=5Amo0tAs8GvsFN_9-hgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: oANT753pMb8kO2mOKxJ6Fnt5bP07MifQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXwVMYpQZX+7b7
 dTqVtj5gffvLVrd71rscumMTXo3do2mt7EjLM9kyeBy8rTV+KhsaaJ/Cahi5cr4K6mWHuLyV/NQ
 zpFX3L9V6FczWqReIvOnEGp24Euzag4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Can someone point me towards a suitable command line for running the 
above qtests for the PCA95XX devices? I've tried various combinations of 
"./run meson test" for both ppc64 and aarch64 targets but they never 
seem to get selected?


Many thanks,

Mark.


