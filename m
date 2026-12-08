Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9311B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=UDLOMP/c;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=uEJ1ZQTZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIU-000215-B9; Tue, 08 Dec 2026 10:40:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIR-0001z5-AP; Tue, 08 Dec 2026 10:40:03 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIO-0003Jy-Lu; Tue, 08 Dec 2026 10:40:03 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ejog9168056; Tue, 8 Dec 2026 07:39:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=uIlcoDLQCbwBrIpwVZz2DzgXmEay6Ww6v2mhEdHJd
 9E=; b=UDLOMP/cBFa7tNmx7JgWAFKmUeJLWlRkgfYTqVK6UCBSnt89EKVpkGoWc
 Ukc/Vd8XkYal9FY/geXy/b4i6CEyERjkTskrJUc5ZJL6k6HQxo4RoCcvUeSHQVcd
 ENqkzWQk4lh9HvyKIT9/s1Fcs37/PnOr0nS4Zu3EWGcIe21IUk7CwcarnjxFaZqA
 Brfw5IGOo/fzHH47/p20FsIjtNMXkdH3V62YBqhU/uOPGFuMNxoiVwQnny5NOhKw
 wHjosF5HkI93VTHss9kuzkKWnl/7T3BMWpjF7gBBui2N1eC2qXOgESWJsAwNBZps
 WlR/yuNJ3szmzILlG9Ua/XlMIpq0w==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-3
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iyTjKx7y6PJJce2MncXT1iSxtPR5ywKvKNeIUIsEIpAPTDO2cpxNGNIIkG74v6UaagcIb9JurfnY8O1d1hJbRwcSg6bhthIaBTdkBM0J535NyKwgezEUKAmJNZj7J22cdMzA1KdFay/TBMY5vxzZsy7qQA6MQnasMnRePB+uO05R4Y/dnk2ucsnJwULwQAvtv9UkAE6MOTl2p3Zx7WrMN0b9aSt3cha6wIB18mGsb0kNCJeRdqvND/umgdemZ82Afq1f9tvLY9U7ULZKxVkiVI0FyjgEwpYKMpy+w18gZWjRRHODiLe4R4LOjgl6LLhhZ4dysEVdyA2ZcL4Oz4ap5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uIlcoDLQCbwBrIpwVZz2DzgXmEay6Ww6v2mhEdHJd9E=;
 b=lrtnr6WKx4zgdB6upZ/F7jFlZkBcGaulc2Q0g31XnZPxNDknBDf6QA5hUamsw8fLjwxHXnAOHCLw+836WdN2hQZDIWJI17EwG/E0ZLc7c+N1uQQkOscm8G6Tcv/ndY4Gg0UqB7MfBa7VjhPTfW/KV7T9EnLK0K4jFtA80jZ5ZrjtTl+FLZ8jBHgYy5GpctkWbwo7pcz4xE0c456v2kGRfmOf9HkYe+FNNUpA4u6aQ4MEdeGVRHcEF9+1Vlje6sSWR6KP2CUvzfOxK9mq4XEN9EBIXsUqrOuAZY4cp0KyP1oF+7E1ZPLoK92hQtZwAcqna+ZCVz9AaJwbsicvcjWE9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uIlcoDLQCbwBrIpwVZz2DzgXmEay6Ww6v2mhEdHJd9E=;
 b=uEJ1ZQTZ6jQHCPJrlLDPEuroYK8hSWpZ/0yokZsRhucxaoQ45/+wzyWWyxYBofk2EtyFQI+m7YYbYX28Bf3qVwgmZPOwIXrKbu4hWS0nRGix/LlXsTUSKgonInGTbB0J+If8EprxY8l1+AWl2+77DSRIrqIrvco8PrMjmLjXPgX8oozBqo/XwUOCbLFDuMDU6xpTxjLSMliBF3dqJ5hb+I/OvSGaANs8csd3X9M/hmu01ZnbngIKnOwk2OQ/xSwZvCcw8E6ni5lydAL4q/LQrjsMjNdbJy6Nk2gSwLZCvRquiPp7jpL6uf8eG+2oAZpEC1T44k1Z5sw4aWrgS0g8gQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:53 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:53 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 02/21] target/arm/kvm: enable writable implementation
 ID registers
