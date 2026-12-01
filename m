Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7327A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSQYOR9T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUw0-0001r9-VL; Tue, 01 Dec 2026 15:58:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xYUvx-0001qt-PM
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:58:41 -0500
Received: from mgamail.intel.com ([192.198.163.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xYUvu-00012d-OC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:58:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796158719; x=1827694719;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=aw+PBRkqgiZZOT+yhMTkHLnIOhDW/fiKRsv3DmK5/zY=;
 b=BSQYOR9TA0pFASK0QIczmlpm7llbLicOfebQBLQEfHpa1gWGJKKuTMBZ
 iPrNzVSIOg9BhaD34dp7oXA7zFfoCX1BkAlBP4baZQEuyr66ZQxbxYOLJ
 RXpLGfA6FmkhRl4gjrW7RhbOasgHg4KyFLRxEP3diFi9mHA7u7DEXQgtn
 MAxFjb2SR7xIyvg5ktvZXqcQDPpHPOZwjEOAXkCWpXVub4hOBXniUnqtB
 N58fsjnn0sS42xLU1F6glVWtuGHJmmVIUvwIgjiIpPnjAZTBaBd6bA6lD
 GO0lPTWhoT6yYte6CTjk5Fx2NE5mvw/1CQxN6Pz1WdlB5mOyj1Q7d5je+ A==;
X-CSE-ConnectionGUID: rx0CFmZhQAaRuoVfsz+edw==
X-CSE-MsgGUID: exNQlH9XSUOIS3uyeqIYMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4962233"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4962233"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 12:58:33 -0800
X-CSE-ConnectionGUID: s/23ql2/Qtud5PkZfucxkg==
X-CSE-MsgGUID: Tsb2MSSmRzqATZlpMrr3vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="14962486"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 12:58:33 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 12:58:32 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 12:58:32 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 12:58:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gNEoIQ2r8K57ikKMluq9PoqJd+kbFjNrZbHu8txuN5e1FRvnGon2XD18M4ZTOfxUrlpC8Oe6Oj9rtBwdonMcgO25zJqDFYsAG0OCoEHEZyD40xDUpuQ3ryYOmmNsLjlj/4KftQ81UhzweQn2bQN3OWDM/Qu8722rFMGFhfhQ+YICm26Q6frJU3+OdfCrmmVa7VyX8usKPzg3/W8nx3vwNOczMXavBVmJjLw1nbRuSj4cH1NaZK0tvZ7nVOQl1Uzy8lYAuzgPAB/0KMPyoTV1Et6ZIxi7hSj0lcUTSvbXWCyTr/UephLjJkQTubraf4Tta+kn80w08X+d7mheJU5MkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aw+PBRkqgiZZOT+yhMTkHLnIOhDW/fiKRsv3DmK5/zY=;
 b=PeiehOvgAryHVh9Yo7L4377ibSVcwc5LU3OsD8fHEqMs4rT3fViA3ujkysyCh9lcMWdiDgYO+q59BBL8+dHLVMgSJWVC1Fcp3xrroO9JXNG5/zrg96+sYSFE4qt+4EK2ulTBrcFc+l5PUfNuDtDv+hTN4yFOm69epbu2REvVURroUW4qED48To9+sXbba55oHmwj9dsBWMq5kZMT5MSHjsIPEENy/NPU6XkdBeEnuCBX+WeMNc7zPhiCr0cELKebGogzeyKQuZzJHO5coIzMwZF7ZmtLQ4JtJWL/WzmAMTeG13tDcroZuTh++wWQsuzis9znkWMZZJMixhNme2l6JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com (2603:10b6:a03:44f::9)
 by SN7PR11MB6728.namprd11.prod.outlook.com (2603:10b6:806:264::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Tue, 1 Dec
 2026 20:58:25 +0000
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4]) by SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 20:58:25 +0000
From: "Kim, Dongwon" <dongwon.kim@intel.com>
To: Junjie Cao <junjie.cao@linux.dev>
CC: "liang1.yang@intel.com" <liang1.yang@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>, "thuth@redhat.com" <thuth@redhat.com>,
 "marcandre.lureau@redhat.com" <marcandre.lureau@redhat.com>
Subject: RE: [PATCH] hw/usb/host-libusb: Avoid assertion on invalid altsetting
Thread-Topic: [PATCH] hw/usb/host-libusb: Avoid assertion on invalid altsetting
Thread-Index: AQHdZp5k4tHeFL3RBUeKoumf4nHEerdI38OQ
Date: Tue, 1 Dec 2026 20:58:25 +0000
Message-ID: <SJ0PR11MB67175D4757B67BEDDEA66B31FA4D2@SJ0PR11MB6717.namprd11.prod.outlook.com>
References: <20260812092403.37511-1-dongwon.kim@intel.com>
 <20261028053717.525008-1-junjie.cao@linux.dev>
In-Reply-To: <20261028053717.525008-1-junjie.cao@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6717:EE_|SN7PR11MB6728:EE_
x-ms-office365-filtering-correlation-id: 1000da4e-f5b6-43ac-07ca-08df4fedd7da
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|38070700021|5023799004|56012099006|10067099003|11063799006|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|6133799003|18002099003|22082099003|4143699003|3023799007;
x-microsoft-antispam-message-info: 3FKYe22vgT7MDafBG/w/7Vq3QvvgAi5HhzWllxRTYSE8BDuJBSeXApMiLzI8X1gEuAoIRVYiLcosfDss5JNWzn49Gx7RDrvbtdZMpSU8e+OMmfBfGCfJ5MI5zcs1DrF+RU9W5N/dXqcW//NjcvGUdZxGeGgHpc1+3co1S4FwM4stuTKG+hsSYu96aVXiY86rmgrrzymfX1RPXtr/INwFSIuOWHiaVD/FT7+efklKNePvbLpyyae6RSq3cOwuAxx6Dk2l/9H5hF6UcdBH5RLx8Ej1/Kw1Cbl9dQkFHLVptXYq23bEf1AA0jHjJAsRwGwJdYYqQqCBQNNJB4DSG1l02Jm4rBUuVtf5lVaApBnEM9iw6IDeyAuHv0yiroRTQ3vMqyshPft7PYhbbTHoZIx2oofhMcUHveYB+f+sxeCgQPxvxujGCeCYeeErDvJXYSDDqvjHUqf4XvPRcp2hFCkSZn2c6+tGK6cARRmb+soY0RIy9BvWGM32leIIBmAJdGNmXj2NiYAPa3vF002aaQDZqq1IrBz7Z5rHheQimrgYFvItBsHnO6DYrg1N1VLPZVUS2VNJgotw858XJ9yovcI/WaW4QIY4WJ7cVRGdV4GkkKX7NbbGzdxHrLF/kDTI7KJVxDoWOSc/bh0RmAvWI2s4kn9KpgdGBHgf5W3VvyCgta2TypNtCSkpMwo7qomBRmrwPFgcJkHOpQOxElkjJ+NG4nXLQuhMJpAR2mPM+pE8lpk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB6717.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(38070700021)(5023799004)(56012099006)(10067099003)(11063799006)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SEt4M054cDRHSy9CTVRWVjhqNDdiMnE5YzlXdlZLdlVWcEloekhENVV0MWYy?=
 =?utf-8?B?NkVnaTlCY1VvTWdTVHd3U3d5bTZld2llemIyanV3TEJKdVVpaS9WcWFRQldT?=
 =?utf-8?B?T0R5ODlNQktseGJIZzlISVFrTWNTRzZ4L1JaeFdGZU92L3BaSTI5Q29aSWx0?=
 =?utf-8?B?R0puY3VjS2VYU3cwL3NvME15TGFybWpHWERYRTNWSCtBZjllUFZkVHlMZXlT?=
 =?utf-8?B?c3lYblVUbWlGb0E4NVZPZk45dEdMQ2FHOG5JYm0xd0V3bHRnakN2RDNldEdt?=
 =?utf-8?B?azZDZGJ2TjROS3FVT0tJNk1Jd1BrYTBOdGt5NXYzMldZWDFjRnNvUGtSVDRK?=
 =?utf-8?B?YkJLWGhxYTQ3VndtcXZXODlpMmhVbytIS08wb25Ybnp1aWRNQWxTaTAxOHZx?=
 =?utf-8?B?VlFaZHBGdTdGMzJvdW1mTThCWk1rR1RlQXhQekNrUFBSMVVOb0JPYU8vbVh3?=
 =?utf-8?B?WWJlMUZjL3ZsM0dTdjFkMDJyZjJFVS9RVnRmazNIOTQ5Y1M0Yi9PMXZuendB?=
 =?utf-8?B?dmRMTy9zdFJrdzU2bVd5L2VOSDQ4UlZydXJSTC9JbVhER212M3ZvSllaZ3B4?=
 =?utf-8?B?VzRwSjh0bGRQd1lpQjZsNGdYSENXR2tuMXB4cm4rL1hGYWNhbGRVd01uWGFQ?=
 =?utf-8?B?SExIb0pvMk1CcUtqekpyMXFBc1p2VkF5OGo0N3BBM1VjSXY0Ry9DUU45cVN2?=
 =?utf-8?B?WHg1MmJWbDVVWEN2OG9nNlZWSGxNbVRDWStiUkJOMnhjekZCSDBrQlFaenpV?=
 =?utf-8?B?TnZwVG1vcmdHQ2Z0a2NSZUlTL3pVOTkrbkxKZGhkNWpmRVBYNkZOWnVwRi8z?=
 =?utf-8?B?WXNGSVJGb2ozS24zNS9laGUva0hoNnhNSDM5MlJ4L2s3NnplTXBuWHpLWWlC?=
 =?utf-8?B?MFpLeFpGK3RGSGd6bWRqb3hCZzdRMEUzSDVmZEpOZ1VFT1pDS1czTk5pQ2lK?=
 =?utf-8?B?VVVrZzRUWDF6TjZBOHpoUWNyQUxsTStjODMzM1VSKzZaZlBUY3JpcEV0Ukw0?=
 =?utf-8?B?OFdwdW50UURVdFBENE1mZDNROTFZSDczM29rYzdsbURkcjZPLzVLREtEOXR3?=
 =?utf-8?B?Y3lKOGJEb3lSNXpVM3ZwVUJGVFNMT0R1YTJCOThoZnAvZGJNbnJoZS96S2tV?=
 =?utf-8?B?emFYOXRrSFJiOXNVVm55clloVzdmYzNQeFBoc1duQjRUbVY2dW1Ya0ZUcXl1?=
 =?utf-8?B?Zmc1eWd3cmhBUXl1SFJVQ3NRU0lhSEl3RnoySWplLzlISW5mUWVwc3lBbWFG?=
 =?utf-8?B?TytZK0VmR3hlR3BKK3dmSzVmeDhqOW5SR1hrUUZUTGZteXcrbXFkbkVmeGEy?=
 =?utf-8?B?OFFBL292V0JaMFNuMFR5T1F3U1g2RE9WUm5aWlhaZ01qa1cwZUd5OUtraGJN?=
 =?utf-8?B?NjlOdURkUWVrZ3QyS3ovNGcvYXRIVHN2TFh3d0dCaVpna0RhK3FNQWJMSnBI?=
 =?utf-8?B?eWw1UnBUeGR4UWJDV2JXdVVEbDhZZTJrNythR2syVXZzd29BMDNjY2VHdWZR?=
 =?utf-8?B?emlWdmlQek1UYVhwUkdHU0lzS1ByZ3YxNUEwWk52eEJET3Q4VC9lRG5NZ3RU?=
 =?utf-8?B?VmtaeU5VT3JMZGZsQjF1N3RycXltUEluZGM2YjRkYnpUVXBqSll1ckM0Qkl3?=
 =?utf-8?B?VlNLNVVyaDZNT1RwU1RpcDdMeEJ6NlJZQjZTVlhwaW1abWRhTVIxeW9DdDZ0?=
 =?utf-8?B?ZUFhdS9yT2R4d3BSTlFoVGpEc3VQbGFGV2tlNnppT2k1U0l4REJ3ZFJzTHlX?=
 =?utf-8?B?RzV5Sm1OcVNnQWZ3Qk1BYSs2SmZEZmN6MVYraVF6bmhhRmtodEtFK0IrU2Zy?=
 =?utf-8?B?cDM0cGZldk16T2tLdmFYRWtJWmxFUmp2a3FOTGhCWjRac3JMSDhkSWc0T0hJ?=
 =?utf-8?B?eStmMHgwT25qMTdZWVVMUjhKTVd3bGdlRmluVCswNmFNaVJFempucGdBbTcy?=
 =?utf-8?B?WUdST1d6cTNwZndvRUw0L3BPYnhnb3BUcDczdmcvL0l3MXZYUnlCVUgxQVd2?=
 =?utf-8?B?OHA5M2wzcnJzSGc5OHBnRG5lWXpxSXQ0VXV4OWRQVkxDZXdHVTd5UWhXZmxm?=
 =?utf-8?B?NEVHUitkc2pGS2hyT3pCWXhVQ0U4RUxCQ0I4LzBSZ3dKRVUxeWRadFk1Nmhi?=
 =?utf-8?B?WE5RK01aNS9KTEtqRTFKcFlESXdqb0M3OFg2elhMdkdPdVVJZDRHY3BHcWJG?=
 =?utf-8?B?WnhEREptNWNKN2UzSTluUC9rOGo3Rm5LZlF2Nm45eGY3di9hcVo2UWh2N3hV?=
 =?utf-8?B?THZpbWUydEVjSU9YR3JRbExjUXRFcms2QXJGbWJhQ1dzZHJQenJwRFBqN0FW?=
 =?utf-8?B?MEg3cVBtL0hwR2FvNm13aWM2TmZmbFVFbDhTU25wcWVHZ3R6YVB4UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CEHNoLp4H0bkC4OXg4NXhu9EpK4TDQ/jnV6m7/MobdwyWkfhMiptuKxGSY37veYrhZl2UMW50Bi2v7H5c2RuneMnyZgHN9zeY7HaY/LlsJWPoxg3WcC6kCYOZ4u83E8am7+x2UW7AV/YOQqoPIdT5mpIuj23K6YEKeJahDF8kv1XH6yFQH2tih1URfzAEUmxhgZucizW/YYqNPg1/3/vpUsVYGqJV2vzbmUZkXm9wW7JNruCYKlnGTkHswbA2OTqKhJYNekmzmL1Ok0utRb1Os1sYSPJQJiEHwsOxV2k4rB5t98cByc2HzZ5KUyO8llnDBbtqXWwjAgksR/JnboEcg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6717.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1000da4e-f5b6-43ac-07ca-08df4fedd7da
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 20:58:25.6462 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: no6aJDb4nIDMx4e3m+XvZVHrXBg02GRPZKYJuyKeW77LhuWGKrfpdKag1UCW1qHUwOTb9fOAibbOA2eS4y/h1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6728
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.12;
 envelope-from=dongwon.kim@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSnVuamllLA0KDQpUaGFua3MgZm9yIHRoZSBpbnB1dCwgSSB3aWxsIGNyZWF0ZSBWMiB3aXRo
IHdoYXQgeW91IHN1Z2dlc3RlZC4NCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBG
cm9tOiBKdW5qaWUgQ2FvIDxqdW5qaWUuY2FvQGxpbnV4LmRldj4NCj4gU2VudDogVHVlc2RheSwg
T2N0b2JlciAyNywgMjAyNiAxMDozNyBQTQ0KPiBUbzogS2ltLCBEb25nd29uIDxkb25nd29uLmtp
bUBpbnRlbC5jb20+DQo+IENjOiBsaWFuZzEueWFuZ0BpbnRlbC5jb207IHFlbXUtZGV2ZWxAbm9u
Z251Lm9yZzsgdGh1dGhAcmVkaGF0LmNvbTsNCj4gbWFyY2FuZHJlLmx1cmVhdUByZWRoYXQuY29t
OyBqdW5qaWUuY2FvQGxpbnV4LmRldg0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBody91c2IvaG9z
dC1saWJ1c2I6IEF2b2lkIGFzc2VydGlvbiBvbiBpbnZhbGlkIGFsdHNldHRpbmcNCj4gDQo+IE9u
IFdlZCwgMTIgQXVnIDIwMjYgMDI6MjQ6MDMgLTA3MDAsIGRvbmd3b24ua2ltQGludGVsLmNvbSB3
cm90ZToNCj4gPiBMb2cgd2FybmluZyBhbmQgc2tpcCB0aGUgaW50ZXJmYWNlIGluc3RlYWQgb2Yg
YXNzZXJ0aW5nIGluIHFlbXUNCj4gPiBob3N0LWxpYnVzYiB3aGVuIHRoZXJlIGlzIGludmFsaWQg
YWx0c2V0dGluZyBpbmRleCBkdXJpbmcgZmFzdCBVU0INCj4gPiBkZXZpY2UgaG90cGx1Zy91bnBs
dWcuDQo+IA0KPiBIaSBEb25nd29uLCBMaWFuZywNCj4gDQo+IFRoZSBvdXQtb2YtcmFuZ2UgYWx0
IGRvZXMgbm90IGNvbWUgZnJvbSBsaWJ1c2IuIEl0IGlzIFFFTVUncyBvd24NCj4gdWRldi0+YWx0
c2V0dGluZ1tdLCB3cml0dGVuIGJ5IHVzYl9ob3N0X3NldF9pbnRlcmZhY2UoKSB3aGVuIHRoZSBn
dWVzdA0KPiBzZWxlY3RzIGFuIGFsdGVybmF0ZSBzZXR0aW5nIGFuZCBvbmx5IGNsZWFyZWQgaW4N
Cj4gdXNiX2hvc3RfY2xhaW1faW50ZXJmYWNlcygpIG9uIFNFVF9DT05GSUdVUkFUSU9OLiB1c2Jf
aG9zdF9vcGVuKCkgcnVucw0KPiB1c2JfaG9zdF9lcF91cGRhdGUoKSBiZWZvcmUgZWl0aGVyIG9m
IHRob3NlLCBzbyB3aGVuIGEgZGlmZmVyZW50IGRldmljZQ0KPiBzaG93cyB1cCBvbiB0aGUgc2Ft
ZSB1c2ItaG9zdCBpbnN0YW5jZSwgdGhlIHZhbHVlcyBsZWZ0IGJlaGluZCBieSB0aGUNCj4gcHJl
dmlvdXMgZGV2aWNlIGFyZSBjaGVja2VkIGFnYWluc3QgdGhlIG5ldyBkZXZpY2UncyBkZXNjcmlw
dG9ycy4NCj4gDQo+IFJlcHJvZHVjZWQgb24gbWFzdGVyIHdpdGggLWRldmljZSB1c2ItaG9zdCxo
b3N0YnVzPTMsaG9zdHBvcnQ9NCBhbmQgYQ0KPiBEZWJpYW4gMTIgZ3Vlc3Qgb24gcWVtdS14aGNp
OiBhbiBBcmttaWNybyAxOGVjOjMzOTkgVVZDIGNhbWVyYSwgZ3Vlc3QNCj4gc2VsZWN0cyBpbnRl
cmZhY2UgMSBhbHQgMTEgdGhyb3VnaCB1c2JmcywgY2FtZXJhIHVucGx1Z2dlZCwgYSBKaWVsaQ0K
PiA0YzRhOjQxNTUgVUFDIGRldmljZSAoaW50ZXJmYWNlIDEgaGFzIHR3byBhbHRlcm5hdGUgc2V0
dGluZ3MpIHBsdWdnZWQgaW50byB0aGUNCj4gc2FtZSBwb3J0LiBRRU1VIGFib3J0cyBhdCBob3N0
LWxpYnVzYi5jOjkxMCB3aGlsZSBvcGVuaW5nIHRoZSBzZWNvbmQNCj4gZGV2aWNlLg0KPiANCj4g
U2tpcHBpbmcgdGhlIGludGVyZmFjZSBoaWRlcyB0aGUgYXNzZXJ0IGJ1dCBrZWVwcyB0aGUgc3Rh
bGUgdmFsdWUsIGFuZCBhIHN0YWxlDQo+IHZhbHVlIHRoYXQgaGFwcGVucyB0byBiZSBpbiByYW5n
ZSBpcyBub3QgY2F1Z2h0IGF0IGFsbDogaXQgcGlja3MgdGhlIGVuZHBvaW50cyBvZg0KPiB0aGUg
d3JvbmcgYWx0ZXJuYXRlIHNldHRpbmcuIENsZWFyaW5nIHVkZXYtPmFsdHNldHRpbmdbXSBpbiB1
c2JfaG9zdF9vcGVuKCkNCj4gYmVmb3JlIHVzYl9ob3N0X2VwX3VwZGF0ZSgpLCB0aGUgd2F5DQo+
IHVzYl9ob3N0X2NsYWltX2ludGVyZmFjZXMoKSBkb2VzLCByZW1vdmVzIHRoZSBjYXVzZS4gVGhl
IGd1ZXN0IGhhcyBub3QNCj4gc2VsZWN0ZWQgYW55dGhpbmcgb24gdGhlIG5ldyBkZXZpY2UgeWV0
LCBzbyB6ZXJvIGlzIHRoZSByaWdodCBjb250ZW50LCBhbmQgdGhlDQo+IGFycmF5IGlzIHdyaXR0
ZW4gYWdhaW4gb25seSBhZnRlcg0KPiBsaWJ1c2Jfc2V0X2ludGVyZmFjZV9hbHRfc2V0dGluZygp
IHN1Y2NlZWRzLCBzbyB0aGUgYXNzZXJ0IGNhbiBzdGF5Lg0KPiB1ZGV2LT5uaW50ZXJmYWNlcyBh
bmQgdWRldi0+Y29uZmlndXJhdGlvbiBnbyBzdGFsZSB0aGUgc2FtZSB3YXk7IG5vdGhpbmcNCj4g
aW4gdXNiLWhvc3QgcmVhZHMgdGhlbSwgYnV0IG1vdmluZyB0aGUgdGhyZWUgcmVzZXRzIGZyb20N
Cj4gdXNiX2hvc3RfY2xhaW1faW50ZXJmYWNlcygpIGludG8gYSBoZWxwZXIgY2FsbGVkIGZyb20g
Ym90aCBwbGFjZXMga2VlcHMgdGhlbQ0KPiB0b2dldGhlci4gV2l0aCB1ZGV2LT5hbHRzZXR0aW5n
W10gY2xlYXJlZCB0aGUgc2VxdWVuY2UgYWJvdmUgZW51bWVyYXRlcyB0aGUNCj4gc2Vjb25kIGRl
dmljZSwgc25kLXVzYi1hdWRpbyBhbmQgdXNiaGlkIGJpbmQgdG8gaXQgYW5kIGl0cyBvd24NCj4g
U0VUX0lOVEVSRkFDRSByb3VuZCB0cmlwcyBnbyB0aHJvdWdoLg0KPiANCj4gPiArICAgICAgICAg
ICAgICAgIHdhcm5fcmVwb3J0KCJ1c2ItaG9zdDogaWdub3Jpbmcgb3V0LW9mLWJvdW5kcyBhbHRz
ZXR0aW5nPSVkICINCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICJmb3IgaW50ZXJm
YWNlICVkIChpbmRleCAlZCkgb24gJXMgKGJ1cz0lMDNkLA0KPiBhZGRyPSUwM2QpIiwNCj4gPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFsdCwgaW50Zi0+YkludGVyZmFjZU51bWJlciwg
aSwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVkZXYtPnByb2R1Y3RfZGVzYywg
cy0+YnVzX251bSwgcy0+YWRkcik7DQo+IA0KPiB1c2JfaG9zdF9vcGVuKCkgZmlsbHMgdWRldi0+
cHJvZHVjdF9kZXNjIGFmdGVyIHVzYl9ob3N0X2VwX3VwZGF0ZSgpLCBzbw0KPiB0aGlzIG5hbWVz
IHRoZSBwcmV2aW91cyBkZXZpY2UuIFdpdGggdGhlIHBhdGNoIHJlYmFzZWQgb250byBtYXN0ZXIg
dGhlDQo+IHNlcXVlbmNlIGFib3ZlIHByaW50cw0KPiANCj4gICB1c2ItaG9zdDogaWdub3Jpbmcg
b3V0LW9mLWJvdW5kcyBhbHRzZXR0aW5nPTExIGZvciBpbnRlcmZhY2UgMSAoaW5kZXggMSkNCj4g
ICBvbiBVU0IyLjAgUEMgQ0FNRVJBIChidXM9MDAzLCBhZGRyPTAxNCkNCj4gDQo+IGZvciB0aGUg
YXVkaW8gZGV2aWNlLg0KPiANCj4gPiArICAgIC8qIExvZyBhbmQgc2tpcCBpZiBjb25maWd1cmF0
aW9uIGlzIE5VTEwgb3IgaGFzIG5vIGludGVyZmFjZXMgKi8NCj4gPiArICAgIGlmICghY29uZiB8
fCBjb25mLT5iTnVtSW50ZXJmYWNlcyA9PSAwKSB7DQo+IA0KPiBsaWJ1c2JfZ2V0X2FjdGl2ZV9j
b25maWdfZGVzY3JpcHRvcigpIHNldHMgKmNvbmZpZyB3aGVuZXZlciBpdCByZXR1cm5zIDAsDQo+
IHNvICFjb25mIGNhbm5vdCBoYXBwZW4sIGFuZCBiTnVtSW50ZXJmYWNlcyA9PSAwIGFscmVhZHkg
ZmFsbHMgdGhyb3VnaCB0aGUNCj4gbG9vcC4NCj4gDQo+IFRoZSBwYXRjaCBhbHNvIG5vIGxvbmdl
ciBhcHBsaWVzIG9uIG1hc3RlcjogZTFiN2Y1ZTJhNiAoInVzYi1ob3N0Og0KPiB2YWxpZGF0ZSBp
bnRlcmZhY2UgbnVtYmVyIGJlZm9yZSBpbmRleGluZyBhbHRzZXR0aW5nIikgY2hhbmdlZCB0aGUg
c2FtZQ0KPiBsb29wLCBhbmQgY29uZiBpcyBhIGdfYXV0b3B0ciB0aGVyZSBzaW5jZSAzMjI4OTRl
ZWQzLCBzbyB0aGUgZXhwbGljaXQNCj4gbGlidXNiX2ZyZWVfY29uZmlnX2Rlc2NyaXB0b3IoKSBp
biB0aGUgbmV3IGVhcmx5IHJldHVybiB3b3VsZCBiZSBhIGRvdWJsZQ0KPiBmcmVlLiBBIHYyIHNo
b3VsZCBjYXJyeQ0KPiBSZXNvbHZlczogaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9x
ZW11Ly0vaXNzdWVzLzMxODkgYW5kDQo+IENjOiBxZW11LXN0YWJsZUBub25nbnUub3JnLCB0aGUg
YXNzZXJ0IGlzIHJlYWNoYWJsZSBmcm9tIDkuMS4wIGFzIHJlcG9ydGVkDQo+IHRoZXJlLg0KPiAN
Cj4gVGhhbmtzLA0KPiBKdW5qaWUNCg0KRFcNCg==

