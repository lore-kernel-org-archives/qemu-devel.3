Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C182A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=cGXvwAai
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xajbo-0004LT-UZ; Mon, 07 Dec 2026 20:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xajbm-0004Kx-0k; Mon, 07 Dec 2026 20:03:06 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xajbj-00058V-Fc; Mon, 07 Dec 2026 20:03:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WIanrQgzsuVLf4aS97BIPegv2kg2oQcSJf+mQwP2FbJLwigOy3HjDL0a1AFoWzFwIvgLXmUxD4pzMSSmLqijhycBmn1R03IebeDvPkxW+WibliwMet9T91XwsuZBdBJ2pURMwnGFB4aXIYfl5MDDuPqCvTbLpoYgR4eCQ5agHV86fKSZz3/iXu3CaMTNRvytga2/wCJrjWusYdRxFW5T8DvU+B2/anhK5yV3lBvkcBgaUBJdmzI9BRbI5c7JTBj70c29aeXdmTwfAE1got9yUZirR1l+KHOgPZ/5Q1aNpI1gCA5dLqiy1yMmgh+/yZ4Mbxlq/JWMNVkMkdXdxheIjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tldlFNAXpguLuy5iaEvP+tIdC197MF7YfICGxCHcBdo=;
 b=ZxB9+Tw4H6gpYlc/ycNv/wZ3I4cRkAXMT1lz2WvMCWorWHUxtLZqKUYfY9/RX2S+c9C7sQzD76WczI4RluYl265M/+pHV1xeOLUUGUEMqmW6XNymROCBmmZNqepj7OGK//S7G+ksfP5il2ZlVyTzh2FAdi45LgLoOYYqj0O2oJBq4xU/urRvusMN5cKjMBRN3j4J8rW44+Yln9xtCOImJkKTfEjsyQbxOQ8JOAEbI1Ig6ko/aMhXL/mBr/m8SdFKHsCwx8we80Psmgz5EYDgyjf8IMfBTp48jKU+RdQXc3dkhQhvuyZnFJeX5/u0cjsVlP42gn6p3qpNhY/6xmjDlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tldlFNAXpguLuy5iaEvP+tIdC197MF7YfICGxCHcBdo=;
 b=cGXvwAaiF0TRdt9zVY/TR/EwgaJK6ki4eY//LyO0LshseKuQF/AvCQzB8uuNCkfDX6BwunlIy/M7FV6sVb+p6Ye7G0tSNhkMpPFCsZNZ1IYUAzskQzs7iOOrY3xpB9EEikjtbNrzxedscvrS7RX1fu6IaHkry+FyrzY2b5AOqG4zghTxFhg4fxCy82YK/RoL89yBQHElAHVBp2o1Q/mFoHtXBUcIXHhlaat6/m0RusvKuF5UN+99mF3cePyV+whfjxTyj4i2s3ieTmZ2tzk3jgQTlLxxe7v/arsPnXPG7yjf7KkOcqxAl/aZCe8KFmnV9f+8vo92lVSb7h36hDDylA==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by OSNPR06MB9289.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 01:02:56 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%6]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:02:55 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?utf-8?B?Q8OpZHJpYyBMZSBHb2F0ZXI=?= <clg@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>
CC: Peter Maydell <peter.maydell@linaro.org>, Kane Chen
 <kane_chen@aspeedtech.com>
