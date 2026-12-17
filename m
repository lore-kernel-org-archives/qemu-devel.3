Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4288D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AUZqyltI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8IR-0001JU-Ab; Thu, 17 Dec 2026 05:01:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IO-0001Hx-4C; Thu, 17 Dec 2026 05:01:08 -0500
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe8IJ-0007Yn-V2; Thu, 17 Dec 2026 05:01:07 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0mc5edtrmgLidjotXkg6Ejy1eIMPiQoL/upWBTSVkfbXJl90Mu4C3zlawpXsHHYGphGZfxyRxrxTeoNeqFObIZSqUmGz288ZcmAM6zYxdntIP7o9HXUnLcAkMS05TNYKnETn/DOYvU60MiB0JLk/Ltmo+BHbIXOmKXc1JDGbksQNeKn0crsojBmCb8aMJ0eN0+mIvU5Z/fLsvwRte6G5qsTG1uEsUgs2AsKPv+fQ9hVQu4BNwGSEXZK24+VHwKt1rtUW60VFHzmHHbIF8Bc+RhAgTsM3T4i1TpxksDApbjWEldn7jYdlm4B+D/eL3v+N8pQtg6qaZLp0RBMq8avLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bbUPKBMhu1cF7/nvON6/ALFrcL25zLhgWSqlO0033WA=;
 b=Dyrr3JO4mGfn6B36bBW6rajemjr1bP+e72+pmLHnSvltoC6enmGbWmub+0wvtnZ9EcMx2syEtelUSmPJkzQQMUZ0batUJA2H0RjssgUxNooqWQpx+kPelQ54/NMTSr7z8s5c7HN4LYLxmsmQF0tPZRTf9mm0Q7HogOyG87wsXGsTDkOzv6xq2HrwAWHLCFAO68l08aP+BzylD7wIT++VKVka+/Har2LHm+LodCI1YGxDs4jcyLIOkvYZqr7KW4wyjX63q6K8i7bBpB7C4VQO7SGmBV5IlJBwOdJ5tXg3T0oJK7Ifl22BecAln7+0MkWygqurTiIw7eruPE3QXZoPjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bbUPKBMhu1cF7/nvON6/ALFrcL25zLhgWSqlO0033WA=;
 b=AUZqyltIts36JQuIrEVNXqGClIxF39t+Ki5NcW2d8h+d97GehYPc6AGkod/OuCGzpk02CKdO9W26985pMHsM3fAbUdk7hwRDrSS3qhvOcYPvWp7AY09zh4UPe4Zfq/gdAxuuhfcduspojP+/2LLf/TvKS+JuRa/SFl5C7CV5ya7/XAUwUxI1UhVfqo4RM7f0FPz+bXoZ/F0zS9GQFZxBHXKL23IBf49QddDe+/+oNUJ8EEDzurOFHSIn8Y13dBXxBy86SNDcScuuvA53t00QeXrKgPoReBV048IiAdf9etP3bfHSq+q7EN35bPWzgYc5JGMuwgw4vQ3pEYgf2xuAyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by VI0PR04MB10637.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:00:59 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:00:58 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 6/7] hw/watchdog: Add i.MX LP WDOG implementation
