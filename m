Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97978606A6A3
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=S+GXZzjh;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=uki46T6w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJ8-0002YD-9t; Tue, 08 Dec 2026 10:40:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIj-0002Cc-7r; Tue, 08 Dec 2026 10:40:23 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxId-0003Zj-7J; Tue, 08 Dec 2026 10:40:17 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv7s540495; Tue, 8 Dec 2026 07:40:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=ULROueuOsccId8SxnP0/nhF+Ncdt0JmrKGlmJ5RkK
 V4=; b=S+GXZzjhArTuncUdmZGRxNLGzi6e7er6Gpu5rnsQKQKJAx7ZQ5Qfb7qMF
 VHPW1XWuqRHj63U9PgTAI0DEJL+WfbpSKrHNGvkGWjtx1/FiUX1/PCxhYRKn9iko
 7uevTk/Z9M3Qm+xlUIY+L7Lh6cZYU31Wf1IhT9oEo4G0g1E9pRI3luy0UC4nv6zv
 txn7dbEBuB7fWL9YmnjqfAUpf1oW9A48lr+esKXMe93saj4rFboaTeYX0+/Jotnd
 U3mzoLlXuBsX0xioXUYjsXSMiIT/cMqGbsbfEBDd4zfc8PrYOBIXv+Y17YBjKx5j
 2TbAfUFWyQIbvUPZZ0Q59+BEELoOw==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IHrFjNkf6+Itt1VqUtSbuPF6ZTvkb0qM2SVkkBSrUnduXOPykV/i4ksUVTA5P1AKLfhzn4CmnvHSl8rImCfZd8YPEzqhiFGLHfQKm3NGfbR6Q4lTw9fuEQF6Gq/UYK4EcqNUYSyDQjO9ZDx78LdQWBVV0Ggefvy4xGIYsSn9cM3oGKTZcv6G8+eCt4ZyCo6ahw1GtRqAspR5DFJ2qtTzW8JeVuROl74IE3HOJGKZipowOEWyix/LwCFpw3clH1SAFsPOBRS9ew+ULQ7djwlZRBxZInIkMP3fXz6Kre7//LhJ3CHzWPv2sNTo7YNK+iGHazBpuPYHajgFLbXnm8/4JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULROueuOsccId8SxnP0/nhF+Ncdt0JmrKGlmJ5RkKV4=;
 b=CV+oXDY9tKqhVl0LDQf7SNELirNOuRqNYMqSnlqGqY7h6dXIeKkOItM9TQzACh2f17/+Qgm5ZboBAdkA24j+Tn5Me/U6OoXYvT+nRnwr9We1fnPutXtP4JBh2tQso4dL7TidhfQ2vSAxQ4bCpZpw9shd1IU2tUlOxX6LrcbX5bZcgDTzyKDzquup3chICozfjNel7qIXh4G5/OSXa3m2yYGhKIdegk951LkZQw5ahK0Xaxgy7WzLAdI4bz6zvmfy/ci6DDJIa4tV/zobpnvUOAV9DtOoBSzf2l9OwutSTdZ+nkDBD8RNRSkrWCumQZufm5NmjcA5UmJsG54dq4VGXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULROueuOsccId8SxnP0/nhF+Ncdt0JmrKGlmJ5RkKV4=;
 b=uki46T6wPO7DsbvevxrrV5xmteUPz0PJH4+LbS3sGdDWU3Kl61zO4grSPcB5arDRwN9aI+5AcvO+odfxjJx/b3g8S6SyUXNmYhl9hs5tikzzqYv4D82KY1EYv+2pbnDZCgNnk50YrR1LXyJv/p/x4CKSsykISRjAmMpgeDa+FKeO/uYMNegc0yHbI2G9uPXPMFX/z+NgFlP/omUXNj/h1nflGxwXG2XpYw2xcdOCYQ01RwNgKRpJulrVoZzqcAQVRG2CvmoB5zJq50gJlWpGrMtKF+tQjEyp35wS2z2kuzYCIR5igNxzgXfdBTAC/Ui5tpVFiClyo8GSDtNPWGRzog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:02 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:02 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 13/21] target/arm: add graviton4-v1 named CPU model
