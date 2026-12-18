Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12335606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ln0cQSwD;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=bE5UKiBw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebft-0000Hr-N4; Fri, 18 Dec 2026 12:23:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeY-00072Z-E1; Fri, 18 Dec 2026 12:22:00 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeW-0001WY-M6; Fri, 18 Dec 2026 12:21:58 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvdS32972428; Fri, 18 Dec 2026 09:21:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=M/iwoWH6PYkTr5ZsQNzTPjNR410sReK6N/BHvMV1Q
 b0=; b=ln0cQSwDa/nY/BDnQsGPfnW7AZBZWiMpXEU76f8bSz0Ghz/8aMlkNtEN6
 4UPUM0zINJt9MvVUPJvVo8uoHEJKR3QNu1UjLRMDicK97opxbsbk7LRdub7cCuaj
 NRcLLbAk/SwY6cOot0PkWa8dN13b//QYBh/ZxjATPZ8Tj1Eb2uRrXNJL6loG9vGB
 0JBtQvACrDdBeIsIYW8Oxox3SUWRcrsaA9nL9favUWFlXi7kki/hjjZIr4gTXtbt
 SqCttRXiCc8xpHx88P9BHtpmaCW2nMnHLHAudsLjek/lFGfoG1GtYEbsSv2IJETW
 rrp9vulipH0zrBZRMAYcmTcTmogBA==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022105.outbound.protection.outlook.com
 [40.107.200.105])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmqd528ac-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmuUNQ+82u2ceRUznTl+AMdh+oUH2yayAqsI35S/NAdpSLaYk5YXEVmrqVPt775/ySn7eE9fCdnDwgWWN1vGG/FmEUB47phj8ZLnf8whLG8e+ZarqJFLAGQOgv42QBXf/EYoPxvM7oRfFZitt0hgI0PpPc1AC5weBxHblIhBO/dntY8UZaUIT40Y3AN9CPA0J0aoO4IjxWHavl42egFgr9vPJa5pQvZ5doj+lLaR1OOAXj2D1jgzAq/J649CqTzAPICr9Wlvh7apz3T06cTvCRRruFu8Il/3X6xPjgvrCIb5onRvdcLfO9GBEZz+0zUjN/LW1OirKXO0PV3ZDZJM5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M/iwoWH6PYkTr5ZsQNzTPjNR410sReK6N/BHvMV1Qb0=;
 b=RuHF2H8nDDDT57kBNJ1fA63VYeJFwZ6Xbfv0M+dJz5ceZu31tLg36bW3RlXOirSNgECEf4O4vaY18K9TGqeuERNGCk275Qo7DQ1LMak96iLRqfxRadajaqm3KzxDfL+upMjII4J7BrBXkHzp6mVVkJ3X3+TiHDZXufqC1J0TNWiC3KEfz0sM7kjneP7FIvpJcOJFC6gTBElcFJK7dnGv2GkIYj14X3GtoGsZ9qf36ONzZ6ToyrBXIcYXI+okmkdIxYx0H9DeJfJS1/B1bBi48zxv4pTA7T0OrkcYOfUsefRYCKKurlBkLQkoNN3HhdAczgLB7PtshzoZR+m5IzqN4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M/iwoWH6PYkTr5ZsQNzTPjNR410sReK6N/BHvMV1Qb0=;
 b=bE5UKiBwhByaxCwc+z8pkIKrs6+kb/UCoYTCZejo4dUgZUiJRj4qdeHGYz9gMivvklW3N0Qracmbwf8gsXDxGiYyID+n5yejf9OPZ7gszClRqZxhhh/jlhNrXjNcLHHFedL9IuZufw0LvskE1kj+FgvARaAS5S1c+BZMkjQps/6XEY511jisyGXt9yAgY0COYFRSjnhGSguEa0QtvoCCfNkBPmTq9uHk50UEkb47bsi0cpgZ60fDY8QNgda3lADFlFrOgiGHTZfgBbm1So4QcHCr2pePqARNZdJ9XmMVPoeqOXXc458ZiyHHY3Bzd8Ni3mOoxtM55sQ41sr0ty1Siw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:34 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:34 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 17/29] hw/gpio/pca9552.c: introduce regs_stride into
 PCA95xxState
