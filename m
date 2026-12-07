Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD20606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=a8bXypGT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPqf-0006MH-F4; Sun, 06 Dec 2026 22:57:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqY-0006KB-JM; Sun, 06 Dec 2026 22:57:02 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xaPqU-00063f-SC; Sun, 06 Dec 2026 22:57:02 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V667XBFpEfWFZBK3sCXaxxXkyGsRIVBaKOjZhOdqtK87k0lmiyYkdYHNF6m8oDtJwu4QOPy56Mb2PgsEY4MSpARR1BcR9djLgtveIkVPr1F42yrrWkrGzfbIrFjan2+UTNR555LjXynF3HqeQCOqSOBvTD6r+/ueav2Z8GHiKHKCs329EoV9z3Ao7lrFdGnrfWgm/CqE5zOnzflMeY8mvpNoBGh+R1BpRD+DubF+RsQZWNivCU7jBcoaB/hM6DoRFsWal8wrMkXjdL8uhgOJ2hmJxmue9kgj5ZgiSe5HurzXCrFDcJcGFerLu6QjlX+JIMq4E5+TXZYPPs1RU99O1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0t9lDi8R8UhsiTYziRjrrFf/FIUb1nwWv4D/Ibv93Q=;
 b=CM4M02PA6iz4c3CalP+vvM2Xez+5m7vWjLL0AUUGkYRRoW5dwgKPvcMkajOaxRrmpdWSMsdYzIer+xbRFmZp0NTt8L+xFpaa+wtJoKcOpwIzYpSB8Dc74hFEzBM+6FoJVzdrLPr5p5Fr1QRy6B0zNR7PaQmQLpRTEGtPFn39R7mGHbCMaYGtwpqd/YQcukjFldH7tsTIyrl69A0XdMtQqvZC4Z/MiBvd+27HlAPxdFIRwxYAu48fOL3RjY1abVzLL3TkS4xWrP9qG52JPiK5Pz7N7VoV8qf/p3vhYZJ77jSzDo/r9uk8SqGIbNEkPuLG6hU4406kE3zXQuTuewu4gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0t9lDi8R8UhsiTYziRjrrFf/FIUb1nwWv4D/Ibv93Q=;
 b=a8bXypGTX4G3OR8oWWcHeh0u0tJLbedG3atbBKrtV7r+BArFM+aUrGkBOGKo3UvMbB7HcouwWlAm/geAoQ4vxWDZwB+jfYb4G5ihpYgiX5PMg8Sm0NAL138aoMJW6Sokk1YQaGbQyQsM6HJbYnWewAj4EG+fVvfkir5vuABRvaM+hcF7azvyckuyWV1X5SWhmKFOCnWjcZBcWJAcMKgO/bAP4s7+8euKe/4uiJSt8xS1JoWl4WEmRj0+VY31TuB9tK+cfmnuSJ4XcZbdWIAmNIUcOh1KU/zEjiJK6Gr4W5UnO+Y9EwE3nF44sug3nkWHNuu7n0uOtZelvraugPn7yA==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUZPR06MB8823.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 03:56:51 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%6]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 03:56:51 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, =?iso-8859-1?Q?C=E9dric_Le_Goater?=
 <clg@kaod.org>, Kane Chen <kane_chen@aspeedtech.com>, "open list:ARM TCG
 CPUs" <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v2 1/3] hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
