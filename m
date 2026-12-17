Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B69606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XbzXlGkD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IK-0001Gp-1D; Thu, 17 Dec 2026 05:01:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IG-0001Fm-AK
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:01:00 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IC-00063Q-Db
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:00:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FoRurOqa8XAR9xA988P2IEWDNGKHyzoAxE+TAPs84+/4dWGbM4esUkQmLujErbQhKfSA4J5yyhfqf+lKocpfOsFx0hM4pW38e8bKECdT8zzEsoQbj8TKdroUFP0XS5QRVNv6z77cwmYsHkYoHypHbedvMAu30cNhnG8J5z/N3n2F8z2MfTfj1nlZeczGIlAVGrE5lf2U/PNTqtj4Q0CvpugK5JIMFF8HkKAWpLwmfjmIITDS1Lg8z5/QmVOFrQRhNVzeKVLcZyhx2ZkvUNAQA0gNXh+8Pmlt27Z1BRmuedtXvE++RT+Qg1yxS8RIYX0SFFJmca5F6QYTh9u0lN5Ydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qGeivUBJ16BhPGR3/uGEvyDwXyPofw1Q6SoOMK6Yxbs=;
 b=AJysyphMVFSd+7BXH6DI59bgFH3qtqRyDXnWgt1DQCIW4j00Y4LDcsq+kWCUahBkpNMSeY2092uUEdVdxuFr1bhmeYfmSMblOqGrrFzmt/fKUmkc7Q16PUHh9dRf2NT55moWicVMng4xcY6mDUZiAeKU29iFQqMNO8m+SpmDWJaWV1+3D5UMyMV6FVghD1BM+swA+XZ828TqvcjWvk9homz2xY94tuVLBb3X11LzVbfUkkYE6sUBcxpjulMjEOnVDhOPUMZhRqbbT0G5lY3Y/Rivdi3OCTInUbAWj68ytbDqYLzVCJSYcQaf+I/42ge8xqjUGI9G6YiKu/VScES40A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qGeivUBJ16BhPGR3/uGEvyDwXyPofw1Q6SoOMK6Yxbs=;
 b=XbzXlGkDnPNSPgpR8pwnc4wvE3IwZ2dDMVIrgX2X2jOxQII5UgjFQ84XnbcPa2XXeCcNUqeXhlfo+U+BosnXEW4feV7CcDWGnJ+/6IKb+q6kAyNoRjDB/wdDO/4cCrijcPayJ7ot/TDxLcQ5n8ptAH4FDDyFZMs6C4Ekmb1+5pBu0T6cfA8gHhtI9UDPCyIxksze5qfJsR61G7qW1M2t1iAZ30T76st20/NorBALD3mpHY4bh06pYXdROxRUvUg0LKUwJAoEtZlr8Wd0Q7P/PAkdkAvjUF/JFvec8C0TevYh7gu13iLRztQhzcDY8O0HrRYc1iofgtGIcg0dBxfB8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV4PR04MB816561.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:46 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:46 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Radu Pascale <radu.pascale@nxp.com>
