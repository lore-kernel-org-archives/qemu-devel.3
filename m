Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A84606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=lFYocpxf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb616-0001u3-Q7; Tue, 08 Dec 2026 19:58:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb602-0001N9-Ir; Tue, 08 Dec 2026 19:57:40 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zs-0007uo-Ef; Tue, 08 Dec 2026 19:57:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nj/bOaBCuyg5slO33m9YXwTEzogVLdu1TKIMSjTWs9pVjMQ6Qx7Wz3aD5/v5mbBsmAXF6c5Xab/mZ8GYfni8rKTQ1CiLNtPCifzB6LLp+Fj1VKHamugEk2kaYkjVKu/ITQSelbi//Zbaa/IvaduRnM9iKuf0OlPMTWtK663g7PYK5q2ss93n13VHNb3rQpyHAIUgHnlNEw91Z5u6LPl4yr9T/oUti321PDhdV69LjGuDZT3bb8Dq89E91RmuIwPNa5DBiveyUwgFNOhmJYf+4yBVFnkVovN76SuUiZkFSaOySloN1aw8EYjThg74ukD9Rlod8Tpmqn5BYDPc170szg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6jlFJIgtcvynK9gd2JOBVpIfmFPZEnSOh0d0MVh8xyA=;
 b=c0X4Za4eOJCFHWsPyNMYcR45jgOp6PAflaOnwq/nIZ+ApxO04X9qHi3zsZxrTm0d/W+lh7CgI2ps6M71CJ4aC39Vm8dUAzoVFfSkvCpKz/GiHPep0kdYNMLTQciYq3JFcP9WvoHWrmT/1ww+pbB6TI0dVTpCMOiKFgriaumJ3ncMsZAfv6peMprFp7RcT3kPpbRXZhqBqWMWSOdE1U/q0aUmithpPBnNL0sHQEtXIJbDpiIiHpXmIrBUhFRXhCu4nZW//iupbrReTUa4CoVZBZE2e6mgdwCzVDlSEfeUnMhIqLNGZT7oYuXB3+9zr/PmF2XqMNQQfsYngi75vZPc7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6jlFJIgtcvynK9gd2JOBVpIfmFPZEnSOh0d0MVh8xyA=;
 b=lFYocpxf2wME2Y0AkX69YHiMhiy7FhDAGElDGmqRadJyYLu3CWcoXFs9uiGeLuu5blhTSHtNltgNZRlUrs6tgVxtNYpqDDAh0gXw/cADpNn/Da8h+O8A0H52V62bXFyKG1HT0blxhW08mJyrOT4pAJYKsXZmnDbvv0jfU2sXbhvquWPDMpfW2eUYj7uZd1JKycLl22QtT9kqC6mBxStqYA2GdChysfm/LqPB8HeLpSsqBDi0rcPUDczxwCZlfYTyYPsZEBF37Wevotof9JmCrVQhZYKEnr9BVsm8mGtNd0Tus4vrDjOhvF0hyYRbO8GqLXhSZIbxAekdYIQLxFx06g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEZPR02MB6228.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:19 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:18 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 12/12] tests/qtest: Check unaligned flash sector erases
