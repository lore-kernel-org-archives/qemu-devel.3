Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25ABC606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hCqYv3fk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2ag-0000ZJ-I3; Tue, 08 Dec 2026 16:19:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xb2af-0000Yg-9P; Tue, 08 Dec 2026 16:19:13 -0500
Received: from mgamail.intel.com ([192.198.163.4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xb2ac-0002Ic-B6; Tue, 08 Dec 2026 16:19:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796764750; x=1828300750;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rVfQIMFm/4xU1KEQRkfpMhKQV00RgvmjfqrjQ7Su3nU=;
 b=hCqYv3fkVk3kkqWxRiEZdhhPR1NDosVsdHJsCWJ2GAKNgYolpDkbrNLk
 S3U5hQS9IGB2Myf8xoWydAHXHc+kpv7Y8t/ZDuB05KhtpONQ8CVqMlif+
 +BekgWII3ub4kAtDzZiYAJr80zZ536Xiks9N3FoP30TcL+EqlR4buSNN5
 nBVIZ4SjaiWm5v9ri7QxylQY4xxVoSJhvp9DIlvd/c8R46F1O6wXBv/SP
 Lejt+TNDH4mNXo6k1V5mNmNXCRQIf7vxTLYG9Y2iySQ3192PJ02I6/1Fe
 M6CP40Xb44TlBeL08awfLupnxL6A65wBW2jtf8pkJ3u5PlYQiDIT+SNwJ w==;
X-CSE-ConnectionGUID: 7Wh9gFejSzSuJ+ut0pfhDQ==
X-CSE-MsgGUID: wR5M+YZ2S2mGs2/OxnVamA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="477066"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="477066"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 13:19:07 -0800
X-CSE-ConnectionGUID: XANsIWYFR7mBA/zgKdpWsg==
X-CSE-MsgGUID: X/ple50iQ02/fABLwgWXxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15124705"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 13:19:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:19:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:19:06 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:19:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N40iiq/uVtN60UGeV1rRyFpEbCI+Ya9Huzpe5MffNr1uMTMeNH6ZDPy3q4Tv5lAYIShcVclomFOvJBephguhbiiuEsGzCEZpzIlYYukXya3y/DpVXitW0yCt63ay0KPwkNQsh/isz1x9YR0ij5PVZyW7WXJZlQUGfI9a0nenwwhBq6c2EfQkS31KyvY0rWQaBZA+9WL/9r5I2qegkfiYT+ZPEb5dRzKKiynwuFdWf1H2kpsjXrJepOfFitIyWJiPnuLvdfypbzU/njW+BRoaVXps9ioyvY3P++Dvf3bMUKL4jX1KuRnHWYOcJLPyHrVtEAcBKabMV8vpUIE3k/uubA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rVfQIMFm/4xU1KEQRkfpMhKQV00RgvmjfqrjQ7Su3nU=;
 b=yI4eLKpnj/l4/7Ik/HVhOXb5UGIk1q5JGOzU6vAexMPUBQlztoqjkhen+Osqgqo+wAGLRXXwCZ3DYJgAb1giF/0ebm2UKdxC35n6khyhkvaxXxRBKTEZFrO3Y0Kz09pZIt+1sD9tqb3LbsSAK1MQbUZRErPOhOn1VSRCxn03CSdpeSZtSf0yN/pSfYHVDYK+wtwp93REV7rXiOhUK7NaDJdXUSSxreWuEsEr2x/q28Q4BlTjWD/sdTf3YI72C2FVbFHsbC1UsNtpiEi4pZn9exC7CLeOdKsIVYOjTajQWkCS/1lWGf26u5oJ5zvSyi6qCZx/Rgjm7uzjkGlbRS8hQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com (2603:10b6:a03:44f::9)
 by IA0PR11MB8353.namprd11.prod.outlook.com (2603:10b6:208:489::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 21:18:55 +0000
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4]) by SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 21:18:48 +0000
From: "Kim, Dongwon" <dongwon.kim@intel.com>
To: =?utf-8?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "junjie.cao@linux.dev" <junjie.cao@linux.dev>, "qemu-stable@nongnu.org"
 <qemu-stable@nongnu.org>
Subject: RE: [PATCH] usb-host: reset device state before updating endpoints
Thread-Topic: [PATCH] usb-host: reset device state before updating endpoints
Thread-Index: AQHdhoUasRhSZi71l0OZTH+ZJws/t7dSu7qAgADKEtCAAB/9gIAAAFog
Date: Tue, 8 Dec 2026 21:18:47 +0000
Message-ID: <SJ0PR11MB67171F06D7277EB6CF3D8961FA562@SJ0PR11MB6717.namprd11.prod.outlook.com>
References: <20261207192319.624602-1-dongwon.kim@intel.com>
 <0023996c-2427-47e0-aa76-5687e97fb1e0@oss.qualcomm.com>
 <SJ0PR11MB6717255F7AC949CFE312E7A8FA562@SJ0PR11MB6717.namprd11.prod.outlook.com>
 <f6f140bd-6d04-49aa-9193-824c02fcf88c@oss.qualcomm.com>
In-Reply-To: <f6f140bd-6d04-49aa-9193-824c02fcf88c@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6717:EE_|IA0PR11MB8353:EE_
x-ms-office365-filtering-correlation-id: 339b4fac-656a-42f6-7955-08df5570d947
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|38070700021|261021121427099003|56012099006|261102123227099003|10067099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003;
x-microsoft-antispam-message-info: 06M0572Ys10j+dzli97+Ch9GMkLuV3Bg8z0oBTSwmgiON1B/SRoD6+QwwaIWZlmC0164eBkOchrlhwXM51ytdhVv2jvUlvJJQqk8jGGn6Tj815ZPUlybFhHQXY2Uo77lzoUIS/xIkD4jNduViWIKs8XIcgWq6QBKyXwZmuXN6seh1YwrpwqVwn36yZxpZzEzYS2LJhPfg6nGDR07s4R3DOojK+nABC3MiOwzEv6R1M+EqHBu1/9aYQuyKJ08QRAY+sX/PrKMajrrr3RYDEMZLLjwAZIqYDNmNAdfjVG8yY7vQcuFIO85psS2f1Jfm4OhmyksvYUzogkSF9MYTNOAhxLt6hTjBNHKODA3TK5FDdnQKOBwXZC3vFBnBgidGNpHL08xf5TTXJQWyXLpKbnxatKDKytBp+JjzLsVrLwPcu2//bPZmCQC4/EqJcP19D1S0cbb8fCEBBhVBIWp9fbLqERnejWBLIRSMzB5XCDp/gq/NHfVQAUEadw9iI6r8T/EOCoUiLOKpPCDC/Yey3ADYqSsOFHw1srTkZ+iaBlR2e+SFru+0fBibcfpUfrrGiz+u5Pr/NA+yfEf5367ClS3jzUa0XvUQRwRpUyQQ7t0QOxRBBBk+WXnBTtPz0eBhT4n1U2yI8mw4Zlr8WCfmxlimuL9+s4/34vDUH0/Ae+Zv+8pS4H7wd5tZ3PW4HsKmPeU4rRPFBLG7DsNEEDicwre48B7sS94XRrpWdfM0+9aNsM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB6717.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(38070700021)(261021121427099003)(56012099006)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WXFaMThmeDh0MHRRekdhV1Era1lBQUVFY2JGOEdlUk54SmMydnluWDBkUjJ3?=
 =?utf-8?B?TGVIS2N0VTN0WTBocTdKUFBUb01DdzNLbVpyVkd0WmxWY3YyTytrWVE4d0tt?=
 =?utf-8?B?V1BETEZQVER1ZG9SS1VPMlRNam91YnhZeXg2QTBvNk9ETkRzeEZYaVk0M1BX?=
 =?utf-8?B?SDhJbnlaNWNVWEc1d0kwYVhkMUpEaGloVGdDYmdJa1hFdnBrcll6cUFob2tt?=
 =?utf-8?B?VU9SZUpYTEozUy9YUjlaMUdMOXNzM2MvQUVxUTBmTHE2SkFHUytYL1ltRjhB?=
 =?utf-8?B?M3Nqem1CY2dmUk51RENod0phbDVzTmVkME9aZWtYbHk1UHN2bFY0Q1RtZFdW?=
 =?utf-8?B?NzJsZ2RwZ2pxQzJFWU1QQk9tQndTc0cwM25iOG9COFVIUGQrWlZUd3FoV2tX?=
 =?utf-8?B?NW5YTXpzdVFaZmxrUzNCc1pCUHdhSXQ1R09GVFZPK3VWSVMyK3dORjViNlJl?=
 =?utf-8?B?Ukdta01SQzZXL0tuSzRwQnY3R2V5L1VsNFBySlFvSzZRSDVsQm9Eb0gzZldh?=
 =?utf-8?B?R3lpR3pEVHJRRHdPWUY5eU1KbFFvMXdsRUE3dnBYdTVhbWhHd3hVcDZ0U3hV?=
 =?utf-8?B?cVNEV0JRYU4zSTBHZEFRUDRZWk54YjhnUXJaQUpqaUxKakN4ZmRXbkUyaHpR?=
 =?utf-8?B?VTNNQ0ZSVVd3Rk1JbmRiLzZZZVF4SUhFQkI2M3lVY1RKUE5TclVScDg0Skgv?=
 =?utf-8?B?MG91NHpPMllFdFdMS3M3cEJGODRhWUEvc2JMcFZmMXRuVmdJUWJ1VnFkalU2?=
 =?utf-8?B?KzdCVlRXZ3FXMVgveUQxVHowVXJxWGZEdmIzNzREVWcrT3pUbmdRSjhpeWsv?=
 =?utf-8?B?amZ1RWQrdlQ5RDRBajFEYUYraVJoaXFNai8wZVRNWGJ3QS9nZDEyUU9PTS9q?=
 =?utf-8?B?MFJ4cVhxUTNxSythRVlrcVpqc05iL1paSVNhZGlMM25NL0ZFd0VabW9rNTFP?=
 =?utf-8?B?NWNVcmloUnVkUmNwRWNGR1RLeWltOWY5czlyTjR6clJxL3FOQVRZTWE3UWV6?=
 =?utf-8?B?TzN1dEtCM29RODQ4RTJGT1VoVUpYclFoRGVsMTc5bVdtNFR5YkRvbE0xVnIz?=
 =?utf-8?B?ekplMmdlZFV2Q0U5ZlZnN0xJUmJoMEI3cFVzcnpjWFcxNFd5OHI3c3NlNU03?=
 =?utf-8?B?d09wMzVLd2tkQW85OWNkaFZYdUREZXozSEk1a3d2RjF2YWVFUityM0xQZEdV?=
 =?utf-8?B?ZUVHMTdRRmI2SW82cWxwdWY1N0NLK1pqTHNuUXd2NkVIbWZWNlRXN3ZjUFp3?=
 =?utf-8?B?WEFCQUhuOG5pbVd5UUYyNnR1ZUxVNWhUV05VczNFYnoxM3RYazFENUF3Yy9n?=
 =?utf-8?B?NXlPNitBMFZkUmxqS2hVR3lWVDl6MHl3VW8xRWRmQTZwd2tMaUZFNjN2OHRi?=
 =?utf-8?B?ODgzdmY1SlNDTXhUeStaSkhnazdHZEVXZGFydkNRSkpsSi9OQWZiSDJUQmFB?=
 =?utf-8?B?aXVBQ3l0OUlKNFM4eDZJeWZNNm5HMzVtM0ZoS3Q1cFIrRzYyZWIyZmQyOGZY?=
 =?utf-8?B?cUJWWlhEV1JSSU9VUStWZXBxWXNsVHorbHY2dFd6RUZkNm1CVyt1RElBMXlh?=
 =?utf-8?B?VUR5SUtIYkl0THZpQ3UyRmdQVVRKSTB0cE5zRTkxMEF1UjFKbko0SlBkTUQz?=
 =?utf-8?B?SjBDSStqR2dNcm5qRno5NFVITGxmdlpjaCtTcG4yejBNUVVRK2xjTUdUeldU?=
 =?utf-8?B?b0oxcHJuMlFrdDFzbXlHMzNhWUV1RWkrTlJuaEN0N3VzWUtScnVlNkZWbits?=
 =?utf-8?B?MEtGaHU0My9aSVRrMzUxUVA0NXBSMDBlWi9FZUVZODFEVFEyWHAyY05vRVJj?=
 =?utf-8?B?em51SlViWmV6dFdPVGViVVNpT2VremZSMVVCT1hBblg1d1dDZnltZkNwTHZN?=
 =?utf-8?B?VmdZMlQ2ZXRPRmdLaVo0ZzFwMFhnd0F4bkQzaGFEczA0VEtUajBhVXhOaVFv?=
 =?utf-8?B?WHhNVVNYNC9uVU52eXVDckNtQ01QaCtQcDVXc1BXRzMySTBqSnpzL3NkTnRj?=
 =?utf-8?B?MEowZGt3MkVKNVJIdGI3V0tIZ3hMSUlMQXBDSFNiaUVyKzF3MHJoVHRwSDJa?=
 =?utf-8?B?S1BpdGtLd0R2dTBrbldTL1FHRVYxUGplR29FQ21CWUhnc0ZOSnRYSDFlMXds?=
 =?utf-8?B?clNIWTBtZHpETWRpRjl6STEyWDQwUGNja1Q4NUo3ZDc2M3dLOHBkTlJJZmZW?=
 =?utf-8?B?Y2pnR3c2SGsyT01uUERKVnBtc0svaFNFaTQzd3RBeFp4MzdkVkJwQ0JBSERi?=
 =?utf-8?B?dDFWbEdwMW5PMzQwNWlyNUt5TGhhZVVyZHQ4USthMlNRZGJVbytwWmpHWWpq?=
 =?utf-8?B?MjVKdzdZSEhnaUtOcGwwS2JIdXYrWXBpczRlbEZnc1lDUW53Z0ZRZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: G5WgXmm8D2+/rzvFc30GZENOkTVoI8ZiGgT6tLg6SVQCVyESUWgGRsBzUk+jkzv4O4DelNsL8MJsi71Cy4rCU6Wi5xU3VQAqdeHtNSRmbbmBo9xb+I3I+Vw3WGMkyMsRfsItEhA/8/0EQ7mBKl9Apxhs7OPSa8M5l3kTz8DFoGVUu6p+1sfDdAC03NkYIQmTqZ0U6P5h4BlKJBQRFEltIPYXQ4ZbYxBKF3A4O5AoWsdpSDKgOsaOCq2UnwZKWU9Ap3k7HMlqtpU4tVx5ROMNcVfRebDfCBVqnOdlRwqXDXDwy/cNuKF43N2DvhXhuWzUmMP3k3484J+4lXmrmHFFxA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6717.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 339b4fac-656a-42f6-7955-08df5570d947
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 21:18:47.9705 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nkLTrEb3UDwooQdMEIYYNLo9usT5aVBvIQorFb0Z3XdWvUfDeg+5W1jwTzu0sUbR6dptcaRqcYblT5HNvFkg5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8353
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.4; envelope-from=dongwon.kim@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIXSB1c2ItaG9zdDogcmVzZXQgZGV2aWNlIHN0YXRlIGJlZm9y
ZSB1cGRhdGluZyBlbmRwb2ludHMNCj4gDQo+IE9uIDgvMTIvMjYgMjA6MjYsIEtpbSwgRG9uZ3dv
biB3cm90ZToNCj4gPiBIaSwNCj4gPg0KPiA+PiBTdWJqZWN0OiBSZTogW1BBVENIXSB1c2ItaG9z
dDogcmVzZXQgZGV2aWNlIHN0YXRlIGJlZm9yZSB1cGRhdGluZw0KPiA+PiBlbmRwb2ludHMNCj4g
Pj4NCj4gPj4gT24gNy8xMi8yNiAyMDoyMywgZG9uZ3dvbi5raW1AaW50ZWwuY29tIHdyb3RlOg0K
PiA+Pj4gRnJvbTogRG9uZ3dvbiBLaW0gPGRvbmd3b24ua2ltQGludGVsLmNvbT4NCj4gPj4+DQo+
ID4+PiBBIHVzYi1ob3N0IGRldmljZSBjYW4gcmV0YWluIGl0cyBhbHRlcm5hdGUtc2V0dGluZyBz
dGF0ZSBhZnRlciBhDQo+ID4+PiBkZXZpY2UgaXMgdW5wbHVnZ2VkLiBXaGVuIGFub3RoZXIgZGV2
aWNlIGlzIG9wZW5lZCBvbiB0aGUgc2FtZQ0KPiA+Pj4gdXNiLWhvc3QgaW5zdGFuY2UsIGVuZHBv
aW50IHBhcnNpbmcgbWF5IHRoZW4gdXNlIHRoZSBzdGFsZSBzZXR0aW5nDQo+ID4+PiBhZ2FpbnN0
IHRoZSBuZXcgZGV2aWNlJ3MgZGVzY3JpcHRvcnMuDQo+ID4+Pg0KPiA+Pj4gUmVzZXQgdGhlIGRl
dmljZSBzdGF0ZSBiZWZvcmUgdXBkYXRpbmcgZW5kcG9pbnRzIG9uIG9wZW4uDQo+ID4+DQo+ID4+
IE1heWJlIGJyaWVmbHkgZXhwbGFpbiB3aHkgd2UgY2hvb3NlIHRvIHJlc2V0IG9uIG9wZW4gaW5z
dGVhZCBvZiBkZXRhY2g/DQo+ID4NCj4gPiBJIHRoaW5rIHJlc2V0IGNvdWxkIGJlIGRvbmUgaW4g
ZGV0YWNoIGFzIHdlbGwuIEFuZCBpdCB3b24ndCBjYXVzZSBhbnkNCj4gPiBmdW5jdGlvbmFsIGRp
ZmZlcmVuY2UuIEhvd2V2ZXIsIGhhdmluZyBpdCBpbiBvcGVuIG1ha2VzIG1vcmUgc2Vuc2UNCj4g
PiBiZWNhdXNlIGl0IGd1YXJhbnRlZXMgY2xlYW4gc3RhdGUgZnJvbSB0aGUgYmVnaW5uaW5nLiBE
byB5b3Ugc2VlIGFueQ0KPiA+IG90aGVyIHJlYXNvbiB0aGF0IEkgYW0gbWlzc2luZyBoZXJlIHRo
YXQgc2hvdWxkIGJlIGNhcHR1cmVkIGluIHRoZSBjb21taXQNCj4gbWVzc2FnZT8NCj4gDQo+IE5v
LiBSZXdvcmRlZCBhczoNCj4gDQo+ICAgIENsZWFyIHRoZSBzdGF0ZSBpbiB1c2JfaG9zdF9vcGVu
KCksIGJlZm9yZSB1c2JfaG9zdF9lcF91cGRhdGUoKS4NCj4gICAgT3BlbiByYXRoZXIgdGhhbiBk
ZXRhY2g6IGl0IGd1YXJhbnRlZXMgYSBjbGVhbiBzdGF0ZSBmcm9tIHRoZSBzdGFydC4NCj4gICAg
U2hhcmUgdGhlIGhlbHBlciB3aXRoIGludGVyZmFjZSBjbGFpbWluZyBzbyBib3RoIHBhdGhzIGNs
ZWFyIHRoZQ0KPiAgICBzYW1lIHN0YXRlLg0KPiANCj4gYW5kIHF1ZXVlZCwgdGhhbmtzIQ0KDQpH
cmVhdCEgVGhhbmsgeW91DQoNClJlZ2FyZHMsDQpEVw0KDQo+IA0KPiA+DQo+ID4+DQo+ID4+PiBT
aGFyZSB0aGUNCj4gPj4+IHJlc2V0IGhlbHBlciB3aXRoIGludGVyZmFjZSBjbGFpbWluZyBzbyBi
b3RoIHBhdGhzIGNsZWFyIHRoZSBzYW1lDQo+ID4+PiBzdGF0ZS4NCj4gPj4+DQo+ID4+PiBDYzog
cWVtdS1zdGFibGVAbm9uZ251Lm9yZw0KPiA+Pg0KPiA+PiBGaXhlczogMmIyMzI1ZmY2NDkxICgi
dXNlIGxpYnVzYiBmb3IgdXNiLWhvc3QiKQ0KPiA+Pg0KPiA+Pj4gUmVzb2x2ZXM6IGh0dHBzOi8v
Z2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL2lzc3Vlcy8zMTg5DQo+ID4+PiBTdWdnZXN0
ZWQtYnk6IEp1bmppZSBDYW8gPGp1bmppZS5jYW9AbGludXguZGV2Pg0KPiA+Pj4gU2lnbmVkLW9m
Zi1ieTogRG9uZ3dvbiBLaW0gPGRvbmd3b24ua2ltQGludGVsLmNvbT4NCj4gPj4+IC0tLQ0KPiA+
Pj4gICAgaHcvdXNiL2hvc3QtbGlidXNiLmMgfCAxOCArKysrKysrKysrKysrLS0tLS0NCj4gPj4+
ICAgIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQ0KPiA+
Pg0KPiA+PiBSZXZpZXdlZC1ieTogUGhpbGlwcGUgTWF0aGlldS1EYXVkw6kgPHBoaWxtZEBvc3Mu
cXVhbGNvbW0uY29tPg0KPiA+DQo+ID4gUmVnYXJkcywNCj4gPiBEVw0KDQo=

