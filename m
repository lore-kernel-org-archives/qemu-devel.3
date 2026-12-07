Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC2606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=k/uBA57n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPqb-0006L6-6r; Sun, 06 Dec 2026 22:57:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqX-0006Jt-6C; Sun, 06 Dec 2026 22:57:01 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqU-000656-ST; Sun, 06 Dec 2026 22:57:00 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GQzMiqjreARF5RZ8XG18hrV7mW1oJGx5Ikmzk89poSdojx/qOUegCbGbQ/BaG+68sXJAhlLLjID3djgteqn8LikRDnD8+gorXNU+6074GbOEbxHXVknj4gLDNneWhJSnC55m0erLEjICbCaIeQnDleq1+mhJJyjyCQyKLIbMDJjUmsHKiJitx6hPo9+16j8vF5wwQfpXfYuP/PYxp0LwovOfUs2TqPE9/Fbp5VLEoeaNx9hivodw+IlQa7EbQs1RY5DYBxgouOg/pIKX0vAsI7eK9QwdrNnwAs8JMkpTWHAZQ0KRwpRTwzk+xGy+WOCPBM7MbjzbeRriozkZqQfvHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pT1nEzIqnKF8TY77/o+r+gW6Qyjs8xfU0SGqLoeg+G0=;
 b=kcm1bualg4oBcwK5FUeTliKwP89zEv/yRsTWia51rLORR089MtRm8GwNSGmvZvTYa3iMs9fPu4awvWWtmDMAk8U/CsinnTYBFegTwcPdr2LmAfWBCiXQyrkoGk9KtNQHR0D0u6J1WpjEWvJNFpv/xVQL2DunGl/R78+1zMGYuLNCV8vEN1GA/M0KPvjSDYPn0AsOYwkI6S1XrHoLH7cJZK3D2YyJA+dxziHI5Q8xN6+wUFgkQEX+4Uy5LthbSHj61NbhjotnXXwD5u5UkTqh8jCf4PlQmyOWNsVGl+aIgVfQjziIXk5GbRhtJdbjReES+ce5RwbyK8tYggb/0RahDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pT1nEzIqnKF8TY77/o+r+gW6Qyjs8xfU0SGqLoeg+G0=;
 b=k/uBA57nVJJ1HdUz/TXHBcc4Szzr5IfdcnJIJXDBY1Qw3fV092km2z1hh4q8IyG++0LRMwljW/ANXqT0BUG3hZw3iFRzoZ+H4eeOzKXGOXQjYmV5tvNULG+IuK1AJLfgYs34xM3yfHCQHst9KL1dJkVjKuLPlVXDbVpvpvLDDBPxTEyurNb9BLAb2Tiy/Hu1Mwn24sJyvkdOuSKKIcu3b6od1YhWNRh+i4qO6UnlgnkwWaVqMe1H622q6ntbN/CNW2mgWVAkgBQAcCqJWF36s3GmvSNxfzcF1yo9ieHFpK7cLxfIwC29+uXKySgoLvGZA79XYa2J4xBvUat9DdDJLg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUYPR06MB9207.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 03:56:52 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%6]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 03:56:52 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, =?iso-8859-1?Q?C=E9dric_Le_Goater?=
 <clg@kaod.org>, Kane Chen <kane_chen@aspeedtech.com>, "open list:ARM TCG
 CPUs" <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v2 2/3] hw/usb/hcd-ehci-pci: Use DEFINE_TYPES
