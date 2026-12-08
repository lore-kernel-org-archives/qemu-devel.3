Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267B2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=QhJZpXw5;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=fSvUBfpa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfz-0001bb-44; Tue, 08 Dec 2026 12:08:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayca-0006H2-QQ; Tue, 08 Dec 2026 12:05:00 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycO-0000Q0-1h; Tue, 08 Dec 2026 12:04:54 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ektw13608236; Tue, 8 Dec 2026 09:04:23 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=AXIoG/cjpCMiVoNHPH+mu/t7jcwLhGgpH7DRxIGc5
 W0=; b=QhJZpXw5aFZtqWN7e47wN/DtU6Od6gKiKqBYPuMqPoeJlPCVW5R+kMa4T
 AXMRo3olc4L0c/uIEGGtGlPT5jm/l9yn0MXRm5vNwOAQT/i5QfTFgQKh9++APy1e
 HIwtWrCQZX8IOaP/unGsQ9JjumhWu6xJ+BO2EDZTwhqFkBAuNuMbJV3b0BeSXjoQ
 o3pdyv18gQZJLMEP8s6b199Qh9G9rBTbjFv9g6d75cX/tEOqbr1kd8cFvBNcRRZi
 +GWK7C2yxMBZzMzOw5cvvwatgemNko5ioyDYoopHpV3bKK3cBEb9EJd110CF+z8y
 lpKqQuy+b92o5hYE9THLv9MIJFZWQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023122.outbound.protection.outlook.com
 [40.107.201.122])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqm9amk-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QvYbArP8Dop6i7mNBizUG5DWCTsvYnfwiMATIvTLljdhIbpiMr/ngnFbGbj4yUUJCkHfXN2n+uPR7juwopPCKYUAHdDf58pf1iWTSAvdb64e0pdj9pwR766Rkz25959pKeqAgVBfy3/WaYqFOKmVJSMyaDG85BOXrJ7h1qfEM2bXixP9EQAoC8KaVUUg4gZF2AwdKKlNYN2G28EQuan2d5Y1KyvTCouMiA1AGzAi+8nmsN8LYzWJvpQzvKrR5puPPOh4XXNgnrfN9NQz2mlJ0HnIup409FjMukezGF2CiZJ8OZeUedXm0Sj81gC7nOQv+T/UtWIB7OQg4Ft93foaUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AXIoG/cjpCMiVoNHPH+mu/t7jcwLhGgpH7DRxIGc5W0=;
 b=InuFp3CzIDjvUGzLsENLzkEW2GIakz6rVa7wpd0CpQdZ+WYYjaMn1lWJpIa8YCu1uBtHHA5CdJud+aV0EVqfHbFpHT+7kH51ZeArOI8i/ZPAUGA1i3flDbRMykWjH16CyvprQFtYFJvlNvPOK6MheVCU6/2Gse4JRZNuLH8EfHGoQNnKyauLULefMTgA9l7eycVVgad07thK2HgbuetrRLMLUx6qYECUxekYiIh+ShuEKIQGuvnUVQxcgC7phd2cZDeS7fTP0U7MSv4wz+7kMf1XrQKXKs8wsltvL6fxHGSft9KJU4i0zZyVs92WYvERQ/Au14GV+I1JNzYQcMhJIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AXIoG/cjpCMiVoNHPH+mu/t7jcwLhGgpH7DRxIGc5W0=;
 b=fSvUBfpaQh5cvaosZEg51a1Y5TLbL4den+tgueSRRWsM2myoXuilun4fX1zTD5lkiYm6RhQDg3s61nQmIsKQ56tJA5+tVamZfikLFHClmVKYkndL3uwGnD0cQAXHDucZehyPytDyRJhWqRK3YYp8h/52xTVWsYjj6bgFe5waiToypl++4wEI1/ynuiDFQk5vpzGzUMHhL8KnKiqRfRNmFKxMRpyopz2opD1nx4JVtVR4QDzScfoPSCWMGx35FELfwSiVsOMTTrmwg/C71cxHsbDemFceH/j8FcrO1gx5jt6C+HBwb358kZzdcnyxJi0wqLkhWe7hlHuUeLpotqKG8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:04:21 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:21 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 15/27] hw/gpio/pca9552.c: move led class initialisers into
 pca95xx_led_class_init()
