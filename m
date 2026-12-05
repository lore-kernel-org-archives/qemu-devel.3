Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9EE606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=hIiUp8hh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsht-0002ep-Cd; Sat, 05 Dec 2026 11:33:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshf-0002bF-S4; Sat, 05 Dec 2026 11:33:40 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshe-0004lM-54; Sat, 05 Dec 2026 11:33:39 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFiue0qub9PYADvm8pgq7yFHogmUWbcji8cURgBpUx/J/VI4aPeZ1KTpwH2k+9v4k82Cw/h+0o0aogLK3jlY50DiUmsfANtGVIcaNGtdPSQDN1lhLjIqnVk/Hl2SfZIYAu6kG/0T6a14O6A2TE4Hl8DLH7Zbyo6HQjkP3TTWQ1f1YpOy1/dPMtJk7LzcKV6nJNcmz50aQTaq+iariaAZtoj2SqCLnATTT8XfUtkrQv0R9MjN67CyuV8idKTXaKbVXYyDHpm4OZVe4ESaMCCwurnkXbjnAP1CY0b7IdKO/eJY4GB4DqZfktsDmJAM29dnsozy8aEAdrDnGITMS24o6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sN2HoYPP8KcUjUqpnPMn934Pb3qsodE15OsslqfuFJw=;
 b=Dcj6fZICaSUbLONGvISFA0v/oThpwETRDZUe/MmMn8+I6zbAcG7i4jOWuDNrVEi6F+4l9XV1HnfzQ2ngyFSW5ZrSGt4yLrKcwjHKtaoT/qZsPiNQtbdN/Xqn2yUcyOg/AdJwAZA55iYv/AzFuUqncQg3XXdLLwsE9pN2MApXmadg1AxZnyty2xzRiqHZVjHckzLwCv+fcWbgHwnMBvPHL5VXjc6SyV4vQMXdtvm01Cr2EYv/+zzjxViXgInTbtORI3NsDH5Hk6TDevWUTOIpDWE2GSrEH8zMhAb9spiAXI+etYia+N/bDv7uwMxr7rQgDPW9pV/AscneMli/kiUB8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sN2HoYPP8KcUjUqpnPMn934Pb3qsodE15OsslqfuFJw=;
 b=hIiUp8hhpGYmOT6boKs3+p8vzyocWey7o9484r5KY44iZv2Q6UV4cFW48GcFQFqDvfmtePOFSQVd9hu2kPr06iiO07K6327g9JkOUrrmMiAVj8zHe4rTcUgqJH4a91Nq+xGr60oR2Gt3tzCGOlWe3X6AX/d2Wxuvojme67/qwKceZfbyz8HjuHUD5HiF1AoIwEPPGSXDxUNeTSEMMX6LA7J0/MnPdD7mYt29lyAjgzUo3IEhULSD0g5kyogiAmsnzgoYb+qmLTa9OU6xCuOJqMPv+XuNZPnGLLVv+mKNYzJ7D5JvwzSjDCSvestZHbgYtw5Sq9vRcZpYinb7zlBH4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by PS1PPFF2E6AB00E.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:32 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:32 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 06/10] tests/qtest: Cover SST AAI word programming
