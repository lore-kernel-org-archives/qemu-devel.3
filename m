Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5969C606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Rv2tY+f1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IO-0001IH-E3; Thu, 17 Dec 2026 05:01:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IL-0001Gv-RI; Thu, 17 Dec 2026 05:01:05 -0500
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IG-0007DO-HC; Thu, 17 Dec 2026 05:01:04 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cefHcL4j3DBkjrNdYvWxERl4W0UNhq6YuX8ZSODqEbzTo7a5zt9Bd1JmeP6fu303jYEwv1pIHfCYeIjVPSCDvP7x2nDtZlCndvhM4xloIjZRdfaZfcfzI63OxYk6cXBHWdMU669xquNkNuSdBasoXqg7SSjwI21iStaUbVssAU2hhSuNW2XdH5JBlYnvkVQFwHm/i4RZgUVZ6NzG82bfYAWoFeLUkFTo1mQZ9rNN+XkSbStvs8OlYx01fum3AWTGl6GnOdpL59Qs+Dw7sl98dNzPjPVvkNKr/+i6tYPaJAlXFQRXK6s3bFumK6suz6Q9T2BhkO3KSqEIMqjHe5wARA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EN6MqD4X3W7stI3qLyz44PxvCSE7qmAhZULY1doSlVg=;
 b=a8dfCtD46CseC3Djvl/pqNcjjIUPNHGsgnf60/w6CPCJ/cfb3DqFOjewyCHP63SzPgPnu44dq/xjE8YInJWt/WNSEfGG9J8SojzAv2Yu9eOnDGq+d3e6HZ41a3rS/Bap2EG4X1K+9oPh3aJ0kUGcGLmNwh6ybpfoWUe6Oo1ZkLl1SVj+qIWH1Q9LoqMpWbZ/wP5kYp6lhO+gysxGSNFiHXawnAU0FHiadXJXI9ojiMQ+kqKqSRYryyjbcGeczVkRigzpNCLL7JIbMWRmattTrWa/zWjKWKcG7u7GSVORJdkTbVHGzBcY/NpGJBjtOiVmY2Q0xl8iOfcLfHMzD0PaEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EN6MqD4X3W7stI3qLyz44PxvCSE7qmAhZULY1doSlVg=;
 b=Rv2tY+f1cKaDcZf5lwH0IDuqrFmAdbyujw/PtBM1MNP7Sram3wA3Cu0ubYM/UHHf7TmDCvNE+EZCicrNxlNQ1zN69T1COTHK09++N2XKQBFnzMo6y5uXWsgT6dPQdhMuyyAjQxUp3NEuSvgzzUwripZMQchNzrvg2CjZBYtwVUslY+RtWVh/XDhhY0Dn6hIms8L44qEdCv80Aoi7QkhsVLHShPx6qX3ub/Z5PwSjZOH37ax2h0YYYS8NWBPlcmi5P+RK6M7K//drjV/Lmx1lE2Q75Q/FNT5HTAg8L4A4GaD72sFsMVuQj5695RzakSPWwXTyffXqbXtK0HS8pQcP4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by MMZPR04MB350073.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:56 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:56 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 5/7] hw/char: Add i.MX LPUART implementation
Date: Thu, 17 Dec 2026 12:01:13 +0200
Message-ID: <20261217100117.2401617-6-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FRYP281CA0003.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::13)
 To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|MMZPR04MB350073:EE_