Date: Tue,  8 Dec 2026 15:39:28 +0000
Message-ID: <20261208153936.1773531-14-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: db7dce65-dae9-46db-07ff-08df5541861c
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261022075727099003|6133799003;
X-Microsoft-Antispam-Message-Info: B8SvjlwTfkLrnyObD6hEl3PxpfsDDunJdbk0B3mBMs2zJ7Us9UjCi+If7ddzr8KlJiT9kx3kKnWYlIjOjla5XIpk7pFWCbLXqyCHGBHPfykzLoIEHvsU9+s1R9OMosKtRHYILBVE2R5PN8ywnK8OzicyE0BBmdVjrs6WHo08aaZ6DmI1Lm8pohL8QZL0WNud+80Q0mL4xxBAUrE4uq0TsAT6fdMp3J1+5Aqyrzcx/lyNlwUdO13S4NuVMFWBheK7JFnvmubbr1Lm7bSccQt2p+EQJOtH+6LKRGkRvJWYQJUePGn51gGwX+dwneMAw7uzZ2kWqC6u1vHRmHYsfRREj620BO8RWXizfrBOH+fl1jCMBl4V8Q3G2zgDQt5Bi6f5PyBUsAetnnumPxHvu7LkemCF/5qDnIozU2cMfA3hUNsKlygmw194WkVZBkGuB1CAffIUHsdHCt+B4DrDkQu3bE5FjX0+AEFFhxUC9xzGql1L6VPX+fNbO6dVUs9ulq6Tiv89QrsPIMJS6uQzjqNn2mw9O2Iatk0WyhACcyNb87zqE4xL7Loqq/SQ1WeqJnwbEbJuWV/+KUI6OHp1vWoPfqi6XZhrUxkgaKbWMfcEClmedfKYbaEP8iW3QnqH44Q3ybtJOgHGROYzfp+zlOqB0Iy8ktsfqg0VUSF58BcGNEk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261022075727099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NUqV8uquWEXWrzeeMiP311qeW0cf1Z3u0uNkoH6IL/z3FYIlcIcPpvkU83nw?=
 =?us-ascii?Q?8XqmaALraYeo3vz13KqIHDC/DVJM34NfEjmaP0RFAeAqyzdk5SMEBaazPRGo?=
 =?us-ascii?Q?tTcVezY7e+tWOINAnPW5STneuaG+vF5I6oQpiRnzGa6ClGZc+XHN22thjdyR?=
 =?us-ascii?Q?QwyOlEcz97dVCFI3jg+FajRGlsldUFCFKHH56Y1fPvRZiAo4nyAsVzloRtdp?=
 =?us-ascii?Q?FlgT+xVOAkDM1EFu0I5XDNWbSoDC2CUfaU/K0SVJdeAQxgWlabd3/kMitk6i?=
 =?us-ascii?Q?I6pMHUjbXB8ojSv59VYF7GdO/jal/v30Gpvr5KdihhJ2E5x+d4Mpv9B96CIg?=
 =?us-ascii?Q?s6et8zqSMkv/SiX4ije/dQH0KY2A9HM0Q5OsNLmGCnjxolSarwDW3kSNN1h3?=
 =?us-ascii?Q?BaRFTaPjLQFu9lWuo/RmyOaglDxGiYQw9wXCywgjMKW1t98Te3HWnBtlCaK6?=
 =?us-ascii?Q?8dfsS6/1xoPP784A+Q2O4Dds0NE6mqSf2+pKKGcz3oW02kfb2T0WEi+tMd/X?=
 =?us-ascii?Q?q96kzGJatRXH78oKGUXskgOOvxphboP8UkAMcmd0bhim/vHYBzqtd8unDvzr?=
 =?us-ascii?Q?HFb6nfj9hx7Qip3J0mITTJVM4tb99HWPZy8t30QPCZ2E99pF9b0InylHGIG6?=
 =?us-ascii?Q?tCnKHJoHZ4WXj6hesF2hubGXXkDi5dcCN4stl+5uDJWa2jCtgfmdZNQscnwY?=
 =?us-ascii?Q?cDLcfXgy1NZnQnGahO8U19CVe0xgNn8Z3k86O9KleCSlo193lMh89PFgRz3u?=
 =?us-ascii?Q?CrryKhy33qdVQ5FocIzl8v6uZRp55gISWjjmDTsSSuxazlTxR57zAkrr/Ir/?=
 =?us-ascii?Q?iay3j8kJGUAEn8F1LwpFPW33yIyRap0delH4bS9+4L6sTFQEpfJsusciDv8Z?=
 =?us-ascii?Q?8VvLyWOSZFtZGZabcPQCI92nqz8IbkDuOqWscRpL5GrvVVttjw+ac8azfSj0?=
 =?us-ascii?Q?epyQodUU8unEZWYoicfgSuMFrDKNRQMw1/PxSfkWbncOe4/D+HRQ0PFBiH/D?=
 =?us-ascii?Q?S0BQ3C3sbYnk9YONXva8PeftkTaSe8SILCCB2fqzcTrKj+MJYqrEu+jWk+LR?=
 =?us-ascii?Q?u711ba6jb54iS9NUVrtAmjHhb4H+GOIkKZWDBbYq6uFttQ6oBOn87q4aMJHO?=
 =?us-ascii?Q?C0SDjgmCdHI1lEwT0k0gHk/DWTwtbD4efXD+pqmB9hWB37M1I/mWg2IrBITS?=
 =?us-ascii?Q?x04ciYEMlQQAxdgAOTCRHJca0P7hHoagE9S9JrrPdjHZlyKcspUILQ4sdMEF?=
 =?us-ascii?Q?18by7mHUommxbZhZMF0nfK2jzfVAeMonecUtrTYmS+ZQeFKSQ2WOLfllySaz?=
 =?us-ascii?Q?VrJd/umefQYWxKIrOAtzkUyNYcjmIOtT1nBRG6aqTM/ABOwqnzoRxLWdop7O?=
 =?us-ascii?Q?ix1RRnHirzo7lBIgkIrcZQJRGOV/6tXX7zrhjYYVyjmc/PLCsK7rn894PkT1?=
 =?us-ascii?Q?E4B+9Urzt4uMzQSyqqnwQj3DWPKOstLHPfdJ8r+/vqrN8if41XBT4Ut9KMRv?=
 =?us-ascii?Q?2/mfCIc5kO/guAT2dCoDswZ4X6oIsBQ6HaMepHsnMXzwnIDM3Wk80vo6WGwd?=
 =?us-ascii?Q?hrjS6qysPNS1ywxiBbkYJIvCnehmFFBKZuRskuxNoMmL+G2od8hQmNpQ8niZ?=
 =?us-ascii?Q?SO1x2RKlyeLNsc/ECk6Lz7gz+kAilYFiAIusogTHgK1ZTcpiCt6QE2knh1o2?=
 =?us-ascii?Q?snz1qi9ZptaDvH31LHMWQSxsXlONSnBkyASVr/uXTgd3ICbpyRTcDCuIf0eL?=
 =?us-ascii?Q?ueZDx7z1SajxFcwTAoHanciVSWh6LF4=3D?=
