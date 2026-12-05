Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD31606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=cxKm8h5w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZshi-0002bp-DE; Sat, 05 Dec 2026 11:33:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshd-0002ai-TZ; Sat, 05 Dec 2026 11:33:38 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZsha-0003la-Gg; Sat, 05 Dec 2026 11:33:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zn8hYo1EH4j3jOoGeLP4F0djgi97O24q4ZkRQBB1aaYWunOx/TJQqadUY/6BBZ9LgajGmi1xWVQzsYfIDvWs3Id8IcMMu+4cvEtd08cKFmEYSuhT6o8xxgFFmhNZ7rTzxSZmzlebhw3HAQ2YCjr2k9kxnPBI+HaHFP1NgiL4Cd6wcAp9V7/6kAbSgkREAQihP7l8Uya/GaUCQe8/uE+Rop/LyR4U3Gn0Xws8odo5VIBfeXsvv1qvnhWoj6cBEI2PllRT4dys980dFfdaXGspMoT43e9VYWY5el2BuwkUHhIPXI67EugtmAW9cjoDuHEFf8UKRan68erzAxV8kkszUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bYHPjLa40MVLGvAkDpzsr5HX9fp6bHdrT8A1+O8rU0I=;
 b=xzdekpx5NjbZCLZm01bvX6gP6KYodFkqIW69qfHn5sc6onHxApcyCSBMASkroGxAB8aFTOMsKPORQvhOctvtIIorU+Pr1XP0lRpVQlrCFr46U9im65rGG+zEe0FVBrqKAkNgsV8DKW4lDkFLUSxnj+x6Svy5Jm5FCCU9IybBT20jqUofPVf5tEjaz+fi2G/l7MqnWE0vA6rJV8b5cmRFfDczeHBXZvNSfJVOCxjQ7LjOiOKTCFg6vlW6CBWSWv/zLBSmDPtIczJaJeth2yPhro5UgoHrTJtnmrvMjvTBe+fqrmD+N9zIPG95CUXL/WorEjApo04FW2G0TlxThU/qFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bYHPjLa40MVLGvAkDpzsr5HX9fp6bHdrT8A1+O8rU0I=;
 b=cxKm8h5wl6e8pzmOY1fxdPRvHS0FlpeTrpCvWboEMV7vfM4ofUyBjxl/RmEDNKw9640blpl2QlhRvoHRTYG/jVUbNeMcjJ1wcLb7LkofvNTYxK327HBMzbxg5ukFmEO1P74mmjp+HFXWJT2OjbYpV+8h8xCMCX4JU+pb7XP4LEvjc/NMrG/XAV/T+Qpg23nD75LMQAyswNj0/7yz/eMAsNcpCEbsoFFX5pGurNIh+E8bLHcyeYdzzgskkG0ssUMO87qqPouxMQSbJ1i3fdNf6HXRwr0sw5SAm0MnZ4o34kWpbDx+6XAxb2Z4hdXIoz9GhK8H30LaxtA5218U4LLCTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEYPR02MB7733.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:22 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:21 +0000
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
Subject: [PATCH 00/10] hw/block: m25p80: Fix program and erase boundaries
Date: Sun,  6 Dec 2026 00:32:49 +0800
Message-ID: <20261205163305.1623319-1-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0326.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::10) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEYPR02MB7733:EE_
X-MS-PublicTrafficType: Email
client-request-id: 21fa52e7-26c8-4bf5-8061-038acc3a74d3
request-id: b7174f74-8027-4721-d2c3-08df52ed79e7
X-MS-Office365-Filtering-Correlation-Id: b7174f74-8027-4721-d2c3-08df52ed79e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: kl/uxnJFhqnj/GgdqKI5pGCIYQRTU5CbdWvzDdAOu0s0Symk4T9epuhBlTNgAyXt6OG5fRULvz/KQ4lzAxkD/Q1c6HYE9DSRqYjJqVb92QQW3RbYoiOfIQxFuw/6idY0dOaIZva/JdFMXMVP5r6H8sPwKrQNKBtMWJ1f2/WMRNZgrJdk9gEBE20H2UugmhwNs6E3ilefxnWYS8m7+/9KOaW6QuHPDRtDdlz16l5k816Q/gOoyqfm8Do1xUXX/9rRCIKUWqxG5mMeCLtvyQvLG4+CTBw4anU753o/U21GiIQrOXDSLYKyOHjPmMmFEsSiQs7yzT/iSPX55qVTwRpoMYWr3eHAeQBhQfb2YtbCXHslGD2unlH/K5UEScmgEGxmRQYgONWkcppv/g6VIAKb+DdtiJG3D8i90ZW9bWxxh3Ky/Qj8SOvU/1vZ/nm+cYSitQAA95PqnjVcEvv+ee8QG5o8yEUDrkXutegGZCAKsdvbutc7GDSqd58+WGcFcCDkyUoSuGMGPtKm1xpEb4sG/8l1hkNhc+XvGp9JihmxnyV5hLw2C72mILV6aJ+Ptbkys7F0CMvUGdSEkQBwC2/QUn7ibhTtAmF6wTwa73/6vRNpQtGPRoJfY4o6rOJArXXtxcGAT6CnjOjf7Jtkk8qNVBr3OLrNzhxEooZQ7X9BC8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9fWXIhDRxQ2rUQePCxKEbis+WuawyzIk0uhpEH+qyQ9WbJf+kBRqAr5nwt4Z?=
 =?us-ascii?Q?Btc62Niw5tscOSlyJN3JbtGEo1rGCiFvZXp2aPZSrK882XHIii0531I38jZ2?=
 =?us-ascii?Q?4IEhSRJcr1VOHvzPulGxIDMUM4sexllhBBrvGYkVEoPbZJw2suE8iijoECQm?=
 =?us-ascii?Q?hU6qPx3M77qSO9bRnvEKHUgNZQK9UXcHzYndRqgCcpPOl6Tt+6E2RD4a2oiq?=
 =?us-ascii?Q?BDR66LcpHAzKQelZqbqiEmjNHWnzRCtHGRuroXuTL+ovfKBueJidzUpHdGgX?=
 =?us-ascii?Q?nhy1sVl/zgrnioO3AZwqE75cfUpIUxASkUS6okYysoyuPvBeunX9jfAcqXnh?=
 =?us-ascii?Q?weNjETEdpiwD9I0K9IRJ83BmHF9FtMfGybtIlUnwx5EV5B25FGv3GpCsJnnV?=
 =?us-ascii?Q?LFwg3qxWCyfhGxHChqcxI0+znmu4rV3fePA/d0ez6TB07J0w/W9FG9RktY8Q?=
 =?us-ascii?Q?4RxXdJPDCxX88CEReWRBOYlJSqH3WQo+aVbSaGe2+6Y82Fm03k5F4J0Mw2Sa?=
 =?us-ascii?Q?P2zzFmYbMgNHRuDkMQkkdQQEkBBLLXfg7TF87Qb5Mrjmvpcj97WlaKKrkSAL?=
 =?us-ascii?Q?wGmEa5Cxzh6kYlI9WwyXF095WVA1Dy5UlKRGmEMF1HFQiTrYxwiBOHn5p22K?=
 =?us-ascii?Q?FyYmuIP3Wx6WIuQfv6I12SpwSrkZH9RiCYt3coLYrow/3bEYfApyKsjDDQaL?=
 =?us-ascii?Q?2ReHhIxOxv+GyTNQfwQ2gKd3ADgxN3YNDI7CMHgY1aLu7oqvCCCYaqICLHAZ?=
 =?us-ascii?Q?9jEDOsY+5xKvQw7ZB48L4f632Yutn5TrlOqSCPzGxJWtn38M8+xCrMtPGvHt?=
 =?us-ascii?Q?6otsku5a0n6Of/S6YU0RWttzyp7gv8iwOE85XL9s5p5V8NkjqldyuXmZEquH?=
 =?us-ascii?Q?PzbJFuOaAIzi/KlvQ1ij6Q4WBIfYdJwY8EEBzoHiF5Bxbh6A7dqQ5NNry8t4?=
 =?us-ascii?Q?4ACDdAfDrPh2Hg7s+kE9IVyDa8y31qEVRSb/8dJRwHtrg2ZTtexRrBZFA3CE?=
 =?us-ascii?Q?m8Q7Fqspa+hVFQJQ96HO2k0j4vnTZHf/2ZebTD6rFw7RhWCONasscvSVowEn?=
 =?us-ascii?Q?yjBgayNzWU/BhI1gwR+wbEnIpk5dgJL1q/pPiPhm2MYuLwlItGnrMDbfbpqn?=
 =?us-ascii?Q?/96rzVGS+KPHgxN6y7fzYshZV32hQiyRzmxVrMTvqkC/2CEFPMOviUI5B9xK?=
 =?us-ascii?Q?/bo66KN3mlBf63U6Ur6FdqLz1p4bJCd/Olnnu09KnG1uIXBtaTcX42Brbq7R?=
 =?us-ascii?Q?CobeXHpnTNZLzkQUEcSUJzHjIRtrvjpCTsA3sQX50NVUDPM0fczwNbPGAFZO?=
 =?us-ascii?Q?SjQiEqFmp/1ZpRJuQf4gHlZByeOne1f7CVlSoexzMr9hReLPLn5IQZ43i2Lj?=
 =?us-ascii?Q?0yHzUBVPFEX3h4VetEVzloIPcMOsYOgeoXBAW3Nmf5BD3pLwnocWLA5v8gGd?=
 =?us-ascii?Q?yKaXITrWXAAmyQ8pC1CqMxJNxwdGYsDsgZS0UxlFguXm89UAyLw2riL0ym+X?=
 =?us-ascii?Q?YNox/B6W6S+HHNMUlqqLNcIyZ9eUdXJ6yL+iEcGSt5APyIV/a8XVrE2fw2Hs?=
 =?us-ascii?Q?fj/XS0PsLIkSwkmOU/0W4kdvLhQuo+WmbaAeB2rQ6gvgEfmDFPJlUdxLMSOH?=
 =?us-ascii?Q?uyMrYrp/r/2P7qq3OX5k1INp8slIcoJ1GCzFF/DVXnaZBMrI/NBrBtJeRVfy?=
 =?us-ascii?Q?z0WSNpfyrSM7QvbAUfyNkK4nnTMXc81dfRhNZxOv0Ihao2zVHsfIXDAH/LBS?=
 =?us-ascii?Q?Pb6ixN9t3pLyOGwL5HUQ7mlhRVmPL4s=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7174f74-8027-4721-d2c3-08df52ed79e7
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:21.7807 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ndqpQfAxk6hsMW6AkLC+6PDxOgpLDbxiaj9pWu0p8E+tRRE2A4K46lRFYbviCoY8NnGcFOBlkc7eQTw2p08MhBKx99tTgk9EcCv617TLuvY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB7733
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This series corrects fixed and configurable programming page sizes.
It also wraps page-program writes within the selected page and aligns
erase addresses to the containing erase unit.

Qtests cover programming geometries, page wrapping, SST AAI, four-byte
addressing, and unaligned erases.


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

 tests/qtest/aspeed-smc-utils.h |   4 ++
 hw/block/m25p80.c              |  76 ++++++++++++++------
 tests/qtest/aspeed-smc-utils.c | 123 +++++++++++++++++++++++++++++++--
 tests/qtest/aspeed_smc-test.c  |  59 ++++++++++++++++
 4 files changed, 238 insertions(+), 24 deletions(-)

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
branch: m25p80

-- 
2.53.0


