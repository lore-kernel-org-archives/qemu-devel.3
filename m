Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6E3606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=fREwyiCV;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=xU47mKb9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdr-0006FV-DJ; Fri, 18 Dec 2026 12:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdj-0006CE-PZ; Fri, 18 Dec 2026 12:21:09 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdh-0007Il-R2; Fri, 18 Dec 2026 12:21:07 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvoKJ2694369; Fri, 18 Dec 2026 09:20:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RofzF/a0mlrPkpvhedEeYlvseYjbkCFvRdvoBZKOK
 x0=; b=fREwyiCVGjECoBVErue+qZGqn8pjPa4jVy9seUpcgLXNtnbbFzQuyyLG2
 y8RNzcDuQ/01AQE/RdcXNWVdME3YlZ00xVKXny6Za7fDp/JWvTwwJpU8SU/lf11B
 wcadc9ucC7Q1SIYWzhD1GECVWMiiBMYQEeamQNUdA/WzIa/2IRpLT2GLTSnQ2Tfx
 uIL6k6WYhE+9iR01jAHkgVe8SnFg16jYicYaF1wICYRkcR76gPdsKP7qSeguLRQM
 iGs7/GJ8CRXrrhX5rHaGATzEySaM6USBwPGHlY3hGmMkvGDePStrwIxxS6c2S93L
 4OvvtlGT0RmEoKNIv7T3eFmCzM1GQ==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11022125.outbound.protection.outlook.com
 [40.93.195.125])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcvbmu-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nEqJfcBOI1jg3hzeqQZA97t1eP1VczSmuDvejfGq4Mf4QkEb0BHPuVNW7ME+tSdnREfe4UoKK9OLT6DnOWpwghyKQTm4QCQWxQ/E/lDyVEe8hF/BVo3+Yom770bQFMEXYSyAF4SHfBE39Yps5zy7p1QQbVkOWgUQYTIk/BoVVm6uOYb4fIf+WRTYUvzJC+K4k1dx67VdAJlh/u2pwzgaoVhDxoaJwlO+YBn3HO0+OKCQH+l+JpolSsktFXFqu5Er/8icowCuXWgRpRguVxjEGVwwJbLVMZGSzrH9Ap4gLsc5CGfsX6Dnf55xFXuEXiBAZxqKJGd/4LnMNBV/KQlEpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RofzF/a0mlrPkpvhedEeYlvseYjbkCFvRdvoBZKOKx0=;
 b=KZrV1tPz1+6qRSLnoP6psSlB5d2WNrIJeGvI9x3s3lQfY/1kAgBaN3Sqn1fRZM0+/ErAnh2GtluI9k7W9c2YjK+1kHbN4pkrhVDGcsjvmHPJCyz/g9d1fwmPgfv+E6mLIqXH5OZjDu1Fd+5RhaB/aiRANhx9MPfhIGGcTUWDkt3AAuw00znMj9frFK0zQOfS0r2DrBG3WEJRdCAsA957e2/4R/thwAvBUYNYztB7ks6D4ZaeaEU3zrtDcLhvK9T5ynlPUVgyJ/Y8Iya4Ej5etOIdauns4Nlfhl1Rtc46P6oDpnAkjP1nd1c2lwRlUsSi4Nuh0s3KuaGtsdvFrj7yVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RofzF/a0mlrPkpvhedEeYlvseYjbkCFvRdvoBZKOKx0=;
 b=xU47mKb9QTdebXW3VUN2kCpinDneTbvxBezBqu+Z56RMaT8nZelQVcGNteu6/zr80B8k3Usy2axgKaHiDLTCtAGEr9tnmlnHZiUhA86Bw8VZPFymInO5LisMPfQ0tonntb1w2QadVIMITBLEam4hzOAhFaVdWLcHCFcgEktsFC1lJrEWMLV/vaffNZXV9GUvQhQdPY3dppGs5UDRSAORPDBjQm1TjFwbcviiF3t/TOZSnn/CuluBn2mlT5P58QGqy8sNVU9KHfMUPuq9hHQ2xRZkmpOzeeYkbMZLYoFYRwlbh5+ne5HCk6yJDG7pHD5Gl640lhHqerYXigaqZj+W6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:43 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:43 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 04/29] hw/gpio/pca9552.c: add autoinc function pointer to
 PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:29 +0000
