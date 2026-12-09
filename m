Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3201E606A339
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=jOXus98x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb614-0001kW-JX; Tue, 08 Dec 2026 19:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zy-0001MB-I8; Tue, 08 Dec 2026 19:57:34 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zk-0007NI-F8; Tue, 08 Dec 2026 19:57:27 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IxSXJ9BgzWKW055WkaUR5UnpPNLLfFle6Q9SmTAsc9kH6RcHV3dYILKNQSDid06H3foeSiFoMNFK/WHizbaCLLN8dd77BqH+GmhMM5YDJzAw0w0+zMHVA7eGnCiFFQe1lfjm2zCUIOdBlkni2bCR+0LOFpqBi01KqngYIYxFbiznCQS34nf9GNmMbmdHjWDpeolHdyLtwppxpUJm1QSTi6roJb+sBD30XCo6czVe/ESUVIRHIOXmrN0MCj9mh2o1+4VGSvXF2toH10iwsGMcdpFE9r7te2gJ0umrfx7efXQ+++IBHKtzFf10WEFveuW/OeI2uD/i2cFe3bI4oqaiNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVFukUAupX1xpR7inbseYQdIIHvz7LsHciKii57bLcA=;
 b=MGZP9SLnEZV1kLJIviDR+qlij//sKF1M9vsO+ophX8wS2wT0khzyFvNcYioLgJsiNwWS1G3wltj1kSCp93XGe/2Z1k7K2MogTSHpwdFqxftZZMYJvo3unR+ad+weUPNVej7Yt+dFDl8hAXYzF0EAw1gPe1OaKKqh/hDVOoKUFVO0LBq9Oe+fP1YRMdtrSNQISVi2JhGkh1HEONh2pwb1IrfMUOMGOt4T5yBg8puEa//8S3UW5hhCuIsipCr9IPcsrMahUJi41qz2r/YAQtOfvtjVBFzzmq56N9nOUF8oGI6jcpTAsoEVJ0f6uCJGxHEmrsXiarRPRUyJYSwvTwr2gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVFukUAupX1xpR7inbseYQdIIHvz7LsHciKii57bLcA=;
 b=jOXus98x4RoyDtfgBsjy7vm7uJRtQQ2bSA/GUQ7RynDmgv8PJ9zXkRvv7kuem38bF014adn50snBtEiLkLG2KHzzz/GMwHaQaruGJV49Anv7pSs4QWF8fk2Qg9D5yZS8/4pSVLnY4tQiNfHPk9dAOQsSDxUUk5HQQWXKiKjvSd5ssR1j5daBf5iPtloxXSaHysy4FhGqgfgJBgAd8MAMTK5bWmfZJXIiheFe4NAHwD+J1pxvxqZtW49dXMZQi/na9VOXMLeTJf8BInjoDyufWLuTDIXSxXlzkB2ImNPoMekE8pliXvm6yN2vyBYfIeU3wsCcZDuZKW+XjeQprLcl8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYZPR02MB7505.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:00 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:00 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 qemu-stable@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 02/12] m25p80: Clear write_enable after page program and
 flash erase operation
