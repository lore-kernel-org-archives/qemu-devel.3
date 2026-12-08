Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CA0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=nbhTyrKr;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Isk41zIQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayj9-00079C-HT; Tue, 08 Dec 2026 12:11:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayd0-0006bW-9Z; Tue, 08 Dec 2026 12:05:23 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycv-0001SL-KN; Tue, 08 Dec 2026 12:05:21 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvAH540451; Tue, 8 Dec 2026 09:04:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Zt7ErLHtgUSSsbYe0fH6OP9DH31n4bR8fcn/yq6eH
 RA=; b=nbhTyrKrlC1xKfiHSvETIe8U2o9EdDtxc0W/aXufT39ihigotC8yRRvRM
 Vpid3J86909RyBNS6/GUm1rbAcLudWWmncrlW5rGDUoq8hAQY9TFu2VzdwWqFnP1
 Kmy/t89GcPgIADXREKVZIUCjiA7BTQLQ+KL9/3Zw/8ASDc7QUkWGEkdd90QBUHCX
 wFAaTfnNIWrAm4b765PSsiEKrCGIkCcocAcHQGu/3wuOQDBEPBtrzigfanle9P7c
 GQYWkbZm2T+s/b4HIW2JaGoZ6k0s/nga21JE3ZnqlMPViTN3rtt+G+jSTTZx+hIO
 yNXjXnWQq8ygzM3U2PcvLB5xXTJ1Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021078.outbound.protection.outlook.com [52.101.57.78])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguec-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E/oAyBc/IO91f9ABjOLrB7wlzX4lel5vxe1QZNYPPeYUp1P/KmCrDe7MZQufDGUYlxkBB6z1rUhFsAbp0zQjoi4SZDvGWpmXyJfu8dDk6b5sRGFKShA6ymkgrYdlgLJApTpEh8GWsPDHh2kPfjF5+k9H8z7V7Br53Xhd/RKL+lzRDv+Ti2U/2xKNBa20oC/682LExpKAHLgC9RrLXzoutfl6GG7D1xsa2J5ohOEUb+7M4nki6jHXFNtpQF+e7ZRGxLXSqjQ/Q0NwzgwIvVvDvZj3arWSG/EPEIjeFY5XuzP0afTojwgDAnj7SyMSONTSk862fCLdBo09KZbBM7ejJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zt7ErLHtgUSSsbYe0fH6OP9DH31n4bR8fcn/yq6eHRA=;
 b=QosPE48WLVFUiXXdzzpafyGB/mPhWWMRQU0GGotgriCcNVUc+w0U7UpzcyHKYRpv40XSpHg4Cc7hXQ2YCok7vvvZC/85nW9Fv1CZ7CmX+H36EEX+cjvLHaf37UNln1STFK4v4g7Ik6KJchj/zBusl68sY/AsErQfJ/VpSf/k4b/FG34u4JgH6a6M8/pL8GlaSmLckPfDGETnL5KX27dPpehWuFpQuCEa/us9hvn+FIvd+blV392L50vld3oZ+MBTgl1CCPrYaZSSSEBpXWutAhxhcmUHo9zBdMJDMfh8YgHifGsa8HmCaqs9CadpmufHfjgc+ZibXXt2T6agH6DA+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zt7ErLHtgUSSsbYe0fH6OP9DH31n4bR8fcn/yq6eHRA=;
 b=Isk41zIQL/teDIaepw6m5iS4x8pKdMTP7gdVcnnu3KD2CXA1SSxmoQGwg7yyTfoh9FkV+ewkIcTqyOIUuo+jti7bbo7GwgAv5Oyt8NNO9/5IzmLeN77Sq2pO3MjNEhiVAtH6HCmWwwjzPGNzSXltg4mW1cFRc01qwauZQcAN7qiETseJn4brs+cd5LMKfc4RvjG2zOla2+s1IrNMTyzcGbA3McgOK0EexOZ2Dt7F9mIApjTbXQ8jfGS62qdrVAGK5VHM0oyQm7tMt/3R9PoVUu2X+GhdnF2uVzhIGOn/MDXctlre98todlhhzpsLaVtrnqEJ7vemr5grw3xIHrsd/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:54 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:54 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 24/27] hw/gpio/pca9552.c: merge hw_dir legacy functionality
 into pca95xx_set_pin()
