Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A76606A336
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=EVm66DYA;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=kCb2bLSF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIf-0002BX-Fv; Tue, 08 Dec 2026 10:40:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIS-00020R-W9; Tue, 08 Dec 2026 10:40:05 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIP-0003K8-I7; Tue, 08 Dec 2026 10:40:04 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogA168056; Tue, 8 Dec 2026 07:39:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=+VmUoVVFm72iMTEZ3YFHOQaMS5fQpIYFJc+RKsQBU
 UI=; b=EVm66DYAjdj2TNqJ/i0YxKjCE+WHuq9HXNcVtU8G8N5Q1qecOfC7U7px8
 R/PMMtlx36nsCch54ingieWORNJLpEpKYZh6aDNPoRZcOV+Kd1SD6YT5ziJcm2U3
 T0vfsdyEkwo7UkJLn+y6NU08e/MJmU5/gRnjm172b8rIEg175ESvgJpw2mSnedf2
 7OmpoElHvMXxr5Ptt9WTQjDRSqXCZvMLVWd/8VLuZaAdOMKW5E5KjyLKeNZNMWd6
 voin1IigInhNvFK9rA+z5jB6dhrbsJQwyD5/fYmypvFrty+6xlh32osM3l4ci+vc
 K8rcN3VOKuAbH7maTWUJvFA9Cp2cg==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-4
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H/3RhAacVazfxY74Ls7OT4kseee1+BtLAVHylLm7kmspkLIclCJUc8U6yIai5onZDueHa6R1+6/NywbUxfrFm7vcmoi/Z6HMpsh+JODR9R0HErk/HqB+R5YM9wm5ZyN9LyaCBGt1QktptTVvwxp20CMaZG+n7uytFfSfCRJzI0kyLMpjbwlEUZCG+CTpdsE2k+p/1c8dmZDwPudI2MvDrkIkm+KeS+RPVT31eKsL/oKgGTL/xlyV7dgxk3/G+FOCTe0g0ak7hIcqhk53nvm5wChAd+vHZ373L355pik9PJ3NhpYGkUt4QEhu2pkzH5xLwcT0bmg+IMHmujKl0pu/rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+VmUoVVFm72iMTEZ3YFHOQaMS5fQpIYFJc+RKsQBUUI=;
 b=TFW47Y8OXMYQr62MVgSD+Q9or7YiXi2yyht5O6+T1e5AJy2QO0X2mtdJlflZ78beO1FwLRQ0wiLlhR8dP+Ufk7iRDyGCi4JPl7YQ+AM7do+V/itCiWgrXTSnE2tFT8/8yz8rEnZ7r358ZsuqweUCEFgHgbp5/fhSzAnH9J3l7H8lLqPJ6juB+jfogoLiBOGl0cd6481wNOK7zkIxxiKYSRoWVT6AzZlDqtxq4Dy5t5ee4psf5mg+pZqWVQgKtD8rZg/z6Ih+COab3m9umDlv8aovev0lSgFqmmWmTQ1ldVLHFqNLXLlYW5pwP+ossfJeyhYtlIN9SSs5117AtZHqiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+VmUoVVFm72iMTEZ3YFHOQaMS5fQpIYFJc+RKsQBUUI=;
 b=kCb2bLSF9SGHubOazttnPtSI4Ow3vlLzCFfM2obB5chVo9jvn+TQUmGToCfU85npKC8AaQKQNg32lLkdKZYcVzQY+HhsqJAf+PQsFU2p00M0dHYbK/rQD9m1IUVrHTQXS5XljQCMsGuG0PSlvzpqmoymRfa7b4T2OOzmNKlOcqQP+b/3l1faxjowapb9Os2NNipzaZpEALYPU6JNXmo21zdg8QRMGEdg/0nJrDz9DfEC8Rqe3DfKlp+97vNte1s29LbcQ0ROGakgVkN6XYMKYRGUaGyTvgqjGKM1dyO5mudCj6Ajnk0Uws7Co7Kyt3utdIGngdxIpuXl1IYNsWxLkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:54 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:54 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 03/21] target/arm/kvm: read all ID registers from KVM
