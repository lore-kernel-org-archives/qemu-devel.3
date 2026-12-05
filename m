Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF97606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=mVRn1m0s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsht-0002eo-3c; Sat, 05 Dec 2026 11:33:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshh-0002bS-6w; Sat, 05 Dec 2026 11:33:41 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshe-0003mz-NB; Sat, 05 Dec 2026 11:33:40 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qcT2wNDjn3l4muFcaXFete6Q73KoW5rbgerN9FPctOj1lQVFK/4Wh9qdevpeTfyKuLKH2FH4Lk/pytbWcnxahokhCrwofh9kicjejPmVgq+wX0x2i3qgBEk4tiSAlp6mSz5FA8GBuEoId2ZVYZls8fy1jA74GBaPPSZqPkBn7qE6vLdRzBO4fH2tiTHUjf3dE6u9JNMLnTOCXfdj3vt9MFk9SBDNVIVu8fyDglDOHjO/FaDBX8jVP2BI6NJ6Rq8BaGm4dalfWo26LERdhGQkEyWSab8Crvi5fzv6r2JY17M+zOIQT3aqSrfjxQlpGNDGM3MkCykaOOfB/kxsR7PAfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HE3rBlLZ+1mmPcEqSsF7KLW4S0OkzSYedPeMEuarCI0=;
 b=pyN7aL/hoSZzR+2wA3urUIfVEMNeAcqqZE3x/72CmXz0fPdo7oD9+8R0lxGv4WIr/MAeGor5FSfYEmrsYQxJm9mCotmPycqAZtXkynpuVhK0JQ6crAb2jskFxKn0d3E8HER0vS8i/pdgKmmTkrWvIIkf6nql8hcMurhaJxzCYOlOsxldgPphcOIXiEuyEHOWZjK7ynML5WQpDQ8MvpCDm41nzeUiUZaModbmdQ/YAMgeTMVvEZk1OnLiSovc6OUsOhBYjAGoJ+xZpyzQXyi/vCviZPppIYiCG5poAgHM6uJXzzxnpuhWwpY7qGfxQ9epLullAxOHH8l6gZk+IDDQgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HE3rBlLZ+1mmPcEqSsF7KLW4S0OkzSYedPeMEuarCI0=;
 b=mVRn1m0skpbRtRfyLLH1YoKa/Ha4Z5jgGdziOSbCPrOwO8FHb7vObdhM2IfHmZYlIuc2cup8zoCYlSgx2Be32jYJvHQTM/RbPfE5POjlqvTk/MVw7KxqVRXr2VrkVVDih5q6Ez73Zb4Rl4q7Zjd45+aJGNMNvg0X5iRI0Xfdkha0S7z/evO50PIeL/PS/T1GBR9FCzUqhaZ4HWIDZ0ffomHTkTChqAmFpMnY9V4lazuQY+Vo4eqrL3iIYtHyUh4rDcFVbQ71DP+SC7zgsP8sCdwGJ217wglwXAJ0BJ4Yy3Rup2g87jWdqYmpCUltgxIyUmaZxsQNQ/YqsOFXix1P0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEYPR02MB7787.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:26 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:26 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 03/10] hw/block: m25p80: Limit Byte Program commands to one
 byte
