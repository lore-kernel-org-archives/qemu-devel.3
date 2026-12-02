Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED4B606A33D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Gqj0dz1z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhuJ-0008IR-2r; Wed, 02 Dec 2026 05:49:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhuH-0008Hw-0o; Wed, 02 Dec 2026 05:49:49 -0500
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhuF-0003dU-1Q; Wed, 02 Dec 2026 05:49:48 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q3+SiLwwnOJ19+Lq7NYoEJQmYLp1LG/5sF4kHTACPW2cczF7l6A5ETxF9wT2akoZFZE24uxgw1rTt00Nx/ICMfhLKdsa9pIePPx2yU3MjfuiMqhxvKeimGjl4VRej+lnjPk7zERk7voRDAYev0RAuriDb2xKGRqUfrvFW0YBH2tG8CjEjSJFg+xEgs43oZSyg80fqi5VeQNEmqh0pk2ensK7HYRSGHXU2vfsAg/KbVMHYIJRQMMSkFqHT1RDv6idQHhXZ3QaZK71GQXJjMj0MScbyTl/1zqHadAfbGSzMASJxHCalwJI6wiVeMgz1tCoRs/N4w1IgDzOVNcUrGYy5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zznl6943uIra4DxRpO5WvkDMsyCZLL4/gpGFUMgXwNY=;
 b=oKtXlxiF9frhMqDxr5gmZF+KSCiGpT+k8xSMU/tCmq0ufqitPlYTNV8PFzOmZj6hkr7FrSTLL+eTjI4cFPf251rcg9le1EQloTHi3jPCr/AZd0IqimYkN23uRwiRqUTQrzDwtEWB9mXMhKzmNNWz2L7uQ1zilcsbNAvWiVunxUgmPns7L3n2SFK1EcTYrtZm7DkwWYbOg+UkPGXixZMSRvCctVRBskR2PTpOtRla4vb+XORRrHUP9bz0q+S/PSSeAazJpjqz78BTUjbfTTegH3GblATS+ky63G5kiYMDbbm1FuEYk17Jazj6tIYQbeoULdhFwlZLfzder2ymyWo3DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zznl6943uIra4DxRpO5WvkDMsyCZLL4/gpGFUMgXwNY=;
 b=Gqj0dz1z/VhvQLKjdFp+Wyw3vpug7/Cy7eLsM9df40qttB/oEXw8Ma0IgxiUzL+/NqMTAgiw5OLvbSYsHLH3OlvFM8KmsgOamT/RVR3ORGpQjgOFeb2ldZxXRAcdVb/JBAy5dekHMm7T9iAyxYk61cQPdZbw70U+Klxxce+hWFguu9p9mIDTN6guG6tBMBKbtW39V4b8uXCZ8UaewTshyLAH8RsyciH+dMRG/qwXSjPQ+w2yexYn/pGCapCnabGCBtyqtroEE1VTxuJH94b8GHyCKMx4w9CTEj7sPSgZabQo2UWg/HBgxyDc0zRwKsrAw9JgiSFjLRxvArOZ2+6aEQ==
