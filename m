Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A3E606A331
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=j8q/Rkko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhuK-0008JG-Pi; Wed, 02 Dec 2026 05:49:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhuJ-0008Iv-Oh; Wed, 02 Dec 2026 05:49:51 -0500
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com
 ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhuG-0003de-R0; Wed, 02 Dec 2026 05:49:51 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LKDO/5auYED4ZekWNL9zins4SBmYAc30IJ/O+GoA1b9TEFnsr/E0ZG2oHf6r8W2z0U3EhO4v2ikPbVLn8kNwjBkoLRazK/aQOJxaFCXKFUXUq7COdzaeG/Ocs+pNUf9sg9QldoJJu41dY+lybY4PpxHhzIMVqTKgaVwJ1giK0E53ikzURyqGg10bpRBFjxSjPJu0zikwloYpTatUuAd3YKI6TNvGjatoclLRYzlDubDjZ6VDQoxSHwuw0DzlW468zymzhLwaSogw40BewbkyPneIZcHu9hC2+p4aHgwafTRLcwFkcVDtscPE9/wHcgnU9rPAKRSg3H2b477IGp2N6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V/Xmn7GZIobkQ2OZd+DKukooOo6C8aLNw+O+j0j2KF0=;
 b=yhQD7ApiwzI2wcPGGcqfiABKPwUszcb5We6fWerT6a7jv5N4FYpGTXI80e6xoIah/Vdksj4ZT+aPjf/haW75W+TREgjgle4KflJYE41nUkk7z+jRqw6aS+O7Ntso8TvsY1B+iJSiVOrcRLCYoCsKA8YjwLueiklAJ3AjlxfeWWZVHOnpSziyBfwTexkCYy/YOd5S83Ux1MCdl8Q+WywrtRF9h0sCWa5vEy8mgLVSLhMq6ooSotQp+RK6XP9va7xQnrECv2STrlh54w4UtWiP5fQ5urUqYwKV+J1rIm7ZnKCuOZrAmqu9ODUxJdqNGd+lF9qRU3jILIMmDNmoPmAkfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V/Xmn7GZIobkQ2OZd+DKukooOo6C8aLNw+O+j0j2KF0=;
 b=j8q/Rkko3WUJea28MNJqhp/5BPFgcKpgUJ5MxS1XWdLAvrW0Kip0EUfq8/cqZi/1wUM0NPFPh+whG4Y/wtYGfKVz8EhN01XuyQnGBKjfwnZ62wwekwludbbKL4FzPtX1TDghoYF6z3psfNrhP7gkzdDHi8EfcaS/6zBrEFxsO5ONdM83vqPhlyVHvzkZvvI1Q/2hlB/fya6tcuIAYs4wk07OivTGEjeuSdywCy1cXYqM5Q7HqAmYtf5LyHePWRA4CUIgOIWZZ9lR2ssQVFkY1pMQkLzD305aNs1lJz4DodEdwsgSuYOeSvHeB6WE3YKdBW+pYv8xMw0tG/+s0jR96w==
