Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ED7606A32C
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=P050R9GU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IU-0001Ku-Fm; Thu, 17 Dec 2026 05:01:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IQ-0001JQ-Pm; Thu, 17 Dec 2026 05:01:10 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IM-0007sn-67; Thu, 17 Dec 2026 05:01:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bNl1JTzZGmX4UwNlcX9CEFFDAqcxORtRtLAGKzIavNvKm8VhAFmZn9nJmGM7iHvc5cXsyDHQSvq7MmbAB7uoVD2NKfQ2i3wvxrSXz99Gko4IhXMwe/ms7czvbBVkXSWXjGaMhNO+SMpLr4AIJSqg1OLs1PmS/VJs6t2yolJB4QuUTmQ5s6cSMg3y056q2kYCi7dpurDEFAbyMoUow0ZlqN90mc/0KTLvJUtQOmEbSD66HUMB3BelH6fZEF+rV1ShpkFcya1D5Z2EoV1um1XcbrwWDEANVavRgoxz5vGVCJs3+AqGqVnc/XSmIgsCOCxIMgHupoheY+qtH/lzF7TCow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+AmwZB+yOQUgjQzJbTlHs9gbD3WJuIt5vzvZEp1FUK8=;
 b=TprhxRjdBht/iyd+vV4zeN7kb+1NW9dBUDLLw2hU8SxNv5WzYnhOIXR2tBxvgoufYSOoIDBp7o9MtTZzs2ccqtSDyRsvxsnZ3Es8kG7yTY3XiYqAi1AIMJzJq4AfTNTKe3Eh02BoihCDZp5InvJVsHj/Vxu2QH0AJ5c1PMBQycamPe6DzFXPSBCprbBSFM5pssCQ2oiaj+xFOVde7RDsl+mKismD8YqqT2nC7tldLbAIdnsP966eLI4EVGRX+hXHnAaOa0NNLK+UPLEaqOAinwW13fSwVH8VNjp6omyOWGUtO+3u3nLBkx+wTk3vVvODv6lEuQsS0EKm4zvSfkmaSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+AmwZB+yOQUgjQzJbTlHs9gbD3WJuIt5vzvZEp1FUK8=;
 b=P050R9GUA0tywJJw4y9NKaLVrwuydOQecnAsxByNOjeJKSQeIYl6LLpyWg76rDkTiUj4tUxpgNJJEw2gtKTGLEsy8h6XYb7EpLuMwjxJWndjza3DNadloCnRG8GeNSG73fhLvk5qP8N0ThvbK6x3foPj/LIW1amnUQZuKT0qdVyfMVMYxViXZE6bK/Wi9yjElHfvpnQNGmwrL0q+VGM3arhVRNK2JNSIlhQsAe1Jn5La1UWptzaWWvS01RY5B4WWkPez8cx0veVn1Pw/rt8nGmc1edK1H3U8Ye/s7NIaATMjO8OMtjr+iREIYm3KHH8V3IELto6MDIxPhxZmbYf6UQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by DUZPR04MB9917.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:54 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:54 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 4/7] hw/misc: Add i.MX MU implementation