Subject: [PATCH v2 0/7] Add i.MX95 machine and EVK
Date: Thu, 17 Dec 2026 12:01:08 +0200
Message-ID: <20261217100117.2401617-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0031.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::15) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV4PR04MB816561:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1f710160-472b-4859-8239-135c30b6a75a
request-id: 2df1ccb9-f70e-4558-7d0d-08df5c249ed1
X-MS-Office365-Filtering-Correlation-Id: 2df1ccb9-f70e-4558-7d0d-08df5c249ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|19092799006|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261022115727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: GSUb9Ag1TUT8gJkGst1qcKe0YMEgtx/eacBux2Yy2dLv0dy8IDYnCsLzYgEMtiEuLOgIdTJc8ZfjiPlzb/0njHCsunWirmngdj7vLpMz0ivFKYCzKQoinaSZVpNwpdyP3s0EoQsB/g6d6ig73JSvm1po0Hd7JwVHxgkjx9VNWvV4AOf/KhIJbVqN3miM6YXqmHbvxxxwEk+eIatQphrMK3po571SQIM6Q3z9B3p4bGnuWoAtO2EPB/Rqou/xnK8wSnKV0J+L7o7Itkmu1AgdTShffmCE/3Bz4ZlU+yPwxKYpHxqN2qfRbC9II8poJHbhfdHqc22tpybqqmcF4FJTkSRzKzBKcf4h6eOwKGcQqFIVusqHPc//mNssb+jxnt+bsW8+rLsyJGih4vyMk/eP1hA9o6t4JAa2ZDrtkDglsSMvM4ty6j+VIFHb35fSmqyBeLTbv5kulacxl7dr4f+BYWiPFqqMe+4TgCTJu2Pil6r3ZgDAuXaPaHRR/ZJef5dHUvLEznyUDoC+E0fs71RiI4UwRu+37hDZ+dkkZGQ3dqfilRIPaXNs0/zqAh0X82l3f5JRjE6O9RYQdnFGo/aal8Qj/OoSWqc6uvovDDFT4ss=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4HYYTwSSfXjFtRVLgI5OOV/6KOa2Sz/ighOm3OteQz10B1I+1XS+AHzi/jks?=
 =?us-ascii?Q?OlyOlOsMQbfXqgSrEBW64SHPnFRlWRpN+k5lkfTT9Y7qrzR/6UL7rnoB2tgl?=
 =?us-ascii?Q?09+1hNDKUc2AM7tXT8bIqeokzEO41L4olK2uweBPk/Ywl4FP7+YK/M8k5/6g?=
 =?us-ascii?Q?AfHH+ej43GAtRgETngjmUhsJQ8MtQkGFIPFIZMtrikueHq3rnoKZYYWru9vT?=
 =?us-ascii?Q?IpH4XHXe3YsYc22saY+2KCcSDkTP0n03Co6q8kZGEy1tCgB1pWJxklrPk9jF?=
 =?us-ascii?Q?q1z82/FAzSewf6jt9m9oHUBIPIX5D59LTwjzxSbvilxv/zWTNV1dVKhB23k/?=
 =?us-ascii?Q?wRXKiZcLwR9s8aK0zAeGWzYPjCxtFHg8iqoIQUXhyGWxrkYFRMPpRF3c3Mqb?=
 =?us-ascii?Q?lL7xrS0/fuyd4ykKZFmzPEX9mM+pZExF/TjOovOA/k1fPKwN6qOTgvb84ZB0?=
 =?us-ascii?Q?SBg5uEVWPdHlpO95wvXJs9drKofxmMsvuvLqTJOp4Bxb53lvJQPQRwOS40cB?=
 =?us-ascii?Q?ftmh+g2qyvLh8M4PBVqqyduBnjWxqrYapdnObo7xF7DDIKmDGighutRnLVmk?=
 =?us-ascii?Q?Ylsghw+0lLRlWzWWaBSJ22KhkS27Z/Ebv9TGSca3xYYdASsvztFcMz6qyHL5?=
 =?us-ascii?Q?CVl6LvekiBvX2gbNgqrTIfE3aCIe2LXwEpqoDWgkqIaPazckUkm0TFByhNwE?=
 =?us-ascii?Q?X7mI/58NVu24+jFSyXLbeWAbK+X5q9KM6STSSAF2EbHVQd2od62FzUWBPkz1?=
 =?us-ascii?Q?oJrpqMCJUqoECQsC0dcuBvJc10EO60xr+IXk2gZ9YJzGEPsxYpbpsI4NgA46?=
 =?us-ascii?Q?i60ZRwmDSp8GmibMnwVXXrVTwrP6bAPK4wFFQCewbolF+6ZkKRYwbI96AYde?=
 =?us-ascii?Q?irJ0FYgPcOV1k1zWnQav/0ZEM0VHAFl5T/VWGECsC+LnmqFUKU6OE5UUDGZM?=
 =?us-ascii?Q?tiSm2uG7gSpb7UTVtIdfRbOP0UweHmrilMxaf7JIe3enLxEVPzaqkNMuYiBS?=
 =?us-ascii?Q?to+Y/Qy/XLfLesoHRDMdt5Aolrb9uvO8ih4oQ38nkwbmmNhE47eGoxTuuQt8?=
 =?us-ascii?Q?hc3173xoDJjbf6F0l278AQm6WpYSeYYyo1JAVpEsZ3PNp8hRGwzC3aAZ6luF?=
 =?us-ascii?Q?1x1kyKyyvc5ob+gTd0cKSLWgYbpPHLK4VMy5YNp8s6k8TiakUOV7B1+IhaJA?=
 =?us-ascii?Q?rEAl2S+6JqdRQJ7FYHnyrIB8ktghjnldSoukJt+aLev7k9Sm6b10tKUi40u4?=
 =?us-ascii?Q?kygPpa8K991TLfLFGO8oPDEIDNyuIptToUQijJokdz5H8gt5oGcZbHSSikhv?=
 =?us-ascii?Q?fAVt50/CggcNhF6rN/j9zB/7BbU/UAkDeuLK1mrv8bE3Lt/4MEptC09y+Wep?=
 =?us-ascii?Q?g2Fa/ehvNyLbtlEUHDv95JtYMcXJjXO3A80nQiD0UP+KzLiJn43eq60NzObG?=
 =?us-ascii?Q?wKmPC4y7UFH+M2cqGqP8SEfZ5FYP7LjAiheEWS9SIajJkUhGtU2l6WQTsCYh?=
 =?us-ascii?Q?PEl1bUf53IIO7VgOZ8735ONH+5t6xeW0yfqMxq815Jb0n1/SYBdeaPa5+ZdE?=
 =?us-ascii?Q?2Kgx4M6HCAx9ik63Q/QJVFjw42GX9X2SI7yPOg1jYJFb3DQSr/5gpW748OJj?=
 =?us-ascii?Q?wJUAo0tHYvprLEBD/Ws3ns6YAFRFO9IUg7SOjv8uE0hMLsXKbKVygCzUdWOO?=
 =?us-ascii?Q?2ffyOFNhQQGzbhNM6KyuwvAVXX+pg1fJzNJde8WaRhRraow91JvMMSiflGae?=
 =?us-ascii?Q?MJDCP0+PWg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2df1ccb9-f70e-4558-7d0d-08df5c249ed1
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:46.3950 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1b94cvxQ2nvb9+zYZsT/J7tyKvJ4xjuk2Rnx2X9TmdHTEY9xHi9JuIZ3PStsWE3ZBydgfOxHRVeYepk1w96/wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB816561
Received-SPF: permerror client-ip=2a01:111:f403:c20a::7;
 envelope-from=radu.pascale@nxp.com;
 helo=PA4PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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

