Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FFF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=r13MUaZy;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zHRiNmup
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYG51-0006gz-66; Tue, 01 Dec 2026 00:07:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG4y-0006gI-NS; Tue, 01 Dec 2026 00:07:00 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG4w-0001hs-I5; Tue, 01 Dec 2026 00:07:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796101618; x=1827637618;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=Mi9kCT52HpwLvd9tCRhwksQU6kRfV3QagArurUuoTmY=;
 b=r13MUaZyQW25BhP4N6gQeciAEhRTNpZjrxYPrUiI3v9yqVl+Gkiul3WV
 a8rhYrAAyhKn0RonIn2xHgfeUzqFaMaIWpY/Y+DU5DmetLvnCRnq6fT6S
 xJYcBLrigD3m2Oxk/zW7fXDtcwQ+I0r50LCNeAzGtcauaAK1JpDcNOG4C
 rDbqpXW7rtoiGB7T9TzWC69IaR6kQW+dpuiGjPdIUD+Q3cM0QR6LNOWm9
 ArxdAdCRTycdYc2Ix6zh6m7UtGMfjlc2KYX8hFrV1KT5EoNNstB9es+dN
 85I7lo5W4XMHDQtXMTpMmmO+lIfN8K7tz9ekJImdTELzG0y7K6RkaV2KE Q==;
X-CSE-ConnectionGUID: Ggkscs3DQOCQtvlaEcTQ1g==
X-CSE-MsgGUID: noQJaq0nTHSHAhlOiST/ow==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="162101855"
Received: from mail-westusazon11012031.outbound.protection.outlook.com (HELO
 SJ2PR03CU001.outbound.protection.outlook.com) ([52.101.43.31])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 13:06:56 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zBSeucpCdhMgMpOtMHCeGd30Rfx5/ykyu9dQ6wMvXk2ghUNtYy2P+cDIpaNH8zSEQmLu0NFtaiELneCBMdYgaE74HTZKXF4lKtynYkpnYaHaV5CWWMgpOnpGve4Ku7DK3ZXYQ1w1VmI84GU1ql3DSGeJhK/n4P9lz8dYJa4oHzxgERJs0qSkVlk4XtTVf/2c3NJGHffjzuGoKWw8OJCrf7MJakkVgcaj3Jpb2NgdtQUFb9tfnJFWku7Zocc2wrXD+Sjv2kzETBfQ72jCo4fnkMnWGhtWKSFlqRx7HHkhTbz1wwAQ5ZdK49WG126QN5SPb7dIk/thrghMSRgdEPSWJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mi9kCT52HpwLvd9tCRhwksQU6kRfV3QagArurUuoTmY=;
 b=vjZJ02TvKTnELbES69p+1nHOLqbQyJR6rL4CO14HWnOoH67KRnsVH+SJ0gP+8+k6Yl7LdV50TGHa4lbAcg3e+EqCKmSH8V63qLDF8IJ9WDEs3d4Ey7jUgDkKuhnyd00eLlcORW84KYO3AftBiiA/NdjOOj90u4LubqW0t5rX/S9HMCYsJfiEy2LL5xSDRj+OYUKwPZ3JlBz9NLPPU0RTkApU0R3xRhghIHFpLsu3JpgcVue+IHu0sZaXMmS+CmMm/kXVq9lmH+odu6vP+BHGTziLtiLB7EL+xqGQG5C+SiC6sQu897EBe7dfkO1lRUM4QWQcaiUHCraBRYc+2QpM/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mi9kCT52HpwLvd9tCRhwksQU6kRfV3QagArurUuoTmY=;
 b=zHRiNmup79QtCJV0sxPP+R4UBz5ldl4ew+fIRGd8NxFFMLIrS2txmXecznwKEFpwdwdaFqMV56YSKs50h8FzC9pS6KLtXqarWkVDvD0E375nR6pnHENMWPnh8wOBJiNFZaMg3nbbR55s3Fa0GuSlOniR7vF9MPyVts85zTrqyE4=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by SA2PR04MB7561.namprd04.prod.outlook.com (2603:10b6:806:14e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 05:06:54 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:06:53 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 03/15] target/riscv/tcg/csr: filter bits when r/w HVIP(H)
