Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9803B606A6B1
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCUxrH0x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY53z-00014a-Tg; Mon, 30 Nov 2026 12:21:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53x-00013G-Ap
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:13 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53v-0003h1-7x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:13 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso4376706a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059270; x=1796664070; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HEq8lI7X9edYFQqUrTUnifnjf1EolnejHmKxN0x1yg8=;
 b=SCUxrH0x/tArFB5YhBN+XZmeBUhDCt+f9NNtlX3N/6d5Yezer4GYDVmblHjPdBp2DI
 C3jjfN1smJZQndUxGoGrWa+vd5zKbaNZ0fQtoXPmBASix+8dSJLWYq9jfVIIkMDNEIqW
 gjLfgGZaSsL9SWYmOlAbLvBlcTnRvxPDJeOGi7pRsJcsxrXoaU5tD09VRlrp7DlA60LK
 RLR7h3R0dHkLmiII290fx4F17YvAO1lBRdOKqRP8iOzyC7Hz5oGltSHsfu0FywlzYw3o
 ZPRHJUeDeV4y4rn981dxyc4n8A8yUGKQexNS1AmM5CO+YxBrq1hzt3fDNQZbGvpgbnzY
 csxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059270; x=1796664070;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HEq8lI7X9edYFQqUrTUnifnjf1EolnejHmKxN0x1yg8=;
 b=kRvG3McckunkBvW/e0UO8w6XS3TOBjPOnQYoKo6/6X/JFjzEoGIr8Py6Pg1TIHxVzy
 pFjWW9EKlKApOwif9leQjT6FukMO3rrW+RKnX2bDK0xH7/6z/UiH9VlCeAxdjFftznQU
 chvgrkOK31n3szWl2rvCwH29kIjcDwfkUWY/aU9owGgDQpV4u8Pa8//LHxa2E3EVPMGs
 3h7cA84vX3VYIi8MaXcQ06VS8BHPwk1vdBo2RtLYRjnxfL5t85FhHi6FraZmTnILOH7T
 H0cnSE30XGllexhcRcjyBfhw2AtkkrMACx5T2EuTUJxuMa0ozSL0LqpUADWLOvypL2hV
 gu7Q==
X-Gm-Message-State: APuU4Z+Q7MT34UAXKx9DakdcobCJesuHS9fTOscGv9+ieJjbhFtNuW7d
 aX0j/o234SqraggYzmJHRVHI2btP4EAW3DLm61HGODf8XHs0LQ4ZGN80
X-Gm-Gg: AZFdTZeZDal6cPsZ4nP3m0lWYAbRNKlSLDN68iLFCq7VFST3AgZip8UUyiNHwtkjB0t
 GyYBh35EWjl+XU1YFxKtYCiBuCPGTi+gOTjnHipHb0DVXamDfUnsOnWcjAi7iWG4Ub4VlL/cBY2
 4u8moL/n1raYPi6zxu1HYeYZ99TlGbGMFTJFz7hUEjGv9pC0eZWjiAegSicbX8Bfooi+jYXGBlR
 7X7K7rUovCUTWIg0ZmabCBHjbUdxZyb1mW2Gt7jpc6P3wqjf4JyNB2gD+Eq+8IBvHt/0KZNeM2V
 KJOUow9Jl8jYdTFPxkldI8aZU4hyFZtA8mCOPKi/wm1TuJseZeGYY1rjfwJiaovgyXsPcNMSBib
 39tyLNwO9u84+yXd0euxUl0fRDGsjzisQ4znTQmXpDxgvR1A/QQ31q3LPVAy+iq7FE7B6BWGF8+
 Z7IPI0Vs/M6Jk5hu0KH/2ex63kDR40aewQ8WKTvGHOP0em94pdZ3UfJVFFqhpFnR1l+GGmmmhfr
 Jpqxe5F6NfRzl2uZ1oDbAYJPIm/UkEuE9F50WZ8kJ9mu6aREqcsKtDO34rF5abwqaoElwLjaWx/
 0HY/zoy4WB+D+geI832JYDkQBM8JSHeIz7DCPj8DOxVau+mmtQ2xjHWDkoEBsiELaD5KRIWk0x5
 X8euIaPlYQPv5fc3lY5bxY8NOL6KPpRs7c8AWgncQCXEomtztmBqU
