Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEE9606A69E
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Ygf1eS7E;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=coQLEXvu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJ2-0002LO-4o; Tue, 08 Dec 2026 10:40:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIW-00026o-LN; Tue, 08 Dec 2026 10:40:08 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIT-0003XS-QC; Tue, 08 Dec 2026 10:40:08 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogG168056; Tue, 8 Dec 2026 07:40:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Mi1GjNs1ZD8Go6tJ/poUvpaTx4DW7fbLnd7VbhADj
 EE=; b=Ygf1eS7E0/fxOckNf/j/IvoFe5Xhmg+O9E/LgdDvPDee8kiGKrEqQ8+Dc
 hJ2rJnufGwkAbs1SEjGROgbW+x2czfQolYL8PceiB+bFGEgv/ySy6J2s1WeSD7ao
 Lm9tUwEFxg5u81WD7048Ad1Oo9o/rvyLiLoU8rIiIiZtO2qxQpuEP9+fo2EkLoiv
 3qXO8QFtm2xH99uEV+fs/Ofp2Xroiq9kgUIz0V5TMmkWFbqkakToq05/v1symbGA
 HKf+XxR3YE8VFu7uAYcM8pKxvxRGgwb4ADgDoTe6QqjZ+ngYNfZTXh0bWu7h/hgD
 +G+0YmpZKnjSDjdENXJLSDrrNYNSw==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-10
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zKxJqVnZISu1YLjgXckypdFMpiSk9BNHHlouXVIKXvpRoTEGXfWEanTioV5YN0LWVeI6G+emIRlafeSM7xki2YhaNQnZlvfvCxibpFAaGSVXrBknZRqDj+kqpH86uAuZPSXTJEJn/gv/zdtl9NXmffek634AMIPBEIHaOjuHuA3dIZTRvwlEbWMRl/LiuGXNQqPVI5n2Vb5C8UiMti570SZBP1vr9JTI+qwVI9/Kz2+0GUMksoKyYL39p26gUxJVmuS5g147PJLhRyntDBezvto/XgPPdXCq7VhnvkKeGrTXwtwkHfLiYt9r6fLIKyZcd0L1lb7LSbOYGvQHfKnpZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mi1GjNs1ZD8Go6tJ/poUvpaTx4DW7fbLnd7VbhADjEE=;
 b=dO0INmEW+e7vrPVd9YoWTDaPUH42o5nocFzF48jgEGguumx96k8M+ZlJjGumNags58S07bQfJXgkegWojZ9xkcclWHzfrtUI4NocCR6Mmnwtv12wKwF77MTvIToIbO1lRGSvNd+TcZkS5KSiYeAUtMNnVePm8FYkTOmRI+9bdrrRIRXYQ1Psu17/jkjMS6C4RyUwzCV8kClO6NMvQs+xn9Jb49+Fr6HZk/dybUS+yXhiMKvChJaA9NtHmM2ksC6w2BS28lpUB1H+hSQOTVK9P23ZeQErCXwwmRX4DwmqUtYHYsKRtmOFnGAfAKZ23WkKAbkJ0uEVN9/9pqFNcAAcCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mi1GjNs1ZD8Go6tJ/poUvpaTx4DW7fbLnd7VbhADjEE=;
 b=coQLEXvuKPXyDBKToeV1aBWORNi7qZVkoKzwWryFtR6kWlyhgWhucprI0hULCpRIDVehl+XOnSdlA4nt0mnCNXPDwUU9+ehAMeNRFhqdjvt4VYUG3jqeq8ZmfptsGVIvDSV93rKfxCm+lUt/UYh4tKTMGOgO+My2QvRZ+cuXh82KNgiYMFgefyuXncF65qK/boC8Hkf9SXvCYSyGf4tIeQ376AlS3Iyn5d/Q/L5mm0RJmIFW69GAGBjnnB7ypLEaukMuY5W2UN98/3inO2L2/jyNcXvKjzvbQ8nZpf8cXVQ/p5zM5pSxcWrPQ9ixLFcqQJSNG3yNGPcvn5b2V9XWWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:59 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:59 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 09/21] target/arm: fix SVE finalize for named CPU models