Date: Tue,  8 Dec 2026 15:39:18 +0000
Message-ID: <20261208153936.1773531-4-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: a04ff42e-ec08-4074-a0a3-08df55418175
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026135527099003|261026140227099003|261026121527099003|261022105027099003|261026130827099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: LzVPssUwRRBw6ygXlanWEMYJGCy4fUefmQHgYoRRbRJVlYxItGPRBP+r8pUgvIZZq8brmQ1PFPY8DiXekezNXXCZnEYXE8/CSgbOu+NXtHL+HXuhXv0OA+5ygZ8fGT9PFy4nnL09xbt6QDOMqAA3KillrQFWPMrLiAVWqcNU4iP1MGaiqlsEQT1fPIiAbAwkueRPNh/cyilW4oNrEFrPr+XICIIAQnFBzneIs3RVoRiPAX5cAQ9weEgzi1QWqSL4EsGkdhRuHlZgDiZfprl9EGL9FEyitvcVdq1wmwDc43zkGbHA2+xvEd37avSA8YQ4zH75sqdNdjIzqS921n50y449BDjIVX8fXxR77DHSU/lEe9LWEpRHPnutQsQpYNYTWcI7knSfuXmxcQmgFqvvxutem6d69w2CtfbatAVRUcd63M1VBIaxELmqGNhH6AIjmsox1zslHQNTjLp2+huxq0jkS0FP/wISUSoXlbnrH353ifpU4JR19cHalcSulljD0Acfm5CMZ+3F9fZQ3HOiUc6kmLgsU4g2J/rDZGQQ6u++q/E8YbUPtZ8V0771xWlIXKO/P1oUzqqNwMKfae2LKpbpHchPIyd//zvzcLELoNpiznxYu/b15FfhfN9VESO++ZOYY15RyLA28nY9czJRJZrnZYDx/rQfrO26S1uuYE4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vGH6dAwAEFAhrbfHEjSfFBACv+p2ijaBgV9tt5D+LgYzW/xOqXrJLPqPkFhx?=
 =?us-ascii?Q?Swi4e2WqwGNr+Y5PFp1NP24ZUS9N1kORsSWIrwtSGynN+dr0MVB3DtzD6e6J?=
 =?us-ascii?Q?MYvQGBcd1XJ4ibJRpsraxTHdpQyrhQF6YjBtPj7rGcY9U9pWBMrbo383N5Hs?=
 =?us-ascii?Q?P83kgXi8mK8Li6nIqzAbtzsN2vvmNnvNshqp1aR2naI54ixKMmauURCrZALd?=
 =?us-ascii?Q?YjxJcrcYNzEzTC5VqhBAnrwNmS4kzsprWlL7zS3Qi0DrpOLkMa80S9QJ+EzH?=
 =?us-ascii?Q?DwBh51Jx2RyYUqkuMkpB89IGNVBV2zAt8BqTwnXerAtwZEZi7GGu4wzp7Bf2?=
 =?us-ascii?Q?y6mAP2v76nLpUzhXbWvw5VNMj9fcp2ZOxzBhK6M5KRKJsQnNf+G0uHLv/wJ5?=
 =?us-ascii?Q?mNhuC5CXN5u9fcZOH5GA3oXnIwFUXf7GlojBoPDt86u7znSOl/n3cfk3JeQm?=
 =?us-ascii?Q?/cyWkrVZCdURnHYecibQsBj3ZrVzNIM0aExWZ46tXFfNHyTVS1duBC0JJ3Zl?=
 =?us-ascii?Q?4C2cf6tXvop4Vxarg6/Ygbg+oX3Sqr0zk4eq8kPfGsFKRHhNv+Lk0p4vB6h8?=
 =?us-ascii?Q?meXRo4bqUVsYc9SlaOjOBo7So3gzZw5vBR4Uf+3m4KMemM9IHkR+5eiLd7yi?=
 =?us-ascii?Q?XcmynjQ+hVIIxbdVYu7eeQNozUJDxghFrX8My/YtsH0vGdLhfCgeX7uKNqCk?=
 =?us-ascii?Q?xHVvDd13wDxLpTtZO1fuo5H+liuxFc/CtSYmhS4WcK//UgQkqd652o+hY1Jn?=
 =?us-ascii?Q?3pFE6zlDhC+6vpaLH4c6m9WoevM/0iZc4ev4t3c2gLOtP2fYtuieClvpOrLp?=
 =?us-ascii?Q?zN/Tx+73Zv7SBfwnxRu7FCQnFGQwZJuY7ahrg9lT8fSJQhNsBgVTzzcIOqAN?=
 =?us-ascii?Q?xUGTNBJZ2ljwg6kZtSuEZpE1AyqlSalgADjL8LFnYk8yQWHxS/9Zi/pV25BE?=
 =?us-ascii?Q?OGf6KMEMIxiW4r2iuTzbXDmIGfl00Lnq/qku5Pk2sltj0/NjLftmnMLTk+0o?=
 =?us-ascii?Q?8U3FQzkUgn4D7y6AIevYDTiInU/c9OcKGrz9zjjxkPF9NN+XaICx9PdbYtC8?=
 =?us-ascii?Q?/DVdMct4TK8fX72xJLym3NHeKRs92YpCvPv2elkcscsDfm85hwsrBQCRifkf?=
 =?us-ascii?Q?P7zXqaF6x2Mbs1y0XsA8zZ7PnSfphlfuyfXj0xLgitYu7w4TN+EU7BcpJ5JG?=
 =?us-ascii?Q?gER/vLTtuST3JqGtyWSueMK96ZLlWD2Px7t7l84RcJWlruLvSYExNmlragnQ?=
 =?us-ascii?Q?7/FgMALSKsaRcUkzBpi0KsWS4Kp8yI1zXMC1C4dxIXX43Heb2Ad8tIg5Jqgi?=
 =?us-ascii?Q?nRauQ6u6vCzckvA900liuvGWXAOFQJxsUHmRs/B1gEoj5S4+uJQUjAG0+Roh?=
 =?us-ascii?Q?50WyftIiNS8JVNVN4ibgsUKtxpCiJng3oRXHCSD2Sf/KKHfWefsynvtWI5J2?=
 =?us-ascii?Q?qsn8N2uGRt/ka+fiwkqHvqdOcW+42Em4xWEjvqX7qk7BNEyTm+c1CVeP4pfm?=
 =?us-ascii?Q?a2mZ3wO+pUblmo5CodRwgX0Dqxy1HpSFIv6XpVa8+JEiqmQS5mEVySfpou98?=
 =?us-ascii?Q?4vKpEXpsdgnzzI2WRbPs7lHgFPrbmBeXo9J015665F6mQX38DKeG7B7KwOCd?=
 =?us-ascii?Q?Yo+9+iiKJXWrOcGav8t6oTDO1BvFAZ/dSNsME+C0eBLrgFXBA0d0JMXiL+mX?=
 =?us-ascii?Q?jeUArs4aSi5KekvOTKDn9wpKeldzfk3zkr1yKJg3FVNygHQOOCGP2MW2c2oP?=
 =?us-ascii?Q?cisO2jrMCqACPSiGMNX6wGlGENFI7gc=3D?=