Date: Fri, 18 Dec 2026 17:18:42 +0000
Message-ID: <20261218172024.793692-18-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0072.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::13) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: ecd79893-9b2f-4e20-0945-08df5d2b5db1
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|921020|18002099003|22082099003|261021121427099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: tVlUFQzDOVQfZXMC8/Vs3HuvGewmtexNEDNkv0aNVO3G1oYlggL2YvRlt2d5lJE5B8mSLdWpoHVUeIiFOB0+Q9rJCrzyaiGFgi+9TpEe/mdRTlRdDwym2ms7dy8jRBroAcUEGCdzRbWrY7ik4iI3a5zsJuWPxyz+K7f+69pkvQbYt8o6XKloVxQ/72T8muzcAJdsO42Gjcq/F1+fBkJjFJ9PbGfbWJJVU1UMVI+2ugNpo/jiC2xda6eSwebGc8ZZicAwIeXYWfQ9hnrrg4937zgDJFtiR3cPWT6OfLGMc6j6Vzs/XM7TmFlp1gghAydkrLaGnb9u7P6PBEHR2ywTJ15+yngfbx7Azs9W4aWuFYMzib6gjn07S6lMw9aSpO1RHemVlY73dxpPHosIFGcpMUPl9oMPNhygdcW9V1D0InRFLDm4/7Zgg0rpbDpT1OY6rHwDRs8BHdYKaBk5XFItokpsrSV7P+i4p1dMXaTa2Zkxwcbof3+zJG3NzXACJ188svmYBhiC14Mq0a0VYl5wA6aWHiskM3aD9eoQtEPNj7fsP8KmaderuzORsoyT/C3cgsSCRB72mLuZe2jm71S+LzuLe/Ig2jcM/dmbgZx4bVI3mYfsc+27JZILij13pNkkaC4jWHGG89g1v6LxBD8tw7/9RgW5vjpYrRCsBTfWUGH/iviPA49TwmN9GwUzlRMosUea3qMiZqndMiTSPRiw/zLZ5ZwFgqabSTd1IKE5VkXagJiHeaHPyqvphGUpmqIp
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oZNkCxwFRIdxQ64pfIjFreMmwMt7p0C+CSg2VbYiNN7eXZany3L1TxrdMy0s?=
 =?us-ascii?Q?F3BTfLenweMV5RUXZFALcLq7cRTR4syJHDNMJbZBe/Tuk935Ph+nU8CGgfFJ?=
 =?us-ascii?Q?FXeOt6qAt9gC0VyppYFJkcJTMCFakki9Ye4npjzXkoDf3ERWlgUZ9fc3N/hJ?=
 =?us-ascii?Q?YimajzLI1jBxE00q/3cY4jc4/V3PAfYc8DE5pF+1BnpQAHhYTFHN983yogWq?=
 =?us-ascii?Q?Qg1VLA1llKMGD9aD+0/UfSzWJAjIMpJpVNBP5aahKar6dHnHY1SGaHzZCS+z?=
 =?us-ascii?Q?Xtfcu4PibEPQRx44hk2uq8YsAzw3VDb9b+4OBFRiB1pwi7mKLeXxuF/kbJ4Z?=
 =?us-ascii?Q?yphBZuYmIOhXqp2EtFD3D/vHB9jQlwN8vuL/REvJ8JtDbViSQ++dDrGkEvyU?=
 =?us-ascii?Q?xDewemUBVDxw8f0bsA6h2UkjpEbn9doICQi1ZwsQkVbieTMnBQmtaSoVWEmp?=
 =?us-ascii?Q?68JwB9q/rf3Z4XkI1H2z/h+oii976ZXPhopn6iDHUk8/ZE0r3t08KopjWkYg?=
 =?us-ascii?Q?dfLyeQI7HZK11un0cn4aTzYKFt8XdzIWM8WNeR1QSC9qffrzJkNUnGCy2IMO?=
 =?us-ascii?Q?HVVz3+PHsvdBpu3hfFJJwN8y0cAWa+JpUtIGK6TvTZ4XSZgH0+iq1jnReoom?=
 =?us-ascii?Q?auoU9qqeHKdSHJe2BjZdrW5DIYvZY2V5mFUSTg3WtomEgXAtMJa9JLAIafeg?=
 =?us-ascii?Q?EJ2y4DHbPPw2d0yCWB2H0DdANbnFwVIFOE2Zv8L29p6E5rm0TPyErL7TtLnu?=
 =?us-ascii?Q?ab/Z8+UBuGQ3nfOe5u5tubfyGCH6LPFNVy/LfREDhSSMG/sBYU2qn45CZCEx?=
 =?us-ascii?Q?HAAz74CFClzF/R8UtOoA6cpUB6j44eegbJCK9LkjNDg8OKq959H+pwpcdQfz?=
 =?us-ascii?Q?U5jLSl4VmXYpznPPmW92fgFvHZmK5A33ChC3ggNJi+zSc89u/p4okOGbe/xO?=
 =?us-ascii?Q?DNmyJsZ7JUweXJAnysBgfNgmc+bH6KynqTt1vq07Yw2mWLEwLB1uibWryuBS?=
 =?us-ascii?Q?y0Zxz2/hLWd8ux5T7rgcBgHGGaqrZKyjI2nBubyRjR8ufMALJGn78DeuVKNs?=
 =?us-ascii?Q?SFFAoGMpuxL6VnpMpwDl3PfQthPZo9Xm+JIb0XT3Dem0ku5eIgoc/f12FPN/?=
 =?us-ascii?Q?Rx9V/HwzSl0X3FQRDG3sGgvjRSx+mOYSHiAa1L64zp2vhFyaEGP9Ew1mPVvU?=
 =?us-ascii?Q?9eoMMAX6ho/hslphwc6x3AEbNM91G0r6EkrSb7tOVFeKCUeR4tEweXW5ZI1/?=
 =?us-ascii?Q?Nu1jHmelk/XyyaiGTlUbJ1zTdSuOwRmR0mJqBsqztQbTJrniMNy3PTu0iIYJ?=
 =?us-ascii?Q?T+i2cgOh9yF2YdpbzcBKWeI4rrj4LwiiZqtGOWO0ZgLEjpCvqEtLR1MV6V5Y?=
 =?us-ascii?Q?1zDDYmVFPv5WwV59bZ63bbKyrKZBktAO+ONu4ZGfFUDslsMRbaNJtuo1uy4h?=
 =?us-ascii?Q?wE8pjZzKKci3oogI8eBPKFb2x7FgQQflRsLmElwQ3hJ636aRoJmt8gORl+W5?=
 =?us-ascii?Q?2QQk+LJC9tW9ZLnI2IK4C4c7hJf4O1IWjxL+eE9Pt61Rd4J7gb/ybTzTfCq3?=
 =?us-ascii?Q?iC5NCJWVZQj/rD8qaWRXGX1h/rkLHM0v33I2fCkmsWsTMHlQ40sr8kUsB+1m?=
 =?us-ascii?Q?ZGU8e+0REok5oXhUWmQlSWEwJXKZxO/0nxEqz85arbsC1d+qIHItagGp0Rum?=
 =?us-ascii?Q?4v3t1N5IikTwkSecwg+UizxvwBtonNrgyVVCMoKSnxwOSD18TPPB85YKo+8l?=
 =?us-ascii?Q?yTf+sx+5heESaP44u8lReCiecc7bcMA=3D?=
