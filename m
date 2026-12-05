Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39306606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=PNyYRUbx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZtre-0002rs-Ru; Sat, 05 Dec 2026 12:48:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrX-0002pr-Ab; Sat, 05 Dec 2026 12:47:56 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrV-0003I0-9U; Sat, 05 Dec 2026 12:47:55 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hBcc8pG1G8l8PSplvMFLu/o54PLfoonnorTLQQd9kQpQ+Ti9MvlEPk2/ZHMCjTxd8Drs3Y0FYT5GUIXN4IgfLTaToN7HRjPrudGVYhuRpq0SwD7FGdEwQItc8Gdj343smzpE220+rCr/NpXHShmWCeGac/hFtwoWiPt3FbSSa4+CziW8EoC6oQGlGXash6jM765W3Fw/0Kb7wpXamYcaJA2wUaHg+sG5H6VMmMB0/pzaOCwFg6+ZO+xF/T/KtYLXGi1sD9C+UsvudeQvioChw3BY5xhfOC/SeZX2AEKcPpBi8WkEPrXehKN2fMJ7Kgh+uQhr6dQij2D4xMAdDuLIPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DldK5pNkLkovhtiI6Z7I63Z5JOeWkpxDp2Gro2CRpMI=;
 b=hVEHEiG53l5dVwOdEQP2lexjFzXsyMG40lpJbs50ykydX2jXAZ+kAw3qWXyPhCiWo6Qka/flklE/p93ILUs8/Qb/Mq0OLbAnQm0lthBEnX1WiEGgf3xZ0El378GFsPK77cXzMjim+vsZ3XE4+mxw7EhoDBNY9DpLnJpq/u6sFSA8JvLfHN8WP3451cuDxd+KQe1uxsLUCKFhYsghQ4vi3H8ckl4zk+PN1lkd1DBK3F7iOeZ49WM9yLOSHaKaAgvwbRdAbMFYvaN8TS62Muyh+eUihQXbfW/3UYyhGNDu0z+sA2+wQ8Gj23GVTGr4nIT4RVOlEOwQB0Ocw6J1qV/e7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DldK5pNkLkovhtiI6Z7I63Z5JOeWkpxDp2Gro2CRpMI=;
 b=PNyYRUbxVLIDpOJRuWRgqMrBg7BWapIwkZp0Nm56E1dkuZjFTIAZxZNc4wPzNk4mHffcMxcOF0KM/NzJjqBXt4u4lW0ejGaruqGPpJgKm9Ld3m+mg4AW6+EAZkzqoTwjBVm5W813T48o8E85uqn69szJfTd/9clA/GyyXIxjxBDotB/WLxwvpECYOufr/VZCXHodeLvzgYfCXR+mpvTfDfMGIfqdrr13BOzwMScxdzxx7QaBKMEe8zh0Pt0RuqqP7QOsrZm8EZqw/hfBH+ucJ0Xm6VCkbwZLeNWROv0S3ziqjKFzObjNOO5t4j/BCn/aWeBiVzX8QYIAiO6pmTHxLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYPPR02MB8960.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 17:47:46 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 17:47:46 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: qemu-stable@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 1/2] hw/net: cadence: Fix queue count for interrupt register
 masks
