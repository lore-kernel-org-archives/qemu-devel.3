Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0153606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=0v1mgcLT;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=UrzZIPLe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfd-00087x-EC; Fri, 18 Dec 2026 12:23:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeD-0006bZ-4T; Fri, 18 Dec 2026 12:21:37 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeA-0005Tj-Cu; Fri, 18 Dec 2026 12:21:36 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuIG64113720; Fri, 18 Dec 2026 09:21:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Y4+MH1cSZ5RkD3jafsX9eSyxwfkmgOT1kI/q/vSr2
 xw=; b=0v1mgcLTvg0/5mZZNvpoJ/Rw8kb+IE4sRaeVoBQZxOE+mp54pGdQpxyKs
 y5bAPtc5nhX/TWQ0X6yNp5J9GLt6xlQ115uUe7P61felofjpy7bOepJfBEmPN4hT
 7sFq+1KqcyCn6G58Y82IFvuffSBAB/Yv75BDyeRSEhF8tH5xJzuvevBIO7juetHb
 nTHQ7W+OQj6DK55pV7c5i/UTOehBpFZ4qSH96icynK1X4agXZtUco9RFMgYPwrt/
 GsCFPqqCoyDafSoeGDKE975vgnfY18mqSsLgZBKxh2gceLQC7QpxvTUGxZtsJ4aF
 w4BqqXDyoRKn+HXoAdfTVpe4fvn5A==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020122.outbound.protection.outlook.com [52.101.56.122])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkvy8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TFW7Y9gmZsk5oKAhBTJU5md9h2oVc4EKvTDB4g+MziCKBX/K+qLximeJMj9ZQhtaYrMqVB/pMEdLaP/7oIP9opQib24NK0asz4Q4FUyk+5xWL23YAVdQWFRiZQJcPPca2hqHVYkLbkiQP9rKVXY12wjVcCFsGga8UyhAYVU3IiaL2ztkN5pChYSIZ3Xno9QuTcdL+6JH9gcA73XQU4nF4JWdEFu81Hat+miB92v7KAF5mdK234kIAorSDANnd8fNGabmtJdRXd/tQfkFhMSnMkOI482qhaoSQkVjBPTGTqxoIEvh/txZEX6LnVnQJeoKrD1MCCXveLiQlmFpZNmkkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y4+MH1cSZ5RkD3jafsX9eSyxwfkmgOT1kI/q/vSr2xw=;
 b=nSxyFTdhHN+ojgSyd+IcD/90DgypA4dpS/7xu8FQVwwvOcoR+QpoOSXBQvi+ugGzktYk8zU0rKY1Fa1DfsnRn6gj2h3LLB7/JSvWdTjRD3MI88vgj8mF6UAZUdXE6MflhyYG9U5Y11yfTiO16S46BxMxHgs5PJMM4/2PqBENqlR+DZHBDfkJJ/haCibMDDUiummAS8TnjkXt7IKVDUD0XDm5RKFSjySxfyZ6UPs7DiEJcMjv1y4WEbJY48O8WSljsTp6rku6XsAuB9nSLC5PNw+kXXUAZV1g8pr2ACVfpuqtMb44d6dyXoipZ0yXUQSoU0M4ky5zjDj9p2CJUPbfIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y4+MH1cSZ5RkD3jafsX9eSyxwfkmgOT1kI/q/vSr2xw=;
 b=UrzZIPLez6L1Ixuo35JF5vh5UBq7pb6chmWHbHMgULRrdgo6QfkNNXyOMLECEfoLYZ5QghYx2lJCQGF1OqG4duEyt17tAez8lNVFcbklGLefXKzShkxwB68m+VqKVMJfDgidLz02aLNaMugCFDGOlG4CQ1QRdDZJr3t+54BYkz4gPSsK0SPGrqCi38ujl0rKQkGa2pheJVSQifuNJe1yU24cDc4hfk76GleHkGBylyOe+Gd8qm4rcbM6nr16iuQ4lvA/VYp7BRqVRi2HGayzQD6xeXV7YXRN/oQE/B9zzD0ueqk0gQZwDW5Ekx7vxEpSamfcoOG/2bIu6GfuVrYj2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:14 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:14 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 12/29] hw/gpio/pca9552.c: rename pca955x_class_init() to
 pca95xx_class_init()