Date: Thu, 17 Dec 2026 12:01:14 +0200
Message-ID: <20261217100117.2401617-7-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0292.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::8) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|VI0PR04MB10637:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4a484cf-2d12-439c-8e14-e4ebf57c7efd
request-id: a59b4354-b7d0-4ba3-a5ed-08df5c24a645
X-MS-Office365-Filtering-Correlation-Id: a59b4354-b7d0-4ba3-a5ed-08df5c24a645
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|23010399003|1800799024|366016|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8cRjqAPwRJkK8UB5ji4vbqn0YVf6DVP6Wr2q/59Gh0Nw5Ri1q6YSMTtfesKWYyWxNt0FU8XHrjCUCDFkq/LjtyqMB9NWI3MLTnBa3sIAdgAtWaVTO3QrvU2NxGnNEw+kCEFZGhyOLQgWd1g5XX12dEl3YwTkLuZFmEkk5m9WFArj7CyaamCF6TM2SN37f5aCBUjHPMCoeeVBGQbhu3kvrNToAsmLKjoXLdxO1FQidshU9DS614BxUFDYq8PkeVhWOrTmkul+a3K4xeEp9efB81wTvfX3jgLKjz5L350KbI7u+Gl47YvQG6raWAKJ5yy9ZsQ99BZk6SXB0Xug1dMnRxO+wa36dL2uGfhtqae+QIbU0FLvA7oWzR++Jv3cD+CW42WUIPceyqMnWJ/7xA7knnKwx78qdS+DUmc5U/0KVJqBtIcFs1lQrGjdPHantITypkbyjlPwH2ObmKDzW917fGlfLdcZdquB4EYxsDIeQo8EFczsLxfa0XNzDd5BR1AxYAKy5Xh32Tg/Fbl0radPj0Vq+jdzUzv052tuP5IrsYjfMvZFTe3pqO3liL9/uh9mpfV/djwvY3gAQhMq87QNqtxnDkZ+J7GRA82/0lkSyRqBchEt4KPm4UwRndPWKpHMS9qI1DGT9fVUNBIwCVrnFY25Spnn41rT2dXqenCpfuI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MVPSsfksVHWXfhh0E1UGHgSwxtzx4isAkspfOT0maOd2AE/0/HuKOV0fSdE0?=
 =?us-ascii?Q?ZRjYILOsf0BqNCds2TBj+DisYyQOuIJk4+P10911T4ctt7cudertAJiiMtuG?=
 =?us-ascii?Q?+kWltpG3G3EQ0+oimvlxpUQ5Ooq4JhQQXi7fnY/61/MUkDFfb5qXmwGb/liv?=
 =?us-ascii?Q?JlqXVhGrEYkn3moHht88P3ZDgPpGDUSa5HIVW/BdelKdou/0oV2BX63m7uRI?=
 =?us-ascii?Q?IZCLzHpRrrLJOSkP96VFw9VnPmUFBZDVHIAVKAC3t/q24HhyHXGbzBWkbdBj?=
 =?us-ascii?Q?T7GZ4OxGIq96+g8o2ZH02Hd+rN13CUEPk8BhloA+3AiPw6iaJ0WhXXmANNJh?=
 =?us-ascii?Q?KIYpghL5thgEXM6ODmwq/rwIcC4DAq0TuuyjopKNaVv1raVyXEQYg+LHfSnw?=
 =?us-ascii?Q?+NppN0yurEKZWKd/42FNKHsmn0GtJqIH6Gs2++iqHMLM0TI7W8QZQjcpEg+t?=
 =?us-ascii?Q?iFyRRElFeZQXzPPKsf8z643EbOxbzgvd4GUEto52xWk/Iyf4xBcuDwrZM/Ci?=
 =?us-ascii?Q?JnDl8dqAT6ffoWgjeC3XSmL5TO4emuhhpUeY9+O1MvgYfdHAQ9zwzt+M//KL?=
 =?us-ascii?Q?5qCC6xgfiIL0p/F/6BWriSfiA0nWdUx0Z2cWirugmLiZrkmucLWVmXjChPgD?=
 =?us-ascii?Q?zJszVm2CzD1Ay7Yn6sDZty+vGQoSSvwhs0nDlM0vH9e5VVXO9x0hY+b8+0mI?=
 =?us-ascii?Q?f7Oyye4vLM8HVEoszAcr4I+LV6ZtNzKpw1bv4QZgRcTiIVIBFvpbxi0nz+Gx?=
 =?us-ascii?Q?fPa3KcrmjuQdB7EyRb6+JXUEhvqvpFJUkspeHSU6IltfE9IZO85ZZ3RkhBg/?=
 =?us-ascii?Q?U2VwSQFkpL7G2vFGiqUYumcb4eoN2qMTBTQHSKnltyV83CRDpjGg9QHiMubT?=
 =?us-ascii?Q?zZcj+p1dUw9/IdmR8m1vNffWPopSgo8P0oQmoFcXEzIaUKoRpgvedKM3yFoX?=
 =?us-ascii?Q?CCKoRBET+10YkrhmnrTPCPcXYQXBeh+H55252LeVzlQ98bLxR7zuZwSxvmc7?=
 =?us-ascii?Q?Di+Gk9xf+lwvN++R7NHL6k+8G05qx5W3iFVuwL2mjPcCaMChUA6lmdSermNk?=
 =?us-ascii?Q?oh2nKjebbQfln7u03JyDRg20PK35mr+uoPIUL3PcKVOpG3DJwHoGVVPhuio2?=
 =?us-ascii?Q?lLRNuYG/v2FOwCT4G1FYEBGOHAoyIrqUInoiOlOWg58sZpyTtlVf5lA7TXXz?=
 =?us-ascii?Q?bSOtqVHdf3UiXIpX4tMX8aS/6yBQ+3kej0a8ZqO7Mmo/R0sd07vGCUDsqUmH?=
 =?us-ascii?Q?tP5Z9gaR8t2LqT9Df/3v70AMDKjya0iBjh9cNhVvlc3W5MJ9o3OGikICDMGp?=
 =?us-ascii?Q?ZuxxXNKBjDPmEv+mbBrf9nwcS+DmrtA/azi9938soHYXfmmYa98Ijzfiw/5V?=
 =?us-ascii?Q?5dIYqEufmYJZWYMEBvVsHDdRzUbwPp8Gqf5Vv7TfUjL0vhODFp1/skkCJZ4l?=
 =?us-ascii?Q?7Dy9wXskfD2NbwUwnm+0IrOTAa5blSOC/RHFnrMdc9ml9BjKOvIO3jg9PkvT?=
 =?us-ascii?Q?v7qdYdSXYQgdvPmFsKKXUy69HGcX9Etb2Onns+QhaokJdMJ6849EmwK+9goH?=
 =?us-ascii?Q?DSDkmOTkbLU5KdEl3127fxomnXV43zLQtvw1cUACIh/RWfKOjcnAOZUt8R01?=
 =?us-ascii?Q?nijvQD/7KSLmRnBgOtKmbyacsYLk6MWELcCxCaRkQ52rwz4wfJtrg27V2l2S?=
 =?us-ascii?Q?SurBWJGoABOJfeK3emoV5s0DpUZUIj92uk6JGDfVgVU/vuuVRwxrFTPM9cTM?=
 =?us-ascii?Q?fhIfAKm65w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a59b4354-b7d0-4ba3-a5ed-08df5c24a645
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:00:58.9442 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +NBX4LQiKK1RjJ5HsZyXQHz/lxvVr/c9UIPpo+p1SZ33YSaNQ/MhtwWO2oGKNeexsvPmq079S/depLCsRZzfag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10637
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
 hw/watchdog/imx_lpwdog.c         | 309 +++++++++++++++++++++++++++++++
 hw/watchdog/meson.build          |   1 +
 hw/watchdog/trace-events         |   5 +
 include/hw/watchdog/imx_lpwdog.h |  78 ++++++++
 5 files changed, 397 insertions(+)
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
index 0000000000..cc6939ab6d
--- /dev/null
+++ b/hw/watchdog/imx_lpwdog.c
@@ -0,0 +1,309 @@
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
+#include "qapi/error.h"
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
+    /* The WDOG is not writable */
+    if (imx_lpwdt_is_configured(opaque)) {
+        return;
+    }
+
+    switch (addr) {
+    case IMX_LPWDT_CS:
+        s->shadow_cs = value;
+        break;
+    case IMX_LPWDT_TOVAL:
+        s->shadow_toval = value;
+        break;
+    case IMX_LPWDT_WIN:
+        s->shadow_win = value;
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
+        s->cs = s->shadow_cs;
+        s->toval = s->shadow_toval;
+        s->win = (s->cs & IMX_LPWDT_CS_WIN) ? s->shadow_win : s->win;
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
+static void imx_lpwdt_reset_hold(Object *obj, ResetType type)
+{
+    IMXLpWdtState *s = IMX_LPWDT(obj);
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
+    s->shadow_cs = 0;
+    s->shadow_toval = 0;
+    s->shadow_win = 0;
+
+    qemu_set_irq(s->irq, 0);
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
+    if ((addr == IMX_LPWDT_CS) && (value & IMX_LPWDT_CS_FLG)) {
+        s->cs &= ~(IMX_LPWDT_CS_FLG);
+        qemu_set_irq(s->irq, 0);
+    }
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
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(cs, IMXLpWdtState),
+        VMSTATE_UINT32(cnt, IMXLpWdtState),
+        VMSTATE_UINT32(toval, IMXLpWdtState),
+        VMSTATE_UINT32(win, IMXLpWdtState),
+        VMSTATE_UINT8(writable, IMXLpWdtState),
+        VMSTATE_UINT32(shadow_cs, IMXLpWdtState),
+        VMSTATE_UINT32(shadow_toval, IMXLpWdtState),
+        VMSTATE_UINT32(shadow_win, IMXLpWdtState),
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
+    if (!s->freq_khz) {
+        error_setg(errp, "%s: freq-khz must be non-zero", TYPE_IMX_LPWDT);
+        return;
+    }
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
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->realize = imx_lpwdt_realize;
+    rc->phases.hold = imx_lpwdt_reset_hold;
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
index 0000000000..dfaefdf995
--- /dev/null
+++ b/include/hw/watchdog/imx_lpwdog.h
@@ -0,0 +1,78 @@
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
+
+    uint32_t shadow_cs;
+    uint32_t shadow_toval;
+    uint32_t shadow_win;
+};
+
+#endif /* IMX_LPWDT_H */
-- 
2.53.0


