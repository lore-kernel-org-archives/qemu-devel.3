Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC6A606A6A8
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=JVrj0y32
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb61F-0002Qg-4Q; Tue, 08 Dec 2026 19:58:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb600-0001MY-LZ; Tue, 08 Dec 2026 19:57:38 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zm-0007Lc-1D; Tue, 08 Dec 2026 19:57:28 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLJ0jaobUZCYl2Y2C+RltQM/40M1/3++OOHW0qJazBi88JRMnL6nJb0bWhY1jxLwyr9LJSGBMgicqrcutcUhJacKBDzebCWE81ojOwc67rxH9DCtnsmadnEHVCrbh2BWBtmf9g6CKNCI43DL/UGZUUlv4JNwD2XqpkILx1Ca0ds/16zCT5MKMUgQwmompNcTDNFIn7A7678FkttdlXklrT9IKkkN4JKZzKmNqWJfB9s5V1AinwLz1pajJRIGkf4ax0Hc9AW6+HnvKiR9B69eANOqsq8BQU+oQoXUtGChUA4iCw/UY2yse461rOHo2xfC4FIiVsXdfA6NviTdzS55Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PE1N9ojf07dkNniKS7GtpziEvHuo6JOTe+rl1UnOORw=;
 b=Pgjr/EqrefIfuL4b2TIbB7voNJOzttMmvNo/vr3P6VyR4ZcoTyIZaDHohK4PJbfITe692nVZ27kfokb2pzYg3mJsLnhc3fs4QOmZ7svuOED9Ns/8H5EAlrixKJ+9/28UnxcEisunLf2+suhgN6aTGwC7petKZYEXsX9naz7FRW6ILB2z3hZZd5NioYLeTY2FqWhJSrFm922tuVejQAoz1ex67aefLgVTeBdSbF3nStJgPOHXYrHoB/JZmI2KH8rqySulytGvdD7dKceyieXEs8HnxDK359uEtJSLhPZt/GodH+pZGKhfM8mfczwQ/ZaPmrvSpXw4gCVeUwV0t1nVrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PE1N9ojf07dkNniKS7GtpziEvHuo6JOTe+rl1UnOORw=;
 b=JVrj0y321wnW83qQu2RXVtiNK9ww+IMhYp15mk5vdXJu8ei0cDAJfZVdl3Ihz+h7VB2vlI1memeTMMe2pdBdAhSCx/mKENbeJQZOBqlnr3+sdf7JBhsJNrROaeSVV8Za6wprQ9vWoV+fFzAJyyWkvx9mwN4i/kQ5Tcb5d4ZxnVJNZ+72AaGWL2Kg+oxDnjD3B+fG9UH8jEbGsa+h+p+Q7HclYE1UswKlZiib1+beSDMq2Rz9cJN4ZbBU/l1ieJ3fzAQygqDQQk4zUkOMsQUU6e7IeZpYaLdDXOWh+J8DTpJpaKeBWyyhrD68TcKptAxKunNy54eyHU2q8nTrmDVhnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYSPR02MB7875.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:56:58 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:56:58 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 qemu-stable@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 01/12] tests/qtest/aspeed_smc: Send WREN before each page
 program
