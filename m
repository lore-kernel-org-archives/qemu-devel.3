Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B9D606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=WJyWgjuF;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=nRUmbHQJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdx-0006QT-DM; Fri, 18 Dec 2026 12:21:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdr-0006Ik-Uy; Fri, 18 Dec 2026 12:21:16 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdp-0000kl-RT; Fri, 18 Dec 2026 12:21:15 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu03U4112970; Fri, 18 Dec 2026 09:20:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RerqVvIDXzd+fmcdrt7E7kehTtWXmj/CxUamDctjH
 0Q=; b=WJyWgjuFH204r9fZ+OMCU+GArUodhenTBpuLmrs3N0MOel/7r2QnAI3Hf
 XW9eNj+5ZBx62aAMJQ9DoyFstWtLX40MAt+jrc96W+2vJVp3dSiLM2f7EfrUe7/2
 Lgr5AlIJEBatqvUTBWY2OtdW0nTsvB5ujjq3WaJE/OnXkCYQ+6vpn7mTVjRN4aLV
 SznWN2lvsEnon06z7/B8aM+T8fbaTYgCRU4rDZ9N8InywESDgLqU+IXBf4UQHCIY
 hpkgZTmPLYUVngI7WbWObKDLLc9xR7JnrI9kK1C6nAAd52328TpIU4OOOc/tzcLL
 /qcGXGDQiklufcAaTmVtaoDxDs4Bw==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020078.outbound.protection.outlook.com [52.101.56.78])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkvxe-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iLlZJZdWDfrfa0dAL97b3Si8xqoRflkonjtFQOhDaunDpsO+9xyYtDEeP5GM0uxvdIndJhf+7zuSfPfhnD/7roSoiwI0yyveg3fzyseWbhHMSQWDIXRNIBX4jxCxTIQqhlKaHTpZA8E0gX5iOVaiLZrNmUOSXksOpUseREw7es2260uX4CpG5Y5SWYmDf1x7p9zdCBryJEqCPPF871teBFTtQkTSEHPVr3uoPKjs/Qi9hwuDwFHgozQHXDoBPgZcWtZhG+E3cJ9tA82eoJgD27IP7LmTcnYZ2DTUk+zjU8+hIEiJ2K0i4Kpg7Qmu1IOa+TfMN3QlxD8cGr6XI0Gq0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RerqVvIDXzd+fmcdrt7E7kehTtWXmj/CxUamDctjH0Q=;
 b=VOUE+dcMP2nISjkWkZVJOhT2JkadrMevlskyDLGbo4s1D1uPlEGBCj0DUg/1wHMKUn6ssCEz5NvtiqQRJGHhWT/pgUbNfl7wV7sWDSXwxkWQgzZH/XVHxcvGhAzb0NR3Lwch9Xo7vD3P9aYznWAMr6ZLuMfYxfQ67elD/eIEQ/VS2Xqn62YnNMvYU7Wbgqy04e+CtEld6V0J5ToJYFD+EUsWOtOv8JTxMLqxfS2gwk9/tY1JoL6Uos4Po4LB/BQl/iW/rHLf+iNaBlLyF8WZdaWftNR8TuR2Sm3d3BsAy7tjvFRyRQ3ArqCkZX7T/1Nm39UlBAoyayRZKRZvClijZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RerqVvIDXzd+fmcdrt7E7kehTtWXmj/CxUamDctjH0Q=;
 b=nRUmbHQJPV3wvDJGtFUwwKr54shFyGDvbPFCmUgo3dqdAb9/YishI8H7h6rKc5cNcYSkX9LuW19RLQAxFJfoYgZmY1c+IuxJqfrhYxFRlsofgJeCVSyVo/NI4YlXZepcPMDd2C0QtHH5f12iGB8ltU2yaenQtlTNPXtAwEhXfYOuEamJpMx2z02xUh9Yni1r8rvvFjM+88RTbMaHr8JsOGNBJyuVRmzU8P3vJ0ehXGVkq1suvUlXAjml4xZTZhDemZDkhOmzDDtuROFhN2G1zHayaQQ0huoE5yb061TU9LDcR+dblUdxaldYEQQCChfbsvMFu25lkj1ikBu4cDsjbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:55 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:55 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 07/29] hw/gpio/pca9552.c: add write_reg function pointer to
 PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:32 +0000
