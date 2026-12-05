Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E908F606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=hJ7fy0YR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZshu-0002fN-6L; Sat, 05 Dec 2026 11:33:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshi-0002cH-Fk; Sat, 05 Dec 2026 11:33:42 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshe-0004Lx-OP; Sat, 05 Dec 2026 11:33:41 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzj5ABm6tZn803au+idfIgI/U4mXT2I2EZuiygFNcI++wsVXN8MEt3a2C6r9IDuo0JdWn8sg/TZchNCU20qUM7a0ce6wzK1EKvTQWQu4rEns/BOxzJwaYWufwrG65xStgiQ8Rbeihb7Bl6zXW8GVqGQswv04IfnziYYObmA6O6WWGI7fV6UstcNp+/rBoC0cFUX7YjECiEZyn3ZxbTf6WWEnNiuMcRi1lqTspJ8Jvh2z8aXAl4Doh8TWbZ8N0yIYtjKuerfrYWQZl/KnLcg2ypkqBDnZsRj0ewKVv6Lkd2Kuzv4/NQIEifjFQ4Ve+ir/1JDP5bpO/EYBpjRpgpN/bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2bnq46pUmAW1cVzsR4od2msALuWU3KaxbA+1qY3FOeI=;
 b=qouqr1ka6174Q+16Y4PeKc9aMhkKBWiOf6PCiYizisChrGb7/dWFZahF8/2VbDuM9k5bkLHXe3pbAEM7dctGiynYzBkvPFGhobPWeGiyNDpCw8erINiuCGNmLZnzyxTanjeEN+6/qKCwXsijCviaNBUQx1NmX+1B7AIrxyE8zR7gHdO+5dpUJOwYcnWHywKdI3alWv9ziEeeFSV1Yd/2UM0ixoQfIJDJRxOqDk5xBp6e7J8O3iKwTQXlaR/f1yM7Z8BNc56K6iVvbSyPvNb117/DrttgbJZkpbbcTse0vH+fYwzK9Vu7rxliYH36d0NWApZIY6ftGmlSdw2y8B1mNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2bnq46pUmAW1cVzsR4od2msALuWU3KaxbA+1qY3FOeI=;
 b=hJ7fy0YRbaImcmxWJ3lqBNUZ9ZVHNPqLDzOktqwrXhykgFcFuJHsrBwA0FUJailVmD8cTjeYdfzR8LqBOKuf4pcawrHMDzt8cjM+rE2fS9RocKLcnscB68QALSnLCmar38f96Kxxjo7MHKJi9GWcSSZx0x4yOcojTgGzPv7A6JM+E7SxdxDG/iKJa4+EGgHy8cIapHGq5JqwcOZTwv0PoXHXQRL6kJhaUZGfPizk+kl41fuyLa5QzrL9f9UACPpKaO8wRrzCrsy20I+Fe1HJDBsp4ecegrAtzGFM0EnHN97rrIsszLJt5bj/nZl7ArjJgeiX3g3pn/U9rwagNCVjew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI2PR02MB6072.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:30 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:30 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 05/10] tests/qtest: Cover m25p80 programming geometries
