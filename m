Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7788606A32A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=iCZEbjLy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgZl-0000g8-G4; Wed, 02 Dec 2026 04:24:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZa-0000eW-LK; Wed, 02 Dec 2026 04:24:26 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZY-0003IT-AW; Wed, 02 Dec 2026 04:24:22 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yi+02Lzio5VaTvGff8MDltEbe6FM8JViZ4xeRjIE8APnqy/n3e90eHF6g7IaCWJEoUKW78WTTpK3UE11yW87aUkTUFAUz+HH7ycaQr0I+Tw+8J1mgV0ikFhCJUbCqqllBo8p4tNj3nKlWicCVpTwYYtB1QNWzMb8ByROTiIclR1oHmSbqtwl3GIMmPdNSNmZosdvuPJVexG/1FmIb7WnNjmU5t7m0nBN0yh6MQrBkXayPhUTz8YIsUuBgG6/l8UxO/7ScfrQRPk6MaSReaft76C1VviMKU/5xfX3lkjF4/EnbQ10AWL2LaecOb4xQnfgLlEcFY5L/V++jM+QTEMvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iufltx/tRksHAV9SpObUwwptWc6qFOZb9fgQiHXeofw=;
 b=eEhITCLRSUYVMsOO933qur5xKel7KP2Jx19kZg2ReICibTuvXtE8SW9K+JOv1pwNEduyHUyV6IcS28wPYa02ubSKkcBBNtztcyPBzcCGsN5FVF8djo4khKDhWq8WmewVlSToZTrD2il3L9/maC5u3HMs9gENGoW+1UZ2tNZf8bbmvjXl8TjLfD/exvuNdjyaJP61QQKIrSZtwz6OKAW2Xk6dqIL4slKXqgou6ZxKdltqQV2B4NrPWUdY+kJDO+7dW/xMXXOVCbOygDBvy7G87glessP40y6UPHBUS9aQYGuVqCAyhcj7bAJe179kY0SaK78ckm3/jpuWTcIx1qjb7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iufltx/tRksHAV9SpObUwwptWc6qFOZb9fgQiHXeofw=;
 b=iCZEbjLyk3dxA0vNXd/p+A9aBF4VbXIGKsCZ73PbZ4x2ZfoBq7auEsYmTbSMsjwdTL9ixKNTQivbEEwFrADHlmPw5ba6rjjhHHN+yY95WNgNWRrZu6YhYIUN9046aFExbeQBH7PEaKnMQ98DpmbOsYXdQXJSjHchGr/Y8/ayUb+JVjMmLHF1qBDUJwu54Pz09214xuomFqTK20xD9mQRU23uDrfk4GcL9ypj4HvVdpFh6kootExmd/kNy9SeEUJPmGc1zmY5jo9q2bvcwAGYbdiKrIREBTUYILIoRmFwfbArovLgYH8Eo56aFK5CG2hfeUDhs/liIASKyXgflMZRzg==
Received: from PH0PR07CA0040.namprd07.prod.outlook.com (2603:10b6:510:e::15)
 by LV8PR18MB5653.namprd18.prod.outlook.com (2603:10b6:408:191::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:24:07 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:510:e:cafe::8c) by PH0PR07CA0040.outlook.office365.com
 (2603:10b6:510:e::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:24:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 09:24:06 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id 859954186B52;
 Wed,  2 Dec 2026 01:24:06 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, pbolisetty@axiado.com,
 kchiu@axiado.com, spothuganti@axiado.com, komlodi@google.com, clg@kaod.org,
 jamin_lin@aspeedtech.com, nabihestefan@google.com,
 edgar.iglesias@gmail.com, alistair@alistair23.me,
 Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH 2/2] hw/arm: Wire up the Cadence I3C controller in AX3000 and
 AX3005 SoCs
