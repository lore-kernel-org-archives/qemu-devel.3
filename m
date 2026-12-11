Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC320606A338
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=CHDQ0NQa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKm-0004vf-E3; Fri, 11 Dec 2026 02:46:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKS-0004qp-Ig; Fri, 11 Dec 2026 02:46:09 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKO-0007br-FZ; Fri, 11 Dec 2026 02:46:08 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bIzOlorrF7B7U3utiDjUy+iWRO6n3hsbBrN7KOHPOOXRgZwyDwGCDtW3LqQusPCeuc5h6c/U3Y7xML/FAGS25/eRZvAWCkLuFA50/VvxS7N3+xaKktYjqMEpRpEPkzye1EM0G1uxe32cPVsc+3fRrmgRNhmXDpiSSnCVZpfciJPzoH1WDFCwCPeda6jd/F30qWu71wpNYtBi61BQ86s2XGnPbe3hJj9pKYSJpiPtikjuBVjLiXmTQsIAeCov4keZ22Ms4Zo7zv0Kh8aNR/eCUEpMuJj4hktTbQsIzWy0Ctr4iYQ+It1ZF7tim9HpSGSzpN64ZhMZ7UAotV0u/3FC5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2wnnvsggq6JHfDoiQzh13IWvDgywskIOkqGzHR/jtto=;
 b=rEsPDCNGbPLc0am3EHqlYe3/Xmch/AQikA5ChLdXRfmhbgn13QJWrmUUQ0K+OGb0FIg1ACooMkZVNGYS8o7PsuGTxsKZg1JRpNE5rLSmD4xdS0PlZ9KrCbI+g6/QycO8F/LmIQhRLsvJAqxPMC5WCUVZaFbM3rHWVUsOumeSe9+PI6mSxu0An008L8pyWcGapFIkBWGONu0MeQIsyNGfbc0pgbeZagbJwzXefrUehMLn1JrHuG46zzXnkCNyi7Ub35QlUDornXJRl/a1IADXkFPHyWfW2Pe1kCkyEkwcL6HqrkV+EXVKOUXhRCePyOsPvvQEyF9izG7hq+wSNa8WwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2wnnvsggq6JHfDoiQzh13IWvDgywskIOkqGzHR/jtto=;
 b=CHDQ0NQa6o7YsrMBWrqC1UIiyp70wOBukLmZsQmc3Qq5rxn5GrNs7bRNRriejCSySwxJTyRzDcyuWyAngEspi2I+TAo5s/EFjjfaZWnCflpTbaNu+O+Hmu/kS2MldYdwKcvMqhXNNtQcJFlTzLKIZ3mycZSO8yGchwmFaTglszyU2rHxBA8hRROXzmFb3UWVPSHPqYUGQUDe0rh7Dq3Efclc1jNEhLkmQbORkvsNaarUfaMXRgOGbSm26ufRwdLD4EnMi41BfMPGOJuayJObxf3eoFakaUbUddEO6iSUlUmmaBiNHIlIRV99Fh6TCDdr2urXk4EmuAjtdR/UQO1Qtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by MMZPR04MB492244.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:46:00 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:46:00 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH 5/9] hw/char: Add i.MX LPUART implementation
Date: Fri, 11 Dec 2026 09:46:33 +0200
Message-ID: <20261211074640.1458998-6-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR06CA0634.eurprd06.prod.outlook.com
 (2603:10a6:20b:46f::21) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|MMZPR04MB492244:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7b76e14a-db12-4abf-832c-72984cd5d3a5
