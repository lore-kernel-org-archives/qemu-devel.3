Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9DC606A684
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hF1NaOqv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKx-00054j-Rv; Fri, 11 Dec 2026 02:46:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKn-0004w7-JW; Fri, 11 Dec 2026 02:46:30 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKi-0001wE-K9; Fri, 11 Dec 2026 02:46:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mTybZZmOWz8ZnxYgKA7OCeFsPsH65Y9xm6uTrRIifxHlBuZmnlIs1YghuFRyAy24djnP5thqEDd049YhCTDlU7wL3N69yClp1fX/gSm5y3QUej7tXQ+61P3FGXoFtOnPm+vyuK3m5SQjjrnR+IhBnQ9qNjxQqbWlOsXMZgHxWkAv1BW3sq+6fsIAv+A2WOkHIgPbxj7jPfkvtx7ErlzvO4jpIvIcuzN4aPPyLpOv5/CXP3966BwoL4U2glbWLuEMovLL9ocLwHgSJhEyIV419aDxE7j21Gks8XFE4OYnha7K4oyzKCh45ebN3RJDzyZardjqlTImYonSpvpMXf7H+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JXd8T74OVKfx9eChh2CnYPmYRjuvsAtlAyHud0iVugI=;
 b=hPSg/pJlOge+z27x4fAa4Ti8chHdnb+l3oN342Hnv1nsknd0MM6zDetb6RSw7ZfOYJrRC6tkf2H0IVJydw1hpuijx3sQo1Wyg4TfU3QpVC39/aIE5VGaCwaJOqxIINpTbw4VEC/kkxPgVQ4KWLLvDpfXHkQJSmZlbUDuEK1b8Vw2Jk6Yhl117A5vEDFuqsZ4wzUX5LycwCR6J38+xTeX4v0Q6fUM75IFl78Wp1Bhlu0fEcg9+tc4AJvBdp7gS5S3fezjfExZeNwzgU74jw4FGEq6ZMb6Y2Hb6IaXzzQusb3ua9hT8+WoAyLT7K+tTRFEfQl2eWodfQgnI0fkg7/MEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JXd8T74OVKfx9eChh2CnYPmYRjuvsAtlAyHud0iVugI=;
 b=hF1NaOqvL69HF2Ls6V5d2C5d+2QwzKu4i8AgsLoegzTMFCq3qWasa6qCSWL53WMBCgzSgtAzpOS9md9rWNsM03qIL2XiQ7cVWJJf9ZL0pHy7+WQWr/28mrGevoqlV0DWDD9m+hCnQw+i97MLuelKfbNyH+l7nkqjGjhgy6mAaIJJBlivkWcQCV3PbeB96vM9m8vMt8IrOaf7dR8/WMEhqpEP8oQ7MnTm04l/VUd6Ug+ppSgkf3E+qR82wSkivhpACpqyZSxTj+4BGnQMc7raRQESUN/dA1TKP5aULlYTW2c97+5N93Yd27H9RQQit0N6V25Dqj2UhLICxQpvlEVqkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV1PR04MB10559.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:46:19 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:46:19 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH 9/9] hw/arm: Add i.MX95 EVK board
