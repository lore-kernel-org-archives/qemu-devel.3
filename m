Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53BA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=IuV6LBlc;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=HfkEpay7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfS-0000Xh-3t; Tue, 08 Dec 2026 12:07:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybj-0006Ak-Sb; Tue, 08 Dec 2026 12:04:17 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybi-00065W-3X; Tue, 08 Dec 2026 12:04:03 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8ElF173609049; Tue, 8 Dec 2026 09:03:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=XbrPOiwKwQo7Y9xLEx4hj9r5g/k/4uE3T/IuH07Nx
 HA=; b=IuV6LBlcBdTF1kFPQs2kAntLX9fiipOBKNTmQj53La4TIPcswG+fKGRT5
 cDIYIEzIwMK/HiXbKb1LcgyKk8r2cVshHOX51sKt1NE64betJVOpTrpqtDzHOOg6
 UpsLIb5ef/fmZapKUbfOg2pDvKLrd53g3Az+WsjOcN7DF4Xe5/vIw7mjLYr0svMq
 XIdfhblRypS5QmHQ13NqjzYKLAcinTWZssQ28mIFE8Xpu3buWyl1UVK4Kh/DyC8C
 dR7I44pGirg4ZT/lSU+Zh15KDAt9RpTETPn9qjyuMgQIRFvB5oS6DHlUoQF4j3gS
 i5lYbwELpt+vA6WGZ58dPLIfuvYdg==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023131.outbound.protection.outlook.com
 [40.107.201.131])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqm9ajn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vvWkSk1wtHFNYVPH8y/cLh50UiWySA/xUYD5V1kZn/pbIPDbWUmTKozI0FZmJX7886Kz5pd+xXtHr3H/IDvt6GLP00loavGSBVH0T4iZuLDqV+9lvqwdvtfn8YwAySZc6K5wQiWiwOGV2nsNkZUfRNdQ5YIjkbY87vRK4qFkDNUhkUAH1QxDbRu2UgFiNkKaktIpOEyLi+m/2hkE2BHvkXjRyifEc+A7DEJ5c046r0Y6K1+ZXgpM3XIEMo3yT+usBefxhOJIygjytJQPeCsaogXbJy6GFWbflwrNXvp6lxF44jpVT2+modkzyZ6M5cnuoAkcfXskc6LI9VnLWXMthQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XbrPOiwKwQo7Y9xLEx4hj9r5g/k/4uE3T/IuH07NxHA=;
 b=hQmvn9i39z9xsHKRmf/dmXnO4Y71f6g5cVhEqo4FjjoaGYPsCSGiDyV80Ml5yT0cUDMGyjlWCQbCgJQeH6xXEaru8sxplMJRbYpCsufo4Dr7YIqvmz7AdZzY6BU8Hos8Tp7hLUx7xnssUjm+ZZnmKrDEUfksJb7CnKC7wwnAKorAYYOrrS/ij1JKoPrhfczu8LWHYfmNCJvmn1+JWPsFY079o56yJ5I2vNI4ICjW1hGsLeeXdJqjSo7hUtHXOKcuo3JgZXKg97jjEjm6Zxf/qu5g+IcED+2t/4RlNz2pdWTdycTp4dJNvTTvf3N9g87Sk1oAoERN4cLG7lZi6u9NCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XbrPOiwKwQo7Y9xLEx4hj9r5g/k/4uE3T/IuH07NxHA=;
 b=HfkEpay796oHL9xNDdYtWVccc9G+mGCA64uzdjiu2d2s5PfjckjJDt21y7lKauCsToVqLH4fhdcUAHKkdJvl4kFKKzJ+RkXBeEKsVzp9M6iUjUnmvbWTvaDMZReeMjRnclx1RkQZbcI33f8NcVK+MiMo6kP0SRH8QmEqvJcq3clKYYqD8baFADKbgAd74dUprhQXCpPLfNG200svuUQKDe+eO+3I4ZXBcJWbeBquWk9zbdhIX7Yr3v6gJkLP1Ld+xcFVLHPaPZkwR/2Mxl33ARkBiQ00CboEt9YGwhu2/1kzwB49s9BBfwZgZxAV0yqX0A4tZPfBO4/SYPmk9+XcfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:40 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:40 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 04/27] hw/gpio/pca9552.c: move LED chip autoincrement warning
 to pca955x_autoinc()