Date: Sun,  6 Dec 2026 00:32:54 +0800
Message-ID: <20261205163305.1623319-6-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI2PR02MB6072:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c780aea-8b50-4815-8231-8d77d7a15df2
request-id: c7161ab0-c552-4b8c-791f-08df52ed7f06
X-MS-Office365-Filtering-Correlation-Id: c7161ab0-c552-4b8c-791f-08df52ed7f06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|7416014|23010399003|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261022075727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: q7gdvbvmt7ZrM4VhMMQiQu0vsJ7G+9e9ROH+9ayjDotAmgNrEnSNflVLIZqI+1GgAV85Prr+KnPt2VgIduHTTbKrCAdhxQ22t7Z+HknXD2l90gg3wyBKUxMlkpwNr4vwLnAR91+XQaJ8KCXJQQC9g2sqstSA51DWWQRZu88VLZA6NdQ+8Q5BS8vXLamkkLVMWA/VUQmiCtqtG8MMW0rI6jakyAN54M6/VGZnqnwCSEiJIwp64/KBfObXQuczpTS+SLErc/LyqzAOcNtxagu9DLmZd1ARn+BLRgBpmyz6qgpzMCjGoCOUYGIxPMTZPXIOrU1Vu+sgHktYVn7aDLIlWr4cyPvUA2itQZncNvBwwBz9fwbCkGMjCP6kIQcelwgng723fRjSp6JE2K8TBJIEmVxbWaI7sWS46bKNJ+4yh582FHyeOM4CbCPx0DcNyQDRXjqPiXrj8ElLlZ/ZKd149x4bGyl6AQ3Z6PZkoGfJ9HIndq2XCAf+ZJ+t+f1Ydnv8bc1H9AnRcUHkXSCG2pGduHcqzf55wCi92aN6v0+Vo/RojkWuxrZ6SCg39HLAogZA4je8oujf1uu4lj55bPtMfStdBpKUpI01C9IR+j0BWYnAwmD8Nc2V6cPZhhiMd+TvgOWK+660/K6xNRKo8LFQ7mqiY8PxhUHwDd+nvL9Gsh0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RZc7jxvzJC+TnuHp7xcsddPLPyYpeOeTKnXk7mjn6FdRNSB32R0Y9Wo9tFev?=
 =?us-ascii?Q?C9oNZ/ldGbqxZXRSKcGOoIA6QjirkoklMGM4zHr4k0AdOAWdnsZouMoQDo+Q?=
 =?us-ascii?Q?5pLOzLVJRlpABEps1XVwH2UJSJiNgqgNq9FECen32qqTa1RLqXh6fEqHkORj?=
 =?us-ascii?Q?wtYgB/4E3QKyzEvM6ynqxzubrO8XiXUyzPSD50XXNVdmTPhazyVT+PRyh2mi?=
 =?us-ascii?Q?BbLtYLQp5I3Q/ii4UPcerqo9B2Rcd5DHSuBxTXL+Tq0WjqGTzeT5I3euSJbn?=
 =?us-ascii?Q?WBGUIR6R76t65ZYrq8/I3bgT/IbQs1edC+LCbtnyIWeh5VOpJyYZPhgEH56Y?=
 =?us-ascii?Q?jwZyhd4ytHdqePi5qU2ee4sczP8yewvpz/mOhtIfTVdQRXDHeyphpCZXO3bA?=
 =?us-ascii?Q?qL4IRxb3gCic2hG10fWlYmaAx/fbFMiRj3sCa2TuaJO+WUu/AdtsPf1ZzgxL?=
 =?us-ascii?Q?rmRrBzdZ1K4fyVWpvojGt56BBrFpll8lWV8Z3SREjVhZfmEjcv4FKUIb0fdw?=
 =?us-ascii?Q?p5TKWwaAlvbt4oo7AJW3AMf/wXRLhMFpZj4aKkL4HGXZtzQgk5O7sUnJkqbK?=
 =?us-ascii?Q?BBkhT0sRvgsJZWZ8bxJZckNJwBkue9ao593nSiMKafn0+abq7lNQebjnqVz+?=
 =?us-ascii?Q?DMAWVEh5dXfjAO4JN5kV66YkKQcpaNWV2NPwIHSTtRS/TKXda9XhBQHehvYa?=
 =?us-ascii?Q?LoMOoS6ernspp1DJ5JiMjFgZObwQv8/W6hpEDj1SuvsyB6eIdgm8F+2BAwIz?=
 =?us-ascii?Q?ZzQcU5xGe0U5wSws0rzYMpIz44ZtcYs1d6taCTCi8qUeF8CMufSQgxNZ3PAY?=
 =?us-ascii?Q?x8+a/NnI+aJk0EadqQ7BxFJHLNd22leI8cGNLYi2dYQolt2FlDYdz87eSDru?=
 =?us-ascii?Q?uw7wYHLxmA8QSoTMm+wC4s5peAj9SE4D7vkG5Bf/B5TqHkoKCmT4DWIEqguz?=
 =?us-ascii?Q?slNKQq8XHkWuZSW0OmnNjOOBHNQGafDW+xB5hWycJ5n34ddaUPZA3MWAzOLa?=
 =?us-ascii?Q?AWUuEnFbpml0X6HOJyzKBRyGRdrPR93hrYLa6wyMzurtmVIgJhz5EF6yS2j/?=
 =?us-ascii?Q?DVsYxFWxc8MlH8kfKzXgTLCmOUx3M8/w04+SAtyZ+NaQDEWZ+OA35ZEWzaXi?=
 =?us-ascii?Q?7T+Q9uqU6c0lyhb2Of+VGYVGP4RMkZOeJW5CsnoS8xEAvHkpmXx5Q/NRU7Vt?=
 =?us-ascii?Q?vWvYsL3PNMjgW37UFJdr17WUNN3gbCe1YXejPaJIURim9zWCTb9RdDOSCwZZ?=
 =?us-ascii?Q?mSRlVzLJIPv933WuiZxJmq+Sj00m+Fyw5QD3k9K5I+D3VURrlPgy9ftjXCg7?=
 =?us-ascii?Q?9YGJ75XSgTTu7QpZ5D8VigOEAU93HxfkhnPmMtPdcufaYd0G1r+EEiQUP7kK?=
 =?us-ascii?Q?zNTbhiaN73SvHgRIhnw84oBCzCGGuB9Std8AlFOTWtFvsvss4gdTgQ5XK6ik?=
 =?us-ascii?Q?gUD9GgvS9klmKXG1O9gUhbSgOlRf/qH8YLZweIiSY0P/d7k7kNXc6bL9CWsn?=
 =?us-ascii?Q?L8eI1SNbDvdkSVs9kPe0Xd42JHSYa/SwnRBqrOCjiKt4TZiWqSTjaKsTFJR2?=
 =?us-ascii?Q?eviOI7HvePLvb89DBWuvL2Cje0vQBAFpwkb2L+SsG6Aj1CEyujZw8mL1QG5v?=
 =?us-ascii?Q?lGGIwpSNSjulGh12fEeTd8O57mmeTBrnJAvcuNpNDRFjHunT85RBpYSrcWxE?=
 =?us-ascii?Q?ULM81o3Y/8Gedq41zlGqJEuWnyTaJb0oOjnUieC/6CWYnDTRLAebvUPl5D5w?=
 =?us-ascii?Q?dtTOf6DcfpwJphEQad62uxY+cXJNcGU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7161ab0-c552-4b8c-791f-08df52ed7f06
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:30.2893 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Y/Le+DHkPzu0D+WpWxk7qRbm1cRf7zwiatW5UFnjULs4hXs4NtrkKB9nHCljAu7zQ+EDVAwXvB37UlmNrP6SjGXn7cuR+/8csO5yFY7i/I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR02MB6072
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