X-MS-PublicTrafficType: Email
client-request-id: afb33440-8956-4011-b35a-3068ea8ed639
request-id: 44f48183-c931-48b5-832f-08df5c24a4f6
X-MS-Office365-Filtering-Correlation-Id: 44f48183-c931-48b5-832f-08df5c24a4f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|19092799006|376014|23010399003|18002099003|22082099003|261026140227099003|10067099003|260925022911599003|261026121527099003|260925021311599003|261028144727099003|260925021911599003|56012099006|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|6133799003|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: OsX3Meql/z1io9Eq6KTsYb9K2Y7tM2uH2asSuRJH4e7tCf77wM90SqPDUUZEnE5l/3oUfjbqWYZ6E/3KYChs94Ls+Q3QAmPox/07jm9IWbfJ6KIAy5a4GZ5yLEhq5rKl7cETm1cCBnrje5UXgiVc0sWjLneHzp47GxMwbK97TIVOqUEXXL2S5V0ikFmK0ZTy19tnZX1Mb4v3Fe2GYJY1uwrlCin0SOJCTpr7pPe9T0AW6LD8o4W8gnvBIFlj+swH1cjWCR41N+LgPZkqRtKZcHyM5qhQ3RJ8kCfTKVusLNvoo9CAmwv0QBIfz9C+n0uaxCs7t+WQMnO01nGW3jWqYeoccHgP8tFY8Rp2wWGCrVaOTq0CU0rdYdI/NmCbf+ogVy8A4A6sirzUymsoTqCjj6iYpHjoZpSUWBXAkAjTZvI/pmiij3kNB+0nka457n/a1WG/y/YUbEQT5V4loHiTEJUpJuTxffsgU6/awiq3tBKCyjkrsJ3NVkIyPNvar7uuj5O9u/Aidm9T+7YNyp6oI5QN4I9yH4WuBkXTCessj34iFy26fL/hPYvtpYCaU4TMx3sr/FQLLT+ZG5JbXKWrT1fYiWHM78R9kaOW2hoPCKJy3tZLuafjj/49sX5vM3zDd60fCFYe2eOZTG0R80epqr6bKIxdUdWS/5tIZW7ihxw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(19092799006)(376014)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(260925022911599003)(261026121527099003)(260925021311599003)(261028144727099003)(260925021911599003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(11063799006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UqaxweUfh3zrkmB6B6eoFkEbd7L4CPoHsZHyY2z0CKCMeuRT0GRuuo73phU8?=
 =?us-ascii?Q?fvk6PJMe2BC/sKEjz1eFKGtw82g9C7voNz9AmKWSbSe6sV3IcmG3J7SOsTb2?=
 =?us-ascii?Q?CvWeJPg8g/LfebSZzoMt0N5p+MYfxWRYcRXH3IpeAAcsAx2U8ouZzDGHCgxk?=
 =?us-ascii?Q?Q2z94yLOZgRc+EiYmCxnfJE6/hJAlSC+P7ooan93sjp4zV3Gsm7He1llhUfi?=
 =?us-ascii?Q?3qfXmzlytqmpIl47xwhMbxK2F/LrFz+oaVlWTKd5bYwEz2Akv12Bm2Y6vKRt?=
 =?us-ascii?Q?NSfIVl5aiEXWgqDoXbHsDxoHgtadtEf5jk4NoOyb0o1UbrIuQGrTMWyX7LpA?=
 =?us-ascii?Q?80KL9j8hHDqg18tOPEgUkgbj2PQhwMmSzbEOwJIvF3N3TllIW5OKMPn+9sIU?=
 =?us-ascii?Q?4BP1zyOxJ/7AqGeJmfixjLmlLSWmvpVcw8NxsKSPRwNaaZba5qI2eY9LC2nI?=
 =?us-ascii?Q?8Lb52lUYN3+OfkckoSm98Rf3XgciYxV5o1RkzuDffsWP36e8E1dnecljhNIv?=
 =?us-ascii?Q?Y8UnF2xtQsT/aVUdjP/0PDMDxYBebfoOztXpWBGUylSTInF8YsxOJDQ+hapU?=
 =?us-ascii?Q?J/JeuneAg36lcwexHG+Fa1fkEyFyqHqYNDMUaHko1YtdoefgVKf3R+41KE7q?=
 =?us-ascii?Q?IMYxETdOJMKhvi3LD/FzDl8PSzUl9NdD8v3BNy92vEzIqHUHU1uA0HHwHYmC?=
 =?us-ascii?Q?/CKxLJAW4FVtqK+WznYLbWBU6kG9pcSZ5OH5OCUDHdn+t6XL8ulcDhL4zrCQ?=
 =?us-ascii?Q?SdOV1mq9IA8GtD5rDh5ZiyRLJpThMNLHMTkG0UjwJVZ/bpKo4bkvnEHl3Zr0?=
 =?us-ascii?Q?AlqslQDPBkkSLY1vr1h3qOjhAuwolqX8IbdsGLdiI6UqTIuG8v/V9i4X2aYu?=
 =?us-ascii?Q?Ti3ukeajYcW8BUaFtIp6n6tbced+OsdisvgmiI6lsJUIXVI0+t6II1A3e9Iu?=
 =?us-ascii?Q?09d20Uie4AZ5o/JCUrAN4y3GzYZKzQAZ4UN2opHYXOfPFbXOG8g66BJkx3VH?=
 =?us-ascii?Q?8ZUfjvW873jxRfd+xUZRW6A4D0vDE9DPxNQQtthw4pMSNM5ILXBBisiAnPi3?=
 =?us-ascii?Q?cemHqTIx4tauIWFAsK314DCFVLCKO4TblehHICGJ9r1U3k+lV9r7qso4NJEc?=
 =?us-ascii?Q?LiyMQG/pz2D19C3rvOHvT3vdNy1xAdJNjJt4Bit+cDFFwUwTunzKshvgPrKq?=
 =?us-ascii?Q?AxcCfY8toxQShFNZUJ9JmXxvr+znJMk0QzACkEMfSOKz34HgSvK5ialOeajL?=
 =?us-ascii?Q?NzpnyDL2uQkpf5CDdeLjZjUUcrfAih7eVY7iBeiV8GZ1x1tjTs1GhtUGTW7q?=
 =?us-ascii?Q?j/1Xt6vqlBl3HHqGmWytzdw07L8SDSbmJ0ZrNlyKaw0283GDvXBECctz7VyS?=
 =?us-ascii?Q?D9zDs9Hl5gJ9qQKAUuFsxFd23Z4wiPX9ZHGKbgIVs2Vcv1tCCIdxK0DCflDU?=
 =?us-ascii?Q?8UriD3wTnlrQk1Sq8D85xcSfGuFh0QF1yUHPfDtMh7xh9iZXa2KymvLJ/9pK?=
 =?us-ascii?Q?iPNUcD827USXZWRh9LXLImwTqzGb2Ffg495favj8UPozegaGJiFbdv9T2FZV?=
 =?us-ascii?Q?XNealVFkjs5VSgdPmTGRC0f4q9nn8kiFtH2ASFSBLX/VkYLe9zNA23e3qd3V?=
 =?us-ascii?Q?5/BCbnsfboyuWNC4auSlDu8gHCY+FcE9gKtnP6TL+flWzcNRcOlPp2mzQYz7?=
 =?us-ascii?Q?vCDNdky9tYTnCAKvBmEquKxRe4SJ9JneEWiotM24u/75eRRSi9Dw9qBnxCpJ?=
 =?us-ascii?Q?WR4Tyx1Qdg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44f48183-c931-48b5-832f-08df5c24a4f6
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:56.7364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YaLlkwD7WEC+2EAxGAGGqK9Uh6ux9SQ3QkRsU6MJFa90UlW8Ch4G7wZfedE0Ii1vsXVzD3ICaA5Zdtz3aC1Xyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB350073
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

This LPUART module is used on some i.MX platforms, including
91, 93 and 95. It works with or without interrupts enabled.

Writing to the DATA register enqueues the next chr into the TX fifo,
which is shown on the screen according to the baud rate. Reading the
DATA/DATARO registers pops the RX fifo. Writing to the console
enqueues the characters into the RX fifo.

Irqs are dispatched on TC, TDRE and RDRF (if enabled). The irq on RDRF
signals to the kernel that it should read the DATA register.  Without
interrupts, the DATA register is polled.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/char/Kconfig              |   3 +
 hw/char/imx_lpuart.c         | 565 +++++++++++++++++++++++++++++++++++
 hw/char/meson.build          |   1 +
 hw/char/trace-events         |   7 +
 include/hw/char/imx_lpuart.h | 174 +++++++++++
 5 files changed, 750 insertions(+)
 create mode 100644 hw/char/imx_lpuart.c
 create mode 100644 include/hw/char/imx_lpuart.h

diff --git a/hw/char/Kconfig b/hw/char/Kconfig
index d77f851668..b3ba2321ec 100644
--- a/hw/char/Kconfig
+++ b/hw/char/Kconfig
@@ -51,6 +51,9 @@ config VIRTIO_SERIAL
 config IMX_SERIAL
     bool
 
+config IMX_LPUART
+    bool
+
 config MAX78000_UART
     bool
 
diff --git a/hw/char/imx_lpuart.c b/hw/char/imx_lpuart.c
new file mode 100644
index 0000000000..f54cdb12aa
--- /dev/null
+++ b/hw/char/imx_lpuart.c
@@ -0,0 +1,565 @@
+/*
+ * i.MX LPUART
+ *
+ * Copyright 2025-2026 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "hw/char/imx_lpuart.h"
+#include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/qdev-properties-system.h"
+#include "migration/vmstate.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "qemu/fifo32.h"
+#include "trace.h"
+
+#define MHz     (1000000ULL)
+#define MAX_CTRL_CHAR   (31)
+
+static const VMStateDescription vmstate_imx_lpuart = {
+    .name = TYPE_IMX_LPUART,
+    .version_id = 3,
+    .minimum_version_id = 3,
+    .fields = (const VMStateField[]) {
+        VMSTATE_FIFO32(rx_fifo, IMXLpuartState),
+        VMSTATE_FIFO32(tx_fifo, IMXLpuartState),
+        VMSTATE_TIMER(timer, IMXLpuartState),
+        VMSTATE_UINT32_ARRAY(regs, IMXLpuartState, MAX_LPUART_REGS),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static void imx_lpuart_send_brk(IMXLpuartState *s)
+{
+    int brk = 1;
+
+    qemu_chr_fe_ioctl(&s->chr, CHR_IOCTL_SERIAL_SET_BREAK, &brk);
+    timer_del(&s->timer);
+}
+
+static uint64_t imx_lpuart_compute_baudrate(IMXLpuartState *s)
+{
+    uint32_t sbr = s->regs[LPUART_BAUD] & LPUART_BAUD_SBR;
+    uint32_t osr = (s->regs[LPUART_BAUD] & LPUART_BAUD_OSR) >> 24;
+
+    osr = osr ? osr + 1 : 16;
+
+    if (!sbr) {
+        return 0;
+    }
+
+    return clock_get_hz(s->clk) / (osr * sbr);
+}
+
+static void imx_lpuart_update_params(IMXLpuartState *s)
+{
+    s->ssp.stop_bits = s->regs[LPUART_BAUD] & LPUART_BAUD_SBNS ? 2 : 1;
+    s->ssp.data_bits = s->regs[LPUART_CTRL] & LPUART_CTRL_M7 ? 7 : 8;
+    s->ssp.speed = imx_lpuart_compute_baudrate(s);
+    s->ssp.parity = 'N';
+
+    s->frame_size = s->ssp.data_bits + s->ssp.stop_bits + 1;
+
+    if (s->regs[LPUART_CTRL] & LPUART_CTRL_PE) {
+        s->frame_size++;
+        s->ssp.parity = s->regs[LPUART_CTRL] & LPUART_CTRL_PT ? 'O' : 'E';
+    }
+
+    if (s->ssp.speed) {
+        qemu_chr_fe_ioctl(&s->chr, CHR_IOCTL_SERIAL_SET_PARAMS, &s->ssp);
+    }
+}
+
+static void imx_lpuart_irq(IMXLpuartState *s, int level, uint8_t mask)
+{
+    if (level) {
+        s->irq_mask |= mask;
+    } else {
+        s->irq_mask &= ~mask;
+    }
+
+    qemu_set_irq(s->irq, s->irq_mask ? 1 : 0);
+}
+
+static void imx_lpuart_tx_fifo_timer_restart(void *opaque)
+{
+    /*
+     * Timer starts ticking when
+     * TX LPUART_FIFO is non empty and below trigger level.
+     * Timer is reset if new character is received or
+     * a LPUART_FIFO read occurs.
+     * Timer triggers an interrupt when duration of
+     * 8 characters has passed.
+     */
+    IMXLpuartState *s = (IMXLpuartState *) opaque;
+
+    if (s->ssp.speed &&
+        !(s->regs[LPUART_FIFO] & LPUART_FIFO_TXOF) &&
+        !(s->regs[LPUART_FIFO] & LPUART_FIFO_TXEMPT)) {
+        timer_mod_ns(&s->timer,
+                     qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +
+                     AGE_DURATION_NS(s->frame_size, s->ssp.speed));
+    } else {
+        timer_del(&s->timer);
+    }
+}
+
+static void imx_lpuart_rx_fifo_push(IMXLpuartState *s, uint32_t value)
+{
+    uint8_t rx_water = GET_LPUART_RXWATER(s->regs[LPUART_WATER]);
+    uint8_t rx_count = GET_LPUART_RXCOUNT(s->regs[LPUART_WATER]);
+    s->regs[LPUART_FIFO] &= ~LPUART_FIFO_RXEMPT;
+
+    if (fifo32_is_full(&s->rx_fifo)) {
+        return;
+    }
+
+    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], ++rx_count);
+    fifo32_push(&s->rx_fifo, value);
+
+    /**
+     * Poke receiver:
+     * - on any ctrl character, such as an Enter
+     * - on any character if FIFO is not enabled
+     * - if FIFO is enabled and rx_count > rx_water
+     */
+    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXFE) ||
+        (rx_count > rx_water) || value <= MAX_CTRL_CHAR) {
+        s->regs[LPUART_STAT] |= LPUART_STAT_RDRF;
+
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_RIE) {
+            imx_lpuart_irq(s, 1, LPUART_RDRF_IRQ);
+        }
+    }
+}
+
+static void imx_lpuart_tx_fifo_push(IMXLpuartState *s, uint32_t value)
+{
+    uint8_t tx_water = GET_LPUART_TXWATER(s->regs[LPUART_WATER]);
+    uint8_t tx_count = GET_LPUART_TXCOUNT(s->regs[LPUART_WATER]);
+    bool fifo_empty = fifo32_is_empty(&s->tx_fifo);
+
+    if (fifo32_is_full(&s->tx_fifo)) {
+        s->regs[LPUART_FIFO] |= LPUART_FIFO_TXOF;
+        return;
+    }
+
+    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], ++tx_count);
+    fifo32_push(&s->tx_fifo, value);
+
+    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_TXFE) ||
+        (tx_count > tx_water)) {
+        s->regs[LPUART_STAT] &= ~LPUART_STAT_TDRE;
+    }
+
+    if (fifo_empty) {
+        s->regs[LPUART_FIFO] &= ~LPUART_FIFO_TXEMPT;
+        s->regs[LPUART_STAT] &= ~LPUART_STAT_TC;
+
+        imx_lpuart_tx_fifo_timer_restart(s);
+    }
+}
+
+static uint32_t imx_lpuart_rx_fifo_pop(IMXLpuartState *s)
+{
+    uint8_t rx_water = GET_LPUART_RXWATER(s->regs[LPUART_WATER]);
+    uint8_t rx_count = GET_LPUART_RXCOUNT(s->regs[LPUART_WATER]);
+    uint32_t ch = 0;
+
+    if (fifo32_is_empty(&s->rx_fifo)) {
+        return 0;
+    }
+
+    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], --rx_count);
+
+    ch = fifo32_pop(&s->rx_fifo);
+    s->regs[LPUART_DATA] |= (ch & LPUART_DATA_MASK);
+
+    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXFE) ||
+        (rx_count <= rx_water) || ch <= MAX_CTRL_CHAR) {
+        s->regs[LPUART_STAT] &= ~LPUART_STAT_RDRF;
+
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_RIE) {
+            imx_lpuart_irq(s, 0, LPUART_RDRF_IRQ);
+        }
+    }
+
+    if (!rx_count) {
+        s->regs[LPUART_FIFO] |= LPUART_FIFO_RXEMPT;
+    }
+
+    return ch;
+}
+
+static uint32_t imx_lpuart_tx_fifo_pop(IMXLpuartState *s)
+{
+    uint8_t tx_water = GET_LPUART_TXWATER(s->regs[LPUART_WATER]);
+    uint8_t tx_count = GET_LPUART_TXCOUNT(s->regs[LPUART_WATER]);
+    uint32_t ch = 0;
+
+    if (fifo32_is_empty(&s->tx_fifo)) {
+        return 0;
+    }
+
+    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], --tx_count);
+
+    ch = fifo32_pop(&s->tx_fifo);
+    s->regs[LPUART_DATA] |= (ch & LPUART_DATA_MASK);
+
+    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_TXFE) ||
+        (tx_count <= tx_water)) {
+        s->regs[LPUART_STAT] |= LPUART_STAT_TDRE;
+
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TIE) {
+            imx_lpuart_irq(s, 1, LPUART_TDRE_IRQ);
+        }
+    }
+
+    if (!tx_count) {
+        s->regs[LPUART_FIFO] |= LPUART_FIFO_TXEMPT;
+        s->regs[LPUART_STAT] |= LPUART_STAT_TC;
+
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TCIE) {
+            imx_lpuart_irq(s, 1, LPUART_TC_IRQ);
+        }
+    }
+
+    return ch;
+}
+
+static gboolean imx_lpuart_tx_fifo_update(void *do_not_use, GIOCondition cond,
+                                          void *opaque)
+{
+    IMXLpuartState *s = (IMXLpuartState *) opaque;
+    uint8_t ch;
+
+    /* instant drain the fifo when there's no back-end */
+    if (!qemu_chr_fe_backend_connected(&s->chr)) {
+        fifo32_reset(&s->tx_fifo);
+        return G_SOURCE_REMOVE;
+    }
+
+    if (fifo32_is_empty(&s->tx_fifo)) {
+        return G_SOURCE_REMOVE;
+    }
+
+    ch = imx_lpuart_tx_fifo_pop(s) & UINT8_MAX;
+    if (!qemu_chr_fe_write(&s->chr, &ch, 1)) {
+        return G_SOURCE_REMOVE;
+    }
+
+    if (!fifo32_is_empty(&s->tx_fifo)) {
+        /* Continue consuming characters from the TX fifo */
+        imx_lpuart_tx_fifo_timer_restart(s);
+    } else {
+        timer_del(&s->timer);
+    }
+
+    return G_SOURCE_CONTINUE;
+}
+
+static void imx_lpuart_rx_fifo_flush(IMXLpuartState *s)
+{
+    fifo32_reset(&s->rx_fifo);
+    s->regs[LPUART_FIFO] |= LPUART_FIFO_RXEMPT;
+    s->regs[LPUART_STAT] &= ~LPUART_STAT_RDRF;
+    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], 0);
+}
+
+static void imx_lpuart_tx_fifo_flush(IMXLpuartState *s)
+{
+    fifo32_reset(&s->tx_fifo);
+    s->regs[LPUART_FIFO] |= LPUART_FIFO_TXEMPT;
+    s->regs[LPUART_STAT] |= LPUART_STAT_TDRE | LPUART_STAT_TC;
+    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], 0);
+}
+
+static void imx_lpuart_fifo_timer_int(void *opaque)
+{
+    IMXLpuartState *s = (IMXLpuartState *) opaque;
+
+    imx_lpuart_tx_fifo_update(NULL, G_IO_OUT, s);
+}
+
+static void imx_lpuart_reset(IMXLpuartState *s)
+{
+    memset(s->regs, 0, sizeof(s->regs));
+
+    s->regs[LPUART_VERID] = 0x04040007;
+    s->regs[LPUART_PARAM] = 0x00000404;
+    s->regs[LPUART_BAUD] = 0x0F000004;
+    s->regs[LPUART_STAT] = 0x00C00000;
+    s->regs[LPUART_DATA] = 0x00001000;
+    s->regs[LPUART_FIFO] = 0x00C00033;
+    s->regs[LPUART_DATARO] = s->regs[LPUART_DATA];
+    s->regs[LPUART_TOSR] = 0x0000000F;
+
+    s->irq_mask = 0;
+    fifo32_reset(&s->rx_fifo);
+    fifo32_reset(&s->tx_fifo);
+    timer_del(&s->timer);
+
+    if (s->clk) {
+        imx_lpuart_update_params(s);
+    }
+}
+
+static void imx_lpuart_reset_hold(Object *obj, ResetType type)
+{
+    IMXLpuartState *s = IMX_LPUART(obj);
+
+    imx_lpuart_reset(s);
+}
+
+static uint64_t imx_lpuart_read(void *opaque, hwaddr offset,
+                                unsigned size)
+{
+    IMXLpuartState *s = (IMXLpuartState *)opaque;
+    Chardev *chr = qemu_chr_fe_get_driver(&s->chr);
+    uint64_t value = 0;
+
+    if (offset >= MAX_LPUART_REGS * 4) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return 0;
+    }
+
+    offset >>= 2;
+
+    switch (offset) {
+    case LPUART_DATA:
+    case LPUART_DATARO:
+        if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXEMPT)) {
+            value = imx_lpuart_rx_fifo_pop(s) & LPUART_DATA_MASK;
+
+            if (!value) {
+                s->regs[LPUART_FIFO] |= LPUART_FIFO_RXUF;
+            }
+
+            /* Clear flags */
+            s->regs[LPUART_STAT] &= ~(LPUART_STAT_CLR_FLAGS);
+        } else {
+            s->regs[LPUART_FIFO] |= LPUART_FIFO_RXUF;
+        }
+        break;
+    default:
+        break;
+    }
+
+    value = value ? value : s->regs[offset];
+
+    trace_imx_lpuart_read(chr ? chr->label : "NODEV", offset << 2, value);
+
+    return value;
+}
+
+static void imx_lpuart_write(void *opaque, hwaddr offset,
+                             uint64_t value, unsigned size)
+{
+    IMXLpuartState *s = (IMXLpuartState *)opaque;
+    Chardev *chr = qemu_chr_fe_get_driver(&s->chr);
+    uint32_t clr_bits = 0;
+
+    if (offset >= MAX_LPUART_REGS * 4) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx "\n",
+                      __func__, offset);
+        return;
+    }
+
+    offset >>= 2;
+    value &= UINT32_MAX;
+
+    trace_imx_lpuart_write(chr ? chr->label : "NODEV", offset << 2, value);
+
+    switch (offset) {
+    case LPUART_VERID ... LPUART_PARAM: /* Read-only */
+    case LPUART_DATARO:
+        return;
+    case LPUART_GLOBAL:
+        if (value & LPUART_GLOBAL_RST) {
+            imx_lpuart_reset(s);
+        }
+        break;
+    case LPUART_STAT:
+        clr_bits = value & LPUART_STAT_CLR_BITS;
+
+        /* Clear these bits */
+        value = s->regs[LPUART_STAT] & (~clr_bits);
+        break;
+    case LPUART_CTRL:
+        if (value & LPUART_CTRL_RE & ~(s->regs[LPUART_CTRL])) {
+            /* Enabled Receiver -> can accept input */
+            qemu_chr_fe_accept_input(&s->chr);
+        }
+
+        if ((~(value & LPUART_CTRL_TIE)) & s->regs[LPUART_CTRL]) {
+            /* Clearing the bit clears the irq */
+            imx_lpuart_irq(s, 0, LPUART_TDRE_IRQ);
+        }
+
+        if ((~(value & LPUART_CTRL_TCIE)) & s->regs[LPUART_CTRL]) {
+            /* Clearing the bit clears the irq */
+            imx_lpuart_irq(s, 0, LPUART_TC_IRQ);
+        }
+
+        if (value & LPUART_CTRL_SBK) {
+            imx_lpuart_send_brk(s);
+        }
+
+        break;
+    case LPUART_DATA:
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TE) {
+            /* This will write to the screen according to the BAUD rate */
+            imx_lpuart_tx_fifo_push(s, value & LPUART_DATA_MASK);
+        }
+        break;
+    case LPUART_WATER:
+        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TE) {
+            return;
+        }
+
+        value &= LPUART_WATER_WRITABLE;
+        break;
+    case LPUART_FIFO:
+        value &= (LPUART_FIFO_WRITABLE & (~LPUART_FIFO_CLR_BITS));
+        value |= (s->regs[LPUART_FIFO] & (~LPUART_FIFO_WRITABLE));
+
+        if (value & LPUART_FIFO_RXFLUSH) {
+            imx_lpuart_rx_fifo_flush(s);
+        }
+
+        if (value & LPUART_FIFO_TXFLUSH) {
+            imx_lpuart_tx_fifo_flush(s);
+        }
+        break;
+    default:
+        break;
+    }
+
+    s->regs[offset] = value;
+
+    if (offset == LPUART_CTRL || offset == LPUART_BAUD) {
+        imx_lpuart_update_params(s);
+    }
+}
+
+static int imx_lpuart_can_receive(void *opaque)
+{
+    IMXLpuartState *s = (IMXLpuartState *)opaque;
+
+    /* Is Receiver enabled? */
+    if (!(s->regs[LPUART_CTRL] & LPUART_CTRL_RE)) {
+        return 0;
+    }
+
+    return fifo32_num_free(&s->rx_fifo) ? 1 : 0;
+}
+
+static void imx_put_data(void *opaque, uint32_t value)
+{
+    IMXLpuartState *s = (IMXLpuartState *)opaque;
+    Chardev *chr = qemu_chr_fe_get_driver(&s->chr);
+
+    trace_imx_lpuart_put_data(chr ? chr->label : "NODEV", value);
+
+    imx_lpuart_rx_fifo_push(s, value);
+}
+
+static void imx_lpuart_receive(void *opaque, const uint8_t *buf, int size)
+{
+    for (int i = 0; i < size; i++) {
+        imx_put_data(opaque, buf[i]);
+    }
+}
+
+static void imx_lpuart_event(void *opaque, QEMUChrEvent event)
+{
+    if (event == CHR_EVENT_BREAK) {
+        imx_put_data(opaque, LPUART_DATA_LINBRK);
+    }
+}
+
+#define IMX_LPUART_REG_ACCESS          \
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
+static const struct MemoryRegionOps imx_lpuart_ops = {
+    .read = imx_lpuart_read,
+    .write = imx_lpuart_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    IMX_LPUART_REG_ACCESS,
+};
+
+static void imx_lpuart_realize(DeviceState *dev, Error **errp)
+{
+    IMXLpuartState *s = IMX_LPUART(dev);
+
+    s->clk = qdev_init_clock_in(dev, "clk", NULL, NULL, 0);
+    clock_set_hz(s->clk, 24 * MHz);
+
+    fifo32_create(&s->rx_fifo, LPUART_FIFO_SIZE);
+    fifo32_create(&s->tx_fifo, LPUART_FIFO_SIZE);
+    timer_init_ns(&s->timer, QEMU_CLOCK_VIRTUAL,
+                  imx_lpuart_fifo_timer_int, s);
+
+    qemu_chr_fe_set_handlers(&s->chr, imx_lpuart_can_receive,
+                             imx_lpuart_receive, imx_lpuart_event,
+                             NULL, s, NULL, true);
+}
+
+static void imx_lpuart_init(Object *obj)
+{
+    SysBusDevice *sbd = SYS_BUS_DEVICE(obj);
+    IMXLpuartState *s = IMX_LPUART(obj);
+
+    memory_region_init_io(&s->iomem, obj, &imx_lpuart_ops, s,
+                          TYPE_IMX_LPUART, 0x10000);
+
+    sysbus_init_mmio(sbd, &s->iomem);
+    sysbus_init_irq(sbd, &s->irq);
+}
+
+static const Property imx_lpuart_properties[] = {
+    DEFINE_PROP_CHR("chardev", IMXLpuartState, chr),
+};
+
+static void imx_lpuart_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->realize = imx_lpuart_realize;
+    dc->vmsd = &vmstate_imx_lpuart;
+    rc->phases.hold = imx_lpuart_reset_hold;
+    set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
+    dc->desc = "i.MX series LPUART";
+    device_class_set_props(dc, imx_lpuart_properties);
+}
+
+static const TypeInfo imx_lpuart_info = {
+    .name           = TYPE_IMX_LPUART,
+    .parent         = TYPE_SYS_BUS_DEVICE,
+    .instance_size  = sizeof(IMXLpuartState),
+    .instance_init  = imx_lpuart_init,
+    .class_init     = imx_lpuart_class_init,
+};
+
+static void imx_lpuart_register_types(void)
+{
+    type_register_static(&imx_lpuart_info);
+}
+
+type_init(imx_lpuart_register_types)
diff --git a/hw/char/meson.build b/hw/char/meson.build
index 111bc1da64..ff3482945f 100644
--- a/hw/char/meson.build
+++ b/hw/char/meson.build
@@ -4,6 +4,7 @@ system_ss.add(when: 'CONFIG_ESCC', if_true: files('escc.c'))
 system_ss.add(when: 'CONFIG_GRLIB', if_true: files('grlib_apbuart.c'))
 system_ss.add(when: 'CONFIG_IBEX', if_true: files('ibex_uart.c'))
 system_ss.add(when: 'CONFIG_IMX_SERIAL', if_true: files('imx_serial.c'))