Received: from CH0PR03CA0428.namprd03.prod.outlook.com (2603:10b6:610:10e::23)
 by PH0PR18MB4637.namprd18.prod.outlook.com (2603:10b6:510:c4::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:49:41 +0000
Received: from CH7PEPF00000019.namprd21.prod.outlook.com
 (2603:10b6:610:10e:cafe::4d) by CH0PR03CA0428.outlook.office365.com
 (2603:10b6:610:10e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 10:49:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CH7PEPF00000019.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.0
 via Frontend Transport; Wed, 2 Dec 2026 10:49:41 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id 7A6924186B58;
 Wed,  2 Dec 2026 02:49:40 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, kchiu@axiado.com,
 pbolisetty@axiado.com, spothuganti@axiado.com, edgar.iglesias@gmail.com,
 alistair@alistair23.me, Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH 2/2] hw/arm: Wire up the Cadence I2C controller in AX3005 SoCs
Date: Wed,  2 Dec 2026 02:49:26 -0800
Message-Id: <20261202104926.1076860-3-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202104926.1076860-1-rdondi@axiado.com>
References: <20261202104926.1076860-1-rdondi@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000019:EE_|PH0PR18MB4637:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7de8f71a-ab7e-4c1b-e2cf-08df5061f810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|30052699003|1800799024|82310400026|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: jFev69c2SejYwBOoQpMFS3Vc8Yzi9XHw+RqtnZyQ1PaVfZmY/MloovVLgXXQRLe3KJjcBUwQ9ycPp1OK10A4N5aa3ofYahPvpnOfVfmQv9mrc3Ak40MfL1JNV+WPwJb4ryz0InLmX0i0Jojrcbs3NQCuuCYkf+vUWznMsmM1kVAoTl9KuT4n6wLcL/JH6WqFq3c4EHVmayJRZ1YVdXVYjnjlwa8JKjSxJIhARNmuNFBy6wiJaZe4qSCotJnEvnZplhjXZw16PgDXAhnjERpwN/XDPjjf48IyhAmzV0RdbnVT3CCNQLVNAvF23PSXCPDgVFPZG2nYMwxWdvs9ZdtsMUNTILRhnfJXfhVl/2EypoivhZAx4qhXPZ+y1jzb2dX32lu9JUDlTHCgIDqHqOh6eKqL7qGa0E7kzFT0gXJC1dIQsP5ZnZAbeL31wh/NV/L/IX0OnWBAvMKOKwjEbqcMWOsXw2MIzCN+PaSENcbPVNwwU8xsloUsorvbq1jjzewnyZGlYVaBFxh+2bJqgVv183tV2M+qPPa+fZH5fOYKL5nhGsq7QZeVzNGI+m+NYCAdSq2YAXzaClvNSP53w239niqd2v0l2rcqsNudvytOpDKXRjEYd2h/Cvh1acZjEFl+NtXdEPZHazpnoqQTJdyRiddunDQRlOhQDBlAzJCkcNf/q6PdO/f3hliCcSxOgYM2Xr/ObflafTefKC4xE1xofQ==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(30052699003)(1800799024)(82310400026)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6GB9bUZ1KeC9PznOeuyuDejLMuMzWNObbLtPNgVUsXzlUB/Iz/kgzGN49DX1OLVlaqxLZ1lXs4xFMTcC+XcQqmYCu6V4xMJQf3tMV3M5O/2Z8UIb8cscYawQx4se9/drzPPgGVqB4I63wIsZr/hGx2dhrwc8F8WQFC0jaA0RCbgM1JPtvMJcrNL1Cg3b3h11PGqgWVKr9XtMhNkov5SuNqXew0rE9gydyXaLdc+xZx8OwI7meyrMqpcz0S8FRTzo7oTbp+sI3zkIHcMARVoEb7YVv9JEmvec0voiSSTTEUCoOOzIYR4gg2SOHeeV721xE143BX1u3YP85NU6EmYXfiaZNUadUZ4GSYzsJe+UbB3ecl6McSmq+O+f9ZgReyMUheD06zxvTVM2klXGJ1P44gjpJoUgzGx0S6LTKmL0oJaYsKerEynCxqrWaP7fanUe
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:49:41.1566 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7de8f71a-ab7e-4c1b-e2cf-08df5061f810
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000019.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR18MB4637
Received-SPF: pass client-ip=2a01:111:f403:c005::5;
 envelope-from=rdondi@axiado.com;
 helo=CO1PR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instantiate Candence I2C controller and map the MMIO regions
at the addresses used by SoC.

The interrupt lines are connected to the GIC
in the order to the guest expects.

Tested with the Linux driver on the Axiado EVK: the
controller probes and write/read round trips work.

Signed-off-by: Ratan Lal Dondi <rdondi@axiado.com>
---
 hw/arm/Kconfig              |  1 +
 hw/arm/ax3005-soc.c         | 62 +++++++++++++++++++++++++++++
 include/hw/arm/ax3005-soc.h | 77 ++++++++++++++++++++++++++++++++++++-
 3 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..9ba5a15d71 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -767,6 +767,7 @@ config AXIADO_SOC
     select AXIADO_CLK
     select CADENCE_GPIO
     select AXIADO_SDHCI
+    select CADENCE_I2C
     select UNIMP
 
 config AXIADO_EVK
diff --git a/hw/arm/ax3005-soc.c b/hw/arm/ax3005-soc.c
index e555b156f4..722ded0f7c 100644
--- a/hw/arm/ax3005-soc.c
+++ b/hw/arm/ax3005-soc.c
@@ -40,6 +40,11 @@ static void ax3005_init(Object *obj)
         g_autofree char *name = g_strdup_printf("gpio%d", i);
         object_initialize_child(obj, name, &s->gpio[i], TYPE_CADENCE_GPIO);
     }
