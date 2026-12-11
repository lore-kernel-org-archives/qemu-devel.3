Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C223606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FHdsyLZ8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKT-0004qn-9X; Fri, 11 Dec 2026 02:46:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKN-0004q0-EP; Fri, 11 Dec 2026 02:46:03 -0500
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKK-0007IQ-LH; Fri, 11 Dec 2026 02:46:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TdYlHTNg5uEikfqBn/+m/QfwfZIV+iKguF5/u0y7pizF44uWprb73Fdny8KNNprwByxvRUgVTdv7IEPOaKOoz/L7P3Z4nmzSG5I5zzpUFUQWjNUM6Z7ljDYffz5Qz/Zdy49GG1yGsmTZlu9CEl4RUD9oMjPX1IFbV7Cs6uZ2tt0LVyz7gu2JR8Vk+oDqvLf51UebUi+Mst/bpa9qNj8bYSGuR2MTl5w8pPlz2V50gTVev3AUd7Qg5Dz9zI7IhuRTG5GL8KpTPs1J7xlm8C6PBgM0pjebkBwe4E4qwcHJxnkL4M3jfkDzyuhAX8NT899Z40s/GGMXOwh7RKM8gQ622g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k7W/ASZnjSdmwgMLiEBmb6ThtZYL5cu3lhpOLtS1RVI=;
 b=m3MC0QzS/XRAetrAUoknaupbXAn7cDZtl3RnxIaEvY1q8FarLxh984TI12NoQMFtAU60YHDJYdW/qfNFXytgbxro63b0nAaK/O+PMc7uin9EAXtdEzrxEF+A5iLyNh4ee/Vm6nox9cYnALQM1FcS3nml87jKthykW//R+FWKJTfy65+Zz1Kgqzdp78q/arhbsFDzdEY4BJfnez0GaQqFw6PTyF2ezKiSAIMCRB+MXJn1hCeJb5ga3T8EtzcZ2e+GW8eAS1DOtcNM1v+UMcOH4tyWH9BHUbOToCo2NQcQKf/q9JUibarfEvh9cp43k13rriG+wSFzkuKY8dXqIOeRzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k7W/ASZnjSdmwgMLiEBmb6ThtZYL5cu3lhpOLtS1RVI=;
 b=FHdsyLZ8NmXGMKXtBjtW9R6knneSOYWNHDYCaKEh4/KapW6VZEhs1i08QGmqdUpNQcHAH5u8rn7uuznOr+5EktHYOyHnhhkIoJQMDFy3m1UzGO29koaMxC5zg7vbjDuslef3rI5AlXqbGa47jffhsJmjSD8edXCdWhJrT4KmH5MFfFk2k48U565WsR891pnB8gBpwN9kqKE/NlKU2ilv12ELtIZ436rTfwInduh4svEUdzVEFGg8nOXWLFPxG8AB+IXuR6E3oo6BEdwi7slYS5Mg8NQoLO9fhScZe0c7CNAw+ilsFx/WgaM8YNqmt6T4NHL2OA/ZPFOQkz1DVghqLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV2PR04MB11566.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:45:54 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:45:54 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH 2/9] hw/misc: Add i.MX95 CCM implementation
Date: Fri, 11 Dec 2026 09:46:30 +0200
Message-ID: <20261211074640.1458998-3-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM5PR03CA0014.eurprd03.prod.outlook.com
 (2603:10a6:206:15::29) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV2PR04MB11566:EE_
