Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46F0606A68E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ZYPplx66
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKK-0004pC-K0; Fri, 11 Dec 2026 02:46:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKI-0004og-QZ; Fri, 11 Dec 2026 02:45:59 -0500
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKG-0006nm-O3; Fri, 11 Dec 2026 02:45:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HStrm1UsxzmWrB67Rbna2yQFKLocIpj/4hBW5ha4qoSThFUdrfN4JSk+bWwAO2boKotiGZKjmL8KR6UGSW/6WZj8q9gVx7uv0zut944RYm8YnqsSVlgNcFixNr/lQduLoCZP5zbNPHt1/EKx/EvfGIAl7coUTw3C9BzP+BfaOb9P6zYveqAnZYhTDdwYa9+hvhsHOXiPuEt5/Q8CDKeYKcMYCloJA5QjZlTCH9b4IrWyK5XWs+/RxrrSAkp8I12H5KylnSObdn5yGVoiy2SlqRzkVF05fsItobc4umUTCXFFT+Kj68LX+ZR2FaQEStmdRjMpCfkeig8FkyC0PzQa1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ais7YbjMQLWb4KNtQCe1gNsF7Behr3cem09E1zuiJ48=;
 b=wFINVRMIolD6KYbDrSbzpArYMMshGXbukuP+j/mRpA983jmhbE4/Id21CaIKFzHxn2klQCmDAVMWvxAb7I2Ps4NpkS3weJRwamsBhcr+6V57nWfNUeYMTht7qFSgfFuU+PnBavl/MxAZLdXp9VcRZE03eZ5ChW1J/I1tVys1HkvhEzMmCM3inj5O2Ai8y9+TcaL66PMujhBu1oPGZig+LNBKJQOwZneJoTfritXZnNn1yB7BbE+OwYxFHJnYIFHBM+MvvR3AZascvj6yPuKlAybqxfGRTRjVsqZbTVj5v+9iR0ivBMuLrWBs3QVZRccDghywHht2Kxl0OWa1V6wtIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ais7YbjMQLWb4KNtQCe1gNsF7Behr3cem09E1zuiJ48=;
 b=ZYPplx669u66+yXO1NLn6l8y/RIdymN7bGldiZEOPgYUXv50Bo/gE6WK8MmYgS3T5ufqTBb3pnh7R8/8OGXaBAsDXEZ+4Pd5tK2dcUjiBCAB5YcjCN6/Jsj5zYiYca55XwZQ+D2FwNYNVDXwQaNIx3j3Ld+JfB5Z2y43Zul9nHv5ZI0IyyAFmWbBRKbANMGHZjj+P9hUMfvnjSkPKo79nfHwgoUjUf/2mY9JdJ+5cHvGix+rv6Z7hGh1tmTTBj1DGbT2GihBzoGIChsAvE5WJR0dGutLEMndCUe+7AZkUUI6uWpAbFU+bBkkE1vC2JfbujzIUvcd0CdKyF6s5dqoPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by BR2PR04MB210153.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:45:50 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:45:50 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Radu Pascale <radu.pascale@nxp.com>, Simona Toaca <simona.toaca@nxp.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-arm@nongnu.org, qemu-block@nongnu.org