X-Exchange-RoutingPolicyChecked: BHpzEPIUsQYW0JsBd8xsAJFiyipFYk//yUOYvcYODMZq/o/aqAhctrjOzZ02tZ927Qf4/LxtWSnbIYi5+B7qO2H0a5hXUqjnw6mv6ivUfi4yp7F01DjVTiJidoeuPUli5Mxex2lKEjnJ3AHT+y8NpywayCceIPp4J43Ade1P9yIJQXWIN/dG4uetgvhaBQ8nUYpOwEqGyLv+maansbXZcDvwJNS/VRSc74oYgxOZ/+2xYVLHXdlBNwVX4vWNdJ+Rohau/G663hhKhT/aWvVinRktaCEKbaPzf6g6NnnC+b5ROhTxds9CAsbGmK4EKlseV4hCi0mBzhiH9mArELSzJA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db7dce65-dae9-46db-07ff-08df5541861c
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:02.3198 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LKac8/jfL2BOQ1Jxu3p8n0pgw0k/WKUxuQcsNTeFiUxCvB9RltkyZOP33U49h5I93OToyJ+53TDjpdJM6ksLIoYu4RRzaivr7EzSrC9yBb0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3zwnKrOklfoS
 ZRRLgH33lbgxam7xTwwUlnkU6EH9KkQo3QdazVZYdfEx1wBx6wwRDVKyrZY1AjNE9Iqyen/qPmO
 L7k2zU6qCa+x0wan9w9HXjjHs+I2IXQ=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824db cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=RShPYF_kgh4bz734vy0A:9
