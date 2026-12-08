Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31549606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Y7HZw4Y2;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=qvzyj10h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaydn-000723-2O; Tue, 08 Dec 2026 12:06:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybi-0006Ai-4K; Tue, 08 Dec 2026 12:04:10 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybf-0005qF-Nc; Tue, 08 Dec 2026 12:04:01 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkqjA1662198; Tue, 8 Dec 2026 09:03:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Ubi+k7Vgj11hgqvvUclu9rAb1WguyQcZRrEdAeqTN
 Iw=; b=Y7HZw4Y2VoL+D1n5OuJteTPwTVnmr7kTqXCIOHbDgHX9q/QjzaBVfTkl4
 Bvlwg59Fb+UKwDU3bapUr7G9IUUCfd6FWITXMkilcuI/w9FMzmL9Ps73r+oaVqow
 GBPRD/P4j1sbCr9nXHJ/uZeFkwNUI50dbSxOTdNgWXH9YNnZ89LNyv+7QtKBZ8uj
 YIbGJ4OULCN/taR8KH8qZw+hm0sFZ8MJUqK9xOaOUUUXuKmjEN72WWRjCSk4Jz73
 yrBn9CxmWhh7ut3dxCjzTaKmP2/VChtdSA+dBg9kLiJT0wIegTUygsyd3W9YItib
 H5PFNL967r+KCcSdNBLKFTq8sxdgQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023124.outbound.protection.outlook.com
 [40.107.201.124])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4je0v0k8b7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZC8wx0TbM1P/jNymldTrhXONVMj0mxqAYwdibGB2qjTmVxpS+m48Tnjcpen5obAhi6hFWY6yx2J/LkRnAD75Rrdm/BDx4lrHqxfCgvuXCgLUbNAckLJVwBdkrUKIqFC6DL25u0ik8RI3w9LCeP+GF0BeRddreKhfafRWfALXdFiAFU078VmVvXwdTFq7PGntwffX9Bj0x0xo6CBEhYqqSXLFtDs6W7MM/fIS1Zu4ylF9LC/rRxa3EdE637H0pye9YNcwNVT1dQIORlrw29gQU8XVzc4Q6fYYUNl2Qn9R6jDk/yRn8WUIJjDXBLMaf/CGn06aVOG02QDYxafrkqHIVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ubi+k7Vgj11hgqvvUclu9rAb1WguyQcZRrEdAeqTNIw=;
 b=Tk5gGtPEqFWQGGfBftn6UM9VPzrWtvD4orB8LdjVVfE2c9H8e7M4CU04MqDXhSTkZYXaV5R4CIHPIuPIVcV76qPvMue7PLvCbYjolppKgCVEHTZaF8VnHIpOtYnWL+PB7A7Wto9cF+g3/FeHCOK9uh4JTCguPfTM5J599jP3gaJNcxKRHkczy6Bs4EewSDHleWCEP5767dBhhl9jU/AsJFjh9ue5WWS3h8Uup717RCNQqTde3zouPjcNQV7yuOp/0tuQfTN1gF/6VJduFwWANO/qvp4Kl+ewbkPZKjAI/cGHhoqswMLaWx0dheumy/ykqKhXkc9sIuDyxToZgDYxBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ubi+k7Vgj11hgqvvUclu9rAb1WguyQcZRrEdAeqTNIw=;
 b=qvzyj10h+fxXbtlkBgag6UCVCJssUCfEAtCteXvPp5sGH3ln31ACvgo7tKZDUJxwSAiRuuzs1bO+FtWl3XSRkQ3Gh3KFfcDLt0TO7xkHkYgAgP4R6oDzEO30KTqLEaP2OeTgBCM8dtm14t3ZJHBTCDJLMCoZJGxXao/BxrhjCoUM36U7Vd9y9rU+M1FzMKCbQM7Ix3iiTgCWClVjx6hn0BIoGMjWxezEENuf3aLUM2Qtm2K2DB0G83JZOhDxjmW+ISSEbrgtCCudrd/yH1E1PTwhCUJp+FpQ+HH6r3FgwAqC4QHImlAzvj6nlDN8Urw9ipAs9YB35yF6yNT+UQPAKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:32 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:32 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 02/27] hw/gpio/pca9552.c: rename PCA955xState to PCA95xxState