Date: Wed,  9 Dec 2026 08:56:21 +0800
Message-ID: <20261209005639.2765223-2-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209005639.2765223-1-bin.meng@processmission.com>
References: <20261209005639.2765223-1-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY6P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::15) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYSPR02MB7875:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5fc3d148-eb68-41fd-a5fc-9798c6692ea4
request-id: 704023a7-ecb7-46ce-46ce-08df558f53cd
X-MS-Office365-Filtering-Correlation-Id: 704023a7-ecb7-46ce-46ce-08df558f53cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 7CP637wJuZMUj7Nx/c3Acgp/gTU+0nhGIU0UoBIPni/Yza3w0R0tZjnqPguJMyv0L+mL3oeJCxwaxfsDTBb8GK38f4ybImOFt0V6oHJCsFhpBAxN4nIUlPMwO4os9pXEOEtua8Jfv9mYRe2XQVV5waz8j1t/DVTNzcPu/PY0qcWpVRwRzESDSwiqZ5Q2FwwRbrSomX1+LZ/fXu8wrbwv2Fi9rogQNHs/QtXo7nx+N1ZaL+iVBuLywe/z/zMDuiIO8rpyGaLQoYducyZ8p1tDK0SpjA7Ys2zRh1iSBeLe6heIuHAu9Nyqpb7GzjWgEiviTuamUqB7eixFrwS+lOfEltCODE5xeOj2rwNzOTX9I5aDWWi44hLcwLPAiBRDHvvtjat/MISbntRrEugX1Q55+Zh4rNQXkEwKxMGqqIWD6LAlwTRJWeO+9SUpHkI3LRHjYS5LJam+or6iYkPrbx1fuorMz+Ks5xP2fN0W+HuHv2xiEcOsQGW4eShhVItpw7dpbL9uXBO/L+y6w5blfcpuIbw9z1WtvZSdcze78105aai+Cc0CsnMZyiNX7Y1wJzGDiiZC08EoOPco5XrbU1VAlePqJ5vv8oD5YE206n+EYZaMQE3NrKkqvkztsOlYYrc2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXM4ZXdMcXg2SC9kN21laXRiQ0FnS1NVMWYrL0JxdTN6Q2IwdkN1ZnJ2Wkxi?=
 =?utf-8?B?YUxLbE9YbHZZSVp5dllTaWFHRHJyeDViYUNuOTU0c0p0WUFVNG12d0Z2ZUE3?=
 =?utf-8?B?czJwVjRMNFhlbllRcm9DRmxWNDBhUDVBTmFUVVFGTFJId1Uzc2h0OTRpTEh6?=
 =?utf-8?B?RXo2SmxMZlI3SUNoVkNSM1pNcE15M215Rnc0TkIrVFB1RWtCQmNLSnhpTFZG?=
 =?utf-8?B?UXZXbGFCZUVmR3JKeDdEUis1ZlE1bU9YdlhOdXh3TjdqcWdndkJVWVZIY25I?=
 =?utf-8?B?WVhIY09WMk9uZ201ZytTbkxNM3p0ZVc1VC9pTW5GV0hSWFFwcCtKaUpKdUxk?=
 =?utf-8?B?aDdxMnVSelZ1UzZLd1IzYTBNdk9XVmhoOXE4SW5ycEtsZVJtdmlqczNzQlpN?=
 =?utf-8?B?c2RHaXpsUnVTWHFldVNBblp6S1c1T25IUkM2bnZhMDBrRFlPOUJvQ0gzY0o4?=
 =?utf-8?B?M29ZTVRiNlhid3lIaVlXQTliMmYwYlZpWmhuZmYvMHhranZlMDJkZnFYL1Nh?=
 =?utf-8?B?VkRPY2pDVkFkZ2NHN29ERTJ6YTc1NWl0NmtpK0crWHNlc1VkYUZqWEcvcytY?=
 =?utf-8?B?R1FVSEh0RGtTTFA5L3BNcGN2OFpMa1crVnd5YjFBbStNYmxJU2JscnNJcG90?=
 =?utf-8?B?dDNJZURWb1NUQlN1VzB4UWwwQlFwWFJ0Yno4MVV1aFJqMngzaHZZbTByL2hZ?=
 =?utf-8?B?QzdLT2RVclhJdDRPTWJ5M1VnK1I1c0Y5dG9NNUMrWGIxZVNWK0V4T1F2NU5T?=
 =?utf-8?B?UForRG1zZnZ1MkpScHdlRDhuODJ2Ly9lV0hJRklvaTFPN29ub3NJWDBlMHFL?=
 =?utf-8?B?Rko5dXFuZmF6ZzR1eGttZHg0ZzBJRGp2V0NFZU9sNGF6ZzE4c2MyYTZCYzB4?=
 =?utf-8?B?Y21jcjZYNEk2SkNwVWs2MHF1cUQ2MmEvNjJGbDdFanBJQ3NZa2ZPcWtMOTRI?=
 =?utf-8?B?Qm5KOHJ6Yk9VS0lUSFVUbXhwQWJXMzFma254QnpjZThrc01nMXNCdk9Ka1Fl?=
 =?utf-8?B?cTZXb3VQU1ZDUzByQnA1OTNCN2FOSkRERzVHRUU0Nk0yTWJaa3pMRTN6MTZS?=
 =?utf-8?B?WGs4cEFyRGNpWUpVUll4anZoaUZjVFliL2gyR0I0R1lleHROQ2xjRGpNRkJv?=
 =?utf-8?B?SklHcGFZdDNXZmcrRkxXRno2NHJCUWxLbGludGJzRkJkNjgwZEtScEt0MlZm?=
 =?utf-8?B?aGMxQXdMeWlXcEloRkljM0tpRDlwZ2ZYQzJJbHN3eGhSWDBEeXBXWjRJbm5w?=
 =?utf-8?B?dTdIL1I4VUdMY1B3ZlU2cDlzUThEZWQ0UVE2bkZMeWdFS05CQ1IvdUt1R3hK?=
 =?utf-8?B?ZmlVY1NNc0NINEtDSWQwdWlUSlBEMHhzR0tLMm5CL0d6OVBpNmxjbytHcGhj?=
 =?utf-8?B?K2pPY2RSaURnZGg1M3VYTDllWHpBWlF5RW1Na09xS1BNZFN4c2FMbUc4TlVi?=
 =?utf-8?B?d01STEFJV2VGb1dCaS9kbVdncnZwOWhBZ1NHNENPbjZOL29PYWZBb1J5VE9y?=
 =?utf-8?B?eDhLV3A4NlRzL20xa2pmTExNRTA1Y09MYlY2NHcyVWJ6Ny9jdnBCaG9HTXNU?=
 =?utf-8?B?MmxzeHRldzkwUlNObjVNUWYxaUNFY1VjQm8yTUxvMk5YbTA3cU9BMFgvdWIz?=
 =?utf-8?B?RkI4VVpNQkNKSVQzbUw0dUdRVllHVDZaS3RJa2xmQi80TlNOMXhEWGFwMTRC?=
 =?utf-8?B?cm1HdEhnaE1VRUhjWm1nN2hpb0hMUUlsSVg1SEpDZEtXeEtyY3lLZDB0cnNv?=
 =?utf-8?B?ZFdtZGpzRG5JN1lSWTBYRFdEdnBLTU00RXRGdjZXNC9acytieWZ0dEZhMy8z?=
 =?utf-8?B?MGZpS2hIUlZTeE9CNmNTTTErb2NpWFNGRll0bTNwTUd0VTluUytJSzIwMlRp?=
 =?utf-8?B?REMwNndEL2ZPWUQrT05aU2ZpcFliK2JWS3hLT05NMnJQR1pieTV4aDVzZnhl?=
 =?utf-8?B?MG1LaUhmOS9OYjVWdTBPQS9heFZOdStPTU44ZW9UNEw1bUlDeTFSYmdNTTVC?=
 =?utf-8?B?c1VwemI2U3NxY3p6c01WcHBJRVQydlpyYnUyd3V0R2tjeXFPVFliM2lUU080?=
 =?utf-8?B?VWljWUdvT1NHcTRpZmY3eWNoaXFjUU1uTkc3c0F3TnhpSmY2b1I3RUUzUEx2?=
 =?utf-8?B?bzFWMnpoZ3pzY24xK2JtUTBhZmdBU1NwUVdpS2I1b0t1QWJoZkdaUmdsQmV4?=
 =?utf-8?B?eitjTldiZkdVYUVXTktxenIxaHYzcUt2VVBXWUVhaVJPSXRJYXluOGNPRE1I?=
 =?utf-8?B?WGNpYWVoVXpOb0NaaXQzU0RjL0ErdytGaEdMQU96SHI3Q3BHMDdjb2ZhSkIr?=
 =?utf-8?B?MElHNW5Bbnh3YWt4aENUMUgvcUtUdFBPMEZ5R0RFdFBtaUNTQnd3ZWFKcHRj?=
 =?utf-8?Q?0xD6N0qVYzHAeQpI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 704023a7-ecb7-46ce-46ce-08df558f53cd
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:56:58.5729 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZolZ5hsAmucin2J7x6GkNekeT39dV/0ANKAmnj7QIlRob3qmBnIhxk4TlL8L5RDc9ObfefSjUrJEUifQvw1hEXa3++TKLA6DydlC4LK6j2Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR02MB7875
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