Date: Sun,  6 Dec 2026 01:47:28 +0800
Message-Id: <20261205174729.193108-2-bin.meng@processmission.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205174729.193108-1-bin.meng@processmission.com>
References: <20261205174729.193108-1-bin.meng@processmission.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0143.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2be::9) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYPPR02MB8960:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0ec1eb71-0d24-430d-97be-668f93e6d3b8
request-id: 4349d380-8554-4d99-4e28-08df52f7df3d
X-MS-Office365-Filtering-Correlation-Id: 4349d380-8554-4d99-4e28-08df52f7df3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: KuMIiZRiOrbdX1YZV1rhTZmu5eoGjld5I/SZ6WWBK8UHviY6a+EWwfhNPUYq8o1Sp+8b4vK47Xoqg8Gxv/Mqw9+BFHzxTAroJMlu3kdNr+D02WsbSsyNo/xpULfQ+OpKBOM9ft7ocqF4uChTIOpEywKKKpy4/TS4LijrqQbd3ASyaHNGHEUm31MIuveUwLuEximQfYnG70zmCgMhyiffmYfXzRhYOBqidKadi5L6lUwfsBJbQHhkIzCMTIh+do3SaSc26ISWf41VKHuRUDOfCZZBBRTxlqAFNLgVn88zsDRejPWSld2fmo8MFnEEba8RJ8fgfuQj3cC8U4NiNSeMIcjrvYHrgUpdTYy2WE8qHavzl07PciETa1/x57a+5qzIx5mRoI2DpjWkXIKnyVNCytrWU1iI7U05TMI91N8sqxngXax80tizqSw9s9Wz6WIyt2C26jYjtgSYzg9Ax5d34jT/o33CHIH5eYYJbf4HSVGhmal1CDseItEW6qEUHxWIECw0c9Sti4MpjScIn5U6JKJZpErqxtse/w/y0P0fZWcMdLLslBxzMCsnTRZy6ZZ2PmbqYqdIkOz4VnHuTP36vfLJXLnyvja6TXJI+ib4TXixOeKnYmKMaNI95d0V4eZypQ7I6J6lDR1MI04g7ZKb91tKaFvyuZcedsqQMPCVLQ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5Zc8l00OBREowEgkWc65LVU3mQo0Pkyvgf5AwR/rA19LeIQsGdeTK2ppO9a/?=
 =?us-ascii?Q?3bd2WK9EgMhbEYtlatXRd25qJNW+4t76QvKo6LY+FAgcM+yIViRzkU4A1l8X?=
 =?us-ascii?Q?UbbRJGefvuk9CvphsZqujTsWic2MWdGR53IiFw3o0bL/4bwzr3Eqh3dFDkw9?=
 =?us-ascii?Q?Gi1RDnOODKW5XvGdczEXwPt/hRw9LpNKVEkTpOWR6dr+Vrrbbp1s8pIgypss?=
 =?us-ascii?Q?5xlIG5nKsLQW4MCUCdctMYkbZG9siizbl2TN9otl0EeVz2QsimdS1khVkcA+?=
 =?us-ascii?Q?pJPgWg0SfDCal2By/NEQTNp27LKpyv/qoP0YFW5HXUCgJQIj6K7UJr1bFNSp?=
 =?us-ascii?Q?UoKvKCNSQWZiEeJIUHpP9XmTdG0CZf/HHm6D2ESVqX8nv4kKWFeryVmMqWD0?=
 =?us-ascii?Q?RMZVQFCW2IUpbAj4yOHFBt6rSwC7fd3oo8CkH7VcjGdC/gSC6BT06HqWbe19?=
 =?us-ascii?Q?k4lX0v1evrwZJ+YxpLc2vKS8dIMc37oFpsF6RePOQH2u5kKH8u06ofaCTz5M?=
 =?us-ascii?Q?vazBUBZ2UpX7fMe7QTSQVzr0POVWs25MCOjKe+97bQGfWbgh68nLz+rqcUIl?=
 =?us-ascii?Q?XozLkgAc30kZ5oNRRAL065pZyTmHWwnnuGUxTasfDZuD9RyRNkTuWH5LQkmY?=
 =?us-ascii?Q?LBF9b7XxP6ySkgS0LuW9XZ7lKx4SeoJ6tD2FpkhqdXFzzQnzrUT5W2YS7s6B?=
 =?us-ascii?Q?iQIPruyWPsr+FbfczbyO54Lvi/eOTGB0FvH0k1DnnS5XWrSK9vqAHOTsUr6n?=
 =?us-ascii?Q?ltk7hCeX/3ZpR7LJusugY2y2t0qoVjcLKsYyga9VNu9XtL3YiBjLfa4HnxwJ?=
 =?us-ascii?Q?yHTyGPGiLDj/d8e3SrtqZkQPFxgP3ekFY9vhAUiohuGAOHJ0roJtrnhfHyuV?=
 =?us-ascii?Q?7c5O9UHrPQVn/hZVyqudz+85hAwQszSi5gtWcPQOTUPHiq0Q2UjcpmItxS6M?=
 =?us-ascii?Q?qhGkctdyDE68iGH6GRatYxvhm13+lgQH/JeiDn2CiN2qn07tGYc9dU8IKCTs?=
 =?us-ascii?Q?HZ0klwbWOUYKYRjn1OaQJLk1OzS6UzV/cg3Joz1MieKwEZGIilNLL73rKO9D?=
 =?us-ascii?Q?Q7uIqNoIbrsKxqWS+GOTUrKE9p564aHU9dkamvgwh+KR74ZJ5eSBd/dz1UNv?=
 =?us-ascii?Q?Fh+a7dFIUYQj1jaT2ItEr+Hu/ix4e+lWqAQKoSz5wL+x3oSTdlbyagmLhib8?=
 =?us-ascii?Q?Hz9hn5W/4yHYSlAwB1dsJ0kOJef99kBxmll5dfwb9XZc8W7KeR+GjQ+LWoqH?=
 =?us-ascii?Q?/YeP6MHOi2apLTMOzQ8Plj5n/t7j/KgOnQMhgMVevigWPZv/U3emCVtIsZZY?=
 =?us-ascii?Q?rjfbHoMxTzbNe3m7B/uxMO8htGc1274DJGcwfQUyqlMU19ULqNbPL1XE3jYS?=
 =?us-ascii?Q?lskeigR2clGotmgfRv+VffAvhqO8ya70bzzgpzJcfLkxW2XADwcyE7YiPgh8?=
 =?us-ascii?Q?DOjIPoJXcKb6uXHtXVWAL1u2+s0VG056X86KI9gISWOjwScCqQvYuNpbVB5r?=
 =?us-ascii?Q?WcFIpBMRDinQYC7ydgfyjmTHSkqhj/2ZJ7+fGAjGKNDwvyZzaNC+GlyG8l8B?=
 =?us-ascii?Q?zVNyXXaU9kvecBamPk5KwWOhs2mg3oxSbsRbtSV4ZvrGpxacu6Q2c/lVYJRG?=
 =?us-ascii?Q?CZPh2FEIKnTPs0ambWwCRUU1fYxBZBje2K9k0sKcnNbAkIiHD9IUywZh699J?=
 =?us-ascii?Q?Y2Y1w1sWe4/EpoNRzYu1wVliTf+k2QWw9mrQRa3MUOG7lzRU/5GPatUFwH9V?=
 =?us-ascii?Q?kGra+f+Zosvjp15qdOWAeAHKe9lbTRU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4349d380-8554-4d99-4e28-08df52f7df3d
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:47:46.6426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y3wsYJBvRXmu8GmtrRVuS/A/1MLWtLlbyssCb1H+vy3f6D4DsROMXDqVXXpf9CX46BZZkhaHW4hKNw/3ym+NO7yex/z0M0eM4XvCvbnM3BY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYPPR02MB8960
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=bin.meng@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Queue 0 uses the main interrupt registers and is included in the
configured queue count. The mask loops start at the Q1 registers but
iterate over the full count.