Thread-Topic: [PATCH v2 2/3] hw/usb/hcd-ehci-pci: Use DEFINE_TYPES
Thread-Index: AQHdhf7+7OkkmxdkxkW+HgBiWJyDmQ==
Date: Mon, 7 Dec 2026 03:56:52 +0000
Message-ID: <20261207035648.3758449-3-jamin_lin@aspeedtech.com>
References: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUYPR06MB9207:EE_
x-ms-publictraffictype: Email
client-request-id: b1850a8f-8a02-4847-8c91-2d57f264dc04
request-id: 7154148d-0364-4ec6-175f-08df541620b2
x-ms-office365-filtering-correlation-id: 7154148d-0364-4ec6-175f-08df541620b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261009223027099003|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003;
x-microsoft-antispam-message-info: Ssk5xzh1V91d0/2mMEF7if6Wm+0hoNXDHUivr00Q+tPL9JTJ65Orf07WOUCOmTUkdgu8KmB8MhJEq3+xttADTljXCCdBIiVDjsz2Mgtv3ZFi1tf9DPHICUERJ6MfZ6FATAxo3QW03l1+j5CdSSwaQUskALRp2rAsVc14wWE1k17Uv7BGvfespwlJu7R55/pY3fnt7yspXFEvaJ03fch3avslqYoljWlgycIk9Dj5cD/5ihd8PXfUtd1w3T6KbKbzOABoLGK04rpoIPpcCFgiMa+COm025bx0VQcaFoLWcBggbKF+2xE7aJX099fEG4szTov2omtJhMVS+S8jL2rj2LNrBnECaIYTbmgQog4rAQ7DiKcerm8RsdG0BXaUc6S5K20dk488zlnNpmsnzMm+5w8iH816SkFycYlXH41+Xs29vF6gW4jdIlki6aXSQXBL0ct8BoQ6PwuChqBoFhbtXD+Z4ngxsi8Z9mbjIlVQsIEim1nJr3Zir6ogDGUDRqyp8XYN64J1gwrN+DKswyMg/fmcf157pkaV0WMshdE63v/CWPeOPq/dg0EOaI9sldfF6aMV2cJ44bP5aFKOu7vKImgwpYPE2MdysrAMGDzvhht1qCLrBeOc3PngMb6PNjH6yc2zJSC8gvoMUaUnuHW88lQF6FMyEMjal52e8Ejz0zfCLpUAEgZbYGtF5U28KbbshpUfAfSSyqP/Es4a4nHNXoqaZocmVgrDK5pjpX7bLTk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261009223027099003)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?GClhs4kG0xc3XbU5jTMZsHAqo8nn9LZLbXCUBynd1kpQ93ua8fhUZBbUWL?=
 =?iso-8859-1?Q?8XbV0vc8x7QX3GdL4fS60LWDQel2Hj1cA0OfsmN4TYxgYg8kBkSBs09jec?=
 =?iso-8859-1?Q?cgr3KnV5x+svuG+AO+IbOo8J6hHOKgqSFAqXFj8RbCWNe/IEviP1QLBlSZ?=
 =?iso-8859-1?Q?B0ktB8kZdAwi+PgYxOY2ZOcKbdDkAlUM22Z+GBsDB/kkJIMh2zIjDV1jKf?=
 =?iso-8859-1?Q?BL/4X0fi90mq62d2pt/waELQEE6Qk8jydSqKl/wvMtkQX80cgmWDn/ikWj?=
 =?iso-8859-1?Q?B2PATsMJ+2ee8lgCXAZicoqBdEdaf9P6vr7RM8Xf9ZE22U5ZU1QsF29wL8?=
 =?iso-8859-1?Q?YS3UQy5VfWis0LWBcnEIxnKvlVdJvZsKUSsZvpzcrLT4Ey9gkJ0sATtcjP?=
 =?iso-8859-1?Q?trqmwmQKFUsnZlkQXoawECnds6Q7pVnWvm2no+CdtVfrWJi9I9MTan9vQF?=
 =?iso-8859-1?Q?AsH4siHfdjKZpZV8QYdtfwfwHOqWjFULZzpZGvZX1s22eaFHcS9MeWg9uN?=
 =?iso-8859-1?Q?RUllpsUoojfzfeOvUOhMJuXgLJjAiBVdrHgQvyHjBpbNqe7ykOfk8Zrz8t?=
 =?iso-8859-1?Q?tIrSqEt/IrPJBRb51E2Q6bMHWMI0QCV1nmZGkivtaH1J61pTwi7aLGVJ2n?=
 =?iso-8859-1?Q?amxfngshpdsExPTVNSzmgCuTsBB6afbgtUYtpcsx8+lQFhz6n8uGam6iKV?=
 =?iso-8859-1?Q?uO5sKcbOvwM0V3AcTjdzAdPaqvkINhAmbkkCjyTfK7tqu4dWXA9JOG5gPl?=
 =?iso-8859-1?Q?eBr7zIRftijWFJhG2ra1cYYsZnh4i6oTsDP21ETQrJxHUbphrlrZATV644?=
 =?iso-8859-1?Q?R6gcqJsa3NfkS/0+qPoV+OGB6QxtznPWrJ4e1pWiCZuXPtbWyQfAAkUHwh?=
 =?iso-8859-1?Q?zm+d4VTRDZnhWJ94ynkL8A7NXzfKKwzpDE877wVSjmaK9xDBtlF/5cLomm?=
 =?iso-8859-1?Q?rQZc1I9hGxh87mQdBGThZ7sQavoKJJNobf7pS+7Q2UCa5bHQFtjjbIGkp7?=
 =?iso-8859-1?Q?ZUY0V/B+YskQ3mpN2DZM+ohlbQEh5nmKqWdIKIKvGokMvRcTUvW2dcYAX4?=
 =?iso-8859-1?Q?n0my0vYEVHOh97Emh32UkJoPKvH2ou0gs7qQ3NWkJopxgwVtlRWx1TLUbF?=
 =?iso-8859-1?Q?c1ifySwLbdfoBLHGa1MIiryQy7lIvsKm4XYv5aFNi6pzvs0yLC6x6ux2/3?=
 =?iso-8859-1?Q?CHRUp1duiUeCTUrCUCvgnbtMqCT+sLFgYVpzdcqUurD7Y8IGnVZ2nKhfMQ?=
 =?iso-8859-1?Q?HfnDPgihUC9fa+1JEUWvJEjQxN9BoH9Nc0Jz2n1k9SbmoIlpjNF2L4pADw?=
 =?iso-8859-1?Q?jszWQ/d3agfQ6jnNE3s1Bk71zOz+7iiRypTa87lghBLYgQgjdj0pevihSd?=
 =?iso-8859-1?Q?SIoIKralT00lS5+xX1thlLZCwU+SqEJfh1jNgcr1ePL5ctGlHTAHEoJ9CD?=
 =?iso-8859-1?Q?v6TVhWpjZ+Wzg4phUZpqPZOgsUrD5lHhngKfp/3ERWWOwHFXaSIdDG4uP9?=
 =?iso-8859-1?Q?KBKqFqB4oHuIucf3Z2a/kxyOsTYLQg0y2ZSLacJq7YILL/RgW8GbG5mj7T?=
 =?iso-8859-1?Q?M04gB9Xw3AfSxx3AO0tuERhRK+6w1r86QB9s83JWY+9U4GMbtbVQdzxFa6?=
 =?iso-8859-1?Q?s9wTc7wZ/TDkOP7urf9Z3nnrHo3bN+vrEejw4sNS9bBJKkC/dIxLc1ExeJ?=
 =?iso-8859-1?Q?bqU/FBT3FIENeMJlkl30C47WPySVxvguNUJ1rSW9QTheGKHCAF0Lh16iLh?=
 =?iso-8859-1?Q?hYHFdN4mKXP3orPiGjNOZ5mF3jt8lsNVVYMXvN4kDh91+7ClQCshBS9st2?=
 =?iso-8859-1?Q?LJWGXlFaKw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7154148d-0364-4ec6-175f-08df541620b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 03:56:52.4387 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1Bt8+JGL5JRxATFaIEA5isvQejV8dk+r9uqtG1mOGl3E445vgNzLNVYf2rK5ecVJ6haMSe2LPGdPI5sNLHTRo77207HNhHTdiVG4hS5UhRw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR06MB9207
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