Date: Tue,  8 Dec 2026 17:00:01 +0000
Message-ID: <20261208170322.2021845-5-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0019.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::44) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 30293ee8-b25c-4986-7fd8-08df554d3546
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|41080700001;
X-Microsoft-Antispam-Message-Info: zgLqr+HQjVipMnib7ETZbAVMvMyEuA6zDV4yx83VxJ93ewFCbQVpYo+BxOpSWvqpuDuDFRKsX1pawVT7R5mEubh/B/mdVPaxY0I13hBsg6FKB/vPpcok/zrbtUXsRRRWMpC+o1nJpGqou2HOPReav8lgD9iIg7JPmawYVTsGvgYZcCPJ9Htcmvk+wnTA+27Qv5K0S+QXW9mhRe+GFQAAwBH5s20R3SahrQAGek6vMzIu+eJjw0+D8Zy9o7Ikm/pzgRGWl7HchlIbxePOXXCmp04v1kDjBHflfuGrRMBgIovdzGSgLoJZCYjy01TN01ypRBUSRNdDAHDfjxkbtuEylHVNbZ/o4sTvS63izEMgckJeqR96sEs/XPHmi38kZ6BpF9xfwoIEQqRxizV2U3ShUWZjyNSEKtsiV1xaeKEsCOI/qP8EbJUsG4uakvmR5wO2JEXFCHQoONqYAZFcCIlihri1hAenWGU51Qg0f52ih6Y2bD/4aF8s/0VgexVIUaw+sVuNGUcI4bpoIHA52QUMbeeQwGYNxY/rs4Btkf1zReavBkgmod5AkRQ+KECWa1os2Wzj0tuvVYuWzeXxo1xZglWKkV80ie53qSVq6pM1R/XZVEmTYfsivCqJ0W2/b0jRsnRvCPTT4bCIGTfTJbtcpiErpCN3Bgm7Re/CdpLhK1a3UXka9tqexnKb0zurTENjE7Hbc6nr/Q8GXsMjNr397s34LHQtzH7L2qAlx7/oQIk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3gBdMWgEXaMc4ribgbxy5hPLC3o/JjtNjhbWlFOWgz55/XPJWOHYAXHM2Oh4?=
 =?us-ascii?Q?hdI013tvrikZXmBn7IgKwF6H0Z1HyRvS4vN1bb6LCpBKWeGO132FakcLB8aR?=
 =?us-ascii?Q?zT3VB+JmtVwbbPTZYyT1H5nCO1RVlfXqG3DCevD954p2LFu6B7d8Ka4Sw8LY?=
 =?us-ascii?Q?cDyVhi2h0YD80F26uAruqyc5izq9Q7vVTkPM7T7OjvQaCGjebGNbiajGMTiP?=
 =?us-ascii?Q?WgAw3oaQU8+Og+fvhkuxkXhK3IYlaTCOw65rpnPe8axs2bEWOR9D/6iCaQ8w?=
 =?us-ascii?Q?gG9IsG3eF/WrSrH4QVDeCunIRRyeRhaZ5GcDpKdUbwBC9mnnQ+N30+5wnQNZ?=
 =?us-ascii?Q?bDjUYLEoav3AH7mnNJjHdGaCzPn8C/6TlZeJpzOULdqVCL489y2EEgJtvKsv?=
 =?us-ascii?Q?trLw+/y15O2P/HsjNuBaQkxAN0XsJ5SRECf9VeknOI71PHxWJWzy1URge7as?=
 =?us-ascii?Q?IVoRf2lPuktmHVpXjrC/Lm8RmnqHQvh3J9UnHLFEDqF7rCR5V6iCxNH7P0ZB?=
 =?us-ascii?Q?NFim4cFcIIAUhaOiRG3Q9JwdfCyoiNFpjFTwdFRmZX/BxPA0LWUcQcKzpsu5?=
 =?us-ascii?Q?Q+R0llwuBz9RlQq8scJYXDsEsCnICFL7AUCQ6hZcvUdYKOdJGSw1Mc+C1tuB?=
 =?us-ascii?Q?8+jfFMgQdDJ3ECT/14w0XqXbA3loYKdg0qkczuru9H2EU5pGeAQwovnL6l3E?=
 =?us-ascii?Q?YiE8KdXRurSdL6kaK0H3nyp19XMq9kBqxoqH5WhjghbtoliUCZu66zsags2S?=
 =?us-ascii?Q?yA3PoKgzc6bUpJ0lp5PNruuI3LPPiGdCcdfk7SWIUM22+h+Gh602U6XAQXNC?=
 =?us-ascii?Q?ddS/1Mkdjkycmp0e7WuBc0FRn8bQyB3eSNQ6GlRXdYvcEhHGGwGHucMMPmTo?=
 =?us-ascii?Q?1U5HgZpR5gx33V48rCTeYAgV3HFDGZspOMoMG8uwK8AMbSrLhukT7Js4nxio?=
 =?us-ascii?Q?gowKtgnG6uIVE9wvl2RHPR2OMJiOla8l1/yd86zO4jxpsQ+enH5KXObn8cBe?=
 =?us-ascii?Q?+zO9DmKeajAXMBufnk2pa3M8X3vKpw9gjLtUIpM5YcmUrZ3dAacRr1JKiww8?=
 =?us-ascii?Q?40nOCOOn1xB4Zzs0v2pRAXFCnxlaRvDS5QJvIe9Jtb2C5MNOVg1JmPidFU6U?=
 =?us-ascii?Q?Wi5HdfcC8GP/ntbkKYRoTRvcdUs/+lVY+wWsPztlCaXeVU3LTgaUcPA23R3H?=
 =?us-ascii?Q?VH43oQvZFQnmem0GZGAVYPS/DloQnAOVT9UbLQ8pnJ4AN/rrg5CJ1jU/iLiA?=
 =?us-ascii?Q?UFOpyuVIXyk7gPnT8CP7+btEkqRLMK/dgdtjvXc+kzycmvQEwCZ7+GNtOreS?=
 =?us-ascii?Q?VS+nNyXvGhSO6UbHWfy8+DHpQmWpJSAOWwgDPhoSN/pBw58liRBeYcC+ittr?=
 =?us-ascii?Q?pHcdY9Dh/NFxB5QDkFYX1CS6oleky0Nt2kUEu4naDACAp2GJFGN8uNIpcNIc?=
 =?us-ascii?Q?UA3CuPKi3Skc2PHMBdhLoQyNOBlyIdC/tf4it2ZN2XH3227A9Rm0m9NKmLr0?=
 =?us-ascii?Q?olwCslOnskxOGW3YAEwvk1D7fCo62axuJed33FEzhTladfP360o5/DQ3AaRO?=
 =?us-ascii?Q?rzI8S328fIIjebVBnxnq6jWnQS+HLJcewh4kaOGjHJz9sHoFj/FbcPIFBg6c?=
 =?us-ascii?Q?IL/ErVirhIceFFJAryzkMurVaYAtXQmPRJc4SZuq0+XHq2dl2yG3SZti2e54?=
 =?us-ascii?Q?/PKoWrXpSBjnKbh/TIuHZT//QnHaS7ByAZOdaDyy3BzWG2y1HKLUm3s/1/0u?=
 =?us-ascii?Q?MdPH/GgD3tvFS98fNlv+arJT//Nm2/M=3D?=
