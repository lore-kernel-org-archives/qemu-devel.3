Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F5606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=I2WnOZZV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPqZ-0006KY-W6; Sun, 06 Dec 2026 22:57:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqW-0006Jm-Ur; Sun, 06 Dec 2026 22:57:00 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqU-0005zK-SZ; Sun, 06 Dec 2026 22:57:00 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KdzfqbCDvFAAonAB0Fi84sFm4PWfVRC1Z99BlGSpoWbTVF6MbUr3vLMBrz7E8IdHz+t/jlW5t2pllRiE0EmoHsotVx4zLIap25Qyxc5hlrX/ZF4dEiGaQztHwFUkIXHYXJecg5iLyYjpGAAghxqs+vHLUkBU6L73f1cFwk/224CQKP3KljvTfUnYMuA7UcCbh986CWNBR1A06zEla15rfQB9vezlO23MrxumrbGaPDEnKKyQTH4hkhYwJIrZwpbgtjGHe3pQFxdBjIM+bsyvjmxdI2Njka25vhLV3xcSWYailOpwQMQgZoH2cSpLMc3hEbSzy3aQ6TDTz2nhAkaqEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3twbCDql2tRILhRMG8QEilSyD9fikB1k4XTmh4eR4ZU=;
 b=buxAS/SEkpWqZEyw32IUJiqiuqkH1c4zUlDuRlV/1w+UlK1ww+biw0DNM0bqFrJ+LANGFx3ByW+27nXZhcUizff3/r67AHRtoFYjaHFyDCZbpOIG6D+Ig/zK+4qsLoTd2x/lzBTLJz+gicnkUoyK3o5NI+Bz/C9RfUl2eroPL+Cdwf8k98Fc3gBXRLn8AtggSWdrj5gItWDs//ftXg3ZPFLhm05vjpDBVO+sD1RaxGSrMMetYx7DsJVjExuORFIXq4APai+9+GewpBkWTEVy/DDwnOaF8632QcgDTUy5d3own2xmeS0s1sgYOTiY5aFSWTM5WcZD3PUB7QlyoBD9vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3twbCDql2tRILhRMG8QEilSyD9fikB1k4XTmh4eR4ZU=;
 b=I2WnOZZVNJCKIXxr3hr+VWK1LLf2f5k99dMNxBYmBuw39T+sK1N/wPWrIJb6sIIWKmUdn5/9x0wHwv7mCDgrWjYq2of6Ey0YH1k1z4yXp2fO4Qe7cqguLdNQ4FSbO0c2N14W5opUJT7md2IU0DQel/cnmMar56o19BRdOp/StvIctjjDb0ek4uq5PzVW7S21uZG4tayE6aOEjgiP3QIz523nya6MOMhJK4OBmrBmh4QExrYXGbaSxO7JRGHgQBmBZi6AyOLb4qy7lh3NHn0h2gqyGqVx/u0phv4rRZqNVZfpC5QwWWtisK8HuOun6yXzRw6N/ubFMPjWa6VtF6hWsQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KL1PR06MB6234.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 03:56:50 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%6]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 03:56:50 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, =?iso-8859-1?Q?C=E9dric_Le_Goater?=
 <clg@kaod.org>, Kane Chen <kane_chen@aspeedtech.com>, "open list:ARM TCG
 CPUs" <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v2 0/3] Add the AST2700 PCIe EHCI