X-Exchange-RoutingPolicyChecked: XDFnLusr44GdLGFgXMw0JgVL+lNlFgxF3QBhqaB5XSlqEljSMYp1ekiRTpfMPuWfn+mIu3Beqgo0ul1fnKEFOlfKHutQ7atFVS8e3nhgXrpfO/0s4SRQIpWIPo8POqrjMYlvPL8jDOJQT4ou5B6PllZ5GmSEH/B+PaelroYvrKQdN0CXJr1lhrarO3CkurAj64huHzDi+8+F1rxS/p1F++zOHFfZOpgeOPVrenTRtjFH9GnFnKfdINr9Pn6Yc8bj/k3uQEfLSD/4po3i8JW+UXzU3H+xsPN03+7Tk+bgK7BIho3Wu8cacggIbr97H0VAfA0mluuZkLbV0ood/8HNnw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecd79893-9b2f-4e20-0945-08df5d2b5db1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:34.7705 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yaqfADsNEDntwbeW9kEfd0Zgl69wBiKUDQywvoDJvK4W82eznoZ/T7ZzdEisr1Qw6RKDOLjumEWz8aAPaLJR+2iT4t3l4S/RrxCQ+vnzLuM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX135dE9oT8gKU
 mCLpAmXPvXz2KY8oRJq0hEgT+x9pbpdjkeczhBjx/YWzJg2efmzZORseNJupCgzy26VUL2fh8g3
 P8ds4dVlXxkFpY7e82FOw9+LBAFc/44=