request-id: b3780f84-cd25-466e-f9a5-08df575accc0
X-MS-Office365-Filtering-Correlation-Id: b3780f84-cd25-466e-f9a5-08df575accc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|19092799006|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|56012099006|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 98bHlbjtyMbUzGCeNVFZqGKLSMiu+9JghAsz6ZYGkoPpKRL24QcVj0GDFR+RlAPTdqU9H8nIdEMVPH3MOYYRW+y7UOOh7tTqir/g9KmdW3h5Yio9JH8ICFd+FpSThojNJUNGtjX9x26Wg/NKcybWJjlRSescThcb6YeiBKU4SkCTo3hJGHT2ZV7MLfCQZjOOt1Le4Ek/U6f+qp8M6uc8sNmHs2+6Mn55ItfnaZXgjfTZ6VkvabWNWiEWllYEKNZV4NjF9z7DMuNmyOlOQ0u9wDPA6CXDBKWRPeBgafNGR3Sy+QwgdwZqIsv0+RY4qjs+hmqV0rt7Ml5gXA0o4DYLb1CQzlTN7r+32tRWzEiFtb6ctc1qP8Ywx2swYGxk1bzsYadQCq+jhAsVFHBBoUlqVdBt3zec1IyItvE2HlswFm3R+hWFi3udNwtZi8HnKYSYRNq9NPjattACkgAfGNbrRjHd1b1wS0Yq4ePvYrg+BW8g8pCdt+vzhubasaNCpukHmdO5lHvJ1f1MgDg1EHFyWKtsk6iTTsDCxE8F2bqbSedibA5jG3jlvBOhe2+ffqMM74cJT4xePXNWJvfgqUskY4C2oLHSLi4UIJtncUVvyYjb142QxMHYXngR6TFRLVsr2CY7fvB4BKC9LvSgK3R0SoXGmVCLtQ8WKUyLiV0kZTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QEkjJlwu9URUgenltEw/wRaDkqzwT44E41Y0fH2eDiDrlxdmKk/yKtJP/16+?=
 =?us-ascii?Q?p9ZL4YwS1Sqa11jQZZz9Su+dgAKN1idfED0TEMM2wrt1e17eLXSCxjuLeyYD?=
 =?us-ascii?Q?59R8VWTBjDjlUG8jQS3r9CaVcDml3Lr2iKVYdcC/fCptS5eip2YGnKqGUlcv?=
 =?us-ascii?Q?oKugFWl3JHj5kYLTXtGJZ+g8PXtAgAVWpd7pT9+KiA8LaXj4szy23ghRzJbD?=
 =?us-ascii?Q?LvDMZmjkNWYUJnh1iDc6fn2XJb4CD+wNztZ7zqoXuqWHCSy0MR0ijAHLA1dl?=
 =?us-ascii?Q?yinYYVqFrhonqA0Dohmk4Bd6fyJg4aHACwkrBF59t5Tjwjtuk6dpOWBjVIRk?=
 =?us-ascii?Q?UZkHcbYhbxzsPCeS6NC1HEp+x0DSSDmaCGKOvs6wivNuvu4gESiPuL0K9XgO?=
 =?us-ascii?Q?P1ednbVhTOSo9HN0LCfbadTM6QaxlvozHEt9ze9wbzf1xGSqDTIMziDQuNUE?=
 =?us-ascii?Q?HPUCczDiE8QIZ8cyQSUN7yPomU+Ucgs2gCYbAq9CUFFeIfeT7dHU7DJuaS4R?=
 =?us-ascii?Q?Y+2EA9egLlmWVX+7GgEzsltYEfzqbNyCQ97awlogMxiSAOs6NENSBDyB96vm?=
 =?us-ascii?Q?nwPqjFgflwWk8/4kRxbvf9C8HBEZ/yQL44nJ99C9NKJ1sqSlnvaP84IJz3og?=
 =?us-ascii?Q?W6k35jTV9F0BIHzlZ1aWR4Y1a8T2LRHCsO1iTifaWffMmHqejTCBNS7EP81p?=
 =?us-ascii?Q?nrcemHNVoWc4OwniwwOp3zzCE4UWySBjtAukZlVObqJ3zCmReOMQ50mNjyf8?=
 =?us-ascii?Q?NvsfykENpyMVUN2YSFEfnW5Z6jUFmeSWpodmOxnVBC1uc7LOtgXyOYNQDpHh?=
 =?us-ascii?Q?mS9gofG3EEroJXOQ0nUOnSSaVGCLKnBEWkLhFOdWpZsuXhrezFH4BVudWr1G?=
 =?us-ascii?Q?IjbUFuc7ffQmm3WlgOfJ8JFBH04z7uzWpR2Fd+EzCbuUlmXa+LyHafzp/YV7?=
 =?us-ascii?Q?8aPlu7hcbPPgbpaE2ELVPkMH3q9VmpV2tPu8LmBL/RFLSiMUxfIrT17Kze9x?=
 =?us-ascii?Q?4YpHJC4lFnc5r5PLclApHsRqGRBxiXP5DpkiNyLAi1H4TlNdk4nTTruygD6d?=
 =?us-ascii?Q?bpzzs+5ggOpM3voRW2R3b6eMkmnDGH/mcyRWKz/6LS1KdpBKl4BLsiMB8NXo?=
 =?us-ascii?Q?Z9/IQQsUBE0SvJKsN1AWGPgIhqc8uKsIjANtrMxVx+QazlIBY4f3dN22gcVU?=
 =?us-ascii?Q?NEhsjtTY0wf02mHPtS+zn1IRSWMnA6FjJYdRYrmNNFLtYy78sVCBL7bhuLPc?=
 =?us-ascii?Q?CxJA/WN+oAUmcE06QjaOZCJm+rnT6rtjdnoQb5JBxcDoF4PDqnH4jILx/oGr?=
 =?us-ascii?Q?z5ZbvgLIwdX7cWgFrVVkX5n07NBERh5M7uUVoJnofVoblNCb1Rg2FzYDyIOL?=
 =?us-ascii?Q?kdQv2vfRwS9Nx/ACo8ofOXfe1sR0EvTPzSqH/DsQH3pvWUnJcw2Cwb/4OPIe?=
 =?us-ascii?Q?mgEkaR8xTRvrrI+x1c2JJmKEd8VPzv6TmRJtBF0XW65gnaNrmSdSUe+CzHyw?=
 =?us-ascii?Q?WGJo2+n92nr114zZgDChRxvZ42U8KBxZhZYh98kZ4xhwBOGu86rZnY9lQ418?=
 =?us-ascii?Q?kRkwNiedbLm5a6PZYGJ4iu+RSRxyddGhqcgubATxhbRgRNQdB2RYJvx2Jov3?=
 =?us-ascii?Q?gIDzcboyro1VR9QtS2aZJOswwx5002hE6hzxmAkgeu+q6QvFcE/dBdts14E5?=
 =?us-ascii?Q?R4j0DAJD2QjdH4hX/HdH9CFi6euSHACo0HR8OVoyYfUztuknmL9L0KzVEDaq?=
 =?us-ascii?Q?GUhzmeeYKw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3780f84-cd25-466e-f9a5-08df575accc0
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:46:00.5083 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0E1C1OPARXH+U4EMoZKqYXzancaZaW29yeyihY3xlnllgZk05BSQWVzQCbA0FazKyxOMCX7YFjKkrCpWHYB33w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB492244
Received-SPF: permerror client-ip=2a01:111:f403:c207::3;
 envelope-from=radu.pascale@nxp.com;
 helo=MRWPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 SPF_HELO_PASS=-0.001, T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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
 hw/char/imx_lpuart.c         | 540 +++++++++++++++++++++++++++++++++++
 hw/char/meson.build          |   1 +
 hw/char/trace-events         |   7 +
 include/hw/char/imx_lpuart.h | 174 +++++++++++
 5 files changed, 725 insertions(+)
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
index 0000000000..15e93f0435
--- /dev/null
+++ b/hw/char/imx_lpuart.c
@@ -0,0 +1,540 @@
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
+static void imx_lpuart_reset_at_boot(DeviceState *dev)
+{
+    IMXLpuartState *s = IMX_LPUART(dev);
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
+static const struct MemoryRegionOps imx_lpuart_ops = {
+    .read = imx_lpuart_read,
+    .write = imx_lpuart_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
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
+    imx_lpuart_reset(s);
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
+
+    dc->realize = imx_lpuart_realize;
+    dc->vmsd = &vmstate_imx_lpuart;
+    device_class_set_legacy_reset(dc, imx_lpuart_reset_at_boot);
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


