Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB46606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=rTT0lTyh;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=mvpOCZqg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbIm-0005wx-Nd; Mon, 21 Dec 2026 06:11:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfbIl-0005wY-0M; Mon, 21 Dec 2026 06:11:35 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfbIi-0000fw-C6; Mon, 21 Dec 2026 06:11:34 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7qt1L2477749; Mon, 21 Dec 2026 03:11:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=NpDS2JtBZDRYH+Aqqjh9KGaqCFqqAMS23BCLPybVm
 Hw=; b=rTT0lTyhvUz8GxqIY5BbOB2WeSAleyaMGDikaEwmEZmrvIkzIFaASNxxX
 SuH9eg8CSBvwCzVGOUO1tJc4/GntM404m2oipRISWfhT/m+CG6mAGTiuJL6PLADf
 tKEQV2j8Mz6/3bD5RHMCJLD9v00e19+13X7xKnLcZQD0x+37CzlCsgm4VuoKLquK
 S0wdkor5/+EaJfBjI11qM75Zkn9olHwSM/nBduP+EsIRA+z3KoPqiMrwlFXHTN4D
 ZPy8jGxmUGDiAIdIbAWJyyH95d/TYNQI/vTZqLqq/KMvIVBa6SThLr2HoFfCh7/u
 h441C6eXiXztKpt6wISn5KFGFVxQQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021122.outbound.protection.outlook.com [52.101.57.122])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jnsvj2vgv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 03:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rvEADA2QvEpk9y0NbkwR2b5FDQy4gFtkjnFmTJwO4AfR+BMRjIfybbyaRRRnmA2J8O10TZGBgwMv0SCiUTSX4R9bVntLq94ScOYo6PVzL4pCIrji36DidaKTpnsMPsZKwDJI1/uoTqs0QmKMXZG3rcsl41azVTXSF5Ys2UbHAhooqdNV6qNQ/0rg6mmXWw0FBTJ+cngdXSI+MzKVMLR/RNoK8vQHGyPIyU4E+JHHEQbnmlzn+DqmDcNqwQCH5SGQzPRjxqECQj9UcKSqXRo/fb3uEbJe3AFeY9PkYvTEpO5K2PkUGzpWsLdoUiStusWt1IatA3BJaYKK84fsRYN5uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NpDS2JtBZDRYH+Aqqjh9KGaqCFqqAMS23BCLPybVmHw=;
 b=y9cmSY1liZ+Kl3BAfIY2VXHA4Ije29acBgG9KJp5stEX4MBs+r+w0nRp39KduUtQvqlR+M+fQEZS5uJw7y6lunjIBZ/mSCzCmuVMyoljEfJrMH+ym6iPbQPLDCTsDJBKhKp3lJ8KdekRLQeSAQl8/DU5EfebbiiGWvJfX9dvoYDhQqOt9zU2oRpFYAa/On++OUik4N+JBITC+aBmA+FB4kZmEElYO35H1UMvXNGlxTR0hn87WMzCufOV7/GZ9op+2jFCXXU/zS/A0006mCDEUayUFx4M4a0+qT8ipsdWURmJCHRH+zrAVAHNJeSWASltLeUoZMFAaijdNDhWyPgHuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NpDS2JtBZDRYH+Aqqjh9KGaqCFqqAMS23BCLPybVmHw=;
 b=mvpOCZqgPfWS66w2xrUlayuAz/8fXRa6eODnTh9oWzBKIXE+KGXZ0BsJk12BwDjOZHOW2souOuZxDjqWTE597Yl5A6u66ddH+F+g3HK6VlgYCmhqgqqsII5LgvAfJ0rcHNZT4MJpTzkycprPj9B+yXKfWYxaA26bBsG/xDUM2G9NY7pO3oFFDWuKnJP3El179TtLvPDuJCgk2L0HckSNZ+jfXpwPoiJRlT5Pu3SUryoQu/B8MbCResaOKge36Co9+03YEUaGAofNKNW068FaM6owX68pGMZwjg7AZKd9OfoAEM6V29Upa88kLQ/Ga5y6Qss9KEvGl27XDFd7+0G+Bg==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by CO1PR02MB8619.namprd02.prod.outlook.com (2603:10b6:303:15e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:11:26 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:11:25 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Eric Auger <eric.auger@redhat.com>
CC: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "mbawa@redhat.com" <mbawa@redhat.com>,
 "cohuck@redhat.com" <cohuck@redhat.com>
Subject: Re: [PATCH v11 11/20] target/arm/kvm: Implement SYSREG property getter
Thread-Topic: [PATCH v11 11/20] target/arm/kvm: Implement SYSREG property
 getter
Thread-Index: AQHdg0lZ5wm6bhwBsU2tNJALJI90trdncWqA
Date: Mon, 21 Dec 2026 11:11:25 +0000
Message-ID: <85DEA4EB-E856-48DA-B0EC-BF3B5F1B38E2@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-12-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-12-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|CO1PR02MB8619:EE_
x-ms-office365-filtering-correlation-id: 9f4a3dcd-9724-4666-62c4-08df5f53276e
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|261026130827099003|38070700021|10067099003|261026140227099003|261026121527099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261021133027099003|261028144727099003|261009223027099003|261102123227099003|261009221227099003|261022075727099003|261026135527099003|261022113327099003|261022105027099003|261022115727099003|56012099006|4143699003;
x-microsoft-antispam-message-info: ckMIl42o7s8Nqy+twW9WY5Ags703fcWgTqW91vxJzH+rWqwyjpVryVgxcS+/FnQbEeAGFFGKaffyod8c4gSUc0bcr2XIddPwffokp9OEZzNZR8ywoc5SNfHpgfi0dfZMEgK0c6pOSl4LoDMqozcx1inmSEYwCBbvUFFOhhBr3PIsM0d06mgGXsRhHWW9gfg420KGKJf9RJ2VzN/j/ou8F5zmvE3MoaWm+1EoFv9lhyT0ieyQbtm7CkUJxPd1hN0h6U4trnLclf7oxMiMCn38VMXvL2IGPnolWhHcukPcZllSfPuQDsEBb+m9JgrAEmDA00vyLON8j21D1ZjSETAJLZ78FvE9aTR1cRYLhy4GDMCadOKPTYgByM+9+L53yFEbl8yFpugnytvx/xP18mOnw6fkl39ILw19E2DS9ykUNs855lu65lTM0+ExHmnSNwa+BUI7UEvf4rbynY+yOCswjrRUhhMcDlQqLbRjDg4jQfyPLi4162DNVlB+cexTLYNfXef6cJBl/zzasyFCnx2AhXEM4zyhTcoIiand176G+CZgmARkne0SugJN+DdrNPpr+Mkcmo9I9G1cCgI6K7QTbBVbVmQPCG61IxZun5D/nBkkTOGfKbSmX8Tm/VBT0DbWIwd3ylRtdVg7GMS9iBLBLPT4LVLkheGOpeNecIMB69bgIXtsL7A+2ATKv284lwDkkmqBD5DDwCIdE7fMNrZOQjuIoocXk3qxKy9tQA3NlCw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026130827099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021133027099003)(261028144727099003)(261009223027099003)(261102123227099003)(261009221227099003)(261022075727099003)(261026135527099003)(261022113327099003)(261022105027099003)(261022115727099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q1ZOTGgwdUZmaWlZNjRwalcyV0txdnphY1FEZ2RXZmtpZjIyOU9sWlpoWFVV?=
 =?utf-8?B?cDJjelNIS0Q1bUc4SVp3N0pPK0RBVXk4SCs1YyttSFhXUlBqSFFkeEU2bCtx?=
 =?utf-8?B?S2VweCs0NWtRUG9Tam01dFE5SWJxNVVJYnptcDdLdXVmdjBpV1EwU0ltK0hG?=
 =?utf-8?B?ZjRMMnVBaXdpdThsUWtFMTZXUkk1aEk4Tk1XamlLbm1jVWM3K0RWamdXY0NH?=
 =?utf-8?B?WU9PTDYwdXpSbG10NWdPL3BqK2pCYXg2ZnJHYjQvTmt1dWRveVVVYm8yakEz?=
 =?utf-8?B?RjlwWVRBSUt2bFdQRUFnRTZWaElLM1VZMENrRmV2QnhUb1FWUVdOQ2c1NXF1?=
 =?utf-8?B?ZUl1RTk5Z2RQekIycEhZSlQzWHJob1U0V3grZ2dxQ3Q3OHoxQ1FwSnRmOWlB?=
 =?utf-8?B?S2FwRU5nVFUrRFFYK0YrVnhOZTNySmxKbjhQem1aQ3JScUJPd291bTZHcWFB?=
 =?utf-8?B?cEtrVWxXTDBWdmJGOEIwRTcyNmdPK1FWdGxzOEh1ZnVkeVJpOWczMzl4Si9L?=
 =?utf-8?B?bDU3YVZJcTl4aS9yK3h0c1cyeWNiSmc1b1dnSlBEaGkybHZ4OTdZQ1JzSXVx?=
 =?utf-8?B?S2pCQzVvckFDZ1VuK3Rvd3ZvSTN2MVNnYzhrdm13cFdHRUVIMGxkMjRHcG42?=
 =?utf-8?B?THVwWEd5eFd6UXpGaWR1VzNObW5pQWNEQllidGtVTkR2Zm40UDhDU1pyL2pX?=
 =?utf-8?B?R3B3S2pUbzhMT0l1SVh1THA0ZjZuVWJYbTRSUEcvZUc4SGxLTW1UdzFGM292?=
 =?utf-8?B?Rno2OG92UFg5VVZRR2FVSTZhcnRXck4xblRackl6RWd3TVJoWnByY0dLYjdJ?=
 =?utf-8?B?RUNudXV2WDR1NVFvRlBtMlRyWXBMQ2tUVTBQT3RsNXd5c0xhOWpvY3V6YjdG?=
 =?utf-8?B?ck5LVUN2WWhNYzVmcjBwWktSeGZ2ZHI4eHRQRmpQZzl6TUlIZjIrT2QzRWNQ?=
 =?utf-8?B?RVFrNzJUVFg3c1l0d2xsL3NBUGsvU1VNRDNGajJ6djVZNEhOWktOTjlzMlN0?=
 =?utf-8?B?VHMvVERpKzFNYTlsRDhabVFuVElhZ1VDYkdBSWd6ZUdIMGVJWkd3Mk5lT0Jw?=
 =?utf-8?B?Y0ZOUmg3VmNEc2pzNFVKOU1nWHNOUm9vNTdYRjZlU1FYVDNOUVRXV3RjMlZG?=
 =?utf-8?B?Znkvd3hhU1czZWd2WmtvSURRSVNtK2FGYnQ0cERZODJScE9zOERnaFpiUit4?=
 =?utf-8?B?QWprdEhqZDFvdXhOUE5BSE5ZWjdLWnY1eGRsRFVuUmRteitWZFBOY3lMRldM?=
 =?utf-8?B?d3dDTFQ4Y0xMbkFFMEJXN3J2R1I0c01QSWpPZmgyMkZMRndvREJmNXFNWUZY?=
 =?utf-8?B?bjg3c2d6cW1Kcjl1eFEzTnRXc284ZzFnR2NYMGtIdkNjQmNheWpWODJ1d0kz?=
 =?utf-8?B?Wkcwd21aZjIxQUx6U003QXpYM3FIT1VRVlFweGR5d2FjdnFkelpPZEZUb1NV?=
 =?utf-8?B?RGlLMHpsclU4OG5WMkZnQW1TMC91ay9jZ1paRU1QdDVLa0IxM3lXbHREZVpq?=
 =?utf-8?B?VDJjbkhSRDkvNmpRdEc4Qm1zRmxreGlQeUhUQTJNUExGQ3lRU0gwUTYzdG12?=
 =?utf-8?B?NDFJeXFmeHdYZVhVQTVxK1RNa1FVMmVtM3pYYytySkVELzNJWHBkQ2NkcGRH?=
 =?utf-8?B?ek1DODBNdWVvOCtLbitFaVZyZ24wSVRzdDlMaVM3TXRDQ3BLdC9EZHhWWkk2?=
 =?utf-8?B?ektLSFhCSDFnT2Fib1FST2FWWUd0bnFqZEw4dWVLOWRsdjRxMThqNmlMSEU5?=
 =?utf-8?B?V2g0UHFZc0x3QzJYcjhNaWxDK2JVUmVPNk1KWSsrWHpjQkZ4MlpqamE0YWk0?=
 =?utf-8?B?dEw4emtTeExnVmpDV1J2S283c09uSFcrZXFGbklaNTRBS08zV0xST3BOUGRD?=
 =?utf-8?B?U25VR2owQzdmbG05YUdTRWxIb3J1cmZYVVpyUEhPY1dQb3NDTFcyL3JWTjVw?=
 =?utf-8?B?N3UxUTFTOHRGZ1pZdVpDOVQrN3FHbjZiZTVCbEU1TG9ZRUdvSWljUFgrVXpq?=
 =?utf-8?B?RVdoNnBzaC9ZaFFtSHJPRE1CcnhESlpINWNUZUtlLzFrUUwyNm5mUXJlVU5q?=
 =?utf-8?B?RDJyWElnMDRHTCtENktjdVdxWCt2N25za04yMlVSa1l2WDloSDJnQlZicXpn?=
 =?utf-8?B?Z202a21qd0FpWHg5aXFTeDB5RDVUZCtPa0lyTDF5Zis0d2VsNldQNkUvSjQ5?=
 =?utf-8?B?K1ArRW1ZZ0Rnb0t4UmdUT09TRGZGcEtIR25uaDdMTGlIYStJYkVyT0N2R25R?=
 =?utf-8?B?amladHZzaE03OWVMQ09JUmdkUEVUM1J5SDhhSUNwMnVraVEzS1JTamVyYS9q?=
 =?utf-8?B?QmttcG5sK29MQUJLOGZmNnQzR3dHTnVTZHEwUUp6RlZlK3BUZGx0WXJmaS9D?=
 =?utf-8?Q?IOlmd9CUbnELNNqg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E403B61F81CD344997E445616C95D351@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C+/rEPzjuWtC570Eu9a1/7uu8evbtnhWDsHPRAH76rHSoHWknWemgZA9pm6pGfFugIVxQ7yIoDUiwGjhEYAAtFLlAQqUDRMEpyvCicqbJVi2pGCEGHyxPhkPT8TWO/rmFm0V4ct+fZ9rMBLPjiYA9veG4C1Dn5aCb9GTdyeq9ETsEqz3Jb6aXEdEuuh9debAdw+2SX17zos4rcSiazOEv/qAcQJ/ygg6yTWrzC8RTaixsTqpO808ZFv+3BEc70vsVlPfKViZ9rThqUoJ/T+i46TM55zxxIKGdQ7aOZAQgzNvfa15rJNVUlSf/ZsOwWwNp+ovSsVNXTlVC+Go4W6zRw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f4a3dcd-9724-4666-62c4-08df5f53276e
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 11:11:25.8329 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e/IJ8WH29rs3HI184QQa0Nd8deYymdVy61zcJiHzFZntFIu3R62N6nBzecPoOkKJdaId3VJF3t3Nv8Jg20xBIuKudPxWBefWvwkuK8j/LMs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR02MB8619
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX8v475hMPFD3x
 wnUUhOayZ+AGK1YMq0ICHDWN1zMrImFiJUphFBdEVqPqowWUKiDkWRdxH9nn6AS63llwHGp5Yav
 imxqkdjDVGKQ8DDrctW3meymG8xIV+U2pghmn3o79gLZoX9uGUyEvv1Or1BoQHv77w3UrwQJxVr
 fNaept6W0nQVLnpe2N2Q0Im1hQFEsxmI5fNyFUow3gvye8vql6+k2fhEmPvn0/t9XdGrCXtWDzh
 Ragj5E1Eh3W8fHOEHwvWF68I6BPjuyCzCK44w1eu6MPRBJ5HbpUc/3VyfMhroZMhwrlzfsdK+Jb
 w5/RSNg6Cfmw0FqRRfTw0qocrP5bXX5u6NlF6fQsC3wv5QZFT2LfpsYosGcST0K5Bld0U7D3SQK
 08+q4q1GSK3r0X4+lUqAjLjMNPKobx2uHiORHG3KlTucA6hICKvmI9msGiWgs6OvGat6UmisIFC
 iJ9zquFPPDRzpUrDDZw==
X-Proofpoint-ORIG-GUID: 9xXirbLYGuF7YzQ95xYfaLkASEbOXOI8
X-Authority-Analysis: v=2.4 cv=MdL5KJ/f c=1 sm=1 tr=0 ts=6b290960 cx=c_pps
 a=1dAPbmINT/BjSfFMotB1Dg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22 a=20KFwNOVAAAA:8
 a=Xsl6XKwzfrSNiMvbI-gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9xXirbLYGuF7YzQ95xYfaLkASEbOXOI8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX+1w+VRb7Dath
 A5rdOTFU/2JGGm04lriqQ7MvdJZGVi+ZSvxlqhnybCU1TUuBoNcY1N/QL43fAiiPDpsE3IlKGa2
 qzxV6qiYuFvJmQaX3CDoAUHqE5XNxVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MznigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gU2V0IFNZU1JFRyBwcm9wZXJ0
eSB2YWx1ZXMgd2lsbCBiZSByZWNvcmRlZCBpbiBhIGhhc2ggdGFibGUNCj4gdG8gYmUgYXBwbGll
ZCBsYXRlciBvbiBhdCB2Y3B1IGluaXQgdGltZS4NCj4gDQo+IEFkZCB0aGlzIGhhc2ggdGFibGUg
YW5kIGp1c3QgaW1wbGVtZW50IHRoZSBnZXR0ZXIgZm9yIG5vdy4NCj4gDQo+IElmIHRoZSBwcm9w
ZXJ0eSBpcyBleHBsaWNpdGx5IHNldCwgdGhlIGdldHRlciByZXR1cm5zIHRoYXQNCj4gdmFsdWUs
IG90aGVyd2lzZSBpdCByZXR1cm5zIHRoZSBhc3NvY2lhdGVkIGNwdS0+aXNhci5pZHJlZ3NbXQ0K
PiB2YWx1ZS4NCj4gDQo+IFRoaXMgYXJyYXkgaXMgaW5pdGlhbGx5IHBvcHVsYXRlZCB1c2luZyB0
aGUgIm1heCIgc2NyYXRjaCB2Y3B1DQo+IGluaXRpYWxpemVkIHdpdGggYWxsIHN1cHBvcnRlZCBm
ZWF0dXJlcyB1bnRpbCB0aGUgZmluYWwgdmNwdQ0KPiBnZXRzIGluaXRpYWxpemVkLg0KPiANCj4g
U2lnbmVkLW9mZi1ieTogRXJpYyBBdWdlciA8ZXJpYy5hdWdlckByZWRoYXQuY29tPg0KPiAtLS0N
Cj4gdGFyZ2V0L2FybS9jcHUuaCAgIHwgIDIgKysNCj4gdGFyZ2V0L2FybS9jcHUuYyAgIHwgIDUg
KysrLS0NCj4gdGFyZ2V0L2FybS9jcHU2NC5jIHwgMjUgKysrKysrKysrKysrKysrKysrKysrKysr
LQ0KPiAzIGZpbGVzIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L2FybS9jcHUuaCBiL3RhcmdldC9hcm0vY3B1LmgNCj4g
aW5kZXggOWRjMDlmNTYzNy4uNGNmYWFmZDZlZCAxMDA2NDQNCj4gLS0tIGEvdGFyZ2V0L2FybS9j
cHUuaA0KPiArKysgYi90YXJnZXQvYXJtL2NwdS5oDQo+IEBAIC05NzIsNiArOTcyLDggQEAgc3Ry
dWN0IEFyY2hDUFUgew0KPiAgICAgdWludDY0X3QgKmNwcmVnX3Ztc3RhdGVfdmFsdWVzOw0KPiAg
ICAgaW50MzJfdCBjcHJlZ192bXN0YXRlX2FycmF5X2xlbjsNCj4gDQo+ICsgICAgR0hhc2hUYWJs
ZSAqc3lzcmVnX3Byb3BzOw0KPiArDQo+ICAgICBEeW5hbWljR0RCRmVhdHVyZUluZm8gZHluX3N5
c3JlZ19mZWF0dXJlOw0KPiAgICAgRHluYW1pY0dEQkZlYXR1cmVJbmZvIGR5bl9zdmVyZWdfZmVh
dHVyZTsNCj4gICAgIER5bmFtaWNHREJGZWF0dXJlSW5mbyBkeW5fc21lcmVnX2ZlYXR1cmU7DQo+
IGRpZmYgLS1naXQgYS90YXJnZXQvYXJtL2NwdS5jIGIvdGFyZ2V0L2FybS9jcHUuYw0KPiBpbmRl
eCBkZGUwM2ZmZGQ2Li5jYzE4OTFmOTQ1IDEwMDY0NA0KPiAtLS0gYS90YXJnZXQvYXJtL2NwdS5j
DQo+ICsrKyBiL3RhcmdldC9hcm0vY3B1LmMNCj4gQEAgLTEyNDgsOCArMTI0OCw4IEBAIHN0YXRp
YyB2b2lkIGFybV9jcHVfaW5pdGZuKE9iamVjdCAqb2JqKQ0KPiB7DQo+ICAgICBBUk1DUFUgKmNw
dSA9IEFSTV9DUFUob2JqKTsNCj4gDQo+IC0gICAgY3B1LT5jcF9yZWdzID0gZ19oYXNoX3RhYmxl
X25ld19mdWxsKGdfZGlyZWN0X2hhc2gsIGdfZGlyZWN0X2VxdWFsLA0KPiAtICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOVUxMLCBnX2ZyZWUpOw0KPiArICAgIGNwdS0+
Y3BfcmVncyA9IGdfaGFzaF90YWJsZV9uZXcoZ19kaXJlY3RfaGFzaCwgZ19kaXJlY3RfZXF1YWwp
Ow0KXl4gdW5yZWxhdGVkIGNoYW5nZSwgbWlnaHQgYWxzbyBjYXVzZSBhIGxlYWvigKYNCg0KVGhh
bmtzLA0KS2h1c2hpdA0KPiArICAgIGNwdS0+c3lzcmVnX3Byb3BzID0gZ19oYXNoX3RhYmxlX25l
dyhnX2RpcmVjdF9oYXNoLCBnX2RpcmVjdF9lcXVhbCk7DQo+IA0KPiAgICAgUUxJU1RfSU5JVCgm
Y3B1LT5wcmVfZWxfY2hhbmdlX2hvb2tzKTsNCj4gICAgIFFMSVNUX0lOSVQoJmNwdS0+ZWxfY2hh
bmdlX2hvb2tzKTsNCj4gQEAgLTE3NTQsNiArMTc1NCw3IEBAIHN0YXRpYyB2b2lkIGFybV9jcHVf
ZmluYWxpemVmbihPYmplY3QgKm9iaikNCj4gICAgIEFSTUNQUmVnTWlnVG9sZXJhbmNlICp0LCAq
bjsNCj4gDQo+ICAgICBnX2hhc2hfdGFibGVfZGVzdHJveShjcHUtPmNwX3JlZ3MpOw0KPiArICAg
IGdfaGFzaF90YWJsZV9kZXN0cm95KGNwdS0+c3lzcmVnX3Byb3BzKTsNCj4gDQo+ICAgICBpZiAo
Y3B1LT5ob3N0X2NwdV9wcm9iZV9lcnIpIHsNCj4gICAgICAgICBlcnJvcl9mcmVlKGNwdS0+aG9z
dF9jcHVfcHJvYmVfZXJyKTsNCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9hcm0vY3B1NjQuYyBiL3Rh
cmdldC9hcm0vY3B1NjQuYw0KPiBpbmRleCAwMDNlOGZiZGY3Li5kNTNiZDhmM2VjIDEwMDY0NA0K
PiAtLS0gYS90YXJnZXQvYXJtL2NwdTY0LmMNCj4gKysrIGIvdGFyZ2V0L2FybS9jcHU2NC5jDQo+
IEBAIC04MTUsNiArODE1LDkgQEAgc3RhdGljIHZvaWQga3ZtX2FybV9zZXRfY3ByZWdfbWlnX3Rv
bGVyYW5jZXMoQVJNQ1BVICpjcHUpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBVSU5UNjRfTUFYLCAwLCBUb2xlcmFuY2VPbmx5U3JjVGVzdFZhbHVlKTsNCj4gfQ0KPiAN
Cj4gKyNkZWZpbmUgSURSRUdfRklFTERfS0VZKHJlZ19pZHgsIGZpZWxkX3NoaWZ0KSBcDQo+ICsg
ICAgKCgodWludDY0X3QpKHJlZ19pZHgpIDw8IDgpIHwgKCh1aW50NjRfdCkoZmllbGRfc2hpZnQp
ICYgMHhGRikpDQo+ICsNCj4gc3RhdGljIHZvaWQgc2V0X3N5c3JlZ19wcm9wKE9iamVjdCAqb2Jq
LCBWaXNpdG9yICp2LA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29uc3QgY2hhciAq
bmFtZSwgdm9pZCAqb3BhcXVlLA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgRXJyb3Ig
KiplcnJwKQ0KPiBAQCAtODI2LDcgKzgyOSwyNyBAQCBzdGF0aWMgdm9pZCBnZXRfc3lzcmVnX3By
b3AoT2JqZWN0ICpvYmosIFZpc2l0b3IgKnYsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBjb25zdCBjaGFyICpuYW1lLCB2b2lkICpvcGFxdWUsDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBFcnJvciAqKmVycnApDQo+IHsNCj4gLSAgICBlcnJvcl9zZXRnKGVycnAsICIlcyBn
ZXR0ZXIgbm90IHlldCBpbXBsZW1lbnRlZCIsIG5hbWUpOw0KPiArICAgIEFSTTY0U3lzUmVnRmll
bGQgKmZpZWxkID0gKEFSTTY0U3lzUmVnRmllbGQgKilvcGFxdWU7DQo+ICsgICAgQVJNQ1BVICpj
cHUgPSBBUk1fQ1BVKG9iaik7DQo+ICsgICAgaW50IGluZGV4ID0gZmllbGQtPmluZGV4Ow0KPiAr
ICAgIGludCBsb3dlciA9IGZpZWxkLT5zaGlmdDsNCj4gKyAgICBpbnQgbGVuZ3RoID0gZmllbGQt
Pmxlbmd0aDsNCj4gKyAgICBncG9pbnRlciB2YWx1ZV9wdHI7DQo+ICsgICAgdWludDY0X3QgdmFs
dWU7DQo+ICsgICAgdWludDY0X3Qga2V5ID0gSURSRUdfRklFTERfS0VZKGluZGV4LCBsb3dlcik7
DQo+ICsgICAgZ2Jvb2xlYW4gZXhpc3RzOw0KPiArDQo+ICsgICAgZXhpc3RzID0gZ19oYXNoX3Rh
YmxlX2xvb2t1cF9leHRlbmRlZChjcHUtPnN5c3JlZ19wcm9wcywNCj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdVSU5UX1RPX1BPSU5URVIoa2V5KSwgTlVMTCwN
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZ2YWx1ZV9wdHIp
Ow0KPiArICAgIGlmIChleGlzdHMpIHsNCj4gKyAgICAgICAgdmFsdWUgPSBHUE9JTlRFUl9UT19V
SU5UKHZhbHVlX3B0cik7DQo+ICsgICAgfSBlbHNlIHsNCj4gKyAgICAgICAgdmFsdWUgPSBleHRy
YWN0NjQoY3B1LT5pc2FyLmlkcmVnc1tpbmRleF0sIGxvd2VyLCBsZW5ndGgpOw0KPiArICAgIH0N
Cj4gKw0KPiArICAgIHZpc2l0X3R5cGVfdWludDY0KHYsIG5hbWUsICZ2YWx1ZSwgZXJycCk7DQo+
ICsgICAgdHJhY2VfZ2V0X3N5c3JlZ19wcm9wKG5hbWUsIHZhbHVlKTsNCj4gfQ0KPiANCj4gLyoq
DQo+IC0tIA0KPiAyLjU2LjENCj4gDQoNCg==

