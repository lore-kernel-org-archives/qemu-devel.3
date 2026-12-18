Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D17606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=RHOAhrbN;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=T4qsx5C4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfK-0007by-Go; Fri, 18 Dec 2026 12:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe8-0006Zv-UD; Fri, 18 Dec 2026 12:21:33 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe6-0004U2-Rc; Fri, 18 Dec 2026 12:21:32 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu3nE1440677; Fri, 18 Dec 2026 09:21:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=4/apAXg7u/Lt5YNdIFlsvPsbbUsC3Vqiv4SyU8qCQ
 1I=; b=RHOAhrbNz19gkiGa4n7iwdWn9az08yFxGbkUyEZfSCBMEIVdMPbBEV1fK
 x2CTdzHKgcyJhJOru26MZQqLZrN1HpKTqSFzZO96uK1XGGc+WVRyFZeZzNGCeecJ
 DTyDr8uWqgdhj1Cer37qWXkYjnvaJWBnpXxSYM/AHO2RKWhNPBwZBBdQ73zWhnag
 VSeeU1V1GbXO9v9DjyrNR1YhRWtPUkzpFr+YSzoGkVxkV86ajs3E6Mj9+OmC+zG6
 aSEA9Srxx2VH4brMSpxlstQiRLbZbITEsfFmZAIPsqoTrY4kLl6BztKRV38rmgvm
 UuuB7m396R6l5CrUZhQdJ3mTe1VnA==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020075.outbound.protection.outlook.com [52.101.56.75])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrxud-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fjrGyJjU3LhG4WC+incvEtWWbkyAqFMT+Ypw0O6pz2ESHKjabrA1koQEiNtp343+Rp8Wx7ew37nBbGWhR76QFXkTfjXPO+LXJ3QYMQlo0HAUoCAKslWxWTVfZWQkOqvbJ3GajbL7wSIERBe/2y/xvWesDET5RXOh/e+/ystgVPDMIHihVG5o5zuoxj2xqmFWLQFB8jUlMZ2qtfdtqQ99DLeFdrfkSeZ0fWA8AZLmownoL7cfaPj1wfaf/erWx0WYacMQyDh1PQFfdLLBywD7PpWfK8xq2SCA8AOxe3lw7uQttyHsCr8nePRp+HIJEhD5Te7/uh6UuMYSP2aTJK5naA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4/apAXg7u/Lt5YNdIFlsvPsbbUsC3Vqiv4SyU8qCQ1I=;
 b=WV1NT80inG+YZDkXEJObAEjooXox9tkD/OOTctq1US3hVlMREqMtyea44p7q8mDxVrCbisvW7T+2VzcE4yASXBQLZTbA/38TxEUxOmALr5ZGNmIpteSthdx/j93t7pOteQuD/QyrIbL5Nip7ORDfN2zutBAkeN5pf3ac8MvPj3SuE6uNhfclSxiAKhwLB5/fqr3yPrzSgDvO/o6LaVf+C5cNapMyxUMsqFmyLySDqWc+RtgCby/ofnn6+9bRNs5FSBUxJU4vZt20I8bgJgyYr1CsYauRk1tuqpI+nFDkpdRmZBou1IbHIB+Bbj1+DIZWRtdqM0949guQu9o7W+Xbcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4/apAXg7u/Lt5YNdIFlsvPsbbUsC3Vqiv4SyU8qCQ1I=;
 b=T4qsx5C4c19XBRlB6vkNLuPIAqo3Qozlc2zBZu+3TvWBRznUVltd3AYsglb4jKWx3RzPrivW6bnUeVvo5Do1GbXhZrw1uLjn41UsGX6Jhshq1py/BKPh5RzHIRM7pP3nze82Xig/saCMPdVrHUTddJTuJLXdL2n8JT9of11nSexWWHWHRTW2JOcd9KNcmra7k4t+DZSlwZtEiNWDYFd1od0vNxencQ9mrmpaA82HpMZOiFdQNIl3olY4cW+cqlfab4n6K21dk0Cm51iyvDKb+V48O3MnwO36rx4JM00iUmMgDlPUkZijzafxX2Jrye8rRaE7crTIeQ3y5B5jdmRAfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:18 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:18 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 13/29] hw/gpio/pca9552.c: change pca955x_ prefix functions
 to use pca95xx_ prefix
