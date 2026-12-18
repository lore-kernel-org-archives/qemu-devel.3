Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0997C606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=VA+QtLR3;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=xsW8gQx0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYZh-0001YK-TG; Fri, 18 Dec 2026 09:04:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYZC-0001S9-Gh; Fri, 18 Dec 2026 09:04:14 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYZA-00041x-KG; Fri, 18 Dec 2026 09:04:14 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgxiw2138153; Fri, 18 Dec 2026 06:03:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=+ChdPvvhJhPBatNIqNyGxonZPyUr5A5JqdTwu0pVN
 YY=; b=VA+QtLR3RBx7lMKpoCnjm60doBHijZ/3GlDkWfrHCMwjz7+SW2Vg1lFmT
 JXBppHovD1UArbcTnw6xzhC5S5mzOKajbQ8rIS+P3/ZLQfXcwICy5xmm23qrEarh
 5Rlt2ntcN5G0YyxoVsCX7yLCjDS71pofK3HFVlqc/OluWA8v+viab3EGPGgji4O+
 hN/bbam+JTGFprJbBfvymKo6pJKSeR2kn8LI/BUhVEwkHOd4+fcvOkk44DIvAEpf
 ltjkvtYwU0F9QLnOYbVk36QuxwYo1M6H2NHyZzA3E5Ei/SCltBi46bQIWsOH/ajU
 g4BOWNggRIcQij/LsM91oWLoRlZwQ==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020103.outbound.protection.outlook.com [52.101.46.103])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcuyhe-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:03:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d2S0rFDcdKe/n4vjvsqqzbEEaSO7GG6kR3BNGdHr2MZdkZj57ko4KVg6cAUH4Z6iHAk1uChvt1QWDDYQuSnibplZSuP8BGA/qpjoV7k2nGnTd713r4sJsdjFW6fBdaZuRyxil2gwEFGFRtShKojeUV0FnQXH00k2SmQgSK+PWWNEht9rPW0QEm3fx8+1omvC+lZW6SRbrBeGupSZjwfuIzI9vpHsJhBpGsMoHaG//unAeFaoWfjkrrikLe3vg3+i+w0ZMc1yyJaj2/kZgRmrHcCp2ZaA17bmmnd3d+Ct91ZMObzbX6WYp2EFor2DgPPE1ByF/Vr3+lcoTFbunbuUqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ChdPvvhJhPBatNIqNyGxonZPyUr5A5JqdTwu0pVNYY=;
 b=NDCC9A0v5snVux19Y9O3Ryg0/HDqcyhbPkBt6P5+eEm73cvIXM3xXRq8BRYyfrYg4xqQc9f90HGXL1hNk3cjUwF6Aqr0vP4Dgd907Pkz4GdKZp/YQg4rAkMNK4a/kpJUFhNKkGGR2MPFyRhr0rfYZpX+a27AdkuKjatDfwB2Cr9hosJMCnwtwH/MuBsJJBbtaLid16mqhC/pMgh6Qs5WLl0fFkt0E2mDdJ5AB1CqCJ0QUG8uHlHr2jIU/jz1AJieN4Fm1gM27e88du5n7ytM544v8B8AAXALiO6csDGdAuaTQJnXqIRWn1xsthM7ZennEAKy1Itqr4Dn1HNTrg4A7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ChdPvvhJhPBatNIqNyGxonZPyUr5A5JqdTwu0pVNYY=;
 b=xsW8gQx0OvZpRjR7f0xEeXv/WFjaGYykwFnxJcLgw0eWGUij+VjR6gEPC9b+KdPRhDU03sQEAUy14us6De4cw5BFcXjxRVBknySAgmT/50raap6iLINn9+Frf6R0ohl90wk915TIrvokbhZxWO6tpYSHMP26+I8kvLaRRs1ecPYVtL3dZeCdj/UTB9v/9P+hdO+2b/s8pYWToF+lT8yQsntXN9j9QuuB0OtjRes5yuB731XgS2YkM3J0/iv2EyjBmt7lRP1GhA/z+iJL2K5hoWQ+toQEoJPue4IAyq1HC3n4EmgkjVSfPntYM7F27NOrRKoTVzpSkGMEUl0UqUZvWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by LY0PR02MB362797.namprd02.prod.outlook.com (2603:10b6:404:210::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 14:03:49 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:03:49 +0000
Message-ID: <68a11ca5-bd26-406f-b926-95dbff3e8c2c@nutanix.com>
Date: Fri, 18 Dec 2026 14:03:44 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/27] hw/gpio/pca9552.c: merge hw_dir legacy
 functionality into pca95xx_set_pin()
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-25-mark.caveayland@nutanix.com>
 <reevu.1796840255.535721000.40792.27@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535721000.40792.27@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA2PEPF000851D1.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:108:1::885) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|LY0PR02MB362797:EE_