Date: Fri, 18 Dec 2026 17:18:37 +0000
Message-ID: <20261218172024.793692-13-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0081.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cc::19) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 27d2a2e3-47ff-466f-c2b3-08df5d2b5193
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|6133799003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: urw/4cSYIZFJg+JsBKgkfb9D/drr7+ZcrhB5kcCeNRafHNyhOSswY1QOLeEGhsjhuxTA9JRGle6azEA64COgEg9bvsEOxkDl2ciF9w7zszqWGmWV70rH7/PTR9vmDgZvHo+5Qh5io5LcfLtZbwwhHDxlnloYzXmhyNrOsoYp/KeuMt0i/1NknWW4MwPYZVDAA+0wEbfyso8yr5n2qFusP3Hk3XIeEfK2wbrtYaqujUPycRRbXzKZ2L8SO0faTASWQ8iBhwULsY/SjbgyLhWQn+L5aznP2FPNtE8C7w9N+s4uN8SKbArdQ8JcvDNguGmbUGKG/Qw+IjBhxz78aK5rUt0cVyzcQqJoKuLshsdgs89ilcd9WoBamnJaAmETzmyz/ifWQH/sryXKeT10CrB+ob0TqKPo58kJ7Hb/cLwyShgpnOwywAjdSjcBq3AooxJf5Fu+yX/1AVwjKR1T28EOCVlDV2M3t6+6LRvM6U7lY7Y0tVxENPXDySI12xp5s0TypsRsZpR6IjKwxEGurwZ/8JPtdQWy/BSorSx33NXIT9HkafakU5eLV7il7Vjqfj/4YD80L6F66pHXJEnnbmxa3R5L+69j/JB3sR6RJL6H9ZpJmSLvCd4/pCIV1yzuP0MOd1JMIRsvCGNBvCinWSgAhEo03dXm6w6JLHS1o4ssm0eyZAfPw/wZHWIXBJ0yJ0cvvN2q1W6hIXWjGGbETXykUTJyC4xDo9wnjaB3OobZ4358ZYokazpDE7RnHyqzKXI+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(6133799003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vVL9BkR67ck1F3jbML4sxBnbeLiFjej35ubhuXCuJ/unZgz8ZoICb5HnUCQX?=
 =?us-ascii?Q?SZh6OfpQRZA16n37urgulcdFOuAosEBe+10gr/sor6TrtlHxjr5tAAxmHmBt?=
 =?us-ascii?Q?grxgXiJuR+wAL9eDagb/34Eumx5iIXzM+kpAnssnpdOLiTRNbprKrAh/zfIX?=
 =?us-ascii?Q?sOLLPnip/H0M8QpV9+GShCl+aIdkaIwVTNk04wK2ngjK7WoPqSqcKKyefHPZ?=
 =?us-ascii?Q?rdSWETHpFwKIFZGK+FFfroZGIOyjbvjqmDHkYAj0M4uJn2BhvXabmVcfrs7P?=
 =?us-ascii?Q?S6Gm8MkDZRtkTnkXAcNgZE0a8nzAdkLZnvxDFynIe3WDdyAQ7HAiXmJ+lEGW?=
 =?us-ascii?Q?nySzSRbAaDo1/FGffM0jiSbDWYP0cNYcyrM10pI6AqtxBHAhtG0pr03QyRR7?=
 =?us-ascii?Q?PS6twn7yFYwhRIlGDJaqqC4UUV4mahLP6L84uf9XAaz/QJ1PZfZrg/43Pulm?=
 =?us-ascii?Q?mKfgqb2v/a4AKpUv33UnvKW7vV5ZeYeYOFuYynyYfXuZLLlOMrTZGQk1T9/8?=
 =?us-ascii?Q?ANCfxJ1VPPLKQsNXCw3J4XopFAopzhcCmJHLAxRZ4r9jVKM/evgC7xfSP8ha?=
 =?us-ascii?Q?VPKFvL2pruX5/brMtFdTjmDgdjRy5FHK7oYaUaCB8JAIXR2tAyqWs1rol23Y?=
 =?us-ascii?Q?ULM8FLrhR8s8ZzKMF7B0GiOTBIU27GAqAmlcAeCdYqHehN5aCtQaW8vGWA1I?=
 =?us-ascii?Q?2VHYGH7yfwItoBfbga/3A07znTH4TuNArZJSTYgyhQOgc3c3890B19UM4xwz?=
 =?us-ascii?Q?a6Vc+FumZ11iC5EUrRBrYZClRenq0wuvH0c39Qhu3gtuJsT4vjJXavKgNqo4?=
 =?us-ascii?Q?D+pSvX/2YtEQ1xTYfHBOX3zNUq5IuS+zDzeYrwhitc3v0ivAYXrTC0JucjRf?=
 =?us-ascii?Q?ZUcg62t4VT8UCT65wgiA/KGgWCBbH4Fe/XV6DQ5ap3gU4bMDzpW4SbT32PWs?=
 =?us-ascii?Q?wWxpU7ypsFTisutnmAR83qYVYOkgQ4A06VZm42NUgUziZCUnxcPhSiGUQe3Y?=
 =?us-ascii?Q?9wGUVr9tC8bGW96kcuCl7TIYnPkG66a3LJIcZ2po+BG5JLTuG74TkK5nB/Y1?=
 =?us-ascii?Q?X4ThjGhKyoyiH7WqGythuz7R4oqY1vj5ZO6VY3xodW88OGJc48YoLg3gBGXA?=
 =?us-ascii?Q?lmRvdLfqXO7PQUzgLBQ98jKhx1HKZWWt31wT/st8BCKuqEcptUmrkmiwA/Ew?=
 =?us-ascii?Q?wSV7uycEZnc0lQChx8RpSycDVG11ruXjpeGHJGlHQXORV4C114pLPJfkObLB?=
 =?us-ascii?Q?Rzu/cHSwP6UM15Rqa6/x9j1kzE5sTFNKfrQCump/ccWqwc0MjVTA4+irSbu+?=
 =?us-ascii?Q?64A4yD7/UgVTwBZ8eNn1UeTvxI+lwDmpfvWGZ0ufXtGdc9lxvq6yleBTVcTp?=
 =?us-ascii?Q?wGDur+5JlFtVK3krCEOOr5Dt/Pj77d9CNPWe7qx0YvtP0Or2LmRWe8Ep1bl9?=
 =?us-ascii?Q?22mmXRbHMBRqYdm8hNWV/sPD7LURyILaS6NRERvNjdrfJpJ5TOg+1jsaua9z?=
 =?us-ascii?Q?InUAXT5yQwIJYx8qo5qmFoXsj0meoojiakJQlRufkh5JmOMM/B0xyfmkDpKF?=
 =?us-ascii?Q?WXdHNZjUI2h61OUZva7IRNgVqCisefRyOpfVyTD2to52QOsPbcyqObWm2BvX?=
 =?us-ascii?Q?1Z29bPA9qo1GoA/dvqKTKgEF23/me1IO6ZEZbQ9NeLuoW3S7wQb58jeCcVXv?=
 =?us-ascii?Q?J5PhLWTDXtFdIF64msD3VuJZ3ANKEs/2av3UzLr99NQ8Y4FQufPjm3N+6Na+?=
 =?us-ascii?Q?iKqCozyOeQxA40jQsvOmF20NYHqiHb8=3D?=
X-Exchange-RoutingPolicyChecked: YTIN5msZkm1jFKXxWhIRzedGycyrjIADix1EwRUj8nQcLNVYyUYTj+oVyfFOJjvajRernM8htKFNTSzl44rnTGgY7zvzKK44KVH2FnFpRqwQ1tLcmfoNzApo5LzPKTUfiaCHSe2EFuVLVVrpDz2slhK5+h24YHCXIGrrpX/be5zcJ6sCenc/bTy7nOHzum881o5xKHM3nSAvQRPdCFAhM8YbG3qBFisHPUvvLRdiZqFuzo8ichKnXBdWU/hi3Ca1CCcPsiDRXPUO+644tWVVPFlagoMOlKnoIh4FtZp9ZS41MD8Cms2+n/VGgQQtgyc8yGGZJA8qd3DTKZMTzNttwQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27d2a2e3-47ff-466f-c2b3-08df5d2b5193
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:14.5844 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BxNyNUpxIgK7wOcT5pC0UigepNESh3RB7EUiMTvY2vPboFx8b2eMnK+RVHG+4/j9cWfcxIdF2iQRGcWEYD3//5I6mkDcT5FFexIttz1AguI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXwnVmt4F+rSKw
 DDxAaBor00InD+F7mxvwkniD3pLHrSrGJYYMQWwPwHL4Eimgmys5NoDR0Ej/GU0XvyM+aODzbkC
 EQ2nCJGdSCHe0lw10ue5CEIqVDFrhnY=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256b8b cx=c_pps
 a=tlQSIbIJF6LFNc9o/Tmckw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=2kaO26S3Sbi3Jovok54A:9
X-Proofpoint-ORIG-GUID: FNh1zh5sRFjGbIaSkuqiuqhNbAkxXp8i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXyTLEmVZG5UM2
 Wfl0+bRkvPQB5ui0/LhHBYO4ImlqUBlWI4R41Es5tj3LmIKRBRv2WFOQN1r3ESQvuba0I7CudB3
 QYSIrV9kMyJWz2Vf42v1I9A3pMARYWFQIJCjUh83JeT4nSWDGb8SWXelEKHuLkYezvok52OmRnh
 EIntdhLlhlt3xglGJ6/lmw8mJeQWYcRp44aA3WFm+1SwsTC92Z8pWrYJCB1KCZdRFt+Qq63WM9v
 LXoKIwsiYQG+TYbL3Jqws8JtL2p2VSF4FGwfjd185JSdSujpGOFlA65I+7Gjlm2Ks923bOghSdC
 aLovUQ2JcsMr58NfucqAXl1L4O3OXhTjgT/DICXI0ADSPKaoCAaDw1OMx+VAOfVgxJrcSZk1wEW
 xl+qUxbtcsYyoXXYK4Pkq0LfNijrBHja+/fTq0qHqTD4S/rEHq4VfHyFAia7l0YPxAXnaWJL395
 6Db73Nv+FBvkrJe7A4g==
X-Proofpoint-GUID: FNh1zh5sRFjGbIaSkuqiuqhNbAkxXp8i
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

Apply the same naming change to the functions referenced within
pca955x_class_init() to better match our updated naming convention.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index d529db6d2f..f742e63385 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -282,7 +282,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
     return s->pointer & (pow2ceil(k->max_reg) - 1);
 }
 
