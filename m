Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98AB606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=BmENuH0T;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=k2atgc3m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYrA-000513-LM; Fri, 18 Dec 2026 09:22:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYqM-0004rz-M2; Fri, 18 Dec 2026 09:22:00 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYqG-0007eI-PN; Fri, 18 Dec 2026 09:21:54 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfhOS2132863; Fri, 18 Dec 2026 06:21:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=izn9cImvF7oAu4v7FIlux8kid2u0arwRtM7HkKocM
 pQ=; b=BmENuH0TCNatv1MjV4FimFJi2bdrQQjn7qDT3NYJtaGDmnRahSdia9iou
 KZdXNpCwVngcUEJ2MmxI4I756vuN8qelPlxIP5hL4v7+A/yU1RcSJdNqEqyo3+/5
 0fLxuODUDhZ+MRDdanl5Ctb8K2ZDAnUs04UVVsIv4nrT67vUN3hf1H/HlWYzEtcC
 onxwf64/dqi6I2cvikXJrdTHzLVoGSiLzRwLkpXJY3CfTO98DhG9fLH8H15zuohP
 FY+ZsQj26fnhD4bPWNw0GJiW4d2HtZxzTTzVkzPy23abD1G4RN7Cn+M9d2s2MAhV
 NoblWcNEW0pYiOkaGCU68mXFPP2hg==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11021079.outbound.protection.outlook.com [52.101.52.79])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcv0qj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:21:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ojbD31OqvKYvnCezdpzSDk+TD7ADZNy/a65jmRQhZvEreg2g8cJwFsNc4Pm494HLJGhviepJIrqPCsxKOyBlteYVdqupTCkUmiy1j89b62GVlNPyNnBmempKuk9RdU/7b/lIVKvQyzhxfiHwXtSA7xrrUJNSNTJW+ZR+qYq6hWvbV5huS4F5hqScF1cHH53k8BWhEx2FedTa3FJgxBu26g7cNBY4P+zaZ9AYMMzXKHOwR2whYFCmjCmNAwag9QCmbb4ZLd9nHCp2oD2h7oVQCDXx0nc4SsMcbGBP58X96kFP64ktbFRypVwTdEzWmgwNZVNoHUIKlUCb1ImaOo+ohQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izn9cImvF7oAu4v7FIlux8kid2u0arwRtM7HkKocMpQ=;
 b=S2cK4caRt1LiDJn8eE3deo96Aex1qWFSDB4QCIrVo2jmzD58KcniQGZFlQnWBHFYhShceqpDUpLmVa1IahOmXjLowhwicXMKQnaCBtMF9KCSPi67Y/Kj7KN6EoyFFx3iJ6SnKiA0Unj5JxKbzY2nOjIvTOqE+TMmBSdBhY3yktrZN8P1GW41BTCaRWT83U8fdo8jkcYNwn2+jIISNZ0szvdcWuAQWK2ICzbdFyDWvEHc56DcqrOYzL0N+omEYdtNT0Ji1QvKwMQ7Px3jIw2OYq+Wosm6RnaoLCbiezZ+rKLp3/0MNiO75du1u+Huen9ZTQutykFDos+Wy/dw/ZH3ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=izn9cImvF7oAu4v7FIlux8kid2u0arwRtM7HkKocMpQ=;
 b=k2atgc3mdO1lDMRslt70MYrNnDTgFlhWVjb4QAEaB7o8vgdo4f5ikF6bj83h0ORDCMgv8Q7KrBbdswQ/APKwuSp0j8u67Z1tTdksuphUB+SCKvqbLvdUYtPij7lCQuuxyLoDOgMG6VI9WOzltoXlXnk14zvtmQ0xipDGld95ygLKCnoYPq/m0imLsMrSM/2arXUsfDZMdrC7J3SCepXMhgjAJFMNp03ulRVFiR19PWeb8lXDpV4nIXoe1eepL4j4hr8yaqAvv2EyZFgwsrhlbNXgLV1TCwdnS3FRtJfbKnV9KKJmdth5kZ3kLyJmF33GvGW3I498k+DVBKSkfd2GrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ2PR02MB10121.namprd02.prod.outlook.com (2603:10b6:a03:558::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 14:21:26 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:21:26 +0000
Message-ID: <d456f60d-9391-4c9a-89e5-a2f82ecaf852@nutanix.com>
Date: Fri, 18 Dec 2026 14:21:21 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/27] hw/gpio/pca9552.c: move LED chip autoincrement
 warning to pca955x_autoinc()
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-5-mark.caveayland@nutanix.com>
 <reevu.1796840255.533986000.40792.17@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.533986000.40792.17@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0013.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2d3::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ2PR02MB10121:EE_