Date: Sun,  6 Dec 2026 00:32:52 +0800
Message-ID: <20261205163305.1623319-4-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205163305.1623319-1-bin.meng@processmission.com>
References: <20261205163305.1623319-1-bin.meng@processmission.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0326.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::10) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEYPR02MB7787:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5cb12ae3-66ff-4e8e-b662-36354a9870bd
request-id: 56b621c2-d1f3-4170-885e-08df52ed7caa
X-MS-Office365-Filtering-Correlation-Id: 56b621c2-d1f3-4170-885e-08df52ed7caa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +HdvBCSSPqdCG7cbm8HqyWv1DxXaOy9TFuWfW+lnSJofgLvJluFWbU9GUU635gvntdTQspYo/ZkU16HJq/zB7+sMcJiqBt84TI4mHCRCUi39n2AUbKSDJ59fqv+CP3iEvOAtExnKQFyyk3cYHzeNbV7jwxhk337x7xUfnJvQMS2547XSVrs3BZEFX4vT43VNHkrBM5AryJuucFZNTIS+HMDnIGg4Y/uTDX7F1cnUZjvz/IOgsuAuN8kKxAtxj1AVQYmYdErRKrYE3UPtHbf2VHqv7gewA5NBk0rlf75vZlkMtBPVrlRkbOjqTO7fFq3U4fMlQymSKEdr0aZtSFDwNLjRVKOCli7XIlbMyjLgMyXCO8FpS98JbXwqqX2YIRzWcV3mnBlJI8d2lXKtxESbYTxR9IZWE2rzcQ3PQUdpqbSzfF5BfP6hx7m8lXtVvxsmQuiQE0mb49Iu2W4xTG0rM6nSjUXX4MbRKqQ9vmP2+ph5O3YC/h0WWxQYBrEG+x4bJRWqOikvW3W9KTJBZtOKArpSvZ5CdD+nc0QW9dZJL90B8ZIH5b9R7svsld/VjZhARgLCKzYV097AzAC6f+0vfPpg1nwEV9pPjxcIiHtba0W6ltIDtAcNxV7HSfQUvvomaXwyi6QhsMzToe8TwsI93xNXhZcdGP4nm6G6+JPDI7M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LTVmLPe/qJZ3jHtka8Hg8CWRqQ4MEeC7/pxsvMojUam1rWB46Zy7s05+O1my?=
 =?us-ascii?Q?ye3gVHNkPy08nS8rNbPKVfcbdclNTJNxTZww+ZIgQ6A/cB2EtM5J7WW8sDM0?=
 =?us-ascii?Q?tR7QB2NrHHDtJvTCc4hXMR1ETxf0O3F2qvy3n27xIAuV24D8aUGa0P9nZTEI?=
 =?us-ascii?Q?fxukjMNbfkm4J3BIwfVWbxbS/t+YKYeShqLZrxEh3k1+YFCk25XU6Grpw1e2?=
 =?us-ascii?Q?I0rTm7UUMumQyioTVrpL1GY15Pp/K56arMWnLV20hrudDCxhLL0JMKx893jh?=
 =?us-ascii?Q?A8oc2JO+bW6CmA2xXsvok6BUmIPMfVii1yVrviWtcUQI0n4TJWQ9Wbg0CL1Y?=
 =?us-ascii?Q?bX4QRlaa99qz8lvZCtJ6MUzyRFgX6zko+RbaX73nVnRwAG7tsNV10N6yrzIU?=
 =?us-ascii?Q?xEOFpeR/oWkDvlfjvmQ8nuXTBMX7LZd7HSwSxMBT3nKvJCaY1R0xDUNF2Txk?=
 =?us-ascii?Q?h1++IklXp9d+7rqLLWC3IWFIruqZziy9T1oi7/oF5B1QcTaIOuLKDl1vzBG3?=
 =?us-ascii?Q?r4smSqzCxGkYukC3ISInqlgrIgU+/yPAWYXNlY2/DmbcToe72RdtOw5VrI4G?=
 =?us-ascii?Q?esFqiGRLDUKgOjZQD75XzP7BEqeTHHq79VqD4JZ44CE45gAMQ3SUNfuUl7Z5?=
 =?us-ascii?Q?e4lLvwwsg7l/3csaG8EszYjoPcta+B3bS0nHo7BBs4L0MzBJFl9u9jFP6GiA?=
 =?us-ascii?Q?Ex01+o4QWg77rl2izRF1k5LsN+TDZSu6Gzrl/+HiJZeiiRcNqPxE9GR340V0?=
 =?us-ascii?Q?REq8ovTbxJlySeHjOLInWszUgzyPklhbRMUgh40ZM1XS75GkoXJ9+ltkpgoz?=
 =?us-ascii?Q?7geoMeDH7AH40JiNk1pCgeM4lHPuuDYvJIpHhNsQWi2udT1f8M7d6OF4PE3s?=
 =?us-ascii?Q?ppq0VwWYMoiCiKazogVoespULfCZB0lWes89EVJH7plXSUtq3oN7+dN2I3Hw?=
 =?us-ascii?Q?hjWlMv/3+fn1Q+zBOZ/9ceaM7m4UuT3U+e3os1g0hhmFvN8UpQUIw3tNSWaJ?=
 =?us-ascii?Q?TS4GX3S0RNtfzeFaEwsd7LwV9cAeN/h0WKmAmg+5u5/NMZzIye4DBq+RaQIM?=
 =?us-ascii?Q?Z4RoQ7tdVI/fgAEbY6kkiMmEpUgPNLz9Ys1kts0p/V1fr2sUH1AgSG+o8d3r?=
 =?us-ascii?Q?Z6+gwVUo/dLrI4BexTqwPr2oj3NCLh70cqttQ2C00nHvWR9eUtcVX7R1m01Q?=
 =?us-ascii?Q?3zUSdixjZtKNVgfIRE6kUfAhZgmwUk84h+oZ3Gv5YZQ5UiZb2IXtpzo6VOxc?=
 =?us-ascii?Q?16G6ywVUormsl0OVNXoKJ3D+0ZdYeuGpqkILAqBSti+uV2VFTb3oNop7EZRp?=
 =?us-ascii?Q?0gTuGbWy4DVLLAum2dOcpyBfALILVA7yt3xqKZfLy8FCLE31P9+j/wKDyE4l?=
 =?us-ascii?Q?YUjfDnxOjRLlq1T6qKQiBm7JSoBvFfb4/GqpYFTVTGJQYkPhz3WoUB+jJd+E?=
 =?us-ascii?Q?f2ipysVOQgsPnyAdNIKT+Zm6MFjGS5MwVp4W0VvNkhsHqV9N9tnX8OA6hWBu?=
 =?us-ascii?Q?XKdDsSxXozXao0mMXmXJRabp6/yOdrSiTeZJaPzRSJsYVlIYDIWJfkBWP9/R?=
 =?us-ascii?Q?Fm0xcMAXRVu8ZQWQkysPytS2a3kmRPWx94bgs6AfG1Zh8HmOmtHigSVXWHnY?=
 =?us-ascii?Q?uIRjFFsOJnOggiajsiBu8thqUORKMtTn8UAeVRhRS4rlZJ0mJDuDZdAWm+ax?=
 =?us-ascii?Q?Cwn3Ymy3m1Ga512aKeu0THVU0qgNOl6J9enavW5cI7JztyvAJVlnUY1t9PKL?=
 =?us-ascii?Q?/RIuR3JgQfugJvwV9rRoKE58N4HL7PU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56b621c2-d1f3-4170-885e-08df52ed7caa
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:26.3594 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: erLlyNCb9vJaGFgh6ElAVhAe7g8dUSrtQB97h4+AL6DMetcI14WFJ1kFdX84EoL9X7qjUqgAx3Hti9MZSe6ACV4HT3DKhPOuLULVI5hVidg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB7787
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=bin.meng@processmission.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AT26F004 and the supported SST25 devices program one byte with opcode
0x02. Treating them as 256-byte page devices writes additional payload
into neighbouring bytes.