Register the EHCI PCI types with one TypeInfo array and DEFINE_TYPES().=0A=
This is the current QEMU style for registering types.=0A=
=0A=
No functional change.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: C=E9dric Le Goater <clg@kaod.org>=0A=
---=0A=
 hw/usb/hcd-ehci-pci.c | 99 ++++++++++++++++++++++---------------------=0A=
 1 file changed, 50 insertions(+), 49 deletions(-)=0A=
=0A=
diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c=0A=
index fd35d25340..c35529eece 100644=0A=
--- a/hw/usb/hcd-ehci-pci.c=0A=
+++ b/hw/usb/hcd-ehci-pci.c=0A=
@@ -23,7 +23,6 @@=0A=
 #include "qemu/range.h"=0A=
 =0A=
 typedef struct EHCIPCIInfo {=0A=
-    const char *name;=0A=
     uint16_t vendor_id;=0A=
     uint16_t device_id;=0A=
     uint8_t  revision;=0A=
@@ -164,20 +163,6 @@ static void ehci_class_init(ObjectClass *klass, const =
void *data)=0A=
     device_class_set_legacy_reset(dc, usb_ehci_pci_reset);=0A=
 }=0A=
 =0A=
-static const TypeInfo ehci_pci_type_info =3D {=0A=
-    .name =3D TYPE_PCI_EHCI,=0A=
-    .parent =3D TYPE_PCI_DEVICE,=0A=
-    .instance_size =3D sizeof(EHCIPCIState),=0A=
-    .instance_init =3D usb_ehci_pci_init,=0A=
-    .instance_finalize =3D usb_ehci_pci_finalize,=0A=
-    .abstract =3D true,=0A=
-    .class_init =3D ehci_class_init,=0A=
-    .interfaces =3D (const InterfaceInfo[]) {=0A=
-        { INTERFACE_CONVENTIONAL_PCI_DEVICE },=0A=
-        { },=0A=
-    },=0A=
-};=0A=
-=0A=
 static void ehci_data_class_init(ObjectClass *klass, const void *data)=0A=
 {=0A=
     PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);=0A=
@@ -193,42 +178,58 @@ static void ehci_data_class_init(ObjectClass *klass, =
const void *data)=0A=
     }=0A=
 }=0A=
 =0A=
