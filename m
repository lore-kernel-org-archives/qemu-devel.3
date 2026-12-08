Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3353D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=rzhdJgWy;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=pljKTMky
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayeR-0007Wu-Q2; Tue, 08 Dec 2026 12:06:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc0-0006C8-1n; Tue, 08 Dec 2026 12:04:21 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybo-0006Zp-CN; Tue, 08 Dec 2026 12:04:10 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8ElF183609049; Tue, 8 Dec 2026 09:03:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Qb/d9Ig6HD5hLfmn6BU5K5hKkuWmhZzemgemxgrk2
 io=; b=rzhdJgWyuSEVxdx+TuRo2mQlRAoKJVTady1a3f6ygBIxTwNYU+40vCupv
 ig63550pgmXjEPGUR9ygm9mnCAsls0/5JFdoOOFQUHToblkO7riI78ryJe3s2uez
 +2CcG2NMUcSLLIWVyY6aE06EN76YqNXN7cm0bytEOxQwz5jbC78crP+naQ2tzN6y
 poI3FqsW+opCBtn8uKe6kzcbLX5ivsO2GoEQmvqWxxIdIJyR8vlFe3dEYuoGMLBg
 6I3HmHj0yJHFjmeNI0zalNoFBTsbKLxgqOvbup/2mDSCWAcv3kS6YM1N1zfDNMYs
 /ubyPl0O7Z+tXLNNSikbguegZCIyg==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023106.outbound.protection.outlook.com
 [40.107.201.106])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqm9ajs-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YS+KitQ9UfpjcSj8HtppUoP8CuyrGekWMnjoVAx7h2r9VR7KFw4wU+NHtyEdrdIYp7XwzEQNE1aU986YOSlFxfxpMnlY1NCip3B47tQXw1ARkKUPzXD2CqZr641549yGB2ud3fKbFyfHZrMUhwvG2Jh1/E0wE8RE/684cjkVNhlYQX8GlUzAezir1pszRDVxgjtiawQm/noWLycAJ0uDPCzfOn2MQHrykHODF55Otexg9idifExgCL/rOxioHrghvx6j1mSlELSgVVJo6N464ZDuvnD6bOQkdWfX4AoDBRljYpwuFcpEMLQsEPelBMyYOiTdY/ll16r7+80AA1glpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qb/d9Ig6HD5hLfmn6BU5K5hKkuWmhZzemgemxgrk2io=;
 b=qQQ1shgh9+DSdbAKeBE0xNpC3Ou2TW0hrd8GvxdacwEob2vY1ku5yPVGzpJzVChYtLwsyPvELsjBfBpVHX+FQhVTdimLw8UilKX2ZqIhHx3CfKAgg2NtvX+g9U5RejE72yHrQas4dUcbaAOSzviDBi3X4grN8KWsuslUrHYtHluTWkqUQufW7qvsiJIacy7fW5DBNj+OYjKq50BBmVpo5f0hIN3EmR/KXVqWiDFgAeWaHwpomSzCNguHvsnlH1pdjXlaomnxnY83I4UhKTOtlnzwvtu2DVZfhF5865sXW/Wm5rGZ2plM7m0JE2s+ZqFkV3ahtbuVUCYFg7pQAxuTbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qb/d9Ig6HD5hLfmn6BU5K5hKkuWmhZzemgemxgrk2io=;
 b=pljKTMkyb53sqQzJND2cJFugr3v0chHvpKHXn4WF3JrTksPYsi8pkO94DlvITUrAP5yLjq0cQ4hfIitTpsswz8+n+3OQhjML++c38tvv9kYw4KcYRLec1BLSXm5Oq7qkT8oiYfVncPDoXxL7ngIVp8NZpNeyasxZHzsZO7+SlSCIciSbWJLPCJLJukuZi/ViKoExpFFeclz2y+1KSl+sKE2i9Wf32XvSeOkJ13p2i5Uv/o/HsI3q8Ta+5Xmn1g1diEk1cknudBS6xxaPNkuobz/rgWdbn91xqx/DHlTnbLIdnCto12iwTXxD8gVZRfvABTU7Ir6HJ2IsPFXlvjWIhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:45 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:45 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 05/27] hw/gpio/pca9552.c: add autoinc function pointer to
 PCA95xxClass