Date: Tue,  8 Dec 2026 17:00:21 +0000
Message-ID: <20261208170322.2021845-25-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0028.namprd05.prod.outlook.com
 (2603:10b6:a03:74::46) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: c4470aeb-08c4-4012-19a6-08df554d60bd
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: nU6bg+ljnCR7IJGN2AT2NQtixf+KyZMliVB5ATn15XbrLnL8fPVHT/K/NrhAQb8IDVyJ14YXN/ZLIvZhBV2wmn32KIXPsa7Be93clC7QKPp787+gkJh2AtmPMxm/pSdPpRqwZ6pyVPcMtRPEOg0hPTpznD4fFRjtbm1A+n0JjhJcL8+CPU7x2Qn1lZNC4/T8VAYvN/FBOi2THPPD7nAqG3XUR6gPr+ffuMR3GgVXF/l3zekitTRsVHnZWvJUZDNZ4Z4xB2KAeQcOs0WSnYQ/nRpcvGLdS5/XSUdt91hGAXzG+dcQbDpzVJbpp8K9GEWLzoDHS/+QaQgZRZxKSQG77o+r+6hSv7Z+YpmPi6UBSt+Yx4Kz8ZHcIW0xDJ8GIQZj3b9E/pNO7zgO7J/qFg6uA5Uqk0BlnKplrGuIENDUWzeseklbUB6nFRihjErkUc5m/0XOJTG774btiMsEDHpiZWmcnIeNmwBY8z2bdcmx1U/ZUHAXECLim4iQ0aGoVAjwHGF3lHU+V72YqpGIvaKHjw9JpCY5sKKq8zn857cvowLp3YMCsP3t6UBzZXH1EOIRjcdB4t2ae5OMj/14FjhWcIwtHDK/TOJ9Aazkb1SfFZdW6Dp0300UvLhzYnCxrdQ2TNrHVstDZDJugnarFM/zxKUzK1DhxQRUYboPaJvWIx+ZClYlXHjCVZvQHPLzUIrFL1H20pHsK5xb5m7DeWEpUx+8wSybYtgc7zfSA0csvug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RpSjhWe1xTf2AOAmHlOqruG8TbuHyfNiqIXAP3VQqutnfY3cW3f99uCu2/PT?=
 =?us-ascii?Q?hTpUkpUwvPKS4c74tYuMXL6Z2bezcZbH1NYKM+lhaNnsYWj57PhtromJAG+4?=
 =?us-ascii?Q?1/+hLbosM7Xj2ZvmQl3M9Gve3l2bdgdsvTQScWoeMf6q1/UhVUHyX1oMGiy6?=
 =?us-ascii?Q?BLixr/FV3V54mUTjCNvgoz+BhXuMqj72SgyQFvQGYszsHZ3rG6PJyBDqUNFe?=
 =?us-ascii?Q?VIeGRyf0i5hWHWFyAadStAq1GKHE2CvbL6Vueu72k5N+Sp8LTOz3+Add4hQQ?=
 =?us-ascii?Q?YiyeYBAC5z3EdIGYs7Mz3OP6Se3q8P2QZEh+vzXu+YPaKGeGiaGMU19z9isi?=
 =?us-ascii?Q?vn/IGkmMfLWVKhySGbqMyyiBwgjlthvf2gbKnM8xxJuwBJGkmPYzODvaX7H7?=
 =?us-ascii?Q?ynxkw+TxK2RdXp8PMF1XeiI5vjwmyEjZd1BDdScvY2o69kQ5ta/fE+mTnVSm?=
 =?us-ascii?Q?GvzsOaNt8HwCBX23IvTM9jwacOTlo1l4dAtnw1GtYzK1J+xSQHGx+11D3GLw?=
 =?us-ascii?Q?HusxHJ6c39ErhqaPeDdcckzWFEJvuQ8+ztbu2JzbRfN5GU3m67lnJr2c8OLC?=
 =?us-ascii?Q?f+k/xMIzA+RCNt09bbMhkmgziDFMtF6VYrOZHaq5WlsLqSZ/PQuwXgXzCn4i?=
 =?us-ascii?Q?3q5rSbd8yaNAlOLzNn6i4KpuI1DXKOkHVKoGSfHUjgulZGssUpf32xVkMyKn?=
 =?us-ascii?Q?in0Q6dXVU2J6zfB3J+J1cqCeAAHgjgC7KCr2bIN5FOoju8aMHc8u+TQOURSB?=
 =?us-ascii?Q?SGXXkhUQ48C11pTtz2SkoYLqET9vXnZeuSOhp9dUss8Nb4zuypjcDRXHuHAZ?=
 =?us-ascii?Q?xcdLGN3CmZSkBusR7l+eRHjr3bCGlpXWepa5SOYI3kD6QiYyT6ll99on/IkH?=
 =?us-ascii?Q?51yP5VzxRz793by7ApuGzw4iW13tFB6PCEfJVqAztIydKWXO9tIW9VzPKrW9?=
 =?us-ascii?Q?NjBjqVm3uT+smHVCpg7tyIQeK+zpkXVF19TI8FmTBsNYqJNQi1SMGPQzR21C?=
 =?us-ascii?Q?Izuy1XHVoGwMlLn9ryTUiSNjAjDhjsmXIUBtpg7EfP21hEUxqMbOJf/Sx9nG?=
 =?us-ascii?Q?aRPoKdic9nU/Ds1iorDUZZnjJY6nljgH/m6fTL2dEHXhFaQnZ1vCNTW4MpU9?=
 =?us-ascii?Q?ekKcmR/k3bJDIYJN5Kv3hhW7Gu9NRf2nQUzKGvXZMqs+ccY56GQl/jSBdc81?=
 =?us-ascii?Q?16HfDr6PD04DIy7DC++AfZUoTJEuvj2MWtkrpNVG/fSLQ3oMHXfWgVnZMRaq?=
 =?us-ascii?Q?EcTXKIdkcdu+y80nnGXzGFsRJtFPUCpmpQDN98F+r9coNL5hi4ARmfHn0Zex?=
 =?us-ascii?Q?gmXNuHZXBPewwqUJe4wjCoThGaX5beeMZlOEfJW4gqROeoR2akfJ9mSiII7V?=
 =?us-ascii?Q?HIIsPaU3XqD7V9EMJ2V3ld3KT7JCbnQzU9JCP/4t8ZTHKiFMwn5vkyHAbg0I?=
 =?us-ascii?Q?gbmf3pttR/x7n0rZXJBegt+7FzYlGti6GeegCZ/89fhkGJJWUpz4XVlmHtDI?=
 =?us-ascii?Q?5DEZ/+YupowW0P5RBWTLRABpVf+LpY9QEihMCL6mazgsDRIy47ligCpOa9S7?=
 =?us-ascii?Q?YgbnDABpnnPwDYxUWHjMYwZ6G8+88bLLY+29xg5dsRc4i99vqfz+qfJqaBTB?=
 =?us-ascii?Q?2glGkR6f/ghjxj+I6v5kqigU9ibRl/nax+WhJVqq1zBJr/+io0mEhIQUhhOn?=
 =?us-ascii?Q?8Dq3bdyN4800YzL72i4nMJE3T7UPCa29YOmmAmnM0v7kp6ilmQEflCMPcBOM?=
 =?us-ascii?Q?ki8M/Zi5Al+eKj20RnVz93md+Ak4qGE=3D?=