Date: Tue,  8 Dec 2026 15:39:24 +0000
Message-ID: <20261208153936.1773531-10-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2bbc3150-53fd-4e03-d5e5-08df5541841e
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261022113327099003|261026135527099003|261026140227099003|261026121527099003|261022105027099003|261026130827099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: iivWwso1UmPGOLy9Tph3xrWfysUvmhaGF3/grwSax1r8Pp3+7GPmR6rjLlH22T4TFhpZ4fZE9edYQdPafdpiF6kQlF9u1+elP5h5tnJXSzxa0Wi0yHb1Tvf/9jtTcKxu35JVRLe9TZO1clZfisVQsQ/Zy8z+Vh08tOWNsdilvt/c0kvcx+mK0l5JYLRm+CvUM491bFXmc2QdOuSmRhJk5GaNuGXNW0z8p3EsqNKPq6SNJ+WBG0Yipk8zZMEb2lmFPi0ySiKlXk6U1kPguPDtmpm8bxkEohJOS8mTNMV922AswRue8x4pc0VazJjFXe8WKYkX/LOsnCrEMii96OQtcR/VSkJqHI0OatB7LAz1THbKE2CMh4lbZjSAFdtJvIEguYrIkjxK4ofYRM0tlDWFExxrN9ydhBermvxuXvwkyxmRcE2yuPupwzadPRDF0M0y2+Z3Y+sKO7++sVtr4AGEjC/t76ZgzGGd2xT0dMOkLaTiHd3DYKTWl2sS3G4A8R70giw1iOClP2Sy/SQmfY0bdwLWjxdQyc/nUKG72kik78Kvoro1dMqmjdu5UdFrS0UsgS/pTlB6po78KsrCG3gLCoSWXMf8ByKSJU8R634MJwbmy1ceNRiOc7FjwW32Ak5XcuwYy2kNYh155vq2Z/y3QMnVxltGzDWTx6iAQ4pAaMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WU463hyNIW8oC3Dim+UJEg6aTkMKmLwDJ8u7Fx5PyOrFYpLnmLUJQ6zA4P/6?=
 =?us-ascii?Q?uRZ7nDDApAWipvkPNbx4q4sol3UYVvsPG1Hnpx9Zh40g2zPwHcnqD3ruGX4u?=
 =?us-ascii?Q?81Syx4gqow6H81Xfa8qkX4aAoQdiPq12oIyY2zZ+tvuh/DsmV9KANfgkWZr4?=
 =?us-ascii?Q?eLumnqebejDMGTwYsACmcgXyYuJgdBQvr6CPhl+JgxOPKqjO9oTjvuqwT/Nr?=
 =?us-ascii?Q?jE+KRqdTCMzN5P7JvjzYxNudfiy5JrNFx5CGwoEKRd1uR/Hp1ymyu7DKM0ik?=
 =?us-ascii?Q?NjfbgExeH9opZvzs3vBSldrJ9a433SXPHXXOf9V5Wujf3Wt/t1R+v5qDcfzC?=
 =?us-ascii?Q?F5OvBpHrrJ5xsWVgsGCrDq2HIu5DYUj2WUogB2/2bqrZDG9o07jwFCA0PpnU?=
 =?us-ascii?Q?jQaAjWIr7c5h/TkMgHh4sFuwgtK0JoRZkVybSqnDSZ3jAXJ0dqlhix4vMMOE?=
 =?us-ascii?Q?p6HZjmNEmnfwILCYoo6WzRtRkQaraqbb/ACSEWP/aW6yKBfW53/rXYPuvhcW?=
 =?us-ascii?Q?1qsznYOk2fxIZ52qUoKghEfQSwCTMEwamA/Ctk/x4ZLIUDEtCTQQ2DG2DeN3?=
 =?us-ascii?Q?iuL2nWjGMlpXdL5GFxPLPB3d9EZp8O4X8hwpwTALtAzIZqlUIi+Pw/4/10DC?=
 =?us-ascii?Q?EhMb2bUCOkoBpKUpu4B9p233nlYE7fMCcoR5E4I1cNvkS0b4EuWHXy4/FTC+?=
 =?us-ascii?Q?N5UKXkc0tG9t4H5kiHbdbBAMfXs92mmaiDbHvPALmgIRUKwZdyZEGT7cvjFI?=
 =?us-ascii?Q?9cv2/ttAtA2rhzchEccFZxyCC8DvhQpKcMHsQGOSDQ7SZ1fRHNd7B80kKzpT?=
 =?us-ascii?Q?sOkJfcrI1Nzg76c58EqLcg+aNgK2t1r3MZV4iuZrxNp4AiItL9e371aed8do?=
 =?us-ascii?Q?7TcDlyZpUpHw8OVHFuQpGFe2V2ZsqRWerDClFu46TH6aVTlFNZCbadixNURG?=
 =?us-ascii?Q?u/vo3X8nAmi2b9wlNxAwb4gVQ//pHXEMTXzZ74pTkNlwg8xVojS1QmR3KlIv?=
 =?us-ascii?Q?W66x7PBambxOKzSzIvYhTm3iVqMh4kNmiZlfvlLNIH3RSpy6p+DR3WgutpHb?=
 =?us-ascii?Q?KS1evzN0ryNtCpXpXl5Ptz+FTqBiKKe2qT+DJnamGyNFVc68WrkRWGX5q1t1?=
 =?us-ascii?Q?N5jTyWxOWVswBttcGsHJCxs3MrRh912ELnCGItTAiG/Zba3FYG/3z3VxU8pk?=
 =?us-ascii?Q?09cWLAg1fWNKoFNjU1diRXnC2glNU73o1igL1EKN9mN7zZoumzb5lHyTxgN9?=
 =?us-ascii?Q?PkvR0h+eoH39YzUtys+hfbQHhZL9jWO8rx7SXklbvmdnGdl71Tqs30NEymKp?=
 =?us-ascii?Q?wpY2KxLmWNNPB3JYz+D+3E99ugn1kWIYJfFOJEFC3FSagaQd8/xUwFz3dMGG?=
 =?us-ascii?Q?dCSxtPVppWyMtE6AOAmIeWXFRE1fpC7StM3NQ35JwkPpERMdNWOmDka63e5x?=
 =?us-ascii?Q?T0DwCwewzJPbs/RNktDNhoBWwgZAWp6rrc3dg3Ds/i4T7OSK9GyeahhvmSkm?=
 =?us-ascii?Q?eG3DyOBqSHWU5zSXjlMiTVNoTXqr6kprnatYdPpBFCrQO/hZ0ZCjM+oQL2in?=
 =?us-ascii?Q?Q6X67x6/2rbVPD1i0pTo4cdn8IK7bsKkoVBkFDOkXBw2cggf9S6QQAeK3Rtm?=
 =?us-ascii?Q?bT1Q8hixk2p3Iv7hXls0OKihQJvaSKzUHzg12m/QMjy0z2Pd30j/+xOeSWYC?=
 =?us-ascii?Q?0oOMQtnUBXcQOEDDxuYwgmxoql7q8kYPQFxRLwLvAcbvB6zpBm9EZDO5Tgf+?=
 =?us-ascii?Q?WpiP12zTe8Gd/zY+6Yl3Lp/FN2hYuR4=3D?=