Date: Thu, 17 Dec 2026 12:01:12 +0200
Message-ID: <20261217100117.2401617-5-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0308.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::12) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|DUZPR04MB9917:EE_
X-MS-PublicTrafficType: Email
client-request-id: c99f791e-ba5f-42c3-899c-08fb8c67bff4
request-id: 9a39633b-3bb5-4730-6618-08df5c24a3bd
X-MS-Office365-Filtering-Correlation-Id: 9a39633b-3bb5-4730-6618-08df5c24a3bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261021135927099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: G60ECmcDhv9ZUwjZXX2tTmYesNaV2f1n+NYg2a79/+MFfI7g5RVC72ymXAsDIdIQW0roQImeKhBB7uRmaWquxJjBhWKfQ6alOwAgAgC9JwMBNxcCb0DT9xBQL0KUU38/TJWdhOMrkRi+pPfnD1qK9GaOe5Xt6YMDM9gj1PU3kuk9i6ErZ1sD16xY9K+iTp9iVzrJDFl//Z27Yca/M/JOEJV+tUaD7MFBPoS4yrtIi5+73fVpO6NBYBy2XKX5/1gwV2Qtk1TGnZQP3imgzkNVw0VDTUhyEr5wJDc9//FbHFYpuGEPCqUDYvvZY87/+UfAbCsQyIh7CX0RNHppSH19+9q9kU0oqbsPf9rulFUiLEbTHsp2IR9Wp3qEusOiZ2V+HvY7IVJqWlZ5KP4tAUh+g0bLHGdxo6WA5tkNQCplLJQrb1Bf6H45zup86071+TVOzvWsviACbyb0cD2fwc3hMvamwIRdaJ8+bl1vsGgF/9QKRxfsP4JB3mraNZmNdHV5SqqHYoR4bqoU1D0ZWMYQEN2gsle6HcPFRBxc3ENWKZVaeAGpezNBRKitbqStl5m/TbVL7IB8lFflbKCnDU6JTt0pbDU4cg7Hsrbn8MYCQEY1k2Acoi8T1EEr4wyihpjHZhBfIaKU8fxU1cL0AjfPJhYtxxjTFbwCR9I1TbjVri4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261021135927099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XYdYc3qZL1X0bbJmgF+LX8nh97bFUZv5NqcuYF1eissrcic84sjXOCjUQiaq?=
 =?us-ascii?Q?n5sZU6noriRtCudRN3CXO86ccJm8i7dKsopz+goaM9DKAhRme5xpDxoMcKk1?=
 =?us-ascii?Q?ucCTUehGskpQEr+paVe/spXZMWPoK3nnoFEbErMCxuqx8/wQqR1tMW0hvu66?=
 =?us-ascii?Q?fWJQZ1OX/r0FjFjJHlKQxXkd58C9aY8uX1xV5ekzUHdUUqccLuRZAsqsyCMP?=
 =?us-ascii?Q?eyX9eJr6nhxjEaAcLV11wpl9XOJccrVn4DL7/YzgdS8bb1YGSIeQGOkPHlEX?=
 =?us-ascii?Q?D1855z/0zryVotU7pwRMPx6kijJV2CkeTxnaToIzqdZBOPYu5e2d48A7ZpaN?=
 =?us-ascii?Q?vfB1BMPbfeVuBrK+iZh8UVQUnT5fptpxpOlpXmJzqz2q5MMe8OJcRsoAYXHQ?=
 =?us-ascii?Q?NJANvdP6cg4fLzOdFDyoKsiNyiBWlODUMh7reF7XEOFzNMUA/btGh8kCe8vw?=
 =?us-ascii?Q?LuWbaQ1E/nUtnnCC4bQgvX73xuY12ZUQHBavLNLuAk/OD5He+uM4dz4svgZw?=
 =?us-ascii?Q?1a1lkBpzTOsgfBx9Tn62kQwCLrpSjZuO2UQaQiWUoejRk8pSn8yyjIlEaspH?=
 =?us-ascii?Q?2tEwMqneKEKpzxUwJK2ABvwA6R11sf/gDCGKerr6tDHXi7nKQuHaY5NzbbOE?=
 =?us-ascii?Q?lBEzj2RUGJoJq1PEKCen7tibxoTm/WW30UDbJI0d9lZhW+jyPYuRUqVvRJGM?=
 =?us-ascii?Q?0LSEb3SV/Mm9Z2ySuCLzUxhKDoY3PT8gE6qKo/f8/A9aNqGVsDytE2Kp95yt?=
 =?us-ascii?Q?Osn8H6t7dapY4Mt/QknqhNWEfsViC38dnR3OOulpE0BPIhAK/hxQoC764obP?=
 =?us-ascii?Q?0l4TH/DS66i2Mpdm5/JLIj2BrNtd6XcNUXDrnOCE5mW+OLfuH17s+/wjVJPO?=
 =?us-ascii?Q?30tfKRM0iFcLNMmeZzOh9JuSRbUjd1ZqyJDKLCFcOrbrz+YDIZp9RvXJiOra?=
 =?us-ascii?Q?bUhH0CfHS78up+AYj3J66I1XuwSKqckwSQEFotkfjuFtfEY2Zlu4ZIkUxAqq?=
 =?us-ascii?Q?X/vbSUw+B2R6Q8rEYkdSvz192LIbJTECCZI2eMtGlExYCwY1ibBJ4hsKzGtr?=
 =?us-ascii?Q?PdYSjML3oW5SnVwO3WSuUmd65YLkMxwbIlZbAMv3mliUy8OgZJl/LulQeyU6?=
 =?us-ascii?Q?umctda8rMry9/dOgLvEgVI8lx/0UP52LsbvIluMiHLyh7b9RCBaOPRhSFQ+r?=
 =?us-ascii?Q?lPMwOBepT8LoJzIzILav6oKnkpDNrvEEDN9z/6987cBMPmOGtLCP8LbDe+QA?=
 =?us-ascii?Q?UqiEYpxrx1dG4/kwkHsIYqrcz9DSRmZXaEauwMYNaOvhqKPTUoUUynFxFvjS?=
 =?us-ascii?Q?4YTW4OGJyZAqxKRtqxqVKDr9OV2NVdRLTStDc08nwrstlkduCFDHP1K5eG0w?=
 =?us-ascii?Q?RukLQw1/uM4oXVf7D5mjJ9H+c2e+e/ZzGhV7V2y8g/Rv6tjGO8669XhvTjRk?=
 =?us-ascii?Q?7lmy4Hbi1BBs1yThULcLRTEIJseM3346UJ02zNtAyBQLmUDwoBgIFSa2joR/?=
 =?us-ascii?Q?xI6FOiW3bTSnYFH1hXizDCEBTDRGV134zhtX6bPAzfvH0ETaxCPNGaPjVRag?=
 =?us-ascii?Q?ViEBv+9QeS5tY5n/ou/F3Q0EnfM96TZZItMzCSkkIdZVC43MJcsNSnWWzP6F?=
 =?us-ascii?Q?A7oX0SHe5PIl0+hcJZLOScijM07a8lgDDwOV502nwVqdqXzCU1BmEWr28sln?=
 =?us-ascii?Q?wgzI6jAIzvsXBKqytVKosToQFrqmFl4aEB61v0E2ohuAjiVo75YDOjNtUjOA?=
 =?us-ascii?Q?ZEn/9Ywabg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a39633b-3bb5-4730-6618-08df5c24a3bd
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:54.6494 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z/YBFUJ9ZkVtZgS8rUegbB4wVix4Y8Hd8vYCO4ntvTmDf58lyfUAGcXnU00gbFnP86EVB6qTG06h5C5Ch/8jVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9917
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