Date: Wed,  9 Dec 2026 08:56:22 +0800
Message-ID: <20261209005639.2765223-3-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209005639.2765223-1-bin.meng@processmission.com>
References: <20261209005639.2765223-1-bin.meng@processmission.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::15) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYZPR02MB7505:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f3e4d3d-f4eb-47bc-abe8-70c9bcabd53a
request-id: a744c577-92c9-45da-c208-08df558f54e9
X-MS-Office365-Filtering-Correlation-Id: a744c577-92c9-45da-c208-08df558f54e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|6133799003|18002099003|22082099003|261022105027099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: SeZ2C8cDB0ioiXm5nqec0d6I/AH8cEu4mp7ygg//3+O52gSH89uV0pD2DCMl2owhCM5sxWqrRRmWZuQ4PHzQnyjWSUq6T9dIZAPJhyrqcc79xpywQTzFt7fl0xXpeJfWuyCNlJ4pBQdXijCOgSEmQEd9EAZunrJd7nCzsQYaWsNv7zC6IlcjIelThmQ684X6S/tbXRtTM+Co0eF/WWrW4hA5M8Wa1sWI0DeeCRINldKPO3XFFtfPkwPiSuAGJBkRzYynkXjFIakp/rttkDaOIhrf5w+FEaqwUBRs+1GaBaDZ5KJ7xaWnYFfR6idE+GipWo52ApyTszvX/gpgvtUvsqgR+byxw1S2gdmDU5MgEWQW5B+KWjEaINqKHU4OV4YBFJ3uKiU+PL88uCTKvnXSxfrnbFV1S66UQDB2nWbBAhkyFEsu4EsoOWfT6lRAikvrchJj81sleJNnvtFq9dFwZHo60iml7j1nCM3Jdp4hVu6GehXLC8nJ0zlJteyvEGavU+c1ljj+uW37v+qs0XYDxXeoKX16UXcrvXJybfyDxy9X5ssJ+fVyfumbNdX5OEbWejW67aoUYhhk3URTSQefN8OaudY1pTK5S6q/CWo7pUc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ImxrRQn0gP9fnT9wANPQbdPmvKZRppi49wv8Fr1CoKoIp6f4yTy0sXyRgzAq?=
 =?us-ascii?Q?LT15S+xWfkN84anTmf42rqLf3+qoJvW1xVVikJM5ADChFo8Ngdmyx6r9fOId?=
 =?us-ascii?Q?xMrKfggucuKjCNSRqk+BuYSthgR7MGDrMO1A+DS3glxPlDYjxRe7YJ8S6KOK?=
 =?us-ascii?Q?X0uwZ12V1RHsN2/obsRieugdcwFUQtN5o5w24HOC2RtBMVOEY1lXhiSZCPZj?=
 =?us-ascii?Q?bZflnt7SdbD0Cw0mWobnZgwVnW/Z3gZns5shEX1D42MIytOeP9yrlGGGRpr7?=
 =?us-ascii?Q?5Hh138Ydpj0lqy5Nczoc8I5pXkMoL4Neg7RXryht46MyfCEQyelLEUhfjRB2?=
 =?us-ascii?Q?8caCZ4GfkFAUhGo2s4ghsrigCaUDPJNcQhKf8b/0MdhCbis78/zuwuLF7+lD?=
 =?us-ascii?Q?bzj7tkvQiUmFdSRKXaLzQ/Bqt2+EHJZFsROS1HO6Wrdo+5GurBl6mciq2f+3?=
 =?us-ascii?Q?0IUR9wWcqzWPoDRfB5nWMca04zyIGXPHclXr9oWSsErL6NumyQaNPDBVZ6Jd?=
 =?us-ascii?Q?IOUu1rXnbSmPjAJohZOse3GADVJ2r1TxyzudeYm2rI4eF8JDvuGjOddR2Ogh?=
 =?us-ascii?Q?pXUZnudllNsOznpYI6rlW88FccdOVlG99wtfUMBM2cVAAII3HHxqFq4z1F6P?=
 =?us-ascii?Q?Td0VYnlHh8Qk8k7k9Kf3xlog5yMFAPvIkMCO8f+f6aIliymSung8oWpsquIJ?=
 =?us-ascii?Q?50K4KYdmaj3r6s5FBs+tFO106bFeIAk9HGvOMFR0ekR6N1lw/I2sv7xAo1sG?=
 =?us-ascii?Q?I9SYHGNflcYs2OoLQ7WQm3QmJwRAvewpYhm5O2d5Ym6iPkJgjR472DIa1JoL?=
 =?us-ascii?Q?PJ2ea2Y8PZDZy1RigCa0sP5WqZF2FE4HhtLQqF0fWS5BNHCoFXH129bvI4Fy?=
 =?us-ascii?Q?ZDxjYEEjxMLaUdQKekXulUOhIy8mJSPgfKJoLStPj6nMMdVD8qP6iBWfbPJK?=
 =?us-ascii?Q?rJGQ/SjQVCKSVUwsqkAztX5WfsXZP2AaamaQMCQetEut5uWitGAKOOlrbjKp?=
 =?us-ascii?Q?dTnFegqRdSeC0ScBXtLtvz0mZ3HEy1993M3jZpSAS3HKp5tT5gjq6EOjzRKP?=
 =?us-ascii?Q?+Jqr8zIzjwM6EvkRMMJF0Cu0vQvPx/lV2huQHovwijsMB3WVilxKWoBtgeJr?=
 =?us-ascii?Q?TC8RzFG4YFA0Q4WgcgNnD/IF8l8C2RVQmlXxjkEmrATI0hqjSPUBa2694x2i?=
 =?us-ascii?Q?sgT537ZyTJS25RSZRlNzNaCkidgMsqmgyoPUtoKZHqOeO1MDEEBCV1d8Khl4?=
 =?us-ascii?Q?zfLv7BXNTJV+zoy1QwAQaubV/WKQxry14cC4sTTynjnKAHcTM+tZf/S3j4pm?=
 =?us-ascii?Q?hnFAdJnpkckC+NQ0bp/AHsZAcUgO6GUun1CzkBdKZxWd5vACZdSvH3Jj12R+?=
 =?us-ascii?Q?R9L2wPz9Y4x0VRJ5dldDFNHyMt0qrYzJKivCoWFQoI8tjUm+64k4lbMV/TYm?=
 =?us-ascii?Q?ZhDrtK2Qbdxc0pTC5xRIZspB/V8LRcEwxZRvYoPS+16L2lreyi5htUopCTry?=
 =?us-ascii?Q?ecvjwgEneo2QTUW5ZAlEr3HKjjs52unGDH/40vb7FLT9Wn1qfwlSmIAtANSY?=
 =?us-ascii?Q?qGBVJCaE+m45g7nP3uS1qBmU41c6WEQ7efErLxj/tQqZJOn2IT4fKpCkSvnI?=
 =?us-ascii?Q?FMcNDErdXDjy4j8PUZ5HbC8nsBGR1Jd5KxPibj4BeyZt8F0hq9RUIe5nFVgS?=
 =?us-ascii?Q?v9LRRfmhPiTzQwBITRa9Na4JT1TceQFv2X7QIwQdPq0FXOslN4fID5Mz7ymY?=
 =?us-ascii?Q?0Of7iY7yVuLWKDzaj8AL+u4kKylcUjQ=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a744c577-92c9-45da-c208-08df558f54e9
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:00.4309 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J1WK9FMItaLuoGrggrAEiSPWQxC4aad4x00eReNwpAtux8DCOE808autGeDSJ7TDZB7+VvvrD2Fb/d1dZjzwRm9Hzt3ktilMkM9yfldFNqE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB7505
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