Message-ID: <20261218172024.793692-5-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0130.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ce::15) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: f3a87eea-5a4d-4a55-8f01-08df5d2b3f0c
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: FskStYT1wO+QMe8cKzZ6Tt4qju8L96M6E6wKyIPsauTOmzsZoIr6BOTgGwng8shlKS1LIE4b/CimQeLxAhRFQwym+NPlQZgvd38WHcR/Kc5x15G+Hftmu4ZelOA/Crl/cf98EuC4w7ITADLoXACnGFLmaWWpkNmseeqCexD3eLSxClRNyZ/JjnjRRYXrry7im5CvGde/dDp1iF60gKZljpsRiWwgVa+x92V2TvF/PBG44ys+47wtr2Ynu0rkfT+y7dfva7ar9KV+9tgfGOfb5/ZOBgI7M8gyXlXJJnfv7Ja2sSrcLHoT12TbeJ149m1G4f/rm050MmQuLv85I97XZVtezz4qMQpEBETdt6HOj7yKAv9/ReLJMpQDrz2gPSjJ+C05laEnWGPLAdOE44phUdWoIpB15xLKFqGGZgXROgWjQZme3gIN94yXiTmg+24oyR+DyNWnid1jT4mnS/NOL6q7nCBNCMRODAHolhSYBCYq9NnLr4heFDkovJb32jsEY+pBEmkcVYJnz4N0pSIMJBPy3yWBjLQ4aV5VYEI4LH5eYmGZnitPyVOYjWbkeEdrNCr4UCX3iFCRbnXF3AaQDqhakgnO7fYDaH9KaoxM2/FotrTVeRCTvLtecwZ7otcTxGIyCaKuexfPbz+jODIX0NNHF78COl/1Yg/HqyxMzCgyNhLu5NYXo9xkh1lhQMEBTrUFgPuxKeVIuyvEnd+W/Id9ckxAWLnYqbaskwgm3dLfPssAkzYNey5uHhi+e/sC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fRcsZAa4rwMr50z5PSvX2jfA666iZt6iyttsYn3Z7FemaVgI6468+it0nFmb?=
 =?us-ascii?Q?iMWuy6I7h8vnD0iRmIhkSbtTJOU9rN0aUDLnQiHVT+Txtwfgo9JQKmRsKmao?=
 =?us-ascii?Q?K48hcmURV4Y9FS+gNLbQsYztAkcPJkzn/iqWYFWcNxgt9MwwdcJsgj1SAukQ?=
 =?us-ascii?Q?aq98KL2gMivNNJOn+BLIlXklN1DTKR8Mqb0pPoRKeHYYGrCH1yxuB3b+rFzT?=
 =?us-ascii?Q?ueT8qFNwQfsFI6yLwjTm6l31Eg+jkJKK9lDvxAtuGbL9JVs96pHENMapzt7l?=
 =?us-ascii?Q?J7jYtLo3V+EKWJl+8BXWxBobAjGkONm7McP9y58shoVGQVt5S4WKKigaaYi4?=
 =?us-ascii?Q?vdrXwonlQ0u5ZCbHe7BeZJFGi3Kgi/Hpgr0gJFpC0cF4VUYrJ56A3ipQ5LPj?=
 =?us-ascii?Q?urprUgI9lQGchB+uyy+unpCt/W8RnOKKjUPOZ6a/DjIisvAt3MDe9P13QZn9?=
 =?us-ascii?Q?R3gxd5oC/kOSUz5P2pRglyt7F9H4ipNhafGHS55qw1QPYLaxRrogR0ugltzQ?=
 =?us-ascii?Q?Ipy4ba4Z7YrSlrvofFPODBpooxwdpgTC7uwa5yjVCe3HrJwn2eI+uK3X8N6U?=
 =?us-ascii?Q?1LFeAZBaSFnAAzdzc/dTepzh/kIQJdQ4LSwbpx20UhsveQViTuUq45M5k6CQ?=
 =?us-ascii?Q?qfdeaAApbnk+wAKllNGp0gbkBdHVjpOcMv9NSrA9YkNp+VIkEUiyHhfuaSu8?=
 =?us-ascii?Q?Cn8K1rfKO+KtH5jylPABXg1v45B/iaxeqqrSduPtzcwj+jUdiWzm9rV6KbPA?=
 =?us-ascii?Q?ekdSHz+fQpNq2YApzCfD2jhaf1me/Jv3MYoJ3pLf3V33JvcJkALan4c1HKZL?=
 =?us-ascii?Q?hFsLXb9gpDXPba27wrYGSMoawrmPfAGemIL9ps/DVycYBDjiSa7JFxkgIpwz?=
 =?us-ascii?Q?uU9y87UEKd45FcWKPbnOvwWWwax7tpLw/wiMY/gbVA/0ujjClxU5Y69p+Cgl?=
 =?us-ascii?Q?AYZr8mK18ZVcNaE80uLsaF3butNsTTb5FXb/2wl4OoBI/Ip69DvTziDKB6HD?=
 =?us-ascii?Q?Grv7PNNF4ygTjpnQSaTJcB8pKybMULlaFxVoKEl1Jq0tZZCK4GzPIifRaEdY?=
 =?us-ascii?Q?z0ERAJtDPH9iQ38doxDGQK1IkLXMlSo64hcyzzHwEdpFuWP5K23wEtsX0wU7?=
 =?us-ascii?Q?DFTwPbLLxUPoQgIRdP10711d/5HKbvxZbBhYMPqKl2Qdmf/Ftb5HqW6cxJFf?=
 =?us-ascii?Q?NBagVig2aU4YptMMw9csExJkJAWJ0JZ7lvX+U9aBM2oN4rCASDRqqIxyOImS?=
 =?us-ascii?Q?u82VMTAbUlD1+Cf0AbP7A1XrLE63NyGCfsU3Lh+QeDxaDDf/H++FpnTCdmv+?=
 =?us-ascii?Q?2rfVvPgb7LGXDfFJA9qhnGjz5uon519msmLLOU4PnRVWGzf+4T3EE3+l921l?=
 =?us-ascii?Q?Glj7zgzhpcae5HBRpc7is/Ho4lpbs7MjtqQvcv1Hjylze8rmek7Cb/nb+Xhh?=
 =?us-ascii?Q?xY/KXV3NmPqvUchYOpE/1b6CYQlBrBrcFB/+gIAwnKwBBKyHsgU5ma5jEW6X?=
 =?us-ascii?Q?ve2+M2E9aS4s2tLAqmzUA/gjHex7pl0IgBspOEYtul53TMsrtu6mJFIlBuEW?=
 =?us-ascii?Q?/oLV3IJ7RQiPLbJyNHf2SufUcQ1kYVNMkJQPEQL8/hHxRoYRTevJutMxq3+2?=
 =?us-ascii?Q?zXFdiSVcayLcCS7gASefmkmxwBMl89DD7z0KAEbLouOovQd5xLt3MH/TI2Uw?=
 =?us-ascii?Q?U3KXKEaTcPWiAn6AeW1hKzOBwlahbSTqMWN7yoi2qnuAYxuHsXDrO81ULG0r?=
 =?us-ascii?Q?pYOlEWNMEB6rrePzAhEL9sTYELyJYFo=3D?=