X-Exchange-RoutingPolicyChecked: TXkWYBRQpbnmBoY+g0Z2mzIunfj2/kRgquLiXThjj4w5qCwccFCvi1aRcrP5fr5zJBB00Z95+BQubYJzEfIBR8aUzKfRsV717noyCH1RxWOf50q0aHojV+y99T4d2z+A8oLf7YYH6u6b1CBN+/ORngVdDTY4fY7c7KqJxy8UCWtnC8yytt7yf8JSH1D+7XcurVTjcbszg7f/E+mdAhm6Q1PuDmyABsFxY+hXDhl0iR+3FQFdPEIMG0PE6IHGvWYXrGapW72RgEZzq4kOV/3waHhfNMsJK/HwRY9y5tjAqXegM6WtCWa6zEptyF1LEX2zRo0xveXdLo3d+zCooHr/BA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bbc3150-53fd-4e03-d5e5-08df5541841e
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:58.8843 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O3BBvgZToam0ltlDbnzSwvmq7Kk7f5JvFJTMEGOzsOB02JPQuwmjVyKyj8S+XX3Jr+0UYWjaNDmlsUNdW4osXg2e7NLVKAQTFilBsumAU7w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX48xLwE7rjbQc
 dSqJg/nAWTP54cL5NLdna1ig3ll+avDJVJ/E8a94jpjxiumrNOz/R7eGIUtwLulCITpL0DORT22
 n8Qvf+ZzsCit7fvjGE7v12nf4HEfmSc=