Date: Tue,  8 Dec 2026 17:00:12 +0000
Message-ID: <20261208170322.2021845-16-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0289.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::24) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c8c475f-6500-48eb-fc25-08df554d4de1
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|376014|1800799024|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|22082099003|18002099003|56012099006|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: LOfvSbv2uUL1Q1JKFYzn503AWhU5K5ThJ5tuTE+6f6jv8/uOmAPjDKeiQ54LqbfYXn2eHMgykS4MKa1DxjSQsWx3cctPw2IOBXQ6IVkqSTaior1c6KoM2nHcOSj8+zK5vmhKdpITXGnImLXQEIerj9t9l7bBwYIV/uyWuzwYtVwxCeKHtghHKRJeeP1AbeJC/ydFdKpwuRKKLCFT8cHVrP3U6m/cSjY8+t9XPtB5DBd4IRcC/Jtv4wGaUcCveJMhvywaM3ZD/BNMCiWeFcWAEDGhrCuq0wrw/PCQiloZAlMzXmVux3NMqEk0OlKnoo7wlEA/b+Sl4Vw1321yEGPZlMg9CLHHuF0ydx0WuxGsJjELBBSp/NjKxrE61s4Yfbn49lweEneTQYK0c1jKc40oNxEFzNCeaNOKjWn3gB06R4uzHIqrw2Utl21i8B+UJBIVZnIMIoluWqZLqhYLxlVLammCHzbLPN/i67rTEJo119J3kby1Mg31UEM6i/Ay+mHj6mGiPY8qcByVwwZhvQQcH6JlS2mL+zGuDi0yvHk00Mwjy491tFq12fb0dVWvrQeeiuCWyR9T3Sf2RDV08HvJObtKjDeOe04jvzzaox8GFVkSbvvRrMVbAbApwGyiEU2qVhs9NnkUendQ7G2YGk/ItglXZ8E4Z1NJLUnE0oF3nNL9eIautH0rLJB6wtZPE6ZJ00Ye+1fo3oEJOdci4VR1zuCcrr2OxbzuCDErdhZx+lo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(22082099003)(18002099003)(56012099006)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZseKXW8ZLIezMUOCKMgowocY5aVjl7oueLfLKP0lJu7f6Z+GW+Qkfd56y+I8?=
 =?us-ascii?Q?Bugp+Us3csXQaM144Je7YWO48BYiSCyXPnUk1w21EpsoGpV8tmp6XknHLsh4?=
 =?us-ascii?Q?LIawHb+Bqut+1MDODzk2dD6auve0YeLQlWfFr2D8wcTaq1ZfZDMWuJt2Qn8B?=
 =?us-ascii?Q?mWvY1lA94kVe5Pc3vD31CTQ+5o6NmAC3nVb3wNAeD4pkD7AoEj6+pWcGIEEw?=
 =?us-ascii?Q?HTcjjsh+qAIpxKnBwHp7VjW0+QxTl4828ENJd4suuAvNWPWcbL+V2TBhlvUG?=
 =?us-ascii?Q?YGf06XiAfZtmeM65mWpn3dr8k9bR/9s9u81IZ+3lLmQZmq1NTgzHBtzKqgFf?=
 =?us-ascii?Q?teo5n3l0Eys+Ei63RxxU2O0nqQh/qA6CmtG+BYBC3/m72F7zZ7/JPLnLNMyc?=
 =?us-ascii?Q?6WxzbZxx+M950bfDbo8mqgxECVEiivmnAMAO3QGh1uapHv7+nIi8mmpo5jjR?=
 =?us-ascii?Q?xYSbFwsZx8lJr/V82U01es+SG4BTXtBi0Cfiq5wE8zijXx3QOo3iUOvuos03?=
 =?us-ascii?Q?cXCG6pW8i89ViltHQfDAyvR7/eIKh7UBvP5b52v+KneM+BxpIMvWvgu0tSqW?=
 =?us-ascii?Q?Kv1q9bDHwhfEXtn5OD6bPIzrYa8V36GcZxSovNBLvdhPxg/UPMOiMa9pQQRr?=
 =?us-ascii?Q?JDToT25UJakRMN1dMhTGXwye3gYWoUb2gMC+adkdhwUe7sRLHK9+Dv4U5sQ6?=
 =?us-ascii?Q?s6rqp01gnw5IHZjpIX9wECoRQ8F+he497KeACc1ZY7ati/BaaaKkZf7xWsY0?=
 =?us-ascii?Q?Dw1m4FIYyMQ8kJVTraelVeDvtEScURrgzBJplGZhokRpDccUF4CzAYoaOX5N?=
 =?us-ascii?Q?PggOwUohngjEsOh2RtAQdw4sdfNaeXfCJnnnrNXUbZpQFdY/gbMMMXzfexQj?=
 =?us-ascii?Q?bNm/HB1QsUsK1FsZEcNUCJXbDU5zJ1apNIDWGR/3crbYNuwcGBfCzbAkHrmh?=
 =?us-ascii?Q?fLOoq+XvAqo0HEd5vgMIwNd/CsC2QqCWaBP6EX2uKTEO8NYRytDGTHSYgmqN?=
 =?us-ascii?Q?O/WPxO6iaEkvEYy29ub0osLSILBx9UobHXGr3WG8oV2zaxFUJYiJGpZELCmZ?=
 =?us-ascii?Q?BRzxkPo63fIitRz4UlkpGSBRKf2Tl2RkPK2kCNM0ODaIixA0gUoh8vbzp8Wk?=
 =?us-ascii?Q?I4cFMncStwGWAdOvbZF971vltjxh18uOzw5tylt+yKbx7/TT6CpU0HUj7wGF?=
 =?us-ascii?Q?YF6jnlT95I/T1om0Aa8ZK1Ki8XQ90PNnjVnyyrLGBMqXTpbn1lnKWKCBCewQ?=
 =?us-ascii?Q?4BRDxosewFO+jHKmn6KKZPTCYwgdTpi+wnw4lcW7w3vfw42GgU1lcIgp5FJU?=
 =?us-ascii?Q?Otggw6kh3oP0s+nrDm2W5503CxPGDUamNqQETMllfp0sDKxHT8jMcvegPiBr?=
 =?us-ascii?Q?yoytwb3s7d0sHn7z4FxgLpnX+VpFRRQkBfU17RrBakG/oh1RtWgFN9kYyA2G?=
 =?us-ascii?Q?4/fdlQgLUqyK9sSpFcS5RK9jYs8Ci1T64EVXD1lNtl2j4c6JPUXmvTai3Nir?=
 =?us-ascii?Q?NsuVs1Hi5iCpJLjSzl7ubM7D38FDGpYSM3nnU2BDXVeS/Qxcu7d/jeCcyEGh?=
 =?us-ascii?Q?6ohK1xLuTUpkG7FnQHZNIFoVUXWN/o1iyuLdIhv+bjI7UyqM5D68oR3cqp+G?=
 =?us-ascii?Q?lBm9NvAjED411ZHSTJPAi31yw+CFFwxA0jD1BjG447Puu9eTYtG/h31dyuMP?=
 =?us-ascii?Q?d8AHslQF7Slg0IdRJnePEb79L8024l1w3y2jlJKMxSqBjisLTkBSmslrGgLU?=
 =?us-ascii?Q?fQFpeFoctRbRm842+H9nO/0nc2oY2bw=3D?=
