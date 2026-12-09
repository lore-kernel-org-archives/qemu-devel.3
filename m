Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAF7606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=uYPWuIwj;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=iBHV0941
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbDwj-0003Pz-PU; Wed, 09 Dec 2026 04:26:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbDwh-0003Pk-B7; Wed, 09 Dec 2026 04:26:43 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbDwe-0001SU-Ol; Wed, 09 Dec 2026 04:26:43 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B97bbig1628295; Wed, 9 Dec 2026 01:26:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=8e0yGPCs+zOIPTv8RRpyp3rvOs2wjy/vvwJ5w3UsB
 w4=; b=uYPWuIwjXSHWBDB/5BI5kkzCrBPYFCU6VvFQj8HKtUMav6fLUO9CwRji9
 uAo+67Uo5g69m9G4typ4SRO5tlIeN9RUeDTM1cMPDAvVgwzRKJvWp+ziugVc1qY+
 X/BIJGCOJc29+1ImVa3jxh+GMcYqrwLOdr3ZHaj5J8pKlGQnXE6c7XPbYKM/yBBD
 vJVWuN+lBNyVZ4l+SDpB/8Y4IltbyDu4MYxzdF1KKN1J1YSPYQCCPDEJGi53wrDT
 TQ9ALcdyWzdA95bVHjP2SLgO50fnAQZZCIwRw3q7lHR96zHyKoNvaVdMUZ9HvTEP
 Z2EYBpxy84z/JzYhpMyQnDvkR99bg==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022093.outbound.protection.outlook.com [52.101.53.93])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqmbcuf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 01:26:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZDC0FBYp2lKLxQnZuCrDzlMVQGJul0Pwjwtm4y6qZRIklwP1MN2ybQcefymtoFrAIo5u5W+SO9w2aVoud6DmOP3B1yavguSLA2Z7O2HYYIxzTPLNlFfypTrPdo4bul0LqTt7QiqsgvgG+eW1+1zfGBSvQ7oASZYBC7eawAUPe4u5c75zEvRn8A18TAWWKxAqIEBDxGOjvD3cQ3zhVvm+flFfMNGNy6LFl09J26oVKZZ8jCJtKCv3+rSCRc0g1nnb4toHaCg0U1uC/tOhUliaalSsxWAinwz0ao/rZqdViZ6yCEzJZrfkS2doFOHyDRyhCq5PWdL91KIcHuMRucENCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8e0yGPCs+zOIPTv8RRpyp3rvOs2wjy/vvwJ5w3UsBw4=;
 b=k6PsiJQhjRzYrG17RpSKtzLFzOTv7Tr6/8aAZwVG8E8NyArLu+ZWY6aUp17uWLi9iSR0P2xDz+6gAmk83usLLExGhL46ddnM3sKiwC38T6PgUwtvio0b86VwtUXIp7ApRyA17f0nLGbBYV9UuZZjYa13EmfYkOARTWW7feo3UNk88b0UC5+MoTpuvInpybBBd+iD9eFCHwYxpyRRhoBVGmZzl7Ik80JcwdE3T2Fz1dPbVEvZHDsHo060/R5pY4LAEU1M2iF47FsbgctytoSJ0aRGSvsjRpisZp77CNlpp4wp1GLdBv/zRqwKLUFE7utjc45I8oJ4GyfXqR4h1Jw/5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8e0yGPCs+zOIPTv8RRpyp3rvOs2wjy/vvwJ5w3UsBw4=;
 b=iBHV0941Z9vaOff6Z38Xc+9KvTTqcj0Q5xz4ecPPl0RegneKo+7utQnDaquQ7PsfqhVh5d+uwhvKKBF2Ea0/XuW3zVhP3fAC48sURgYsbkKsSE5h+GC9hYcX7eA/QCcukv3KsWCslMEjXB7B9wH/TU5IEHLAWXnAc/aIPsAD6X1VzPeQfk3Wzp+XUsEAILGf8RTysv4/HUxAF5wZY9CwAfvbBEyhUWelTftSUGWJWluUr/N0KirksfXUCi/YxrgfMEEfZy4T2DCeafQYdOUg24Fqz45XKnvoqkwLjdGxwwNTahur5BLMk73ppgP3ofinG6Vgx1AAGU/OShJnvIkCUg==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SN4PR02MB11746.namprd02.prod.outlook.com (2603:10b6:806:21c::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:26:31 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:26:30 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Markus Armbruster <armbru@pond.sub.org>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "eric.auger@redhat.com" <eric.auger@redhat.com>, "eric.auger.pro@gmail.com"
 <eric.auger.pro@gmail.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "eblake@redhat.com" <eblake@redhat.com>,
 "zhao1.liu@intel.com" <zhao1.liu@intel.com>, "cohuck@redhat.com"
 <cohuck@redhat.com>, "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "mbawa@redhat.com" <mbawa@redhat.com>, Shaju Abraham
 <shaju.abraham@nutanix.com>, "jsnow@redhat.com" <jsnow@redhat.com>,
 "crosa@redhat.com" <crosa@redhat.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM vCPU
 init features
Thread-Topic: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM
 vCPU init features
Thread-Index: AQHdhypfEoTY+snyD0WJhHIuZYehhLdUYMhagAAPlgA=
Date: Wed, 9 Dec 2026 09:26:30 +0000
Message-ID: <7DC79AC3-5A04-4704-BB7B-B00AF6AC2836@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-6-khushit.shah@nutanix.com>
 <87cxraonz5.fsf@pond.sub.org>
In-Reply-To: <87cxraonz5.fsf@pond.sub.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|SN4PR02MB11746:EE_
x-ms-office365-filtering-correlation-id: faa41190-96a7-45dc-115a-08df55d6824e
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|261009221727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info: jBZcWA8j78SZMNhKoqr2pKIS9idxyaAxYhy49ghc0WHLXCZMzt/jTb2yfHJPGzHX1eAiNWlqQo9dj6r3lraNnb+aWeraXzv8QqntTDzxB01cZwGhk2aHsd5oV4Jm06yPl71WRBiSFG5MrnW65G71wvDK0mgZW+7GtDX34ZBj9l79Y9hlSRok7v3bdQOXJqq/3GfUJSoLFwhoFfXBh6Z/Yg2leOJiO4Ny5JmbQhRH08HDZuVRNIex4X1YjkIkZVR76+tB9VMcX7t7n2x430ANi0znWY3cGJQ/vrz4eT+pNnUAQQBeeDH4cG/3igsnUitlAPT3xgmrhu3WaM+VRQjwRC2PjGhbS43diHpQafLTfxVYNf4vnIPve7jj97MctYvaBmxT6bE6CLJ01iTKTVhN8SU/8kqEJR2wgkobC/jrRrIQWRcsridG6rMoMM1tosozu6WnqrcGG36s5x9Gl3vORzVG0U8AdGchuuc3nB0jts/MpxdGdBKj1RYIeZ0FK3N5i44YZhoyyIeHyS1caXzpG7rSm4ph45ojq2IoN6boS7VzYui3YT8/iuHaUJ/0lx3wzk64OMBZV6/dJgBiZ7mpZ1RP+mjL2P7ozf0cUTL2TzwtkZn9nJGen/DWT0mqY/ZtRdHM4/+QgSOG/x0To4bhBzcmopfpSsaSIPft5wASn2ij31U2yR6W3ay2HcFQvuJb1QEjK/YTcjiBSAOBY0B2SuRLxlB4IvxPp5xgDG5ONHc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(261009221727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U1VQdENoRVIrcFBETjJOZ2p5d3RVdGFtWEdOSXFJaXRXbzZ3dlRyaVYwME12?=
 =?utf-8?B?OWhJSHRjTFN0OEYrWDBWdTFJaDd1M25TNHZqY24valRFKzFkMGFYNjFPbWxV?=
 =?utf-8?B?L00vd09nVGpONERyQTdhUnFMdGltMFhqYVpnZVVTZzkwY3dINDBTdUU2UVgz?=
 =?utf-8?B?SlNScXdRbzdXMWpZR3FVeWNJeHJrengrVDMrVkc1MC9paUNCbVo4OUkvQTFw?=
 =?utf-8?B?b3E0dzlDV1J0Y3ZxcVhXSVRjYVFKNHpoQXViT2xuMnNjbG50TTJTeDBXVHY3?=
 =?utf-8?B?d01oRDllZFlmejNETVo4V0o0U09iTlEzLzIwOVhTLzhiT2xRa2pveTFUcmYy?=
 =?utf-8?B?dHFLY25iWmwvYklmYS9jODRNTmk5VGtMMzFHOURzMW1ZdEZKTUI5eW9ISnl2?=
 =?utf-8?B?eTh6NitueGtPKzNzWFNhMXpLRmw5eURqS0FHN3ZHL3lHMHd2Ni9qQXdOUFha?=
 =?utf-8?B?enlVQVB5M0grZmNpdkdWa09pMDVZS0lkS0c1WG9rN1owY0dhTXArM2h0OXJt?=
 =?utf-8?B?cHJTQXhuNDJuVGc4ZG9SZ2szSWt2cHBQaWE3SjVQb21nWkF4bnNtZ1ZWVzNC?=
 =?utf-8?B?bWJHOGZKVnZsNzdrQ1J1T2Z1SSs5dFNZYzRrMGkwbTRHTEZ2QzgveGg3Mklz?=
 =?utf-8?B?aWtjWTVDSm1LZHQ1ODVKUkVRQ21PUmJHSVlGK1dUUWNoR0t5OWNRdVdVUlhk?=
 =?utf-8?B?c2hzNzRobStKdDZXSjZXWERpUlVidWkxRDVLd09DMHZJbHNuZ0xzT0tiSkJm?=
 =?utf-8?B?V1NLQVh2VWh6bmttRktLKzBUUUYyUjluekJYNHpQeEJJV2lRWjFFZUlLV3Vk?=
 =?utf-8?B?WjBhSEdxUWlCOHFyb0txdUlGZlVUNGd1VDhhaS9zeDk5bnlsK1ZzNFE2ajVF?=
 =?utf-8?B?ekRwOXBldTJrRGpFMzNHdVNQTDFZb3Qra1FsRVBId0NuZDZ0Kys3Y21QNDFj?=
 =?utf-8?B?WExPVkpJcGFJRlVSZGlwU2I2NTZQWFlDdlRHb3VLcWVrNm4wY0J3S1Vqandv?=
 =?utf-8?B?Q2JVT3hGNnBlREFqVHhrSEI4UTRjMENrUURWTUVsMkFhbzhSQW80K0ZYM3dR?=
 =?utf-8?B?RUdxRFA3bVRrcHQyVHJQMjB6UUNkZHJqc3llMkJZUnhJZVJBcHlIT1Q3NnY1?=
 =?utf-8?B?SXlpcnR3U1FGNUdGN3UySGJvaEo2WDFHN3IwRXlxbTNicmhoVkUvcnp3OGZY?=
 =?utf-8?B?UGRtcU1CTm5jSHVvQWNOQjhaRDBwaS9Hd3lYUGJ3WjhrVlJQUkJkOUZiaFZM?=
 =?utf-8?B?Q3krNHZnMEtNWnJETjZaMGk3eUVIeEpvdHVyc3I2NDJha0VSUm82bEVueEVm?=
 =?utf-8?B?U3FYTGErTEhSMjZtd3BuMmFoMnpmRjF5RnkwdHpvZEFFSW11YnZWb29pZUhK?=
 =?utf-8?B?dHhlMC81eUlXYnNoMnIvQnRJMjlwbCt4Qi9VeFBCT2hwMkRTRjQvSW5KVUtG?=
 =?utf-8?B?WTR6V2hWNTh6R0tXRHU4R2lSSUx1R21XZ0ZaUzBGWmw0b2gzWG4yRkw1dCtx?=
 =?utf-8?B?VVFpRDJURTB5emlZMXJwUVBraDF3WGRhNlRyT3BqZEVKWmM2MnZxSHZySTZL?=
 =?utf-8?B?MTRsTUs3MUR1WHQxbE9QRmQvNzFhSTFUZ2d4MnZGUHRRTGV0S2lqT1RWMmQx?=
 =?utf-8?B?cTh0bW5LS2o4Y0xuMExDSGRiV053TVFQUUpKb2dJVnlMWlpIcjhQMkdVMWdj?=
 =?utf-8?B?OW9TeWtjdUFoZzVVaWdJMDFwdG1HbmY0R3BtTTZ6L0hSSjFyM1AvWUw0SVdD?=
 =?utf-8?B?YTJXL2pnSndGVDZuSkxjUHZQSWJJT29aWkNTV203L0ZUcW9CYytZbnJyTlcx?=
 =?utf-8?B?MEovbUErR2JBRkQ1QytNTVJoTUg4MXg0YkViWnhiNjI2MEhZeVo1N2s1VzZk?=
 =?utf-8?B?NUU2eWdCb1QzSTFFZk44R0ZaYU5pcEFEclhRUVJPckR6b0g1UElBSDdtN1Mv?=
 =?utf-8?B?TG55TGJPMnA5L2phekp6bGN6QTBRb2hkVHQrY2VVZ0tlQ05DeUhEZ0hoWGVM?=
 =?utf-8?B?Y05BTEJCS1VQL05BRVFydGN3alMrZG13VkNlUjI2SW5EUGJpN0VmeEJSaDB3?=
 =?utf-8?B?NFk1b0xPbjl0a1N5a0RHcy9YQk9NTXdsaWlqMTdkVHJmU0I2Wm44MHNjNDRt?=
 =?utf-8?B?QmFaRFYvZzVZUy9aYmxucEtSd2NHYWg1TmJkUDR2MlAyQi94SENuVHp1S0RS?=
 =?utf-8?B?NTU5d2NMWCt6VjMwR3F2cVRHNTRtR0JaUFZHYm5SREsvdHoveE5qZUZvQ1My?=
 =?utf-8?B?UmlPb2Q5T3pWcXRRZ01mU3duU2Y4WFIwSmNXQ2VEN045ZU5zazVHRGRFcm5F?=
 =?utf-8?B?RU5kV1VnMlo0MUZQZTZyQ080MFlyTUFxTXJSUnVONzRYSTJ3d1l2SE54M2Nz?=
 =?utf-8?Q?TiO7nQwx6AgHdypI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3EC8E3A4CCF5B0468E29055CDEF66E19@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hOkuvvbMSx2fm49NxkEfxpqdnzSLh1FQZZo4bSl3dSq3+d76m5tXr/b83S1h8kFMfzePLVLkuUZdoUFzuPfRm3PAg3H6Y3oH7ey7NK2Lfa1IbsjAXYyu6qDGRmZ4RQIzXgeuj16ubNJrg1LRTYCPonrBzu9LE+/JxT+S/TtDZH8KBBIJ2E0dwWZKmcnmatA0ms6AIFLrd7sWRrNhN5JnMbtSpgHRoV9rmPcfAdjXnstSZgk5FgmHGiMGsSArH5vkC5kXGUHipjE4itV3webcox+x0KhDShr4stEDekdYLZ0ewifIjKGwyw8bl9Mtz8glbkppMsGwxf2BH2nPI/68kg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faa41190-96a7-45dc-115a-08df55d6824e
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:26:30.6877 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vg9OLrngUJJJnQ6JWPLhwxxI8xFkeMGwx8Hflypd6VoPIsPZzAybNV4+5u7ra8hHJ6m322hQ5/l3Py0TuhaQkDjstruoM1plrnWdqNE9jAE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR02MB11746
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX7vQCQgxBSllw
 rDgfPo/RpgBJ41x22yhLVDhAwuGywJk/7WZt6w0SvLCAzJ4QO0M8GQYCGNQ6MChiOu4upeE4DgH
 YAaOSeZOFe2NSmetkRBD84x+J5T31u3bWvvbydfhw5HPL1WMDqyTndjvRN9EWRfyEVfLbI33+3Q
 jKFdIPjuOaAwJaAs6qJOXvWPNu8mx122soQ9D/tsUGPnN6d9jxG3zBdtwKnT2xPzArhIjOgA1hC
 DhdecXVfjwcTzYmzBh8hXJrhtvQcVPOle/XF+0JWI/iArija1DNmfu3w2t7csGN98oUYlkYTCi6
 L1X0XX9yL/hVpKN5W9QwfRBZdRjLssJ+mP2qWXkeSjQotv57AM1S18xj5p4qp6hDo/3jcmthY11
 CKfAR944PxjK4mwpVcO5DLAvhv7wQv2uHPN3xnhk6lTq35ft7Yma8NGRRbMpp+ZbzMA5HecZ9+p
 +X3osYLCD9cHktf5n8g==
X-Proofpoint-ORIG-GUID: b0wGN9h6LqtpXtBDCP6EkN0-Z0Trfin6
X-Proofpoint-GUID: b0wGN9h6LqtpXtBDCP6EkN0-Z0Trfin6
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b191eca cx=c_pps
 a=F9xFoPyAMX64h5WOW3qpxA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22 a=ZiMIAIO6AAAA:8
 a=64Cc0HZtAAAA:8 a=ii35Szr2cd1JkxCFXrIA:9 a=QEXdDO2ut3YA:10
 a=KohFQSMcaiS2QNUyYz07:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX9+EfeGVS3zvn
 sY6MIqwKYIwOE/dzyJockVlKN7QE6dgCuT/EqcdrDvlHYCXFmqOmIkRTTmo/XQL2+SL8PQG+sBG
 it4hFebNqjkIQi5Id6NRpFLnw/jOoeQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gOSBEZWMgMjAyNiwgYXQgMjowMOKAr1BNLCBNYXJrdXMgQXJtYnJ1c3RlciA8YXJt
YnJ1QHBvbmQuc3ViLm9yZz4gd3JvdGU6DQo+IA0KPiAhLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLXwNCj4gIENBVVRJT046
IEV4dGVybmFsIEVtYWlsDQo+IA0KPiB8LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSENCj4gDQo+IEtodXNoaXQgU2hhaCA8
a2h1c2hpdC5zaGFoQG51dGFuaXguY29tPiB3cml0ZXM6DQo+IA0KPj4gTGVnYWN5IENQVSBwcm9w
ZXJ0aWVzIHN1Y2ggYXMgcG11LCBwYXV0aCBhbmQgc3ZlIGRldGVybWluZSB3aGljaA0KPj4gZmVh
dHVyZSBmbGFncyBRRU1VIHBhc3NlcyB0byBLVk1fQVJNX1ZDUFVfSU5JVC4gVGhlc2UgZmVhdHVy
ZXMgYXJlDQo+PiBlbmFibGVkIGluIEtWTSB0aHJvdWdoIHRob3NlIGluaXQgZmxhZ3MsIGFuZCBj
dXJyZW50bHkgU1lTUkVHXyBwcm9wcw0KPj4gYXJlIG9ubHkgYXBwbGllZCB0byBLVk0gYWZ0ZXIg
dGhlIHZDUFUgaGFzIGJlZW4gY3JlYXRlZCwgc28gdGhleSBjYW5ub3QNCj4+IGFmZmVjdCB0aGVz
ZSBmbGFncy4NCj4+IA0KPj4gVGhpcyBpcyBhbiBlZmZvcnQgaW4gZ2VuZXJhbGl6aW5nIFNZU1JF
R18gaW5mcmEgYXMgdGhhdCBzZWVtcyB0byBiZSB0aGUNCj4+IGZ1dHVyZSB3aGlsZSBhbHNvIGhl
bHBpbmcgbmFtZWQgQ1BVIG1vZGVscyBhcyB0aGV5IHN0cnVnZ2xlIHdpdGggdGhlc2UNCj4+IGtp
bmRzIG9mIGZpZWxkcyBhcyB0aGV5IHJlYWxseSBkbyBuZWVkIHRvIHByb3ZpZGUgYSBmaWVsZCB2
YWx1ZSBhbmQgbm90DQo+PiBjb2Fyc2UtZ3JhaW5lZCBsZWdhY3kgcHJvcGVydHkgc3RhdGUuDQo+
PiANCj4+IFRvIGFjaGlldmUgdGhpcywgYmVmb3JlIHRoZSBhYXJjaDY0IENQVSBmZWF0dXJlcyBh
cmUgZmluYWxpemVkLCBwZWVrDQo+PiBpbnRvIHRoZSBzZXQgU1lTUkVHXyBwcm9wcyBhbmQgc3lu
YyBsZWdhY3kgcHJvcGVydHkgc3RhdGUgdG8gdGhlbS4NCj4+IEhlbmNlLCBpZiBzZXQsIFNZU1JF
R18gcHJvcHMgd2lsbCB0YWtlIHByZWNlZGVuY2Ugb3ZlciB0aGUgbGVnYWN5IHByb3BzLg0KPj4g
DQo+PiBOb3RlLCB0aGF0IHRoaXMgaXMgb25seSBmb3IgLWNwdSBwcm9wZXJ0aWVzIGFuZCBub3Qg
LW1hY2hpbmUgcHJvcGVydGllcw0KPj4gKG10ZSwgdmlydHVhbGl6YXRpb24pLiBMZWdhY3kgbWFj
aGluZSBwcm9wZXJ0aWVzIGFyZSBzdGlsbA0KPj4gYXV0aG9yaXRhdGl2ZSBhbmQgY29uZmxpY3Rp
bmcgU1lTUkVHXyB2YWx1ZXMgYXJlIHJlamVjdGVkIGluIHRoYXQgY2FzZS4NCj4+IA0KPj4gRXhh
bXBsZXMgd2l0aCBLVk0gYW5kIC1jcHUgaG9zdDoNCj4+ICBwbXU9b24vb2ZmLHBhdXRoPW9uL29m
ZixzdmU9b24vb2ZmDQo+PiAgICAtPiB3b3JrcyBzYW1lIGFzIGJlZm9yZQ0KPj4gDQo+PiAgcG11
PW9mZixTWVNSRUdfSURfQUE2NERGUjBfRUwxX1BNVVZlcj0xDQo+PiAgICAtPiBQTVUgaXMgZW5h
YmxlZA0KPj4gDQo+PiAgU1lTUkVHX0lEX0FBNjRJU0FSMV9FTDFfQVBBPTAsU1lTUkVHX0lEX0FB
NjRJU0FSMV9FTDFfR1BBPTANCj4+ICAgIC0+IHBhdXRoIGlzIGRpc2FibGVkLCBvbiBhIGhvc3Qg
aW1wbGVtZW50aW5nIFFBUk1BNQ0KPj4gDQo+PiAgU1lTUkVHX0lEX0FBNjRQRlIwX0VMMV9TVkU9
MA0KPj4gICAgLT4gU1ZFIGlzIGRpc2FibGVkDQo+PiANCj4+IHF1ZXJ5LWNwdS1tb2RlbC1leHBh
bnNpb24gbm93IGFsc28gc2V0cyBTWVNSRUdfIHByb3BzIGJlZm9yZSBmaW5hbGl6ZQ0KPj4gZm9y
IHRoZXNlIFNZU1JFR18gcHJvcHMgdG8gdGFrZSBlZmZlY3QuDQo+PiANCj4+IFNpZ25lZC1vZmYt
Ynk6IEtodXNoaXQgU2hhaCA8a2h1c2hpdC5zaGFoQG51dGFuaXguY29tPg0KPiANCj4gRG9lcyBu
b3QgbGluayBmb3IgbWU6DQo+IA0KPiBbNzU4OS83NTkxXSBMaW5raW5nIHRhcmdldCB0ZXN0cy91
bml0L3Rlc3QtbXVsdGktdGFyZ2V0DQo+IEZBSUxFRDogW2NvZGU9MV0gdGVzdHMvdW5pdC90ZXN0
LW11bHRpLXRhcmdldCANCj4gY2MgLW02NCBAdGVzdHMvdW5pdC90ZXN0LW11bHRpLXRhcmdldC5y
c3ANCj4gL3Vzci9iaW4vbGQ6IGxpYnN0dWJzX2FybS5hLnAvdGFyZ2V0X2FybV9jcHUzMi1zdHVi
cy5jLm86IGluIGZ1bmN0aW9uIGBhYXJjaDY0X2NwdV9zbWVfZmluYWxpemUnOg0KPiAvd29yay9h
cm1icnUvcWVtdS9ibGQvLi4vdGFyZ2V0L2FybS9jcHUzMi1zdHVicy5jOjg6IG11bHRpcGxlIGRl
ZmluaXRpb24gb2YgYGFhcmNoNjRfY3B1X3NtZV9maW5hbGl6ZSc7IGxpYnFlbXUtYWFyY2g2NC1z
b2Z0bW11LmEucC90YXJnZXRfYXJtX2NwdTY0LmMubzovd29yay9hcm1icnUvcWVtdS9ibGQvLi4v
dGFyZ2V0L2FybS9jcHU2NC5jOjM1MjogZmlyc3QgZGVmaW5lZCBoZXJlDQo+IC91c3IvYmluL2xk
OiBsaWJzdHVic19hcm0uYS5wL3RhcmdldF9hcm1fY3B1MzItc3R1YnMuYy5vOiBpbiBmdW5jdGlv
biBgYWFyY2g2NF9jcHVfc3ZlX2ZpbmFsaXplJzoNCj4gL3dvcmsvYXJtYnJ1L3FlbXUvYmxkLy4u
L3RhcmdldC9hcm0vY3B1MzItc3R1YnMuYzoxMzogbXVsdGlwbGUgZGVmaW5pdGlvbiBvZiBgYWFy
Y2g2NF9jcHVfc3ZlX2ZpbmFsaXplJzsgbGlicWVtdS1hYXJjaDY0LXNvZnRtbXUuYS5wL3Rhcmdl
dF9hcm1fY3B1NjQuYy5vOi93b3JrL2FybWJydS9xZW11L2JsZC8uLi90YXJnZXQvYXJtL2NwdTY0
LmM6NzU6IGZpcnN0IGRlZmluZWQgaGVyZQ0KPiAvdXNyL2Jpbi9sZDogbGlic3R1YnNfYXJtLmEu
cC90YXJnZXRfYXJtX2NwdTMyLXN0dWJzLmMubzogaW4gZnVuY3Rpb24gYGFhcmNoNjRfY3B1X3Bh
dXRoX2ZpbmFsaXplJzoNCj4gL3dvcmsvYXJtYnJ1L3FlbXUvYmxkLy4uL3RhcmdldC9hcm0vY3B1
MzItc3R1YnMuYzoxODogbXVsdGlwbGUgZGVmaW5pdGlvbiBvZiBgYWFyY2g2NF9jcHVfcGF1dGhf
ZmluYWxpemUnOyBsaWJxZW11LWFhcmNoNjQtc29mdG1tdS5hLnAvdGFyZ2V0X2FybV9jcHU2NC5j
Lm86L3dvcmsvYXJtYnJ1L3FlbXUvYmxkLy4uL3RhcmdldC9hcm0vY3B1NjQuYzo1Njg6IGZpcnN0
IGRlZmluZWQgaGVyZQ0KPiAvdXNyL2Jpbi9sZDogbGlic3R1YnNfYXJtLmEucC90YXJnZXRfYXJt
X2NwdTMyLXN0dWJzLmMubzogaW4gZnVuY3Rpb24gYGFhcmNoNjRfY3B1X2xwYTJfZmluYWxpemUn
Og0KPiAvd29yay9hcm1icnUvcWVtdS9ibGQvLi4vdGFyZ2V0L2FybS9jcHUzMi1zdHVicy5jOjIz
OiBtdWx0aXBsZSBkZWZpbml0aW9uIG9mIGBhYXJjaDY0X2NwdV9scGEyX2ZpbmFsaXplJzsgbGli
cWVtdS1hYXJjaDY0LXNvZnRtbXUuYS5wL3RhcmdldF9hcm1fY3B1NjQuYy5vOi93b3JrL2FybWJy
dS9xZW11L2JsZC8uLi90YXJnZXQvYXJtL2NwdTY0LmM6NjkzOiBmaXJzdCBkZWZpbmVkIGhlcmUN
Cj4gL3Vzci9iaW4vbGQ6IGxpYnN0dWJzX2FybS5hLnAvdGFyZ2V0X2FybV9jcHUzMi1zdHVicy5j
Lm86IGluIGZ1bmN0aW9uIGBhYXJjaDY0X2NwdV9nZGJfcmVhZF9yZWdpc3Rlcic6DQo+IC93b3Jr
L2FybWJydS9xZW11L2JsZC8uLi90YXJnZXQvYXJtL2NwdTMyLXN0dWJzLmM6Mjg6IG11bHRpcGxl
IGRlZmluaXRpb24gb2YgYGFhcmNoNjRfY3B1X2dkYl9yZWFkX3JlZ2lzdGVyJzsgbGlic3lzdGVt
X2FybS5hLnAvdGFyZ2V0X2FybV9nZGJzdHViNjQuYy5vOi93b3JrL2FybWJydS9xZW11L2JsZC8u
Li90YXJnZXQvYXJtL2dkYnN0dWI2NC5jOjM2OiBmaXJzdCBkZWZpbmVkIGhlcmUNCj4gL3Vzci9i
aW4vbGQ6IGxpYnN0dWJzX2FybS5hLnAvdGFyZ2V0X2FybV9jcHUzMi1zdHVicy5jLm86IGluIGZ1
bmN0aW9uIGBhYXJjaDY0X2NwdV9nZGJfd3JpdGVfcmVnaXN0ZXInOg0KPiAvd29yay9hcm1icnUv
cWVtdS9ibGQvLi4vdGFyZ2V0L2FybS9jcHUzMi1zdHVicy5jOjMzOiBtdWx0aXBsZSBkZWZpbml0
aW9uIG9mIGBhYXJjaDY0X2NwdV9nZGJfd3JpdGVfcmVnaXN0ZXInOyBsaWJzeXN0ZW1fYXJtLmEu
cC90YXJnZXRfYXJtX2dkYnN0dWI2NC5jLm86L3dvcmsvYXJtYnJ1L3FlbXUvYmxkLy4uL3Rhcmdl
dC9hcm0vZ2Ric3R1YjY0LmM6NTg6IGZpcnN0IGRlZmluZWQgaGVyZQ0KPiAvdXNyL2Jpbi9sZDog
bGlic3R1YnNfYXJtLmEucC90YXJnZXRfYXJtX2NwdTMyLXN0dWJzLmMubzogaW4gZnVuY3Rpb24g
YGFhcmNoNjRfY3B1X3JlZ2lzdGVyX2dkYl9jb21tYW5kcyc6DQo+IC93b3JrL2FybWJydS9xZW11
L2JsZC8uLi90YXJnZXQvYXJtL2NwdTMyLXN0dWJzLmM6Mzk6IG11bHRpcGxlIGRlZmluaXRpb24g
b2YgYGFhcmNoNjRfY3B1X3JlZ2lzdGVyX2dkYl9jb21tYW5kcyc7IGxpYnN5c3RlbV9hcm0uYS5w
L3RhcmdldF9hcm1fZ2Ric3R1YjY0LmMubzovd29yay9hcm1icnUvcWVtdS9ibGQvLi4vdGFyZ2V0
L2FybS9nZGJzdHViNjQuYzo4NzM6IGZpcnN0IGRlZmluZWQgaGVyZQ0KPiAvdXNyL2Jpbi9sZDog
bGlic3R1YnNfYXJtLmEucC90YXJnZXRfYXJtX2NwdTMyLXN0dWJzLmMubzogaW4gZnVuY3Rpb24g
YGFhcmNoNjRfY3B1X3JlZ2lzdGVyX2dkYl9yZWdzX2Zvcl9mZWF0dXJlcyc6DQo+IC93b3JrL2Fy
bWJydS9xZW11L2JsZC8uLi90YXJnZXQvYXJtL2NwdTMyLXN0dWJzLmM6NDQ6IG11bHRpcGxlIGRl
ZmluaXRpb24gb2YgYGFhcmNoNjRfY3B1X3JlZ2lzdGVyX2dkYl9yZWdzX2Zvcl9mZWF0dXJlcyc7
IGxpYnN5c3RlbV9hcm0uYS5wL3RhcmdldF9hcm1fZ2Ric3R1YjY0LmMubzovd29yay9hcm1icnUv
cWVtdS9ibGQvLi4vdGFyZ2V0L2FybS9nZGJzdHViNjQuYzo4ODY6IGZpcnN0IGRlZmluZWQgaGVy
ZQ0KPiBjb2xsZWN0MjogZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBzdGF0dXMNCg0KV29ya3Mg
Zm9yIG1lIG9uIG15IGFybSBtYWNoaW5lLiBXaWxsIHRyeSBvbiBhbiB4ODYgb25lLg0KDQpUaGFu
a3MsDQpLaHVzaGl0