X-Proofpoint-ORIG-GUID: -Iucy1AfrOd_p2J2tAXYTjAVntN5yUOE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX1tBa9I5895o+
 T6wtnl3j3W+QrEAcsqtrjU3BCzkjAiqX9qEAstpeyaiUXMt9MkaGKmHwjiyxvoZsFza6Ry1kJyC
 r2Rfojpc8sgdcNVQYe4UYPzTCd6UQz4Xv0+lDiSom27NsBOs8NQxE6SA60MUXOvJAD/QveYxQMj
 FUtjEAZ7W2bef9AiUkYxFE556fF+VAGa4o29DyXBAKUlmb/bEJNXgoVj3y9lPYGayIxDs3ccMg+
 22WTBuaChdRrXZhZRMz0H/1zqLy7JMBHFQiVxA84gpFcpMRjHUMPYE6TvCT9XVDCsxPSsn4XnmL
 vQQapGcYO7E5i0lcGjWBAsyQFnE2kI46EaKYxdbTY9Jqz4Sj6NW74anCbfv6OdpU0llKYw7YNr7
 5t/kGkE0cZ8MpmrdrgYIKJHdJvCh1kxo/nw+CBnh0LX1mPVOFLUzI0x4LK9i4UyheW/kJPSkB/d
 OMgOKO0P5pQX9XnUMbQ==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824d2 cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=-MSwiw9Sz-b9XMcRs78A:9
X-Proofpoint-GUID: -Iucy1AfrOd_p2J2tAXYTjAVntN5yUOE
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

As named CPU models define their feature set explicitly, their SVE
vector lengths must not be derived from the host.

When SVE is enabled without an sve<N> setting, require the named model
to specify its supported vector lengths rather than inheriting them from
the host.

Also, when SVE is disabled, sync any ZFR0 SYSREG_ props to the cpu->isar
stats, for better user experience.

In hindsight, if user provides -cpu SYSREG_SVE=0,SYSREG_..ZFRO..=x then
we ignore the ZFR0 overrides as that is not a valid configuration.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
-----------
Note: TODO: document the behavior
---
 target/arm/cpu-models-stubs.c | 13 ++++++++++
 target/arm/cpu.c              |  8 ++++++
 target/arm/cpu32-stubs.c      |  5 ++++
 target/arm/cpu64.c            | 47 +++++++++++++++++++++++++++++++++++
 target/arm/internals.h        |  1 +
 target/arm/meson.build        |  1 +
 6 files changed, 75 insertions(+)
 create mode 100644 target/arm/cpu-models-stubs.c

diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
new file mode 100644
index 0000000000..72425fcc15
--- /dev/null
+++ b/target/arm/cpu-models-stubs.c
@@ -0,0 +1,13 @@
+/*
+ * ARM named CPU models stubs.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "cpu-models.h"
+#include "kvm_arm.h"
+
+const ArmNamedCpuModel *arm_find_model(const char *name)
+{
+    return NULL;
+}
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index c5bb8cdb4f..b136ecf9d7 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -1818,6 +1818,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
             error_propagate(errp, local_err);
             return;
         }
+
+        if (kvm_enabled()) {
+            aarch64_sync_sve_sysregs(cpu, &local_err);
+            if (local_err != NULL) {
+                error_propagate(errp, local_err);
+                return;
+            }
+        }
     }
 
     if (kvm_enabled()) {
diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
index ee5abd34f9..97abe1eb60 100644
--- a/target/arm/cpu32-stubs.c
+++ b/target/arm/cpu32-stubs.c
@@ -49,3 +49,8 @@ void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
 {
     g_assert_not_reached();
 }
+
+void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
+{
+    g_assert_not_reached();
+}
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index ee29d94dba..56f2ba3c45 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -39,6 +39,7 @@
 #include "internals.h"
 #include "cpu-features.h"
 #include "cpu-idregs.h"
+#include "cpu-models.h"
 #include "trace.h"
 
 /* convert between <register>_IDX and SYS_<register> */
@@ -143,6 +144,19 @@ void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp)
             return;
         }
 
+        /*
+         * If SVE is enabled but no vector lengths are specified, we must not
+         * default to the host's supported lengths for named CPU models.
+         */
+        {
+            ARMCPUClass *acc = ARM_CPU_GET_CLASS(cpu);
+            if (acc->info && arm_find_model(acc->info->name)) {
+                error_setg(errp,
+                           "Named CPU models with SVE must set vector lengths");
+                return;
+            }
+        }
+
         if (kvm_enabled()) {
             /* Disabling a supported length disables all larger lengths. */
             tmp = vq_init & vq_supported;
@@ -822,6 +836,39 @@ void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
 #define IDREG_FIELD_KEY_TO_SHIFT(key) \
     ((uint8_t)(((uint64_t)(key)) & 0xFF))
 
+/**
+ * When SVE is disabled, associated bits in ZFR0 fields are also cleared,
+ * but named CPU models might have set values for the corresponding ZFR0
+ * fields while enabling SVE. It is pretty inconvenient for users to disable
+ * each of those fields manually.
+ * Instead, sync any ZFR0 props values we have with cpu->isar state
+ * here if SVE is disabled.
+ */
+void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
+{
+    ARM64SysReg *reg = &arm64_id_regs[ID_AA64ZFR0_EL1_IDX];
+    uint64_t zfr0;
+
+    if (cpu_isar_feature(aa64_sve, cpu)) {
+        return;
+    }
+
+    zfr0 = GET_IDREG(&cpu->isar, ID_AA64ZFR0);
+
+    for (uint32_t i = 0; i < reg->fields_count; i++) {
+        ARM64SysRegField *field = &reg->fields[i];
+        uint64_t key = IDREG_FIELD_KEY(field->index, field->shift);
+
+        if (!g_hash_table_contains(cpu->sysreg_props, GUINT_TO_POINTER(key))) {
+            continue;
+        }
+
+        g_hash_table_insert(cpu->sysreg_props, GUINT_TO_POINTER(key),
+                            GUINT_TO_POINTER(extract64(zfr0, field->shift,
+                                                       field->length)));
+    }
+}
+
 static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
 {
     for (int f = 0; f < reg->fields_count; f++) {
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 6bc2e5c35b..ba16ad056f 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1813,6 +1813,7 @@ int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
 int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
 void aarch64_add_idreg_properties(Object *obj);
 void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
+void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
diff --git a/target/arm/meson.build b/target/arm/meson.build
index dd28146c52..2a307e925f 100644
--- a/target/arm/meson.build
+++ b/target/arm/meson.build
@@ -38,6 +38,7 @@ arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
 
 arm_user_ss.add(files('cpu.c'))
 arm_stubs_ss.add(files(
+  'cpu-models-stubs.c',
   'cpu32-stubs.c',
   'gicv5-stubs.c',
   'kvm-stub.c',
-- 
2.50.1 (Apple Git-155)


