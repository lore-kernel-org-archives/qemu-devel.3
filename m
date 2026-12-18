Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788AD606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=FCEb9Ncj;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=cNJKUKdP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg3-0001NS-V8; Fri, 18 Dec 2026 12:23:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebf0-0007NC-L0; Fri, 18 Dec 2026 12:22:28 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebey-0006Sn-3S; Fri, 18 Dec 2026 12:22:25 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu3uf4113131; Fri, 18 Dec 2026 09:22:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=hW+B8hL0BRrQeaeEiil7+i1A1Vxd0d2au91dtOiOv
 SY=; b=FCEb9Ncj5itWvxvrMK8mgceSJIfWcf36Yr2giS5TzmqeqEJMH5Q5qLSEa
 8Z3yAhKZn8KJUFMyjyGBZQdZ/FU+T+4hnYyjRTf5pR3QlBAYNn0uBS6dS7QHPb9I
 /soqV3Cj7V7IPTEdeUpgXMcQ8w4gVHChd5RM1n4orXrEzzOoBUxDG5S5aYadkroz
 qojXJ7ch5+LfPzAdE38UQ9ubA3yv2f2VwIB3PHVHPV2fh7dak+iW95fxyCnGcEig
 2bUsileKTi9qv9Pc9JVKPP0/t05+8ydcDWiRczrLbGkIpH4TdqH2/nbnvTeqQtxu
 PQ98q+anR2b9Y6t3f8zpMLgGEHg2Q==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023080.outbound.protection.outlook.com
 [40.107.201.80])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkw1k-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VpTLX9nAwHmWFkFrO8JTxXMyYnQDvml6LVpBMdQCoKcwptGv6IIFt0pYnlLt3n//ysmBYq9+pasavzmyM3v2/JRVRuIYTE48rAJDJVZHG/IkcCp8ftaq7vJ4B14C/ncyelMc5Ix7V0Et+85XaaoHUwLZBWqpim97cqIHO07o8VjVsem+K7eTUbKJdcLDAOv5sLiK5AJJ1nyzFAdwnGPu4fDIcjty9HK11YiVSND8EFRpT7PMQJe4U6qqVL7IrnWjWJ7iqFYdT4JPdwRvRe5bjSS/sYVDBM+gJOnWgBq8xLo667reAdamJ5pMbprib8MjZYO3323eh+BNiuLwJhZM5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hW+B8hL0BRrQeaeEiil7+i1A1Vxd0d2au91dtOiOvSY=;
 b=XAKxbWNZxvGJSE97Nn0wW+q7E7nYJWFA5GAE8wf3Nmwk1YTS+/0qbZMqdI0TQN+vHRFqokxZ6iGyggL/IQLhTDZIc6rUzkN3ws8/0D6EhgqgncK/Jhd9oRKx7y+0Go4DuvFP+MYKvV2ZUesg6GAL8gJYswJ6tOR1mLd04eYudB3n3tWcsRm2XSxpLPRmjWZMMrg141+Aik1f9ECNn1qN0oeJN+2qD/XQfsCJuIixTJiCJLBLGOpRCG4LD84Ms0tRi6xe8AQQnM0KKGRLvud8boNGMacGvO0kFx5h04ZP9bNSr5Ov7gRMu/LxFeeApbUFNd6gyCHVEa9+46wZC4PXGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hW+B8hL0BRrQeaeEiil7+i1A1Vxd0d2au91dtOiOvSY=;
 b=cNJKUKdPkE9vcjUzDHUylFnRr/PSB1hBvNfUjscmjD1Z+WJX65Kl74UYSykm3KpWQLu1zjq/JORuNZGmHlutXjn9GpLKbwDVl7+6ErjsY7zkYAK99lbKpmSovueL4WWdlIpEI2omDOXAA8htHUpX1c/udUgrIeCOSg4S/BrVguXiczkLXw+43P9WEanc3OwOqF7iY32QYQ2aQyhjdMXjPl7F5w/X361sGgP+kRmu1pF0RZ3uNg/DwChWcL5ZH2VqJy5HyRju3qWN6lXbMHtEkPwyxXoqJ8v91Vpsl14GPWoeHF8KsLEB9skb0f7NWSjupysHWL44Y39Axm+sqvx+3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:04 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:04 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 25/29] hw/gpio/pca9552.c: merge hw_dir legacy functionality
 into pca95xx_set_pin()
