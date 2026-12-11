Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2B3606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Fm3FKtjy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKv-00052b-Fi; Fri, 11 Dec 2026 02:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKi-0004ux-D9; Fri, 11 Dec 2026 02:46:25 -0500
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKg-0001YP-1r; Fri, 11 Dec 2026 02:46:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkJ3mgsln/YlrxpUMWcdvGGjxc6MYv83O9UmqGUsNYrYHjgtjgmtFK752JReQgBZCgHmNK6U8CHaShqoXyQoYgzGiN4LmYGxQsgp9LA3u/MX8GhTjf7UvzjpMHp5xD7gbHjOSApFuIL1ZsGRrUhKl5uG7d2CHSbjL8wQqD4WHLoqrb+ETleVSCTDNbqPmLgmY/DXo0RCqEf1wE4e6KX1wMHDXE2HwQ4jmBe4Mz7vl5lKPA1IZeysh6KF9cVTpYQK3OOAL4b7TLArfVEIdWfenpewOl4B1T8vhJOnIZ2PQy/jNn/EH2fx3luTfmEWOedjCDCTTdhy6izzSVjQ/Uo97Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sVISz/7OnAVETrdx+lACIsolMoM5LjK1yKWF0FtjJkI=;
 b=oxcx/ooWkMFNtxGHdewNWgvcrgewSDsCtB14O70sGAChFo67nLwC2uAXidpU1Rhib8zNQdLT3h/V1O7TTyfk41kMLpzd78pmV85pTo/JoG/SldFHhUPy3vzaVW+A+v/+xV2f83b1Rp7hqHURKU1+MhHt9KIOe5/sccupSvA8Sc1fE0gZn1ICu8kWQKhdiNLlov4upBgt6GkzfMebyRpqJeWk8rNncaSMnBTVcEUIeYkloeLazb9vY3Kx4XqYs0W4J0tOa5r62VYkfjGOitIsednRQtc845Cwkms3am2Qizq2efmkbiQgbzJDSnPVAi+dBvkFv4e7mARNjqbA8mMQZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sVISz/7OnAVETrdx+lACIsolMoM5LjK1yKWF0FtjJkI=;
 b=Fm3FKtjyMwOAkC8z++rRg/5h74ugqugZ0aw474fnaxTPvxsAF5iIGBFPbFQ8hEsuzJuEMA4IAMcTr7ALqHhqH0xNIv6tqM1icHc2LHBttgtkrhhvJ6J4Y865WIM3b3b5dE/oMIHDvKGnlh6/Hm4H4odoqoLbP5Tnj3JZw5xcuc5dRCVv4KI6yXU3vfxMNsk++Ez6VbDJhD4rd75FLdMJla4Cf+hq2i5cDdr+EqeOxZ7+/bMl48bUK26F25G4fEjXL/7HV9l8NJR3HyXBEgyjFZxLNZOd0xxnB81T+oT6KLf0Li3c9ClYYwrWKuCn84fA/LHKYq/CMY7dnk9jW6TmUA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AMBPR04MB759424.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:46:19 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:46:19 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Subject: [PATCH 8/9] hw/sd/sdhci: Remove FSL uSDHC from page align case