Thread-Topic: [PATCH 03/15] target/riscv/tcg/csr: filter bits when r/w HVIP(H)
Thread-Index: AQHdfN/Oj7u1zDFyoUqJR7YXM40wxrdHqc4A
Date: Tue, 1 Dec 2026 05:06:53 +0000
Message-ID: <57aacac9dc4d0a26373dd40bccf9d3c968159cd4.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-4-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-4-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|SA2PR04MB7561:EE_
x-ms-office365-filtering-correlation-id: 3262d7d4-f108-4be2-fabe-08df4f68ea71
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|260925021911599003|260925021311599003|56012099006|261028144727099003|11063799006|260925022911599003|261102123227099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: rS0fmZAcX+YupQNgqgf32pDfEvrtXNmKVqEV++AbtLowm7GFepnLIWQCo/kvlIYoWFHj7eoS9Yz4VtmXhPbgwe0EBWK4P66w/vljS7Ef5OJm7pAcp5sivqkhOLwTvMKA7gNT7uL7mwwMdxVI1xyhAzQZa/1+cIyj6yeOMf3yEw7bfP5F/r//iAHFqKDCQODc0m1s74MACW/URT2CeJEYKwEwfsynct0SbkUp6KWNTTXqpjQIL9I91jrDcYhlLWT/Jjrpv94DYzCmSPn2/D8mitizOJ/H9q7Jlil2JR4rnpX19kf8mJ2Fv39XvSUfttngoOyKqIHYl3YEzfdO8Oy1AXie6XzFKKzbbYtkF339a6znWQcwOsaTFaUES5mbSjATwDxkuo9wc4Z5lZ4iiWddHXq/DfHUULyMmqnvpdwO5lz92hSonD8RphzC1DqmkmcOkfJqafz6ix6UaRFuzQx6ZH7grAcqqA0CI7wXBSbVhHWTfOWDdLdFLPaDXG6/2CAbbd3IaLM23bIQuuWnfYIW+K6ktaqgqawWyEHrLrupeOq+5cs00/96wpQUVRfcVA8e5DSPDgvc6893rwYOSh7IVQ8uI4DlEGobtj2OWfiS+tGQLf1KKxEqW7r2KU50dNHFZqrviJqGEboo9PXguHMRfGHPAfvFhbp8CrDNz0f15ROoKUFPn+C2i93j3iusQ/CchbJrOlnGEwcqF8lCKhzCOXbY6waVPGfnMzkuauM+J9I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(11063799006)(260925022911599003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?T2lmTWNWUTREZkY0NmdXWU42Q1B5WXExZW1LM3lLUWYvR0ExUWR5N1R6TU5k?=
 =?utf-8?B?N1NsT2tHV0Z2MXl5SW9mWEhWVkJKb05OVVJxdDVZbXFOOUFzaWhCNTJ5UVRI?=
 =?utf-8?B?aGsvdklFTlY3WENuVXR5WUhYSWcwRklNWlNlRFQ1WXpDaW1EMk1aL1BRRk9R?=
 =?utf-8?B?MDJpd3IxZHdZY0xiSGtndC9INEMvTWY2WHdTS004bVRUcWtIeHNzSHlobEhp?=
 =?utf-8?B?ZENhS2dPL2FuT3BIU3c5S21PdXpIQ2RVcEd4cFA5Mmdaa05UaUp4dnJsREJn?=
 =?utf-8?B?aGVOaUYrT0w5dzNIQVYzVnZuY2NRaWR4MjgzMDdOTVRUMkw1V0dTeXY0TVU4?=
 =?utf-8?B?dzRaSkFUaE1Ia3loMzJ5QXBVN21OcnRjUTFTT0dBN3NRaE1MTUVCYWF4bGpK?=
 =?utf-8?B?OWRhQU12a25RREs1bzRQQWNtdWRTelRKRWxuYVVPQllVS2xnZjlIWkJ3dmVC?=
 =?utf-8?B?UDVYNnB3T3cwS2ludjBsM3NlVStKaDJLd2Rwbkxoa20vdDNqU3ArL1hVckVy?=
 =?utf-8?B?RmliQUhWZ0F1NmFSeVZHRWF2b28zbm1rYW93Vld2djNuYlc2aU5iU2NORmJZ?=
 =?utf-8?B?UWw2dldyUzhBV1dRRFNmS0hMcUhYWk9pS2hkU2JDVnF0RWloSmlRZDZ2SStN?=
 =?utf-8?B?NHRIR1ZTMWNLSXFJYU9nZkFYWGZua2piaER3NnlhMUtRenczckdiRStmV25v?=
 =?utf-8?B?aVpZaURpNVhUS3c0NmV5UDBpUGVHRFA4WVVPMUgxUy93cmRubng5akc5bSs0?=
 =?utf-8?B?T1RmT0hNSVBwbTlGQy9jM0N6RFZHMk5obWpXZGZ0cnhER2VWTUd4b2tGM2Ri?=
 =?utf-8?B?OVh1dkJxVzRzb0RuWVRzT2VJTFYzUXI3TUh0Wk5pQlhBbHdKdFc0eitpekM0?=
 =?utf-8?B?aktrRlFLRU5tNldTQUUvcE9ja2dtQktjY0hBcDZYZlZwbjY0Z3pVdnZRS25Y?=
 =?utf-8?B?VWFBV09EeU81NXdYUDNmZVpqUlhqV29WT0NBcU1HNis1ZXVRdkFOMlIwRDdr?=
 =?utf-8?B?enEwbHRnOUxYK3ZzNW1Ta1FERkFLS3JIdTBYcFI2TlhoSVl0TVhCVUZSeHZI?=
 =?utf-8?B?WkdvMDN4aS9mTzZWVVNuOEpNM25TL1RHMzZSamRqZ3pMZGZtSHZyTkZQMjNK?=
 =?utf-8?B?bTd6OEp1aGtuWTdDL09NMnEwMktMbTVLbVBXRTJyZ0hqdmREZ2YyWDVoeXZ0?=
 =?utf-8?B?MkVJL3l0MGZhTkE1U3RpRTBrVmJraGNDd0NlNW5nQzY2WlNSdjQ3ZlgvVExV?=
 =?utf-8?B?M3o3ckZtR2cxRlRWSHVFbGQvVFIwT0lSRXQ2ZXVlS25qeFFxTFF5cTBsSzB6?=
 =?utf-8?B?YUErRVFXcmM1SXhJbnd1K0x4SjdmSjh2Y3Jxa1FNOVkrRU1GdjU5c2dkKytF?=
 =?utf-8?B?OWVOZGNNQzhTZmduVGE5V0MzaGt0b3J0Yk9tWmtUSXRJTlNlUGo2Z0VCQmhl?=
 =?utf-8?B?TDNvdS9JKzRUODd1NURKYXlUTmtJRm91QU9FRHJXaFd5L1BrcjB3SnZoeXNz?=
 =?utf-8?B?L1VkZk5TR3V5QXI3bTVaeEUwTDhFRkp1WGF2amw4YzZWZ0xWQTBlMzZ1T3N4?=
 =?utf-8?B?bHhOeWNFQkYzT3p4WmNCQnhlRjlhaXVZNW1qMXk5ZC82QlhwWGdNUUwycDN5?=
 =?utf-8?B?RXhtR2lZS0ttaUxxeldEWEhzMjJ4NU1oWDRkRW9RN2YvNEQ3enlsZmV3T3Zo?=
 =?utf-8?B?Q2dxaGdQQy9pdEpNZVJaVGVWOVZRbHRaZ1N3Y05aOFUwcTVNaVFucm5QOFJV?=
 =?utf-8?B?clAyc0l1NDkyZ29CYTQ4YUE0N0ZRbTBCNlJLaTYyWXNNeXdmYmd2ZFhYTGFp?=
 =?utf-8?B?S29PNVpZaE12NEJGZjN1Nk9nWmkxWG9RT1JITHhoSnZlRlc1ZDNLekRWYkdC?=
 =?utf-8?B?RFZLUDdsaWNuMDVqUGdTU245eDNsdTNsL2NPdk1YRmFubS8yK2hxdktvNlln?=
 =?utf-8?B?RjJIR1Vsa1FzVStnbGYzRVVrMkFLb0oxbE1PZitSZzRFZnAyWkEvQmNOOE5u?=
 =?utf-8?B?VjZUc2xIek5lMGsvSHViN1dYUXRkNHB5YXp1SSt4dzNSZ2tEVDg0ZlBYVm1Y?=
 =?utf-8?B?Q1FMZHlFRVZZdHI2VmxYMXdyVkNEODVpZEY3QUFhSUkxTzJ4YlBjZSs1cmxS?=
 =?utf-8?B?VHMrbXdOQW5HaTdhamNNMWFUN0VERU0wZHNycVozUVFHdURDUUZJeC9yQ3BX?=
 =?utf-8?B?MEpaRUlYSHlBc3A1enBWQjFtUk1GajF1RXdmRG9HQm9vZUNBVVk0M1dZYVN1?=
 =?utf-8?B?UTFLa2dlUU5tdzJUMCtoUkJCcFJST2tTZTZyUUhjWS9rNjM5UC9tamdtMDha?=
 =?utf-8?B?MldXaWNYaUtRelpRUGZjdXZlaGdOdGlxaWYreTBvTG1HSVljSnRFcklSZUE5?=
 =?utf-8?Q?ZB+L00qkKNJ4hGWQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F11FD095395154F98303BFFC0034F7B@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ggyVWEeqtHAZIze/VBh8i6QeHjznK+pIYd++x50zsHuj5Bux20TniHwLEz0qa2k2BMsisPn/GIb0PL5wq54/W5Zwj1U9IP0i7EgH7MURsJI4cJ2r7ppWAIw0nh9gw+9NweWJesiEiBcz6poYqgDlX3USCzSXmx9f5gaUlZhfYES/xuFHxUm8I28ia80r4oQwEtYHwJ0PW9RWvh8bWDSry1FabjVcUyrWp7SR7yt422YPnD++O5CbK3YcwebcPAP9cYHmBIOSEaYHVvMpSmry5A2BMV1NOxQjKc84JguvjfBjZsPo/aF+b336t1Qex1gu2fXbS6ydHG9/TP3+1ptusw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vhvAZiW7OuHkO80yKDAKrlKbTs2tRB4KK2GRpnvNHclr9SlZsADCdaC12a9TXd7cnOi67GdyjQvtt/NwPnpi/pxGSTplVeKBVcDTM8jicK3zB8SAIUZ6pHdgn/ToJzOpfz2i0MMufOGopJDkq7gWFvOPb6l+95Yp2aJU5vr9x8vlIEF1rBe/iv3OiYZYAq/ke/Cayi5QgemjWtxuGoWNZV907xTrvmLZ/56AZ1ih+nRBkTWe7+cH33eh6l8+5uimkMXI4H8HMMb/TziB+8ZenYCGrD9UhquY0jQhTQwS7GWNydSoG+q+Blu/fD6DrENnTA1J1ciPL562hRa7kYjknqqWkgcF15Ddd2f+ypXBNZIa/ZF4tj8OtX0oj3eGsIuw126dlnXHtOcL+HD49C0PCxZf4kMYQeTYrTOlhCLCJ0egDPvH2ZQB/8+va7X/X2bRMqMvZP2aw/hA0mwcoIKDH5ZKZdqoGa0NDFD0EE9t5le048Bur/srRTeRtZw/YoMkq72U3sp4l58lNxWM9gfm0XIeB2zbspfGbogknrrOrnNRe7WyRGjccd7Nmmk8OwHp6Cf8DDkUgeidcC67YjTTNC7yBeZbXQ0zpgrQDZwqdZzhjzZIIiPCXnCnGmcf7Qxz
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3262d7d4-f108-4be2-fabe-08df4f68ea71
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:06:53.8263 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bJvZbam5/z4jJAgF/Zi4W+xeEcIdxJEyTlNAte7mM+ixgVu+42Fnxs9MmNg/CcsHDeJHptC0ohFNG+TM3qDWfdyQeLHsOU9UvrQ5amWjOh8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR04MB7561
Received-SPF: pass client-ip=68.232.141.245;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
 helo=esa1.hgst.iphmx.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gcm13X2h2aXA2NCgpIGlzIG5vdCBmaWx0ZXJpbmcgb3V0IHRoZSBiaXRzIGZy
