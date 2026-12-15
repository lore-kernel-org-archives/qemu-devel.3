Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB57606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPXMKST2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdL10-0001Zz-Qj; Tue, 15 Dec 2026 00:23:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xdL0y-0001Zl-NE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 00:23:52 -0500
Received: from mgamail.intel.com ([198.175.65.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xdL0w-00012j-8Z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 00:23:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797312231; x=1828848231;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6s49hC6nBXkl3kvdmhC6zn9NT8MNA6OiFE4XqO4+Bpw=;
 b=GPXMKST2voP5aCMwJJn29ueN+Dl0iFpVATzk/DyqDYWj8TI9xdCt1w34
 5p2e0Lxr+6nJBHmfA2K9HSAdr3rgIt2yi3UCXsv3/ju1Qr7OpG9FNDdub
 gO+AaeQr/YjQ18LlzT5cJLyyoR05ZnwXZtUu29zE3gr4rOGQ8+53Qi5/H
 /LVgw7Zw3It75NqTI510Ycfh/FpdyCj9BkVLB2wuO3csKk5roaY2BZB4Y
 lA0ya4WbIDGHNSLbH0BQM/jbYcpjG36mgpU0P6hAZp3yOYCbZKAJ+ggnA
 zJFw61MGwvm1/FOwTQfKMiYRkl6hCNTofd+NFsfTo/9pFE3SZCIUKSpI9 w==;
X-CSE-ConnectionGUID: CM2AQEDOSsyke7Pjqjkvdg==
X-CSE-MsgGUID: ldMxzu7RQNaj8SHp1XXa9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6379730"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6379730"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 21:23:47 -0800
X-CSE-ConnectionGUID: lCONmQiLTEOm+cYLUICLaQ==
X-CSE-MsgGUID: 3gyA7VDGTEuPibsTyyxMVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18513208"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 21:23:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 21:23:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 21:23:46 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.58) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 21:23:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gLkbnnl5pY+RqiQvofYaqTkHxUnmuljsgEdQwrf32NelZl8gyj79YX6tKhn08Ssl+QrAbBKff80bKCH1hF/xZYHEyVyfSIWGZZrnaZveHVkkiVLZe7yj2XmbFaxERSIKoBfx02VOxUWoKxNyeoiTnS1MXTMU+V+NVGXc/Vk22COQj0aphNXNw2JOmzlz7BeIm7KPB89UQJlIAGV1e39nQb5QAz8obJxnB8NCyrGjoU63HWSEtzJbMcZ/F7nTwishNYq9p1rRp4cwGZa2sIt80LRr6oWT1diKdpMDJwqr9X96NxJ3/F+xPXNWDu/PlsfxAPy1h4CLABx5rKrVdUkjAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6s49hC6nBXkl3kvdmhC6zn9NT8MNA6OiFE4XqO4+Bpw=;
 b=thYifSa/zrImrbz8vtntePmJ7evesOjTvsfc6Y9isliYweIeuWbyQXuQvu/lOSaA1LKttjZtIhOBnjXqk/hNMKUTgVU3PO4xf0OInigAuisOc8aHuup7rtJsQRnIH77oYgaxdE+WlWxGsg09qpW4HoGPlmAEbHR/9eDFZhrhQgoAo5pPhrXObQ0jsmmG8vhCjlr5/YhCfekjJseOxACWtLhCYwavadzb9fdg5+5ibN3S4KeUl1xsyjKlezSe8MwGO6//h1AjcdDCpv+/4wZUo8FxPM9L5ogNYmPfaHb4DfNk0oCPMnckW0Vyc8M4K/O18RgQZ2sTl4zLIVSePQyazQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by PH7PR11MB7452.namprd11.prod.outlook.com (2603:10b6:510:27d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 05:23:40 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 05:23:40 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>,
 =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>
Subject: RE: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Topic: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Index: AQHdiw+vIn70HxM4aEGK0Og8DH1HNrdbMwGAgADgrQCAAXq0wA==
Date: Tue, 15 Dec 2026 05:23:40 +0000
Message-ID: <DM6PR11MB40105B6DC83977E3E7B3E5F3925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-2-yi.l.liu@intel.com>
 <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
 <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
In-Reply-To: <ee393e1a-1510-497c-83e2-b0fec3d0efb9@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|PH7PR11MB7452:EE_
x-ms-office365-filtering-correlation-id: 2a59f4dd-43f1-4a12-17f5-08df5a6b944b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|38070700021|261028144727099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: 0SVLzNBh7fWpI15R4EmZ4cLsFdeXzZ4Wa1lM8NawcSnbMTjGvyOmr9bXr8vWLFh49gU4EE9JMXBeW79WCu3gEAOePk6yS96/SAI3ALV+nt1GkWTr/fjjQ57qfpn3/GFY57Nhc/j7HHeE4mLHMyPuZPKANh+wXALlSiNB61QfrMhsFIji5SDYEO42PN+RR1a9imGQQm+lleewnE+pl3gV4qCp9vVFUHNaKTqxFJK71fa+2IYxmbz0m/Y5ribk8vrps7+sKO/cUoYVir4X0YHaFrr2fzEpZG6IMIrtFDBNem28a8FWWaIuZdeieZVU15lKPOHPywW3n9kVhgTWHyKfEppIiPUggBjn+V4by5pPk6GZp0EE8f0Ag4ms5+1Cpg1GwLm1nUvPwuKQOCFZ+aNtbmRygkhWPvCg8Ia6u9Sy2wNqJU+/7sL1w3YGNR1bEwmPtEcTtaT3B7C25HkbmcpKwuPk/aDOtmvCt+pSSFJE86y4y+PnWwo/kgJuDenYNx+Cylrt0Qk7qU87YGZOePB7vxzw0UT4TOH3YA4nD+4naAXcXHl3gItClltbrCgmjpdYmal3EtLKXT+wQa8+dhQJIf3AmfEthbU8mes7iCGqAqogT9t/vwR7yDD5220j8li1OB0YEdJUIGR8RIPKB/4sHNfpSzm9Hkjgyc30z8AN/fIcGWT69SdiGgo2ts4w0Zx2PoCoHBV/slss8d56wrsrRKQG9VcXq2CqcZ4pJubQOIE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(261028144727099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?clF3dTlmOXltZXZkamF2V3pLYlY0Y3cycSt1bkViWWhEQ1FqZHVMYUFxYldY?=
 =?utf-8?B?Umx0eGJWR3d4cGpFeTNvankxTnZuN2l6a2ZSNnlubGJhVGdjMFJYRnNySkd1?=
 =?utf-8?B?VEl4OXFlZVRjSE8vVFVvNlpZNnRFeWs2QVFUKy9iSHdXcDkxazBDOGI1M2xU?=
 =?utf-8?B?SnRqK2QzS1NPT1ZXbWM5RmNrRThUcFlPaVNrZkVOZTRMYUN5eU0wVmt1Qy9q?=
 =?utf-8?B?WFppdVh4SXJFSkZwMVpHZ0tHSTlnLytrZW5LaHc1d2c3Uzd4WFFoUTcrRmlQ?=
 =?utf-8?B?dE5xZ2FOTUlTT0JrVWdsdmtETnZMMW5PVUl4OUJMUmZJeGxQVEJGWEc4dHVG?=
 =?utf-8?B?Y2tSdXlQUDZERVJ3aXk0MkxwZkQ4cE1wUWhBaTAvUjZWQ2gxdmxKL3NRYWpY?=
 =?utf-8?B?aFFuZlhONmI1WTJyZytNREhDMFNsVmdOMlM0S2hUUXV3aiszVzVUNVloOENr?=
 =?utf-8?B?eUtnZEZYdEdRdklZaTBCVzBJMHhSRDRYWkhtakhHVXpLQW9ncm9rei94R0Nl?=
 =?utf-8?B?SG11RjZSMDRzMUhTL0RxeTBkQXVCRnNMM2NOcEZkelg3TWJMMU04Nnpmd1k3?=
 =?utf-8?B?OUdUTUxvMGtzRE1XcXJnWW5tczJTQ2FsN0dpNTh3b0F0ZjJ3THJFK2pLcDYv?=
 =?utf-8?B?cFhzcUJpeHFOY0NGY1pIWWV4OGo5ZzFaVzBkNXlWbDFXWXorN0dEa2s3Q2tE?=
 =?utf-8?B?bDd6VTZBd05ZaWY1RWF6d0liSDJYcm5pbUpwNmJENW5GM2hucVlyNzRUQTYz?=
 =?utf-8?B?SDVVOWV4Z0dvaFdFQTJrdzZSMnA1d05qWHNhM1R1UUtXQmdxaXhpbnhXdlFp?=
 =?utf-8?B?a1NBNmFKK0pMblg4N1p1dHNlczZRdUdmSXhQYkE1UzFnb0pwZmtBMWlnOUNh?=
 =?utf-8?B?bzJUZzRSNE1CcE02UGJrb0srRU83RVgyQkZrZWllbFErWkdpQ1RsTFQ1MDd4?=
 =?utf-8?B?Z1F6VFg3SFRaWlpnN1BGNG5WSUt3NEZ1ZU5DbEtqTnBCaGFtSG05SXhYdjUr?=
 =?utf-8?B?TGN2VDJHVzFkUEJWaGZvVHFuQVUzSi8rN1lnWWFkWlc1aUdkcjJUdURXdTJN?=
 =?utf-8?B?MXhhdVRCWlFuSE9lY1UzY09IS0piMDZTclowYkZTU0Jsa1ZCd250UkIyRENL?=
 =?utf-8?B?LzNYWW9VbnlZT0FiYWl1YmRsTEFKdDY2bDBXRDVLRlVMZmNJVVNpRnU3Y3pE?=
 =?utf-8?B?MFlhci9GZ29wK2VqZndBVDdZTEtCYU55elNqTGRNVmRVZSt3R1Nma0ZWN2F1?=
 =?utf-8?B?eElLbjQ1cHVhSWhjOWJIblNUVGNDM2dzeWQ2L1JZL0ptdGRuQlFrMXdnU3lr?=
 =?utf-8?B?MjdHUUZmU3h6RnNydmdrODlJRy9vbi83eHEzejdpK2VOdzhOQUR6L2piNGNI?=
 =?utf-8?B?eVo2MFlKbmlCVFlNeGl3aDdNcVJXYzFDcERmZzgwWFpvQmx3OVVoWEdyMGRh?=
 =?utf-8?B?NWxiWkdNR2YrSlNlQ3g5K0FialhkRWRseTV0RWJMeEZGSFhtUWJYQUpWd0wr?=
 =?utf-8?B?eUtQdTk1b0RXeHROdDNCTU1sbm1CZUJ4azkweTA2SWtCWVpzQlBxbG9oUWFt?=
 =?utf-8?B?WUVEcEhlamZxYjlqRU9aVTFOK0tlSGxLQm1aSHgzUUdpZXJRR2krOUw2Mlpu?=
 =?utf-8?B?U24wZFNjV2p2ZGhSZWw0aGFSaW9KbG1VNmhWa2l5QmhXLzN3TURWR2ZjR0tN?=
 =?utf-8?B?WWtBU2hnWWRyd2pDLzd6eU1xNllDeHRwcXo3OHpESWpvcVNsN05xci9Pcm9M?=
 =?utf-8?B?T1JoR3FPcWV0T3llcDJDK1pLY0gyMDZ6NlVDcHhzSHhpa2EyK0x1Sk9IenQ1?=
 =?utf-8?B?VldzdFF0MnZQRVBPblBGcko0Z3NHRnRjRkU2Nk8vQXJMZm9BdFBmelh6TDVT?=
 =?utf-8?B?dkFtN1VJbmQrV2F3RUJvRWFoYlUzVGUvdlBGcU1vRGhSR1l0T2QvVUl6L3pr?=
 =?utf-8?B?cFk3SFAwd2pDUXJzLzZKK3BLNmU3c3N1N1dRTHNZOVBzRTNJb3BjNUNmOXI3?=
 =?utf-8?B?bGUyU2xzZXNmODNrVFVDaXZpbWplVWdSeWlRMngxUkdIdTBxNndrcHlEUVN6?=
 =?utf-8?B?TmU3MjVGQjE1NjZNUnk1OENYOGxVZm45YXNKUUt3WTlya0FGV1hnS3pnVWZp?=
 =?utf-8?B?dXV1aEs2a3Q1Njh1VEU2ckgvanpjQzZTSVM2dG4wa0ZzNUpQc2RncUwybzFv?=
 =?utf-8?B?dDBTRUxvS0NpRVFBRURRZ1JIWE4zZ0EybjF5TXVuU0ZzUVIwZkNwREZtZ3lK?=
 =?utf-8?B?WTRYYkJpV1RJb1BmVGl3ZFZxWkRTM3ZoM0ZVSWtINHVSZFk3T1hrbnVBYWVk?=
 =?utf-8?B?dU5yT2Zkdnh1eXhlY1FQbSsxSUJBRkJiRmJiZUhDYlpSTFg4Q24xQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: E32vWyRmd90SfpF8ijJPzbB5wTkl6WgzX7nRJ2OasrjZ32LcFlO04ZtYEboc8eezdab7sILt6ZLRjSQt9af1EzvuT6mZcHL07GT5CxS2wZeH5Z/dz0PH6E0UnLlPTxSrcfF7Dh2A2pWKG0z1xr1LnNkQrR5K+coDs0Uge6hEUwxPQATX7COVWXYhq5mZ/rrGqCpZMM6avydT/5GPw2hLQyscfpdfvaDuAr3NBU/9kzm8MNReztghteHwW4VDxSenHHu8Sdj7UM2vN1+pHuAf/I5FxFoZoYVRhorM/B/ErwzBvtSqJRqsDSdMNHz2mV/zzBgfXmeWDB1FZwdl/0vbUg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a59f4dd-43f1-4a12-17f5-08df5a6b944b
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:23:40.5595 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fvg6sFAQX9DD31IQSYV8tNiqUSIBV/HbVKBuQyV5PrI58owcstQS3/texS0O2vJnhB2ny126wylaDp8suWnrGOjDhg2ivAMby8PLf84hJow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7452
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.18;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -59
X-Spam_score: -6.0
X-Spam_bar: ------
X-Spam_report: (-6.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IExpdSwgWWkgTCA8eWkubC5s
aXVAaW50ZWwuY29tPg0KPlN1YmplY3Q6IFJlOiBbUEFUQ0ggMS8yXSBpbnRlbF9pb21tdTogVHJl
YXQgdGhlIFBTIGJpdCBvZiBQRFAgbGV2ZWwgYXMNCj5yZXNlcnZlZCBpZiBubyBGUzFHUCBzdXBw
b3J0DQo+DQo+SGkgQ2xlbWVudCwNCj4NCj5PbiAxMi8xNC8yNiAwMTowOCwgQ2zDqW1lbnQgTUFU
SElFVS0tRFJJRiB3cm90ZToNCj4NCj4+IFdoeSBkb24ndCB3ZSBzZXQgdGhlIGJpdCBpbiB2dGRf
ZnB0ZV9yc3ZkX2xhcmdlWzNdPw0KPj4gSXMgdGhlcmUgYSByZWFzb24gSSBtaXNzZWQ/DQo+DQo+
R29vZCBxdWVzdGlvbi4gU2V0dGluZyB0aGUgYml0IGluIHZ0ZF9mcHRlX3JzdmRfbGFyZ2VbM10g
d291bGQgaW5kZWVkIHdvcmsuDQo+U2luY2Ugd2Ugb25seSByZWFjaCB0aGlzIGJyYW5jaCB3aGVu
IFBTPTEsIGZvbGRpbmcgUFMgaW50byB0aGUgbWFzayBpcw0KPmZ1bmN0aW9uYWxseSBlcXVpdmFs
ZW50IHRvIHRoaXMgcGF0Y2gncyBleHBsaWNpdCBjaGVjay4NCj4NCj5JIGFjdHVhbGx5IGNvbnNp
ZGVyZWQgdGhhdCwgc2luY2UgaXQgZm9sbG93cyB0aGUgc2FtZSBwYXR0ZXJuIGFzIFNOUA0KPmhh
bmRsaW5nIChjb25kaXRpb25hbGx5IGNsZWFyaW5nL3NldHRpbmcgYml0cyBpbiB0aGUgcHJlLWNv
bXB1dGVkIG1hc2tzIGluDQo+dnRkX2luaXQoKSkuIEkgZGlkbid0IGdvIHRoYXQgd2F5IG1haW5s
eSBmb3IgcmVhZGFiaWxpdHk6DQo+VlREX0ZQVEVfTFBBR0VfTDNfUlNWRF9NQVNLIGlzIG1lYW50
IHRvIGV4cHJlc3MgInJlc2VydmVkIGJpdHMgaW4gYSB2YWxpZA0KPjEtR0J5dGUgUERQIGVudHJ5
IiwgYW5kIFBTIGlzIHRoZSB2ZXJ5IGJpdCB0aGF0IGRlY2lkZXMgd2hldGhlciB3ZSB0cmVhdA0K
PnRoZSBlbnRyeSBhcyBsYXJnZSBwYWdlIGluIHRoZSBmaXJzdCBwbGFjZS4gRm9sZGluZyBpdCBp
bnRvIHRoYXQgbWFzayBtYWtlcw0KPmEgY29udHJvbC1mbG93IGJpdCBpbmRpc3Rpbmd1aXNoYWJs
ZSBmcm9tIHRoZSByZWFsIHJlc2VydmVkIGJpdHMuIFNvIEkgd2VudA0KPndpdGggdGhlIGN1cnJl
bnQgcGF0Y2guDQo+DQo+Tm8gc3Ryb25nIHByZWZlcmVuY2UgdGhvdWdoLCBJJ20gaGFwcHkgdG8g
c3dpdGNoIHRvIHRoZSBtYXNrLWJhc2VkIHN0eWxlIGluDQo+djIgaWYgeW91L290aGVycyBmaW5k
IGl0IG1vcmUgY29uc2lzdGVudCB3aXRoIHRoZSBleGlzdGluZyBwYXR0ZXJuLg0KDQpXZSBjYW4g
c2F5IFZURF9GUFRFX0xQQUdFX0wzX1JTVkRfTUFTSyBjb3VsZCBhbHNvIGJlIGEgYml0IG1hc2sg
Zm9yIGFuIGludmFsaWQNClBEUCBlbnRyeSB3aG9zZSBQUz0xIHdoaWxlIHMtPmZzMWdwPWZhbHNl
LCBpbiB3aGljaCBjYXNlIHdlIHNob3VsZCBzZXQgUFMNCnJlc2VydmVkIGluIFZURF9GUFRFX0xQ
QUdFX0wzX1JTVkRfTUFTSy4NCg0KU2luY2UgeW91IGhhdmUgbm8gc3Ryb25nIHByZWZlcmVuY2Us
IEknZCB2b3RlIGZvciBhbGlnbmluZyB0aGlzIHdpdGgNCnRoZSBleGlzdGluZyBwYXR0ZXJuIGlu
IHNlY29uZCBzdGFnZSB0byBrZWVwIHRoZSBjb2RlIGNvbnNpc3RlbnTwn5iKDQoNCkZvciBleGFt
cGxlOg0KI2RlZmluZSBWVERfRlBURV9MUEFHRV9MM19SU1ZEX01BU0soYXcsIGZzMWdwKQ0KDQpX
aGF0IGRvIHlvdSB0aGluaz8NCg0KVGhhbmtzDQpaaGVuemhvbmcNCg==