X-Proofpoint-GUID: OugxVjTJLyP1vlrfO5An2yOkdzSzVxcI
X-Proofpoint-ORIG-GUID: OugxVjTJLyP1vlrfO5An2yOkdzSzVxcI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX6mbRKen2jvlB
 r/jujNdNf34QbALH72iwQdtDss2dYt1xBDROjx1pPvNf8PDNY8E58SKUApLcoQXBDq1fjf3wvHb
 LWnuI4p8UEflZ9Ty2V+QDza7DUK346+MbY5rkUjuP1wwUKeFy7XARgAwt8ud6qE0KF/dAeGVh08
 ipSgi1BVWy+t5AT81UErxOuNjEFnWE9VYUn7z14TfgwK1mQbvg/RajkmGtnpGbJeaiR4CK/8Wqu
 ZWhHnL13++5RK7iGFgO1/VGq82CIal09Mm7DpHpdm//SgA1iDpZfnHRlab9Arx26/ThhjLlUUug
 KgnebZ2lsR9eCGmpgpjIvNE1QAVHPyrYler+6HMtKe78jY/vAOXTsSTAkKsV932Q3WHkkNYRVng
 ycJTLrfnuiLPeQtT4cq32scODROUNY/jkZUBaE0j0ab557HlVaOcBPcpIdgIxltHXWxZodfoe/G
 YZOuXaNinnJk+2K3TNg==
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KVM-only named CPU model for AWS Graviton4, inheriting from
neoverse-v2-v1. Because there is no public Graviton4 TRM, this model is
based on ID register dumps from actual Graviton4 systems, which appear
to implement Neoverse V2 r0p1 with the SoC crypto and RNDR opt-ins
enabled.

The extra properties are FEAT_RNG, SHA1/SHA2/SHA3/PMULL, the matching
SVE AES/SHA3 bits, and CTR_EL0.DIC.

