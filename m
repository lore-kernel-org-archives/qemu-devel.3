Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74256606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=hLFMF5cb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8sc-0001sq-Eh; Mon, 14 Dec 2026 11:26:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xd8sX-0001sH-6F
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:26:22 -0500
Received: from smarthost4.eviden.com ([80.78.11.85])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xd8sU-0007ZD-AE
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:26:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1797265578; x=1828801578;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=QQVYdT4iA7JT/yJp4Iynd3XUFUmWx7trpVAtOW19w2E=;
 b=hLFMF5cbw1qOFJrhGtEBVoFFT/m26Lnmpw9yHAYkYs1SBWVp9A/ZDg1W
 SC8yWoEigBSEUUkIiTdQU2UfvJ3iWGFZjxofF7q9VU9rSzYPZe7nCi58A
 erUhoLtWgS6LyAActQ6J/2CgeKPnzcPKMtYmdXIVxYxnV8oRzhRU/Uqrc
 GRpdH/4oFNHBCsZJpMDUUaHyAIBtFN722hpe8lT/bpQkJlrVddfVieIrX
 H/hJnlagMlrt0J195n/r1Sq9pnY7HCqYsEg3S2OxSC5DJ/PGkeifgLW8S
 aamSRQNDYudUxZh1XEkk0E+J3U2Edr96Mx8kR0KRS3EOfPBZNg70CBvN3 Q==;
X-CSE-ConnectionGUID: Ki/Mabt7Te20RXv0UIRksg==
X-CSE-MsgGUID: zLhgPGQfR9+exk4po2MHJg==
IronPort-SDR: 6b2018a5_tJtRbYBKoUCcpsxxRsZTNZDLx2ADNKgSuHcXjU74mPkDAnZ
 Kiuol+J98Jtd+ON3aGKES/6VeTlyb2NxwwJmXdQ==
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; d="scan'208";a="51464629"
X-MGA-submission: =?us-ascii?q?MDEj5rGFPjTPjXcj6JY9lfazYNUA0xxe5uAc62?=
 =?us-ascii?q?TPmiOif5b1CUGqPshfk2tocHvd1IsriVtjgOk4NM6Cz8ErbACE0uOjc6?=
 =?us-ascii?q?6IjsG6ZU2u5dawEu+ozvU9WqGGqTWpxZHrdCkZ4VE3BTz/tF457+unis?=
 =?us-ascii?q?FRIfZbpk47P33objuzhlIiSA=3D=3D?=
Received: from mail-northeuropeazon11011005.outbound.protection.outlook.com
 (HELO DU2PR03CU002.outbound.protection.outlook.com) ([52.101.65.5])
 by smarthost4.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 14 Dec 2026 17:26:13 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aXgZXFUzvuMN+OvTEONOiuIqY7Tq78rXuBryh6IKBaJLQxXg1OOmjN6t1JBLITcNfFXqeqWVxoi9ILxS8mHomFneJfQ/UtP+CIoNljebf2awfatVarAFMa5c7vgA0FDMloD0UgW4JX93iJqAuY/3kimocoGZTslqO5rmdZo5KZugtszX/zdXhj/aTO9bAP9etHuJr6QYozHJBJiZHvfnNnRHiRX5DXJC0UPKFTg5cysGnzSwjUFq+tbX3seE8W6O07q0CA6P3ImHdP10YbDUAvM9WxLDkZkReMkXcMsAS1uiuBB3uLghZlVk0Yt7XhLevCObiNqSFKTbDhvRrI7k1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QQVYdT4iA7JT/yJp4Iynd3XUFUmWx7trpVAtOW19w2E=;
 b=UYKhvqWr0+S7dJtRdCq9ijmG9s1PFEBQwEhQm2K1dxKWFdT4ymO/rGKV7uTk+5XV3rMT16OwJjFpDdf/zkP4NxFQevSLEFPCoTKS8a7MKMkEgTtZJTnGlRkSBMXKv5ztX3YFGEvGCSQC4fAxpMnq0aSUJybZJvxXl83Denn+sXN0//5mO8l6BfMyGX1+bzPA5I1TXZyPmCqFZt4KxAKxjOkH6FqQizwPI+HHgJ6Yfq2gVV7KXg+odJMyufTLKxUs17XEd/AYUdki0ROVMTjwwE17ex7jeydRGZ6TS/+ddkQEjLbReKWpxRIXuv/oW2qEB31XZZRKVbFd1QtyPvpZxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from PA4PR07MB7613.eurprd07.prod.outlook.com (2603:10a6:102:c0::19)
 by OSKPR07MB10495.eurprd07.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 16:26:08 +0000
