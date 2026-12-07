Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772F1606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=i5FPV4Oy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPql-0006NJ-4s; Sun, 06 Dec 2026 22:57:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqb-0006Lr-DO; Sun, 06 Dec 2026 22:57:05 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqZ-0006QH-62; Sun, 06 Dec 2026 22:57:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PwNIUS/QDsF33K6B6SjA6HYRVXl/3pzXWANsRqtRaO+mkpNVKRhlREIv6GhdSFKMj9ZQm96Zqt8krjDGZW5f0ADcIQAVA64fT7vMbTww+836bhab7b5fUHRe2cJSoeGeO0b7pQTMImM7EVt5hx6LWxkhgSsbQL/3ST4WFIf9k+DnhIwX44UziC8XIe90idfqKMYB1TO7fCXw6Ms0w7c4cDUz7YC6A5itLCDze0slLZLOw5jqC5YRdgkaphdekyYzif0JuRcWPc+WfF450zwqOGzr/8I8Be2043Df2mHS6wS0u0cEc3QP1bmJVhy6PjlB1MTii1KY+QZgIK6G6NCsoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qgALCWnKTuAtBU5zGtXuECtE4qzgMjyTdftHcMJo3Rk=;
 b=kp/qvbVDaQhJ9fC6Db1CYvFltmkPyoeD4Penk7uKCAuvEgw+cZwjrdsB53FefC75Q2QvIkkA2wssZJLd+rjqEwjsw4twoKYwSPgh7OloD8Xgain5aBs+xSwHVeWdBoKoLJQMp0ax+uTuTgZdssTR7NG1Es36GK/E65vU+3Eryw5Z4QcCSxOYY8nMStag8XjqCS6TVHmmfZaSkrq9LMBft5dvSDoK2Gdeo+W5zaDtAAPJWoI549tskaHDIQ36sTr+Iu1QAKyEnEo8oo4wIcA2QLKY7xMuUsVxtMH9jNI7eom/cR4YqQftX37KP29IGqxsV2UP+X86N8HESlUr6NlLTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qgALCWnKTuAtBU5zGtXuECtE4qzgMjyTdftHcMJo3Rk=;
 b=i5FPV4OypBud+njYKEkMKjfDWNqGS92wYlpknUceX3e4pqaXdpPc5UIxxXRmtkM8s+ygnNpGVKUYvkr+32Zw4stiLI3FhwNjfXniMrqR0olpe6ut54PTK+13QLE6z+cpB3e3nyzXkRShd3wFMPoPF4AopSw1SpAYQIHu0f2ANoxXns/mIeE4C4NJMqY6CJvuSopYQaPqdvoUud98o+iv4rTzYDHLgJdrI1drUi1S4OdGNQCIPF81mWyMwHb77DCEzRCKzyC0YvIccVfqBGeJzh+WaTTCL140qZcLIW3xBg9p9BUWcbhD/n1jQEBfSfrvRE7SZH/IC8C6akJWYuPqdg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB6459.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 03:56:55 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%6]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 03:56:53 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, =?iso-8859-1?Q?C=E9dric_Le_Goater?=
 <clg@kaod.org>, Kane Chen <kane_chen@aspeedtech.com>, "open list:ARM TCG
 CPUs" <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v2 3/3] hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe EHCI
Thread-Topic: [PATCH v2 3/3] hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe
 EHCI