Date: Tue,  8 Dec 2026 16:59:59 +0000
Message-ID: <20261208170322.2021845-3-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR03CA0030.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::35) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: e8c9446b-3ba0-45c0-a337-08df554d3070
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: 8vJH+1chKW/z9gcc2fdnbtJ8HBdu9kyar1KKvptH/MVVkGUkk13RT7xQjO5XsHjYEkgxmWteOAJgATpQdmIB6RMv1W4FRmpSBelfye78j4j97zO0I3bSzxeU9nC32fDaB9DXAMpncLyJTVT7aOef1wesPof+UJZ+hzsBl1PlFF1FN6gDPBztxW2dhHv9MDPeZQ+Ui59UmMMl9a5juMZre4ILPzwG8KpQdNlqqB0AQiQ35JXrGwtQw8Ka2VBVLDdOZ7GNlZnQpQh5sp5f4xYestmLpX67iY0478PkDGAWwP8Ip1J/WzSCZcQHG3bxC+m1+SjGOnMsOLkjt3ASTXZQuseDUn/rmH+11oD+QVeXHxaVQAKCez7CVIM45a7Ky2UvaOZRqjW7sfBU5tj8Q+4N+DC05dXvGnog+R0J+XiZ1+tBM1r4GADrQzm0G3onuWG67wWU//tuhJ/NBPIFLIBjjM4c5GwoIjSgfsx5RdJlCokTQA9sTm0U5Akf9n1eX03SZ8l70zTe5u/WNdI3OmE1v4VsZhmKjCO2WhbhkBKiRIegHAvX0Xjy/sEoZvENmOFp6Iqp9LZ8EgSn57Zwb3CG5XvlyFrH6xa1ZTP6VK4JUTsI0skv7XMNvbGYLdUmKdwNocEvTpsBnywgyDr0/Id1QlGhLUZHzYlAC6mO+vcyYzmAZDL/ARnvo5bJKBjLXa1O8zrlOkU2jEE4+ba45iwU2bUr0RAI9ocIwAFDoiJt0zk7yV+0RqaJAEEBwXkYSlGW
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tsnmtAfr+PoplZj0xVHmsZpzxHyAvWrIajHFNbmhm3VshUVTxvQ8Jbo94kM/?=
 =?us-ascii?Q?w8nsCLSSraaqa4+u1W3YKbU7s0ujjrimvCOg+pOEQCAtMU5N1W3W+io6GAJ3?=
 =?us-ascii?Q?JeR2lt4i/6pi9NdBxJs+d2ApKAJGjLWcBKgcRXnruvekne3cg6CnOVFTMIuA?=
 =?us-ascii?Q?qbu8xp2/71odQgTt4qLAETBM4bDq3hBfPxJPM5k8Gx6Cn/onbaF83YAD/6jI?=
 =?us-ascii?Q?vVQmrwMn+8703axZaNaoUvhYd1DrEL5lkdBK1EoDXC3k7NpOx6YKIYnNpxDf?=
 =?us-ascii?Q?wfz0hRu9UF9sO5YE4OTT/B8xAo60tx4AwXNiAHN6VrrR1MZqKwmqajjCNTIc?=
 =?us-ascii?Q?GMlfd1xmVpYxVV6JGVcoOLcXh5ve66bgRPSVAXP5h4LSStLgIzOhrpSSFmIM?=
 =?us-ascii?Q?gd5jkXXq9G/jhR0ftEny3y8KO49vPsNcraMi1pwgTdy0e/zdfCpePON6b9L0?=
 =?us-ascii?Q?0W0IR/nPDKJuRondUfTtaqBYDV1h0MG2s46lWmlskzWnlztJQqRpl9VvZHZP?=
 =?us-ascii?Q?zz30Foh3GZiDU8+lcq/BiL5GitWuf6eimCjl97x1uUTMdUORSJrF6pL2yQxw?=
 =?us-ascii?Q?6fNUJaJaF+oxBOUb12JSzMK+33snfrnroOYVurq70ZXPylgxKg0R9tobMzCS?=
 =?us-ascii?Q?Go3o9DpZM6RQNhEEFZjXfSwnrSGmG+HZi44Du3H6XYsfdE6vfai5M/95M43O?=
 =?us-ascii?Q?p9LwbotwN09JWm9QOoiXEokB0GqXf/ZG9vz7lNIEtvP1plWsXhsfmGpZjv3T?=
 =?us-ascii?Q?QBJi5/B1Jf+6t6EVD/h2tKiciiYkSEVqlLtj8Bt5PGWqD/smUcsJ32Zq3tEe?=
 =?us-ascii?Q?wH8+fbIwnJN6HhBqtwfGo3OpRxAY/jx1PwiuEJNRxpn53/WNmf/xvty82lep?=
 =?us-ascii?Q?cRlUpTiQgBgJ04fmudT7zwS1Qx4Z4LHRC6OwVct+4kCa1vQvWpQfHhDGa+wd?=
 =?us-ascii?Q?+QavIGVretmdFRNG30eqW+Yj5E81kDWyG/2acfN/yDJIsuWa6vc/zLcHUSIb?=
 =?us-ascii?Q?zcJ+zm3brZAb3abkrjNCuJ/myh0Dc3hfgW87e3JEl69o7g6FHMr60F02cz8v?=
 =?us-ascii?Q?OgK1wYJEvHVfE5rnD25dHcnBT5xsXSU+sVTgNZEj8jWkNylgWTJaJyPEdEUB?=
 =?us-ascii?Q?gPjqbHUDBmUD+fz5mD0SJH2+EdazWGqmryZXyocYxsHd8aXMsx0kNShIlDV1?=
 =?us-ascii?Q?GjoTsL1zZrBtihLT5lfuOZCIiY6w5KIjc7nl2KA8/PVsqP16ghBr2pp5UOQ3?=
 =?us-ascii?Q?0lzxWmhlTvSuxVrTlbnZhpB+TvLd7rmpvBJm30m62gDNfhGx7gLEeI6MKipy?=
 =?us-ascii?Q?FAy5kW/RJm0xtCG/rfoRKPC///lsMHeMdxNiAkCan3qjDdrwrQk7VAcMomzT?=
 =?us-ascii?Q?Fr17TxynsGnO1mJ3EHD9F1f8SWdpHtUCaLMuY6/UZaSD0Tfum9ZAUwmCCTdr?=
 =?us-ascii?Q?BkTMGP/gVwppMN5qR/nhxBBtL5z5ap0MsQEuqd57yW65nIdNwoKEXpjNw+w8?=
 =?us-ascii?Q?Iw9Q+fJxerM9T1Jbs8kZRBVKetftGpt+DMrpjHHDy5EORX2yazTVHrJiKtS1?=
 =?us-ascii?Q?xlk9BD0fOWjBmBrvEIOPL0+39Vc/gnG4mWyThcuL3Iqkg4LT/eNwH/vGzXjy?=
 =?us-ascii?Q?nD9a9JCxbXBb12wWoWh8y5cfUFS52UG0Bi1N9ZIU/nDx77EYjLjmUBLzU+eQ?=
 =?us-ascii?Q?uQ76S2e4PS/c1xo3PxOI+Oyu9EUs1SfRrL5piQjcQjN/1KrHJA/zWnT1ou8v?=
 =?us-ascii?Q?xtIJwtiJc2mhqB1OHtpRRqs9W6Nm3Yc=3D?=
