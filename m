Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE532606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=sELXpJYJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsi2-0002kN-3N; Sat, 05 Dec 2026 11:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshm-0002dC-0X; Sat, 05 Dec 2026 11:33:46 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshk-000602-1x; Sat, 05 Dec 2026 11:33:45 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DAc7KBe/IltCMYoyB8JhVPz0gTfFPOnmJGQWUuZDA5Pn7X69I+Uqlkbwe+cVd7KLH+oy6skfJPa06iZIcOXYsU49nX/h2CjDmrFQ2320U5VCZ57ESuewZ97d/34H+uXB0fKqmdGT2HBy+4ozmPkO7rJvzOLw+LIpJ34lQ6EMafutm4EWtieOzpv+4PxYgj0umwkgd2zwMFa4VFf5cDr0TA/tZV56DQKz4YvNDOlxKAK910p+vIs9FDYcw5B7VyS/b3XMS+I5EiXuwd6HgRksVHOL4+wBOhr8fs+3cE+HRBjbcyXJf6vHcBV50sL2FT/3gtfZ6OZHrQAp0yU1NI3W/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=suGGhVrjOhPAwny3rm+pzMW4L3+iY50/pD9MdK72tv4=;
 b=U1mVg+zyg6DazC4QouIL33t5424nJUxoOXIc2K1F1DmmEdSPaiIzexGS9eC2YtRzy46NRe7oAOy/PtVeaPhT0Mo49OUGiV+Yy58+C7LqO2y5gXW45mj2Fp0LRRJoKixXVSYqydZ80MNKXFpFOSFr8dGQtCmA/nCOrmTN3qpltzd2kc65ScJvGWvKYVPTxEQ8RaB+7Kfdc5LPwPxpSpWUyLduKGys6hY5xlqkjy3CJO8zdmwSJaYplsmTxuUzi7Q50Si0bnb0ulq0CzQ618sEZnDjnJEPOXXc6ke6JnIMMvGRG6kU//dQG7nvEZPCig5QX6BuLFVFqgAAxW453ny1JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=suGGhVrjOhPAwny3rm+pzMW4L3+iY50/pD9MdK72tv4=;
 b=sELXpJYJIEiSeJJXaIW7TgM+mHtqXoO+gTvPiBi7+UEDo600aSIvLgpsyX+BWIwvXOzZCMDVtndeVURg7mYnvRyNuwY/OPMvmjNiqirZMo4iMzjpEjxFLav0cX5dwZT5C25jRDqNuGZpHePFOxlKsl2zV2GmlkF9GYUFdHuKEWU/e6xnQIgm769MipBQeonn6QomLfeBSUe99oTCWau97apQpW9APw0KT6ztJRLObZetl1HI/QYZw90x0dWdMHoG5XqEasTxBwYwlAB4tml3HqUSAHUZVdaALcyAU924rszc//Y6miuGoyqceobWX1lWjTQ4tA560Q0zMgg+8kmF4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYZPR02MB6406.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:39 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:38 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 10/10] tests/qtest: Check unaligned flash sector erases