Thread-Topic: [PATCH v2 1/3] hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
Thread-Index: AQHdhf79QFKbuuPvFUSBlFrpiIuVyg==
Date: Mon, 7 Dec 2026 03:56:51 +0000
Message-ID: <20261207035648.3758449-2-jamin_lin@aspeedtech.com>
References: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUZPR06MB8823:EE_
x-ms-publictraffictype: Email
client-request-id: 2815e582-8021-4e90-a659-50dc8b9f5213
request-id: 6f6aa8b5-1d60-44c0-ec0d-08df54162026
x-ms-office365-filtering-correlation-id: 6f6aa8b5-1d60-44c0-ec0d-08df54162026
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261102123227099003|261009223327099003|261009221227099003|261009223027099003|261009221727099003|261009220027099003;
x-microsoft-antispam-message-info: GfpygJcZ/qe0ZG4xTn/XORmjw4gXWYahPvlEvG5sOiLlLXYcsUWXJ5LtYpsNrPAbTeVR8YH0xhTQeyvgyo9wbs1lgVtjtiFQkg6Weg4RFmwAUtzvrMnM0rbUUPKOTB1s3rVrQORSqnTwoIrk+QfSrPtkm8CS4QBEbv/MM52CXSBepnCw1n9ASvMspEGlzbpxL789eTk0n+EqTViPvqzCcvCyQO4h1SSl3VHwgDzlDHc48sjFTwHZJhljuPx0NTuBE7fkwcz6taavtOx55GOKatbHa2sPa4SgEOKcnZ6Pjnk8r4oKc45K3Zpn6AJgvRV6jAN3LcY0ruyA3RABjgb0uylFBk3MSVZ+k3kUmqtrqryn7d5pSqJhXWLtqs71NktMrM5b6A/0GPpZKbjvkRSOc4cagkLASBQmoOAmu4P1St0innZXAzUBDv0llFfML+HB/pr5gPi7RCnr3q8RcSqLbIbrP1G9p7rtg26nNY90vCHy79OGNRe4sNfUKCxaH8ILGBYzkgf4MDOXj6G7UC6nrdOSN1W4Vh2lsbb66X2LDyBv0Zf+a9pHtHhBvcj0QWJTk4vYXMXEX3W89n+tIIZkAAuarP8ZRGfIcwE1E3Iuff5iQ8G/iVlgKvOk2yaaTPTrskJcaqPKZjTLWUbECqNsbKX7t7HeYmevzBMHICkZUeDUZrGZa8eyPvESexggqq8LyRnDyxLWzWPH1Nw0tGDSoWtsYtRV0EHlEDsWPLEGRbc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?zT6Tlkq5SGAHWKJj5oV8kHg9Xo6R9m4EJ8fo+Co5PT1rtfyB4Tyt8uzt7r?=
 =?iso-8859-1?Q?uW9mO90dsVXFZadVG+vNHOM/FwXD7HsAvHIaq8ywCjOl+onuNnk60b5zLj?=
 =?iso-8859-1?Q?THvHJCTByO+0YtWUvZJxZ28/0Zyco/MPaY4pnkO8Kkx8ujtb5xCoe0V4o+?=
 =?iso-8859-1?Q?+8pCGlZR/ckJLnpXbNIN942C3wyzulViZ05mHY5I7B6xx4bdPsqUqM3+6R?=
 =?iso-8859-1?Q?2F4Jg3TCKCyI7+u+e574cVTMYnLxMXhl4QDL8rhEDH/8sO0ncejcEsydPp?=
 =?iso-8859-1?Q?WY+i2sRA08D4Bi1DBDBC/V+lawSg/uDbYVT5oB+B6RmeLtqarEI+SWWtBO?=
 =?iso-8859-1?Q?CI8EpymAzP8ETgRq3gJwbMq9Pxx3csG8NLQ9cS36QJ/w2Ufjc0kGS4jj7H?=
 =?iso-8859-1?Q?QRz49V7pA7yBUkMel5R/ciqfQsHTeE7xNwLLt/ut77Qk0D4JhVqo380Ejk?=
 =?iso-8859-1?Q?z3Xtl3afcj3Vg3KAPran0IzrvEYw2NQZz5ncAYskKaSC5FjysTwF+rNTsY?=
 =?iso-8859-1?Q?pLq2DXiGQNb4uA7byFC8I62wYUFYv7vyruIbg57dnhaaZz+6Tx9b9DPy7C?=
 =?iso-8859-1?Q?D6waOE+w7/PRr+wKm3LxvsrF0fSvkB0oqrPWtNO789JYF7hEZ8n3yz20Dl?=
 =?iso-8859-1?Q?RsS99a1YZIPgsl+2RmuWQ0o2Kp+wIcATRnjD7dwzZbRw2x7KwiaM9lk2/a?=
 =?iso-8859-1?Q?aQIfRlT79fHt5xf3S20EtvGhYRFwJIkcljcm74JYU8ed44/9TQR90ixGG+?=
 =?iso-8859-1?Q?B1MZ+ZqMNTFIi1obzztN0f+aBhV6A4cYyTxnSe3f16wt0j/4MQJOPvrzEi?=
 =?iso-8859-1?Q?+50d+GFD61YbE5CLhcPbNq5z9QgOG1T6GfSJ18OEHvr9YqARA0L6aacQG/?=
 =?iso-8859-1?Q?8rPo0KkkUwPi+EmgpitKbW+UYPMPfL9f85GH479KqWU37zbb2rJB4sZNps?=
 =?iso-8859-1?Q?6hLNvT4Nry6hmpxMs1bbt+tvKh5whgiVn1iz7sfe1GGUJy9/SL3daaQvVf?=
 =?iso-8859-1?Q?/AnRRMk6igMLySX6umOCjsuL9X4DAielX8YgPFCLk6XHQU+BD8bkWNlhAG?=
 =?iso-8859-1?Q?hpSoLNJOYkijU14ipP7Fm0aYy8byVVOC8RWwb6+EbMm/1u5o9smfNa3kIe?=
 =?iso-8859-1?Q?/RsDkUJ5z6AfWWrT4hbId2022jxYvQyz+eFQs83Ns+y/mw7ncggNDBbAmT?=
 =?iso-8859-1?Q?1/sLm/DW31E02uNiDUr/1E4cY97h19bte2pA0vf41lFRYZyDZJ7HWXlQIG?=
 =?iso-8859-1?Q?TtlwiV02wL/5is0ttbr3ggsBJ3hLPrUNAgi/hqUxkZm5nLNiOxrN2kZeIj?=
 =?iso-8859-1?Q?otjbwGhmE/PqpiROXW3H9tpPJwK327WpkjocF2rDECNtWjMsOV34RQnqIb?=
 =?iso-8859-1?Q?t2VdlVkrzDeOTiJ+z2cgM7N0J0ecnDLCEXsDnx8It32l/cvv27N8yFAjM3?=
 =?iso-8859-1?Q?99LiiUbvkFc5C3brQf0mrTjZ+tqExvCY1O9CsOEjtg1pe/xziS6pe/4p3n?=
 =?iso-8859-1?Q?7Q+Ohiih185mFbmBOiWVi9N/tL4SmLCkgNoEAaad8nwv0lOLz/rZtz0zxm?=
 =?iso-8859-1?Q?yCTYtNxFHymhUZ+RyuPnhvug7EwDkdjI55P4Z7vY9+mox24FrYQ6p2HGSi?=
 =?iso-8859-1?Q?+thMwecSVDi77bM5yXCwmpiuyaZDNO0udZBO/6Y9GrVOPUqpm1aA26TzKP?=
 =?iso-8859-1?Q?XmYe9MWfG60BMkmFKDamIQ9v9KSAfn3bTDj6jh2n7Hnh8vVehSjLEi8dtj?=
 =?iso-8859-1?Q?x71Gq0gVqlS5W34ihvTumpN0z6Qnn0CfTWGLtdvMIkKvf+8GltdUpLrU1H?=
 =?iso-8859-1?Q?vuLF5jYpUA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f6aa8b5-1d60-44c0-ec0d-08df54162026
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 03:56:51.4196 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0Xylc0LjOugNHHRWzGZsH3vNoo1Vc70NII90ZDekZFiYTXudfCi1lzGgQNlQh3dqoTN6B9tptx6yLt3UoUHHArqabvpeNAkPfG0bo79FV04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR06MB8823
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RC has one interrupt line for both INTx and MSI. It should be high=0A=
when an enabled INTx is pending (INT_STS & INT_EN, bits 3:0) or an=0A=
enabled MSI is pending (MSI_STS & MSI_EN).=0A=
=0A=
The model only updates the line when a device raises or lowers its=0A=
INTx. A write to INT_EN does not update it. The guest firmware masks an=0A=
INTx while the handler runs, so an INTx that comes in during the=0A=
handler is lost.=0A=
=0A=
For example, with INTD (bit 3, 0x8):=0A=
=0A=
  1. The device raises INTD.=0A=
  2. The guest firmware masks INTD.=0A=
  3. The device lowers INTD.=0A=
  4. The device raises INTD again.=0A=
  5. The guest firmware unmasks INTD.=0A=
