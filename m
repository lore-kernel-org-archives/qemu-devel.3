Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486A2606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NpTbKW/7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSWG-0004XH-7j; Fri, 18 Dec 2026 02:36:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <parav@nvidia.com>) id 1xeSWE-0004X6-L5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:36:47 -0500
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <parav@nvidia.com>) id 1xeSWB-0001Tf-1s
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:36:46 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QES3qehcd2DxSqfIIXeot6eW405FZzpJsgxPpNuhVVfZb2IIgWjwCdikQsFPesVwqHJytWQ8n25wbHNo4k2WAXyIY58o81PgJGZ4e+lLlbOZOcnhNp/kXi1NeDpzn1a2TygrNgFjEvshOiaFd11tkO2JTkvhICW6YEsRhEb63yCQ3sSq3lcuncw7o48FH1M/WOJfgnhCMtCaxqVYyT41yL9AtgoUsWfo1kBeHUCo5QjVNmggs6lszdbYV0ZNlaWiRBQMCL3aMcPnn7yMN2LVoP8YnM2/MvzAt8MdWOK08ZtmLT3xy+38uBfbxQjqf8lYOPyvHVgMX3x7fspJd/T+CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N429Es2FDmKJqZ56XcbqDCHbz7L5TqnsMlU0LR0XNA8=;
 b=rHWVspoONS2tn4GbG1+gcUk1zDIMM7W+2RX7GDrPEFRl99p0fCboGAPSVnxkG62/O0SRxfRu51Z8+Z8RrolSWIpE9CcIGYDA5QQ/lpDp08CAdUFbqVJKAetX/JAKbKcXn/4/pmRiu+/F9DgeAptu9cQmvZTECB0yEt069fSwUCrbmAuoMLXosn3gqv26qRUh1GwIswwUV+KsertjL4g0Zl2DRHSs6fR6PjiCPcPeRYRUORc4KWLLaE1/+rlPSfiqrZfXdTHL079gzUOhCQziZVnEjiZRw+Z8tHam6On3A4m7JmwA9aGPEehEUKk7tv+3RlNpCxRq+eVyvbpxO9dKEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N429Es2FDmKJqZ56XcbqDCHbz7L5TqnsMlU0LR0XNA8=;
 b=NpTbKW/7/jiU4VDUP/jVR7+Ok0fGM0GM2Ilyea/CgUOLyb6vI/g0N3YPX+VlpjZ1zHNq9yGgN1ZGzkRUFK3mH0G6GXoZjdmqgLEdw/C3iGMlC8zwI3rfaJH47oEL2jo3oZsga3IAavAYWIViRKtWCcEoqnDPWynz64UN3eZCsKpiAmSd6vqxwtxbBvgQN0RtUTBXI7B3gPoxy075ErRQxZ2z87o6ppcAquyTZhX+MZ/D30tCF2Ryy0dQqDKc1N84SaH+zL3wRVyRSNZsoY4kjdAiz/LnsRtX4LnUmbNNQXqxjaYZbEV0dUd4p3KG5wz3axeSgB5IaNdrjmE8fqzOlg==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by MN0PR12MB5859.namprd12.prod.outlook.com (2603:10b6:208:37a::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:36:34 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 07:36:33 +0000
From: Parav Pandit <parav@nvidia.com>
To: Keiichi Watanabe <keiichiw@google.com>
CC: "virtio-dev@lists.linux.dev" <virtio-dev@lists.linux.dev>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Joe Hattori
 <hattorij@google.com>, Jonathan Protzenko <protz@google.com>, Andrew Walbran
 <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, Will Deacon
 <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck
 <cohuck@redhat.com>, Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason
 Wang <jasowang@redhat.com>, Anatol Belski <anbelski@linux.microsoft.com>,
 Dylan Reid <dgreid@gmail.com>, Daniel Verkamp <drv@meta.com>
Subject: RE: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Thread-Topic: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Thread-Index: AQHdh/yy2cTID/49Ak6Ik/FcnTndYbdhBHIQgAE/xQCAADALAA==
Date: Fri, 18 Dec 2026 07:36:33 +0000
Message-ID: <SJ0PR12MB68066DBEFBBEE5B7611E7306DC5C2@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261209164510.4145983-1-keiichiw@google.com>
 <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
 <CANb2CJEZkj5z-hVA3UPyyCY8SiYpWssS5R7=9MSUpn_ednUF5A@mail.gmail.com>
In-Reply-To: <CANb2CJEZkj5z-hVA3UPyyCY8SiYpWssS5R7=9MSUpn_ednUF5A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|MN0PR12MB5859:EE_
x-ms-office365-filtering-correlation-id: a0e9bb28-9d6c-4813-a65a-08df5cd9a3dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|5023799004|4143699003|11063799006|6133799003|38070700021|22082099003|18002099003|261022105027099003|261022075727099003|261022113327099003|261102123227099003|261102124527099003|261028144727099003|261021135927099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 3HsuXF6dzTrrGj889QhQ40VqNTdo61ZRzG8uc9AnsEqJTDhCLi/pUGx4J47BCUjlAD52BiV53z0JWW+OJZORAYwsEPuCnL/8F2Ue4hNQzLeV8FjAOK4U5366ORWFbpeTfaCYBthEjOS1ihGPsKxPT8m4Vx73PdbU5AcHrR2BSOTwEWRubEers/VfRd3IM//yCxCRvq0DrGVndvF7CkbrZLRUfLMHWIGNvT/vQYvObhKDCXjHnO5VSNJFCuOqPjPa3zfFEopcFpDcKeqM9uc+JS4b2/20F1nEjs9li5dISdAf8pMmbU0H5nDptSkuEeYIebymw0aEeIQ0jnitVrRvgKNpUPr/hqWTOoE+NrusL1hClkEyQK0NR4DE7t0NPhdmgz2/bbfSFJ/HyoXiSsTCfXGEatEIWPevHI57yV/I4X5LvCZq5DG8i1iaw5CqkbM70Ag5dqlV1ZqJVGBrGwUWe5gYzNitpo/aIcyZBTxSYEm7t15zzWwAi3UIZfZecAveHDKhlZU6VS24MK/eNg4ujchtEE3bglm3Q734PTBZOO3QgN0jLlyh/hOnyuJLbFLob0vuuR6BKmEFRabAt5HvF8wG61vAVyF810+s5DxzDlMS/luh0HYl92YXJ7eiAiuEEB/ZjUAqH5Ovj2wCZ6Ilgb33MLOXkkOLM+WbUaKn+MWcYrbINa3TIr/v3Ti6Lpf1hR1ILl7ap1oWoMzJU6YNGo+U3u+rItufrXXDchtqB7U=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB6806.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261022113327099003)(261102123227099003)(261102124527099003)(261028144727099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VVUrWXFpSG9DbUJyRkZmRXpvNzNMUW5KK1VBT21EN0pJblZHZmF0QTY3Ri9y?=
 =?utf-8?B?MzBuOE1DTGZyWEkybWd4bDNLU3NEVEtoRDdUaE8zUVg0SENiTHZYMys0UjB5?=
 =?utf-8?B?cWtFWk1DaUxHa29GSTdQRVdhSnJwR0ZodVJCZi9hNG9sRlpTUWJJWjMvVmhR?=
 =?utf-8?B?cmI2N0xKUm9CNjM1M2NSckhiTnc1dU9tWFdjRkJpRmhNZVFDNWdoSXVmZmgx?=
 =?utf-8?B?SFBXazZXemE2cEJqWDNMQzk0MGM5UkNRY1lWcjdzK2QvNGhLMG4zRi9vVm11?=
 =?utf-8?B?c3RtcDVQLzhaODNreHY2ZDlnMFo3VTZhSVRQRTBvRW5wWWZRTVBPSnJVZnBU?=
 =?utf-8?B?Vlkya0Q4SkVmejF2VEZwZHVKZ0xtdWM4OXlsS01DMDZNQUhvM0Z2dlNEakFT?=
 =?utf-8?B?c2JsWW9CMzZvV0tDVWpSKytDYTVtcCtxNWJZcVhBRjZzd1FPVzl1UWNobnVt?=
 =?utf-8?B?MWY4OWZoNlB6Q3NGN1ZjdFVOcHFaa2dpY1F2ZmdMZEFNazJYYnN4a2Jmak1N?=
 =?utf-8?B?OFVLWnhsTmlBcjBKa2JQVytHaEhzWU8waFdodFVTT216ZjJnUU94OFBsb2JY?=
 =?utf-8?B?YUQ3cGtqN0lobUlrR1crVGFvbTk5VG5hckxvUEd5MlZFL3BBSkNiZ0dhMU5U?=
 =?utf-8?B?RWROZEhKRThtMlg4RzVLOGxxUEp5SUlGN3dncnZNRVMwSFRnYXEwSEpsSUtV?=
 =?utf-8?B?WUwxL0taRHNxckJnZndFaFRWVUE3K1RHdEwxWVF0c3VPa2c3SzVxNjg5OEwz?=
 =?utf-8?B?SlZrN1JJMWtpWm5tYmdjUW9jMUFRMDZzK2NyT1pyZmdxZkFoVXpxOGluYTFK?=
 =?utf-8?B?dUFreWFmZno0RXRmTUlFQVBqMGhEOCsvRGZYaWNSVmVwTFJjU3FxT2RPNXIw?=
 =?utf-8?B?dm1YNmNjeTgyU2R0SXNXb2FRYXJlNUs4S2lacGJzOHhDeUZyeWZQWWdwWkh6?=
 =?utf-8?B?dUUwT3VZSStMRnlJejNSLzlhRlltYU1GcW5qQlNOZGF0bGFabUpFUWFJR01U?=
 =?utf-8?B?aEhCb24zb3dZRFJISE1pWWQ1SUdqakZscHJwRjBEc0VxQ3hKRzNsTGhsTXJ2?=
 =?utf-8?B?WHkvN0V4emtOd0F4cHd5dnRBU3hnRUtKNHNlLzJCQndGRzFFNno1bUNXaGFU?=
 =?utf-8?B?cW9WRzhMWUFuZ0xWTlRnWCtrMEJnaHZxRUk5RTVhanVmZnhpWE9EUUNqdGYw?=
 =?utf-8?B?QVM2YmNhNjBoRTd0OUlTdzFWNGgrN0tER01SN2NXQXhMZVF5N1N5QmY2Y0F6?=
 =?utf-8?B?bnh3SzJYK3JaMUk5THZqTVpaenpHQWsxV3ZFeWhtaUtwTXRhV3IrTUJxZUFJ?=
 =?utf-8?B?eG96WVViRTFxTVJoMjErK1VHOS9pZTdNZkd4akI5eGxrM202YjQ0K0RHUXFC?=
 =?utf-8?B?NWdic1hXdVRGZTBka3JjbDJrUXgwOVZaWUFuekRISWxKUThURnBOYVR4Mlha?=
 =?utf-8?B?d3JyaVJsK3lLdGx4bC8yUW5xR0pNK0FLcXZOVWxzUmNHU3JQWXFGY1RyREsz?=
 =?utf-8?B?NHZaMCszZXR3ajhRa25DT1Zsd1VFODhzd3B1UXczNDdKRFhkc203TTE3STk2?=
 =?utf-8?B?VHpmTktVWUVUNjVlVk1lQUJFeW0xWWZTNS9zN2JueXR2OHNsTEVQN3lXYnpu?=
 =?utf-8?B?V2loQTEwSVFyVDVYTjdhWWlUS0kxR3VtbURCbXlTVDdRNWtrQkZrSTJRSW4w?=
 =?utf-8?B?T1R5OGlPck1KLzg5UDd5bSswWTZqRWhaUTA2MDVlQVpIYVRwVE9oUCt6SGw0?=
 =?utf-8?B?QnN1ZU5kRHdyeWVZS0FJbU1WV1dZOEdrUXU5QTJSSW00RnArOVFUcHMvYity?=
 =?utf-8?B?aWY4MWI5MmNRSmZRL3BqU3JhQjJNbXFWaGlZWjRqdUh4SmdSeEFlYjJGSzh2?=
 =?utf-8?B?a01TRHJZVGhDdHNYQVBkcTExNlYxWEExN2lxUnN2RGRFdWNKRWJuU3hxUVds?=
 =?utf-8?B?VEdGeVY5RkY5eHljWjlESWw4cTlldVZLVmR6OGtTV3lmQ0xWTkY2KzJSUFgy?=
 =?utf-8?B?VjlEMGRRUUZQWHZ6SEtUN3ZVTHF0cFVvZXpjWXEwZUorR0V6WXZPT0RRMHdq?=
 =?utf-8?B?R1BIbmlCY0dGYmlQK0ZYRktWYUFhRSthVk85VEYvZVZ5Szhvd3p1ZHkzbDdh?=
 =?utf-8?B?bjYxMEJ1MHJCS0pDUzEzWHdHdGFnR0hXVW5aZmE4N3hQWGYrcmgxRDBEOGpY?=
 =?utf-8?B?VTdHa3JCU3cwaHp2K0hvTmt3Nmh0WDVxbytON09xenFseVlxMHpiYmVVNWlO?=
 =?utf-8?B?UndMOGtJVitRb0p1M1dEZ1BNYUY0S0U5WUtLQ1dGdGtLU3NlakVtcTZJNnFs?=
 =?utf-8?Q?8R8bVJudMRZx3liMuM?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6806.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0e9bb28-9d6c-4813-a65a-08df5cd9a3dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 07:36:33.6194 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qa1v3n6AyDfUjSWJijEIL3XMi8gLzBZ6C2oxFSlaU+7Q1EIVley23GoSi3XIpfgOs4oevMfuK7kqh7M5b32ocQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5859
Received-SPF: pass client-ip=2a01:111:f403:c111::5;
 envelope-from=parav@nvidia.com;
 helo=DM1PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gRnJvbTogS2VpaWNoaSBXYXRhbmFiZSA8a2VpaWNoaXdAZ29vZ2xlLmNvbT4NCj4gU2Vu
dDogMTggRGVjZW1iZXIgMjAyNiAxMDoxMiBBTQ0KPiANCj4gSGkgUGFyYXYsDQo+IA0KPiBPbiBU
aHUsIERlYyAxNywgMjAyNiBhdCA2OjQy4oCvUE0gUGFyYXYgUGFuZGl0IDxwYXJhdkBudmlkaWEu
Y29tPiB3cm90ZToNCj4gPg0KPiA+IEhpIEtlaWljaGksDQo+ID4NCj4gPiA+IEZyb206IEtlaWlj
aGkgV2F0YW5hYmUgPGtlaWljaGl3QGdvb2dsZS5jb20+DQo+ID4gPiBTZW50OiAwOSBEZWNlbWJl
ciAyMDI2IDEwOjE1IFBNDQo+ID4gPg0KPiA+ID4gSGkgZXZlcnlvbmUsDQo+ID4gPg0KPiA+ID4g
V2UgYXJlIGFubm91bmNpbmcgbGVhbi12aXJ0aW8gWzFdLCBhbiBvcGVuLXNvdXJjZSwgZXhlY3V0
YWJsZSBMZWFuIDQNCj4gPiA+IHNwZWNpZmljYXRpb24gb2YgT0FTSVMgVklSVElPIDEuNCBDUzAx
LiBJdCBjdXJyZW50bHkgY292ZXJzDQo+ID4gPiBTcGxpdC9QYWNrZWQgdmlydHF1ZXVlcywgTW9k
ZXJuIFBDSS9NTUlPIHRyYW5zcG9ydHMsIGFuZA0KPiA+ID4gQ29uc29sZS9FbnRyb3B5IGRldmlj
ZXMsIGFuZCB3ZSBwbGFuIHRvIGV4cGFuZCBjb3ZlcmFnZSBnb2luZyBmb3J3YXJkLg0KPiA+ID4g
V2UgYWxzbyBwdWJsaXNoIGEgc2lkZS1ieS1zaWRlIEhUTUwgdmlld2VyIFsyXSBtYXBwaW5nIHRo
ZSBPQVNJUyB0ZXh0DQo+ID4gPiB0byBMZWFuIChubyBMZWFuIGluc3RhbGxhdGlvbiByZXF1aXJl
ZCk6DQo+ID4gPg0KPiA+ID4gUmVwbzogICBodHRwczovL2dpdGh1Yi5jb20vZ29vZ2xlL2xlYW4t
dmlydGlvDQo+ID4gPiBWaWV3ZXI6IGh0dHBzOi8vZ29vZ2xlLmdpdGh1Yi5pby9sZWFuLXZpcnRp
by8NCj4gPiA+DQo+ID4gPiBXZSBzZWUgdGhyZWUgbWFpbiBiZW5lZml0cyB0byB0aGlzIGFwcHJv
YWNoOg0KPiA+ID4NCj4gPiA+IDEuIEltcHJvdmluZyBzcGVjIGNsYXJpdHkgYW5kIGNvcnJlY3Ru
ZXNzIHRocm91Z2ggZm9ybWFsaXphdGlvbg0KPiA+ID4gICAgRm9ybWFsaXppbmcgdGhlIE9BU0lT
IHRleHQgaW4gTGVhbiBzdXJmYWNlZCAyNiBhbWJpZ3VpdGllcywNCj4gPiA+ICAgIG9taXNzaW9u
cywgYW5kIHNwZWMgYnVncyBbM10gLS0gZm9yIGV4YW1wbGUsIGEgbWlzc2luZyByZWFkIGJhcnJp
ZXINCj4gPiA+ICAgIGluIHRoZSBTcGxpdCB1c2VkLXJpbmcgY29uc3VtZXIgcHNldWRvY29kZSAo
wqcyLjcuOC4zIC8gwqcyLjcuMTQpLiBXZQ0KPiA+ID4gICAgYXJlIGhhcHB5IHRvIGRpc2N1c3Mg
dGhlbSBoZXJlIGFuZCBhbHNvIHBsYW4gdG8gdXBzdHJlYW0NCj4gPiA+ICAgIGNsYXJpZmljYXRp
b24gcHJvcG9zYWxzIHRvIHZpcnRpby1jb21tZW50QC4gUHJvdmluZyB0aGVvcmVtcyBhbmQNCj4g
PiA+ICAgIHdpdG5lc3NlcyBvdmVyIHRoZSBmb3JtYWxpemF0aW9uIGZ1cnRoZXIgc2hvd3MgdGhh
dCwgYXQgdGhlIHNwZWMNCj4gPiA+ICAgIGxldmVsLCB0aGUgcnVsZXMgYXJlIG11dHVhbGx5IGNv
bnNpc3RlbnQgb25jZSB0aG9zZSBpc3N1ZXMgYXJlDQo+ID4gPiAgICByZXNvbHZlZC4NCj4gPiA+
DQo+ID4gPiAyLiBGb3JtYWwgdmVyaWZpY2F0aW9uIG9mIGltcGxlbWVudGF0aW9ucyAoV0lQKQ0K
PiA+ID4gICAgVXNpbmcgQWVuZWFzIFs0XSB0byB0cmFuc2xhdGUgUnVzdCB0byBMZWFuIDQsIHdl
IGFyZSB2ZXJpZnlpbmcgYm90aA0KPiA+ID4gICAgYSBndWVzdCBkcml2ZXIgKHZpcnRpby1kcml2
ZXJzIFs1XSkgYW5kIGEgVk1NIChjcm9zdm0gWzZdKS4gQmV5b25kDQo+ID4gPiAgICBzcGVjIGNv
bmZvcm1hbmNlLCB3ZSBhaW0gdG8gcHJvdmUgc2FmZXR5IHVuZGVyIGFkdmVyc2FyaWFsIHBlZXJz
Og0KPiA+ID4gICAgZS5nLiwgdGhhdCBhIFZNTSBzdGF5cyBzYWZlIGFnYWluc3QgYSBtYWxpY2lv
dXMgZ3Vlc3QgKHN1Y2ggYXMNCj4gPiA+ICAgIHBhbmljLWZyZWVkb20gYW5kIHRlcm1pbmF0aW9u
LCBkZXBlbmRpbmcgb24gdGhlIFZNTSBhbmQgdmVyaWZpZXIpLA0KPiA+ID4gICAgYXMgd2VsbCBh
cyBkcml2ZXIgc2FmZXR5IHVuZGVyIGFuIHVudHJ1c3RlZCBob3N0Lg0KPiA+ID4NCj4gPiA+IDMu
IFVzaW5nIHRoZSBzcGVjIGFzIGFuIGV4ZWN1dGFibGUgb3JhY2xlDQo+ID4gPiAgICBCZWNhdXNl
IHRoZSBMZWFuIHNwZWMgaXMgZXhlY3V0YWJsZSwgaXQgY29tcGlsZXMgaW50byBhIHN0YW5kYWxv
bmUNCj4gPiA+ICAgIG9yYWNsZSBmb3IgZGlmZmVyZW50aWFsIHRlc3RpbmcuIFRoZSByZXBvIGlu
Y2x1ZGVzIGEgbGlnaHR3ZWlnaHQgQzk5DQo+ID4gPiAgICB0cmFjZSByZWNvcmRlciBhbmQgb2Zm
bGluZSBhdWRpdG9yICh3aXRoIGEgUUVNVSB3YWxrdGhyb3VnaCBbN10sIGFuZA0KPiA+ID4gICAg
bm8gTGVhbiBsaW5rYWdlIGluIHRoZSBWTU0vZGV2aWNlIHVuZGVyIHRlc3QpLiBXaGlsZSBleGlz
dGluZw0KPiA+ID4gICAgZnV6emluZyBtb3N0bHkgdGFyZ2V0cyBjcmFzaGVzLCB0aGlzIGFsc28g
Y2F0Y2hlcyBzdWJ0bGVyIHNwZWMNCj4gPiA+ICAgIHZpb2xhdGlvbnMuIEl0IGNvbXBsZW1lbnRz
IGZyYW1ld29ya3MgbGlrZSB2aXJ0aW8tdmlsbGFpbiBbOF07DQo+ID4gPiAgICBydW5uaW5nIGl0
cyBpbi1zY29wZSB0ZXN0cyBhZ2FpbnN0IGxlYW4tdmlydGlvIGhlbHBlZCBjcm9zcy12YWxpZGF0
ZQ0KPiA+ID4gICAgYm90aCB0aGUgc3BlYyBhbmQgYSBmZXcgZWRnZS1jYXNlIHRlc3QgYXNzdW1w
dGlvbnMuDQo+ID4gPg0KPiA+ID4NCj4gPiA+IFdlIGhhdmUgYWxzbyBydW4gcHJlbGltaW5hcnkg
dGVzdHMgYWdhaW5zdCBzZXZlcmFsIG9wZW4tc291cmNlIFZNTXMgYW5kDQo+ID4gPiBndWVzdCBk
cml2ZXJzLiBXZSBoYXZlIHN0YXJ0ZWQgcmVwb3J0aW5nIHRoZSBpc3N1ZXMgd2UgZm91bmQgYW5k
IHdpbGwNCj4gPiA+IGNvbnRpbnVlIHJlcG9ydGluZyB0aGUgcmVzdCB0byBlYWNoIHByb2plY3Qg
YXMgd2UgZ28uDQo+ID4gPg0KPiA+ID4gRmVlZGJhY2sgaXMgdmVyeSB3ZWxjb21lIQ0KPiA+ID4N
Cj4gPiBJbmRlZWQsIGFuIGludGVyZXN0aW5nIHByb2plY3QgZm9yIHVzIHRvby4NCj4gPiBUaGUg
bWFpbiBwYXJ0IG1pc3NpbmcgaXMgZGV2aWNlIHR5cGUgc3BlY2lmaWNhdGlvbiB2YWxpZGF0aW9u
LCBzdWNoIGFzIGZvciB2aXJ0aW8gbmV0LCBibGssIGNvbnNvbGUuDQo+ID4gQW55IHBsYW5zIHRv
IGV4dGVuZCB0aGUgcHJvamVjdCBmb3IgdGhvc2UgZXh0ZW5zaW9ucz8NCj4gPiBXb3VsZCBpdCBi
ZSBvZiB5b3VyIGludGVyZXN0IHRvIGFjY2VwdCBjb250cmlidXRpb25zIG9mIHN1Y2ggZXh0ZW5z
aW9uPw0KPiANCj4gVGhhbmtzIGZvciB0aGUgaW50ZXJlc3QhDQo+IA0KPiBZZXMgdG8gYm90aC4N
Cj4gDQo+IEluIHRoZSBjdXJyZW50IHZlcnNpb24sIHdlIGhhdmUgYWxyZWFkeSBmb3JtYWxpemVk
IHRoZSBjb25zb2xlIGFuZA0KPiBlbnRyb3B5IChybmcpIGRldmljZXMgYXMgc3RhcnRpbmcgcG9p
bnRzLiANCkkgbWlzc2VkIHRoZSBjb25zb2xlIGRldmljZSBwcmVzZW5jZS4NClRoaXMgaXMgZ29v
ZC4NCg0KIA0KPiBXZSB3b3VsZCBhbHNvIHZlcnkgbXVjaCB3ZWxjb21lIGV4dGVybmFsIGNvbnRy
aWJ1dGlvbnMsIHdoZXRoZXIgZm9yIG5ldw0KPiBkZXZpY2Ugc3BlY2lmaWNhdGlvbnMsIGRldmlj
ZS1sZXZlbCBjb25mb3JtYW5jZSBjaGVja3MsIG9yIGltcHJvdmVtZW50cw0KPiB0byB0aGUgZXhp
c3RpbmcgbGF5ZXJzIGFuZCB0b29saW5nLiBDb250cmlidXRpb24gZ3VpZGVsaW5lcyBhbmQNCj4g
dmVyaWZpY2F0aW9uIGNoZWNrcyBhcmUgZG9jdW1lbnRlZCBpbiBDT05UUklCVVRJTkcubWQgb24g
R2l0SHViLCBhbmQgd2UNCj4gYXJlIGhhcHB5IHRvIGNvbGxhYm9yYXRlIG9uIHRoZSBkZXNpZ24g
b3IgcmV2aWV3IFBScy4NCkNvb2wuIHdpbGwgZXhwbG9yZSB0aGlzLg0KDQpbLi5dDQo+IElmIHlv
dSBoYXZlIHNwZWNpZmljIGRldmljZSB0eXBlcyBvciBzcGVjIGV4dGVuc2lvbnMgaW4gbWluZCB0
aGF0IHlvdQ0KPiB3b3VsZCBiZSBpbnRlcmVzdGVkIGluIHByaW9yaXRpemluZyBvciBjb250cmli
dXRpbmcgdG8sIHdlJ2QgbG92ZSB0bw0KPiBoZWFyIGFib3V0IHRoZW0uDQp2aXJ0aW8gbmV0IGlz
IG9mIGludGVyZXN0IGR1ZSB0byBpdHMgZXh0ZW5zaXZlIHVzYWdlIGFuZCB2YXJpYXRpb25zIGR1
ZSB0byB2aXJ0aW9fbmV0X2hkciBvcHRpb25zLg0K