Date: Fri, 18 Dec 2026 17:18:38 +0000
Message-ID: <20261218172024.793692-14-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0008.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:19e::13) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 148e7e13-c1fb-4a4b-20af-08df5d2b5426
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|6133799003|3023799007|921020|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: lf7VomdV6IfzUluAqzuanO4Q3G3YFDygOY77OaIRj0euuD/HtwayLJZgCGZr9l37d2rlMnlwZKc3sx+DBAnN5zq3icbXttIQHNUvHjLOQpDsa3gpGaOkbQNr65CaC7/Jj3kLs59JeUSyuM7f3aunApLOSTFcoAcRD3hdJ0H2WAZyrBgAjjfmZ4tZoGgrcm/D7Sz/5oBxPZU4zcO3rewcx0qE+epGSAhhkFn4CD1JCGxhMYTpQe+r3sX+cijv3q5JwliBDQD0KzaLXCMEZel0fbI1RmddCS5e+/++vFAoiegMr+nvUUwLUmnnBbc79mk9i2jFsp0ycFWV37gPw46Z+n62Iip5z+2nrWUUmJKUkN76mdh4pxD4+2UHpnG8pwCuq2KXVAsZNgkMtiax+VBFBzO9WwNaCTlTM/qQKp44X5N7FpVuOKv4lY5ubyLdk69xTwkhomCeIuTW8tmwzALUbMee/KbjEX5xthH+teKoQsXKh6954diBAsKhyE1skxjKaqwSPnPZ6hBLLFEA42U4fihFIsd3M8OMrwlzEq6UjGXHbN9FMtyZWRr01CX2jGWLLd6lMw9QSZLaZ+a9OCSKwb4LzcuMDx0bgeQTt7aobG8kL2YHGojjG0nvNyCTRcLKMsYFhFfqVibkhdKI/XY2fhGHIfOSOQcYtjAjKt6vtPP5xdnvU6S5qE7SK6+AbVrJ2ZqcejpTnyITYpCT12qquWn6zF63OPCQIh6NCqPhbE5TFlFyGwSkP/GvYqG3/FDB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Z3E5p8t1EBXsZBsb4e3qPKvRQpUXd20Y4t2yu8rFEDdZri+lCE6B5oKTtQw5?=
 =?us-ascii?Q?wnWsfS3I20ouiBD2jD9Zn+KWUuWwSNf9IDyDV9Iq1yWy1//ZGVApEYhWu7F7?=
 =?us-ascii?Q?hRTv1diu6aO44UoGUoPpVpVmX/vXvSu4S3+Qjz9HKdrsOvS4o6qPRoR7kow9?=
 =?us-ascii?Q?/UbIpjDXiMxrjRXMqWH+kUHdC+6PExjVo7fsaTgOby8Ybv5az697ti6OpeS+?=
 =?us-ascii?Q?DYPYD0WionkQKbqZKP/ujWhjMObnq/DwaEq43npHFhHW+R6PTp554hOni42z?=
 =?us-ascii?Q?pdKu33vc3isXszMkKJGrloQBIQbE9EYg80DCvX3cpStGK5yWP3upAouy0ltW?=
 =?us-ascii?Q?uWlI4PZY0fTvTWjvsIrOwxUio8Z+2eCg+VQZtCwP4KCe8jfMZxHBU969HTk5?=
 =?us-ascii?Q?PFDIySH37R9o2FFDzeRutf7HtQyDaRkI6EEKZvcmgXoYGN+hTa5Jx5+NbHgE?=
 =?us-ascii?Q?PjpVhcc/cgwlS59jpjgp2oY4yqsc5KH85pqTmZr9MsG8CdxlPm2lTXeMhpwl?=
 =?us-ascii?Q?Jc67KJeWJkBRGy/ymk/xOQ6EtFl3DHACA/LgLfdkQUVKwOgzeWmFRvtd/CF+?=
 =?us-ascii?Q?tB8x7+FBC1/iVKrzSwd0WqcyQ1WJPscxNMH6nouuxzm1RniK7TmOdmWP+jAG?=
 =?us-ascii?Q?PSeTCTfJl3Fahg3CAdcGkzFyUmVVjg6ChX3J80AtW4epuuv3hWUo8y0aKS5z?=
 =?us-ascii?Q?qiMHjpfYrEjmRv0jFzq0juykBhNzvXp8r8PEA3B0KS856vmoYe+bVhTYVq9p?=
 =?us-ascii?Q?2i/LM1MJDOKPUP2rN12E5XyoS8ktThVaCys7pQDdoSBRHfmqQChHZ18fbFvv?=
 =?us-ascii?Q?VHcIwedas38L2ymqBL5erAtYinyuuUoGy/YttkLna+zLhK5BshB8J4hJHnJp?=
 =?us-ascii?Q?A/3TZfYPvqRgwoyp1OaYPUpBe87GSeqmF2pcnxiIwgZB+cp2BEfuT3hcbUs6?=
 =?us-ascii?Q?ziN9mew7VRKMATOuemg/ky/Y/Wq74v8rJM+ByBzhIjEeytQPZMX4U7IaVkBy?=
 =?us-ascii?Q?CuNInOq0c6fP7sURmUc91uOUF/bRsFNU7FrolEt8KfAGXm4ZPHFIJZTr123M?=
 =?us-ascii?Q?RjwnwY2YWjJa3+5zHsAB3fcPT4Q/d2HFAuwh0J8rFckkBrLgcG0Rst6j7PcQ?=
 =?us-ascii?Q?LlJudKCXOw5DE1H3RWO1gfAtn+9OORpA3KH7hLP6FYcxLJJcfIoZN6E1Ogqp?=
 =?us-ascii?Q?uZI3kvAb8ZakBzWkIaMiGk7ERmx/xnGRuxqmu4sI42hk2Hh6BYfF15/Hst3R?=
 =?us-ascii?Q?wvGaR8e15VamMpSXjgfDdt6tMFKALdLzytGKUvf5oVkaJC55374JYoL2OVH3?=
 =?us-ascii?Q?VXMvIl6dkcCKeD9cFuTu/TPgWmgVkJcHfT7dETbFObyo5BqUEZ4DOd9KEOZi?=
 =?us-ascii?Q?mVrZxAAmf/9u2vE1mbpPQq5b5yQ0VY5XX9fyE6/GkNHuXkZRnS5TYrtnlFzy?=
 =?us-ascii?Q?7oExADYxKN527d2NCw1V75T1zFSXS+DBEQz8+k5lfodHyHWy/V9A0pfKW1lB?=
 =?us-ascii?Q?GH2XbppHvAhWkkbdWiQvd3gB+98uSrSYROMqruEG6xlsnPcoS66doFXj4ZZq?=
 =?us-ascii?Q?s1Ng32hEQzdca3DEd8s+NQsPPg5xaYlG5/Ee68fLEbz9KY1x/I/BQz7ieLnR?=
 =?us-ascii?Q?gF0QYCNBVfX93FYwc7veBN9JXbOhsGT+ow20nVR3uxNWeqWdCOCt+it2cTMe?=
 =?us-ascii?Q?ynhHMtYKFmOue7T9cmUpwF1RSOnUiADEnxLRJCrBE4rEoGzucOllu6k6aRRX?=
 =?us-ascii?Q?urx53XLYiQ0iexIALlcVH21OkddoN60=3D?=
