Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682DB606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=jyFUWqv3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb60Z-0001UL-Vv; Tue, 08 Dec 2026 19:58:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb600-0001MZ-T2; Tue, 08 Dec 2026 19:57:38 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zm-0007Ln-0f; Tue, 08 Dec 2026 19:57:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TOnhZa2EX6SJNPu2N3q9B/x4kCFthjyYTDOCqR99SBSO/tthMJcrdfqIvwOE6PddXKyu1hjIICpGYDg0x28Bk50gqn6qFmtEnxHxYpfOv41alLa8CJMn3V6m6MDqWe0p9M9/sv9IaGWzkTY1yALmqvovakADiWjeAJtGIL2M+a1KWZ7uHtd1oJkLOf696NMl+XvOhpm9vLjHiNufdqKSM/XqPjOVTypemP3ISshvMtocmKHCDVEJ+YMgI17ATWUmm4A7AzWGtTRLeY0cL1SbdZDJOUuo+iPb8W0V4vuVS1A4RpFTSeEKIHLV7DwxCNmpBxxkT8qyq1w/SgykadTluQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SCyhFFpm0I9jQI3TlU/xXEk4KeaLcSOQx7piVf/RyJY=;
 b=UqT+o9M0Olmdp5bBB7E0jQROlOTnjohO2lWu+/qyyMt66fZHUoyZhuvbdcUBls99rLjmxjH9RAt9kmVjEicVOm2R+8RLhC8nL5mXfSBfKg+e8GY6AAQRcDp6/jjjPzKynA9iPLb8U9zfKrqHzk5kP8M88qjoUab0KAXF8HlPtujzn3BrtmkIYEn7Logqhh1ywXpCds3MUWaVD4YI50hBBFovVUnYVtpP1TDZXFn+V+aQLGdh/gq29KcQRuJVQKwuJMEsgZu8s4iWqpxaTCr/nSD+/QXLPF77QtXQ/cOInJ75Kq51K0qAKYtW5zifpcyViBUDFz7IIHwIE9btoRHVgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SCyhFFpm0I9jQI3TlU/xXEk4KeaLcSOQx7piVf/RyJY=;
 b=jyFUWqv3EA4Iamxqmsl2Ko+Q0Yyh/LbwOrsf+RC/tQiEr7Wo7qWicQyccmPV2/A+WfQG/mkvTVbTei9isX4PBGVt+wHxyxhrQ4IdVKObXiG33z8r/u/Y7A+UjqA8hixALkYWc5xsDA/OuXC3hGgDSwzHv4lk28hpyjHe3+bPky9uU/9zGWfyunHWLb4HmWySy9x/UaXt8FL6xUHBFcA6YLZE5hq2CenvcaG52fY0ZAnA5ziQxe6bjc86fdXoA2xIzyyIhzDdcOqvkyOyiiYgTeLhMIzsrg/DVNr0qNjfj2t0xUm2ZDIlEhn7z4CLJdTCPTNEUBU5b+j/9GOZP+2VZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by JH0PR02MB6780.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:56:57 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:56:56 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Hanna Reitz <hreitz@redhat.com>,
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>,
 Kevin Wolf <kwolf@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-block@nongnu.org
