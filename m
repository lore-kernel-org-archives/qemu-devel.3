Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1B9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=StvzcSge
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IJ-0001Gd-NN; Thu, 17 Dec 2026 05:01:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8II-0001Fz-6Y; Thu, 17 Dec 2026 05:01:02 -0500
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IE-0006py-4r; Thu, 17 Dec 2026 05:01:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z4+uK9OHrymBonr9v/Dc8xd/mlQiSE5ipbSo+XtDz5535BAczqtjgjid2uN9bZ5ShJoPQtZIG+tvMVqTVlMmnrvbax0TcHs1vsxMWPDsiAPTa/Msl2RjT5uzQqZfquhpgvzVDveS0LIYGShQiczqRR2e6KZMWSUZqbArZbx99EDaaEWTyG6dg7Q2mSKdzE9qC4sOauBlbA8u8FOw88deOGfZEjo5QLM9WgbQdDkRj/CDrzY6J/3CLeFTKm07NNm6feWmcU5WwjkVKUF8g6/xBaAr0HmHWUDLzx7kSa4TMG+zaXTeVdx+gb7RUPbmwqIA8YaTqZrplZjfE3XZV0dTMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DG7DmxrV16aQQwclZj3j+8k/PSoyX+1uChMPbwz0si0=;
 b=U2Gn1BcwzMpO7y1lR14LW7B3bTB/7tH9VllGv6RDoeZNR1sRWQnor5awBWjWRl3Hx9mFjuYhUNScycWv+M2lZshH7gmhHQ8vDDhUpMFBa4nEJyZeAMWZtMXDmQ9r34ueXeYTM2P61fV7KhH07MGbvB30LKa1rLB4l72mJAk1Mzhwz6Lpfk3szJoNt2lVLjFbVve5Jzrey6B8Lbr/T8RkFVWrtzIRbQI0IrWgfsQv8ylYMHuApf6HxSns2qqj3N2XRDBKkOF2+3x2NQYCUYDCKniX9CkG72caN4xrn4DfKC8mucxOkwS4Nw4feXFR7b9PbyNkfifpTeNmWfGe0Ig6bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DG7DmxrV16aQQwclZj3j+8k/PSoyX+1uChMPbwz0si0=;
 b=StvzcSgejNFnoP2YaRkA9LSCo+fatI5CdqlNvwdzQccZzEx8XJVRq7ylpBLlnUqSnOxVxgVWGk1uEYH4ieJC8gcOx86rnjICa/0W5MGxaauU4LwCT27SJ3OrO32CF/uNaqPt/3Yy5UyNCMTSHAo10ddX9QbvM9KZblIe7vLIJwjX1kfn/0ZDIS6xQdzbS3CMQIksojR7ZUJ6SfnPCnp6Na8PgfVTCt9YXNR9xdqTP/7ZVZE1iwqcLhRhS83xEjl0cMJxLmlXhH4OMf2LfAPB661lF4oYEb8UdHd+uq88jggHY34vRh40a/So70JJ1xTQZ48IhB+2S60qxNqQClYhxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AM0PR04MB7170.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:52 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:52 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH v2 3/7] hw/misc: Add i.MX95 SRC implementation