Message-ID: <20261218172024.793692-8-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0012.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:19e::17) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: e511c803-77de-4be0-656a-08df5d2b45f3
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|5023799004|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: x4B0D8GlTrC3xpCyKDLwvSKX4b7zDyNeeG5DYDxEQgNkByW2S4y/tBnDoUgoFYdeqAk21BaP/kkhctme9hSHNbLfCbqYWJxYJAyXzA3guKcKMWtRaH2g5B/wMtxv2576zo5JNMJxwChobIVG+gNrJZVHUOJt8xWCEqZpZQQYuwLbpAw3CNk3ojElXVUOBPI9aOlThvuwXZAt1XyaaQVZqgaoirmh8iKUQeqGI0o5AueP3FhDctYCeRON0A+Hz5shFs7PUtQdG73VWUYwNRJnlUoe0qRRVoUK/pCD9Td6P2qosEhUeyfi6Clmc00xII7NijR3p9kaej9Ju/Euqb5plr9gINlk4A5GSKaYbcEdX3ly4qkWQQuQ3cN/kADBFRCohLjAnpA5Z0pKTWV4T+CeaSH1NoJp/zbmKossCM2K4F5J7ngydXQgwykBOHGqajaMF5LAqvEs0PcF1KHCcS7Qoqok5ZnpJvjstq9Qyrhr3eKZ/rRbhHA3KpGRib8dBa/lFOTwqo3JdRewMoDj/RBkkI/ZiLmuwVPQrj9xYgB2mqm8UwukVAUMKZp6fATaamvDQRiu5Kg4NbggMuSHvbEZPLJeN77mUzw6GnN4mdR9Un7EvxFp0xEC4Z2UoZ8N8BFZ0R84uuB6zCQF7LSdrFIcqTuaiCbt441AzdKk69KYbhJhckfHbZqmkGoXWW9oDO5pg+Uk050qeYd92344FX32ZzKoGFVWiaFooH+dhhgmbEHQ8bdT0mPTNqA6Cm/wRpMI
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eMXZbLjmnPu0i/POcnbZlFHwxDd0uNhGWgOD33PcBnBZ4k2OLY/BfqIlV914?=
 =?us-ascii?Q?0LNuzPOkZqRybP/D3tRB9FqmUMn+NrwrK+tg6oNjKixgYYzwWYe52N0t7+gZ?=
 =?us-ascii?Q?A8iPzX0l1lPUa6MxRd7PAy4MfXzvJ8F6Rzsnf1CegMdTpYEUjxh9sGOX/N+m?=
 =?us-ascii?Q?myCcz0DV/pbzpQ+c7//NFjGcCFWco/QH6q0dCzEk1tHTnAo3lf5DClWjt4jS?=
 =?us-ascii?Q?AS5p3mhum/FWb72+enVbmhbxx0Fm9nDRKkcy2CJZSHP6FbluKIlzq1zHulXk?=
 =?us-ascii?Q?DR41/cijzgf+srYKM9ft6Vk0Z1tT1zM8+22i+khYFJ5QkLktDcACVPuVh7dr?=
 =?us-ascii?Q?uE7zVyiLC8puVq2T4IbW22YyYNnelERBZ+m6IbIOg6km9vQdwKEyfuZ6z8zL?=
 =?us-ascii?Q?aKOvUwME/O0npTwWW1qJX2UHSkodlNt2LNiRNmL+IEnEew0jWXY3Lt43mt0v?=
 =?us-ascii?Q?hYENclTThp0M1Lm2bse6FkzO4N2FlfkrUDt7a/Jv2oXeN7YTbjKIJSHb2mQ7?=
 =?us-ascii?Q?BmkW9AM/K7vEad433DEOdKiL27CjjuwtCo4zwUKIiLKOronx4TEoOe+nBApi?=
 =?us-ascii?Q?LkkMrEzJeP6WWJvuLWi1gsVEhFJxTQtIXgFZ0bU+wpLWAUxro4MWTxnc1lNd?=
 =?us-ascii?Q?AKG0xSqvgPNZrFzLvZh6NLq2PeEDCujwZoCBSAPDJRFvY9eZd0fs7I7nHOXU?=
 =?us-ascii?Q?o9otkeyTCe2QQyrwdSquDlH70s2j7LghanTN4uk4/SqMLXEY0ITlc8cly0YB?=
 =?us-ascii?Q?DPiZXIN2x2vRT3DNF4d88t98HvS+YXeaqg5c0/bOngU3UR4tXcOv9p657SL8?=
 =?us-ascii?Q?jMF2u5PWM9Mg9qjRlgOHFV11Nb5BBFd9QAGZE01tFVNYaXGzRasisRzVMumW?=
 =?us-ascii?Q?8fHFA2+KTwoNiv/RZ9t5CbLniJu3QteLrL3tWz01ockB6P3nvwvDXkzzRGyX?=
 =?us-ascii?Q?6gdhH9cMkjFfWyU8aVYipxE2UDBtB2+KOkAVm5du6CmMm12kZfIezZJxFk4/?=
 =?us-ascii?Q?lMyeFxWVMjKGM62mlCXYUV/9VFUpvMjKPHy0EI4KSwOhtcf2jj3ylIWH4pwF?=
 =?us-ascii?Q?MrR6vIdGb24Ls3Onbgdaq8TF99/AKpeajkrAAoyLAF2b8AVK/ZtLwaJQdjWQ?=
 =?us-ascii?Q?8rQulq+Ax1ZUyuBE1FxXeekOYPIUpuEG9GR+LMReTlsfXfooA8XsYC87kNmv?=
 =?us-ascii?Q?+niq/2ohzGCc0OW2YLEyH+beMqK/1o1Dn4Ow9CER8xRHI+EfJh6j29E6GffO?=
 =?us-ascii?Q?raGIs/OpbXjvV4nEarhegpu+BhHKzjStqoX9EA53hHRfGJPrUzqGn1b3P9OP?=
 =?us-ascii?Q?blnPFGMNsWDCpCQpt3wj6UAJNq5PlYBlcg/0aPLAlWQYewEI/EBFD1d6irtL?=
 =?us-ascii?Q?+5hxUj4inGVPPiukm0wgeyYPtTx5uKoa78oxOUgVVFdWdAxDSWBZTcy1ttQt?=
 =?us-ascii?Q?2eRzj2ctBm6iGdTXjMxTJ78gpmB/qWoqVETMZkT4BGc9HcpfrmtK5PlJM1oY?=
 =?us-ascii?Q?06PfR25nEq203ayNDy5bYRoa/K/d3sns89vWhqUwNxdb5t9k5wXyfxPYvzbp?=
 =?us-ascii?Q?sgTmPf4jzoIlpfNinDgfKfMSE8U4aLpdTYl2dnEszsjA6aD7Ms+kNdllBWf5?=
 =?us-ascii?Q?VnRnT0PSDA7YWPrj3UMWknrXHUW1Z76wpDLwnp9Tqz38IYaNeoMy16LF0AUy?=
 =?us-ascii?Q?Z4BCrPUFjnSqhef3fEyhK3UxfMqH4xevW2/F0UyTN/JhKtqzL098R0qix6XJ?=
 =?us-ascii?Q?r0h++n19RTEru0XaFYewAFJuf/G04fo=3D?=