-static uint8_t pca955x_recv(I2CSlave *i2c)
+static uint8_t pca95xx_recv(I2CSlave *i2c)
 {
     PCA95xxState *s = PCA95XX(i2c);
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
@@ -296,7 +296,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
     return ret;
 }
 
-static int pca955x_send(I2CSlave *i2c, uint8_t data)
+static int pca95xx_send(I2CSlave *i2c, uint8_t data)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(i2c);
     PCA95xxState *s = PCA95XX(i2c);
@@ -315,7 +315,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
     return 0;
 }
 
-static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
+static int pca95xx_event(I2CSlave *i2c, enum i2c_event event)
 {
     PCA95xxState *s = PCA95XX(i2c);
 
@@ -661,7 +661,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
     pca955x_set_ext_state(s, pin, level);
 }
 
-static void pca955x_realize(DeviceState *dev, Error **errp)
+static void pca95xx_realize(DeviceState *dev, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(dev);
     PCA95xxState *s = PCA95XX(dev);
@@ -678,15 +678,15 @@ static const Property pca955x_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
-static void pca955x_class_init(ObjectClass *klass, const void *data)
+static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
 
-    k->event = pca955x_event;
-    k->recv = pca955x_recv;
-    k->send = pca955x_send;
-    dc->realize = pca955x_realize;
+    k->event = pca95xx_event;
+    k->recv = pca95xx_recv;
+    k->send = pca95xx_send;
+    dc->realize = pca95xx_realize;
     device_class_set_props(dc, pca955x_properties);
 }
 
@@ -727,7 +727,7 @@ static const TypeInfo pca95xx_types[] = {
         .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
         .instance_size = sizeof(PCA95xxState),
-        .class_init    = pca955x_class_init,
+        .class_init    = pca95xx_class_init,
         .class_size    = sizeof(PCA95xxClass),
         .abstract      = true,
     },
-- 
2.43.0