X-Exchange-RoutingPolicyChecked: Htk7wgHp4WKIPCsyXcjW/eQG2Wev3Uj+2PozAvQzFS8CIs3Fz0byeiMwQcUxS2zNkszIZiF5xZcN4Vw/S7zSXbe5INrMDDSCOzKfhA8UyX5WNtSIWg85rZQS2W6xXN+xHu9ZQ2JaqKD6AiqdHh9H79HdVukb46Rq2pBOcwtHLf+0UAypEVNRBpYeb5TBkE3tYtj6nJJuHcPdVipWt+iVQE1zS/bgq26N45jCoIAIUsMRLzPitIP4RDb/V+K1mpRdoVzGru5xCakQst6TqoJ6vTNLmATyZb6GraBL5Nd9gQdN8Pf8HJI7IviYlZx9LIr9ZF3mWP/jk/gzZPMF22/itg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3a87eea-5a4d-4a55-8f01-08df5d2b3f0c
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:43.4672 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f7mLX2w9/CBkLrdAjw2j0AHq8UYYipVnUTJ37U36pWbcxxiUmdnbWJNqsFe2rGLqq1nawD5rnREE9CLEQrt0pk2Gm1Oh0pM8vnnn1h/+Rkk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX1KUYYerlnBaD
 SVu1E2oDb0gQyCH8KHpMUwluBlNIJlCn1LFlLFZV2QqxWjThEelRlFqQq5T3f4ggMr4KsNg/K5H
 WSYRKK+u7VuSan4aCOlb+SN5Hj1bN4j3YKsPSlyRU9HLIq5yXhTxxwHMlhQqbwrQiSFrOgugFhN
 oCi7ShqypzGjPnkehpRJTNEg7wgYsTzRIjOAUI4W3TEhZ7tPRCFtkniuvIC3lRGfIDNXIe7521N
 IUTm/fSc8AFvJ0BBWQyJvMDNt1x8631A6AYM4n9F7UdQMvArNApPXBGzrPPhP3j2VMLj3T7f3kN
 MHbofXWF3C0SxD//vW10yHVGTK9faF7GK/LXZ3H/2GC0ePMPH3mgwNJCAvsvTaiIE9oaffh8jpQ
 kbon7QxaikfKxtce8lh0tWAOaoYWjHdx11F6HIe3HBtlrsdqWfu2c1YlzJyJgaeCs2hn6ph+LUp
 Gwsm5+GJauFuz3Kuesg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXx1X1/VS0OFdS
 cukYTHlhzJGwVDC3XW0Qw02GfmhpkQDt6DPObO8kQrxmXUoWWTPLjN2nhYIRHjHN551RdNXbmZZ
 niLuNKkDLNdZ5ht43L0W1sUzGepKRbM=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b256b70 cx=c_pps
 a=Cjv2mA+u7YWQeGlDvlytMQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=KqeMO84OxgW4U9gZ4ToA:9