X-Exchange-RoutingPolicyChecked: GSQwFoNvUa74Ciuhrbfq0yKemVU96MNjiVeUepmi+U7GeNqCvTjY3tvT+/m8PTwTSlkYq/knP8j/83szyuOE4z3TXJnbEakmdaWvAULkpevDDspkTK45B+DPUIArwZm3JlCIhM3QW5DKO/KuxXD4oxxBFks8M9IhTzh+GhGtTrvt/RDN6vVYhlXAl3Vm28g8QZ/fWydjL1X5PHnr0RymGAe5tg6knL8lGxVTtco99clKgDLi9iPYL0ahPVnaTn9BHyVtWp60n/IP5WpPWNY0T/ZDDjFV1AcwSXJ0A+nts9hkYxEZFOCO1tYivE9It4sQEXRqvvFl1ZugJwmfQ/+rog==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e511c803-77de-4be0-656a-08df5d2b45f3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:55.0861 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jyi2E/Oc4EQR+BXRiE1ZzFi6Knb6Xm+Jul+91BqSnCTUk03VD73ejwplFz9eHlfJi0RJmwaeXW4wi/E7513YR7+mFmCiikABv3UE9ggDUtk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7OlKEymYAB7M
 6IgYzyrnsTyiJUTAfsaqkuylInfzl/mGcmXJPTtcKKiPvR30gDE1++AlzXRW+SyM8rtETwGQ8y9
 hs5ogtHpilwNSOXukC3Qst0u8i9e3KA=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256b78 cx=c_pps
 a=+st+RhWFlpwsdOuRE3jNSg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=Dtc4TaJRKQYhKTxdSdAA:9