Subject: RE: [PATCH for-12.0 0/2] tests/functional/arm/aspeed: image updates
Thread-Topic: [PATCH for-12.0 0/2] tests/functional/arm/aspeed: image updates
Thread-Index: AQHdhjWi4oJRjcGu+UyLPShHo9PCNLdSUuvQ
Date: Tue, 8 Dec 2026 01:02:55 +0000
Message-ID: <SEZPR06MB73620AF4DD4EFC8C620AEF33FC562@SEZPR06MB7362.apcprd06.prod.outlook.com>
References: <20261207102746.405133-1-clg@redhat.com>
In-Reply-To: <20261207102746.405133-1-clg@redhat.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|OSNPR06MB9289:EE_
x-ms-publictraffictype: Email
client-request-id: 05aa5b6b-c964-4caa-aa99-84b86dbf765c
request-id: c78d7424-bdde-40bd-3abb-08df54c6fe61
x-ms-office365-filtering-correlation-id: c78d7424-bdde-40bd-3abb-08df54c6fe61
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261022115727099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003;
x-microsoft-antispam-message-info: frlqoWvTjjVDe18FdxT1pFl9Ac6jawQJvYnpaaebPQwePlwBdYf03eDZID0hmbiS6/RjRKQVNkboHT3637swyPSyXFphO6w/7uPEdcn3miTlWfSr1b+2lNVKO8WYHrtWVFtz78myOiPk+Cud4sAJEv3neID4IDKuetA6lKJ16NGz4fsMwkvCSn17ZbPOo615EczTxRBZrDLR02VzWMOdUMyF6dL8CAmJOwuHuI3Vzk+l3Qw5DUtEnej1/vUQouRLzRlF5bcNB0bt6k5JzYnSIXOitx4dJMmTDTEQMeyGPdq9SL/wSW01KSIgr+MUALfG35RQkGVw4F3XIrkS9/305uRdz8rriHueEXPfnEUWpy8brR5W7QssBV3J9W36vSOHJFM5pIjBUXCd/sZTWkLOe2mGzHoJotVvjGmkERLzXbrhHn1XMWHBUF0uZN2E/JvAyo5a9Lt0pS4obhT8WY4MhWcZwUkVxnGLRHRrBTKEiHZmM66+HMwR5Djb6DKCjg1p7O4vDI0NBGEFEfgeVV8+kJTjyAYn5gFF0CdYdq+9hVcsNXaGhw/0xs5aNZVeVDdiEsx+WafvKHC0VtvyKgFIVvoV3yK+J6+5GauPrBvZijPyU2mcYLnX847lK6SjGSMavPqieBdSeABQQjUIRfc+9q1xn7mRKMI6dERv1fUelymsMlyTUSK3Bt6fz1xUCdDezv2kmV1MJ0gMeHHOxhi1SEPcp3BMsxMWSlT0fb1/6b8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-tw; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y2ZlN21qWVF4U1NTOFpZdjVKUzRUWEQ1b1BTeTdnYVpYOGpPa1I1bk9vcFRp?=
 =?utf-8?B?NVhNMm5zRldYbXdyanE4dHVXdS8xM0hRc0N3eDl1dzdXNmE2a2M4UlZoUTg2?=
 =?utf-8?B?a0luZ05LajJHSDRDRk41b3F0d2MycnVpQnNUOTk3eVZkU0hJT3cvcFRQV0VC?=
 =?utf-8?B?SXplK1JVd2d2UlViM1AzejFtUEVvVWF0dVF2TjVvTzIrUExMdjNGRzN2SEta?=
 =?utf-8?B?UFIrOTd3cVBJbDlrdmEzRnQ2TzlZRnNKbXhqVFpEWVhUVmIwQU5STlVVOVZK?=
 =?utf-8?B?Mks0dFJTL1Q4TGVJaTNJSTk5cDR2UXc1dFVMaGUzK2ZHU2JoK0tvZzJJbEdK?=
 =?utf-8?B?b0pWZjNhWmlXbkI3c08wbzJNaVRNOWY3SEdZdWptbkh2VFNMSGVrWjc4Q0NU?=
 =?utf-8?B?SHNaMG00WndBVjFOVUhndkkwdHY2TjNIT2ViSTM2d0k4U2pxRDdYempFbWhO?=
 =?utf-8?B?eHJ0NXBQb3lQYXdjeXdnNDJSOUpHV1NPcS82dHV0SVdKdzhaeFBWeTgwZEJv?=
 =?utf-8?B?QW04NklOOTZLc1U2T3FWUFpDNTN0UGRvUS9iQ2FpNTRsYStBMGk5emVwN2Vm?=
 =?utf-8?B?czNrUE9EeDdjbTNyY2gvWHBBVFNQTEVlTlkzV0RwcjAvb1lObUd1aGJHTjFk?=
 =?utf-8?B?T2tESFNaWlp4VDR2ZXMvdjJVci9YL2dvbHNPakhja3ZUeHIwdDd3MGVPMklO?=
 =?utf-8?B?ZWJCMTVnUTdVaFBKTDl6alJaOGhaODR6Vzk0K2ZrRXVDQm1FenNadS9XcjRP?=
 =?utf-8?B?RGVxRlRSdCt6aUtvMithQmw2bHBvWWxsSkdMc29OWDgwN2FRdmtoZllqd0ZH?=
 =?utf-8?B?bHg3cG4xekg1RzdnaXJobDBxQStNalY3akQ4QTQ4SkdtZnlBTmQ1UWd5eWFP?=
 =?utf-8?B?K0w1ODVxanhoS2ZpV0k4aURrb3RuTWYrUGhYMVhMZjNyd0ZIZHducGN0a0JN?=
 =?utf-8?B?N0lyVVVickt5SVgyeUlEWXRFdzBwUUExNjRPdUhqeDU1MVZnOTlpdm9yeFVu?=
 =?utf-8?B?VENFU2lraHZaYzViSXlxRjJBR09TZTA1NXJMRlhSSzVPUmdwS2NxK0g3dWVH?=
 =?utf-8?B?TkZveGtEaFBFVGlFcVpVbDNsRmxScTBDdUNaTEwyYUZQZDRWVCtSS1h2MzJ6?=
 =?utf-8?B?UXB0NmRVY1pXSGNBNFNHUFhPaWFjTUlwdWFWNkRJQ1lUdGlYR3RJN0FMOEdJ?=
 =?utf-8?B?RTZIRWxyazFpM0V5cWRVVkwvYXNTRUU5THdZeUdMNkpSL3VkcUxPUkRFZGZh?=
 =?utf-8?B?ZktqSnBsVk5XTCs3RC93YXA3S2RNTGdDV1JPeThQN2NyMGhmK0ZQUmRwYjlC?=
 =?utf-8?B?TmxhSjhsSnhXek91QU4vSkdEMzYrTGZRNUFUWVRyQ2FuWjZ4a3dDQ25FM2Z4?=
 =?utf-8?B?aWllV1Q4S21IVHVsVHprdTBvcVllOEtJU2t5MlZKT2FLaFlESXlUZVFQcGI4?=
 =?utf-8?B?Y1dISUNWK1VNRnMyQmwwbGJiS1ZRK2VEUUwwM0hXNm0wV3ZwZzQxaFVsVHhl?=
 =?utf-8?B?c0VKWUpQZ2tkdjQ5VGx0QlYrQS95cm5vV1dQTXIvZlFVKy9xNnh3aFA0bkJh?=
 =?utf-8?B?V0RNZGJOOEJZK01qZlh1ekRxazV3OC9DeDRmTDlJRHFjdnVITkdRcjdpOVRS?=
 =?utf-8?B?T3p6emFrTW1RMGZUK2VrTzRwMlNzLzRxUVJQN0hGYUxZRmtaMVlJVWpYc2Iz?=
 =?utf-8?B?YWtyMmY5TDUzMU5rVmtjZEc0SnFncFhBakQwZU5uUXJUNEtCLy9oTHc4NnJl?=
 =?utf-8?B?UkhGWUsxUE9yOHlySGw0emNYNzZaL1lZWEkxdlhjSDZLLytMb3J6QWJKYUF5?=
 =?utf-8?B?V1ZqdVFxNzNKREJPbWdMNmlhVnBoMjdLMW5rRWJsS1A5WWh1M2xlNlJzZW1W?=
 =?utf-8?B?RVg3N3pPYlNFSzBGVytNK2k4cVNZek9ZS0JHUlh5Ykw1RTRtelZ4ZGpNY1dh?=
 =?utf-8?B?OGxqdk8rN2J1b2JjRVJvckhJdWFBZGRPaGU0Ty9xR2RhUWRGUXZIdFMvaGxz?=
 =?utf-8?B?THQyYVNBWkRHcjdBNXZyYXJKSWFudTFpWWJTcU4yLzBrbi9odmhwdHo1T01V?=
 =?utf-8?B?Nk5VQXJFbElNU1FkekpRSmR1SDkzZDlCMGUyZTVBWUZHaUpjTGVhd3NYVnd5?=
 =?utf-8?B?dkYwVFQ5ejFseHVDOTYwWmdGc3l3VVZqTTRXZ2U3RGZOVnJrNWprU3UyeFAv?=
 =?utf-8?B?aTBLL3RwNVJWL1NUZXlYeTJkdzRJNjFhbitnSnFzUFRPWUlBZDFGUVZRQThi?=
 =?utf-8?B?MzBSeVNZOVdST2dxblo4RkNpTEx1cU5mdjh3U1QweHNBYmdXa0xFV3YxeTF1?=
 =?utf-8?B?SHNiRkJDTXdaUHNxWUhoV0ZGTEVDL3VXUGNuMXBYZU5QMndvY3F6Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c78d7424-bdde-40bd-3abb-08df54c6fe61
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:02:55.6840 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mNFL67yjWelYMKwQsUpqHjKObQBJOkvBuJuv3SSYcICapjOonYhfwK6eCSBNEr0yTa/fRW3fB1v7AipCyLyjriikC1DeBJmSBV9ecWxS4V4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB9289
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

