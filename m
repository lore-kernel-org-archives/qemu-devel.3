Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01574606A336
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=LszVcsa5;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=DsZzUOh8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayi2-0005PF-KQ; Tue, 08 Dec 2026 12:10:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaydc-0006oa-NB; Tue, 08 Dec 2026 12:06:02 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaydT-0001jx-5a; Tue, 08 Dec 2026 12:05:59 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvmI540484; Tue, 8 Dec 2026 09:05:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=ruH0KeHShwSclV4jW+EndMpKpI7GwcYG4XvRV9wwT
 2E=; b=LszVcsa5Og4pxupCm4hCVrY0RXmM46VPIoInvMFw3gW1cjyHLM44Yvh2e
 BH/1hbc5RWhuGU9dKT4xFwdbV4vj4peDqyT7AStEHfWkHnPZJlJ2k72Tj0uhFYWq
 /hSApW91KA9gva65WYqGph7F4Ho5sQl6FEaPgzpXO9LB3BEX81dbelfkNcp6oeZV
 zo/Tr3a14oYtyyE4UzCvmlRedWsDkSMuxotAZqUDEZYMlDmiLQUvM1cNSuMHzP8l
 HvIjiBZBAWChHwiO+eFKcaeOCJgAz2lrC/kil03RS576FbR/Iir7rl0ACO8FTB0Q
 2pvoSChE8Y42pHjge0NUkDkO23unw==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021116.outbound.protection.outlook.com [52.101.57.116])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguey-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:05:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qu4QN/se05sA/0KgZF9bheLN8hkI/Su/oa+l1A2GM/KTDjcYRuLeyExoTGEvE41XdGVUSY+0LjpWlG8LVY03Ctv2dRxj26ZZyMPjiLfFdpF4Lk0gnFjnOsJvCTHK0ZdPJdW1eLIVFnv95BO58AtAKsUZ550n9IiIYEqaM8AUk1LhRk3JekEdRqoBhGUAV6JUXiMnXTR21vHbGZZH9PxWBy4U36BIp+t8qq84gEG0QSJVo58wiE+sazpQl3/fDnwcZudDRdYZeD8ji6VlCtt14rsa1679eeSOJk+LpCUUrYMH6BapjS2k469FZBzcMIqDYZ6s56Bv31a6oGu2IZNvJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ruH0KeHShwSclV4jW+EndMpKpI7GwcYG4XvRV9wwT2E=;
 b=peVsrLKkFiNsjk7K8b6Ak4aHHz+Fc6FjwuSJ/ljjXRNAlgak69+7caXDb3cQp1Pj11GS49dI4uUQ6nm4LXF4uw8g6uT45mv8F+hP12sUse/qbWO5I0HsnHiUyljIIdZHg99uBLfr5r98Nuae+MWy+yB5Zce6/aI/dPH2i4mrpg2MvavRaHOLDy7Xdkv9SYSnPLPmU/9lbv4v17TcKcCXbCTt6XJmVBEhvnLrkBTAX7VMTxSkbqIsei8GPomrMR7636BPneo2Q3qLzck/bl71L6ExY4ZdZYC2K4b65Qe6vaUGVSPqnIAO+A/pU3HK8R/X9xlWsCp9Q/NBsXbQbLMUaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ruH0KeHShwSclV4jW+EndMpKpI7GwcYG4XvRV9wwT2E=;
 b=DsZzUOh8e427AcWlczf2JoxSo5rIZUSkpHRe3/mSaq51QxZFDIOPQajiK8J9KjXXHWiIDksU3tBZWDVrIypQsr5LrIzOTXMYFRb6iSojLWCm36k5Vg6UfhxhUo8PnjMzB29NGcwgEfoE6T2mkru/v/WPD2gBm5jB5ocVYp9ilbB8xHn5s6pw0NjrUovdBMIUahl5FdUZju/Cv4j4vyc125XqGl7zpkYqXRQYOLroqtmMqY2J/PL9/5AqKha++zzpr/ooKo4GB56n6Pmn9dYA16fgn59z0kM6Yuf9aAUFlX95a1DxwUF17BniA2tlZBJJDkiG0KCKlGHrLDFNi3olrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:05:04 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:05:04 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 27/27] hw/gpio/pca9552.c: rename to pca95xx.c