+
+    for (int i = 0; i < AX3005_NUM_I2CS; i++) {
+        g_autofree char *name = g_strdup_printf("i2c%d", i);
+        object_initialize_child(obj, name, &s->i2c[i], TYPE_CADENCE_I2C);
+    }
 }
 
 static void ax3005_realize(DeviceState *dev, Error **errp)
@@ -200,6 +205,63 @@ static void ax3005_realize(DeviceState *dev, Error **errp)
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->gpio[i]), 0,
                            qdev_get_gpio_in(gic_dev, gpio_table[i].irq));
     }
+
+       /* I2Cs */
+    const struct {
+        int id;
+        hwaddr addr;
+        unsigned int irq;
+    } i2c_table[] = {
+        { 0, AX3005_I2C0_BASE, AX3005_I2C0_IRQ },
+        { 1, AX3005_I2C1_BASE, AX3005_I2C1_IRQ },
+        { 2, AX3005_I2C2_BASE, AX3005_I2C2_IRQ },
+        { 3, AX3005_I2C3_BASE, AX3005_I2C3_IRQ },
+        { 4, AX3005_I2C4_BASE, AX3005_I2C4_IRQ },
+        { 5, AX3005_I2C5_BASE, AX3005_I2C5_IRQ },
+        { 6, AX3005_I2C6_BASE, AX3005_I2C6_IRQ },
+        { 7, AX3005_I2C7_BASE, AX3005_I2C7_IRQ },
+        { 8, AX3005_I2C8_BASE, AX3005_I2C8_IRQ },
+        { 9, AX3005_I2C9_BASE, AX3005_I2C9_IRQ },
+        { 10, AX3005_I2C10_BASE, AX3005_I2C10_IRQ },
+        { 11, AX3005_I2C11_BASE, AX3005_I2C11_IRQ },
+        { 14, AX3005_I2C14_BASE, AX3005_I2C14_IRQ },
+        { 15, AX3005_I2C15_BASE, AX3005_I2C15_IRQ },
+        { 16, AX3005_I2C16_BASE, AX3005_I2C16_IRQ },
+        { 17, AX3005_I2C17_BASE, AX3005_I2C17_IRQ },
+        { 18, AX3005_I2C18_BASE, AX3005_I2C18_IRQ },
+        { 19, AX3005_I2C19_BASE, AX3005_I2C19_IRQ },
+        { 20, AX3005_I2C20_BASE, AX3005_I2C20_IRQ },
+        { 21, AX3005_I2C21_BASE, AX3005_I2C21_IRQ },
+        { 22, AX3005_I2C22_BASE, AX3005_I2C22_IRQ },
+        { 23, AX3005_I2C23_BASE, AX3005_I2C23_IRQ },
+        { 24, AX3005_I2C24_BASE, AX3005_I2C24_IRQ },
+        { 25, AX3005_I2C25_BASE, AX3005_I2C25_IRQ },
+        { 26, AX3005_I2C26_BASE, AX3005_I2C26_IRQ },
+        { 27, AX3005_I2C27_BASE, AX3005_I2C27_IRQ },
+        { 28, AX3005_I2C28_BASE, AX3005_I2C28_IRQ },
+        { 29, AX3005_I2C29_BASE, AX3005_I2C29_IRQ },
+        { 30, AX3005_I2C30_BASE, AX3005_I2C30_IRQ },
+        { 31, AX3005_I2C31_BASE, AX3005_I2C31_IRQ },
+        { 32, AX3005_I2C32_BASE, AX3005_I2C32_IRQ },
+        { 33, AX3005_I2C33_BASE, AX3005_I2C33_IRQ },
+        { 34, AX3005_I2C34_BASE, AX3005_I2C34_IRQ },
+        { 35, AX3005_I2C35_BASE, AX3005_I2C35_IRQ },
+        { 36, AX3005_I2C36_BASE, AX3005_I2C36_IRQ },
+
+    };
+
+    for (int i = 0; i < AX3005_NUM_I2CS; i++) {
+         qdev_prop_set_uint8(DEVICE(&s->i2c[i]),
+                                "device-id", i2c_table[i].id);
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->i2c[i]), errp)) {
+            return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->i2c[i]), 0, i2c_table[i].addr);
+        sysbus_connect_irq(SYS_BUS_DEVICE(&s->i2c[i]), 0,
+                           qdev_get_gpio_in(gic_dev, i2c_table[i].irq));
+    }
+
 }
 
 static void ax3005_class_init(ObjectClass *oc, const void *data)