X-Received: by 2002:a17:90b:52cc:b0:3b3:fcd4:36f with SMTP id
 98e67ed59e1d1-3b41c966a8cmr33304066a91.43.1796059269694; 
 Mon, 30 Nov 2026 09:21:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15559594a12.27.2026.11.30.09.21.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:21:09 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:20:58 +0000
Subject: [PATCH 4/4] hw/isa/vt82c686: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-isa-resettable-v1-4-7ce9b1065b7d@gmail.com>
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase for the VIA PM,
Super I/O, and ISA bridge devices.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/vt82c686.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index 99be41d..c50e268 100644
--- a/hw/isa/vt82c686.c
+++ b/hw/isa/vt82c686.c
@@ -174,9 +174,9 @@ static void pm_tmr_timer(ACPIREGS *ar)
     pm_update_sci(s);
 }
 
-static void via_pm_reset(DeviceState *d)
+static void via_pm_reset_hold(Object *obj, ResetType type)
 {
-    ViaPMState *s = VIA_PM(d);
+    ViaPMState *s = VIA_PM(obj);
 
     memset(s->dev.config + PCI_CONFIG_HEADER_SIZE, 0,
            PCI_CONFIG_SPACE_SIZE - PCI_CONFIG_HEADER_SIZE);
@@ -232,7 +232,7 @@ static void via_pm_class_init(ObjectClass *klass, const void *data)
     k->device_id = info->device_id;
     k->class_id = PCI_CLASS_BRIDGE_OTHER;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, via_pm_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = via_pm_reset_hold;
     /* Reason: part of VIA south bridge, does not exist stand alone */
     dc->user_creatable = false;
     dc->vmsd = &vmstate_acpi;
@@ -419,9 +419,9 @@ static const MemoryRegionOps vt82c686b_superio_cfg_ops = {
     },
 };
 
-static void vt82c686b_superio_reset(DeviceState *dev)
+static void vt82c686b_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -458,10 +458,10 @@ static void vt82c686b_superio_init(Object *obj)
 
 static void vt82c686b_superio_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vt82c686b_superio_reset);
+    rc->phases.hold = vt82c686b_superio_reset_hold;
     sc->serial.count = 2;
     sc->parallel.count = 1;
     sc->ide.count = 0; /* emulated by via-ide */
@@ -535,9 +535,9 @@ static const MemoryRegionOps vt8231_superio_cfg_ops = {
     },
 };
 
-static void vt8231_superio_reset(DeviceState *dev)
+static void vt8231_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -567,10 +567,10 @@ static void vt8231_superio_init(Object *obj)
 
 static void vt8231_superio_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vt8231_superio_reset);
+    rc->phases.hold = vt8231_superio_reset_hold;
     sc->serial.count = 1;
     sc->parallel.count = 1;
     sc->ide.count = 0; /* emulated by via-ide */
@@ -805,9 +805,9 @@ static void vt82c686b_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt82c686b_isa_reset(DeviceState *dev)
+static void vt82c686b_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -844,7 +844,7 @@ static void vt82c686b_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_82C686B_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, vt82c686b_isa_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = vt82c686b_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT82C686 southbridge, needs to be wired up */
@@ -874,9 +874,9 @@ static void vt8231_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt8231_isa_reset(DeviceState *dev)
+static void vt8231_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -909,7 +909,7 @@ static void vt8231_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_8231_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x10;
-    device_class_set_legacy_reset(dc, vt8231_isa_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = vt8231_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT8231 southbridge, needs to be wired up */

-- 
2.53.0