X-Exchange-RoutingPolicyChecked: VXkmNzkWfsh+iLdy/AFpxNygVzkXxu0BkFXxhyrnMjUdc1JplHO6EoNZV2BhZ5T9+TyMu6370xoYcVOibKFbJKetzMbq3Uxt/bmVJBxESQrVCgLlKlnqsvCuzX7Me93Sh2qyK8TA1eKCXWbjxQrb7++DiBAZQQIhZYEZqSXjcmdWA2pDoYajNUSxR38B9+3hPyVz3MNx1ax+f9383O2Xb3R3DstylZV2mpoMffL+IYhy+NGahUYIrWoEUBCKwgdHgOW8fdy0fz/beziQMZMbdCG8sFPnW6F2UfnBFsN597Le7PSDnaoqZjAE8rvDELUxxMIamCqrPK2jLqw1ot2lRw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c8c475f-6500-48eb-fc25-08df554d4de1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:21.8576 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aHw66Xf2mWKDAFudpwjTDTy8KQdaipQXMZCf78Rr6Xh67xRbzIS7eiWUNE5eMGRvNirdmXl1bJGnjOgVQlN5OG/uki/LfW0/SijatoUTsUM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX8sBx51yjUOQp
 9DP/6Oa7cU/mTaeWkwSFb6Y3U0SFxqG2fAXuBoZs7EKZqaLeGpNXx+RPmzegwmCav+nuXKuScrv
 LscD1R982oJ4bNE6DHOgfppDFyjJQsVUYhQY99WA7WCSkbfsgJhcSPd/qORMuiR2tv508sWvJvM
 kdgN+Jl/qjqCMqfVaF4hXKb3U8BEoIP+zCVJeFrk2cg457U0rHA2DfOamiIAdk04mJKhc2srqin
 bZPUsrTkIgiEyusKPdGfT8hWh4d+73pjWBS/hX/NPSCEkkYjg7uDSnnKqltt6NKVoduSc/2+zS+
 oGDdb3/L2tD1ZXAoBEHkCF72B7KHm6bcg7YkZs/2rpq6fQTQi9tuN1uwTkf10XxlcDLvTP6aUVQ
 RiUALhEe4w570dnegS8ctkIiuqSZ+Xl/95wmQpDNG3boReZjB7WuxJOLT04Lhbkm2M/GefPhTZx
 Hyj3Tqwtq5aIayJVVCQ==