Thread-Index: AQHdhf7+eKCHLV9of06nwUfeYPxACQ==
Date: Mon, 7 Dec 2026 03:56:53 +0000
Message-ID: <20261207035648.3758449-4-jamin_lin@aspeedtech.com>
References: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB6459:EE_
x-ms-publictraffictype: Email
client-request-id: 8b2decb3-9967-4c54-bf73-7730952bc435
request-id: a43d485c-e6a0-4c88-2346-08df54162153
x-ms-office365-filtering-correlation-id: a43d485c-e6a0-4c88-2346-08df54162153
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003;
x-microsoft-antispam-message-info: BlEYpFzocLvOmxELvp2d/3obHVAC8MdZy+z6bwpZt7XsZQEuo2afQYeZfd3LAHrwSW3X/5AWbdflfn0RROEFqh/NTxS0MWPL5JIPlQE9c1rBHH2JL3I5XF6lEa8ytk0LaHQNi9X2lJWSPuPmZXEd3wEAs7HhiF441kpkOS9N2E8ScA/QDF7GVIeMUyGpQpyeBRVrxrJq6+wChnI2oM/yeo4g4dZz4pyW1cIAJP75WtLulxpPwOUTEjV4FGaEnlScmdzJMoGhz1XiKuc0fTATGCh9G3bV0CfMriO4QFKWmLeVHzSw5RpKEyXf37OtJulxLMNV9Q7gkYUSpLT6z+lDvqTNI2iF2dlBYPucQ4wL3AcqoCwVmLS6IZpfwS7cWZTWPay6Nf8evsH0+y3Z+g+FpliRcwgHjEffgg9UaR0x8LPf+EAcFYQ2BOGDNXvTnPQovKNwHHLeNFS3WCVE5VW4m81KPM53xtQJ5V+5viAey1Eud1M3ahRA6/qM8iov/eeBXzjVZ3N2xCFRQvsr3PDBysrdXfU9z3wnYhrklUaEwRFAF3ykC2F4r/TjPlkQkOjucPcSsyT9VJV07OantEYOzLiDpm8Pnpt6PG29U3ZXXT2SCQqXb2N+C5f2/TOF379/8WGfK/cuk3Z039pZng48/pYLmJiPPGPcw6m6in6BcsB3tRASxrPAxcXqNggN6hpr2ieCBj3CKZhU56lNW64T0QyaHxHTXF6ulQoS6H15Bw8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?Ky8v6BADi+urXVJoZXVnCux2BupYZyA9EIY/0V7wGfCvkebMh20Pgui238?=
 =?iso-8859-1?Q?3xos/QonZMBAMdB3lJL5mzCsqrRdTVXj+ZCPwAxc59Cpg8uJJcS5QayJKq?=
 =?iso-8859-1?Q?qpONrTFbluSjsCIIOBzthHt76XaIdNPgOKO/hbLRDxr72+8rdBETqTjp/Q?=
 =?iso-8859-1?Q?2cJPPZl1HotBcgHoFDdUhmGYppR9tqqqZaWfxv6WsQEpsFdE8uZBvt/zbj?=
 =?iso-8859-1?Q?cNLDgwnct2ZKpJ8qOR97rtzbY/DP9ipITjOKmvrSgcvmGDQgUPP3usbDa9?=
 =?iso-8859-1?Q?EWJNW03LJZe3+/yyZQJ6ZWO8Uc4SPV0Xhtn/EChaGJc7jQlayzORw/CIXm?=
 =?iso-8859-1?Q?0C/vUBnOgyeK3sngikfXubxKW+iM6YdxwsiJg2zVQR6CQBjqw8GKf4Hlhh?=
 =?iso-8859-1?Q?JKkK00fVwzUxYj3W6JMkJaj9vZ5Sqseg+Eg1HJ3TmGVFu6GHNU0ca2gsog?=
 =?iso-8859-1?Q?tOvqLVpzjTZz98Qdqy9ArZvsZiiGBXoAWEjHnOBiY0pXld61ljlLkB7bPR?=
 =?iso-8859-1?Q?1WjrhLYahnaZM7WxXH/c/vvHmPedtmdWXFWlO5DUBTseM80VrEh7U6VVgk?=
 =?iso-8859-1?Q?30r70v2HuDem6g5ptseSxLVZ1IZOoddkl+Ws7iaCzeqI9pUkkaqu+Bmjrs?=
 =?iso-8859-1?Q?4zjrd9wVUNBdGSqzMo4xgsp+AcgoiOGoDoQuUMFlHncq3i+WVB/LiudVrg?=
 =?iso-8859-1?Q?Cw2m1kjr3lOdFZZosYmt54tRCHpaB7kkN+6UApZHV6KXm+qYaLXh+Lt8yx?=
 =?iso-8859-1?Q?kkFt2Aj0Hf4se1V8QUc/zwiDWdjvZEExbAJxywCWncmY6jynSodliLBF1Q?=
 =?iso-8859-1?Q?qPL9gxtXZR1QjrB1ebrQa1+Y10awmx7PCILnczU9emsgXGEy3+W9ohRLaL?=
 =?iso-8859-1?Q?/BuCCITJqbMxHkFUXlqqtWzsH444lYUI7qd7QVBAfyyHyTr3kWJxfR+//9?=
 =?iso-8859-1?Q?JqHUBR+M1TxtMDXuZIAccDL5JPWn5U+ZyrsabkCJrPBAMAbJh0bM2MDUCD?=
 =?iso-8859-1?Q?ydP1io86VeBsmByTOT91aM/pvz/oZ58mPrBYYr6r6q8SloKn5NsOmxVUsu?=
 =?iso-8859-1?Q?f8L662NglUyNMBW/TR4TCtHKeLPMyVNLwrTgYWaccsVffDQseoMvOuEW9a?=
 =?iso-8859-1?Q?qkIwnoQ0Lxt4gy0L9Ly/54kUC98YyCD4qZELL+JXnwGpiis75zCh6A+tdw?=
 =?iso-8859-1?Q?Wdf+YfK+/sidhp2xV4slyUFkY34ANxuQ9e3Aq+A1gBL7ExjRfGJduc9hzf?=
 =?iso-8859-1?Q?iTGnaPqxik7jNuU1fsuLMH+rUadJM7rsxRvLkmseP/uJ+9HEbT8PlAyVVg?=
 =?iso-8859-1?Q?3clgfoXcLOKimLR3RiUr+rnmmdySinJSN6V8fJRmnqPlUcPAfsx6bG9uER?=
 =?iso-8859-1?Q?DadS5+O84ZPvVeYhbboeKbjVROoy3/kJMy9aUyaQFl0ROb6nUbdpSU4682?=
 =?iso-8859-1?Q?jHTp/dJMu7dg2ibSHCAgTlmhkBG2uZozCPT1kqp3T2lwkm69Fj7trsh7TE?=
 =?iso-8859-1?Q?PIL4uXLNQDUgP4miExvYfLAnHOcAveKBPHjIA3SjYmefuzp55GkhmowZcg?=
 =?iso-8859-1?Q?5Ko0yOKr0D4atWHZgKsECi0XyC7r9eXhmWVeVamC/vJ77ZC1ijsvQIWlgl?=
 =?iso-8859-1?Q?8el2iJsvd9V9fvHbHK7XWqSe89L62TsUNB2fvKMIk/Pb+32dP0a4EE7I3e?=
 =?iso-8859-1?Q?KhC/+0PXFOcV0UHVLpsGV1AU9zIog20f0JAzKe40VUqXQIkTxjOTu0ArPX?=
 =?iso-8859-1?Q?tNT9ZiC7JVcNB8149me/TdXNC3RoMzrytvVRf2BOOlSiKarNCjPwWO/neR?=
 =?iso-8859-1?Q?5nkuc3wS6w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a43d485c-e6a0-4c88-2346-08df54162153
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 03:56:53.4767 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1EOtifSd1PlR0Id94QegDD7tRqHIEN5/kxsCQMIUS2K0O7ZJGPj7xb2U90Ckxt6ccZfcGIcVYGF9g+T5IiTOZlbGRvEdEKpF7N5UlD8xKVQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6459
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 PCIe EHCI (1a03:2603, rev 0x72, subsystem 1a03:2603) has=0A=
an MSI capability at 0x50 and uses INTA. It supports 64-bit=0A=
addressing.=0A=
=0A=
Add it as a new type, "aspeed-usb-ehci", based on the EHCI PCI device.=0A=
The new type sets the IDs and the interrupt pin, adds the MSI=0A=
capability, and turns on caps-64bit-addr by default.=0A=
=0A=
The guest decides whether to use MSI. If MSI is on, the device sends=0A=
an MSI each time the EHCI raises an interrupt. If MSI is off, the=0A=
device uses INTA. If the board has no MSI support, the device uses=0A=
INTA only.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/usb/hcd-ehci-pci-aspeed.c | 118 +++++++++++++++++++++++++++++++++++=0A=
 hw/arm/Kconfig               |   1 +=0A=
 hw/usb/Kconfig               |   4 ++=0A=
 hw/usb/meson.build           |   1 +=0A=
 4 files changed, 124 insertions(+)=0A=
 create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c=0A=