X-Exchange-RoutingPolicyChecked: JVRE+gy9yixawfLZsfSMSPMg0noFqGnT7Be1yTMa0N8CaHX+J9r1p7a0A+CkVrjAwaxjN3KF9sodMa2jmY9FOo0ou+g73ajMvXtraj9atVJdN/IyJ8EOrIvdalKaJnYqauRhAa9I/3N4UwQt805fmngwohvq0SpenoiIiCzm7Q1NqvN0qVXHiA/O3OymBRsNVo/VjzAXE9eV7qkjpAlOWTDDCuF6iXeuhh35PCg7jWuZWBuV+fqrucK0U2gSngyFSQx0ULvVk1idrZmJlSPDSHwUibu3DCTCEtSlE6S0heOQ+utEEVas0XgbcGMhzJ+VuqFfgULMoH7ebsKvmh3zMg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8c9446b-3ba0-45c0-a337-08df554d3070
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:32.7585 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0NLyiq4zJxctMWFPV2PLyAw4P4X9Czetoy/kSAKIV73wCGiMc9lHceS0ZYTPiGzAH+ZaCqhGJY8JzQUFyQr5GqjjK3RS/InkF8JAx2utyC4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4D3ePfoY38Ql
 FSFMRWA1WV/G43cqEnCwHJDs/KtJNfwZTAGcNq1q6+VLwUWWwo9LqqtCD71+9dO1eGSJONYwfGE
 t1MdfH/wckGq5dVTSzwFcv/B2wAAYag=