Date: Wed,  2 Dec 2026 01:23:20 -0800
Message-Id: <20261202092320.1026213-3-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202092320.1026213-1-rdondi@axiado.com>
References: <20261202092320.1026213-1-rdondi@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|LV8PR18MB5653:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ea51098c-36c1-40fe-87a3-08df5056039d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|30052699003|82310400026|22082099003|10067099003|56012099006|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6vKgAO/byF6eFX8kIXDk+qCJJ55RD3IFFEuR4RKPazeDC1twkmLgzz6H2lwVE5vImq6nnfeJwFIpaM4U6gGFW2Y3Oz2qTfDehzs6P/xYDBNw3UM+QbiSVB0lAgp2TkkMFVmphRbqnuDMZt4f40auH4HkGdIWpMsEvIet2Kq2K41vMdbqAE9yBUrnxcWsgvEeztdOjEYiUg+GwOTEBj/AOd8xXSQ00qa9VagPxEvUcthTEV7WqWzVKGMY8ZVjnEGq96Geij18yhMuOjnVxwD30uZCxL5bd/uhP0/LdWoM+xayl6qzWuvlrZoYcDVQiJ8osz2i7CcfnmsgsxsBwLSCnx9ctrB5Ra7nZRJJh9PPWb2UGQ6tlYHI+7jj9JECTSB2pIBPkfn2uXXzLEShN9YJtKPFiPLBx6LJ0WvUG3Q1x/czAOpZYUqIA+0XwbcnLEhmo1bIsKhga3Z5zj6TDPF0gO/k8+wEqnajTyvIpkG74x1CNkZko1lVik8bNhT4rIlit40Xp/zAoUvTUex6dt+iuch6hMEnuNtyn9VTB7FPFeO+c/jr2hksPQ9p1mIWp07QNuNRBol2thiXn8P3xB4PFCWxqgmI0eM6q3GSOOgUaKoSOl5U+8ufn8zn596IP5n7bIEpAEb4CXVSJTTcQgHkD/SDpske1nhnKL0fyoa/wy5RCOLEJm7FCJFkW/uzCPSpTBN7v8ef3qg7XNwm1iMPAQ==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(30052699003)(82310400026)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DFzOOu3bhyerty/O4zQIu8p8aV8Cs/CMtxdDvDE1H5DvV5TnyrYYOzIA/3+9mqYW2zA60gUV/Mx9hjL2NF1K0Ex/X3RJ10rfXZ9B9X3zb7MnLtlcHOuwurKONVW5rnlrnoZCvz8PNs/D6Qd7ZP7/tokJ6l4Z26taN1/JPJqXfDYbgRqOSSF/SUEbiyyzI+qrtbkhARfdahnJU/dSYXm3OFGw47JUWvfRBa6Y1czMuoKK+Nw767bT/2NInEARwxQ6z4FMwE5ngM5sKPg0Po1aDBGkvfS1FIbEl9/rlEtl/ZLAs+s3ALvg/KgrelEhfz9F1cIb7uKBOnnJJpoIfA+1lL6bw8tUWFnfM9ydgMMf5o6d1gtGMmRQ5/QFK/IIBL2Lpwp50im0J4v/0VNU2kOJcfZHNIV8JMYVhgfal6gEmRHDX9n6UnkFf0Uno7jwhHAK
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:24:06.6989 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea51098c-36c1-40fe-87a3-08df5056039d
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR18MB5653
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=rdondi@axiado.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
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

Instantiate Candence I3C controller and map the MMIO regions
at the addresses used by SoC.

The interrupt lines are connected to the GIC
in the order to the guest expects.

Tested with Linux driver, the I3C controller was enumerated
with the Axiado EVK platforms, write and read round trip worked,
and legacy I2C EEPROM reads and writes worked

Signed-off-by: Ratan Lal Dondi <rdondi@axiado.com>
---
 hw/arm/Kconfig              |  1 +
 hw/arm/ax3000-soc.c         | 42 +++++++++++++++++++++++++++++++++++++
 hw/arm/ax3005-soc.c         | 28 +++++++++++++++++++++++++
 include/hw/arm/ax3000-soc.h | 40 +++++++++++++++++++++++++++++++++++
 include/hw/arm/ax3005-soc.h |  9 ++++++++
 5 files changed, 120 insertions(+)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..7fabdbbe30 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -767,6 +767,7 @@ config AXIADO_SOC
     select AXIADO_CLK
     select CADENCE_GPIO
     select AXIADO_SDHCI