X-Proofpoint-ORIG-GUID: cgQbl7RC6J-5iiPJP6H4SCD7IJuAQCva
X-Proofpoint-GUID: cgQbl7RC6J-5iiPJP6H4SCD7IJuAQCva
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b183897 cx=c_pps
 a=1IaZlVIhgsmdv03QAtF1KQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=BNcT4MgLKqsZ0FRpjGgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX2GDT5i/+GfMx
 QaICKiur71rVmVd0JcwNwQDrnZFTHKnA3syhiwuoCGv0jnAYv3XCj4XqCI/mu10LbcFwtpxFpVX
 36ZPZzoksK2dxW3/8rOZKy2jKRfn0Z0=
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

This is to make it easier to implement other PCA led chips in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index d35b566add..08afe974ac 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -678,6 +678,17 @@ static const Property pca95xx_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
+static void pca95xx_led_class_init(ObjectClass *oc)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->autoinc = pca95xx_led_autoinc;
+    pc->max_reg = PCA9552_LS3;
+    pc->read_reg = pca95xx_led_read_reg;
+    pc->write_reg = pca95xx_led_write_reg;
+    pc->update_pin_input = pca95xx_led_update_pin_input;
+}
+
 static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
@@ -698,11 +709,8 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
-    pc->autoinc = pca95xx_led_autoinc;
-    pc->max_reg = PCA9552_LS3;
-    pc->read_reg = pca95xx_led_read_reg;
-    pc->write_reg = pca95xx_led_write_reg;
-    pc->update_pin_input = pca95xx_led_update_pin_input;
+
+    pca95xx_led_class_init(oc);
     pc->pin_count = 16;
 }
 
-- 
2.43.0


