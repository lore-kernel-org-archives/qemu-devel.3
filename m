Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96848606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=g+TY1137
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsi1-0002j7-6n; Sat, 05 Dec 2026 11:34:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshk-0002d3-Mo; Sat, 05 Dec 2026 11:33:46 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshj-0005mp-3k; Sat, 05 Dec 2026 11:33:44 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y6pOKZEjWjSYMiItOvTFaWfcbcY3TwGszt9lE6EYHzcIi7YzjxR8MpdtbUYd/i8gwG5fwT6Gj3SM5ijO7q3GAT/u6qTs6eic6f/hk783QUWCpMvvg43Y/AZE9ACn4+ldbaDZsG4E4M0JsudkbEi+xnl+KcgI1SZkbgIKGb9UxFH08cChy6/1CGYqJqMmsY1FE/sLa+UKptZWz6qMTYOTUvaiZ8O6qWkMB0+L6GXuExDAQ+9+NLQXQ3KaeB1bU7o3s0cqt2d/Dpn7w0ZhOoSRl26YMKlIZ7cYiNiInO+7DQmFQXYFY3iOJa3YnCSmbrOYv7uNtoYnHsMYeY13MlVjtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k8VlFQBU90oXy5Z1FZnoIR3FwxgCkey2PAmsDyvJf5A=;
 b=WwLdHX76VRLjlqvtLO9/1OrsN92eHHQCyTzw2/gn1TvFxrSgJneh/kJFz9dEN5exsC9ycsLcpq6zHvufKNbtmtPH/4QUMcJkJ94MW40J6XMEzFD8x+j92tEN7A8nxPiDcN6d6Rexgf3rzph/kycpbkDw7vs+9VBaSLgfzuDj8Fv7bIU6s1o9BMEQuMiONTAw2pcmb0gvoYAIqDzLS2g5LHgDr/S3wz+jQBeP9gfqoUuDuerssKazlDzLian52LwYsol051yoccgvr5jHCfKBQXX51DMuzNX2v45bUZitH2u1evG43vEzqHG1DZFlSnPKq6hWEN5S0WCTtAkPv0yR5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k8VlFQBU90oXy5Z1FZnoIR3FwxgCkey2PAmsDyvJf5A=;
 b=g+TY1137pa88f4aC8+BpMGfhUXd0eVTjsgO2Drsl3ujcdUZGd9zehlAFsGnimrsCFVnnkPa1FSGVAuDq+NskEP/jUuMOjmsyBKY4XemjIHbRd31PLSTWkY5GNW/XQTUvF4hb9M+hk+z8jf0g2wYkO79Lks0w8QMKaujJMv8mzfU69hGDCMMiFGDQAm/XAVBydMtFXSlq23ete4xy+en5XgJP5bbzm0ZZyqu+D6L3JepyTqiF83fKqcfSGgyP0EQm6uQfgy87Izh6Fi4lOqzV6albo9uD+TBuTuFBPWySP9A5LPUqLn8WTuv0J0Uetf//rSji73AX885uJiufAQarww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYNPR02MB9518.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:35 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:35 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 08/10] tests/qtest: Exercise flash page-program wrapping