Date: Tue,  8 Dec 2026 17:00:02 +0000
Message-ID: <20261208170322.2021845-6-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0049.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::48) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: cebd1f8f-fa2d-4f6c-fd12-08df554d3821
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: mzElWSNRIeAfMltfWmC51KsD9erapSadBbWFfzL8aDcMvhwqj5KQJkJl5NvSF1iezK9MNhun/CcqkIyPBlUJIpszZ8gPrHq0cRQQ4g4MSdn1fKNXfTFmfG0+TqaoMYlM17Ghgl3uCw9AORTkXTadQd1lc4T4u7ZdPr1J2w+KOYMl4snqZcoC1cyt3jsw6UOkRGKzq/afVMs6wg8jl4eGcQ9cTBDu936SPTj7/sQM6i+1Miy5hwNHhe2zVUew5IgbM1ked+rO0Ze2NqCnoKm3tqpkxiNOvx4uU4lyyxd7/WdSYt/+BdBO49XcruZRrAxM/tQP8iDPnKmC+wyUKA5Scqj/kZIqDwfxrdhUB8kI6BzB6lSQrI6vC2v8fXdeaPtMZCTvAw0nzA73BlZ2HL9EolR+ibNO61LNUC6X2Lg6Lfwigj3aD+MaRSofEQH+YH9W9OsVveWjggkiYEdo357OSheFRQkfCtWQ8dPR6kNXJsEjo017zUDW2dgK4cG/DKN3hpQib6xzPFf/ZcGudV26VqO37gO94wex68dzjeqwz3nuoyA5CkUszNOHs9F3pe9TPoS7NlWyBVQAj4DBqi+CeCLMbyKZrGwQK6F0iOYgfeKtb5Q6pKnxdU7TvAsGTWgDExqGHhY/xDunMso3DrTf+CDF9CnOPuVn8f3/Eib8z9zHVK4iHF10kp4IYkBUMj0YMw0Yv74KLT1BxoN7/cBee2SLbI7N7rBXBA3R7UmXTtloUTVWHvz4vwwzJJNAWSUJ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WxbUVTvOYliENDYw+w6TMSN+E9eOKG91Xg9V6tRi2pzIPKn0L+dNf8AvjggS?=
 =?us-ascii?Q?dnGOJhQb7ebNtRyu1no2akhm6oMQakEdpRXZyK/LASTnLvAi6cGvCv17Wqb/?=
 =?us-ascii?Q?ocWEBZrwy26Y5s1oEEmV50jTjSfPIm9AkFm/tSpgeB/Hn7wXiyIsXwZ5SeZY?=
 =?us-ascii?Q?jOE5ioQNlBKAAkUVnsawGjY4SAK5vXUpKAIgmlvDC3WevW3T9+H9x+8PK8nh?=
 =?us-ascii?Q?dfTXPvBxePuBSbHIRdU1R4eGRW4CQvHFf0+seRWXPan4vyAqdoPo45sIzc+O?=
 =?us-ascii?Q?OITD/MFLSNRyBH14OjSKgggQA3Im9w2S245LQ+tmZnRV0ujMQKAJpBBqQDfW?=
 =?us-ascii?Q?TnkLX1cxoyZvXjyFbjUH0h0ztc3Ym0aYuNMVvh15yZHBBTbcJjVMdFYYBFs7?=
 =?us-ascii?Q?OOECIcnOVGx12R1kAOpSAj/P5DH5pxCmHLh4zjDV1W4u2f51ASFNvKUGv0hz?=
 =?us-ascii?Q?VW/zMzrkDhH9ZgubR0OmHqe5odrOXwlKWz1JEtYodN+p3S8Zc4ztpHLoDEht?=
 =?us-ascii?Q?47pOwv50klhZrjcPo/Vq514eE7EKFcRf4pVMxbLH6/AB9mC2t7UTfeJak+v6?=
 =?us-ascii?Q?1hAFMZ0dMOPDIMU0oTXRspOBj/qnsauHFUTX6Y4PwS24TPA+bz92VxuW+CBI?=
 =?us-ascii?Q?YPEAOGTiW7Bnz4/uKvnZl0aQqmilkS76JHtlzmGWtsPiI76SAqbvAK1ilGt0?=
 =?us-ascii?Q?ijETy2kZV0iPqSG5FxtgWV5kkFM48FkyFAgsluxaShZr3RgMck4NMO+4PQp0?=
 =?us-ascii?Q?dmq+Mq35isDqdwO1ekRgLwF8X+GZa2S3D3pzNzGg/okpW+fKP2HkIXJWYrte?=
 =?us-ascii?Q?eT7iPvv3QNK3wGcEcmaO8twbpurYgrslh7Baa2xWiDxsYjsiCgNuxIm5Yhc3?=
 =?us-ascii?Q?P7e0oY8cwHG3ejDiaKvZhJh1ZTG/BZozP2K1uFPUEnUJ4ydrlU0/3OVV5uUo?=
 =?us-ascii?Q?5/MTS3RJYJNO+ycRHGAd6/IHoppw9aHrey9Jv7Ova7HHAsMrCPxBOBwTWAQu?=
 =?us-ascii?Q?YcLKRGdATAzqFdBZLayjAGaYZCIgLppsYt3Si6Ta2DLbQ1Z6josQdNjGhZ2i?=
 =?us-ascii?Q?7wTsDevzLJJTCIGdOaSOSKoaPrgCCtmz1+SI1mtTC95J+8PD8OLa41lx/cuZ?=
 =?us-ascii?Q?QSaUra9vN2dGy2rflG3N6Y8+5fzFhOdoH7e8gu/w0C+bSl3RStZ8I7mHniwF?=
 =?us-ascii?Q?jeIj1zRh5RYawQrGtV7IeTYRlxx2VOwFXheOr/0VTKiy3m2cHYG6qmHgBG6q?=
 =?us-ascii?Q?txWw4fPyJQnDUSwA3NYy22ncykAYoh4bwJ3QReTwUPKPEt9FvqewRgyEXYXC?=
 =?us-ascii?Q?bUft9FJKKWb/vhGTFhHQ1/QNcvIIatzcntrGdJzssZ8MW1SFvVqUpqqgWdiZ?=
 =?us-ascii?Q?xKZpN7A/Dk5BruavG1XUYRJesAm5eb8r2kI2y+PYyRmQYsg3BqMKaq9R355Z?=
 =?us-ascii?Q?CfnpOL2otzhtqRkTd5cxc3lLIkmwP2StdIQyEcbEWYlWxhEyPHg9h+ramz+z?=
 =?us-ascii?Q?aHnrNHDjP6XRfAu+usWcRxFpI3se6LT4Pp0YzwgD7gjb+22vpvlYDbeFp+Gd?=
 =?us-ascii?Q?8v67GhbnI/SBCwUbWPX1ffPNuZ5ZKU23tx4bTvw6iDRHnDQ+CSVMKnO8/CQq?=
 =?us-ascii?Q?z6eSipw4tK3FK+t+vMgYMxBW+eelqgEgh6Q7mNrHcSt0tmBwXWdRWrDYxO+G?=
 =?us-ascii?Q?2kd4mjmrRSx8ivxO7keQ8pcf4aEK8qanHsftAxQXaBIfVP8fz2pBj6Cr8jnU?=
 =?us-ascii?Q?tmlTwbtEZqbp8Si5/8OaY5fmThYFRF8=3D?=
