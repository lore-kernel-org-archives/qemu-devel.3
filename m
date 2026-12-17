Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD61606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Bwe04Hlr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IJ-0001GI-52; Thu, 17 Dec 2026 05:01:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IC-0001F0-34; Thu, 17 Dec 2026 05:00:56 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8I9-00063Q-G0; Thu, 17 Dec 2026 05:00:55 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KTSy64cRDg5JQBOAhipxQv4lsfgfn61fltPWb8onyqMi38r6AFAGzgKuXnNSlJeG9K5J+8JDetM38ua7EvID1Z+fV/LmPyUFOH7xSO1oyDqtsTQXeYPX0vDsaLNQkbO02oDG6GY9y9b6HSsVKmQp5pW6mLtclJS4yfdCd6eoB7M/i9kGIA7W2PPTDjuAgW8FP7XXVz7iGc5oUymx448HH8HDRfg0tG/4ly0MBMR7NiSCilPtP/gE3atvgbyE039Pe+8c/bqucIVuYgFQgncjUj2DZCTwAe50EngglTSUehdbg3Ru0zBLQirz1JaQ5x0WUdpQ1neRrZ/XYINtHYHIRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JJGrc56GXxm6i6KFjJkK7GX1GRibmDkWVpkr14PpcEk=;
 b=dbgMSHty8fMLiU7arJU33GyrOJROkZCT3bAWtMqUZ7TLsYq32CJLJwrMiZHZFh+sMiURLv9lfBS4zSzqUcMS1s80qaFjc1t96elJ7scO75RztPS5kRvCG9ZLTIz4DhtBD8sEVnnq1fGd/l2CTp79yOgq1vZSI5baldToyIr/TSH7iKK+YfBjqsh6wg6wpz78Sn13+Zo/lLJfzioaDgj0fOGCXMMkQXc+NuPoPENaJuWDhs3oX5H4Li76UVWtyRr1/hjTxEGNZu38rnFbMaqOCVFshPSSqyclWSYpw6TKn3VA5zJCKIvCon7Nf4blwfe4o6/MBgLoGiX9mIpTM2MaDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JJGrc56GXxm6i6KFjJkK7GX1GRibmDkWVpkr14PpcEk=;
 b=Bwe04HlrsgEZNUAWFzHQ03vSbvk3GxpHutIJMmv1BGMxM2qTHLQ9N6QehDBsoulb1JZalhahfPwdZNbIBi3NDVwOrF70uO/o/tPU1W+JJeYzgreLdoSt24JPuxSgniL/PxESSMZM61V1mmWNPDqKktfXArptsBP+AElZrTToghDw1Frvgf6MW4IXRIAhAybFcFNsiaWE+BTmD4LAp9OkqnIEpXVUtw6c6ojXNWSWr2fo07mRQACP+Pupe9MxiVrZ/qoxQrKdd0IK7XVzC5zZ2a5G5NTEBBVmgzcOuHyVc7oyOXXjkuhVJkX+/MLwl4QOzOpVpivrV8OS2/j8tBY3JQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV4PR04MB816561.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:48 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:48 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH v2 1/7] hw/misc: Add i.MX95 Analog module implementation