+    select CADENCE_I3C
     select UNIMP
 
 config AXIADO_EVK
diff --git a/hw/arm/ax3000-soc.c b/hw/arm/ax3000-soc.c
index 37c938d942..fb6db6feb1 100644
--- a/hw/arm/ax3000-soc.c
+++ b/hw/arm/ax3000-soc.c
@@ -41,6 +41,12 @@ static void ax3000_init(Object *obj)
         g_autofree char *name = g_strdup_printf("gpio%d", i);
         object_initialize_child(obj, name, &s->gpio[i], TYPE_CADENCE_GPIO);
     }
+
+    for (int i = 0; i < AX3000_NUM_I3CS; i++) {
+        g_autofree char *name = g_strdup_printf("i3c%d", i);
+        object_initialize_child(obj, name, &s->i3c[i], TYPE_CADENCE_I3C);
+    }
+
 }
 
 static void ax3000_realize(DeviceState *dev, Error **errp)
@@ -218,6 +224,42 @@ static void ax3000_realize(DeviceState *dev, Error **errp)
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->gpio[i]), 0,
                            qdev_get_gpio_in(gic_dev, gpio_table[i].irq));
     }
+
+    /* I3Cs */
+    const struct {
+        hwaddr addr;
+        unsigned int irq;
+    } i3c_table[] = {
+       { AX3000_I3C0_BASE, AX3000_I3C0_IRQ_BASE },
+       { AX3000_I3C1_BASE, AX3000_I3C1_IRQ_BASE },
+       { AX3000_I3C2_BASE, AX3000_I3C2_IRQ_BASE },
+       { AX3000_I3C3_BASE, AX3000_I3C3_IRQ_BASE },
+       { AX3000_I3C4_BASE, AX3000_I3C4_IRQ_BASE },
+       { AX3000_I3C5_BASE, AX3000_I3C5_IRQ_BASE },
+       { AX3000_I3C6_BASE, AX3000_I3C6_IRQ_BASE },
+       { AX3000_I3C7_BASE, AX3000_I3C7_IRQ_BASE },
+       { AX3000_I3C8_BASE, AX3000_I3C8_IRQ_BASE },
+       { AX3000_I3C9_BASE, AX3000_I3C9_IRQ_BASE },
+       { AX3000_I3C10_BASE, AX3000_I3C10_IRQ_BASE },
+       { AX3000_I3C11_BASE, AX3000_I3C11_IRQ_BASE },
+       { AX3000_I3C12_BASE, AX3000_I3C12_IRQ_BASE},
+       { AX3000_I3C13_BASE, AX3000_I3C13_IRQ_BASE},
+       { AX3000_I3C14_BASE, AX3000_I3C14_IRQ_BASE},
+       { AX3000_I3C15_BASE, AX3000_I3C15_IRQ_BASE},
+       { AX3000_I3C16_BASE, AX3000_I3C16_IRQ_BASE}
+   };
+    for (int i = 0; i < AX3000_NUM_I3CS; i++) {
+            qdev_prop_set_uint8(DEVICE(&s->i3c[i]),
+                                "device-id", i);
+            if (!sysbus_realize(SYS_BUS_DEVICE(&s->i3c[i]), errp)) {
+                return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->i3c[i]), 0, i3c_table[i].addr);
+        sysbus_connect_irq(SYS_BUS_DEVICE(&s->i3c[i]), 0,
+                           qdev_get_gpio_in(gic_dev,
+                                            i3c_table[i].irq));
+    }
 }
 
 static void ax3000_class_init(ObjectClass *oc, const void *data)
diff --git a/hw/arm/ax3005-soc.c b/hw/arm/ax3005-soc.c
index e555b156f4..1fcf4816f6 100644
--- a/hw/arm/ax3005-soc.c
+++ b/hw/arm/ax3005-soc.c
@@ -40,6 +40,11 @@ static void ax3005_init(Object *obj)
         g_autofree char *name = g_strdup_printf("gpio%d", i);
         object_initialize_child(obj, name, &s->gpio[i], TYPE_CADENCE_GPIO);
     }
