Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83921606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=D+cmiN1f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb61D-0002J9-HR; Tue, 08 Dec 2026 19:58:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb604-0001NM-Di; Tue, 08 Dec 2026 19:57:41 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb601-0007St-7f; Tue, 08 Dec 2026 19:57:39 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=stLwXAPrlIiua1yU7BMw3buyt731YIKPkty8IoPprDFGKGXcfcB/mm6fx+ldRna5RzYwwQzbYrGY4BPQZ+MIFZQj/v2uO1Uv+RZEu5Xduzafq/vfw/IVJQGXA9STL1WUqOT5qUZLjnhnrqNPgYTWnXscEs/0d0PdVYhMjO8YzQIQ+4MGKiFmkEclvsFZIv6aZ5BTOAjBUXwRuIz2cgJcGp1/6WDO/HBkOydmLk1zp8HtfvYz3kX7Lpl8U2DsKJ06T+WY4zxJINYgo2rEK3vt47G1p7VpgM1OOwPKAj8WKfrUkUZCkoY7CInD4wy8libYqPQKwP57RkCOIi5ziUYALw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L88fBmJslyIup6RrQNC6qNzd3QEWypy+tP8DV+mZEYQ=;
 b=r+3a6jjuxxxhmRs25Oqit3sQbnYg4yy2OC79q8FgjqC7B04KyAy2TTIX3EEO8JWr+WftGZHob+U0yZYw4DPGFQbWSJNJ2Gq72jJ5b89imIP9a1AHCb++fR3MuBpp8XWEeh1T0BWd2HB7qLwJ3yMNzZ8xb6nuW4PD8VSSi2C9r0xTSY1xLUV4yXr6BaR5aCh9S4j9XiziJ2MEOVcbT//XQeCt0h9pBW12mVVQxA66bg3pvpfZxlly+prH8qKPquouPR1Qzq2zuPdEeGuRbKiTnMOc3PMDmGiKinFgonjPehOCtB71tsLkpJHKtuLbUM25xesXURf1aPpBZ7SP8jhY1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L88fBmJslyIup6RrQNC6qNzd3QEWypy+tP8DV+mZEYQ=;
 b=D+cmiN1fIPc+g+bUuLEkPAYEAmb562H0xLU6ERO4x835+IF+dP29Q19pA7KWG1dBAfo0UpKBkBjyenxDUjQ2aJjMMrdUjMM0JZ+6ey+L9cXwTX492VOCVzas1Vkv6nG9Nv04rR8CHNcTWrlla5fIe1NP7e9KRruS43lCtnl8sD8F6M+IGVwGNlmyNJyv9iSWGZ02IOmgImVAEaFZv6duVXtyZQGjh2RffjAiMs/kjhL37pZnCW8hUMGOBCd88HgR2SZ+y/3wfP+7aprcznAvdmyP/Gaa/S7jnQmvBtzGm78OaelWNcA8fohbcoOb2G86uK09otV+lNQJBlWx3qid7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by PS1PPF7E1D7501F.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:14 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:14 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 10/12] tests/qtest: Exercise flash page-program wrapping