The board tests exercise 256-byte NOR pages but leave other programming
geometries and Byte Program commands uncovered.

Add a common flash fixture with representative cases for a 64-byte
EEPROM, a fixed 512-byte Spansion part, Atmel and SST byte-program
devices, and both FS-S page configurations. Check aligned writes and
the untouched following page. Exercise s25fl512s at 20 MiB with
four-byte addresses, and check its 24-bit alias for unintended writes.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 tests/qtest/aspeed-smc-utils.h |  2 ++
 tests/qtest/aspeed-smc-utils.c | 66 ++++++++++++++++++++++++++++++++++
 tests/qtest/aspeed_smc-test.c  | 49 +++++++++++++++++++++++++
 3 files changed, 117 insertions(+)

diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
index e4f538e5794..b61cf8ec56e 100644
--- a/tests/qtest/aspeed-smc-utils.h
+++ b/tests/qtest/aspeed-smc-utils.h
@@ -76,6 +76,8 @@ void aspeed_smc_test_read_jedec(const void *data);
 void aspeed_smc_test_erase_sector(const void *data);
 void aspeed_smc_test_erase_all(const void *data);
 void aspeed_smc_test_write_page(const void *data);
+void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
+                                 uint32_t page_size, unsigned int addr_len);
 void aspeed_smc_test_read_page_mem(const void *data);
 void aspeed_smc_test_write_page_mem(const void *data);
 void aspeed_smc_test_read_status_reg(const void *data);
diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 146332240d6..b71b1843f92 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -401,6 +401,72 @@ void aspeed_smc_test_write_page(const void *data)
     test_write_page(data, read_page);
 }
 