=0A=
  step  INT_EN  INT_STS  line=0A=
  1     0x8     0x8      1=0A=
  2     0x0     0x8      1=0A=
  3     0x0     0x0      0=0A=
  4     0x0     0x8      0=0A=
  5     0x8     0x8      0    (should be 1)=0A=
=0A=
The guest never sees the interrupt from step 4.=0A=
=0A=
INTx and MSI also overwrite each other on the line. If an MSI is=0A=
pending (MSI_STS0 =3D 0x1) and a device lowers INTD, the line drops to 0.=
=0A=
If INTD is pending (INT_STS =3D 0x8) and the guest clears the last MSI,=0A=
the line drops to 0 as well.=0A=
=0A=
Compute the line in one place, aspeed_pcie_rc_update_irq(), and call it=0A=
on INTx changes, MSI changes, and INT_EN, MSI_EN and MSI_STS writes.=0A=
=0A=
Fixes: f002aa35f320 ("hw/pci-host/aspeed: Add AST2600 PCIe config space and=
 host bridge")=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/pci-host/aspeed_pcie.h |  3 ++=0A=
 hw/pci-host/aspeed_pcie.c         | 63 ++++++++++++++++++++++---------=0A=
 hw/pci-host/trace-events          |  6 +--=0A=
 3 files changed, 51 insertions(+), 21 deletions(-)=0A=
=0A=
diff --git a/include/hw/pci-host/aspeed_pcie.h b/include/hw/pci-host/aspeed=
_pcie.h=0A=
index 143b356591..bb9f83b8fb 100644=0A=
--- a/include/hw/pci-host/aspeed_pcie.h=0A=
+++ b/include/hw/pci-host/aspeed_pcie.h=0A=
@@ -35,6 +35,9 @@ typedef struct AspeedPCIECfgTxDesc {=0A=
 typedef struct AspeedPCIERcRegs {=0A=
     uint32_t int_en_reg;=0A=
     uint32_t int_sts_reg;=0A=
+    uint32_t intx_mask;=0A=
+    uint32_t msi_en0_reg;=0A=
+    uint32_t msi_en1_reg;=0A=
     uint32_t msi_sts0_reg;=0A=
     uint32_t msi_sts1_reg;=0A=
 } AspeedPCIERcRegs;=0A=
diff --git a/hw/pci-host/aspeed_pcie.c b/hw/pci-host/aspeed_pcie.c=0A=
index ceb010f213..6a499a148f 100644=0A=
--- a/hw/pci-host/aspeed_pcie.c=0A=
+++ b/hw/pci-host/aspeed_pcie.c=0A=
@@ -89,12 +89,31 @@ static void aspeed_pcie_root_port_class_init(ObjectClas=
s *klass,=0A=
 =0A=
 #define ASPEED_PCIE_CFG_RC_MAX_MSI 64=0A=
 =0A=
+/*=0A=
+ * INTx and MSI share one RC interrupt line. Compute it from both, so one=
=0A=
+ * does not lower the line while the other is still pending.=0A=
+ */=0A=
+static void aspeed_pcie_rc_update_irq(AspeedPCIECfgState *cfg)=0A=
+{=0A=
+    uint32_t intx =3D cfg->regs[cfg->rc_regs->int_sts_reg] &=0A=
+                    cfg->regs[cfg->rc_regs->int_en_reg] &=0A=
+                    cfg->rc_regs->intx_mask;=0A=
+    uint32_t msi0 =3D cfg->regs[cfg->rc_regs->msi_sts0_reg] &=0A=
+                    cfg->regs[cfg->rc_regs->msi_en0_reg];=0A=
+    uint32_t msi1 =3D cfg->regs[cfg->rc_regs->msi_sts1_reg] &=0A=
+                    cfg->regs[cfg->rc_regs->msi_en1_reg];=0A=
+    bool level;=0A=
+=0A=
+    level =3D intx || msi0 || msi1;=0A=
+    trace_aspeed_pcie_rc_update_irq(cfg->id, intx, msi0, msi1, level);=0A=
+    qemu_set_irq(cfg->rc.irq, level);=0A=
+}=0A=
+=0A=
 static void aspeed_pcie_rc_set_irq(void *opaque, int irq, int level)=0A=
 {=0A=
     AspeedPCIERcState *rc =3D (AspeedPCIERcState *) opaque;=0A=
     AspeedPCIECfgState *cfg =3D=0A=
         container_of(rc, AspeedPCIECfgState, rc);=0A=
-    bool intx;=0A=
 =0A=
     assert(irq < PCI_NUM_PINS);=0A=
 =0A=
@@ -104,10 +123,8 @@ static void aspeed_pcie_rc_set_irq(void *opaque, int i=
rq, int level)=0A=
         cfg->regs[cfg->rc_regs->int_sts_reg] &=3D ~BIT(irq);=0A=
     }=0A=
 =0A=
-    intx =3D !!(cfg->regs[cfg->rc_regs->int_sts_reg] &=0A=
-              cfg->regs[cfg->rc_regs->int_en_reg]);=0A=
-    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, intx);=0A=
-    qemu_set_irq(rc->irq, intx);=0A=
+    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, level);=0A=
+    aspeed_pcie_rc_update_irq(cfg);=0A=
 }=0A=
 =0A=
 static int aspeed_pcie_rc_map_irq(PCIDevice *pci_dev, int irq_num)=0A=