Date: Fri, 18 Dec 2026 17:18:50 +0000
Message-ID: <20261218172024.793692-26-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0033.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34b::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 821c1a94-9606-473a-bcb6-08df5d2b6efe
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: Ui98nwIVZ/WsiqbK3UKHtbTZ3zUsxJcCiRYyEiWL6SQtHD3wjxmbSLiITZsDJW5XHtipqHSuo3rTDxdbOE8wCvjQEaAOR96SHolzwUCcY4jPBzu3o9Tey3eq5ubYCXHEkfh27467YK/OriBeQxuU45VRvVuAu+ApiEMV4dNw3dMabqV/fHhn2ArItxQaGb2MuVWaYb36Rm84dK8P7ZawagcQBK5Lu8Mip98xaQg7FeTnqtkKqLG7Do/nAFHOBWizD9Tgf4qCksNz1ZybpL2xRTnUiRFeHYIw0b4P2Cq6+zr9gK26JEdEJXKK+aaU9fdVJLjM1sO9DQv5KcUEwJvQsRortyZ7ABrfZLWsUizBd6t2sH2uoR+K6llbUqxfmLMm68pQBtb5ErCscmG66KHcFl/sGrAL+q6ohMQyuvT25g1lzquws+ygdPAH/1jiJUM8nrKZVBr0Cw6l4CfK+qR9R8cHusroNs3bvMOvXXD+YeeBd+7FQl8VR90EJN8Ji7mPklvozsnlLIjLk11y4ADMge436wHrbzgio1LfQ2o8HFqqSpMr9kwQg3weEKyD8ymrzgyjyye4ymZJ189bu64525NvfLk9gqLLWHLkPoYpE5pYAfNnoUai8s2ykO6Xhe20Tft7OLbkvt48yhKyF6eX8lSp76aBeu5/UUXRjg2B/7jqMVteHk/wi7udmGWt39FZ85B7iOxuPdDkEti/wbYhkart9YdUhVUei0PzSvfuZ8W41FxmMx9IgDejVdNeHwBL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OHIAmhiLoY74pcZ6WbQR36jFCt8W+Jcgomb0WP5P7uFsOmTsGAd5+J1YfO3m?=
 =?us-ascii?Q?cERnTC5yKI5G5DrhkD1wh+gwUElGkT/9XT4n75h2fiQPBcR5lAG7Pf8aH8EI?=
 =?us-ascii?Q?VJOtxGhxMdwDdb5nTeLlfoqZIjPY2kE76OkqvFN6A87iSAaGOIs/IGr507PH?=
 =?us-ascii?Q?EMxD+aQgvd+g83z0aWxrm0aU7fxD6PuY9Q5H0VePBXn73JMaEphHWtBMbVxB?=
 =?us-ascii?Q?sivWJSN1g1nvlL6m/pcEDGEko+HxqsTWwLjfVbK6ADx+yqS+5z7QL/RVIj4V?=
 =?us-ascii?Q?VxX0R7sBt2XWCcW32O8A/qOfWqBkI0JcAH0zCKHNDwXmH5kP1FTRNed1rGsx?=
 =?us-ascii?Q?VwIutg4JTpczxiy3yy/0Lv3Uvjd947Ey200BFMtNnXvwyj2ocaoJFQEvzBfI?=
 =?us-ascii?Q?fRvrGjx9XPqfs0pzI6sCrbRrCjhF7308NS+8OXpnKkeP3yZUZJPXLTV1A2zl?=
 =?us-ascii?Q?OAivToPjVAB/QVkRylE7kOXgawpfp0ajv024ojupUY55kvLH/aFplCkbEw4Z?=
 =?us-ascii?Q?zyyEjzIZeniHmzD2CvVmjXTcOJ2wIBNphaWe8ZcrdlumOdqpKPtBwvFIuKol?=
 =?us-ascii?Q?RDSmOaElpSga51riBQtu5dTOLsbphB4umjeSUaVwOYWyDNtvfKTZ+qiCTd8P?=
 =?us-ascii?Q?M5mcMKrm3NAFOyuMSgtxmKEDf1+awoCZFak+1nzTAMe3A7cPeSVLKczvHwzL?=
 =?us-ascii?Q?MWbiM12yVf4gDsYLmJTu3B94j+tDjnPc0KkvdwSi+OkcAVuQ3k2Mx80HDPa8?=
 =?us-ascii?Q?w4hQIe8H9D/mtCrgio2p9tP/RrHmDIhy0eYrfeDKk91GxtUAqQTNAz/9XnZz?=
 =?us-ascii?Q?OhNkoQMDcm5uipLMeed9Mv83rfZu+8vAygORU/NWVB2+FQm8qMxs+0jyTr5K?=
 =?us-ascii?Q?1nrQt/2tam+TLmwpgAiiHxihXUp7B+ZfmuFCFC80vLKpdxJtod0omaIZRuZn?=
 =?us-ascii?Q?t44OIwDvk1zjDN32z7OPy6h1Ud/Gub49gO8bbkHtaA2KhS1dp03SttR3FoYl?=
 =?us-ascii?Q?lOmIjP6IxGieQWPwLyyZJvXMEESmD0Z2nlS2/FhkhnRjwzMlqID2kqb7AYjn?=
 =?us-ascii?Q?0DTODyd9w1Ku+2D1lwU+ytbLGuL2rZY3KZvzdBKtOCZ6NK+p2n88VrTGeOtd?=
 =?us-ascii?Q?Movo+VQJJAfmyw3zPTNOW2PP53KAwUhuKInoHHxehHqst6g+ZbFsV0cthljE?=
 =?us-ascii?Q?AGJRbqjbbw8AL/N/hrmYCBkRCqSMVBT4zO3S489TumcwHBJoeNYJln3YiV2d?=
 =?us-ascii?Q?Rs2ehYzZdy/cIjUyv7OHe3i3a3sqbx5LJsQO9Fu7GJwLXt0c7gBFz5i2S5pS?=
 =?us-ascii?Q?ix3G/BO6ZCpkzUkB3AF1t4I5i9uuXpCo4ItzkjPk9gyX9yHIxLwR6XJXYqM9?=
 =?us-ascii?Q?Hn5yrZ238uvK7KHLTQSN+KvtEuvXXD+BZHX8pIPq0zV4SUiSBFrtjgGJI5DQ?=
 =?us-ascii?Q?1wWw5izBFZREd1nxPHLaDWbDQ+7VDNGrLyf0z8AKRMCVx+XdPSnQ1oUIiFEm?=
 =?us-ascii?Q?29yeso4161ZhIB7p5yLl7mEdaR/V2qvT4y4A+leUuQqruC1pVW/K8NDJQpJQ?=
 =?us-ascii?Q?n/xWHzPqOC1zUMgMKBT2oQNR0GDIh7/0b2qgRiQW7I22JhxgkcGlNEKejX8O?=
 =?us-ascii?Q?2cTwntXLzNJGQOIxrJlic+NJmxpnaamPDOUkbZ6qoMR2Z9xq6Zi44A8Sma7x?=
 =?us-ascii?Q?gZxWIIvp1UvoVhkQFNWBloXr25Lnta8+awkLHmWwbH62NCzEsOaXbQHSewu0?=
 =?us-ascii?Q?vnju2WUl5xc4G501CO1zLsvF6gqvviA=3D?=