=0A=
diff --git a/hw/usb/hcd-ehci-pci-aspeed.c b/hw/usb/hcd-ehci-pci-aspeed.c=0A=
new file mode 100644=0A=
index 0000000000..e18fc047b5=0A=
--- /dev/null=0A=
+++ b/hw/usb/hcd-ehci-pci-aspeed.c=0A=
@@ -0,0 +1,118 @@=0A=
+/*=0A=
+ * ASPEED PCIe EHCI=0A=
+ *=0A=
+ * Copyright (c) 2026 ASPEED Technology Inc.=0A=
+ *=0A=
+ * SPDX-License-Identifier: GPL-2.0-or-later=0A=
+ */=0A=
+=0A=
+#include "qemu/osdep.h"=0A=
+#include "qapi/error.h"=0A=
+#include "hw/core/irq.h"=0A=
+#include "hw/core/qdev-properties.h"=0A=
+#include "hw/pci/msi.h"=0A=
+#include "hw/usb/hcd-ehci.h"=0A=
+=0A=
+#define TYPE_ASPEED_EHCI_PCI "aspeed-usb-ehci"=0A=
+OBJECT_DECLARE_TYPE(AspeedEHCIPCIState, AspeedEHCIPCIClass, ASPEED_EHCI_PC=
I)=0A=
+=0A=
+struct AspeedEHCIPCIState {=0A=
+    EHCIPCIState parent_obj;=0A=
+};=0A=
+=0A=
+struct AspeedEHCIPCIClass {=0A=
+    PCIDeviceClass parent_class;=0A=
+=0A=
+    void (*parent_realize)(PCIDevice *dev, Error **errp);=0A=
+    PCIUnregisterFunc *parent_exit;=0A=
+};=0A=
+=0A=
+#define ASPEED_EHCI_PCI_MSI_CAP 0x50=0A=
+=0A=
+/* The EHCI core calls this function when its interrupt changes. */=0A=
+static void aspeed_ehci_pci_set_irq(void *opaque, int n, int level)=0A=
+{=0A=
+    PCIDevice *dev =3D opaque;=0A=
+=0A=
+    /* MSI */=0A=
+    if (msi_enabled(dev)) {=0A=
+        if (level) {=0A=
+            msi_notify(dev, 0);=0A=
+        }=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    /* INTx */=0A=
+    pci_set_irq(dev, level);=0A=
+}=0A=
+=0A=
+static void aspeed_ehci_pci_init(Object *obj)=0A=
+{=0A=
+    qdev_prop_set_bit(DEVICE(obj), "caps-64bit-addr", true);=0A=
+}=0A=
+=0A=
+static void aspeed_ehci_pci_realize(PCIDevice *dev, Error **errp)=0A=
+{=0A=
+    AspeedEHCIPCIClass *ac =3D ASPEED_EHCI_PCI_GET_CLASS(dev);=0A=
+    AspeedEHCIPCIState *s =3D ASPEED_EHCI_PCI(dev);=0A=
+    EHCIState *ehci =3D &s->parent_obj.ehci;=0A=
+    Error *err =3D NULL;=0A=
+    int ret;=0A=
+=0A=
+    ac->parent_realize(dev, &err);=0A=
+    if (err) {=0A=
+        error_propagate(errp, err);=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    /*=0A=
+     * INTx uses INTA. Send the EHCI interrupt to=0A=
+     * aspeed_ehci_pci_set_irq(), which picks MSI or INTx.=0A=
+     */=0A=
+    pci_set_byte(&dev->config[PCI_INTERRUPT_PIN], 1);=0A=
+    qemu_free_irq(ehci->irq);=0A=
+    ehci->irq =3D qemu_allocate_irq(aspeed_ehci_pci_set_irq, dev, 0);=0A=
+=0A=
+    /* If the board has no MSI, use INTx only. */=0A=
+    ret =3D msi_init(dev, ASPEED_EHCI_PCI_MSI_CAP, 1, true, false, NULL);=
=0A=
+    assert(!ret || ret =3D=3D -ENOTSUP);=0A=
+}=0A=
+=0A=
+static void aspeed_ehci_pci_exit(PCIDevice *dev)=0A=
+{=0A=
+    AspeedEHCIPCIClass *ac =3D ASPEED_EHCI_PCI_GET_CLASS(dev);=0A=
+=0A=
+    msi_uninit(dev);=0A=
+    ac->parent_exit(dev);=0A=
+}=0A=
+=0A=
+static void aspeed_ehci_pci_class_init(ObjectClass *klass, const void *dat=
a)=0A=
+{=0A=
+    AspeedEHCIPCIClass *ac =3D ASPEED_EHCI_PCI_CLASS(klass);=0A=
+    PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);=0A=
+    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
+=0A=
+    ac->parent_realize =3D k->realize;=0A=
+    ac->parent_exit =3D k->exit;=0A=
+    k->realize =3D aspeed_ehci_pci_realize;=0A=
+    k->exit =3D aspeed_ehci_pci_exit;=0A=
+    k->vendor_id =3D PCI_VENDOR_ID_ASPEED;=0A=
+    k->device_id =3D 0x2603;=0A=
+    k->revision =3D 0x72;=0A=
+    k->subsystem_vendor_id =3D PCI_VENDOR_ID_ASPEED;=0A=
+    k->subsystem_id =3D 0x2603;=0A=
+    set_bit(DEVICE_CATEGORY_USB, dc->categories);=0A=
+}=0A=
+=0A=
+static const TypeInfo aspeed_ehci_pci_types[] =3D {=0A=
+    {=0A=
+        .name          =3D TYPE_ASPEED_EHCI_PCI,=0A=
+        .parent        =3D TYPE_PCI_EHCI,=0A=
+        .instance_size =3D sizeof(AspeedEHCIPCIState),=0A=
+        .instance_init =3D aspeed_ehci_pci_init,=0A=
+        .class_size    =3D sizeof(AspeedEHCIPCIClass),=0A=
+        .class_init    =3D aspeed_ehci_pci_class_init,=0A=
+    },=0A=
+};=0A=
+=0A=
+DEFINE_TYPES(aspeed_ehci_pci_types)=0A=
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig=0A=
index 391c436eef..1f958cae23 100644=0A=
--- a/hw/arm/Kconfig=0A=
+++ b/hw/arm/Kconfig=0A=
@@ -568,6 +568,7 @@ config ASPEED_SOC=0A=
     select AT24C=0A=
     select PCI_EXPRESS_ASPEED=0A=
     select USB_EHCI_SYSBUS=0A=
+    select USB_EHCI_PCI_ASPEED=0A=
     select SDHCI=0A=
 =0A=
 config MPS2=0A=
diff --git a/hw/usb/Kconfig b/hw/usb/Kconfig=0A=
index 734e411530..c3190d795a 100644=0A=
--- a/hw/usb/Kconfig=0A=
+++ b/hw/usb/Kconfig=0A=
@@ -30,6 +30,10 @@ config USB_EHCI_PCI=0A=
     default y if PCI_DEVICES=0A=
     select USB_EHCI=0A=
 =0A=
+config USB_EHCI_PCI_ASPEED=0A=
+    bool=0A=
+    select USB_EHCI_PCI=0A=
+=0A=
 config USB_EHCI_SYSBUS=0A=
     bool=0A=
     select USB_EHCI=0A=
diff --git a/hw/usb/meson.build b/hw/usb/meson.build=0A=
index 240c5344b7..18862c8cd9 100644=0A=
--- a/hw/usb/meson.build=0A=
+++ b/hw/usb/meson.build=0A=
@@ -19,6 +19,7 @@ system_ss.add(when: 'CONFIG_USB_OHCI_PCI', if_true: files=
('hcd-ohci-pci.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_OHCI_SYSBUS', if_true: files('hcd-ohci-sys=
bus.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_EHCI', if_true: files('hcd-ehci.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_EHCI_PCI', if_true: files('hcd-ehci-pci.c'=
))=0A=
+system_ss.add(when: 'CONFIG_USB_EHCI_PCI_ASPEED', if_true: files('hcd-ehci=
-pci-aspeed.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_EHCI_SYSBUS', if_true: files('hcd-ehci-sys=
bus.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_XHCI', if_true: files('hcd-xhci.c'))=0A=
 system_ss.add(when: 'CONFIG_USB_XHCI_PCI', if_true: files('hcd-xhci-pci.c'=
))=0A=
-- =0A=
2.53.0=0A=