X-Proofpoint-ORIG-GUID: ojGF49HE-lrybA0l3KzVylgJrGxQmkCH
X-Authority-Analysis: v=2.4 cv=BJ8mP1QG c=1 sm=1 tr=0 ts=6b183868 cx=c_pps
 a=6mrLUOsRrbGUgCFc9Veheg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=8DOkKrFk-xX3yQNyDGgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX7vsAezNpTaY0
 lpFkiZulbhwviPOOqBJIJrPevbgtLhLvauenBF1u0dZYr+XPuCGgT0Ga9oXdDgkTVftAZ/+sgnV
 FX1BUEEg1j/MsW+sOa+LjZAlEgEQyXxIASkADVNZxsLiXJAp1rYecpg2E9I4f+Q/wxmVP4P4fyX
 1x4zjIKrur2Sk+dwQir/UTucISZi8E6mv9KXnmq47J2oXDmNtBBHl8npsDgcDtktXHLAKByds7q
 M1eIEkF2q3y9NBfBwAwTGZCGvlgSw2ng3VPC8nUg10+JjidMEGHSH5tB0L8tmmAI9161M6XKcm5
 2MDg2gVCpmR0MVCICi2rftgILtThmtOfmGHMEpOeo1LlqvSgKSQw8oID54nkF5VKsuKDWwwRUgM
 HFMCnc0IJV7/tQFOaOvwShX0mhsfH16s/Dr1PrDmE5y73AUivBcW42mrjIBlDP6KRCXPgfUWqsC
 Qx20FPT17SaBzUk9Atw==
X-Proofpoint-GUID: ojGF49HE-lrybA0l3KzVylgJrGxQmkCH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a better representation of the chips supported.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 60 +++++++++++++++++++++++------------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index b91fb6cf74..221091925a 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -31,9 +31,9 @@
 #define PCA955X_NR_REGS 10
 #define PCA955X_PIN_COUNT_MAX 16
 
-OBJECT_DECLARE_TYPE(PCA955xState, PCA95xxClass, PCA955X)
+OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA955X)
 