X-Exchange-RoutingPolicyChecked: lhBoqwBWktGKoiMCCquzMHRWZlbbItJ5plmjaMDx2SYLFNOQxhmvJGyLdx4nlIo5oEh9zXUJEYXJ4k9TX7Pn5ENEh04Z+ViOH4AFIVi2q2TO5GfwWhmSsqS+JZollgD2KHYAtFdwxO/bSoQk+B2T2Rj0aze4EQJ5nj4zv8Qu5ulLPFjBGdNC7td7YGNW7Ce9ZjPQ9h3diiTcbZCzOLXBs4baOV8eqzS93rHVItbhihxwuAlCC6E/mdA37y+vkJGCtajqhLQ4aEwrA3uNDW8HzvQf63Rnbmkwiaai4dQD5HOLUdOhjjz/HszQG+NohMYrz5Oga00zFOTX4RsEPAAL8A==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a04ff42e-ec08-4074-a0a3-08df55418175
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:54.4299 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0y3DohGsDRPROwU8gVRBsQdwUns7ZbbTcGN9v4F0O273dMfi+V7SgCnc6kGcQUkM/LnZmMjHLm84lFQMCZqOKglU2kwDk4OPlWy41bgqxYA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3qwQoe+lHj2K
 DY+vyAAJGUBy1F/qeOCWa/DQY63nrtGr6OtcbEmgR/l36n9Y44+fi4UmCSDuH2Tv/LsiCH3tJtj
 gmVn9oYLgsserwdBtZaqjPvdjkt39vM=
