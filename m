Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CB7606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ftuQE6Mb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKu-00051Q-8c; Fri, 11 Dec 2026 02:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKS-0004qt-TX; Fri, 11 Dec 2026 02:46:09 -0500
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKQ-0007c3-7u; Fri, 11 Dec 2026 02:46:08 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BntHb1fyubGzRMZyS4U60qmPJeSqaA7p04tvLTBwYf+guHlICRA+9q0QzR1makBFk7mkD1+plekKMk8SxZEjPowHwoU+w4nwT0UKnIDjoU4cTtBkkznNFUaku2mE71xbVaH0lx4/eelwDWUuBE8phat6XyemHCxWCE1lgxUAVnYWlLGOyJw7vX/G80+QqDPnPeFs9gofGTbaTYecMcJ+ua1R0ouBvthcZSOthFfj+ccMwVksL13zbySj/Hr0dyEUvhifs+dcnQe4WWfNAlmkTC3QQ1bgJXqOewUEHIuJg/T1L4JyHqyolXl7zkxdp1q353j/l05cM1jfXS3v0ZpXdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=piZQc/BxhpT1PJD/lE61b/5NFYZDL7X4iDXkhUveV7g=;
 b=AzzfqcdM/9ynuVCoGKOSPZvxrkMlhR/eOUc/JmX79ZrYCNGd+Mnhch0zhb3caTxiz+LTGKyI5WkKs8MVrpfFb4MzvtP2GPgSGlrLDPSRHDFmA4GW4jTFAHzz9aTcc1UWNx0g9HBjHxeNPToootxdZZeluG6/rVcJGYwWM17Hth8B0frdCW2d5NTsn7XAsBabsDWI28sRY2A1zlWHA+y3VnYirUaGCtK5Yc0pQDeB64WVK2aRznbcAMkPtZROJOfKrjn9B1f0JL+dGgqtQthQuaJP74/6BkcPLJhcZj0tWEPaPdiaoVv6nModSVq4FhY/IASUYiXIqH5CD8iEEkGVZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=piZQc/BxhpT1PJD/lE61b/5NFYZDL7X4iDXkhUveV7g=;
 b=ftuQE6MbLaPHCIoZo/j7ctPvRr218ouyz1X1yPF8Nnj1dfdbzt5zBUJ98HGBqGOtX9RcLNG71dBXVglOPqb/bAFaZJBcceW602+8GPrQstojEuOaut6z3DLxlmB20qzWbO5ACgzmt0wVVDvHJQuEhwImcY9UrTL9MnhpRIlQHntitrcFclqxFQWV1faGmS0Zu27+kjbct91EIJj0tnT2DbinHnEBFWlvutcCxGzxY/u+iCvQ3TB41LUjW4dHtk83GuGDEFBGnX3TA1qFd8C69N6a/IyQkW60FKNTrUuM/SURa6yCTzN5ZHPnCAxODMozwbsuhCpzdCCqYamIwd24vA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by VI0PR04MB541543.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:46:02 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:46:02 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 6/9] hw/watchdog: Add i.MX LP WDOG implementation