Date: Tue,  8 Dec 2026 17:00:24 +0000
Message-ID: <20261208170322.2021845-28-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0080.namprd05.prod.outlook.com
 (2603:10b6:a03:332::25) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 566238d6-5697-4abe-ba13-08df554d6740
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|921020|261028144727099003|261102123227099003|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: +xOJOfT+viIqa38AZIXi6Us1nX3gIpnXov3WtJd8Evp6BDtn3GdPCiv+l66NcwIIcnaGdTAQ2GYO9Rvbqazm8Uw0LnRfKzdHa0Lu9REdkztoVJLFUCmHvNzqCwKNyOc3wRhFUS3n7ckjBLjWcsbaQa0KxMqMGnS+SDaWLA+rle9VlDBXv1Bj/qCwF6OlwYxf4Pd6GF8JmEdgIOv9oB8zAnlirsVM1V52jAXF7NM2eCt8gV354FPbmCtB6mggk66AsU7um0eCLgnlCRUe2xvdM7ZU4SV8jFrwZXrvoHGYTG9IssJRVYfd+e5a+dAsVnI0tJ59OmeweW5UHUZdKX4ftfizoRa/NNU7krWzUx58XyhYN0bMdH/cHIFZBbICepvhlXofx0s1ZS00lNh34hGWnx4l3m6dSHYP7VDdvGdF5Gc75+hGLXkJUoueVn/MaQIwkuMrvEc6NZpRXQt+NP851mi81gouJg9rGuQfI1OJMEmEAM8x6Suoq1VWRlMP8kIUKCpjfH4os6mfqA/yI6Lf4BlOI6IlZQhGioOclDd2RLsmbRLOirRP9Q9wkDF2ge90iyAgl2px4VhsFHIMLW4QKXs36ves9XobmH8jKKBV9w6L2/4txSvtQhRcOAAZAR/TMnvw9ZOFnOilj3xXaVuMw3MuHHihj0GblmSs0Cz9b5x6ddhGJaMN6Kef7YiJQnHgt00yhz2Xw87BjB7CZmpK0w/UIHYdnbFIJtcuvjNgdKU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(921020)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4um4YDv0XWPLximKG8p5+CkqK+Lvg0YH3HxxXmxXv68ABJLR3YoqvHBEc9PN?=
 =?us-ascii?Q?BvI4BS8K1wKQEtSV582a9FgDa7CohWIbW2AqMkzkwL9O0Vl3Im7ht3rL00dN?=
 =?us-ascii?Q?iXutcL3IM836Ef8qSmHI66apsN59a3QbMygBGMcVc7fJnrEFfaoognxqytwg?=
 =?us-ascii?Q?Jv8atK4QsRk0jIH4qsyBZe16Ra2fht0Y9zKN7NGwu8uFzUVhgaPPZNi9xV2I?=
 =?us-ascii?Q?C8dCBa7MuL+3eT0vxYJadeieA8AxIHO1rH8bnZRpDnB75rd+MCOLBQ4uXT4z?=
 =?us-ascii?Q?U5TcON5XW6lIqRRUElr0ZyVkaWm+kK0r6BbnfD6nNnrKxlGg6Xf7F4UyOCwv?=
 =?us-ascii?Q?rC3rGcXrdCoyJoCp8GTLxWzz449EBVlDYTAmqKvHAxOZHpCX0YUwCaoeFs/u?=
 =?us-ascii?Q?EGyXoE1Ndl4NyQscfHudR0bt/RUW5q47QIPhpEBkGWykuxhMeSdpPBvoGnS3?=
 =?us-ascii?Q?9HEPUwRBfqirIQRx9H/9TwKHKj6OUYYJIuLTKdG4IJfZ6zIbhu389zK1M2b3?=
 =?us-ascii?Q?fiT9OUI78m5t9KhdGzzobXTCvU9xWsR71mbPCYeDgfNcsGGRhN7orOssIkWb?=
 =?us-ascii?Q?H4kR5Q19pRdIiQ0aEiOMlofBK2K3Bf5zMm0B5NmWy8eV9ePm/View1gvXeEw?=
 =?us-ascii?Q?Gvrng0w6lObbujNbLsxg7RxJ9h/pBOxCgGHw9Zyk5Osvv5n3sEeODicxZ6D4?=
 =?us-ascii?Q?jBdrf+CVhigNlv9tLnDgbwNNtbXRzMbXhWyjnpjJyTbEDSsJh1IlyYuK27Yv?=
 =?us-ascii?Q?vZfUuPfzjtvtyF4bsCZ2G11BVlZkXt9gJpZDd1lVCEgv70fI81jzt3f1yRbh?=
 =?us-ascii?Q?5ikSHX6Xaeb9NTK0MLyqplxkuo1kz9uLVdSWV/7J7AGC8axnBFNyA8uzhvDs?=
 =?us-ascii?Q?3sU+WXfmh8PJ/N0OSG8EEKhH8a9jcufVi8yZDgiyAnCD528fJrs4dxe39PnV?=
 =?us-ascii?Q?gZAWJaJa7M79OIaVCw5CBEKgVKBBBZjfzF+HiS3HfuM0zL4AhmjIq6x4f5go?=
 =?us-ascii?Q?7zqLJSws37vBvuJ4Z+dv8FvyLx0EaoculmcISmPJdx8sDQ6eW4lF/mVdw2lI?=
 =?us-ascii?Q?X1d5ZxmRIDk18vNd7F+nBmbA9XkNfuZUwXR9eT2bMIsPu1aD3x65ScqCC1FJ?=
 =?us-ascii?Q?Q7fBiFRBUIJQsRwAbuJej7GUaEt0DSjoXn7XzrXgfKgf6+pL0oETH4PEV5KB?=
 =?us-ascii?Q?W70z9//kAmLay3fJXW6We81v/rRwcSxxFH+/06HW/9RPCsV1n1nX5afLRL9f?=
 =?us-ascii?Q?pub8HN8p175FEXfRIVd1lUOQp37cC/l98J7mVuFwqOOtq5Jdj748S+jq2kBt?=
 =?us-ascii?Q?IeXFSMCbAcldZaT37504v2GJhO+Qcl0WsxhtZBuvWtQXcomRS0MC5PZguz5S?=
 =?us-ascii?Q?HdVGzcIIb2uTl6q7yyckWzf5hK9NEdyunH0aZ3BrrqT/NjUYQd0jp/8iwXKP?=
 =?us-ascii?Q?3OHWVc/IaWWSRJ3shoYXlAMq2LOUrtg1EEVy/Ggv176HUy968FgJBCfO75A+?=
 =?us-ascii?Q?ZSR3465nYZXGljGlGtWxq/M2tgsYeEtLunavjroGRLxtFHdBA5m8Hc5zqYkY?=
 =?us-ascii?Q?QDkRjrxyZ4oE3HZnnxSpZpIPg0N7RnWHGqHQb/TW8Igp4bQ5U6fsQcx3c5X2?=
 =?us-ascii?Q?6fSvD9bIQnSTyTHy7syuoRXJjWXpOV3xfA1i8dHLlNtRVKlH3IH7F8lKSUXm?=
 =?us-ascii?Q?cAYZ9ASEzDAjp/xOdG5kWGIrwTwEyyYrHCo2ZUqbb2yYMyQ2Si5pTwBmE2lS?=
 =?us-ascii?Q?Q7/vcCTCY7+SCBU+5E3+T+9g9pPrbFU=3D?=