Date: Tue,  8 Dec 2026 15:39:17 +0000
Message-ID: <20261208153936.1773531-3-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9f8a9b64-60fb-4365-3d27-08df55418107
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: VjgO4lyxiKnEoSHn7FF8I+IoE10ttBgGhrqvK2KviEyCxFuUy0vnjPXndPFudm1Tv4dSU4TzTfwLfmekBRLPHJCOFBXfOv2Yk3ItKPMWl9Izp7ZSjAmqXRTGTnLkdoLLxaSnAJX4GVMilg6tMG7/7GQs4lkSNExFNzjWeEBPdAVqwP7wZ8e58VWkLaj5pLKjJY0EHI7jcC25syRLZ+ICUI/wwEcSVoy4Nsfmq6WIT6mbC1GAHhWE8Tc6jyINbOp2ZYChjXwDpNCKL9VBoaBEmDCVQKhqlKn/VGVCbtiqMPKRZFBSs7Qc0CYQrkPWKQKSlpH3B/mMqu4CY0LgUrRzCoBXjVrt/DvSr7Eo2QSWCHMGBjMlSAe57KcNtJo+iYzuMJvjsPBW2yL5QlWhXfktxU3lH+AAz2r/5EmuM7lGTnbfG46k2dHs7EJUPENV5qgtWhZxja/2TPKW9w8lW6gReWmvOgVKuRZyr7C2FwQ8wqZM3/vBz88Po5ktEu462D7yZZ3haCIdntlYAaBswY/6yqRofQpeBeLVYQgRSlXun7CSt7u9Q7Q2af/mjjwn74o1A+wnr9BdZcrdLZVS4Vf+TXnsDH/aL95zxHk8l8Wld1X10jgGFK8guEhRMwU+2Mfc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3btehX4Vb8zpH0ZoMpt4PLyCB5KIcgownpeRsgst+2KARIc/AYQ69yrNnAsE?=
 =?us-ascii?Q?+42c2rbLVZxr/7J84LQ2/IDUrDqUaTDN+93tejF+Zb1ZBgl6/V9/SCGt62Gk?=
 =?us-ascii?Q?eeZanAi5L/v+v2sUOAzS5iuM+lKGfCiMSyxNW/NjuJ1aRJ2dkDaBrQLfArlo?=
 =?us-ascii?Q?qS7aZ8DBO+loFW8+kLnNNh9FP9lpm6mw6sUIckIBiBbXzLhHdXqj14TmuTEz?=
 =?us-ascii?Q?up/NzvqUXt+0XpjUnF+nBu0HdklB6PeExkN3FWYHDAbGzj/dYYYftSN0qdhR?=
 =?us-ascii?Q?36GcsuPlWGNyTNpNt6YlxnW6wiCvLVZFnkgzQjagCezI/OGR69mxcK+iT5cc?=
 =?us-ascii?Q?2S+Dekv/wC9vWzpIEitcDf626ADJ0DQSizQK4SBHDMn3I3qd/NEYURw/1Ctm?=
 =?us-ascii?Q?q7AWwDuJyoJhwh/S20hViFRRL0adxv3Sw0Wk+NLt/7x4E9HzLO545G8MbyT6?=
 =?us-ascii?Q?jUj52qwRzHuxgfwgz8erougKL2RKmQqr9dXjL7+mBRLweT44tj43XFIFm0VU?=
 =?us-ascii?Q?oPRcOONk2EKM8GQ1SLyVU4m/101D3OQJytTuY7mu2lr+BdpJsBv0sktUVx+G?=
 =?us-ascii?Q?uKi31fu3MvGwqOeRDnVFN/Y/67TlfR93WTQFYCMcfNTMti/JSbBUIzd2hEmf?=
 =?us-ascii?Q?pgARKV9OxU0nccsDAUxqM+BEerHWeEZbLKn3qeHbZLBwvEX9iL7atY+7q8RN?=
 =?us-ascii?Q?hVhvcYgC9lOT9iCWLjxnAyODMVq7N4IrK11v6OoJdM0SUxkJNVIeFsMSNGad?=
 =?us-ascii?Q?d/36uWk/+nrfuhSD6KdGtDWOSFXHVRt+sDR7v+qfSWfJJ7lF4vFppA/bI3jm?=
 =?us-ascii?Q?/St2qVaulK1+KwPjvHrTMBgTWZTo29U3e582czjl7layj+tqKhocmDXpgTVX?=
 =?us-ascii?Q?JIH/Os1B4LPz/KGVvKxDU2Do3vIU20iq4sxzy0pWZeW+KuNv6m/jz9b0lB4z?=
 =?us-ascii?Q?TUAcZfnmsVDYhvMQItKhRXA6Il744v7IHjiLJLRqtFQ3oIWA691IXE4Lmfoq?=
 =?us-ascii?Q?+IXrZQvJbNptLDT+pHOsQcR211F6yWE6ty5R6Gx2Ca4CFuGtPVx7O2bZdqMF?=
 =?us-ascii?Q?97P7Z8lu9OcECGvgKWEO62gwmGxfVF2//YwHxkFoiQi4f2tHv2g8pqxL4tVR?=
 =?us-ascii?Q?NMsheLEZJVtlUytVt6caI9jQD1Di9Vr+5bCAw4pavYpw0qjSdzpy9CyhSjTG?=
 =?us-ascii?Q?ln9Wo7HMvrnoR4I4zkjIUFFFjnR/FIv9WWd3vFwlC88SxNuYVvbZtq3oh5p1?=
 =?us-ascii?Q?xk3cT2TeamyfpJu7b31KmHgdvLT+RM8JSO4/G94W/O5mSxHUkyGSFnQfqfaM?=
 =?us-ascii?Q?SW+0nH4lLH4tSdn32eauHj9G12GsWU3es165KC6s+UzcQupzuOibx1sVcZWV?=
 =?us-ascii?Q?1nf4G1bD7y3fBkPKey4NxvCo1fqw65+UvQkg1lHHhCs11RDhFmjAavcx9ux1?=
 =?us-ascii?Q?/feE7dwAtJjMejTA/Pw70SN6XAfVFwIPmbd5P86b3gEzC/Ex6SY95dE3fB2/?=
 =?us-ascii?Q?JNGYmFDM2KW/8I93o0Wlk3DQHeCOEfysjLqM26obli8zilbjQJYe7Uox5Jrc?=
 =?us-ascii?Q?piKi3iNNCSOSLOYPUR/z32fd8SIS9RYfw73z9CUP7jKexPl3uex2jTcky+UT?=
 =?us-ascii?Q?3K4aXSElVdBShi7hjNTcanf99xCUa6DHhr0X1RrVWpokzH5uiZg68rzHT5EQ?=
 =?us-ascii?Q?+110fxPIRfS4y6FWkosjkD5R8FoOB+c9Wrlu5Wo2F2mY72GB2ubOwZlQucne?=
 =?us-ascii?Q?0blnlwZwaXbHi6wQ2TKvXnRMf9804aE=3D?=