X-MS-Office365-Filtering-Correlation-Id: b8d8e6bc-f526-4550-f8ba-08df5d12338d
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|22082099003|18002099003|261026121527099003|10067099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: jpF50Q92X0aOvGzp2LXjyCe9UHZ+EwHi4YdqCjnGlUZFNztsfYnR/UEynJh8GQOu7t+r8dI8CIDoQe0jkQltuNlVuczaRhvAGMcUbDWfitrOESXLdTo74a4sEACUqiSnqU2YtDmIv0/BcCVOVewaZPbjjFjmt60xAn1+1RsdW2hlfzURZcIXHRqXNIYP4YIWvimdez0Clbchj2nuBRuivOiRKIQsJtACNOkjpFcaVlpX9ciOnFnNt8BoMg6cYK3fILAosKOpCHLqtnnPNGsvdlsuU0n9Q9AHvv7UWJnfeUdMLEc+t4be+Vy1KTEdyolvTk7W0GDOfpJ5hSTJQS7Ztplnx1JKhpsfCQdRTWqwtUhAUy3sFX17ZOLcOCPy64Aq/ArZqyBy0gYbkf2U4FgoKIGuOuksEgibwoSV9R6+/J8Mot3QLVBO/LG8lT0toAaulZB1zhba63l/l5HjJQQQFDOuPylfjwqW0/xuM0DHJCMhwRTR35FxW6+lIHUhG5GpJatrjrfqGVD0xJAQV8Q5zSNks2mL09mAq75F2O9VVxZNTlPFzCw2ndBEBAWOlju5XZZY9dPEiyrKEvTnG+bfTrvDp/bjlczUgEoECJFB04VZSP1bsgtc2hZksV6wGnBQL+ARfHmAz9630ksdbK2pdmanxS9G8X8WwlPzQyM5B9Au81z1tw/L9ZhtcPnJbNhLKRhqzOLSyttW3xU0+bujfY/szjUoXoiEQJS5J17IP08=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261026121527099003)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmwwNmlIRUU3NTBUeXZyU1l6eW0vSUdyTjVOZGt0c0pSMktDd2dPajFZMnRi?=
 =?utf-8?B?NFFDeFNqOTZ3alcvL0FKNFlCR0xkSFYyU1BmVGc2Y2E3SHAxNUJXL1YyZUNH?=
 =?utf-8?B?TU5DQlVTcUM2QUJlSmVMTmU1TWg1V1dKcnpDLzRGRm5jUXlBNnVtV2IzaFJK?=
 =?utf-8?B?VzY1SEVaWGlrYVpiT1NydUwwR1dZZENjbVI5dGJoWUFYYWZHcVFhVzR2SFdG?=
 =?utf-8?B?OTZXVFJHQzJZZDFRMzNlRXpDWDR0cWtNY2Rxa3dWUCthVmRGL0YxNzhLdWpn?=
 =?utf-8?B?VVFWRU1sTWFSb29LcHNYbHowcHhrQktUTk1UM052U1ZWdWt2ZzRBNVF3b3U1?=
 =?utf-8?B?SlJ3RHk0eHVVcENENTlNNDlSVGtLdzdRdFVrb0N6UUphek9BT256MjloV0J1?=
 =?utf-8?B?NE9VRlBwMDM2QzF1VVhrQXoxS2I0U2pKWXF2WC81dHRCRkN3NkN2Wkh5S2l3?=
 =?utf-8?B?d3pGUnVaNmxlRjk2S0o1eURpOXgwb1ZzaGUrUzR5RVhGaDRBUWZ5VnBTVklI?=
 =?utf-8?B?d0NkcFpuWnJRR2RoVUxTUFptamYvS0ZDUXJSOVU4SjVTTVZ1YkRJc0Q5QjI2?=
 =?utf-8?B?eW9ZamV4V0tlbHVET1ptMXVBU2o5enpRemorVFM4YVd3ZWhHZHYxT1VDdkNE?=
 =?utf-8?B?TDIrelByZ0hVaVRudjNrVitja0E5LzJINkhIYlZISFhRNGkxQXJXR05Vc2lI?=
 =?utf-8?B?aWRFc3BvemUzYWx2ZWF0a2N0Zm9vWEpaOExzS2k3MjY2QXBDaTZ3N2VOaERD?=
 =?utf-8?B?aU9oV0w5SklYc3RROWU3dlZaUisrMHZTa3JoWFUvblFMa2RlWGhMdFFMeUJw?=
 =?utf-8?B?RnErcGdIMEtudFBMRUJQdDFsNVdzL3M4WjdPSjJ3YjBjQW11MG84ZzI4SktG?=
 =?utf-8?B?dE1HbzAvNFZxbGl0cFVrZ2ZQRXk2cW9EaTlCM05kYkFvMCs3SXZnbnRGaGVM?=
 =?utf-8?B?OUpJMk51YU9BOWVMZ2I1YXd1aWxuNHoveDkxR0RxcGFLK2xWeU1YbWtLQ0lU?=
 =?utf-8?B?LzhoaEhzbFpyWUZ0MktIN0Zqc2tPSEdhTWRtWXBiRURMZ1ErbWhFM0dqSXA0?=
 =?utf-8?B?M2l5cU5BaitYSDZzVldnOCtDTXBraDhaOHRqdGhYNU5mYVRhOHQyZjBwV1ow?=
 =?utf-8?B?WWxnVFVUVmVXZElPZDhYNHlhUXAwTjN4R3haTzQ3RVcxekFQeVRWd21hcWlv?=
 =?utf-8?B?dW5GVmxCNHVzOUU1bFR6RkNnMjJUajhwT2VuRGxtVVI2bjhCeFIwa1lSOXBQ?=
 =?utf-8?B?d2hrMXNqa2pISVRqWTc2Mm9pUXFrZDBscTFsQUxWeENvc0F1Rm0xaHowb0dG?=
 =?utf-8?B?N3Z5dFRWNEFud3ZkOUZhcHU1b2FkQzM3cW1IUXdob3V4eWI0NjU2c0h0TGVr?=
 =?utf-8?B?TEdqUmt4RHVqTkhud1VoN21ZdWFQcGhSblNmVWZVMTN6eldXcHdIYkVNSkRN?=
 =?utf-8?B?bnJPdUtxOFhPcUI0SHZMQzFJZzdoaU1FQlZQZ2VIRTBMekhLd0hZSC9NRWM2?=
 =?utf-8?B?dEQ2MGYvTjFzLytseHc3am5RdlFSMmh4bjhXMHRZV2prV1NNZXZxaVkzLzB3?=
 =?utf-8?B?dXRtYUZpbW8zZk1wcFlwWStReEJrcXVxdXlaUHZLakZOWFp2bHZ4bzNPK0Fw?=
 =?utf-8?B?cnYzN0NJNWtxWkdnbEkrUXFiR3lVeHkvTlcrMzlBTUZxVGM5b0RaZnBscEJV?=
 =?utf-8?B?cVlpbmUyRnNmSGFmZU5hN004SC9rVi9TQnp1UWJFbk1yR3FGVlZLS2ZBZ09m?=
 =?utf-8?B?TTk2NytPUW5lcjY5dDJ5MlhGRWJlUXpRaXkvQk1FcitXTXdibGNhcEllbVhP?=
 =?utf-8?B?ZzBkeXpBWHRTVFZlbXZ6Q0plUHdjOTFFMG5sYmR5eEVDcEJDVm9HWWdUY1V3?=
 =?utf-8?B?ZGJnV1BNS1VvNjUxOGh1TVZuNHJEc0x4QWJhWGZCaWdiUG9wSHV2RVVwdEZm?=
 =?utf-8?B?TGVrL0t1MENTblBISGwzdFRYbzk1elJvMUhDRHQyMDR4Ukw0eDFFcWl5L213?=
 =?utf-8?B?SDhoekFLRXdYNUtLczY2bGZQcW5LcXZ5NVBRQldrdE8vUk5RcnUyN0JUeWhF?=
 =?utf-8?B?dE5CZDZKeUpnWUZOeXNuN0JNclZuRHVKc2FQVHlGbWwwTkg0THVKOEltV3Uy?=
 =?utf-8?B?RFJXYm5HcVEvZUdncXFEaVJ0UCtrMndnSTZ2emJDb05lckVjaTN6Rlg4bHFL?=
 =?utf-8?B?eUFTeENUUTRPRlR3Z0lGaXZDaWV1TmVqd29RQ2NndUdTY3l0dFRTL05Ib1du?=
 =?utf-8?B?ZzJjcURoT0tkMDhGaXE4T0JlQkpsS2poSnU2YXVDUm9WUk5yMGFJYlBsdkRi?=
 =?utf-8?B?R1REVk1ZUDhRZzJ4NTI1RjIwRzhVdGx4bzhjc0ZuREJFaDBMWkh3RTRZU1Rs?=
 =?utf-8?Q?gUyAe6rm4VdqRmyg=3D?=
