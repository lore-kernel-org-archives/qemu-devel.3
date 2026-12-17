Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6021A606A32C
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Oq3qsawk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IP-0001Ic-GZ; Thu, 17 Dec 2026 05:01:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IO-0001Hy-47; Thu, 17 Dec 2026 05:01:08 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8II-00063Q-E1; Thu, 17 Dec 2026 05:01:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GTVMII4UB5dfEKBfm4iN6+DVttSDlmsKaiR78onA/H2Zu3ekamA3uZOczxPIWNukTrRa2QDPwwqxY6px0K6E2HGqi+admBAYJmbTJ/gBmCMRM+DaLCAF3ulXmUK92zEEvRwNGsSWt9Rm4+q9kHO+zHPY4IUEmGIFPhccAyldxO06WC50wKKPWPMpufQxG1C3D6PVGPPXREAsFVVRY+ByoyIezV1ojN8itcv/ChDE3+BT9v2mdudoSYdzvnXq1oHkUY72P9dLBf51sXP9b6beK0K5pTiVS7nBf2FcL/JRwwm15CahKQfOTkRdpplo2D5nIgc2bSfA/8mVPejQeETqsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9L1P/0ZuuUkzIEpj9cikVz9VcMcKDrLpD7IsKbaflRU=;
 b=Nmykb6+dNT7p0RErvUBq4lbq/J/eUq8YQaH0mf3xVgPGAF8HuG15ekAwlACtKvLmGaI477Dj1/7Ae5klFpdq18KbVZlblXqPwXx0ypxkhzo/5ehI6gPhJCjBmoL07RqN+DmNz0sebWZNcOQ6+13r9FFaSWO/a929w85EN7iSbS+xp/rM0OX0fkesSfKKEWHpAPAREehUW/YxI74EQrMz7sraU7SiPcaZasmWaAqSWKNn+NsZAZbBkOyFeVsVzZ6lEuEgl+Q1v+9G6U3EdH3m4TOSXJzFXUORCG/PZ8+VljA4pRgdaf547OxsY0hG38Zcjrw7Y8YUnQ3Dd37/TZ8ueg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9L1P/0ZuuUkzIEpj9cikVz9VcMcKDrLpD7IsKbaflRU=;
 b=Oq3qsawkdeqNcTLmB351wtXjSnGcoSmncnVXov3jVC1dr1eKAMzaxIut1tsi0OXqrTV1V88lW09SDww4wd4oDDvhdCQK4fOmOajjfDx0Uip1k8QQIsa31aVdOYbSFyUFece2kBnCePlESOhuicB3pgNjvHrwOuQaNoxiqNdTI6T6YomG8jtZcab9ADc4mi1bLrKrGax56a9bAcsXRgD3UWT2xOnLq/+HAvQBmAESp0uc80jtWQKQ0bEN8N9i8A3EeqHZ+lfmkMWz1wEFiDk9nTkDUXvXu7GfcHwB80H2W+OGAF/rGl8fWdbxcNRKfdRWVWYbKb0S9OK4zI+yzCm5KA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV4PR04MB816561.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:50 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:50 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH v2 2/7] hw/misc: Add i.MX95 CCM implementation
