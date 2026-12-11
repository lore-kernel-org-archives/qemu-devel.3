Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E47606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RBiILmQb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKM-0004pe-Ai; Fri, 11 Dec 2026 02:46:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKJ-0004ok-7V; Fri, 11 Dec 2026 02:45:59 -0500
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKG-0006wI-Ji; Fri, 11 Dec 2026 02:45:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CgsS0Fgk1Miw+RL6YswJXwQOv2U8P/WztO23pIqkxfY4661o1TxArsqwYuiiXWLvFlniSmBHGYAAVpnPD7uhh6UCCgNUlLoEJqt6Qor5K/FR9JQFar7qIjLl9lKYwx6f3UJFoDVhSv6+jllQljS962bhwNuKkIkpBLpv+LRp/VM+RE1ZIdy32lYN1q2Bn6WAj86lvv5hNIP83mqjcIFnIvdHBhm5dMWbX44h0vLNuzHNmR5mivkxgOYd86iwXY73N3E60HmAO/MIX13RRNpECPpq5fAYUAd1h24sQJrpHE5hs83XXy8v4ehcQp41RzsfcuiXISM80ZGnBXMS3d64cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q6128sG8JL2YHQYZWRWsOtyFSQGl2+JMTsaJeLoKpp4=;
 b=Rnc4yQmaG39p4jp+gJfmf+/ZxFg4HFLnc1T1Q6T0xhXXq/sLqgVFGc8Efeg5dTc5DHRWjqn600VTK5vK2X2bPEmBVELho8i1zeAwNdI/fca9kz7jgeWJ6u2cU1waXo2qX/ML16dBWZFHshi8zEItGPqikKSzHQfjZR6kBZi+4f3Qidp8ppdLqkDFSxUp6/HEFMw3in8CRxupZVZYSqMJFgGmKzfRT2RB6+/nAtG6iaT8l+/QbpKcmZGCc0hVbgByPscria22LuPQzohrbnSPngEJCfk1au+imcrZW4w7s2yX5e8jpGlgKwP7sqBFPctUDMFllmBHKeGSgeFdETHBmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q6128sG8JL2YHQYZWRWsOtyFSQGl2+JMTsaJeLoKpp4=;
 b=RBiILmQbeJa9/531BlrckfyXBo9l9QrHZy10YpF/gG+R+0bJlPHsYFsugo798pwJbUNQFy5rKg0hwafNKgjIUlHcJU8bqM6LY8G/LBugvBTQjOGTt8weluC5kYE2BlBF+WfNkI4tuuCBDiuk2qqjVsAHO8qUGFKYw0RUmA4IyUDfUwui2+a30HiNUHi2IOOKRIC8C1o8Xl3hh3SPA5OttF05R5X2VrfLnWlcgcdJXOyCIS/YbaUrP9SiOSj+/JGA5Dhj417vnxs/FT51Mc4cvtqHfLwHWZYB4RfaKajrClPPb/HyaTOiM3w+rSWoHiwQf3u3VQ2faY41JVUzyL143Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AS5PR04MB11372.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:45:52 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:45:52 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH 1/9] hw/misc: Add i.MX95 Analog module implementation