-static struct EHCIPCIInfo ehci_pci_info[] =3D {=0A=
-    {=0A=
-        .name      =3D "usb-ehci",=0A=
-        .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
-        .device_id =3D PCI_DEVICE_ID_INTEL_82801D, /* ich4 */=0A=
-        .revision  =3D 0x10,=0A=
-    },{=0A=
-        .name      =3D "ich9-usb-ehci1", /* 00:1d.7 */=0A=
-        .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
-        .device_id =3D PCI_DEVICE_ID_INTEL_82801I_EHCI1,=0A=
-        .revision  =3D 0x03,=0A=
-        .companion =3D true,=0A=
-    },{=0A=
-        .name      =3D "ich9-usb-ehci2", /* 00:1a.7 */=0A=
-        .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
-        .device_id =3D PCI_DEVICE_ID_INTEL_82801I_EHCI2,=0A=
-        .revision  =3D 0x03,=0A=
-        .companion =3D true,=0A=
-    }=0A=
+static const EHCIPCIInfo usb_ehci_info =3D {=0A=
+    .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
+    .device_id =3D PCI_DEVICE_ID_INTEL_82801D, /* ich4 */=0A=
+    .revision  =3D 0x10,=0A=
 };=0A=
 =0A=
-static void ehci_pci_register_types(void)=0A=
-{=0A=
-    TypeInfo ehci_type_info =3D {=0A=
-        .parent        =3D TYPE_PCI_EHCI,=0A=
-        .class_init    =3D ehci_data_class_init,=0A=
-    };=0A=
-    int i;=0A=
+static const EHCIPCIInfo ich9_usb_ehci1_info =3D {=0A=
+    .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
+    .device_id =3D PCI_DEVICE_ID_INTEL_82801I_EHCI1,=0A=
+    .revision  =3D 0x03,=0A=
+    .companion =3D true,=0A=
+};=0A=
 =0A=
-    type_register_static(&ehci_pci_type_info);=0A=
+static const EHCIPCIInfo ich9_usb_ehci2_info =3D {=0A=
+    .vendor_id =3D PCI_VENDOR_ID_INTEL,=0A=
+    .device_id =3D PCI_DEVICE_ID_INTEL_82801I_EHCI2,=0A=
+    .revision  =3D 0x03,=0A=
+    .companion =3D true,=0A=
+};=0A=
 =0A=
-    for (i =3D 0; i < ARRAY_SIZE(ehci_pci_info); i++) {=0A=
-        ehci_type_info.name =3D ehci_pci_info[i].name;=0A=
-        ehci_type_info.class_data =3D ehci_pci_info + i;=0A=
-        type_register_static(&ehci_type_info);=0A=
-    }=0A=
-}=0A=
+static const TypeInfo ehci_pci_types[] =3D {=0A=
+    {=0A=
+        .name          =3D TYPE_PCI_EHCI,=0A=
+        .parent        =3D TYPE_PCI_DEVICE,=0A=
+        .instance_size =3D sizeof(EHCIPCIState),=0A=
+        .instance_init =3D usb_ehci_pci_init,=0A=
+        .instance_finalize =3D usb_ehci_pci_finalize,=0A=
+        .abstract      =3D true,=0A=
+        .class_init    =3D ehci_class_init,=0A=
+        .interfaces    =3D (const InterfaceInfo[]) {=0A=
+            { INTERFACE_CONVENTIONAL_PCI_DEVICE },=0A=
+            { },=0A=
+        },=0A=
+    },=0A=
+    {=0A=
+        .name          =3D "usb-ehci",=0A=
+        .parent        =3D TYPE_PCI_EHCI,=0A=
+        .class_init    =3D ehci_data_class_init,=0A=
+        .class_data    =3D &usb_ehci_info,=0A=
+    },=0A=
+    {=0A=
+        .name          =3D "ich9-usb-ehci1", /* 00:1d.7 */=0A=
+        .parent        =3D TYPE_PCI_EHCI,=0A=
+        .class_init    =3D ehci_data_class_init,=0A=
+        .class_data    =3D &ich9_usb_ehci1_info,=0A=
+    },=0A=
+    {=0A=
+        .name          =3D "ich9-usb-ehci2", /* 00:1a.7 */=0A=
+        .parent        =3D TYPE_PCI_EHCI,=0A=
+        .class_init    =3D ehci_data_class_init,=0A=
+        .class_data    =3D &ich9_usb_ehci2_info,=0A=
+    },=0A=
+};=0A=
 =0A=
-type_init(ehci_pci_register_types)=0A=
+DEFINE_TYPES(ehci_pci_types)=0A=
-- =0A=
2.53.0=0A=