X-Exchange-RoutingPolicyChecked: Gig5swFdoyTQZsBFRUCFHyAJuAEJensdX6TiPGrIrkbSryaHmCIDXLVNP/96el1B796LR+/YTMCmT59JqsFKW8VAOPPjB/nqZ4e1SvXoWr+1pXJE6KgbzTbpkH5NT2pE8DfIRqCzYb7Tcc3kbilXCyTNtA5wjbsuQjZjIr7tztjYjuuzqJVvtWcnRoZaneHl4uBThyEDkobYiliw6Ll5MvxZfSkhwDH8VWAwIkSH7sApV2nrVXNzAxC8JfmgcmZz+2wDOv7zFdU9rBZSchrqduZtAK+SuXADgvl5q5/XpJDx7Y51RZBtONidil9lh7W6d1MlqheIKqpsLe0v8j7+xg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30293ee8-b25c-4986-7fd8-08df554d3546
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:40.6960 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VbvSk5rEWN8eimHrALsm9e4bZq8LT3n/diydV9c6XUEUhKCtXWx27m4R7fGlFeuol3hab2j7ssz8F/EmcSveoxeNxguOik7Mmbe6T022rxw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX3sc6/BuUSUcr
 mh5moyGvKehwhfKOKwsV5CUag2+PAwYkKJ8ph4EUq8e6q10YZqg8anMzZYrKTV9kitg9HqiZTzR
 P/zJmoqy5v4OUnkaLJig3S2I2oSlyDVEyGXaTckI7cze7isi8Yezpz0tKGE9f5y5CeQ6ulqI+mp
 +aOMhennAn7QckfIbmo3lLDH5DFSzBxq5LI0q/EwKHrLqKywAXI8cC/EvUx/0wypOsFIvFxpaGf
 jJd0h4Y5HtjRYRZarQliMJnZkhDnFDnvSPwOKRCGf525OZGb9YsLO7MaR8ReVanlvRLF5tvGhuD
 sKT0liB+75tZs6EfF7sJgx9o+eBmWr5wdWSclNVEypVfDY6PcBJfuLPWn7Mtgf+JqLuBs3ryfaS
 0pMidCyZuhKl3qxbWLneYdv525l/p4YZdEdVzo/4YjwAm8zpXOg6T6CASOO9ZWC4xPfMTbPgklT
 k4D7nHt1TsbLgTnXMcw==