X-Exchange-RoutingPolicyChecked: JSuH4vIAscMOj6McOw+DZUouyaLnld5ZURaRaZB4X+H5DBL5p1S2BtNAdwaX0ySXkUIWQaTB/VVDi5VeseKvSdyRuWCm9GAlPTOOELUWRmMltf65uAISbGWWgXgVT+xe60eqInxGJOH9I8+fEw5Gua8Vo0MhvtudtxAc2NbZ16L2jEcNMR55cnRfuBfZD8nLVkLgN7yi/7pBD6cT4PuBQJ7vZ5xS5/lBwnEsKJe7h7tXEH1+egOVklj7dfNIwPlbwOK1JkygMqai0MMcCYJ4ioNisL6LjK+uKX5PgpbsvZMykzsqz7AD+E/wcTnl861/Int5BLeqI6GkFgan07sTWQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 566238d6-5697-4abe-ba13-08df554d6740
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:05:04.5990 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z3ONuE24ucv0PLvjiuEedxiZrarRAu4YupiD86Ia7sGZ8p70FMi43IHuWmLesjIpelhgWnn9Ap+fvhQeonlXqckCrSLTYucA5EH343KZJVk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9f97kYGPNJRh
 LRILKX7iqe3tyWcAzYjJE2iwBP3J7z/2EzxQY//56l5jg8x6AlwuPmlZ3eBV7r84jB2NQWpEwff
 /+5YLKK5L1h+F8nC45fh1IeT7G78GtA=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1838c6 cx=c_pps
 a=VPmHu6eXMPg+68oZcjUWEA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8 a=pGLkceISAAAA:8
 a=_yytpCKK07cMshcMilgA:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: CKmCuly7Q6qMg1nqk9mIq8PN7sptzseF