X-MS-Office365-Filtering-Correlation-Id: d155e1f5-6b7f-4801-f2d4-08df5d0fbd71
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 5B/T7D1K/Hs/Pqwzt69Ta+nhTMCHTMZrGmeAKahWbEjZdYTwv2K0m9YF/jLcnulUUoUCjjWNvcsviQ2wFc3fJiC5LW3QFk1fYZBXKu69yxmsh+IumoIVW4EXfUJXJoWRTpHaP0pMDJyvKXbe42qNXA1+WAhV4AGYsINN5qhEg+OImLL+Q6vKGMwTcgM3DxV/P5+qCGOXxVFugAPMOv0J6Orf/MXOALtJok0VptYDKTT0OZkCsBLvGIrp3VsDxrOQy588Vtsu0DsNKjEgzSDygzfVEXSfSis5yH7QSQldZcktKw8D8TfhTC18VwHaBOz8gwymWDFwVSzmJVPLRWvVV+t3iupNyc70v5vnWqdoMPpxDNotVUsgfEQKgazv9qNDOH3MGLm3PsLNWisRtybuj6b2PWACcYuuLG+NyhsUdxCaKZ1JdpyntAW2Y1ioAGfgvsQXvmXxf4rw6Mh+BPdxfBNh1ifbh/FdyGcaZbz2sbeAtSK25GnrlWs1TmILQCK0HP3XWslFINgtLVsCpPAKyd1/Hxrqfyida9ei5Di1swpKLZsh6gP4I+XEffUm/PTJygdG0TAnxibfo133CAO3RAdz46sgKlId9S40HrIAUyxKEL+LscsJ2nNb2+1NwrNyX0y0kChdneW5FLKFHDSXNV+LdUyZQtk5Owx8CNN5sBP46+FJzRcbpFi+GOtJti01ykA6hS0ofQxI8kIKNLeW1ooPXJyNvktVGNQJMHUIIP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bktkbWw3VlZxaUdSNmtmcDJRWGVVN3BLMmlpcWpoZUdFcDhMUTV3Mk5HdWFZ?=
 =?utf-8?B?VFo1UXhnd3cxVW45VnJoZWtFdERZNXZoYXdzOWc3K3BST2k0Q3duemxqTFo0?=
 =?utf-8?B?WlZRbVZjdFZneSs2RGFNNFI1dlR5T0N1c0hrS0tkdXRsRzdlb1gxUmcwZTdK?=
 =?utf-8?B?QmxxQ1l0dEFuakViRG5PZkFIbng3eEtaZzV0R1VrYVRaVG9FRW5HRTM2c01u?=
 =?utf-8?B?MlYxcHQvaGNNQWt6cU5HMXpPMDh3NnVnTjNnQlRldGZ2SFhpU2R2UnJvV1g1?=
 =?utf-8?B?U1dQSC93SUxhZjlYZldINlB1L1JKbFoxdWhmVWRVejlKUGwzdkcvcDMwOVRV?=
 =?utf-8?B?RXlUbUswZHNieUZQRHAySTFFVHF6WWpyV0ZIaXpnZ1d4bU5IMDV2cWh5aHl1?=
 =?utf-8?B?VmMvUVdhRk5rOG1jR3F0RUV5YU5ieEZYUUpJUmd6d3RtVzVuYXNMbTVuSlNG?=
 =?utf-8?B?Q1Y5OWdHNFExOEVZMVNadklndjFzaitnanc2SFJYcHFEQ3RvNkx3bHd6d1E2?=
 =?utf-8?B?aWliMWpWY2Y4NDBRVzJXcHJobWJJNnMrcnZPbmtxZjkwS013c29xaW80S3Bp?=
 =?utf-8?B?cW5uUjU3Vi9LeGE5bmh3eG5MYlRXRnZ3a0FYMHFUWVUvc1dpc3BqYlJxS3NL?=
 =?utf-8?B?T3c3VnhFRlF4ckpnWldBY2xVRlQ1TnI1T2lBY0g2K2sxK1pMRnZ1OGwycDVE?=
 =?utf-8?B?bVBYVkNpZ3c4a2ZJZVVzaVpyU0pya3R5TWtOdWcrZ0t2QjMrWUlHSEIxNVg2?=
 =?utf-8?B?cmZSVGpVaWw1UlhuU20vRzBaZ1ZiWWxzREJQU2VOZ0dUUFlYTUdOUkVjSHIw?=
 =?utf-8?B?L0w5Mk1NWmkzNUorTnZKTU8vOEpNMWcvVnd6YTNzSEh6QkFEd1ZjczlIdHk5?=
 =?utf-8?B?Y0FySTUzcVlqd05TZHpMTW5lcjNWQURBbUNVUFJlcG9GczZYR0pvdHovOW5h?=
 =?utf-8?B?bXlIbmlQdURuT1h1NDREYThmK1A4SmxzTTlsUlRFTmM4L3VsOVhWQjFwditr?=
 =?utf-8?B?NFVyRFRLSllCRU11OEJWZUNwNFFOL0Q4RVpObE9MUlFUc2l6dlp5V2lzQUow?=
 =?utf-8?B?aG9UM1RqYXg1QmdNSGJnMEg3VmVYMHBiYUFOS01EMWd6WWkwdjluWkJyMno4?=
 =?utf-8?B?ZTlNYitwVVllVkFqeUNpSW9UZnNuOHdkQWFUL21zK2xpemdSNjhnZFg2bE1x?=
 =?utf-8?B?WHNPaFVQSlRFejF5NytvdmRDQmIvNzZiKzNiWmtETXhsN2dhU0xqaU81cVFa?=
 =?utf-8?B?SEg1bGZpamk1QjdHQUhBMkkwS05xL3RRUkhhZ2M0UURQVmd0eU5GWnlvRy8w?=
 =?utf-8?B?SC9kMzgrT1lXbC9FYnRXVVV4NlJGYTgxRGQ3WXhrVHR3bU9nUUZ5N1I3WFZr?=
 =?utf-8?B?bU9KdkZJbERqVkh5QW5uamZUeGRGNVN2QXVxL2l2M29yRlVxQlFaTUowUHBk?=
 =?utf-8?B?OXQwQjJaLzJhckZ5YUkzVVJFZlNFRWhhZ1Y0bkJSRTBNSmkzY2o0VXY2Yktx?=
 =?utf-8?B?bEkxU05kTXJaZzJuRjZEL3NRYldaUXgrb25xaXRoWE5taXJFWmlRSDdMZ3JZ?=
 =?utf-8?B?cFFLM3A0UkRocXpZY3ZXWVYwRHl0NmhNWFhrZFVkNzZVSnNYRnRuTEFLVVho?=
 =?utf-8?B?QUFtRnFZaXRyakNPanV4Q0xQb3FsYW1kNHdWWW4xK1pxN3ZxblQ2eHd1TW5N?=
 =?utf-8?B?QkZRa0tUR0tydEFLa3BGUFVqQStPRUNjMUxLVk5oSEc5bDR1QW9wcHo1R1RD?=
 =?utf-8?B?S1UzTCtxVmlOOXU5WXROR2JaSEcvWHJuSGxKNHFQeUtHVVJ0ZXU5SzJQN2VM?=
 =?utf-8?B?ZGVVNnllNE5pSWtEem5xR0hySWVKT3dwaDhYRC9XVE4valNmdFFnTmVEV01h?=
 =?utf-8?B?Q3VnYncwQVZ5NzNJS2N0cUtVVVk0SWlJQWNsamZYSlBnMnJ4TFpKSzV2ckF0?=
 =?utf-8?B?em5VOUZDMjBoQkRLVmh1WmhpQ2tYbUpOYytSZ1BtUy9sSFdBa0tBN0t1RkdC?=
 =?utf-8?B?NW5BZXZOVXJXSXBuZUtSTVBlTlJQU0ZHTEM2TmNKTXpUZXlvNVd6bVpkelR0?=
 =?utf-8?B?Z0Z6eHAyU1lEYkkwN2NMQlQ1eXRrLzViS3VSM2xNTSt2RndVRGo5WWVaSHJa?=
 =?utf-8?B?bi9IYmkyOU5XTEx2blJpZWl4cithVkMxVGNITlZhSE1jM3JBOVZlVldtdFph?=
 =?utf-8?B?enQ0UC96SkppRXdaTnhGdTBDNjVSZC8rdzJ5RTcrQkhQVVlEK2tuZzJrMmww?=
 =?utf-8?B?QzcvVDBIclV6KzIybWtUbHFibjJyakZwVWZ3eFB0YmY5U3hZQjhCUjhsQ2FE?=
 =?utf-8?B?TmQ1aDRSNG1pK0MxMG12bUZaL21DcGN6OFp1V0FvRWhNeHVMWFYrV2lVZUxO?=
 =?utf-8?Q?+3iKZwkMq8EPKCNA=3D?=
