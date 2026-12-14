Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179DC606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=jfnfg/bb;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=JN1ErOQ6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd0Fm-0000Ch-HZ; Mon, 14 Dec 2026 02:13:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd0Fk-0000Bj-Bv
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:13:44 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd0Fi-00028z-84
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:13:44 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3eugD2405481; Sun, 13 Dec 2026 23:13:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=6v+/lo3UJKSGyp6xzwb+JJraKDJ2/M3YDMnOVKOEe
 1c=; b=jfnfg/bbEmP/l9OUvkGgdt4wZ/FqRn+EevhxQGj0Jo0Hhu84K/8ZXiRuR
 fTfp4rHFPpzbbx2Y5Hhy1p8U2jueeOYVz+AtIa+yXfLvQUJEyAZWlPdzKpHRc9dH
 M7YqAvCrYgxHmK07nBoJzW35wIaz8Ma3JVPBxoUELYH1AacK3sUtYR4LbSM8mNwk
 LfiZK/XGoSfuA6N0VCEYUXvAWvGCZGG95/vLzh+wcT8RPUqK0lPwMq2b7i9dq8F3
 y/HVrIZiAyjpg1I6YrTki/gcyEXFqY2ObmfM4XgfUF8N82rszyGlg3nLRy2IdZ9a
 zK3VaiAYRHDz5K9KxH6o9OSauLo/Q==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11021111.outbound.protection.outlook.com [40.107.208.111])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6ffjjnv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sun, 13 Dec 2026 23:13:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gD4LLl0PBPmROuObhkkObqwBRfpc5+5I79P3HXb4N96nm4tc+Yby9beWquNe4n1+5QkiS9ou4LThPr//1xf4C1GsrACV65ffpJP+z00ISzldR6LVrP0eDLk4S/2EdYBX1y+LpVeSWYt3rhNNC9+5eyyKeS3ZgeWGvQaymPHwesyfsMVAcEv/qk3oJfeFkcW+A6k5VhJPFu5EltpDea8bxSdPOB4NQKLBCTDWrrtdQbehQWDG7eA6vB4l8E/+w5L3hMeV6P4vuDYGsX6LmWT51nBT3q6pe9ZRU9gPLAEDAwtMt2286C1bnh7asnMF6uoo0sC4T2xvU9le4MWfHNSq6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6v+/lo3UJKSGyp6xzwb+JJraKDJ2/M3YDMnOVKOEe1c=;
 b=B9jQYfwf+Gg4h8/lxJNtYxDnmbNeEwqgMDXlFO1XHinvbjeAHN6wlGKHk488pnL3K/YQT09NzqUKu8oN81BOamBCZG6GbveANHpxaZS02DiMz/jRn2WqmNfDsKqNXun3vJyd47PxXiAA94KoZkoyQR5NOj4VgtdsY6gY161vAH5fcdDghIMyo6h9c0gfwgEyXi4v1PKlIfKu/qvACUk+BXC3ll0lgHJeMrPCZXFiUwd/K+fFysa4K7hewtrug64100pieUQS/nSHl0Bewf5Fczl61c4rcy+eIxPojARUdpYTqREKe40PyvCmMKvghi64V0y0G5LxvHoJaQQJQppgVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6v+/lo3UJKSGyp6xzwb+JJraKDJ2/M3YDMnOVKOEe1c=;
 b=JN1ErOQ6X8hjp5O50BZkGG4PQrOP6kZAhXWm/zeigq3o8FJJuH2rN7OPfyb3/302X6acI5VS71gTp3rwM/WZqg7ryTCRSpLWBtzd+cQMDnGCjRYsYnxTC3inJj/dL+H1e3LqRuljo2U7bkuY8hcd/j9ZbcZZHhN0jFLVy/1B8rDa7PsCScrbsc5VK1zGy8uSL4Xh8CCHGgSWe8KjTu2Oe2sZuyHV1hwprIX19v758KOhdNZMbNcEvAqdr5JZhoGLOPSO+AwytCCAPmLHE5kZOaY+5tf4NMbXbIfqFbsOO2UR6H/7GfOPqLG9b2ekHKu+v3fcaqEZ2ZB+P4mmHwjiNg==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by CH2PR02MB6522.namprd02.prod.outlook.com (2603:10b6:610:36::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 07:13:28 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:13:28 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "zhao1.liu@intel.com"
 <zhao1.liu@intel.com>, "mtosatti@redhat.com" <mtosatti@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "shivansh.dhiman@amd.com" <shivansh.dhiman@amd.com>,
 "babu.moger@amd.com" <babu.moger@amd.com>
Subject: Re: [PATCH 5/6] target/i386: Add EPYC-Turin-v3 CPU model
Thread-Topic: [PATCH 5/6] target/i386: Add EPYC-Turin-v3 CPU model
Thread-Index: AQHdi5qewEsUwtVs8k6Fm33utVHyMA==
Date: Mon, 14 Dec 2026 07:13:28 +0000
Message-ID: <64034548-B8C3-401E-B99D-D5BF3C8C2388@nutanix.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-6-Benjamin.Cheatham@amd.com>
In-Reply-To: <20261029195623.2209-6-Benjamin.Cheatham@amd.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|CH2PR02MB6522:EE_
x-ms-office365-filtering-correlation-id: 9f785110-92ef-4674-9c8a-08df59b1c086
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|38070700021|18002099003|22082099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: BHhNjsM7wH22RtFPwjAo1hMx65eHmyjaFjlEuXZtRagtSmAasL/62Keoph/1N3AHoRlPeCog7MTK9AtzlTnw9vT6JwpKdA7k5lcu8yaRbfEPVjY+Mjg5QnjSl33elVVNgSyoP7MHr4knlDk0kSWxIk7HUEWLKQFhvIRQ8k0uQtJPq4k0ser3BeqqN40WWlKD7NWP1B1ZBRrSdrNya45BSZ+Fj9maKP0HJAiQHTXM+LzFeD7jHIWyctuxQV4Vw1B9rgTe5dhXyclkv3PWk3cB4SLNKEkokb4+nP2cOj52+GhSx4sMjxN1MLMsTnxnWqSRQZ8hEGFLbPabHUBc7/49AvBufXHGfIDlZnwduzK8Xl7OfxhircdUirP44jxZGsSlQnASHWUFUeZPeCiznoK/dmHXa1moU0nnZRrLK41KO0Rzva2t61p4TdJYXuep9/PdH/rMI7lL7WQ/iTkEAzB+0XHMqAr1ZM70FppWmLTIrPNjgba6r6Ao+Th/DAJU+aTHvX0s/yAFc7jRIyS2QyD325m04NBc1PUMf5l+b1qeKPk/OOI9+OMGXwkc0/uIuLyB/3UVUAnPfdG16B6K4NQY2Xx8pRdnHhZcJtFCFlpg97IvqOzJ4sQNiXznGshf/u1nV4NhkDm9HQHYj/rRXbUt/d+Kn4W7P1G9tPoX3YpGQBCvz8nnYtUEIDIRnoo340m7tuCrsggelEgfWriGFKhP7PaBHJ6ER8fsTaIhibq5UQ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WHVjdkhrWW9LOUxJNWpFQnBTYlV3b01sdFNDcTJUYVdHaDY1WGM3d1NIRlN0?=
 =?utf-8?B?d1ZSSld4S2VGajdKdFVvb3pEcnFMNW5jajFKeE0wbVFsVWNDU0RyNk9IYjQx?=
 =?utf-8?B?Q3Vid1VhMmZPbGgzaU5NQm5yMi80N28zTFFDT0tESml2TE1iTUlTUm1SdGow?=
 =?utf-8?B?OG5TK0xXdU9qRGZEbXcvWWhkQTNyRjdCNzNSOTBKVFhRd1A5N1ZZdnl6WWlS?=
 =?utf-8?B?R1A1RUVyNzFsL2F1Wkh1eXIxWU9HK1JuZkZIaWk1VDNoNTJUcU5DaXBIY3FX?=
 =?utf-8?B?ckhqdGcwMFpmOTd3VjNVUEsxL2JKdm1oalB0cGZyTlJXV1gyaS9PWEpvcXRj?=
 =?utf-8?B?cGxKb083YU56STVEbWJMaWlHSkcvSTBuU3Y5RU94SVlDbHRBYUF3T1JJK0ZM?=
 =?utf-8?B?SVRIR0ZiVitHaldTeW5YUzYrVXlqcjRIeWFjRlI3MlhZc3pQWHpnS2NiTnBV?=
 =?utf-8?B?aWE5NGRGNHNFY2xrYjEvSjRzbDllaC9HZXF3WDRpajFmY3A0QTVjNlN0bkdz?=
 =?utf-8?B?UmJVNnFaekhUT1RDV2J2SGRFdW5zSmNKSGhDNlk3dFJEajNTZFJkM3VMRktt?=
 =?utf-8?B?M0E3aC9wUnBHMnRGUHVTZ2RUQVN4dEJDRWx1MzdQVWxSaDFQRUpBdm1tMm8y?=
 =?utf-8?B?enZpUHFUdTJDMndiZnA2aTg2R2xueThvQS9BY1lZaE9SVEc2K05TejdWSnZG?=
 =?utf-8?B?b0hxb2Z0Z1ZjbnFtNTQ0R2RKNVp4bHJiZEZhWUFOUld6dFBUMmV2YnFsK0d0?=
 =?utf-8?B?NDRucThqODQ1bmF5Vlo5NXpmYjZkdElrU1BvMEg0ZTBDSFJ4TloyRlV6S0NT?=
 =?utf-8?B?V2trajg1ZEIrWGdlQ2U3RFNKTGZsdnJNRjUrWU9kYjlpdUxJcExvWkZ6c3lw?=
 =?utf-8?B?MGI5MWZRVGlVaVF4bkxPR0pXbnltWWRkNVNrVnkzbXNuNFdYaFV3ejBsdGs2?=
 =?utf-8?B?UTd5Y2xMMW9LTWl0eThuejBJWlRBcVZFaVpIUVlQeUJ4TnhxcFcwZlRFWHJn?=
 =?utf-8?B?d3U1VG0wZjlpak5WeHN4allZd0pIaG1MZU54RmZqK3JEcDgvNFRTWEwzbWVk?=
 =?utf-8?B?NENHMUpFSGRWelJwMkRqanpwY21HTmdoenladFR6U2RSTEJPOFBOd2JWc0t1?=
 =?utf-8?B?R05DRTRjM3hqUDVuV1ZhVFJlaGkzMGRFZ3NoeVJ6cDBCQXZIdmtWeHFVVkli?=
 =?utf-8?B?K2VLcExjUkdrbVZRbExFUUhPTXQ3eWFkNExHbm1LTjdOTEkyOTU5a1RtQXlI?=
 =?utf-8?B?eTVYS1V6VmhyVkE2ZWI4UHQ2T0dmSmFLcXFsZGFyVFI0c1RvSzdtYlpqQVB3?=
 =?utf-8?B?bVd6S0FLYVZQT3RBcmhGcXJOamp0aHUrV2o4M1NVdE9XZWl5emh0R3JEeUpY?=
 =?utf-8?B?RkZCL3FKTE5vLzJDM09IRnBURDF5ZUFqaWZZZ3E2VCt2TW1iaEJMUW1KT21q?=
 =?utf-8?B?VEhCVElLQ0dCQ1ltdVl5VXh1dHVoV25hYkRYRSszR2hSSXl2V0I2bEZEOXpu?=
 =?utf-8?B?ZnF1OGpnZ2Rxa1krSi9HeS9yQmhZcWdXYkgxMnFaOFZSNDRpTVF5NFFLR2lL?=
 =?utf-8?B?bXZOTDVYemtzcHhURlMrRTg0ZUNEUW5kbngzajZJSHNXUUFqZ0x4NUJMZGM1?=
 =?utf-8?B?bzlGdHgrRllmY2lUbVJ0UTlDKzVpNm10UUc2cjAyZ01kY1RRRkNIVzJrU0ZE?=
 =?utf-8?B?TjdNWTFRb2xKZ2RLdnlEbGgyeVNNRWhRRWVvbTM0ejJnSnJ4US9LRkZHZ2U1?=
 =?utf-8?B?aXlZek4xOU1FcDArU3BCRkNLNW01UTA4MGxVZkNVTWxMUXkvODlKSWJSUEFn?=
 =?utf-8?B?enQ4WE04OCtqcmNNb1F6RDg1ZmZ6WDUxcGRtdUJFWHRleWdjMGp5VDd4V3Qz?=
 =?utf-8?B?ZStSSmZ0UHkrYlpxVG5LY1ArZUlVOVpPZFFLaDBmUis2czRGc1lVV1JLb3M2?=
 =?utf-8?B?Q210d1JnTHJOdGdFWjI4TnFxRGhVUjJtQUpvM1p4b0VzVS9uMVp4b2Z3SS9a?=
 =?utf-8?B?KzIwNktaTWgwUkpZWVc0d2V3b0RXQnlFOFJMKzVsK3k3eU9OVHZPczRFQkZn?=
 =?utf-8?B?MkdISEt0eStjSGdvVUYyMC9PdHJvdXNaRHJQU2ZtcW9hQnRDQ2QyYnFwY2Nl?=
 =?utf-8?B?dFp0cUxobUZmTTRydDBHaUY5b1V2Sjl5bjc1UWNuelhva2RVRG15dUJKRDNS?=
 =?utf-8?B?UWFLVmpIcHBJbUs2aXlyWExjWlpOQ2hJZ1o2dHBOM1lnclRzcWo0THpNQW9I?=
 =?utf-8?B?c0RtdjI0ZGNFQ0U4OEt3Tm5TS2pUcWxmejlpdHdESWkxNHBqcjR2UlR2Z0No?=
 =?utf-8?B?am15eEZBMUtUZ3lvNDd5dnNIWVhZbjFGYU9oTURhYUJjQ25WSXdZVWJyQzAz?=
 =?utf-8?Q?lRL8pxuwv78mUHT8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <229744B72BF3864E8E7F60F8453D983D@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KIw09L8NH/sG4qU2Vcyx6O4lZ9C11dcHQYJBUqalpIjUXXz18aPzKer2nMFW+cZdMBsOLUGFpRTWR/XBIKV9KcXsZVtdS09Cu1aCdfhMOoLjlPS2ti1tg57H5wHn0NKy4dan4qAXBq84YwoLgElKyaWwcJmE3IS+vF+jz6teQtYTVrBeEbMyLrXamuY7Yf3fG60ezji8g097bNX+FggKttNcHPL6WGqw3uzUmKAHWU8ZsGe7vPZykyHP9A2lE4ELCdU+mniX5g2vxUC3jS+4EGfq3eeSOn/7zXjWBy+Kj5qplp3cFN/vQXbtsX7DSOvgZeDLXI9SJndWehMqX7/fAA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f785110-92ef-4674-9c8a-08df59b1c086
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:13:28.3912 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 31a+m09Y7keqQ24W1ulEi4+P3YgpLh0AzI+tcrdFfqf3nGYlcyB+Q7AIa116cqvMiYzHMH1xz4eDyu4yGSGOdCkOI+CGNE08j1/LNZxTH/s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR02MB6522
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX745dYMP+KoEj
 5dJjlAKh12xP1KQqyUUB+9wCLhqrdcWbwckTRRUQTPQt3w1qx9Mtt3sCYSz8hnNoFXt+AVa7Ek6
 NkPi23jJ0IWOTL5aoHllDtw0aWdVGDU=
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b1f971a cx=c_pps
 a=1ZUOSWNADGb7hvfJlxUA6A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22 a=zd2uoN0lAAAA:8
 a=pr97LHQP5XoCjJzN_QIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: BaOkD3x4LVBTy9iGJeNUIyK7OCXxl2Zr
X-Proofpoint-GUID: BaOkD3x4LVBTy9iGJeNUIyK7OCXxl2Zr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX/4R8kQcsPeE4
 5pbjv6jim29rdMiNH+4OXBb5nQppbi21kR+jAVDZaLz70vWPwal1WHCICH++abBmd7BJ+G94TTu
 45mdgEt9Ftwnt6oY63SWROUIqY6IwVjveZ/b3s27b0ymfmi81LmHQ3omkYuBOxiSPUoOK3x8L5X
 L1AMWWDPWEj64PYAVIM2stBlwUQ4wO/XXD1l4Pj+gr2X8SVrEHiK66OrYK1U5eJSppNECI/JUkE
 tcBwxVT4Pu2B2Jdq3tJK4uLBfqxvgF+XSpbgKEAavn8eDC8V7wr0JxTvOPbgEmWQjJpO0IiNvlP
 MrwEaW2qS5dyElDrItIS9NlcuRkS6u7Z1znXcFsadFnF90X+dSZn7TFIcw3o/s1ZHZv5SLtj6Wd
 jcvzKognPKa8ZOCc8fkRbclji2X+1DIDyEBwfgMZhiOYHXvshjr5sQprYfynr8Iswgd9VRCnH69
 0GtdPds3tM4tbyktD7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMzAgT2N0IDIwMjYsIGF0IDE6MjbigK9BTSwgQmVuIENoZWF0aGFtIDxCZW5qYW1p
bi5DaGVhdGhhbUBhbWQuY29tPiB3cm90ZToNCj4gDQo+IFRoZSBmb2xsb3dpbmcgZmVhdHVyZXMg
YXJlIHN1cHBvcnRlZCBieSBUdXJpbiBidXQgd2VyZSBsYWNraW5nIEtWTS9RRU1VDQo+IHN1cHBv
cnQgdW50aWwgbm93Og0KPiAtIFRTQ19BREpVU1QNCj4gLSBDRVRfU1MgKFNoYWRvdyBzdGFjaykN
Cj4gLSBFUkFQUw0KPiAtIEJVU0xPQ0tfREVURUNUDQoNCkhpLA0KDQpJcyBDUFVJRF83XzBfRURY
X0ZMVVNIX0wxRCAoImZsdXNoLWwxZOKAnSkgaW50ZW50aW9uYWxseSBub3QgYWRkZWQ/IEJlY2F1
c2UsIEkgc2VlIGl0DQpiZWluZyBzdXBwb3J0ZWQgb24gVHVyaW4gaG9zdCBJIGhhdmUgYWNjZXNz
IHRvLg0KDQpUaGFua3MsDQpLaHVzaGl0DQo+IEFkZCBhIG5ldyBFUFlDLVR1cmluIHZlcnNpb24g
d2l0aCB0aGVzZSBmZWF0dXJlcyBlbmFibGVkLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQmVuIENo
ZWF0aGFtIDxCZW5qYW1pbi5DaGVhdGhhbUBhbWQuY29tPg0KPiAtLS0NCj4gdGFyZ2V0L2kzODYv
Y3B1LmMgfCAxMiArKysrKysrKysrKysNCj4gMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMo
KykNCj4gDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvaTM4Ni9jcHUuYyBiL3RhcmdldC9pMzg2L2Nw
dS5jDQo+IGluZGV4IDg4MDU2NTdmMDFkZS4uNjlmNmJiYjJlOTliIDEwMDY0NA0KPiAtLS0gYS90
YXJnZXQvaTM4Ni9jcHUuYw0KPiArKysgYi90YXJnZXQvaTM4Ni9jcHUuYw0KPiBAQCAtNzMwNyw2
ICs3MzA3LDE4IEBAIHN0YXRpYyBjb25zdCBYODZDUFVEZWZpbml0aW9uIGJ1aWx0aW5feDg2X2Rl
ZnNbXSA9IHsNCj4gICAgICAgICAgICAgICAgIH0sDQo+ICAgICAgICAgICAgICAgICAuY2FjaGVf
aW5mbyA9ICZlcHljX3R1cmluX2NhY2hlX2luZm8NCj4gICAgICAgICAgICAgfSwNCj4gKyAgICAg
ICAgICAgIHsNCj4gKyAgICAgICAgICAgICAgICAudmVyc2lvbiA9IDMsDQo+ICsgICAgICAgICAg
ICAgICAgLnByb3BzID0gKFByb3BWYWx1ZVtdKSB7DQo+ICsgICAgICAgICAgICAgICAgICAgIHsg
InRzYy1hZGp1c3QiLCAib24iIH0sDQo+ICsgICAgICAgICAgICAgICAgICAgIHsgImNldC1zcyIs
ICJvbiIgfSwNCj4gKyAgICAgICAgICAgICAgICAgICAgeyAiZXJhcHMiLCAib24iIH0sDQo+ICsg
ICAgICAgICAgICAgICAgICAgIHsgImJ1cy1sb2NrLWRldGVjdCIsICJvbiIgfSwNCj4gKyAgICAg
ICAgICAgICAgICAgICAgeyAibW9kZWwtaWQiLA0KPiArICAgICAgICAgICAgICAgICAgICAgICJB
TUQgRVBZQy1UdXJpbi12MyBQcm9jZXNzb3IiIH0sDQo+ICsgICAgICAgICAgICAgICAgICAgIHsg
LyogZW5kIG9mIGxpc3QgKi8gfQ0KPiArICAgICAgICAgICAgICAgfSwNCj4gKyAgICAgICAgICAg
IH0sDQo+ICAgICAgICAgICAgIHsgLyogZW5kIG9mIGxpc3QgKi8gfQ0KPiAgICAgICAgIH0NCj4g
ICAgIH0sDQo+IC0tIA0KPiAyLjUzLjANCj4gDQo+IA0KPiANCg0K