Thread-Topic: [PATCH v2 0/3] Add the AST2700 PCIe EHCI
Thread-Index: AQHdhf78c4KQtIy8kE2kMBTo8/YrYg==
Date: Mon, 7 Dec 2026 03:56:50 +0000
Message-ID: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KL1PR06MB6234:EE_
x-ms-publictraffictype: Email
client-request-id: 8b5b6e0b-620d-4de4-b7bf-51e105eb5055
request-id: ea304805-a39c-49fb-22ab-08df54161f7a
x-ms-office365-filtering-correlation-id: ea304805-a39c-49fb-22ab-08df54161f7a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|38070700021|18002099003|56012099006|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003;
x-microsoft-antispam-message-info: +S6WeRu7pd3Q5MLelhgyZFmhYiQ+MKtihCq7QZWEenhg5pya4PIklb+BzCFvyfzOEoFTHFUEQ44Qr94OigYbn6GTZIm9V57HLd3AwcMh3otKq1/W8DS09rNn4qXkUUhEDeqI8qtWOqP/q9RA7mf5xNCpcbGLQiq0IVnJJD9LggMHRoKbh6tWkGLa7c6XCR0QcyXsxfdp8QpIu+vMq+S7ef8k+1dKVjep11NzGW4nMFHYE/jBlO6YWhDmLTqkIh0/qq/51SkVlF94n+jsFZE/ZfcHWPv8HYx76yVEkO5JcS0jrXcc7mMcmmjYwj9aRngrfsQDVmuBu6IhhxGc9A/MgLudptibUv6IzfL5+afvBOrBldcOSR6HI8d85P2hOeSnksBdOT5Zfk81eX2GcNax6nGwlBZ5fLZHwAGWKVn2RB424iG4jMECVAjZNarTvc850LyEWhABCfs7gY2DohGUsa7JnikvMmDmoken++926DlQ/Fx2O+C9pm0Y09tngPYS9vfEPq3NQtcuiiNT7ruJcPSBrneLu35Sybb6gNnbUMuGZDxk8om9fcPr+EVsuQMj+V1OO9Gr+MK9yZNU56gehOVowpg6oE+AhfTOnDPVqPEm3iR78MmOXpvDGjsl4z21oLVCBWOdMas8tZtCFOXygUdHtoPQhERMQ7mQNXKs3qKYRLyeyi9daE06h0yWwO7nn3UYiIeJQYZZ+A8OSL9QXS/6lKBASjHF9pFw5w5NTvs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(18002099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?I1OyAwW9aQz+Ttkk1v0LfaGG7avfgur8MyO6+PNO8nfFzAJ4PYI/dfrj9R?=
 =?iso-8859-1?Q?IFGCDgTBAT5b/OyLhCnSNpzkgH1eqhlYXi3wfuV28R0VCbSva92JHc7vn2?=
 =?iso-8859-1?Q?c69xXl7k+Y5n9fWFbi03/uRxT4gZl6gwD4weNl6zzT6PgemwYGnaOQ71lb?=
 =?iso-8859-1?Q?NBJqphecNYdZGBBdMNUWhUITthawd2aHFNEKLzRZRYcNSSu7Ng5JM5wfZ6?=
 =?iso-8859-1?Q?kpqO5sDW79i144BV6iwN6B7dqm1+UaoAe0tt/xvL8QF6RCId0hk+DEXZhJ?=
 =?iso-8859-1?Q?o34GnOqjpi171nhx6lu9/XIuXGvl9lJHct2novsxGi3z8oL3SIMxCygjmx?=
 =?iso-8859-1?Q?BH7Mqm2O3wZO7fEC31uK+j57cry0rBH9E7LoTxgGXlRkhuqZP247hJQr3l?=
 =?iso-8859-1?Q?zlsH8maTRNBIYgdhcu6xv3JAjEqhfEpPaq2W0a9jMJHolVe8d1HFeP2RWG?=
 =?iso-8859-1?Q?cO7rN9pUFcLs8kMkAM2WU6wXOzhzS55afYZ1gm2DGuIZwkr8zlUyeOi7Pv?=
 =?iso-8859-1?Q?8JhiXHfkuZFclgBaXPKcBuyKV1b/9Ri2VcdY9GYYdQBiZ2jFz38xs4imv0?=
 =?iso-8859-1?Q?Z9doSRXugGjO4afLavZgynKzE+Urk7hboO2E0Ps3cRLQ02nuVauajZ3QNO?=
 =?iso-8859-1?Q?t3Efou2FRd5GLcNwN/0X5HmeGdrWpTcbvydIIheQyekICfYq3Z2Go44+K1?=
 =?iso-8859-1?Q?PkfilDryUY0yZJDXfNMb3ubZdF1ArEocf76Be4Gb/srWgjWMX/+oQ7uEsJ?=
 =?iso-8859-1?Q?0AVeMl7BmHIVSM4ospYvTvxeH1SzXAQRCvLZ8W5/44LGl9KD4KkXZyVjtc?=
 =?iso-8859-1?Q?6oJfN4dyuKeHhRTy0v/TOkSjtlg4Z8XaqzPvNsKsRzpMDv8eNPJhIlLQ8t?=
 =?iso-8859-1?Q?Ot4skl13bMhRMVuKJ7VC17pPH5sikzIZvRJsLXhN0eHMYMv4/gGiiJvTs5?=
 =?iso-8859-1?Q?R9nBl5iVe4T/84rYqeCtDwxHs8+5rSmQ215AbxoLvLGsVmnMQfyV1iSZTp?=
 =?iso-8859-1?Q?/pksY6CpdGaB2BPVld1EGUgHWsiVTtc0nd8jzJd2tt98/vdwnnie5SK9i3?=
 =?iso-8859-1?Q?PofELAD4twUPbYyzekloe8LaJYgmEZwjtgXxGvxQxjwDfgzb0/PwTc3a5Q?=
 =?iso-8859-1?Q?xfW+eJvAdTNjjLDLCOfEz9Z+rgohlEwpoCGJ/q8O4Jv87GhZnu2N9T6U6Y?=
 =?iso-8859-1?Q?bhQ/tNgzs3HU8Q6KnDAwNKZKW8fcbpysm4we2nKqyAY8wu2OCFZdxwfv8k?=
 =?iso-8859-1?Q?xt4IldPzNA3Xgq95N2E5ubqA1w6UASkm0AuFZccOw2HT9te+DlGD3YNkNO?=
 =?iso-8859-1?Q?Wo/zCqMDowS8s7PADmbTjvpWgJ0543dqHfZ6qdrQylkC+hgKEu+DirTC2B?=
 =?iso-8859-1?Q?PFrCMBxiBt575gJreFYzb7t1koSaZVMr4djx0tTabZGDH9rZwvDYgve6Mv?=
 =?iso-8859-1?Q?UqbCDVnOfi/5uIZV8YplgdR2NSHL3DXy83hor0LpTnHIVDUlmxGWI4raKA?=
 =?iso-8859-1?Q?jH7GPpUpDrzzfKsKvG5UONrmFtx2KxTeTtnkMyY6ISzfC8ZUaPsEx55BVk?=
 =?iso-8859-1?Q?gIY1B9XqtngtRUyEYbplUG+6n+LMqv756SPlS5BV2nfb2E9QaQAclT/9pT?=
 =?iso-8859-1?Q?LzXwj1tH1H2DiqqWtH5sMJT7agci7qYxugn+s419dRUkEE006S5Yj9lESw?=
 =?iso-8859-1?Q?+goMPfnv4+3W2hjmjbrdqWiw+9wR92WMsGjW0lJy8c/XHjBJwNGa63iEVD?=
 =?iso-8859-1?Q?3x8iHQ8PH5xHpH6F84ezXx0qlZTRd4xNwOkcZs4I1rXV4WU/7H8SmObruB?=
 =?iso-8859-1?Q?35waq+p3Ww=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea304805-a39c-49fb-22ab-08df54161f7a
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 03:56:50.3402 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VyyOGcD0RZjOxwY1b7KC+a4OH4jUps/jy0Sxh6Kw+EqLmphgg5zJ/F38C2oU6jhVqmun8Pmuu3590pxsHyPiifZDuXmQX7f5Hoic3BPOcD4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6234
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1=0A=
 1. fixes lost INTx interrupts in the ASPEED PCIe RC=0A=
 2. converts hcd-ehci-pci.c to DEFINE_TYPES.=0A=
 3. adds the AST2700 PCIe EHCI.=0A=
=0A=
v2=0A=
 1. Add a new USB_EHCI_PCI_ASPEED config=0A=
 2. mask the INTx bits and check MSI_EN when computing the RC interrupt lin=
e.=0A=
 =0A=
Jamin Lin (3):=0A=
  hw/pci-host/aspeed_pcie: Fix lost INTx interrupts=0A=
  hw/usb/hcd-ehci-pci: Use DEFINE_TYPES=0A=
  hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe EHCI=0A=
=0A=
 include/hw/pci-host/aspeed_pcie.h |   3 +=0A=
 hw/pci-host/aspeed_pcie.c         |  63 +++++++++++-----=0A=
 hw/usb/hcd-ehci-pci-aspeed.c      | 118 ++++++++++++++++++++++++++++++=0A=
 hw/usb/hcd-ehci-pci.c             |  99 ++++++++++++-------------=0A=
 hw/arm/Kconfig                    |   1 +=0A=
 hw/pci-host/trace-events          |   6 +-=0A=
 hw/usb/Kconfig                    |   4 +=0A=
 hw/usb/meson.build                |   1 +=0A=
 8 files changed, 225 insertions(+), 70 deletions(-)=0A=
 create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c=0A=
=0A=
-- =0A=
2.53.0=0A=