X-Exchange-RoutingPolicyChecked: ozKo0CfuurLv4Z6Hk9vFGMX2uT3wIAxYa9vCG9Sl/45eKuqMbaEf9R1ZQxLSbE8+uEUCtGBGOPYb8iPoJ06l1b15EGHQjU4jS74+Pr6ysP5xTaf/7qIBsYVky2gld1EIbM2DtOHVVjOL71EMwUd+iejGVd20jN1OI0DR0MJAenrMNlY1y6MuUTZmVjucJLR2A1x0R5Q4u1mvQqYM+J3q7zJ04RBVV6xI4HRqGVM2z9ilWhl6g2cRUyIZFvitHVJRdaVo+gXeIr4WaM7IFFhO31VVxisu1fCPiSnQTEXeZmpEFMH/XVQq6qmpePAo0/IcxcdfWaT1hcRJl3xpJSHGAw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8d8e6bc-f526-4550-f8ba-08df5d12338d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:21:26.6663 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5kVFhJTKKPZbdvARt4n2xZpWOBIOyPjL1XQVS3rYwUsD0UJDJ0BItFtGzK+ffMXv7LtmbtCSXtciftq23c5Si/ujGrfDHlaRA3Uks4RUMPo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR02MB10121
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX0A3tJZqzAyEY
 y5Fo1FHsyGFAoeFeacvltHWnekiOpvUiChG2dzJL2py3H6N8KoY9DjZWSNPIOPOegt84ABb9GNR
 TGLTGzuNToBz6NJML1CnVLsZKXwnw87GohJwuBGN7/5hNDIFHUQaAnMuBunRYPlD8SrwSb29+DJ
 4lXJXPEOWIMVzEKPt4TXxsAsFnecwTxxwnIhcFYHZPDGa0GR/Wkt4BWSBYMu06Agt6xfvMB+JbX
 7opZX5Ms5GUZ7TDBMD74vLrepxRupm9c+m3IGH9RdX6o2/G7uDgZ7b8zBDCK5p/nV5pn1hrN1em
 7Q0d3fw3XcsFMPSy/7aNFPjNlZyfsCsAGZXQPjo2os4OVHq3UzVwWthqbpqcnLkAy2cHV7daG/E
 hP/8xpBi9aZaTqdAbdRNh7gVplXdTnWDg6+dP+dFw2/PLJDKznKTkrjYjQgjC3BXIvj4c5T0VpM
 dePN9asZAbF0Md0OtHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX3vCR7fkoQ0Kw
 CQywHwA/OO8ih2nrnYOqQ3oyGtUgmAWPM1cCo7H6sBHbFid5nv7bRInGmeu895aG/iBZ0n6TPFi
 zO0Bw7GMP4P9dgJXMYmr+XF37DADGJ8=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b25416b cx=c_pps
 a=Lzux+ftsp8NJ2nFuhgYiNA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=KBCQ-gY_QZp2M19GcMoA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