@@ -129,7 +146,7 @@ static void aspeed_pcie_rc_msi_notify(AspeedPCIERcState=
 *rc, uint64_t data)=0A=
     cfg->regs[reg] |=3D BIT(data % 32);=0A=
 =0A=
     trace_aspeed_pcie_rc_msi_set_irq(cfg->id, data, 1);=0A=
-    qemu_set_irq(rc->irq, 1);=0A=
+    aspeed_pcie_rc_update_irq(cfg);=0A=
 }=0A=
 =0A=
 static void aspeed_pcie_rc_msi_write(void *opaque, hwaddr addr, uint64_t d=
ata,=0A=
@@ -379,6 +396,9 @@ static const AspeedPCIERegMap aspeed_regmap =3D {=0A=
     .rc =3D {=0A=
         .int_en_reg     =3D R_H2X_RC_H_INT_EN,=0A=
         .int_sts_reg    =3D R_H2X_RC_H_INT_STS,=0A=
+        .intx_mask      =3D H2X_RC_INT_INTX_MASK,=0A=
+        .msi_en0_reg    =3D R_H2X_RC_H_MSI_EN0,=0A=
+        .msi_en1_reg    =3D R_H2X_RC_H_MSI_EN1,=0A=
         .msi_sts0_reg   =3D R_H2X_RC_H_MSI_STS0,=0A=
         .msi_sts1_reg   =3D R_H2X_RC_H_MSI_STS1,=0A=
     },=0A=
@@ -388,6 +408,9 @@ static const AspeedPCIERegMap aspeed_2700_regmap =3D {=
=0A=
     .rc =3D {=0A=
         .int_en_reg     =3D R_H2X_INT_EN,=0A=
         .int_sts_reg    =3D R_H2X_INT_STS,=0A=
+        .intx_mask      =3D R_H2X_INT_STS_INTX_MASK,=0A=
+        .msi_en0_reg    =3D R_H2X_MSI_EN0,=0A=
+        .msi_en1_reg    =3D R_H2X_MSI_EN1,=0A=
         .msi_sts0_reg   =3D R_H2X_MSI_STS0,=0A=
         .msi_sts1_reg   =3D R_H2X_MSI_STS1,=0A=
     },=0A=
@@ -541,6 +564,12 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr=
 addr, uint64_t data,=0A=
             s->regs[R_H2X_TX_STS] |=3D R_H2X_TX_STS_IDLE_MASK;=0A=
         }=0A=
         break;=0A=
+    case R_H2X_RC_H_INT_EN:=0A=
+    case R_H2X_RC_H_MSI_EN0:=0A=
+    case R_H2X_RC_H_MSI_EN1:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_pcie_rc_update_irq(s);=0A=
+        break;=0A=
     /* preserve INTx status */=0A=
     case R_H2X_RC_H_INT_STS:=0A=
         if (data & H2X_RC_INT_INTDONE_MASK) {=0A=
@@ -557,7 +586,7 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr =
addr, uint64_t data,=0A=
     case R_H2X_RC_H_MSI_STS0:=0A=
     case R_H2X_RC_H_MSI_STS1:=0A=
         if (data =3D=3D 0) {=0A=
-            return ;=0A=
+            return;=0A=
         }=0A=
 =0A=
         s->regs[reg] &=3D ~data;=0A=
@@ -565,11 +594,7 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr=
 addr, uint64_t data,=0A=
             return;=0A=
         }=0A=
 =0A=
-        if (!s->regs[R_H2X_RC_H_MSI_STS0] &&=0A=
-            !s->regs[R_H2X_RC_H_MSI_STS1]) {=0A=
-            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);=0A=
-            qemu_set_irq(s->rc.irq, 0);=0A=
-        }=0A=
+        aspeed_pcie_rc_update_irq(s);=0A=
         break;=0A=
     default:=0A=
         s->regs[reg] =3D data;=0A=
@@ -718,6 +743,12 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, h=
waddr addr,=0A=
         }=0A=
         break;=0A=
 =0A=