Final ID register state requested from KVM for "graviton4-v1":
[  0] AIDR_EL1                 = 0x0000000000000000
[  1] CLIDR_EL1                = 0x0000000000000000
[  2] CTR_EL0                  = 0x00000000b444c004
[  3] DCZID_EL0                = 0x0000000000000004
[  4] GMID_EL1                 = 0x0000000000000000
[  5] ID_AA64AFR0_EL1          = 0x0000000000000000
[  6] ID_AA64AFR1_EL1          = 0x0000000000000000
[  7] ID_AA64DFR0_EL1          = 0x000000f010305009
[  8] ID_AA64DFR1_EL1          = 0x0000000000000000
[  9] ID_AA64DFR2_EL1          = 0x0000000000000000
[ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
[ 11] ID_AA64ISAR0_EL1         = 0x1221100110212120
[ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
[ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
[ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
[ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
[ 16] ID_AA64MMFR1_EL1         = 0x1000000010312122
[ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
[ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
[ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
[ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
[ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
[ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
[ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
[ 24] ID_AA64ZFR0_EL1          = 0x0000100100110021
[ 25] ID_AFR0_EL1              = 0x0000000000000000
[ 26] ID_DFR0_EL1              = 0x0000000000000000
[ 27] ID_DFR1_EL1              = 0x0000000000000000
[ 28] ID_ISAR0_EL1             = 0x0000000000000000
[ 29] ID_ISAR1_EL1             = 0x0000000000000000
[ 30] ID_ISAR2_EL1             = 0x0000000000000000
[ 31] ID_ISAR3_EL1             = 0x0000000000000000
[ 32] ID_ISAR4_EL1             = 0x0000000000000000
[ 33] ID_ISAR5_EL1             = 0x0000000000000000
[ 34] ID_ISAR6_EL1             = 0x0000000000000000
[ 35] ID_MMFR0_EL1             = 0x0000000000000000
[ 36] ID_MMFR1_EL1             = 0x0000000000000000
[ 37] ID_MMFR2_EL1             = 0x0000000000000000
[ 38] ID_MMFR3_EL1             = 0x0000000000000000
[ 39] ID_MMFR4_EL1             = 0x0000000000000000
[ 40] ID_MMFR5_EL1             = 0x0000000000000000
[ 41] ID_PFR0_EL1              = 0x0000000000000000
[ 42] ID_PFR1_EL1              = 0x0000000000000000
[ 43] ID_PFR2_EL1              = 0x0000000000000000
[ 44] MIDR_EL1                 = 0x00000000410fd4f1
[ 45] MPIDR_EL1                = 0x0000000080000000
[ 46] MVFR0_EL1                = 0x0000000000000000
[ 47] MVFR1_EL1                = 0x0000000000000000
[ 48] MVFR2_EL1                = 0x0000000000000000
[ 49] REVIDR_EL1               = 0x0000000000000000
[ 50] SMIDR_EL1                = 0x0000000000000000

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 hw/arm/virt.c           |  1 +
 target/arm/cpu-models.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 05b6d49543..426c9c1514 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4156,6 +4156,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
     if (kvm_enabled() && target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("graviton4-v1")));
     }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 13c973eef3..6fb3fc63a6 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -16,6 +16,7 @@
  * Current Hierarchy:
  * arm-v9.0-a-v1
  *   neoverse-v2-v1 (r0p0)
+ *     graviton4-v1
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
 
@@ -225,9 +226,36 @@ static const ArmModelPropValue neoverse_v2_v1_props[] = {
     MODEL_PROP_END
 };
 
+/*
+ * Based on neoverse-v2-v1, with r0p1/ECBHB plus SoC opt-in cryptographic
+ * features and RNDR.
+ */
+static const ArmModelPropValue graviton4_v1_props[] = {
+    /* MIDR_EL1 / ID_AA64MMFR1_EL1 (Neoverse V2 r0p1) */
+    MODEL_PROP("SYSREG_MIDR_EL1_Revision", NUM, 0x1), /* r0p1 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_ECBHB", NUM, 1), /* FEAT_ECBHB */
+
+    /* ID_AA64ISAR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_RNDR", NUM, 1), /* FEAT_RNDR */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA3", NUM, 1), /* FEAT_SHA3 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA2", NUM, 2), /* FEAT_SHA256 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA1", NUM, 1), /* FEAT_SHA1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_AES", NUM, 2), /* FEAT_PMULL */
+
+    /* ID_AA64ZFR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_AES", NUM, 2), /* FEAT_SVE_PMULL128 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SHA3", NUM, 1), /* FEAT_SVE_SHA3 */
+
+    /* CTR_EL0 */
+    MODEL_PROP("SYSREG_CTR_EL0_DIC", NUM, 1),
+
+    MODEL_PROP_END,
+};
+
 static const ArmNamedCpuModel arm_cpu_models[] = {
     {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
     {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
+    {"graviton4-v1", "neoverse-v2-v1", graviton4_v1_props},
     {NULL, NULL, NULL}
 };
 
-- 
2.50.1 (Apple Git-155)