X-Exchange-RoutingPolicyChecked: IjCtT5T5moxpCKdyX39NG8F6yyGrhVgDGqOyPQ/hRPY2LBq6Nlh01GjGKTudQ/NPFE0awVwdbLZIz003PZMNsahWYhnTSUPZic3HE8jeRiA3qBA9yuIY224een621+wUsj09CNzJCV8T6JeRgMma+f10d9q2EVtgkvdGDqOzUnSpLtOjS7po9WKLTys+UC+smguBOjaHHEDbt4i+EWqm9J1CrilHK4ciHNbBrqLUf14edSxKtrajcDMQO9oeSTZhEvbcdC8DjIuEgSEPDNGWhMABHgH+ilqYnu4ewY8ouSEJNX8V2jcld3L3N+p/A6ZPuesOWV10ZdvGDhh5fJRx3w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cebd1f8f-fa2d-4f6c-fd12-08df554d3821
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:45.6138 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zNPbLkzIknTjsNPYgK/0PaXWhIJY7FFi61i/PippuyEB29G9AiUKVwGk0a0xXb07Of3K2lKUJF/0P5lTORgN+upWWiESsun533qTv/cJ7eA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxZ3XUQTgQyNO
 LH7MVa8u4NftGfYwkOR3IoBt9KQLJTeKRP3Auw8VDMmAUM6Db0T7lCleXAMd/usctSv+g2U7Zwl
 sMugnCckQFnmo3kUW/xS3F2dLZ99Xu3E2aZDJfqeLgoVzrBHx68rY9y0+alxVMU82OH+ZWyc/VG
 sVypRvrEJys3vHX6+Vq+II/HRuyJzAeALco1aU10GWRvXDoJzA0H73FAuz+7gU0SBX6QTaCkU6Q
 AUW6svgdmiGitcGqriuyfXuw0/yN61YfdEJNl3LIpS2/P4wBQ8DCleeqIyW9VPmdcmOxSlRGH3+
 RoAl+4Qtr4TDesSOGkNPZuvOj4fuH5I58tIB3ddj+cPANk6OovHQhZZc1asiqGA0REgO1J93wyI
 wklRz4ZToFsdFIpzi/JWc2DXasibpwWf+SK2bmC7KT5sViE4WIQJbW62IHpPDcp+pRHmEY+ZFOc
 jhIECtqCHTmn/UePuxw==