X-Exchange-RoutingPolicyChecked: HLx4UCcGEDEQrEAihSKoqUSwYFfYalmuKssMZiHuzvoDp4koFAGIdpq49tMT+i4zRciTulyomGUXyA6mjNkBudTeYZmX4MCF9VqFJpm/+2VXo0E4qkJ1kwlnJYwxgnXvUm/FBjG5VR9tfyWwBo0qjWcYAnMahz6vspzrQdDir+KUeM7x7On/ZKnffO162XpsmD/2IF707SxzbYyJ8WbCqhdggFVNlMc90rOhvD+5q2ICe9kkfhTCa4QSr9279PRd1zeORLOmtl5bedC/2k3Rk6VoadeByVKgiXvLysA6JK+EC1OqPn0KbLwKvuaoHxYM3xjh9NMqBtYwAXs5fyDhRQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 148e7e13-c1fb-4a4b-20af-08df5d2b5426
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:18.8162 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XDmk9rNqEqe209zm/v0Bcl4siHOPpUdDUukhT8uDYbwqnixV0ZtB8PjT26Df/NQeTh9+up+skyHwtfeo6NI/7/L1qi8xnLKOLeVApBsNjmo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX9tXc4F1Fqkb5
 KsFA48L0yk6C/x8PdOPLb9BY52VoBedqPRSHf2gZj7Zk4bpFgQDzWhjzNn+nmacaxQJm169f1GU
 2xlyLgZweyJKq5tHcf3dSSgqj/JrZqWovRCX86qgMHIUQsx2WFnFHPmI4zbWbJn2jz5/NxnIb2p
 HGh6amSId2/9zMltgqPk4v8cXSCoCsZnUZ1gvbuYmKsTi4ZzctzcyTXdAsBJhOzYs8UWaVcT+nh
 tFJwyCSuC4vDoiuM8rZUOAooMZL0lwjclVmLbUs+zG0I+3peC+QJ4eFCjhnEkb25O7ZcAkoMNC9
 O73D1koMXCmzz/x786rOe4RQvUkEbE1/PwVMpavJQp5vWWNhFAdCiYPQGPMrx9Bf7mWe2M5WcHl
 qVbCZrZkKtoKo2DMln21LrWg8TjT5C9iFAgRCxPDlpT+pid6+vnJi/XE8ovCpSalltusBnAXsvD
 cByLd7uO23jfFifvBoA==