Date: Thu, 17 Dec 2026 12:01:11 +0200
Message-ID: <20261217100117.2401617-4-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0253.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::7) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AM0PR04MB7170:EE_
X-MS-PublicTrafficType: Email
client-request-id: 77237789-90be-4632-b902-bf5f9b9b4900
request-id: c1a4dd41-0b4a-4601-1789-08df5c24a275
X-MS-Office365-Filtering-Correlation-Id: c1a4dd41-0b4a-4601-1789-08df5c24a275
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|19092799006|376014|261026140227099003|260925022911599003|260925021911599003|56012099006|261022105027099003|261022075727099003|260925021311599003|261021121427099003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|11063799006|10067099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Vo/saBjETMN8zb6Qy5QSYjaXikOPnrf6+mVzCr0XHoksFE/ySHRhaqAgd5F3riy49NCJWsrcAHhlt6jHc+k8stDSW3DXS/GhvErPbfzgD2uXyUdYtSddoiZgwANUuO6IfIC/CEyJD7MhAvGgRUCpYN6908YjIayIhb3LLZ9TZQCYbw4Xqz9dY4JEBi6AOFfzrRkd5YaDD2TaQkh0W+irgwVFeCclpUmwL9zGCPcPL4xWQ9JoHaCREWuLGfGENwFM1Teg+SvkeAwCFNFq5SQdX63y5nhU1AjXsGjlXyjA5B+9oHBIjmSNkOKXXdvyAIVvAaehQAcF8NvU67ZqIhrwYFgrvk7LG1ROBzulddPvC9hPYUR+LG0XqHdlrxe/KEEuPB1Uxhw/40EpH5a3DHrFZ+ARhUTM+nxVA6YdL3xr3KnSQxElLD3BYHoN/LCsIWfQt9CNcR9fLgjBgj2gjbO4Ab3K7mOWKF9g4lyoo+RGmEJy/xTMDb2nv3PYyC3hPpftebdRjXOwtV+JNR9IUq/KD0SDPhAXSuyeczNCXGd8mhNF22HNSij4j3OU+l/yf1CJIde4n1Z2wtzeMePBrmFZcfyEpBXAG1Ce+VcEglnowi87ikxPJWwLWp+KgfuC00GU0Q5h2DhXw0bFmGgBgQgy1x7ZD/cAjpNbj/0FGA+Ah3U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(376014)(261026140227099003)(260925022911599003)(260925021911599003)(56012099006)(261022105027099003)(261022075727099003)(260925021311599003)(261021121427099003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(11063799006)(10067099003)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3hGiLkwj5qUeIwKDaL0T/++RFVqwEGTmXjj4DEWBJys7QxLCzBNAF2oaHF8i?=
 =?us-ascii?Q?r/G+hXT96Up3WUtZdt4/u+BxJqfHQ0HpkHuO+lDsiR5j7PyNCyZR9o9wMkhz?=
 =?us-ascii?Q?zjIWKskXcJWH5v/quFFxCh4QMq/1DN1EpXiUdF9iZ40oYEMbh6ypbpmMMq2w?=
 =?us-ascii?Q?w/IA8Nu9cRvgQcENqMNzLcx1sncI5mUXkztMsvzH3Zy+OmLdQenPo71/tG9p?=
 =?us-ascii?Q?e8uj6qQPYR07OeI0NyQhTzFMvWkaeZiroLIzllLG8GuujiwbaI5z+Ijpwgd6?=
 =?us-ascii?Q?jpPFjr1wO8RL9SVMm1hY4VbUbt6JY+EGxWGrfwPAJFEf1maLmnSImTF0bJYn?=
 =?us-ascii?Q?y28tj9JaUriH6dHxPrYAHBi06Qz814YFORCi56FPwmRsAez8fVsfjkCTnOJr?=
 =?us-ascii?Q?YIEn8V5UpeXtoQE7rRlAH3Oh88+fgYJCH0KWuL4yd7Kj6rbB1ZtjYnJHz0Hh?=
 =?us-ascii?Q?Cve1mBIyjhzra4bTp2xjoXklEC0Wo6Aj0h7xBJH/DMea5A5yY5ry+iGbEGp4?=
 =?us-ascii?Q?wn38ia73oDwttumNzSwhmnxffl4Yorzw0n7uZKYUxi/C7cZ/cBwlXXGiKBrJ?=
 =?us-ascii?Q?22Ler1xaQMJshMvC6lpJHTqlnR/ifqfcpjnsfLkNG2NhL68YoXvYKwnCgkei?=
 =?us-ascii?Q?AM0FpBeFp+MFcXtvS6BZ9UUSX4X9gJUqOeMD1JGdihGEGOdNA6URm2OTNTuW?=
 =?us-ascii?Q?rer4hBhjlLglQeamyMOeJnE2pYZIsvGMIhmPGstDftlv17nyLyLS7datBaLO?=
 =?us-ascii?Q?+mskQSpaTTjPaKlfoEvLMPB02Ncqa6z7EJDzXVCspjpcKsh/PHt0wnR3g8Jg?=
 =?us-ascii?Q?j0T5nMaHUgGhKaXEkszGB2YaQCuG4yuzfuAdwN3QXPViPM0p70Wke2j9XXPT?=
 =?us-ascii?Q?BwnOsdvJCtmCNyE8/akOWhsXttLxJsqEI1kkT9tH3mhMXoMuqKWGxKc2cZ0e?=
 =?us-ascii?Q?KDcAlsIltO6tznxbTRTNDaCHp5lrgIL1B9gYLacpig0usmJN/16osjjOinVa?=
 =?us-ascii?Q?lbSeeSPYv/hJHsyMWNjboxwBpjxHsC9Jo4+o33T34znbQOWkbXl9m83OL5zl?=
 =?us-ascii?Q?vlUEn1tOOn/ITK+Wui7QKnFPrwFboT8iQ5zDKdTBzL+4OMX8OhpSfeIHbgjY?=
 =?us-ascii?Q?jU41MpFzBqe7Jl5QnUFFb9IcAskSA44HoR5zL/mcBHyvEBNrGitIDYZnK4cN?=
 =?us-ascii?Q?EsYqcyIQyWme3Aoswi1FMp6914iuiYsHI78/1Wg2GnUm8Vw4ZkWqI+KVp5/a?=
 =?us-ascii?Q?UfkZNY9tO31kJqyxTTRQ4WUfSIJALxmgaf/21IFtZBpvM+riOYIVEg7LAbZv?=
 =?us-ascii?Q?Vf5UANOPPw48pleF7i0rRidJ8BsolCMqHeIb37C+CrjjVbZ6OjE9pH+XC+xa?=
 =?us-ascii?Q?V6Y3VROUvpuglquz/MNUWcoXOUokveedqiczlxNu1p5ZzYgYLtZGEfcyceUE?=
 =?us-ascii?Q?X/gSfDoxSngg6XlzFmp9TyYPED6AqnWx7hP3glUqw6bdRzxcsIhaB/4fJ+bh?=
 =?us-ascii?Q?PGKM89oAbe5BT6xHsUVHMAJuBZsgZMki3L6JgQc/KcgLxycuDTKg1wu+4jJO?=
 =?us-ascii?Q?IlnnHXagVx582m7QGp+3NNbEXOTZCFxHy+Nq1cfZzm8p8z88ijcrPWLeWVJ2?=
 =?us-ascii?Q?NWIsZtRqBRQJIb6fdXJj7cjDLTOdiiByR2dxTgzF8v9KMnChROeXQYGQkKKz?=
 =?us-ascii?Q?tQKlbt5Bp7ZQCxUnIfosfWK8zg6kzA27vCuFs/bZFaE7mPEguruA+U2RZl6w?=
 =?us-ascii?Q?pbCXwh2JQA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a4dd41-0b4a-4601-1789-08df5c24a275
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:52.5579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a+MnX2DUNw7Cx/ds8TY/B2AcpANdjSMMZX7QD0N7dqJ3I2Xl1lWb2rOIEb4dnh9ixlKTTF31uL7xlenKgk4T8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7170
Received-SPF: permerror client-ip=2a01:111:f403:c202::7;
 envelope-from=radu.pascale@nxp.com;
 helo=GVXPR05CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_PERMERROR=0.01 autolearn=ham autolearn_force=no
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

The System Reset Controller is in charge of powering up/down the
different power domains of the i.MX95 platform, including the CPUs.
It usually works alongside the CCM and GPC, but this implementation
is a straightforward approach that exposes the needed functionalities
to boot/power down an i.MX95 SoC.

To work properly, the addresses of the reset vectors have to be
set from the SoC init logic. Also, the A55 platform determines
the reset of other modules, passed from the init logic as well.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/misc/Kconfig             |   3 +
 hw/misc/imx95_src.c         | 405 ++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build         |   1 +
 hw/misc/trace-events        |  10 +
 include/hw/misc/imx95_src.h | 221 ++++++++++++++++++++
 5 files changed, 640 insertions(+)
 create mode 100644 hw/misc/imx95_src.c
 create mode 100644 include/hw/misc/imx95_src.h

diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
index cadfcac789..9fed7c6ba4 100644
--- a/hw/misc/Kconfig
+++ b/hw/misc/Kconfig
@@ -141,6 +141,9 @@ config FSL_IMX95_CCM
     bool
     select IMX_CCM
 
+config FSL_IMX95_SRC
+    bool
+
 config STM32_RCC
     bool
 
diff --git a/hw/misc/imx95_src.c b/hw/misc/imx95_src.c
new file mode 100644
index 0000000000..0a9904e297
--- /dev/null
+++ b/hw/misc/imx95_src.c
@@ -0,0 +1,405 @@
+/*
+ * i.MX95 System Reset Controller
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "hw/misc/imx95_src.h"
+#include "migration/vmstate.h"
+#include "hw/core/qdev-properties.h"
+#include "qapi/error.h"
+#include "qemu/bitops.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "target/arm/arm-powerctl.h"
+#include "target/arm/cpu-qom.h"
+#include "exec/cpu-common.h"
+#include "hw/core/cpu.h"
+#include "system/address-spaces.h"
+#include "trace.h"
+
+#define STARTUP_EL      (3)
+
+#define SRC_BLOCK_SIZE  (0x400)
+#define SRC_PD_OFFSET(pd)  (((pd) + 1) * SRC_BLOCK_SIZE)
+
+static const hwaddr imx95_src_mem_offset[MAX_MEM] = {
+    [AON_MEM]                = 0x900,
+    [CAMERA_MEM]             = 0x1100,
+    [CORTEX_A55_CORE0_MEM]   = 0x1900,
+    [CORTEX_A55_CORE1_MEM]   = 0x1D00,
+    [CORTEX_A55_CORE2_MEM]   = 0x2100,
+    [CORTEX_A55_CORE3_MEM]   = 0x2500,
+    [CORTEX_A55_CORE4_MEM]   = 0x2900,
+    [CORTEX_A55_CORE5_MEM]   = 0x2D00,
+    [CORTEX_A55_PLATFORM_MEM0] = 0x3100,
+    [CORTEX_A55_PLATFORM_MEM1] = 0x3120,
+    [DRAM_MEM]               = 0x3500,
+    [DISPLAY_MEM]            = 0x3900,
+    [GPU_MEM]                = 0x3D00,
+    [HSIO_MEM]               = 0x4100,
+    [CORTEX_M7_MEM]          = 0x4900,
+    [NETC_MEM]               = 0x4D00,
+    [NOC_MEM0]               = 0x5100,
+    [NOC_MEM1]               = 0x5120,
+    [NPU_MEM]                = 0x5500,
+    [VPU_MEM]                = 0x5900,
+    [WAKEUP_MEM]             = 0x5D00,
+};
+
+static const VMStateDescription vmstate_imx95_src = {
+    .name = TYPE_IMX95_SRC,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32_ARRAY(gp_regs, IMX95SRCState, GEN_REGS_MAX),
+        VMSTATE_UINT32_2DARRAY(pd_regs, IMX95SRCState,
+                               MAX_DOMAINS, PR_REGS_MAX),
+        VMSTATE_UINT32_2DARRAY(mem_regs, IMX95SRCState,
+                               MAX_MEM, MEM_REGS_MAX),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static int find_first_cpu(const char *type)
+{
+    CPUState *cpu = NULL;
+
+    CPU_FOREACH(cpu) {
+        if (!g_strcmp0(object_get_typename(OBJECT(cpu)), type)) {
+            return cpu->cpu_index;
+        }
+    }
+
+    return cpu_get_free_index();
+}
+
+static void imx95_src_reset_mem(DeviceState *dev)
+{
+    IMX95SRCState *s = IMX95_SRC(dev);
+
+    memset(s->mem_regs, 0, sizeof(s->mem_regs));
+}
+
+static void imx95_src_reset_gpr(DeviceState *dev)
+{
+    IMX95SRCState *s = IMX95_SRC(dev);
+
+    memset(s->gp_regs, 0, sizeof(s->gp_regs));
+    s->gp_regs[AUTHEN_CTRL] = 0xFFFF0000;
+    s->gp_regs[RESET_EVENT_SSAR_ACK_CTRL] = 0x00002EE0;
+}
+
+static void imx95_src_reset_pd(DeviceState *dev, enum IMX95PowerDomain pd)
+{
+    IMX95SRCState *s = IMX95_SRC(dev);
+    uint32_t *regs;
+
+    regs = s->pd_regs[pd];
+    memset(regs, 0, sizeof(s->pd_regs[0]));
+
+    regs[PD_AUTHEN_CTRL]   = 0xFFFF0000;
+    regs[PD_LPM_SETTING0]  = 0x00000003;
+    regs[PD_LPM_SETTING1]  = 0x33333333;
+    regs[PD_LPM_SETTING2]  = 0x33333333;
+    regs[PD_SLICE_SW_CTRL] = 0x7F000003;
+    regs[PD_SSAR_ACK_CTRL] = 0x00002EE0;
+    regs[PD_PSW_ACK_CTRL0] = 0x10A000A0;
+    regs[PD_PSW_ACK_CTRL1] = 0x00010001;
+
+    /* As if after a Power Down */
+    regs[PD_FUNC_STAT] = (~(uint32_t)FUNC_STAT_RST_STAT);
+
+    if (pd == DRAM_DOMAIN) {
+        /* Power up DRAM by default */
+        regs[PD_FUNC_STAT] = FUNC_STAT_RST_STAT;
+    }
+}
+
+static void imx95_src_reset_hold(Object *obj, ResetType type)
+{
+    DeviceState *dev = DEVICE(obj);
+    enum IMX95PowerDomain pd;
+
+    imx95_src_reset_gpr(dev);
+    imx95_src_reset_mem(dev);
+    for (pd = ANA_DOMAIN; pd < MAX_DOMAINS; pd++) {
+        imx95_src_reset_pd(dev, pd);
+    }
+}
+
+static void imx95_src_power_domain(IMX95SRCState *s, enum IMX95PowerDomain pd,
+                                   bool power_down)
+{
+    CPUState *cpu_state = NULL;
+    MemTxResult res;
+    uint64_t addr = 0;
+    uint32_t i;
+    int cpu = -1;
+    int ret = 0;
+
+    trace_imx95_src_pwr_dom(pd, power_down ? "DOWN" : "UP");
+
+    switch (pd) {
+    case CORTEX_A55_PLATFORM_DOMAIN:
+        if (power_down) {
+            break;
+        }
+
+        for (i = 0; i < s->a55_platform_obj_n; i++) {
+            resettable_reset(OBJECT(s->a55_platform[i]), RESET_TYPE_COLD);
+        }
+        break;
+    case CORTEX_A55_CORE0_DOMAIN ... CORTEX_A55_CORE5_DOMAIN:
+        cpu = pd - CORTEX_A55_CORE0_DOMAIN;
+        addr = address_space_ldq_le(&address_space_memory,
+                                    s->a55_reset_vecs[cpu],
+                                    MEMTXATTRS_UNSPECIFIED, &res);
+        if (res != MEMTX_OK) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s: cannot read reset vector at 0x%" PRIx64 "\n",
+                          __func__, s->a55_reset_vecs[cpu]);
+            return;
+        }
+        cpu += s->first_a55_idx;
+        break;
+    case CORTEX_M7_DOMAIN:
+        cpu = s->m7_idx;
+        break;
+    default:
+       break;
+    }
+
+    cpu_state = qemu_get_cpu(cpu);
+
+    if (cpu_state) {
+        addr <<= 2;
+
+        trace_imx95_src_pwr_cpu(cpu, power_down ? "DOWN" : "UP", addr);
+
+        cpu = object_property_get_uint(OBJECT(cpu_state),
+                                       "mp-affinity", NULL);
+
+        if (power_down) {
+            ret = arm_set_cpu_off(cpu);
+        } else {
+            ret = arm_set_cpu_on(cpu, addr, 0, STARTUP_EL, true);
+        }
+
+        if (ret) {
+            return;
+        }
+    }
+
+    /* Mark power up/down completed */
+    if (power_down) {
+        s->pd_regs[pd][PD_FUNC_STAT] &= ~FUNC_STAT_RST_STAT;
+        s->pd_regs[pd][PD_FUNC_STAT] |= FUNC_STAT_PSW_STAT  |
+                                     FUNC_STAT_ISO_STAT  |
+                                     FUNC_STAT_SSAR_STAT |
+                                     FUNC_STAT_A55_HDSK_STAT |
+                                     FUNC_STAT_MEM_STAT  |
+                                     FUNC_STAT_SYSMAN_STAT;
+    } else {
+        s->pd_regs[pd][PD_FUNC_STAT] = FUNC_STAT_RST_STAT;
+    }
+}
+
+static uint64_t imx95_src_gpr_read(void *opaque, hwaddr offset,
+                                   unsigned size)
+{
+    IMX95SRCState *s = IMX95_SRC(opaque);
+    unsigned int reg = offset >> 2;
+    uint32_t value = s->gp_regs[reg];
+
+    trace_imx95_src_read_gpr(offset, value);
+
+    return value;
+}
+
+static void imx95_src_gpr_write(void *opaque, hwaddr offset, uint64_t value,
+                                unsigned size)
+{
+    IMX95SRCState *s = IMX95_SRC(opaque);
+    unsigned int reg = offset >> 2;
+
+    trace_imx95_src_write_gpr(offset, value);
+
+    s->gp_regs[reg] = value;
+}
+
+static uint64_t imx95_src_pd_read(void *opaque, hwaddr offset, unsigned size)
+{
+    IMX95SRCBlock *blk = opaque;
+    unsigned int reg = offset >> 2;
+    uint32_t value = blk->src->pd_regs[blk->index][reg];
+
+    trace_imx95_src_read(blk->index, offset, value);
+
+    return value;
+}
+
+static void imx95_src_pd_write(void *opaque, hwaddr offset, uint64_t value,
+                               unsigned size)
+{
+    IMX95SRCBlock *blk = opaque;
+    IMX95SRCState *s = blk->src;
+    unsigned int reg = offset >> 2;
+    uint32_t *pd_regs = s->pd_regs[blk->index];
+
+    trace_imx95_src_write_pd(blk->index, offset, value);
+
+    switch (reg) {
+    case PD_SLICE_SW_CTRL:
+        uint64_t pdn = (value ^ SLICE_SW_CTRL_PDN_SOFT);
+        if (pdn && !(pd_regs[PD_AUTHEN_CTRL] & AUTHEN_CTRL_LPM_MODE)) {
+            pd_regs[reg] = value;
+            imx95_src_power_domain(s, blk->index, value &
+                                   SLICE_SW_CTRL_PDN_SOFT);
+            return;
+        }
+        break;
+    default:
+        break;
+    }
+
+    pd_regs[reg] = value;
+}
+
+static uint64_t imx95_src_mem_read(void *opaque, hwaddr offset, unsigned size)
+{
+    IMX95SRCBlock *blk = opaque;
+    uint32_t value;
+    unsigned int reg = offset >> 2;
+
+    value = blk->src->mem_regs[blk->index][reg];
+    trace_imx95_src_mem_read(blk->index, offset, value);
+
+    return value;
+}
+
+static void imx95_src_mem_write(void *opaque, hwaddr offset, uint64_t value,
+                                unsigned size)
+{
+    IMX95SRCBlock *blk = opaque;
+    unsigned int reg = offset >> 2;
+
+    blk->src->mem_regs[blk->index][reg] = value;
+    trace_imx95_src_mem_write(blk->index, offset, value);
+}
+
+static const Property imx95_src_properties[] = {
+    DEFINE_PROP_ARRAY("a55-reset-vecs", IMX95SRCState, a55_cores,
+                      a55_reset_vecs, qdev_prop_uint64, uint64_t),
+    DEFINE_PROP_LINK_ARRAY("a55-platform", IMX95SRCState, a55_platform_obj_n,
+                           a55_platform, TYPE_DEVICE, DeviceState *),
+};
+
+/*
+ * Our device would not work correctly if the guest was doing
+ * unaligned access. This might not be a limitation on the real
+ * device but in practice there is no reason for a guest to access
+ * this device unaligned.
+ */
+#define IMX95_SRC_VALID_ACCESS \
+    .valid = {                 \
+        .min_access_size = 4,  \
+        .max_access_size = 4,  \
+        .unaligned = false,    \
+    }
+
+static const MemoryRegionOps imx95_src_gpr_ops = {
+    .read = imx95_src_gpr_read,
+    .write = imx95_src_gpr_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    IMX95_SRC_VALID_ACCESS,
+};
+
+static const MemoryRegionOps imx95_src_pd_ops = {
+    .read = imx95_src_pd_read,
+    .write = imx95_src_pd_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    IMX95_SRC_VALID_ACCESS,
+};
+
+static const MemoryRegionOps imx95_src_mem_ops = {
+    .read = imx95_src_mem_read,
+    .write = imx95_src_mem_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    IMX95_SRC_VALID_ACCESS,
+};
+
+static void imx95_src_realize(DeviceState *dev, Error **errp)
+{
+    IMX95SRCState *s = IMX95_SRC(dev);
+    int i;
+
+    if (s->a55_cores != A55_CORE_COUNT) {
+        error_setg(errp, "a55-reset-vecs must have %d entries, got %u",
+                   A55_CORE_COUNT, s->a55_cores);
+        return;
+    }
+
+    s->first_a55_idx = find_first_cpu(ARM_CPU_TYPE_NAME("cortex-a55"));
+    s->m33_idx = find_first_cpu(ARM_CPU_TYPE_NAME("cortex-m33"));
+    s->m7_idx = find_first_cpu(ARM_CPU_TYPE_NAME("cortex-m7"));
+
+    memory_region_init(&s->iomem, OBJECT(dev), TYPE_IMX95_SRC, 0x10000);
+
+    memory_region_init_io(&s->gpr_mem, OBJECT(dev), &imx95_src_gpr_ops, s,
+                          TYPE_IMX95_SRC ".gpr", GEN_REGS_MAX * 4);
+    memory_region_add_subregion(&s->iomem, 0, &s->gpr_mem);
+
+    for (i = 0; i < MAX_DOMAINS; i++) {
+        g_autofree char *name = g_strdup_printf(TYPE_IMX95_SRC ".pd%d", i);
+
+        s->pd_blk[i] = (IMX95SRCBlock) { .src = s, .index = i };
+        memory_region_init_io(&s->pd_mem[i], OBJECT(dev), &imx95_src_pd_ops,
+                              &s->pd_blk[i], name, PR_REGS_MAX * 4);
+        memory_region_add_subregion(&s->iomem, SRC_PD_OFFSET(i),
+                                    &s->pd_mem[i]);
+    }
+
+    for (i = 0; i < MAX_MEM; i++) {
+        g_autofree char *name = g_strdup_printf(TYPE_IMX95_SRC ".mem%d", i);
+
+        s->mem_blk[i] = (IMX95SRCBlock) { .src = s, .index = i };
+        memory_region_init_io(&s->mem_mem[i], OBJECT(dev), &imx95_src_mem_ops,
+                              &s->mem_blk[i], name, MEM_REGS_MAX * 4);
+        memory_region_add_subregion(&s->iomem, imx95_src_mem_offset[i],
+                                    &s->mem_mem[i]);
+    }
+
+    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iomem);
+}
+
+static void imx95_src_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->realize = imx95_src_realize;
+    rc->phases.hold = imx95_src_reset_hold;
+    dc->vmsd = &vmstate_imx95_src;
+    dc->desc = "i.MX95 System Reset Controller";
+    device_class_set_props(dc, imx95_src_properties);
+}
+
+static const TypeInfo imx95_src_info = {
+    .name          = TYPE_IMX95_SRC,
+    .parent        = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(IMX95SRCState),
+    .class_init    = imx95_src_class_init,
+};
+
+static void imx95_src_register_types(void)
+{
+    type_register_static(&imx95_src_info);
+}
+
+type_init(imx95_src_register_types)
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index e5b8735f22..f2dd6e8f4a 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -75,6 +75,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp_analog.c'
 system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_analog.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'))