Subject: [PATCH 0/9] Add i.MX95 machine and EVK
Date: Fri, 11 Dec 2026 09:46:28 +0200
Message-ID: <20261211074640.1458998-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6P194CA0045.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:209:90::14) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|BR2PR04MB210153:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89b0d23c-25bc-42a3-8824-5df664f78f78
request-id: 41de38a6-f483-43c6-bae1-08df575ac6db
X-MS-Office365-Filtering-Correlation-Id: 41de38a6-f483-43c6-bae1-08df575ac6db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|1800799024|366016|23010399003|376014|18002099003|261022075727099003|56012099006|10067099003|261022115727099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: ngzrPU57B61+9yuxx31xF1hO4cDrSjsOiyMUWwongNyfocXE7wyu0lcPjsKx/3V7+GXcpkGXhLvi1CagQ2nqEyneu4JFTPXCuW4wDiWym3BrS5kRbgVertTwfXc7oCpVuU5zBNk/Tblh6XzjRfuhuu2U51xoeUpQcbE8BB2BZN4mA9JeNUsjcn8rx3Dh2fUxoS3pL/wNNvSy5jpZ/N2VrgH4c8Ih0BxJX7LGM+25W+/07u1DndUtbXSMAZHFaLj5ZHLKgxv5Pn0hraQcbV9vknVubzoMnti8GMIozgBefcaFgi80qHasbtcxikhmYFVJJj4VrU+yKWmeOfy63ZvhajpdcsmHfq1U1Gv7JPSkhbzDclJAbdZLTe+nLF2iyOCn5n44pMFF4F2OB5tIywUtd0uZ2GO0C1A1tsQebWIRs2M4cG2ghwTJ7xyUREXkvulvhLvst2pKR0RYItjuh0yLfC8zsxgjvk0UPRM9JfvfvzpxAxv42zlJFLP2YZquFcXVAe3fonWB7ED205dURP7fTY6isbB0kfVHPiA57br2yh1zKMR9cK+xEVsNNddvjwpTpzvgC+FFU27mjepF0Wrw4/tc7Du0xD31uc2tlXGCHIDVDOcY6xPkNalWlSIkmi11
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(18002099003)(261022075727099003)(56012099006)(10067099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wIlpSdgP+4Tc4rRbvUm9YYzdtst9Ci3VxIz8x8j83AnDfrim2jMIFm/0EtKc?=
 =?us-ascii?Q?miWqpURP1wKLoQNdJLTuC0SkXT+I/HsqFv0alNDAe8wVSOVtsAU2uK4JQgOz?=
 =?us-ascii?Q?joIbvZJm83/UGJhsSKxPh33HDpXRkSDNdvpixQM0QnNyJCYTlYEFcknqVZA4?=
 =?us-ascii?Q?H7QiiJDioA26Iu0HAOFeALrI9k6BjucLpzlKur6huwV/MGRtEvbgZMHBws96?=
 =?us-ascii?Q?L6W7rS0GaVYqzCEGRN7W1lNg+DP7HK6sI0Goky3ohAqbkSKRBK5ASReDJaTW?=
 =?us-ascii?Q?M8VRB0HODUd7lZLNS9lBDLHzR22m06Z5PX4XFqtpCxq1Cuty8hN7+50z7TpX?=
 =?us-ascii?Q?LvcMhWLuMEMiJD5aXXVnAaXuUw7tWGhVHSj8P5GNjHvtWo5kqEoR9ZSCzEDR?=
 =?us-ascii?Q?26cOhKVICex96p5W/nd6p2omVfEtrsMI/b/8v/HQdTg0CErtO8zz+Plv3Udh?=
 =?us-ascii?Q?Uy6VoPNuQqprDgLUERlyE3gRjan0jgh14sxidpMt4pTOIyPrNJKv9yZIyJs4?=
 =?us-ascii?Q?+xoXtplLtmjDdBvQ6AL4y0Z0CmAeL2Ua1cB6lfTwR+uygL7ZjXy0qCcDYEgN?=
 =?us-ascii?Q?bPV/eIYK8xdWXNuo+4kDkZCMXYM94UPIV2ILfq0JS1x4b/qUyJeBs69kGOW6?=
 =?us-ascii?Q?arOw4hTmFlXby96uVZo5csR3hJBVmn3gzQgu0u6xZby34mqoPHEG8oYhkTtT?=
 =?us-ascii?Q?3x9+n4qNMhRVj4U8gnUmLpd9pkH8hpFD3LlHMravd9T2oyF4f1Lwtaxer2dQ?=
 =?us-ascii?Q?3DA6VIDRsGINtKr44CD2bPUofmQTudvQexaGOGZBzb4gFB0VcvMczcVukKxi?=
 =?us-ascii?Q?9PUCMreEG5P2k53bxfGOq2VMzeWD9R88x5SPfhM42QSR5z5O9DaK6kWkLFXf?=
 =?us-ascii?Q?GqaLplvPg16LdCoXqrurWAV1zVintZrX/6B9Dj4JAzktbBRyjoYkGFr8ANSD?=
 =?us-ascii?Q?UhB6HEcfv7kUkheiutv2rWkFQU+3nTgtEoxcWnaOYjkfuMa0AsA1vnu266S+?=
 =?us-ascii?Q?OSNFMCFpVwIf2G7gosXf2+xXirz2WKDVRVbzm+sLEdSGvtJP35SeV7/plpf6?=
 =?us-ascii?Q?qiud3RCHai8f5jNHQosVq11JcFPpo8F0Xnv4Uhuxg0fbVt6/IqNRgeK6oKEo?=
 =?us-ascii?Q?Ewg0NgxsBTv/MzwU+vQlqCUsZU4GQuGn7ioNyWWpAwdrRQqRWplqwi2jTxLa?=
 =?us-ascii?Q?KQ3SsLvVUtFyMTnLkNTZ+oiiV5L9tun8fE9gykB6MIIslxJeQfdcE4O5cHYT?=
 =?us-ascii?Q?fWfaCVNm65i73UvS2ZMEzoMJ37sZ2wh7YXLZGE8RcnSOx6qiqUpF0FwnXhNG?=
 =?us-ascii?Q?uQgDjT0TG1mT6Xng57muTNungH8stvv8zVXdfFLfl97G/hxBnmg4udyknw8D?=
 =?us-ascii?Q?7aCc6TCR/eS+TwmfhZkHXMjo8eQKwtD1SwvLzaZsls1RMNH6ahJPL9owGjRw?=
 =?us-ascii?Q?NDe260XGNYa9USF8pQqxRj/cnKNoS2zCiKZ68bNMyW4tPv8CyF368eRVOlTh?=
 =?us-ascii?Q?q+J0V++qru2NJu/E6dC3dpK93iAAww6bZxjKQzdel5DCSqRqke8h6HLooFFQ?=
 =?us-ascii?Q?y8co1JHr+LmsBbSNlh/lPDeUL0yMOTBKwsTJdl8EVZ63wk4VmLy0hJbpXuSY?=
 =?us-ascii?Q?l6zAojz3zLvS0ptoH4LRhcC+a60YiwmUql5SwMvAUMcP7cSfBTeq6R5AeLua?=
 =?us-ascii?Q?9vt+BBuwLuHV5VE+SvXuy7eXwsIkjty+0oc0NQC4j1l/beFoQaMPCVOml5p+?=
 =?us-ascii?Q?IZErD70eGw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41de38a6-f483-43c6-bae1-08df575ac6db
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:45:50.6629 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WZVBH4CovOHzk448J0Jx2pxaSQedspoqPBD3/M/h7YUnyMhP5WmpNmf+ySpKnKd9FUs9NarwS6O1tgXaGpx2RA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB210153
Received-SPF: permerror client-ip=2a01:111:f403:c200::3;
 envelope-from=radu.pascale@nxp.com;
 helo=DU2PR03CU002.outbound.protection.outlook.com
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

Simona Toaca (9):
  hw/misc: Add i.MX95 Analog module implementation
  hw/misc: Add i.MX95 CCM implementation
  hw/misc: Add i.MX95 SRC implementation
  hw/misc: Add i.MX MU implementation
  hw/char: Add i.MX LPUART implementation
  hw/watchdog: Add i.MX LP WDOG implementation
  hw/sd/sdhci: Add missing i.MX uSDHC registers
  hw/sd/sdhci: Remove FSL uSDHC from page align case
  hw/arm: Add i.MX95 EVK board

 MAINTAINERS                      |  18 +
 docs/system/arm/imx95-evk.rst    |  83 +++
 docs/system/target-arm.rst       |   1 +
 hw/arm/Kconfig                   |  19 +
 hw/arm/fsl-imx95.c               | 873 +++++++++++++++++++++++++++++++
 hw/arm/imx95-evk.c               |  75 +++
 hw/arm/meson.build               |   2 +
 hw/char/Kconfig                  |   3 +
 hw/char/imx_lpuart.c             | 540 +++++++++++++++++++
 hw/char/meson.build              |   1 +
 hw/char/trace-events             |   7 +
 hw/misc/Kconfig                  |  13 +
 hw/misc/imx95_analog.c           | 229 ++++++++
 hw/misc/imx95_ccm.c              | 424 +++++++++++++++
 hw/misc/imx95_src.c              | 399 ++++++++++++++
 hw/misc/imx_mu.c                 | 404 ++++++++++++++
 hw/misc/meson.build              |   4 +
 hw/misc/trace-events             |  32 ++
 hw/sd/sdhci.c                    |  43 +-
 hw/watchdog/Kconfig              |   4 +
 hw/watchdog/imx_lpwdog.c         | 292 +++++++++++
 hw/watchdog/meson.build          |   1 +
 hw/watchdog/trace-events         |   5 +
 include/hw/arm/fsl-imx95.h       | 361 +++++++++++++
 include/hw/char/imx_lpuart.h     | 174 ++++++
 include/hw/misc/imx95_analog.h   | 139 +++++
 include/hw/misc/imx95_ccm.h      |  87 +++
 include/hw/misc/imx95_src.h      | 221 ++++++++
 include/hw/misc/imx_mu.h         |  99 ++++
 include/hw/watchdog/imx_lpwdog.h |  74 +++
 30 files changed, 4623 insertions(+), 4 deletions(-)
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


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.53.0