The Messaging Unit enables communication between cores on
i.MX platforms, usually to serve the SCMI protocol. It has
2 sides, each exposed to a different core (for example, an M33
and an A55 core). The communication itself is done via 1K of
shared memory, receiver/transmitter registers and optional
triggering of interrupts.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/misc/Kconfig          |   3 +
 hw/misc/imx_mu.c         | 458 +++++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build      |   1 +
 hw/misc/trace-events     |   8 +
 include/hw/misc/imx_mu.h |  99 +++++++++
 5 files changed, 569 insertions(+)
 create mode 100644 hw/misc/imx_mu.c
 create mode 100644 include/hw/misc/imx_mu.h

diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
index 9fed7c6ba4..7f89529260 100644
--- a/hw/misc/Kconfig
+++ b/hw/misc/Kconfig
@@ -95,6 +95,9 @@ config IMX_CCM
 config IMX_RNG
     bool
 
+config IMX_MU
+    bool
+
 config FSL_IMX25_CCM
     bool
     select IMX_CCM
diff --git a/hw/misc/imx_mu.c b/hw/misc/imx_mu.c
new file mode 100644
index 0000000000..f6d762e08e
--- /dev/null
+++ b/hw/misc/imx_mu.c
@@ -0,0 +1,458 @@
+/*
+ * i.MX Messaging Unit (Mailbox)
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "hw/misc/imx_mu.h"
+#include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/qdev-properties-system.h"
+#include "target/arm/arm-powerctl.h"
+#include "migration/vmstate.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "qemu/bswap.h"
+#include "qemu/fifo32.h"
+#include "trace.h"
+
+#define GET_OTHER_SIDE(curr_side) (IMX_MU_N_SIDES - curr_side - 1)
+
+struct scmi_shared_mem {
+    uint32_t reserved;
+#define CHAN_FREE BIT(0)
+#define CHAN_BUSY (0)
+    uint32_t channel_status;
+    uint32_t reserved_2[2];
+    uint32_t flags;
+    uint32_t length;
+    uint32_t msg_header;
+    uint32_t msg_payload[SHMEM_PAYLOAD_BYTES / 4];
+};
+
+static const VMStateDescription vmstate_imx_mu_regs = {
+    .name = TYPE_IMX_MU "/regs",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(VER, struct mu_regs),
+        VMSTATE_UINT32(PAR, struct mu_regs),
+        VMSTATE_UINT32(CCR0, struct mu_regs),
+        VMSTATE_UINT32(CIER0, struct mu_regs),
+        VMSTATE_UINT32(CSSR0, struct mu_regs),
+        VMSTATE_UINT32(CSR0, struct mu_regs),
+        VMSTATE_UINT32(FCR, struct mu_regs),
+        VMSTATE_UINT32(FSR, struct mu_regs),
+        VMSTATE_UINT32_ARRAY(xTR, struct mu_regs, IMX_MU_xTR_MAX),
+        VMSTATE_UINT32_ARRAY(xRR, struct mu_regs, IMX_MU_xRR_MAX),
+        VMSTATE_UINT32_ARRAY(xSR, struct mu_regs, IMX_MU_xSR_MAX),
+        VMSTATE_UINT32_ARRAY(xCR, struct mu_regs, IMX_MU_xCR_MAX),
+        VMSTATE_UINT32(xBUF, struct mu_regs),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static const VMStateDescription vmstate_imx_mu = {
+    .name = TYPE_IMX_MU,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_STRUCT_ARRAY(regs, IMXMUState, IMX_MU_N_SIDES, 1,
+                             vmstate_imx_mu_regs, struct mu_regs),
+        VMSTATE_UINT8_ARRAY(byte_shmem, IMXMUState, SHMEM_BYTES),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static void generate_irq(IMXMUState *s, enum imx_mu_side side)
+{
+    enum imx_mu_side other_side = GET_OTHER_SIDE(side);
+
+    /* Keep only the enabled irqs for this side */
+    s->regs[other_side].xCR[IMX_MU_GCR] &= s->regs[side].xCR[IMX_MU_GIER];
+    s->regs[side].xSR[IMX_MU_RSR] &= s->regs[side].xCR[IMX_MU_RCR];
+    s->regs[side].xSR[IMX_MU_TSR] &= s->regs[side].xCR[IMX_MU_TCR];
+
+    /* Mark the pending interrupts */
+    s->regs[side].xSR[IMX_MU_GSR] = s->regs[other_side].xCR[IMX_MU_GCR];
+
+    /* No irqs pending */
+    if (!s->regs[side].xSR[IMX_MU_GSR] &&
+        !(s->regs[side].xSR[IMX_MU_RSR] & IMX_MU_RSR_RFn) &&
+        !(s->regs[side].xSR[IMX_MU_TSR] & IMX_MU_TSR_TEn) &&
+        !(s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
+        return;
+    }
+
+    trace_imx_mu_irq_raise(side ? "B" : "A");
+    qemu_set_irq(s->irq[side], 1);
+}
+
+static void lower_irq(IMXMUState *s, enum imx_mu_side side)
+{
+    enum imx_mu_side other_side = GET_OTHER_SIDE(side);
+
+    /* Clear interrupt request from the other side */
+    s->regs[other_side].xCR[IMX_MU_GCR] &= ~(s->regs[side].xSR[IMX_MU_GSR]);
+
+    /* GSR mirrors the other side's GCR */
+    s->regs[side].xSR[IMX_MU_GSR] = s->regs[other_side].xCR[IMX_MU_GCR];
+
+    /* There are still irqs pending on this side */
+    if (s->regs[side].xSR[IMX_MU_GSR] ||
+        s->regs[side].xSR[IMX_MU_RSR] ||
+        s->regs[side].xSR[IMX_MU_TSR] ||
+        (s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
+        return;
+    }
+
+    trace_imx_mu_irq_lower(side ? "B" : "A");
+    qemu_set_irq(s->irq[side], 0);
+}
+
+static void imx_mu_regs_reset_side(IMXMUState *s, enum imx_mu_side side)
+{
+    int i;
+
+    s->regs[side].VER = 0x0309000F;
+    s->regs[side].PAR = 0x03040404;
+
+    for (i = 0; i < IMX_MU_xTR_MAX; i++) {
+        s->regs[side].xTR[i] = 0x0;
+    }
+
+    for (i = 0; i < IMX_MU_xRR_MAX; i++) {
+        s->regs[side].xRR[i] = 0x0;
+    }
+
+    s->regs[side].xSR[IMX_MU_SR] = 0x0;
+    s->regs[side].CCR0 = 0x14;
+    s->regs[side].CIER0 = 0x0;
+    s->regs[side].CSSR0 = 0x0;
+    s->regs[side].CSR0 = 0x0;
+    s->regs[side].xSR[IMX_MU_GSR] = 0x0;
+    s->regs[side].xSR[IMX_MU_TSR] = 0xF;
+    s->regs[side].xSR[IMX_MU_RSR] = 0x0;
+    s->regs[side].xCR[IMX_MU_CR] = 0x0;
+    s->regs[side].xCR[IMX_MU_GIER] = 0x0;
+    s->regs[side].xCR[IMX_MU_GCR] = 0x0;
+    s->regs[side].xCR[IMX_MU_TCR] = 0x0;
+    s->regs[side].xCR[IMX_MU_RCR] = 0x0;
+}
+
+static void imx_mu_regs_reset(IMXMUState *s)
+{
+    int i;
+
+    for (i = IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
+        imx_mu_regs_reset_side(s, i);
+    }
+
+    memset(s->byte_shmem, 0x0, sizeof(s->byte_shmem));
+}
+
+static void imx_mu_reset(IMXMUState *s)
+{
+    imx_mu_regs_reset(s);
+
+    ((struct scmi_shared_mem *)s->byte_shmem)->channel_status = CHAN_FREE;
+}
+
+static void imx_mu_reset_hold(Object *obj, ResetType type)
+{
+    IMXMUState *s = IMX_MU(obj);
+
+    imx_mu_reset(s);
+}
+
+static uint32_t *imx_mu_reg_ptr(IMXMUState *s, hwaddr offset,
+                                enum imx_mu_side side, bool is_write)
+{
+    struct mu_regs *r = &s->regs[side];
+
+    /* Read/write registers */
+    switch (offset) {
+    case 0x8:
+        return &r->xCR[IMX_MU_CR];
+    case 0xC:
+        return &r->xSR[IMX_MU_SR];
+    case 0x10:
+        return &r->CCR0;
+    case 0x14:
+        return &r->CIER0;
+    case 0x18:
+        return &r->CSSR0;
+    case 0x100:
+        return &r->FCR;
+    case 0x110:
+        return &r->xCR[IMX_MU_GIER];
+    case 0x114:
+        return &r->xCR[IMX_MU_GCR];
+    case 0x118:
+        return &r->xSR[IMX_MU_GSR];
+    case 0x120:
+        return &r->xCR[IMX_MU_TCR];
+    case 0x128:
+        return &r->xCR[IMX_MU_RCR];
+    case 0x200 ... 0x20C:
+        return &r->xTR[(offset - 0x200) >> 2];
+    case 0x8000:
+        return &r->xBUF;
+    }
+
+    if (is_write) {
+        return NULL;
+    }
+
+    /* Read-only registers */
+    switch (offset) {
+    case 0x0:
+        return &r->VER;
+    case 0x4:
+        return &r->PAR;
+    case 0x1C:
+        return &r->CSR0;
+    case 0x104:
+        return &r->FSR;
+    case 0x124:
+        return &r->xSR[IMX_MU_TSR];
+    case 0x12C:
+        return &r->xSR[IMX_MU_RSR];
+    case 0x280 ... 0x28C:
+        return &r->xRR[(offset - 0x280) >> 2];
+    default:
+        return NULL;
+    }
+}
+
+static uint64_t imx_mu_reg_read_common(void *opaque, hwaddr offset,
+                                       unsigned size, enum imx_mu_side side)
+{
+    IMXMUState *s = (IMXMUState *)opaque;
+    enum imx_mu_side other_side = GET_OTHER_SIDE(side);
+    uint64_t value = 0;
+    const uint32_t *ptr;
+
+    ptr = imx_mu_reg_ptr(s, offset, side, false);
+
+    if (ptr) {
+        value = *ptr;
+    }
+
+    /* RRn registers */
+    if ((offset & 0xfff0) == 0x280) {
+        uint8_t idx = (offset & 0xf) >> 2;
+
+        s->regs[other_side].xSR[IMX_MU_TSR] |= BIT(idx);
+        s->regs[side].xSR[IMX_MU_RSR] &= ~BIT(idx);
+        generate_irq(s, other_side);
+    }
+
+    trace_imx_mu_reg_read(side ? "B" : "A", offset, value);
+
+    return value;
+}
+
+static void imx_mu_reg_write_common(void *opaque, hwaddr offset,
+                                    uint64_t value, unsigned size,
+                                    enum imx_mu_side side)
+{
+    IMXMUState *s = (IMXMUState *)opaque;
+    enum imx_mu_side other_side = GET_OTHER_SIDE(side);
+    uint32_t *ptr;
+
+    trace_imx_mu_reg_write(side ? "B" : "A", offset, value);
+
+    ptr = imx_mu_reg_ptr(s, offset, side, true);
+
+    if (!ptr) {
+        return;
+    }
+
+    *ptr = value & UINT32_MAX;
+
+    s->regs[other_side].FSR = s->regs[side].FCR;
+
+    /* Check for reset */
+    if (s->regs[side].xCR[IMX_MU_CR] & IMX_MU_CR_MUR) {
+        imx_mu_reset(s);
+        return;
+    }
+
+    /* TRn registers */
+    if ((offset & 0xff00) == 0x200) {
+        uint8_t idx = (offset & 0xf) >> 2;
+        s->regs[other_side].xRR[idx] = s->regs[side].xTR[idx];
+
+        s->regs[side].xSR[IMX_MU_TSR] &= ~BIT(idx);
+        s->regs[other_side].xSR[IMX_MU_RSR] |= BIT(idx);
+        generate_irq(s, other_side);
+        return;
+    }
+
+    /* Setting GIPn clears the interrupt */
+    if (s->regs[side].xSR[IMX_MU_GSR] & IMX_MU_GSR_GIRn) {
+        lower_irq(s, side);
+        return;
+    }
+
+    /* Raise interrupt */
+    if (s->regs[side].xCR[IMX_MU_GCR] & IMX_MU_GCR_GIRn) {
+        generate_irq(s, other_side);
+        return;
+    }
+
+    /* Clear NMI on current side */
+    if (s->regs[side].CSSR0 & IMX_MU_CSSR0_NMIC) {
+        s->regs[other_side].CCR0 &= ~IMX_MU_CCR0_NMI;
+        s->regs[side].CSSR0 &= ~IMX_MU_CSSR0_NMIC;
+        lower_irq(s, side);
+        return;
+    }
+
+    /* Issue NMI to other side */
+    if (s->regs[side].CCR0 & IMX_MU_CCR0_NMI) {
+        generate_irq(s, other_side);
+        return;
+    }
+}
+
+
+static uint64_t imx_mu_a_reg_read(void *opaque, hwaddr offset,
+                                  unsigned size)
+{
+    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_A);
+}
+
+static uint64_t imx_mu_b_reg_read(void *opaque, hwaddr offset,
+                                  unsigned size)
+{
+    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_B);
+}
+
+static void imx_mu_a_reg_write(void *opaque, hwaddr offset,
+                               uint64_t value, unsigned size)
+{
+    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_A);
+}
+
+static void imx_mu_b_reg_write(void *opaque, hwaddr offset,
+                               uint64_t value, unsigned size)
+{
+    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_B);
+}
+
+static uint64_t imx_mu_shmem_read(void *opaque, hwaddr offset,
+                                  unsigned size)
+{
+    IMXMUState *s = (IMXMUState *)opaque;
+    uint64_t value = ldn_le_p(&s->byte_shmem[offset], size);
+
+    trace_imx_mu_shmem_read(offset, value);
+
+    return value;
+}
+
+static void imx_mu_shmem_write(void *opaque, hwaddr offset,
+                               uint64_t value, unsigned size)
+{
+    IMXMUState *s = (IMXMUState *)opaque;
+    trace_imx_mu_shmem_write(offset, value);
+
+    stn_le_p(&s->byte_shmem[offset], size, value);
+}
+
+#define IMX_MU_REG_ACCESS          \
+    .valid = {                     \
+        .min_access_size = 4,      \
+        .max_access_size = 4,      \
+        .unaligned = false,        \
+    },                             \
+    .impl = {                      \
+        .min_access_size = 4,      \
+        .max_access_size = 4,      \
+    }
+
+static const struct MemoryRegionOps imx_mu_ops[] = {
+    {
+        .read = imx_mu_a_reg_read,
+        .write = imx_mu_a_reg_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        IMX_MU_REG_ACCESS,
+    },
+    {
+        .read = imx_mu_b_reg_read,
+        .write = imx_mu_b_reg_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        IMX_MU_REG_ACCESS,
+    },
+    {
+        .read = imx_mu_shmem_read,
+        .write = imx_mu_shmem_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+        .valid = {
+            .min_access_size = 1,
+            .max_access_size = 8,
+            .unaligned = false,
+        },
+        .impl = {
+            .min_access_size = 1,
+            .max_access_size = 8,
+        },
+    },
+};
+
+static void imx_mu_init(Object *obj)
+{
+    SysBusDevice *sbd = SYS_BUS_DEVICE(obj);
+    IMXMUState *s = IMX_MU(obj);
+    int i;
+
+    for (i = IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
+        memory_region_init(&s->iomem[i], obj, TYPE_IMX_MU, 0x1400);
+        memory_region_init_io(&s->reg_mem[i], obj, &imx_mu_ops[i], s,
+                              TYPE_IMX_MU, 0x1000);
+        memory_region_init_io(&s->shmem[i], obj, &imx_mu_ops[2], s,
+                              TYPE_IMX_MU, 0x400);
+
+        memory_region_add_subregion(&s->iomem[i], 0x0, &s->reg_mem[i]);
+        memory_region_add_subregion(&s->iomem[i], 0x1000, &s->shmem[i]);
+        sysbus_init_mmio(sbd, &s->iomem[i]);
+    }
+
+    /* Setup irqs for both MU sides */
+    for (i = IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
+        sysbus_init_irq(sbd, &s->irq[i]);
+    }
+}
+
+static void imx_mu_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->vmsd = &vmstate_imx_mu;
+    rc->phases.hold = imx_mu_reset_hold;
+    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
+    dc->desc = "i.MX series Messaging Unit";
+}
+
+static const TypeInfo imx_mu_info = {
+    .name           = TYPE_IMX_MU,
+    .parent         = TYPE_SYS_BUS_DEVICE,
+    .instance_size  = sizeof(IMXMUState),
+    .instance_init  = imx_mu_init,
+    .class_init     = imx_mu_class_init,
+};
+
+static void imx_mu_register_types(void)
+{
+    type_register_static(&imx_mu_info);
+}
+
+type_init(imx_mu_register_types)
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index f2dd6e8f4a..6e4061ff9b 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -77,6 +77,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_analog.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'))
 system_ss.add(when: 'CONFIG_FSL_IMX95_SRC', if_true: files('imx95_src.c'))
 system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