b20gbWlwL3NpcCwgaG9zdGVkIGluDQo+IHRoZQ0KPiAnYWxpYXNfbWFzaycgdmFyaWFibGUsIHdo
ZW4gZGVhbGluZyB3aXRoIEhWSVAuwqAgVGhlIGJ1ZyBpcyByYXRoZXINCj4gc3RyYWlnaHRmb3J3
YXJkLsKgIEdpdmVuOg0KPiANCj4gdWludDY0X3QgYWxpYXNfbWFzayA9IChlbnYtPmhpZGVsZWcg
fCB+ZW52LT5odmllbikgfA0KPiBWU19NT0RFX0lOVEVSUlVQVFM7DQo+IA0KPiB3aGVuIGVudi0+
aHZpZW4gaXMgMCwgYWxpYXNfbWFzayB3aWxsIGJlIGEgZnVsbCAxcyBtYXNrLsKgIFRoaXMgbWFz
aw0KPiBpcw0KPiB0aGVuIHVzZWQgdG8gcmV0cmlldmUgdGhlIG1pcCBiaXRzICh2aWEgcm13X21p
cDY0KSBhbmQgdGhlbiBsYXRlcg0KPiB3aGVuDQo+IGZpbHRlcmluZyByZXRfbWlwLsKgIFRoZSBl
bmQgcmVzdWx0IGlzIHRoYXQgSFZJUCBlbmRzIHVwIHByb3ZpZGluZw0KPiByZWFkDQo+IGFjY2Vz
cyB0byBiaXRzIGl0IGNhbid0IHdyaXRlLsKgIFRoZSBzcGVjIHNheXM6DQo+IA0KPiAiQml0cyBv
ZiBodmlwIHRoYXQgYXJlIG5vdCB3cml0YWJsZSBhcmUgcmVhZC1vbmx5IHplcm9zLiINCj4gDQo+
IFNvIHdlJ3JlIGluIGEgZGlyZWN0IGFuZCB0cml2aWFsIHNwZWMgdmlvbGF0aW9uLg0KPiANCj4g
Rml4ZXM6IDQwMzM2ZDViMWQ0YyAoInRhcmdldC9yaXNjdjogQWRkIEhTLW1vZGUgdmlydHVhbCBp
bnRlcnJ1cHQgYW5kDQo+IElSUSBmaWx0ZXJpbmcgc3VwcG9ydC4iKQ0KPiBSZXNvbHZlczogaHR0
cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy8zMTMzDQo+IFNp
Z25lZC1vZmYtYnk6IERhbmllbCBIZW5yaXF1ZSBCYXJib3phDQo+IDxkYW5pZWwuYmFyYm96YUBv
c3MucXVhbGNvbW0uY29tPg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIgRnJhbmNpcyA8YWxpc3Rh
aXIuZnJhbmNpc0B3ZGMuY29tPg0KDQpBbGlzdGFpcg0KDQo+IC0tLQ0KPiDCoHRhcmdldC9yaXNj
di90Y2cvY3NyLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCA4ICsrKysrKw0KPiDC
oHRlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZCB8wqAgNSArKysrDQo+IMKgdGVz
dHMvdGNnL3Jpc2N2NjQvdGVzdC1odmlwLXJlYWQuU8KgwqAgfCA0MQ0KPiArKysrKysrKysrKysr
KysrKysrKysrKysrKysrDQo+IMKgMyBmaWxlcyBjaGFuZ2VkLCA1NCBpbnNlcnRpb25zKCspDQo+
IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaHZpcC1yZWFkLlMN
Cj4gDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvdGNnL2Nzci5jIGIvdGFyZ2V0L3Jpc2N2
L3RjZy9jc3IuYw0KPiBpbmRleCAwZTJlZjg1MzBiLi5jOTRjZTg4NTk0IDEwMDY0NA0KPiAtLS0g
YS90YXJnZXQvcmlzY3YvdGNnL2Nzci5jDQo+ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMN
Cj4gQEAgLTUxMzksNiArNTEzOSwxNCBAQCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24gcm13X2h2aXA2
NChDUFVSSVNDVlN0YXRlDQo+ICplbnYsIGludCBjc3JubywNCj4gwqDCoMKgwqAgdWludDY0X3Qg
d3JfbWFza19odmlwOw0KPiDCoMKgwqDCoCB1aW50NjRfdCB3cl9tYXNrX21pcDsNCj4gwqANCj4g
K8KgwqDCoCAvKg0KPiArwqDCoMKgwqAgKiBhbGlhc19tYXNrLCBha2EgdGhlIGJpdHMgdGhhdCBj
b21lcyBmcm9tIHNpcC9taXAsIHNob3VsZCBiZQ0KPiBjYXBwZWQNCj4gK8KgwqDCoMKgICogdG8g
anVzdCBWU19NT0RFX0lOVEVSUlVQVFMgd2hlbiByZWFkaW5nL3dyaXRpbmcgSFZJUC4NCj4gK8Kg
wqDCoMKgICovDQo+ICvCoMKgwqAgaWYgKGNzcm5vID09IENTUl9IVklQIHx8IGNzcm5vID09IENT
Ul9IVklQSCkgew0KPiArwqDCoMKgwqDCoMKgwqAgYWxpYXNfbWFzayA9IFZTX01PREVfSU5URVJS
VVBUUzsNCj4gK8KgwqDCoCB9DQo+ICsNCj4gwqDCoMKgwqAgLyoNCj4gwqDCoMKgwqDCoCAqIEJv
dGggYWxpYXMgYW5kIG5vbi1hbGlhcyBtYXNrIHJlbWFpbiBzYW1lIGZvciB2c2lwIGV4Y2VwdDoN
Cj4gwqDCoMKgwqDCoCAqwqAgMS0gRm9yIFZTKiBiaXRzIGlmIHRoZXkgYXJlIHplcm8gaW4gaGlk
ZWxlZy4NCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWls
ZA0KPiBiL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBpbmRleCA2YzNk
ZTMyOTY1Li45NzU0YzJhNTVhIDEwMDY0NA0KPiAtLS0gYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0
ZW0vbWVzb24uYnVpbGQNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1
aWxkDQo+IEBAIC0xMjYsNiArMTI2LDExIEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgwqAgJ2NmbGFn
cyc6IGNmbGFncyArIFsnLW1hcmNoPXJ2NjRnYyddLA0KPiDCoMKgwqDCoCAncWVtdV9hcmdzJzog
WyctY3B1JywgJ21heCcsIHFlbXVfYXJnc10sDQo+IMKgwqAgfSwNCj4gKw0KPiArwqAgJ3Rlc3Qt
aHZpcC1yZWFkLlMnOiB7DQo+ICvCoMKgwqAgJ2NmbGFncyc6IGNmbGFncyArIFsnLW1hcmNoPXJ2
NjRnY3YnXSwNCj4gK8KgwqDCoCAncWVtdV9hcmdzJzogWyctY3B1JywgJ21heCxzbXBtcG10PWZh
bHNlLHBtdS0NCj4gbWFzaz0weGZmZmZmZmY4LHNtZGJsdHJwPXRydWUsc3NkYmx0cnA9dHJ1ZScs
IHFlbXVfYXJnc10sDQo+ICvCoCB9LA0KPiDCoH0NCj4gwqANCj4gwqBpZiAncWVtdS1zeXN0ZW0t
cmlzY3Y2NCcgaW4gZW11bGF0b3JzDQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3Y2NC90
ZXN0LWh2aXAtcmVhZC5TDQo+IGIvdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1odmlwLXJlYWQuUw0K
PiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0KPiBpbmRleCAwMDAwMDAwMDAwLi4yMGExNDkyOTI0DQo+
IC0tLSAvZGV2L251bGwNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1odmlwLXJlYWQu
Uw0KPiBAQCAtMCwwICsxLDQxIEBADQo+ICsvKg0KPiArICogVGVzdCBpZiBhIEhWSVAgcmVhZCBp
cyByZXR1cm5pbmcgMCBmb3IgYWxsIGJpdHMgaXQgY2FuJ3QNCj4gKyAqIHdyaXRlLsKgIEJhc2Vk
IG9uIEdpdGxhYiAzMTMzIHRlc3RjYXNlLg0KPiArICoNCj4gKyAqIENvcHlyaWdodCAoYykgUXVh
bGNvbW0gVGVjaG5vbG9naWVzLCBJbmMuIGFuZC9vciBpdHMNCj4gc3Vic2lkaWFyaWVzLg0KPiAr
ICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiAr
CS5vcHRpb24gbm9ydmMNCj4gKwkudGV4dA0KPiArDQo+ICsJLmdsb2JhbCBfc3RhcnQNCj4gKw0K
PiArX3N0YXJ0Og0KPiArCWxpwqDCoMKgIHQwLCAyDQo+ICsJY3Nyc8KgIG1pcCwgdDANCj4gKwlj
c3JywqAgdDEsIGh2aXANCj4gKwlibmV6wqAgdDEsIF9mYWlsDQo+ICsNCj4gKwlsacKgwqDCoCBh
MCwgMA0KPiArCWrCoMKgwqDCoCBfZXhpdA0KPiArDQo+ICtfZmFpbDoNCj4gKwlsacKgwqDCoCBh
MCwgMQ0KPiArDQo+ICsvKiBFeGl0IHRocm91Z2ggdGhlIHNlbWlob3N0aW5nIFNZU19FWElUX0VY
VEVOREVEIGNhbGwgd2l0aCBhMCBhcw0KPiB0aGUgY29kZS4gKi8NCj4gK19leGl0Og0KPiArCWxh
CWExLCBzZW1pYXJncw0KPiArCWxpCXQwLCAweDIwMDI2CS8qIEFEUF9TdG9wcGVkX0FwcGxpY2F0
aW9uRXhpdCAqLw0KPiArCXNkCXQwLCAwKGExKQ0KPiArCXNkCWEwLCA4KGExKQ0KPiArCWxpCWEw
LCAweDIwCS8qIFRBUkdFVF9TWVNfRVhJVF9FWFRFTkRFRCAqLw0KPiArCS5iYWxpZ24JMTYNCj4g
KwlzbGxpCXplcm8sIHplcm8sIDB4MWYNCj4gKwllYnJlYWsNCj4gKwlzcmFpCXplcm8sIHplcm8s
IDB4Nw0KPiArCWoJLg0KPiArDQo+ICsJLmRhdGENCj4gKwkuYmFsaWduCTgNCj4gK3NlbWlhcmdz
Og0KPiArCS5zcGFjZQkxNg0K

