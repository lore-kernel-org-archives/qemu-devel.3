Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ED7606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=XlGlqKZt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb614-0001kV-E4; Tue, 08 Dec 2026 19:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb602-0001NG-KI; Tue, 08 Dec 2026 19:57:40 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zl-0007Y3-Jm; Tue, 08 Dec 2026 19:57:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rxKR69qNUOlylAkGm08kR5Msto08yPG9wPzO4Pyxid7jS5BZz4aXfhI00O9VMzYWgeptK3JqTLBaqCS6VjuGewkNVFTMHnN6s8ZNshbJ6vT+VVMe5ksCzFhXQSRCipIcAedpF61Hlgu68oe8sIPhVAhUA5Wbtt9GYXWgLcj5QMYr+g1gIhBgNF6P5OENvpelycm8/vxQPzFJQxsFa7E7PFdGA3mRcRRoxPoXj6quIVO0N5e73J5OP6DZ6LjH67mbYXZD8CQGebcbvLQ0kg+UraPpi+9rTjPqWiFoTgNDb6TludSo9SO9cYdUD7fgIEkX7vBySul+/CAqd92REdKyuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sfJJIFu+0jP391bI4Njc6ewkfvUpjnsUlaj574DHBFE=;
 b=iEdZ4Axo5mvcyqW6hfC7xADtYdGt2Exs5LOvpB2F/FqCQ6vsnfH8Px9WCSl0E17bXBHTY4GZ8kh2FKRUgtLmZKwUmKaQBPd44gVGC5smrosDMduISX1JjHlqQV8YOBkfLQwIbqi+ttC9EDff5WpqsZFVHZ8r000G3/9oC3bEtSVtyyX5Nzy0cpsVQbfN5g6fOai2Xr/bm8fMzi+zr+Ts/NcXtIJAPxNbi+kqS4qQ0//3IYf2iWmotzcAM7jXKJN3EAPkoKzNzLPWuBqFtcrTHm6M+pJBcAEwwu/mzfCcnTLxy2kw/HZD9gK6GYrpbjhpuaEI3W4GhmsziXi6e2dWTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sfJJIFu+0jP391bI4Njc6ewkfvUpjnsUlaj574DHBFE=;
 b=XlGlqKZtxcP6K4TTFxvdufm19iSQ9qzvRpdDE2PnW8Dyd6UTXLEPYhAsRXX24criN5+jkNOjWlUh6hN1WWFkwcRMbysL1xVx2eM3E0Y7sP012TXHHbDbpWem9trohTapXZ2F57d5FqRMszpsJKlVnIcAYWShAQpU6I0lDAdX+wjF9PaLr2KmQLOpEzWkfRaNQmSXTEQgXY6VCoEo+AlFMxowIsa2A97ZvYunJMhXOpumkmw0xVkiGCEvwH9v0T6Udbzd37PF9dldar9ulO7zzcnXuEMSy2cMgZZPZZ1FBQLu1syVvyv++qNJtfvMmKAeEWCooJ80GIM9WQW0uRSBLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI2PR02MB5851.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:09 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:09 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Fabiano Rosas <farosas@suse.de>,
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 07/12] tests/qtest: Cover m25p80 programming geometries
Date: Wed,  9 Dec 2026 08:56:27 +0800
Message-ID: <20261209005639.2765223-8-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI2PR02MB5851:EE_
X-MS-PublicTrafficType: Email
client-request-id: 64cfd321-f022-4bfe-a7e9-6ce28dba6029
request-id: fe08f573-c2b8-4ef2-65f4-08df558f5a07
X-MS-Office365-Filtering-Correlation-Id: fe08f573-c2b8-4ef2-65f4-08df558f5a07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|7416014|376014|366016|18002099003|22082099003|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: x7LptsWUnfy5PCnUIVocHK9CwxGmubbLIETIWmJOTiZiAI+zkUsIbpsoGmUzAQ+f6QSVYeo/ykXGEH/6aZtZxbYW9Z5Fa6IuYriwepnAPWprv9WZoOOOAtC5gfSlbroskIJ5yQnYHqZ87AwWfFYfFdZLVhAib+qbfnyVh7yaGBz9AwVUBPpg+DBWVajPa3qqppCElnuC2BDim4FQi+RfI5mmpsheN3EV0EBXX1IN5XnLJCq3sGiydlpEyw3MyGhhAPfnij8X37qHS1N3kMbr9XMHBaHSakJABsmJc6R0bneUIX3e+MR34SafjtrMYDUv2Fpva8OCksimx0b8cU6VavPqtVCgb1DP09y4mwzVPlyRhq3YqfypXP9pE2s2bmVuqzv2A0KiMmm+7KXWjYv76EVQfuodFmsxZaCY+jQyQwkUn92MhCasMMdAmEBUQZ9g5axVblchOBQLzOtRXq+vuWCxoI7F+V41RIRZRg3+zA8ctcCtocYRKiA0aYyHVFWJ5nwhYNGQ1hpVrTykjQLJ5VISxtWOgz9uSNjo+tssuVsv70jww49qlXV2yM2UEzwgSzzKI3SlrXNxnSDXolx28dE81M7kWOvdkrS6ZIW9sFQmavcwWgqp5YGwBoUrXwsUZAeYIfuwcFdu3LLN/Uy1qfXVbKqrV6gDP3tFtTcLjtI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(18002099003)(22082099003)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHl6ZTlLVmJpMlhzejZVM2o4NnQ4OGZ2N1F3RDdwMFhWMG0ycFJkWkpBSmY5?=
 =?utf-8?B?SFJYMXZleDdQZDRpTDM4Ynk0OVQ3T1ZueVZ0ZTJPY1ZTZFc3VnYxdmVNZ0Fl?=
 =?utf-8?B?WU5LR0gyTGFnNXZ5Z1ljVFNNaHNVd29JMHVRMXp1dis1ckdiaGgyYVlMUGpS?=
 =?utf-8?B?MTNoMFhrYU9FVWFidEhRZ1NsbkNJRkJtdTZwNWxaQ2M4cmtpUWhQR2w2bmxz?=
 =?utf-8?B?WVhPK2s1dFZtTW4wdk9ZclNCK0hDRzZxeDV5OU5SZlVNak9QeG1FMVZRWndM?=
 =?utf-8?B?TDQ0cHVERGFiSXB2SHBmR3lpaWN2cmZqMjJwdkNVWVhwOEZKUldkaUh1UXk2?=
 =?utf-8?B?S0s0YXBQRWRMYmJFSk9lTUZLQ2RwRjliWDc2Sk8xNXd2MVBiWXRtTDVhN0E4?=
 =?utf-8?B?UXRDRVpsSjJ1V1RDWFNFTlNYZENpZ052ZzJQaG1MR3JPbDIzOGVUeDVBOUFR?=
 =?utf-8?B?bEExOGUwWXNLSk10ZGtxMFRBUTY5aVdPTTJwK0kzN3hjRFFEUjNWWllYMld0?=
 =?utf-8?B?bWlXYkphTlp1UXFKcjJhdlJyaWYyQjN3T0F1R0ZLY3lhYXk0SWcvaC9XdDFz?=
 =?utf-8?B?eVpLeGQwMHNGSTFvd3cwd1FYcHhRZWhWeVZCem95N3J5M2pzdC9SWTlEaHdy?=
 =?utf-8?B?UWFOVjlOOEFqcTlTVnlWcWxwZE95Ykx6MG9yVGtsWnplbDFaUFpxY0NNbDd3?=
 =?utf-8?B?bWFzYk1IYUlidERNd2NscFV5QlUxd3JzM292V25sWG9obHVNY01HM1BLc2xI?=
 =?utf-8?B?QWFCbDV6bksyYW1FOVZqTmdPQ2JxaGdGandvZkMzVCtUaW5WT1dXSlhERnRE?=
 =?utf-8?B?K3RBcmlsU2xncDdRdWplTHU3MjN5TmFKY3ZlZkJNVWxFM3pwSkJUNHZjQnJ6?=
 =?utf-8?B?aXN2YUY4QmFFYTE2aEJkZCt3OVVKV01BLzZ4M1Z4Rm5ZZWw4MStObDhJQmFq?=
 =?utf-8?B?OXNoRnlwbzNRU2ZYVk1vK01iR2lnbTQvbFl4RUNkNkxZdFd6V05MTjRBSjAw?=
 =?utf-8?B?UEpWNnNUd2VlazR3VUJ2V1ZObi8ySW1KTDNHZHdQN3lNQXVXeVBKOTBMY1d2?=
 =?utf-8?B?Q1JxQWxxRGMxaEpGSlF6OVA5UndWU3QyVEN6UndxVVNiWmlVZ08xVXZxUFJa?=
 =?utf-8?B?L29xUjJGdFVZTCtGUitZSURWWFpsVXUvMkNCcmN0WTJ5eUo2cUpSMk0rQnhZ?=
 =?utf-8?B?N0pJTTNsMVljeldwS3lhU2xXNGhVeGtINi9QL05rakhjL1hIcmh1QVF3d3Q0?=
 =?utf-8?B?OUFlTGdTY3RSdXpmUmJOWVl1ZTFoOXFrbXdsYVBZZ0dhUXFLZmVuQVJYMVZW?=
 =?utf-8?B?b1BHUHhaTmFPL0FTUXVBNmJyZjdHbXJHNFYzdFNIWm85OXlyUWFUc0JUNktJ?=
 =?utf-8?B?c3d6b2dPdWU1ZEhJNE4wVHNxam1tcHR0T1Z6K0lxbFhzY0FtUFhwenJGcjhu?=
 =?utf-8?B?YitxVSt2VVJsV1pJcmxadlM2ZS9HRVV1dGVoT1VFS000TlgwMVNMb004YUtL?=
 =?utf-8?B?am9STkYwbStBWVkwdEpSWjRZdjY4b2VwUG1mMWpGMFBDNUM0UXFXN3ZrSHN6?=
 =?utf-8?B?YTRNcEFFUXpGY1RQOFlFbXR0THcrN29yWjJFdHJOZzNtK2VWOENVbU9GT0xQ?=
 =?utf-8?B?alpYMElJbmRiZkRNTFV1U2IvYUJaWnNmTmZzQXdRVnhHU21mQ0lJNVdqM2Ft?=
 =?utf-8?B?VHp5VEQxU2tIMU5hclhNTGdFSW5FT1hvOVBjRGlldm44YjdxQ1ZsM2MvNWQ5?=
 =?utf-8?B?VTJ2UkVmK3pzL0ZsdHhoY01VdVVhcUgyNUY3dmV6S3dZL2dlWC9XMU9GMWNt?=
 =?utf-8?B?Rzk4ZXVFWEx0ZVpVZFFSYndsKytXVkp2YjJXcnFYUTg5cERQZFJDelZtcjhH?=
 =?utf-8?B?Z0MrYWprOW1HOHh1WTVQWVhObUFINWF2WVlXbjBPOGFzUkNKcHdxa1cxZDRj?=
 =?utf-8?B?U2g4cG5UYS9NYzQxRGxKWTFuZnh1WWRSZ01zYUxHN2crY1ZWY0ltamZRZXZ2?=
 =?utf-8?B?MFd3ekgrOW1HcDVmeThMUWJWQmNQcVh0elczMVV6eGJ2b3R1MzhHbytlcVlP?=
 =?utf-8?B?b3JsMHRmcmZiZWpUN0ZiZk1NNEFYbWcyVUUyNnZjaEtzbkpxbjBFSFNxVm9Q?=
 =?utf-8?B?UW1OeWFlSUtUd3c0Ym5haGpVdnpCc1V6VVFNSnVTc255RVEyTk5vU2F4dkdi?=
 =?utf-8?B?Vi85emhTV1l5NEVYSVVVV1JMMmpVeFNZdlB6R1J4d3JMMkhaY2plK1JHN1ps?=
 =?utf-8?B?N2RFWHFGYVAxYzR6TkVhbVg4ajJYaFFDRzk4S0VCUlpMazBrMlRRc3VLTWE3?=
 =?utf-8?B?akorYTRSYkQzS1E4K1JCb1FOeXdxQWNIVDV6dmNjRjIxVmI5NGN1aER3L3pX?=
 =?utf-8?Q?pHmUP0Y38MWF4Q58=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe08f573-c2b8-4ef2-65f4-08df558f5a07
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:09.0116 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rZsABA8aT+57HlTo9eLEZEUzg8hVbUI5BvUnnTdeUAy4HCveLmcMfFKk7H2ZRxma/9JQ608RnauF0yCxyvEqwW1e+Y2JcqcWhMIbASu3u9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR02MB5851
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=bin.meng@processmission.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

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
index d83fe921534..b3414793cbf 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -409,6 +409,72 @@ void aspeed_smc_test_write_page(const void *data)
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