Date: Fri, 11 Dec 2026 09:46:34 +0200
Message-ID: <20261211074640.1458998-7-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::19) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|VI0PR04MB541543:EE_
X-MS-PublicTrafficType: Email
client-request-id: e91ef326-8b89-4f94-b8ae-17c0c5a47db1
request-id: 2ec596e6-e3ae-4043-a647-08df575acde4
X-MS-Office365-Filtering-Correlation-Id: 2ec596e6-e3ae-4043-a647-08df575acde4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|11063799006|56012099006|6133799003|22082099003|260925021311599003|261022105027099003|261028144727099003|261026121527099003|260925021911599003|260925022911599003|261026140227099003|261021121427099003|261102123227099003|10067099003|261022075727099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: 8B3Pg4RWJEHAb/rXSC+nfxHjl6HcRhir6yDYrKxhZ8V95sGJlK3aOh6c8Op5LNgbp1tpAgtbfxq/8+CT5IQcaWQtfJ1Jr4+S0cFV36dXrL7COqzUUxwjDWxExDStAmm/grTc+OmOZFAIh4aoCE/p1N+dNzTalLJJ5WdyPGdwB2ZqdzSzEHHoMQdiFkb7nYP1jTIm6Jcwfjng64TMIQlaHreyqxTu6B2+V676TX3IEjXt3KvWlRhMpcbx9Uy++mWVf56YcBM3GO9ZexwHF7enubbiKPTiscL2UNNRDzY7c1DChdL7AoyQoZjpjR5xITExkf0SjgVFOmBLqGpeWDmz46AspoQ4DyeXF4IxoJNnLpGYAjv7JaRLS/atwSH3t5bf+5tkjOgIKrSsYSwRygdkZwAFdU1Oi/9Mhrj2P0KZeXG10cThECXHLvrvnwC21ASgxa138xc/Y2qTeRjUjT3vyGkvKj37X3U7elnD3iWbpgO4bWqDC/k048sYH1WowiFPui+OwguciMHKCbTZgQ8Mbbg5eE5HP2UfhjjV3NRulVcv10803dFGya9oXuUUVq+7KKnM5b9/OioG3qEIQye/6qMOuxeTGp8yUOPQ/D8JyLWMkc6E+5Z9ucbKOsPCAHHYtU3c23k7vh4m+YmRhNEtzhTE7MF1vXN+Cl4s2gzJ2v8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(260925021311599003)(261022105027099003)(261028144727099003)(261026121527099003)(260925021911599003)(260925022911599003)(261026140227099003)(261021121427099003)(261102123227099003)(10067099003)(261022075727099003)(261009223027099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pgZlpipZU0UHWrQJXrVQnbj7myqnV5j9OF5owsVJKW53gjgXlDhGMzDrFGT3?=
 =?us-ascii?Q?DigcY8QX9p+n6Pmjpg52qbqEQ7pEYQ9sPnBnyJU52ThOs/SoBaAFPSx/FzYD?=
 =?us-ascii?Q?Ls6dMirI7DQF24Gdn5B8dTdqmGxGjFcX4t7qhi4JrxLC4afnCjyel09YJZ6G?=
 =?us-ascii?Q?HcFhisjgaR8bv/AHAH002xjtG3zCS50h5WcnLSz0E0QprQUQ1b8KtZmCKY1O?=
 =?us-ascii?Q?XCUwbXd1dwiFEGevrXMGarSIycV9asOApNMsxRea6dwgKUDJYUgIC9xPRxob?=
 =?us-ascii?Q?PPil6wQItxn6Pwsq7OisnFTVvRodzFYMYvmD4jA4puH9xHhyjxGcyTt9qAdM?=
 =?us-ascii?Q?azJ4ucg1YTcTzw+f6/U3s8Ux/vHte5MA1uK9iHd0z0YRCXLb081TgvdyYjpp?=
 =?us-ascii?Q?gbp5diL/WzKBWMNgfc2/a+kmu3VIp+1Q/ULXJRpTKDXv/Bsi9Ad+kTA05Hfw?=
 =?us-ascii?Q?ZpbCnpWhsoSd//QUzVeIjdi2fEZngd3DCZ60/DJkXCAC7lkV8c6l5Zbe54cu?=
 =?us-ascii?Q?0F7+LBGZZ8bP3RzpciOcRH2ESmIlfvWM+xWbxhxs5bx5cdnGr6u1ToUxGokW?=
 =?us-ascii?Q?nDMM1AAb3gaFmv0LUchanOoc28ouf+looblTK4tqsmWGEkQSZo6D0H2BvMee?=
 =?us-ascii?Q?2johUE/HH0F43BUCGAMGxw7RI/WsSaXeCPLdwBNKgLjD+xO/pBUBaqlBhmUF?=
 =?us-ascii?Q?zoOMHs33oABooGzcWbs9xdO5qTZImeBXAYxuPlGuRp2EWa/pGNISt9vMwLun?=
 =?us-ascii?Q?Vj1vifdp1uiDWl10MZZbTrsnlU9ViKqjEjmbKdTlnL7toD9oamLuCKVRbLw3?=
 =?us-ascii?Q?RIIbpiEeY6X038eD0Ma4TP4x+2r0aId7EO4w+NEBKgoigP5ydiptPWiSi5zg?=
 =?us-ascii?Q?QL4rUxuRtd3UpZVQJxS7StaL6NqGLo+QLuOf5CQ+jXPs26MTRXRi2w2sTJUq?=
 =?us-ascii?Q?R7qAZqgw0Zt7cfiNRw0p9m29B/QtW6BN7JAaeodRxyNNTxNGH4v8QZSinyKm?=
 =?us-ascii?Q?eyz4DBW4NgNgytjNvnMebkP5p3JwMF2wfIS/49kQS4FBESBQ+08koLK9gO1/?=
 =?us-ascii?Q?uEJIQnjBd4MMzC/vWfhH/hIMIGAG8RSlHODgs0+Su0xqa+1Pjcg4JXSRGwPr?=
 =?us-ascii?Q?hSl5T4+5l+GRRHNS0NiArz18rytoF1s8CtHzUUB1OOXunx2oJMjDK40sQTOT?=
 =?us-ascii?Q?UtgNsc882lU06bH23F5FRTf9P4HtoZT15jimKMyROtYdjHFC/RN2bv+nEWhp?=
 =?us-ascii?Q?8TUXQ1YkgX7rONPC3QjkamV4+ID8k/ZmvDurzgk3yS0icdYdjO2YaTzYC8R0?=
 =?us-ascii?Q?mZj+EyBHnin/n0h7MqsRG3ayw7GX+Pdq15u5xu+0FC5JL1mfEaZlVw9dBoRO?=
 =?us-ascii?Q?SNsQUFFP+G0mB8lN17CBjEMqGd7cew88XmJQBwqE/SrFRMHH1X6kK+FViijS?=
 =?us-ascii?Q?ZC0MdwZMaJPNr0MxGSIQPidTHWu3fX5Joz52cRMhREkVKxO3UzyUKZ4e0yPZ?=
 =?us-ascii?Q?Cjs0KjaCbiq3NeRRXlWAF4qwsboJO0/gUQRLb96QzrDpyCFUNqwuHcZgYdBk?=
 =?us-ascii?Q?nIUdK67x3O8rgjPQpJC2TdjFC1TLIlCXFafrpWaH8GsSa9qHfztyq1TgfpQH?=
 =?us-ascii?Q?RSj1F3TeWaWgmS+TtEMpUm1+14uPL4vUE3rwZX3mCmmNEBVZEPklx/BRbGwp?=
 =?us-ascii?Q?reuCqyl/439y0kSFrB6ERE/nS74Cg8bs0qp4d5suE2A9Lhoj1jUy3Zuzbqg0?=
 =?us-ascii?Q?UEK8sEnPUw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec596e6-e3ae-4043-a647-08df575acde4
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:46:02.3592 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BYSBE9u2tMgFQ6nyB4R1K3crOXZ4F7gllTi43YVXX2jngO2EBAkDZiQBjA2TIuSzdxDQig3o+X/DrU1v6cRz9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB541543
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

The lpwdt module is used in some i.MX platforms, such as the 91,
93 and 95. This implementation supports setting up the watchdog
and the possibility of reconfiguration. Reconfiguration is done
by unlocking it and writing all the needed registers. The watchdog
automatically locks after reconfiguration. For now, the WINDOW
option is not supported.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/watchdog/Kconfig              |   4 +
 hw/watchdog/imx_lpwdog.c         | 292 +++++++++++++++++++++++++++++++
 hw/watchdog/meson.build          |   1 +
 hw/watchdog/trace-events         |   5 +
 include/hw/watchdog/imx_lpwdog.h |  74 ++++++++
 5 files changed, 376 insertions(+)
 create mode 100644 hw/watchdog/imx_lpwdog.c
 create mode 100644 include/hw/watchdog/imx_lpwdog.h

diff --git a/hw/watchdog/Kconfig b/hw/watchdog/Kconfig
index 55f77c5c84..30a17c4e6b 100644
--- a/hw/watchdog/Kconfig
+++ b/hw/watchdog/Kconfig
@@ -22,6 +22,10 @@ config K230_WDT
     bool
     select PTIMER
 
+config IMX_LPWDT
+    bool
+    select PTIMER
+
 config WDT_SBSA
     bool
 
diff --git a/hw/watchdog/imx_lpwdog.c b/hw/watchdog/imx_lpwdog.c
new file mode 100644
index 0000000000..7c9dbcc7c8
--- /dev/null
+++ b/hw/watchdog/imx_lpwdog.c
@@ -0,0 +1,292 @@
+/*
+ * i.MX LPWatchdog block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * Based on hw/watchdog/wdt_imx2.c
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "qemu/module.h"
+#include "system/watchdog.h"
+#include "system/reset.h"
+#include "migration/vmstate.h"
+#include "hw/core/qdev-properties.h"
+
+#include "hw/watchdog/imx_lpwdog.h"
+#include "trace.h"
+
+static bool imx_lpwdt_is_configured(void *opaque)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+
+    if (!(s->cs & IMX_LPWDT_CS_WIN)) {
+        /* Clear WIN bit because WIN is not enabled anyway */
+        s->writable &= ~BIT(3);
+    }
+
+    return (s->writable == IMX_LPWDT_CONFIGURED);
+}
+
+static void imx_lpwdt_update_timer(IMXLpWdtState *s, bool start)
+{
+    ptimer_transaction_begin(s->timer);
+    ptimer_stop(s->timer);
+
+    if (start) {
+        ptimer_set_limit(s->timer, s->toval, 1);
+        ptimer_run(s->timer, 1);
+    }
+
+    ptimer_transaction_commit(s->timer);
+}
+
+static void imx_lpwdt_lock(void *opaque)
+{
+    trace_imx_lpwdt_msg("LOCK");
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+    s->cs &= ~IMX_LPWDT_CS_UL;
+}
+
+static void imx_lpwdt_unlock(void *opaque)
+{
+    trace_imx_lpwdt_msg("UNLOCK");
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+    s->cs |= IMX_LPWDT_CS_UL;
+    s->cs &= ~IMX_LPWDT_CS_RCS;
+
+    if (s->cs & IMX_LPWDT_CS_UPDATE) {
+        s->writable = IMX_LPWDT_WRITABLE;
+    }
+}
+
+static void imx_lpwdt_refresh(void *opaque)
+{
+    trace_imx_lpwdt_msg("REFRESH");
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+    s->cnt = 0;
+
+    imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
+}
+
+static void imx_lpwdt_shadow_write(void *opaque, hwaddr addr,
+                                   uint32_t value)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+
+    static struct {
+        uint32_t cs;
+        uint32_t toval;
+        uint32_t win;
+    } shadow_regs;
+
+    /* The WDOG is not writable */
+    if (imx_lpwdt_is_configured(opaque)) {
+        return;
+    }
+
+    switch (addr) {
+    case IMX_LPWDT_CS:
+        shadow_regs.cs = value;
+        break;
+    case IMX_LPWDT_TOVAL:
+        shadow_regs.toval = value;
+        break;
+    case IMX_LPWDT_WIN:
+        shadow_regs.win = value;
+        break;
+    default:
+        return;
+    }
+
+    /* Clear bit corresponding to the written register */
+    s->writable &= ~BIT(addr >> 2);
+
+    /* Write final configuration */
+    if (imx_lpwdt_is_configured(opaque)) {
+        s->cs = shadow_regs.cs;
+        s->toval = shadow_regs.toval;
+        s->win = (s->cs & IMX_LPWDT_CS_WIN) ? shadow_regs.win : s->win;
+
+        imx_lpwdt_lock(opaque);
+
+        /* Indicate that the watchdog reconfiguration was successful */
+        s->cs |= IMX_LPWDT_CS_RCS;
+
+        trace_imx_lpwdt_msg("CONFIG SUCCESS");
+
+        imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
+    }
+}
+
+static void imx_lpwdt_legacy_reset(DeviceState *dev)
+{
+    IMXLpWdtState *s = IMX_LPWDT(dev);
+    trace_imx_lpwdt_msg("RESET");
+
+    ptimer_transaction_begin(s->timer);
+    ptimer_stop(s->timer);
+    ptimer_transaction_commit(s->timer);
+
+    s->writable = IMX_LPWDT_WRITABLE;
+    s->cs = 0x00002900;
+    s->cnt = 0;
+    s->toval = BIT(10);
+    s->win = 0;
+}
+
+static void imx_lpwdt_interrupt(void *opaque)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+
+    if (s->cs & IMX_LPWDT_CS_INT) {
+        s->cs |= IMX_LPWDT_CS_FLG;
+        trace_imx_lpwdt_msg("INTERRUPT");
+        qemu_set_irq(s->irq, 1);
+    }
+}
+
+static void imx_lpwdt_expired(void *opaque)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+
+    if (s->cs & IMX_LPWDT_CS_EN) {
+        imx_lpwdt_interrupt(opaque);
+    }
+}
+
+static uint64_t imx_lpwdt_read(void *opaque, hwaddr addr, unsigned int size)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+    uint32_t value = 0;
+
+    switch (addr) {
+    case IMX_LPWDT_CS:
+        value = s->cs;
+        break;
+    case IMX_LPWDT_CNT:
+        value = s->cnt = ptimer_get_count(s->timer);
+        break;
+    case IMX_LPWDT_TOVAL:
+        value = s->toval;
+        break;
+    case IMX_LPWDT_WIN:
+        value = s->win;
+        break;
+    }
+
+    trace_imx_lpwdt_read(addr, value);
+    return value;
+}
+
+static void imx_lpwdt_write(void *opaque, hwaddr addr,
+                            uint64_t value, unsigned int size)
+{
+    IMXLpWdtState *s = IMX_LPWDT(opaque);
+    trace_imx_lpwdt_write(addr, value);
+
+    if (addr == IMX_LPWDT_CNT) {
+        s->cnt = value;
+
+        if (s->cnt == IMX_LPWDT_REFRESH_KEY) {
+            imx_lpwdt_refresh(opaque);
+        }
+
+        if (s->cnt == IMX_LPWDT_UNLOCK_KEY) {
+            imx_lpwdt_unlock(opaque);
+        }
+
+        return;
+    }
+
+    if (!(s->cs & IMX_LPWDT_CS_UL)) {
+        return;
+    }
+
+    imx_lpwdt_shadow_write(opaque, addr, value);
+}
+
+static const MemoryRegionOps imx_lpwdt_ops = {
+    .read  = imx_lpwdt_read,
+    .write = imx_lpwdt_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        /*
+         * Our device would not work correctly if the guest was doing
+         * unaligned access. This might not be a limitation on the
+         * real device but in practice there is no reason for a guest
+         * to access this device unaligned.
+         */
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
+static const VMStateDescription vmstate_imx_lpwdt = {
+    .name = TYPE_IMX_LPWDT,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(cs, IMXLpWdtState),
+        VMSTATE_UINT32(cnt, IMXLpWdtState),
+        VMSTATE_UINT32(toval, IMXLpWdtState),
+        VMSTATE_UINT32(win, IMXLpWdtState),
+
+        VMSTATE_PTIMER(timer, IMXLpWdtState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
+static void imx_lpwdt_realize(DeviceState *dev, Error **errp)
+{
+    IMXLpWdtState *s = IMX_LPWDT(dev);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+
+    memory_region_init_io(&s->mmio, OBJECT(dev),
+                          &imx_lpwdt_ops, s,
+                          TYPE_IMX_LPWDT,
+                          IMX_LPWDT_MMIO_SIZE);
+    sysbus_init_mmio(sbd, &s->mmio);
+    sysbus_init_irq(sbd, &s->irq);
+
+    s->timer = ptimer_init(imx_lpwdt_expired, s,
+                           PTIMER_POLICY_TRIGGER_ONLY_ON_DECREMENT |
+                           PTIMER_POLICY_NO_COUNTER_ROUND_DOWN);
+    ptimer_transaction_begin(s->timer);
+    ptimer_set_freq(s->timer,  s->freq_khz * 1000);
+    ptimer_set_limit(s->timer, UINT16_MAX, 1);
+    ptimer_transaction_commit(s->timer);
+}
+
+static const Property imx_lpwdt_properties[] = {
+    DEFINE_PROP_UINT8("freq-khz", IMXLpWdtState, freq_khz, 32),
+};
+
+static void imx_lpwdt_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    dc->realize = imx_lpwdt_realize;
+    device_class_set_legacy_reset(dc, imx_lpwdt_legacy_reset);
+    device_class_set_props(dc, imx_lpwdt_properties);
+    dc->vmsd = &vmstate_imx_lpwdt;
+    dc->desc = "i.MX LP Watchdog timer";
+    set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
+}
+
+static const TypeInfo imx_lpwdt_info = {
+    .name          = TYPE_IMX_LPWDT,
+    .parent        = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(IMXLpWdtState),
+    .class_init    = imx_lpwdt_class_init,
+};
+
+static void imx_lpwdt_register_type(void)
+{
+    type_register_static(&imx_lpwdt_info);
+}
+type_init(imx_lpwdt_register_type)
diff --git a/hw/watchdog/meson.build b/hw/watchdog/meson.build
index 5edae65a36..a71dd4b455 100644
--- a/hw/watchdog/meson.build
+++ b/hw/watchdog/meson.build
@@ -7,5 +7,6 @@ system_ss.add(when: 'CONFIG_WDT_DIAG288', if_true: files('wdt_diag288.c'))
 system_ss.add(when: 'CONFIG_ASPEED_SOC', if_true: files('wdt_aspeed.c'))
 system_ss.add(when: 'CONFIG_WDT_IMX2', if_true: files('wdt_imx2.c'))
 system_ss.add(when: 'CONFIG_K230_WDT', if_true: files('k230_wdt.c'))
+system_ss.add(when: 'CONFIG_IMX_LPWDT', if_true: files('imx_lpwdog.c'))
 system_ss.add(when: 'CONFIG_WDT_SBSA', if_true: files('sbsa_gwdt.c'))
 specific_ss.add(when: 'CONFIG_PSERIES', if_true: files('spapr_watchdog.c'))
diff --git a/hw/watchdog/trace-events b/hw/watchdog/trace-events
index 5963943d5d..f6b332c921 100644
--- a/hw/watchdog/trace-events
+++ b/hw/watchdog/trace-events
@@ -23,6 +23,11 @@ imx2_wdt_write(const char *qom_path, uint32_t addr, uint16_t data) "%s: [0x%" PR
 imx2_wdt_interrupt(const char *qom_path) "%s"
 imx2_wdt_expired(const char *qom_path) "%s"
 
+# imx_lpwdog.c
+imx_lpwdt_msg(const char *func)    "%s"
+imx_lpwdt_read(uint64_t addr, uint32_t value) "addr 0x%"PRIx64" value 0x%"PRIx32
+imx_lpwdt_write(uint64_t addr, uint64_t value) "addr 0x%"PRIx64" value 0x%"PRIx64
+
 # spapr_watchdog.c
 spapr_watchdog_start(uint64_t flags, uint64_t num, uint64_t timeout) "Flags 0x%" PRIx64 " num=%" PRId64 " %" PRIu64 "ms"
 spapr_watchdog_stop(uint64_t num, uint64_t ret) "num=%" PRIu64 " ret=%" PRId64
diff --git a/include/hw/watchdog/imx_lpwdog.h b/include/hw/watchdog/imx_lpwdog.h
new file mode 100644
index 0000000000..5852f1b609
--- /dev/null
+++ b/include/hw/watchdog/imx_lpwdog.h
@@ -0,0 +1,74 @@
+/*
+ * i.MX LPWatchdog block emulation code
+ *
+ * Copyright 2025 NXP
+ *
+ * Author: Simona Toaca, <simona.toaca@nxp.com>
+ *
+ * Based on hw/watchdog/wdt_imx2.c
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef IMX_LPWDT_H
+#define IMX_LPWDT_H
+
+#include "qemu/bitops.h"
+#include "hw/core/sysbus.h"
+#include "hw/core/irq.h"
+#include "hw/core/ptimer.h"
+#include "qom/object.h"
+
+#define TYPE_IMX_LPWDT "imx.lpwdt"
+OBJECT_DECLARE_SIMPLE_TYPE(IMXLpWdtState, IMX_LPWDT)
+
+enum IMXLpWdtRegisters {
+    IMX_LPWDT_CS  = 0x0,   /* Control and Status */
+    IMX_LPWDT_CNT  = 0x4,  /* Counter */
+    IMX_LPWDT_TOVAL = 0x8, /* Timeout Value */
+    IMX_LPWDT_WIN = 0xC,   /* Watchdog Window */
+};
+
+#define IMX_LPWDT_MMIO_SIZE 0x10
+
+/* Control Register definitions */
+#define IMX_LPWDT_CS_STOP        BIT(0)                 /* STOP Enable */
+#define IMX_LPWDT_CS_WAIT        BIT(1)                 /* WAIT Enable */
+#define IMX_LPWDT_CS_DEBUG       BIT(2)                 /* Debug Enable */
+#define IMX_LPWDT_CS_TEST        (BIT(3) | BIT(4))      /* Test */
+#define IMX_LPWDT_CS_UPDATE      BIT(5)                 /* Updates Allowed */
+#define IMX_LPWDT_CS_INT         BIT(6)                 /* Interrupt */
+#define IMX_LPWDT_CS_EN          BIT(7)                 /* WDOG Enable */
+#define IMX_LPWDT_CS_CLK         (BIT(8) | BIT(9))      /* Clock */
+#define IMX_LPWDT_CS_RCS         BIT(10)                /* Reconfig Success */
+#define IMX_LPWDT_CS_UL          BIT(11)                /* Unlock Status */
+#define IMX_LPWDT_CS_PRES        BIT(12)                /* Prescaler */
+#define IMX_LPWDT_CS_32EN        BIT(13)                /* 32-bit */
+#define IMX_LPWDT_CS_FLG         BIT(14)                /* Interrupt occurred */
+#define IMX_LPWDT_CS_WIN         BIT(15)                /* Window mode enable */
+
+#define IMX_LPWDT_REFRESH_KEY    (0xB480A602)
+#define IMX_LPWDT_UNLOCK_KEY     (0xD928C520)
+
+#define IMX_LPWDT_WRITABLE      (BIT(0) | BIT(2) | BIT(3))
+#define IMX_LPWDT_CONFIGURED    (0x0)
+
+struct IMXLpWdtState {
+    /* <private> */
+    SysBusDevice parent_obj;
+
+    /*< public >*/
+    MemoryRegion mmio;
+    qemu_irq irq;
+
+    struct ptimer_state *timer;
+    uint8_t freq_khz;
+
+    uint8_t writable;
+    uint32_t cs;
+    uint32_t cnt;
+    uint32_t toval;
+    uint32_t win;
+};
+
+#endif /* IMX_LPWDT_H */
-- 
2.53.0