X-Proofpoint-GUID: 79lU9q2wvMP6KIgcUYCC05ReqzlSFkA_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5my0t4rzfbnG
 AfbE5NdFWQcXTQasAofbK5b+SjvJV7hY9ltwGL+huj5p6D+YsRV9zzu3yvIgeS2nwtXrDwBcHfp
 2zdmSLSkhocpo8iPxpU9PjYSvziae3s=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b256b90 cx=c_pps
 a=JPYgw6djPvulOwJF0XPiqQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=bgfMX_B4SeWp-MK7978A:9
X-Proofpoint-ORIG-GUID: 79lU9q2wvMP6KIgcUYCC05ReqzlSFkA_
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the same time also rename the Property array pca955x_properties[] to
pca95xx_properties[].

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 56 +++++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index f742e63385..9066242227 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -83,19 +83,19 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
 }
 
 /* Return INPUT status (bit #N belongs to GPIO #N) */
-static uint16_t pca955x_pins_get_status(PCA95xxState *s)
+static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
 {
     return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
 }
 
-static void pca955x_display_pins_status(PCA95xxState *s,
+static void pca95xx_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status, pins_changed;
     int i;
 
-    pins_status = pca955x_pins_get_status(s);
+    pins_status = pca95xx_pins_get_status(s);
     pins_changed = previous_pins_status ^ pins_status;
     if (!pins_changed) {
         return;
@@ -275,7 +275,7 @@ static void pca95xx_gpio_autoinc(PCA95xxState *s)
  * the GPIO variants only decode 3 bits (the command wraps into the 8-register
  * window).
  */
-static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
+static inline uint8_t pca95xx_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
@@ -288,7 +288,7 @@ static uint8_t pca95xx_recv(I2CSlave *i2c)
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint8_t ret;
 
-    ret = pca95xx_read(s, pca955x_cmd_reg(s));
+    ret = pca95xx_read(s, pca95xx_cmd_reg(s));
     if (k->autoinc) {
         k->autoinc(s);
     }
@@ -306,7 +306,7 @@ static int pca95xx_send(I2CSlave *i2c, uint8_t data)
         s->pointer = data;
         s->len++;
     } else {
-        pca95xx_write(s, pca955x_cmd_reg(s), data);
+        pca95xx_write(s, pca95xx_cmd_reg(s), data);
         if (k->autoinc) {
             k->autoinc(s);
         }
@@ -358,15 +358,15 @@ static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 
     /* PCA9552: Update on LED selector register writes */
     if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
+static void pca95xx_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -397,13 +397,13 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
  * Return an LED selector register value based on an existing one, with
  * the appropriate 2-bit state value set for the given LED number (0-3).
  */
-static inline uint8_t pca955x_ledsel(uint8_t oldval, int led_num, int state)
+static inline uint8_t pca95xx_ledsel(uint8_t oldval, int led_num, int state)
 {
         return (oldval & (~(0x3 << (led_num << 1)))) |
                 ((state & 0x3) << (led_num << 1));
 }
 
-static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
+static void pca95xx_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -437,11 +437,11 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
 
     reg = PCA9552_LS0 + led / 4;
     val = pca95xx_read(s, reg);
-    val = pca955x_ledsel(val, led % 4, state);
+    val = pca95xx_ledsel(val, led % 4, state);
     pca95xx_write(s, reg, val);
 }
 
-static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
+static void pca95xx_set_ext_state(PCA95xxState *s, int pin, int level);
 
 static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
 {
@@ -473,15 +473,15 @@ static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
     if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
+static void pca95xx_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -508,7 +508,7 @@ static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
     visit_type_str(v, name, (char **)&pin_state[state], errp);
 }
 
-static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
+static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -549,7 +549,7 @@ static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    pca955x_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
+    pca95xx_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
 }
 
 static const VMStateDescription pca9552_vmstate = {
@@ -619,7 +619,7 @@ static void pca95xx_led_init(Object *obj)
         /* LED variant: expose the LED selector state as led%d. */
         name = g_strdup_printf("led%d", ix);
         object_property_add(obj, name, "str", &str_type_info,
-                            pca955x_get_led, pca955x_set_led, NULL, NULL);
+                            pca95xx_get_led, pca95xx_set_led, NULL, NULL);
         g_free(name);
     }
 }
