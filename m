Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292BA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=cLQIF7UG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZshz-0002hJ-Hd; Sat, 05 Dec 2026 11:33:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshi-0002cG-GQ; Sat, 05 Dec 2026 11:33:42 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshf-0005Id-SO; Sat, 05 Dec 2026 11:33:41 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wr7VRsg5e8k66O64SojDxtoIVHtupXqB859SST7G+RqTEm93LXrvEpvoeqPs6P2ozA51/U3n31LRafX2RY8a3wmQHwrEI03K2kTZv9GY843lt+4o03yZzhsKp7RJKlrOEtWEfMEsQBpSZPSfFC1YV+jVVGZeKs2GQU2QPMWbrB0qblyw64ewtmpIO8cK1lxyfnfJuYH4cF//UjIe481kqjcXzOXaaaP59MlkZlnUi5eWW0bDJs/bea6JIVL5Gb1jJ1EPpB7tVQaET5EfaW/YUiDbr6o9CdEnfPXGvwur37u5RIr/jJEpdHSS3wJLw/SC+nu8XmdwE2pKVd7mwXCHYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CbWlxS0pR39fB+rOBjy1GNLrTYJg++I3oXOnPudm6jw=;
 b=qJ34W9ZMr9Y9YjObAeceNB6kRE23pgaa5Y9DQEqvsbR3Gdr++wnHYz+EmXetx8XS7Qzw8sqLXt97jiCyGK7ffeVHWsWsdVlqFdgaUsGFGUy8q9DPlGQxdMYm9AZNCW+rk/LcbksOHoI57UnHolUX0zQTV+O/I7uDLWiZ0w5by8lkxfaO/JstpMn9j7n29qukT4a3b2k0rQuDP+28PUDCfgG+wKmmm31iM5ZVypmmjXTanjze4nFR9mCg0tGrITkxgTWP0qPHhB6MpogEPrflPr0aA5iCTdoP5tCRS6PKTA/DegmoiGwnAoEHERKm3brYC8sGFLShevwGP8artD8AUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CbWlxS0pR39fB+rOBjy1GNLrTYJg++I3oXOnPudm6jw=;
 b=cLQIF7UGVipPO8+/03uQncxQ+6eHLKYO1BMXXOvsvH0slO/WRlTSIdLZTCkVwMUZ7l6/OKHWYQnJ4RGKowMRn/A9VtP3/bq0CfvltLTIcdsze8uLYgV1VI9jgDLDtOlYRwfQ5yW7v4dr5f/OihOVj2iJ+O/yKJ2tHp8MoJN7XtPBCUFdkMoYk68+fLKzSkAzKuXFN8cHdiu+TndB/wlat/HkXYdofnMJ+GTBfXP1Z60X8URcDrDjK7j3wOf1UI2SDz4OhVsuH44IhZvzmSYmb05Pl3hC68KgQpIqlYO5HtqSkbNm5DkHw1DHwAPvVguuAbQACzfcBu6kdQIicv4C/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI2PR02MB5730.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:34 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:33 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 07/10] hw/block: m25p80: Wrap page program writes within the
 page