From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

The M25P80 specification [1] dictates that a write enable (WREN) must
be sent before a page program (PP), and that the write enable latch
(WEL) is reset at some point before the PP command has finished.

The current tests that make use of page program send WREN only once at
the beginning, before issuing multiple PP commands. The m25p80
implementation in QEMU doesn't deassert WEL at the end of each PP
operation (so this isn't an issue currently), but real hardware would
unset WEL at the end of the first PP command the second PP command would
fail. Update the tests to send WREN before each PP command.

The current m25p80 model does not reset the WEL at the end of each PP
command. This is a bug, and a subsequent commit will fix this.

[1] https://www.silentsystem.jp/download/M25P80.pdf

Fixes: 3e62a32ddb89 ("test/qtest: Introduce a new aspeed-smc-utils.c to place common testcases")
Cc: qemu-stable@nongnu.org
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

(no changes since v1)

 tests/qtest/aspeed-smc-utils.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 146332240d6..d83fe921534 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -221,9 +221,17 @@ typedef void (*read_page_mem_fn)(const AspeedSMCTestData *data,
 static void write_page_mem(const AspeedSMCTestData *data, uint32_t addr,
                            uint32_t write_value)
 {
-    spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
-
+    /*
+     * Direct mode (AHB) writes deassert CS after each PP,
+     * which clears WEL. Re-send WREN before each PP
+     */
     for (int i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, WREN);
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
+
         flash_writel(data, addr + i * 4, write_value);
     }
 }
@@ -465,13 +473,17 @@ void aspeed_smc_test_write_page_mem(const void *data)
     spi_conf(test_data, 1 << (CONF_ENABLE_W0 + test_data->cs));
     spi_ctrl_start_user(test_data);
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
-    flash_writeb(test_data, 0, WREN);
     spi_ctrl_stop_user(test_data);
 
-    /* move out USER mode to use direct writes to the AHB bus */
-    spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
-
     for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        /* Send WREN before each PP as WEL is cleared */
+        spi_ctrl_start_user(test_data);
+        flash_writeb(test_data, 0, WREN);
+        spi_ctrl_stop_user(test_data);
+
+        /* Switch to direct mode to execute PP */
+        spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
+
         flash_writel(test_data, my_page_addr + i * 4,
                make_be32(my_page_addr + i * 4));
     }
-- 
2.53.0