+system_ss.add(when: 'CONFIG_FSL_IMX95_SRC', if_true: files('imx95_src.c'))
 system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
 system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
 system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.c'))
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index cb1e72da55..b95e119d81 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -310,6 +310,16 @@ imx95_ccm_oscpll_write(uint32_t idx, const char *reg, uint64_t value) "oscpll[%u
 imx95_ccm_lpcg_read(uint32_t idx, const char *reg, uint64_t value) "lpcg[%u][%s] = 0x%"PRIx64
 imx95_ccm_lpcg_write(uint32_t idx, const char *reg, uint64_t value) "lpcg[%u][%s] <- 0x%"PRIx64
 
+# imx95_src.c
+imx95_src_read_gpr(uint64_t offset, uint32_t value) "gpr 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_write_gpr(uint64_t offset, uint32_t value) "gpr 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_read(int pd, uint64_t offset, uint32_t value) "pd %d reg 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_write_pd(int pd, uint64_t offset, uint32_t value) "pd %d reg 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_mem_read(int mem, uint64_t offset, uint32_t value) "mem %d reg 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_mem_write(int mem, uint64_t offset, uint32_t value) "mem %d reg 0x%"PRIx64" value 0x%"PRIx32
+imx95_src_pwr_dom(int pd, const char *pwr) "Power Domain %d, %s"
+imx95_src_pwr_cpu(int cpu, const char *pwr, uint64_t addr) "CPU %d, %s (addr 0x%"PRIx64")"
+
 # iotkit-sysinfo.c
 iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
 iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