X-MS-PublicTrafficType: Email
client-request-id: ed30a28e-d952-4ea6-a520-3a04ce370081
request-id: 39c8b9b4-67d5-4df7-69f6-08df575ac93c
X-MS-Office365-Filtering-Correlation-Id: 39c8b9b4-67d5-4df7-69f6-08df575ac93c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|19092799006|1800799024|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: 8p/K3b2FLCXSJBbt+IxPhx3/zSDUVbEogQsVarDy7G8rf+e41NKh6Hvy6s+Is5MkUVz8DOddU32XnPSNV5W518styN2ED6jPhP9pHaE9yv41yCiNaHzNP/Mgau+FfpQxadvmsDEwAwBLuhPhiQ4dJPskGLL5HnPq/IXS7ltno/fawEjEsCO/gjAzqiCiS68jWNTfA7Qai+0hppaXJyFJ95UqrPCWq9Eqf02poe1NjgOEKNnJUeJD2xrmI/eBr1vM3FUsgiIZENBaz75cFZGI3vxsdZfH+KdHixT3gzUDL37AyE95YwWZySwh0xUoxIw1D6Wo63jGPa+K8rk1niiDknykX7TmmQi1L+WOiidTUIf48hCKkj/AyuLl/JsZUEmZltvPR5YtTgi8RGYLnOkg6DDsWiT4e97guKX2+UmgQEN6AYWjvzCubUOzTMae5Gxg6Zt2k/3cDmm2cQFS36yEuqESxuJE9bNtWIGAWwnyBTnENloo918/p3XhdV7/jjJ8kJBaBwCZ7KBGObJsQ4Up1vHQuGJUWiDHkQwUNpCYmKWBnPLMWtpFKhZOo6aXgABI3HdCV45/TYt/RFQfi31uiFM+oGF28/TqCiXFKXbcR2WhgF38eRweGXxjNdySPAKYeUU8gwnmnSIGv2qeB4o3gidLAvESpcidIiUdMCSfFxw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(19092799006)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(10067099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9dYNMf4qWgFXqoSeAvnLVMtDV+eqp4lCWkYM0Uf4b5UPsXIl/B+dpi2hR8xs?=
 =?us-ascii?Q?j0/8iJJiGObI9RNnaaZVl7V++piZgEEbWUWicgEUQnKy/zzDSRk7ul/cLoJO?=
 =?us-ascii?Q?C+M9MIWKJ3/HwP4iIrYjX2rh9FncouTImjEzXwA+kL1NEu/i/OcM9Yznk47f?=
 =?us-ascii?Q?1pMs7gP/oJT1Pm43M8JoCYK2IJ05yGPHkah1buk0v1Yie3hYVON4WJSrqg6X?=
 =?us-ascii?Q?kiV21Yk8M7bKgx36t2Rf6lp8VVYGWQVPVA+B2hEK0eZiNCA33vQSfmW2k9Ms?=
 =?us-ascii?Q?49EZBxFPAl+FTEesOXhbqMaXmqoWEoJ2O3aw8edcHQSXQ9Uja2KssYAGldT1?=
 =?us-ascii?Q?RzAuIdPnR0Q6EMtYLpmuplsclxL7aYo0JEnwhs6PWTuv0Moa8mcGR6qrf8H+?=
 =?us-ascii?Q?n4qCBm0oWupIYWH1zXvqscmdHSTRk1iBSrdUk4CQPcaR+ndR3FZ7wyC7DDY1?=
 =?us-ascii?Q?OvlFen55dBMHalkg4BHauBy/MiEzUb5cAkm9spps0fnYspk/jyPvzD3+K39p?=
 =?us-ascii?Q?dSp01/ycheERTWrocEbvIHJoVscOQSydvf44oDlpIbC8nvZJK3awweu+HEZo?=
 =?us-ascii?Q?Q9PUAuszobnn88dD4RFMvW76/PBdh6iZYPH5lETmbiLirGwwzb3SgaA3vjlX?=
 =?us-ascii?Q?oZ0hfHwlPO8EYCUq2ZQcl1mGcAb04GOYIuvBu1J9oCmqf5tG0RdPrcfCcPen?=
 =?us-ascii?Q?HloSbFeKOwAeuwgPCGD1RofNuYhuRR0/Lymz1NNKGOc7s0fHUgU//TNI+V7A?=
 =?us-ascii?Q?GuNsd2/rruoOFL8aNRZMJHKrUndso0toG0Ckl2lLaIbErXd939lMNR18Xern?=
 =?us-ascii?Q?vt7YxK0vSDVXDrVKAXlzerr+P5LEnHWbURiWWZ29z5q7jiljN2e8lIFm8LyS?=
 =?us-ascii?Q?Nuy3JAj9W/itvpJAVppQ/YSsrvAopmvFg+IrmzzkXToPT/Vyqf1kZYx2DIdJ?=
 =?us-ascii?Q?rcAxTRcpmsvUda4R1HvMsEgIcKeRnrmFUBcj3DAQQNt7bdiijpkVCiBAcCHi?=
 =?us-ascii?Q?NdZd9s+Xg0YwGryDR6i3sjJdijATboac20f31KD/g3/FJE3XLuAPyiOUcran?=
 =?us-ascii?Q?eMLHSYQVev0xP7d8wHTFc496K+BbLQLcoQ6IOKvXWWLRLCfuMShiBGTUfwMp?=
 =?us-ascii?Q?uOe7vyTzOWsYRyshgY2VB0Q8x7S0RcO4L3O+woQ/LOAddG424iq+1oiwwJq+?=
 =?us-ascii?Q?ksMz/NXuIO7ZW2ibgqU6hk0mtzeOhxgUQxwVYp5vftjBQ0NM63tPh8Uadk8p?=
 =?us-ascii?Q?jzpE4lRBwHczLINzDg9aTiQ+M7/gyMAycSqqPL3HiJnbMI9ixTiYlcHI/JbB?=
 =?us-ascii?Q?+H9Y1qRc9mCtNiiAkujhc6pWbmb7XyOHC5hXiok9wtW0Iv9TN8RhY4DqPdfJ?=
 =?us-ascii?Q?A369DBRuPYWVYMaFXoFshtff7KA4VLdkbKC9svlHiCxUgXCehd5yvRvAHOzN?=
 =?us-ascii?Q?M0CyFvwfn38XIji2K26/9nSQVTu0R7XJAXuybZCGTi+2W3Ks3yLn/RL9E/qC?=
 =?us-ascii?Q?/KqhUdpx+YfRRuCYiwtY9F7HU5l59Q3jl1F+BQoyNoyuee2gFR1DT07fO4oN?=
 =?us-ascii?Q?BAjCiDboIP1BZEDkhjDZ+hBOgWMkojJyLnZzPoSU1KakBmLFFUI9ji9NHhFH?=
 =?us-ascii?Q?d+04f+CDEFZ3AGuaIs+3eiN2QXuFAg9FSsxejS/uTeEzaQJ0ygWNjf8e6RbX?=
 =?us-ascii?Q?HPXFHzYhaw7zKu0yvxS0PG2GXicprowmzuVs+cjpYs13gtk2ve5qoZok1ryC?=
 =?us-ascii?Q?5TF7csH8uw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39c8b9b4-67d5-4df7-69f6-08df575ac93c
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:45:54.5854 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gh7zJTVX4vvsInx7IXfSMrC5OsnSqSC34vQ72+DWUwAup4pAi4qVQ8BQ3nLW95EHfRhabpxwOhBeHtFuFJrlng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11566
Received-SPF: permerror client-ip=2a01:111:f403:c201::1;
 envelope-from=radu.pascale@nxp.com;
 helo=AM0PR83CU005.outbound.protection.outlook.com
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

The Clock Control Module implementation provides the needed register
interface for the software to set/read clock frequencies and other
settings with which this module is concerned. Internally, no clock
frequencies are computed yet, since there is no need.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/misc/Kconfig             |   4 +
 hw/misc/imx95_ccm.c         | 424 ++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build         |   1 +
 hw/misc/trace-events        |  10 +
 include/hw/misc/imx95_ccm.h |  87 ++++++++
 5 files changed, 526 insertions(+)
 create mode 100644 hw/misc/imx95_ccm.c
 create mode 100644 include/hw/misc/imx95_ccm.h

diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
index b9f95bc5ba..cadfcac789 100644
--- a/hw/misc/Kconfig
+++ b/hw/misc/Kconfig
@@ -137,6 +137,10 @@ config FSL_IMX8MP_CCM
 config FSL_IMX95_ANALOG
     bool
 
+config FSL_IMX95_CCM
+    bool
+    select IMX_CCM
+
 config STM32_RCC
     bool
 
diff --git a/hw/misc/imx95_ccm.c b/hw/misc/imx95_ccm.c
new file mode 100644
index 0000000000..4ff9ee909e
--- /dev/null
+++ b/hw/misc/imx95_ccm.c
@@ -0,0 +1,424 @@
+/*
+ * i.MX 95 CCM IP block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * Based on hw/misc/imx8mp_ccm.c
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+
+#include "hw/misc/imx95_ccm.h"
+#include "migration/vmstate.h"
+#include "qapi/error.h"
+#include "trace.h"
+
+#define CLOCK_ROOT_INDEX(offset)   ((offset) / 0x80)
+#define CLOCK_ROOT_BITOP(offset)   ((offset) % 0x80)
+
+#define GPR_INDEX(offset)   ((offset) >> 4)
+#define GPR_BITOP(offset)   ((offset) & (hwaddr)0xF)
+
+#define OSCPLL_LPCG_INDEX(offset)   ((offset) / 0x40)
+#define OSCPLL_LPCG_REG(offset)     (((offset) % 0x40) >> 2)
+
+#define CCM_AUTHEN_RESET        (0xFFFF0000)
+#define CCM_STATUS1_RESET       (0x0000FFFF)
+#define OSCPLL_DIRECT_RESET     (0x00000001)
+#define LPCG_DIRECT_RESET       (0x000F0001)
+#define CCM_DIRECT_ON           BIT(0)
+#define CCM_STATUS0_ON          BIT(0)
+
+static void imx95_ccm_reset(DeviceState *dev)
+{
+    IMX95CCMState *s = IMX95_CCM(dev);
+    int i;
+
+    memset(s->clk_root, 0, sizeof(s->clk_root));
+    memset(s->gpr, 0, sizeof(s->gpr));
+    memset(s->oscpll, 0, sizeof(s->oscpll));
+    memset(s->lpcg, 0, sizeof(s->lpcg));
+
+    for (i = 0; i < IMX95_CCM_CLK_ROOTS_MAX; i++) {
+        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][i] = CCM_AUTHEN_RESET;
+    }
+
+    /* Odd columns hold the GPR AUTHEN registers */
+    for (i = 1; i < IMX95_CCM_GPR_MAX; i += 2) {
+        s->gpr[IMX95_GPR_SHARED][i] = CCM_AUTHEN_RESET;
+        s->gpr[IMX95_GPR_PRIVATE][i] = CCM_AUTHEN_RESET;
+    }
+
+    for (i = 0; i < IMX95_CCM_OSCPLL_MAX; i++) {
+        s->oscpll[IMX95_OSCPLL_DIRECT][i] = OSCPLL_DIRECT_RESET;
+        s->oscpll[IMX95_OSCPLL_STATUS0][i] = CCM_STATUS0_ON;
+        s->oscpll[IMX95_OSCPLL_STATUS1][i] = CCM_STATUS1_RESET;
+        s->oscpll[IMX95_OSCPLL_AUTHEN][i] = CCM_AUTHEN_RESET;
+    }
+
+    for (i = 0; i < IMX95_CCM_LPCG_MAX; i++) {
+        s->lpcg[IMX95_LPCG_DIRECT][i] = LPCG_DIRECT_RESET;
+        s->lpcg[IMX95_LPCG_STATUS0][i] = CCM_STATUS0_ON;
+        s->lpcg[IMX95_LPCG_STATUS1][i] = CCM_STATUS1_RESET;
+        s->lpcg[IMX95_LPCG_AUTHEN][i] = CCM_AUTHEN_RESET;
+    }
+}
+
+enum {
+    CLOCK_ROOT_BITOP_NONE   = 0x00,
+    CLOCK_ROOT_BITOP_SET    = 0x04,
+    CLOCK_ROOT_BITOP_CLR    = 0x08,
+    CLOCK_ROOT_BITOP_TOG    = 0x0C,
+    CLOCK_ROOT_BITOP_STATUS = 0x20,
+    CLOCK_ROOT_BITOP_AUTHEN = 0x30
+};
+
+enum {
+    GPR_BITOP_NONE   = 0x00,
+    GPR_BITOP_SET    = 0x04,
+    GPR_BITOP_CLR    = 0x08,
+    GPR_BITOP_TOG    = 0x0C,
+};
+
+static const char *clk_root_regs[] = {
+    [CLOCK_ROOT_BITOP_NONE]    = "CTRL",
+    [CLOCK_ROOT_BITOP_SET]     = "CTRL SET",
+    [CLOCK_ROOT_BITOP_CLR]     = "CTRL CLR",
+    [CLOCK_ROOT_BITOP_TOG]     = "CTRL TOG",
+    [CLOCK_ROOT_BITOP_STATUS]  = "STATUS",
+    [CLOCK_ROOT_BITOP_AUTHEN]  = "AUTHEN",
+};
+
+static const char *oscpll_lpcg_regs[IMX95_OSCPLL_MAX_REGS] = {
+    [IMX95_OSCPLL_DIRECT]      = "DIRECT",
+    [IMX95_OSCPLL_LPM_STATUS0] = "LPM_STATUS0",
+    [IMX95_OSCPLL_LPM_STATUS1] = "LPM_STATUS1",
+    [IMX95_OSCPLL_LPM0]        = "LPM0",
+    [IMX95_OSCPLL_LPM1]        = "LPM1",
+    [IMX95_OSCPLL_LPM_CUR]     = "LPM_CUR",
+    [IMX95_OSCPLL_STATUS0]     = "STATUS0",
+    [IMX95_OSCPLL_STATUS1]     = "STATUS1",
+    [IMX95_OSCPLL_AUTHEN]      = "AUTHEN",
+};
+
+static uint64_t imx95_clk_root_read(void *opaque, hwaddr offset,
+                                    unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t bitop = CLOCK_ROOT_BITOP(offset);
+    const uint32_t index = CLOCK_ROOT_INDEX(offset);
+    uint64_t value = 0;
+
+    switch (bitop) {
+    case CLOCK_ROOT_BITOP_NONE:
+    case CLOCK_ROOT_BITOP_SET:
+    case CLOCK_ROOT_BITOP_CLR:
+    case CLOCK_ROOT_BITOP_TOG:
+        value = s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index];
+        break;
+    case CLOCK_ROOT_BITOP_STATUS:
+        value = s->clk_root[IMX95_CLOCK_ROOT_STATUS][index];
+        break;
+    case CLOCK_ROOT_BITOP_AUTHEN:
+        value = s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index];
+        break;
+    default:
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
+
+    trace_imx95_ccm_clk_root_read(index, clk_root_regs[bitop], value);
+
+    return value;
+}
+
+static void imx95_clk_root_write(void *opaque, hwaddr offset,
+                                 uint64_t value, unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t bitop = CLOCK_ROOT_BITOP(offset);
+    const uint32_t index = CLOCK_ROOT_INDEX(offset);
+
+    switch (bitop) {
+    case CLOCK_ROOT_BITOP_NONE:
+        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] = value;
+        break;
+    case CLOCK_ROOT_BITOP_SET:
+        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] |= value;
+        break;
+    case CLOCK_ROOT_BITOP_CLR:
+        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] &= ~value;
+        break;
+    case CLOCK_ROOT_BITOP_TOG:
+        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] ^= value;
+        break;
+    case CLOCK_ROOT_BITOP_STATUS:
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: write to read-only offset 0x%" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    case CLOCK_ROOT_BITOP_AUTHEN:
+        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index] = value;
+        break;
+    default:
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
+
+    trace_imx95_ccm_clk_root_write(index, clk_root_regs[bitop], value);
+}
+
+static uint64_t imx95_gpr_read(void *opaque, hwaddr offset, unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t row = offset / GPR_PRIVATE_BASE_OFFSET;
+    const uint32_t col = GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET);
+    uint64_t value;
+
+    value = s->gpr[row][col];
+
+    trace_imx95_ccm_gpr_read(row == IMX95_GPR_PRIVATE ? "PRIVATE" : "SHARED",
+                             col / 2, col % 2 ? "_AUTHEN" : "", value);
+
+    return value;
+}
+
+static void imx95_gpr_write(void *opaque, hwaddr offset,
+                            uint64_t value, unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t row = offset / GPR_PRIVATE_BASE_OFFSET;
+    const uint32_t col = GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET);
+    const uint32_t bitop = GPR_BITOP(offset);
+
+    switch (bitop) {
+    case GPR_BITOP_NONE:
+        s->gpr[row][col] = value;
+        break;
+    case GPR_BITOP_SET:
+        s->gpr[row][col] |= value;
+        break;
+    case GPR_BITOP_CLR:
+        s->gpr[row][col] &= ~value;
+        break;
+    case GPR_BITOP_TOG:
+        s->gpr[row][col] ^= value;
+        break;
+    }
+
+    trace_imx95_ccm_gpr_write(row == IMX95_GPR_PRIVATE ? "PRIVATE" : "SHARED",
+                              col / 2, col % 2 ? "_AUTHEN" : "", value);
+}
+
+static uint64_t imx95_oscpll_read(void *opaque, hwaddr offset,
+                                  unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t reg = OSCPLL_LPCG_REG(offset);
+    const uint32_t index = OSCPLL_LPCG_INDEX(offset);
+    uint64_t value;
+
+    value = s->oscpll[reg][index];
+
+    trace_imx95_ccm_oscpll_read(index, oscpll_lpcg_regs[reg], value);
+
+    return value;
+}
+
+static void imx95_oscpll_write(void *opaque, hwaddr offset,
+                               uint64_t value, unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t reg = OSCPLL_LPCG_REG(offset);
+    const uint32_t index = OSCPLL_LPCG_INDEX(offset);
+
+    switch (reg) {
+    case IMX95_OSCPLL_DIRECT:
+    case IMX95_OSCPLL_LPM0:
+    case IMX95_OSCPLL_LPM1:
+    case IMX95_OSCPLL_AUTHEN:
+        s->oscpll[reg][index] = value;
+        break;
+    default:
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: Write to read-only %s at 0x%" HWADDR_PRIx "\n",
+                      __func__, oscpll_lpcg_regs[reg], offset);
+        break;
+    }
+
+    trace_imx95_ccm_oscpll_write(index, oscpll_lpcg_regs[reg], value);
+}
+
+static uint64_t imx95_lpcg_read(void *opaque, hwaddr offset,
+                                unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t reg = OSCPLL_LPCG_REG(offset);
+    const uint32_t index = OSCPLL_LPCG_INDEX(offset);
+    uint64_t value;
+
+    value = s->lpcg[reg][index];
+
+    trace_imx95_ccm_lpcg_read(index, oscpll_lpcg_regs[reg], value);
+
+    return value;
+}
+
+static void imx95_lpcg_write(void *opaque, hwaddr offset,
+                             uint64_t value, unsigned size)
+{
+    IMX95CCMState *s = IMX95_CCM(opaque);
+    const uint32_t reg = OSCPLL_LPCG_REG(offset);
+    const uint32_t index = OSCPLL_LPCG_INDEX(offset);
+
+    trace_imx95_ccm_lpcg_write(index, oscpll_lpcg_regs[reg], value);
+
+    switch (reg) {
+    case IMX95_LPCG_DIRECT:
+        s->lpcg[reg][index] = value;
+        if (value & CCM_DIRECT_ON) {
+            s->lpcg[IMX95_LPCG_STATUS0][index] |= CCM_STATUS0_ON;
+        } else {
+            s->lpcg[IMX95_LPCG_STATUS0][index] &= ~CCM_STATUS0_ON;
+        }
+        break;
+    case IMX95_LPCG_LPM0:
+    case IMX95_LPCG_LPM1:
+    case IMX95_LPCG_LPM_CUR:
+    case IMX95_LPCG_AUTHEN:
+        s->lpcg[reg][index] = value;
+        break;
+    default:
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: write to read-only %s at 0x%" HWADDR_PRIx "\n",
+                      __func__, oscpll_lpcg_regs[reg], offset);
+        break;
+    }
+}
+
+static const struct MemoryRegionOps imx95_ccm_ops[] = {
+    {
+        .read = imx95_clk_root_read,
+        .write = imx95_clk_root_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        .impl = {
+            .min_access_size = 4,
+            .max_access_size = 4,
+            .unaligned = false,
+        },
+    },
+    {
+        .read = imx95_gpr_read,
+        .write = imx95_gpr_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        .impl = {
+            .min_access_size = 4,
+            .max_access_size = 4,
+            .unaligned = false,
+        },
+    },
+    {
+        .read = imx95_oscpll_read,
+        .write = imx95_oscpll_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        .impl = {
+            .min_access_size = 4,
+            .max_access_size = 4,
+            .unaligned = false,
+        },
+    },
+    {
+        .read = imx95_lpcg_read,
+        .write = imx95_lpcg_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        .impl = {
+            .min_access_size = 4,
+            .max_access_size = 4,
+            .unaligned = false,
+        },
+    },
+};
+
+static void imx95_ccm_init(Object *obj)
+{
+    SysBusDevice *sd = SYS_BUS_DEVICE(obj);
+    IMX95CCMState *s = IMX95_CCM(obj);
+    int i;
+
+    struct {
+        MemoryRegion *region;
+        hwaddr offset;
+        uint64_t size;
+        const char *name;
+    } imx95_ccm_mem_regs[] = {
+        { &s->clk_root_mem, 0x0,
+          IMX95_CCM_CLK_ROOTS_MEM_SIZE, TYPE_IMX95_CCM ".clkroot" },
+        { &s->gpr_mem, 0x4800,
+          IMX95_CCM_GPR_MEM_SIZE, TYPE_IMX95_CCM ".gpr" },
+        { &s->oscpll_mem, 0x5000,
+          IMX95_CCM_OSCPLL_MEM_SIZE, TYPE_IMX95_CCM ".oscpll" },
+        { &s->lpcg_mem, 0x8000,
+          IMX95_CCM_LPCG_MEM_SIZE, TYPE_IMX95_CCM ".lpcg" },
+    };
+
+    memory_region_init(&s->iomem, obj, TYPE_IMX95_CCM, IMX95_CCM_MEM_SIZE);
+
+    for (i = 0; i < ARRAY_SIZE(imx95_ccm_mem_regs); i++) {
+        memory_region_init_io(imx95_ccm_mem_regs[i].region,
+                              obj,
+                              &imx95_ccm_ops[i],
+                              s,
+                              imx95_ccm_mem_regs[i].name,
+                              imx95_ccm_mem_regs[i].size);
+        memory_region_add_subregion(&s->iomem, imx95_ccm_mem_regs[i].offset,
+                                    imx95_ccm_mem_regs[i].region);
+    }
+
+    sysbus_init_mmio(sd, &s->iomem);
+}
+
+static const VMStateDescription imx95_ccm_vmstate = {
+    .name = TYPE_IMX95_CCM,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32_2DARRAY(clk_root, IMX95CCMState,
+                               IMX95_CLOCK_ROOT_MAX_REGS,
+                               IMX95_CCM_CLK_ROOTS_MAX),
+        VMSTATE_UINT32_2DARRAY(gpr, IMX95CCMState,
+                               IMX95_GPR_MAX_REGS,
+                               IMX95_CCM_GPR_MAX),
+        VMSTATE_UINT32_2DARRAY(oscpll, IMX95CCMState,
+                               IMX95_OSCPLL_MAX_REGS,
+                               IMX95_CCM_OSCPLL_MAX),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static void imx95_ccm_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    device_class_set_legacy_reset(dc, imx95_ccm_reset);
+    dc->vmsd  = &imx95_ccm_vmstate;
+    dc->desc  = "i.MX 95 Clock Control Module";
+}
+
+static const TypeInfo imx95_ccm_types[] = {
+    {
+        .name          = TYPE_IMX95_CCM,
+        .parent        = TYPE_IMX_CCM,
+        .instance_size = sizeof(IMX95CCMState),
+        .instance_init = imx95_ccm_init,
+        .class_init    = imx95_ccm_class_init,
+    },
+};
+
+DEFINE_TYPES(imx95_ccm_types);
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 5b3cf8ae4a..e5b8735f22 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -74,6 +74,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX7_SRC', if_true: files('imx7_src.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp_analog.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_analog.c'))
+system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'))
 system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
 system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
 system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.c'))
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index 962997a05d..cb1e72da55 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -300,6 +300,16 @@ imx31_ccm_write(const char *reg, uint32_t value) "reg[%s] <= 0x%" PRIx32
 imx95_analog_pll_read(int pll, uint64_t reg, uint32_t value)   "pll %d reg 0x%"PRIx64" value 0x%"PRIx32
 imx95_analog_pll_write(int pll, uint64_t reg, uint32_t value)  "pll %d reg 0x%"PRIx64" value 0x%"PRIx32
 