X-Exchange-RoutingPolicyChecked: VhvQPucdAdst0FYvqPn0DnTd8OpjAKwJOHh/E0BcLlClgLYSqY1o5UH5bn6zOZvmYoGzuqSW/YzZuTHCkCoklKoGmQz9o5l8DM5Dp+QBx9oUJEn2n2AQ784br8UE7HBYD9i+EF/eiGzMtxvahCq9kmDJn+934B0fHIy31l21vzn9SZg9IR3AnOSg+dpprpR0Len7AtPCeZ6gj2KrH/CeLRiGvXwvR1bdQfSS8D9UFPay/BPYz0itv9NxW6cemSsclwakGIwFXeHOgdfwsWNrwMIcNF1Cawl6ajAvqqLsRX7xVoPnwUzDkr5SyWAcA8oqi14WnkEVVz/gOenPxpYkVA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 821c1a94-9606-473a-bcb6-08df5d2b6efe
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:04.0637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6jHgbvjHB+H4JSjgCeem+BBeNDQfCfwrFd5xhug+ZApAMn9SdMbz59gtkHABts3ChkTNpXEQPcgYWlQ1l1vNC/XsWJq4LdEbby56zY9F/L0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXyZI9CBBjpYf0
 S0BbsMAQoyLBPGCYwiWKxWHaEH6C5wALhgu6GmtQyfrnt0X7p9YbVwLKf5ev4vBm8O79FuCWbYb
 1nrFUdPceh6JqLQPPJ6qFuZKETOiRVQ=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256bbe cx=c_pps
 a=cfv+jupdUrUvkxZLjajzrw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=DiPqDLCfqi90_C1H95cA:9