DQo+IFN1YmplY3Q6IFtQQVRDSCBmb3ItMTIuMCAwLzJdIHRlc3RzL2Z1bmN0aW9uYWwvYXJtL2Fz
cGVlZDogaW1hZ2UgdXBkYXRlcw0KPiANCj4gSGVsbG8sDQo+IA0KPiBVcGRhdGUgcmFpbmllciBh
bmQgYXN0Mls1Nl0wMCBidWlsZHJvb3QgaW1hZ2VzLg0KPiANCj4gVGhhbmtzLA0KPiANCj4gQy4N
Cj4gDQo+IEPDqWRyaWMgTGUgR29hdGVyICgyKToNCj4gICB0ZXN0cy9mdW5jdGlvbmFsL2FybS9h
c3BlZWQ6IFVwZGF0ZSByYWluaWVyIGVNTUMgaW1hZ2UNCj4gICB0ZXN0cy9mdW5jdGlvbmFsL2Fy
bS9hc3BlZWQ6IFVwZGF0ZSBidWlsZHJvb3QgaW1hZ2VzIHRvIDIwMjYuMTENCj4gDQo+ICB0ZXN0
cy9mdW5jdGlvbmFsL2FybS90ZXN0X2FzcGVlZF9hc3QyNTAwX2J1aWxkcm9vdC5weSB8IDQgKyst
LQ0KPiB0ZXN0cy9mdW5jdGlvbmFsL2FybS90ZXN0X2FzcGVlZF9hc3QyNjAwX2J1aWxkcm9vdC5w
eSB8IDQgKystLQ0KPiAgdGVzdHMvZnVuY3Rpb25hbC9hcm0vdGVzdF9hc3BlZWRfcmFpbmllci5w
eSAgICAgICAgICAgfCA0ICsrLS0NCj4gIDMgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCsp
LCA2IGRlbGV0aW9ucygtKQ0KPiANCj4gLS0NCj4gMi41Ni4xDQoNClJldmlld2VkLWJ5OiBKYW1p
biBMaW4gPGphbWluX2xpbkBhc3BlZWR0ZWNoLmNvbT4NCg0KVGhhbmtzDQo=