+# imx95_ccm.c
+imx95_ccm_clk_root_read(uint32_t idx, const char *reg, uint64_t value) "clk_root[%u][%s] = 0x%"PRIx64
+imx95_ccm_clk_root_write(uint32_t idx, const char *reg, uint64_t value) "clk_root[%u][%s] <- 0x%"PRIx64
+imx95_ccm_gpr_read(const char *type, uint32_t idx, const char *reg, uint64_t value) "GPR_%s%u%s = 0x%"PRIx64
+imx95_ccm_gpr_write(const char *type, uint32_t idx, const char *reg, uint64_t value) "GPR_%s%u%s <- 0x%"PRIx64
+imx95_ccm_oscpll_read(uint32_t idx, const char *reg, uint64_t value) "oscpll[%u][%s] = 0x%"PRIx64
+imx95_ccm_oscpll_write(uint32_t idx, const char *reg, uint64_t value) "oscpll[%u][%s] <- 0x%"PRIx64
+imx95_ccm_lpcg_read(uint32_t idx, const char *reg, uint64_t value) "lpcg[%u][%s] = 0x%"PRIx64
+imx95_ccm_lpcg_write(uint32_t idx, const char *reg, uint64_t value) "lpcg[%u][%s] <- 0x%"PRIx64
+
 # iotkit-sysinfo.c
 iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
 iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