X-Proofpoint-ORIG-GUID: 9ArrQSuW4ahs8YAHNfcdqb0L-KB_ZVh5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX9XHzZRIoZB5K
 RHRP7C5/qj8PJ+HR0h4ahVTLhHIBV13WQohY7XxHYvYYV2urzFXkwc16NcmPAKgPGGP0EODTajn
 eWj6RXUPm+mZdjiRDghvMKqcrCDwJL3t+rryQVjkQ7cN58Wos/+6hJxf0aBmBPAIHiWrpS40Hmd
 HIvyw0WTIizT+sFz0IKsDlHcTS/870Uof+1pefO8gOHEWbkrwTZ/fzxcKebudQKpynbKxURUwKR
 SHtD4O1bpNXi7wvmlpTwRtU3EO4dwJITegwTRomgGuSJ1Yz9wcUgflHeuVpZ8/yBCXCSv4K1FK8
 NSPrShCFWLq9RTEftAaMWIDEEAApawlePdDN+UgrtaSecpIJTgquHXg0H2x+2G3P0iNhw96u5nc
 uOxMcXYL53qWd5uugnCVyJ3xZL8n8whiIj7hdVDHq0OVgnNv74nKTz+WsuAI4XwFyfm45Dh0Qmj
 +YL11WCw+yQdzyfW8AA==
X-Proofpoint-GUID: 9ArrQSuW4ahs8YAHNfcdqb0L-KB_ZVh5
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCA9554/PCA9536 devices implement a previous buggy behaviour when attempting
to set an output pin. Copy the logic from pca9554_set_pin() and integrate it
into pca95xx_set_pin() protected by the presence of a hw-dir device property,
but with one change in the legacy case to apply a modulo operation to the pin
number so that the mask is calculated correctly for devices with more the 8
pins.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 51 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index d349b0fc72..c05566829b 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -46,6 +46,7 @@ struct PCA95xxState {
     qemu_irq gpio_out[PCA95XX_PIN_COUNT_MAX];
     uint8_t ext_state[PCA95XX_PIN_COUNT_MAX];
     char *description; /* For debugging purpose only */
+    bool hw_dir; /* Honor pin direction: legacy PCA9554/9536 only */
 };
 
 struct PCA95xxClass {
@@ -574,16 +575,37 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    /* Only input-configured pins can be driven by an external device. */
-    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
-    if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
-        qemu_log_mask(LOG_UNIMP,
-                      "%s: pin %d is configured as output, ignoring set\n",
-                      s->description, pin);
-        return;
-    }
+    if (s->hw_dir) {
+        /* Only input-configured pins can be driven by an external device. */
+        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
+        if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "%s: pin %d is configured as output, ignoring set\n",
+                          s->description, pin);
+            return;
+        }
 
-    pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
+        pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
+    } else {
+        /* Legacy buggy PCA9554/PCA9536 behavior: force output mode and drive */
+        /* First, modify the output register bit */
+        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) +
+                             (pin / 8);
+        uint8_t val = s->regs[output_reg];
+        uint8_t mask = 0x1 << (pin % 8);
+        if (state == PCA95XX_PIN_LOW) {
+            val &= ~(mask);
+        } else {
+            val |= mask;
+        }
+        pca95xx_write(s, output_reg, val);
+
+        /* Then, clear the config register bit for output mode */
+        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
+        val = s->regs[config_reg];
+        val &= ~mask;
+        pca95xx_write(s, config_reg, val);
+    }
 }
 
 static const VMStateDescription pca9552_vmstate = {
@@ -722,6 +744,17 @@ static void pca95xx_realize(DeviceState *dev, Error **errp)
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
     }
 
+    /*
+     * If there is no hw-dir property (used for compatiblity with legacy
+     * device implementations) then always use the real hardware behaviour
+     * when writing to INPUT pins by setting hw_dir = true. The legacy
+     * behaviour implemented when hw_dir = false should NEVER be enabled
+     * for new devices.
+     */
+    if (!object_class_property_find(OBJECT_CLASS(k), "hw-dir")) {
+        s->hw_dir = true;
+    }
+
     qdev_init_gpio_out(dev, s->gpio_out, k->pin_count);
     qdev_init_gpio_in(dev, pca95xx_gpio_in_handler, k->pin_count);
 }
-- 
2.43.0


