Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8FB606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Q+GmlH83
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgZg-0000fc-F4; Wed, 02 Dec 2026 04:24:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZX-0000dk-Uo; Wed, 02 Dec 2026 04:24:20 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZQ-00034B-89; Wed, 02 Dec 2026 04:24:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i3jWTb0gpF/KXBsSbRIBtLQlKCbGVqvB6cMg0sap5IeE7tPoUPg/HAlycTveaPuoUfl46gNgG1sHa0A/c+vdyJgR/b0R0bb0AfCkgyBrJgCcci/Lw7g6TpPlFFHIX32kjEVwrkmBDyNBVDka2Lne6x9NPq7AoLo1tg4p/stZzrRxiC0BOvPFygoXfXFTZVCrhnnWHFZ+HHTrjcdDh6ckE36Ehl9XTWjwWccKCXZcj7UEOYBS6R4C7kmMRKSuLWgOzKM4OE3GvNTL/CKAMMhHkVzyTkRgs7Vtqqatsax/AwBYlg4wuGuZVG1qB63HSLRTPjpHZieWNWcMzijulBX4ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=duSphTcM2s2reSilxbqlfq4gseefcGWBglMUuY1AHvs=;
 b=GoJJVJjFPwAHELRtm+HtEbADY2+OlPSiupOyhXUmHXCTtAT5m5H6YY+EBOb76g1NHIB3g6/lMNFbLinnoZL9l+Mc1A2dMYEd2a8abxWq8XVCPECgWBu9rnC6lDSYmdBgQL8HfvX7jWEaCsP1MxW7yPZ5QsdAtvfxBySXUxb6CtXivH6OgqqCF3Fv4fgC+E3Zw7KPVxI2LMp5hczJu0K/KNFGs1SdGoaslmgpWjjDrthxhEXE7PFle1FiIi9Zbq5hsyYnNGQ/7mNiKibCM+z9N0l7e7WY1rnX32mdJA2RkvLHHL1skazOD/kuT0faeRNSJQYaYnG9YJL26vFEsBGoGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=duSphTcM2s2reSilxbqlfq4gseefcGWBglMUuY1AHvs=;
 b=Q+GmlH83MfmuUNJpAmszuH1v0WRbCNd7zspEuMkq0kOt2ODNICRlH5rHQ6UV/m0LSsjEMcTpYYUwbd0YtgopMJvfKg07yoUsENuumWFIwzNOmGO7tEnithisspseCESKSZUrveN2/qsebPeYuiQJd7cXjDPIf/5yNjAD9hVZA2mjebVOquj6LWQouzOJD68G39JpXKYW5qWhcnRH77jg5s014kJysdcey92s+uyfW45IoQtWrt+JYlU0hAty4vKu6lBkZjJITsHLweED9PgRW0TJNvmkzRiOWtri54JsS8+ERwwrTnKm/Pku9h/71NyHNYFDlK6FLYmjpgmwi0t44w==
