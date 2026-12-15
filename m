Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A98606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ilpG/Ubk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdNXI-0006ov-Ta; Tue, 15 Dec 2026 03:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xdNXG-0006kr-JH
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:05:22 -0500
Received: from mgamail.intel.com ([192.198.163.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xdNXA-0002aK-MR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:05:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797321917; x=1828857917;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Bj6TnbBihal5T+rVGBdi73Ng+qJC16yrpBnIXMuVzLc=;
 b=ilpG/Ubke08pxOd6sa97uIjCRo2mZYY+/ytATcGwWEkGJbOPrOJj/ymm
 41HeOQV9X9da0vyfX89dpNMK3DWNJetMHsbijEC+qwMiK6gcvNz9VLxmG
 PPVOaG+uFa09HZzeUgyUS3D/y8FwmWUDHcp08TV4AJui0gbzcrV7os8Z2
 IrU0f5N8VgKbGDqAb/sZqEQNXsWon/pbY9KbUJvzM5NJYdBxfBxqOJUEm
 KR1FB1nnjlPR87ISE4EQ1LHkOfi6GMfJzOZoDO5AHjxeIAQh4kheqxSV2
 9MTVErD5NbKYJeC2Bujpwj7wj2GF90fF4zltMhn+wGQNCo79C+CvdZl7h w==;
X-CSE-ConnectionGUID: 8GOFtsN5Qu68D3XYgPE84w==
X-CSE-MsgGUID: woV91w2BSQWQ7sSDyfS3qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6269110"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6269110"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:05:12 -0800
X-CSE-ConnectionGUID: 6qItwYhMQhS4HV7bkefPLQ==
X-CSE-MsgGUID: AYIa6McoT5elRg6au5vkHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17521885"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:05:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:05:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:05:11 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.68) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:05:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I+N19/X5eQPz3iJ90wpkHbIJ0yHRyIu19wTx/f0Q8qPxn4poPa5mMN5VWUrxFrKVJLAFN880EAg2N3L9mAQ3mnksgj9ODOiFv4XxRN95G4rIus6ISCU3sgKKgPOy/0TxJJakHzRQ5SZtbo/b93uS/Hkh5gOz4yECZfRxk/1l/punB2btN5Cce8/7sJoPOahQlAeiZNinAGubOFaj4BYlP3Twhsxp65pXrY9OrDq4rAYNmL6aFJSiBOA1WOVbkuxgzQWNkTwDjwaI12/WCt6ZwahnJibo6aHzOpdw0IHrsY388hA9g4Xnhtq8RofNZ7Vre1qGhstQKX2O0/RYHL2iPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bj6TnbBihal5T+rVGBdi73Ng+qJC16yrpBnIXMuVzLc=;
 b=Ixn1Q4v2oRtHBho3jpvHbToiSzwxSwbb+Vag6iYdSYlOcyWWVM99hDsNIVOVxhZduN2goDQzGVBG/JLXLCZf2+pcP+ZhmapgVJGyyOPjkvHmkD5+bbJTeg4uV7wJPjNbqZeiKuU5rpbcA5bLp9djU4v8fka07coumxJk2e9KftioxJBKNfGbNx107ZQHmNNsZSSLsN9xzfeinKBbqcGVZM9louzUWKhoFwnI80aoXUkmkr+7AKP8ll4Pnaa7V3FjaDzIfEzh64AdUb8+tv6Zi33hr/ax+pEAzZvDGrgK40P1okyG2ft837KJlRoQfkAyTGQ9T+2tTgHePUdzZI9wxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by SAWPR11MB9710.namprd11.prod.outlook.com (2603:10b6:806:4c8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:05:04 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 08:05:03 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: =?utf-8?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>,
 =?utf-8?B?4oCcV2lsbGlhbSBSb2NoZQ==?= <william.roche@oracle.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "david@redhat.com" <david@redhat.com>, "peterx@redhat.com"
 <peterx@redhat.com>, Eric Auger <eric.auger@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, =?utf-8?B?Q8OpZHJpYyBMZSBHb2F0ZXI=?=
 <clg@kaod.org>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: RE: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
Thread-Topic: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
 I/O
Thread-Index: AQHdiwaDrVuWD0fspEmXkAionAG+prddkvAQ
Date: Tue, 15 Dec 2026 08:05:03 +0000
Message-ID: <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
In-Reply-To: <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|SAWPR11MB9710:EE_
x-ms-office365-filtering-correlation-id: 1c4b1365-9557-4903-4f59-08df5a821fb8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|1800799024|366016|10067099003|6133799003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261009223027099003|261022115727099003|261022105027099003|261028144727099003|38070700021|4143699003|11063799006|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info: /Aj192b+4tI8onjUv8hQmeGxwLqVySuTaumGf2x0OEWTIovEEdXJSCLCZs1lwQhEuGOhmI0MPZyredC+OjjlgojOXGaXtWa7kHxITJCspALCD0uepvDyauY9jN2yv3LbodYowMuhQTCPH9OHcdOV+yq6B56H6Qj23EhEwdqfkHbYieXY63Q0Q4iRKRxSydhPZDxEHz+X95XNl39XnwHShs2bpowbQjb9E4PbHiIPxEEeUEHW27MUjLFGa1Y/hLNV+WJK0rRJE5cWWfmis2A9D9zsSfNSPKgEr/k+FGyDFwmRbRQHb4HplDY+tLNEFi0j5dpMwoFRdAFkOL2iTjCciCe3tYDf+ovPlZL/KoogwyviMK4ohL1Tv/rrWSSn+EMHhK26iWQjyZyVJTuXi2brUngfwwlCFsQn8YHFBsENpEgixNYMWu4SPaXZ4fphYkKCOnxNCvAyWNECubG8EUHVjURfb3TSyqgcQqLgKAHchnnM5Bq+avqsk0smcA7ueNz2R8mCqTRlAbNCkx90ZsTjxIWeIq58CDxkCvpRwCtPz3FFYrYLt04VbAeYIs62Vcweg/N53C8vG/O7Sqq8Ns8GBPmEBCPkQ84HSoiqBxotfRTHVgbm7UOh7yLFA7YNpBPqv9RqS1icFae5r1Snql9hcPY4r9OrTtUJO9U7qfl6m0E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(10067099003)(6133799003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022115727099003)(261022105027099003)(261028144727099003)(38070700021)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QjVFb0l3dU5wbm4ySlQzcFg4cUozNCt2eGZDWFQxZTJVdmZ0TjZQU1RlVlFJ?=
 =?utf-8?B?SFQwZ0Nnc0R4ZmN3MzhlL2VKOUYzZzlGeXd2dURIejZySVMxQ0FSZDRVN0cw?=
 =?utf-8?B?Q0ZvdzgrcllwWjJxM0Y5ajFFOFdiTVNrdWJWNHlwd0lsSXR6R1NQVmhJdW5H?=
 =?utf-8?B?WFZFa3lvWGIxUGIrdzRuRk5TZTg0ZmUxdDhkNWl2OE9UL0VzU3dDV0ZheSt4?=
 =?utf-8?B?K0k5alpTaFBaZkpGRDZ5NFBtTGJCbW9zV2ZESE9IcjczMlJ0RzlkakwxZlVa?=
 =?utf-8?B?eXV4L2lGY3JLbkk4dnFBVkpqQml2SmdTakZrV3Uwc2Vma2lFQWl0Vmc2YjdV?=
 =?utf-8?B?U2NWRjM1NWVrTGJBMmdDVkl5Y0JJc0FGRnVTWEtnRHVubzhJSjdhRnl5RVRK?=
 =?utf-8?B?WXdwUDNiQjV3YjBtMkFhZ1UwZU1TdEZ2SHp4OE5yRlc5L1lqRlFpc1R0Vllh?=
 =?utf-8?B?NGZFUjRPbjhJRUZSb25rL3VUZ2ZKclEwdngyZDY1ZWtGcEJmSVpCaHRONjBq?=
 =?utf-8?B?MmJSZ0hQYjFJUmtoRHBiVXVHa05sbnEySmVKSVRpTzRqSklLOXc2ZkdCcGts?=
 =?utf-8?B?TmdyTWF3L0ZHazlkVmxjWTdsQ2d1bDA5MThlWjhuTTZ6R0dVbCsvVmdyUm10?=
 =?utf-8?B?RkI0aTFhV0VQMm1yVmJFNlF5aTNtaCtHNThYaDdPOHhnRHBxMWF3NlZJaEFk?=
 =?utf-8?B?ZHI3UXFnL3hTSmtKTUJhM0dldXpMS0xJQ3hWSHRHdi9LcWhudGRhWXUwRnRx?=
 =?utf-8?B?VHUxNmZZV0lLcnhINDZFdFluNFk5bkxpTHR6bU11YVJ1QjAyZUVONWJsRjlD?=
 =?utf-8?B?clF4Q3Zrdk1ETndkZ05mbHdlYm0zY2ZkVUdXdEVTdys3ajM4eWV5b3hSSlRv?=
 =?utf-8?B?YmZKMjhiczViQk5pU2Q4amRtR21ra3BpOWZkdzJ4ZE5tbHBHWTNTUktKY0Q2?=
 =?utf-8?B?bXlwejVWUmRuYndGekIrbjVnWHhHTVMrUWI5SEkrNktneGZhRjJwN2dkK3F1?=
 =?utf-8?B?cXVPUDNKallxYnhwSDl5Yk1hK3R4NWFoeUtLSHdTN29DMlhVUVFCanFzMVNN?=
 =?utf-8?B?NnpPMTJpWjdUUFdETUkwdE5DNlpNb1V3RmthSW52QjhJd3NDQTlIazMvMmh4?=
 =?utf-8?B?anJjUlhXSFh1RGwxek16R3plUmx3K3NGTVhOOE0wZGYvSjlXMytaM0dVV25L?=
 =?utf-8?B?Sk41Z2hkSzVsNDg4RURvZVZZV0VMdHo3NWQ2UU1qcHN3eDFmNFhZWmM4cGhV?=
 =?utf-8?B?QmI0RWk5YXJhQmdSczBGV1lNQjhxTjlLOU5EMVpoTHZQU3FQSmdzOVI3Wklr?=
 =?utf-8?B?MFNFd0VSdFl2emdqTis2S3NwRFZ3Ym9taFVyRVBFdEEyL0JyYWlFU2Q5M2kw?=
 =?utf-8?B?SnhjdkM1N2FINFdUamc3UEVvZVRVc1MvWXJHTXVVY1dKb1h0QnU5QXorTmRS?=
 =?utf-8?B?RnlpbEtZaDhBaUxvTUN1c2h4WXZ4VUpXdXd1ZmdtNURxbWFIdWVLUmVTSkxC?=
 =?utf-8?B?eUNRdGZpZDFPOWFMOGU5UjM2a0xJbDlrdSttSWpFWHNsR01nZVRrNVJnbFZT?=
 =?utf-8?B?RVdUajY2bTdTbjVYVmU1QkIvcU0rZWkwTXU1SnJLa2drTElKSUt4bWozVVR0?=
 =?utf-8?B?b2xML3R0Zi9Kb0g3d0ZwbnNPNEZRN05ObUFKK2N3ZTVvSG54UVFxNmlPWXdE?=
 =?utf-8?B?VHNkbVE1Tk1Va0JkeTBhejFTMDlMZ0VSVEx4N2ZpRWRrUFcvUDhhU3RlbkJY?=
 =?utf-8?B?ZTdhRjlhOW9PQ3FzelRBYkRVSThlUU9Rb205SEpNdkNDby9pRysyaUczUEFk?=
 =?utf-8?B?M2JDNmtKK2tiN1ljWkJNSm1EZmhNTTFYWWxYWTVlVDR5c3ZPaVhyWlI3M2ZQ?=
 =?utf-8?B?NGJoWCttY0NDb0IxQ2x0L3BMWjBMbVVXRUY1MGpWajFPY0xIaWxRT1NNMVVm?=
 =?utf-8?B?YUdQQUJlVkpqL1VuWmZkMEdyenpiaVVDQjBaemdrSnV0ZUpxTWs1QjdkbzZk?=
 =?utf-8?B?eCttY1hkMzRjRk9jZ2U1ZnB1d294Y2hkaEFMenc3OEs0UVQ1ejBEY1pJOFZJ?=
 =?utf-8?B?SXNBMDQraTJmSHlQMUxRd0tXVnZTeW96dG5zMXE4c2dndzdxMFpqYWxFaXV2?=
 =?utf-8?B?aE1iRTNOWDNIUGRTcytWN3Q5WFd3T1J1Wm9BUU11Z3h1R0Nlc2tzTmdtNURp?=
 =?utf-8?B?LzZ2S2V2RnJVOFo3R2hTTU4rY25vNzVlbHV5SlJZK1FYRjk2NlN0Z0JROGsr?=
 =?utf-8?B?MzJDaUNsM0FXT0lnV0YyUWx1M01RakRTUHh2UW5US2dPNFNoaGpUMnkxWFVh?=
 =?utf-8?B?ekJpVHVXZGVzbzhzQmMrLzNoV1cvSTM2MXVqT0U3WE04bU9OUU03UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fpclVoNrTJBN4MTOAbbi2NZSwde7KS2lpLOxkPFM4qU7+ySb1amdAowxlrZWetaSC2r5yrJb4UCOM8ythVqRYtABWZCdv8DTjS4pdI19zxA2FjksHhuSgbY3wqKtRDacwxAk8i/xE3bI5MyLEj5KujMMABOnBWFRbKYbuN8yg+Y9F2zeZ34g0myxJFPvMVkEmve1aKYPkdcoCs5FEtj9RHI7mSeKx9ShCvtBB79hgDCfDOENv2sqVw5YmflFz1sHNt/B0oLHBhum1cHlSJzpjme2/tTecf2tVdkJTY4feYpGV25bZBQkz/PHcvM+JsqTTjpN2ApUxzydgTzV24rvzQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c4b1365-9557-4903-4f59-08df5a821fb8
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:05:03.4247 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wCfmlskMNj+QS0cofk3Dr7rq766gwc/GQV9tmRxpA8PS8cYsCY41dp8o929zjdeynrBSsef0s79Yo7TzYl9r9sq0yxXAslEQL4A/jqd4WLk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9710
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.12;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -59
X-Spam_score: -6.0
X-Spam_bar: ------
X-Spam_report: (-6.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IFBoaWxpcHBlIE1hdGhpZXUt
RGF1ZMOpIDxwaGlsbWRAb3NzLnF1YWxjb21tLmNvbT4NCj5TdWJqZWN0OiBSZTogW1JGQyAwLzFd
IFBvaXNvbmVkIG1lbW9yeSByZW1hcHBpbmcgbWF5IGNvcnJ1cHQgYW4gb3V0c3RhbmRpbmcNCj5J
L08NCj4NCj5IaSBXaWxsaWFtLA0KPg0KPk9uIDEyLzEyLzI2IDIyOjU4LCDDoldpbGxpYW0gUm9j
aGUgd3JvdGU6DQo+PiBGcm9tOiBXaWxsaWFtIFJvY2hlIDx3aWxsaWFtLnJvY2hlQG9yYWNsZS5j
b20+DQo+Pg0KPj4gSGVsbG8sDQo+Pg0KPj4gSSB0aGluayBJIGhhdmUgaWRlbnRpZmllZCBhIHBv
c3NpYmxlIGNvcnJ1cHRpb24gYnVnIG9uIHRoZSBWTSByZXNldA0KPj4gcGhhc2Ugd2hlbiB0aGUg
Vk0gaGFzIGEgcG9pc29uZWQgbWVtb3J5IHBhZ2UsIGFuZCBJIHdvdWxkIGxpa2UgdG8gaGF2ZQ0K
Pj4geW91ciBmZWVkYmFjayBhYm91dCBpdDoNCj4+DQo+PiBXaGVuIHRoZSBWTSBtZW1vcnkgaXMg
aW1wYWN0ZWQgYnkgYSBoYXJkd2FyZSBtZW1vcnkgZXJyb3IsIFFlbXUgdHJhY2tzDQo+PiB0aGUg
cG9pc29uIGxvY2F0aW9ucywgYW5kIGlzIGFibGUgdG8gcmVwbGFjZSB0aGVtIHdpdGggYSBjbGVh
biBtZW1vcnkNCj4+IHBhZ2Ugb24gIlZNIHJlc2V0Ii4gSW4gb3RoZXIgd29yZHMsIGlmIHRoZSBW
TSBpcyByZWJvb3RlZCwgdGhlDQo+PiBwb2lzb25lZCBsb2NhdGlvbnMgYXJlIHJlcGxhY2VkIHdp
dGggbmV3IHBhZ2VzLCBjYWxsaW5nDQo+PiBrdm1fdW5wb2lzb25fYWxsKCksIHNvIHRoYXQgdGhl
IFZNIGNhbiBydW4gd2l0aCBpdHMgZnVsbCBjYXBhY2l0eQ0KPj4gYWZ0ZXIgdGhlIHJlYm9vdC4N
Cj4+DQo+PiBUaGUgc2VxdWVuY2UgaXMgY3VycmVudGx5Og0KPj4gICBtYWluX2xvb3Bfc2hvdWxk
X2V4aXQoKQ0KPj4gICAgICBwYXVzZV9hbGxfdmNwdXMoKQ0KPj4gICAgICBxZW11X3N5c3RlbV9y
ZXNldChyZWFzb24pDQo+PiAgICAgICAgICBwY19tYWNoaW5lX3Jlc2V0KCkNCj4+ICAgICAgICAg
ICAgICBxZW11X2RldmljZXNfcmVzZXQocmVhc29uKQ0KPj4gICAgICAgICAgICAgICAgICBrdm1f
dW5wb2lzb25fYWxsKCkNCj4+ICAgICAgICAgICAgICAgICAgICAgIHFlbXVfcmFtX3JlbWFwKCkg
Zm9yIGVhY2ggcG9pc29uIGVudHJ5DQo+PiAJCQkJW0Rpc2NhcmRzL3JlcGxhY2VzIHRoZSBhZmZl
Y3RlZCBtZW1vcnldDQo+PiAgICAgICAgICAgICAgICAgIHJlc2V0dGFibGVfY29sZF9yZXNldF9m
bihzeXNidXMpDQo+PiAgICAgICAgICAgICAgICAgICAgICBkZXZpY2UtdHJlZSByZXNldCB0cmF2
ZXJzYWwNCj4+ICAgICAgICAgICAgICAgICAgICAgICAgICB2aXJ0aW9fcGNpX3Jlc2V0KCkNCj4+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdmlydGlvX2J1c19yZXNldCgpDQo+PiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2aXJ0aW9fcmVzZXQoKQ0KPj4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZpcnRpb19zZXRfc3RhdHVzKHZkZXYsIDApDQo+
PiAJCQkJCVtiYWNrZW5kIHN0b3BdDQo+Pg0KPj4gRm9yIHZob3N0LXNjc2ksIHRoYXQgYmFja2Vu
ZCBzdG9wIHBhdGggaXM6DQo+PiAgICB2aG9zdF9zY3NpX3NldF9zdGF0dXMoKQ0KPj4gICAgICAg
ICAgdmhvc3Rfc2NzaV9zdG9wKCkNCj4+ICAgICAgICAgICAgICB2aG9zdF9zY3NpX2NsZWFyX2Vu
ZHBvaW50KCkNCj4+ICAgICAgICAgICAgICAgICAgVkhPU1RfU0NTSV9DTEVBUl9FTkRQT0lOVCBp
b2N0bA0KPj4gCQkJW0tlcm5lbCBkaXNjb25uZWN0cyB0aGUgZW5kcG9pbnQNCj4+IAkJCSBhbmQg
ZHJhaW5zIG91dHN0YW5kaW5nIEkvT10NCj4+ICAgICAgICAgICAgICB2aG9zdF9zY3NpX2NvbW1v
bl9zdG9wKCkNCj4+ICAgICAgICAgICAgICAgICAgdmhvc3RfZGV2X3N0b3AoKQ0KPj4NCj4+IEZv
ciBrZXJuZWwgdmhvc3QtbmV0IGJhY2tlZCBieSBUQVAsIGl0IGlzOg0KPj4gICAgdmlydGlvX25l
dF9zZXRfc3RhdHVzKCkNCj4+ICAgICAgICAgIHZpcnRpb19uZXRfdmhvc3Rfc3RhdHVzKCkNCj4+
ICAgICAgICAgICAgICB2aG9zdF9uZXRfc3RvcCgpDQo+PiAgICAgICAgICAgICAgICAgIHZob3N0
X25ldF9zdG9wX29uZSgpIGZvciBlYWNoIHF1ZXVlIHBhaXINCj4+ICAgICAgICAgICAgICAgICAg
ICAgIHZob3N0X25ldF9zZXRfYmFja2VuZChmZCA9IC0xKSBmb3IgZWFjaCBxdWV1ZQ0KPj4gICAg
ICAgICAgICAgICAgICAgICAgICAgIFZIT1NUX05FVF9TRVRfQkFDS0VORCBpb2N0bA0KPj4gCQkJ
CVtLZXJuZWwgZGV0YWNoZXMgYW5kIHN5bmNocm9uaXplcw0KPj4gCQkJCSBiYWNrZW5kIEkvT10N
Cj4+ICAgICAgICAgICAgICAgICAgICAgIHZob3N0X2Rldl9zdG9wKCkNCj4+DQo+PiBBcyB3ZSBj
YW4gc2VlLCBRZW11IHN0YXJ0cyB0byBwYXVzZSBhbGwgdmNwdXMsIHNvIHRoYXQgdGhlIHN5c3Rl
bSBpcw0KPj4gInN1c3BlbmRlZCIgd2hpbGUgd2UgcmVwbGFjZSB0aGUgbWVtb3J5Lg0KPj4gQnV0
IFNvbWUgSU8gc3Vic3lzdGVtcyBjYW4gY29udGludWUgdG8gcGVyZm9ybSBJT3MgZXZlbiB3aGVu
IHRoZSB2Q1BVcw0KPj4gYXJlIHN1c3BlbmRlZC4NCj4+IFRoaXMgd291bGQgYmUgdGhlIGNhc2Ug
Zm9yIGV4YW1wbGUgd2l0aCB2aG9zdF9zY3NpIGFuZCB2aG9zdF9uZXQgb3INCj4+IFZGSU8uDQo+
Pg0KPj4gQnV0IHdlIGNhbiBub3RpY2UgYW4gb3JkZXJpbmcgaXNzdWU6IHRoZSBkZXZpY2VzIHJl
c2V0IGNhbGxiYWNrIGlzDQo+PiBleGVjdXRlZCBhdGVyIHRoZSBrdm1fdW5wb2lzb25fYWxsKCkg
Y2FsbC4NCj4NCj5JIGhhdmVuJ3QgbG9va2VkIGF0IHRoZSBwYXRjaCwgYnV0IHRoaXMgZGVzY3Jp
cHRpb24gcmVtaW5kZWQgbWUgYSBzaW1pbGFyDQo+aXNzdWUgRXJpYyBmaXhlZCB3cnQgcmVzZXQg
b3JkZXJpbmcgcnVsZXMgaW4gZ2VuZXJhbDoNCj5odHRwczovL2xvcmUua2VybmVsLm9yZy9xZW11
LWRldmVsLzIwMjUwMjE4MTgyNzM3Ljc2NzIyLTYtDQo+ZXJpYy5hdWdlckByZWRoYXQuY29tLw0K
PkNvbW1pdHRlZCBhcyBlMzllM2Y4YjhkZWEgKHdpdGggc3ltcHRvbXMgZGVzY3JpcHRpb24pLiBJ
dCBzZWVtcyBhIHJlbGF0ZWQNCj5wcmVjZWRlbnQuIFdpZGVuaW5nIENjIGxpc3QgdG8gZGV2ZWxv
cGVycyBpbnZvbHZlZCB3aXRoIEVyaWMgc2VyaWVzLg0KPg0KPj4gQSBwZW5kaW5nIElPIG9wZXJh
dGlvbiwgcmVmZXJlbmNpbmcgYSBtZW1vcnkgYXJlYSBjb3VsZCBzdGlsbCBiZQ0KPj4gcGVyZm9y
bWVkIGFmdGVyIHRoZSBwb2lzb25lZCBtZW1vcnkgaXMgZml4ZWQvcmVwbGFjZWQvcmVtYXBwZWQu
DQo+PiBTbyBpbWFnaW5lIHRoZSBjYXNlIHdoZXJlIHRoaXMgcGVuZGluZyBJTyB3b3VsZCB0YWtl
IGRhdGEgZnJvbSB0aGUNCj4+IHBvaXNvbmVkIHBhZ2UgbG9jYXRpb246DQo+PiAJLSBCZWZvcmUg
dGhlIHJlbWFwcGluZywgdGhpcyBJTyB3b3VsZCBmYWlsICh0aGUgZmFpbHVyZQ0KPj4gCSAgY29u
ZGl0aW9uIGRlcGVuZHMgb24gdGhlIGhhcmR3YXJlL3NvZnR3YXJlIHN0YWNrIHVzZWQpLA0KPj4g
CS0gYnV0IGFmdGVyIHRoZSByZW1hcHBpbmcsIHRoZSBJTyBjb3VsZCBiZSByZWFkaW5nIGRhdGEg
ZnJvbSB0aGUNCj4+IAkgIGNsZWFuIHBhZ2UgcmVwbGFjaW5nIHRoZSBwb2lzb25lZCBvbmUuDQo+
PiAJICBHZXR0aW5nIGl0cyBkYXRhIGZyb20gYSB2YWxpZCBibGFuayBwYWdlLA0KPj4gCSAgYW5k
IGxlYWRpbmcgdG8gYW4gSU8gY29ycnVwdGlvbiAhDQo+DQo+Tm90ZSB3aGlsZSBsb29raW5nIGF0
IFJBTUJsb2NrTm90aWZpZXIgKCJzeXN0ZW0vcmFtbGlzdC5oIiksIG5vIGNhbGxiYWNrDQo+Zm9y
IHJlbWFwIGV4aXN0IHNvIHdlIGNhbiBub3Qgbm90aWZ5IGl0Li4uIENhbiBpdCBiZSBhbiBpc3N1
ZSB3aXRoIFZGSU8NCj5JT01NVSBhZnRlciBhIHJlc2V0L3JlbWFwLCBDUFUgd291bGQgdXNlIGEg
bmV3IHBhZ2UgYnV0IERNQSBzdGlsbCBhY2Nlc3MNCj50aGUgcG9pc29uZWQgb25lPw0KDQpJIHRo
aW5rIHRoaXMgaXMgbm90IHdvcnNlLCBhdCBsZWFzdCB3ZSBkb24ndCBsZWFkIHRvIElPIGNvcnJ1
cHRpb24gd2l0aA0KVkZJTy4gQnV0IHllcywgd2UgZG8gc3RpY2sgd2l0aCB0aGUgcG9pc29uZWQg
cGFnZSBpbiBWRklPLg0KDQo+DQo+PiBOb3RlIHRoYXQgSSBoYXZlbid0IGJlZW4gYWJsZSB0byBj
cmVhdGUgYSB0ZXN0IGNhc2Ugc2hvd2luZyBhDQo+PiBjb3JydXB0aW9uIHdpdGggdGhpcyBwb3Nz
aWJsZSByYWNlIGNvbmRpdGlvbi4NCj4+DQo+Pg0KPj4gVGhlIHJlc2V0IGNhbGxiYWNrIG9mIGEg
ZGV2aWNlIHN0b3BzLCBkcmFpbnMgYW5kIHJlaW5pdGlhbGl6ZXMgdGhlDQo+PiBkZXZpY2UuDQo+
Pg0KPj4gU28gSSdtIHN1Z2dlc3RpbmcgdG8gZm9yY2UgYSBkcmFpbiBhbmQgZmx1c2ggb2YgdGhl
IGJsb2NrIEkvT3MgYmVmb3JlDQo+PiB0aGUgcGFnZSByZW1hcHBpbmcgb25seSBpbiB0aGUgY2Fz
ZSB3aGVyZSBhIHBvaXNvbmVkIHBhZ2UgbmVlZHMgdG8gYmUNCj4+IHJlcGxhY2VkLiBBbmQgdGhl
IHJlaW5pdGlhbGl6YXRpb24sIGxvYWRlciBhbmQgUk9NIHJlc3RvcmF0aW9uDQo+PiBjb250aW51
ZSB0byBiZSBwZXJmb3JtZWQgYWZ0ZXIgdGhlIG1lbW9yeSByZXBsYWNlbWVudC4NCg0Ka3ZtX3Vu
cG9pc29uX2FsbCgpIGlzIGNhbGxlZCBpbiAnaG9sZCcgcGhhc2UsIG5vdCBjbGVhciBpZiBpdCdz
IHBvc3NpYmxlDQp0byBtb3ZlIG91dHN0YW5kaW5nIERNQSBjYW5jZWxsaW5nIG9mIHRob3NlIGRl
dmljZXMgdG8gJ2VudGVyJyBwaGFzZSwNCmp1c3QgbGlrZSB3ZSBtb3ZpbmcgdklPTU1VIHJlc2V0
IHRvICdleGl0JyBwaGFzZS4gTm90IGFsbCBkZXZpY2VzIG5lZWQNCnRvIGJlIG1vdmVkLCBvbmx5
IHRob3NlIHdoaWNoIGNhbiBkbyBETUEgaW4gcGFyYWxsZWwgd2l0aCByZXNldC4NCg0KPj4NCj4+
IFRoZSBhdHRhY2hlZCBQYXRjaCBmb3JjZXMgYSB2bV9zdG9wIGJlZm9yZSB0aGUgbWVtb3J5IHJl
bWFwLCB0YWtlcw0KPj4gbm90ZSBvZiBpdCwgYW5kIGNhbGxzIHZtX3ByZXBhcmVfc3RhcnQoZmFs
c2UpIHRvIHRyaWdnZXIgdGhlIFZNDQo+PiBzdGF0ZS1jaGFuZ2UgYW5kIHByZXBhcmUgdGhlIFZN
IHRvIHJlc3VtZSB3aXRoIHJlc3VtZV9hbGxfdmNwdXMoKQ0KPj4gKG9ubHkgaWYgdm1fc3RvcCB3
YXMgdXNlZCkuDQo+Pg0KPj4gQ291bGQgeW91IHBsZWFzZSBsZXQgbWUga25vdyB3aGF0IHlvdSB0
aGluayBhYm91dCB0aGlzIHBvc3NpYmxlIHRpbnkNCj4+IHJhY2UgY29uZGl0aW9uIGFuZCBtb3Jl
IGltcG9ydGFubHkgaWYgbXkgZml4aW5nIGFwcHJvYWNoIGlzIGNvcnJlY3QgPw0KPj4NCj4+IElm
IG5vdCwgd291bGQgeW91IHN1Z2dlc3QgYW5vdGhlciB3YXkgdG8gcHJvdGVjdCBJL09zIGZyb20g
cG9pc29uZWQNCj4+IG1lbW9yeSByZXNldCBvbiByZWJvb3QgPw0KPj4NCj4+IFRoYW5rcyBpbiBh
ZHZhbmNlIGZvciB5b3VyIGZlZWRiYWNrLg0KPj4gV2lsbGlhbS4NCg==

