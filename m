Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E71E606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNfcktNg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOZv-0005ys-1K; Tue, 01 Dec 2026 09:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZV-0005t4-Fy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:08 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZT-0000Al-5J
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:05 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso7119915a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134261; x=1796739061; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2qWFc0zq8D+MmnQeh+djJo83kq12e6f7jg71pVCeS4I=;
 b=nNfcktNgKaYesXYI82fXtqy3sdvsLZ2KVbukTEdjkQ1InJcmejxttcyw3SyESad1Vw
 O4swyJooh5WgKQLtP8+i20xXo+f0ZwUzXaJYTkoP9nCwd/IMJvluixbhwaUZ4YvpyrRl
 C9IXFkSdwm8FNgUaiqQCeZsDh1F1sFMRxGKBFGIlPO5yCYxhRDVj2sF/LhdJ0q0Lv5Nt
 aFevTnyJFYktjD1oynqSfPYtIV8ypIgGxA9911a4NUwlX3o7bHNH277Q1AVGVU5PKGo9
 qh1KGh7c8nVk5Ov6TDPGTKaPc9m0+QAeRELwFFukKQIa7AkZNGOWDzJS6b7lKxWeY60d
 mvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134261; x=1796739061;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2qWFc0zq8D+MmnQeh+djJo83kq12e6f7jg71pVCeS4I=;
 b=avViK10x5q8JzZ+cACJkk93FuvhMZylm89a2AG1S3FsIE/2JNA7KKxB+Gvc/w6ksW4
 qLIDWaeUXPlAMxPfbgXtfX60cUgv8dZ5Q6ZvVfKBd6DIvTVKt9b8Nj5jDkZyoRplpIZ1
 lHgOli2BA3Mo2zscoaj1REFfoVrW8tJkL/rJ0Tf+eZCMPBDnNaR4B7HFP321S+2hkHSa
 ijKgE6lRo19KJUHedhDll5LOqiuP0Fe4ErgtSB2vUv2yLjCX7Vk51Lj+HK6Rjx9YOVqk
 akg1LugdQJtzYKuR65k9T83929JusykLVwsH35fvWPReDIubLHM9tJp486g9xoCppMX/
 WuyA==
X-Gm-Message-State: APuU4Z+ROlfClOtDpjYLyhlEx3lscqCF/N9q3ESzv/tLqd1gZvFyp2pn
 l5ebaHkdH1QC+31+XqXHjqJz1m3CBknnRospckpUx17BAep8wQrIn9Og
X-Gm-Gg: AZFdTZct2HblDpyy3UBnELdXbXTqX0XKJCKtgjk9yWGKFsgDfpACwXnIUlfsw8C7WoO
 nW17JYhhUqe5MxF+3ifNTcMHpK033EmEuXcKe9dbRQc7WOCTGh+Tzn6updw7kMjohcegzBfj+KD
 YBf/iaAsLTiKzaJ+VT8pW06wlItBmbrRUV/+AhNqrhgzFBy2FwlZLfq/2XT3+bmceHr8dpOfzue
 V3POKt6YilgpK3/TVCovmz5TaAj+6H5K9c4vNgFUztnTfGOefkaxFzujN3pzC7v2fXb85uG9/aS
 EBKyg7WJUJ8Z8KS1H7AVXifGhT+r+x92bIoWLMJJa3QwpUkqdwGPBYKJHeNMaikPZL4NUIiL0+B
 IbBwX7SYMyY5rQxvhaylsO3nqdt0Av7FcnX35Qojnm5/QP0xuGA7qPSZehpVbBCzSXxLfImJObt
 juvrCaBwNkOhlgfsXZHqU4IYuALxwDeh/CGoT/mN3W6V37GewnWB0fJ0kO+RLBzLLREbzoN9BVx
 RyTuA/Q+RcWq+0jG79bAceNp0M/TLi3+n5VHocILMYBDTH7eFfpGIEdFtJ/EL+tTkVQ96I0+u0f
 6q6z494gJr7pRAiCnAREsQwtv0WZPNkTH6uGKOopifKcT8faMlkZN9/pQqm3yXuN4flwgwqm2I3
 R1ePuYAJpSDGUSEdgWXrXD/hKoqFePobZZLap3O6qxBniCGynjTOwnA==
X-Received: by 2002:a17:90b:39a7:b0:3b0:e388:d9c9 with SMTP id
 98e67ed59e1d1-3b41c8e0cf0mr24533018a91.12.1796134261296; 
 Tue, 01 Dec 2026 06:11:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0a34asm57821578a91.3.2026.12.01.06.11.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:11:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 14:10:58 +0000
Subject: [PATCH v2 4/4] hw/isa/vt82c686: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-isa-resettable-v2-4-9e16fad75111@gmail.com>
References: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
In-Reply-To: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Bernhard Beschow <shentey@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/vt82c686.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index 99be41d..c41e1fe 100644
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
@@ -224,6 +224,7 @@ static void via_pm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     const ViaPMInitInfo *info = data;
 
     k->realize = via_pm_realize;
@@ -232,7 +233,7 @@ static void via_pm_class_init(ObjectClass *klass, const void *data)
     k->device_id = info->device_id;
     k->class_id = PCI_CLASS_BRIDGE_OTHER;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, via_pm_reset);
+    rc->phases.hold = via_pm_reset_hold;
     /* Reason: part of VIA south bridge, does not exist stand alone */
     dc->user_creatable = false;
     dc->vmsd = &vmstate_acpi;
@@ -419,9 +420,9 @@ static const MemoryRegionOps vt82c686b_superio_cfg_ops = {
     },
 };
 
-static void vt82c686b_superio_reset(DeviceState *dev)
+static void vt82c686b_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -458,10 +459,10 @@ static void vt82c686b_superio_init(Object *obj)
 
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
@@ -535,9 +536,9 @@ static const MemoryRegionOps vt8231_superio_cfg_ops = {
     },
 };
 
-static void vt8231_superio_reset(DeviceState *dev)
+static void vt8231_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -567,10 +568,10 @@ static void vt8231_superio_init(Object *obj)
 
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
@@ -805,9 +806,9 @@ static void vt82c686b_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt82c686b_isa_reset(DeviceState *dev)
+static void vt82c686b_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -837,6 +838,7 @@ static void vt82c686b_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = via_isa_realize;
     k->config_write = vt82c686b_write_config;
@@ -844,7 +846,7 @@ static void vt82c686b_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_82C686B_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, vt82c686b_isa_reset);
+    rc->phases.hold = vt82c686b_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT82C686 southbridge, needs to be wired up */
@@ -874,9 +876,9 @@ static void vt8231_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt8231_isa_reset(DeviceState *dev)
+static void vt8231_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -902,6 +904,7 @@ static void vt8231_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = via_isa_realize;
     k->config_write = vt8231_write_config;
@@ -909,7 +912,7 @@ static void vt8231_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_8231_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x10;
-    device_class_set_legacy_reset(dc, vt8231_isa_reset);
+    rc->phases.hold = vt8231_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT8231 southbridge, needs to be wired up */

-- 
2.53.0


