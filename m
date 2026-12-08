Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DEE606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=glXLj1Nm;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=e/XINyMB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJC-0002dF-Fs; Tue, 08 Dec 2026 10:40:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIr-0002GP-Ud; Tue, 08 Dec 2026 10:40:30 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIh-0003aS-Q4; Tue, 08 Dec 2026 10:40:23 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvSQ3649541; Tue, 8 Dec 2026 07:40:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=UEboz9PgolJ1J8mVOjDlxqcTmfyYHseqNkNOTq/C0
 cU=; b=glXLj1Nm3K1j75Wxw/YwtoJdxtwG5dLVZB53tKLbor5srmy/gsSycV8se
 qo5o4F11cfSrcm850LzHE79Potn43ps25+Ymt90W2UkBVAyi4Mv94ZSkhkdrHNvy
 QvITJ/NFNXy17WwSu8UGiGWQsbQhbo1anxR0uveqW+ownYwKZWqVB9hX8zeLATXv
 vGbdzNOarKxDqzJUlMrk9CTcsE0rI6iS+fsnI8CVtkhQkjLCpklokDsjPqiFI1Sw
 LXpr1SimE1Iw2JKj94X+y5k3/rZf9kdz4iWB/bvY1BlELj2iwxlA2fWdxHdBGFHN
 4aJ48+mQ1OowMy/eXvLjbg+6U14hg==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022123.outbound.protection.outlook.com [52.101.53.123])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuh3mr-3
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KCUbj/hFnhAFOIkjJ1dLsztK9VsyJmSerKHX/lHu0A/Hhwp6pqtUhk/na8qFlWj9EKyEa5HHXoCxe8FlMcOlCtFTvnAoND8E6V+mbU5cL+amvhEoSSlAvFlQNY9iZdYS6F6gpJrfvCd7SSz/87hh84L7hciCBQV8sFIIHT3rja2drbf93enVq/uZp0007Q7TeAsSV5xUpDdI865sYAds8n7WMdf6Y5g9tD/mjYKw3WQISZgmrOHzwypAzo7Q2tMB1SQFpYt2YV/aYm9I2GZNqy4s5UwDgjOzqiFLVVlBFHGYUxYIhhW7tY7x+0Sm4zZSzZFpCXyTx0a8KA0sIRLvIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UEboz9PgolJ1J8mVOjDlxqcTmfyYHseqNkNOTq/C0cU=;
 b=dLiG4yESwxEVmPxLFwgtn6xCX5z/CDxMd7I/jctCRV0NWc2mEshdsw6h0d4acSuYVwm4wogD3yrCLxNAKoZ1I5RhAj5IzXhDZUjd1mXUfoNFArlKZ+BGzagpwTJmfqRdsfh/7prFShnf1ywMf/X0Od/shcvyvkB1pi+OIEgOgnlczn4XedUGgjU8r/JCSmTFIwjSVnxlefQU7t9JX0OH2aDcnjsR0Kr66yi7WUBvjLgb7jf1F2aOc7/f1pMRcQSOUVrYjUtbOEPIKoNwIK60E7oc+0e9OIJDihIqxy0KgRoJZs2k/1BQPYRNScAG1RWixc8ptKe/kRdNhUAi49C6tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UEboz9PgolJ1J8mVOjDlxqcTmfyYHseqNkNOTq/C0cU=;
 b=e/XINyMBKX6bV/EJLbkam6XJ1LglEYVz5OzoUfOkluoiGvrwNg95A/DxI5qVqxDBeRKtifVoxHDOvaLq6jgc1IqOIXQcJWeHW33x5AVZ5GbWbQX5gtiIOoiF6s2Qy4XNfBr+P1QJndBFrov3VEzGWZaoVdVmSC2QuIIo+niewN8NRz+ZC4XYc8YkUJyPwCeaKnLOd1zuPLl/JGel0Mdr+0NjXPHDOEVF17TEX+rOCuvPOdXD3dXYaMi4eFO1voDtXxjL5ghNG7LIckwNuNznNot/+T+ZGsQvfXj0isCWazQ6UQHjzglb6bnyI7F8oTo/F03aqfJExn/aImr4EFu2qA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:10 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:10 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 20/21] target/arm/qmp: implement query-cpu-props-info
 for KVM