Initialize masks for only the additional queues.

Cc: qemu-stable@nongnu.org
Fixes: 4c70e32f05fc ("net: cadence_gem: Define access permission for interrupt registers")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/net/cadence_gem.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/net/cadence_gem.c b/hw/net/cadence_gem.c
index 7456f0e18e..eb72c3fe77 100644
--- a/hw/net/cadence_gem.c
+++ b/hw/net/cadence_gem.c
@@ -590,7 +590,9 @@ static void gem_set_isr(CadenceGEMState *s, int q, uint32_t flag)
  */
 static void gem_init_register_masks(CadenceGEMState *s)
 {
+    unsigned int num_additional_queues = s->num_priority_queues - 1;
     unsigned int i;
+
     /* Mask of register bits which are read only */
     memset(&s->regs_ro[0], 0, sizeof(s->regs_ro));
     s->regs_ro[R_NWCTRL]   = 0xFFF80000;
@@ -603,7 +605,7 @@ static void gem_init_register_masks(CadenceGEMState *s)
     s->regs_ro[R_ISR]      = 0xFFFFFFFF;
     s->regs_ro[R_IMR]      = 0xFFFFFFFF;
     s->regs_ro[R_MODID]    = 0xFFFFFFFF;
-    for (i = 0; i < s->num_priority_queues; i++) {
+    for (i = 0; i < num_additional_queues; i++) {
         s->regs_ro[R_INT_Q1_STATUS + i] = 0xFFFFFFFF;
         s->regs_ro[R_INT_Q1_ENABLE + i] = 0xFFFFF319;
         s->regs_ro[R_INT_Q1_DISABLE + i] = 0xFFFFF319;
@@ -613,7 +615,7 @@ static void gem_init_register_masks(CadenceGEMState *s)
     /* Mask of register bits which are clear on read */
     memset(&s->regs_rtc[0], 0, sizeof(s->regs_rtc));
     s->regs_rtc[R_ISR]      = 0xFFFFFFFF;
-    for (i = 0; i < s->num_priority_queues; i++) {
+    for (i = 0; i < num_additional_queues; i++) {
         s->regs_rtc[R_INT_Q1_STATUS + i] = 0x00000CE6;
     }
 
@@ -627,7 +629,7 @@ static void gem_init_register_masks(CadenceGEMState *s)
     s->regs_wo[R_NWCTRL]   = 0x00073E60;
     s->regs_wo[R_IER]      = 0x07FFFFFF;
     s->regs_wo[R_IDR]      = 0x07FFFFFF;
-    for (i = 0; i < s->num_priority_queues; i++) {
+    for (i = 0; i < num_additional_queues; i++) {
         s->regs_wo[R_INT_Q1_ENABLE + i] = 0x00000CE6;
         s->regs_wo[R_INT_Q1_DISABLE + i] = 0x00000CE6;
     }
-- 
2.34.1