X-Proofpoint-ORIG-GUID: KdJ9gCPey47vv2E4aJMINLJP6xbFcrGd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX9UOAEnAvx/k5
 iGEy02XxproH4EJ8IwZHomJCT2zuAfTvd2l8xnEU260nVwVp71NtTk2sNJe/gyJEnZcEbmwWA7n
 1tLnqFhB3x8l1KLGoQbPYgAGxEJFnuFn9yYePshKt3Ba0pQn+3eBtLSZVfyzmANSIAuVlaWCQ3O
 jmockcTIHcf/hqB8/6Wujzow82aywMduRiiY4hLtOAKW2YxvKE0lA7QMxTJEOjzpPUWOTbnPEx4
 2u8Ty3vGLlsmefJin76hF+DsZGFJk12IDThASKYWeUIFj3eOKrzx+ImuOepD4sMEAF2j64Hi9k+
 nB4+1vL49wmR5PxjRelSMACFY2csA0uRL2NSVxXBXwzLhTRdEROPAKecoEHEL6LkRg8Tl1LIFQO
 PGVbEHAF4vHiktr7WcPgyRCNObl4Fm7JzgGCwk1o9PXSpaEa3rRVrEh9PPK3hVEEi62BGL68Ffj
 fw50XN9P8OkH5ZftqRg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824cd cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=7pACwsZBKl4OSTMlTLIA:9
X-Proofpoint-GUID: KdJ9gCPey47vv2E4aJMINLJP6xbFcrGd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

Try to read all ID registers from KVM.

This exposes a more complete host feature view to named CPU models
and the management stack. For migration, both writable and non-writable
ID registers must match.

Around 5 registers in arm_id_regs[] need special case handling while
reading as they are not part of KVM's sys_reg_desc[], these are:

- DCZID_EL0: No fine-grained trap exists, hence not tracked by KVM.
  It is EL0-readable, so read it directly with MRS.

- SMIDR_EL1: KVM does not currently support SME, so skip it.

- GMID_EL1: not in KVM's sys_reg_descs[] and, being an EL1 register,
  cannot be read from userspace either. The guest reads the raw host
  value; this is a genuine miss when MTE is enabled.

- CCSIDRx_EL1: DEMUX registers and should not be read by GET_ONE_REG
  ioctl.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
-----------
Note: Maybe DCZID_EL0/GMID_EL1/SMIDR_EL1 should just properly
be exposed by KVM through GET_ONE_REG.
---
 target/arm/kvm.c | 54 +++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 10 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index bcabf31bb3..2253e7cc09 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -340,11 +340,9 @@ static int kvm_feature_idx_to_idregs_idx(int kidx)
 }
 
 /*
- * sync_vcpu_idregs_from_kvm: Read all writable ID register values
+ * sync_vcpu_idregs_from_kvm: Read all ID register values
  * from KVM vcpu and populate @vcpu->isar.idregs[] with those values
  *
- * Need to be called once the writable mask has been populated
- *
  * @cpu: vcpu
  */
 static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
@@ -357,17 +355,53 @@ static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
         uint64_t *reg;
         int ret;
 
-        if (!sysregdesc->writable_mask) {
+        reg = &cpu->isar.idregs[i];
+
+        /* Skip DEMUX regs indices */
+        if (sysregdesc->name == NULL) {
             continue;
         }
+        /*
+         * Very few registers are not actually readable through KVM with
+         * this GET_ONE_REG ioctl.
+         * We need to special case them for now.
+         */
+        if (sysregdesc->index == DCZID_EL0_IDX) {
+            /*
+             * host-passthrough but not exposed with KVM_GET_ONE_REG
+             * read it directly from hardware.
+             */
+            asm volatile("mrs %0, DCZID_EL0" : "=r" (*reg));
+            continue;
+        } else if (sysregdesc->index == GMID_EL1_IDX) {
+            /*
+             * host-passthrough, but not exposed with KVM_GET_ONE_REG
+             * only matters when MTE is enabled, but this is a clear miss
+             * as QEMU cannot read this directly.
+             */
+            continue;
+        } else if (sysregdesc->index == SMIDR_EL1_IDX) {
+            /*
+             * RES0 for the guest as KVM does not support SME;
+             */
+            continue;
+        } else if (sysregdesc->index == CCSIDR_EL1_IDX ||
+                   sysregdesc->index == CCSIDR2_EL1_IDX) {
+            /* DEMUX regs; cannot read through KVM_GET_ONE_REG */
+            continue;
+        } else {
+            ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
+            if (ret) {
+                if (errno == ENOENT) {
+                    warn_report("%s register not readable through KVM", sysregdesc->name);
+                    continue;
+                }
 
-        reg = &cpu->isar.idregs[i];
-        ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
-        if (ret) {
-            error_report("%s error reading value of host %s register (%m)",
-                         __func__, sysregdesc->name);
+                error_report("%s error reading value of host %s register (%m)",
+                            __func__, sysregdesc->name);
 
-            return ret;
+                return ret;
+            }
         }
         trace_get_host_cpu_idregs(sysregdesc->name, *reg);
     }
-- 
2.50.1 (Apple Git-155)