X-Proofpoint-ORIG-GUID: CKmCuly7Q6qMg1nqk9mIq8PN7sptzseF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXyPvayELvXQpb
 quvSGMYsVN9E7BZtJgkpaqVrsJ2/ThhTkjqVKZRGlPFSJmCwRZTdSdU4lH6nis3Rn9FkILMu/wu
 uXE9xYIF/FBgrFRtMKGOMBFv0FMKwzrx3tvgp5PqYAyDMAcCpQei1Nsh36rhC2xdvCzreNgDoPr
 b13k2bo5LThN96F1XNNGXHn6uPtRpWhaG0nsFrfUSFtLJThLIKcBQ64Ly1mVfRVJTrJxiSFe2qf
 EU8GNzxGlqPHILntTAtEwfoK34oxLsJQYJUXouR+73cbDk+VtEBTRe3mdYiBmjuYYYL/10ywkXA
 uZ25poZYnnyMaLAaQaxl3gecIwkRALORmAy1ScLc1fUwZR2dL/kWVeEPVNXWFtlqe8fF5WKPpR9
 X6IS5ZLiOPxJ3qXz5V+G0H47mfWE6/PJAiY9gDFGVZsvmMVGcBM9QtdRDivPdkx1TPUtbUoKn9o
 Srr+uJcEm6WLzIWxFzA==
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the filename and its associated include files to reflect the updated
nomenclature as well as the entry in MAINTAINERS.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 MAINTAINERS                                        | 6 +++---
 include/hw/gpio/{pca9552.h => pca95xx.h}           | 0
 include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} | 0
 hw/arm/aspeed.c                                    | 3 +--
 hw/arm/aspeed_ast2500_witherspoon.c                | 2 +-
 hw/arm/aspeed_ast2600_anacapa.c                    | 2 +-
 hw/arm/aspeed_ast2600_bletchley.c                  | 2 +-
 hw/arm/aspeed_ast2600_catalina.c                   | 3 +--
 hw/arm/aspeed_ast2600_sanmiguel.c                  | 3 +--
 hw/gpio/{pca9552.c => pca95xx.c}                   | 4 ++--
 tests/qtest/pca9552-test.c                         | 2 +-
 tests/qtest/pca9554-test.c                         | 2 +-
 tests/qtest/pca9555-test.c                         | 2 +-
 tests/qtest/pnv-host-i2c-test.c                    | 3 +--
 hw/gpio/meson.build                                | 2 +-
 15 files changed, 16 insertions(+), 20 deletions(-)
 rename include/hw/gpio/{pca9552.h => pca95xx.h} (100%)
 rename include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} (100%)
 rename hw/gpio/{pca9552.c => pca95xx.c} (99%)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..c50045527a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1726,13 +1726,13 @@ F: pc-bios/pnv-pnor.bin
 F: tests/qtest/pnv*
 F: tests/functional/ppc64/test_powernv.py
 
