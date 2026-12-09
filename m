Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4597606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 03:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fph+4QxN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7vL-0002al-3L; Tue, 08 Dec 2026 22:00:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xb7vC-0002aL-6S; Tue, 08 Dec 2026 22:00:46 -0500
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xb7v9-0002sD-Jl; Tue, 08 Dec 2026 22:00:45 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oJdpSgyVcOo6IqYslWHrSwawi0xGP6918jADG+uFIZp4ktNNtBmASpSySOyEyCABseBuYFmr2vzhQMX0JKISgv6yJwYDsczMlmHbZuGJTm+rC+r1i7KR40kJ3TNosPo6WSpZ4YO3B/egK9bUv5Xgn2sroJ0lhchDEI+486Ual2zVNBZPZxg8/2GWAwwlQP42AJF2qSLXpgJp7hmknIaKXEWYCg5X7PNsOLuTKwLjrDHEjyIKNYpgPCFhk9u5YUai9QmpzarWY44JvfttrtwSTkWaS215ApSYvM9iXL25WtDmH1U1fJq1qRyFDlBbIS9Adu5A1svSmuxHwR3Lgsepkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aQincZnmQU5WjapbfbMNot/DHhRFVw5UywwlpO7W4Ag=;
 b=oC1S8xPheLBPdDAlrHmH1AKPjFkY1+Q/Aktnf0uK+2mCwHV38NmTp82aVTZ7EW0h7U/2LlvnVPCBcHgixwv1pnjdirFFG+uTTAV4ChIaHmblB7DZ6q7+Kc4Wnoc04JjD/M9cNjbsEOayRaV2mYJqsKw+SKsWH+bXqcmSAEajVSpgLTDNgf4p5JRm27XemU/j1NW+zghNH6PqdmduY+x2TSqB3/JDxLNtRCWRmLS53DXKhYAOoB49kq8SZfEpAzWbQjtrr5AZj1xadoBv+HO6kpV3e4fq3F6Q5Pr9gBYcSj3q1toPUHzqTR511vxhdnyCFo1pKpyEhE0Wj0Jb8oaH9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aQincZnmQU5WjapbfbMNot/DHhRFVw5UywwlpO7W4Ag=;
 b=fph+4QxNPkMtxYBY+cF3NtSfhk0gcbizIyLuWSNy7EJOESph4kZXNmSlXC0GjgTefRXAnGCA/qBW3kSqpW2xzqVaDVlcmP/UsrV07SoLWbip0gi52dN5yO3yS4XdbGMzXlm9mc/HqjqZ/UFFRqN68VYCr4VTYW6FqQK+H2McB/zXnZ9iJNb1Hq9R23Nsw/et1aDPXi8Eqnxxeua9/S4zLo05wqB5u8fSZafpCkcADSefsCSyCT7MFl5R1nz1BjnX52mtHcJSi1hzH9Nh7RRk3/xlYsgDjyC9NzTk0fDf1EJufy3E57DAvJpWWuCHA+K5fdC+1N/zrvztkI2A1X5nCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SN7PR12MB7022.namprd12.prod.outlook.com (2603:10b6:806:261::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 03:00:32 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:00:32 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: junjie.cao@intel.com
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
 qemu-stable@nongnu.org, mochs@nvidia.com
Subject: Re: [PATCH] hw/cxl: Fix heap buffer overflow in Set Feature cleanup
 path
Date: Wed,  9 Dec 2026 10:57:25 +0800
Message-ID: <20261209025725.71290-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260822080508.300921-1-junjie.cao@intel.com>
References: <20260822080508.300921-1-junjie.cao@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0146.apcprd02.prod.outlook.com
 (2603:1096:4:c9::16) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SN7PR12MB7022:EE_
X-MS-Office365-Filtering-Correlation-Id: 852e9f03-3384-4075-22a6-08df55a096c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|10067099003|56012099006|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: BHCu+DZ+Tdr+VQoapBN6PNog/gvhLvv7YAvXKPmQNTSjbSLFDgC+FjwQghphfOzU/5S2sZ5mo6zaCc6nHhEMaLX9LU3EjxXGE/EhK4eofV8r197p6abZB8WlS4YR0y+lG51snkQ6ZFxhquWLgiI1b2LvLk4o7hnBsdN2nrzveWqJsaFzqHvWeovdmnrbJLfeXloPJtsYsfTeA+pqIboT47v3WM4J0E/TfOGtNM89JY9lb1GEGJO/vcMP1qt71Zbq2aPH6TBqYn4GlWER++uoa0L10Pbxu00NBV+ORD0HDiDzla/Lj9IGNw5L8T5T0CkYtaMmzEPXEmFyt3zsIPITHhAoxKAjl3stlcIY3MAznWrRmCVenGlxP1Yy/3DrM3+X+qpns7f44FI8T2e62kSh3abhEYtUaobSHaL4lo8zbRGOvN5y2lMCox1/mektNhVkX1UIXQiGmZU3xLVSlMwFrJKk1UZ3pXT2DbT9qA65xzgPRXOjJc7si6iMp+/eQkQlN6he+2yL23xZlUZ0hekUUeXBHhLovkMnK6qSTiWdCyddsDK8X7qLgGvOJb+BflSHQ98yih2K/S4wVpTtkVnC8aTQmGcxv7KQTTPxWPuqp+GLrTZP/LMRUC043ykcFWvQh5ZlmDoLKkne6Y4/Nq02nzgJW44sBMx/sQbkTuc8DUE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10067099003)(56012099006)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+c8jkGOFbsdMye0FZSxJNyY/CLKoteCcH51FiLRyxRzLnTr/YPoNfUMyklXM?=
 =?us-ascii?Q?NSgoZRFVEexRCsb3mSMfKh2g61Xq1HDRPMH06SI1ok/e4/T7WJ4Bx07TMOuW?=
 =?us-ascii?Q?U9orrEDpIIgw6Eb7Rm1VMtj9GRCP4d5NjFTWpngrHDRUKOw2+qFrq1cV94VW?=
 =?us-ascii?Q?pcnzBJh4TrCCswgZD8ypBKx8pucWhqYpmSAWQ6PgTNHoyxlLfDFH0kE1LgsV?=
 =?us-ascii?Q?snybc4lHBv7VxsarYwpsqqkMBXOJHtziBW8dridMdzlxhzRWMkAx3HEEUytG?=
 =?us-ascii?Q?PJe/XO2VgLFLAzYFvX2lZOCOGbu+Y5Ty4lFrPV0x6PJiyfwQVS9v6i8YOfoy?=
 =?us-ascii?Q?pP47KltdYKXdNBqSws+9WwczGWEgU18MfmaEjandfrfiJBpYl5phU1V/3Tky?=
 =?us-ascii?Q?He5hWLFNgRal/45wfqEWABVloT0fK6sF0pro6yiUKa0IK+IxDRhgNqE4Jw5G?=
 =?us-ascii?Q?M59akYomLfu8t/bTNKg/xO73S0bIZrLWrYXaleUikX0tNDgVzlH8ZJ1svVUe?=
 =?us-ascii?Q?XFAC1t5/ym2fS1GdYYApAQsgfpWdWLXFuObATbW5XdVk9LmjzI6+LB//ZDsF?=
 =?us-ascii?Q?DdBqT16188UnSITWFVXNwu7r/QAtkFtr6JyHFItZK883Ps9yCSZrhZDjnzPz?=
 =?us-ascii?Q?Bi9QIxy1jrnWbLS7w+BtajJ399YJFe8huAyAbiD79rMm5v+iIAzAXcESNB06?=
 =?us-ascii?Q?noBnGgThHvki1XT7dF3frVCTdGSz0vdKLmn+7g5tfYXVZkaik/ijvX8xDvYH?=
 =?us-ascii?Q?hH/VNBhzSFP7h6QzjEY6HcCthi+kbP4R/M5FI/jM36TOZ9V//2/RMZapmOHN?=
 =?us-ascii?Q?HlxHLkWEKoChAszs8LPTl8WYGGgpJ8yB+umCk54QphxT2B5memxItABTObnu?=
 =?us-ascii?Q?xEkAAH2Nz+88OQeRDz7gLQeDW3QU5Z4eRkcl4M3ig/al1oi32op2ww16vaX5?=
 =?us-ascii?Q?HEoZ/2o+qlfxEr98iXBwLqgrjKoHD+WVMw/KjtW/Ig+NocB09ijLAe23XWZV?=
 =?us-ascii?Q?ScUSQ/cT0RUo56dzDevLPXGpRDP/d+RNVbyMm+Af8EKAsZ8n04XetUkSFBVh?=
 =?us-ascii?Q?dyCTGnj4dRQhUxY+zl6ZJoL11ltx5oEdxE3jYA+SIpaSZ1bfdUVzU9dhYkfd?=
 =?us-ascii?Q?uuN2sx1Puh+/xuxiQdtAE5Kr4JFF5hhe+IinQPFKLhJGcGJgpp39Azyut+4T?=
 =?us-ascii?Q?hE5e98B1S3pu73/pFax6t+TVm5GtvzBZXegnwIz4LHogZOWUMdqR0A+zKr42?=
 =?us-ascii?Q?FZWqdoDQlPY+VUSsTuuY1DFOAuhv31nmvF/ZEHiE0jspbggAjUPl4ZM2yCjH?=
 =?us-ascii?Q?kMCG/XJMjMFLj0Ob0NofdoZD9XK0vqsyFJ4m4ViMlpPHTl1k39HZSXNdc2Qq?=
 =?us-ascii?Q?LqIaDzmxOPwUK6H8sDZmTUZr89PYUNTsKb+z9mLZS1p2sQglpVV6gE4RFJkr?=
 =?us-ascii?Q?+LetcHzotzqe+L66ak483yxYhkaPpsc+uM7jo8mxbs+AbM6nAIssIXBZavxW?=
 =?us-ascii?Q?+kqiYnxsVHOQRWAFpqvHIHklALf93/tsGNuzrjElVt8TxVuWs3blGZVe3oxO?=
 =?us-ascii?Q?O9JGEYGS4ho/1XatxxjIMEjToVCZpc2GIbqlBFcgq3SS+Gs59BjrjKdF2MsF?=
 =?us-ascii?Q?hi7CDpaZUbyfUoyEa5k2BRpf0GkbtPzRtLKsow3TDcipEhzeRYnsJL0T8byq?=
 =?us-ascii?Q?AsoTf4U+E+0aBFF5Y7sXiJbCo229uwdGDe9cYe1USv0oknAqP18h5526hhGG?=
 =?us-ascii?Q?qoQmVoiXIQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 852e9f03-3384-4075-22a6-08df55a096c3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:00:32.3917 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WOi8nOTmUMdpKE0ZZrNt2VQpibwoZkHULiWdk7xcVpOffUO/7U7cwsa4oFL824z+x2TKOPLuRTRWmpvXfmwsQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7022
Received-SPF: pass client-ip=2a01:111:f403:c110::3;
 envelope-from=kevinhuan@nvidia.com;
 helo=BN8PR05CU002.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested this patch on top of QEMU master (commit 7223ad1c9ba3) with
KVM on an AArch64 host. The Linux guest used 64 KiB pages.

On the unpatched build, retransmitting an in-bounds soft-PPR Continue
fragment caused Finish to change the first byte of the hard-PPR
readback from 0x05 to 0x00. With this patch applied, all 20 bytes were
preserved. Normal multipart transfers also passed on both builds.

Tested-by: Kevin Huang <kevinhuan@nvidia.com>