Date: Fri, 11 Dec 2026 09:46:29 +0200
Message-ID: <20261211074640.1458998-2-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6P194CA0048.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:209:90::25) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AS5PR04MB11372:EE_
X-MS-PublicTrafficType: Email
client-request-id: b1a98165-6e33-4b02-b0bc-4c2a95e5eee4
request-id: a540313a-70cb-4b14-d531-08df575ac81c
X-MS-Office365-Filtering-Correlation-Id: a540313a-70cb-4b14-d531-08df575ac81c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: sf8/ibQgt2mbAjSPBMw9ySYL7AWMhSZYM8Mv/jc5e8XlJthPUYuV8l0VLRof/shb8DPkdT5kndYvl20Pdofry5PnJW8to9Q8dhSpyvPl6xX75vwHj4G+WEeLfwPC6lfqQGQBbxdALlocZuUFMJvpLehlugwmR+r1Es/vmXsHABr7L7e8hq5h6jSus2e2t+8s9Nc2KQiwsmFNn/42dXz3ULft6hoUXD9VHctBq9f+ZaHR7k9hpE9nHc2uoPzCbA+gmLdiNkEU+oI400WNKRPG0SYJ0oyEpuCHSrO/UEtqA8q5x9X6mRaOLpNRgAI2OAu5Tj0L6d84ICw5clEaGIvM9gQs3yQgzfd0dViEsZZ2kMdUmMAAQhp54/UjgSSVG7GSmKpf63wP3JabIMc0062Ji7T/VKIfCatWXpiRj6gvyfnNUJJ3KUI9lJe0nSAZt6f6NmirNJi0GdB1NVhKDEmbCjScJSruEYYKQqN+4WnCeX2js4J0HA5UwVmPNMV3KwrA74vuD4hClaoAp841tCyGuLjkbtprs9T1UFYZLg3us2XB1ObfF6qxCFjt6gZg6ryHDWrktMNk0z/W8Q4tl2yTjh7HCuh4rO4+mXjCauefdCiXoCf7IdKaiK+0cd3O9mWXy8+tVGB/LBIIcieae9VPkCkT/QoCRT/v91xFL/Bo/3s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gCAE/Z3db/wdP9zIlU4T9YiPRAcvBtNjuGAbCShyYr3GFmRv064dEtwQkw6e?=
 =?us-ascii?Q?pojaBfF+N13CEiyy9B+PSZtl0p56b4qSDzUNBGDZub4izGq03TICk53bQKgD?=
 =?us-ascii?Q?vuav11z4FiMJnL9MoxedyHMWMWQO7ilwIeO1zBqabxjXtd4WgvuXDhgqThCN?=
 =?us-ascii?Q?JoGEaZZHqSROkmAChHKUJ34c+Q1fYGtkX3HECezLFBoqGJtaI/F8DkXuFMio?=
 =?us-ascii?Q?XUKOuLXbq5+3MrfTNHdd5sg4fyaFoZtylbFFMiL43ICHvohssN3DemWavL3C?=
 =?us-ascii?Q?2HSw+kWLEx77c/8AM6cL/lY4uTUKw0+E7arUpOTx3qBMafwxzhVwKPHyKtqr?=
 =?us-ascii?Q?aKb/UgdyoZhNkLyFPYCyM8HTtxtqn5s3AEmZqeEOUYHhfsft0XKzjU1mvVoV?=
 =?us-ascii?Q?+erZeHzY33YtDWlEwJq6JHo24Nr56tknoGmBLlIJRixl1dkel1HSsYRjdw4t?=
 =?us-ascii?Q?uIeu2VlhpWbEd3fm5OQHRCJ5onaV4KP8mFc8B1yABkyqh0yoiHHqxI2P9ceD?=
 =?us-ascii?Q?cxuAXu7tJA/uhxRWqqLFQbGi4/kuAcK6yN6VeTAydohx3LUhitDdpLBPn2Nj?=
 =?us-ascii?Q?EyqEDxSMWuJJJaIxDBwAPsIc+GxodfcMMH8cflGyvJ0MF5g5fTSQ9VDTZAk3?=
 =?us-ascii?Q?kZhDF4OoNJHLd86IOtRe2CrsJ9coqh6xcFZ+WOZeDYWByxt1+QEQPEvU29Uh?=
 =?us-ascii?Q?gmzFeq0R2mwAOJSpsFE4uAYI8ysMNjta4lHlOZmwlze9nywRPzLs4W/SmOVv?=
 =?us-ascii?Q?MhVuX2i4GwLUU7LPySqHxH0H01sRdlKLmpm+CzTJhwWiHNm695PHUgiReQ+M?=
 =?us-ascii?Q?ltj76EesExsy3phPQ1MISMeBk0tGLg2Y5tCdHoFFkRwFq9kExjDaF9T85Sp9?=
 =?us-ascii?Q?J/baPjJT5fu4iEaEW7ae+tojQv/gk8RIhBhIzNKIYFmm90ZZ0T9wZKu2IHgY?=
 =?us-ascii?Q?HWRbXvpRbNeR2mYtPy0MQPLP6Qkxpz5IPOVHI+OJF4OU5VYC7xO4FXUOyILe?=
 =?us-ascii?Q?/6iJveVxw1NLy0JhJ9agiu/DKvPnEnk6YkDpoUYT8oqmA7FmMomjqb6z4+Nx?=
 =?us-ascii?Q?Y9NjYBKq9L2Z+QFWL2+CrQ5FL93YERUCajSzcI0uLaEvSItg20jqc8ZGO1Uk?=
 =?us-ascii?Q?Sz/Jj5Iab3+2ku318x9orb/yhDqkUuUIGmRiOEtQeTHcQ8jQCRKbpTdfCbWk?=
 =?us-ascii?Q?LFMNaYUEwEe/+mpf9JLIpCgU4NIIz2WRgyCQanMVrCNglI0Ss7iPywksmy2h?=
 =?us-ascii?Q?9c3xIl6vdUpcB0WLRpAMWcjz6A1ew5cqxKMQHVgjh1tzWNXayZKl3JpWbIbt?=
 =?us-ascii?Q?ckeF+vdfKTozdFT1AX3+nkApBJK0IQH8B0ADuHBEPiOafTydmDve7+7k3pKb?=
 =?us-ascii?Q?lFBJdnoxmIuU1fDSJUZhqQNR1nfFU3MkPm9qnVl66bTqEm2hDBFY6EAEZSyO?=
 =?us-ascii?Q?Go1HLsnf9z/rSApKX0F6s4m+RWDs2vD7geMOS6NjMadmyLxjwfurBUz0aCn2?=
 =?us-ascii?Q?POIze7QTTdQ44pX0X/wSUEiPRn1xKBix96Okeeo8VREh6goy2Kq0cHqVMLea?=
 =?us-ascii?Q?3VxnRmm8qhHywgUH3JpuFUFaFtvBifPMW9D7sj++UI7IHnIyMYYHipGFjmKW?=
 =?us-ascii?Q?sRggAIEMVwRVk5dXl0zH80uLgmzC6FZ2NLZAr7lg1IyY2sOXB3+7HVbHq8YQ?=
 =?us-ascii?Q?G4IJNbivxUOoCOnFXcawx5O32MIh1OsdzdJaxTVXqDMZbXjO/VCXVn0rZ4N+?=
 =?us-ascii?Q?+xv+g1yVmw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a540313a-70cb-4b14-d531-08df575ac81c
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:45:52.6710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TTgLLjwxQ7ORDspsfQTFU21LKljm/yY/nYSqbsVo/Erxt6BkObTvuC37ym7SR+pbBFukepKfqh3qTBWsnzKc6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11372
Received-SPF: permerror client-ip=2a01:111:f403:c201::3;
 envelope-from=radu.pascale@nxp.com;
 helo=AS8PR04CU009.outbound.protection.outlook.com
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
 hw/misc/imx95_analog.c         | 229 +++++++++++++++++++++++++++++++++
 hw/misc/meson.build            |   1 +
 hw/misc/trace-events           |   4 +
 include/hw/misc/imx95_analog.h | 139 ++++++++++++++++++++
 5 files changed, 376 insertions(+)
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
index 0000000000..86cc4ba073
--- /dev/null
+++ b/hw/misc/imx95_analog.c
@@ -0,0 +1,229 @@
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
+static void imx95_analog_reset(DeviceState *dev)
+{
+    IMX95AnalogState *s = IMX95_ANALOG(dev);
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
+
+    device_class_set_legacy_reset(dc, imx95_analog_reset);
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