X-Proofpoint-ORIG-GUID: smdj1McWkVlCjMCu7Nx-uRIKQP2kMizl
X-Proofpoint-GUID: smdj1McWkVlCjMCu7Nx-uRIKQP2kMizl
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b18386f cx=c_pps
 a=YiOwH4ClqGLeqjbxKXDYtA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=PVphMbAqkmECe0qp9acA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4qKG9T4Hu9Ux
 LmpqNyw96OLVW+Kdmj/uFtmwoBA2YDMoNH9d6NWu4QNfIStuKedlbN290ZQAuHiIs2egb/FKC05
 CWWyZKfgOiR3RV092Bms5waXhz+NWbY=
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

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 34 ++++++++++++++++------------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index bde9b80ec6..3808de3995 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -281,6 +281,22 @@ static void pca955x_autoinc(PCA95xxState *s)
         return;
     }
 
+    /*
+     * From the Specs:
+     *
+     *     Important Note: When a Read sequence is initiated and the
+     *     AI bit is set to Logic Level 1, the Read Sequence MUST
+     *     start by a register different from 0.
+     *
+     * I don't know what should be done in this case, so throw an
+     * error.
+     */
+    if (s->pointer == PCA9552_AUTOINC) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: Autoincrement read starting with register 0\n",
+                      __func__);
+    }
+
     if (s->pointer != 0xFF && s->pointer & PCA9552_AUTOINC) {
         uint8_t reg = s->pointer & 0xf;
 
@@ -304,27 +320,9 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
     PCA95xxState *s = PCA95XX(i2c);
-    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint8_t ret;
 
     ret = pca955x_read(s, pca955x_cmd_reg(s));
-
-    /*
-     * From the Specs:
-     *
-     *     Important Note: When a Read sequence is initiated and the
-     *     AI bit is set to Logic Level 1, the Read Sequence MUST
-     *     start by a register different from 0.
-     *
-     * I don't know what should be done in this case, so throw an
-     * error.
-     */
-    if (k->has_led_support && s->pointer == PCA9552_AUTOINC) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-                      "%s: Autoincrement read starting with register 0\n",
-                      __func__);
-    }
-
     pca955x_autoinc(s);
 
     return ret;
-- 
2.43.0