diff --git a/include/hw/arm/ax3005-soc.h b/include/hw/arm/ax3005-soc.h
index e9faa80dbd..a798fbd425 100644
--- a/include/hw/arm/ax3005-soc.h
+++ b/include/hw/arm/ax3005-soc.h
@@ -14,6 +14,7 @@
 #include "hw/char/cadence_uart.h"
 #include "hw/gpio/cadence_gpio.h"
 #include "hw/sd/axiado_sdhci.h"
+#include "hw/i2c/cadence_i2c.h"
 #include "hw/core/sysbus.h"
 #include "qemu/units.h"
 
@@ -52,11 +53,48 @@ OBJECT_DECLARE_TYPE(Ax3005SoCState, Ax3005SoCClass, AX3005_SOC)
 
 #define AX3005_TIMER_CTRL       0x48016000
 
+#define AX3005_I2C0_BASE        0x33000400
+#define AX3005_I2C1_BASE        0x33000800
+#define AX3005_I2C2_BASE        0x33080400
+#define AX3005_I2C3_BASE        0x33080800
+#define AX3005_I2C4_BASE        0x33100400
+#define AX3005_I2C5_BASE        0x33100800
+#define AX3005_I2C6_BASE        0x33180400
+#define AX3005_I2C7_BASE        0x33180800
+#define AX3005_I2C8_BASE        0x33200400
+#define AX3005_I2C9_BASE        0x33200800
+#define AX3005_I2C10_BASE       0x33280400
+#define AX3005_I2C11_BASE       0x33280800
+#define AX3005_I2C14_BASE       0x33380400
+#define AX3005_I2C15_BASE       0x33380800
+#define AX3005_I2C16_BASE       0x33120400
+#define AX3005_I2C17_BASE       0x33021400
+#define AX3005_I2C18_BASE       0x33021800
+#define AX3005_I2C19_BASE       0x330c0400
+#define AX3005_I2C20_BASE       0x330c0800
+#define AX3005_I2C21_BASE       0x330c0c00
+#define AX3005_I2C22_BASE       0x331a0800
+#define AX3005_I2C23_BASE       0x33302800
+#define AX3005_I2C24_BASE       0x33302c00
+#define AX3005_I2C25_BASE       0x33303000
+#define AX3005_I2C26_BASE       0x33382000
+#define AX3005_I2C27_BASE       0x33382400
+#define AX3005_I2C28_BASE       0x33382800
+#define AX3005_I2C29_BASE       0x33382c00
+#define AX3005_I2C30_BASE       0x33383000
+#define AX3005_I2C31_BASE       0x33383400
+#define AX3005_I2C32_BASE       0x33383800
+#define AX3005_I2C33_BASE       0x33282400
+#define AX3005_I2C34_BASE       0x33282800
+#define AX3005_I2C35_BASE       0x33282c00
+#define AX3005_I2C36_BASE       0x33283000
+
 enum Ax3005Configuration {
     AX3005_NUM_CPUS     = 4,
-    AX3005_NUM_IRQS     = 224,
+    AX3005_NUM_IRQS     = 256,
     AX3005_NUM_UARTS    = 9,
     AX3005_NUM_GPIOS    = 8,
+    AX3005_NUM_I2CS     = 35,
 };
 
 struct Ax3005SoCState {
@@ -68,6 +106,7 @@ struct Ax3005SoCState {
     CadenceUARTState    uart[AX3005_NUM_UARTS];
     CadenceGPIOState    gpio[AX3005_NUM_GPIOS];
     AxiadoSDHCIState    sdhci0;
+    CadenceI2CState     i2c[AX3005_NUM_I2CS];
 };
 
 struct Ax3005SoCClass {
@@ -97,6 +136,42 @@ enum Ax3005Irqs {
     AX3005_GPIO5_IRQ    = 188,
     AX3005_GPIO6_IRQ    = 189,
     AX3005_GPIO7_IRQ    = 190,
+
+    AX3005_I2C0_IRQ     = 76,
+    AX3005_I2C1_IRQ     = 77,
+    AX3005_I2C2_IRQ     = 78,
+    AX3005_I2C3_IRQ     = 79,
+    AX3005_I2C4_IRQ     = 80,
+    AX3005_I2C5_IRQ     = 81,
+    AX3005_I2C6_IRQ     = 82,
+    AX3005_I2C7_IRQ     = 83,
+    AX3005_I2C8_IRQ     = 84,
+    AX3005_I2C9_IRQ     = 85,
+    AX3005_I2C10_IRQ    = 86,
+    AX3005_I2C11_IRQ    = 87,
+    AX3005_I2C14_IRQ    = 90,
+    AX3005_I2C15_IRQ    = 91,
+    AX3005_I2C16_IRQ    = 92,
+    AX3005_I2C17_IRQ    = 213,
+    AX3005_I2C18_IRQ    = 214,
+    AX3005_I2C19_IRQ    = 215,
+    AX3005_I2C20_IRQ    = 216,
+    AX3005_I2C21_IRQ    = 217,
+    AX3005_I2C22_IRQ    = 218,
+    AX3005_I2C23_IRQ    = 219,
+    AX3005_I2C24_IRQ    = 220,
+    AX3005_I2C25_IRQ    = 221,
+    AX3005_I2C26_IRQ    = 222,
+    AX3005_I2C27_IRQ    = 223,
+    AX3005_I2C28_IRQ    = 224,
+    AX3005_I2C29_IRQ    = 225,
+    AX3005_I2C30_IRQ    = 226,
+    AX3005_I2C31_IRQ    = 227,
+    AX3005_I2C32_IRQ    = 228,
+    AX3005_I2C33_IRQ    = 238,
+    AX3005_I2C34_IRQ    = 239,
+    AX3005_I2C35_IRQ    = 240,
+    AX3005_I2C36_IRQ    = 241,
 };
 
 #endif /* AXIADO_AX3005_H */
-- 
2.34.1


