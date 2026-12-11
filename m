Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7503606A684
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kyaZgFje
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKp-0004we-7t; Fri, 11 Dec 2026 02:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKP-0004qU-Pg; Fri, 11 Dec 2026 02:46:07 -0500
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKM-0007UE-MO; Fri, 11 Dec 2026 02:46:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jt6kpfe9IPVo2eQaeqC1VEIBzPdiMuVikgMXyDxBk4VCgBvx3NNtPzsLUFBEbPxo+upHJcmExX7qZMXfs15AdnRWes0TH635Dgq1ULJULBQ+EW8QwWncj2Uo2+KtHitKx2YJM2p9QLb/M6nxs/rj8SvJFTtr1ebV3VzLhyZcoJM6+nnje+A1gEyVA0WjsNLZewRyU7Gvj3W1hemlA5uyf8sfkUeqWJbO0fSwdXRhcRzs/pK+TweMN33FfGGFi4CHyOU7waG1UwOfYp9E0C8DqiC/C4SsUUP9faefhaVBTqMsuCZG7QUP8c69gxWZ8fy+1qb2Jrff5P3Hc0MleoD7ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34VQDoxEJRYTUGZex1ZPMn9EP5bpmL1/ehlEEletAmQ=;
 b=JLTqOBfSroao/cws10VECHxI6LP8p7aH8WeAWrDsnIX7kY+OETfZep3G3uyqt4ccoF1CgJtE8W7DeqITONaahhWy7+5j4xGED3PeN8yGjh233W1sFjsX/R1iqAm+UyS3hePjpbt140zh9Xzjo5GHyfv5VrCJqpeM7Wpo+jmhuJOdninHoObZ8W8A5HWyT22rVsug8NEEEL03oRPUc9VKPRaGhzCns2egDqi8GKkEQHBEgkZYA0ssOU6clQd/pa3c3rR5Tgklm7Euj4XgRsMw3F7rrXqRqLaP/S0tr5DHiOLO27170rz4GMvseyfEG07GTK5yKu70OY5KXtAD8J2vPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34VQDoxEJRYTUGZex1ZPMn9EP5bpmL1/ehlEEletAmQ=;
 b=kyaZgFjeTc8pf0mRIJRbxcjzwmBAq+uLH3cWhwJQ0cGjXmyGL4jLCDoMnq1I28qSRN0iClQPbEgcPvspSV/rfrikAifIqWDTyS80gHK/lkKb7d1xl0CPCsBDsz0BexsZFAujElV8k/DrrT/kspOrl7AgUk/EXnlvx2JcRFWQF+s+bS+v2Z8M7HAozUOKBurkm9piWKwqbnWtJpgu7mUogFHzxjm1U/vYNd69Xhjsjmo1sqbOKNmccoXHYxH7MZ4l0HJyaXSOVEz4uo3+BIZ0YOFOXubWNBt6iDIHFC/UDR42ArAH1iwq8Y7PzxF65OTvgbDl9WQBcxQjf3Y0Mfh5Iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by BR0PR04MB494131.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:45:58 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:45:58 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 4/9] hw/misc: Add i.MX MU implementation
Date: Fri, 11 Dec 2026 09:46:32 +0200
Message-ID: <20261211074640.1458998-5-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM5PR03CA0036.eurprd03.prod.outlook.com
 (2603:10a6:206:15::37) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|BR0PR04MB494131:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5839670e-e7f7-4524-8d42-8f58803fdb8c