Date: Sun,  6 Dec 2026 00:32:59 +0800
Message-ID: <20261205163305.1623319-11-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYZPR02MB6406:EE_
X-MS-PublicTrafficType: Email
client-request-id: af8fb366-6e6a-4eda-b611-8f1ab522b457
request-id: f0520dfd-4c86-431b-7afe-08df52ed842c
X-MS-Office365-Filtering-Correlation-Id: f0520dfd-4c86-431b-7afe-08df52ed842c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: mXGm4e+4Ysw0/yl/e9QzgRE1TNY1/7YPc3OwYiBworxbGNAjOWka6inR3TeGTtcfUoreAA+qb5AK8CLROL2WmnrBJ/YeI65QwNbbOI7UBgUOvSUuK7VP6UIrIPb/6B3n0Y5ly753KcfC4CHRDGexL7mmKKuHby8f9rLOndMRNdtLL0q/t6RnZAeftfdNxVHuyHVKuCH54mHREkD6Sjw7ZBsgnSAUMEylxGgeMhsHi96RswpEDBQweUD19M20phYHPxt6UniwAwvkXAcxsVPFzamkoSPUaLCdsc5ybyQq3XjZJGuvTG6UCf8LD1PTRzBBAsrIzq2TLZlSy471YvNFCWbH62WcNXkWH1G4277PQsHw1/BnYWXVkdujq8+kRr4ZPbjTJlsRSsWcsxhrS68/G/JLddBThdkimZUBuOwqf5ujEFH2s+rDoGLOTu9MuO63ETPF8rBIGw0FYoR+Yz0wD2qBJ4QNZ6GbMSlcUM+n58Mv7aotg5pVE68Cj1/z0JRi5s/ucdFoKARMZe/T6fZ2TQjRcxwirlaijmAMt2iZIP2CoMMlEFfbQvACX5aF8TeV0e+tUx2UculF81S8V4uipOxgvJTNWmLcEu3siaAyRO7q1eYcA5tgHuYf0kz5GLbKuLVXpOxh17j5+gW/VxQLOPHO3YzZJS/RqOjQi4kSjDM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VaOEX287eqtXGOFj5vl7dqGl8RZmFN3Y7ZwirwZ1g4AGXz5eF5I/3aezJ3HC?=
 =?us-ascii?Q?peXm+PHZvTp6YQ2u0bgq1TF6w7IZMfG4XH1nG7OkDSzB90YtqSvP5W9JUToN?=
 =?us-ascii?Q?/MX5mh8MruUf8G+gScPLLwwca/GSqaeG4zjca2I83q4frA9aR8xlBNco5qfh?=
 =?us-ascii?Q?DL4pz+y1Kbm1ARWYzJAkrZHtED8KknynKs2nhLSavJ8Q+I3v8MRnd7Rst0lT?=
 =?us-ascii?Q?Y1nUzMh28AEstLOPglVyrgd6SvjluenaA7qKBHPPr79zhNLm7C+XDBkpm/H7?=
 =?us-ascii?Q?9axcNzd7uc925Z05w0CQ8Wmeooid6Ng0mnWIb6FFafin6CdNu2jVVCnigawL?=
 =?us-ascii?Q?zqMUKxQbb8Ft85BRGdOhnupCD2apGS/3Vljfvt5q5XjphE35JuCm5pnJ2Lm0?=
 =?us-ascii?Q?FY+3eNP1uFl4wINLgjVMDE1XxxnpR7grwGRaSMXnEv0xohSskdRHAB1MYWOk?=
 =?us-ascii?Q?qIr4H9FdfTBiAPRIPcsvApmAUxz+TUn+d/i3db+V9GvxHEnSDg2JkNlyuyzq?=
 =?us-ascii?Q?JB1jNRwx6JgyERqVVmNjnAKin+u15tnNQpPALJT+MnJRYri0vtkd1zEIlFyq?=
 =?us-ascii?Q?NKK27v48cXv/zIO18sebRJQsdSsj66YQYOaQ6l2bNUmGdVvg3U+CduZ/Hc5Q?=
 =?us-ascii?Q?71NddMr+cE7ApndNhahQUL3/9j2mnnGWG1UcJDyhOjcRffJ1kciNYtQX8OMr?=
 =?us-ascii?Q?Pk8rcK4r3pLnej389g88cHEXNSTEZ/0tVXcTagS3YDl9P+ya6h+Q4+dbRwmD?=
 =?us-ascii?Q?3CO9gZd67+4tmQngkuT7Y9QoaZhj/6WkTxrgIeRxZiRrm84StPBuP6Pdl4lX?=
 =?us-ascii?Q?MXp9X5WXJE/ygA24hzYn5Hwpp03pgNFl1Ej5QyRTfpdljDMrd9C3XirtrMIQ?=
 =?us-ascii?Q?Ahkw8y9AUVvrjpldS8b5U8UqXiSqeLXm6+DtTNVrnzWWsY+gquGSEsPsPih7?=
 =?us-ascii?Q?vXx/Ad7CTYvtIThz6mD7s4kfUCcpPfEoupFDzo4raYe+QGgADX0b8XQKEkqj?=
 =?us-ascii?Q?/F5UDPguLwYSCd/7dnc855kLaMjK6J64YM3BSMNfSzrZoN2s9fOU0ze68ROx?=
 =?us-ascii?Q?bva49IPPp7zUj0o2mUagNFFF8q0lqAwRJoBqM2253GX8YJqVb1egh1ghysoy?=
 =?us-ascii?Q?A5UAIFCTSJdF9tJWE3ZzH3TGb7TS/vHF7MoiyPdWhqDOGQfv0Z58MWVCsWx1?=
 =?us-ascii?Q?HwGlBrQ3Y9NaH2jHJ1JKDeal57FHr6sZa4GHnwAV8vkbwWuUfufqGZleJ9PD?=
 =?us-ascii?Q?4jSmNy/ZdQ/WVwZvfpd8pfCgOjzxCDFoXBvpsgWIeVY9NncVMrePQcPdgg79?=
 =?us-ascii?Q?1vGS/zffHDCWeKPui/lyCHnK9iEGXSSUtHr35Q2CtU1IJta5MAeA1qVnCLUY?=
 =?us-ascii?Q?sj/0kLAveWEUY1svJwv1VFgBK07W2gANic6ExlPJDY71tQvbPM22hEFJFI3d?=
 =?us-ascii?Q?2mSimtR75nrBHRVEOP0YjMKcH5m4EJzFHUkLDVsPuIdiBJK2XIW1qtHLI+2c?=
 =?us-ascii?Q?JJ1o3pA61OA/yJcgQSwrhLMM/4UPdns59ryQ3F+Lpms7WhmYg+0KE3/vCHwl?=
 =?us-ascii?Q?hRmnoy36vEEldkVS8w1QtN1GwHqQ585tMKALpoSWCCOJSFjPal9aaoB93uR4?=
 =?us-ascii?Q?/YZOFHQjt1o32JgldoNMrBpBBBsc/LMgjZCSdFXlNs2LExhRA6gzZgqGDZs2?=
 =?us-ascii?Q?/IIzAai4+OP+45ZUP1/zquHZ4K6ZqJygnt7eDAXRfshGAnBovtJiFioah2h4?=
 =?us-ascii?Q?s2zAiGuHhixARj0pRiy6PX8FWndWlY4=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0520dfd-4c86-431b-7afe-08df52ed842c
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:38.9182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sK88b5bAUcteZJ2Q2ZPgpzVatbuE55JgtD8iYR0no1S6l5yaWxAj4lPTxDT+Ve3i6OPtdYXzMg3TAAoSVrHVMBjkK8KmIG0MkOb5KEwhoHI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB6406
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