X-Exchange-RoutingPolicyChecked: UAjAcTdosfQyC8YtA/iFv1SDfi1ihApBfuDjsbqWPerfrUyibGt54AtzJRMd4j5KsXQldiR4ZOBx14DZ1QW9t84bE/z6vOEqgxqRUzQyXW4rT+XEvAk749S1W7Wb61XnC765KqZsPoCvBw7p+s+yD+oI6XVOmZpKkS8zjpjnfLHVhEL8eAvwdTKb5sPchRHubPB0OOT+nQcF/MXWDCSH3pw+0pZYZfs1GjIvjftQjryBCgk5bt6Ox20HsK3vu/5yYhK2EGH7PQ4VJSw/Zd/ZU6ZlX2oRluOXvDn4Cy+nC3vPmxxKbn726F9dtwzOHJ/sSPf1/KPoSco+QYq1TOIv/A==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f8a9b64-60fb-4365-3d27-08df55418107
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:53.7162 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OuXWJ352uqsJGog4gaWunRFADxS5EbBAAgskhbBX2U2RCPGMgyZviijzQihykktm34EbpP/VJ+lO6XBXmZap09F96RsLMSllRZMl50m3X6U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX0T6kg9LH7OCA
 V6QsvK/YwfiXprBwDwMbsyf/UZNQL8MG0jehhFm0RKf0RKXnu3TNC7fMyAI6wzSRskdCnCrYzlZ
 Q7NnDiAYphcIc+ypC5AKuanviMtRM08=
X-Proofpoint-ORIG-GUID: mhiVsnfqeUZLNoBFwqoS6M4ErKb1mwEl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX+LdDXqhWGamd
 AaA90lwQ4iJ9ZUEvSw/NwHmFbZsfHukkKcYZpGhn6ZKabFKpXAocaYMAN9UVAVMnJGVCHJCbDXU
 DhfRK289gv4lky6V38aFoA3ckJIMvQ6EfKGeRl8RBpdLEh5OTT1HK1t3frT/kTt5vCENU2bZ3ql
 gzG2dnSC+NF4JkcUwLg8iSUlT8c3utViIbUToRI0e7tbLwX+/JqSshQlzeFqYuVNpcbTk7NlM5M
 ihmFGgyJbLemKBRZyCUorawdIfkxmqMxqtlyi9cDH42R1fHcOtnT/l5iAuAf3IrZUHrlYtARqXp
 ZgtFConDdBzxr31JLM+RGOoLMn7BkGapB0nHllHIH2RnphrwAorJigfGpeiQ9tr4aEiFM7DDPV2
 bDAdMdUFmAuknBE0cZ68b/6/qWpIztZdxxEd51/Z2o+nHkHM0e14qABumgi3pk+as5KAiLyDuAv
 cF5Z++Ciblc7F7IzQfA==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824cd cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=VwQbUJbxAAAA:8 a=64Cc0HZtAAAA:8 a=i7znhvatu4o865_pIWsA:9
X-Proofpoint-GUID: mhiVsnfqeUZLNoBFwqoS6M4ErKb1mwEl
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable KVM_CAP_ARM_WRITABLE_IMP_ID_REGS if the host kernel supports it.
This allows QEMU to write implementation-defined ID registers (MIDR,
REVIDR) so that named CPU models can present the intended values to the
guest instead of the host value.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

-------
Guest errata management will require Shameer's RFC as a prerequisite:
https://lore.kernel.org/qemu-devel/B789DAF5-F8F9-444C-B0FF-4CA0081AFDED@nutanix.com/
---
 target/arm/kvm.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index a06f873956..bcabf31bb3 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -783,6 +783,13 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         }
     }
 
+    if (kvm_check_extension(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS)) {
+        if (kvm_vm_enable_cap(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS, 0)) {
+            error_report("Failed to enable "
+                         "KVM_CAP_ARM_WRITABLE_IMP_ID_REGS cap");
+        }
+    }
+
     if (s->kvm_eager_split_size) {
         uint32_t sizes;
 
-- 
2.50.1 (Apple Git-155)