X-Proofpoint-ORIG-GUID: L2gibrOzztN2I7Fz5GSCVJf9omLj4bx_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXxcKpT5YhhpKj
 lOXG42xOdsiludrkuKdbhyHBmDJc3SIscLn7YsW17p3LPNR8zDkAxSuktYKtwfQcbPqdGxDYJH2
 B9JJZnO5Kct5Ksd2ALLttMaTXQ7ppPRxYA/h2nYhjLfXzRuc1AoaLSN8c/YyXR5umo4cP6Lm1uw
 O4UqEKZdH9pg0WC4XZ8AC3EjshUjIopO5fnfFrridQ5vxmkDESQoOXOFa+YRZU8KNr5wzTlc+sq
 SDB12DfRBgBpw/oz/UUtepKnYMKD2v6JbAcZGqrYGc9Decvob2RoXWfRw01eWHgdqzkU/pFZxuM
 w8CSOPoul9nZ+cKlC/dPj8lpZfO0k+0onOL8JT48dDnkcpJ6qm84QJ+ikkrxkN9ipsdWXopcMiN
 WYPry3lo4dtzma7xXMlBMP//0BN6VlbgukbBmXn7C4aI9ysExMg4Ww+IfYCmLtFqbMBFJ7CZhIZ
 bJ01bSUE6xHtWlAAIxw==
X-Proofpoint-GUID: L2gibrOzztN2I7Fz5GSCVJf9omLj4bx_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split the existing register write logic into a gpio variant pca95xx_gpio_write_reg()
and a led variant pca95xx_led_write_reg() and use it from pca95xx_write() which
has been renamed from pca955x_write().

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 76 +++++++++++++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 29 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index af8e9c97b6..b0c0c6cbb2 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -53,6 +53,7 @@ struct PCA95xxClass {
     /*< public >*/
     void (*autoinc)(PCA95xxState *s);
     uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
+    void (*write_reg)(PCA95xxState *s, uint8_t reg, uint8_t data);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -212,10 +213,9 @@ static uint8_t pca95xx_read(PCA95xxState *s, uint8_t reg)
     return k->read_reg(s, reg);
 }
 
-static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
+static void pca95xx_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
-    uint16_t pins_status;
 
     if (reg > k->max_reg) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected write to register %d\n",
@@ -223,31 +223,7 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
         return;
     }
 
-    /* Handle read-only registers */
-    if (reg == PCA9552_INPUT0 || reg == PCA9552_INPUT1) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-                      "%s: unexpected write to read-only register %d\n",
-                      __func__, reg);
-        return;
-    }
-
-    pins_status = pca955x_pins_get_status(s);
-    s->regs[reg] = data;
-
-    /* Update GPIO state if this register affects outputs */
-    if (k->has_led_support) {
-        /* PCA9552: Update on LED selector register writes */
-        if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
-            pca955x_update_pin_input(s);
-            pca955x_display_pins_status(s, pins_status);
-        }
-    } else {
-        /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
-        if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
-            pca955x_update_pin_input(s);
-            pca955x_display_pins_status(s, pins_status);
-        }
-    }
+    k->write_reg(s, reg, data);
 }
 
 static void pca95xx_led_autoinc(PCA95xxState *s)
@@ -313,7 +289,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
         s->pointer = data;
         s->len++;
     } else {
-        pca955x_write(s, pca955x_cmd_reg(s), data);
+        pca95xx_write(s, pca955x_cmd_reg(s), data);
         if (k->autoinc) {
             k->autoinc(s);
         }
@@ -351,6 +327,26 @@ static uint8_t pca95xx_led_read_reg(PCA95xxState *s, uint8_t reg)
     return s->regs[reg];
 }
 
+static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
+{
+    /* Handle read-only registers */
+    if (reg == PCA9552_INPUT0 || reg == PCA9552_INPUT1) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: unexpected write to read-only register %d\n",
+                      __func__, reg);
+        return;
+    }
+
+    s->regs[reg] = data;
+
+    /* PCA9552: Update on LED selector register writes */
+    if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
+        uint16_t pins_status = pca955x_pins_get_status(s);
+        pca955x_update_pin_input(s);
+        pca955x_display_pins_status(s, pins_status);
+    }
+}
+
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -423,7 +419,7 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     reg = PCA9552_LS0 + led / 4;
     val = pca95xx_read(s, reg);
     val = pca955x_ledsel(val, led % 4, state);
-    pca955x_write(s, reg, val);
+    pca95xx_write(s, reg, val);
 }
 
 static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
@@ -444,6 +440,26 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
     return s->regs[reg];
 }
 
+static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
+{
+    /* Handle read-only registers */
+    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: unexpected write to read-only register %d\n",
+                      __func__, reg);
+        return;
+    }
+
+    s->regs[reg] = data;
+
+    /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
+    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
+        uint16_t pins_status = pca955x_pins_get_status(s);
+        pca955x_update_pin_input(s);
+        pca955x_display_pins_status(s, pins_status);
+    }
+}
+
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -651,6 +667,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
     pc->read_reg = pca95xx_led_read_reg;
+    pc->write_reg = pca95xx_led_write_reg;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -666,6 +683,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
     pc->read_reg = pca95xx_gpio_read_reg;
+    pc->write_reg = pca95xx_gpio_write_reg;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