request-id: 73b34f1d-fe17-43ef-556b-08df575acb8c
X-MS-Office365-Filtering-Correlation-Id: 73b34f1d-fe17-43ef-556b-08df575acb8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|23010399003|366016|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|10067099003|261021135927099003|260925021311599003|260925021911599003|261028144727099003|261022075727099003|261026140227099003|260925022911599003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: +rXdwYf7OoaE8d7RzCT0J4a7pYExpdPdGsvOKZDBK70cE91nk0+9DjXfi8ggGBdWnMQ794IgAd3ZCg694VSuyssmbInJ2lKcTBfnlaWKrMOt021ZWZpiN0WydkmvayhadZlEg1fvHuysL9aYXY8HHw/LCoIjjhvcgCPIrojmK/ie7xF034GBwP++M4PfNG1cAMJUXlAwfB7fLiuSj5U55hKtW4YyR4xQnPaQqkvDc+g4OQH86LSRxA9tGOTWOxL4KUdKbenGnyClOH1afwcE5c6ujeDcD8DBI2l0jSZRDYcBLiCwwzzt2Bbdz6zp7QWJ2pH/gPp3irtFEAC97eObmi2A0KDDYOnAOalnXaS87jgx1negsQXgL/JvVOfnLdr8IeqtVr7ZxRo7Mu6kvxhLDz98jixX9J9YBWukgicdtEeZqEGj8lwpf/BKzhvI5s/7ZMW+WRiMKoFma1oUb2Q4l1txiUqaH7Pd2IUjCXopqspMTy1eP5Ud9kU7KRm4LNG5DfI6OZQDvPrDCVkdATwQRXw6EYSevsf5cRTOqrWp/Q/P/bpdf0uDtwp07rFEk8ZuMOGBYprikU/tra8SnV6Bz8BexFCwQbD9JY/Cm+QC6avvHLrzVLKvAe3MT6UEdDPl1Sk6MtLk0NzzEv7ZfyJAjgA+WlG9FChR9jTIa1eGX9s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261021135927099003)(260925021311599003)(260925021911599003)(261028144727099003)(261022075727099003)(261026140227099003)(260925022911599003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2051DbtBf7VbStR6kXQyo60fli43ws7cxhfrpBsVIV0/HGV4ycevolWv1/cD?=
 =?us-ascii?Q?NFIqTtbRAcPiU3hBegbgte1yk0EQg6aoJs7LOjp1FPPnVuxAyp5y/EQTHksv?=
 =?us-ascii?Q?4esFtXZIMNRIGxIvemTpk3miVd+IuxCqHrMPuNWsz65XveJ931yQzCIs7vVi?=
 =?us-ascii?Q?zPCvx0AXvq7HUuRInsPphn4hWAH92I8YgadxkqtKdpV4i3/81ljmdkjGOzul?=
 =?us-ascii?Q?UFaUyqq1jC1oIWTVCciwzr7z/CW0CoYjc/sMDMVOZWFa7FAm6kg3JcwNR/Av?=
 =?us-ascii?Q?h4P4WuHrkjnwX4E0q42x9MNzpc+wa9V4Um78re4BF2WbvWuVR87yuFdhsFep?=
 =?us-ascii?Q?x8XIgJZHbSq5zlLd2IDBDwnSEPIFIflef4NxhtjangD6f33rLvb7/KFHhYP5?=
 =?us-ascii?Q?jc4Qt+j7kAkXM2NZwhANMJk5PVTAwFSneaA91Ea2wx+rp1CLFHZDM+9wpYtd?=
 =?us-ascii?Q?WzvKsyt6p9TLJXciX6l7ZYSEQ5HE6HdI1gEgnxjep3b6mKQ92AyuK0kUV4xl?=
 =?us-ascii?Q?gdgzVdPFP13YOAmi79jGIBc0r3chJj9r/k8ZYEabvwY5cvIlVRCvBkqrfNTE?=
 =?us-ascii?Q?jUwGyndmSW8kRVcPuVk/iOOMXOAAJH5J72hfGgHY1KsWzvRB6vEq2phNxugE?=
 =?us-ascii?Q?KsO0JY2DQlslCxN4mN0FOhgF3t4epHVxLE45OWVB/ipMOX+j5g1J80Mvhsda?=
 =?us-ascii?Q?i2NqnqtEHAzac5pw8kiUgsG+ZqpPCc5CEAseR/U2FFovDud9d68lcNcpdu3u?=
 =?us-ascii?Q?rXuU+JCEoDjwaqpYu0RzobshZc2l9QUhPhyzNCIT9YW1MlIXOM+AryXzZXpv?=
 =?us-ascii?Q?jt+7iQv1Vp69V6hql8J6/Xl1FGgrDWeOxRCc88pCPso0v5+Is/plej/dSUGl?=
 =?us-ascii?Q?7z3yTe9WTLKPuSLVS1TjIHZnkYqjKZrQ3oHAjGfMoHei6qYFT1IluP1pp1LI?=
 =?us-ascii?Q?jSJf2eWX+XbrjCPiQRI8AaXf1WSJWuq54AuOrRrlqpVSEjajqWZR2+7rQAue?=
 =?us-ascii?Q?FUyaGRVK4qosF4t554sLhsstMAjoaZ9zPy0r3nVJFPlPiqbMwRzhgRHDHDgh?=
 =?us-ascii?Q?iJ7ZhUAvX7EYRJ4iXoWbDhervXe9yI60s3IYsJJT2VfT4xdNarSrnKP0muZ9?=
 =?us-ascii?Q?9fbb/a8hGaIaAAIFO7L7NTAbC8glyH1OMoRnpYKdOYeojmFQEfsPUDq7Z0aQ?=
 =?us-ascii?Q?XFkISUALFAo7nS8ypNvvgDtYuu2e/EgifAnZkB4OrkAgqnIVUZMWOIZJwe8k?=
 =?us-ascii?Q?AnS8trA6e0rreYZtrAW1CZm8Ae5dZNtozbRegV4ZLpJozvlDkTvz7aRhQ/IY?=
 =?us-ascii?Q?F5PVBqfSQlM7l8J7U7E9BVIyFBkLX7+EB5Go7AMfNJxK1/QuE09jWwIZsgGq?=
 =?us-ascii?Q?He30XzYCHtRIgJUdxGoFWk5U6+Lgj4STGl1CYRqFg9Ub3esw40ay2Qj6/JPe?=
 =?us-ascii?Q?lbRKHvkD3XyxP6j62Q+Q90kDCnyHilYqOaAtaD+M1eBWghtdejzRIBc021i4?=
 =?us-ascii?Q?JdoH1DZC7mEZC2e0TyG3GrZBAOlTc+3bgnWVNu32CM3v+54z/D1gAFJSZ8AC?=
 =?us-ascii?Q?D48zbxdqpf8UeaU0po9vOyqcWhJV3M6TUZuyAzXfM7iBv27CKp6FbU0Rh+95?=
 =?us-ascii?Q?n6NfgON5EJuYZNHFIPcKgR2n68ei8k5jDN7cN5GN0TTXHD7PYYAr0IFjdBgB?=
 =?us-ascii?Q?s7Y72jIcafCHD3Fpd7O+FyuoJQtMD4tYwPfpmTgzqwZ8VluNbcrM0WpIUH4O?=
 =?us-ascii?Q?uSaHxUSzyg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73b34f1d-fe17-43ef-556b-08df575acb8c
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:45:58.4486 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pDo1rpJSgl6ssgGNvSzIEgQWw7LAxRM4s/fc/4UkVdgsFr9zdZ9cIrMwW3bVj6LtezHS6Uf0WctaDLJqcO2DXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB494131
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
 hw/misc/imx_mu.c         | 404 +++++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build      |   1 +
 hw/misc/trace-events     |   8 +
 include/hw/misc/imx_mu.h |  99 ++++++++++
 5 files changed, 515 insertions(+)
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
index 0000000000..e7630dfdcd
--- /dev/null
+++ b/hw/misc/imx_mu.c
@@ -0,0 +1,404 @@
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
+#include "qemu/fifo32.h"
+#include "trace.h"
+
+#define MU_REG_N_BYTES (4)
+#define MU_REG(addr, reg_name, side) \
+        [addr / MU_REG_N_BYTES] = &s->regs[side].reg_name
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
+static const VMStateDescription vmstate_imx_mu = {
+    .name = TYPE_IMX_MU,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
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
+static void imx_mu_reset_at_boot(DeviceState *dev)
+{
+    IMXMUState *s = IMX_MU(dev);
+
+    imx_mu_reset(s);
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
+    const uint32_t * const imx95_mu_offset_map[] = {
+        MU_REG(0x0,    VER, side),
+        MU_REG(0x4,    PAR, side),
+        MU_REG(0x8,    xCR[IMX_MU_CR], side),
+        MU_REG(0xC,    xSR[IMX_MU_SR], side),
+        MU_REG(0x10,   CCR0,  side),
+        MU_REG(0x14,   CIER0, side),
+        MU_REG(0x18,   CSSR0, side),
+        MU_REG(0x1C,   CSR0,  side),
+        MU_REG(0x100,  FCR,   side),
+        MU_REG(0x104,  FSR,   side),
+        MU_REG(0x110,  xCR[IMX_MU_GIER], side),
+        MU_REG(0x114,  xCR[IMX_MU_GCR],  side),
+        MU_REG(0x118,  xSR[IMX_MU_GSR],  side),
+        MU_REG(0x120,  xCR[IMX_MU_TCR],  side),
+        MU_REG(0x124,  xSR[IMX_MU_TSR],  side),
+        MU_REG(0x128,  xCR[IMX_MU_RCR],  side),
+        MU_REG(0x12C,  xSR[IMX_MU_RSR],  side),
+        MU_REG(0x200,  xTR[0], side),
+        MU_REG(0x204,  xTR[1], side),
+        MU_REG(0x208,  xTR[2], side),
+        MU_REG(0x20C,  xTR[3], side),
+        MU_REG(0x280,  xRR[0], side),
+        MU_REG(0x284,  xRR[1], side),
+        MU_REG(0x288,  xRR[2], side),
+        MU_REG(0x28C,  xRR[3], side),
+        MU_REG(0x8000, xBUF,   side),
+    };
+
+    ptr = imx95_mu_offset_map[offset >> 2];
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
+
+    uint32_t *ptr;
+    uint32_t * const imx95_mu_offset_map[] = {
+        MU_REG(0x8,    xCR[IMX_MU_CR], side),
+        MU_REG(0xC,    xSR[IMX_MU_SR], side),
+        MU_REG(0x10,   CCR0,  side),
+        MU_REG(0x14,   CIER0, side),
+        MU_REG(0x18,   CSSR0, side),
+        MU_REG(0x100,  FCR,   side),
+        MU_REG(0x110,  xCR[IMX_MU_GIER], side),
+        MU_REG(0x114,  xCR[IMX_MU_GCR],  side),
+        MU_REG(0x118,  xSR[IMX_MU_GSR],  side),
+        MU_REG(0x120,  xCR[IMX_MU_TCR],  side),
+        MU_REG(0x128,  xCR[IMX_MU_RCR],  side),
+        MU_REG(0x200,  xTR[0], side),
+        MU_REG(0x204,  xTR[1], side),
+        MU_REG(0x208,  xTR[2], side),
+        MU_REG(0x20C,  xTR[3], side),
+        MU_REG(0x8000, xBUF,   side),
+    };
+
+    trace_imx_mu_reg_write(side ? "B" : "A", offset, value);
+
+    ptr = imx95_mu_offset_map[offset >> 2];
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
+    uint32_t value = 0;
+
+    value = *((uint32_t *)&s->byte_shmem[offset]);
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
+    *((uint32_t *)&s->byte_shmem[offset]) = value & UINT32_MAX;
+}
+
+static const struct MemoryRegionOps imx_mu_ops[] = {
+    {
+        .read = imx_mu_a_reg_read,
+        .write = imx_mu_a_reg_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+    },
+    {
+        .read = imx_mu_b_reg_read,
+        .write = imx_mu_b_reg_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
+    },
+    {
+        .read = imx_mu_shmem_read,
+        .write = imx_mu_shmem_write,
+        .endianness = DEVICE_LITTLE_ENDIAN,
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
+        sysbus_connect_irq(sbd, i, s->irq[i]);
+    }
+}
+
+static void imx_mu_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    dc->vmsd = &vmstate_imx_mu;
+    device_class_set_legacy_reset(dc, imx_mu_reset_at_boot);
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