Date: Tue,  8 Dec 2026 15:39:35 +0000
Message-ID: <20261208153936.1773531-21-khushit.shah@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c41327f-371b-42b4-89ff-08df55418b1f
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261028144727099003|261009221227099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: dFsvK+zPiiLkpZefbVr8fASO34oV/Z8oNtWPTAE7cKIAe7kIaITs24FJZopt8wCo71zNz8KlnHTQbRPMtQBJqnyzsKSesfpWFP917kAGf6dOBP9LGYCN8a9qots3a7rQ3r2o9OhagdiFTBoN1kiVWO3QWTZNMgvFYFidr4a3s8vf+KTqEo6lDR8cc/ZaVbYC1W1R9zx+gNsq3eGlvjTdzF4JeEu7Fnnw2ApH/DIuWTuY7kl7AQFH2K4QPOGAWwCqxPRnF1+xVAqDEKm/o7ga4luf6ZtnBfq3kpAa1DeAkTKpMOHF4GE6EhIrnAIUQ8BEdx1/QhEBvRLI6AF0Fnvo8kh8gQpXQrCl5e/U4l8gACUt7BYEwBTUZdraTHY3ka2JC9onxvd5JzzkkwNp+v2z1vppVmiQ/KtXXXpSs4IDGAANewRE2SI3GQNe+tJF9ZxGT5FuT/4PHdXbP0P6T/5jPUpsMeVYXP9OWRy+nbnRBvr6AhhSYb/U+Jnir4VbYGDUvwDuN8Uy3NbcY0/PAESTndRFqJCmNHlAEh9gUsCy+vPJG6uXKwOzOHGqUd0/WdxOt6TnvU1SZ463ozbYp6gEevL3SfcG6CBW4bHn672/6cD7ZpPqef3v5oi2JSDs9cKLBYUPjPjnlWfVJXfDpLIPWveeiWItGryMewIlH/+tOxA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261028144727099003)(261009221227099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022075727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fM2MMK8zBFS1XikfsdT/zWMjDbVz740ZnAzjhq4Go7jQTdvzMgr/ZO8D4hI+?=
 =?us-ascii?Q?UvYsZaHZcZZV+ZNUnOtLjlPlweXPxv3AMLKNaDfSeqJ3tjTF+T0BGu4cI0wK?=
 =?us-ascii?Q?Uu9FV2WP0hEeEhDh6H2nQXsIqviKnvpepIjQua6me25KZCmOEu/Zv08IFuek?=
 =?us-ascii?Q?BVgNrVFE1EoZZesFMjwx1Q7S2IVgBIxoAy3obWYF8DZY0pe833mX2aVjHyjf?=
 =?us-ascii?Q?x+Xsb8VLtVX2lgIAg1LZ0CvDOAeeZlWx1Y0u3JDydWYMCEaWe+ojAkqdGUs6?=
 =?us-ascii?Q?eObHPurVE9lVGsjmIfd3qemaj/B/sTua0CmGur2DvQHBP1uk6agsMr2/zhVr?=
 =?us-ascii?Q?9COW06oh59kF2TZ8901BLF53l3gnsLnGQZfE+uypnY+S45rurqdZukX5g01K?=
 =?us-ascii?Q?TwqUCk83aR1zlccMpmOZWtOMHB+9xUDN+9U+ggTDIGKmELZWJwD9KI9ae/yG?=
 =?us-ascii?Q?zGeBvpuV21fBEJLFf2AH+3gzCJegRA3+Ar1einlk/OaPrXgakIJXy8N6ilsE?=
 =?us-ascii?Q?ChXkqoeGcltE0NbA5aFkdyxV3N6bX/3pkrTW/tkhe5mZGhwLciNaT3qPsSxy?=
 =?us-ascii?Q?DWmj/L7Z0Csi4u1wvDwmrZNchzVQuTQuI8dv3jySlKKmzG3FMVA60aOGntFM?=
 =?us-ascii?Q?i1NInS/IjxWoXUY1YcThpu0wfLPqi5nlIE1IU+33qWkEmU1DyJHQTQd0cKbj?=
 =?us-ascii?Q?j77IBCJ+DEMmWYfCCeQ5sbGCzu/BDh9qaOLm4czipjPHPpAQLCzQFLNwy4MT?=
 =?us-ascii?Q?6D1edycVjN4wW2RqmXszMhvZysKBMyvHQsFalbm14To4F9lYoGJDGOUdlUzx?=
 =?us-ascii?Q?3b6xJAvS+d1v3rCRIKUQ0lTvWZRfAYcdQV6217jLKNJ1yPykEPRmdxvktZhg?=
 =?us-ascii?Q?jH+jaIah2LYUMPbuvP48hcR0KKwbifPKCGZ92P0k4tm7IUqvmkCr0hFWvuEq?=
 =?us-ascii?Q?F2jlGjc43r7ccaFp+JDIIYtD+RXurVKTA5DcBPuvqtKiszeTqnOKP6wy4dJA?=
 =?us-ascii?Q?sBXJjB8TAgv86MqpWjv6gXaBuZLReEee9PA2sQ9jbgabgAqbvUrgcQCGQgUp?=
 =?us-ascii?Q?gvr1APb7XVcfG1JKErK7KbDBKjbQ5Ybz48f+5L+SHH8Nr8S7hx5aTI9Guhyc?=
 =?us-ascii?Q?WUA1NUpbD07sklgS6EMaknYgRN9zetY6Bo47pCmn2kXS8o0cgnVgJXNYmf9/?=
 =?us-ascii?Q?iqDHAN51ASw9XsLcGBQVthhtX9TVfXBem/DTbG+wsDyIu1DkxihPkiEAJ/PC?=
 =?us-ascii?Q?qBocE+nPltB0c535IxposY51IiSIZ1bSym15kC2RwTmZ1JVNbu/YApDi4bmx?=
 =?us-ascii?Q?f1QDoqDPxDdnzOLZkmyUBi5McAEC5K5gtT3edfjRwM7zjmJOLKwS5rXevpSx?=
 =?us-ascii?Q?BZN4DVC1O/ecRCV5JQVeQKWrsloktzcM9J7vX/XoijJcl9ezngphh3You5HM?=
 =?us-ascii?Q?ygWHGXaRJDqvdHqoM89GeeuGbg1rvKoigqS/Ej1F1FMxKAAmuNvSnYfMJbyU?=
 =?us-ascii?Q?LXciroKGofcYFNYogMwS9bNI4BnB3zttb2aM05DMbQ704SZr5mjIShWOXjUb?=
 =?us-ascii?Q?hDzD3M2aS7r/Vej2BBjQ6lqAm37vTBcXaQt+NSSwqqVWdbUpQ1CEuI7bx6na?=
 =?us-ascii?Q?IddG8cH2eLIiyH3Bd1Hgpjwj94wKoQ6oJo9L29sZzMJh/bFNkx/SjnobwE0H?=
 =?us-ascii?Q?aEH/sO7Lc2uWN6zsBGzoQSNShU3fmktISAxux4s99/5maUyUFeOhx3RY2gRG?=
 =?us-ascii?Q?cVqJAzyHCMxTJtJomPD9sby1cUp08DY=3D?=
X-Exchange-RoutingPolicyChecked: T5hZ5kRrrz16RysT0IgjlmyNCeui2VLQVezLuXhh/CVqlKDY8RpEFxu678ttjBGQ6NIw3R4WasAqOXjzOYBfxc0RWMW2UdwJXvCKJsd1Zu4blgBY3QoxO3riCImCx1q+BewF4X8qEviasbqtZRqCRWXlYJX2jw2uJ6NlOOjjI6k8Lt/v6Roxtq/PTpUK66rsp+ya113siqcyb8HcX8JVg1d1+ebZWv3YU2aiRnIr0c4Z45P+vL4nkO78/c2XR11cLpcbh/r1lh3XgPgCmS+7qcSe2vI8LQNN2zWWdGm5XGzyi5v0TeHxbIixVEDc8Uc5DanfyWSMvWmVnzF1hFsAag==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c41327f-371b-42b4-89ff-08df55418b1f
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:10.6424 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ja+Nb3lhYtOxdjhCYiRAowTrsWRnX1MHogC2wyTThvjP57SZXmTrZv7k0GcmlXY5M+oHJTeDHHqEvZ5gOSpFXLDM6izcwOSAkXIuHQhqGYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXzWuH3gCjscwF
 i0tJAP3SVK9wkKl434M99F8Id3vjhjp3Zpo1Ne7QNTYZHQWkMEZvDj1u2+NcCsJBikrw23ZuLCR
 UcIR5GdNQFMPZfzDIuBJyic6T0IRkOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX89lR6AEdtl3C
 wpVMpAPdaidiB2YKMXHGentl0buSxAcXaSu9i4rb68hakyOLWcrK8OK+2I9h0Om1a3vC1LHYuJ6
 On1mIobo0hra+splhZEpbh9dUL9i2Nm0LwA28rSbdbot26r3oBWnQk8Kr0NBhwYjZKdL5cqihim
 cekKjJcJXyjMrFgQQfMRKM7jGgZm8RBzbV/8Mo6ZnzDbG556UxwiF7Mm/IGk+CixhW0vqn0xBVj
 clE4purxx9Uov1MrTK/jU+/XdoehvP/crhnPTI22943mGfboDL0beSXlPqjeC7Ke91sHlP7g0ml
 KmzB680rK/HJPYzeF46hytYafi7qV8uyxILTz+IxAzjsYNc+tLVLnSNRXDgZrRjIJ0IjW1jkgVf
 Ydgz1JPYVuHe8vvp2zCfPKPLgjUylA4sPVd8qKq4eFUHybhhEleN66Ci9akUPlW1HrNeTUDz8ah
 g1sR/3l8U3tXhliW3Lg==
X-Proofpoint-GUID: XCXerJj_hE1N-t_6yhFpIILOse3E1LAP
X-Proofpoint-ORIG-GUID: XCXerJj_hE1N-t_6yhFpIILOse3E1LAP
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b1824de cx=c_pps
 a=8Uv1ePJK+YeJzHcGDdU98w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=DEq2uCFKHDa4IwiBFZwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

Implement query-cpu-props-info for ARM64/KVM by creating a temporaray
"host" CPU object, applying current machine defaults and finalizing
CPU features.

For numeric SYSREG_ properties, report the host-supported value ranges
computed by kvm_arm_field_get_supported_values(). For boolean
properties, report what the values are supported with the current host
CPU snapshot.

NOTE: This only give per-field/property supported values and does not
imply that all combinations of the supported values are supported. For
example, .SVE may say 0 and 1 as supported, while ZFR0 fields also says
0 and 1 as supported. Now, combination of SVE=0 while some ZFR0 field
!= 0 is obviously not supported.

The final check if the full requested state is supported or not should
be done with cpu-model-expansion or the management layer should be smart
enough to infer these dependencies.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
------------
Changes from v4 -> v5:
- Now use arm_cpu_apply_machine_defaults() and
  kvm_arm_create_init_scratch_vcpu().
- Fix aarch64 and kvm-* cpu props handling.
---
 target/arm/arm-qmp-cmds.c | 113 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 9b24bde450..084c3f50e2 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -117,6 +117,119 @@ static void arm_cpu_apply_machine_defaults(Object *obj)
     }
 }
 