-pca955x
+pca95xx
 M: Glenn Miles <milesg@linux.ibm.com>
 L: qemu-ppc@nongnu.org
 L: qemu-arm@nongnu.org
 S: Odd Fixes
-F: hw/gpio/pca955*.c
-F: include/hw/gpio/pca955*.h
+F: hw/gpio/pca95xx.c
+F: include/hw/gpio/pca95xx*.h
 
 virtex_ml507
 M: Edgar E. Iglesias <edgar.iglesias@gmail.com>
diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca95xx.h
similarity index 100%
rename from include/hw/gpio/pca9552.h
rename to include/hw/gpio/pca95xx.h
diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca95xx_regs.h
similarity index 100%
rename from include/hw/gpio/pca9552_regs.h
rename to include/hw/gpio/pca95xx_regs.h
diff --git a/hw/arm/aspeed.c b/hw/arm/aspeed.c
index a7cfbd6c5e..b033af52b7 100644
--- a/hw/arm/aspeed.c
+++ b/hw/arm/aspeed.c
@@ -15,8 +15,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/block/flash.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "system/block-backend.h"
 #include "qemu/error-report.h"
 #include "qemu/units.h"
diff --git a/hw/arm/aspeed_ast2500_witherspoon.c b/hw/arm/aspeed_ast2500_witherspoon.c
index c69065846c..06ad3c262d 100644
--- a/hw/arm/aspeed_ast2500_witherspoon.c
+++ b/hw/arm/aspeed_ast2500_witherspoon.c
@@ -13,7 +13,7 @@
 #include "hw/misc/led.h"
 #include "hw/sensor/tmp105.h"
 #include "hw/i2c/smbus_eeprom.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/rtc/ds1338.h"
 
 /* Witherspoon hardware value: 0xF10AD216 */
diff --git a/hw/arm/aspeed_ast2600_anacapa.c b/hw/arm/aspeed_ast2600_anacapa.c
index 25578db589..9fa8944993 100644
--- a/hw/arm/aspeed_ast2600_anacapa.c
+++ b/hw/arm/aspeed_ast2600_anacapa.c
@@ -12,7 +12,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 
 #define ANACAPA_BMC_HW_STRAP1 0x00002002