-struct PCA955xState {
+struct PCA95xxState {
     /*< private >*/
     I2CSlave parent_obj;
     /*< public >*/
@@ -71,7 +71,7 @@ struct PCA95xxClass {
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
 
-static uint8_t pca955x_pin_get_config(PCA955xState *s, int pin)
+static uint8_t pca955x_pin_get_config(PCA95xxState *s, int pin)
 {
     uint8_t reg   = PCA9552_LS0 + (pin / 4);
     uint8_t shift = (pin % 4) << 1;
@@ -80,12 +80,12 @@ static uint8_t pca955x_pin_get_config(PCA955xState *s, int pin)
 }
 
 /* Return INPUT status (bit #N belongs to GPIO #N) */
-static uint16_t pca955x_pins_get_status(PCA955xState *s)
+static uint16_t pca955x_pins_get_status(PCA95xxState *s)
 {
     return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
 }
 
-static void pca955x_display_pins_status(PCA955xState *s,
+static void pca955x_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
@@ -127,7 +127,7 @@ static void pca955x_display_pins_status(PCA955xState *s,
     }
 }
 
-static void pca955x_update_pin_input(PCA955xState *s)
+static void pca955x_update_pin_input(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     int i;
@@ -197,7 +197,7 @@ static void pca955x_update_pin_input(PCA955xState *s)
     }
 }
 
-static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
+static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -222,7 +222,7 @@ static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
     return s->regs[reg];
 }
 
-static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
+static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint16_t pins_status;
@@ -272,7 +272,7 @@ static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
  * pointer stays within the addressed register pair
  * (input/output/polarity/config), as specified by their datasheet.
  */
-static void pca955x_autoinc(PCA955xState *s)
+static void pca955x_autoinc(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -294,7 +294,7 @@ static void pca955x_autoinc(PCA955xState *s)
  * the GPIO variants only decode 3 bits (the command wraps into the 8-register
  * window).
  */
-static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
+static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -303,7 +303,7 @@ static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint8_t ret;
 
@@ -332,7 +332,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
 
 static int pca955x_send(I2CSlave *i2c, uint8_t data)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
 
     /* First byte sent by is the register address */
     if (s->len == 0) {
@@ -349,7 +349,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
 
 static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
 
     s->len = 0;
     return 0;
@@ -359,7 +359,7 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int led, rc, reg;
     uint8_t state;
 
@@ -396,7 +396,7 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int led, rc, reg, val;
     uint8_t state;
     g_autofree char *state_str = NULL;
@@ -430,13 +430,13 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     pca955x_write(s, reg, val);
 }
 
-static void pca955x_set_ext_state(PCA955xState *s, int pin, int level);
+static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int pin, rc;
     uint8_t input_reg, state;
 
@@ -463,7 +463,7 @@ static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int pin, rc;
     uint8_t state, config_reg;
     g_autofree char *state_str = NULL;
@@ -508,18 +508,18 @@ static const VMStateDescription pca9552_vmstate = {
     .version_id = 0,
     .minimum_version_id = 0,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINT8(len, PCA955xState),
-        VMSTATE_UINT8(pointer, PCA955xState),
-        VMSTATE_UINT8_ARRAY(regs, PCA955xState, PCA955X_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA955xState, PCA955X_PIN_COUNT_MAX),
-        VMSTATE_I2C_SLAVE(parent_obj, PCA955xState),
+        VMSTATE_UINT8(len, PCA95xxState),
+        VMSTATE_UINT8(pointer, PCA95xxState),
+        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA955X_NR_REGS),
+        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA955X_PIN_COUNT_MAX),
+        VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
         VMSTATE_END_OF_LIST()
     }
 };
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
     s->regs[PCA9552_PWM0] = 0x80;
@@ -539,7 +539,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
     s->regs[PCA9535_INPUT1] = 0xFF;   /* All inputs high (pull-ups) */
@@ -580,7 +580,7 @@ static void pca955x_initfn(Object *obj)
     }
 }
 
-static void pca955x_set_ext_state(PCA955xState *s, int pin, int level)
+static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
         uint16_t pins_status = pca955x_pins_get_status(s);
@@ -593,7 +593,7 @@ static void pca955x_set_ext_state(PCA955xState *s, int pin, int level)
 static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 {
 
-    PCA955xState *s = PCA955X(opaque);
+    PCA95xxState *s = PCA955X(opaque);
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
@@ -603,7 +603,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 static void pca955x_realize(DeviceState *dev, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(dev);
-    PCA955xState *s = PCA955X(dev);
+    PCA95xxState *s = PCA955X(dev);
 
     if (!s->description) {
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
@@ -614,7 +614,7 @@ static void pca955x_realize(DeviceState *dev, Error **errp)
 }
 
 static const Property pca955x_properties[] = {
-    DEFINE_PROP_STRING("description", PCA955xState, description),
+    DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
 static void pca955x_class_init(ObjectClass *klass, const void *data)
@@ -660,7 +660,7 @@ static const TypeInfo pca955x_types[] = {
         .name          = TYPE_PCA955X,
         .parent        = TYPE_I2C_SLAVE,
         .instance_init = pca955x_initfn,
-        .instance_size = sizeof(PCA955xState),
+        .instance_size = sizeof(PCA95xxState),
         .class_init    = pca955x_class_init,
         .class_size    = sizeof(PCA95xxClass),
         .abstract      = true,
-- 
2.43.0