Date: Fri, 11 Dec 2026 09:46:36 +0200
Message-ID: <20261211074640.1458998-9-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P192CA0045.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:658::25) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AMBPR04MB759424:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0ad02e28-8137-40dc-998c-c280edd36222
request-id: a09cee82-6892-4ef1-1946-08df575ad01d
X-MS-Office365-Filtering-Correlation-Id: a09cee82-6892-4ef1-1946-08df575ad01d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|19092799006|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: yLTIBldHEokqQ1ZwE0SFeCIhZWQtwLqWZT3avf2v1qIOC8IeMjCTs3uqXQAZlBlk0HPHm4A3YUCRfUE7AmSrxJNSd8N/6mtq//7qkECpRAsZN/O4d353ls9BzzCpC1t6zyGC5Hw7bx3dz1ch7a28f1NDeFFg65XWW6VfkFpo1z4SFde7VmWpWtF+WaVqYKLrBdyEYbQqnqXxw7RPZTKzhFVegVl34GjwZfgZmVMfSErGTIoKbkMcc+icP8jKBYOJwEKzW9BU7fVIN8dzbx5zx6W96ZUGLj6lBd735g+PGNMaUffbY3nvt9tk5sni0bet0Un28oT2yuPanrCoRxWZH6SyX2v5mxgQKhEA+Opr4nN46sr2rgoAUY+E7xNnuxO+rE0uYjfOyXNV6XpOLKS4f1YN7KAezBCkcvEoycX9T06T9cHtKxGB0zpvgVnhz3eF7XSQfftoar7RwbZgKlUumvM3LisNGEzKnJrGkq7N69mFjF2XjDxshIyvhP+MqS7p6iv8U2/3RyyRwFnCOf1AMsBlSbxib3ANsAHYrLdKEUiXtKocmPkipMmnAgFS219ORupYAowDaWkRR8pcfa+6mrCjkE8XRotsW6p6kSXiTKBungIlDrT2CFX4HW3lcGdP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rUorIiEptmmWCMUnkkiajswK0VRzMI7xrhiiQLLXLTMRGHmf2YIFm8zaorjh?=
 =?us-ascii?Q?nwp7ejt29wgwbOxplFfw8ypqwEgRYUvxkv9bO3/n42hXNlAzviOhYcoBqSuT?=
 =?us-ascii?Q?YVohtqF5+pEF5IkQN87C59pArcsZuVYilspJkDRcaWBWui4j7/J05bWxrRuL?=
 =?us-ascii?Q?y/UyBiv1QPgG9ZHNqWLtzeT4NRqMgQhxJGTFRr9lDDKJm8k6i8VoOCi7wZdV?=
 =?us-ascii?Q?e3m5FfA/oEu/g6Pi74HOc3sJ2PhbNC4sR/e+nqJ3ubgpAPn9o8CZ7eyTnYkY?=
 =?us-ascii?Q?Hg9YvSY3Rye01XWy5qQQov8xj8WPaQUWWm2wmDUPoKLkXM5h/sRuQxTiTpC4?=
 =?us-ascii?Q?QzlQPNngjAOH+XYRKEFh/kpZ4RCOrsSZgaVw3vIq2BumCUxfva9MTfD5vz7K?=
 =?us-ascii?Q?OJSHmUVAkcJo61+aLBOHBbQHiWSsCJApLTeY4g1VH66gOsYFc/9i++mgxTf6?=
 =?us-ascii?Q?H4V1PijXD8Npbh4EsRJvtnY74ZpNVpDqcTf33iCbjEAiT30ULolD2+F7KnoI?=
 =?us-ascii?Q?pWgyKBIOfRb6kgwpgY/n1bbLr2krKyBC1JusRUgU8uYMu4NO5x/uCaEg+/8j?=
 =?us-ascii?Q?9cBv5ECJ9WBUC2LncITE5m2HiUuL1v+WRkl0qbcwI/3oLlcIk699mPbYvWkk?=
 =?us-ascii?Q?yZz49BQYzWUSmHPtcFGUMBau8SF86xyQ6bwC5TNciQUk/GdB+kT0aLPeykpf?=
 =?us-ascii?Q?rTGzS8txT9MnySkMkqA+Pb9xsTdI2YSC9/BJpbNMYeoEfKHupitK5P5nbjda?=
 =?us-ascii?Q?tfSqPxwgkTP3VI9TIfroT2gATmoNIB6ghAePpHWTELSNhosSe3y2cr7ynd+5?=
 =?us-ascii?Q?0481g2AV4UkqLOxdYg0g1XW5siZK4LztC0KOEmZk9WZyMUja+sR6YCritaM7?=
 =?us-ascii?Q?MX3WxvK+PYpzRxA+H37UY+17YH62aFcB+zjNoKp+v1AP6m5sZIXhju8DsAwx?=
 =?us-ascii?Q?NMorrmfHHxN3KMzRtRUvl/rOXkfgn0Pl9xgcfsIvfEBU/Likg4MIsa3AaYtA?=
 =?us-ascii?Q?VCUqyQV6mWqgJK0uVoZ2n2utP7ZrnEQglp3VmN8QY+NL0/35/tGe4X/cbqO5?=
 =?us-ascii?Q?qlpf30n18QZNNBzF0LeiutPDkJkQbREzq3076UvGedciOk50hoLCkhWgNFAt?=
 =?us-ascii?Q?wWeiCWIE1rqPoYky4GTwYND/zcyQjysoIL8olqI7bBcinOvNqMwHn+Fjs0fF?=
 =?us-ascii?Q?SsZm02eeiJZhknU09IYARgvhRZfQ2z3UPG4vgbGbvwaZb7Y+Q2mI6eA9zgK4?=
 =?us-ascii?Q?jVTjJfH/W4THZsGKtr9a/cPmnx0SvBukAWBfAz1qvqs/MvtiHakTVV3PXObU?=
 =?us-ascii?Q?ZRpR3ZJS5Tmu5Q5eWkgZDfUk/WMmrHKsTs9a808slgfDnx/Ve0KwglksCB+l?=
 =?us-ascii?Q?S04CmwMCUi63hE2lKRXNXnLlZ/ym8XydEtGSH6YJZzM3uWmYQI/KsQE+83FG?=
 =?us-ascii?Q?9pnNa0msYXRg0b3fMlruSka0LEzDWuWSUAg3Bhs/Vfa4w7iaYCayhp0o+TmK?=
 =?us-ascii?Q?vSHk+pKctgbw2Z5RVsg3GVF9N4m5YL7p/IxYA9Z4xZig7It8/PRDmu1at9Df?=
 =?us-ascii?Q?anU3oKvVO9yo9bpMnnFjol54/IDMuDn1bnFzdvAvIEcnjRauPCWYjgnuy9ze?=
 =?us-ascii?Q?dnmZgyRBySK1dYy4WYl1gnCbV6mjLqqrLvJtGUWzHVSt42dkA44Lrt4dOxYS?=
 =?us-ascii?Q?jE7rSa5o4CQhp8NG5T8E+zVA4n4Mp5ikc7D+gs17kQMLHvhlPOTgzNNOs8Y1?=
 =?us-ascii?Q?qKQ5xyqD6w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a09cee82-6892-4ef1-1946-08df575ad01d
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:46:06.0832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oeoO2nk79X6coaL0HP1snqIhYA/FDltLDJOGB0pogNOEGw8IRXt1jP4qLmeoG9hRTiOoXMQBabjGtDHUuiHerg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB759424
Received-SPF: permerror client-ip=2a01:111:f403:c200::1;
 envelope-from=radu.pascale@nxp.com;
 helo=DB3PR0202CU003.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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