Date: Thu, 17 Dec 2026 12:01:10 +0200
Message-ID: <20261217100117.2401617-3-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0245.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::9) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV4PR04MB816561:EE_
X-MS-PublicTrafficType: Email
client-request-id: f74815c5-d92d-4974-b6ba-42369806f92c
request-id: bcc8dd42-11f4-43f2-afe1-08df5c24a14e
X-MS-Office365-Filtering-Correlation-Id: bcc8dd42-11f4-43f2-afe1-08df5c24a14e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|19092799006|11063799006|56012099006|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|260925022911599003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: woMYc0wj1HZVgLALgKSpRl9rcdmhY2j+l+CBGtooQTtQjVvRn1Hh0ME5Ju08Ma5IkpKfVkWYRVsngBe0QRLgIxKMffVHE7vYqxtJ4RCllabYPY5MnzHg0+n6vg1rqOKRwmy1QxBCsz3WHOyTMmmKbcapzCTEKHAOV+1HIv7EBCYTpUg0DGoDOkM+ZJV3zNyXztoBv9hgr8VZ3n97z7yXSBQLOIrYjwYafrdDYd0grycMJr1s5m+B2qsnCevK+uRfgaQTzR04uw6CrKagMPPOxtjaLo5f5Gp07ZGW8pWItRvDHfkO/HYVUnw7tfYnnMUbs7YYH8jJ66uCw6n1bylEpYnxrm8nVJUdnBTxAA3RX59tub6y9hs2NGQhpmpxLwxy5qphrR/MofR0tnI9rbp7C0YGg3VIAtfnCIlCZSztm1F6cdrIeRIIFNjXIEFk7nSUxCB8JEBSgdT/b99uL2QI/yvJGeaQQwqw3TI+GoZjEie00nVibgraV+Te23oONEYYRagjPGwRopUVeSS6wcuCK0G2qVb85pDvuuOP8cLuiz7VZCXUJWOhv+LvSYjLZdxitCWaJr+hzyO83cZpAE5XjfkzUCptuudUZjCDYhy9ABUa6l+zVlgFrB4ivh+VGeRGr4iDpLYkPuDfGR1RA/1IM2BBNdwbQItg5xg47AeBKng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(260925022911599003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OBWGR7MyOSU+pyGP0EG7PItJN4IXjk14ZrxH3v13setCR1VbVLSLjaAPO1iU?=
 =?us-ascii?Q?FCpeZEmWWFk7n2CQfoFy/G2WNGEje4C7yN5Ta9vTa3wkemhpFR/+5rROgytK?=
 =?us-ascii?Q?hKi79cCltBzNlnzLroTpKVOBj3IMiGIrYQXEvf/bEk5KLFoLiVZ7DTO89Glb?=
 =?us-ascii?Q?aSkYRVSHot4F7MJ7rv0pyNTE2k38xGNkGis6P2h0pIX020tsNrWCOUDQNrfa?=
 =?us-ascii?Q?GJ3IQjL7s/A2rGadvLQ7LQYeTd9ltDTk3/o1t11UQUd51wQ0isPFlef4maGx?=
 =?us-ascii?Q?SJb89UYYdy/0Ej04U17KC59xSTXZx17JbsSv9BINMQ0+bRL7SuI1wUzmdqbg?=
 =?us-ascii?Q?lXaY3yFzUIbw3DyqE/28G69iB/XeUJF2BHeJUeapHbsi+rEUr0HKZppP0TTB?=
 =?us-ascii?Q?9nsDGBoEhGXdwKGQrlqVFqHUdOCb9jJDt/NOSujD1n3tohum0LcI//LSaC+0?=
 =?us-ascii?Q?6GchuobfijXuIiawMDNL+wy85Db65KlXX3DAiyuf4rbXlfVRQEOxcXW/eNCr?=
 =?us-ascii?Q?aKcc6ve96erzuOu/Ey/3rCnWtncgwm+duRlC2mNjzOJOFRzdYcSBRxNVUl7R?=
 =?us-ascii?Q?ohdIaT0sRgI/XiEstCTTrcqGHmeweF+gZNGm6nstj4jCd6/TfJYL+lLbQANd?=
 =?us-ascii?Q?1m/gNKrZWWYDN3vrgQk3OOGHF0PuGrdgzjm2QK3zYTLayfnvJoPMKiIbRwcI?=
 =?us-ascii?Q?DMcESb9hi1geD9pT9D4Cv4SLLhyxGuYsrkyRhPXd706zuARsXxcAFeiq44PE?=
 =?us-ascii?Q?+UdN/O+2lo6bZ3bHtolF7W4biPQ9PXVjAIDL+zLau2H6glD6XgRrwfJaBvML?=
 =?us-ascii?Q?hO3PgOIKpJmvQQWMq1CCKUnYIOtIaQ/Zk05mq2O06Z+pZ5bc81FQ+vnGf00V?=
 =?us-ascii?Q?cb0adiyPipa7CK+8cw1Ay79ssIVENFi+gUp0wWZcv7fJkp6+mYu6+/rO4G2H?=
 =?us-ascii?Q?TvOJmlTMzVpPK6Bz+4VqKtlq9Ri/XKHRYz1PKOmjLxjYCceTYpFYDogXJkgO?=
 =?us-ascii?Q?jYeZXLihoJDjesf5rpU4TOvlInFiWM/IPSeoKbV4CLTqnlVsOPJE/hvC2uoF?=
 =?us-ascii?Q?Etuf3bmvCyMoqRhJnYLEDva0OS2Bx11I6NlBJC0+iRSaQtaLOmVmdKO6fQaE?=
 =?us-ascii?Q?lLoZA0jZ1fxH2XA4FoFqvr2pX8XFKKoKwXE8GwbOqbAD3ekiWnJGqkWLhBF+?=
 =?us-ascii?Q?UWZEoMi9VYqYMmwo1JNK2i+67qaE00OZdYSojLtLh+0JgG3p7q/pPFZHWT8V?=
 =?us-ascii?Q?7NZY8a95kMLU/h7eQY8wUsgdjfoXdIJJ/TEB3tLvrU8al+2mA/obLwsELQP4?=
 =?us-ascii?Q?wWI74oX4Kix6y2ip4+TAuaTdZ3vm0aw2u0Jfz3EpXUz2082FoS/YkBmigAs1?=
 =?us-ascii?Q?OBl9SbvSs1Zg1iZWzZeJmkUVbbhy2NSoMSRoFOXhMrgF1amvcGZaBb+DnFRm?=
 =?us-ascii?Q?N7W7IwmQz+5rHUVPdoXzcHSsB2SpRoEw6u3BTS8/2Fmv5e8x9CatOslY4Gif?=
 =?us-ascii?Q?exiP9ZDI/RidjeUbiPIO6S5pRiZo6HtvN3uS5yTY1W9atUwiwIif+KKsx5RZ?=
 =?us-ascii?Q?v30IERkXkC1vo/k799Lj0BgGUCY60GEF5xlLDzQBMOa+2ofptYXM+UfJwkkw?=
 =?us-ascii?Q?FZQRQPlPyL/KrPE4VRvWo44V6e8wwY2/tCfyLzWKIw1cQOr5BSSZX+gXZ2nR?=
 =?us-ascii?Q?HWPKj2eljAmHh85glv0NrcUhmDqkL2CspcYjV6anZ52IPi0ZMedolXzqIgVi?=
 =?us-ascii?Q?BI7Ks+KHtA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcc8dd42-11f4-43f2-afe1-08df5c24a14e
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:50.5603 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6PWVIe1YZNApGwK07iXzJTvrgEMqIWoSW/bipB9h0AqWrOA4TDU1TrslDWIC/VboN2wNZ861uKwajU+7IWO8uQ==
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
 hw/misc/imx95_ccm.c         | 475 ++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build         |   1 +
 hw/misc/trace-events        |  10 +
 include/hw/misc/imx95_ccm.h |  87 +++++++
 5 files changed, 577 insertions(+)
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
index 0000000000..3ffb074ce7
--- /dev/null
+++ b/hw/misc/imx95_ccm.c
@@ -0,0 +1,475 @@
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
+static void imx95_ccm_reset_hold(Object *obj, ResetType type)
+{
+    IMX95CCMState *s = IMX95_CCM(obj);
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
+    if (col >= IMX95_CCM_GPR_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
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
+    if (col >= IMX95_CCM_GPR_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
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
+    if (reg >= IMX95_OSCPLL_MAX_REGS || index >= IMX95_CCM_OSCPLL_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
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
+    if (reg >= IMX95_OSCPLL_MAX_REGS || index >= IMX95_CCM_OSCPLL_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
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
+    if (reg >= IMX95_LPCG_MAX_REGS || index >= IMX95_CCM_LPCG_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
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
+    if (reg >= IMX95_LPCG_MAX_REGS || index >= IMX95_CCM_LPCG_MAX) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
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
+#define IMX95_CCM_VALID_ACCESS \
+    .valid = {                 \
+        .min_access_size = 4,  \
+        .max_access_size = 4,  \
+        .unaligned = false,    \
+    }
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
+        IMX95_CCM_VALID_ACCESS,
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
+        IMX95_CCM_VALID_ACCESS,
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
+        IMX95_CCM_VALID_ACCESS,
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
+        IMX95_CCM_VALID_ACCESS,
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
+        VMSTATE_UINT32_2DARRAY(lpcg, IMX95CCMState,
+                               IMX95_LPCG_MAX_REGS,
+                               IMX95_CCM_LPCG_MAX),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static void imx95_ccm_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    rc->phases.hold = imx95_ccm_reset_hold;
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