Date: Wed,  9 Dec 2026 08:56:32 +0800
Message-ID: <20261209005639.2765223-13-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEZPR02MB6228:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3f34e5d-e5a7-4c7a-95e9-383ec1a98f1b
request-id: 222b56f9-0c9c-404e-35bd-08df558f5f90
X-MS-Office365-Filtering-Correlation-Id: 222b56f9-0c9c-404e-35bd-08df558f5f90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: u1tH7w8EqHgKIdJ7MoAh/iiYh0sRrMAEm/WP4P2NGZfMpfIF8i4Goas8grkrxWHiT21DzuJvv5miHv5Ss5Q7VyzKkaaYaTWj36ZZX0SIWtcnAWKzHHrrP/zrRwcc7B26/bPZiOomHBesAzFy30Wf8fwh7Cvfjz4WFWFcbriweKuQdi3gJFp7KwfT2GsM9rIDbj51LkjZVv2tevGfk8K8/0rDKkJ8GSnIlSGLnEM+KDS9ns1BNjMmpKnAiN+qW18ajmvju7dri06sUsJ3YdNtg5OMRtulLaFQxg5r9Lxy00m6u+LhnUsFd/xoSKB9hwWWItysGhnSayHkI3mQe8/g/MO3w3PPBfTdqST7rBtRJPti7iHz/2SNqtQUzQqnXLDxAA0CyR73ig+GprTADV4/RUwOypwShphjBPSMCCnunssTieuG5J+U4nXFAWSCXF3Af/h9g/0a8qegvd7Rc5ihQVSoWWwfxUEBVAgw+rQyMdrwhsvWx5k0Ut/627U7okBHTyFA5m5Dj2+OrOBpWbjOWatdtc/Zc3eS0++mfkxlUvdyJ1pTTg1EnhdWeQ64TgEp4irDX15mbrvM97xnUZjMV5RHG/j+JZ/aVcB92RyDKE2Wa2vUaSEVvSPumFlR5R6zfGIjxguXtSdqey6s3YCCGdJkkDVtoFb3P8+azVeobKs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGZ1QmlNRFdoaklqM3JCeFIvWDZwN2F6YWxoU0dURE9yV1dPN3hlNW5VaDVC?=
 =?utf-8?B?TkM2b09JaGJZS2cvbkRVWElKc2R0UjVoZWx6V1VEdHRtcFpKcTZuVTFIejB5?=
 =?utf-8?B?QlgrSW56bU1Lcnh2bFlSRGJZNDJaUUdRUnRJdnhoalc5VXBlaXdNdzdWajlk?=
 =?utf-8?B?UGZURGdqZXVXa3UzakJuZjZsR3A5WGZiaFE4a1gremh1VFgrcDNkbFBiQUFh?=
 =?utf-8?B?MWJNSjdCMXBKRTJhM0svRkFETHlYR2ExZUdTY20xb1V0Q2k0WVYrdTd4bXJz?=
 =?utf-8?B?eHVRdkIxQThESUNObUtidUFUYVZ1YWRFQkI4dkZiTjBLRXpOTmtqem52NmJl?=
 =?utf-8?B?VC94YTZteTQwKzNmUitwQUROY3RqYWpZOXNaZlN4TmdUY01aY2tVTFF5K3Ba?=
 =?utf-8?B?Ym13MzNsQURuL1FMUkxHQy82bmlZRXlkdEhKMmQzbVNnQ2Z0S25vbXByQzVF?=
 =?utf-8?B?SjJaekhuN0RZWlNjRitUeVgwdzhpekdmcnVRMW91cExhdm5SQVFWQTVHeXNV?=
 =?utf-8?B?V1FwWHNPMVkrSDhJNFRWUDlFK011b256aDR4VitMbWJUaDNKaUg4T0Vndlgv?=
 =?utf-8?B?bGluWlQ2cFBDUVYwdGxhYk1HVCtyVGZtS2pHakZPb1hoOG9HMEJPQTZUalZm?=
 =?utf-8?B?OWVDc3B3Z3hlbEk3a2VsY213c0tpbXhaQUZhbDRERjRHYVBuMWZDd1VnN1Vz?=
 =?utf-8?B?NW12c05HdWZwQWk3R3F4RUtrWG5LVDUreHNQS01zdzU2dHNDKzBhOXpBN05l?=
 =?utf-8?B?ZkF5OG9KaXZGMnMvK0F1VmtCZlZMU1lEYkMzc295SjM3YXpteUYvYkxHRnA3?=
 =?utf-8?B?RlRheERQeG05d0xta0l3dDRlcVV6anR1UndaMGFibXB4UXRsT29ZdTRqZVF6?=
 =?utf-8?B?SG1wdHJxZWJYV09sWVFna2FSekdGUVk4Y01BQnordFdFSElwaDZHZ2kyZXZQ?=
 =?utf-8?B?TysveUR6SUJDeFVTYk0xWXg3K1ZHNmdvNERPbktSTGRzSWxORG9kK25ybFpX?=
 =?utf-8?B?SERMSmRJMUdDT21uQ2ZOV0xNNEREU0NiZzVQNWdHY3RRWTJqOUNJeC9uZUpX?=
 =?utf-8?B?MzYzZHp1SGo4UmlvdDFTc3NmNGQ1d2pEajhCbzRUS012Y2toblNoUTdBZk8y?=
 =?utf-8?B?bk1rQmxlTzNUelpUM2Z6N1BzR1BUT0F6VEZML01kSFowb01ESy9qYjc1R1BQ?=
 =?utf-8?B?RjRlcS8yMG9UNithbTR3SnNlU3pUR0Y4NTlNdUJUM2txNldBc0x1UkhTZk82?=
 =?utf-8?B?bjZrY2tBaE55dXo1UHNDRW43elFSL3YyMXE5WVhwNTBwMERIcUgxUXh0ZlNF?=
 =?utf-8?B?bEhQa3E1YXpmVUozWXN0Ynd3aEx0Q1NuZjBpb1QvZ3hjN3ZWbzk1OUs0R2tY?=
 =?utf-8?B?QS8wSGlSbFFKKzROV3ZvM1F0U1V4bVNLU1RFRGxIWXFFVkJkTE5xTkJ5TEt2?=
 =?utf-8?B?NklnOEFFRXdWWjJtZTAveEpFM0JkRTcwYW8zcmJRZ1dFUkFKSjVJaWVHbWZu?=
 =?utf-8?B?N0dia1RWUHkyMmxvMk1TTlhWbHBNdWMvSFM3RGhrc3lUVXJld2V4YnQ0YnpJ?=
 =?utf-8?B?RlBsSVdVcVZUK0F6TGl0Q1N6ZHlMOWxrQmczL0FvVlZ3L2pjZUhnaDJqTHNL?=
 =?utf-8?B?NWZYaDIyaE1vNzhRQ2VnK0ZRVGVEZENXM0loaHMvWEdHai9xNkN0QU5JeEdN?=
 =?utf-8?B?eXY2TVZBdFlkai9sOGgxM3J6ZFhjWHNrc3doS1lZVDIzYk5DQ0tpelFrV3Z4?=
 =?utf-8?B?RWVGdGNqZ2FscDVuRVp0TG51MjV2OXVybGJFb0s5QXlPSnA4eWNYandkdHZI?=
 =?utf-8?B?R0pXTWFkOG55TFBqWk1IWXhYSFhTK3crMlFDVDNqSTFvZWx3SDFxL0F2Z01R?=
 =?utf-8?B?MVJHalFvellvazcyMG9oeUNUZ0pYazYzVTNJM3M4Rk0wTkdSTTZaYjU1RWpQ?=
 =?utf-8?B?RFNrNURHTTByOFN6YmJxTW5DTnBKV1pJUHF5NHk4YWgrSXRKVjlxeHFQNWd1?=
 =?utf-8?B?WXVCcHNiYXNrcEVGazl2aTBOdlBDcXY5VDIxZWV3ZGtWZmpyRlcvdUhTTll5?=
 =?utf-8?B?OUpYUFE4VHFPYitLVGVITmQ0TUs0WHVUakwzblJDc0VzdnoreVRsOWJTZmxr?=
 =?utf-8?B?TkRVaXhPRVVGWWJuVlUrWWkxVyt0eHpFcUxNYU5kYUhOU1JyRTBKZy9KaVdV?=
 =?utf-8?B?WnVBYlhxNk0zSnNqaTZ6Z3FPbVZWTllDUkp0eGpoWTN2L2hJWnl0NnplTEhy?=
 =?utf-8?B?bkxpS3BRT0hOTFpKR3FLeEREcTU0K29Va21mMm5OL0JQTG5TYy9GaFBpaEhu?=
 =?utf-8?B?UXROZHA3Ni9oU1hCNHRFdzF4cUNUSlpFaURPVDViZGpPTVdTL3Y3OGhucTZD?=
 =?utf-8?Q?ZQBhqXMzyxK+unKI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 222b56f9-0c9c-404e-35bd-08df558f5f90
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:18.3075 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 25pE4/mF8Zu0/cF4E2g5AVJ2YZRtGT4U3KL8cv9LLUNVSXiWRneDrvG5fy8V6kyc9N2ApUfHwnPesBo8c+ypZc+ZcgGIPKu0gK/bNYRyleM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB6228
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A sector erase must select the entire containing sector even when its
address is not aligned. It must preserve data beyond that sector.

Use an address one byte into the sector in the Aspeed erase test.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>

---

(no changes since v1)

 tests/qtest/aspeed-smc-utils.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index bf4db50d79d..0b3029a0ac5 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -269,6 +269,7 @@ void aspeed_smc_test_erase_sector(const void *data)
 {
     const AspeedSMCTestData *test_data = (const AspeedSMCTestData *)data;
     uint32_t some_page_addr = test_data->page_addr;
+    uint32_t next_sector_addr = some_page_addr + 65536;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -301,11 +302,19 @@ void aspeed_smc_test_erase_sector(const void *data)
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
@@ -314,6 +323,9 @@ void aspeed_smc_test_erase_sector(const void *data)
         g_assert_cmphex(page[i], ==, 0xffffffff);
     }
 
+    read_page(test_data, next_sector_addr, page);
+    g_assert_cmphex(page[0], ==, 0x00ffffff);
+
     flash_reset(test_data);
 }
 
-- 
2.53.0