+system_ss.add(when: 'CONFIG_IMX_MU', if_true: files('imx_mu.c'))
 system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
 system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.c'))
 system_ss.add(when: 'CONFIG_MAX78000_GCR', if_true: files('max78000_gcr.c'))
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index b95e119d81..1d843d143f 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -320,6 +320,14 @@ imx95_src_mem_write(int mem, uint64_t offset, uint32_t value) "mem %d reg 0x%"PR
 imx95_src_pwr_dom(int pd, const char *pwr) "Power Domain %d, %s"
 imx95_src_pwr_cpu(int cpu, const char *pwr, uint64_t addr) "CPU %d, %s (addr 0x%"PRIx64")"
 
+# imx_mu.c
+imx_mu_reg_read(const char *side, uint64_t offset, uint32_t value) "side %s offset: 0x%"PRIx64" value 0x%"PRIx32
+imx_mu_reg_write(const char *side, uint64_t offset, uint64_t value) "side %s offset: 0x%"PRIx64" value 0x%"PRIx64
+imx_mu_shmem_read(uint64_t offset, uint32_t value) "offset: 0x%"PRIx64" value 0x%"PRIx32
+imx_mu_shmem_write(uint64_t offset, uint64_t value) "offset: 0x%"PRIx64" value 0x%"PRIx64
+imx_mu_irq_raise(const char *side) "Raising irq on side %s"
+imx_mu_irq_lower(const char *side) "Lowering irq on side %s"
+
 # iotkit-sysinfo.c
 iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
 iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoTKit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