diff --git a/include/hw/misc/imx95_src.h b/include/hw/misc/imx95_src.h
new file mode 100644
index 0000000000..fe08f87d5e
--- /dev/null
+++ b/include/hw/misc/imx95_src.h
@@ -0,0 +1,221 @@
+/*
+ * i.MX95 System Reset Controller
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX95_SRC_H
+#define IMX95_SRC_H
+
+#include "hw/core/sysbus.h"
+#include "qemu/bitops.h"
+#include "qemu/timer.h"
+#include "qom/object.h"
+
+#define TYPE_IMX95_SRC "imx95.src"
+OBJECT_DECLARE_SIMPLE_TYPE(IMX95SRCState, IMX95_SRC)
+
+/* Register Fields */
+
+/* AUTHEN CTRL */
+#define AUTHEN_CTRL_LPM_MODE     BIT(2)
+
+/* SLICE_SW_CTRL */
+#define SLICE_SW_CTRL_PDN_SOFT   BIT(31)
+
+/* FUNC STAT */
+#define FUNC_STAT_PSW_STAT       BIT(0)
+#define FUNC_STAT_RST_STAT       BIT(2)
+#define FUNC_STAT_ISO_STAT       BIT(4)
+#define FUNC_STAT_SSAR_STAT      BIT(8)
+#define FUNC_STAT_A55_HDSK_STAT  BIT(10)
+#define FUNC_STAT_MEM_STAT       BIT(12)
+#define FUNC_STAT_SYSMAN_STAT    BIT(14)
+
+enum IMX95PowerDomain {
+    INVALID_DOMAIN = -1,
+    ANA_DOMAIN,
+    AON_DOMAIN,
+    BBSM_DOMAIN,
+    CAMERA_DOMAIN,
+    CCMSRCGPC_DOMAIN,
+    CORTEX_A55_CORE0_DOMAIN    = 5,
+    CORTEX_A55_CORE1_DOMAIN,
+    CORTEX_A55_CORE2_DOMAIN,
+    CORTEX_A55_CORE3_DOMAIN,
+    CORTEX_A55_CORE4_DOMAIN,
+    CORTEX_A55_CORE5_DOMAIN,
+    CORTEX_A55_PLATFORM_DOMAIN = 11,
+    DRAM_DOMAIN,
+    DISPLAY_DOMAIN,
+    GPU_DOMAIN,
+    HSIO_TOP_DOMAIN,
+    HSIO_WAON_DOMAIN,
+    CORTEX_M7_DOMAIN,
+    NETC_DOMAIN,
+    NOC_DOMAIN,
+    NPU_DOMAIN,
+    VPU_DOMAIN,
+    WAKEUP_DOMAIN,
+    MAX_DOMAINS
+};
+
+#define A55_CORE_COUNT (CORTEX_A55_PLATFORM_DOMAIN - CORTEX_A55_CORE0_DOMAIN)
+
+enum IMX95Mem {
+    AON_MEM,
+    CAMERA_MEM,
+    CORTEX_A55_CORE0_MEM,
+    CORTEX_A55_CORE1_MEM,
+    CORTEX_A55_CORE2_MEM,
+    CORTEX_A55_CORE3_MEM,
+    CORTEX_A55_CORE4_MEM,
+    CORTEX_A55_CORE5_MEM,
+    CORTEX_A55_PLATFORM_MEM0,
+    CORTEX_A55_PLATFORM_MEM1,
+    DRAM_MEM,
+    DISPLAY_MEM,
+    GPU_MEM,
+    HSIO_MEM,
+    CORTEX_M7_MEM,
+    NETC_MEM,
+    NOC_MEM0,
+    NOC_MEM1,
+    NPU_MEM,
+    VPU_MEM,
+    WAKEUP_MEM,
+    MAX_MEM
+};
+
+enum IMX95SRCGeneralRegs {
+    AUTHEN_CTRL                 = 0x04 / 4,
+    SRTMR                       = 0x14 / 4,
+    SRMASK                      = 0x18 / 4,
+    SBMR1                       = 0x40 / 4,
+    SBMR2                       = 0x44 / 4,
+    SMRSR                       = 0x4C / 4,
+    SRESR                       = 0x50 / 4,
+    GPR1                        = 0x54 / 4,
+    GPR2                        = 0x58 / 4,
+    GPR3                        = 0x5C / 4,
+    GPR4                        = 0x60 / 4,
+    GPR5                        = 0x64 / 4,
+    GPR6                        = 0x68 / 4,
+    GPR7                        = 0x6C / 4,
+    GPR8                        = 0x70 / 4,
+    GPR9                        = 0x74 / 4,
+    GPR10                       = 0x78 / 4,
+    GPR11                       = 0x7C / 4,
+    GPR12                       = 0x80 / 4,
+    GPR13                       = 0x84 / 4,
+    GPR14                       = 0x88 / 4,
+    GPR15                       = 0x8C / 4,
+    GPR16                       = 0x90 / 4,
+    GPR17                       = 0x94 / 4,
+    GPR18                       = 0x98 / 4,
+    GPR19                       = 0x9C / 4,
+    GPR20                       = 0x100 / 4,
+    RESET_EVENT_SSAR_ACK_CTRL   = 0x108 / 4,
+    A55_DENY_STAT               = 0x114 / 4,
+    EVENT_RESET_SYSMAN_ACK_CTRL = 0x118 / 4,
+    SRMR0                       = 0x120 / 4,
+    SRMR1,
+    SRMR2,
+    SRMR3,
+    SRMR4,
+    SRMR5,
+    SRMR6,
+    SRMR7,
+    SRMR8,
+    SRMR9,
+    SRMR10,
+    SRMR11,
+    SRMR12,
+    SRMR13                      = 0x154 / 4,
+    SRDR                        = 0x1C0 / 4,
+    SMMU_OPERATIONAL_STAT       = 0x1C4 / 4,
+    GEN_REGS_MAX
+};
+
+enum IMX95SRCPowerRegionRegs {
+    PD_AUTHEN_CTRL       = 0x4 / 4,
+    PD_LPM_SETTING0      = 0x10 / 4,
+    PD_LPM_SETTING1      = 0x14 / 4,
+    PD_LPM_SETTING2      = 0x18 / 4,
+    PD_SLICE_SW_CTRL     = 0x20 / 4,
+    PD_IRST_REQ_CTRL     = 0x24 / 4,
+    PD_A55_HDSK_ACK_CTRL = 0x40 / 4,
+    PD_A55_HDSK_ACK_STAT = 0x44 / 4,
+    PD_SYSMAN_ACK_CTRL   = 0x48 / 4,
+    PD_SYSMAN_ACK_STAT   = 0x4C / 4,
+    PD_SSAR_ACK_CTRL     = 0x50 / 4,
+    PD_SSAR_ACK_STAT     = 0x54 / 4,
+    PD_PSW_ACK_CTRL0     = 0x80 / 4,
+    PD_PSW_ACK_CTRL1     = 0x84 / 4,
+    PD_PSW_ACK_STAT      = 0x88 / 4,
+    PD_UPI_STAT0         = 0xA0 / 4,
+    PD_UPI_STAT1         = 0xA4 / 4,
+    PD_UPI_STAT2         = 0xA8 / 4,
+    PD_UPI_STAT3         = 0xAC / 4,
+    PD_FSM_STAT          = 0xB0 / 4,
+    PD_FUNC_STAT         = 0xB4 / 4,
+    PD_RSTR_STAT         = 0xB8 / 4,
+    PR_REGS_MAX
+};
+
+enum IMX95SRCMemRegs {
+    MEM_CTRL             = 0x04 / 4,
+    MEM_STAT             = 0x18 / 4,
+    MEM_REGS_MAX
+};
+
+typedef struct IMX95SRCBlock {
+    IMX95SRCState *src;
+    int index;
+} IMX95SRCBlock;
+
+struct IMX95SRCState {
+    /* <private> */
+    SysBusDevice parent_obj;
+
+    /* <public> */
+    MemoryRegion iomem;
+    MemoryRegion gpr_mem;
+    MemoryRegion pd_mem[MAX_DOMAINS];
+    MemoryRegion mem_mem[MAX_MEM];
+    IMX95SRCBlock pd_blk[MAX_DOMAINS];
+    IMX95SRCBlock mem_blk[MAX_MEM];
+
+    uint32_t gp_regs[GEN_REGS_MAX];
+    uint32_t pd_regs[MAX_DOMAINS][PR_REGS_MAX];
+    uint32_t mem_regs[MAX_MEM][MEM_REGS_MAX];
+
+    uint32_t a55_cores;
+    uint32_t a55_platform_obj_n;
+
+    /*
+     * CPU indexes computed on init
+     */
+    int first_a55_idx;
+    int m33_idx;
+    int m7_idx;
+
+    /*
+     * Property set from board init, pointing to BLKCTRL_AON_S addresses
+     * that hold the CPU reset vectors (set beforehand by the SM)
+     */
+    uint64_t *a55_reset_vecs;
+
+    /*
+     * Link array set from board init, pointing to instances of the
+     * HW modules that should be reinitialized on reboot of the
+     * A55 platform.
+     */
+    DeviceState **a55_platform;
+};
+
+#endif /* IMX95_SRC_H */
-- 
2.53.0