X-Proofpoint-GUID: HmsdJL5km8rw4PsOlKW7S3tTVC7kLnO2
X-Proofpoint-ORIG-GUID: HmsdJL5km8rw4PsOlKW7S3tTVC7kLnO2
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

> On Tue, 8 Dec 2026 17:00:01 +0000, Mark Cave-Ayland wrote:
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> Please explain why the warning is moved:
> presumably so a later patch can turn autoinc into a per-class hook and
> drop has_led_support?
> 
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index bde9b80ec6..3808de3995 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -281,6 +281,22 @@ static void pca955x_autoinc(PCA95xxState *s)
>>           return;
>>       }
>>   
>> +    /*
>> +     * From the Specs:
>> +     *
>> +     *     Important Note: When a Read sequence is initiated and the
>> +     *     AI bit is set to Logic Level 1, the Read Sequence MUST
>> +     *     start by a register different from 0.
>> +     *
>> +     * I don't know what should be done in this case, so throw an
>> +     * error.
>> +     */
>> +    if (s->pointer == PCA9552_AUTOINC) {
> 
> pca955x_autoinc() is called from pca955x_send() as well as
> pca955x_recv(). The datasheet note quoted above only applies to read
> sequences. A normal write sequence that starts at register 0 with AI set
> (command 0x10) will now log a spurious LOG_GUEST_ERROR.
> 
>> +        qemu_log_mask(LOG_GUEST_ERROR,
>> +                      "%s: Autoincrement read starting with register 0\n",
> 
> nit: After the move, __func__ reports pca955x_autoinc instead of
> pca955x_recv, which is less helpful to anyone reading the guest-error
> log.
> 
> This patch changes behaviour. pca955x_autoinc() is called from
> pca955x_send(), so the "read starting with register 0" warning also
> applies to writes.
Indeed you're right, we can do better here. In v2 I've moved this change 
to the commit that introduces the read_reg class function (and 
specifically into pca95xx_led_read_reg()) which should be an improvement.


ATB,

Mark.