Received: from BN9PR03CA0406.namprd03.prod.outlook.com (2603:10b6:408:111::21)
 by SA6PR18MB6314.namprd18.prod.outlook.com (2603:10b6:806:411::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:24:05 +0000
Received: from BN5PEPF0004698B.namprd02.prod.outlook.com
 (2603:10b6:408:111:cafe::a5) by BN9PR03CA0406.outlook.office365.com
 (2603:10b6:408:111::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:24:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN5PEPF0004698B.mail.protection.outlook.com (10.167.245.40) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 09:24:05 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id 69B624186B52;
 Wed,  2 Dec 2026 01:24:04 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, pbolisetty@axiado.com,
 kchiu@axiado.com, spothuganti@axiado.com, komlodi@google.com, clg@kaod.org,
 jamin_lin@aspeedtech.com, nabihestefan@google.com,
 edgar.iglesias@gmail.com, alistair@alistair23.me,
 Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH 1/2] hw/i3c: Add Cadence I3C controller model
Date: Wed,  2 Dec 2026 01:23:19 -0800
Message-Id: <20261202092320.1026213-2-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202092320.1026213-1-rdondi@axiado.com>
References: <20261202092320.1026213-1-rdondi@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698B:EE_|SA6PR18MB6314:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 03625745-a4c8-43de-8670-08df505602e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|7416014|82310400026|23010399003|261026121527099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261022115727099003|261021130227099003|261021133027099003|261021135927099003|261026130827099003|261028144727099003|261026140227099003|261026135527099003|261022113327099003|261102123227099003|261009223027099003|6133799003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: xgKEdUcpT+lvhsv4rB2sgyX7YjcL7sMXr+UYv1OBaSOl8UTj49A54Hw8aET/JydQ53R1ptVmd3hf4m9L3V9EFMVfeDs9ZEAkekKVVYO88yYNaiujRAg+zOxgS0UEgfbZsr53F6+cbfRA5LQuSSB9UFK7kE3Dxm7yksLPnW2brzS4i4mvo0XPeLEYRl5Tg/DvV+NraAFmd4kFgLNpFC0RbSSQfA2dx/CdBsGrhXlflIVio+0BV1eA+Sltv5heV0mEQg/0NkKDbv2kx3pvWAUudKbDjim/5MeNiyBmawlz05YX89znWotyn0EQo8l49NLhPpps9b6k5fuw9+m3Mr2sx+hswfoud58sb+ygWUp7J6hVD/6ooUKwIa8/t4PEsUh2ZeBlh/dnUpK5ZrYj2RyvafOPSQDHjn4BYPTgAtk0dZKl+7ftN0cfJzbAMC6TdLAdyfCgqMLHxGwq6SLS04kYyedtFhYIA3CBYbCS+DAUz7pMiPXhJjo7+l8F9mgLDZDaRIR1oxR0WKtHUyXqiAxS9XDapNqVdoUzkjjtWFTj7gLS20vnkkunBRUXvvTKi4b1PBOMVc0HCYYXjryA9/jUvouScs87JIxy1mHR0xCJDb6NjTqAcinFPNU0FgJU+rBrT/USCL0QgWpwiUN36TwV0EClGn7scNlbxNfFLPuurEl2a4ZxQxqC+f4UGyvtV3SFxc9yR+cM1jepXHkwm7j0bw==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(7416014)(82310400026)(23010399003)(261026121527099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022115727099003)(261021130227099003)(261021133027099003)(261021135927099003)(261026130827099003)(261028144727099003)(261026140227099003)(261026135527099003)(261022113327099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V0phymUE/IPAHAdRJD57N/YpzSovksmk+OA3AHRJGJ3XqiMDhpMZaPmJfijtsyvRZWQje7dcKMr+ph4N9NyBc8jwineYbD+JKO1Wx0QcQFaPusnqV7MbbGefUCYbskyW9Z6ZKtXDgOxgQDFJnCsiIIMWLypGCRV53+79P9/+diYCCbt0IIFwOmkCR7YwSfEn3S7ZqqSeTnchaiDElGd1ly75TWD/FNaSQO3Mj32zzdIKQ7kZ7bRm5ytoN48bVyqbL80/i/N5kbn012NtNb9XJFGZlG0QaLJ5w8ZZaQykVweSU5ShzSGCJoRSfj2C3sKjP5P+sdZAuvFiE04cizKmwIqbIPV/lBNJ+yPJdCUD2h5kvy1Ng94FG9kIyhmUa5UB8dOrbv5BNfQeplBuayL0FR2so0qPA3XNB6zqig7KKk7fu43XmzEled+zyqI6Q0Eu
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:24:05.3547 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03625745-a4c8-43de-8670-08df505602e4
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR18MB6314
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=rdondi@axiado.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cadence I3C controller model used for Axiado AX3000 and AX3005 SoCs.
The model supports native I3C and legacy I2C transfers, CCC
(direct and broadcast), ENTDAA dynamic address assignment,
the command, response, TX and RX FIFOs, and the interrupt registers

Not modelled: IBI, target mode, HDR

Signed-off-by: Ratan Lal Dondi <rdondi@axiado.com>
---
 hw/i3c/Kconfig               |   3 +
 hw/i3c/cadence_i3c.c         | 769 +++++++++++++++++++++++++++++++++++
 hw/i3c/meson.build           |   1 +
 hw/i3c/trace-events          |   6 +
 include/hw/i3c/cadence_i3c.h |  57 +++
 5 files changed, 836 insertions(+)
 create mode 100644 hw/i3c/cadence_i3c.c
 create mode 100644 include/hw/i3c/cadence_i3c.h

diff --git a/hw/i3c/Kconfig b/hw/i3c/Kconfig
index d5c6d4049b..fca1faac78 100644
--- a/hw/i3c/Kconfig
+++ b/hw/i3c/Kconfig
@@ -13,3 +13,6 @@ config MOCK_I3C_TARGET
     bool
     select I3C
     default y if I3C_DEVICES
+
+config CADENCE_I3C
+    bool
diff --git a/hw/i3c/cadence_i3c.c b/hw/i3c/cadence_i3c.c
new file mode 100644
index 0000000000..aef59ca208
--- /dev/null
+++ b/hw/i3c/cadence_i3c.c
@@ -0,0 +1,769 @@
+/*
+ * Cadence I3C controller
+ *
+ * Copyright (C) 2026 Kuan-Jui Chiu <kchiu@axiado.com>
+ *                    Ratan Lal Dondi <rdondi@axiado.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "hw/i3c/i3c.h"
+#include "hw/i3c/cadence_i3c.h"
+#include "hw/core/registerfields.h"
+#include "hw/core/qdev-properties.h"
+#include "qapi/error.h"
+#include "migration/vmstate.h"
+#include "trace.h"
+#include "hw/core/irq.h"
+
+REG32(DEV_ID, 0x000)
+REG32(CONF_STATUS0, 0x004)
+REG32(CONF_STATUS1, 0x008)
+REG32(REV_ID, 0x00C)
+REG32(CTRL, 0x010)
+    FIELD(CTRL, BUS_MODE, 0, 2)
+    FIELD(CTRL, AHDR_OPT, 3, 1)
+    FIELD(CTRL, MST_INIT, 4, 1)
+    FIELD(CTRL, HJ_INIT, 5, 1)
+    FIELD(CTRL, HJ_ACK, 6, 1)
+    FIELD(CTRL, MCS_EN, 28, 1)
+    FIELD(CTRL, MCS, 29, 1)
+    FIELD(CTRL, HALT_EN, 30, 1)
+    FIELD(CTRL, DEV_EN, 31, 1)
+REG32(PRESCL_CTRL0, 0x014)
+    FIELD(PRESCL_CTRL0, I3C, 0, 10)
+    FIELD(PRESCL_CTRL0, I2C, 16, 16)
+REG32(PRESCL_CTRL1, 0x018)
+    FIELD(PRESCL_CTRL1, OD_LOW, 0, 8)
+    FIELD(PRESCL_CTRL1, PP_LOW, 8, 8)
+REG32(MST_IER, 0x020)
+REG32(MST_IDR, 0x024)
+REG32(MST_IMR, 0x028)
+REG32(MST_ICR, 0x02C)
+REG32(MST_ISR, 0x030)
+    FIELD(MST_ISR, CMDR_OVF, 0, 1)
+    FIELD(MST_ISR, CMDD_EMP, 5, 1)
+    FIELD(MST_ISR, TX_OVF, 14, 1)
+REG32(MST_STATUS0, 0x034)
+    FIELD(MST_STATUS0, CMDR_EMP, 0, 1)
+    FIELD(MST_STATUS0, RX_EMP, 2, 1)
+    FIELD(MST_STATUS0, TX_EMP, 5, 1)
+    FIELD(MST_STATUS0, CMDR_FULL, 8, 1)
+    FIELD(MST_STATUS0, RX_FULL, 10, 1)
+    FIELD(MST_STATUS0, TX_FULL, 13, 1)
+    FIELD(MST_STATUS0, OP_MODE, 16, 1)
+    FIELD(MST_STATUS0, HALTED, 17, 1)
+REG32(CMDR, 0x038)
+    FIELD(CMDR, CMD_ID, 0, 8)
+    FIELD(CMDR, XFER_BYTES, 8, 12)
+    FIELD(CMDR, ERROR, 24, 4)
+REG32(IBIR, 0x03C)
+REG32(SLV_IER, 0x040)
+REG32(SLV_IDR, 0x044)
+REG32(SLV_IMR, 0x048)
+REG32(SLV_ICR, 0x04C)
+REG32(SLV_ISR, 0x050)
+REG32(SLV_STATUS0, 0x054)
+REG32(SLV_STATUS1, 0x058)
+REG32(CMD0_FIFO, 0x060)
+    FIELD(CMD0_FIFO, RMW, 0, 1)
+    FIELD(CMD0_FIFO, DEV_ADDR, 1, 7)
+    FIELD(CMD0_FIFO, PL_LEN, 12, 12)
+    FIELD(CMD0_FIFO, IS_CCC, 30, 1)
+REG32(CMD1_FIFO, 0x064)
+    FIELD(CMD1_FIFO, CMD_ID, 24, 8)
+REG32(TX_FIFO, 0x068)
+REG32(IMD_CMD0, 0x070)
+REG32(IMD_CMD1, 0x074)
+REG32(IMD_DATA, 0x078)
+REG32(RX_FIFO, 0x080)
+REG32(IBI_DATA_FIFO, 0x084)
+REG32(SLV_DDR_TX_FIFO, 0x088)
+REG32(SLV_DDR_RX_FIFO, 0x08C)
+REG32(CMD_IBI_THR_CTRL, 0x090)
+REG32(TX_RX_THR_CTRL, 0x094)
+REG32(SLV_DDR_TX_RX_THR_CTRL, 0x098)
+REG32(FLUSH_CTRL, 0x09C)
+    FIELD(FLUSH_CTRL, CMD_FIFO_FLUSH, 16, 1)
+    FIELD(FLUSH_CTRL, TX_FIFO_FLUSH, 17, 1)
+    FIELD(FLUSH_CTRL, RX_FIFO_FLUSH, 18, 1)
+    FIELD(FLUSH_CTRL, IBI_FIFO_FLUSH, 19, 1)
+    FIELD(FLUSH_CTRL, IMM_FIFO_FLUSH, 20, 1)
+    FIELD(FLUSH_CTRL, SLV_DDR_TX_FIFO_FLUSH, 21, 1)
+    FIELD(FLUSH_CTRL, SLV_DDR_RX_FIFO_FLUSH, 22, 1)
+    FIELD(FLUSH_CTRL, CMD_RESP_FLUSH, 23, 1)
+REG32(TTO_PRESCL_CTRL0, 0x0B0)
+REG32(TTO_PRESCL_CTRL1, 0x0B4)
+REG32(DEVS_CTRL, 0x0B8)
+REG32(DEV_ID0_RR0, 0x0C0)
+    FIELD(DEV_ID0_RR0, IS_I3C, 9, 1)
+REG32(DEV_ID0_RR1, 0x0C4)
+REG32(DEV_ID0_RR2, 0x0C8)
+REG32(DEV_ID1_RR0, 0x0D0)
+REG32(DEV_ID1_RR1, 0x0D4)
+REG32(DEV_ID1_RR2, 0x0D8)
+REG32(DEV_ID2_RR0, 0x0E0)
+REG32(DEV_ID3_RR0, 0x0F0)
+REG32(DEV_ID4_RR0, 0x100)
+REG32(DEV_ID5_RR0, 0x110)
+REG32(DEV_ID6_RR0, 0x120)
+REG32(DEV_ID7_RR0, 0x130)
+REG32(DEV_ID8_RR0, 0x140)
+REG32(DEV_ID9_RR0, 0x150)
+REG32(DEV_ID10_RR0, 0x160)
+REG32(DEV_ID11_RR0, 0x170)
+REG32(SIR_MAP0, 0x180)
+REG32(SIR_MAP1, 0x184)
+REG32(SIR_MAP2, 0x188)
+REG32(SIR_MAP3, 0x18C)
+REG32(SIR_MAP4, 0x190)
+REG32(SIR_MAP5, 0x194)
+REG32(GPIR_WORD0, 0x200)
+REG32(GPOR_WORD0, 0x220)
+REG32(ASF_INT_MASK, 0x308)
+REG32(ASF_FATAL_NONFATAL_SELECT, 0x310)
+REG32(ASF_SRAM_CORR_FAULT_STATUS, 0x320)
+REG32(ASF_SRAM_UNCORR_FAULT_STATUS, 0x324)
+REG32(ASF_TRANS_TO_FAULT_MASK, 0x334)
+REG32(ASF_PROTOCOL_FAULT_MASK, 0x340)
+
+static uint32_t reset_values[CDNS_I3C_REG_NUM] = {
+    [R_DEV_ID]                    = 0x00005034,
+    [R_CONF_STATUS0]              = 0x7F01016B,
+    [R_CONF_STATUS1]              = 0xACC61127,
+    [R_REV_ID]                    = 0xCAD13C25,
+    [R_CTRL]                      = 0x000000C0,
+    [R_PRESCL_CTRL0]              = 0x007C0004,
+    [R_PRESCL_CTRL1]              = 0x00000009,
+    [R_MST_STATUS0]               = 0x0005003F,
+    [R_SLV_STATUS1]               = 0x00061133,
+    [R_CMD_IBI_THR_CTRL]          = 0x01010101,
+    [R_TX_RX_THR_CTRL]            = 0x00010001,
+    [R_SLV_DDR_TX_RX_THR_CTRL]    = 0x00010001,
+    [R_TTO_PRESCL_CTRL0]          = 0x03FF07FF,
+    [R_TTO_PRESCL_CTRL1]          = 0x03FF00FF,
+    [R_DEVS_CTRL]                 = 0x00000001,
+    [R_DEV_ID0_RR0]               = 0x00000210,
+    [R_DEV_ID0_RR1]               = 0x03920013,
+    [R_DEV_ID0_RR2]               = 0x00006200,
+    [R_DEV_ID1_RR0]               = 0x00000213,
+    [R_DEV_ID2_RR0]               = 0x00000215,
+    [R_DEV_ID3_RR0]               = 0x00000216,
+    [R_DEV_ID4_RR0]               = 0x00000219,
+    [R_DEV_ID5_RR0]               = 0x0000021A,
+    [R_DEV_ID6_RR0]               = 0x0000021C,
+    [R_DEV_ID7_RR0]               = 0x0000021F,
+    [R_DEV_ID8_RR0]               = 0x00000220,
+    [R_DEV_ID9_RR0]               = 0x00000223,
+    [R_DEV_ID10_RR0]              = 0x00000225,
+    [R_DEV_ID11_RR0]              = 0x00000226,
+    [R_SIR_MAP0]                  = 0x00FE00FE,
+    [R_SIR_MAP1]                  = 0x00FE00FE,
+    [R_SIR_MAP2]                  = 0x00FE00FE,
+    [R_SIR_MAP3]                  = 0x00FE00FE,
+    [R_SIR_MAP4]                  = 0x00FE00FE,
+    [R_SIR_MAP5]                  = 0x000000FE,
+    [R_ASF_INT_MASK]              = 0x0000007F,
+    [R_ASF_FATAL_NONFATAL_SELECT] = 0x0000007F,
+    [R_ASF_TRANS_TO_FAULT_MASK]   = 0x0000000F,
+    [R_ASF_PROTOCOL_FAULT_MASK]   = 0xC03FC007,
+};
+
+static int cdns_i3c_ibi_handle(I3CBus *bus, uint8_t addr, bool is_recv)
+{
+    qemu_log_mask(LOG_UNIMP, "cadence-i3c: ibi handle not supported\n");
+    return -1; /* NACK the IBI */
+}
+
+static int cdns_i3c_ibi_recv(I3CBus *bus, uint8_t data)
+{
+    qemu_log_mask(LOG_UNIMP, "cadence-i3c: ibi recv not supported\n");
+    return -1; /* NACK the IBI */
+}
+
+static int cdns_i3c_ibi_finish(I3CBus *bus)
+{
+    qemu_log_mask(LOG_UNIMP, "cadence-i3c: ibi finish not supported\n");
+    return -1; /* NACK the IBI */
+}
+
+static void cdns_i3c_sync_status0(CadenceI3CState *s)
+{
+    uint32_t v = s->regs[R_MST_STATUS0];
+
+    v = FIELD_DP32(v, MST_STATUS0, CMDR_EMP, fifo32_is_empty(&s->cmdr_fifo));
+    v = FIELD_DP32(v, MST_STATUS0, CMDR_FULL, fifo32_is_full(&s->cmdr_fifo));
+    v = FIELD_DP32(v, MST_STATUS0, RX_EMP,  fifo32_is_empty(&s->rx_fifo));
+    v = FIELD_DP32(v, MST_STATUS0, RX_FULL, fifo32_is_full(&s->rx_fifo));
+    v = FIELD_DP32(v, MST_STATUS0, TX_EMP,  fifo32_is_empty(&s->tx_fifo));
+    v = FIELD_DP32(v, MST_STATUS0, TX_FULL, fifo32_is_full(&s->tx_fifo));
+    s->regs[R_MST_STATUS0] = v;
+}
+
+static void cdns_i3c_push_cmdr(CadenceI3CState *s, uint8_t id,
+                               uint32_t bytes, uint8_t err)
+{
+    uint32_t v = 0;
+
+    if (fifo32_is_full(&s->cmdr_fifo)) {
+        s->regs[R_MST_ISR] |= R_MST_ISR_CMDR_OVF_MASK;
+        return;
+    }
+    v = FIELD_DP32(v, CMDR, CMD_ID, id);
+    v = FIELD_DP32(v, CMDR, XFER_BYTES, bytes);
+    v = FIELD_DP32(v, CMDR, ERROR, err);
+    fifo32_push(&s->cmdr_fifo, v);
+}
+
+static void cdns_i3c_update_irq(CadenceI3CState *s)
+{
+    qemu_set_irq(s->irq, (s->regs[R_MST_ISR] & s->regs[R_MST_IMR]) ? 1 : 0);
+    trace_cdns_i3c_irq(DEVICE(s)->canonical_path,
+                       (s->regs[R_MST_ISR] & s->regs[R_MST_IMR]) ? 1 : 0);
+}
+
+/* Find the device-address-table slot the */
+/* driver programmed for this address. */
+static int cdns_i3c_find_slot(CadenceI3CState *s, uint8_t addr, bool *is_i3c)
+{
+    for (int i = 0; i < 12; i++) {
+        uint32_t rr = s->regs[R_DEV_ID0_RR0 + i * 4];
+        if (rr && extract32(rr, 1, 7) == addr) {
+            *is_i3c = !!(rr & R_DEV_ID0_RR0_IS_I3C_MASK);
+            return i;
+        }
+    }
+    return -1;
+}
+
+static void cdns_i3c_drain_tx(CadenceI3CState *s, uint8_t *buf, uint32_t nw)
+{
+    for (uint32_t i = 0; i < nw; i++) {
+        stl_le_p(buf + i * 4, fifo32_is_empty(&s->tx_fifo) ? 0
+                 : fifo32_pop(&s->tx_fifo));
+    }
+}
+
+static void cdns_i3c_push_rx(CadenceI3CState *s, const uint8_t *buf, uint32_t n)
+{
+    for (uint32_t i = 0; i < DIV_ROUND_UP(n, 4); i++) {
+        if (!fifo32_is_full(&s->rx_fifo)) {
+            fifo32_push(&s->rx_fifo, ldl_le_p(buf + i * 4));
+        }
+    }
+}
+
+static void cdns_i3c_entdaa(CadenceI3CState *s)
+{
+    if (i3c_start_send(s->bus, I3C_BROADCAST)) {   /* no targets at all */
+        i3c_end_transfer(s->bus);
+        return;
+    }
+
+    i3c_send_byte(s->bus, I3C_CCC_ENTDAA);         /* sets bus->in_entdaa */
+
+    for (int slot = 1; slot < 12; slot++) {
+        uint32_t rr = s->regs[R_DEV_ID0_RR0 + slot * 4];
+        uint8_t id[8];
+        uint32_t got = 0;
+        uint64_t pid = 0;
+
+        if (!rr || !(rr & R_DEV_ID0_RR0_IS_I3C_MASK) ||
+            (s->regs[R_DEVS_CTRL] & BIT(slot))) {
+            continue;                     /* not a free, pre-programmed slot */
+        }
+        /* Only targets with no dynamic address answer this. */
+        if (i3c_start_recv(s->bus, I3C_BROADCAST)) {
+            break;
+        }
+        i3c_recv(s->bus, id, 8, &got);            /* PID[6], BCR, DCR */
+        if (got != 8) {
+            break;
+        }
+        /* core.c stores the PID pre-reversed, so id[0] is PID[47:40]. */
+        for (int i = 0; i < 6; i++) {
+            pid = (pid << 8) | id[i];
+        }
+        /* core.c stores this byte directly as the address:*/
+        /* send the 7-bit value. */
+        i3c_send_byte(s->bus, extract32(rr, 1, 7));
+
+        s->regs[R_DEV_ID0_RR1 + slot * 4] = (uint32_t)(pid >> 16);
+        s->regs[R_DEV_ID0_RR2 + slot * 4] =
+            ((pid & 0xffff) << 16) | (id[6] << 8) | id[7];
+        s->regs[R_DEVS_CTRL] |= BIT(slot);  /* driver reads this as "newdevs" */
+    }
+    i3c_end_transfer(s->bus);
+}
+
+/* Returns the response error code; *n is the number of bytes transferred. */
+static uint8_t cdns_i3c_exec_ccc(CadenceI3CState *s, uint8_t ccc, uint8_t addr,
+                                 bool rd, uint8_t *buf, uint32_t len,
+                                 uint32_t *n)
+{
+    uint8_t err = CMDR_NO_ERROR;
+
+    if (ccc == I3C_CCC_ENTDAA) {
+        cdns_i3c_entdaa(s);
+        return err;
+    }
+
+    i3c_start_send(s->bus, I3C_BROADCAST);
+    i3c_send_byte(s->bus, ccc);
+
+    if (CCC_IS_DIRECT(ccc)) {
+        if (i3c_start_transfer(s->bus, addr, rd)) {
+            err = CMDR_NACK_RESP;
+        } else if (rd) {
+            i3c_recv(s->bus, buf, len, n);
+            cdns_i3c_push_rx(s, buf, *n);
+        } else if (len) {
+            i3c_send(s->bus, buf, len, n);
+        }
+    } else if (len) {
+        /* Broadcast: ignore NACKs. */
+        i3c_send(s->bus, buf, len, n);
+    }
+    i3c_end_transfer(s->bus);
+    return err;
+}
+
+static uint8_t cdns_i3c_exec_i3c_xfer(CadenceI3CState *s, uint8_t addr,
+                                      bool rd, uint8_t *buf, uint32_t len,
+                                      uint32_t *n)
+{
+    if (i3c_start_transfer(s->bus, addr, rd)) {
+        i3c_end_transfer(s->bus);
+        return CMDR_NACK_RESP;
+    }
+    if (rd) {
+        i3c_recv(s->bus, buf, len, n);
+        cdns_i3c_push_rx(s, buf, *n);
+    } else {
+        i3c_send(s->bus, buf, len, n);
+    }
+    i3c_end_transfer(s->bus);
+    return CMDR_NO_ERROR;
+}
+
+static uint8_t cdns_i3c_exec_i2c_xfer(CadenceI3CState *s, uint8_t addr,
+                                      bool rd, uint8_t *buf, uint32_t len,
+                                      uint32_t *n)
+{
+    uint8_t err = CMDR_NO_ERROR;
+
+    if (legacy_i2c_start_transfer(s->bus, addr, rd)) {
+        legacy_i2c_end_transfer(s->bus);
+        return CMDR_NACK_RESP;
+    }
+    if (rd) {
+        for (*n = 0; *n < len; (*n)++) {
+            buf[*n] = legacy_i2c_recv(s->bus);
+        }
+        legacy_i2c_recv(s->bus);
+        cdns_i3c_push_rx(s, buf, *n);
+    } else {
+        for (*n = 0; *n < len; (*n)++) {
+            if (legacy_i2c_send(s->bus, buf[*n])) {
+                err = CMDR_NACK_RESP;
+                break;
+            }
+        }
+    }
+    legacy_i2c_end_transfer(s->bus);
+    return err;
+}
+
+static void cdns_i3c_exec_cmd(CadenceI3CState *s, uint32_t cmd1, uint32_t cmd0)
+{
+    uint8_t id = FIELD_EX32(cmd1, CMD1_FIFO, CMD_ID);
+    uint8_t ccc = cmd1 & 0xff;                        /* CMD1[7:0] */
+    uint32_t len = FIELD_EX32(cmd0, CMD0_FIFO, PL_LEN);
+    bool rd = FIELD_EX32(cmd0, CMD0_FIFO, RMW);
+    uint8_t addr = FIELD_EX32(cmd0, CMD0_FIFO, DEV_ADDR);
+    uint32_t nw = DIV_ROUND_UP(len, 4);
+    g_autofree uint8_t *buf = g_malloc0(nw * 4 + 4);
+    uint32_t n = 0;
+    uint8_t err;
+    bool is_i3c = true;
+
+    if (!rd) {
+        cdns_i3c_drain_tx(s, buf, nw);
+    }
+
+    if (FIELD_EX32(cmd0, CMD0_FIFO, IS_CCC)) {
+        err = cdns_i3c_exec_ccc(s, ccc, addr, rd, buf, len, &n);
+    } else if (cdns_i3c_find_slot(s, addr, &is_i3c) < 0) {
+        err = CMDR_NACK_RESP;           /* address not in the device table */
+    } else if (is_i3c) {
+        err = cdns_i3c_exec_i3c_xfer(s, addr, rd, buf, len, &n);
+    } else {
+        err = cdns_i3c_exec_i2c_xfer(s, addr, rd, buf, len, &n);
+    }
+
+    cdns_i3c_push_cmdr(s, id, n, err);
+}
+
+
+static void cdns_i3c_transfer(CadenceI3CState *s)
+{
+    /* The driver writes CMD1 then CMD0 for each command. */
+    while (fifo32_num_used(&s->cmd_fifo) >= 2) {
+        uint32_t cmd1 = fifo32_pop(&s->cmd_fifo);
+        uint32_t cmd0 = fifo32_pop(&s->cmd_fifo);
+        cdns_i3c_exec_cmd(s, cmd1, cmd0);
+    }
+    ARRAY_FIELD_DP32(s->regs, MST_ISR, CMDD_EMP, 1);
+}
+
+static void cdns_i3c_update_ctrl(CadenceI3CState *s, uint32_t value)
+{
+    if (FIELD_EX32(value, CTRL, MST_INIT)) {
+        /* Initiate Mastership request */
+    }
+    if (FIELD_EX32(value, CTRL, HJ_INIT)) {
+        /* Initiate Hot-join request */
+    }
+    if (ARRAY_FIELD_EX32(s->regs, MST_STATUS0, OP_MODE) == SLAVE_MODE) {
+        value = FIELD_DP32(value, CTRL, HJ_ACK, 0x0);
+    }
+
+    if (ARRAY_FIELD_EX32(s->regs, CTRL, DEV_EN)) {
+        /* These fields cannot be changed while the controller is enabled */
+        uint32_t locked = R_CTRL_BUS_MODE_MASK | R_CTRL_AHDR_OPT_MASK |
+                          R_CTRL_MCS_EN_MASK | R_CTRL_HALT_EN_MASK;
+
+        value = (value & ~locked) | (s->regs[R_CTRL] & locked);
+    }
+
+    if (FIELD_EX32(value, CTRL, MCS_EN) && FIELD_EX32(value, CTRL, MCS)) {
+        /* Execute commands */
+        cdns_i3c_transfer(s);
+    }
+
+    /* Clear self-cleared bits */
+    value &= ~(R_CTRL_MST_INIT_MASK | R_CTRL_HJ_INIT_MASK | R_CTRL_MCS_MASK);
+    /* Clear reserved bits */
+    value &= ~((1u << 2) | (1u << 27));
+
+    s->regs[R_CTRL] = value;
+}
+
+static void cdns_i3c_update_prescl_ctrl0(CadenceI3CState *s, uint32_t value)
+{
+    if (!ARRAY_FIELD_EX32(s->regs, CTRL, DEV_EN)) {
+        ARRAY_FIELD_DP32(s->regs, PRESCL_CTRL0, I3C, extract32(value, 0, 10));
+        ARRAY_FIELD_DP32(s->regs, PRESCL_CTRL0, I2C, extract32(value, 16, 16));
+    }
+}
+
+static void cdns_i3c_update_prescl_ctrl1(CadenceI3CState *s, uint32_t value)
+{
+    if (!ARRAY_FIELD_EX32(s->regs, CTRL, DEV_EN)) {
+        ARRAY_FIELD_DP32(s->regs, PRESCL_CTRL1, OD_LOW, extract32(value, 0, 8));
+        ARRAY_FIELD_DP32(s->regs, PRESCL_CTRL1, PP_LOW, extract32(value, 8, 8));
+    }
+}
+
+static void cdns_i3c_update_mst_status0(CadenceI3CState *s, uint32_t value)
+{
+    if (FIELD_EX32(value, MST_STATUS0, HALTED)) {
+        /* Do unhalt ? */
+        ARRAY_FIELD_DP32(s->regs, MST_STATUS0, HALTED, 0x0);
+    }
+}
+
+static void cdns_i3c_update_flush_ctrl(CadenceI3CState *s, uint32_t value)
+{
+    if (FIELD_EX32(value, FLUSH_CTRL, CMD_FIFO_FLUSH)) {
+        fifo32_reset(&s->cmd_fifo);
+    }
+    if (FIELD_EX32(value, FLUSH_CTRL, TX_FIFO_FLUSH)) {
+        fifo32_reset(&s->tx_fifo);
+    }
+    if (FIELD_EX32(value, FLUSH_CTRL, RX_FIFO_FLUSH)) {
+        fifo32_reset(&s->rx_fifo);
+    }
+    if (FIELD_EX32(value, FLUSH_CTRL, IMM_FIFO_FLUSH)) {
+        s->regs[R_IMD_CMD0] = 0x0;
+        s->regs[R_IMD_CMD1] = 0x0;
+        s->regs[R_IMD_DATA] = 0x0;
+    }
+    if (FIELD_EX32(value, FLUSH_CTRL, CMD_RESP_FLUSH)) {
+        fifo32_reset(&s->cmdr_fifo);
+    }
+
+}
+
+static void cdns_i3c_update_devs_ctrl(CadenceI3CState *s, uint32_t value)
+{
+    uint32_t dev_active = extract32(value, 1, 11);
+    uint32_t dev_clear = extract32(value, 17, 11);
+
+    for (int i = 0; i < 11; i++) {
+        if ((dev_clear >> i) & 0x1) {
+            /* Each device entry is 4 words: RR0, RR1, RR2 and a gap */
+            s->regs[R_DEV_ID1_RR0 + i * 4] =
+                reset_values[R_DEV_ID1_RR0 + i * 4];
+            s->regs[R_DEV_ID1_RR1 + i * 4] = 0x0;
+            s->regs[R_DEV_ID1_RR2 + i * 4] = 0x0;
+        }
+    }
+    s->regs[R_DEVS_CTRL] = deposit32(s->regs[R_DEVS_CTRL], 1, 11,
+                                     dev_active);
+}
+
+static uint64_t cdns_i3c_read(void *opaque, hwaddr offset, unsigned size)
+{
+    CadenceI3CState *s = CADENCE_I3C(opaque);
+    uint32_t reg_value;
+
+    switch (offset >> 2) {
+    case R_CMDR:
+        reg_value = fifo32_is_empty(&s->cmdr_fifo) ? 0
+                                                   : fifo32_pop(&s->cmdr_fifo);
+        break;
+    case R_RX_FIFO:
+        reg_value = fifo32_is_empty(&s->rx_fifo) ? 0 : fifo32_pop(&s->rx_fifo);
+        break;
+    case R_MST_STATUS0:
+        cdns_i3c_sync_status0(s);
+        /* fallthrough */
+    default:
+        reg_value = s->regs[offset >> 2];
+    }
+
+    trace_cdns_i3c_read(DEVICE(s)->canonical_path, offset, reg_value);
+
+    return reg_value;
+}
+
+static void cdns_i3c_write(void *opaque, hwaddr offset, uint64_t value,
+                         unsigned size)
+{
+    CadenceI3CState *s = CADENCE_I3C(opaque);
+    uint32_t addr = offset >> 2;
+    uint32_t val32 = (uint32_t)value;
+
+    trace_cdns_i3c_write(DEVICE(s)->canonical_path, offset, val32);
+
+    switch (addr) {
+    case R_DEV_ID:
+    case R_CONF_STATUS0:
+    case R_CONF_STATUS1:
+    case R_REV_ID:
+    case R_MST_IMR:
+    case R_MST_ISR:
+    case R_CMDR:
+    case R_IBIR:
+    case R_SLV_IMR:
+    case R_SLV_ISR:
+    case R_SLV_STATUS0:
+    case R_SLV_STATUS1:
+    case R_RX_FIFO:
+    case R_IBI_DATA_FIFO:
+    case R_SLV_DDR_RX_FIFO:
+    case R_GPIR_WORD0:
+    case R_GPOR_WORD0:
+    case R_ASF_SRAM_CORR_FAULT_STATUS:
+    case R_ASF_SRAM_UNCORR_FAULT_STATUS:
+        /* Read-Only */
+        break;
+    case R_CTRL:
+        cdns_i3c_update_ctrl(s, val32);
+        break;
+    case R_PRESCL_CTRL0:
+        cdns_i3c_update_prescl_ctrl0(s, val32);
+        break;
+    case R_PRESCL_CTRL1:
+        cdns_i3c_update_prescl_ctrl1(s, val32);
+        break;
+    case R_MST_IER:
+        /* Clear reserved bits (13 and 19..31) */
+        val32 &= 0x7DFFFu;
+        s->regs[R_MST_IMR] |= val32;
+        cdns_i3c_update_irq(s);
+        break;
+    case R_MST_IDR:
+        s->regs[R_MST_IMR] &= ~val32;
+        cdns_i3c_update_irq(s);
+        break;
+    case R_MST_ICR:
+        s->regs[R_MST_ISR] &= ~val32;
+        cdns_i3c_update_irq(s);
+        break;
+    case R_MST_STATUS0:
+        cdns_i3c_update_mst_status0(s, val32);
+        break;
+    case R_SLV_IER:
+        /* Clear reserved bits (22..31) */
+        val32 &= 0x3FFFFFu;
+        s->regs[R_SLV_IMR] |= val32;
+        break;
+    case R_SLV_IDR:
+        s->regs[R_SLV_IMR] &= ~val32;
+        break;
+    case R_SLV_ICR:
+        s->regs[R_SLV_ISR] &= ~val32;
+        break;
+    case R_FLUSH_CTRL:
+        cdns_i3c_update_flush_ctrl(s, val32);
+        break;
+    case R_CMD0_FIFO:
+        /* Clear reserved bits */
+        val32 &= ~(1u << 11);
+        fifo32_push(&s->cmd_fifo, val32);
+        break;
+    case R_CMD1_FIFO:
+        /* Clear reserved bits */
+        val32 &= ~(0xFFu << 16);
+        fifo32_push(&s->cmd_fifo, val32);
+        break;
+    case R_TX_FIFO:
+        if (!fifo32_is_full(&s->tx_fifo)) {
+            fifo32_push(&s->tx_fifo, val32);
+        } else {
+            s->regs[R_MST_ISR] |= R_MST_ISR_TX_OVF_MASK;
+        }
+        break;
+    case R_SLV_DDR_TX_FIFO:
+        /* Clear reserved bits */
+        val32 &= ~(0xFFFu << 20);
+        s->regs[R_SLV_DDR_TX_FIFO] = val32;
+        break;
+    case R_CMD_IBI_THR_CTRL:
+        /* Clear reserved bits */
+        val32 &= ~((0x7u << 5) | (0x3u << 14) | (0x7u << 21) | (0x3u << 30));
+        s->regs[R_CMD_IBI_THR_CTRL] = val32;
+        break;
+    case R_TTO_PRESCL_CTRL0:
+        /* Clear reserved bits */
+        val32 &= ~((0x1Fu << 11) | (0x3Fu << 26));
+        s->regs[R_TTO_PRESCL_CTRL0] = val32;
+        break;
+    case R_TTO_PRESCL_CTRL1:
+        /* Clear reserved bits */
+        val32 &= ~((0xFFu << 8) | (0x3Fu << 26));
+        s->regs[R_TTO_PRESCL_CTRL1] = val32;
+        break;
+    case R_DEVS_CTRL:
+        cdns_i3c_update_devs_ctrl(s, val32);
+        break;
+    case R_DEV_ID0_RR0:
+    case R_DEV_ID1_RR0:
+    case R_DEV_ID2_RR0:
+    case R_DEV_ID3_RR0:
+    case R_DEV_ID4_RR0:
+    case R_DEV_ID5_RR0:
+    case R_DEV_ID6_RR0:
+    case R_DEV_ID7_RR0:
+    case R_DEV_ID8_RR0:
+    case R_DEV_ID9_RR0:
+    case R_DEV_ID10_RR0:
+    case R_DEV_ID11_RR0:
+        /* Clear reserved bits */
+        val32 &= ~((1u << 8) | (1u << 10) | (1u << 12) | (0xFFFFu << 16));
+        s->regs[addr] = val32;
+        break;
+    default:
+        s->regs[addr] = val32;
+        break;
+    }
+}
+
+static const VMStateDescription vmstate_cdns_i3c = {
+    .name = TYPE_CADENCE_I3C,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (VMStateField[]){
+        VMSTATE_UINT32_ARRAY(regs, CadenceI3CState, CDNS_I3C_REG_NUM),
+        VMSTATE_END_OF_LIST(),
+    }
+};
+
+static const MemoryRegionOps cdns_i3c_ops = {
+    .read = cdns_i3c_read,
+    .write = cdns_i3c_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    }
+};
+
+static void cdns_i3c_reset(Object *obj, ResetType type)
+{
+    CadenceI3CState *s = CADENCE_I3C(obj);
+
+    memset(s->regs, 0x0, sizeof(s->regs));
+    memcpy(s->regs, reset_values, sizeof(s->regs));
+    fifo32_reset(&s->cmd_fifo);
+    fifo32_reset(&s->cmdr_fifo);
+    fifo32_reset(&s->tx_fifo);
+    fifo32_reset(&s->rx_fifo);
+
+}
+
+static void cdns_i3c_realize(DeviceState *dev, Error **errp)
+{
+    CadenceI3CState *s = CADENCE_I3C(dev);
+    g_autofree char *name = g_strdup_printf("cadence.i3c.%d", s->id);
+
+    s->bus = i3c_init_bus(dev, name);
+    I3CBusClass *bc = I3C_BUS_GET_CLASS(s->bus);
+    bc->ibi_handle = cdns_i3c_ibi_handle;
+    bc->ibi_recv = cdns_i3c_ibi_recv;
+    bc->ibi_finish = cdns_i3c_ibi_finish;
+}
+
+static void cdns_i3c_init(Object *obj)
+{
+    CadenceI3CState *s = CADENCE_I3C(obj);
+
+    memory_region_init_io(&s->iomem, obj, &cdns_i3c_ops, s, TYPE_CADENCE_I3C,
+                          CDNS_I3C_REG_SIZE);
+    sysbus_init_irq(SYS_BUS_DEVICE(obj), &s->irq);
+    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->iomem);
+
+    fifo32_create(&s->cmd_fifo, CDNS_I3C_CMD_FIFO_DEPTH);
+    fifo32_create(&s->cmdr_fifo, CDNS_I3C_CMDR_FIFO_DEPTH);
+    fifo32_create(&s->tx_fifo, CDNS_I3C_TX_FIFO_DEPTH);
+    fifo32_create(&s->rx_fifo, CDNS_I3C_RX_FIFO_DEPTH);
+}
+
+static const Property cdns_i3c_properties[] = {
+    DEFINE_PROP_UINT8("device-id", CadenceI3CState, id, 0),
+};
+
+static void cdns_i3c_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->realize = cdns_i3c_realize;
+    device_class_set_props(dc, cdns_i3c_properties);
+    rc->phases.enter = cdns_i3c_reset;
+    dc->vmsd = &vmstate_cdns_i3c;
+    dc->desc = "Cadence I3C Controller";
+}
+
+static const TypeInfo cdns_i3c_info = {
+    .name = TYPE_CADENCE_I3C,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(CadenceI3CState),
+    .instance_init = cdns_i3c_init,
+    .class_init = cdns_i3c_class_init,
+};
+
+static void cdns_i3c_register_types(void)
+{
+    type_register_static(&cdns_i3c_info);
+}
+
+type_init(cdns_i3c_register_types);
diff --git a/hw/i3c/meson.build b/hw/i3c/meson.build
index e614b18712..3858344a3b 100644
--- a/hw/i3c/meson.build
+++ b/hw/i3c/meson.build
@@ -3,4 +3,5 @@ i3c_ss.add(when: 'CONFIG_I3C', if_true: files('core.c'))
 i3c_ss.add(when: 'CONFIG_ASPEED_SOC', if_true: files('aspeed_i3c.c'))
 i3c_ss.add(when: 'CONFIG_DW_I3C', if_true: files('dw-i3c.c'))
 i3c_ss.add(when: 'CONFIG_MOCK_I3C_TARGET', if_true: files('mock-i3c-target.c'))