diff --git a/include/hw/misc/imx_mu.h b/include/hw/misc/imx_mu.h
new file mode 100644
index 0000000000..0286e3b925
--- /dev/null
+++ b/include/hw/misc/imx_mu.h
@@ -0,0 +1,99 @@
+/*
+ * i.MX Messaging Unit (Mailbox)
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX_MU_H
+#define IMX_MU_H
+
+#include "hw/core/sysbus.h"
+#include "chardev/char-fe.h"
+#include "qom/object.h"
+#include "qemu/fifo32.h"
+
+#define TYPE_IMX_MU "imx.mu"
+OBJECT_DECLARE_SIMPLE_TYPE(IMXMUState, IMX_MU)
+
+#define SHMEM_BYTES            (0x400)
+#define SHMEM_PAYLOAD_BYTES    (0x400 - 7 * 4)
+#define IMX_MU_xTR_MAX (4)
+#define IMX_MU_xRR_MAX (4)
+
+#define IMX_MU_CCR0_NMI BIT(0)
+#define IMX_MU_CSSR0_NMIC BIT(0)
+
+#define IMX_MU_CR_MUR   BIT(0)
+#define IMX_MU_CR_MURIE BIT(1)
+
+#define IMX_MU_SR_MURS  BIT(0)
+
+#define IMX_MU_GCR_GIRn (0xf)
+#define IMX_MU_GSR_GIRn (0xf)
+
+#define IMX_MU_TSR_TEn  (0xf)
+#define IMX_MU_RSR_RFn  (0xf)
+
+enum imx_mu_xcr {
+    IMX_MU_CR,
+    IMX_MU_GIER,
+    IMX_MU_GCR,
+    IMX_MU_TCR,
+    IMX_MU_RCR,
+    IMX_MU_xCR_MAX
+};
+
+enum imx_mu_xsr {
+    IMX_MU_SR,
+    IMX_MU_GSR,
+    IMX_MU_TSR,
+    IMX_MU_RSR,
+    IMX_MU_xSR_MAX
+};
+
+enum imx_mu_side {
+    IMX_MU_SIDE_A,
+    IMX_MU_SIDE_B,
+    IMX_MU_N_SIDES
+};
+
+struct IMXMUState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+
+    /*< public >*/
+
+    /* Container memory */
+    MemoryRegion iomem[IMX_MU_N_SIDES];
+
+    MemoryRegion reg_mem[IMX_MU_N_SIDES];
+
+    /* 0x1000 shared between MUA and MUB */
+    MemoryRegion shmem[IMX_MU_N_SIDES];
+
+    struct mu_regs {
+        uint32_t VER;
+        uint32_t PAR;
+        uint32_t CCR0;
+        uint32_t CIER0;
+        uint32_t CSSR0;
+        uint32_t CSR0;
+        uint32_t FCR;
+        uint32_t FSR;
+        uint32_t xTR[IMX_MU_xTR_MAX];
+        uint32_t xRR[IMX_MU_xRR_MAX];
+        uint32_t xSR[IMX_MU_xSR_MAX];
+        uint32_t xCR[IMX_MU_xCR_MAX];
+        uint32_t xBUF;
+    } regs[IMX_MU_N_SIDES];
+
+    uint8_t byte_shmem[SHMEM_BYTES];
+
+    qemu_irq irq[IMX_MU_N_SIDES];
+};
+
+#endif
-- 
2.53.0