X-Exchange-RoutingPolicyChecked: XZWipgrrHwPGYjbH22P9K43IncmfD/xUPIdlgN7a6OeNA8G9HnczPaNqzuH9Pr2/r8YdQiqCtPYRxj3EQb0KNjwlcnPpvvZ+vv6d4ckxZaPi9XPMbQJ0CMI/Y7lRIWMwWE++8Co+P6OHMQ3MU6mWHVBm3nb/LmlPvsY46vH2zUGseOge4xHuo+8tCz3aLHATF3PZ6y3XHknCZIInRi0ozHEft3dvO4ph12iK05foKlPxTD73MIvx5fxE/eIZOU4ycVSFJE5UFnYr7W4xTd8dN4Ca6Fs4crsSf2VDHsRCR63yYYbU53PIklLInTvh1raX+VV3jSaKuP6uQVqI745dFw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4470aeb-08c4-4012-19a6-08df554d60bd
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:53.4428 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6KV7Y2o18E8KSm0VzIliz8TmgIgdXb6Rd+4QJEs4Wpab1NFwKly01BzPauNoZfKP7roa9xhybtx+4OWHl4O+IoYGBotoKTBWgOukFo2qrsU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4VijMhWOvlIq
 DtiTU2Z0eLa5g6TT3xoSBH/g2HXD4Vd/BqUqdx3b3rBnGHDoX2CBUUfhmbtCHsGBJwuvUXExn9T
 zaKC/n+XdW3j+0yOZ7h0YM2Rz+EX9Jw=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1838b7 cx=c_pps
 a=sajROsZvL5DJSFuOmYePsA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=vrJWTrmU2nIGGP-fpLkA:9
