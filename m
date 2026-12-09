Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3F2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=lxYSoll0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb610-0001cY-16; Tue, 08 Dec 2026 19:58:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb602-0001Mh-Bi; Tue, 08 Dec 2026 19:57:40 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zl-0007Qg-HE; Tue, 08 Dec 2026 19:57:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dBX2wDpP4f1S5ahx/12ClrZHZUFG79jtjGjsSNGFpQjJu07+FQ2fmAL543H7L59elSHqoBh/VODVZO4tBLao80wH0AXw29c6+cKThHClpWy4dDfA6OrBuwN+FkqWdX+OC61xdT3hrWLvpLoBqeWMtibvYtemMi6eVKMUbrW1325PMQA3PesRXC/KxBkScSITQAsJtYTcw4VTDHFoE8qbtYSjpw4h6MhRybNn8hbBbD8KRD3Vbxm6jpT1lHjJ0iCUksEbbeBMz1cxf/cce1NIqYf1zbElh2eKL92mI1QHDzOUPu5f8T+ouCEbXqVAHAl1DTktqq+W8FayZxD6xbOH9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bha6ptgARSItXvT5aj0GdirkqFaOirVxV/zr7U6wvIw=;
 b=OO4LfrJYkyNxsJbilY2cvw/vXvwT6KMgD1EiBHv/Td3UN3ehH16lXv1/jQ7gos48aRkWpPKKubl/cFDGcROoRJxZKaJI8u4PdwqphJhrcYBuwN9kYe06z+Q2F6RgeCzYwSYzAPDDxerpwho8a0c93ED62RF6NBMsG0S3bpAKTgnaaLXPnz0PaPlzgd8pqUqtSr+htALrnqYEq16dqO7wc4TcpGrNH4I8p3zKUboPiKKFLU88MxarlVNg/FUkEESkBOjapCRpK0Achp58t9WxIimJiHviTcRyrk2VBFfeVTYTDkOcMq0T3s8WzGLvFlwXn/H5GQr/qWT72HuNAu+CmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bha6ptgARSItXvT5aj0GdirkqFaOirVxV/zr7U6wvIw=;
 b=lxYSoll0Lo17PxXyFQ2+YVM0Z0BKgXO+o9FRZjpPRxNNwZgEV/NBoMykTcCouBZbJA2ckwQHtIjJNGnWgsNCgHt1bM8utB9HmnqK6nZqnIL/BSltzUMdCPTF953Ahrjx6R8D3U1gQmTiOcr0mlsXuECwBIm7qpVdE13E5E/MKt0eQ1IQicJAkpovkQ5872qMnZqkuOh2TOYKGSVi13J63IZR9wjExfxiZTkLM1USvcHMLHv3YHuO+AmfezxL7tO77wV9S9SltB781L/o1m6xy788M2jIf+q7hKCbKO56FCkqnfNof5fyDnxc34rPHFi+NwXdC7YszmjnOq04+4PwrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEYPR02MB6873.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:03 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:03 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 04/12] hw/block: m25p80: Correct AT25 EEPROM page sizes
