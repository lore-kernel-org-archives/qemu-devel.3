Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88931606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=fURphzai
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZtri-0002sf-Ex; Sat, 05 Dec 2026 12:48:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrY-0002q7-Kk; Sat, 05 Dec 2026 12:47:56 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZtrW-0003Tk-K0; Sat, 05 Dec 2026 12:47:56 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2rKtgy0Z89Y04OBpFAslnUpaG78xY8b1n8dxKzKkcdmdVvigaXkg8I6GQL9rrnscOXceHpWYWS9aY/J2u5JNgWh2xJ1Q+Sd9fgqJs3cQ0pkzKl9dKFk95x9koOslLRsHpmiVqVrjTqgwXkCmmWut5iiAYs7a8fHy48yXQYF/fRotlJrMZ5nWZWLa7VSV0ITwwDwbbDEHe1RNt1eKyWqUiSjxHXXlq1K+xscdwu691S6NPm/jhtgbviwwniTRL2qETEAajw9+DD2gTXliVaJwc/vP+IPbtK17kcGHE1fydoGtUGXHiWHQ577FEU+Dvy3rlS1nhYZYS+MV2HKxPLAYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mH0fh6xY8RZS0edcyvjF03prdE4+UUO8Qt5iVNJ5pGY=;
 b=Z9nJuLWsCl2G6jpC4E/4GyB5OFT/I2rcoisGBgnu/tayfLvVPpM6SeSggOhuDp07jWweuDHl1eCdy+cDXvv3QntP77KgupGJlnv6Eaj6YrxFl/j5wp1RROUo9bNFcnzuKSa4x+l2iWO64J7w98NJVEkZrMEO86nYmU82AIjen7+vBBBuuUSCz2UNlUyIfEmZIYb7O11wrGszmuWV2BQg/LYJuIWXW1vSy2/kLZTsv1YQT0zeR6SdQH9Jbnwhrjt3kZMqyKreeZ62nSh1tvjDo0/SAeelZjd6VX8gCozjHZg46iwHv/1r3+8b0fc0Nz1S/8Zjey5HUO+RiXpZS0ezVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mH0fh6xY8RZS0edcyvjF03prdE4+UUO8Qt5iVNJ5pGY=;
 b=fURphzaiAqWFdPRvpdmoDuo1ohlXdAfWyLFv79E173ARcKS+PBE31oHjgH6bB3F6GqXi1voiPph4W7r3ZOmE5B+fMamEs9R9OXpPuTlKlJYAoUtGpzcNzffHUCiKhi5xR1LgWKRlmn54vyPEpeSjyihcZIJquvvjnEe7Rg+98Zig2JMNutAhotlJCHyeX7yUeyhHlCmXByD4vZVkWMrmyEtibRR7hKN2UkH1e7YnOdFqI/dSehFjmCZ1OOkng/0JoydxwfvbvAILpQbZarnMd7FeDjkVIE1KebAXaD+UCWREO+CUV8sCG/2NedS90wcvWOhNDejeblsnNdTu/NXFFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TY1PPFF0ECBEF25.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 17:47:48 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 17:47:48 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 2/2] hw/net: cadence: Support write-one-to-clear interrupt
 status