+
+CpuPropertyInfoList *qmp_query_cpu_props_info(Error **errp)
+{
+    CpuPropertyInfoList *head = NULL;
+    ObjectPropertyIterator iter;
+    ObjectProperty *prop;
+    Error *err = NULL;
+    ObjectClass *oc;
+    Object *obj;
+    int fdarray[3];
+    int fd = -1;
+
+    if (!kvm_enabled()) {
+        error_setg(errp, "query-cpu-props-info requires KVM");
+        return NULL;
+    }
+
+    oc = cpu_class_by_name(TYPE_ARM_CPU, "host");
+    if (!oc) {
+        error_setg(errp, "The 'host' CPU type is not available");
+        return NULL;
+    }
+
+    /* Spin up a scratch "host" vCPU object and walk its QOM properties. */
+    obj = object_new_with_class(oc);
+
+    arm_cpu_apply_machine_defaults(obj);
+
+    arm_cpu_finalize_features(ARM_CPU(obj), &err);
+    if (err) {
+        error_propagate(errp, err);
+        object_unref(obj);
+        return NULL;
+    }
+
+    fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(obj), fdarray, errp);
+    if (fd < 0) {
+        goto bail_out;
+    }
+
+    object_property_iter_init(&iter, obj);
+    while ((prop = object_property_iter_next(&iter))) {
+        CpuPropertyInfo *info;
+
+        if (g_str_has_prefix(prop->name, "SYSREG_")) {
+            const ARM64SysRegField *field = prop->opaque;
+            CpuPropertyValueRangeList *ranges = NULL;
+            size_t k;
+            uint64_t host_val = extract64(ARM_CPU(obj)->isar.idregs[field->index],
+                                          field->shift, field->length);
+            g_autoptr(GArray) vs = kvm_arm_field_get_supported_values(field,
+                                    host_val);
+
+            info = g_new0(CpuPropertyInfo, 1);
+            info->name = g_strdup(prop->name);
+            info->type = CPU_PROPERTY_TYPE_NUMBER;
+
+            for (k = 0; k < vs->len; k++) {
+                ArmFieldRange *src = &g_array_index(vs, ArmFieldRange, k);
+                CpuPropertyValueRange *r = g_new0(CpuPropertyValueRange, 1);
+
+                r->min = src->min;
+                r->max = src->max;
+                QAPI_LIST_PREPEND(ranges, r);
+            }
+            info->u.number.supported_values = ranges;
+        } else if (g_strv_contains(cpu_model_advertised_features, prop->name)) {
+            bool cur = object_property_get_bool(obj, prop->name, &error_abort);
+            boolList *values = NULL;
+            bool support_false;
+            bool support_true;
+
+            info = g_new0(CpuPropertyInfo, 1);
+            info->name = g_strdup(prop->name);
+            info->type = CPU_PROPERTY_TYPE_BOOLEAN;
+
+            if (g_str_equal(prop->name, "aarch64")) {
+                support_true = true;
+                support_false = kvm_arm_aarch32_supported();
+            } else if (g_str_equal(prop->name, "kvm-steal-time")) {
+                support_false = true;
+                support_true = ARM_CPU(obj)->kvm_steal_time != ON_OFF_AUTO_OFF;
+            } else if (g_str_has_prefix(prop->name, "kvm-no-adjvtime")) {
+                support_false = true;
+                support_true = true;
+            } else {
+                /* Other legacy props, "off" is always supported */
+                support_false = true;
+                support_true = cur;
+            }
+
+            if (support_false) {
+                QAPI_LIST_PREPEND(values, false);
+            }
+            if (support_true) {
+                QAPI_LIST_PREPEND(values, true);
+            }
+            info->u.boolean.supported_values = values;
+        } else {
+            continue;
+        }
+
+        QAPI_LIST_PREPEND(head, info);
+    }
+bail_out:
+    if (fd >= 0) {
+        kvm_arm_destroy_scratch_host_vcpu(fdarray);
+        CPU(obj)->kvm_fd = -1;
+    }
+    object_unref(obj);
+    return head;
+}
+
 CpuModelExpansionInfo *
 qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
                                   CpuModelInfo *model,
-- 
2.50.1 (Apple Git-155)