X-Exchange-RoutingPolicyChecked: gj8ZYvKut/ELS1IHkzHwygNpLX/7FYA2s7MYeiT5uiRBIAaY3bKlTZRiwnCdkREbBzMcgduUhOMn23MdK+my3ew+CVEkCFkeS4Mm8onidVbvraYBo7uI/nVGZF/4d2WtfkSMbRe9BarsaXaUMgnt33f4Q7XWaIh1JvRAaCB6ZXjtrdZLSOkTkOcqAD62SnChtffnfSdTksF345YoOjOKiBylFXWx1BEv+UkXlEnBq7Bm8ZmesEkN1cLiLUBVSSJxwShfgtaOlFAY9b926YrqzNF6Gk55jXYH6gtU0uvO6iPO+XWMcNkfeyouD3UPHB5OfeC3Lzy1oFQ83nS5VRvSDA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d155e1f5-6b7f-4801-f2d4-08df5d0fbd71
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:03:49.6369 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cLZTJvDx+PVnT8tWjmBgpQTlGkF2UpMNtinw0cjjiR88OwFj0YJ9gIvVSupMfaEbauMi1Lh7Lpn5lLOo9B+wBI4k7LIb92UrYwMzJqdIMwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR02MB362797
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX+j1hVS/kmpmd
 O1owOnvytUIkp9gqOw2Qi5vBxIVdinG0cAMefv9YJKXMNdvJ6YhzIYWK1lLfR4Is1UZqnC7hwju
 taaP/2RFTp3BLP2oDZGC/HGADowrMdj/lgdQq5eX2acgnroN9XUd94z6Ybe/exHIBqGkvocuYyK
 WCUqlBa7P1l8BSvuSiMaM+SQp4F/h81xeRL8l3qvliBoI3b5V56N9NvcsSciGgKYS95BRWwJWgn
 nxHD6T+td3nDGvQ6j3XYYb3T0URQf2eea+fHDMqHgXjdm/+dMpBzdPolwfbh4RZmaTnw5JabJqa
 GLpvwBFKXsWb1pQD3o5Zguv7OqbcS+7xseUgiWyqJoW1i5grPyN90GjndUDbj5M1sb+CENwvin+
 wPnLiEEVlpGeGxpc0iUPn4WZBsM7pDg1xBks/hCSeVA/5Y/Z4u9Nuf04olq8zb+QRj+EXOtLSp2
 QLZ0DOrW4YYgQ821UqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX84MyNlUi28/f
 YdMjQMPodlxjuO6k2X5etOx+BSI08epsRzhq5QSbaVfxNBEU9eqKbvi9RkxSiLW+qocWx/Y1MRX
 BJCdh89/0JGTrsxrTQtQZ2kd4RPjXKU=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b253d46 cx=c_pps
 a=85R27yqqIDOPhBwKPsrjTg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=zNTIjkivlPqDEKTwF1QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: nE_HuoyCMiZTme9T6LMrzKy_d_YVr55n
