Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09246606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtS57STr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNCN-0007sL-77; Tue, 01 Dec 2026 07:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYNCF-0007qq-Ki
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:42:59 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYNCC-00068S-RQ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:42:58 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso9082908f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796128974; x=1796733774; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T1SEro5cXYohT4HqkP53lh+sLzNgXYI9Bj1s/WxzXnk=;
 b=GtS57STraYmBPuisD/VMXtvAUJdZ0n5thTDBnregIQD2BOLUBntPaRE6Hvznpnbmrz
 jnW1OQ+PHXEVFer7X+mVvvZhiBuYO/ykmQu5D5FiB7Yn+gNdBG+2vPBDYM7nuG+aij2S
 fn9levQ8wAt4J6lB5DDihPry/rixWbyNjiTm5II92pTLtqK+BYcGWtFFKIp92wojP3Mm
 TUmZKM3PqNSebTamtBLVk3sYiNLLx4QRf7EY1d8pVy7LJ2Otd1BS3NDBXmMU5packhmD
 CMqAqybZhnldOT4m11XIAGzxgV0zLsIYEragE4dPSut4si81nGOB7iSAI07k330R/ySq
 InvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796128974; x=1796733774;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T1SEro5cXYohT4HqkP53lh+sLzNgXYI9Bj1s/WxzXnk=;
 b=TAk6njUQwmbNxlrAXFLu80pxRpZ1eexWh2Htlj9ncCqXIqVkLLaTe+bcNZMaf+Rmdl
 m9feCQqSpccOOSiRio5LTu/OGnZ7eU0nkuWdDCisl4d8KVveGOpP1E1EvYyoMoBGp/CC
 1TDMO5KPtD3HECXhgOwCaA1f9A2OV6Toa8p/d1W4FFLEfScZzWglue7gLNx9VQXT4IuS
 UB/FmrBhEJdlGsbAYlF5s7RM0WZflAXz5C3XFgqgIqoFqfc+qcl0ExRtmW8gtdco5kMW
 Uwzm/0mq5O2Ykbgb8MGdSsro3pRsJfrl2eI8kw0kG5vyxQB7voe8EMIvv3LDHpllAQfP
 znHg==
X-Gm-Message-State: APuU4Z/BQoj7CxQL1r1MrGgZfnaroVp3dRIWJwvpRFqyEFSjKe4NqDCw
 dXw7TpahaFN6wycusHJLb2IX6JqPgedpNU2bgYn+cO9rx2CnMhAO2mAaRDUMoA==
X-Gm-Gg: AZFdTZd7RQoe8agMJpUulG1woIzaw6BAgnUsU+eeItYQBMbcis9ChEqNIEc/oqNtLsK
 2gOWZbChpI5dMhReRLCP0kVEBGiHKApUCX/hdjiOvivUPcPsVRFIK/rlLYj9aoytL/ozVeCsBla
 q3w/FRJGoyf6dXTjU1L8Xuo0G9MqGqqsmg7eOqmDeinXlCWDI1FoghUTGDHpWwFExlJwmk33BS+
 SfYNVoPsqBF4wmcj7wEiwASmGEtbp2Fhxb1XYjqyC0/ZUkBeTL17Jy4ulrBYHZkbrfSMW74vJqC
 GkdC8+LG5UorUIIMpTWBVrHVpoI2RR1/h+B6tbHKqg+WNQ1zDR1vTF1j4/QMTS770tA9OjoU53M
 1xhZVsNYmO5yCENwPuMKd0ruv+EqXtmVcub0E/OBm+isxxjeHBEW1XHeA6dKbl0D+szGFtIAaGw
 XZQU2oOn/Ma+LVY12+oS0ELFRmWEYS7EbLwVRy3trZUWfaHfDOTNU1eZNtM4GCZUr9k0z+FBNXm
 WX3wck1oLz1fiHVfgrPYxxee0KUVBk4uC/IfaUpIWGICT/59CT/A7aol8rSOiDFvq+n6mtc2IPg
 ASsBari58LEJKYicva2HbU3VXaT6nfPJbP4QXMdefGidpvArDLYtcG3dEbKmIk7FENxhFBRSmIF
 XhJc3BurufFPMMEXtMcvv