Date: Wed,  9 Dec 2026 08:56:24 +0800
Message-ID: <20261209005639.2765223-5-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEYPR02MB6873:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38c49f7e-800c-4284-abed-c9949073ebfd
request-id: ec49cef5-a81d-4acc-ea22-08df558f56d7
X-MS-Office365-Filtering-Correlation-Id: ec49cef5-a81d-4acc-ea22-08df558f56d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: j8SkXFtV4GdMQeWN75MXXUrqj6fLX50GU/STRK5ILHr0ZdZUyfZ9IbCBKUJNnTCyUN8Zux5kFU7MlzJMvghK+AGzcWWpWtI6vM8LH60MVh1aU5B7rM82nEPwW16TnbUAEQkkqzbVEpAVRqTW7j8QI9Xay/rZ7s/kVbpvZ5e4LwgMvme1HaPKe+9Hyr3Tyh/rqM6Cd8kfRNThdQFASxtrTy11riJFMFazA2txCXiywDnUHJbH3B9KT0JvGU0WOsLmi/569dDm4LOXliSZid2RhZ/O/rAOnM/T5/5UDL7dzZc8eDhxQBXywsbwSUnFo3cOL2fgpPfBBOFTyfwRuSjRTHrv3GgvE95dycReESNsweJhs8hRAACropkrfTyh7K2uwszmjWnavUvzlgKhCuLr6/ODaKUoRJdymFLx8A4ML7iUx4pCllMHWJHYD467Gwwg6Qcdulqk2hObKZU0FengOtJ97oG0P81TwVE+yJhar7rut5NruHuBawPdPBG3AkgK1kueXqXTE3E820Q6XhgvbnfMm7LqdgtbNMgNQ4F8WguejQkdGWV3UKJlw8/L83M3mu95LfAVcsvsbbaH1ZEyF25ejl/epruxG9HfAdUnhhAPurMCAqbAM7A4l7JKdOkW7lpkIBxI4B4oKhxEPwr2VxIQfY0a+nLv4sw0BLQvJ9g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YjVEbXIwUURyV214RUFQWFp5TGFWN2JjUncrSG4yVTdEemN0ZDFMejFuQWs3?=
 =?utf-8?B?Z3BHYU9FYUNXWTdvNnEwZ0lCRS9UWi9VbFhIeFpzSlhlYnpoQnlxMndiT0Ew?=
 =?utf-8?B?SDRCcnRiVzRCWHZ6bjhwbEJhTTJZK2NWQkg1aVB2eTVzcVhnZUJyWndHTHFa?=
 =?utf-8?B?NzRyczNDUEppRlQ4MFYyVVVnamQxTG9IdFpTaVpTeCtidFFhUk9MZDBHcENX?=
 =?utf-8?B?dUdlK2FmK0JaM0djMUlKNE9XeUhpb0wrRWtCTEpUZHhkai9Pd21yWDQxMnky?=
 =?utf-8?B?cUJZejJibkhsK1ptYmhpUFVCUlNrVW5Sc2ZROW45SGtZSlJYN0NOQURYR20r?=
 =?utf-8?B?Qm91Wml4NnJETkFFd21HaDE1a2hLNmdYMUsvNXdxTFpoWlBqUlJlcm9rVTla?=
 =?utf-8?B?K092ajRMUTBYQngvZ3dEbmpCTmptWWsyTGNIcmdDQnFKN3o4bHkvNDQreEZv?=
 =?utf-8?B?VDVoeHhpelB2T29JQzVsOGVQWEFUdVhzSHdzczk1aXIyd3piQnJ6TDNvR2VM?=
 =?utf-8?B?YnVZS2VxcjNQeG1wOC9mZFdPQmt2eEc3aWZ2TWZHQkthS2RaMnVSeDhZQXd5?=
 =?utf-8?B?N3FqeGFTUmpINzR4VlVISDYzbmJNMFR1dmc1NEtSekhxTmpZMVBkYkJ1enQr?=
 =?utf-8?B?aGtvemdTNmllMSt4OVpWMnZLMjZvQmZPZm1aV1g5aDNOakplc1NYUUhhRVgx?=
 =?utf-8?B?Nmh4aS9PSTA3cHVTY0dBcFdXY25MdUZGSmhxQjllZW5VOE5idUJwNFdDVStp?=
 =?utf-8?B?RDA1U1RLU3RyN1o0K0VzZUhFVmFBUTlZWkFGbWhCaS9OWDluUkZ6b1JiVG1G?=
 =?utf-8?B?WjZSdHR3V09FZWMzUGgwMWtiLzdQVXVSU3RUcjczd25YRHpDaTR4cUQ1TTUz?=
 =?utf-8?B?YjlENk5CWXV2OGhXYk54ZjAyTjhKL2FVQzU1UXowMzZMNVozQU1JUTEvSUZu?=
 =?utf-8?B?NkdMWWdRcU00dzI5QkFtRGZtMWlyaGE1OWZnNmtjTFphUk8zNlExcCszT09x?=
 =?utf-8?B?M3VLU3ZDeE1acTREUVY1T1FNcDVBVkRhblczZUVleEtGZDZ5Sll4SU51cU56?=
 =?utf-8?B?VHBVai96Sk42M1ZmT2dNNy93QXlCaExSQ0dDYzY5NHIrNW1adUozOTdPclF3?=
 =?utf-8?B?b2xTQUtrUlFySlRxa21zQ09ITHpRWU1hN0JBYmdCNXovSXYwRmFBcmZTVlF3?=
 =?utf-8?B?MSsvU2czaHdvMEEvSXhocVZCdVdzMDl0d1VDVGwyL0dSc0kvWFo5dGY1M3FG?=
 =?utf-8?B?VkpVTWthTmh0ZHVKWHJYRHRIeG5SNjVkdHY0U1IwWEJTSlEvSVdqQm83L3pq?=
 =?utf-8?B?dHcrK1diMHFoMFZPOSsxeXpIcFAxcDZpdjl2YWFXZHRVSlpOOSsydFZscWYy?=
 =?utf-8?B?YWNSN3RBRnk5YWFyZ1p5OS9NeWtzdlBHTSthVFlBWDQ1NGFpKzNoLzBKb0lm?=
 =?utf-8?B?dFhYZEc3aEtkTDZ2cXoxSlZkRUthSXdsOWFHYkFhbTFyYXFueE03MmliREhS?=
 =?utf-8?B?eFFLMkhiNDZLZHViRVBXS2p2aGIrdW5QWUthR0xHc2Z2YktTVXNVdG1HbmxL?=
 =?utf-8?B?d3Z1UnZSa3VsdThxWmtHMTduWjFRUEExOXJwdWFkc3Y4UGo5cG5qL21sbjRw?=
 =?utf-8?B?Zkx1STJUcnIyNTRRVUU0WGdOeXh2OEk3QlhWZGNXczRxVVB3U0U2S3FGb3ZK?=
 =?utf-8?B?aWFTNkhYSzZxdUVrZXVEL1BncjZCLzJtdzZhcW4zamdDTG5FRU1FOTIrWlRz?=
 =?utf-8?B?VWNIL3JxTVhsUDVaZURRdmgzN3YzNXh2SXRQOUV4TEhINU1GOEdKcU5sVExv?=
 =?utf-8?B?bCs2R3RvdnREZENRQzVpUEhXOTI0MmQxK091VDhCYVlCWGhubFpReWYxTVVu?=
 =?utf-8?B?V0Vha3M5NXR4VUE0TWlZdTdLdkY4SmlMTVBSY3dUbEFVZG5lZ2preHc1OENJ?=
 =?utf-8?B?RkdPTnd4OHJLNTR0RWhFcTZRR3h3em85U1ZhTC91YndMQXNaUEpJSGdoL283?=
 =?utf-8?B?Z3JPY3psYXpYNnU5TUIzaHpmUE4vQ0FQSDAvZ3dYLzFxajEyT0tIMTVzR1R4?=
 =?utf-8?B?VFVaUjFXMlVUNlM2ajViUDhpcGlqWGlqb1JCYUFJSnBaRTZFaHU5eFhSQVpq?=
 =?utf-8?B?UlNGNVIzOXRmU2ZuRUxyU0o5dmZiNVhoS09HWUZyOEU3cDZqODZUVHdJTzNP?=
 =?utf-8?B?cmt0cEJ5d3RDS2FUMkpCdFJZSkZYMXpCcG81TnJNRlpqQXowektSU0t0cmM3?=
 =?utf-8?B?aU4veDd5eW1xclJqeHFXVEVWa1dEaENqd0hRRkNoUXh4djlVdlpPamY1OUln?=
 =?utf-8?B?T1VyeFZ1NmhUdFVaRks1MFdHUDVMbVpsTzV1SEE5NThoNmZVMW15WFJwcjNo?=
 =?utf-8?Q?7m2d4MUL4XOwjzys=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec49cef5-a81d-4acc-ea22-08df558f56d7
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:03.6431 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ES1omjdc4qaT5t8y3itqDw2x7OZN6nm5OZLs6ESzSB65zzQQze/9tILoaSBibj2NAsZQeUxyiPg9J5XU61b6ij5TzRF2s7WnJvX6m3d0ctM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB6873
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AT25128A and AT25256A use 64-byte WRITE pages, but their model entries
inherit the default 256-byte geometry. Set the page size to 64 bytes.

Fixes: 1435bcd6122d ("block: m25p80: at25128a/at25256a models")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 hw/block/m25p80.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 7a57a988c71..f534c13da9c 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -194,8 +194,10 @@ static const FlashPartInfo known_devices[] = {
      * Atmel EEPROMS - it is assumed, that don't care bit in command
      * is set to 0. Block protection is not supported.
      */
-    { INFO("at25128a-nonjedec", 0x0,     0,         1, 131072, EEPROM) },
-    { INFO("at25256a-nonjedec", 0x0,     0,         1, 262144, EEPROM) },
+    { INFO("at25128a-nonjedec", 0x0,     0,         1, 131072, EEPROM),
+      .page_size = 64 },
+    { INFO("at25256a-nonjedec", 0x0,     0,         1, 262144, EEPROM),
+      .page_size = 64 },
 
     /* EON -- en25xxx */
     { INFO("en25f32",     0x1c3116,      0,  64 << 10,  64, ER_4K) },
-- 
2.53.0