NOR flash drivers in EDK2[1] and its forks[2] poll for write enable
(WEL) to be deasserted at the end of a SPI operation to indicate that
the operation has been completed. The m25p80 spec[3] indicates that real
hardware would desassert WEL at the end of page program and erase
operations.

The m25p80 model does not deassert WEL at the end of these operations.
Update the model to do so to match hardware behaviour.

[1] https://github.com/tianocore/edk2/tree/3c890c11dfdb
    MdeModulePkg/Bus/Spi/SpiNorFlashJedecSfdp/SpiNorFlash.c:987
[2] https://github.com/spacemit-com/edk2-platforms/tree/0b8b7182d8a2
    Silicon/Spacemit/Drivers/SpiNorFlashDxe/SpiNorFlash.c:532
[3] https://www.silentsystem.jp/download/M25P80.pdf

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Cc: qemu-stable@nongnu.org
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

(no changes since v1)

 hw/block/m25p80.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 92e67fdc5e0..962c5b35e7d 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -652,6 +652,8 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
     }
     memset(s->storage + offset, 0xff, len);
     flash_sync_area(s, offset, len);
+
+    s->write_enable = false;
 }
 
 static inline void flash_sync_dirty(Flash *s, int64_t newpage)
@@ -1602,6 +1604,10 @@ static int m25p80_cs(SSIPeripheral *ss, bool select)
         if (s->state == STATE_COLLECTING_VAR_LEN_DATA) {
             complete_collecting_data(s);
         }
+        /* Deassert WEL at the end of a non-AAI page program */
+        if (s->state == STATE_PAGE_PROGRAM && !s->aai_enable) {
+            s->write_enable = false;
+        }
         s->len = 0;
         s->pos = 0;
         s->state = STATE_IDLE;
-- 
2.53.0