From: Simona Toaca <simona.toaca@nxp.com>

Trying to boot from an SD card using U-Boot for i.MX platforms
fails, because the transferred size can be bigger than the
boundary_chk. This means that the transfer would end prematurely,
with no way to signal this to the driver. The U-Boot i.MX eSDHC
implementation does not receive interrupts and does not do any
splitting into chunks of the data to be transferred.

To mitigate this, this patch disables page alignment on FSL uSDHCs.

This issue has been signaled before:
https://lists.gnu.org/archive/html/qemu-block/2025-01/msg00071.html

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/sd/sdhci.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 781dedf254..1b3deb3286 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -679,9 +679,11 @@ static void sdhci_sdma_transfer_multi_blocks(SDHCIState *s)
     /*
      * XXX: Some sd/mmc drivers (for example, u-boot-slp) do not account for
      * possible stop at page boundary if initial address is not page aligned,
-     * allow them to work properly
+     * allow them to work properly. For the U-Boot i.MX eSDHC implementation
+     * this would fail, so, as a workaround, make it an exception.
      */
-    if ((sdma_address % boundary_chk) == 0) {
+    if ((sdma_address % boundary_chk) == 0 &&
+        !object_dynamic_cast(OBJECT(s), TYPE_IMX_USDHC)) {
         page_aligned = true;
     }
 
-- 
2.53.0