Date: Wed,  9 Dec 2026 08:56:30 +0800
Message-ID: <20261209005639.2765223-11-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|PS1PPF7E1D7501F:EE_
X-MS-PublicTrafficType: Email
client-request-id: b4f48e90-152e-4c8e-9bc3-85821487c01b
request-id: 44586932-6f40-40fa-9730-08df558f5d60
X-MS-Office365-Filtering-Correlation-Id: 44586932-6f40-40fa-9730-08df558f5d60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|6133799003|261021123027099003|261021121427099003|56012099006|261026121527099003|261022075727099003|260925021311599003|261102123227099003|260925022911599003|260925021911599003;
X-Microsoft-Antispam-Message-Info: oze+AYpP0pKDeo5AV2RJRamOGH4CTkysGOIU7FdXuS9nCNJzUb9/5c9uBAiSHLcA97KB8Qlur0xP68f+NMCmfuFVTBO4zX7D4+AUuz5A4JJLqK7S8AqLiATCphH48mZaNhwTI17X3y129nYv/SoIJrBZxNZK61PpgvDEs0w19AeSCUN5pzjubAtthQhTnO0YHkk6n7CzKYhB+gzunMHv2aHBqGOF9HZ7q2vsvha+95dAen79SEmWt3EkXFYjwh1ws2E4oRxwjYvpMVMsBHVgEGsyqduzU/hT6+K0tFpqkjaRe5Py16tkJoJCHfkX+Vgl5pMcjfkLbcD1iaum4a8b9hBi5v9Pm8V7DkFifApgVVTAhbESIt5sCIJ5yiGyZmK6ApoH0CbErJ7PHCF9QouZRRDdKfizCYIyYaDgKonC/yFXkbStI35Q3TOv18sGCp+0cfWVgg/ln3h64Lpdtww3v0u4Gb9oCjB5a4RAxQpgAvLam9b5ZzUi/XNw7PvDatEJwedpz9+WtxEZinvskyE7FGArE8Z6s2xz0taCW5HaP2v265d/O/af5ZF+du6m/08qS1nh6NgWKOsQTcscNvtMlr3RJTTiUqclZNlO2jNDD4i46dYzqSbS+FnjSKXoHgVqqML6t1gg7lPCdP+l2Y/hZay5ICPf8AEdH/cUmXEIPJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(6133799003)(261021123027099003)(261021121427099003)(56012099006)(261026121527099003)(261022075727099003)(260925021311599003)(261102123227099003)(260925022911599003)(260925021911599003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU5ZcUk5dVMvN2xxUDhFVGlvaUJSV0Z4WjZqQm4wYzdyUFZTamNvSy9FeTVp?=
 =?utf-8?B?Q0NsUEF6b2FGRTVTUGM3eUtsQmhubXBRZUljNm54RXRFRGdicTM1QWpQdk02?=
 =?utf-8?B?TjB0SGRBbFFjZS82UEVxK2grUTBnVDNpMVZkS3RNbUcyNVR4UFllRzI5L05y?=
 =?utf-8?B?SWk2T044RUtJbTF4YjU3Qld4TG01NW5HNThaRUdYSEh5Wmg2aXpqR3hxU1lu?=
 =?utf-8?B?UXZoellEcks1YVRhaUNodFh4UVZVbXdRRTlQek5ZR0dmM2ZUMktCaVpNZUxN?=
 =?utf-8?B?a2NOeWZJcGlobUpQNFZuaEF0STRST0FHUmloVVMwOUNIQXpMYmpmRGh1T1BD?=
 =?utf-8?B?TlErcjR2cEtqeXQ1S1NLclZVVFNGc1h5aEJ1L0ZxamJpNzJLMHEwTWNIdjBi?=
 =?utf-8?B?TDhmZmFSQWl6eE1xKzBkMkhVK3FkeHEwY21BRXY2WHpTdkJwSExNYjc1RlBF?=
 =?utf-8?B?ZjFFY3B4SnF5bjJBb2swV0R6THV6eHp6dkl5VHozak8rM1lBWVZZM0hZWkd0?=
 =?utf-8?B?UVZGcXBUSkZOTU8wQjRSVXlBckVsblJEaFVHZGV3YzdEeGtmRk9RNWlpRTNi?=
 =?utf-8?B?dUk2ckpSTlBlN0F4VDF1L2FUakNoREExYS9MNUhSMlVBVWxoc1VmSEhUQ0k2?=
 =?utf-8?B?T1QwUnZzbjNVZ1JqN1FibXNYMDhlMWFJcU1xN0RmdEkwcGpBY25tam1adTQ2?=
 =?utf-8?B?UkhGbXArSVYxZk1iaHRlbUVDSGF4OTFxZTVPUEV1a3AyWHhYK1A0UE12SGpZ?=
 =?utf-8?B?RU92VzYrVTNQTXVTUDZ0MUMxaytOQk5OcnFnTnZwQldJdHR1QkdmbmtRV2Q5?=
 =?utf-8?B?cWNLR1JqeTc4TXBBWjdZY0czeG1UR09ZZmFBMTMyRlUzUHdxU1NpWHE1b1dP?=
 =?utf-8?B?RXo0bXl2MmlrelJhNzg5S1prcStibExia1R0SFdxekFYeDB2eDdnanM0dHNI?=
 =?utf-8?B?Y2FpbTdXd2hERUtCYnY2c3lLd0YwVXJmcENVMzdXOTgwdTVnTE83N1hWT2Qr?=
 =?utf-8?B?V0g1NzVoNnMwaStYdjJ5V1p6d0VocDF3RmVUeVFjOE5YSTB1SnlBVDU4UTh3?=
 =?utf-8?B?eFN2ZUN1ei90MU5CRzB1cVVqUGs1aTMyKzVHaDVUMVBlRThxRE85Tll0OGdB?=
 =?utf-8?B?Q0lQQzkzaStsZ0w5Mk9uQjVkUkkzWXl0V0RZRC8rRU9zN2huY1NmRTV4c0ZC?=
 =?utf-8?B?KzA4dlk0d0QvdjVEOFA2eGcwMFlvS1pvRi9jYnE4cDdxbFlQbHJ6N3V5Yy9u?=
 =?utf-8?B?SEtKR1I2NWloMzIyZEN4ZEdBVTEveFg2b1paTHJ2c1JTcXFqTis5YzVaUmEv?=
 =?utf-8?B?ZWxhbTMxV1RWRGJzT3Z0YUNQemI5RTU5NVA4UzVvbW04NW9ab3lXVUhZUk0w?=
 =?utf-8?B?MlhUdm45d0ZSMTQvM3hUQUVIZDJidlJBOUhndUxtZTBQN2l1VmY3cGV3VHo2?=
 =?utf-8?B?WDJwR1ZjZVVBZGFCenhRZTNlU2tMM0NmbFUyK2tMbkZ2VldhT3pyR1lJemx2?=
 =?utf-8?B?cXIrSklLaDhQRklMd0hYcnc5UkRzajJXM0wrL3R2K2lwSDB4c3RmVzE0RThL?=
 =?utf-8?B?VExCN0N1MDhmUi8zTCtNZ2JNYS9HbzJlQndHc3YyS0dvQ25QWTgvRTVSTVkr?=
 =?utf-8?B?QXA0alg0a1poM1VHYUNtN1EyUnl4RGE2MnNtSVkzeW9TZXJMYWNmNjZyQlZi?=
 =?utf-8?B?YUsrcnJZNTBDeXFGYWMrVnNydW5Dalg1dlUzRE9DMVB6ZXdLS2dsK1c3VjMw?=
 =?utf-8?B?SmtPS2VTYjhVSVpoQytkdVhia3VpdlJQUFJBM2dadnViN1VCczVNeVIzaFAv?=
 =?utf-8?B?VE9MdWU2b3NNdXZFMldVcC9RRzd0NXRRQzZWdS8xMnNZUS9rMzMrN211QzFB?=
 =?utf-8?B?QXNqalgrcExrV2JhN0J2NGlDblFtNXZFMEZDZlgxcGcveHQrbGZTRDJFcWg0?=
 =?utf-8?B?cEIxd3o5cEZpTzVpU24vdXQvekQ3ay9mV1VIWVN5em5iZGJPNjZXeGgyUnBk?=
 =?utf-8?B?ODBJTHYrVlRqRU9LREJvd2d6QWdhSUtheVJQSjFJRUZwYitSSk4xK3NxQTlE?=
 =?utf-8?B?SCtzb0Q0NHg3eE10bG1GTHl2aldKd2JYSG5JQi9jeElzV3hvNW8xSGtpVERU?=
 =?utf-8?B?R0dNUENid3diS0gvV0JSVWhHcWIzYkwwWVlQVVJHdFI3Y2RqUXN2cnJPanVm?=
 =?utf-8?B?d3g4M2FlMUc3YmJQNk9IOVlSM3Z2QUtFL0IwYmRWOTgzb1VMSzY2NjVWdVZN?=
 =?utf-8?B?SFZ3ZlVWQjhMdlBjRG9LZTdSb1ZTNXV1clJQV2dGVThKV1lGQTY0Y1JLUEtw?=
 =?utf-8?B?YkFRalFic3dpOWlzdjJIZ053YnVHMG1uNGVpVmswUFBaNTJOT3k5SHZ2RUNQ?=
 =?utf-8?Q?so3ox2GAhy8+ReaA=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44586932-6f40-40fa-9730-08df558f5d60
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:14.6073 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MXNHvX9tPKT6O71ZOevJmOEf6LWislhPNi1Kf+WWiH/8m5e8tgKSmbXNiiFvK0dfV4I4VSaffWpZLez034kqADjKlvvExnHKhRJ/Xds9Mro=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF7E1D7501F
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
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 tests/qtest/aspeed-smc-utils.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 2426885643b..bf4db50d79d 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -372,6 +372,7 @@ static void test_write_page(const AspeedSMCTestData *test_data,
 {
     uint32_t my_page_addr = test_data->page_addr;
     uint32_t some_page_addr = my_page_addr + FLASH_PAGE_SIZE;
+    uint32_t start_addr = my_page_addr + FLASH_PAGE_SIZE - 4;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -381,10 +382,11 @@ static void test_write_page(const AspeedSMCTestData *test_data,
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
@@ -420,7 +422,7 @@ static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len)
 {
-    uint32_t offsets[] = { 0 };
+    uint32_t offsets[] = { 0, page_size - 1 };
 
     spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
     if (addr_len == 4) {
-- 
2.53.0