Set their program unit to one byte and ignore remaining payload until
chip select is released. This follows AT26F004's specified behaviour.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/block/m25p80.c | 40 +++++++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index efb8f4cdcc7..b0a42fccc81 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -183,7 +183,8 @@ static const FlashPartInfo known_devices[] = {
     { INFO("at25df321a",  0x1f4701,      0,  64 << 10,  64, ER_4K) },
     { INFO("at25df641",   0x1f4800,      0,  64 << 10, 128, ER_4K) },
 
-    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K) },
+    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
     { INFO("at26df081a",  0x1f4501,      0,  64 << 10,  16, ER_4K) },
     { INFO("at26df161a",  0x1f4601,      0,  64 << 10,  32, ER_4K) },
     { INFO("at26df321",   0x1f4700,      0,  64 << 10,  64, ER_4K) },
@@ -315,15 +316,24 @@ static const FlashPartInfo known_devices[] = {
     { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
 
     /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
-    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K) },
-    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K) },
-    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K) },
-    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K) },
-    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K) },
-    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K) },
-    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K) },
+    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
 
     /* ST Microelectronics -- newer production may have feature updates */
     { INFO("m25p05",      0x202010,      0,  32 << 10,   2, 0) },
@@ -466,6 +476,7 @@ typedef enum {
     STATE_COLLECTING_VAR_LEN_DATA,
     STATE_READING_DATA,
     STATE_READING_SFDP,
+    STATE_IGNORING_DATA,
 } CMDState;
 
 typedef enum {
@@ -1632,7 +1643,11 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
     case STATE_PAGE_PROGRAM:
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
+            s->state = STATE_IGNORING_DATA;
+        } else {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
             /*
@@ -1702,6 +1717,9 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         s->cur_addr = (s->cur_addr + 1) & (M25P80_SFDP_MAX_SIZE - 1);
         break;
 
+    case STATE_IGNORING_DATA:
+        break;
+
     default:
     case STATE_IDLE:
         decode_new_cmd(s, (uint8_t)tx);
-- 
2.53.0