+system_ss.add(when: 'CONFIG_IMX_LPUART', if_true: files('imx_lpuart.c'))
 system_ss.add(when: 'CONFIG_IP_OCTAL_232', if_true: files('ipoctal232.c'))
 system_ss.add(when: 'CONFIG_ISA_BUS', if_true: files('parallel-isa.c'))
 system_ss.add(when: 'CONFIG_ISA_DEBUG', if_true: files('debugcon.c'))
diff --git a/hw/char/trace-events b/hw/char/trace-events
index e387c8853f..9df19bd244 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -58,6 +58,13 @@ imx_serial_read(const char *chrname, uint64_t addr, uint64_t value) "%s:[0x%03"
 imx_serial_write(const char *chrname, uint64_t addr, uint64_t value) "%s:[0x%03" PRIu64 "] <- 0x%08" PRIx64
 imx_serial_put_data(const char *chrname, uint32_t value) "%s: 0x%" PRIx32
 
+# imx_lpuart.c
+imx_lpuart_read(const char *chrname, uint64_t addr, uint64_t value) "%s:[0x%03" PRIx64 "] -> 0x%08" PRIx64
+imx_lpuart_write(const char *chrname, uint64_t addr, uint64_t value) "%s:[0x%03" PRIx64 "] <- 0x%08" PRIx64
+imx_lpuart_put_data(const char *chrname, uint32_t value) "%s: 0x%" PRIx32
+
+
+
 # pl011.c
 pl011_irq_state(bool level) "irq state %d"
 pl011_read(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRIx64 " value 0x%08x reg %s"
diff --git a/include/hw/char/imx_lpuart.h b/include/hw/char/imx_lpuart.h
new file mode 100644
index 0000000000..fa0c1d335f
--- /dev/null
+++ b/include/hw/char/imx_lpuart.h
@@ -0,0 +1,174 @@
+/*
+ * i.MX LPUART
+ *
+ * Copyright 2025-2026 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX_LPUART_H
+#define IMX_LPUART_H
+
+#include "hw/core/sysbus.h"
+#include "chardev/char-fe.h"
+#include "chardev/char-serial.h"
+#include "hw/core/qdev-clock.h"
+#include "qom/object.h"
+#include "qemu/fifo32.h"
+
+#define TYPE_IMX_LPUART "imx.lpuart"
+OBJECT_DECLARE_SIMPLE_TYPE(IMXLpuartState, IMX_LPUART)
+
+#define LPUART_FIFO_SIZE      (16) /* Max FIFO size */
+
+/* Bit time in nanoseconds for the given baud rate */
+#define BIT_TIME_NS(baud_rate)     (INT64_C(1000000000) / (baud_rate))
+
+#define AGE_DURATION_NS(num_bits, baud_rate) \
+    ((num_bits) * BIT_TIME_NS(baud_rate))
+
+enum IMXLpuartRegs {
+   LPUART_VERID,
+   LPUART_PARAM,
+   LPUART_GLOBAL,
+   LPUART_PINCFG,
+   LPUART_BAUD,
+   LPUART_STAT,
+   LPUART_CTRL,
+   LPUART_DATA,
+   LPUART_MATCH,
+   LPUART_MODIR,
+   LPUART_FIFO,
+   LPUART_WATER,
+   LPUART_DATARO = 0x30 / 4,
+   LPUART_MCR = 0x40 / 4,
+   LPUART_MSR,
+   LPUART_REIR,
+   LPUART_TEIR,
+   LPUART_HDCR,
+   LPUART_TOCR,
+   LPUART_TOSR,
+   LPUART_TIMEOUT_0 = 0x60 / 4,
+   LPUART_TIMEOUT_3 = LPUART_TIMEOUT_0 + 3,
+   LPUART_TCBR_0 = 0x200 / 4,
+   LPUART_TCBR_128 = LPUART_TCBR_0 + 127,
+   LPUART_TDBR_0 = 0x400 / 4,
+   LPUART_TDBR_255 = LPUART_TDBR_0 + 255,
+   MAX_LPUART_REGS
+};
+
+/* Register fields */
+#define LPUART_GLOBAL_RST      BIT(1)
+
+#define LPUART_BAUD_SBR        (0x1FFF)
+#define LPUART_BAUD_LBKDIE     BIT(15)
+#define LPUART_BAUD_SBNS       BIT(13)
+#define LPUART_BAUD_OSR        (0x1FU << 24)
+
+#define LPUART_STAT_LBKDIF     BIT(31)
+#define LPUART_STAT_TDRE       BIT(23)
+#define LPUART_STAT_TC         BIT(22)
+#define LPUART_STAT_RDRF       BIT(21)
+#define LPUART_STAT_PF         BIT(16)
+#define LPUART_STAT_FE         BIT(17)
+#define LPUART_STAT_NF         BIT(18)
+#define LPUART_STAT_OR         BIT(19)
+
+#define LPUART_STAT_CLR_FLAGS  (LPUART_STAT_FE | LPUART_STAT_OR | \
+                                LPUART_STAT_NF | LPUART_STAT_PF)
+
+#define LPUART_CTRL_PT         BIT(0)
+#define LPUART_CTRL_PE         BIT(1)
+#define LPUART_CTRL_ILT        BIT(2)
+#define LPUART_CTRL_WAKE       BIT(3)
+#define LPUART_CTRL_M          BIT(4)
+#define LPUART_CTRL_RSRC       BIT(5)
+#define LPUART_CTRL_DOZEEN     BIT(6)
+#define LPUART_CTRL_LOOPS      BIT(7)
+#define LPUART_CTRL_IDLECFG    (BIT(8) | BIT(9) | BIT(10))
+#define LPUART_CTRL_M7         BIT(11)
+#define LPUART_CTRL_MA2IE      BIT(14)
+#define LPUART_CTRL_MA1IE      BIT(15)
+#define LPUART_CTRL_SBK        BIT(16)
+#define LPUART_CTRL_RWU        BIT(17)
+#define LPUART_CTRL_RE         BIT(18)
+#define LPUART_CTRL_TE         BIT(19)
+#define LPUART_CTRL_ILIE       BIT(20)
+#define LPUART_CTRL_RIE        BIT(21)
+#define LPUART_CTRL_TCIE       BIT(22)
+#define LPUART_CTRL_TIE        BIT(23)
+#define LPUART_CTRL_PEIE       BIT(24)
+#define LPUART_CTRL_FEIE       BIT(25)
+#define LPUART_CTRL_NEIE       BIT(26)
+#define LPUART_CTRL_ORIE       BIT(27)
+#define LPUART_CTRL_TXINV      BIT(28)
+#define LPUART_CTRL_TXDIR      BIT(29)
+#define LPUART_CTRL_R9T8       BIT(30)
+#define LPUART_CTRL_R8T9       BIT(31)
+
+#define LPUART_FIFO_RXFIFOSIZE (BIT(0) | BIT(1) | BIT(2))
+#define LPUART_FIFO_RXFE       BIT(3)
+#define LPUART_FIFO_TXFIFOSIZE (BIT(4) | BIT(5) | BIT(6))
+#define LPUART_FIFO_TXFE       BIT(7)
+#define LPUART_FIFO_RXUFE      BIT(8)
+#define LPUART_FIFO_TXOFE      BIT(9)
+#define LPUART_FIFO_RXFLUSH    BIT(14)
+#define LPUART_FIFO_TXFLUSH    BIT(15)
+#define LPUART_FIFO_RXUF       BIT(16)
+#define LPUART_FIFO_TXOF       BIT(17)
+#define LPUART_FIFO_RXEMPT     BIT(22)
+#define LPUART_FIFO_TXEMPT     BIT(23)
+#define LPUART_FIFO_CLR_BITS   (LPUART_FIFO_TXOF | LPUART_FIFO_RXUF)
+#define LPUART_FIFO_WRITABLE   (LPUART_FIFO_TXFLUSH | LPUART_FIFO_RXFLUSH | \
+                                LPUART_FIFO_TXOFE | LPUART_FIFO_RXUFE | \
+                                LPUART_FIFO_TXFE | LPUART_FIFO_RXFE)
+
+#define LPUART_DATA_LINBRK     BIT(10)
+#define LPUART_DATA_MASK       (0x3ff)
+
+#define LPUART_WATER_TXWATER    (0xF)
+#define LPUART_WATER_RXWATER    (0xF << 16)
+#define LPUART_WATER_WRITABLE   (LPUART_WATER_TXWATER | LPUART_WATER_RXWATER)
+
+#define LPUART_RXCOUNT_MASK     (0x1F << 24)
+#define LPUART_TXCOUNT_MASK     (0x1F << 8)
+#define GET_LPUART_RXWATER(value) ((value >> 16) & 0xF)
+#define GET_LPUART_TXWATER(value) (value & 0xF)
+#define GET_LPUART_RXCOUNT(value) ((value >> 24) & 0x1F)
+#define GET_LPUART_TXCOUNT(value) ((value >> 8) & 0x1F)
+#define SET_LPUART_RXCOUNT(reg, value) \
+        (reg = (reg & ~LPUART_RXCOUNT_MASK) | ((value & 0x1F) << 24))
+#define SET_LPUART_TXCOUNT(reg, value) \
+        (reg = (reg & ~LPUART_TXCOUNT_MASK) | ((value & 0x1F) << 8))
+
+/* Bits that when written actually clear the associated flags */
+#define LPUART_STAT_CLR_BITS    (BIT(31) | BIT(30) | BIT(20) | BIT(19) | \
+                                 BIT(18) | BIT(17) | BIT(16) | BIT(15) | \
+                                 BIT(14))
+
+struct IMXLpuartState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+
+    /*< public >*/
+    MemoryRegion iomem;
+    QEMUTimer timer;
+    QEMUSerialSetParams ssp;
+    Fifo32 rx_fifo;
+    Fifo32 tx_fifo;
+    Clock *clk;
+    uint8_t frame_size;
+
+    uint32_t regs[MAX_LPUART_REGS];
+
+#define LPUART_RDRF_IRQ BIT(0)
+#define LPUART_TDRE_IRQ BIT(1)
+#define LPUART_TC_IRQ   BIT(2)
+    uint8_t irq_mask;
+    qemu_irq irq;
+    CharFrontend chr;
+};
+
+#endif
-- 
2.53.0