X-Proofpoint-GUID: IsogLGpzmpy0i02msYOMv748sTqeViID
X-Proofpoint-ORIG-GUID: IsogLGpzmpy0i02msYOMv748sTqeViID
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 47 ++++++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 708a9bd7e8..9ab9778fb2 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -51,6 +51,7 @@ struct PCA95xxClass {
     /*< private >*/
     I2CSlaveClass parent_class;
     /*< public >*/
+    void (*autoinc)(PCA95xxState *s);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -260,27 +261,15 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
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
+    /*
+     * The LED variant auto-increments only when the AI bit (bit 4) is set in
+     * the command byte, rolling over to 0 once the maximum register address is
+     * reached.
+     */
     if (s->pointer != 0xFF && s->pointer & PCA9552_AUTOINC) {
         uint8_t reg = s->pointer & 0xf;
 
@@ -289,6 +278,16 @@ static void pca955x_autoinc(PCA95xxState *s)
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
@@ -325,13 +324,16 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
                       __func__);
     }
 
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
@@ -340,8 +342,9 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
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
@@ -636,6 +639,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
+    pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
     pc->pin_count = 16;
     pc->has_led_support = true;
@@ -649,6 +653,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
+    pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
     pc->pin_count = 16;
     pc->has_led_support = false;
-- 
2.43.0