Date: Sun,  6 Dec 2026 01:47:29 +0800
Message-Id: <20261205174729.193108-3-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TY1PPFF0ECBEF25:EE_
X-MS-PublicTrafficType: Email
client-request-id: af4dd74d-6079-43be-af5c-a448a1dc1afe
request-id: 0a2c211d-d154-4bb8-a705-08df52f7e033
X-MS-Office365-Filtering-Correlation-Id: 0a2c211d-d154-4bb8-a705-08df52f7e033
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: JFBfpY2pObX+3OhMGI3KjrjXgXvcbUBSF85dz1cdSo+774I756RXWHypmFYwV/l/XcZqDy0yy4mDyY4AhH+pRPH1uJ8fze1PaKCAz2xl9zFWFWm6vth8Dyy6z84R0W9GR9o8pe5A31MzGSvqqa93HAGE5UwW3ccaw2UiNxWAqu6lcUhRmOEn6p/JMJ/vSfyv527lBXUhu66mZxcWf9dGtCKm394EE7l+LoD5Fn8c0+F6n/3IKxk+dsJulE/lxg/MkV3nvbSkWtqwT3w7JfJEcI4Ahj9w1BsgJYZUHx/a22KhQ6Dbpp8a15diauQ0KxiWExdLStKAaOrCDPb/2i/nyTYKLYfoKrCPNUHtJiJm2FFGogvY+uukcE9q0XHq2ANlERL5Iqcy3MxXciEO2vx/oPL0u6UlvmygeEh4jVgIEON1FHhjyKCreOsa0OOs+HWP4FLomY0BiHP2HZHfpRJpc3YQuCZ7DtOU2jCvDl1pcrO6tLu6d8InzB5+hXHy+rEij/ep0PyV38+s+eVYG5sUqE+xLQGiDZJUQadRxE3FGufi26MZDElxGbBjf75yfCDuGgHUYJYNW2XZvgsWlU/sfdTltuyj2IqsSLRz07875MDcjCWqeClaQrJwNk3LdRX/eF5GjV7HSBkGyALH5ipxTzEmlyuX6yT9kdg0SFA2EBM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pR+AdZCR5EeliJXjG7/3Eh3u+eFw4mBir92AMic/z5JiE6dCqZYjs0fVbl4g?=
 =?us-ascii?Q?2D0wKP/0xwtyI2A7epZWoIfcnxXv/dISU+BbMLOGAxjSJdG5xu7XXfWYPgYB?=
 =?us-ascii?Q?qdKu3xXWpE9mVbh5nZjJA8BM/dEGLrKR2mzXfRDxjeU7lySlo3zUG1iL+e/i?=
 =?us-ascii?Q?VDfO3fMhVLrNJxTRA1wA7IGKzvq4qBTVHh4agYxtDO9k2xYMcj0iT12cxue0?=
 =?us-ascii?Q?7ucep1M733F++NU30fqrMP8rzI2RNuV7CRiB47IkXQOaHy6zXfFqe4Mbjvhf?=
 =?us-ascii?Q?63rQCAuiUfiuyziMdvKOs5kOkykHMdFt2QSYc4U9kLR3XFDIzvU/qiHeeDQL?=
 =?us-ascii?Q?8WdviUW+hM4uSDT3IoV6c0qWBZbWtXMMspkcx/3aCgtui+2TJBXUWBhuR2dZ?=
 =?us-ascii?Q?auBHU+nW/xFt7cPJLHo8/S6bQ9ROh5pkTWrcBHvzkPZlqSCzcr/NxEVN50fK?=
 =?us-ascii?Q?I3z+ccL8VakG7dOS7fb6V1MUdGtWzXPwRRhiip7YY5CC092jL168xw4gfCjW?=
 =?us-ascii?Q?eh5d62qh/wYuMOsspCeZstXf1UmtoEAe8og0pUDzysuTdp9dKpQUT4f0/m1I?=
 =?us-ascii?Q?jjK4Sswkdyrf1HSmkXTF799c6Ooc2P3pTD0VmcoeV07JyypLgy0ENZ19SAoz?=
 =?us-ascii?Q?Vu79iNk4rbO6FVaGzL+MmPn1+RYEQ6KW+gxBaETb+sDutyD62xQmdLg07eJp?=
 =?us-ascii?Q?XOiMlul/lsJX6CY8dZZNUbSdPmfxusZVnCX124x0G+eI4Cxn/U+PpyUtptMV?=
 =?us-ascii?Q?5TYfH3dxgi0SyIOMvi3HUA7n/Unz4RLnwq+o+lY2p+LU5wwOPaYzJAHQ8JJN?=
 =?us-ascii?Q?SiXpYnUX+lBHCpeS8EXAvVMli5/yBkJcYJX5ydHS+hI0WofcIq11ed7n9+Je?=
 =?us-ascii?Q?hIK7/cZJ0REoX89G/bS0tede628xAILcT3bDDxlUAf1dozW8arE+obiIym7x?=
 =?us-ascii?Q?l8V1vPsGm4etku68GX3C62pslTXrM5GVsa1jKJrUvzyKBQPS0qtmd/Xhir0T?=
 =?us-ascii?Q?I0cUOjObqTtv5Rs26gz0d5kFWoxJ2j6NsipVoZAQ6hwFQiaAROFu7z+XzL+j?=
 =?us-ascii?Q?JRl/labbKtNY2Os8Zf0ZkTMAmi1qjkyrM2fSmnaIStp3cpPMZ9lg6mH59uhY?=
 =?us-ascii?Q?vi6mhIzrebcpJ2YJNpvPtw0vpCRfsX2fFJsBW3qkCMbXUBL5MHSfKJDN2YrR?=
 =?us-ascii?Q?nGjgJDxgqpdi5f5r4itMkcepM0k9ZlwhWMsunzmPJFxexlo3lb2NSqqDW/ci?=
 =?us-ascii?Q?4Fkf+tPrjA3jWDGfhDTM6RR5fWsKCdHsyh6mQ9u7duztmciTSIb3qTxigc0i?=
 =?us-ascii?Q?uJKUGMADWgcEuV79AVW9VKQa+Xi6EOYcLST2RpZGjq/K6RvPYh54dOeckZ8z?=
 =?us-ascii?Q?rh4wk60tUW075H2RWHM9/b7d0WhsMIdv5nyXY4pmZ9pq/8btd3isKQgAALgC?=
 =?us-ascii?Q?GWKb5p6Ye+wlDRrtA974Ply01ju3y8hA++zeS5VbkrYIrmLKCVV0T8uYHkBF?=
 =?us-ascii?Q?KTuPcw0fSNRghX/Ba90hyGtZHgQXSgcVfEoj2g8iX5snTVsAe0+Ujsdv/lK8?=
 =?us-ascii?Q?6NLlfrKIMvoi4gEi2GfFw2/H2MYEIN3o2faR25uv87IskOKYDLwZfsNIaegX?=
 =?us-ascii?Q?RFwBAxejGVIzDU8YRdFXe90hDc5wQP6T0gxlRElihGf9zy7F6NeV8PFRzzDU?=
 =?us-ascii?Q?WYWvIdRaZtxGl3viWggpEx2pFrK6VoptTOtcuIKRz53kXoVXfdDakKI6oEp5?=
 =?us-ascii?Q?zQ84uUDTQ94wYg1sPZ2vG+y+nHyGMFs=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a2c211d-d154-4bb8-a705-08df52f7e033
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:47:48.2378 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uhcSRFQaKaseN+nk3Maf+SSj/kUdDPKEVSBx9mh/ExYwOO0z5bJd5aJ2tfCcZn2mfvChXUK4Kh1/c5rkRvMrOq9rCjdqdoEzmLLzfkDg68w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PPFF0ECBEF25
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=bin.meng@processmission.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GEM model clears interrupt status on every read. On hardware
configured for write-one-to-clear, a status read leaves the interrupt
pending until the driver writes back the bits it handled. Clearing
those bits on read hides missing acknowledgements in guest drivers.