A sector erase must select the entire containing sector even when its
address is not aligned. It must preserve data beyond that sector.

Use an address one byte into the sector in the Aspeed erase test.

Signed-off-by: Bin Meng <bin.meng@processmission.com>

---

 tests/qtest/aspeed-smc-utils.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 13fcb99aea4..18b2ba8389c 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -261,6 +261,7 @@ void aspeed_smc_test_erase_sector(const void *data)
 {
     const AspeedSMCTestData *test_data = (const AspeedSMCTestData *)data;
     uint32_t some_page_addr = test_data->page_addr;
+    uint32_t next_sector_addr = some_page_addr + 65536;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -293,11 +294,19 @@ void aspeed_smc_test_erase_sector(const void *data)
         g_assert_cmphex(page[i], ==, some_page_addr + i * 4);
     }
 
+    /* Mark the first byte outside the sector to check that it is preserved */
+    spi_ctrl_start_user(test_data);
+    flash_writeb(test_data, 0, WREN);
+    flash_writeb(test_data, 0, PP);
+    flash_writel(test_data, 0, make_be32(next_sector_addr));
+    flash_writeb(test_data, 0, 0);
+    spi_ctrl_stop_user(test_data);
+
     spi_ctrl_start_user(test_data);
     flash_writeb(test_data, 0, WREN);
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
     flash_writeb(test_data, 0, ERASE_SECTOR);
-    flash_writel(test_data, 0, make_be32(some_page_addr));
+    flash_writel(test_data, 0, make_be32(some_page_addr + 1));
     spi_ctrl_stop_user(test_data);
 
     /* Check the page is erased */
@@ -306,6 +315,9 @@ void aspeed_smc_test_erase_sector(const void *data)
         g_assert_cmphex(page[i], ==, 0xffffffff);
     }
 
+    read_page(test_data, next_sector_addr, page);
+    g_assert_cmphex(page[0], ==, 0x00ffffff);
+
     flash_reset(test_data);
 }
 
-- 
2.53.0