+i3c_ss.add(when: 'CONFIG_CADENCE_I3C', if_true: files('cadence_i3c.c'))
 system_ss.add_all(when: 'CONFIG_I3C', if_true: i3c_ss)
diff --git a/hw/i3c/trace-events b/hw/i3c/trace-events
index 9e58edec99..e442b48039 100644
--- a/hw/i3c/trace-events
+++ b/hw/i3c/trace-events
@@ -46,3 +46,9 @@ mock_i3c_target_new_ccc(uint8_t ccc) "I3C mock target handle CCC 0x%" PRIx8
 mock_i3c_target_handle_ccc_write(uint32_t num_sent, uint32_t num_to_send) "I3C mock target send %" PRId32 "/%" PRId32 " bytes"
 mock_i3c_target_do_ibi(uint8_t address, bool is_recv) "I3C mock target IBI with address 0x%" PRIx8 " RnW=%d"
 mock_i3c_target_do_ibi_nack(const char *reason) "NACKed from controller when %s target interrupt"
+
+# cdns_i3c,c
+cdns_i3c_read(const char *path, uint64_t offset, uint32_t value) "\t%s:reg[0x%04" PRIx64 "]\t-> 0x%" PRIx32
+cdns_i3c_write(const char *path, uint64_t offset, uint32_t value) "\t%s:reg[0x%04" PRIx64 "]\t<- 0x%04" PRIx32
+cdns_i3c_irq(const char *path, uint32_t value) "\t%s: IRQ -> 0x%" PRIx32
+cdns_i3c_log(const char *path, const char *name, uint32_t value) "\t%s: %s[0x%04" PRIx32 "]"
diff --git a/include/hw/i3c/cadence_i3c.h b/include/hw/i3c/cadence_i3c.h
new file mode 100644
index 0000000000..2e70d54815
--- /dev/null
+++ b/include/hw/i3c/cadence_i3c.h
@@ -0,0 +1,57 @@
+/*
+ * Cadence I3C controller
+ *
+ * Copyright (C) 2026 Kuan-Jui Chiu <kchiu@axiado.com>
+ *                    Ratan Lal Dondi <rdondi@axiado.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef CADENCE_I3C_H
+#define CADENCE_I3C_H
+
+#include "qemu/fifo32.h"
+#include "hw/i3c/i3c.h"
+#include "hw/core/sysbus.h"
+
+#define TYPE_CADENCE_I3C "cadence-i3c"
+OBJECT_DECLARE_SIMPLE_TYPE(CadenceI3CState, CADENCE_I3C)
+
+/*
+ * Sufficiently large enough to handle configurations with large device address
+ * tables.
+ */
+#define CDNS_I3C_REG_SIZE (0x400)
+/* FIFO depths in 32-bit words */
+#define CDNS_I3C_CMD_FIFO_DEPTH (64)
+#define CDNS_I3C_CMDR_FIFO_DEPTH (32)
+#define CDNS_I3C_TX_FIFO_DEPTH (32)
+#define CDNS_I3C_RX_FIFO_DEPTH (128)
+#define CDNS_I3C_REG_NUM (CDNS_I3C_REG_SIZE >> 2)
+#define CMDR_NO_ERROR   0
+#define CMDR_NACK_RESP  9   /* matches the kernel driver *_CMD 3 */
+
+enum OperationMode {
+    SLAVE_MODE = 0,
+    MASTER_MODE = 1
+};
+
+typedef struct CadenceI3CState {
+    SysBusDevice parent;
+
+    MemoryRegion iomem;
+    qemu_irq irq;
+    I3CBus *bus;
+
+    Fifo32 cmd_fifo;
+    Fifo32 cmdr_fifo;
+    Fifo32 tx_fifo;
+    Fifo32 rx_fifo;
+    Fifo32 ibi_fifo;
+    Fifo32 slv_tx_fifo;
+    Fifo32 slv_rx_fifo;
+    uint32_t regs[CDNS_I3C_REG_NUM];
+    uint8_t id;
+} CadenceI3CState;
+
+#endif /* CADENCE_I3C_H */
-- 
2.34.1