+
+    for (int i = 0; i < AX3005_NUM_I3CS; i++) {
+        g_autofree char *name = g_strdup_printf("i3c%d", i);
+        object_initialize_child(obj, name, &s->i3c[i], TYPE_CADENCE_I3C);
+    }
 }
 
 static void ax3005_realize(DeviceState *dev, Error **errp)
@@ -200,6 +205,29 @@ static void ax3005_realize(DeviceState *dev, Error **errp)
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->gpio[i]), 0,
                            qdev_get_gpio_in(gic_dev, gpio_table[i].irq));
     }
+
+    /* I3Cs */
+    const struct {
+    int id;
+    hwaddr addr;
+    unsigned int irq;
+    } i3c_table[] = {
+        { 12, AX3005_I3C12_BASE, AX3005_I3C12_IRQ },
+        { 13, AX3005_I3C13_BASE, AX3005_I3C13_IRQ },
+    };
+
+    for (int i = 0; i < AX3005_NUM_I3CS; i++) {
+            qdev_prop_set_uint8(DEVICE(&s->i3c[i]),
+                                "device-id", i3c_table[i].id);
+            if (!sysbus_realize(SYS_BUS_DEVICE(&s->i3c[i]), errp)) {
+                    return;
+        }
+
+        sysbus_mmio_map(SYS_BUS_DEVICE(&s->i3c[i]), 0, i3c_table[i].addr);
+        sysbus_connect_irq(SYS_BUS_DEVICE(&s->i3c[i]), 0,
+                           qdev_get_gpio_in(gic_dev,
+                                            i3c_table[i].irq));
+    }
 }
 
 static void ax3005_class_init(ObjectClass *oc, const void *data)
diff --git a/include/hw/arm/ax3000-soc.h b/include/hw/arm/ax3000-soc.h
index e09cd56c30..9df9e23395 100644
--- a/include/hw/arm/ax3000-soc.h
+++ b/include/hw/arm/ax3000-soc.h
@@ -15,6 +15,7 @@
 #include "hw/misc/axiado_clk.h"
 #include "hw/gpio/cadence_gpio.h"
 #include "hw/sd/axiado_sdhci.h"
+#include "hw/i3c/cadence_i3c.h"
 #include "hw/core/sysbus.h"
 #include "qemu/units.h"
 
@@ -52,12 +53,31 @@ OBJECT_DECLARE_TYPE(Ax3000SoCState, Ax3000SoCClass, AX3000_SOC)
 #define AX3000_TIMER_CTRL       0x8A020000
 #define AX3000_PLL_BASE         0x80000000
 