Date: Fri, 11 Dec 2026 09:46:37 +0200
Message-ID: <20261211074640.1458998-10-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0005.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::15) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV1PR04MB10559:EE_
X-MS-PublicTrafficType: Email
client-request-id: de47a56f-67c1-4c41-a595-642aa9a67f19
request-id: 5d0e6bda-7767-4418-23f6-08df575ad147
X-MS-Office365-Filtering-Correlation-Id: 5d0e6bda-7767-4418-23f6-08df575ad147
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|1800799024|23010399003|376014|11063799006|5023799004|6133799003|261009223027099003|261009221227099003|3023799007|261026140227099003|18002099003|22082099003|56012099006|261028144727099003|260925021911599003|261102123227099003|260925021311599003|261021130227099003|261021121427099003|261026121527099003|261026130827099003|261022115727099003|261026135527099003|261021133027099003|261021135927099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|260925022911599003|10067099003;
X-Microsoft-Antispam-Message-Info: mHbDJ1avcyvBzYL2q4qfnQ9i8ib3eM0Oe62DohrTmhQeCxAhIGk6mA7ArWCMPQaG3iZblIi7WSS1Jgo/8uks0fAvullG3kJO4xXdsqlQw8q2n++UIacXTUK/Rvu5s9FRvXUq7BydTZgQReVP1rzgqafPiWkTTAdiZ4T6AQmaKsNZZnT6cCUK3looqiTnpEP5tbFhW2un0AiuYo69nGYjfG8Tn+ZoFOAeJ9veJt4nZI60Me0AlqTD0KVFRTeku5Xs+W+HZbA+2Fd2Eb7WebU9E9OCBR7rCOBtDPoOnPcsuuUF61vycJDIMThShTus+v/pQD9fDv0kSB4av7e5l5v/c9CIf/8dvTZsMIBdnVQxxzOc2qbCZLZvdktxbjaI2YZndhNyYysEwH8FMQDqgFN9J6dT8k+MiZuHjU4qD5slgLbPxi66K+oQLH7S0zviD9Ah4Uc7m+VGGG6NCRaJlc5LGRgZHg3TpFGpuFlElmuCQEuTbE1nMfTbu1gjWoLolbkulQ2LoeYF4/NfxIjFd0Zs0oyXTXDtOeQxEGmYYPClUtkU3NPWu/V5qVSDNjj696NwTQvfLLR+YWPoGkEu9Lx4euezBNsf2Pvx+UlYygdGg6/9qCOZa9LrRWpnsfq6NL3hYGFnL9FB1gFb/aiPFav83V5TwNwYlkbQdnokyYjjLX8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(261026140227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(260925021911599003)(261102123227099003)(260925021311599003)(261021130227099003)(261021121427099003)(261026121527099003)(261026130827099003)(261022115727099003)(261026135527099003)(261021133027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(260925022911599003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?00ZOQ4w8nJEtzeOg1PVuI9CbQMIJSWTS/JktsJuP3AqfYCmtsbOFwqABnX//?=
 =?us-ascii?Q?K58J+xEminu9Yd4n2SjrgYrpSMBIzLUFmw3aNIkrRiI3gVszu2vKl40bh0Wr?=
 =?us-ascii?Q?cxgej0427JojJXpAC4m/+JTmTWYbzlnPDuYdcy97mOS7tKXWSKhE+JxcnRjS?=
 =?us-ascii?Q?qO+8gVybUSGj/4g/A5DCUj1p4Pmf+ipqckH8KfJ85KZsfoWzVnqhK9P8VKZB?=
 =?us-ascii?Q?j4Um7XI7AzvVIsPn9dFZMLHDj+IMVdTzJiWfsbdiPyckjrY8kfvdMThLAx+p?=
 =?us-ascii?Q?N7h+jMEqi4bZ0yZCye1YfLcYu/x8OqOb1eDpHSqGUwALfOQWd54cO7TQaCnE?=
 =?us-ascii?Q?uzt3oYrqAh7DyDlk+r2CDRSPbHJkLzFf36gav/M+dnraCTItVR6CuVU3sJXm?=
 =?us-ascii?Q?L7o2KduKde5cS10EXi8EHSd5U1ajEiEPDQ/2q2mtEBHX8yxN3tCyyX6GZuBO?=
 =?us-ascii?Q?ROlPT5CjJhXvCzfR77Aggl76uSkkgueTsnFrkQpPoaoehvXo4445DeFPykzB?=
 =?us-ascii?Q?hXWRPEL6u9MezlHRedxi9m5Juu29W0n/dZGq0iiX8fBZfhYJETiBJbmkCm/U?=
 =?us-ascii?Q?LDC9MsaMqcFQP2mnry9928LmlnRnksjh6IjSHMhkdafARdjZRKaAWT5zaqUE?=
 =?us-ascii?Q?t/h5qVMifwyNuYu+hrEXnbJQXezUx8hmfhAhe9QFtO5tr+1oWmtZG0yGRRsW?=
 =?us-ascii?Q?r/3rUU9wi0zP6b+v0pBY/7l8W066iOMx+gJrQGzFXIGcMyTu2BJA8evsSboj?=
 =?us-ascii?Q?47MUXakt9F+CmMHk4x5W89HkV7H4k46Wci2uKE9L+ysBFwcx/vzfJaePsReB?=
 =?us-ascii?Q?iIeUtEs0EFkGcMNMewcbFfpfWMrDy9s7/pALrawrOUa+rhHfnEHGAaWM/KO+?=
 =?us-ascii?Q?ezh2LkfccSK23WnBvdQZr1lDCUPvNkiezK8Tf/xn3ckeIh0pHL4f3AnrpT5o?=
 =?us-ascii?Q?lRD4RBQMcfCLo8gzPCPdpSuMDhknfYnr+tJeE9PDdKcD8zwI4v+0qphiy7OS?=
 =?us-ascii?Q?N+fwqywtvFAraEXBeOcnqDq1hA2Fji2wUzKD6u7IMD/HsZTHzgx5kxFYqKE5?=
 =?us-ascii?Q?u3UKWLjsr9W+2qOA3hdyiB26serjOiQeh8KvlvkrwCKwNoTyvvWvYpOCC9+Y?=
 =?us-ascii?Q?K3tm5j7Ae+o1t26t7ZD8WsWczusobLVgd4Z9D1a1Db8AGpsDzRlDIbMyeYij?=
 =?us-ascii?Q?a8rdl1/tm1C5eS7LCzVAx03aLjj56nvxzYMUHm29HaGTP0xzOYwe6f94I8av?=
 =?us-ascii?Q?tMwK6vrqJ8jXY6izQ9BvBwa/qg19hvGyql+iCORxQzsv3ckD1CeKKMmOxm7Q?=
 =?us-ascii?Q?ZTaHXaoOnVz+AKaka9ZOu6nkZnTUi1GLQCbZaq6lDZB8nnXm29V08EOGtTtX?=
 =?us-ascii?Q?IqCqyTAIPoWpq0CGAgvlG7dPhFaduKINUuqGxAF7ziQhatuvCyGSqZ1zHQSq?=
 =?us-ascii?Q?jgKVdFxi3JPdOSUFLuU90FsW59z0o+koINq3Kib0OozD8t2TyIsGUhCTsLEx?=
 =?us-ascii?Q?cnDtqLMwA/X5NOLFQskziPLohtES4OenysFXG3nTR1U2TMNoVpoM+MWdbmsa?=
 =?us-ascii?Q?+WHcTIpCBC85lgkmxkzwqUzxWb8TbihQRz9NFVgDvdhDHk24nakg2PDIr/WS?=
 =?us-ascii?Q?th9IclqyVfNgSxChpoaJl0UHAmUmfFQj1lLrlw4WIJw2ii+pL50uDaF+P41k?=
 =?us-ascii?Q?3Nbyui09A91RpuP5H537KnzJZnu8r8VtaNTEdKNPbzSfosjHetOmhZStjWF2?=
 =?us-ascii?Q?CBU5eoyyUg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d0e6bda-7767-4418-23f6-08df575ad147
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:46:08.0792 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WpfLLMtVPEM5aD3whtlfz2ArHscvLb88yISH71JTtYfCqPxRgGtwhyeyupnPl75/cSCp9TI4/6K685cZMtHUWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10559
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simona Toaca <simona.toaca@nxp.com>

This implementation adds support for the A55 cluster and the M33 core,
communicating through Messaging Units. Normally, an i.MX95 board also
has a M7 core, but here it is not added yet.

Other modules used are: lpuart, lpwdog, src, ccm, analog. These are
necessary for using the NXP software to boot the board.

Booting the board needs the M33 firmware (System Manager), U-Boot SPL,
ATF, U-Boot and the Linux kernel. The SM is the first to run, booting
the other cores via the SRC.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 MAINTAINERS                   |  18 +
 docs/system/arm/imx95-evk.rst |  83 ++++
 docs/system/target-arm.rst    |   1 +
 hw/arm/Kconfig                |  19 +
 hw/arm/fsl-imx95.c            | 873 ++++++++++++++++++++++++++++++++++
 hw/arm/imx95-evk.c            |  75 +++
 hw/arm/meson.build            |   2 +
 include/hw/arm/fsl-imx95.h    | 361 ++++++++++++++
 8 files changed, 1432 insertions(+)
 create mode 100644 docs/system/arm/imx95-evk.rst
 create mode 100644 hw/arm/fsl-imx95.c
 create mode 100644 hw/arm/imx95-evk.c
 create mode 100644 include/hw/arm/fsl-imx95.h

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..0c5a01ac0f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -979,6 +979,24 @@ F: docs/system/arm/imx8m.rst
 F: tests/functional/aarch64/test_imx8mp_evk.py
 F: tests/qtest/rs5c372-test.c
 
+MCIMX95-EVK / i.MX95
+M: Radu Pascale <radu.pascale@nxp.com>
+R: Simona Toaca <simona.toaca@nxp.com>
+L: qemu-arm@nongnu.org
+S: Maintained
+F: docs/system/arm/imx95-evk.rst
+F: hw/arm/imx95-evk.c
+F: hw/arm/fsl-imx95.c
+F: hw/char/imx_lpuart.c
+F: hw/misc/imx95_*.c
+F: hw/misc/imx_mu.c
+F: hw/watchdog/imx_lpwdog.c
+F: include/hw/arm/fsl-imx95.h
+F: include/hw/char/imx_lpuart.h
+F: include/hw/misc/imx95_*.h
+F: include/hw/misc/imx_mu.h
+F: include/hw/watchdog/imx_lpwdog.h
+
 MPS2 / MPS3
 M: Peter Maydell <peter.maydell@linaro.org>
 L: qemu-arm@nongnu.org
diff --git a/docs/system/arm/imx95-evk.rst b/docs/system/arm/imx95-evk.rst
new file mode 100644
index 0000000000..6f7fa592da
--- /dev/null
+++ b/docs/system/arm/imx95-evk.rst
@@ -0,0 +1,83 @@
+NXP i.MX 95 Evaluation Kit (``imx95-evk``)
+==========================================
+
+The ``imx95-evk`` machine models part of the i.MX95 EVK.
+
+Supported devices
+-----------------
+
+The ``imx95-evk`` machine implements the following devices:
+
+ * 6 Cortex-A55 cores
+ * 1 Cortex-M33 core (System Manager)
+ * Generic Interrupt Controller (GICv3) with an ITS
+ * 8 Low Power UARTs (LPUART)
+ * 3 uSDHC Storage Controllers (the first one takes an eMMC card, the others
+   SD cards)
+ * 5 Low Power Watchdogs (LP WDOG)
+ * 8 Messaging Units (MU)
+ * Clock Controller Module (CCM)
+ * System Reset Controller (SRC)
+ * Analog module (PLLs)
+
+Unimplemented devices are modelled as RAM or left unimplemented currently.
+
+Boot options
+------------
+
+The machine emulates the entire boot process of an i.MX95 SoC. This means
+that in order to run, it needs an image that contains SM, SPL, ATF, U-Boot,
+on top of the kernel and the rootfs.
+
+Preparing the images
+''''''''''''''''''''
+
+Buildroot can be used to generate the necessary images. The defconfig below
+uses the release tag ``lf-6.18.37-2.1.0`` for SM, U-Boot, ATF and Linux.
+
+.. code-block:: bash
+
+  $ make qemu_imx95evk_defconfig
+  $ make
+
+Afterwards, use the files ``u-boot-spl.bin``, ``m33_rom.bin``, ``m33_image.bin``
+and ``sdcard.img`` (already resized to a power of two by Buildroot) to boot the
+machine as follows:
+
+Running
+'''''''
+
+.. code-block:: bash
+
+  $ qemu-system-aarch64 -machine imx95-evk -smp 7 -m 2G \
+      -display none -nodefaults \
+      -serial mon:stdio -serial null \
+      -drive file=sdcard.img,if=sd,format=raw,bus=1 \
+      -device loader,force-raw=on,addr=0x20480000,file=u-boot-spl.bin \
+      -device loader,addr=0,file=m33_rom.bin \
+      -device loader,addr=0x1FFC0000,file=m33_image.bin \
+      -device loader,addr=0x1,cpu-num=6
+
+This shows the Cortex-A55 core booting from SPL to Linux.
+To see the SM debug monitor instead, swap the ``-serial`` options, like so:
+
+.. code-block:: bash
+
+  $ qemu-system-aarch64 ... -serial null -serial mon:stdio ...
+
+Briefly, the above command loads the SM, M33 ROM and SPL into the memory. The ROM boots
+first on the M33 core at 0x1 and configures the boot information. It then jumps at
+0x1FFC0000, which runs the SM firmware. SM then starts the first A55 core from
+SPL (0x20480000). SPL then loads the other images from the SD card.
+
+``-smp 7`` is needed because the SoC has 6 A55 cores and one M33 core (which is ``cpu-num=6``).
+
+Limitations
+-----------
+
+On a real i.MX95, SPL would be loaded by the ROM. The M33 ROM image that we are
+using contains only the output of the ROM (passover and handover information) and
+no container parsing, which is why we need to preload it into the RAM (for now)
+even if it is already contained in the SD card image.
+
+This ``imx95-evk`` machine does not currently support ELE/V2X.
diff --git a/docs/system/target-arm.rst b/docs/system/target-arm.rst
index 260cd7e4d6..904596e638 100644
--- a/docs/system/target-arm.rst
+++ b/docs/system/target-arm.rst
@@ -94,6 +94,7 @@ Board-specific documentation
    arm/mcimx6ul-evk
    arm/mcimx7d-sabre
    arm/imx8m
+   arm/imx95-evk
    arm/orangepi
    arm/raspi
    arm/collie
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..08e78451d5 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -672,6 +672,25 @@ config FSL_IMX8MM_EVK
     depends on TCG
     select FSL_IMX8MM
 
+config FSL_IMX95
+    bool
+    select ARM_V7M
+    select ARM_GIC
+    select FSL_IMX95_ANALOG
+    select FSL_IMX95_SRC
+    select FSL_IMX95_CCM
+    select IMX_LPUART
+    select IMX_MU
+    select SDHCI
+    select UNIMP
+    select IMX_LPWDT
+
+config FSL_IMX95_EVK
+    bool
+    default y
+    depends on TCG && ARM && AARCH64
+    select FSL_IMX95
+
 config TEGRA241_CMDQV
     bool
     depends on ARM_SMMUV3_ACCEL
diff --git a/hw/arm/fsl-imx95.c b/hw/arm/fsl-imx95.c
new file mode 100644
index 0000000000..4b12e69ef4
--- /dev/null
+++ b/hw/arm/fsl-imx95.c
@@ -0,0 +1,873 @@
+/*
+ * i.MX 95 SoC Implementation
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * Based on hw/arm/fsl-imx8mp.c
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "system/address-spaces.h"
+#include "system/physmem.h"
+#include "hw/arm/bsa.h"
+#include "hw/arm/fsl-imx95.h"
+#include "hw/intc/arm_gicv3.h"
+#include "hw/intc/arm_gicv3_its_common.h"
+#include "hw/misc/unimp.h"
+#include "hw/core/boards.h"
+#include "system/system.h"
+#include "target/arm/cpu-qom.h"
+#include "kvm_arm.h"
+#include "qapi/error.h"
+#include "qobject/qlist.h"
+
+#define MHz     (1000000ULL)
+#define FSL_IMX95_NS_TO_S(addr) (((hwaddr)addr) | (1 << 28))
+
+/* The M7 is not yet modelled */
+#define FSL_IMX95_MU_NO_IRQ (-1)
+
+/**
+ * These addresses are from the A55 core's perspective.
+ * Some of them are aliased for the M33 (see below)
+ */
+static const MemMapEntry fsl_imx95_memmap[] = {
+        [FSL_IMX95_DRAM] = {FSL_IMX95_RAM_START, FSL_IMX95_RAM_SIZE_MAX},
+        [FSL_IMX95_M33_BOOT_ROM] = {0x100000, 256 * KiB },
+        [FSL_IMX95_M33_CODE_TCM] = {0x20180000, 512 * KiB},
+        [FSL_IMX95_M33_SYSTEM_TCM] = {0x20200000, 512 * KiB},
+        [FSL_IMX95_M7_ITCM] = {0x203C0000, 512 * KiB},
+        [FSL_IMX95_OCRAM] = {0x20480000, 352 * KiB},
+
+        /* AIPS-2 start */
+        [FSL_IMX95_EDMA_5_2] = {0x42000000, 0x420000},
+        [FSL_IMX95_BLKCTRL_WAKEUPMIX1] = {0x42420000, 64 * KiB},
+        [FSL_IMX95_MU_7_A] = {0x42430000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_7_B] = {0x42440000, 64 * KiB},     /* M7 core */
+        [FSL_IMX95_MU_8_A] = {0x42730000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_8_B] = {0x42740000, 64 * KiB},     /* M7 core */
+        [FSL_IMX95_SEMA42_2] = {0x42450000, 64 * KiB},
+        [FSL_IMX95_WAKEUP_TRDC_MGR_2] = {0x42460000, 64 * KiB},
+        [FSL_IMX95_WAKEUP_TRDC_MEM_CHECK_2] = {0x42470000, 64 * KiB},
+        [FSL_IMX95_LPWDOG_3] = {0x42490000, 64 * KiB},
+        [FSL_IMX95_LPWDOG_4] = {0x424A0000, 64 * KiB},
+        [FSL_IMX95_LPWDOG_5] = {0x424B0000, 64 * KiB},
+        [FSL_IMX95_LPTPM_3] = {0x424E0000, 64 * KiB},
+        [FSL_IMX95_LPTPM_4] = {0x424F0000, 64 * KiB},
+        [FSL_IMX95_LPTPM_5] = {0x42500000, 64 * KiB},
+        [FSL_IMX95_LPTPM_6] = {0x42510000, 64 * KiB},
+        [FSL_IMX95_LPI2C_3] = {0x42530000, 64 * KiB},
+        [FSL_IMX95_LPI2C_4] = {0x42540000, 64 * KiB},
+        [FSL_IMX95_LPSPI_3] = {0x42550000, 64 * KiB},
+        [FSL_IMX95_LPSPI_4] = {0x42560000, 64 * KiB},
+        [FSL_IMX95_LPUART_3] = {0x42570000, 64 * KiB},
+        [FSL_IMX95_LPUART_4] = {0x42580000, 64 * KiB},
+        [FSL_IMX95_LPUART_5] = {0x42590000, 64 * KiB},
+        [FSL_IMX95_LPUART_6] = {0x425A0000, 64 * KiB},
+        [FSL_IMX95_LPUART_7] = {0x42690000, 64 * KiB},
+        [FSL_IMX95_LPUART_8] = {0x426A0000, 64 * KiB},
+        [FSL_IMX95_LPI2C_5] = {0x426B0000, 64 * KiB},
+        [FSL_IMX95_LPI2C_6] = {0x426C0000, 64 * KiB},
+        [FSL_IMX95_LPI2C_7] = {0x426D0000, 64 * KiB},
+        [FSL_IMX95_LPI2C_8] = {0x426E0000, 64 * KiB},
+        [FSL_IMX95_LPSPI_5] = {0x426F0000, 64 * KiB},
+        [FSL_IMX95_LPSPI_6] = {0x42700000, 64 * KiB},
+        [FSL_IMX95_LPSPI_7] = {0x42710000, 64 * KiB},
+        [FSL_IMX95_LPSPI_8] = {0x42720000, 64 * KiB},
+        /* AIPS-2 end */
+
+        /* AIPS-3 start */
+        [FSL_IMX95_WAKEUP_TRDC_MGR_3] = {0x42810000, 64 * KiB},
+        [FSL_IMX95_USDHC_1] = {0x42850000, 64 * KiB},
+        [FSL_IMX95_USDHC_2] = {0x42860000, 64 * KiB},
+        [FSL_IMX95_USDHC_3] = {0x428B0000, 64 * KiB},
+        /* AIPS-3 end */
+
+        [FSL_IMX95_ELE_ISP_AP] = {0x43800000, 64 * KiB},
+        [FSL_IMX95_GPIO2] = {0x43810000, 64 * KiB},
+        [FSL_IMX95_GPIO3] = {0x43820000, 64 * KiB},
+        [FSL_IMX95_GPIO4] = {0x43840000, 64 * KiB},
+        [FSL_IMX95_GPIO5] = {0x43850000, 64 * KiB},
+        [FSL_IMX95_NOC_MAIN] = {0x43900000, 64 * KiB},
+
+        /* AIPS-1 start */
+        [FSL_IMX95_EDMA_3_1] = {0x44000000, 2048 * KiB},
+        [FSL_IMX95_BLKCTRL_NS_AON_1] = {0x44210000, 64 * KiB},
+        [FSL_IMX95_SYS_CTR_CTRLBASE] = {0x44290000, 64 * KiB},
+        [FSL_IMX95_SYS_CTR_CMPBASE] = {0x442A0000, 64 * KiB},
+        [FSL_IMX95_SYS_CTR_RDBASE] = {0x442B0000, 64 * KiB},
+        [FSL_IMX95_LPWDOG_1] = {0x442D0000, 64 * KiB},
+        [FSL_IMX95_LPWDOG_2] = {0x442E0000, 64 * KiB},
+        [FSL_IMX95_MU_1_A] = {0x44220000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_1_B] = {0x44230000, 64 * KiB},     /* M33 core */
+        [FSL_IMX95_AON_TRDC_MGR1] = {0x44270000, 64 * KiB},
+        [FSL_IMX95_AON_TRDC_MC1] = {0x44280000, 64 * KiB},
+        [FSL_IMX95_LPTPM_1] = {0x44310000, 64 * KiB},
+        [FSL_IMX95_LPTPM_2] = {0x44320000, 64 * KiB},
+        [FSL_IMX95_LPI2C_1] = {0x44340000, 64 * KiB},
+        [FSL_IMX95_LPI2C_2] = {0x44350000, 64 * KiB},
+        [FSL_IMX95_LPSPI_1] = {0x44360000, 64 * KiB},
+        [FSL_IMX95_LPSPI_2] = {0x44370000, 64 * KiB},
+        [FSL_IMX95_LPUART_1] = {0x44380000, 64 * KiB},   /* used by Linux */
+        [FSL_IMX95_LPUART_2] = {0x44390000, 64 * KiB},   /* used by SM */
+        [FSL_IMX95_IOMUXC_1] = {0x443C0000, 64 * KiB},
+        [FSL_IMX95_M33_CACHE_CTRL] = {0x44400000, 64 * KiB},
+        [FSL_IMX95_ADC_1] = {0x44530000, 64 * KiB},
+        [FSL_IMX95_EIM_A] = {0x44550000, 64 * KiB},
+        [FSL_IMX95_ERM_A] = {0x44560000, 64 * KiB},
+        [FSL_IMX95_VFCCU] = {0x44570000, 64 * KiB},
+        [FSL_IMX95_VFCCU_FH0] = {0x44570000 + 0x140000, 64 * KiB},
+        [FSL_IMX95_MU_2_A] = {0x445B0000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_2_B] = {0x445C0000, 64 * KiB},     /* M33 core */
+        [FSL_IMX95_MU_3_A] = {0x445D0000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_3_B] = {0x445E0000, 64 * KiB},     /* M33 core */
+        [FSL_IMX95_MU_4_A] = {0x445F0000, 64 * KiB},     /* A55 core */
+        [FSL_IMX95_MU_4_B] = {0x44600000, 64 * KiB},     /* M33 core */
+        [FSL_IMX95_MU_5_A] = {0x44610000, 64 * KiB},     /* M7 core */
+        [FSL_IMX95_MU_5_B] = {0x44620000, 64 * KiB},     /* M33 core */
+        [FSL_IMX95_MU_6_A] = {0x44630000, 64 * KiB},     /* unused */
+        [FSL_IMX95_MU_6_B] = {0x44640000, 64 * KiB},     /* M33 but unused */
+        [FSL_IMX95_BBNSM] = {0x44440000, 64 * KiB},
+        [FSL_IMX95_CCM] = {0x44450000, 64 * KiB},
+        [FSL_IMX95_SRC] = {0x44460000, 64 * KiB},
+        [FSL_IMX95_GPC] = {0x44470000, 64 * KiB},
+        [FSL_IMX95_ANA_PLLS] = {0x44480000, 64 * KiB},
+        [FSL_IMX95_BLKCTRL_S_AON_2] = {0x444F0000, 64 * KiB},
+        /* AIPS-1 end */
+
+        [FSL_IMX95_FUSES] = {0x47510000, 64 * KiB},
+        [FSL_IMX95_V2X] = {0x47300000, 512 * KiB},
+        [FSL_IMX95_GPIO1] = {0x47400000, 64 * KiB},
+        [FSL_IMX95_FLEXSPI_1_RX_FIFO] = {0x47420000, 0.5 * KiB},
+        [FSL_IMX95_FLEXSPI_1_TX_FIFO] = {0x47430000, 1 * KiB},
+        [FSL_IMX95_ELE_AHB_TARGET] = {0x47500000, 512 * KiB},
+        [FSL_IMX95_GIC_DIST] = {0x48000000, 0x10000},
+        [FSL_IMX95_GIC_MSI] = {0x48040000, 0x20000},
+        [FSL_IMX95_GIC_REDIST] = {0x48060000, 0xc0000},
+
+        /* AIPS-4 start */
+        [FSL_IMX95_AIPS4] = {0x49000000, 8192 * KiB},
+        /* AIPS-4 end */
+
+        [FSL_IMX95_M7_CPUWAIT] = {0x4A030000, 64 * KiB},
+        [FSL_IMX95_M7_LSTCU] = {0x4A050000, 64 * KiB},
+        [FSL_IMX95_M7_EIM] = {0x4A060000, 64 * KiB},
+        [FSL_IMX95_M7_ERM] = {0x4A070000, 64 * KiB},
+        [FSL_IMX95_M7_CMU1] = {0x4A080000, 64 * KiB},
+        [FSL_IMX95_M7_CMU2] = {0x4A090000, 64 * KiB},
+        [FSL_IMX95_M7_MCM] = {0x4A0A0000, 64 * KiB},
+        [FSL_IMX95_A55_CPUWAIT] = {0x4A430000, 64 * KiB},
+        [FSL_IMX95_A55_TEMPSENSE] = {0x4A440000, 64 * KiB},
+        [FSL_IMX95_NPU_LSTCU] = {0x4A850000, 64 * KiB},
+        [FSL_IMX95_NPU_EIM] = {0x4A860000, 64 * KiB},
+        [FSL_IMX95_NPU_ERM] = {0x4A870000, 64 * KiB},
+        [FSL_IMX95_NEUTRON_SRAM] = {0x4AA00000, 1024 * KiB},
+        [FSL_IMX95_NEUTRON_CTRL] = {0x4AB00000, 128 * KiB},
+        [FSL_IMX95_BLK_CTRL_CAMERA] = {0x4AC10000, 64 * KiB},
+        [FSL_IMX95_CAMERA_TROUT] = {0x4AC30000, 64 * KiB},
+        [FSL_IMX95_CAMERA_TRDC_MANAGER] = {0x4AC40000, 64 * KiB},
+        [FSL_IMX95_CAMERA_TRDC_MEM_CHECK] = {0x4AC50000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_1_A] = {0x4AC60000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_2_A] = {0x4AC70000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_3_A] = {0x4AC80000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_4_A] = {0x4AC90000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_5_A] = {0x4ACA0000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_6_A] = {0x4ACB0000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_7_A] = {0x4ACC0000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_8_A] = {0x4ACD0000, 64 * KiB},
+        [FSL_IMX95_CAMERA_MU_9_A] = {0x4ACE0000, 64 * KiB},
+        [FSL_IMX95_DSI] = {0x4ACE0000, 64 * KiB},
+        [FSL_IMX95_ISI] = {0x4AD50000, 512 * KiB},
+        [FSL_IMX95_NOC_CAMERA] = {0x4AFF0000, 64 * KiB},
+        [FSL_IMX95_BLK_CTRL_DISPLAY] = {0x4B010000, 64 * KiB},
+        [FSL_IMX95_DISPLAY_TROUT] = {0x4B030000, 64 * KiB},
+        [FSL_IMX95_DISPLAY_TRDC_MANAGER] = {0x4B040000, 64 * KiB},
+        [FSL_IMX95_DISPLAY_TRDC_MEM_CHECK] = {0x4B050000, 64 * KiB},
+        [FSL_IMX95_DISPLAY_IRQ_STEER] = {0x4B0B0000, 64 * KiB},
+        [FSL_IMX95_BLK_CTRL_HSIO] = {0x4C010000, 64 * KiB},
+        [FSL_IMX95_HSIO_TROUT] = {0x4C030000, 64 * KiB},
+        [FSL_IMX95_HSIO_TRDC_MANAGER] = {0x4C040000, 64 * KiB},
+        [FSL_IMX95_HSIO_TRDC_MEM_CHECK] = {0x4C050000, 64 * KiB},
+        [FSL_IMX95_USB_1_CTRL] = {0x4C100000, 1024 * KiB},
+        [FSL_IMX95_USB_2_CTRL] = {0x4C200000, 1024 * KiB},
+        [FSL_IMX95_PCIE_1_CTRL] = {0x4C300000, 256 * KiB},
+        [FSL_IMX95_PCIE_2_CTRL] = {0x4C380000, 256 * KiB},
+        [FSL_IMX95_PCIE_1_PHY] = {0x4C340000, 256 * KiB},
+        [FSL_IMX95_PCIE_2_PHY] = {0x4C3C0000, 256 * KiB},
+        [FSL_IMX95_BLK_CTRL_VPU] = {0x4C410000, 64 * KiB},
+        [FSL_IMX95_VPU_TROUT] = {0x4C430000, 64 * KiB},
+        [FSL_IMX95_VPU_TRDC_MANAGER] = {0x4C440000, 64 * KiB},
+        [FSL_IMX95_VPU_TRDC_MEM_CHECK] = {0x4C450000, 64 * KiB},
+        [FSL_IMX95_NOC_VPU] = {0x4C600000, 64 * KiB},
+        [FSL_IMX95_BLK_CTRL_NETC] = {0x4C810000, 64 * KiB},
+        [FSL_IMX95_NETC_TROUT] = {0x4C830000, 64 * KiB},
+        [FSL_IMX95_NETC_TRDC_MANAGER] = {0x4C840000, 64 * KiB},
+        [FSL_IMX95_NETC_TRDC_MEM_CHECK] = {0x4C850000, 64 * KiB},
+        [FSL_IMX95_DDRC] = {0x4E080000, 64 * KiB},
+        [FSL_IMX95_DDRC_PERFMON] = {0x4E090000, 64 * KiB},
+        [FSL_IMX95_DDR_PHY] = {0x4E800000, 8192 * KiB},
+};
+
+
+/**
+ * Some memory regions have different addresses from the M33 core's
+ * perspective. These are the NS addresses. An offset is added for
+ * the secure addresses.
+ */
+static const MemMapEntry fsl_imx95_memmap_m33_alias[] = {
+    [FSL_IMX95_M33_BOOT_ROM] = {0x0, 256 * KiB },
+
+    /* first 32MiB of DRAM are aliased here */
+    [FSL_IMX95_DRAM] = {0x0C000000, 32 * MiB},
+    [FSL_IMX95_M33_CODE_TCM] = {0x0FF80000, 512 * KiB},
+    [FSL_IMX95_M33_SYSTEM_TCM] = {0x20000000, 512 * KiB},
+};
+
+/**
+ * There are some memory regions that are mapped in multiple places (the A55
+ * and M33 see the memory map differently). Map the regions in both places and
+ * with both the S and NS addresses.
+ *
+ * For now the memory contents are not mirrored in every address space, an
+ * IOMMU is needed for address translation/redirection. This just makes the
+ * memory available to the cores so exceptions are not issued for
+ * invalid access.
+ */
+static void fsl_imx95_map_memory(const char *basename,
+                                 enum FslImx9MemoryRegions region,
+                                 MemoryRegion mr[N_CORES][N_SEC_STATES],
+                                 bool is_rom, Error **errp)
+{
+    int i, j;
+    hwaddr base = fsl_imx95_memmap[region].base;
+
+    for (i = 0; i < N_CORES; i++) {
+        base = i ? fsl_imx95_memmap_m33_alias[region].base : base;
+
+        for (j = 0; j < N_SEC_STATES; j++) {
+            g_autofree char *name = g_strdup_printf("%s[%d][%s]", basename,
+                                                    i, j ? "S" : "NS");
+
+            base = j ? FSL_IMX95_NS_TO_S(base) : base;
+
+            if (is_rom) {
+                if (!memory_region_init_rom(&mr[i][j], NULL, name,
+                                    fsl_imx95_memmap[region].size,
+                                    errp)) {
+                    return;
+                }
+            } else {
+                if (!memory_region_init_ram(&mr[i][j], NULL, name,
+                                    fsl_imx95_memmap[region].size,
+                                    errp)) {
+                    return;
+                }
+            }
+
+            memory_region_add_subregion(get_system_memory(), base, &mr[i][j]);
+        }
+    }
+}
+
+/**
+ *  Helper to map ram memory in both S and NS addresses
+ */
+static void fsl_imx95_map_ram(const char *basename,
+                              enum FslImx9MemoryRegions region,
+                              MemoryRegion mr[N_SEC_STATES], Error **errp)
+{
+    int j;
+    hwaddr base = fsl_imx95_memmap[region].base;
+
+    for (j = 0; j < N_SEC_STATES; j++) {
+        g_autofree char *name = g_strdup_printf("%s[%s]", basename,
+                                                    j ? "S" : "NS");
+
+        base = j ? FSL_IMX95_NS_TO_S(base) : base;
+
+        if (!memory_region_init_ram(&mr[j], NULL, name,
+                                    fsl_imx95_memmap[region].size,
+                                    errp)) {
+            return;
+        }
+
+        memory_region_add_subregion(get_system_memory(), base, &mr[j]);
+    }
+}
+
+/**
+ *  Write the DDRC configuration to memory (in case any SW component wants
+ *  to find out, for example, the memory size - here set to 2GB).
+ */
+static void fsl_imx95_write_ddrc_cfg(FslImx95State *s)
+{
+    int i;
+
+    static const struct ddrc_cfg_param {
+            uint64_t addr;
+            uint64_t value;
+    } ddrc_cfg[] = {
+            /** Initialize DDRC registers to signal RAM of 2GB **/
+            /* CS0_BNDS */
+            { 0x4e080000, 0x008000bf },
+            /* CS1_BNDS */
+            { 0x4e080008, 0x00c000ff },
+   };
+
+    for (i = 0; i < ARRAY_SIZE(ddrc_cfg); i++) {
+        physical_memory_write(ddrc_cfg[i].addr, &ddrc_cfg[i].value, 8);
+        physical_memory_write(FSL_IMX95_NS_TO_S(ddrc_cfg[i].addr),
+                                  &ddrc_cfg[i].value, 8);
+    }
+}
+
+static void create_its(FslImx95State *s)
+{
+    DeviceState *dev;
+
+    dev = qdev_new(its_class_name());
+
+    object_property_set_link(OBJECT(dev), "parent-gicv3", OBJECT(&s->gic),
+                             &error_abort);
+    sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
+    sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0,
+                    fsl_imx95_memmap[FSL_IMX95_GIC_MSI].base);
+}
+
+static void fsl_imx95_init_a55_cpus(FslImx95State *s)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int core_count = MAX(1, MIN(ms->smp.cpus - 1, FSL_IMX95_NUM_CPUS));
+    int i;
+
+    object_initialize_child(OBJECT(s), "a-cluster", &s->a_cluster,
+                            TYPE_CPU_CLUSTER);
+
+    for (i = 0; i < core_count; i++) {
+        object_initialize_child(OBJECT(&s->a_cluster),
+                                "a55_[*]", &s->cpu[i],
+                                ARM_CPU_TYPE_NAME("cortex-a55"));
+    }
+}
+
+static void fsl_imx95_realize_a55_cpus(FslImx95State *s)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int core_count = MAX(1, MIN(ms->smp.cpus - 1, FSL_IMX95_NUM_CPUS));
+    Object *obj;
+    int i;
+
+    qdev_prop_set_uint32(DEVICE(&s->a_cluster), "cluster-id", 0);
+
+    for (i = 0; i < core_count; i++) {
+        obj = OBJECT(&s->cpu[i]);
+
+        if (core_count > 1) {
+            object_property_set_int(obj, "reset-cbar",
+                                    fsl_imx95_memmap[FSL_IMX95_GIC_DIST].base,
+                                    &error_abort);
+        }
+
+        /*
+         * CNTFID0 base frequency in Hz of system counter
+         */
+        object_property_set_int(obj, "cntfrq", 24 * MHz,
+                                &error_abort);
+
+        /* All CPUs start in powered-down state, need to be kicked by SM */
+        object_property_set_bool(obj, "start-powered-off", true,
+                                 &error_abort);
+
+        object_property_set_int(obj, "core-count", 1,
+                                &error_abort);
+        object_property_set_uint(obj, "mp-affinity", i << ARM_AFF1_SHIFT,
+                                 &error_abort);
+        object_property_set_link(obj, "memory", OBJECT(get_system_memory()),
+                                 &error_abort);
+        qdev_realize(DEVICE(obj), NULL, &error_fatal);
+    }
+
+    qdev_realize(DEVICE(&s->a_cluster), NULL, &error_fatal);
+}
+
+static void fsl_imx95_init_clks(FslImx95State *s)
+{
+    s->m_sysclk = qdev_init_clock_in(DEVICE(s), "m_sysclk", NULL, NULL, 0);
+    s->sysclk = qdev_init_clock_in(DEVICE(s), "sysclk", NULL, NULL, 0);
+
+    clock_set_hz(s->sysclk, 333 * MHz);
+
+    qdev_connect_clock_in(DEVICE(s), "m_sysclk", s->sysclk);
+}
+
+static void fsl_imx95_init_m33(FslImx95State *s)
+{
+    fsl_imx95_init_clks(s);
+
+    object_initialize_child(OBJECT(s), "m-cluster", &s->m_cluster,
+                            TYPE_CPU_CLUSTER);
+
+    object_initialize_child(OBJECT(&s->m_cluster),
+                            "m33", &s->m33_core,
+                            TYPE_ARMV7M);
+}
+
+static void fsl_imx95_realize_m33(FslImx95State *s)
+{
+    qdev_prop_set_uint32(DEVICE(&s->m_cluster), "cluster-id", 1);
+
+    object_property_set_bool(OBJECT(&s->m33_core), "start-powered-off",
+                             false, &error_abort);
+    qdev_prop_set_string(DEVICE(&s->m33_core), "cpu-type",
+                         ARM_CPU_TYPE_NAME("cortex-m33"));
+    qdev_prop_set_uint32(DEVICE(&s->m33_core), "num-irq", FSL_IMX95_NUM_IRQS);
+    qdev_connect_clock_in(DEVICE(&s->m33_core), "refclk", s->m_sysclk);
+    qdev_connect_clock_in(DEVICE(&s->m33_core), "cpuclk", s->m_sysclk);
+    object_property_set_link(OBJECT(&s->m33_core), "memory",
+                             OBJECT(get_system_memory()), &error_abort);
+    sysbus_realize(SYS_BUS_DEVICE(&s->m33_core), &error_fatal);
+    qdev_realize(DEVICE(&s->m_cluster), NULL, &error_fatal);
+}
+
+static void fsl_imx95_init(Object *obj)
+{
+    FslImx95State *s = FSL_IMX95(obj);
+    int i;
+
+    /*
+     *  A55 cluster - has to be first, so that the CPU affinity
+     *  matches the one declared in the dts
+     */
+    fsl_imx95_init_a55_cpus(s);
+
+    /* M33 */
+    fsl_imx95_init_m33(s);
+
+    object_initialize_child(obj, "gic", &s->gic, TYPE_ARM_GICV3);
+
+    object_initialize_child(obj, "ccm", &s->ccm, TYPE_IMX95_CCM);
+    object_initialize_child(obj, "analog", &s->analog, TYPE_IMX95_ANALOG);
+    object_initialize_child(obj, "src", &s->src, TYPE_IMX95_SRC);
+
+    for (i = 0; i < FSL_IMX95_NUM_MUS; i++) {
+        g_autofree char *name = g_strdup_printf("mu%d", i + 1);
+        object_initialize_child(obj, name, &s->mu[i], TYPE_IMX_MU);
+    }
+
+    for (i = 0; i < FSL_IMX95_NUM_LPUARTS; i++) {
+        g_autofree char *name = g_strdup_printf("lpuart%d", i + 1);
+        object_initialize_child(obj, name, &s->uart[i], TYPE_IMX_LPUART);
+    }
+
+    for (i = 0; i < FSL_IMX95_NUM_LPWDTS; i++) {
+        g_autofree char *name = g_strdup_printf("lpwdt%d", i + 1);
+        object_initialize_child(obj, name, &s->wdt[i], TYPE_IMX_LPWDT);
+    }
+
+    for (i = 0; i < FSL_IMX95_NUM_USDHCS; i++) {
+        g_autofree char *name = g_strdup_printf("usdhc%d", i + 1);
+        object_initialize_child(obj, name, &s->usdhc[i], TYPE_IMX_USDHC);
+    }
+}
+
+static void fsl_imx95_realize(DeviceState *dev, Error **errp)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+    FslImx95State *s = FSL_IMX95(dev);
+    DeviceState *gicdev = DEVICE(&s->gic);
+
+    int i, j;
+    int a_cores = MAX(1, ms->smp.cpus - 1);
+
+    /* A55 cluster */
+    fsl_imx95_realize_a55_cpus(s);
+
+    /* M33 core */
+    fsl_imx95_realize_m33(s);
+
+    /* GIC */
+    {
+        SysBusDevice *gicsbd = SYS_BUS_DEVICE(&s->gic);
+        QList *redist_region_count;
+
+        qdev_prop_set_uint32(gicdev, "num-cpu", a_cores);
+        qdev_prop_set_uint32(gicdev, "num-irq",
+                             FSL_IMX95_NUM_IRQS + GIC_INTERNAL);
+        redist_region_count = qlist_new();
+        qlist_append_int(redist_region_count, a_cores);
+        qdev_prop_set_array(gicdev, "redist-region-count", redist_region_count);
+        object_property_set_link(OBJECT(&s->gic), "sysmem",
+                                 OBJECT(get_system_memory()), &error_fatal);
+        qdev_prop_set_bit(gicdev, "has-lpi", true);
+        qdev_prop_set_bit(gicdev, "has-nmi", true);
+        if (!sysbus_realize(gicsbd, errp)) {
+            return;
+        }
+        sysbus_mmio_map(gicsbd, 0, fsl_imx95_memmap[FSL_IMX95_GIC_DIST].base);
+        sysbus_mmio_map(gicsbd, 1, fsl_imx95_memmap[FSL_IMX95_GIC_REDIST].base);
+
+        /*
+         * Wire the outputs from each CPU's generic timer and the GICv3
+         * maintenance interrupt signal to the appropriate GIC PPI inputs, and
+         * the GIC's IRQ/FIQ interrupt outputs to the CPU's inputs.
+         */
+        for (i = 0; i < MIN(a_cores, FSL_IMX95_NUM_CPUS); i++) {
+            DeviceState *cpudev = DEVICE(&s->cpu[i]);
+            int intidbase = FSL_IMX95_NUM_IRQS + i * GIC_INTERNAL;
+            qemu_irq irq;
+
+            /*
+             * Mapping from the output timer irq lines from the CPU to the
+             * GIC PPI inputs.
+             */
+            static const int timer_irqs[] = {
+                [GTIMER_PHYS] = ARCH_TIMER_NS_EL1_IRQ,
+                [GTIMER_VIRT] = ARCH_TIMER_VIRT_IRQ,
+                [GTIMER_HYP]  = ARCH_TIMER_NS_EL2_IRQ,
+                [GTIMER_SEC]  = ARCH_TIMER_S_EL1_IRQ,
+                [GTIMER_HYPVIRT] = ARCH_TIMER_NS_EL2_VIRT_IRQ,
+                [GTIMER_S_EL2_PHYS] = ARCH_TIMER_S_EL2_IRQ,
+                [GTIMER_S_EL2_VIRT] = ARCH_TIMER_S_EL2_VIRT_IRQ,
+             };
+
+            for (j = 0; j < ARRAY_SIZE(timer_irqs); j++) {
+                irq = qdev_get_gpio_in(gicdev, intidbase + timer_irqs[j]);
+                qdev_connect_gpio_out(cpudev, j, irq);
+            }
+
+            irq = qdev_get_gpio_in(gicdev, intidbase + ARCH_GIC_MAINT_IRQ);
+            qdev_connect_gpio_out_named(cpudev, "gicv3-maintenance-interrupt",
+                                        0, irq);
+
+            irq = qdev_get_gpio_in(gicdev, intidbase + VIRTUAL_PMU_IRQ);
+            qdev_connect_gpio_out_named(cpudev, "pmu-interrupt", 0, irq);
+
+            sysbus_connect_irq(gicsbd, i,
+                               qdev_get_gpio_in(cpudev, ARM_CPU_IRQ));
+            sysbus_connect_irq(gicsbd, i + a_cores,
+                               qdev_get_gpio_in(cpudev, ARM_CPU_FIQ));
+            sysbus_connect_irq(gicsbd, i + 2 * a_cores,
+                               qdev_get_gpio_in(cpudev, ARM_CPU_VIRQ));
+            sysbus_connect_irq(gicsbd, i + 3 * a_cores,
+                               qdev_get_gpio_in(cpudev, ARM_CPU_VFIQ));
+        }
+     }
+
+    create_its(s);
+
+    /* Messaging Units */
+    for (i = 0; i < FSL_IMX95_NUM_MUS; i++) {
+        struct {
+            hwaddr addr;
+            int irq;
+        } mu_a_table[] = {
+            { fsl_imx95_memmap[FSL_IMX95_MU_1_A].base, FSL_IMX95_MU_1_A_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_2_A].base, FSL_IMX95_MU_2_A_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_3_A].base, FSL_IMX95_MU_3_A_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_4_A].base, FSL_IMX95_MU_4_A_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_5_A].base, FSL_IMX95_MU_NO_IRQ },
+            { 0, 0 },
+            { fsl_imx95_memmap[FSL_IMX95_MU_7_A].base, FSL_IMX95_MU_7_A_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_8_A].base, FSL_IMX95_MU_8_A_IRQ },
+        };
+
+        struct {
+            hwaddr addr;
+            int irq;
+        } mu_b_table[] = {
+            { fsl_imx95_memmap[FSL_IMX95_MU_1_B].base, FSL_IMX95_MU_1_B_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_2_B].base, FSL_IMX95_MU_2_B_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_3_B].base, FSL_IMX95_MU_3_B_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_4_B].base, FSL_IMX95_MU_4_B_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_5_B].base, FSL_IMX95_MU_5_B_IRQ },
+            { 0, 0 },
+            { fsl_imx95_memmap[FSL_IMX95_MU_7_B].base, FSL_IMX95_MU_NO_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_MU_8_B].base, FSL_IMX95_MU_NO_IRQ },
+        };
+
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->mu[i]), errp)) {
+            return;
+        }
+
+        if (mu_a_table[i].addr == 0 || mu_b_table[i].addr == 0) {
+            continue;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->mu[i]), 0, mu_a_table[i].addr);
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->mu[i]), 1, mu_b_table[i].addr);
+
+        if (mu_a_table[i].irq != FSL_IMX95_MU_NO_IRQ) {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->mu[i]), 0,
+                               qdev_get_gpio_in(gicdev, mu_a_table[i].irq));
+        }
+
+        if (mu_b_table[i].irq != FSL_IMX95_MU_NO_IRQ) {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->mu[i]), 1,
+                               qdev_get_gpio_in(DEVICE(&s->m33_core),
+                                                mu_b_table[i].irq));
+        }
+    }
+
+    /* CCM */
+    if (!sysbus_realize(SYS_BUS_DEVICE(&s->ccm), errp)) {
+        return;
+    }
+    sysbus_mmio_map(SYS_BUS_DEVICE(&s->ccm), 0,
+                    fsl_imx95_memmap[FSL_IMX95_CCM].base);
+
+    /* Analog */
+    if (!sysbus_realize(SYS_BUS_DEVICE(&s->analog), errp)) {
+        return;
+    }
+    sysbus_mmio_map(SYS_BUS_DEVICE(&s->analog), 0,
+                    fsl_imx95_memmap[FSL_IMX95_ANA_PLLS].base);
+
+    /* SRC */
+    {
+        QList *a55_reset_vecs;
+        QList *a55_platform;
+
+        static const hwaddr res_vec_offset[] = {
+            0x164, 0x16C, 0x174, 0x17C, 0x184, 0x18C
+        };
+
+        a55_reset_vecs = qlist_new();
+
+        for (i = 0; i < ARRAY_SIZE(res_vec_offset); i++) {
+            qlist_append_int(a55_reset_vecs,
+                          fsl_imx95_memmap[FSL_IMX95_BLKCTRL_S_AON_2].base +
+                          res_vec_offset[i]);
+        }
+
+        /* Add HW modules in Wakeup Domain */
+        a55_platform = qlist_new();
+        qlist_append_link(a55_platform, OBJECT(&s->wdt[2]));
+        qlist_append_link(a55_platform, OBJECT(&s->wdt[3]));
+        qlist_append_link(a55_platform, OBJECT(&s->uart[2]));
+        qlist_append_link(a55_platform, OBJECT(&s->uart[3]));
+        qlist_append_link(a55_platform, OBJECT(&s->mu[6]));
+        qlist_append_link(a55_platform, OBJECT(&s->mu[7]));
+
+        qdev_prop_set_array(DEVICE(&s->src), "a55-reset-vecs", a55_reset_vecs);
+        qdev_prop_set_array(DEVICE(&s->src), "a55-platform",   a55_platform);
+
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->src), errp)) {
+            return;
+        }
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->src), 0,
+                        fsl_imx95_memmap[FSL_IMX95_SRC].base);
+    }
+
+    /* LPUARTs */
+    for (i = 0; i < FSL_IMX95_NUM_LPUARTS; i++) {
+        struct {
+            hwaddr addr;
+            unsigned int irq;
+            bool used_by_m33;
+        } serial_table[] = {
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_1].base,
+              FSL_IMX95_LPUART_1_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_2].base,
+              FSL_IMX95_LPUART_2_IRQ, true },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_3].base,
+              FSL_IMX95_LPUART_3_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_4].base,
+              FSL_IMX95_LPUART_4_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_5].base,
+              FSL_IMX95_LPUART_5_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_6].base,
+              FSL_IMX95_LPUART_6_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_7].base,
+              FSL_IMX95_LPUART_7_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPUART_8].base,
+              FSL_IMX95_LPUART_8_IRQ },
+         };
+
+        qdev_prop_set_chr(DEVICE(&s->uart[i]), "chardev", serial_hd(i));
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->uart[i]), errp)) {
+            return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->uart[i]), 0, serial_table[i].addr);
+
+        if (serial_table[i].used_by_m33) {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->uart[i]), 0,
+                               qdev_get_gpio_in(DEVICE(&s->m33_core),
+                               serial_table[i].irq));
+        } else {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->uart[i]), 0,
+                               qdev_get_gpio_in(gicdev, serial_table[i].irq));
+        }
+     }
+
+    /* Watchdogs */
+    for (i = 0; i < FSL_IMX95_NUM_LPWDTS; i++) {
+        struct {
+            hwaddr addr;
+            unsigned int irq;
+            bool used_by_m33;
+        } wdog_table[FSL_IMX95_NUM_LPWDTS] = {
+            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_1].base,
+              FSL_IMX95_LPWDOG_1_IRQ, true },
+            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_2].base,
+              FSL_IMX95_LPWDOG_2_IRQ, true },
+            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_3].base,
+              FSL_IMX95_LPWDOG_3_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_4].base,
+              FSL_IMX95_LPWDOG_4_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_5].base,
+              FSL_IMX95_LPWDOG_5_IRQ },
+         };
+
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->wdt[i]), errp)) {
+            return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->wdt[i]), 0, wdog_table[i].addr);
+
+        if (wdog_table[i].used_by_m33) {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->wdt[i]), 0,
+                              qdev_get_gpio_in(DEVICE(&s->m33_core),
+                              wdog_table[i].irq));
+        } else {
+            sysbus_connect_irq(SYS_BUS_DEVICE(&s->wdt[i]), 0,
+                              qdev_get_gpio_in(gicdev, wdog_table[i].irq));
+        }
+     }
+
+    /* USDHCs */
+    for (i = 0; i < FSL_IMX95_NUM_USDHCS; i++) {
+        struct {
+            hwaddr addr;
+            unsigned int irq;
+        } usdhc_table[FSL_IMX95_NUM_USDHCS] = {
+            { fsl_imx95_memmap[FSL_IMX95_USDHC_1].base, FSL_IMX95_USDHC1_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_USDHC_2].base, FSL_IMX95_USDHC2_IRQ },
+            { fsl_imx95_memmap[FSL_IMX95_USDHC_3].base, FSL_IMX95_USDHC3_IRQ },
+        };
+
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->usdhc[i]), errp)) {
+            return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->usdhc[i]), 0, usdhc_table[i].addr);
+        sysbus_connect_irq(SYS_BUS_DEVICE(&s->usdhc[i]), 0,
+                           qdev_get_gpio_in(gicdev, usdhc_table[i].irq));
+    }
+
+    /* Map devices as RAM so the values written can be read back by default */
+    fsl_imx95_map_ram("imx95.ddrc", FSL_IMX95_DDRC, s->ddrc, errp);
+    fsl_imx95_write_ddrc_cfg(s);
+
+    fsl_imx95_map_ram("imx95.fuses", FSL_IMX95_FUSES, s->fuses, errp);
+    fsl_imx95_map_ram("imx95.gpc", FSL_IMX95_GPC, s->gpc, errp);
+    fsl_imx95_map_ram("imx95.bbnsm", FSL_IMX95_BBNSM, s->bbnsm, errp);
+    fsl_imx95_map_ram("imx95.dsi", FSL_IMX95_DSI, s->dsi, errp);
+    fsl_imx95_map_ram("imx95.isi", FSL_IMX95_ISI, s->isi, errp);
+    fsl_imx95_map_ram("imx95.noc_camera", FSL_IMX95_NOC_CAMERA,
+                      s->noc_camera, errp);
+    fsl_imx95_map_ram("imx95.blk_ctrl_wakeup", FSL_IMX95_BLKCTRL_WAKEUPMIX1,
+                      s->blk_ctrl_wakeup, errp);
+    fsl_imx95_map_ram("imx95.blk_ctrl_aon_s", FSL_IMX95_BLKCTRL_S_AON_2,
+                      s->blk_ctrl_aon_s, errp);
+    fsl_imx95_map_ram("imx95.blk_ctrl_display", FSL_IMX95_BLK_CTRL_DISPLAY,
+                      s->blk_ctrl_display, errp);
+    fsl_imx95_map_ram("imx95.vfccu", FSL_IMX95_VFCCU, s->vfccu, errp);
+    fsl_imx95_map_ram("imx95.vfccu_fh0", FSL_IMX95_VFCCU_FH0,
+                      s->vfccu_fault_handler_0, errp);
+    fsl_imx95_map_ram("imx95.trdc_mgr1", FSL_IMX95_AON_TRDC_MGR1,
+                      s->trdc_mgr1, errp);
+    fsl_imx95_map_ram("imx95.trdc_mc1", FSL_IMX95_AON_TRDC_MC1,
+                      s->trdc_mc1, errp);
+    fsl_imx95_map_ram("imx95.sema42", FSL_IMX95_SEMA42_2, s->sema42_2, errp);
+    fsl_imx95_map_ram("imx95.edma3_1", FSL_IMX95_EDMA_3_1, s->edma3_1, errp);
+    fsl_imx95_map_ram("imx95.edma5_2", FSL_IMX95_EDMA_5_2, s->edma5_2, errp);
+
+    fsl_imx95_map_memory("imx95.rom", FSL_IMX95_M33_BOOT_ROM,
+                         s->m33_rom, true, errp);
+    fsl_imx95_map_memory("imx95.code_tcm", FSL_IMX95_M33_CODE_TCM,
+                         s->m33_code_tcm, false, errp);
+    fsl_imx95_map_memory("imx95.sys_tcm", FSL_IMX95_M33_SYSTEM_TCM,
+                         s->m33_sys_tcm, false, errp);
+
+    fsl_imx95_map_ram("imx95.ocram", FSL_IMX95_OCRAM, s->ocram, errp);
+
+    /* Unimplemented devices */
+    for (i = 0; i < ARRAY_SIZE(fsl_imx95_memmap); i++) {
+        switch (i) {
+        case FSL_IMX95_M33_BOOT_ROM:
+        case FSL_IMX95_M33_CODE_TCM:
+        case FSL_IMX95_M33_SYSTEM_TCM:
+        case FSL_IMX95_ANA_PLLS:
+        case FSL_IMX95_OCRAM:
+        case FSL_IMX95_CCM:
+        case FSL_IMX95_SRC:
+        case FSL_IMX95_GIC_DIST ... FSL_IMX95_GIC_REDIST:
+        case FSL_IMX95_DRAM:
+        case FSL_IMX95_LPUART_1:
+        case FSL_IMX95_LPUART_2:
+        case FSL_IMX95_LPUART_3 ... FSL_IMX95_LPUART_8:
+        case FSL_IMX95_USDHC_1 ... FSL_IMX95_USDHC_3:
+        case FSL_IMX95_LPWDOG_1 ... FSL_IMX95_LPWDOG_2:
+        case FSL_IMX95_LPWDOG_3 ... FSL_IMX95_LPWDOG_5:
+        case FSL_IMX95_MU_1_A ... FSL_IMX95_MU_8_B:
+        case FSL_IMX95_DDRC:
+        case FSL_IMX95_FUSES:
+        case FSL_IMX95_GPC:
+        case FSL_IMX95_BBNSM:
+        case FSL_IMX95_DSI:
+        case FSL_IMX95_ISI:
+        case FSL_IMX95_NOC_CAMERA:
+        case FSL_IMX95_BLKCTRL_WAKEUPMIX1:
+        case FSL_IMX95_BLKCTRL_S_AON_2:
+        case FSL_IMX95_BLK_CTRL_DISPLAY:
+        case FSL_IMX95_VFCCU ... FSL_IMX95_VFCCU_FH0:
+        case FSL_IMX95_AON_TRDC_MGR1 ... FSL_IMX95_AON_TRDC_MC1:
+        case FSL_IMX95_SEMA42_2:
+        case FSL_IMX95_EDMA_3_1:
+        case FSL_IMX95_EDMA_5_2:
+            /* device implemented and treated above */
+            break;
+
+        default:
+            {
+                g_autofree char *name = g_strdup_printf("dev%d", i);
+                g_autofree char *name_secure =
+                    g_strdup_printf("dev%d_secure", i);
+
+                create_unimplemented_device(name,
+                                            fsl_imx95_memmap[i].base,
+                                            fsl_imx95_memmap[i].size);
+                create_unimplemented_device(name_secure,
+                    FSL_IMX95_NS_TO_S(fsl_imx95_memmap[i].base),
+                    fsl_imx95_memmap[i].size);
+            }
+            break;
+        }
+    }
+}
+
+static void fsl_imx95_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    dc->realize = fsl_imx95_realize;
+
+    dc->desc = "i.MX 95 SoC";
+}
+
+static const TypeInfo fsl_imx95_types[] = {
+    {
+        .name = TYPE_FSL_IMX95,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(FslImx95State),
+        .instance_init = fsl_imx95_init,
+        .class_init = fsl_imx95_class_init,
+    },
+};
+
+DEFINE_TYPES(fsl_imx95_types)
diff --git a/hw/arm/imx95-evk.c b/hw/arm/imx95-evk.c
new file mode 100644
index 0000000000..8d67f834a2
--- /dev/null
+++ b/hw/arm/imx95-evk.c
@@ -0,0 +1,75 @@
+/*
+ * NXP i.MX 95 Evaluation Kit System Emulation
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "system/address-spaces.h"
+#include "system/system.h"
+
+#include "hw/arm/boot.h"
+#include "hw/arm/fsl-imx95.h"
+#include "hw/core/boards.h"
+#include "hw/core/loader.h"
+#include "hw/core/qdev-properties.h"
+#include "system/runstate.h"
+#include "system/qtest.h"
+#include "system/reset.h"
+#include "qemu/datadir.h"
+#include "qemu/error-report.h"
+#include "qapi/error.h"
+#include <libfdt.h>
+
+static void imx95_evk_init(MachineState *machine)
+{
+    FslImx95State *s;
+
+    if (machine->ram_size > FSL_IMX95_RAM_SIZE_MAX) {
+        error_report("RAM size " RAM_ADDR_FMT " above max supported"
+                     "(%08" PRIx64 ")",
+                     machine->ram_size, FSL_IMX95_RAM_SIZE_MAX);
+        exit(1);
+    }
+
+    s = FSL_IMX95(object_new(TYPE_FSL_IMX95));
+    object_property_add_child(OBJECT(machine), "soc", OBJECT(s));
+    sysbus_realize(SYS_BUS_DEVICE(s), &error_fatal);
+
+    memory_region_add_subregion(get_system_memory(), FSL_IMX95_RAM_START,
+                                machine->ram);
+
+    for (int i = 0; i < FSL_IMX95_NUM_USDHCS; i++) {
+        BusState *bus;
+        DeviceState *carddev;
+        BlockBackend *blk;
+        DriveInfo *di = drive_get(IF_SD, i, 0);
+
+        if (!di) {
+            continue;
+        }
+
+        blk = blk_by_legacy_dinfo(di);
+        bus = qdev_get_child_bus(DEVICE(&s->usdhc[i]), "sd-bus");
+        carddev = qdev_new(i ? TYPE_SD_CARD : TYPE_EMMC);
+        qdev_prop_set_drive_err(carddev, "drive", blk, &error_fatal);
+        qdev_realize(carddev, bus, &error_fatal);
+    }
+}
+
+static void imx95_evk_machine_init(MachineClass *mc)
+{
+    mc->desc = "NXP i.MX 95 EVK Board";
+    mc->init = imx95_evk_init;
+
+    /* Number of A55 cores + the M33 core */
+    mc->min_cpus = 2;
+    mc->default_cpus = FSL_IMX95_NUM_CPUS + 1;
+    mc->max_cpus = FSL_IMX95_NUM_CPUS + 1;
+    mc->default_ram_id = "imx95-evk.ram";
+}
+DEFINE_MACHINE("imx95-evk", imx95_evk_machine_init)
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index f3c1b0e00f..a195efc557 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -86,6 +86,8 @@ arm_common_ss.add(when: 'CONFIG_FSL_IMX8MP', if_true: files('fsl-imx8mp.c'))
 arm_common_ss.add(when: 'CONFIG_FSL_IMX8MP_EVK', if_true: files('imx8mp-evk.c'))
 arm_common_ss.add(when: 'CONFIG_FSL_IMX8MM', if_true: files('fsl-imx8mm.c'))
 arm_common_ss.add(when: 'CONFIG_FSL_IMX8MM_EVK', if_true: files('imx8mm-evk.c'))