X-Received: by 2002:a05:600c:e40b:b0:4bb:9a6c:8712 with SMTP id
 5b1f17b1804b1-4bb9a6c8724mr456583805e9.12.1796128973637; 
 Tue, 01 Dec 2026 04:42:53 -0800 (PST)
Received: from ehlo.thunderbird.net
 (business-090-187-110-129.90.187.pools.vodafone-ip.de. [90.187.110.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm542692845e9.4.2026.12.01.04.42.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 04:42:53 -0800 (PST)
Date: Tue, 01 Dec 2026 11:42:23 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org,
 =?ISO-8859-1?Q?Oscar_Alejandro_S=E1nchez_Lucero?= <aleszlucero@gmail.com>
CC: "Michael S. Tsirkin" <mst@redhat.com>,
 =?ISO-8859-1?Q?Herv=E9_Poussineau?= <hpoussin@reactos.org>,
 qemu-ppc@nongnu.org,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: Re: [PATCH 4/4] hw/isa/vt82c686: Convert to Resettable interface
In-Reply-To: <20261130-isa-resettable-v1-4-7ce9b1065b7d@gmail.com>
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
 <20261130-isa-resettable-v1-4-7ce9b1065b7d@gmail.com>
Message-ID: <6AB2363C-93C1-4331-AA31-E972CF1305D4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=shentey@gmail.com; helo=mail-wr1-x436.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 30=2E November 2026 17:20:58 UTC schrieb "Oscar Alejandro S=C3=A1nchez =
Lucero" <aleszlucero@gmail=2Ecom>:
>Replace the deprecated device_class_set_legacy_reset() with the
>Resettable interface by implementing the hold phase for the VIA PM,
>Super I/O, and ISA bridge devices=2E
>
>Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail=2Ec=
om>
>---
> hw/isa/vt82c686=2Ec | 34 +++++++++++++++++-----------------
> 1 file changed, 17 insertions(+), 17 deletions(-)
>
>diff --git a/hw/isa/vt82c686=2Ec b/hw/isa/vt82c686=2Ec
>index 99be41d=2E=2Ec50e268 100644
>--- a/hw/isa/vt82c686=2Ec
>+++ b/hw/isa/vt82c686=2Ec
>@@ -174,9 +174,9 @@ static void pm_tmr_timer(ACPIREGS *ar)
>     pm_update_sci(s);
> }
>=20
>-static void via_pm_reset(DeviceState *d)
>+static void via_pm_reset_hold(Object *obj, ResetType type)
> {
>-    ViaPMState *s =3D VIA_PM(d);
>+    ViaPMState *s =3D VIA_PM(obj);
>=20
>     memset(s->dev=2Econfig + PCI_CONFIG_HEADER_SIZE, 0,
>            PCI_CONFIG_SPACE_SIZE - PCI_CONFIG_HEADER_SIZE);
>@@ -232,7 +232,7 @@ static void via_pm_class_init(ObjectClass *klass, con=
st void *data)
>     k->device_id =3D info->device_id;
>     k->class_id =3D PCI_CLASS_BRIDGE_OTHER;
>     k->revision =3D 0x40;
>-    device_class_set_legacy_reset(dc, via_pm_reset);
>+    RESETTABLE_CLASS(klass)->phases=2Ehold =3D via_pm_reset_hold;

Why are there two styles for retrieving the ResettableClass, sometimes inl=
ine and sometimes extracted into an rc variable? Unless there are good reas=
ons for that we should probably settle on one style, at least within one fi=
le=2E

Best regards,
Bernhard

>     /* Reason: part of VIA south bridge, does not exist stand alone */
>     dc->user_creatable =3D false;
>     dc->vmsd =3D &vmstate_acpi;
>@@ -419,9 +419,9 @@ static const MemoryRegionOps vt82c686b_superio_cfg_op=
s =3D {
>     },
> };
>=20
>-static void vt82c686b_superio_reset(DeviceState *dev)
>+static void vt82c686b_superio_reset_hold(Object *obj, ResetType type)
> {
>-    ViaSuperIOState *s =3D VIA_SUPERIO(dev);
>+    ViaSuperIOState *s =3D VIA_SUPERIO(obj);
>=20
>     memset(s->regs, 0, sizeof(s->regs));
>     /* Device ID */
>@@ -458,10 +458,10 @@ static void vt82c686b_superio_init(Object *obj)
>=20
> static void vt82c686b_superio_class_init(ObjectClass *klass, const void =
*data)
> {
>-    DeviceClass *dc =3D DEVICE_CLASS(klass);
>     ISASuperIOClass *sc =3D ISA_SUPERIO_CLASS(klass);
>+    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>=20
>-    device_class_set_legacy_reset(dc, vt82c686b_superio_reset);
>+    rc->phases=2Ehold =3D vt82c686b_superio_reset_hold;
>     sc->serial=2Ecount =3D 2;
>     sc->parallel=2Ecount =3D 1;
>     sc->ide=2Ecount =3D 0; /* emulated by via-ide */
>@@ -535,9 +535,9 @@ static const MemoryRegionOps vt8231_superio_cfg_ops =
=3D {
>     },
> };
>=20
>-static void vt8231_superio_reset(DeviceState *dev)
>+static void vt8231_superio_reset_hold(Object *obj, ResetType type)
> {
>-    ViaSuperIOState *s =3D VIA_SUPERIO(dev);
>+    ViaSuperIOState *s =3D VIA_SUPERIO(obj);
>=20
>     memset(s->regs, 0, sizeof(s->regs));
>     /* Device ID */
>@@ -567,10 +567,10 @@ static void vt8231_superio_init(Object *obj)
>=20
> static void vt8231_superio_class_init(ObjectClass *klass, const void *da=
ta)
> {
>-    DeviceClass *dc =3D DEVICE_CLASS(klass);
>     ISASuperIOClass *sc =3D ISA_SUPERIO_CLASS(klass);
>+    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>=20
>-    device_class_set_legacy_reset(dc, vt8231_superio_reset);
>+    rc->phases=2Ehold =3D vt8231_superio_reset_hold;
>     sc->serial=2Ecount =3D 1;
>     sc->parallel=2Ecount =3D 1;
>     sc->ide=2Ecount =3D 0; /* emulated by via-ide */
>@@ -805,9 +805,9 @@ static void vt82c686b_write_config(PCIDevice *d, uint=
32_t addr,
>     }
> }
>=20
>-static void vt82c686b_isa_reset(DeviceState *dev)
>+static void vt82c686b_isa_reset_hold(Object *obj, ResetType type)
> {
>-    ViaISAState *s =3D VIA_ISA(dev);
>+    ViaISAState *s =3D VIA_ISA(obj);
>     uint8_t *pci_conf =3D s->dev=2Econfig;
>=20
>     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
>@@ -844,7 +844,7 @@ static void vt82c686b_class_init(ObjectClass *klass, =
const void *data)
>     k->device_id =3D PCI_DEVICE_ID_VIA_82C686B_ISA;
>     k->class_id =3D PCI_CLASS_BRIDGE_ISA;
>     k->revision =3D 0x40;
>-    device_class_set_legacy_reset(dc, vt82c686b_isa_reset);
>+    RESETTABLE_CLASS(klass)->phases=2Ehold =3D vt82c686b_isa_reset_hold;
>     dc->desc =3D "ISA bridge";
>     dc->vmsd =3D &vmstate_via;
>     /* Reason: part of VIA VT82C686 southbridge, needs to be wired up */
>@@ -874,9 +874,9 @@ static void vt8231_write_config(PCIDevice *d, uint32_=
t addr,
>     }
> }
>=20
>-static void vt8231_isa_reset(DeviceState *dev)
>+static void vt8231_isa_reset_hold(Object *obj, ResetType type)
> {
>-    ViaISAState *s =3D VIA_ISA(dev);
>+    ViaISAState *s =3D VIA_ISA(obj);
>     uint8_t *pci_conf =3D s->dev=2Econfig;
>=20
>     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
>@@ -909,7 +909,7 @@ static void vt8231_class_init(ObjectClass *klass, con=
st void *data)
>     k->device_id =3D PCI_DEVICE_ID_VIA_8231_ISA;
>     k->class_id =3D PCI_CLASS_BRIDGE_ISA;
>     k->revision =3D 0x10;
>-    device_class_set_legacy_reset(dc, vt8231_isa_reset);
>+    RESETTABLE_CLASS(klass)->phases=2Ehold =3D vt8231_isa_reset_hold;
>     dc->desc =3D "ISA bridge";
>     dc->vmsd =3D &vmstate_via;
>     /* Reason: part of VIA VT8231 southbridge, needs to be wired up */
>