Use write-one-to-clear by default for Zynq-7000, ZynqMP, Versal,
SiFive FU540 and PolarFire SoC. Add an irq-read-clear property for
integrations that clear status on read, and report its value in
DESCONF. Apply the selected mode to the main and priority queue
interrupt status registers and update the IRQ lines after a write.

Signed-off-by: Bin Meng <bin.meng@processmission.com>

---

 include/hw/net/cadence_gem.h |  1 +
 hw/net/cadence_gem.c         | 27 +++++++++++++++++++++------
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/include/hw/net/cadence_gem.h b/include/hw/net/cadence_gem.h
index f5f1fa47c1..3bcc267352 100644
--- a/include/hw/net/cadence_gem.h
+++ b/include/hw/net/cadence_gem.h
@@ -63,6 +63,7 @@ struct CadenceGEMState {
     uint32_t revision;
     uint16_t jumbo_max_len;
     bool pcs_enabled;
+    bool irq_read_clear;
 
     /* GEM registers backing store */
     uint32_t regs[CADENCE_GEM_MAXREG];
diff --git a/hw/net/cadence_gem.c b/hw/net/cadence_gem.c
index eb72c3fe77..494b6e234f 100644
--- a/hw/net/cadence_gem.c
+++ b/hw/net/cadence_gem.c
@@ -286,6 +286,7 @@ REG32(PTPPRXNS, 0x1ec) /* PTP Peer Frame Received (ns) */
 
 /* Design Configuration Registers */
 REG32(DESCONF, 0x280)
+    FIELD(DESCONF, IRQ_READ_CLEAR, 23, 1)
 REG32(DESCONF2, 0x284)
 REG32(DESCONF3, 0x288)
 REG32(DESCONF4, 0x28c)
@@ -295,6 +296,7 @@ REG32(DESCONF6, 0x294)
 REG32(DESCONF7, 0x298)
 
 REG32(INT_Q1_STATUS, 0x400)
+REG32(INT_Q7_STATUS, 0x418)
 REG32(INT_Q1_MASK, 0x640)
 
 REG32(TRANSMIT_Q1_PTR, 0x440)
@@ -602,11 +604,13 @@ static void gem_init_register_masks(CadenceGEMState *s)
     s->regs_ro[R_RXQBASE]  = 0x00000003;
     s->regs_ro[R_TXQBASE]  = 0x00000003;
     s->regs_ro[R_RXSTATUS] = 0xFFFFFFF0;
-    s->regs_ro[R_ISR]      = 0xFFFFFFFF;
+    s->regs_ro[R_ISR]      = s->irq_read_clear ? 0xFFFFFFFF : 0;
     s->regs_ro[R_IMR]      = 0xFFFFFFFF;
     s->regs_ro[R_MODID]    = 0xFFFFFFFF;
+    s->regs_ro[R_DESCONF]  = 0xFFFFFFFF;
     for (i = 0; i < num_additional_queues; i++) {
-        s->regs_ro[R_INT_Q1_STATUS + i] = 0xFFFFFFFF;
+        s->regs_ro[R_INT_Q1_STATUS + i] =
+            s->irq_read_clear ? 0xFFFFFFFF : ~0x00000CE6U;
         s->regs_ro[R_INT_Q1_ENABLE + i] = 0xFFFFF319;
         s->regs_ro[R_INT_Q1_DISABLE + i] = 0xFFFFF319;
         s->regs_ro[R_INT_Q1_MASK + i] = 0xFFFFFFFF;
@@ -614,15 +618,22 @@ static void gem_init_register_masks(CadenceGEMState *s)
 
     /* Mask of register bits which are clear on read */
     memset(&s->regs_rtc[0], 0, sizeof(s->regs_rtc));
-    s->regs_rtc[R_ISR]      = 0xFFFFFFFF;
+    s->regs_rtc[R_ISR]      = s->irq_read_clear ? 0xFFFFFFFF : 0;
     for (i = 0; i < num_additional_queues; i++) {
-        s->regs_rtc[R_INT_Q1_STATUS + i] = 0x00000CE6;
+        s->regs_rtc[R_INT_Q1_STATUS + i] =
+            s->irq_read_clear ? 0x00000CE6 : 0;
     }
 
     /* Mask of register bits which are write 1 to clear */
     memset(&s->regs_w1c[0], 0, sizeof(s->regs_w1c));
     s->regs_w1c[R_TXSTATUS] = 0x000001F7;
     s->regs_w1c[R_RXSTATUS] = 0x0000000F;
+    if (!s->irq_read_clear) {
+        s->regs_w1c[R_ISR] = 0xFFFFFFFF;
+        for (i = 0; i < num_additional_queues; i++) {
+            s->regs_w1c[R_INT_Q1_STATUS + i] = 0x00000CE6;
+        }
+    }
 
     /* Mask of register bits which are write only */
     memset(&s->regs_wo[0], 0, sizeof(s->regs_wo));
@@ -1494,7 +1505,8 @@ static void gem_reset(DeviceState *d)
     s->regs[R_TXPARTIALSF] = 0x000003ff;
     s->regs[R_RXPARTIALSF] = 0x000003ff;
     s->regs[R_MODID] = s->revision;
-    s->regs[R_DESCONF] = 0x02D00110;
+    s->regs[R_DESCONF] = FIELD_DP32(0x02D00110, DESCONF, IRQ_READ_CLEAR,
+                                  s->irq_read_clear);
     if (!s->pcs_enabled) {
         s->regs[R_DESCONF] |= 0x00000001;
     }
@@ -1630,7 +1642,7 @@ static uint64_t gem_read(void *opaque, hwaddr offset, unsigned size)
         retval = s->rx_desc_addr[offset - R_RECEIVE_Q1_PTR + 1];
         break;
     case R_ISR:
-        DB_PRINT("lowering irqs on ISR read\n");
+        DB_PRINT("ISR read, clear=%d\n", s->irq_read_clear);
         /* The interrupts get updated at the end of the function. */
         break;
     }
@@ -1701,6 +1713,8 @@ static void gem_write(void *opaque, hwaddr offset, uint64_t val,
         }
         break;
 
+    case R_ISR:
+    case R_INT_Q1_STATUS ... R_INT_Q7_STATUS:
     case R_TXSTATUS:
         gem_update_int_status(s);
         break;
@@ -1869,6 +1883,7 @@ static const Property gem_properties[] = {
                        jumbo_max_len, 10240),
     DEFINE_PROP_BOOL("pcs-enabled", CadenceGEMState,
                        pcs_enabled, false),
+    DEFINE_PROP_BOOL("irq-read-clear", CadenceGEMState, irq_read_clear, false),
     DEFINE_PROP_BOOL("phy-connected", CadenceGEMState, phy_connected, true),
     DEFINE_PROP_LINK("phy-consumer", CadenceGEMState, phy_consumer,
                      TYPE_CADENCE_GEM, CadenceGEMState *),
-- 
2.34.1