+arm_common_ss.add(when: 'CONFIG_FSL_IMX95', if_true: files('fsl-imx95.c'))
+arm_common_ss.add(when: 'CONFIG_FSL_IMX95_EVK', if_true: files('imx95-evk.c'))
 arm_common_ss.add(when: 'CONFIG_ARM_SMMUV3', if_true: files('smmuv3.c'))
 arm_common_ss.add(when: 'CONFIG_ARM_SMMUV3_ACCEL', if_true: files('smmuv3-accel.c'))
 stub_ss.add(files('smmuv3-accel-stubs.c'))
diff --git a/include/hw/arm/fsl-imx95.h b/include/hw/arm/fsl-imx95.h
new file mode 100644
index 0000000000..16dc75fa26
--- /dev/null
+++ b/include/hw/arm/fsl-imx95.h
@@ -0,0 +1,361 @@
+/*
+ * i.MX 95 SoC Definitions
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef FSL_IMX95_H
+#define FSL_IMX95_H
+
+#include "cpu.h"
+#include "hw/cpu/cluster.h"
+#include "hw/arm/armv7m.h"
+#include "hw/core/qdev-clock.h"
+#include "hw/char/imx_lpuart.h"
+#include "hw/intc/arm_gicv3_common.h"
+#include "hw/intc/armv7m_nvic.h"
+#include "hw/misc/imx95_analog.h"
+#include "hw/misc/imx95_src.h"
+#include "hw/misc/imx95_ccm.h"
+#include "hw/misc/imx_mu.h"
+#include "hw/core/or-irq.h"
+#include "hw/sd/sdhci.h"
+#include "hw/watchdog/imx_lpwdog.h"
+#include "hw/core/sysbus.h"
+#include "qom/object.h"
+#include "qemu/units.h"
+
+#define TYPE_FSL_IMX95 "fsl-imx95"
+OBJECT_DECLARE_SIMPLE_TYPE(FslImx95State, FSL_IMX95)
+
+#define FSL_IMX95_RAM_START        0x80000000
+#define FSL_IMX95_RAM_SIZE_MAX     (8 * GiB)
+
+#define FSL_IMX95_SM_LOAD_ADDR_M33      (0x1FFC0000)
+#define FSL_IMX95_SM_LOAD_ADDR_A55      (0x201C0000)
+#define FSL_IMX95_ATF_LOAD_ADDR         (0x8A200000)
+#define FSL_IMX95_KERNEL_LOAD_ADDR      (0x90800000)
+#define FSL_IMX95_ROOTFS_ADDR           (0xC0000000)
+
+#define FSL_IMX95_M33_CODE_TCM_START    0x20180000
+#define FSL_IMX95_M33_BOOT_ROM_START    FSL_IMX95_M33_A55_MEM_OFFSET
+
+enum FslImx9Configuration {
+    FSL_IMX95_NUM_CPUS         = 6,
+    FSL_IMX95_NUM_IRQS         = 384,
+    FSL_IMX95_NUM_LPUARTS      = 8,
+    FSL_IMX95_NUM_USDHCS       = 3,
+    FSL_IMX95_NUM_LPWDTS       = 5,
+    FSL_IMX95_NUM_MUS          = 8,
+};
+
+#define FSL_IMX95_NS_S_OFFSET (0x10000000)
+
+enum ARMSecurityState {
+    NS,
+    S,
+    N_SEC_STATES
+};
+
+enum FslImx95Core {
+    M,
+    A,
+    N_CORES
+};
+
+struct FslImx95State {
+    SysBusDevice       parent_obj;
+
+    CPUClusterState    a_cluster, m_cluster;
+    ARMCPU             cpu[FSL_IMX95_NUM_CPUS];
+    ARMv7MState        m33_core;
+
+    Clock              *m_sysclk;
+    Clock              *sysclk;
+    GICv3State         gic;
+    IMX95CCMState      ccm;
+    IMXMUState         mu[FSL_IMX95_NUM_MUS];
+    IMX95AnalogState   analog;
+    IMX95SRCState      src;
+    IMXLpuartState     uart[FSL_IMX95_NUM_LPUARTS];
+    SDHCIState         usdhc[FSL_IMX95_NUM_USDHCS];
+    IMXLpWdtState      wdt[FSL_IMX95_NUM_LPWDTS];
+
+    MemoryRegion       dsi[N_SEC_STATES];
+    MemoryRegion       isi[N_SEC_STATES];
+    MemoryRegion       noc_camera[N_SEC_STATES];
+    MemoryRegion       blk_ctrl_display[N_SEC_STATES];
+    MemoryRegion       vfccu[N_SEC_STATES];
+    MemoryRegion       vfccu_fault_handler_0[N_SEC_STATES];
+    MemoryRegion       trdc_mgr1[N_SEC_STATES];
+    MemoryRegion       trdc_mc1[N_SEC_STATES];
+    MemoryRegion       sema42_2[N_SEC_STATES];
+    MemoryRegion       bbnsm[N_SEC_STATES];
+    MemoryRegion       blk_ctrl_aon_s[N_SEC_STATES];
+    MemoryRegion       gpc[N_SEC_STATES];
+    MemoryRegion       edma3_1[N_SEC_STATES], edma5_2[N_SEC_STATES];
+    MemoryRegion       ocram[N_SEC_STATES];
+    MemoryRegion       ddrc[N_SEC_STATES];
+    MemoryRegion       fuses[N_SEC_STATES];
+    MemoryRegion       blk_ctrl_wakeup[N_SEC_STATES];
+
+    MemoryRegion       m33_rom[N_CORES][N_SEC_STATES];
+    MemoryRegion       m33_code_tcm[N_CORES][N_SEC_STATES];
+    MemoryRegion       m33_sys_tcm[N_CORES][N_SEC_STATES];
+};
+
+enum FslImx9MemoryRegions {
+    FSL_IMX95_DRAM,
+    FSL_IMX95_M33_BOOT_ROM,
+    FSL_IMX95_M33_CODE_TCM,
+    FSL_IMX95_M33_SYSTEM_TCM,
+    FSL_IMX95_M7_ITCM,
+    FSL_IMX95_OCRAM,
+    FSL_IMX95_EDMA_5_2,
+    FSL_IMX95_BLKCTRL_WAKEUPMIX1,
+    FSL_IMX95_LPWDOG_3,
+    FSL_IMX95_LPWDOG_4,
+    FSL_IMX95_LPWDOG_5,
+    FSL_IMX95_LPI2C_3,
+    FSL_IMX95_LPI2C_4,
+    FSL_IMX95_LPSPI_3,
+    FSL_IMX95_LPSPI_4,
+    FSL_IMX95_LPUART_3,
+    FSL_IMX95_LPUART_4,
+    FSL_IMX95_LPUART_5,
+    FSL_IMX95_LPUART_6,
+    FSL_IMX95_LPUART_7,
+    FSL_IMX95_LPUART_8,
+    FSL_IMX95_LPI2C_5,
+    FSL_IMX95_LPI2C_6,
+    FSL_IMX95_LPI2C_7,
+    FSL_IMX95_LPI2C_8,
+    FSL_IMX95_LPSPI_5,
+    FSL_IMX95_LPSPI_6,
+    FSL_IMX95_LPSPI_7,
+    FSL_IMX95_LPSPI_8,
+    FSL_IMX95_WAKEUP_TRDC_MGR_3,
+    FSL_IMX95_USDHC_1,
+    FSL_IMX95_USDHC_2,
+    FSL_IMX95_USDHC_3,
+    FSL_IMX95_ELE_ISP_AP,
+    FSL_IMX95_GPIO2,
+    FSL_IMX95_GPIO3,
+    FSL_IMX95_GPIO4,
+    FSL_IMX95_GPIO5,
+    FSL_IMX95_NOC_MAIN,
+    FSL_IMX95_EDMA_3_1,
+    FSL_IMX95_BLKCTRL_NS_AON_1,
+    FSL_IMX95_SYS_CTR_CTRLBASE,
+    FSL_IMX95_SYS_CTR_CMPBASE,
+    FSL_IMX95_SYS_CTR_RDBASE,
+    FSL_IMX95_LPWDOG_1,
+    FSL_IMX95_LPWDOG_2,
+    FSL_IMX95_LPI2C_1,
+    FSL_IMX95_LPI2C_2,
+    FSL_IMX95_LPUART_1,
+    FSL_IMX95_LPSPI_1,
+    FSL_IMX95_LPSPI_2,
+    FSL_IMX95_LPUART_2,
+    FSL_IMX95_IOMUXC_1,
+    FSL_IMX95_M33_CACHE_CTRL,
+    FSL_IMX95_ADC_1,
+    FSL_IMX95_EIM_A,
+    FSL_IMX95_ERM_A,
+    FSL_IMX95_AON_TRDC_MGR1,
+    FSL_IMX95_AON_TRDC_MC1,
+    FSL_IMX95_LPTPM_1,
+    FSL_IMX95_LPTPM_2,
+    FSL_IMX95_LPTPM_3,
+    FSL_IMX95_LPTPM_4,
+    FSL_IMX95_LPTPM_5,
+    FSL_IMX95_LPTPM_6,
+    FSL_IMX95_VFCCU,
+    FSL_IMX95_VFCCU_FH0,
+    FSL_IMX95_MU_1_A,
+    FSL_IMX95_MU_1_B,
+    FSL_IMX95_MU_2_A,
+    FSL_IMX95_MU_2_B,
+    FSL_IMX95_MU_3_A,
+    FSL_IMX95_MU_3_B,
+    FSL_IMX95_MU_4_A,
+    FSL_IMX95_MU_4_B,
+    FSL_IMX95_MU_5_A,
+    FSL_IMX95_MU_5_B,
+    FSL_IMX95_MU_6_A,
+    FSL_IMX95_MU_6_B,
+    FSL_IMX95_MU_7_A,
+    FSL_IMX95_MU_7_B,
+    FSL_IMX95_MU_8_A,
+    FSL_IMX95_MU_8_B,
+    FSL_IMX95_SEMA42_2,
+    FSL_IMX95_WAKEUP_TRDC_MGR_2,
+    FSL_IMX95_WAKEUP_TRDC_MEM_CHECK_2,
+    FSL_IMX95_BBNSM,
+    FSL_IMX95_CCM,
+    FSL_IMX95_SRC,
+    FSL_IMX95_GPC,
+    FSL_IMX95_ANA_PLLS,
+    FSL_IMX95_BLKCTRL_S_AON_2,
+    FSL_IMX95_FUSES,
+    FSL_IMX95_V2X,
+    FSL_IMX95_GPIO1,
+    FSL_IMX95_FLEXSPI_1_RX_FIFO,
+    FSL_IMX95_FLEXSPI_1_TX_FIFO,
+    FSL_IMX95_ELE_AHB_TARGET,
+    FSL_IMX95_GIC_DIST,
+    FSL_IMX95_GIC_MSI,
+    FSL_IMX95_GIC_REDIST,
+    FSL_IMX95_AIPS4,
+    FSL_IMX95_M7_CPUWAIT,
+    FSL_IMX95_M7_LSTCU,
+    FSL_IMX95_M7_EIM,
+    FSL_IMX95_M7_ERM,
+    FSL_IMX95_M7_CMU1,
+    FSL_IMX95_M7_CMU2,
+    FSL_IMX95_M7_MCM,
+    FSL_IMX95_A55_CPUWAIT,
+    FSL_IMX95_A55_TEMPSENSE,
+    FSL_IMX95_NPU_LSTCU,
+    FSL_IMX95_NPU_EIM,
+    FSL_IMX95_NPU_ERM,
+    FSL_IMX95_NEUTRON_SRAM,
+    FSL_IMX95_NEUTRON_CTRL,
+    FSL_IMX95_BLK_CTRL_CAMERA,
+    FSL_IMX95_CAMERA_TROUT,
+    FSL_IMX95_CAMERA_TRDC_MANAGER,
+    FSL_IMX95_CAMERA_TRDC_MEM_CHECK,
+    FSL_IMX95_CAMERA_MU_1_A,
+    FSL_IMX95_CAMERA_MU_2_A,
+    FSL_IMX95_CAMERA_MU_3_A,
+    FSL_IMX95_CAMERA_MU_4_A,
+    FSL_IMX95_CAMERA_MU_5_A,
+    FSL_IMX95_CAMERA_MU_6_A,
+    FSL_IMX95_CAMERA_MU_7_A,
+    FSL_IMX95_CAMERA_MU_8_A,
+    FSL_IMX95_CAMERA_MU_9_A,
+    FSL_IMX95_DSI,
+    FSL_IMX95_ISI,
+    FSL_IMX95_NOC_CAMERA,
+    FSL_IMX95_BLK_CTRL_DISPLAY,
+    FSL_IMX95_DISPLAY_TROUT,
+    FSL_IMX95_DISPLAY_TRDC_MANAGER,
+    FSL_IMX95_DISPLAY_TRDC_MEM_CHECK,
+    FSL_IMX95_DISPLAY_IRQ_STEER,
+    FSL_IMX95_BLK_CTRL_HSIO,
+    FSL_IMX95_HSIO_TROUT,
+    FSL_IMX95_HSIO_TRDC_MANAGER,
+    FSL_IMX95_HSIO_TRDC_MEM_CHECK,
+    FSL_IMX95_USB_1_CTRL,
+    FSL_IMX95_USB_2_CTRL,
+    FSL_IMX95_PCIE_1_CTRL,
+    FSL_IMX95_PCIE_2_CTRL,
+    FSL_IMX95_PCIE_1_PHY,
+    FSL_IMX95_PCIE_2_PHY,
+    FSL_IMX95_BLK_CTRL_VPU,
+    FSL_IMX95_VPU_TROUT,
+    FSL_IMX95_VPU_TRDC_MANAGER,
+    FSL_IMX95_VPU_TRDC_MEM_CHECK,
+    FSL_IMX95_NOC_VPU,
+    FSL_IMX95_DDRC,
+    FSL_IMX95_DDRC_PERFMON,
+    FSL_IMX95_DDR_PHY,
+    FSL_IMX95_BLK_CTRL_NETC,
+    FSL_IMX95_NETC_TROUT,
+    FSL_IMX95_NETC_TRDC_MANAGER,
+    FSL_IMX95_NETC_TRDC_MEM_CHECK,
+};
+
+enum FslImx9Irqs {
+    FSL_IMX95_USDHC1_IRQ   = 86,
+    FSL_IMX95_USDHC2_IRQ   = 87,
+    FSL_IMX95_USDHC3_IRQ   = 191,
+
+    FSL_IMX95_LPUART_1_IRQ    = 19,
+    FSL_IMX95_LPUART_2_IRQ    = 20,
+    FSL_IMX95_LPUART_3_IRQ    = 64,
+    FSL_IMX95_LPUART_4_IRQ    = 65,
+    FSL_IMX95_LPUART_5_IRQ    = 66,
+    FSL_IMX95_LPUART_6_IRQ    = 67,
+    FSL_IMX95_LPUART_7_IRQ    = 68,
+    FSL_IMX95_LPUART_8_IRQ    = 69,
+
+    FSL_IMX95_LPSPI_1_IRQ   = 16,
+    FSL_IMX95_LPSPI_2_IRQ   = 17,
+    FSL_IMX95_LPSPI_3_IRQ   = 61,
+    FSL_IMX95_LPSPI_4_IRQ   = 62,
+    FSL_IMX95_LPSPI_5_IRQ   = 177,
+    FSL_IMX95_LPSPI_6_IRQ   = 178,
+    FSL_IMX95_LPSPI_7_IRQ   = 179,
+    FSL_IMX95_LPSPI_8_IRQ   = 180,
+
+    FSL_IMX95_LPI2C_1_IRQ     = 13,
+    FSL_IMX95_LPI2C_2_IRQ     = 14,
+    FSL_IMX95_LPI2C_3_IRQ     = 58,
+    FSL_IMX95_LPI2C_4_IRQ     = 59,
+    FSL_IMX95_LPI2C_5_IRQ     = 181,
+    FSL_IMX95_LPI2C_6_IRQ     = 182,
+    FSL_IMX95_LPI2C_7_IRQ     = 183,
+    FSL_IMX95_LPI2C_8_IRQ     = 184,
+
+    FSL_IMX95_USB_1_CTRL_IRQ     = 175,
+    FSL_IMX95_USB_2_CTRL_IRQ     = 176,
+    FSL_IMX95_USB1_WAKEUP_IRQ     = 173,
+    FSL_IMX95_USB2_WAKEUP_IRQ     = 174,
+
+    FSL_IMX95_GPIO1_REQ0_IRQ  = 10,
+    FSL_IMX95_GPIO1_REQ1_IRQ  = 11,
+    FSL_IMX95_GPIO2_REQ0_IRQ  = 49,
+    FSL_IMX95_GPIO2_REQ1_IRQ  = 50,
+    FSL_IMX95_GPIO3_REQ0_IRQ  = 51,
+    FSL_IMX95_GPIO3_REQ1_IRQ  = 52,
+    FSL_IMX95_GPIO4_REQ0_IRQ  = 53,
+    FSL_IMX95_GPIO4_REQ1_IRQ  = 54,
+    FSL_IMX95_GPIO5_REQ0_IRQ  = 55,
+    FSL_IMX95_GPIO5_REQ1_IRQ  = 56,
+
+    FSL_IMX95_LPWDOG_1_IRQ    = 31,
+    FSL_IMX95_LPWDOG_2_IRQ    = 32,
+    FSL_IMX95_LPWDOG_3_IRQ    = 77,
+    FSL_IMX95_LPWDOG_4_IRQ    = 78,
+    FSL_IMX95_LPWDOG_5_IRQ    = 79,
+
+    FSL_IMX95_PCI1_INTA_IRQ = 306,
+    FSL_IMX95_PCI1_INTB_IRQ = 307,
+    FSL_IMX95_PCI1_INTC_IRQ = 308,
+    FSL_IMX95_PCI1_INTD_IRQ = 309,
+    FSL_IMX95_PCI1_MSI_IRQ  = 310,
+
+    FSL_IMX95_PCI2_INTA_IRQ = 312,
+    FSL_IMX95_PCI2_INTB_IRQ = 313,
+    FSL_IMX95_PCI2_INTC_IRQ = 314,
+    FSL_IMX95_PCI2_INTD_IRQ = 315,
+    FSL_IMX95_PCI2_MSI_IRQ  = 316,
+
+    FSL_IMX95_LPTMR1_IRQ = 18,
+    FSL_IMX95_LPTMR2_IRQ = 63,
+
+    FSL_IMX95_MU_1_A_IRQ = 224,
+    FSL_IMX95_MU_2_A_IRQ = 226,
+    FSL_IMX95_MU_3_A_IRQ = 228,
+    FSL_IMX95_MU_4_A_IRQ = 230,
+    FSL_IMX95_MU_5_A_IRQ = 205,
+    FSL_IMX95_MU_6_A_IRQ = 206,
+    FSL_IMX95_MU_7_A_IRQ = 234,
+    FSL_IMX95_MU_8_A_IRQ = 235,
+
+    FSL_IMX95_MU_1_B_IRQ = 225,
+    FSL_IMX95_MU_2_B_IRQ = 227,
+    FSL_IMX95_MU_3_B_IRQ = 229,
+    FSL_IMX95_MU_4_B_IRQ = 231,
+    FSL_IMX95_MU_5_B_IRQ = 232,
+    FSL_IMX95_MU_6_B_IRQ = 233,
+    FSL_IMX95_MU_7_B_IRQ = 207,
+    FSL_IMX95_MU_8_B_IRQ = 208,
+};
+
+#endif /* FSL_IMX95_H */
-- 
2.53.0