Subject: [PATCH v2 00/12] hw/block: m25p80: Fix program and erase boundaries
Date: Wed,  9 Dec 2026 08:56:20 +0800
Message-ID: <20261209005639.2765223-1-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY6P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::15) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|JH0PR02MB6780:EE_
X-MS-PublicTrafficType: Email
client-request-id: fb7634ec-5de1-4682-a9b8-54ec5433c35c
request-id: 34a8e2fb-9162-4fa1-ddaf-08df558f5258
X-MS-Office365-Filtering-Correlation-Id: 34a8e2fb-9162-4fa1-ddaf-08df558f5258
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|6133799003|18002099003|3023799007|10067099003|56012099006|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 1x9iOjmobRzoPxc0BO5hy/rQqWfjp+KJUYchZbRISa+F00x7no7VxWhBXaGI9IWuwMEKn3ZE3s5rO9tXd7RqNRcz1LWtNFn713P1HuPN34Wl7u3tXyXbInNLOy+PAPKxoQSM2inAwo74wVSi2P6HMLM72c9UFSlt+sEZyMYW+HJcHMLRMdJ76CUefBmsY9TU+0KoPQBLDrFmxEHKolfbCdhizbiwlIW99hLINWmmNXosxv3gEXpkf6j8avdNiae9RiwIcNnbdc6Xk94XznLdD8oRsasnN2VI240X0uIwj1DaBCaXyEr2spKKQpSMEK2r0nXRx+r4UNcVgVieatnslb3QAU04+s3E4SeGBt1mRRW/50d7dfzASAO9ZpSbc0Or1x09u1yinLZ7SbcrMJj2iOe8IhQLOIX5X8g+ZPv2xJ4CU+tDgNN80K50/nwlZq3A09Nu3mBZbnXRrdAAMsTtSuWkn0iqm73TJN4qmLZrw1/iv4xzEC4+PAWAXjEZpdXLKzx8T9eQkuycMh0t7lotaUTGHWe9CS6X+DHas5eED3g4gRHyHkFlR3Grs75UlFhO9gw09qanj/708CtJ8WankAd2u2JW2PWKVEcPA4dLygUMBbdetdi8JoQnLMb3Ig68olwnZT3tYiTWXogLYEV/oFVOUSk6y0jSDZJi+w2RvII=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(6133799003)(18002099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUVQWVd4Rm82b0NKZXpFc1RFcTZXMUNndFZDNEdzOUd6QmtLRTB4VEU4bEQ2?=
 =?utf-8?B?MVB3TDRZYnBjOTFhakYrMFpyVlVBQW4xV0xJWjVIMmlQdnFpaFhnQjVNYVdq?=
 =?utf-8?B?dGM2R00rTlpKVjdnT3FncktPamVNQlVPeFl5N0d2MlRHYjU2aTd5UEFTN2lw?=
 =?utf-8?B?bVVZbEc3SmRzVzE5bWQweEhQa0lNZGJBZ1BZbmh0K1Nkei9sTkxMcWFGbEgy?=
 =?utf-8?B?d1UzUXdMTzFEMVRlK3NBemZsZCtJSU1FUnVaaTg3LzNhNG5vckJGUUJFWjhJ?=
 =?utf-8?B?OE10OWlsSDNJVzhDMGs1VENRelN0RDlpam5UbnprS3hkR3lnYnIwZ3NaeFUx?=
 =?utf-8?B?Ujg3MkRickxBcFozRHM1TEVKdFA5b0NKVnZqQ3pyQUtqM1MrMmdhbkhVN3Ax?=
 =?utf-8?B?Mlh1bjZUWWpkbU41WHZvYStjS2tWa0tmL3ZmeGxqeHQ2UkxTczJIelRzaEFw?=
 =?utf-8?B?blNEandsVXlmNXVma1U0dXZlWUw2dUJRcXNBMzNsV296UldJLzRtcjVUV0JV?=
 =?utf-8?B?TU9scEpZL1gwWXA5cU5UdzJiZnprb2ozRU5Wc2FJWGxCWHF2N1VkaWR2M2JF?=
 =?utf-8?B?RjlDcm5SaCt0Z1ZUZTk2N0IyOWpVMUhvUktodVJ4cXpSUlUxMjVBNm9rWDlP?=
 =?utf-8?B?MUt0L1R2ZFgvbklGQVlYUnJGL2dpekRwUU10eHlaQnhrTVBTdTMyMTA1SnNy?=
 =?utf-8?B?YnI2MmNyUmxhTmh5WXkrTENvT0NsOTdlWmlZM3hOT1d6ZXZnMXdTTUlac0Rp?=
 =?utf-8?B?RVFRcjZJOWYrQ3Njc2p6Y0xBUVU5Lys2eHVMZzlkZVpWanp5djZQcmlNeGlm?=
 =?utf-8?B?SUZabnc2RTZGVDBUMlhBbHYzWWxHeE9uanlrZ2hxaENiQVVLMTRwQWlMUXVI?=
 =?utf-8?B?bVBVZXA1c0pwV3VWcGRiYXUzNGkrdFphR0hyeFc1WTBQbVFTUnBFTnlCZGpR?=
 =?utf-8?B?R3JHV1BudTFTTmtIVmFXWkk0NWNLNHZhUU9ZaERVQ3BaNVJvZkpoMzdPRUY0?=
 =?utf-8?B?V0hDeTJFLzF5L3hwSVA3Nkh5QW40MHZnNFp1YU5iS3pieXJKMHliQ3Rycmhy?=
 =?utf-8?B?MWVuNHZMcDB3bFA1ZDZ1Mk1qeE5YTzRLUmdDamdEVGhFbklCZXYzaXhRNUxu?=
 =?utf-8?B?QWFkRFczZE9Xa2o3OFBrWWw5Y205R0R4d2VMS3grcVhqSTZKVTdnckpxVjF4?=
 =?utf-8?B?Wm9qcG9JKzI4dWRQQkxQeDFtR2pXYkFuNkdNeWJNNDNrU3VvRUlLUFVIMXBz?=
 =?utf-8?B?LzNoUGY3M1JXSXZ5cnJBUTdZNzBBMENVZ3BoSDJPRk9kZkRuVTk1STRQeU9o?=
 =?utf-8?B?TmZoRC8xUjEvaHJ1VHlqNzNKVGVvTSswZXkrZXFqMFJ6RCtOcXhPaDQ4RVRI?=
 =?utf-8?B?eXVXb2Z0eFYvOUt6VHQwUVB1blBUN0NCR25CcDJTcDMzYVJSZU5GNnBvaldt?=
 =?utf-8?B?dWM0cjVPQ09YcERQZFZoTk5HR29vcXJ3bXpmY1hxcy9lcFI1Y3oxOXdwRFY5?=
 =?utf-8?B?RHNCSlh3bW9RUzZJSnpBMnVYR1dqaDNUaDJvZGxVOEdKeWp4b3EwWHZyeHdO?=
 =?utf-8?B?cTRhM280SGxqR2xadllMWmk4bU1rZm80aUhoRS9wMU5hUytZSFgvcDhLMXFn?=
 =?utf-8?B?YkJzVWY3a2pkOFE3V29qN2RoOVdRRTFwd3VxOWhWeGUwVDRkNnhESTg1QnhB?=
 =?utf-8?B?aG1sQlVXU0hMNFg5S2RIdjhtMWx6UUlnM0FlZzl5SVNua2trOG9vaVhsTEVB?=
 =?utf-8?B?WExMZUVVaXdUamtnN1BmOWtOenhlRUpKWWtKUUlQNVVieEM2dGxxU3BhNTdR?=
 =?utf-8?B?Y1dLZFcrRDR6UmFXQVdtMEhQamFzZU80Z09OcmJWRHMzdVdCamhyWmFubk4y?=
 =?utf-8?B?UWFPTG4yNE5wVm9jZEdwbUQ0dXV2WHZtYk1meDBxdzQ0eWVzUnNCeDZrRmQ2?=
 =?utf-8?B?VVZmRllIcGppNUFmVjlrc2NLUy8wbzAvWk5lNmJsSml4M2RmZlZOK2lnUkFP?=
 =?utf-8?B?ODZqTS95MnpkaEV1YUMzL3M1bGJybTBmZmg0THJqSjFZKzQzdE9MTXhzSEx1?=
 =?utf-8?B?TFhRa1QrUHExYlNoK0U1T0E4WVJFY1RxbUhrZlQwT0RrM3c2ZEZIWmp6UklH?=
 =?utf-8?B?Q3hpdXlCM1ZRNVJIQUVGUEFvUUIwUG1KcHgzM283cjl6ODRUL2FkR1JzRnYz?=
 =?utf-8?B?R2o3VEpzeXlVdmtjRkRFRkVKbHhjUkpmWjJMNm5GcnFnVlMzOG9GeDdSSEpr?=
 =?utf-8?B?NnlMUDF5MStxbHNRV0tTVkl6a2VQeXhIWXFYYjVOaWxhUnM5cXh0Y0pQYkw1?=
 =?utf-8?B?UWV5cXJydmpEamtVbHAwSmhKME03ME5zbFh1N00wK0hleXhJekIyeEpaeGR1?=
 =?utf-8?Q?HAyn9dH413hqg8wk=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34a8e2fb-9162-4fa1-ddaf-08df558f5258
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:56:56.2498 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Id1Jxmd3D4/jPTuXB6nmMpWVfrUNw4TkKBbD2NMWi20b9auYUWFzrQTGW3B7lx+MsFhDhMTq0/xvqXen/G9nXOvx/5AVMxwmmlSBV9N5FO0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB6780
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This series clears WEL after programming and erasing, corrects fixed
and configurable programming sizes, wraps page-program writes within
the selected page, and aligns erase addresses to the containing unit.

The first two patches are Anirudh Srinivasan's WEL fixes. The byte
programming change also clears WEL after ignoring additional input,
while preserving sequential SST AAI programming.

Qtests cover programming geometries, page wrapping, SST AAI,
four-byte addressing, and unaligned erases.

Changes in v2:
- Include Anirudh's two WEL prerequisite patches
  <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
- Clear WEL after byte programming
- Assert the erase size and use QEMU_ALIGN_DOWN()

Anirudh Srinivasan (2):
  tests/qtest/aspeed_smc: Send WREN before each page program
  m25p80: Clear write_enable after page program and flash erase
    operation

Bin Meng (10):
  hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
  hw/block: m25p80: Correct AT25 EEPROM page sizes
  hw/block: m25p80: Limit Byte Program commands to one byte
  hw/block: m25p80: Derive FS-S page sizes from reset configuration
  tests/qtest: Cover m25p80 programming geometries
  tests/qtest: Cover SST AAI word programming
  hw/block: m25p80: Wrap page program writes within the page
  tests/qtest: Exercise flash page-program wrapping
  hw/block: m25p80: Align erase addresses to the erase unit
  tests/qtest: Check unaligned flash sector erases

 tests/qtest/aspeed-smc-utils.h |   4 +
 hw/block/m25p80.c              |  84 ++++++++++++++-----
 tests/qtest/aspeed-smc-utils.c | 147 ++++++++++++++++++++++++++++++---
 tests/qtest/aspeed_smc-test.c  |  59 +++++++++++++
 4 files changed, 264 insertions(+), 30 deletions(-)

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
branch: m25p80

-- 
2.53.0