Date: Sun,  6 Dec 2026 00:32:55 +0800
Message-ID: <20261205163305.1623319-7-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|PS1PPFF2E6AB00E:EE_
X-MS-PublicTrafficType: Email
client-request-id: 875df688-6fcb-4086-b369-3f6c90ca677e
request-id: 18f327f8-0ac1-4f44-d29b-08df52ed8036
X-MS-Office365-Filtering-Correlation-Id: 18f327f8-0ac1-4f44-d29b-08df52ed8036
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|261022113327099003|10067099003|261026140227099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261021123027099003|22082099003|18002099003|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info: IJJyYW9eI3MlJbGBv3U2e3kSHR0OeISxFR8wk2S42ts/0pebX68L+aci/4SDZzKJfLY8Efb4RmSEy71vmnUPknLltVc0z60WTOe5sJ1zrXEj+3FCTyL3jDHYvjAUQm4jx4WzsFzA5t8mm3Z2+MOv1SCkIQKfZs1j/Cjv/pvlbRUH7fUNtyq4LaW68+Jw5fpF18R6rdZlfUMPKoREmMGLiUvyTdSbjUktimUWsBJbQaWYkuuAAhy/kmV/eLUlDr1y35Um+VacB2a+/yQndmtiTKrD1W+7XDGZBiggImRpy7K+MWKFuGUcgRDXaIdoDBaHKGMmxi6rztxQa0Ev7e21dPaJQBw9H54au/jCzPROCEAjqmpfhro5+7FsAPaiqCOsLlnYFr39ogmxVt8W0ryvrfK9iR4oPtE4zWb9Cmj2RagMWQSaFjqKEJu7ro9JszjIDchmWgyXxGv0VKXuq1mDQt8vbRSvLZ8WyFnMT97ueuR9N+xta4/d0YalmB0ZCsXor0Tt+PV/2IXuDmtDTn6Vdm5gK6mRxspVOs/M4Ti/lRcM20UhwjqcxcJ3kpc4Vzjw2XgMItFhu587aU3aFnBBpy9fEIt2RAS54NQ001aj7nrZhdTyBAaRFFNqOyyAs/eVXtEjQ7nvB+g+XujTJA5JvvzK6xCPvlIu5xZs3pOyXI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(261022113327099003)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261021123027099003)(22082099003)(18002099003)(6133799003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?K3HIUi6F4oj1PHIU38X4lULNe+zt8ZtKaEbEvmebi+FrHPN7DU6fn7b6ap6u?=
 =?us-ascii?Q?ECD76lTjt9HRQ86/zFnbqJtHQQGNkfdgXmd1I1pfjuM8wbJjx7fOVB5Cip4K?=
 =?us-ascii?Q?XlwIFkADekaP0YDvU74g4EZ+5Ft9nK/U7EcyxPpWk//9vEgHa05nybs6BNrM?=
 =?us-ascii?Q?8rOBgU57g576UlQ2g3LHgP+QZQTcKlFGtG4LQ55cxv6S2Rc5IlFFZiXcwHRC?=
 =?us-ascii?Q?14jDePt0zlcHPazlwH450aRMvQXSzCVSqM5XoC6sW/Gozthwx7YRQrc7im++?=
 =?us-ascii?Q?HFVnYoAmPItxspYChD4CEW5+fo3kXjSEI1wMqmVyvyCwXxL3Z4prGdcrcbVX?=
 =?us-ascii?Q?p62Zw40QEJcXMJ8xLNoi4DJm8ux1XHm1lNGDx+4/TnGTGoHiuVFcWjXdwkVE?=
 =?us-ascii?Q?mBIXslDSQgED0N0Rep/PrMd+Zy3VYIrAIFm0s61WdGPYgHEJ3Lfd6RdvQSck?=
 =?us-ascii?Q?CVtgs/RZBFx7xxnpzxyHT/FGtOCFE06dmC6OekF16/gYd9BLp/x+LW+C81Pj?=
 =?us-ascii?Q?6lwQGMVjJ7A6coTQtuu04b0YYpj9ehpiKHEM9ymDebm0j5BM0xzKdpq2mR8N?=
 =?us-ascii?Q?+vl+KWvuppoRj99qEpWV0aLV1aMMmvnHR/pjtR5TXgbXFXGI+UZF6rnE8+F/?=
 =?us-ascii?Q?h8tqkCE7DOPgnzLXhInYazXI9vDlzD1thb56GL497xX//RLNGtSBYWEE1KSp?=
 =?us-ascii?Q?pw+VJG/j4AR4LGTIOMPoR7Es/qdOfjDtTWUNyY64GLnCpNGGQNHRoPz1EhYu?=
 =?us-ascii?Q?+/Q86VMluoUzS6e3n8s2YjWdhRHHm1tzkP55ukqsBY2YvvOyf47K5PjOGiTn?=
 =?us-ascii?Q?LQtpP8UuwAKnU4b1nWP3MrLruP1i4kMCxuMx6wfIVrVZqY0/utZm+53JEqBD?=
 =?us-ascii?Q?USbfSLsUOJLFqbOrgNR1icYhVrwvuYOkgtl4GYpbblwEnDVTORfW2yRupaxF?=
 =?us-ascii?Q?G1BysTJVYOfMuWSze2DUXO9AidKcZyGVtFMRotN+yivuZFHl5+cgQ/gQ/NJy?=
 =?us-ascii?Q?2mCG44F4FwMRHDoOD/eDEM6hL7OFhreDCV/vKi6y76Br7Cz0kXJuCTVSP2dC?=
 =?us-ascii?Q?qnUGeVDSgKHxVlrXHH+/V82uwzm+yfo87IpF/v8iTSEX9OaCGTWbQCBSU3l8?=
 =?us-ascii?Q?5RwjCIBFWf3nEJ1pEWC+u/i59nJyBfP8c0xHrOKSqsuYQv0T/XaOl9j+0z8S?=
 =?us-ascii?Q?ctAukjzRjpASGlfzUGPto4XG800LXcJziW322OdCbKDZTOmboNIH3dBEfUWZ?=
 =?us-ascii?Q?/haJVWWKJAuVt721SGitp0HQ44f0gJXiAencLFtNNfRs1V3DSDBolh8iR+Z5?=
 =?us-ascii?Q?70Wsh95/w3oCfnUaJ3Cg5obkMZkw/0Wzhhg8pYD8TKYFkeMVkZRsv6Z7MZ9F?=
 =?us-ascii?Q?pGJB45VCMcCoJJnoJx+IUs20A2AI76ig/ccn0wqAry6SkA8fxyUKkU10aIyq?=
 =?us-ascii?Q?+lcfgGnvBNELNp1O2eK+Q1HPOagXCeq2a0TWr66JPLSVXxV2KtC96kZIGzvV?=
 =?us-ascii?Q?hFdDSQBJrt4iZB+AI2LC7j3pwEHp6Z886o6fWBAXcEDyi38e4PQMxd1A4j5o?=
 =?us-ascii?Q?iVHvJxzCNJDQp6qqzxKmn3PAMyHGAoBSs8qImgRSNPL2x9PLWTo5LsSUopU+?=
 =?us-ascii?Q?/WmaC6WKW1eDzV0wtH+ABes+x14v+HKXDZcEV8jEbAJuIPGKAD7TH3myc/xl?=
 =?us-ascii?Q?P+A8xgOxhrMhrqBtmFiXj2hTzVTACQT4IXtG1IOL9MR1nEJLDNMiw8a4JuOP?=
 =?us-ascii?Q?v8dMruli66QCQ/mm/RXsi+E5DubrTHA=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18f327f8-0ac1-4f44-d29b-08df52ed8036
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:32.2706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJlClqTE3hufq6AEk4CG+L4+NPY32tvjz5ykMePsv0SxexfX67NcQ/f851yGAIEM2OToyUeUGuWMvDt8ou4+sEWOT0IY3oRRPRnQGwOqc2o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPFF2E6AB00E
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

AAI programs a word at a time and retains the next address between
transactions. Changes to ordinary page or byte programming must not
alter this sequential behaviour.

Add a standalone case for sst25vf040b. Program two consecutive words
across a 256-byte boundary, exit AAI mode, and verify the data and
adjacent bytes.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 tests/qtest/aspeed-smc-utils.h |  2 ++
 tests/qtest/aspeed-smc-utils.c | 35 ++++++++++++++++++++++++++++++++++
 tests/qtest/aspeed_smc-test.c  | 10 ++++++++++
 3 files changed, 47 insertions(+)

diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
index b61cf8ec56e..4897aa0aa39 100644
--- a/tests/qtest/aspeed-smc-utils.h
+++ b/tests/qtest/aspeed-smc-utils.h
@@ -49,6 +49,7 @@ enum {
     DOR = 0x3b,
     QOR = 0x6b,
     PP = 0x02,
+    AAI_WP = 0xad,
     WRSR = 0x1,
     WREN = 0x6,
     SRWD = 0x80,
@@ -78,6 +79,7 @@ void aspeed_smc_test_erase_all(const void *data);
 void aspeed_smc_test_write_page(const void *data);
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len);
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data);
 void aspeed_smc_test_read_page_mem(const void *data);
 void aspeed_smc_test_write_page_mem(const void *data);
 void aspeed_smc_test_read_status_reg(const void *data);
diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index b71b1843f92..a8600884a48 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -467,6 +467,41 @@ void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
     }
 }
 
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data)
+{
+    const uint8_t expected[] = { 0xff, 0x12, 0x34, 0x56, 0x78, 0xff };
+    uint32_t addr = data->page_addr + 0xfe;
+
+    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WREN);
+    spi_ctrl_stop_user(data);
+
+    for (int word = 0; word < 2; word++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, AAI_WP);
+        if (word == 0) {
+            flash_write_addr(data, addr, 3);
+        }
+        flash_writeb(data, 0, expected[1 + word * 2]);
+        flash_writeb(data, 0, expected[2 + word * 2]);
+        spi_ctrl_stop_user(data);
+    }
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WRDI);
+    spi_ctrl_stop_user(data);
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, READ);
+    flash_write_addr(data, addr - 1, 3);
+    for (int i = 0; i < ARRAY_SIZE(expected); i++) {
+        g_assert_cmphex(flash_readb(data, 0), ==, expected[i]);
+    }
+    spi_ctrl_stop_user(data);
+}
+
 static void test_read_page_mem(const AspeedSMCTestData *test_data,
                                read_page_mem_fn reader)
 {
diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
index b5ba981440a..22ae7128b28 100644
--- a/tests/qtest/aspeed_smc-test.c
+++ b/tests/qtest/aspeed_smc-test.c
@@ -308,6 +308,15 @@ static void init_flash(AspeedSMCTestData *data, const char *model,
                          options ?: "");
 }
 
+static void test_flash_aai(void)
+{
+    AspeedSMCTestData data;
+
+    init_flash(&data, "sst25vf040b", 0x1000, NULL);
+    aspeed_smc_test_aai_program(&data);
+    qtest_quit(data.s);
+}
+
 typedef struct FlashPageTestData {
     const char *model;
     uint32_t page_size;
@@ -354,6 +363,7 @@ int main(int argc, char **argv)
     test_ast1030_evb(&ast1030_evb_data);
     test_ast1040_evb(&ast1040_evb_data);
 
+    qtest_add_func("/m25p80/sst25vf040b/aai", test_flash_aai);
     for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
         const FlashPageTestData *test = &page_program_models[i];
         g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
-- 
2.53.0