X-Proofpoint-ORIG-GUID: nE_HuoyCMiZTme9T6LMrzKy_d_YVr55n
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

> On Tue, 8 Dec 2026 17:00:21 +0000, Mark Cave-Ayland wrote:
>> The PCA9554/PCA9536 devices implement a previous buggy behaviour when attempting
>> to set an output pin. Copy the logic from pca9554_set_pin() and integrate it
>> into pca95xx_set_pin() protected by the presence of a hw-dir device property.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 0e2649bf7c..67d8a9ea8d 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -582,16 +583,37 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
>>           return;
>>       }
>>   
>> -    /* Only input-configured pins can be driven by an external device. */
>> -    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
>> -    if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
>> -        qemu_log_mask(LOG_UNIMP,
>> -                      "%s: pin %d is configured as output, ignoring set\n",
>> -                      s->description, pin);
>> -        return;
>> -    }
>> +    if (!object_class_property_find(OBJECT_CLASS(k), "hw-dir") || s->hw_dir) {
> 
> I do not think calling object_class_property_find() many times at
> runtime is a good idea.

I've moved this to the realize function in v2.

>> +        /* Only input-configured pins can be driven by an external device. */
>> +        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
>> +        if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
>> +            qemu_log_mask(LOG_UNIMP,
>> +                          "%s: pin %d is configured as output, ignoring set\n",
>> +                          s->description, pin);
>> +            return;
>> +        }
>> +
>> +        pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
>> +    } else {
>> +        /* Legacy buggy PCA9554/PCA9536 behavior: force output mode and drive */
>> +        /* First, modify the output register bit */
>> +        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) +
>> +                             (pin / 8);
>> +        uint8_t val = s->regs[output_reg];
>> +        uint8_t mask = 0x1 << pin;
> 
> This seems fragile. For pin >= 8 the uint8_t mask becomes 0. It should
> be 1 << (pin % 8), like the hw-dir branch and the rest of the series
> that prepares for any pin count.

Also updated for v2.

>> +        if (state == PCA95XX_PIN_LOW) {
>> +            val &= ~(mask);
>> +        } else {
>> +            val |= mask;
>> +        }
>> +        s->regs[output_reg] = val;
> 
> The original pca9554_set_pin() went through pca9554_write(), which calls
> pca9554_update_pin_input(). That refreshes the INPUT register and raises
> gpio_out[pin] when the level changes.
> 
> Writing s->regs[] directly skips both.

This is now also fixed in v2, along with the subsequent write to the 
CONFIG register.

> The existing qtests don't catch this because pca9554-test.c never sets a
> pin over QOM.
Hmmm so it would seem that we are still lacking some test coverage :/


ATB,

Mark.