diff --git a/include/hw/misc/imx95_ccm.h b/include/hw/misc/imx95_ccm.h
new file mode 100644
index 0000000000..c0db4f8e64
--- /dev/null
+++ b/include/hw/misc/imx95_ccm.h
@@ -0,0 +1,87 @@
+/*
+ * i.MX 95 CCM IP block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX95_CCM_H
+#define IMX95_CCM_H
+
+#include "hw/misc/imx_ccm.h"
+#include "qom/object.h"
+
+#define IMX95_CCM_MEM_SIZE (0xbff4)
+#define IMX95_CCM_CLK_ROOTS_MEM_SIZE (0x3d30 + 0x4)
+#define IMX95_CCM_GPR_MEM_SIZE       (0x4cfc - 0x4800 + 0x4)
+#define IMX95_CCM_OSCPLL_MEM_SIZE    (0x59b0 - 0x5000 + 0x4)
+#define IMX95_CCM_LPCG_MEM_SIZE      (0xbff0 - 0x8000 + 0x4)
+
+#define IMX95_CCM_CLK_ROOTS_MAX (123)
+#define IMX95_CCM_GPR_MAX (16)
+#define IMX95_CCM_OSCPLL_MAX (39)
+#define IMX95_CCM_LPCG_MAX (256)
+
+#define GPR_PRIVATE_BASE_OFFSET (0x400)
+
+#define TYPE_IMX95_CCM "imx95.ccm"
+OBJECT_DECLARE_SIMPLE_TYPE(IMX95CCMState, IMX95_CCM)
+
+enum IMX95ClockRootRegisters {
+    IMX95_CLOCK_ROOT_CONTROL = 0,
+    IMX95_CLOCK_ROOT_STATUS  = 1,
+    IMX95_CLOCK_ROOT_AUTHEN  = 2,
+    IMX95_CLOCK_ROOT_MAX_REGS
+};
+
+enum IMX95GPRRegisters {
+    IMX95_GPR_SHARED  = 0,
+    IMX95_GPR_PRIVATE = 1,
+    IMX95_GPR_MAX_REGS
+};
+
+enum IMX95OscPllRegisters {
+    IMX95_OSCPLL_DIRECT      = 0,
+    IMX95_OSCPLL_LPM_STATUS0 = 1,
+    IMX95_OSCPLL_LPM_STATUS1 = 2,
+    IMX95_OSCPLL_LPM0        = 4,
+    IMX95_OSCPLL_LPM1        = 5,
+    IMX95_OSCPLL_LPM_CUR     = 7,
+    IMX95_OSCPLL_STATUS0     = 8,
+    IMX95_OSCPLL_STATUS1     = 9,
+    IMX95_OSCPLL_AUTHEN      = 12,
+    IMX95_OSCPLL_MAX_REGS
+};
+
+enum IMX95LPCGRegisters {
+    IMX95_LPCG_DIRECT      = 0,
+    IMX95_LPCG_LPM_STATUS0 = 1,
+    IMX95_LPCG_LPM_STATUS1 = 2,
+    IMX95_LPCG_LPM0        = 4,
+    IMX95_LPCG_LPM1        = 5,
+    IMX95_LPCG_LPM_CUR     = 7,
+    IMX95_LPCG_STATUS0     = 8,
+    IMX95_LPCG_STATUS1     = 9,
+    IMX95_LPCG_AUTHEN      = 12,
+    IMX95_LPCG_MAX_REGS
+};
+
+struct IMX95CCMState {
+    IMXCCMState parent_obj;
+
+    MemoryRegion iomem;
+    MemoryRegion clk_root_mem;
+    MemoryRegion gpr_mem;
+    MemoryRegion oscpll_mem;
+    MemoryRegion lpcg_mem;
+
+    uint32_t clk_root[IMX95_CLOCK_ROOT_MAX_REGS][IMX95_CCM_CLK_ROOTS_MAX];
+    uint32_t gpr[IMX95_GPR_MAX_REGS][IMX95_CCM_GPR_MAX];
+    uint32_t oscpll[IMX95_OSCPLL_MAX_REGS][IMX95_CCM_OSCPLL_MAX];
+    uint32_t lpcg[IMX95_LPCG_MAX_REGS][IMX95_CCM_LPCG_MAX];
+};
+
+#endif /* IMX95_CCM_H */
-- 
2.53.0