@@ -635,30 +635,30 @@ static void pca95xx_gpio_init(Object *obj)
         /* GPIO variant: expose the pin logic level as pin%d. */
         name = g_strdup_printf("pin%d", ix);
         object_property_add(obj, name, "str", &str_type_info,
-                            pca955x_get_pin, pca955x_set_pin, NULL, NULL);
+                            pca95xx_get_pin, pca95xx_set_pin, NULL, NULL);
         g_free(name);
     }
 }
 
-static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
+static void pca95xx_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         s->ext_state[pin] = level;
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
+static void pca95xx_gpio_in_handler(void *opaque, int pin, int level)
 {
     PCA95xxState *s = PCA95XX(opaque);
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
-    pca955x_set_ext_state(s, pin, level);
+    pca95xx_set_ext_state(s, pin, level);
 }
 
 static void pca95xx_realize(DeviceState *dev, Error **errp)
@@ -671,10 +671,10 @@ static void pca95xx_realize(DeviceState *dev, Error **errp)
     }
 
     qdev_init_gpio_out(dev, s->gpio_out, k->pin_count);
-    qdev_init_gpio_in(dev, pca955x_gpio_in_handler, k->pin_count);
+    qdev_init_gpio_in(dev, pca95xx_gpio_in_handler, k->pin_count);
 }
 
-static const Property pca955x_properties[] = {
+static const Property pca95xx_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
@@ -687,7 +687,7 @@ static void pca95xx_class_init(ObjectClass *klass, const void *data)
     k->recv = pca95xx_recv;
     k->send = pca95xx_send;
     dc->realize = pca95xx_realize;
-    device_class_set_props(dc, pca955x_properties);
+    device_class_set_props(dc, pca95xx_properties);
 }
 
 static void pca9552_class_init(ObjectClass *oc, const void *data)
-- 
2.43.0