+    case R_H2X_INT_EN:=0A=
+    case R_H2X_MSI_EN0:=0A=
+    case R_H2X_MSI_EN1:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_pcie_rc_update_irq(s);=0A=
+        break;=0A=
     case R_H2X_INT_STS:=0A=
         s->regs[reg] &=3D ~data | R_H2X_INT_STS_INTX_MASK;=0A=
         break;=0A=
@@ -730,7 +761,7 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hw=
addr addr,=0A=
     case R_H2X_MSI_STS0:=0A=
     case R_H2X_MSI_STS1:=0A=
         if (data =3D=3D 0) {=0A=
-            return ;=0A=
+            return;=0A=
         }=0A=
 =0A=
         s->regs[reg] &=3D ~data;=0A=
@@ -738,11 +769,7 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, h=
waddr addr,=0A=
             return;=0A=
         }=0A=
 =0A=
-        if (!s->regs[R_H2X_MSI_STS0] &&=0A=
-            !s->regs[R_H2X_MSI_STS1]) {=0A=
-            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);=0A=
-            qemu_set_irq(s->rc.irq, 0);=0A=
-        }=0A=
+        aspeed_pcie_rc_update_irq(s);=0A=
         break;=0A=
     default:=0A=
         s->regs[reg] =3D data;=0A=