Date: Thu, 17 Dec 2026 12:01:09 +0200
Message-ID: <20261217100117.2401617-2-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0293.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::6) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV4PR04MB816561:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6aba4aa9-07e9-4e95-92e3-74eeeb63b636
request-id: 497e2e4b-6f9d-442c-ed93-08df5c24a016
X-MS-Office365-Filtering-Correlation-Id: 497e2e4b-6f9d-442c-ed93-08df5c24a016
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|19092799006|11063799006|56012099006|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|260925022911599003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6LSld745dbDwFep0FkL1eoNu4UDzbftavfDmvQhfMBg0/LGoKwm8f8JgBHxaxuNhkAGohEioT5OWvnWaCUKqbuBq19dTn62l7flkenmyNP9EmgRqy/DedYunuVI/q+4FcJIlu5XS+5jH+5gBmMHI714MkLnGDMovVtQNCZOOYsuLAszbe0ay6GOs80qpTdU9fllR8X1jtsqVpLGXGf1d/DIDXo1v8lQExjFrDWBfLjcMI0DbRZ9f/dvfqx28Cfo7Uy3E2pOgyD+57pjWXmw34qHDzLuxaxYMgn8scgxEQ6FKYsth6nHuglFlTnlnz+aNyo/2WKl6E3bemkJ75OAdfr9fz0wL00/j2qxE0j5KZEBRcceCX3Q1hiLze/Afc7WReoDMcGqGZfb/5NFaLavSFJOG56NeJOlaEvouy+ThBexXKq02hxh0ezhSamn5wsY3S3K9WW4Vid/tQPHp8lYTwFueRb1WWKn6MTjrt4aXSsOZBCOX/hp0EBEgQQIJu/XuvWXMjFUjsS+AQw8lN8vjy6cF+JTKN+tU3Q06oxaIWCLtC6IgkSK22zNh1wH3V/E/kYTC1jDHDUh7HdW5wqwjvHoaoHDGGo7nZZ6wCwmnTpfF1QRSqYYhIBuRGJiq4X8ZlEozWVHELwwOcYBpoAvDyBNZFyJpwkTsY1NS1Z93TOU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(260925022911599003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gXiTQsp4oOXePdjg0auNHqvsx/EY6Bpnj3GZRhi1fdviSpHbt8BZoUEQIqsp?=
 =?us-ascii?Q?ZKzHuheRVOWH0lVlbNWBh3YExLesT2B0hZNdS+H/XoCg3X8FrWlQNJhbwojL?=
 =?us-ascii?Q?lL+NE6bdXPsSrmzXqhPkdeiCtuxgXzLKGiGzgF+97IF5Hz7PRGEiOpui/aP0?=
 =?us-ascii?Q?x1XonQLmVu8+IoH1BMR5cRIPN0WLxFDtdeUYWpzg1Fk0yjAf8vovDxB/FLN/?=
 =?us-ascii?Q?lFl1VBVl5ra/MQ3HbqOwT66o7O8OJNxsIm1jpR/8wk3eg4WssDRObcoBVdC3?=
 =?us-ascii?Q?Qcu7E01Isyj81el0LUTPpVEuQ8ZrmLdsYKXP0DjQQg3857JU4qWDjmk7V/zJ?=
 =?us-ascii?Q?+RjttLkEsmNbIfeaBpi1TDVPmtZwsWCGZ4fUMRTrf/BnZHcNLMyljmQDcBih?=
 =?us-ascii?Q?hEpauMd6Ga2GUoUKlE6iIKvlds5ag7zsiWPmJWjp19ml4eeIOCjNy0zDyExK?=
 =?us-ascii?Q?giifCciGZm1TCAT3sKRM0yx9ao+cIovvXbag199pS4RfT+lZNCiXJC0BZ+fQ?=
 =?us-ascii?Q?cQvtgkUuxWy24MdWSlZTHQ/MFooPxtIhpmVN+2versDFL0KE1ce19Vz8tMdY?=
 =?us-ascii?Q?skllvS2T2GDUSFG2ukXbGWL1QN0DVl9QHoer//lQdTaAvOwwV8CDDbSH0jEm?=
 =?us-ascii?Q?/ysOx0JkGCXcik69de92uyXP53Zm66qUB6lqr37G43PCzkZtdemI/1d9nRgX?=
 =?us-ascii?Q?HGD4le/CcHli9xGuZrw69hsFxYvPy5bl1Z6+t13QpatKzgqmosQ6KRhasCsJ?=
 =?us-ascii?Q?nf9McuKnIXpTrP9RrAiZu/ME3jSVWwcb99e6Y0CxKUO3flomnWzRsg3VwUnE?=
 =?us-ascii?Q?8w9LhKQ8xhJatMGmDYEnu34unpZ+CNEBpaFV4m8W5yPM4QW/+JIA655WZbVb?=
 =?us-ascii?Q?Nwdmvx1fJm84e2HN+LO3ES+xB9g0UwDY2UioQLG2Ha9geLrWRmSosz6VzYFM?=
 =?us-ascii?Q?5q0nenFx7ebUueZKYV4JFeTUjI52fw5wD1hA5yW2vA1Z0K5ncmBtYMFnPJly?=
 =?us-ascii?Q?PsL33RaTAFuICOD7xt1z/+QPZ4bD7ZfSemUraZCuqmIwCudFdC0n1g7y757N?=
 =?us-ascii?Q?hXwpcF2hX7Bi6MftBK2qKB60E7QF1RtMKWw89YA4lYLtBIV1kjkr0D1+cHir?=
 =?us-ascii?Q?2ipX6Ed3N3mo4wH52SmdLH98rZWzyR/VFyIHhiseRZq6xv/kpVs7WKgL7/iZ?=
 =?us-ascii?Q?gcfpHiXUxmhhaFXq0bdxO+Jg8lPe+D3cCFuUglXcQGzBTJcCYaUAwLLVYJdB?=
 =?us-ascii?Q?tO7ba6V734e5PYsLZSzTTgaxCrNCBYRZ3V9G1WpC5Y2pKIZdpWJT4upM8169?=
 =?us-ascii?Q?lHW1O5k1594Do9+qYjIJ+fd8NnMQjgH8iGuYQlT9+NsnVlfQGekAk0kGbEeO?=
 =?us-ascii?Q?2y2k7GtDhHLW++1jZjoGt0gDmDidpnz1AbM8g+nCKpecn5eChd6rolT/GymN?=
 =?us-ascii?Q?h8lwZctGSxI63w1CrdGtct2zk9bOC/b6i9cIwf/BJ9GJykioyCVd1v4b1s+i?=
 =?us-ascii?Q?/DXvNNUU+A+ag2+42tBO8fplRq7fWGdDT2Sz4MUNWeYGRE6gY43KUD97pEWA?=
 =?us-ascii?Q?6ICS4RYY6oMRIkKRHE+hwtSRdI/RDNE0UCOKv21Sc+vw2CsG7bQRQpiulHci?=
 =?us-ascii?Q?nYQ7BU6ThzLXUigroDGIMtJ1Aa00YcjGnV5Lu6934uaDPQlHcZQ/sJcq7Zda?=
 =?us-ascii?Q?qSNZgl+RtP6f2s7A46ncUVOlnx4GlVZObJPy29AZZCLH0Ei1wvUbcHi+1UBQ?=
 =?us-ascii?Q?aPV3LopEkw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 497e2e4b-6f9d-442c-ed93-08df5c24a016
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:48.5037 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6rKlTdYYaYF12+pJOKYJaxnWELbjvNy4VPsPoI/kWywQeeYUv71qtcQQjm5KilMQbgQ5A436qUXsYfrNlTobUQ==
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simona Toaca <simona.toaca@nxp.com>

The Analog module implementation provides the needed register
interface for the software to set/read PLL settings. The DDRC
PLL is powered up at reset since there is no software running
to initialize it (on a real board, that would be OEI).

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/misc/Kconfig                |   3 +
 hw/misc/imx95_analog.c         | 243 +++++++++++++++++++++++++++++++++
 hw/misc/meson.build            |   1 +
 hw/misc/trace-events           |   4 +
 include/hw/misc/imx95_analog.h | 139 +++++++++++++++++++
 5 files changed, 390 insertions(+)
 create mode 100644 hw/misc/imx95_analog.c
 create mode 100644 include/hw/misc/imx95_analog.h

diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
index 685b7ff1e7..b9f95bc5ba 100644
--- a/hw/misc/Kconfig
+++ b/hw/misc/Kconfig
@@ -134,6 +134,9 @@ config FSL_IMX8MP_CCM
     bool
     select IMX_CCM
 
+config FSL_IMX95_ANALOG
+    bool
+
 config STM32_RCC
     bool
 
diff --git a/hw/misc/imx95_analog.c b/hw/misc/imx95_analog.c
new file mode 100644
index 0000000000..3a37fe1a0f
--- /dev/null
+++ b/hw/misc/imx95_analog.c
@@ -0,0 +1,243 @@
+/*
+ * i.MX 95 ANALOG IP block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * Based on hw/misc/imx8mp_analog.c
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "qemu/bswap.h"
+
+#include "hw/misc/imx95_analog.h"
+#include "migration/vmstate.h"
+
+#include "trace.h"
+
+#define OSC24_OFFSET    (0x800)
+#define OSC24_DIGPROG_DEVICE_ID (0x00906020)
+
+static const hwaddr imx95_analog_pll_offset[PLL_MAX] = {
+    [PLL1_SYS]               = 0x1000,
+    [PLL1_AUDIO]             = 0x1100,
+    [PLL2_AUDIO]             = 0x1200,
+    [PLL1_VIDEO]             = 0x1300,
+    [PLL1_ARM]               = 0x1600,
+    [PLL1_DRAM]              = 0x1700,
+    [PLL1_HSIO]              = 0x1800,
+    [PLL1_DISPLAY]           = 0x1900
+};
+
+static void imx95_analog_reset_pll_domain(DeviceState *dev,
+                                          enum IMX95AnalogPLLs domain)
+{
+    IMX95AnalogState *s = IMX95_ANALOG(dev);
+    uint32_t *pll = s->plls[domain];
+
+    memset(pll, 0, sizeof(s->plls[domain]));
+
+    pll[DENOMINATOR] = 0x1;
+    pll[DIV]         = 0x00C80000;
+
+    if (domain == PLL1_DRAM) {
+        /*
+         * On a physical board, OEI would initialize DDRC,
+         * thus activating the associated PLLs.
+         */
+        pll[CTRL] = PLL_CTRL_POWERUP | PLL_CTRL_CLKMUX_EN;
+        pll[PLL_STATUS] = PLL_STATUS_PLL_LOCK;
+    }
+}
+
+static void imx95_analog_reset_hold(Object *obj, ResetType type)
+{
+    DeviceState *dev = DEVICE(obj);
+    IMX95AnalogState *s = IMX95_ANALOG(obj);
+    uint8_t *ram = memory_region_get_ram_ptr(&s->mmio.ram);
+    int i;
+
+    /* Reset memory of RAM backed devices and write the device ID */
+    memset(ram, 0, memory_region_size(&s->mmio.ram));
+    stl_le_p(ram + OSC24_OFFSET, OSC24_DIGPROG_DEVICE_ID);
+
+    for (i = 0; i < PLL_MAX; i++) {
+        imx95_analog_reset_pll_domain(dev, i);
+    }
+}
+
+static uint64_t imx95_analog_pll_read(void *opaque, hwaddr offset,
+                                      unsigned size)
+{
+    IMX95AnalogBlock *blk = opaque;
+    IMX95AnalogState *s = blk->state;
+    uint32_t n_pll = blk->index;
+    uint32_t value = 0;
+    enum IMX95AnalogRegisters reg = GET_ANALOG_REG(offset);
+
+    if (reg >= ANALOG_REG_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
+
+    if (reg < PLL_STATUS) {
+        reg &= ~TOG_MSK;
+    }
+
+    value = s->plls[n_pll][reg];
+
+    trace_imx95_analog_pll_read(n_pll, offset, value);
+
+    return value;
+}
+
+static void imx95_analog_pll_write(void *opaque, hwaddr offset,
+                                   uint64_t value, unsigned size)
+{
+    IMX95AnalogBlock *blk = opaque;
+    IMX95AnalogState *s = blk->state;
+    uint32_t n_pll = blk->index;
+    enum IMX95AnalogRegisters reg = GET_ANALOG_REG(offset);
+    uint32_t *pll;
+    int dfs_idx = 4;
+    uint64_t reg_stripped;
+
+    if (reg >= ANALOG_REG_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
+
+    trace_imx95_analog_pll_write(n_pll, offset, value);
+
+    if (reg == PLL_STATUS || reg == DFS_STATUS) {
+        return;
+    }
+
+    pll = s->plls[n_pll];
+    reg_stripped = reg & ~(TOG_MSK);
+
+    switch (reg) {
+    case CTRL ... CTRL_SET:
+        if (value & PLL_CTRL_POWERUP) {
+            pll[PLL_STATUS] |= PLL_STATUS_PLL_LOCK;
+        }
+        break;
+    case CTRL_CLR:
+        if (value & PLL_CTRL_POWERUP) {
+            pll[PLL_STATUS] &= ~PLL_STATUS_PLL_LOCK;
+        }
+        break;
+    case NUMERATOR ... NUMERATOR_SET:
+        pll[PLL_STATUS] &= (~PLL_STATUS_ANA_MFN);
+        pll[PLL_STATUS] |= (value & NUMERATOR_MFN);
+        break;
+    case DFS_CTRL_0 ... DFS_CTRL_0_SET:
+        dfs_idx--;
+        QEMU_FALLTHROUGH;
+    case DFS_CTRL_1 ... DFS_CTRL_1_SET:
+        dfs_idx--;
+        QEMU_FALLTHROUGH;
+    case DFS_CTRL_2 ... DFS_CTRL_2_SET:
+        dfs_idx--;
+        QEMU_FALLTHROUGH;
+    case DFS_CTRL_3 ... DFS_CTRL_3_SET:
+        dfs_idx--;
+        bool dfs_en = value & DFS_CTRL_ENABLE;
+        bool clkout_en = pll[reg_stripped] & (DFS_CTRL_CLKOUT_EN |
+                                              DFS_CTRL_CLKOUT_DIV2_EN);
+        if (dfs_en && clkout_en) {
+            pll[DFS_STATUS] |= (DFS_STATUS_OK << dfs_idx);
+        }
+        break;
+    default:
+        break;
+    }
+
+    if ((reg & TOG_MSK) == TOG_MSK) {
+        value = pll[reg_stripped] ^ value;
+    } else if ((reg & CLR_MSK) == CLR_MSK) {
+        value = pll[reg_stripped] & (~value);
+    } else if ((reg & SET_MSK) == SET_MSK) {
+        value = pll[reg_stripped] | value;
+    }
+
+    pll[reg_stripped] = value;
+}
+
+static const struct MemoryRegionOps imx95_analog_pll_ops = {
+    .read = imx95_analog_pll_read,
+    .write = imx95_analog_pll_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
+static void imx95_analog_realize(DeviceState *dev, Error **errp)
+{
+    IMX95AnalogState *s = IMX95_ANALOG(dev);
+    uint32_t i;
+
+    memory_region_init(&s->mmio.container, OBJECT(dev), TYPE_IMX95_ANALOG,
+                       0x10000);
+
+    for (i = 0; i < PLL_MAX; i++) {
+        g_autofree char *name =
+            g_strdup_printf(TYPE_IMX95_ANALOG ".pll%u", i);
+
+        s->pll_blk[i] = (IMX95AnalogBlock) { .state = s, .index = i };
+        memory_region_init_io(&s->mmio.pll[i], OBJECT(dev),
+                              &imx95_analog_pll_ops, &s->pll_blk[i],
+                              name, 0x100);
+        memory_region_add_subregion(&s->mmio.container,
+                                    imx95_analog_pll_offset[i],
+                                    &s->mmio.pll[i]);
+    }
+
+    memory_region_init_ram(&s->mmio.ram, OBJECT(dev),
+                           TYPE_IMX95_ANALOG ".ram", 0x10000, errp);
+    memory_region_add_subregion_overlap(&s->mmio.container, 0,
+                                        &s->mmio.ram, -1);
+
+    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mmio.container);
+}
+
+static const VMStateDescription imx95_analog_vmstate = {
+    .name = TYPE_IMX95_ANALOG,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32_2DARRAY(plls, IMX95AnalogState, PLL_MAX, ANALOG_REG_MAX),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static void imx95_analog_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    rc->phases.hold = imx95_analog_reset_hold;
+    dc->realize = imx95_analog_realize;
+    dc->vmsd  = &imx95_analog_vmstate;
+    dc->desc  = "i.MX 95 Analog Module";
+}
+
+static const TypeInfo imx95_analog_types[] = {
+    {
+        .name          = TYPE_IMX95_ANALOG,
+        .parent        = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(IMX95AnalogState),
+        .class_init    = imx95_analog_class_init,
+    }
+};
+
+DEFINE_TYPES(imx95_analog_types);
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 7a071af82b..5b3cf8ae4a 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -73,6 +73,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX7_SNVS', if_true: files('imx7_snvs.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX7_SRC', if_true: files('imx7_src.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp_analog.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.c'))
+system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_analog.c'))
 system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
 system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
 system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.c'))
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index 6c425ce8da..962997a05d 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -296,6 +296,10 @@ imx31_ccm_get_clock_frequency(unsigned clock, uint32_t freq) "(clock = %u) = %u"
 imx31_ccm_read(const char *reg, uint32_t value) "reg[%s] => 0x%" PRIx32
 imx31_ccm_write(const char *reg, uint32_t value) "reg[%s] <= 0x%" PRIx32
 
+# imx95_analog.c
+imx95_analog_pll_read(int pll, uint64_t reg, uint32_t value)   "pll %d reg 0x%"PRIx64" value 0x%"PRIx32
+imx95_analog_pll_write(int pll, uint64_t reg, uint32_t value)  "pll %d reg 0x%"PRIx64" value 0x%"PRIx32
+
 # iotkit-sysinfo.c
 iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
 iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
diff --git a/include/hw/misc/imx95_analog.h b/include/hw/misc/imx95_analog.h
new file mode 100644
index 0000000000..b2af8c795e
--- /dev/null
+++ b/include/hw/misc/imx95_analog.h
@@ -0,0 +1,139 @@
+/*
+ * i.MX95 ANALOG IP block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX95_ANALOG_H
+#define IMX95_ANALOG_H
+
+#include "qom/object.h"
+#include "hw/core/sysbus.h"
+
+#define GET_ANALOG_REG(offset) \
+        (((offset) & 0xFF) >> 2)
+
+#define SET_MSK BIT(0)
+#define CLR_MSK BIT(1)
+#define TOG_MSK (BIT(0) | BIT(1))
+
+/* PLL CTRL register fields */
+#define PLL_CTRL_POWERUP        BIT(0)
+#define PLL_CTRL_CLKMUX_EN      BIT(1)
+#define PLL_CTRL_CLKMUX_BYPASS  BIT(2)
+#define PLL_CTRL_SPREADCTL      BIT(8)
+#define PLL_CTRL_HW_CTRL_SEL    BIT(16)
+#define PLL_CTRL_LOCK_BYPASS    BIT(31)
+
+/* PLL STATUS register fields */
+#define PLL_STATUS_PLL_LOCK     BIT(0)
+#define PLL_STATUS_ANA_MFN      (~(BIT(0) | BIT(1)))
+
+/* DFS CTRL */
+#define DFS_CTRL_ENABLE         BIT(31)
+#define DFS_CTRL_CLKOUT_EN      BIT(30)
+#define DFS_CTRL_CLKOUT_DIV2_EN BIT(29)
+#define DFS_CTRL_BYPASS_EN      BIT(23)
+
+/* DFS STATUS */
+#define DFS_STATUS_OK           BIT(0)
+
+/* NUMERATOR */
+#define NUMERATOR_MFN      (~(BIT(0) | BIT(1)))
+
+enum IMX95AnalogRegisters {
+    CTRL = 0x0 / 4,
+    CTRL_SET = 0x4 / 4,
+    CTRL_CLR = 0x8 / 4,
+    CTRL_TOG = 0xC / 4,
+    SPREAD_SPECTRUM = 0x30 / 4,
+    SPREAD_SPECTRUM_SET = 0x34 / 4,
+    SPREAD_SPECTRUM_CLR = 0x38 / 4,
+    SPREAD_SPECTRUM_TOG = 0x3C / 4,
+    NUMERATOR = 0x40 / 4,
+    NUMERATOR_SET = 0x44 / 4,
+    NUMERATOR_CLR = 0x48 / 4,
+    NUMERATOR_TOG = 0x4C / 4,
+    DENOMINATOR   = 0x50 / 4,
+    DENOMINATOR_SET = 0x54 / 4,
+    DENOMINATOR_CLR = 0x58 / 4,
+    DENOMINATOR_TOG = 0x5C / 4,
+    DIV = 0x60 / 4,
+    DIV_SET = 0x64 / 4,
+    DIV_CLR = 0x68 / 4,
+    DIV_TOG = 0x6C / 4,
+    DFS_CTRL_0 = 0x70 / 4,
+    DFS_CTRL_0_SET = 0x74 / 4,
+    DFS_CTRL_0_CLR = 0x78 / 4,
+    DFS_CTRL_0_TOG = 0x7C / 4,
+    DFS_DIV_0 = 0x80 / 4,
+    DFS_DIV_0_SET = 0x84 / 4,
+    DFS_DIV_0_CLR = 0x88 / 4,
+    DFS_DIV_0_TOG = 0x8C / 4,
+    DFS_CTRL_1 = 0x90 / 4,
+    DFS_CTRL_1_SET = 0x94 / 4,
+    DFS_CTRL_1_CLR = 0x98 / 4,
+    DFS_CTRL_1_TOG = 0x9C / 4,
+    DFS_DIV_1 = 0xA0 / 4,
+    DFS_DIV_1_SET = 0xA4 / 4,
+    DFS_DIV_1_CLR = 0xA8 / 4,
+    DFS_DIV_1_TOG = 0xAC / 4,
+    DFS_CTRL_2 = 0xB0 / 4,
+    DFS_CTRL_2_SET = 0xB4 / 4,
+    DFS_CTRL_2_CLR = 0xB8 / 4,
+    DFS_CTRL_2_TOG = 0xBC / 4,
+    DFS_DIV_2 = 0xC0 / 4,
+    DFS_DIV_2_SET = 0xC4 / 4,
+    DFS_DIV_2_CLR = 0xC8 / 4,
+    DFS_DIV_2_TOG = 0xCC / 4,
+    DFS_CTRL_3 = 0xD0 / 4,
+    DFS_CTRL_3_SET = 0xD4 / 4,
+    DFS_CTRL_3_CLR = 0xD8 / 4,
+    DFS_CTRL_3_TOG = 0xDC / 4,
+    DFS_DIV_3 = 0xE0 / 4,
+    DFS_DIV_3_SET = 0xE4 / 4,
+    DFS_DIV_3_CLR = 0xE8 / 4,
+    DFS_DIV_3_TOG = 0xEC / 4,
+    PLL_STATUS = 0xF0 / 4,
+    DFS_STATUS = 0xF4 / 4,
+    ANALOG_REG_MAX = 0xF8 / 4
+};
+
+enum IMX95AnalogPLLs {
+    PLL1_SYS       = 0x0,
+    PLL1_AUDIO     = 0x1,
+    PLL2_AUDIO     = 0x2,
+    PLL1_VIDEO     = 0x3,
+    PLL1_ARM       = 0x4,
+    PLL1_DRAM      = 0x5,
+    PLL1_HSIO      = 0x6,
+    PLL1_DISPLAY   = 0x7,
+    PLL_MAX
+};
+
+#define TYPE_IMX95_ANALOG "imx95.analog"
+OBJECT_DECLARE_SIMPLE_TYPE(IMX95AnalogState, IMX95_ANALOG)
+
+typedef struct IMX95AnalogBlock {
+    IMX95AnalogState *state;
+    int index;
+} IMX95AnalogBlock;
+
+struct IMX95AnalogState {
+    SysBusDevice parent_obj;
+
+    struct {
+        MemoryRegion container;
+        MemoryRegion pll[PLL_MAX];
+        MemoryRegion ram;
+    } mmio;
+
+    IMX95AnalogBlock pll_blk[PLL_MAX];
+    uint32_t plls[PLL_MAX][ANALOG_REG_MAX];
+};
+
+#endif /* IMX95_ANALOG_H */
-- 
2.53.0