This series adds minimal support for an i.MX95 SoC. `imx95-evk.rst`
contains information related to building the images and running
the machine. Note that the Buildroot configuration mentioned is
not yet merged in upstream.
(https://lists.buildroot.org/pipermail/buildroot/2026-December/818265.html).

I plan to also provide a functional test once I identify where to
host the images.

This was tested with the above Buildroot recipe to boot the SM, SPL, ATF,
U-Boot and Linux chain.

This series depends on the SDHCI fixes in the following series:
<20261104165927.678833-1-bin.meng@processmission.com>

To pass `test-hmp`, the following series is needed:
<20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>

Changes in v2:
- Drop uSDHC changes since they are already fixed in another series.
- Fix VM state and out of bounds accesses.
- Switch devices from legacy reset to ResettableClass.
- Add missing access-size constraints.
- Fix memory mapping issues.

Simona Toaca (7):
  hw/misc: Add i.MX95 Analog module implementation
  hw/misc: Add i.MX95 CCM implementation
  hw/misc: Add i.MX95 SRC implementation
  hw/misc: Add i.MX MU implementation
  hw/char: Add i.MX LPUART implementation
  hw/watchdog: Add i.MX LP WDOG implementation
  hw/arm: Add i.MX95 EVK board

 MAINTAINERS                      |  18 +
 docs/system/arm/imx95-evk.rst    |  84 +++
 docs/system/target-arm.rst       |   1 +
 hw/arm/Kconfig                   |  19 +
 hw/arm/fsl-imx95.c               | 874 +++++++++++++++++++++++++++++++
 hw/arm/imx95-evk.c               |  75 +++
 hw/arm/meson.build               |   2 +
 hw/char/Kconfig                  |   3 +
 hw/char/imx_lpuart.c             | 565 ++++++++++++++++++++
 hw/char/meson.build              |   1 +
 hw/char/trace-events             |   7 +
 hw/misc/Kconfig                  |  13 +
 hw/misc/imx95_analog.c           | 243 +++++++++
 hw/misc/imx95_ccm.c              | 475 +++++++++++++++++
 hw/misc/imx95_src.c              | 405 ++++++++++++++
 hw/misc/imx_mu.c                 | 458 ++++++++++++++++
 hw/misc/meson.build              |   4 +
 hw/misc/trace-events             |  32 ++
 hw/watchdog/Kconfig              |   4 +
 hw/watchdog/imx_lpwdog.c         | 309 +++++++++++
 hw/watchdog/meson.build          |   1 +
 hw/watchdog/trace-events         |   5 +
 include/hw/arm/fsl-imx95.h       | 361 +++++++++++++
 include/hw/char/imx_lpuart.h     | 174 ++++++
 include/hw/misc/imx95_analog.h   | 139 +++++
 include/hw/misc/imx95_ccm.h      |  87 +++
 include/hw/misc/imx95_src.h      | 221 ++++++++
 include/hw/misc/imx_mu.h         |  99 ++++
 include/hw/watchdog/imx_lpwdog.h |  78 +++
 29 files changed, 4757 insertions(+)
 create mode 100644 docs/system/arm/imx95-evk.rst
 create mode 100644 hw/arm/fsl-imx95.c
 create mode 100644 hw/arm/imx95-evk.c
 create mode 100644 hw/char/imx_lpuart.c
 create mode 100644 hw/misc/imx95_analog.c
 create mode 100644 hw/misc/imx95_ccm.c
 create mode 100644 hw/misc/imx95_src.c
 create mode 100644 hw/misc/imx_mu.c
 create mode 100644 hw/watchdog/imx_lpwdog.c
 create mode 100644 include/hw/arm/fsl-imx95.h
 create mode 100644 include/hw/char/imx_lpuart.h
 create mode 100644 include/hw/misc/imx95_analog.h
 create mode 100644 include/hw/misc/imx95_ccm.h
 create mode 100644 include/hw/misc/imx95_src.h
 create mode 100644 include/hw/misc/imx_mu.h
 create mode 100644 include/hw/watchdog/imx_lpwdog.h


base-commit: 6138b8cfc6ac981daf750add0df09f933259186b
-- 
2.53.0