Received: from SJ0PR03CA0345.namprd03.prod.outlook.com (2603:10b6:a03:39c::20)
 by LV3PR18MB5706.namprd18.prod.outlook.com (2603:10b6:408:1ac::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:49:40 +0000
Received: from CO1PEPF00018863.namprd03.prod.outlook.com
 (2603:10b6:a03:39c:cafe::10) by SJ0PR03CA0345.outlook.office365.com
 (2603:10b6:a03:39c::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 10:49:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CO1PEPF00018863.mail.protection.outlook.com (10.167.249.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:49:38 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id 1F5D44186B52;
 Wed,  2 Dec 2026 02:49:38 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, kchiu@axiado.com,
 pbolisetty@axiado.com, spothuganti@axiado.com, edgar.iglesias@gmail.com,
 alistair@alistair23.me, Ratan Lal Dondi <rdondi@axiado.com>,
 Peter Crosthwaite <peter.crosthwaite@xilinx.com>
Subject: [PATCH 1/2] hw/i2c: Add Cadence I2C controller model
Date: Wed,  2 Dec 2026 02:49:25 -0800
Message-Id: <20261202104926.1076860-2-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202104926.1076860-1-rdondi@axiado.com>
References: <20261202104926.1076860-1-rdondi@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018863:EE_|LV3PR18MB5706:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 3b2cf3b7-d084-4691-6e3b-08df5061f6aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|13003099007|260925022911599003|260925021911599003|10067099003|260925021311599003|56012099006|261022105027099003|261028144727099003|261102123227099003|261026130827099003|261026140227099003|261022113327099003|261026121527099003|261021121427099003|261022115727099003|261022075727099003|261021130227099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: TtycEmhWojyCKsQmLHhETncQjXrppPQnG/xv7gefhXLMxaDixg5RyURZmjDKSJ9cMZohIT4nd/4pKri4lDvHd6EJc1rGeaHCYCADKTadbmnLiEG4LGVwWw1LxDtxce1ZeHwK570+myIxwupKjzb8qlWCiYNqo5T/th9NM8QFUpL+Abum0zVuVEVz2KjzO5LndjNVzgtUMjw/+/yHxWTkyXeLci8DTXtdN0FCrhdfypjG0lcnVHFv3nln3njW6I3Vz+0cw4h41tZbgPhGl373NsTStBYV+FCu1L2Ggjxs4+teGiedgT2DOxaJBWoECL38lUv+2Sr8nl1W2IV7b34NM6gVi8yaYqhOBV9L8ZWGG1rt33CBuUxZ8PUXeRO+cQVYjS7b/5PeLuI3L/rAvpvOBUMn6D85WxeFfimb1gMvJ0Ccqdc4tuK5EPLHF0BraK0suFrO49iBVvgI7jlnetQmxm5sIfQ5bibfz6DGFtMy0Pp2EvDXdXl3oAX2+79igeohNeGGYRP+vOzEm3cvF7wDefSfqRfN/ut4YaooiSbeBLUDZZ/XetwPzjaZhpoeKWfevMm8RE8jmAdmDpr6pIzflpJ0zthYDPCvwial9eKojyHkgAxTcXJkPqxUyOopthosE9ScXs61RKmMkK3URpZzqhWfMLrBu5zvGOA5au1zbKt0ho7XpYzeadjCCbNvIWXcqnHn8UbwaHW2FfHnITZX3g==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(13003099007)(260925022911599003)(260925021911599003)(10067099003)(260925021311599003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261026130827099003)(261026140227099003)(261022113327099003)(261026121527099003)(261021121427099003)(261022115727099003)(261022075727099003)(261021130227099003)(261021123027099003)(261021135927099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HtXL/xTgWtRGUrZr8r8argOENZ8hYmpW0pyR9L3eA7A2iwPzS6Fd/eoMy0eYEUFsdIo1mvRuKDhgiLSzvypZpqvOA/COsAiTJcyJN6xbnBkdzt7YnzOLA7lEu5Ji6+yGiV1Ycq503DuwGX0BQ8LYN0PUq1hClsCM60d71keinCE8VuDdJuVLzS/LVS8QvU7PO6AZnP+UBxdwtNOoxz5DGVHo5HFwbnUYmm84ATOHkUcXEfADkF084VQR6j0vvXrP5bFTpWoE2fn0ear/rWZH4HPamdFknuaOXvWTD4q+anfCN6Uu1tz0x6J9KBCk0JXAjqICjdsKvCu+f/bi60sFE828iFSLeeJs7HSQA7cKiSEKGuDq8yowqQzdQ/mz7t7tR9Umb4524QL27JDS/AYcsg4B3tBF68M3Uh8I8NCMH3R81NF2ZevEaUTsxiTV1yYA
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:49:38.8928 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b2cf3b7-d084-4691-6e3b-08df5061f6aa
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018863.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR18MB5706
Received-SPF: pass client-ip=2a01:111:f403:c107::9;
 envelope-from=rdondi@axiado.com;
 helo=PH7PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on hw/i2c/cadence_i2c.c from the Xilinx QEMU fork
(https://github.com/Xilinx/qemu commit da85c8631e68), originally
written by Peter Crosthwaite. Adapted to current QEMU APIs and
split into separate .c and .h files for the Axiado AX3005.

Changes from original:
- Move the fifo_* API to fifo8_* (e.g., fifo_is_empty to fifo8_is_empty).
- Remove DB_PRINT debug macros and replace them with trace events in
  hw/i2c/trace-events.

Based-on-patch-by: Peter Crosthwaite <peter.crosthwaite@xilinx.com>
Signed-off-by: Ratan Lal Dondi <rdondi@axiado.com>
---
 hw/i2c/Kconfig               |   3 +
 hw/i2c/cadence_i2c.c         | 358 +++++++++++++++++++++++++++++++++++
 hw/i2c/meson.build           |   3 +-
 hw/i2c/trace-events          |  12 ++
 include/hw/i2c/cadence_i2c.h | 118 ++++++++++++
 5 files changed, 493 insertions(+), 1 deletion(-)
 create mode 100644 hw/i2c/cadence_i2c.c
 create mode 100644 include/hw/i2c/cadence_i2c.h

diff --git a/hw/i2c/Kconfig b/hw/i2c/Kconfig
index 0766130b59..cd7ea45521 100644
--- a/hw/i2c/Kconfig
+++ b/hw/i2c/Kconfig
@@ -54,3 +54,6 @@ config PMBUS
 config BCM2835_I2C
     bool
     select I2C
+
+config CADENCE_I2C
+    bool
diff --git a/hw/i2c/cadence_i2c.c b/hw/i2c/cadence_i2c.c
new file mode 100644
index 0000000000..99aa58bd57
--- /dev/null
+++ b/hw/i2c/cadence_i2c.c
@@ -0,0 +1,358 @@
+/*
+ * Cadence I2C controller
+ *
+ * Copyright (C) 2012 Xilinx Inc.
+ * Copyright (C) 2012 Peter Crosthwaite <peter.crosthwaite@xilinx.com>
+ * Copyright (C) 2026 Axiado Corporation.
+ *
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "qemu/timer.h"
+#include "hw/core/sysbus.h"
+#include "hw/core/irq.h"
+#include "hw/i2c/i2c.h"
+#include "hw/i2c/cadence_i2c.h"
+#include "qemu/log.h"
+#include "migration/vmstate.h"
+#include "hw/core/qdev-properties.h"
+#include "trace.h"
+
+static inline bool cadence_i2c_has_work(CadenceI2CState *s)
+{
+    if (!(s->regs[R_STATUS] & STATUS_BA)) {
+        return false;
+    }
+
+    if (!(s->regs[R_CONTROL] & CONTROL_RW)) { /* write */
+        if (!(s->regs[R_CONTROL] & CONTROL_HOLD)) {
+            return true;
+        }
+        return !fifo8_is_empty(&s->fifo);
+    } else {
+        if ((s->regs[R_CONTROL] & CONTROL_HOLD)) {
+            return !fifo8_is_full(&s->fifo) && s->regs[R_TRANSFER_SIZE];
+        }
+        return true;
+    }
+}
+
+static void cadence_i2c_do_txrx(void *opaque);
+
+static inline void cadence_i2c_update_status(CadenceI2CState *s)
+{
+    int level = !!(s->regs[R_ISR] & ~s->regs[R_INTRPT_MASK]);
+    if (cadence_i2c_has_work(s)) {
+        uint64_t delay = NS_PER_PCLK;
+        delay *= extract32(s->regs[R_CONTROL], CONTROL_DIV_A_SHIFT,
+                           CONTROL_DIV_A_WIDTH) + 1;
+        delay *= extract32(s->regs[R_CONTROL], CONTROL_DIV_B_SHIFT,
+                           CONTROL_DIV_B_WIDTH) + 1;
+        delay *= 10; /* 8 bits + ACK/NACK, approximate as 10 cycles/op */
+        trace_cadence_i2c_schedule(s->id, delay);
+        if (timer_pending(s->transfer_timer)) {
+                timer_del(s->transfer_timer);
+                cadence_i2c_do_txrx(s);
+        }
+        timer_mod(s->transfer_timer,
+                  qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) + delay);
+    }
+
+    if (level != s->irq_level) {
+        trace_cadence_i2c_irq(s->id, level);
+    s->irq_level = level;
+    }
+    qemu_set_irq(s->irq, level);
+}
+
+static void cadence_i2c_do_stop(CadenceI2CState *s)
+{
+        if (!(s->regs[R_CONTROL] & CONTROL_HOLD) &&
+                (s->regs[R_STATUS] & STATUS_BA)) {
+            trace_cadence_i2c_stop(s->id);
+            i2c_end_transfer(s->bus);
+            s->regs[R_STATUS] &= ~STATUS_BA;
+        }
+}
+
+static void cadence_i2c_do_txrx(void *opaque)
+{
+    CadenceI2CState *s = opaque;
+
+    if (!!(s->regs[R_CONTROL] & CONTROL_RW) != s->rw) {
+        return;
+    }
+
+    if (!(s->regs[R_CONTROL] & CONTROL_RW)) { /* write */
+        if (fifo8_is_empty(&s->fifo)) {
+            cadence_i2c_do_stop(s);
+        } else {
+            uint8_t t = fifo8_pop(&s->fifo);
+            trace_cadence_i2c_tx(s->id, t);
+            if (i2c_send(s->bus, t)) {
+                s->regs[R_ISR] |= ISR_NACK;
+            }
+            if (fifo8_is_empty(&s->fifo)) {
+                s->regs[R_ISR] |= ISR_COMP;
+            }
+            if (s->regs[R_TRANSFER_SIZE]) {
+                s->regs[R_TRANSFER_SIZE]--;
+            }
+            if (fifo8_num_used(&s->fifo) <= 2) {
+                s->regs[R_ISR] |= ISR_DATA;
+            }
+        }
+    } else { /* read */
+        /* noting to transfer? - stop */
+        if (!s->regs[R_TRANSFER_SIZE]) {
+            cadence_i2c_do_stop(s);
+        /* fifo full without hold - overflow */
+        } else if (fifo8_is_full(&s->fifo) &&
+                   !(s->regs[R_CONTROL] & CONTROL_HOLD)) {
+            i2c_recv(s->bus);
+            s->regs[R_ISR] |= ISR_RX_OVF;
+            s->regs[R_STATUS] |= STATUS_RXOVF;
+            trace_cadence_i2c_nack_fifo_full(s->id);
+            i2c_nack(s->bus);
+            cadence_i2c_do_stop(s);
+        /* fifo not full - do a byte successfully */
+        } else if (!fifo8_is_full(&s->fifo)) {
+            uint8_t r = i2c_recv(s->bus);
+            trace_cadence_i2c_rx(s->id, r);
+            fifo8_push(&s->fifo, r);
+            s->regs[R_STATUS] |= STATUS_RXDV;
+            if (fifo8_num_used(&s->fifo) >= FIFO_WIDTH - 2) {
+                s->regs[R_ISR] |= ISR_DATA;
+            }
+            if (!(s->regs[R_CONTROL] & CONTROL_ACKEN)) {
+                i2c_nack(s->bus);
+            }
+            s->regs[R_TRANSFER_SIZE]--;
+            if (!s->regs[R_TRANSFER_SIZE]) {
+                i2c_nack(s->bus);
+                s->regs[R_ISR] |= ISR_COMP;
+                if (s->regs[R_CONTROL] & CONTROL_HOLD) {
+                    i2c_end_transfer(s->bus);
+                }
+            }
+        }
+        /* fallthrough with no action if fifo full with HOLD==1 */
+    }
+
+    cadence_i2c_update_status(s);
+}
+
+static inline void cadence_i2c_check_reg_access(CadenceI2CState *s,
+                                                hwaddr offset,
+                                                uint32_t val, bool rnw)
+{
+    const char *name  = cadence_i2c_reg_info[offset >> 2].name;
+
+    if (!name) {
+        qemu_log_mask(LOG_UNIMP, "cadence i2c: %s offset %x\n",
+                      rnw ? "read from" : "write to", (unsigned)offset);
+    } else if (rnw) {
+        trace_cadence_i2c_reg_read(s->id, name, offset, val);
+    } else {
+        trace_cadence_i2c_reg_write(s->id, name, offset, val);
+    }
+}
+
+static uint64_t cadence_i2c_read(void *opaque, hwaddr offset,
+                                 unsigned size)
+{
+    CadenceI2CState *s = CADENCE_I2C(opaque);
+    const CadenceI2CRegInfo *info = &cadence_i2c_reg_info[offset >> 2];
+    uint32_t ret = s->regs[offset >> 2];
+
+    if (!info->name) {
+        cadence_i2c_check_reg_access(s, offset, ret, true);
+        return 0;
+    }
+    ret &= (1ull << info->width) - 1;
+
+    if (offset >> 2 == R_DATA) {
+        if (fifo8_is_empty(&s->fifo)) {
+            s->regs[R_ISR] |= ISR_RX_UNF;
+        } else {
+            s->regs[R_STATUS] &= ~STATUS_RXOVF;
+            ret = fifo8_pop(&s->fifo);
+            if (fifo8_is_empty(&s->fifo)) {
+                s->regs[R_STATUS] &= ~STATUS_RXDV;
+            }
+        }
+        cadence_i2c_update_status(s);
+    }
+    cadence_i2c_check_reg_access(s, offset, ret, true);
+    return ret;
+}
+
+static void cadence_i2c_write(void *opaque, hwaddr offset,
+                              uint64_t value, unsigned size)
+{
+    CadenceI2CState *s = CADENCE_I2C(opaque);
+    const CadenceI2CRegInfo *info = &cadence_i2c_reg_info[offset >> 2];
+    uint32_t new_value = value;
+    uint32_t ro_mask;
+
+    cadence_i2c_check_reg_access(s, offset, value, false);
+    if (!info->name) {
+        return;
+    }
+    offset >>= 2;
+    assert(!(info->wtc & info->ro));
+    /* preserve read-only and write to clear bits */
+    ro_mask = info->ro | info->wtc | ~((1ull << info->width) - 1);
+    new_value &= ~ro_mask;
+    new_value |= ro_mask & s->regs[offset];
+    /* do write to clear */
+    new_value &= ~(value & info->wtc);
+    s->regs[offset] = new_value;
+
+    switch (offset) {
+    case R_CONTROL:
+        if (value & CONTROL_CLR_FIFO) {
+            s->regs[R_TRANSFER_SIZE] = 0;
+            s->regs[R_STATUS] &= ~STATUS_RXOVF;
+            fifo8_reset(&s->fifo);
+        }
+        if (!(value & CONTROL_HOLD)) {
+            bool idle = s->regs[R_CONTROL] & CONTROL_RW ?
+                        !s->regs[R_TRANSFER_SIZE] : fifo8_is_empty(&s->fifo);
+            if (idle) {
+                cadence_i2c_do_stop(s);
+            }
+        }
+        break;
+    case R_ADDRESS:
+        bool is_read = s->regs[R_CONTROL] & CONTROL_RW;
+        uint8_t addr = new_value & 0x7f;
+        int nack;
+
+        s->rw = is_read;
+        if (!(s->regs[R_CONTROL] & CONTROL_NEA)) {
+            qemu_log_mask(LOG_UNIMP, "cadence i2c: 10 bit addressing selected "
+                          "(unimplmented)");
+        }
+        nack = i2c_start_transfer(s->bus, addr, is_read);
+        trace_cadence_i2c_start(s->id, addr, is_read, nack);
+        if (nack) {
+            i2c_end_transfer(s->bus);
+            s->regs[R_ISR] |= ISR_NACK;
+        } else if (s->regs[R_CONTROL] & CONTROL_SLVMON) {
+                /* Set "device found" in slave monitor mode */
+                s->regs[R_ISR] |= ISR_SLV_RDY;
+        } else {
+            if (fifo8_is_empty(&s->fifo) && !is_read) {
+                    s->regs[R_ISR] |= ISR_COMP;
+                }
+                s->regs[R_STATUS] |= STATUS_BA;
+        }
+        break;
+    case R_DATA:
+        if (fifo8_is_full(&s->fifo)) {
+            s->regs[R_ISR] |= ISR_TX_OVF;
+        } else {
+            s->regs[R_TRANSFER_SIZE]++;
+            fifo8_push(&s->fifo, new_value);
+        }
+        break;
+    case R_INTRPT_ENABLE:
+        s->regs[R_INTRPT_MASK] &= ~value;
+        break;
+    case R_INTRPT_DISABLE:
+        s->regs[R_INTRPT_MASK] |= value;
+        break;
+    }
+    cadence_i2c_update_status(s);
+}
+
+static const MemoryRegionOps cadence_i2c_ops = {
+    .read = cadence_i2c_read,
+    .write = cadence_i2c_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
+static const VMStateDescription cadence_i2c_vmstate = {
+    .name = TYPE_CADENCE_I2C,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (VMStateField[]) {
+        VMSTATE_FIFO8(fifo, CadenceI2CState),
+        VMSTATE_UINT32_ARRAY(regs, CadenceI2CState, R_MAX),
+        VMSTATE_TIMER_PTR(transfer_timer, CadenceI2CState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
+static void cadence_i2c_reset(DeviceState *d)
+{
+    CadenceI2CState *s = CADENCE_I2C(d);
+    int i;
+
+    timer_del(s->transfer_timer);
+    for (i = 0; i < R_MAX; ++i) {
+        s->regs[i] = cadence_i2c_reg_info[i].name ?
+                cadence_i2c_reg_info[i].reset : 0;
+    }
+    fifo8_reset(&s->fifo);
+}
+
+static void cadence_i2c_realize(DeviceState *dev, Error **errp)
+{
+    CadenceI2CState *s = CADENCE_I2C(dev);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+    g_autofree char *name = g_strdup_printf("cadence.i2c.%u", s->id);
+
+    memory_region_init_io(&s->iomem, OBJECT(dev), &cadence_i2c_ops, s,
+                          TYPE_CADENCE_I2C, R_MAX * 4);
+    sysbus_init_mmio(sbd, &s->iomem);
+    sysbus_init_irq(sbd, &s->irq);
+
+    s->bus = i2c_init_bus(dev, name);
+
+    s->transfer_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, cadence_i2c_do_txrx,
+                                     s);
+
+    fifo8_create(&s->fifo, FIFO_WIDTH);
+}
+
+static const Property cdns_i2c_properties[] = {
+    DEFINE_PROP_UINT8("device-id", CadenceI2CState, id, 0),
+};
+
+static void cadence_i2c_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    dc->vmsd = &cadence_i2c_vmstate;
+    device_class_set_legacy_reset(dc, cadence_i2c_reset);
+    device_class_set_props(dc, cdns_i2c_properties);
+    dc->realize = cadence_i2c_realize;
+}
+
+static const TypeInfo cadence_i2c_type_info = {
+    .name = TYPE_CADENCE_I2C,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(CadenceI2CState),
+    .class_init = cadence_i2c_class_init,
+};
+
+static void cadence_i2c_register_types(void)
+{
+    type_register_static(&cadence_i2c_type_info);
+}
+
+type_init(cadence_i2c_register_types)
diff --git a/hw/i2c/meson.build b/hw/i2c/meson.build
index 88aea35662..30152e6fb9 100644
--- a/hw/i2c/meson.build
+++ b/hw/i2c/meson.build
@@ -19,4 +19,5 @@ i2c_ss.add(when: 'CONFIG_PPC4XX', if_true: files('ppc4xx_i2c.c'))
 i2c_ss.add(when: 'CONFIG_PCA954X', if_true: files('i2c_mux_pca954x.c'))
 i2c_ss.add(when: 'CONFIG_PMBUS', if_true: files('pmbus_device.c'))
 i2c_ss.add(when: 'CONFIG_BCM2835_I2C', if_true: files('bcm2835_i2c.c'))
-system_ss.add_all(when: 'CONFIG_I2C', if_true: i2c_ss)
+i2c_ss.add(when: 'CONFIG_CADENCE_I2C', if_true: files('cadence_i2c.c'))
+system_ss.add_all(when: 'CONFIG_I2C', if_true: i2c_ss)
\ No newline at end of file
diff --git a/hw/i2c/trace-events b/hw/i2c/trace-events
index 1ad0e95c0e..7770003a97 100644
--- a/hw/i2c/trace-events
+++ b/hw/i2c/trace-events
@@ -61,3 +61,15 @@ pca954x_read_data(uint8_t value) "PCA954X read data: 0x%02x"
 
 imx_i2c_read(const char *id, const char *reg, uint64_t ofs, uint64_t value) "%s:[%s (0x%" PRIx64 ")] -> 0x%02" PRIx64
 imx_i2c_write(const char *id, const char *reg, uint64_t ofs, uint64_t value) "%s:[%s (0x%" PRIx64 ")] <- 0x%02" PRIx64
+
+# cadence_i2c.c
+cadence_i2c_reg_read(uint8_t id, const char *name, uint32_t offset, uint32_t val) "i2c%u: read %s [0x%02x] -> 0x%08x"
+cadence_i2c_reg_write(uint8_t id, const char *name, uint32_t offset, uint32_t val) "i2c%u: write %s [0x%02x] <- 0x%08x"
+cadence_i2c_irq(uint8_t id, int level) "i2c%u: irq level %d"
+cadence_i2c_start(uint8_t id, uint8_t addr, int is_read, int nack) "i2c%u: start addr 0x%02x read %d nack %d"
+cadence_i2c_stop(uint8_t id) "i2c%u: stop"
+cadence_i2c_schedule(uint8_t id, uint64_t delay_ns) "i2c%u: schedule transfer in %" PRIu64 " ns"
+cadence_i2c_tx(uint8_t id, uint8_t byte) "i2c%u: TX byte 0x%02x"
+cadence_i2c_rx(uint8_t id, uint8_t byte) "i2c%u: RX byte 0x%02x"
+cadence_i2c_fifo_clear(uint8_t id) "i2c%u: fifo cleared"
+cadence_i2c_nack_fifo_full(uint8_t id) "i2c%u: NACK, fifo full"
diff --git a/include/hw/i2c/cadence_i2c.h b/include/hw/i2c/cadence_i2c.h
new file mode 100644
index 0000000000..ed630bfaea
--- /dev/null
+++ b/include/hw/i2c/cadence_i2c.h
@@ -0,0 +1,118 @@
+/*
+ * Cadence I2C controller
+ *
+ * Copyright (C) 2012 Xilinx Inc.
+ * Copyright (C) 2012 Peter Crosthwaite <peter.crosthwaite@xilinx.com>
+ * Copyright (C) 2026 Axiado Corporation.
+ *
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+ #ifndef CADENCE_I2C_H
+ #define CADENCE_I2C_H
+
+ #include "qemu/fifo8.h"
+ #include "hw/i2c/i2c.h"
+ #include "hw/core/sysbus.h"
+ #include "hw/core/registerfields.h"
+
+ /* Cadence I2C memory map */
+REG32(CONTROL,         0x00)
+REG32(STATUS,          0x04)
+REG32(ADDRESS,         0x08)
+REG32(DATA,            0x0C)
+REG32(ISR,             0x10)
+REG32(TRANSFER_SIZE,   0x14)
+REG32(SLAVE_MON_PAUSE, 0x18)
+REG32(TIME_OUT,        0x1C)
+REG32(INTRPT_MASK,     0x20)
+REG32(INTRPT_ENABLE,   0x24)
+REG32(INTRPT_DISABLE,  0x28)
+
+/* Control register */
+#define CONTROL_DIV_A_SHIFT                  14
+#define CONTROL_DIV_A_WIDTH                  2
+#define CONTROL_DIV_B_SHIFT                  8
+#define CONTROL_DIV_B_WIDTH                  6
+#define CONTROL_CLR_FIFO                     (1 << 6)
+#define CONTROL_SLVMON                       (1 << 5)
+#define CONTROL_HOLD                         (1 << 4)
+#define CONTROL_ACKEN                        (1 << 3)
+#define CONTROL_NEA                          (1 << 2)
+#define CONTROL_MS                           (1 << 1)
+#define CONTROL_RW                           (1 << 0)
+
+/* Status register */
+#define STATUS_BA                            (1 << 8)
+#define STATUS_RXOVF                         (1 << 7)
+#define STATUS_TXDV                          (1 << 6)
+#define STATUS_RXDV                          (1 << 5)
+#define STATUS_RXRW                          (1 << 3)
+
+#define ISR_RX_UNF                           (1 << 7)
+#define ISR_TX_OVF                           (1 << 6)
+#define ISR_RX_OVF                           (1 << 5)
+#define ISR_SLV_RDY                          (1 << 4)
+#define ISR_TO                               (1 << 3)
+#define ISR_NACK                             (1 << 2)
+#define ISR_DATA                             (1 << 1)
+#define ISR_COMP                             (1 << 0)
+#define R_MAX                                (R_INTRPT_DISABLE + 1)
+
+/* Just approximate for the moment */
+
+#define NS_PER_PCLK 10ull
+
+#define FIFO_WIDTH 16
+
+#ifndef CADENCE_I2C_DEBUG
+#define CADENCE_I2C_DEBUG 0
+#endif
+
+#define TYPE_CADENCE_I2C                  "cdns.i2c-r1p10"
+#define CADENCE_I2C(obj)                  \
+    OBJECT_CHECK(CadenceI2CState, (obj), TYPE_CADENCE_I2C)
+
+typedef struct CadenceI2CRegInfo {
+    const char *name;
+    uint32_t ro;
+    uint32_t wtc;
+    uint32_t reset;
+    int width;
+ }  CadenceI2CRegInfo;
+
+static const CadenceI2CRegInfo cadence_i2c_reg_info[] = {
+    [R_CONTROL]        = {.name = "CONTROL", .width = 16,
+                          .ro = CONTROL_CLR_FIFO | (1 << 7) },
+    [R_STATUS]         = {.name = "STATUS", .width = 9, .ro = ~0 },
+    [R_ADDRESS]        = {.name = "ADDRESS", .width = 10 },
+    [R_DATA]           = {.name = "DATA", .width = 8 },
+    [R_ISR]            = {.name = "ISR", .width = 10, .wtc = 0x2FF,
+                          .ro = 0x100 },
+    [R_TRANSFER_SIZE]  = {.name = "TRANSFER_SIZE", .width = 8 },
+    [R_SLAVE_MON_PAUSE] = {.name = "SLAVE_MON_PAUSE", .width = 8 },
+    [R_TIME_OUT]        = {.name = "TIME_OUT", .width = 8},
+    [R_INTRPT_MASK]    = {.name = "INTRPT_MASK", .width = 10, .ro = ~0,
+                          .reset = 0x2FF },
+    [R_INTRPT_ENABLE]  = {.name = "INTRPT_ENABLE", .width = 10, .wtc = ~0 },
+    [R_INTRPT_DISABLE] = {.name = "INTRPT_DISABLE", .width = 10, .wtc = ~0 },
+ };
+
+ typedef struct CadenceI2CState {
+    SysBusDevice busdev;
+    MemoryRegion iomem;
+    I2CBus *bus;
+    qemu_irq irq;
+
+    QEMUTimer *transfer_timer;
+
+    bool rw;
+
+    Fifo8 fifo;
+    uint32_t regs[R_MAX];
+    uint8_t id;
+    bool irq_level;
+ } CadenceI2CState;
+
+ #endif /* CADENCE_I2C_H */
-- 
2.34.1