+#define AX3000_I3C0_BASE        0x80500400
+#define AX3000_I3C1_BASE        0x80500800
+#define AX3000_I3C2_BASE        0x80580400
+#define AX3000_I3C3_BASE        0x80580800
+#define AX3000_I3C4_BASE        0x80600400
+#define AX3000_I3C5_BASE        0x80600800
+#define AX3000_I3C6_BASE        0x80680400
+#define AX3000_I3C7_BASE        0x80680800
+#define AX3000_I3C8_BASE        0x80700400
+#define AX3000_I3C9_BASE        0x80700800
+#define AX3000_I3C10_BASE       0x80780400
+#define AX3000_I3C11_BASE       0x80780800
+#define AX3000_I3C12_BASE       0x80800400
+#define AX3000_I3C13_BASE       0x80800800
+#define AX3000_I3C14_BASE       0x80880400
+#define AX3000_I3C15_BASE       0x80880800
+#define AX3000_I3C16_BASE       0x80620400
+
 enum Ax3000Configuration {
     AX3000_NUM_CPUS     = 4,
     AX3000_NUM_IRQS     = 224,
     AX3000_NUM_BANKS    = 2,
     AX3000_NUM_UARTS    = 4,
     AX3000_NUM_GPIOS    = 8,
+    AX3000_NUM_I3CS     = 17,
 };
 
 struct Ax3000SoCState {
@@ -70,6 +90,7 @@ struct Ax3000SoCState {
     CadenceUARTState    uart[AX3000_NUM_UARTS];
     CadenceGPIOState    gpio[AX3000_NUM_GPIOS];
     AxiadoSDHCIState    sdhci0;
+    CadenceI3CState     i3c[AX3000_NUM_I3CS];
 };
 
 struct Ax3000SoCClass {
@@ -94,6 +115,25 @@ enum Ax3000Irqs {
     AX3000_GPIO5_IRQ    = 188,
     AX3000_GPIO6_IRQ    = 189,
     AX3000_GPIO7_IRQ    = 190,
+
+    /* I3C0..I3C16 use consecutive SPIs, 76..92 */
+    AX3000_I3C0_IRQ_BASE = 76,
+    AX3000_I3C1_IRQ_BASE = 77,
+    AX3000_I3C2_IRQ_BASE = 78,
+    AX3000_I3C3_IRQ_BASE = 79,
+    AX3000_I3C4_IRQ_BASE = 80,
+    AX3000_I3C5_IRQ_BASE = 81,
+    AX3000_I3C6_IRQ_BASE = 82,
+    AX3000_I3C7_IRQ_BASE = 83,
+    AX3000_I3C8_IRQ_BASE = 84,
+    AX3000_I3C9_IRQ_BASE = 85,
+    AX3000_I3C10_IRQ_BASE = 86,
+    AX3000_I3C11_IRQ_BASE = 87,
+    AX3000_I3C12_IRQ_BASE = 88,
+    AX3000_I3C13_IRQ_BASE = 89,
+    AX3000_I3C14_IRQ_BASE = 90,
+    AX3000_I3C15_IRQ_BASE = 91,
+    AX3000_I3C16_IRQ_BASE = 92,
 };
 
 #endif /* AXIADO_AX3000_H */
diff --git a/include/hw/arm/ax3005-soc.h b/include/hw/arm/ax3005-soc.h
index e9faa80dbd..727267119a 100644
--- a/include/hw/arm/ax3005-soc.h
+++ b/include/hw/arm/ax3005-soc.h
@@ -14,6 +14,7 @@
 #include "hw/char/cadence_uart.h"
 #include "hw/gpio/cadence_gpio.h"
 #include "hw/sd/axiado_sdhci.h"
+#include "hw/i3c/cadence_i3c.h"
 #include "hw/core/sysbus.h"
 #include "qemu/units.h"
 
@@ -52,11 +53,15 @@ OBJECT_DECLARE_TYPE(Ax3005SoCState, Ax3005SoCClass, AX3005_SOC)
 
 #define AX3005_TIMER_CTRL       0x48016000
 
+#define AX3005_I3C12_BASE       0x33300400
+#define AX3005_I3C13_BASE       0x33300800
+
 enum Ax3005Configuration {
     AX3005_NUM_CPUS     = 4,
     AX3005_NUM_IRQS     = 224,
     AX3005_NUM_UARTS    = 9,
     AX3005_NUM_GPIOS    = 8,
+    AX3005_NUM_I3CS     = 2,
 };
 
 struct Ax3005SoCState {
@@ -68,6 +73,7 @@ struct Ax3005SoCState {
     CadenceUARTState    uart[AX3005_NUM_UARTS];
     CadenceGPIOState    gpio[AX3005_NUM_GPIOS];
     AxiadoSDHCIState    sdhci0;
+    CadenceI3CState     i3c[AX3005_NUM_I3CS];
 };
 
 struct Ax3005SoCClass {
@@ -97,6 +103,9 @@ enum Ax3005Irqs {
     AX3005_GPIO5_IRQ    = 188,
     AX3005_GPIO6_IRQ    = 189,
     AX3005_GPIO7_IRQ    = 190,
+
+    AX3005_I3C12_IRQ    = 88,
+    AX3005_I3C13_IRQ    = 89,
 };
 
 #endif /* AXIADO_AX3005_H */
-- 
2.34.1