Date: Sun,  6 Dec 2026 00:32:57 +0800
Message-ID: <20261205163305.1623319-9-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYNPR02MB9518:EE_
X-MS-PublicTrafficType: Email
client-request-id: dddebce9-be86-4955-979b-6081937e46d9
request-id: 3800349c-ed34-4444-58a2-08df52ed8235
X-MS-Office365-Filtering-Correlation-Id: 3800349c-ed34-4444-58a2-08df52ed8235
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|41320700013|366016|18002099003|22082099003|6133799003|56012099006|261009223027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: l6neJVAcOLbaVgEhX/ah7uZG+7ibg14Dy4S/NvIQJ5M0voVO5SExc6dubll6QMOu/AW1ae0/i8MSzlxVIge63eV1Kl8pE/FsyuJMMw0wUKZsvKr6YztF5rt6eMnxpopZEhX8Xg0R22wEemafUy+hMPg2gwKtYX84BHnT0Q8wVQYm/uY/b7cYxElBGrPfr69dFt8q5VXeiEPLfwhY8YE4YJYJk5lIuqXN9/IKFZqT29pXyEbIcoeRqxshOwrlQ6PeTYrSyvLZB7hLtXUisER4mC+Lw9UTFLJwW8b7VoGZUA88ftx6xHhpXfjEMbCobx/1ZuFHxWuE9AualFE11w04x96DsPlgTbBQM3+T2eVTQbWTITdhzjCTSqSFNRDYPZl17SkR7zYUwSuVGF7PdqTNmByjUu6jYjLWxbtixAL1Ufiq2Wy9SnM6mpKPUDqAhYWwGqjYFc7CS4wSbfxhIdf3Fab9aq8pGjUmSiQtX06syZwyzXn7YTHZtNAb4rz3asjG0FKs55CFZbAzguf64M1NexEZJOHGsK0hV0TIM9jiQFjCvd1EogilSCbz0vblgxZ7YyZ1HyCqIjr2aRIDHj8G40+OIWcZAn66clVTgcGSWdKCpoRRuIgwuq1XVfVzGKNsBtSNbz/A43ngc9vYTp+y4+LUzOEJCJ7du8Rf6zHjkKU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(41320700013)(366016)(18002099003)(22082099003)(6133799003)(56012099006)(261009223027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yP5odleluHrFiznNEAVO7qQFUqNs/+H1tcoitqZcLjalalRW1Az9dHvjTDl7?=
 =?us-ascii?Q?CPpKDwAp1vSrCu78YkMgbTBgNiOiLjKMCBxvqoc/qd+REtLqJ6T8J56GnjRv?=
 =?us-ascii?Q?aAzfm5RJWyplXD+AwiCx30zD7YJV7Co6j6sXETYUq0gNT2a0NJ9Ey1lnpy7S?=
 =?us-ascii?Q?Oh+cpOxaUQwC+xGRGZMxo1194Qnn4SO214B6HsL0i2dKw3oGlZeJ0w4PVG8L?=
 =?us-ascii?Q?srhmJYf+D/xmAz0MqwpGlgl05XSoWDrlpBlfBvvItuB10JGK4cwjqPFhwmaV?=
 =?us-ascii?Q?kSPuGi88ZYJroeajRQ/sb/OylkmDgQtyaaB++bngTIDEMPaElt7MmW7s/Taw?=
 =?us-ascii?Q?PDJpAh9eLTyt1CTlZl+CRbz54hhhzZ3gIo2ZXTWcB+zqmSqnXhvyRo1an9Yn?=
 =?us-ascii?Q?1ttfio+cD2P9QKKilLS+FOL/anO1HdlOSw1svXIpMHs5JiOijb22q2kxRDRe?=
 =?us-ascii?Q?dOIfhtJWdlmFQy52cYZmIIPPXCf9Bl5Gg5jO/HPbBCmlVnYJj/hNHAoy1tKC?=
 =?us-ascii?Q?9nNJVRSLZ2tCkXDN+pXwfSv+WwHezE6cM5ds6EYtjdYjfufhXeFBCMJT8Xf2?=
 =?us-ascii?Q?l27SRL7XayfX9x2b5QJxqeO9y6hfxN0qMzZv6ecJPTIyjsJa1nPjlj+JbkBS?=
 =?us-ascii?Q?DK4Vu1x9MVlwGpj3mQ/p+3b6FuLAa2qzZYfirrSmOVmfdzcybR32hTmls0kC?=
 =?us-ascii?Q?vmFcg3/zBFdb291c8/Mnii8gWhFeMSBSZOgNeSglB33IAU7tku1A5UCRpQnW?=
 =?us-ascii?Q?aOkN5znBNJCrhKOgTqwchghPA7xrvDJV/wBJy5qJ6+DQb9yQkjINC1AgGKW2?=
 =?us-ascii?Q?iOJRF2Zic6UcpmMIzWjGBp+ep2raA1hg+pi8ZmBhnUelch4bcZ7IYVvZniBm?=
 =?us-ascii?Q?Rz/5YZOpPd4nck7JhaUp5sOX5UGPerXZ6IOLrXxJ5/kmuatSPSsZxIspQmD6?=
 =?us-ascii?Q?Z/gOleEFhebb7NQf7JWO+F1SOWWJcAsmhsL2B8t77A9KdvGsifu64nzwMBOk?=
 =?us-ascii?Q?LkwvlryU6Bb9U+FJR8byhlvm7E7wuk2434Wi+TfQd94iG1Z1Mu73hewKTJqy?=
 =?us-ascii?Q?ObXJ3KIQp426ZIxiATYh4vudqURsX2QWzY3DHbfGrOZSQ3V1i8C1kzMULdfD?=
 =?us-ascii?Q?4SxqWQMcmeobjnBLNXBz57pg7I78VWmEfwhwGGsCchmWbb04O6VF6Hby81Nm?=
 =?us-ascii?Q?BAvORzFSiW2O2YDjl8N+l+I7w/JCvPLbeqAcFLZEUzYfpO9NnZvaiyUf+Jlj?=
 =?us-ascii?Q?fBF06Gg+7NSkNwNezq4ntR3m01HaJ5k0f9vVHlATQhPmhOShxTq0Mp8ZAFGR?=
 =?us-ascii?Q?SDpcl4A2lkROhe9zVsYhb+neB1PwMzBA64yC/2zG6zIzbtTs2SXSbIwMOMTR?=
 =?us-ascii?Q?FBRp9eAxwOXs/jQsXHkUFpxi+a9/WH8S9C0Hh0g9V/NlHqSqxHcX4EQOesRV?=
 =?us-ascii?Q?s6cH4M9DpU1SI79t/5nUDF2IzaWPdLI7TaZpBeDOkQDBZQVUj7Z+TSHDeqps?=
 =?us-ascii?Q?8lbQLo7a595xfQP2UjXYYO22viveu+6NmEzc9aws3+bcg+IntpIbIUvQYfhc?=
 =?us-ascii?Q?pWdF1GDrIDVSlTcd44e3VKwslriwi3etwLRWux5vPQXx0WdhaaoNFLB0jPnE?=
 =?us-ascii?Q?5Vj5EPaGouh8rCvWOrbQnpM6nf8+YpxFNzlDESoD355NLc4bCh79HYVhwIml?=
 =?us-ascii?Q?lConVRIHC0pYNES9xIUpUpwMy3zvsGC9ftSesuTVcqQhqTsGOZTbOSLuEOHf?=
 =?us-ascii?Q?Oe8FAHkKV8ML0mgSv9FkeWOF6gjtQPo=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3800349c-ed34-4444-58a2-08df52ed8235
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:35.5914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rftG/Sn1i+cR7bCSHiUlE5Z+jII1YOWQl8xxfDe5awSWYWt0vb1nRVPvvGa2dvOwW8xsQwJRqecEK+pywo8DFlHiG7ukkAlWs4b5+dw9KCE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR02MB9518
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

Aligned writes do not detect a model that advances into the following
page instead of wrapping the program address within the selected page.

Start the existing 256-byte board tests at the final word of a page.
Add final-byte starts to the shared geometry tests, covering 64-byte
EEPROM pages, fixed 512-byte Spansion pages at 20 MiB, and both FS-S
configurations. Keep aligned writes and verify the following page and
the low-address alias used by the four-byte address tests.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 tests/qtest/aspeed-smc-utils.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index a8600884a48..13fcb99aea4 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -364,6 +364,7 @@ static void test_write_page(const AspeedSMCTestData *test_data,
 {
     uint32_t my_page_addr = test_data->page_addr;
     uint32_t some_page_addr = my_page_addr + FLASH_PAGE_SIZE;
+    uint32_t start_addr = my_page_addr + FLASH_PAGE_SIZE - 4;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -373,10 +374,11 @@ static void test_write_page(const AspeedSMCTestData *test_data,
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
     flash_writeb(test_data, 0, WREN);
     flash_writeb(test_data, 0, PP);
-    flash_writel(test_data, 0, make_be32(my_page_addr));
+    flash_writel(test_data, 0, make_be32(start_addr));
 
-    /* Fill the page with its own addresses */
-    for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+    /* Fill the page with its own addresses, wrapping at the page boundary */
+    flash_writel(test_data, 0, make_be32(start_addr));
+    for (i = 0; i < FLASH_PAGE_SIZE / 4 - 1; i++) {
         flash_writel(test_data, 0, make_be32(my_page_addr + i * 4));
     }
     spi_ctrl_stop_user(test_data);
@@ -412,7 +414,7 @@ static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len)
 {
-    uint32_t offsets[] = { 0 };
+    uint32_t offsets[] = { 0, page_size - 1 };
 
     spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
     if (addr_len == 4) {
-- 
2.53.0


