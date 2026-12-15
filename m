Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5571606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=SUoj2HtQ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=KnPrnXYR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQPl-0001ZV-7M; Tue, 15 Dec 2026 06:09:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQPe-0001Xy-Qz; Tue, 15 Dec 2026 06:09:42 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQPa-0005lB-SI; Tue, 15 Dec 2026 06:09:42 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3IEY02978396; Tue, 15 Dec 2026 03:09:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=tfjM53BchgLh84pgSWJQHnAb5/RxhnKR1nPW1/yUG
 Hg=; b=SUoj2HtQjijXogVxuA9w5+iGvr6MyU/+oFIW6Tlnzj5klqyS3OVURs9XB
 7EFGbZG49tRWGJdj8ISugU1roz0/gHJptaYpS4ONXbtOqldfMt2m0svKOAheqoqB
 b3HpNbE0i11K82U/79RSsnemSpdsRByo1Nc2ML7lyKtrAMHFj3uLA4XGZlmXKRcp
 b1HtMAGYR3FTfr6TfGxT7ZYV3nMyrAKB1SsqlKDd3lIM7Bti1kSQjjYHjx1pYbGC
 uYvWp4RcwQ888e2O8Z2zSI6q1Vd9A6BSj4R+itJAZb2HhiL0zg0SYDiQjNqRjS3V
 i7O9jpHxLrdhj+zVpSpRxa/Saitow==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023098.outbound.protection.outlook.com
 [40.107.201.98])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjceb3g4f-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 03:09:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nYTsmmukfIMvR7PL9OkjtyGOvjbtp7ydomPBvtYAQ4ObdYY3G2ADDMCRita3TzpvzNeQDZPSFJm3IAcY1Y7EeHy13g/Z01OVhnVh7YEUQz00iGZ02aJaKG7A2oCaTMSMTMeZ20vTfkLZ4NWEo+q/1+ZaqBELrrPYOz2kpFNOhuZCEnPmjBlU9D+i/UN+Usc6q4AC7OGxPMLLusTK5vcpBwcFi+227OmfWURJjSoWc+dUqh99XDoUv+muZ8OFBTq5AAc5NYMTJHCe01h/sVHlfcxwFtpvEnZvXiBBJYCxaHw1Zon7X/ocIQkzFD4EFCc5t5jn8Pbzv9OxWMszZdbw3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tfjM53BchgLh84pgSWJQHnAb5/RxhnKR1nPW1/yUGHg=;
 b=gOeHSv+IOyhnuBS4Fqaz+JthE/rTMM//bC6ObeweptZt8rniSxFtwhj0k8JV+j3AJ45W5uiKjx+m28VzVvkbcuorZUHOvh2gLhg0SMgvqNWZlqWwNi+lBDLMMQopJZeDrLYdxdjmI3SU0yPHLv4VMNvcgNcuWwZqHQdFqZxtQAGgmU4HMkxZTioXoQwzEbxQdJqCIPYTEpdVQGC8IteeMNGTTB/1d2p5PlARGMeeWAT+3a1nTkNN4Uzk6149OW0FmYRedf6gxfEvFVUb3wEpgCEm1B1dvqQbnbLT07m9jbQ4i07uxyC9zBDzCyJA+BKxrT4KIsxeqBv9dS5t+eeluQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tfjM53BchgLh84pgSWJQHnAb5/RxhnKR1nPW1/yUGHg=;
 b=KnPrnXYRv0osH2TwIJ+QSsQ6owxk4EJInNnkNg3wet/7r9sW3mT1cVcev+uZCbg15UlxSJfOi6YR7NpoWdG09ZWX5bkvrqWyZFE7jdNiKYUB3r5fYD5UjjlCr1f64GpIeqU7VLBcZlucmmpDPQXYZ3gr2gD2HjVfM1SeH9Ml4mwL3HrYfjgllDSJirnPVjgGV1B48rP5oSDw5D0HDsCd8qjTxKZQo5UYu+biKvjy1Jo2DqaDq7lRk+68I+gDr8RPysoW+DWQ8+ccjP2W5TWZDWRQY/kaqzedzZoBwapgmLXAKYs779d/f01bD6FN8FAzZ4JiSMEgbpJSOUNeiA579A==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB894546.namprd02.prod.outlook.com (2603:10b6:5:31c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 11:09:32 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:09:32 +0000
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
Subject: Re: [PATCH v11 08/20] target/arm/kvm: Retrieve writable ID reg map
Thread-Topic: [PATCH v11 08/20] target/arm/kvm: Retrieve writable ID reg map
Thread-Index: AQHdg0lYO/gKAI+I3E+xkzus44sDFbdeAuWA
Date: Tue, 15 Dec 2026 11:09:32 +0000
Message-ID: <A390454E-5126-441A-B341-FE32877AB8D2@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-9-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-9-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|DM6PR02MB894546:EE_
x-ms-office365-filtering-correlation-id: 02acbb93-be90-419a-1be0-08df5a9be525
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|1800799024|366016|376014|23010399003|4143699003|56012099006|6133799003|38070700021|22082099003|18002099003|261021133027099003|261022105027099003|261021130227099003|261021135927099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261026130827099003|261022113327099003|261026140227099003|261021121427099003|261026135527099003|261026121527099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: zs7Lz5wZlHlgsEpkaol+Drt+GuKqQbyHChrv/3gQOndbIU/GIcfHfZ9uAx7IX1sppyjMAGn5mieXbGG32GrbuMGbYV0ssCN2JrZFVMwX17bYiIIn/pQU2FCmvTvc7rveFsMy4cbVeU7NDlXuYtbH+meX0nt2ZPgNH3VQ5aFp9z0TD58J7sxVKktGoe1x7xSzDkCBHuOtiBxB2mY8eQro2GE8mOTrOtV9y0o1iJmTmx3X7FalvH/Atkm5l2KrBCb0GedcGiJ5itIj6pKbhZXDiMZ7uVMEoSiy6qDXVMaXBXfCF9CrifxUQkTFdD8QhR8sL+kiJkJmEcpPYkcLJ0u83RSzenIJus3e1QOGa/D5FxDYbZUUcO68VzvMVrMqaFDE/wDWjtAdaqQdFcUjOlKUQnZMLVr7UG/Y774DyQYMDxBVRuMRXzJGo6xUTHW2YFJLoSjEsnMzUm0y4eHE7TrTe6cXHb05Vs1Jx2s9bw6+D4jO7sbPReg/iEm80J5kh6T0SvrOfionoqRzc/ZYfJZ76alskiaNpkfesyDO0EjP0gxqGFFU2LfsXJ2J09PDKA6yR3PYKJgHI+bleUUgF4BqAs7Os7QkHAA8xxjJ3NHMKLI3rIUy9FeQdunFhUj8uf5Ip1Pplt1bp+2q109xzGnKo/43bJ7A3jmJRIZy/GQV9w6nML4MXjDgWIMTGbW0KvFTscoqBerBFPTy++y7NwiLIVANI0ScDP7PNegLKrMria8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(4143699003)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261021133027099003)(261022105027099003)(261021130227099003)(261021135927099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026130827099003)(261022113327099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NjlKWG5BeG1WWkl5Y1NySEhMR3MrOGhQK2l2ZWRaQTkrYlBoRnNCYW5reWV5?=
 =?utf-8?B?SmtsZzhEem12cnZSMzZlQjY5LzNLMnc5WlYzTFg2aGtnTk1mV0NzUTZySVM2?=
 =?utf-8?B?TGowVEp4dk1MMEJYQ3VIWW9DbDRNMlV6L09LdFZ2SkRySnU3QTNmZ3UveElG?=
 =?utf-8?B?T1p1bXI5QkU2ZytZdzZPZ0twNmYzaUsvR01raVp6OVZkOG5sKy9mVlM5eE9o?=
 =?utf-8?B?R0ZHdmVjajdYOHBuV2pGTmNUb3F0N0o5RjJaR2ZwVEw0NFR6NHlwWTFRRVBY?=
 =?utf-8?B?elpNbE9pdGpjOE9RRFU4czhSK0VveU5TZHVQRkpzTmozMysxTDNIdlk5SUpu?=
 =?utf-8?B?QUNKTW4vWWdWckUrQ2h3MVFVWlU3NHZOUXRjQzlzc0NCZjJ6ZmFadVhXcjdx?=
 =?utf-8?B?UFVnQnBKSmxVaUhuN044bmxaOW9tYUxQQXBMZ1N2OXBKa0dRcXhwSVZmZzBM?=
 =?utf-8?B?MTE4VUR5UjQ4bWhPRGx6MXIvdHE0VUhvMVRVaVAzNGRFODRhYUtvb0tQaHkv?=
 =?utf-8?B?MjhyOGM5bjlDdS9PU1Zia3FHWWxvWllqL0hwbUEzbmd1ZktRQnVoUXVoYkp5?=
 =?utf-8?B?SFNlb0dQWmk2cUd6d2NQZ2NkZiszcTlaSjQrM3RJVW8xeVhZOWRKOGhSSGZh?=
 =?utf-8?B?Wms0c2xoWFR1d3Z4VlN6dllKeTNrVDFqakNYR3VqQVU5S3c0Q0syN1V0bEd4?=
 =?utf-8?B?d3haUlRWSVpaZ01OVjNaMTl3ajByR2t1SDllOWJQSVVMQzV6TE5RT3dNdGdn?=
 =?utf-8?B?SFhMcHNRZC8rVWZ3anY0Y2hvcCtEMTJkb3c4d3huQm1UQ0Rqa2Jrb3NwNzUv?=
 =?utf-8?B?bFFIdlRqTlFyVnEvREhiL1BiR3JLZGlZQ3BvUHFucS9HMkRqcThpT2UwRkor?=
 =?utf-8?B?Vnl1SUR3WkZKdElBMnVJbGE3Y3lmNEpOL2tpY0k0MVp3UW41YkxJZW1sSG43?=
 =?utf-8?B?M2NEeGhoWjdacTVoTW9ldFJSSHgrcnE0YTV0Z2lDc3lQY0oxeXZkcnhXR2wx?=
 =?utf-8?B?ZGFKLzV2dW1yQWRKOFBvZFFuamcwbGFkcHFWekZCMzZoNWp3YTZBV3FMdy9t?=
 =?utf-8?B?blhVMmgzS1Y4QVY0MW5Nb0RjQWRwWG0zSlhRZFhPTjQxclg1TTllaUkvWGxM?=
 =?utf-8?B?MVQ3ZUNFUFJsQmIwQklSanJPcC9TaVRVdHBUdFRJdGZzdjY4YklHVWFKSXlC?=
 =?utf-8?B?N3VOYlNpRnpqU3BuWUFpb2RHRHpFTFFPa1FrNXp3YS80Lyt6bk9Gci9HYjRJ?=
 =?utf-8?B?d0xuSVByRGxtMmdlNTNDaFg4enJBL25vS20rb0VPd3hmWS9SN1czMjFKRHUr?=
 =?utf-8?B?Ry9GdXlzSERnY2ZGRXFMMCtlbmVuelJpUFhmQlNjRkM5anMvZUk3UkV3KzRs?=
 =?utf-8?B?aFZLeHZicml2ZXFaV2paTVZPNFFxQXhZWTZ3SXl5WDd0WjI0SGljMGRoRDM2?=
 =?utf-8?B?NFd1WCtTVGkzMkl2UmVPVXUzdERWMlVncitCdTZ3emhVdnROa2Eyd2VLL3pl?=
 =?utf-8?B?cmwrbldoZktQU1dac1E2dUpzWURSbmJtcDZ5TTd4ejF1ZHJESlphcDVwYktB?=
 =?utf-8?B?OEs3cStBbjBoQ0s4T2JYRlJrVHcrNlVrd0xmQTV3RzJmdFJOVnhTbTZ3bEhY?=
 =?utf-8?B?QjQyVFZuY2t2dzI1cDAvbm9FK3htK21jSDc1blE4YzVkNHUrV3lFZmFHdjl6?=
 =?utf-8?B?dlVLejRlVk9CTWw0TTRodFhNMll4NEQ1OEVlb01Nc05Wb2tLdjY2SjZZbWJz?=
 =?utf-8?B?WW9La1p1ZncrUGhPbnkwVHN3b25wdGtVa3dnNFB6WEs5SVhiNFVwbTA4RlVx?=
 =?utf-8?B?R2hMQTVuelhxTnhESU5MOTdYRGVQc2d1Z2EwZkNSVG41WElWMnVrc3BRS0R6?=
 =?utf-8?B?UzBLNU81Tm9pUVFPeGFtaU5iRythZnhMQnoySWRXMjhPbGcwRlpGMFBBcVVi?=
 =?utf-8?B?YW1oUnVPQkl5TzBJRENEa1k3QlVCVWNQczlKZXo4bTJKbjFhZHl0aFBuREdL?=
 =?utf-8?B?TG9EamtjaGVwTllIeG1VZHBkZVRFMzRDNUZGT0VaSDRtTGF2OUVySVpRSUZR?=
 =?utf-8?B?QS9FNHhxck1WM2lTRVhVWnUyVm84Z1RpWXhzVXcyUVQ2SXZVeXVtTThuOEJR?=
 =?utf-8?B?VVluNURRQmVaRXd0WXk4VjJVVENNTkx6dmtxSVNmRmEvN2tUd1QxbFVDT0c0?=
 =?utf-8?B?S2t0eEY2ZnVQRTZiekJqY0VtRjRSWlU0dm5NR0F4N0F6RndrMEJ2dmJmWnFs?=
 =?utf-8?B?ZGpvay9vcExUUk84OUNybEpqNDV6bEVEYkd4VjByMFAySUxQOTgvakE4QVQw?=
 =?utf-8?B?TytUNlVHQnJwcUZSWEx2MFBxcjQzSTc4RnFUUnd0RnErM00wYnV3TnJvR3Bl?=
 =?utf-8?Q?7TI94CvEaJb/yL24=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FD2030EE2142484EBB667C197C1D8B9E@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WAAFpXhQyFk/xgq5shUxr5WBnBjBanH3sXXw19ZLUfuAgX+WnLf7jvVAyheE9mF1JIcoqswPJ70QwXIC/vFb27He+C+jrA0YeV5Uc3oaM9wCD/3Wdbx9/nx5+s62l5CWzDB8Lp8Yc7kLY2MjyPJOxMrjS2jKe1dKMtxABBpT2hY4mQ6ZV3FQ8gtHICbEvVY+dB2iN86G9O6wJ9i1x9AqxtOW0NGUvOpXFYO7hFWFhmL8TUBYoG2q3VgWqJOhzZEBLzGdGpluDsdTB2eUvUIpVM3J3sCJlyGMi+dxdHfwz5DnIA9Z5/M1EBtMpNSiNm3jHQDdz4+ndslB+A421rne2w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02acbb93-be90-419a-1be0-08df5a9be525
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:09:32.0158 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bB2VjsyeBS+8G7flZPte9dx8lplZbUn5QdboQpqlDxipK8TDYKT4fYXvZ8Bfl3CKXgke9jxndPmJLtf31CDsUp4UEOdECl/DaEsTAhmZGRs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB894546
X-Proofpoint-GUID: BaX3q2DKgUANpY480scBmybnYud_d3AR
X-Authority-Analysis: v=2.4 cv=Mbz5KJ/f c=1 sm=1 tr=0 ts=6b211fee cx=c_pps
 a=V8sk9zoYrmkDfwrbWP/JzA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=MuSbyJZX6LvttEUTVe8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXyaOOnlPCY0II
 RCSkeZ2bTCKN46VNDzlgq150mvQNabyQsgk/L7KXYDQl/HUkHxIK1bJWGMcVdm6mpdLom8P5uXs
 Wa1Wjo4+qzObZ9Zjp3NCsNVRrXT9WmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX+VBy2c2tR5iF
 XXRQ+eLz7BlE4OLFVHDl+XIwcqoXFGUtev9Z36nn7R0m8uCAPWDbk0+KvWevp2w0QMwslr58/2U
 4ghZ2Chvx404NuicBDcL0k6x5IWaTHqUXZqpNEIg6ofBPn06LgclbxFXhKeyJ8LSbfl3M+9NqGr
 1a6bKS9pzRwPbCMZvcDp8j69qiuekIqoDnCXtuuOnq4bf7PoH1tUXz/53uQb67jom7cByge1NFr
 Vuwe3hoBnJ8bd7DG4aow4Or5e/s/rTjT6rV/RGb348ckQVjq43Q6u0Ntaia7NdPph+XcgN1IbK/
 +QAi2W4JSsh1u1byHbmv8BGqoFlgavXpJRu02FnfUPH/swLVtbkXzFoFfYPcTcWa96/cUBo5eo9
 jL6Onr88A/vuMYs6gqAjeCj8vFPGZw==
X-Proofpoint-ORIG-GUID: BaX3q2DKgUANpY480scBmybnYud_d3AR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MzjigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gRnJvbTogQ29ybmVsaWEgSHVj
ayA8Y29odWNrQHJlZGhhdC5jb20+DQo+IA0KPiBBZGQgYSBoZWxwZXIgdG8gcmV0cmlldmUgdGhl
IHdyaXRhYmxlIGlkIHJlZyBiaXRtYXNrLg0KPiANCj4gdGhlbiByZXRyaWV2ZSB0aGUgd3JpdGFi
bGVfbWFzayBhcnJheSBhbmQgZGlzcGF0Y2ggaXQgaW4gdGhlIHdyaXRhYmxlX21hcA0KPiBmaWVs
ZCBvZiBhcm02NF9pZF9yZWdzW10gZWxlbWVudHMuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBFcmlj
IEF1Z2VyIDxlcmljLmF1Z2VyQHJlZGhhdC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IENvcm5lbGlh
IEh1Y2sgPGNvaHVja0ByZWRoYXQuY29tPg0KUmV2aWV3ZWQtYnk6IEtodXNoaXQgU2hhaCA8a2h1
c2hpdC5zaGFoQG51dGFuaXguY29tPg0KPiAtLS0NCj4gDQo+IHY5IC0+IHYxMDoNCj4gLSByZW1v
dmVkIGlmIChpZHggPCAwIHx8IGlkeCA+IEFSUkFZX1NJWkUoYXJtNjRfaWRfcmVncykpIGNoZWNr
DQo+IC0gY29tbWl0IGRlc2NyaXB0aW9uIGNsZWFudXANCj4gDQo+IHY3IC0+IHY4DQo+IC0gYWRk
ZWQga3ZtX2VuYWJsZWQoKQ0KPiANCj4gdjUgLT4gdjYNCj4gLSB1c2UgYXJtNjRfaWRfcmVnc1td
LndyaXRhYmxlX21hcA0KPiAtIHNxdWFzaGVkIDIgY29tbWl0cyAoaGVscGVyICsgdXNlcikNCj4g
LSByZW1vdmVkIHN0dWINCj4gLS0tDQo+IHRhcmdldC9hcm0va3ZtLmMgfCA1NSArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gMSBmaWxlIGNoYW5nZWQs
IDU1IGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvYXJtL2t2bS5jIGIv
dGFyZ2V0L2FybS9rdm0uYw0KPiBpbmRleCBkZjg2YWQzODdjLi5hZjhiOTZmOTFkIDEwMDY0NA0K
PiAtLS0gYS90YXJnZXQvYXJtL2t2bS5jDQo+ICsrKyBiL3RhcmdldC9hcm0va3ZtLmMNCj4gQEAg
LTI5LDYgKzI5LDcgQEANCj4gI2luY2x1ZGUgImt2bV9hcm0uaCINCj4gI2luY2x1ZGUgImNwdS5o
Ig0KPiAjaW5jbHVkZSAiY3B1LXN5c3JlZ3MuaCINCj4gKyNpbmNsdWRlICJjcHUtaWRyZWdzLmgi
DQo+ICNpbmNsdWRlICJ0cmFjZS5oIg0KPiAjaW5jbHVkZSAiaW50ZXJuYWxzLmgiDQo+ICNpbmNs
dWRlICJody9wY2kvcGNpLmgiDQo+IEBAIC01Miw2ICs1Myw3IEBAIGNvbnN0IEtWTUNhcGFiaWxp
dHlJbmZvIGt2bV9hcmNoX3JlcXVpcmVkX2NhcGFiaWxpdGllc1tdID0gew0KPiBzdGF0aWMgYm9v
bCBjYXBfaGFzX21wX3N0YXRlOw0KPiBzdGF0aWMgYm9vbCBjYXBfaGFzX2luamVjdF9zZXJyb3Jf
ZXNyOw0KPiBzdGF0aWMgYm9vbCBjYXBfaGFzX2luamVjdF9leHRfZGFidDsNCj4gK3N0YXRpYyBi
b29sIHdyaXRhYmxlX21hcF9kaXNwYXRjaGVkOw0KPiANCj4gLyoqDQo+ICAqIEFSTUhvc3RDUFVG
ZWF0dXJlczogaW5mb3JtYXRpb24gYWJvdXQgdGhlIGhvc3QgQ1BVIChpZGVudGlmaWVkDQo+IEBA
IC0zMjEsNiArMzIzLDIxIEBAIHN0YXRpYyB1aW50MzJfdCBrdm1fYXJtX3N2ZV9nZXRfdmxzKGlu
dCBmZCkNCj4gICAgIHJldHVybiB2bHNbMF0gJiBNQUtFXzY0QklUX01BU0soMCwgQVJNX01BWF9W
USk7DQo+IH0NCj4gDQo+ICtzdGF0aWMgaW50IGt2bV9mZWF0dXJlX2lkeF90b19pZHJlZ3NfaWR4
KGludCBraWR4KQ0KPiArew0KPiArICAgIGludCBvcDEsIGNybSwgb3AyOw0KPiArICAgIEFSTVN5
c1JlZ3Mgc3lzcmVnOw0KPiArDQo+ICsgICAgb3AxID0ga2lkeCAvIDY0Ow0KPiArICAgIGlmIChv
cDEgPT0gMikgew0KPiArICAgICAgICBvcDEgPSAzOw0KPiArICAgIH0NCj4gKyAgICBjcm0gPSAo
a2lkeCAlIDY0KSAvIDg7DQo+ICsgICAgb3AyID0ga2lkeCAlIDg7DQo+ICsgICAgc3lzcmVnID0g
RU5DT0RFX0lEX1JFRygzLCBvcDEsIDAsIGNybSwgb3AyKTsNCj4gKyAgICByZXR1cm4gZ2V0X3N5
c3JlZ19pZHgoc3lzcmVnKTsNCj4gK30NCj4gKw0KPiAvKioNCj4gICoga3ZtX2FybV9nZXRfaG9z
dF9jcHVfZmVhdHVyZXM6DQo+ICAqIEBhaGNmOiBob3N0IENQVSBmZWF0dXJlIHN0cnVjdCB0byBw
b3B1bGF0ZQ0KPiBAQCAtNTQwLDkgKzU1Nyw0NyBAQCBzdGF0aWMgdm9pZCBrdm1fYXJtX2dldF9o
b3N0X2NwdV9mZWF0dXJlcyhBUk1Ib3N0Q1BVRmVhdHVyZXMgKmFoY2YsIEVycm9yICoqZXJycA0K
PiAgICAgYWhjZi0+ZmVhdHVyZXMgPSBmZWF0dXJlczsNCj4gfQ0KPiANCj4gK3N0YXRpYyBpbnQg
a3ZtX2FybV9nZXRfd3JpdGFibGVfaWRfcmVncyh1aW50NjRfdCAqaWRyZWdtYXApDQo+ICt7DQo+
ICsgICAgaW50IGNhcF93cml0YWJsZV9pZF9yZWdzOw0KPiArICAgIHN0cnVjdCByZWdfbWFza19y
YW5nZSByYW5nZSA9IHsNCj4gKyAgICAgICAgLnJhbmdlID0gS1ZNX0FSTV9GRUFUVVJFX0lEX1JB
TkdFLA0KPiArICAgICAgICAucmVzZXJ2ZWQgPSB7MH0sDQo+ICsgICAgICAgIC5hZGRyID0gKHVp
bnQ2NF90KWlkcmVnbWFwLA0KPiArICAgIH07DQo+ICsNCj4gKyAgICBjYXBfd3JpdGFibGVfaWRf
cmVncyA9DQo+ICsgICAgICAgIGt2bV9jaGVja19leHRlbnNpb24oa3ZtX3N0YXRlLCBLVk1fQ0FQ
X0FSTV9TVVBQT1JURURfUkVHX01BU0tfUkFOR0VTKTsNCj4gKw0KPiArICAgIGlmICghY2FwX3dy
aXRhYmxlX2lkX3JlZ3MgfHwNCj4gKyAgICAgICAgIShjYXBfd3JpdGFibGVfaWRfcmVncyAmICgx
IDw8IEtWTV9BUk1fRkVBVFVSRV9JRF9SQU5HRSkpKSB7DQo+ICsgICAgICAgIHJldHVybiAtRU5P
U1lTOw0KPiArICAgIH0NCj4gKw0KPiArICAgIHJldHVybiBrdm1fdm1faW9jdGwoa3ZtX3N0YXRl
LCBLVk1fQVJNX0dFVF9SRUdfV1JJVEFCTEVfTUFTS1MsICZyYW5nZSk7DQo+ICt9DQo+ICsNCj4g
dm9pZCBrdm1fYXJtX3NldF9jcHVfZmVhdHVyZXNfZnJvbV9ob3N0KEFSTUNQVSAqY3B1KQ0KPiB7
DQo+ICAgICBDUFVBUk1TdGF0ZSAqZW52ID0gJmNwdS0+ZW52Ow0KPiArICAgIHVpbnQ2NF90ICp3
cml0YWJsZV9tYXA7DQo+ICsNCj4gKyAgICB3cml0YWJsZV9tYXAgPSBnX25ldyh1aW50NjRfdCwg
S1ZNX0FSTV9GRUFUVVJFX0lEX1JBTkdFX1NJWkUpOw0KTml0OiBjYW4gYmUgbW92ZWQgaW5zaWRl
IGlmKCkNCj4gKw0KPiArICAgIGlmIChrdm1fZW5hYmxlZCgpICYmICF3cml0YWJsZV9tYXBfZGlz
cGF0Y2hlZCAmJg0KPiArICAgICAgICAha3ZtX2FybV9nZXRfd3JpdGFibGVfaWRfcmVncyh3cml0
YWJsZV9tYXApKSB7DQo+ICsgICAgICAgIGZvciAoaW50IGkgPSAwOyBpIDwgS1ZNX0FSTV9GRUFU
VVJFX0lEX1JBTkdFX1NJWkU7IGkrKykgew0KPiArICAgICAgICAgICAgdWludDY0X3QgbWFzayA9
IHdyaXRhYmxlX21hcFtpXTsNCj4gKw0KPiArICAgICAgICAgICAgaWYgKG1hc2spIHsNCj4gKyAg
ICAgICAgICAgICAgICBpbnQgaWR4ID0ga3ZtX2ZlYXR1cmVfaWR4X3RvX2lkcmVnc19pZHgoaSk7
DQpOaXQ6IGlmIHRoZXJlIGlzIGV2ZXIgYSBjYXNlIHdoZXJlIEtWTSBleHBvc2VzIGEgbmV3IElE
IHJlZ2lzdGVyDQp3aGljaCBRRU1VIGRvZXMgbm90IGtub3cgYWJvdXQsIGdldF9zeXNyZWdfaWR4
KCkganVzdCBhYm9ydHMhDQoNClNob3VsZCBtYWtlIGl0IHJldHVybiAtMS4NCj4gKw0KPiArICAg
ICAgICAgICAgICAgIGFybTY0X2lkX3JlZ3NbaWR4XS53cml0YWJsZV9tYXNrID0gbWFzazsNCj4g
KyAgICAgICAgICAgIH0NCj4gKyAgICAgICAgfQ0KPiArICAgICAgICB3cml0YWJsZV9tYXBfZGlz
cGF0Y2hlZCA9IHRydWU7DQo+ICsgICAgfQ0KPiArICAgIGdfZnJlZSh3cml0YWJsZV9tYXApOw0K
PiANCj4gICAgIGlmICghYXJtX2hvc3RfY3B1X2ZlYXR1cmVzLmR0Yl9jb21wYXRpYmxlKSB7DQo+
ICAgICAgICAga3ZtX2FybV9nZXRfaG9zdF9jcHVfZmVhdHVyZXMoJmFybV9ob3N0X2NwdV9mZWF0
dXJlcywNCj4gLS0gDQo+IDIuNTYuMQ0KPiANCg0K