diff --git a/hw/pci-host/trace-events b/hw/pci-host/trace-events=0A=
index a6fd88c2c4..9017f8118e 100644=0A=
--- a/hw/pci-host/trace-events=0A=
+++ b/hw/pci-host/trace-events=0A=
@@ -1,10 +1,10 @@=0A=
 # See docs/devel/tracing.rst for syntax documentation.=0A=
 =0A=
 # aspeed_pcie.c=0A=
-aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: num %d s=
et IRQ leve %d"=0A=
+aspeed_pcie_rc_update_irq(uint32_t id, uint32_t intx, uint32_t msi0, uint3=
2_t msi1, int level) "%d: INTx 0x%x MSI0 0x%x MSI1 0x%x level %d"=0A=
+aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: INTx %d =
level %d"=0A=
 aspeed_pcie_rc_msi_notify(uint32_t id, uint64_t addr, uint64_t data) "%d: =
0x%" PRIx64 " data 0x%" PRIx64=0A=
-aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t unm, int level) "%d: num =
0x%" PRIx64 " set IRQ level %d"=0A=
-aspeed_pcie_rc_msi_clear_irq(uint32_t id, int level) "%d: clear IRQ level =
%d"=0A=
+aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t num, int level) "%d: num =
0x%" PRIx64 " set IRQ level %d"=0A=
 aspeed_pcie_cfg_read(uint32_t id, uint64_t addr, uint32_t value) "%d: addr=
 0x%" PRIx64 " value 0x%" PRIx32=0A=
 aspeed_pcie_cfg_write(uint32_t id, uint64_t addr, uint32_t value) "%d: add=
r 0x%" PRIx64 " value 0x%" PRIx32=0A=
 aspeed_pcie_cfg_rw(uint32_t id, const char *dir, uint8_t bus, uint8_t devf=
n, uint64_t addr, uint64_t data) "%d: %s bus:0x%x devfn:0x%x addr 0x%" PRIx=
64 " data 0x%" PRIx64=0A=
-- =0A=
2.53.0=0A=