Received: from PA4PR07MB7613.eurprd07.prod.outlook.com
 ([fe80::5df5:6816:4d46:4648]) by PA4PR07MB7613.eurprd07.prod.outlook.com
 ([fe80::5df5:6816:4d46:4648%7]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:26:08 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Yi Liu <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "zhenzhong.duan@intel.com" <zhenzhong.duan@intel.com>
Subject: Re: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Topic: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Index: AQHdiw+ug21SbRA7pUOcrhvjtHYG2LdbMwGAgADgrQCAAKXWgA==
Date: Mon, 14 Dec 2026 16:26:08 +0000
Message-ID: <a307c2c166224ad39f09f05b6205175cf4046345.camel@bull.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-2-yi.l.liu@intel.com>
 <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
 <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
In-Reply-To: <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: PA4PR07MB7613:EE_|OSKPR07MB10495:EE_
x-ms-publictraffictype: Email
client-request-id: 0575f6e7-4977-4bdf-be59-63593527d804
request-id: a9315e5d-c2c3-4d26-091b-08df59fef548
x-ms-office365-filtering-correlation-id: a9315e5d-c2c3-4d26-091b-08df59fef548
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003;
x-microsoft-antispam-message-info: KLshcdZdUJKze6LweLDqLgXCZv91VEnDppBGpx244INHyfz0I5oiMecfJvD5BAn17qmkRj1J9q2bWAfpVFA1/AV2jVXhxZ1kIMbtMXOGi4tEtV1IjCSIUcl8sXcVQ/RzzFtxDdpibET/VwJE/fYCzu1mtel+08QfBENym1M/eGgBb3ClsSBMfS6OHWbVEHRD8mEM6C0zuHQWOggIsdtZBC/i1Ccr4AtCQC+UdEZme2ZK6rSaApez4XdWKcKfJg+LqEiBFZIaDjaLdNknXx63xnOnbT13mcHUJHt/XS1slPYdBjBYY4c16EY34qr33FPmWQyRBz2hxD8bK8hemjroUAGRFTNoUnMxh0a6fqjt7Px1LlZO59ePxiusRKsEbBI6c21u4Y+4383+nI9Fb5WOLApPH39aukaVyKBsTc6QYksjHEJVUBmAfOmAM8xjQy7Po7+JQfjNKGB1Zsn8sgnDaeAS89ekDwCq3kFJ7jNxfdWXAZd/7GBcmYbpgfY8qRFKJw4R2fhQ6nPSEfzFD9YfYl2z3fUAJoHC5U4on3ixy0ZoPRuP9uRF7/9bDLP5S6pSo0WP57kYUOqR+93uiB52Nns+RcU6v+ONHfvaj88t4uOnjxkF1vLyHm6MaGqAlQJLfUJqyq8UXzutwSVCKOEc962IyhV7xawAC3cLGLhg8V1i/NG6qpFj4r3seEZOv9tpumW4dRlXB7q23staQf5nvQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OVErbEx5Z1RUL0hFWGtsMWJ2d3FvR29wNHVWNFlGcGxRNDZZQWU3MWVCZXRx?=
 =?utf-8?B?VDdVbG94RDNoOW1reVJNbHoxZFZSeHlyZUZTNjhBby8ydStNS0JXNVQ2ZG0x?=
 =?utf-8?B?SnkvMStXcFdOOWE2WmZCUENldWJDVVpmNmtSV0dEYVoxSFh1WVdKTUgrTFhi?=
 =?utf-8?B?ck9EVTMvVk14bERmM2JZNVNGOVZUMVdMaXlERkJoSEgyek1LREV0SC9sRTcv?=
 =?utf-8?B?NWEyejB2VHFiMGh0Tzd2UVNGenRpdnpiVDlGT0FmVEJtZE83S1pqV2F5QVk3?=
 =?utf-8?B?NnpFeEpxRGl4SEJSbnUxMHFscmlxTDhTVFY5U1ZGSHFBQWZLNk5jbkMzNWJr?=
 =?utf-8?B?dE1WV1RLUVhuQm1NaS8vZVA0ay9oVjVOUUlyMXBZZGI1UUxtWjBTYlozTkFi?=
 =?utf-8?B?dVNMNlA1MDl5WjFJaHpmUy8wc2M0UU9FR25yaWdLeGwrL0RkUm52WmdYa3RZ?=
 =?utf-8?B?RW1hUGRGd0ZZb0kwZG9haXdJMEZoc2QrUkRrUHR4d1JVZXVnOEE4YVdxamhQ?=
 =?utf-8?B?M01vbkJJNitlRnUzQ0RtUGRheHFBNUJPV0x5MnQ4MnZXTmwwek4vbTMrbTkv?=
 =?utf-8?B?UzN4RVlFNWE2SGo3TnJZc011cXJGalE1N1hTSGRJNGhqRXl3R0FhQjBmM2Mv?=
 =?utf-8?B?cmFsRWxXdHFjMkUrS2tKeHVROHZoZ2lud3BvVHRMdEU1T1ZPQVZpeDFvaFMr?=
 =?utf-8?B?aW1rUDlwZEJuZkg0MmdjWVNxb0F3RHQ5eFpLUnF4ZG1MUjZZQ1NnTGNtREtB?=
 =?utf-8?B?QkliNjNjVVN1WnV6TjVRK3p3RldiSVBWc05ORW9PZm80dDE2Wk1hY0RmWDJs?=
 =?utf-8?B?cEVxVnNlT2xPS1pETFB1bFh1USttRExSb3BaeElRRXB1Njk0ZXV6aHduSDRv?=
 =?utf-8?B?ZVBhQmFEUS8rd2g2eDd2YUZHMFZqMk52S0cyRVNpS09TK1pEZ1Y2SGFaVy9Y?=
 =?utf-8?B?V21DYVlWSjFYcUcyV0I1S2hHYVdCNmZvR0ZIOC9wMm1hTnl4c3ZSdlBHY25u?=
 =?utf-8?B?SjNOMEg3eHordVZoaHM2b2UvRXhWdWtCVU1pVlc4S2Q2ejA1WkEzMUtudkRz?=
 =?utf-8?B?R2RvSU1Bc1dtTDJaWHNhS2w3d3ZwSVpzTUhNRE1XdmZLbk1XbnY2WTZXMERU?=
 =?utf-8?B?WHhoNkJDQ0pJVUl2VTU1Y2Z5UlM2cFFQcG9zd1czRXhpb1F5aVVNMXI3Sk1v?=
 =?utf-8?B?QlpVMUIwdDdBVWU1SEU4WmxDQkt6NWdkcklSaFdwcVVFa2dhUmRqOVhJNzRi?=
 =?utf-8?B?dDYrMlQ1Sml6V0FHU0hqSE0zdFlsdDBJbzlZa1pDUTloQm9jaThCMC9xQjNw?=
 =?utf-8?B?WUVQaGRVbVpFKzIyZEFnODF4MmNrK0RwMEZDYSsyUXZ3dHMwQWg1TUtWSnBM?=
 =?utf-8?B?NUxmc0JZdytSVzUzWmZCQXNCcDgrTTU0eVpDaCtYOFZuQ1R6d2NQeGhBblhw?=
 =?utf-8?B?d1QrWWxoTy9LRkszeGkzeFViNVJUeTdDd25xQ1FoQm05ZnMrY2hyRjhVTU5i?=
 =?utf-8?B?eXc5T3VPSm1xOGg5U2ZndVBUUDFOMktWWkxNVjNwN0dJUG9TUzdDMWhpcWc2?=
 =?utf-8?B?K1l5U3pSc25SKzBzWFV5UXJZVjNiZWZjNi9DMm1xekxqRm53Yy9xMlozdHMv?=
 =?utf-8?B?VnB2ZU5UeWRWU0tXdjFkN0hKbGRMd25zMmh2eis3R09YdmVvUVhkR0VRcFN2?=
 =?utf-8?B?UlhmVFF2dyt6b25DMi9NNXpaWGh0VU1VeWJLc0tNSEFXQnRuZG5hb2xmaS9W?=
 =?utf-8?B?ZmVQc3hrRHlTeWNaUzgwcUtJb1B3U1BrMFFkbnFNNkMybHZFVCtFREVLOWd3?=
 =?utf-8?B?T3dqUWVxT2VBYmozVHFYSkxuUzdRVkh3MUJJMi9wbXdMbnFWbCtmVG9oR3Z5?=
 =?utf-8?B?RHFqV2dOblV4YmxvbGdHT0ZEWnJ1ZXpiSDVyL1pibFJqRUlwM084eDRUU01r?=
 =?utf-8?B?S2dQUU9iL1I5bDlqM3VVbmgxajVXMWNIQ3krWDlMUmFBcDZqZWhHNXVKRWtP?=
 =?utf-8?B?ZEdXbllrRUJuc2RuWWxORUJPUit4V1JFQnd1OXYyR3NDWjA3cjlJZWtjMEJG?=
 =?utf-8?B?dHBOUHdtTWFFcm0zVk9HTG1URUpGSFdwbVZBMk54a2xPNkZ4TGJ5TUwvaTBP?=
 =?utf-8?B?UHVGNW9aeldvbFVlVlJqQXBvck1ReS9NNnBKY3lScTVpbURqb2VhOWVMUkt2?=
 =?utf-8?B?RDg5RHczajd4NWhwTzRqaU5ocWIybHZrWWhVN3h3ZzBJaEJISGZHVDVpTzZS?=
 =?utf-8?B?LzhXemQ0c1pQbzJtd0YwOFA4dERXMDZ5OGI3WHgyVDhVTmtjeGtYRUVRM2h1?=
 =?utf-8?B?bGxFM2hUejN1MFVuWlBzSmp1TVRNczB5YzNVMmQ3S01IRWEvU2hOZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <088D60CD0F20094C87A8F6E92CB82B58@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: b+6VsG228PNwpJpjMcMcgfoAccbcPCnkLMtNsEpEfik9e0puVCdj0WrqkJ2oWF7AMV1YB0//rwxBvxra7AKkkiOlMfAVszVKLqeYTYsLDi1L/Lwn2r1ZR5dk19vpri5M/aKGBs941zt/tqs9Ln4ivVQBbzpdn6nEtDDkRiNeMbuXJON9CujORleyB60EqwOvba1evDbtfWovhHAb5O8PCdz2ZSTAesQ6SRovQPS0/Fl7kUa+sWVPJo84tP4wA7g42e7gVkLozQUnl18a5bUfkOKNbC5pCINqnJRI+JdFRyPk4uzPw/bSEQ07uPsLBx9Ksje2Q9RUML83m0+7QcoC2A==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PA4PR07MB7613.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9315e5d-c2c3-4d26-091b-08df59fef548
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:26:08.1263 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GY61Q8NOMYFxkormQHaH8PWFyAe9+MukDF0p5qZF7zlRh+hUJ1xwM/43138w2uW45yPqcdyXftpq36FWa9dyEnU3g7vcHQ7bhkndqUMai2k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR07MB10495
Received-SPF: pass client-ip=80.78.11.85;
 envelope-from=clement.mathieu--drif@bull.com; helo=smarthost4.eviden.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bGd0bSwNCg0KUmV2aWV3ZWQtYnk6IENsZW1lbnQgTWF0aGlldS0tRHJpZiA8Y2xlbWVudC5tYXRo
aWV1LS1kcmlmQGJ1bGwuY29tPg0KDQpUaGFua3MNCg0KT24gTW9uLCAyMDI2LTEyLTE0IGF0IDE0
OjMyICswODAwLCBZaSBMaXUgd3JvdGU6DQo+IENhdXRpb246IEV4dGVybmFsIGVtYWlsLiBEbyBu
b3Qgb3BlbiBhdHRhY2htZW50cyBvciBjbGljayBsaW5rcywgdW5sZXNzIHRoaXMgZW1haWwgY29t
ZXMgZnJvbSBhIGtub3duIHNlbmRlciBhbmQgeW91IGtub3cgdGhlIGNvbnRlbnQgaXMgc2FmZS4N
Cj4gDQo+IA0KPiBIaSBDbGVtZW50LA0KPiANCj4gT24gMTIvMTQvMjYgMDE6MDgsIENsw6ltZW50
IE1BVEhJRVUtLURSSUYgd3JvdGU6DQo+IA0KPiANCj4gPiBXaHkgZG9uJ3Qgd2Ugc2V0IHRoZSBi
aXQgaW4gdnRkX2ZwdGVfcnN2ZF9sYXJnZVszXT8NCj4gPiBJcyB0aGVyZSBhIHJlYXNvbiBJIG1p
c3NlZD8NCj4gDQo+IA0KPiBHb29kIHF1ZXN0aW9uLiBTZXR0aW5nIHRoZSBiaXQgaW4gdnRkX2Zw
dGVfcnN2ZF9sYXJnZVszXSB3b3VsZCBpbmRlZWQgIA0KPiB3b3JrLiBTaW5jZSB3ZSBvbmx5IHJl
YWNoIHRoaXMgYnJhbmNoIHdoZW4gUFM9MSwgZm9sZGluZyBQUyBpbnRvICANCj4gdGhlIG1hc2sg
aXMgZnVuY3Rpb25hbGx5IGVxdWl2YWxlbnQgdG8gdGhpcyBwYXRjaCdzIGV4cGxpY2l0IGNoZWNr
Lg0KPiANCj4gSSBhY3R1YWxseSBjb25zaWRlcmVkIHRoYXQsIHNpbmNlIGl0IGZvbGxvd3MgdGhl
IHNhbWUgcGF0dGVybiBhcyAgDQo+IFNOUCBoYW5kbGluZyAoY29uZGl0aW9uYWxseSBjbGVhcmlu
Zy9zZXR0aW5nIGJpdHMgaW4gdGhlIHByZS1jb21wdXRlZCAgDQo+IG1hc2tzIGluIHZ0ZF9pbml0
KCkpLiBJIGRpZG4ndCBnbyB0aGF0IHdheSBtYWlubHkgZm9yIHJlYWRhYmlsaXR5OiAgDQo+IFZU
RF9GUFRFX0xQQUdFX0wzX1JTVkRfTUFTSyBpcyBtZWFudCB0byBleHByZXNzICJyZXNlcnZlZCBi
aXRzIGluIGEgIA0KPiB2YWxpZCAxLUdCeXRlIFBEUCBlbnRyeSIsIGFuZCBQUyBpcyB0aGUgdmVy
eSBiaXQgdGhhdCBkZWNpZGVzIHdoZXRoZXIgd2UgIA0KPiB0cmVhdCB0aGUgZW50cnkgYXMgbGFy
Z2UgcGFnZSBpbiB0aGUgZmlyc3QgcGxhY2UuIEZvbGRpbmcgaXQgaW50byB0aGF0ICANCj4gbWFz
ayBtYWtlcyBhIGNvbnRyb2wtZmxvdyBiaXQgaW5kaXN0aW5ndWlzaGFibGUgZnJvbSB0aGUgcmVh
bCByZXNlcnZlZCAgDQo+IGJpdHMuIFNvIEkgd2VudCB3aXRoIHRoZSBjdXJyZW50IHBhdGNoLg0K
PiANCj4gTm8gc3Ryb25nIHByZWZlcmVuY2UgdGhvdWdoLCBJJ20gaGFwcHkgdG8gc3dpdGNoIHRv
IHRoZSBtYXNrLWJhc2VkICANCj4gc3R5bGUgaW4gdjIgaWYgeW91L290aGVycyBmaW5kIGl0IG1v
cmUgY29uc2lzdGVudCB3aXRoIHRoZSBleGlzdGluZyAgDQo+IHBhdHRlcm4uDQo+IA0KPiBSZWdh
cmRzLCAgDQo+IFlpIExpdQ0KPiANCj4gDQo+IA0KPiA+IE9uIFN1biwgMjAyNi0xMi0xMyBhdCAw
NzozNiAtMDcwMCwgWWkgTGl1IHdyb3RlOg0KPiA+IA0KPiA+ID4gQ2F1dGlvbjogRXh0ZXJuYWwg
ZW1haWwuIERvIG5vdCBvcGVuIGF0dGFjaG1lbnRzIG9yIGNsaWNrIGxpbmtzLCB1bmxlc3MgdGhp
cyBlbWFpbCBjb21lcyBmcm9tIGEga25vd24gc2VuZGVyIGFuZCB5b3Uga25vdyB0aGUgY29udGVu
dCBpcyBzYWZlLg0KPiA+ID4gDQo+ID4gPiANCj4gPiA+IFBlciB0aGUgVlQtZCBzcGVjLCB0aGUg
UFMgYml0IG9mIGEgUERQLWxldmVsIEZpcnN0LVN0YWdlIChGUykgcGFnaW5nDQo+ID4gPiBlbnRy
eSBpcyBSZXNlcnZlZCAobXVzdCBiZSAwKSB3aGVuIHRoZSBpbXBsZW1lbnRhdGlvbiBkb2VzIG5v
dCBzdXBwb3J0DQo+ID4gPiBGaXJzdC1TdGFnZSAxLUdCeXRlIHBhZ2VzIChGUzFHUCkuDQo+ID4g
PiANCj4gPiA+IHMtPmZzMWdwIGFscmVhZHkgY29udHJvbHMgd2hldGhlciBWVERfQ0FQX0ZTMUdQ
IGlzIGFkdmVydGlzZWQgaW4gdGhlDQo+ID4gPiBjYXBhYmlsaXR5IHJlZ2lzdGVyLCBidXQgdnRk
X2ZzcHRlX25vbnplcm9fcnN2ZCgpIG5ldmVyIGNoZWNrZWQgaXQ6IGENCj4gPiA+IGd1ZXN0IGNv
dWxkIHNldCB0aGUgUFMgYml0IGF0IHRoZSBQRFAgbGV2ZWwgYW5kIHVzZSBhIDEtR0J5dGUgcGFn
ZQ0KPiA+ID4gZXZlbiB3aXRoIGZzMWdwPW9mZi4gVHJlYXQgdGhpcyBhcyBhIHJlc2VydmVkLWJp
dCB2aW9sYXRpb24uDQo+ID4gPiANCj4gPiA+IEZpeGVzOiBkOWQzMjQ3OGVkNDUgKCJpbnRlbF9p
b21tdTogSW50cm9kdWNlIGEgcHJvcGVydHkgdG8gY29udHJvbCBGUzFHUCBjYXAgYml0IHNldHRp
bmciKQ0KPiA+ID4gU2lnbmVkLW9mZi1ieTogWWkgTGl1IDxbW3lpLmwubGl1QGludGVsLmNvbV0o
bWFpbHRvOnlpLmwubGl1QGludGVsLmNvbSldKG1haWx0bzpbeWkubC5saXVAaW50ZWwuY29tXSht
YWlsdG86eWkubC5saXVAaW50ZWwuY29tKSk+DQo+ID4gPiAtLS0NCj4gPiA+IMKgIGh3L2kzODYv
aW50ZWxfaW9tbXUuYyB8IDkgKysrKysrKy0tDQo+ID4gPiDCoCAxIGZpbGUgY2hhbmdlZCwgNyBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiA+ID4gDQo+ID4gPiBkaWZmIC0tZ2l0IGEv
aHcvaTM4Ni9pbnRlbF9pb21tdS5jIGIvaHcvaTM4Ni9pbnRlbF9pb21tdS5jDQo+ID4gPiBpbmRl
eCAwMWJlZmFkOWE1Li5kZjJmZDZmZjBkIDEwMDY0NA0KPiA+ID4gLS0tIGEvaHcvaTM4Ni9pbnRl
bF9pb21tdS5jDQo+ID4gPiArKysgYi9ody9pMzg2L2ludGVsX2lvbW11LmMNCj4gPiA+IEBAIC0x
OTMzLDcgKzE5MzMsOCBAQCBzdGF0aWMgYm9vbCB2dGRfdHJ5X2VuYWJsZV9wdF9mYXN0X3BhdGgo
SW50ZWxJT01NVVN0YXRlICpzLA0KPiA+ID4gwqAgc3RhdGljIHVpbnQ2NF90IHZ0ZF9mcHRlX3Jz
dmRbVlREX0ZQVEVfUlNWRF9MRU5dOw0KPiA+ID4gwqAgc3RhdGljIHVpbnQ2NF90IHZ0ZF9mcHRl
X3JzdmRfbGFyZ2VbVlREX0ZQVEVfUlNWRF9MRU5dOw0KPiA+ID4gDQo+ID4gPiAtc3RhdGljIGJv
b2wgdnRkX2ZzcHRlX25vbnplcm9fcnN2ZCh1aW50NjRfdCBmc3B0ZSwgdWludDMyX3QgbGV2ZWwp
DQo+ID4gPiArc3RhdGljIGJvb2wgdnRkX2ZzcHRlX25vbnplcm9fcnN2ZChJbnRlbElPTU1VU3Rh
dGUgKnMsIHVpbnQ2NF90IGZzcHRlLA0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHVpbnQzMl90IGxldmVs
KQ0KPiA+ID4gwqAgew0KPiA+ID4gwqDCoMKgwqDCoCB1aW50NjRfdCByc3ZkX21hc2s7DQo+ID4g
PiANCj4gPiA+IEBAIC0xOTUwLDYgKzE5NTEsMTAgQEAgc3RhdGljIGJvb2wgdnRkX2ZzcHRlX25v
bnplcm9fcnN2ZCh1aW50NjRfdCBmc3B0ZSwgdWludDMyX3QgbGV2ZWwpDQo+ID4gPiANCj4gPiA+
IMKgwqDCoMKgwqAgaWYgKChsZXZlbCA9PSBWVERfUERfTEVWRUwgfHwgbGV2ZWwgPT0gVlREX1BE
UF9MRVZFTCkgJiYNCj4gPiA+IMKgwqDCoMKgwqDCoMKgwqDCoCAoZnNwdGUgJiBWVERfUFRfUEFH
RV9TSVpFX01BU0spKSB7DQo+ID4gPiArwqDCoMKgwqDCoMKgwqAgaWYgKGxldmVsID09IFZURF9Q
RFBfTEVWRUwgJiYgIXMtPmZzMWdwKSB7DQo+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBy
ZXR1cm4gdHJ1ZTsNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoCB9DQo+ID4gPiArDQo+ID4gPiDCoMKg
wqDCoMKgwqDCoMKgwqAgLyogbGFyZ2UgcGFnZSAqLw0KPiA+ID4gwqDCoMKgwqDCoMKgwqDCoMKg
IHJzdmRfbWFzayA9IHZ0ZF9mcHRlX3JzdmRfbGFyZ2VbbGV2ZWxdOw0KPiA+ID4gwqDCoMKgwqDC
oCB9IGVsc2Ugew0KPiA+ID4gQEAgLTIwNDcsNyArMjA1Miw3IEBAIHN0YXRpYyBpbnQgdnRkX2lv
dmFfdG9fZnNwdGUoSW50ZWxJT01NVVN0YXRlICpzLCBWVERDb250ZXh0RW50cnkgKmNlLA0KPiA+
ID4gwqDCoMKgwqDCoMKgwqDCoMKgIGlmIChpc193cml0ZSAmJiAhKGZzcHRlICYgVlREX0ZTX1JX
KSAmJiBpb21tdV9pZHggIT0gVlREX0lEWF9BVFMpIHsNCj4gPiA+IMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIHJldHVybiAtVlREX0ZSX1NNX1dSSVRFOw0KPiA+ID4gwqDCoMKgwqDCoMKgwqDC
oMKgIH0NCj4gPiA+IC3CoMKgwqDCoMKgwqDCoCBpZiAodnRkX2ZzcHRlX25vbnplcm9fcnN2ZChm
c3B0ZSwgKmZzcHRlX2xldmVsKSkgew0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgIGlmICh2dGRfZnNw
dGVfbm9uemVyb19yc3ZkKHMsIGZzcHRlLCAqZnNwdGVfbGV2ZWwpKSB7DQo+ID4gPiDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBlcnJvcl9yZXBvcnRfb25jZSgiJXM6IGRldGVjdGVkIGZzcHRl
IHJlc2VydmVkIG5vbi16ZXJvICINCj4gPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJpb3ZhPTB4JSIgUFJJeDY0ICIsIGxl
dmVsPTB4JSIgUFJJeDMyDQo+ID4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAiZnNwdGU9MHglIiBQUkl4NjQgIiwgcGFzaWQ9
MHglIiBQUklYMzIgIikiLA0KPiA+ID4gLS0NCj4gPiA+IDIuNDMuMA0KPiA+DQo+IA0KPiA=