X-Proofpoint-GUID: yYuTwBM6YEwD_-4LPkPbCHUlbh1y6-cT
X-Proofpoint-ORIG-GUID: yYuTwBM6YEwD_-4LPkPbCHUlbh1y6-cT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX35+JvN/55GzR
 hajPrdNpQSLplG5Gb0mmTERSE9TzEqLg64CqYNlnRRq1xJ813pNdf3cVuzpGFYANnR37BirD7t6
 Mmv5t+3Wrm+ldfGcdPhUNf+gnormXNVfQ5WysekBNMMuSpP+GtVf01Y1xC39o/Ng8Uhs4mFQZCO
 Cgy/BW1UmckIbz51C9a2m2RolT/mMp0i0tlAUZvqA+VaY1bPNuAOMXtZS/kfF+CPeeRtihsOjBt
 TvXSWh5GK0GV3hMeCN8TJis0idiL/lEvXXNF6/UR6f3kSl5NiZkV1Fv/ty/WoFlGyrs4E09b/AL
 1IfCMCqkV172c1GKVAkhdEwpjWYTjm1Ano5nkqORo42GulCMpDv0huuni6EcTYWIgfYgbQ49ZFa
 yDjeTyDC/glb9mDQueyctSkFQIE3J9PRNYdFUcOLr3mpnw0xeY8IArE3Ha8ZYJP44h1Jd7Jg9MH
 gvLkLf47mC1lb9goOGg==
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

The PCA9554/PCA9536 devices implement a previous buggy behaviour when attempting
to set an output pin. Copy the logic from pca9554_set_pin() and integrate it
into pca95xx_set_pin() protected by the presence of a hw-dir device property.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 40 +++++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 0e2649bf7c..67d8a9ea8d 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -45,6 +45,7 @@ struct PCA95xxState {
     qemu_irq gpio_out[PCA95XX_PIN_COUNT_MAX];
     uint8_t ext_state[PCA95XX_PIN_COUNT_MAX];
     char *description; /* For debugging purpose only */
+    bool hw_dir; /* Honor pin direction: legacy PCA9554/9536 only */
 };
 
 struct PCA95xxClass {
@@ -582,16 +583,37 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    /* Only input-configured pins can be driven by an external device. */
-    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
-    if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
-        qemu_log_mask(LOG_UNIMP,
-                      "%s: pin %d is configured as output, ignoring set\n",
-                      s->description, pin);
-        return;
-    }
+    if (!object_class_property_find(OBJECT_CLASS(k), "hw-dir") || s->hw_dir) {
+        /* Only input-configured pins can be driven by an external device. */
+        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
+        if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "%s: pin %d is configured as output, ignoring set\n",
+                          s->description, pin);
+            return;
+        }
+
+        pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
+    } else {
+        /* Legacy buggy PCA9554/PCA9536 behavior: force output mode and drive */
+        /* First, modify the output register bit */
+        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) +
+                             (pin / 8);
+        uint8_t val = s->regs[output_reg];
+        uint8_t mask = 0x1 << pin;
+        if (state == PCA95XX_PIN_LOW) {
+            val &= ~(mask);
+        } else {
+            val |= mask;
+        }
+        s->regs[output_reg] = val;
 
-    pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
+        /* Then, clear the config register bit for output mode */
+        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
+        val = s->regs[config_reg];
+        val &= ~mask;
+        s->regs[config_reg] = val;
+    }
 }
 
 static const VMStateDescription pca9552_vmstate = {
-- 
2.43.0