Date: Sun,  6 Dec 2026 00:32:56 +0800
Message-ID: <20261205163305.1623319-8-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI2PR02MB5730:EE_
X-MS-PublicTrafficType: Email
client-request-id: f271eb0b-96f9-4c0a-b4dc-be2cced47d33
request-id: 001d2dab-303f-4607-d0fa-08df52ed811b
X-MS-Office365-Filtering-Correlation-Id: 001d2dab-303f-4607-d0fa-08df52ed811b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: UmJpoLyuekuh+zT0XXtyDlpiz3T29C0Sxxki2YFvbkWJugHb5JMoMXFyqMOWItzR3RjI1SAo7zO10UgL/R11EX74HRZnisL/oBA9qJzf5m+X2RLqA2/wRp5wXiAI0QpnpjX8kGJjU8Y2Pqrx9xnhc84HebO7HVKM2DgV3HzB/trFB+VmEIxSwtZRMsdrHBZUoEhR1kffgaVymKQuValyXiNSi41WfvOrNcX/sOQc9ZT9pGkxJQuQ0AkuJP4Rpqnmoyu8Jp8O8KhdhHY/WnBplCxUmb/tdKv8WonQdCK/bOhnTxMNa3/nBN1I1h27XueleyduXAVH3IIDeE20V+jGPCLoG1iq6MvgaQToEn5IESMD+TjZN8JpYhmgxpCGMEXbHP1vpzQH3ven46TVkOR+xgZcl4HK6lwYy04Cn30QXdC0oCXbZDyWLtR/m0d9QvUiMwtXv1AUxuZtjZlzTlBhZBm1tESJqmbxEv8jCRV19oBci1pGUZwdQlnrMsvvvHEqmEJ67eepA01PCMhov6sdMKQZqs2zaHOzyaLQSTnhcakMYSnQCUW0eQnyYuKRX3X3ObSNC70Nd8MtSMRIsfI779xsv8equvi5Hrzt1BJ2YyaTKIYajkl636TX3GeJ9lGev+4uuExFgEApXSAOTBfuE+rV0tAS7UyQJWNRl4Xkw5Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rq3cu8KmdW7J/g6Ljrqqu4KybZzj1qNiQv0Fj+N//HEywM351EFhErKddSfE?=
 =?us-ascii?Q?lRrmr269S2dWJSBkE0n5tYqpmPItf/7EcOU5w3OyaKCNp0rgobyY3PkipYS9?=
 =?us-ascii?Q?Q8bLTnik4xqV6mZ9bePrbWnvcbZLPL+2av+IaMRW9Bi2EunbHhRNp7ugDf2+?=
 =?us-ascii?Q?z49HTdZzdkZr/wr9THLQtqsOMxHCHefOomAmDTNvoH+QTRoqxV5I222CYAT0?=
 =?us-ascii?Q?mdXVzC2racHxNQTgwWyZKU9RJocFDd4VBERNyR5st2vLwdWflucompdiJWQu?=
 =?us-ascii?Q?MRJd7/2DJGB8IwPOzQIBy76gLdDdvtB3beZ1hFJAnBA5Du2aGEsF5PxWRhL9?=
 =?us-ascii?Q?ivJQ0/RQafIhcRnjxnuJaL69BImy2HT6ZbFhFN3w+4Mc3r3RPK505Vm9ksXy?=
 =?us-ascii?Q?gmmtm4BOE4iTqda8CV+ZbZDxUhHIcJYq6p1JLXOlGw3QGNhej4nM8uMhXwhv?=
 =?us-ascii?Q?zAb04qHG9tt0Vxj05N4zUJWwrwPSvKDKSpCYMcL8XgK8kbRrtAJE4k9rXdWo?=
 =?us-ascii?Q?OHuuLMzHTGzn4xHtBR4uNLxO3TlpFeVRW0eOG2GoHZlpY0sZ/umleJ5k8rD/?=
 =?us-ascii?Q?yj/Fchi0UWlsp2mj87qJGklXnb9B5tO/seXyrvXxGY73DGl75mcSLNgkCEIw?=
 =?us-ascii?Q?Mu8i+4WfL3LXAAHWY/8Jps0GTkDdAplrD5vyCWP3MWHMugsto5WXqcRXxZ1D?=
 =?us-ascii?Q?KoUQx9QWdXPpWjlgclVc5NMexbtN/s4pGw2ZlnJCj6hFPl3lcyXpBCBSWPr9?=
 =?us-ascii?Q?FVQ9+CY4TvGJ9VigNJLQRwRpKa8oUWu/WDYWv0A0c+Y19pIUChU8Gek6jCC3?=
 =?us-ascii?Q?VzoxRbXfr1XQSwR+dxF6OIB8D99phRnJThR2GxTB+7fx2G2ofeuABPPXn8ly?=
 =?us-ascii?Q?Tz7/FRP+qjNvUxIdWEAxCBwIXaUsNbHY1jL7hE9OVvCA07RQvbyHmlfFSW78?=
 =?us-ascii?Q?spi7SIxPBb/RidfSVFd+wQGKL4a+TCJk3BsoVDoalvBfTqeiISNZUPbPstVR?=
 =?us-ascii?Q?EI9OVVzl2ukjqeQOyDsqoI2/vP/RYdQlNgBxZUff3WgTLt7W93CcBrjymmiB?=
 =?us-ascii?Q?exPv+UT7ss+IO7yVHUXkrg457/Y3gMF2FbOAHVZKCZPdOO8IAYyR56cSWUAy?=
 =?us-ascii?Q?RhNuQ2K/xq5KwNdF7vwy9bReJBaRR00OgU7frsps+4yQsyGvMGE3bQ5xA4hb?=
 =?us-ascii?Q?idwxBSk8UYU2dBUR53WuH6cJsGP4Zvki0IN8+ICOKiF+eKoX+T/cB99JO7RG?=
 =?us-ascii?Q?3NeVGkSReYMX5oWoaGU4cp0BtxK9J1Mk1rZGIHcMdryy99wl0RerlPP/bGLO?=
 =?us-ascii?Q?Z1KRWjKulaSZ2i4yJR2qCJt4B0yujysPFZ79oSibhtoHz1ufTF9GgvcP6wDO?=
 =?us-ascii?Q?16Ug5AkSllJTidCDo2P3Yl3tqI38Je+XBZ2Y+6jGAsXuBDmLAel1rgmSHont?=
 =?us-ascii?Q?jpIw7UiVpa+dT7SF975Yjgshy5QPujPXWrdgHFooocAx7q2vNu5etiZv+PVT?=
 =?us-ascii?Q?N/oPsRumZSofHve/gFCWPQvzt8xs6v7jtQes3Gp3ufxB/seI+0Mfe57t2jXO?=
 =?us-ascii?Q?v7kARc40FFvKq5uWroopwTpl/AMbmmdz8dy82b37VnjzLzLM9sCsTvmbBC3B?=
 =?us-ascii?Q?ke+SVYN5+q18KiyPp09MRFS75NIzkZI0G0WbNXT7/VY2nhf67A7Zac6P33qw?=
 =?us-ascii?Q?nVF5hE1PGZbkr/6zPrkwnlaKWWhT97rxS/XntiwXYAj7A9XhIEx9ZjsUM3Aq?=
 =?us-ascii?Q?Lg53BW0slKTuYfPNETQZh6RhVoVfncs=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 001d2dab-303f-4607-d0fa-08df52ed811b
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:33.7491 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k1AMxzkd1TiaxJRLXyZ03LOXOdrUTHgb+/YEWEFsK6ezeO+RIwZr0vzH9M5EXONAFWt4s0o5tT8PhdEQtLj3ovy3H4EyINZcTmUxXo+Xp+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR02MB5730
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

A page program command only increments the address within the current
page. The model instead advances into the next page, so a transfer
crossing a page boundary corrupts data outside the selected page.

Wrap the offset using the device's fixed or configured page size while
preserving the page address.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/block/m25p80.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 73464502203..2bfcda893f7 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -1651,10 +1651,13 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        if (s->cmd_in_progress != AAI_WP && page_size == 1) {
+        if (s->cmd_in_progress == AAI_WP) {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        } else if (page_size == 1) {
             s->state = STATE_IGNORING_DATA;
         } else {
-            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+            s->cur_addr = (s->cur_addr & ~(page_size - 1)) |
+                         ((s->cur_addr + 1) & (page_size - 1));
         }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
-- 
2.53.0


