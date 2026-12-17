Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9875C606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qHbFQtOZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe84o-0006Fn-2C; Thu, 17 Dec 2026 04:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <parav@nvidia.com>) id 1xe84n-0006Ez-1H
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:47:05 -0500
Received: from mail-eastusazon11011066.outbound.protection.outlook.com
 ([52.101.52.66] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <parav@nvidia.com>) id 1xe84k-0001pX-U6
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:47:04 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NC8rcnuZJErZs6qet21TB1kKrOyMYBCffktTTBXF7hBvKvDLDs85Dr3gb+0wyn9iAAcw6iWD3WCl6VhPy3+E5NPey2m6aTB1Ou8+9YpMH4pNd1/XN2RQEydX7CHfmEfwT/Ew6yP3wk6OejuJdKOOD69o5g9tl6omba8C5Vy1W5V9B54jcjlLTClVovaw6zWN/MKhTBWag3/XRPyNXDfzXDkGDI1D2+o7IctQ40NR8aDyyFICD4SuSrX0VQhBpczUF5tIkKBlsNzdbwRA3X7scQu2RqO4RBFIuyNEHQqq+7dTHjXUJboU/mGHefSM7hn6E0tGTpX1dCpRrbanzSmz4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UpChBY/cl6rYhswnnURPfNucp5jbP0g1Uy6kCJoLIeA=;
 b=djhybjKutjtu2zJWQuHKJDcBZk1DAGpBDpnTUVjklhelRjVHB17Rxg2qcZ6PTl7Wj68Hb1dW2U21chqQMMnSPaVpVuvvKL8dYi8ZVRQsPXft2VcBaL8VQ1xgsRgkE5hJdWxlm34I06RSG+SmK5Ck9KW4KAY2qX5Bbp9qZfzLq7vwBV1vTkws2FVP4tKnognB1X/g2ugbUZVaNUN4xJMjLjC1RFKYVe0O/psJONrgnFybKahwK9C5q7s69DD0tDHRqPYTHUx2TntugXmIht+fjacEPo9gxddOIZvZ6kCEH6ahWyebdQ9BXoWT6MwZ/Gm9GODBgP9EgUkS5IaUIDadHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UpChBY/cl6rYhswnnURPfNucp5jbP0g1Uy6kCJoLIeA=;
 b=qHbFQtOZ1H/IKh0RYuOheDoR9+Xs1047OPFfUjR3fAT/KMYHjW4T1CHRE5gr2VUxOzligvyQUouYFULLldYL8AbmyvDLoWYapbm1SqTqK0HdzLMafYtpVyG3A1ItY7H5f/4n7F1uRZQznjDm4gFd97smfpvL6CtpaHmvgiyRtr+b7/4ss2Lq4bu7saWaIt6G7qv7lb5HyIsC3Gp6+p305yf/LjWMa54mSaJBHSaIT6skAZTr/A1DsLkzc0DxhRUcF5ChAfvasqpkDjweNroP5hz/kntODpH15oAZAC65VsL8qMiwBPTealmWQw9iczuzImARvaIwGGQWtYlT0IHbmA==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by DM4PR12MB7765.namprd12.prod.outlook.com (2603:10b6:8:113::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:41:52 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:41:52 +0000
From: Parav Pandit <parav@nvidia.com>
To: Keiichi Watanabe <keiichiw@google.com>, "virtio-dev@lists.linux.dev"
 <virtio-dev@lists.linux.dev>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: Joe Hattori <hattorij@google.com>, Jonathan Protzenko <protz@google.com>, 
 Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>,
 Will
 Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia
 Huck <cohuck@redhat.com>, Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Jason Wang <jasowang@redhat.com>, Anatol Belski
 <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, Daniel Verkamp
 <drv@meta.com>
Subject: RE: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Thread-Topic: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Thread-Index: AQHdh/yy2cTID/49Ak6Ik/FcnTndYbdhBHIQ
Date: Thu, 17 Dec 2026 09:41:52 +0000
Message-ID: <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261209164510.4145983-1-keiichiw@google.com>
In-Reply-To: <20261209164510.4145983-1-keiichiw@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|DM4PR12MB7765:EE_
x-ms-office365-filtering-correlation-id: 12874ec0-4f3b-47c4-8ae7-08df5c21fb24
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|18002099003|22082099003|38070700021|261022105027099003|10067099003|261021135927099003|261102123227099003|261102124527099003|261021121427099003|261028144727099003|261026121527099003|261009223027099003|261026140227099003|261022075727099003|261022113327099003|6133799003|11063799006|56012099006|13003099007;
x-microsoft-antispam-message-info: FyshGhnon2VgZEGX5AuLbB+MXDw9dsAvrnuzTYtB5EZTfKWZJ7p+b8vTxbj7/hkeMajMlZXWOrd6tOVTrY390eCHvaxLEC3eIqc2Gbl+NFRbh44DcQKCVgqOy6jFuj5UmBosoea7Lodx5EPaqpFYYVnAVRzmDCncVjWDFdw91+HYowGOLFxeh4SnbIgKXG42QH1ThxZ8MjsgmV/48VTvkpRDi0qO6voYiIO3VNOp3XbLbV5nNl6XuIrZDbsTpAIE8H4ON/b3nzw1Bj6jFWskxQ1dydXTgZPwEnL2xi0AWhqj766+J0pDx52qwkt+nOtIsIPB8E3nwHwvhqiQR6/idaRGRTrIrK1jtNTVQlFKSykzL0UjOMZKhqmT+Mks6UVuPvZ2DHsjmQ9B4yTLG7qrZvOWDa80DghbTJ766Cj3FtTLo1ol9733dXqYQdBmmCSbnCpBegGUGAFltYJlH9dAMnro1O5jfddy7Nc7LM/5YYDJXI4pI6XqWA5MGAJvXX/U+3Sf3AobcOKG/USyRV4Zhn2vtY4A41yC6jlinCJDNVJaA+IjacXMyjsaYmjET3WiGnTkeM+plI77xB2GLCtNOnZa2pB/xNIwEsAqAGn535SjIpRlXGsx6eDEppMHnWPOrlIM6yxyJrmJoYryG/1ly/xlPzqv3LuYHxYn1m0XnDdUQB8SPFrma2/L1eUPtcWhbtafr+H7poe0qNqHL5BbSHysVJqxn/fwmVEDCMm4kWk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB6806.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(18002099003)(22082099003)(38070700021)(261022105027099003)(10067099003)(261021135927099003)(261102123227099003)(261102124527099003)(261021121427099003)(261028144727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022113327099003)(6133799003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QlB3em9SUXhTWnVyZVZHUjlydGNGSjJGdTJNMDRCWkhpaFhVek9qb1NCME0r?=
 =?utf-8?B?WFV4d0thb0Qwbkl3TU5laEtnRTl6KzNyS1UveFBGTm93RUxacG1JcmRyblIv?=
 =?utf-8?B?WG42L2hpVGZqNDl3VVRHSVoxT3MxbThZQjRoZk5Ha3c5YTJRNXdvV25UNDd0?=
 =?utf-8?B?bkZ6NlUzanJCbUpQdU5ES2ZsRnN2ZGpMMWVxRERPTnEva3FYOWd5azRjZlox?=
 =?utf-8?B?cVljd2dIQ3AyVzExMlBSbFBYa0xHQzJnL1o1bDhQOS9BSXE0UitZYy93SFd6?=
 =?utf-8?B?SzdzZG95am1HdTc3Zy9iTjZoaGlOTGk0dEVqUTlYYTkwTFpUMnI0ZTVmMXhW?=
 =?utf-8?B?RFZ6V3FnZXJFYW13Z3BaUzhtM1N2aVM1MkFYamw2NEpUQ1pLc1N0amZiRnFL?=
 =?utf-8?B?L09mMG45SXhOb3YvTGpMTFhyVXBXZEVBaGNSN0UxeWQ1VlpSazYwTW9RUWZQ?=
 =?utf-8?B?UTVZdmpUM1E3NGNzblBseGxhdFNycTZRck9FQ1VBZHRBM0RmZ3IxemJ2OXEy?=
 =?utf-8?B?cVN2T01OdGVVWU9Ic2RMaU1tUkg1M2RxUVRaVnhpd2hVMUtsV1dYUjExVGR0?=
 =?utf-8?B?ZEsyeHpmckYxbitJMSt4MmtaSmFvSDRZc1VhWDdNb1lXb0xNUk1qV3JpTWJz?=
 =?utf-8?B?UWpIQ0hnVE1NRzZ2d2NnNndrSTkxVGVBQTJYckxMWHJjdHBLNkkvanMweTY4?=
 =?utf-8?B?dVFQNk1wb1pINnhlVmRUTk1qMk15T3BodjB1eWtSTCtIMlFQWkZtY0h6cXUr?=
 =?utf-8?B?OTVwTFR5Qk00N0VXWkxBVmhTUGVOUVVNUTc1aE1FNExzMWNaQWE1K0xWaE9S?=
 =?utf-8?B?Y1FtVUxYaERWMVhjcEFWdWpCWStZdHhjK1hCVnNTV0VsenhBeEU3bDdNcncr?=
 =?utf-8?B?Mjl2U3hXZFZrbkQrOFJ3N1NMaklKdDJZNGNvdy9rV1hqK20reGhhbGxkdUds?=
 =?utf-8?B?SW9NbWhGUDdsUWVHd0lIUDI0ZXVLVjBSNXU3cVlIWStJbDJqb1BNaFVndnJ1?=
 =?utf-8?B?bHpHNVFZdXJEOGVhZTc1TXM5Sy9oVkpPdS9HSXIzR2lmR2w0bWx6OTZlTHdZ?=
 =?utf-8?B?OVhDRWs0LzBaL1MxS0w0R0RnbmpaM2kxUlVRZ0hLUEtBc2NpQ3pBLzQ1RVUv?=
 =?utf-8?B?YXNyTkNKWDM5NnNrVy8rODRqTHhrdXY0b0VGRmJLZW55ekhmNVQ2ZTVKSTN0?=
 =?utf-8?B?ZFBnRCtWMEtwVnVuTndsa2tCSzNFbXdLSHlQUlpOMjNGOTJ2ZTFwZHRONVFD?=
 =?utf-8?B?OURWQ0o2eUdIT2pPRUFoaENreFVKNi8ycmNzaDE2VW12d3owS3NMZDdxMWZj?=
 =?utf-8?B?QnF0OVI4ZWJDeWI0Wk5ObTRNUEg1WW9TSkRVM1RhMXJuQ0FyREdhcndlMW0w?=
 =?utf-8?B?QUpaQ1hxdUZMS0RyRjNETkdXeEJaQ01sVWpYSWhQVG5wbk9CS0c2TlN1a2Ra?=
 =?utf-8?B?UUtqMDNRcnRGZFcrb0llR0NoemdVV1FCdHM4Rjdyck1IdnpVS1hyNDc1dW5G?=
 =?utf-8?B?amRWNUVDTnlhQjhBYWtvdldGT3pCdE9FaTNXZTlZY294aUpsb01VWXJMd0Vm?=
 =?utf-8?B?WkdCbnNtTDJyYnNPeHFna29tTXNwaFdYK00rL0FnQ25UQU5ycjlpTGZGdnE5?=
 =?utf-8?B?RVVlWmtzTDlMSVFZNE1xRS9iVHlxazN6UVVSTWNVUmd4UjI5Sm9kZmE2YzVy?=
 =?utf-8?B?ZVVid3ZsRnV2b2wvd3BraEJvM1d1dWtDdFkyZmxiMUd0S21Xdm55MXZNL3JP?=
 =?utf-8?B?anc3R2tNSFdmTG14YU5tOUtLWnRjRnh1MW5CZkRKT3FQbkgxSisyc1BUbGNm?=
 =?utf-8?B?SDhCQU91anBuRmdwQ1Z4aTIyUmRTYUE0TGJWREpXQ0tLdWJNa3Z6R1RXcVZR?=
 =?utf-8?B?WXhmK201Y2R5RVQ0NkVPQUxJUy9sMWdBZ2d6akl3WmR6a3lHaWh0YlU0Yk5p?=
 =?utf-8?B?Zk1zM09waGRmN3JXVzZHK2Z4UjNiVS9KaGliT2diZ0ZpQUJ1Z0g5Z1Y1VHBR?=
 =?utf-8?B?MkJYOHk3Nk9JQkpkb1ZRMUZ3WDRCUlVGNEZYNjJOZmxQeEVvVzQvM3BtQk1Y?=
 =?utf-8?B?NXp0OFkrdTZXQXM1S0pKY2dzSjFpaE10MmJUbGRvU0FDZTV0L3lHdTNMVDNH?=
 =?utf-8?B?L1pRZXhBVEEzR1NwT0wvUFhyUTFqckx2L2IzMEsybStZR2dlMXh5UVZzOS9Q?=
 =?utf-8?B?SFBNOGVXZGtGWTcrWlhMTml4dDZ5VmFQaXBDTVhReHRzOFFBdEIvZWVtNUgv?=
 =?utf-8?B?d1lHTVV3TWF4TFpNdjFDYWlIY2hZcjVyaUlhdEN1NTRTNkNhS29VNnJDTWpp?=
 =?utf-8?Q?4d4DUtz8pCpwFMaVH3?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6806.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12874ec0-4f3b-47c4-8ae7-08df5c21fb24
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 09:41:52.6628 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VmWicb6BaI6/NDQdaMgQslegzIggs/4gbIznwUuvK5NcFfMNARdPJvt4R57YvWJklVARH7DJF6UEp/5gA1amTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7765
Received-SPF: pass client-ip=52.101.52.66; envelope-from=parav@nvidia.com;
 helo=BL2PR02CU003.outbound.protection.outlook.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgS2VpaWNoaSwNCg0KPiBGcm9tOiBLZWlpY2hpIFdhdGFuYWJlIDxrZWlpY2hpd0Bnb29nbGUu
Y29tPg0KPiBTZW50OiAwOSBEZWNlbWJlciAyMDI2IDEwOjE1IFBNDQo+IA0KPiBIaSBldmVyeW9u
ZSwNCj4gDQo+IFdlIGFyZSBhbm5vdW5jaW5nIGxlYW4tdmlydGlvIFsxXSwgYW4gb3Blbi1zb3Vy
Y2UsIGV4ZWN1dGFibGUgTGVhbiA0DQo+IHNwZWNpZmljYXRpb24gb2YgT0FTSVMgVklSVElPIDEu
NCBDUzAxLiBJdCBjdXJyZW50bHkgY292ZXJzDQo+IFNwbGl0L1BhY2tlZCB2aXJ0cXVldWVzLCBN
b2Rlcm4gUENJL01NSU8gdHJhbnNwb3J0cywgYW5kDQo+IENvbnNvbGUvRW50cm9weSBkZXZpY2Vz
LCBhbmQgd2UgcGxhbiB0byBleHBhbmQgY292ZXJhZ2UgZ29pbmcgZm9yd2FyZC4NCj4gV2UgYWxz
byBwdWJsaXNoIGEgc2lkZS1ieS1zaWRlIEhUTUwgdmlld2VyIFsyXSBtYXBwaW5nIHRoZSBPQVNJ
UyB0ZXh0DQo+IHRvIExlYW4gKG5vIExlYW4gaW5zdGFsbGF0aW9uIHJlcXVpcmVkKToNCj4gDQo+
IFJlcG86ICAgaHR0cHM6Ly9naXRodWIuY29tL2dvb2dsZS9sZWFuLXZpcnRpbw0KPiBWaWV3ZXI6
IGh0dHBzOi8vZ29vZ2xlLmdpdGh1Yi5pby9sZWFuLXZpcnRpby8NCj4gDQo+IFdlIHNlZSB0aHJl
ZSBtYWluIGJlbmVmaXRzIHRvIHRoaXMgYXBwcm9hY2g6DQo+IA0KPiAxLiBJbXByb3Zpbmcgc3Bl
YyBjbGFyaXR5IGFuZCBjb3JyZWN0bmVzcyB0aHJvdWdoIGZvcm1hbGl6YXRpb24NCj4gICAgRm9y
bWFsaXppbmcgdGhlIE9BU0lTIHRleHQgaW4gTGVhbiBzdXJmYWNlZCAyNiBhbWJpZ3VpdGllcywN
Cj4gICAgb21pc3Npb25zLCBhbmQgc3BlYyBidWdzIFszXSAtLSBmb3IgZXhhbXBsZSwgYSBtaXNz
aW5nIHJlYWQgYmFycmllcg0KPiAgICBpbiB0aGUgU3BsaXQgdXNlZC1yaW5nIGNvbnN1bWVyIHBz
ZXVkb2NvZGUgKMKnMi43LjguMyAvIMKnMi43LjE0KS4gV2UNCj4gICAgYXJlIGhhcHB5IHRvIGRp
c2N1c3MgdGhlbSBoZXJlIGFuZCBhbHNvIHBsYW4gdG8gdXBzdHJlYW0NCj4gICAgY2xhcmlmaWNh
dGlvbiBwcm9wb3NhbHMgdG8gdmlydGlvLWNvbW1lbnRALiBQcm92aW5nIHRoZW9yZW1zIGFuZA0K
PiAgICB3aXRuZXNzZXMgb3ZlciB0aGUgZm9ybWFsaXphdGlvbiBmdXJ0aGVyIHNob3dzIHRoYXQs
IGF0IHRoZSBzcGVjDQo+ICAgIGxldmVsLCB0aGUgcnVsZXMgYXJlIG11dHVhbGx5IGNvbnNpc3Rl
bnQgb25jZSB0aG9zZSBpc3N1ZXMgYXJlDQo+ICAgIHJlc29sdmVkLg0KPiANCj4gMi4gRm9ybWFs
IHZlcmlmaWNhdGlvbiBvZiBpbXBsZW1lbnRhdGlvbnMgKFdJUCkNCj4gICAgVXNpbmcgQWVuZWFz
IFs0XSB0byB0cmFuc2xhdGUgUnVzdCB0byBMZWFuIDQsIHdlIGFyZSB2ZXJpZnlpbmcgYm90aA0K
PiAgICBhIGd1ZXN0IGRyaXZlciAodmlydGlvLWRyaXZlcnMgWzVdKSBhbmQgYSBWTU0gKGNyb3N2
bSBbNl0pLiBCZXlvbmQNCj4gICAgc3BlYyBjb25mb3JtYW5jZSwgd2UgYWltIHRvIHByb3ZlIHNh
ZmV0eSB1bmRlciBhZHZlcnNhcmlhbCBwZWVyczoNCj4gICAgZS5nLiwgdGhhdCBhIFZNTSBzdGF5
cyBzYWZlIGFnYWluc3QgYSBtYWxpY2lvdXMgZ3Vlc3QgKHN1Y2ggYXMNCj4gICAgcGFuaWMtZnJl
ZWRvbSBhbmQgdGVybWluYXRpb24sIGRlcGVuZGluZyBvbiB0aGUgVk1NIGFuZCB2ZXJpZmllciks
DQo+ICAgIGFzIHdlbGwgYXMgZHJpdmVyIHNhZmV0eSB1bmRlciBhbiB1bnRydXN0ZWQgaG9zdC4N
Cj4gDQo+IDMuIFVzaW5nIHRoZSBzcGVjIGFzIGFuIGV4ZWN1dGFibGUgb3JhY2xlDQo+ICAgIEJl
Y2F1c2UgdGhlIExlYW4gc3BlYyBpcyBleGVjdXRhYmxlLCBpdCBjb21waWxlcyBpbnRvIGEgc3Rh
bmRhbG9uZQ0KPiAgICBvcmFjbGUgZm9yIGRpZmZlcmVudGlhbCB0ZXN0aW5nLiBUaGUgcmVwbyBp
bmNsdWRlcyBhIGxpZ2h0d2VpZ2h0IEM5OQ0KPiAgICB0cmFjZSByZWNvcmRlciBhbmQgb2ZmbGlu
ZSBhdWRpdG9yICh3aXRoIGEgUUVNVSB3YWxrdGhyb3VnaCBbN10sIGFuZA0KPiAgICBubyBMZWFu
IGxpbmthZ2UgaW4gdGhlIFZNTS9kZXZpY2UgdW5kZXIgdGVzdCkuIFdoaWxlIGV4aXN0aW5nDQo+
ICAgIGZ1enppbmcgbW9zdGx5IHRhcmdldHMgY3Jhc2hlcywgdGhpcyBhbHNvIGNhdGNoZXMgc3Vi
dGxlciBzcGVjDQo+ICAgIHZpb2xhdGlvbnMuIEl0IGNvbXBsZW1lbnRzIGZyYW1ld29ya3MgbGlr
ZSB2aXJ0aW8tdmlsbGFpbiBbOF07DQo+ICAgIHJ1bm5pbmcgaXRzIGluLXNjb3BlIHRlc3RzIGFn
YWluc3QgbGVhbi12aXJ0aW8gaGVscGVkIGNyb3NzLXZhbGlkYXRlDQo+ICAgIGJvdGggdGhlIHNw
ZWMgYW5kIGEgZmV3IGVkZ2UtY2FzZSB0ZXN0IGFzc3VtcHRpb25zLg0KPiANCj4gDQo+IFdlIGhh
dmUgYWxzbyBydW4gcHJlbGltaW5hcnkgdGVzdHMgYWdhaW5zdCBzZXZlcmFsIG9wZW4tc291cmNl
IFZNTXMgYW5kDQo+IGd1ZXN0IGRyaXZlcnMuIFdlIGhhdmUgc3RhcnRlZCByZXBvcnRpbmcgdGhl
IGlzc3VlcyB3ZSBmb3VuZCBhbmQgd2lsbA0KPiBjb250aW51ZSByZXBvcnRpbmcgdGhlIHJlc3Qg
dG8gZWFjaCBwcm9qZWN0IGFzIHdlIGdvLg0KPiANCj4gRmVlZGJhY2sgaXMgdmVyeSB3ZWxjb21l
IQ0KPiANCkluZGVlZCwgYW4gaW50ZXJlc3RpbmcgcHJvamVjdCBmb3IgdXMgdG9vLg0KVGhlIG1h
aW4gcGFydCBtaXNzaW5nIGlzIGRldmljZSB0eXBlIHNwZWNpZmljYXRpb24gdmFsaWRhdGlvbiwg
c3VjaCBhcyBmb3IgdmlydGlvIG5ldCwgYmxrLCBjb25zb2xlLg0KQW55IHBsYW5zIHRvIGV4dGVu
ZCB0aGUgcHJvamVjdCBmb3IgdGhvc2UgZXh0ZW5zaW9ucz8NCldvdWxkIGl0IGJlIG9mIHlvdXIg
aW50ZXJlc3QgdG8gYWNjZXB0IGNvbnRyaWJ1dGlvbnMgb2Ygc3VjaCBleHRlbnNpb24/DQoNCj4g
QmVzdCByZWdhcmRzLA0KPiBLZWlpY2hpIFdhdGFuYWJlIGFuZCBKb2UgSGF0dG9yaQ0KPiANCj4g
WzFdIGh0dHBzOi8vZ2l0aHViLmNvbS9nb29nbGUvbGVhbi12aXJ0aW8NCj4gWzJdIGh0dHBzOi8v
Z29vZ2xlLmdpdGh1Yi5pby9sZWFuLXZpcnRpby8NCj4gWzNdIGh0dHBzOi8vZ29vZ2xlLmdpdGh1
Yi5pby9sZWFuLXZpcnRpby8/dmlldz1hbWJzDQo+IFs0XSBodHRwczovL2dpdGh1Yi5jb20vQWVu
ZWFzVmVyaWYvYWVuZWFzDQo+IFs1XSBodHRwczovL2dpdGh1Yi5jb20vcmNvcmUtb3MvdmlydGlv
LWRyaXZlcnMNCj4gWzZdIGh0dHBzOi8vZ2l0aHViLmNvbS9nb29nbGUvY3Jvc3ZtDQo+IFs3XSBo
dHRwczovL2dpdGh1Yi5jb20vZ29vZ2xlL2xlYW4tdmlydGlvL2Jsb2IvbWFpbi9jb25mb3JtYW5j
ZS9hdWRpdG9yL1FFTVVfR1VJREUubWQNCj4gWzhdIGh0dHBzOi8vZ2l0aHViLmNvbS93ZWx0bGlu
Zy92aXJ0aW8tdmlsbGFpbg0KDQo=