X-Proofpoint-ORIG-GUID: lyIyz2LHHtJPj6blSrIqg5vf8yn_kQS4
X-Proofpoint-GUID: lyIyz2LHHtJPj6blSrIqg5vf8yn_kQS4
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b183873 cx=c_pps
 a=wV8XywpTpdN/D77wxJdELw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=ta8J5qVynCoAbfpP2X0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxWqxwkkTsv3Z
 JmxyRQ5aAeVHDHupaRdGGlIqSFu+xMImw4/3SW9yncmcZNCIyMwLHVk0NeqyLAVtjj/ta3prkOA
 6bOsHgLScyLKeNeJd66jhbwM6w4CGXw=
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

Split the existing autoinc implementation into a gpio variant
pca95xx_gpio_autoinc() and a led variant pca95xx_led_autoinc() and use it in
the appropriate classes. Since not all PCA95xx chips implement autoinc, allow
for its implementation to be optional.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 48 ++++++++++++++++++++++++++---------------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 3808de3995..4b9c885045 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -51,6 +51,7 @@ struct PCA95xxClass {
     /*< private >*/
     I2CSlaveClass parent_class;
     /*< public >*/
+    void (*autoinc)(PCA95xxState *s);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -260,27 +261,10 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
     }
 }
 
-/*
- * Advance the command pointer after each byte sent to or received from the
- * device.
- *
- * The LED variant auto-increments only when the AI bit (bit 4) is set in the
- * command byte, rolling over to 0 once the maximum register address is
- * reached.
- *
- * The GPIO variants auto-increment on every access, toggling bit 0 so the
- * pointer stays within the addressed register pair
- * (input/output/polarity/config), as specified by their datasheet.
- */
-static void pca955x_autoinc(PCA95xxState *s)
+static void pca95xx_led_autoinc(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
-    if (!k->has_led_support) {
-        s->pointer ^= 0x1;
-        return;
-    }
-
     /*
      * From the Specs:
      *
@@ -297,6 +281,11 @@ static void pca955x_autoinc(PCA95xxState *s)
                       __func__);
     }
 
+    /*
+     * The LED variant auto-increments only when the AI bit (bit 4) is set in
+     * the command byte, rolling over to 0 once the maximum register address is
+     * reached.
+     */
     if (s->pointer != 0xFF && s->pointer & PCA9552_AUTOINC) {
         uint8_t reg = s->pointer & 0xf;
 
@@ -305,6 +294,16 @@ static void pca955x_autoinc(PCA95xxState *s)
     }
 }
 
+static void pca95xx_gpio_autoinc(PCA95xxState *s)
+{
+    /*
+     * The GPIO variants auto-increment on every access, toggling bit 0 so the
+     * pointer stays within the addressed register pair
+     * (input/output/polarity/config), as specified by their datasheet.
+     */
+    s->pointer ^= 0x1;
+}
+
 /*
  * The LED variant addresses its registers with a 4-bit command field, while
  * the GPIO variants only decode 3 bits (the command wraps into the 8-register
@@ -319,17 +318,21 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(i2c);
     PCA95xxState *s = PCA95XX(i2c);
     uint8_t ret;
 
     ret = pca955x_read(s, pca955x_cmd_reg(s));
-    pca955x_autoinc(s);
+    if (k->autoinc) {
+        k->autoinc(s);
+    }
 
     return ret;
 }
 
 static int pca955x_send(I2CSlave *i2c, uint8_t data)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(i2c);
     PCA95xxState *s = PCA95XX(i2c);
 
     /* First byte sent by is the register address */
@@ -338,8 +341,9 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
         s->len++;
     } else {
         pca955x_write(s, pca955x_cmd_reg(s), data);
-
-        pca955x_autoinc(s);
+        if (k->autoinc) {
+            k->autoinc(s);
+        }
     }
 
     return 0;
@@ -634,6 +638,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
+    pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
     pc->pin_count = 16;
     pc->has_led_support = true;
@@ -647,6 +652,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
+    pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
     pc->pin_count = 16;
     pc->has_led_support = false;
-- 
2.43.0


