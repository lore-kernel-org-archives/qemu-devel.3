Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE805606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 23:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R6ndn6HA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZcNN-0003bK-Gk; Fri, 04 Dec 2026 18:07:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vivek.kasireddy@intel.com>)
 id 1xZcNK-0003ar-Vi
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 18:07:34 -0500
Received: from mgamail.intel.com ([198.175.65.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vivek.kasireddy@intel.com>)
 id 1xZcNI-0006yy-Ab
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 18:07:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796425653; x=1827961653;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GgdX6KyYhTLfs+WCE/fZO9Twa8i5t9aejpf7+QlJKoY=;
 b=R6ndn6HAGRLwNA3U4Dz0y8JK3kUTsaND4sMAXbQzJ3W7juUW5eq+Fo+N
 jIONwzKrfZwMTscnxuyI8c265ur7fxLnae5vrXWSFdefd709eUcyA9DyG
 377uFWItBBbEkSmbItE8vB8siCgwUrzcNIq3G6aaH6oG1FkFl/QSDpxgH
 8tVnltfI/YTasOTCk1HJkNDEHMohVlDVxnp8J9/QsNvvKeqhiLEjpqHDx
 0LTfO1AS58eOtiyoj/8jzxLSmmQNXmYGj4nhiKZeQhKrvRuQVOldJIarT
 XDW42OmYFaBK9Biz2znhYF0TMM2xAX+EvC7ZRt3PweidLEg7ZAbsB1/cb Q==;
X-CSE-ConnectionGUID: clVKbOkbQyCg55FhHIk1fQ==
X-CSE-MsgGUID: oXgLJGOGTA2l/FERMB7i+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5419418"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5419418"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 15:06:10 -0800
X-CSE-ConnectionGUID: NIuC2NHCQkqG5lZSCmC4wg==
X-CSE-MsgGUID: ofC4gIE3TzmdCFl99zy5HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15836527"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 15:06:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 15:06:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 15:06:08 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 15:06:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSKRdtXEDOB2srT7nbeGSOqPvKmke20UZxGvv4KO2todBfKTLviVMedJYADoCOH9rJxoz9gB1ME6YzI4NUPo+Ez/yq1D/Q3sEyiFZlbFqLsBkslnYxcdLBBspXHlts3P0saO1qOV8UXAt5juQoUmzC7MwT4BVIjVd5v071Y+inbnlIAMlj0IUeYtLE+gQ92nTSEiB0VPS5AgUDPsNet6hcTmZMoVT/BOIJAaTaN3OcCLr64WJfgvHfoiH6J9Zs8rJN8rdbNyVfL8CPuXSnP3L/2t9IkruFztZuiYuqwXi3UkOCguloThL/EL9DJXRWzVkDHIiEGkqbrVM2H4vT4V4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GgdX6KyYhTLfs+WCE/fZO9Twa8i5t9aejpf7+QlJKoY=;
 b=hX7MRy8OMqtiKLUWlxR6a1IEhB+TLtrr/mwftVLGrOso/0W/fiJJNKkHkyOiavorNrkour2P5PuzBT7LBRAKHZHJbKwvE2C587Os2DJgXZ4gb/VlRusLOFr9boI7ldu9zWeLd5/GEdun2jgtgMsyHaiRPPGNHs/4vD65SUzOuO2L2uyw4eSMrqf9WraIzvrIX4uL+k3u+iSI1oV9vJxzPSlldL1Szv5ZPvLem+EulG9CAcm2phWt9hSoWCZjlfigKW2FN+bmwFHmHADMILdk5RgcDSIPpH/YdbVa5+2hhGxcFtWYIppXguiPwiMwIHy52X08idfqfrumgIO20si/lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB7185.namprd11.prod.outlook.com (2603:10b6:208:432::20)
 by DSVPR11MB9743.namprd11.prod.outlook.com (2603:10b6:8:34d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 23:06:05 +0000
Received: from IA0PR11MB7185.namprd11.prod.outlook.com
 ([fe80::9f37:cb81:5463:300e]) by IA0PR11MB7185.namprd11.prod.outlook.com
 ([fe80::9f37:cb81:5463:300e%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 23:06:05 +0000
From: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 =?utf-8?B?Q8OpZHJpYyBMZSBHb2F0ZXI=?= <clg@redhat.com>, Markus Armbruster
 <armbru@redhat.com>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Alex Williamson
 <alex@shazbot.org>
Subject: RE: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf from
 multiple ranges
Thread-Topic: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf
 from multiple ranges
Thread-Index: AQHdVphlAJLtaSnr1k+pnx5j3pf8VLb03vkAgAQUeTCAAQO2gIAAaEywgAFQ5wCAAPbsHIAAZXaAgAA4eQCAUG624A==
Date: Fri, 4 Dec 2026 23:06:04 +0000
Message-ID: <IA0PR11MB7185FCC607537ACCF4376814F84A2@IA0PR11MB7185.namprd11.prod.outlook.com>
References: <20261007201222.648687-1-vivek.kasireddy@intel.com>
 <20261007201222.648687-7-vivek.kasireddy@intel.com>
 <306e36da-31eb-4e54-8b47-afb5ae55a6c9@redhat.com>
 <IA0PR11MB7185A1C516474E6EA317F8E9F89F2@IA0PR11MB7185.namprd11.prod.outlook.com>
 <98667ef2-8931-497a-bb76-04097a2aa43b@rsg.ci.i.u-tokyo.ac.jp>
 <CH3PR11MB71774290FE2CE0532AD32FADF89E2@CH3PR11MB7177.namprd11.prod.outlook.com>
 <c18f2fde-5dae-45c5-a61a-8cade3ae5286@redhat.com>
 <87h5ioepb9.fsf@pond.sub.org>
 <3f38296f-012f-40af-807d-5979e4759015@rsg.ci.i.u-tokyo.ac.jp>
 <8fabff75-f7d7-40a0-bd8d-acef46b76530@redhat.com>
In-Reply-To: <8fabff75-f7d7-40a0-bd8d-acef46b76530@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB7185:EE_|DSVPR11MB9743:EE_
x-ms-office365-filtering-correlation-id: bd5b9fc5-790b-4ea1-d57e-08df525b2c74
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: Azczh6gIt1QLZHfDDsN0bmQ084CojjdRXXWuibngjnuev1HHe7b6vZRoJVYhL2blU+w0wRu3jJQpNrohNum9LxkV/LrYvQMP8jl2fltF+x0/woUyC2rWgyCZqve/sYS6ooIDf8YLwc66rV52RK7czR0GiN7r+5bbrx+fNcpiTJu20zvz+so8PxPI5W94R1s5IGB/O85i/leO3lNWuMUrldXlwL6iUBGTX6Ds5xlbByxfz0IeAiq+SQ9xTP0xAuX0f/GcA0ZU8JimarJ0KcPnr1Auieg4xRYBC0GoIvFv5w/HdgVJ2fYZ+AzzzrEugB4xZDeMloKbN6tc4pBDRe+g9htbR015PRUY+3IeKlY72DFX2LnQuBq6A8qeGDv6zrbL1veMcA3HVfrm3Wo6QUSqTYT/LcF4ra8yP5SB7padDtso9ELTMIv2d/2wiJYP+Y/dVBHLd49EGjdcEK+2vcHNvD150WC/SycU2hZZav86K7KCuM/7fZwE4UrFTky8qztrGBspopG4dgbb9nzIB792kiHlfQ+Wu4+wN/wQQ/OCtNyOIEEoJFJHBsr3JNUavjS5OlogjnGA01IVlJ3DGRPtswQwFHTquS0bGYtJIR5ZImdZwxAc70roxN3iRQ9z7s++JjA//HQYZf25lok9b6gyYoSfj099NIvR7PGTY2fvwA6/x4mg2+7Sot7hTAy2vLVJmtPCfxbLTrNVmSsYY/BtbzGcJfAJf/Z0qoRRCiL45R8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7185.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UUoySXhWdEdURHhSRHdjTHFuU00xTXlkZzBKL2xuUHZLMDRMQmZway83TFRr?=
 =?utf-8?B?YmV5aXlnNEFCcHEyZ2w0cTdiUUhMYzFrQ0ZNK0hYdzg2S1ZBaGR2NUp0T3lM?=
 =?utf-8?B?enJyZ3YwWnpIeHkwM2NMeDdqdUZUNnFDMW1wWWhkYUZCdloyalJUQjRYRnZO?=
 =?utf-8?B?aFBYc3lFZ1BaRmNMVllQVDJlbWQ3a0VtbHZDT0MrMndrWUhZU2huSk4wamh0?=
 =?utf-8?B?dGcxTm5RY0dpQ05MMCtjdUtTeCtRa2xnQ3pLN0FXWnZkUUllakxrdjQxQ0Ft?=
 =?utf-8?B?Y1hXQ01KdzkxWHFhWVgvSFliNWcvMmFrRTBOWFdqUjg5cjZMWmZmbllTMFEv?=
 =?utf-8?B?ZlI5bUpPNmg0c3FUMEovU1QvODBodUxVdmZBTWtIckJNMEhPMFM5OG5oYnp4?=
 =?utf-8?B?b0NlQnJOakJtMG1JZkE1aU5UV1hpdlZFVGtBNnJYS0theFNKM0VTbUkzTnFt?=
 =?utf-8?B?UWFSNEJYK3NTV0NMSFpvczB3RXkvSS9sZmpyT3lxUklDWU5KTVd3L2NKb2VF?=
 =?utf-8?B?Rnpsb2JiMlVzUUQ2T1RpM0VOa0xpOXVtN3VPTElkWTJJRzVxYVBvQkJlem52?=
 =?utf-8?B?NzJ4QkRhYStTbUZjQnlNZkVYL0dCbk5jcUp5eUVFOWJidjgvSlVSU1JRUTE0?=
 =?utf-8?B?RktTUS85YlhXYXhBSTh3V01BNS8rQVFRYlRWVmp3TzBFaU9uUWUxeGNxMU15?=
 =?utf-8?B?d1FQOXJHM0ZJb3FhL01xcTBpazRaT3dLaW15cVhTNERTakJJTm9TSEtESklR?=
 =?utf-8?B?NE1NWFJPa0JzcFV4eU5YZnZZZ2Y0ZGZEREQ4Mk1QQmgwdEk4UHlaVkZoU0N2?=
 =?utf-8?B?RVhKdXN0QmtQL1JCbHQ3WS9WNi9LTTJ4UUhUei9RbUtzOElGM3dxS1JKcEhV?=
 =?utf-8?B?YUpNVktDK2JaNmVPSlh4OTFCaUExdHdJTW1NMzJRdVFvSTRWVU5ldlVpWk1q?=
 =?utf-8?B?MlZjeE1lZUczQTlBbHlDUHhla1UxdEt6WThFcFF4bGFzVUx4aWJtUEZGakcr?=
 =?utf-8?B?bjRRK0ZDcFhzcXVUdjlJa1RRa0h0ZG0ycGdlaG4yUDVTcnhEY2YyTmx6OXp1?=
 =?utf-8?B?YjJtU0QzU1Z1TUFHSWQvZkYrTkFhbkJ1eTUxQ0Z0cXlmREJHeVBLb3dQVVBN?=
 =?utf-8?B?YVlaUnRvcmh5aFZSaUhBRnB3a0lHVTNMSVZsa29NT2lhVEYvQUgzeHhRUWFx?=
 =?utf-8?B?dldjbHNaS0hoVDZzcnFZREkyd3IzWTFiTWdNbnlZcXY4L3plMUZVNlorZXVI?=
 =?utf-8?B?Z2ZhakpvVlR3ZEZUWEpoWVpydk9qVGxibzU3bGZSTTg1ZnEzMkRWTlhWR2Fp?=
 =?utf-8?B?OHlFSDNkTTB0YTB2Znd3UURxdk1CTkxpd1UyVFBqTE5sWmtYQU9MZjIzcE5S?=
 =?utf-8?B?N0xsOGtkbzdySDhGUml5R1NDbjdtOHV0WDZFdnlPWXhyU01ybVdIRmxnS0E1?=
 =?utf-8?B?VExjd29NeUkwTEp1T0hIVmRKTGFXZFgrT1k2V1Y3LytwbmtMNFVKWWlhZVNh?=
 =?utf-8?B?ZlFtR0pUcFgxQ2h3NUk2OVFuclpNNE5tUnUwZkdBKzUrMC9HcSsySFdNSGIr?=
 =?utf-8?B?NWNqbHprb0R0SFIvWDNxejN1dnZTMDFEcUZ1M2VwK2lUWDVxSjNLNDZrdjhU?=
 =?utf-8?B?YkpTd0U1eTVxamJxcFk5QkpVT1VDaUl5azRzQkZCTWdSL3c1RHlsaFhQNU5h?=
 =?utf-8?B?TFY5OExlTXlIQ3ROL21LTmNWbmtjT0ZvUFNNRXNLVUNuL1lNYlU0R3doRnlR?=
 =?utf-8?B?SC95Q3RoeGVBSlRiTWdrUld2b1dJVE45QUJwOHRUTTJEWDAyKzJtSTFSU01F?=
 =?utf-8?B?MCtPVWdNSnA4UGN0ZXd5bFlsNGJpc1RzdzBKTURzMGZHQVdUUnllK2xHcDQw?=
 =?utf-8?B?SVNLL0RBVGhJRGtTZEo0REYwemU1K0djREVMdWNIUDg4NFM2T0dRN1dGYVpB?=
 =?utf-8?B?OWpIUUNrSERzWExsNGdIaS9TWUpnQ0FtcWFlYTQzWWRkTk0yN2NZc2xxS1lU?=
 =?utf-8?B?T2QxaktSVzk3a3JQeFJZV2ExNUtYVHkzTFcyTFI1cUV0dGsxbnh4QmlkQnZX?=
 =?utf-8?B?WXhDM1ZuRVo2clBiUmM0bUZwR3libXNaYnNUVkd6cGRhRktGTXozRDB3L0xS?=
 =?utf-8?B?c3NBWXdmVHNhajR2UHZ0TUtON3cyL2dWZmphZGRPUHRqdW1oWG9wM25VYVc4?=
 =?utf-8?B?VExJK2E3WVN1REpicW5JOTJEZnRJM28zK3kxYWg0RU1XQnYyM1k3N1o5a2Ez?=
 =?utf-8?B?QUVxOUhzWEYrc0dZVG50WXRhbGk5WlhkWEZQYWU4Q2dTQkVJWjJPRk9uL3ls?=
 =?utf-8?B?MmRYQXlKdTZDWGwwMVZTQ1lROVhhVXBNSlg3dXdrcEMrTUY3TWpsdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Z4iwdv6iuGabImd58j2zaifRGPYdlvUfo5cAcDzhYiLaIQHuSYXd9BEKrSEF1p2L8/XHD4ovc8mwwo0O0YQwLbR5iHxWjPR35DRqXQlqXTdFGabAoog9sG1fAL+5x3v5yOBlCxJX/f0mPb7Wj9ORwsZzOBesN1bC0jg03ZnVMaj9nXMUy17t4iqcdsYIRzAuRouzOTUjEJXVjmQvh0ZM9Gg6jht67PmY0zdl+JDthak7Idr82REzdYx0Mh25ziGJwSmmf6lt7arvmtpWTZo+uuB0KKgisYgxDwjoxo1/QGNhgDKSyB5AWoW2+53KpAeJ5Hi+cGTUc7DVh3V8SxtITA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7185.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd5b9fc5-790b-4ea1-d57e-08df525b2c74
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 23:06:05.0278 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DA8m/7jG+pB/O5V9j26byhc8TVeVoPNFajWsTuzhZsPphywnMgh/D+5T6nnUmwQCJLkVBEC1k0PfwR/lUTdgg0fl+Zk116ekFHyWoUmriyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9743
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.15;
 envelope-from=vivek.kasireddy@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWtpaGlrbywNCg0KPiA+IFRoYW5rIHlvdSBmb3IgdGhlIGd1aWRhbmNlLiBSZXBocmFzaW5n
IHlvdXIgcG9pbnRzOg0KPiA+DQo+ID4gLSBOZWdhdGl2ZSBlcnJubyBpcyBvZnRlbiBjb252ZW5p
ZW50LCBidXQgYW4gYWx0ZXJuYXRpdmUgc2V0IG9mIGVycm9yDQo+ID4gIMKgIGNvZGVzIGFyZSB1
c2VkIHdoZW4gaXQncyBhIGJhZCBmaXQuDQo+ID4NCj4gPiAtIEtJU1M6IGVuY29kZSBzcGVjaWZp
YyBlcnJvciBjb25kaXRpb25zIHRvIGJlIGRpc3Rpbmd1aXNoZWQgaW5zdGVhZA0KPiBlbmNvZGlu
ZyBhbGwuDQo+ID4NCj4gPiBUaGlzIGJyaW5ncyB1cyB0byBhIGNvbW1vbiBhcmNoaXRlY3R1cmFs
IGludGVyc2VjdGlvbjogSG93IHNob3VsZCBhDQo+IGZ1bmN0aW9uIGhhbmRsZSBhbmQgcHJvcGFn
YXRlIGVycm9ycyB3aGVuIGl0cyBjYWxsZWVzIHJldHVybg0KPiBvdmVybGFwcGluZyAtZXJybm8g
dmFsdWVzIHRoYXQgcmVxdWlyZSBkaWZmZXJlbnQgdHJlYXRtZW50IGJ5IHRoZSBjYWxsZXI/DQpO
b3Qgc3VyZSB3aGV0aGVyIHlvdSBnb3QgYSBjaGFuY2UgdG8gbG9vayBpbnRvIHRoZSBsYXRlc3Qg
cmVzcG9uc2UgZnJvbQ0KQ2VkcmljIChvbiAxMC8xNCkgYnV0IEkgYW0gc3RpbGwgd29uZGVyaW5n
IGhvdyB0byBicmVhayB0aHJvdWdoIHRoaXMgZ3JpZGxvY2suDQpQbGVhc2UgbGV0IHVzIGtub3cg
eW91ciB0aG91Z2h0cyBhbmQgYSBwcm92aWRlIGEgcGF0aCBmb3J3YXJkIGZvciBmaXhpbmcNCnRo
aXMgaXNzdWUuDQoNClRoYW5rcywNClZpdmVrIA0KDQo+ID4NCj4gPiBCb3RoIHZpcnRpb19ncHVf
Y3JlYXRlX3VkbWFidWYoKSBhbmQNCj4gdmZpb19kZXZpY2VfY3JlYXRlX2RtYWJ1Zl9mZCgpIGZh
Y2UgdGhpcyBjaGFsbGVuZ2UuIEV2YWx1YXRpbmcgdGhlDQo+IGF2YWlsYWJsZSBkZXNpZ24gb3B0
aW9ucyBhZ2FpbnN0IHlvdXIgYWR2aWNlIHlpZWxkcyB0aGUgZm9sbG93aW5nOg0KPiA+DQo+ID4g
MS4gVXNlIGN1c3RvbSBlcnJvciBjb2RlIGVudW0uDQo+ID4NCj4gPiBEZWZpbmluZyBhbiBlbnVt
IGlzIG5vdCBhcyBjb252ZW5pZW50IGFzIG5lZ2F0aXZlIGVycm5vLCBidXQgaXQgaXMgS0lTUzsN
Cj4gaXQgZW5jb2RlcyBzcGVjaWZpYyBlcnJvciBjb25kaXRpb25zIHdlIGNhcmUgYWJvdXQ6DQo+
ID4NCj4gPiBlbnVtIHsNCj4gPiAgwqDCoMKgIFZGSU9fRE1BQlVGX0NSRUFURV9FUlJfSU5WQUxJ
RF9JT1YgPSAtMSwNCj4gPiAgwqDCoMKgIFZGSU9fRE1BQlVGX0NSRUFURV9FUlJfVU5TUEVDID0g
LTIsDQo+ID4gfTsNCj4gPg0KPiA+IHN0YXRpYyBpbnQgdmZpb19kZXZpY2VfY3JlYXRlX2RtYWJ1
Zl9mZCguLi4sIEVycm9yICoqZXJycCkNCj4gPiB7DQo+ID4gIMKgwqDCoCAuLi4NCj4gPg0KPiA+
ICDCoMKgwqAgaWYgKCF2ZmlvX2RldmljZV9sb29rdXAoaW92LCAmdmJhc2VkZXYsICZmaXJzdF9y
YiwgZXJycCkpIHsNCj4gPiAgwqDCoMKgwqDCoMKgwqAgcmV0dXJuIFZGSU9fRE1BQlVGX0NSRUFU
RV9FUlJfSU5WQUxJRF9JT1Y7DQo+ID4gIMKgwqDCoCB9DQo+ID4NCj4gPiAgwqDCoMKgIC4uLg0K
PiA+DQo+ID4gIMKgwqDCoCByZXQgPSB2ZmlvX2RldmljZV9nZXRfZmVhdHVyZSh2YmFzZWRldiwg
ZmVhdHVyZSk7DQo+ID4gIMKgwqDCoCBpZiAocmV0IDwgMCkgew0KPiA+ICDCoMKgwqDCoMKgwqDC
oCBlcnJvcl9zZXRnX2Vycm5vKGVycnAsIC1yZXQsDQo+ID4gIMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAiQ291bGQgbm90IGNyZWF0ZSBkbWFidWYgZmQg
dmlhIFZGSU8gZGV2aWNlIik7DQo+ID4gIMKgwqDCoMKgwqDCoMKgIHJldHVybiBWRklPX0RNQUJV
Rl9DUkVBVEVfRVJSX1VOU1BFQzsNCj4gPiAgwqDCoMKgIH0NCj4gPiAgwqDCoMKgIHJldHVybiBy
ZXQ7DQo+ID4gfQ0KPiANCj4gV29ya3MsIGl0J3MgaGVhdnkuDQo+IA0KPiBUaGlzIGZ1bmN0aW9u
IGhhcyBhIHNpbmdsZSBjYWxsZXIsIGFuZCB0aGUgZW51bSB2YWx1ZXMgYnJlYWsgdGhlDQo+IC1l
cnJubyBjb252ZW50aW9uIHRoYXQgdGhlIHJlc3Qgb2YgdGhlIGZhbGxiYWNrIGNoYWluIHVzZXMN
Cj4gKHZpcnRpb19ncHVfY3JlYXRlX3VkbWFidWYgcmV0dXJucyAtZXJybm8pLiBUaGUgY2FsbGVy
IHdvdWxkDQo+IGhhbmRsZSB0d28gZGlmZmVyZW50IHJldHVybi12YWx1ZSBjb252ZW50aW9ucyBp
biB0aGUgc2FtZSBmYWxsYmFjaw0KPiBzZXF1ZW5jZS4NCj4gDQo+IEEgVkZJT19ETUFCVUZfQ1JF
QVRFX0VSUl8qIGVudW0gZGVmaW5lZCBpbiBhIFZGSU8gaGVhZGVyIHRoYXQNCj4gaHcvZGlzcGxh
eS92aXJ0aW8tZ3B1LWRtYWJ1Zi5jIG11c3QgaW5jbHVkZSBhbmQgc3dpdGNoIG9uLg0KPiBUaGF0
J3MgYWRkaW5nIGEgVkZJTy1zcGVjaWZpYyBlcnJvciB2b2NhYnVsYXJ5IHRvIHRoZSBkaXNwbGF5
DQo+IHN1YnN5c3RlbSdzIGNvbnRyb2wgZmxvdy4gSXQgaW50cm9kdWNlcyBhIGxheWVyaW5nIHZp
b2xhdGlvbi4NCj4gDQo+IFdoYXQgaXMgaW1wb3J0YW50IGlzIHRvIGFja25vd2xlZGdlIHRoYXQg
aG93IHRoZSBpbXBsZW1lbnRhdGlvbg0KPiBhcnJpdmVzIGF0ICJub3QgYXBwbGljYWJsZSIgKGRl
dmljZSBsb29rdXAgZmFpbGVkLCByZWdpb24gbG9va3VwDQo+IGZhaWxlZCkgaXMgaXJyZWxldmFu
dCB0byB0aGUgY2FsbGVyLg0KPiBBIFZGSU8tc3BlY2lmaWMgZXJyb3IgZW51bSBpbiB0aGUgcmV0
dXJuIHR5cGUgaW52ZXJ0cyB0aGF0cmVsYXRpb25zaGlwO2l0DQo+IG1ha2VzIHRoZSBjYWxsZXIg
ZW5jb2RlIGtub3dsZWRnZSBvZiB0aGUgaW1wbGVtZW50YXRpb24ncyBpbnRlcm5hbA0KPiBmYWls
dXJlIG1vZGVzLiBUaGF0J3MgdGhlIG9wcG9zaXRlIG9mIHdoYXQgYSBsaWJyYXJ5IEFQSSBzaG91
bGQgZG8uDQo+IA0KPiANCj4gPiAyLiBSZW1hcCAtZXJybm8uDQo+ID4NCj4gPiBUaGlzIGlzIHdo
YXQgQ8OpZHJpYyBzdWdnZXN0ZWQgWzFdLg0KPiA+DQo+ID4gVGhlIG5lZ2F0aXZlIGVycm5vIHZh
bHVlcyByZXR1cm5lZCBieSBpbnRlcm5hbCBjYWxsZWVzIGRvIG5vdCBwcmVjaXNlbHkNCj4gcmVw
cmVzZW50IHRoZSBlcnJvciBjb25kaXRpb25zIHdlIG5lZWQgdG8gaGFuZGxlLCBtYWtpbmcgbmVn
YXRpdmUNCj4gZXJybm8gYSAiYmFkIGZpdCIgaGVyZS4gSG93ZXZlciwgdGhlIG1haW4gaXNzdWUg
aXNuJ3QgbmVnYXRpdmUgZXJybm8NCj4gaXRzZWxmLCBidXQgcmF0aGVyIHRoYXQgd2UgbXVzdCBo
YW5kbGUgbmVnYXRpdmUgZXJybm8gdmFsdWVzIG9yaWdpbmF0aW5nDQo+IGZyb20gZGlmZmVyZW50
IGZ1bmN0aW9uIGNhbGxzLiBXZSBjYW4gcmVtYXAgdGhlIHZhbHVlcyB0byByZXNvbHZlIHRoaXM6
DQo+ID4NCj4gPiBzdGF0aWMgaW50IHZmaW9fZGV2aWNlX2NyZWF0ZV9kbWFidWZfZmQoLi4uLCBF
cnJvciAqKmVycnApDQo+ID4gew0KPiA+ICDCoMKgwqAgLi4uDQo+ID4NCj4gPiAgwqDCoMKgIGlm
ICghdmZpb19kZXZpY2VfbG9va3VwKGlvdiwgJnZiYXNlZGV2LCAmZmlyc3RfcmIsIGVycnApKSB7
DQo+ID4gIMKgwqDCoMKgwqDCoMKgIHJldHVybiAtRUlOVkFMOw0KPiA+ICDCoMKgwqAgfQ0KPiA+
DQo+ID4gIMKgwqDCoCAuLi4NCj4gPg0KPiA+ICDCoMKgwqAgcmV0ID0gdmZpb19kZXZpY2VfZ2V0
X2ZlYXR1cmUodmJhc2VkZXYsIGZlYXR1cmUpOw0KPiA+ICDCoMKgwqAgaWYgKHJldCA8IDApIHsN
Cj4gPiAgwqDCoMKgwqDCoMKgwqAgZXJyb3Jfc2V0Z19lcnJubyhlcnJwLCAtcmV0LA0KPiA+ICDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIkNvdWxkIG5v
dCBjcmVhdGUgZG1hYnVmIGZkIHZpYSBWRklPIGRldmljZSIpOw0KPiA+ICDCoMKgwqDCoMKgwqDC
oCAvKg0KPiA+ICDCoMKgwqDCoMKgwqDCoMKgICogUmVtYXAgLUVJTlZBTDogY2FsbGVyIHVzZXMg
aXQgdG8gbWVhbg0KPiA+ICDCoMKgwqDCoMKgwqDCoMKgICogImFkZHJlc3NlcyBpbmNvbXBhdGli
bGUiDQo+ID4gIMKgwqDCoMKgwqDCoMKgwqAgKi8NCj4gPiAgwqDCoMKgwqDCoMKgwqAgcmV0dXJu
IChyZXQgPT0gLUVJTlZBTCkgPyAtRUlPIDogcmV0Ow0KPiA+ICDCoMKgwqAgfQ0KPiA+ICDCoMKg
wqAgcmV0dXJuIHJldDsNCj4gPiB9DQo+ID4NCj4gPiBUaGUgZG93bnNpZGUgaXMgdGhhdCBpdCBp
cyBub3QgS0lTUzsgdGhlIGNvbmRpdGlvbiB0byByZW1hcCBlcnJubw0KPiBlbmNvZGVzIG1vcmUg
cG9zc2libGUgZXJyb3JzLCBidXQgdGhleSBkbyBub3QgbWF0dGVyIHRvIHRoZSBjdXJyZW50DQo+
IGNhbGxlciAoYW5kIGl0IGNvYWxlc2NlcyBlcnJvciBjb2RlcyBmcm9tIHZmaW9fZGV2aWNlX2dl
dF9mZWF0dXJlKCksDQo+IHRob3VnaCB0aGF0IGlzIGFsc28gaGFybWxlc3MgZm9yIHRoZSBjYWxs
ZXIpLg0KPiANCj4gVGhlIEtJU1MgYXJndW1lbnQgaXMgYSBiaXQgdGhpbiBoZXJlLiB5b3UgYWNr
bm93bGVkZ2UgeW91cnNlbGYgdGhhdA0KPiBuZWl0aGVyDQo+IGNvbmNlcm4gbWF0dGVycyB0byB0
aGUgY2FsbGVyLg0KPiANCj4gPiAzLiBBbm90aGVyIGJldHRlciBpZGVhPw0KPiANCj4gDQo+IElm
IHRoZSBkb3duc2lkZSBpcyB0byBlbmNvZGUga25vd2xlZGdlIGFib3V0IHdoYXQNCj4gdmZpb19k
ZXZpY2VfZ2V0X2ZlYXR1cmUoKQ0KPiBtaWdodCByZXR1cm4gKHRoYXQgdGhlIGNhbGxlciBzaG91
bGQgbm90IGV2ZW4ga25vdyBhYm91dCksIGFuZCBmdXR1cmUNCj4gY2hhbmdlcw0KPiB0byB0aGF0
IGZ1bmN0aW9uJ3MgZXJyb3IgY29kZXMgY291bGQgc2lsZW50bHkgYnJlYWsgdGhlIGNvbnRyYWN0
LCBsZXQncyB1c2UNCj4gLUVOT0RFViBhcyBhIGNvbXByb21pc2UuDQo+IA0KPiAgICBpbnQgdmZp
b19kZXZpY2VfY3JlYXRlX2RtYWJ1Zl9mZChzdHJ1Y3QgaW92ZWMgKmlvdiwgdW5zaWduZWQgaW50
DQo+IGlvdl9jbnQsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEVycm9y
ICoqZXJycCkNCj4gICAgew0KPiAgICAgICAgLi4uDQo+ICAgICAgICBpZiAoIXZmaW9fZGV2aWNl
X2xvb2t1cChpb3YsICZ2YmFzZWRldiwgJmZpcnN0X3JiLCBlcnJwKSkgew0KPiAgICAgICAgICAg
IHJldHVybiAtRU5PREVWOyAgICA8LS0tLS0tLS0NCj4gICAgICAgIH0NCj4gICAgICAgIC4uLg0K
PiAgICAgICAgZm9yIChpID0gMDsgaSA8IGlvdl9jbnQ7IGkrKykgew0KPiAgICAgICAgICAgIGlm
ICghdmZpb19yZWdpb25fbG9va3VwKGlvdltpXS5pb3ZfYmFzZSwgJnJlZ2lvbiwNCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmaXJzdF9yYiwgJm9mZnNldCwgZXJycCkpIHsN
Cj4gICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9ERVY7IDwtLS0tLS0tLS0tDQo+ICAgICAgICAg
ICAgfQ0KPiAgICAgICAgICAgIC4uLg0KPiAgICAgICAgfQ0KPiAgICAgICAgLi4uDQo+ICAgICAg
ICByZXQgPSB2ZmlvX2RldmljZV9nZXRfZmVhdHVyZSh2YmFzZWRldiwgZmVhdHVyZSk7DQo+ICAg
ICAgICBpZiAocmV0IDwgMCkgew0KPiAgICAgICAgICAgIGVycm9yX3NldGdfZXJybm8oZXJycCwg
LXJldCwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICJDb3VsZCBub3QgY3JlYXRlIGRt
YWJ1ZiBmZCB2aWEgVkZJTyBkZXZpY2UiKTsNCj4gICAgICAgICAgICByZXR1cm4gcmV0OyAgIC8q
IHBhc3MgdGhyb3VnaCBrZXJuZWwgZXJybm8gdW5jaGFuZ2VkICovDQo+ICAgICAgICB9DQo+ICAg
ICAgICByZXR1cm4gcmV0Ow0KPiAgICB9DQo+IA0KPiBDYWxsZXIgYmVjb21lczoNCj4gDQo+ICAg
IHJlcy0+ZG1hYnVmX2ZkID0gdmZpb19kZXZpY2VfY3JlYXRlX2RtYWJ1Zl9mZChyZXMtPmlvdiwN
Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJlcy0+
aW92X2NudCwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZsb2NhbF9lcnIpOw0KPiAgICBpZiAocmVzLT5kbWFidWZfZmQgPT0gLUVOT0RFVikgew0K
PiAgICAgICAgZXJyb3JfZnJlZV9vcl9hYm9ydCgmbG9jYWxfZXJyKTsNCj4gICAgICAgIHFlbXVf
bG9nX21hc2soTE9HX0dVRVNUX0VSUk9SLA0KPiAgICAgICAgICAgICAgICAgICAgICAiQ2Fubm90
IGNyZWF0ZSBkbWFidWY6IGluY29tcGF0aWJsZSBtZW1vcnlcbiIpOw0KPiAgICAgICAgcmV0dXJu
IGZhbHNlOw0KPiAgICB9DQo+IA0KPiBUaGFua3MsDQo+IA0KPiBDLg0KDQo=