diff --git a/hw/arm/aspeed_ast2600_bletchley.c b/hw/arm/aspeed_ast2600_bletchley.c
index 0e746055a2..e73e61d1f2 100644
--- a/hw/arm/aspeed_ast2600_bletchley.c
+++ b/hw/arm/aspeed_ast2600_bletchley.c
@@ -10,7 +10,7 @@
 #include "qapi/error.h"
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 
diff --git a/hw/arm/aspeed_ast2600_catalina.c b/hw/arm/aspeed_ast2600_catalina.c
index b15d932086..97c84cb4b6 100644
--- a/hw/arm/aspeed_ast2600_catalina.c
+++ b/hw/arm/aspeed_ast2600_catalina.c
@@ -11,8 +11,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 #include "hw/sensor/tmp105.h"
diff --git a/hw/arm/aspeed_ast2600_sanmiguel.c b/hw/arm/aspeed_ast2600_sanmiguel.c
index b0935683e2..5907da8778 100644
--- a/hw/arm/aspeed_ast2600_sanmiguel.c
+++ b/hw/arm/aspeed_ast2600_sanmiguel.c
@@ -10,8 +10,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 #include "hw/sensor/tmp105.h"
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca95xx.c
similarity index 99%
rename from hw/gpio/pca9552.c
rename to hw/gpio/pca95xx.c
index 45aea7b87e..01ac8ff845 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca95xx.c
@@ -18,8 +18,8 @@
 #include "qemu/bitops.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/i2c/i2c.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "hw/core/irq.h"
 #include "migration/vmstate.h"
 #include "qapi/error.h"
diff --git a/tests/qtest/pca9552-test.c b/tests/qtest/pca9552-test.c
index 3718dfbd22..2071273eef 100644
--- a/tests/qtest/pca9552-test.c
+++ b/tests/qtest/pca9552-test.c
@@ -12,7 +12,7 @@
 #include "libqtest.h"
 #include "libqos/qgraph.h"
 #include "libqos/i2c.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 
 #define PCA9552_TEST_ID   "pca9552-test"
 #define PCA9552_TEST_ADDR 0x60
diff --git a/tests/qtest/pca9554-test.c b/tests/qtest/pca9554-test.c
index 5366e71984..7e0d82df85 100644
--- a/tests/qtest/pca9554-test.c
+++ b/tests/qtest/pca9554-test.c
@@ -7,7 +7,7 @@
  */
 
 #include "qemu/osdep.h"
-#include "hw/gpio/pca9554_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "libqos/i2c.h"
 #include "libqos/qgraph.h"
 
diff --git a/tests/qtest/pca9555-test.c b/tests/qtest/pca9555-test.c
index 84d771bcbb..86991d34ee 100644
--- a/tests/qtest/pca9555-test.c
+++ b/tests/qtest/pca9555-test.c
@@ -7,7 +7,7 @@
  */
 
 #include "qemu/osdep.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "libqos/i2c.h"
 #include "libqos/qgraph.h"
 
diff --git a/tests/qtest/pnv-host-i2c-test.c b/tests/qtest/pnv-host-i2c-test.c
index 176e7365da..a3a304b160 100644
--- a/tests/qtest/pnv-host-i2c-test.c
+++ b/tests/qtest/pnv-host-i2c-test.c
@@ -8,8 +8,7 @@
  */
 #include "qemu/osdep.h"
 #include "libqtest.h"
-#include "hw/gpio/pca9554_regs.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "pnv-xscom.h"
 #include "pnv-qtest-common.h"
 
diff --git a/hw/gpio/meson.build b/hw/gpio/meson.build
index 8510fb09ad..187a23b67d 100644
--- a/hw/gpio/meson.build
+++ b/hw/gpio/meson.build
@@ -2,7 +2,7 @@ system_ss.add(when: 'CONFIG_GPIO_IMX', if_true: files('imx_gpio.c'))
 system_ss.add(when: 'CONFIG_GPIO_KEY', if_true: files('gpio_key.c'))
 system_ss.add(when: 'CONFIG_GPIO_MPC8XXX', if_true: files('mpc8xxx.c'))
 system_ss.add(when: 'CONFIG_GPIO_PWR', if_true: files('gpio_pwr.c'))
-system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca9552.c'))
+system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca95xx.c'))
 system_ss.add(when: 'CONFIG_PL061', if_true: files('pl061.c'))
 system_ss.add(when: 'CONFIG_ZAURUS_SCOOP', if_true: files('zaurus.c'))
 
-- 
2.43.0