+static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
+                             unsigned int addr_len)
+{
+    for (int i = addr_len - 1; i >= 0; i--) {
+        flash_writeb(data, 0, addr >> (i * 8));
+    }
+}
+
+void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
+                                 uint32_t page_size, unsigned int addr_len)
+{
+    uint32_t offsets[] = { 0 };
+
+    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
+    if (addr_len == 4) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, EN_4BYTE_ADDR);
+        spi_ctrl_stop_user(data);
+    }
+
+    for (int test = 0; test < ARRAY_SIZE(offsets); test++) {
+        uint32_t addr = data->page_addr + test * page_size * 3;
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, WREN);
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, PP);
+        flash_write_addr(data, addr + offsets[test], addr_len);
+        for (uint32_t i = 0; i < page_size; i++) {
+            uint32_t offset = (offsets[test] + i) % page_size;
+
+            flash_writeb(data, 0, 0xa5 ^ offset);
+        }
+        if (page_size == 1) {
+            /* Extra bytes must not modify the byte or its neighbours */
+            flash_writeb(data, 0, 0);
+            flash_writeb(data, 0, 0);
+        }
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, READ);
+        flash_write_addr(data, addr, addr_len);
+        for (uint32_t i = 0; i < page_size; i++) {
+            g_assert_cmphex(flash_readb(data, 0), ==, (uint8_t)(0xa5 ^ i));
+        }
+        for (uint32_t i = 0; i < page_size; i++) {
+            g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
+        }
+        spi_ctrl_stop_user(data);
+
+        if (addr_len == 4 && addr >= 0x1000000) {
+            /* Catch truncation to a 24-bit address */
+            spi_ctrl_start_user(data);
+            flash_writeb(data, 0, READ);
+            flash_write_addr(data, addr & 0xffffff, addr_len);
+            for (uint32_t i = 0; i < page_size; i++) {
+                g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
+            }
+            spi_ctrl_stop_user(data);
+        }
+    }
+}
+
 static void test_read_page_mem(const AspeedSMCTestData *test_data,
                                read_page_mem_fn reader)
 {
diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
index 34010e283f2..b5ba981440a 100644
--- a/tests/qtest/aspeed_smc-test.c
+++ b/tests/qtest/aspeed_smc-test.c
@@ -296,8 +296,49 @@ static void test_ast1040_evb(AspeedSMCTestData *data)
                         data, aspeed_smc_test_write_page_qor);
 }
 
+static void init_flash(AspeedSMCTestData *data, const char *model,
+                       uint32_t page_addr, const char *options)
+{
+    *data = (AspeedSMCTestData) {
+        .flash_base = 0x20000000,
+        .spi_base = 0x1E620000,
+        .page_addr = page_addr,
+    };
+    data->s = qtest_initf("-machine ast2500-evb,fmc-model=%s %s", model,
+                         options ?: "");
+}
+
+typedef struct FlashPageTestData {
+    const char *model;
+    uint32_t page_size;
+    unsigned int addr_len;
+    uint32_t page_addr;
+    const char *options;
+} FlashPageTestData;
+
+static void test_flash_page_program(const void *opaque)
+{
+    const FlashPageTestData *test = opaque;
+    AspeedSMCTestData data;
+
+    init_flash(&data, test->model, test->page_addr, test->options);
+    aspeed_smc_test_page_program(&data, test->page_size, test->addr_len);
+    qtest_quit(data.s);
+}
+
 int main(int argc, char **argv)
 {
+    static const FlashPageTestData page_program_models[] = {
+        /* Exercise four-byte addressing at 20 MiB */
+        { "s25fl512s", 512, 4, 0x1400000, NULL },
+        { "at25128a-nonjedec", 64, 2, 0x1000, NULL },
+        { "at26f004", 1, 3, 0x1000, NULL },
+        { "sst25vf040b", 1, 3, 0x1000, NULL },
+        { "s25fs512s", 256, 3, 0x1000,
+          "-global s25fs512s.spansion-cr3nv=0x2" },
+        { "s25fs512s", 512, 3, 0x1000,
+          "-global s25fs512s.spansion-cr3nv=0x12" },
+    };
     AspeedSMCTestData palmetto_data;
     AspeedSMCTestData ast2500_evb_data;
     AspeedSMCTestData ast2600_evb_data;
@@ -312,6 +353,14 @@ int main(int argc, char **argv)
     test_ast2600_evb(&ast2600_evb_data);
     test_ast1030_evb(&ast1030_evb_data);
     test_ast1040_evb(&ast1040_evb_data);
+
+    for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
+        const FlashPageTestData *test = &page_program_models[i];
+        g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
+                                               test->model, test->page_size);
+
+        qtest_add_data_func(path, test, test_flash_page_program);
+    }
     ret = g_test_run();
 
     qtest_quit(palmetto_data.s);
-- 
2.53.0