X-Proofpoint-ORIG-GUID: oEUWa1y8TiknWv_yL6gRtuemA_OMDcAX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/lQ8e150iMsh
 vZOMCAapgTdByhw7224r0kDu3eHj5QziDg4ZgsM2HaFhIL/IQ6hMY1KAWPlt3zPQWCvy+Oi740i
 UMlf0gao6AFKhafFBiBV5kM/JQokRBMwA7tJqBqoE6SBWS8e2Fgk86R8InZIZFRerBG0L9n3z2q
 NI36rgaj4Q5smp27IbNSjjByZrRcgKpvoIIyfoSQBCcgprghOQuIYrT2KfOZJcBiiEDIi03z9Z0
 j6sHhOUnmNc4bOM1mINieTh/uwi1Vo4px+H1bhxfvLaGpuYCYbIX9Z8rr7ThCkNPjw4UGdYO8/E
 ZI1v+g/wZogfRnzmmnGhN8+oV/dtQwKvzMHBVsJfqcSIAj+mbxHzQ3DHJfgnfHggejPDbQi0oL5
 GzcHXmfTVrGJeOgkl4fIupVBvpBn5rOKIRr8+5DwhpxQ3EIWocXxFsN+TtdfxXICguLsoWGjPKk
 pXwo2No8D7cIZ5vQT/g==
X-Proofpoint-GUID: oEUWa1y8TiknWv_yL6gRtuemA_OMDcAX
X-Authority-Analysis: v=2.4 cv=YKUKWhGx c=1 sm=1 tr=0 ts=6b256ba0 cx=c_pps
 a=h8kfmQfytRRkrxAHbIOtow==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=vV1bIgjAFrNLCRRFN1kA:9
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

The next set of changes will require the calculation of the register stride
based upon the pin count. Introduce regs_stride into PCA95xxState along with a
new pca95xx_get_regs_stride() function, and store the result in PCA95xxState
when instantiating the abstract base QOM type ready for use.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index d636dd68cc..e680714df3 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -42,6 +42,7 @@ struct PCA95xxState {
     uint8_t pointer;
 
     uint8_t regs[PCA95XX_NR_REGS];
+    uint8_t regs_stride;
     qemu_irq gpio_out[PCA95XX_PIN_COUNT_MAX];
     uint8_t ext_state[PCA95XX_PIN_COUNT_MAX];
     char *description; /* For debugging purpose only */
@@ -608,6 +609,21 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->len = 0;
 }
 
+/* Return the stride in bytes for each register */
+static uint8_t pca95xx_get_regs_stride(PCA95xxState *s)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+    return (k->pin_count + 7) / 8;
+}
+
+static void pca95xx_init(Object *obj)
+{
+    PCA95xxState *s = PCA95XX(obj);
+
+    s->regs_stride = pca95xx_get_regs_stride(s);
+}
+
 static void pca95xx_led_init(Object *obj)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -742,6 +758,7 @@ static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
+        .instance_init = pca95xx_init,
         .instance_size = sizeof(PCA95xxState),
         .class_init    = pca95xx_class_init,
         .class_size    = sizeof(PCA95xxClass),
-- 
2.43.0


