Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0998606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=PrAhQYR7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcmz9-0007TI-Bi; Sun, 13 Dec 2026 12:03:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xcmy2-00077C-Tm
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 12:02:52 -0500
Received: from smarthost2.eviden.com ([80.78.11.83])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xcmxv-0003vS-RQ
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 12:02:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1797181347; x=1828717347;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=BDozz4Lh6ZTbAlI73zK6mXtXNAU7G/n+F9SARy+QruA=;
 b=PrAhQYR7F9EstsYTJzjXl9o/APf6zUqIPtMqrsNwK0klx10E4nZZrfUF
 4EPohdpixsSiJl0VI7Vf3Em4zFf3G6XeQqDlsk9jIWLQuL6E7Fag3RKi9
 ZcoOuZI/3LuOkjW1uVsrDAoWd18pS70/BJnKpF/nHVRZ+OsZ2LWSigQFQ
 o1AQ3H5DVMuyexd5U0/QplfRKTi764tV6YScaAWmdxqdZuCqncOrcJwky
 JeLwkctjzIAjJju7SLa6/MyCF1l4pC6o8/Vk+TMCwfEwU/g/GQQSPRKaF
 1/Fz7ioHf4pMl+KZP5Jloni5CnVhkdzGAxlxhU02cVHj+syBELcnfDtY0 g==;
X-CSE-ConnectionGUID: 3rUXX/2nS/W14PFADHPkTg==
X-CSE-MsgGUID: RX5HyKy4TVWWyGX2cZTDag==
IronPort-SDR: 6b1ecf9a_40YAY+Ep+B137gct0MLgtKw+p/DgmXq0kC+svgSo5M7Mrzg
 uf94QM9T9ZT7yb0GQkRHhKX4cFwZP5wp5C5Q9Pg==
X-IronPort-AV: E=Sophos;i="6.29,98,1794870000"; 
   d="scan'208";a="49344393"
X-MGA-submission: =?us-ascii?q?MDElO3qQo8Qkzylja+9F4GmmSzHkXnieE2XG9T?=
 =?us-ascii?q?exDDdopJS23cfs4ysvNeGT4v1ESvFS84vy8evOM8XqI6Ets8kD6NP0Es?=
 =?us-ascii?q?YcBxsKxMKulkAQCU9mDIwtJh5mhpil/1XZCab9lax3XObPgQrbi5d5ua?=
 =?us-ascii?q?P/AJc/doE+3Hlg2cDl+WlKtQ=3D=3D?=
Received: from mail-norwayeastazon11013064.outbound.protection.outlook.com
 (HELO OSPPR02CU001.outbound.protection.outlook.com) ([40.107.159.64])
 by smarthost2.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 13 Dec 2026 18:02:18 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKVquphzcG7vqAqJHE1OzS4wrvfPWk9ELcJJJZfbsmT7cCsbF9YzuwARVPkPdt9hDmm7fmjTcCnZAAfLDN+lVc7PtyuX3/PMcY7yrsk2bVO7EBMH7hHEyeZitXgD+1IkGo/icSo+GqtvYeIOvlk1JEGPbmHs2jqedgnXMIsQHWt3r6RRzRVu55wU5o0v5yAOsi5WYnmefBg2t8mMgvNuT6C6nvM320tOqIvGfjjyAQkIXteZaKVGi0GwbNt2wplPVwP3e5Re3aTnKArCqDe/YdNfYp3IxgF3T/v1FdXI4B6/CIcwBtkpJG8e10qd5eo/tdv+bxvFz/ZhHPtR97Md+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BDozz4Lh6ZTbAlI73zK6mXtXNAU7G/n+F9SARy+QruA=;
 b=J1nMpUeavqL7IXq0mlp3h7ODE0jgV/0CZGEv5OVGxYGPLnN1Lvbtc69bLi9+RqIw3LATuYF/51VvzSn+3OEIfnHnE+hZVSi1TNpDY2lHGaXGJrTUqCQj+5SwzeCQwwIpXHZkc55yuwGrVk/NPXeYcsfNiEVlAgtkJMht8JF2UmRxBiMvqC1JpeMjSA0Va8OgW6fxLP/LNgo9Aojf9lI+/wgQ4e0sS3so6OHvGQKsjFjlxbUb9NwV2eL/z+fTe46uM78pBeRtwk7lfNPEAOWl2Jgw513VyGO3mFA9FUIL73YYj93a8M6aj0a+j0iqe5+JAQMF0z/A+sWmegPuJr9bFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com (2603:10a6:20b:24b::7)
 by GVXPR07MB136792.eurprd07.prod.outlook.com with HTTP via P2P;
 Sun, 13 Dec 2026 17:02:12 +0000
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf]) by AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf%6]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 17:02:12 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Yi Liu <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "zhenzhong.duan@intel.com" <zhenzhong.duan@intel.com>
Subject: Re: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Thread-Topic: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Thread-Index: AQHdiw+ulJ8g+/Vq8kCY1PzbbN2uArdbMUQA
Date: Sun, 13 Dec 2026 17:02:12 +0000
Message-ID: <1f9074ef7f304f0810731fd6de8f992608f01f8d.camel@bull.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-3-yi.l.liu@intel.com>
In-Reply-To: <20261213143639.60795-3-yi.l.liu@intel.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: AM8PR07MB7602:EE_|GVXPR07MB136792:EE_
x-ms-publictraffictype: Email
client-request-id: 5eb39126-8f02-4d74-a868-83ab31235f4f
request-id: 2e7d3698-68c1-4a48-9e37-08df593ad505
x-ms-office365-filtering-correlation-id: 2e7d3698-68c1-4a48-9e37-08df593ad505
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: 3DFteWlYwlKzKUSpbu/hBFIZHrCBop25+a+bMJEImtmuWpgr80z8DJrG+3OjbZDNxHzIDJtC+ATNR+pII6k+s8wlP39CUW2lU20rbQzgTg0DflA9k6VDDXku54Drr9fKxWSuZWGNsema9zO7v/443f5mBrC8WkQMiBRAtH5OrYZ0Kb62MWWP/eAjSPXbHptjGeQ46YVdNRWblnZ+BSy2/M5mvZepHwlxp+KqTxDn09mS/FzjcnmKOdgAeWlYa+cxMDjJnFh4t5M5HyxkKdRFCKqZCzQAFXiqUjhqPRlWUdSyaDIq+bR2GJ2T0LTmYlAWpdhSrLsUiUsk+kuDqJxq8V4soCcUeYA9lYWcdXYUPTl7BZNQ9rPw0PVA7LyJReMLsgGFzLTiKw0vdpoblz5E1Mr82HgrZZ9+835/t4e/7OYJSTW0kRAsSn9ia7WlhTCyokywDcQaCg5e45BGp20Xilspt/Kd51PfD05vvGBb0Qcd8Sx92W1DA/1ouamPJNUrV2T5dkc6OWNr8FoiE/trpIexCbCTrGV13ustYrTE+fgPR9vnlDSPSblN5cGhRxnYb4+C/5r4KUbF6yYwlg1Mys38OGZJGKVPKkbw7Uc6ktTxkFNwa2pOYe3RZp6S0iGfuyGIC3sW93sIKcn8k5MTj3CGHZ8xD0C2U+XkP+jYLudXD685DPU0CZN8c3z7dI0ro9v0/pN1K8NrgjuhBJifJkqtZ5JcGJNpPBmlrX86sMo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QmJ6ZUVNMVNTNWV1U2ZiVzRBRThkSXM2SWVwWG9yenlIZTU1Nm1adEowaGNC?=
 =?utf-8?B?OXV5WU9PMkUwSDVndkZwcy9jQThOVExoYWlFMkNvS2dqU21wdWpSbk9aMnhP?=
 =?utf-8?B?ZFVpS0dlb2pFaDVVaTNIaVlMaFBTdE9qSExobWJmNmJBUUJlZWl0RG1DbmFD?=
 =?utf-8?B?bVd6QTF6OHVPOTFYUGpLZXRzRmlycmVjRlBRZWZEZ2l4SG1RNEpsdHBxOWpl?=
 =?utf-8?B?VTJCTlhOMkpkbFlqSGUzWlJZWmRtOTBERTBSSlVyOEU2cmRNSVJ3NTRHbkxS?=
 =?utf-8?B?aEVoME42c2tsdkJDZlZ1SjNhUzN0THdvZXlUamxza0YzOFVVaUNRL3ZHbnZu?=
 =?utf-8?B?a1poQUxBbkNueUZmUlVDREpwSnMyL1RUQzBCektMZ1FnTmUxRTBUZjFIUi9U?=
 =?utf-8?B?cW1UeWNqUHdETGpaL3ptSk1KNk55enllQUxDQ1Z4RWRqQnVmMm5OTllOZE4z?=
 =?utf-8?B?V1FBbm52YlBlQThEd25uaWY1VWhwcmJiZ0JSRFdpQ1U2SmN6ZDJ6YlVPb0h3?=
 =?utf-8?B?am9mMVFFV2RiVTlETmhiZW9EaHJualczNGt4ZVhTRnhiUERtSWRQcUNiSkFs?=
 =?utf-8?B?ODJQN2ROQU4zUU1oUkd6b21YZ0I2MGVtM3RBSUYzczlFTGNLUWl0RkhZRU0z?=
 =?utf-8?B?anN6aXdPdEhlR0dFelVvUFRHWDFzaHR3eEV0U21ibC91OWxiR2MzbVRmbGZE?=
 =?utf-8?B?SkJUV0ZadjNPY0dJWWlhdzFMQ0VYS1paWUJRME5wWkxUVHB6bmNrQmNnREN0?=
 =?utf-8?B?SWdKbnE5Z0ZjSGl0Nlpob2RoSGtXYVhyVlNkODZBUjJxWWZqUjhQSDh0NzFR?=
 =?utf-8?B?ODdBWVQ3c2pOTVljQjJwUXU5bmJJUUFISDNJTWpJRXdycVRDNk9HSVZ5TzFB?=
 =?utf-8?B?aWFaYThJZ1FVdDZ5bGlwZVZWT2k4a00xczNuQnJZVVdWbXk1a0F2eDdMakd0?=
 =?utf-8?B?NVhjODY4cmRwRmFJdmNMMTBrNTRTOS9iSDV0WnVUR1haZ3VaankxcDVmRU5K?=
 =?utf-8?B?Y3FmMTQzMVVCNU9vQVZudnpxYXVUWjZITERnRlArYjBKV0NHc1JlR1Erc2Z1?=
 =?utf-8?B?dldnclQzb2R6R04zWVRMZEpJUXNMbmgwSm5meDJ0b3FBUmM4MlQ0bitwVWx3?=
 =?utf-8?B?VGpIU3VSSE1rOVFpNTZjVzUxOCtybkgycjk2Q0QzYXJDVnB4QXlxNm5iMllO?=
 =?utf-8?B?S1R1MG1keWNVcjBjdGc1TWJibjhUYUFpRElTUzJUbnk5ZFpReGF2WXF3d3Fq?=
 =?utf-8?B?WXpwSFErVUVLR004RGJFY0Rvbi9xbWJQUVRlL1lVR1VpMTB4VEFsdHZmNFBq?=
 =?utf-8?B?V0cxaVdqWDc3cWZDbnYvVGd2ay9lRGFlRE83bHphS2xBYnVtT2NxOFVET1hi?=
 =?utf-8?B?MWMvZ2xFTVJuZmhYQWRtdUhTYUZqZnBxTmc4MmhMRXB0dW9lTTMrRllEMlFp?=
 =?utf-8?B?cjRMT2tXOHdmWUVxcFZKVzN4TnpiVHBVZHBVWHFLem53TU1XOUhVcjBsc2ZP?=
 =?utf-8?B?ajk4ZU9mY0NwdEoyemxSNjhoU3RoeVg1WGhEeXJ6VTNxTVpFdzR3MlVEUlQy?=
 =?utf-8?B?OGZxblBHNEVvZTFaMnhtUWJPZE9jRXZUYW5BZjZmVmFQb05Od0lWOHNnTWVN?=
 =?utf-8?B?YS9DbUxZVS9KaUFSMjJ4R3ZTWHlDMkp4M0lSRWZ4Slp0WDlMQ3NzZG1KK1VO?=
 =?utf-8?B?NDF3K0VvVWNGdXMzSTJERjV5Nk96RXpOSVQ2VnJoNHpKNnQvcTJ6UHpWa2NF?=
 =?utf-8?B?dmRIcU8xaEJBSE5zTk1pOXdudzhrR2hMQ0JRWERkd1hQczlCam16bnZVeTFS?=
 =?utf-8?B?MlZGQng2NGxOcUx2dVRTWUxwdFVnSkZTcWYyVDRmN3ZKaTdvK3JHMUhPMVZv?=
 =?utf-8?B?OW1WUzJRQ1NSUzEweHNxODVyODlNbkhJeGlRUTlVMG9TZzQ2Kzd1RnUwMERB?=
 =?utf-8?B?c0xncHdaTlNudGdPWTdwanJMaERwc1ZPdjMydWVKUlFuRXJEYVN5QmZHMzBI?=
 =?utf-8?B?UUt0NWIrRUEzZFZCSUV3MUM3eDkzT3ZrV056YXJweFpMN0ZhY29tbkJzVFpa?=
 =?utf-8?B?ZVRxV3d5UW5DeHZhS2Znak9WN3ZSM3NnVm9YNWs3b3Y5bWgzZDFhQ3dsVC9r?=
 =?utf-8?B?UXZXWmhKcVA0S0ROZWlzWldSS3ZBSzAyLytXQnFwNE1Ca2dNUXZrTHdqMlZv?=
 =?utf-8?B?VjNHV1FXaWdDWER6L2dmTjMxbGJwbVQ3SS9uM1JweTJoQ2NPc1dPUEVZMzBU?=
 =?utf-8?B?cDZJLzhuMk5XcWtFeWNtZGVWNkNudXVsRHVIT0RjaWNSZXpSZ1E4OFFoN3RK?=
 =?utf-8?B?Lys3NGllNXRLc1A2NFZnUzBUTXFLTnBxUkJpQ0xZQTFiVlhYTi9kYzdFcHJ6?=
 =?utf-8?Q?tSoC+oB7gQEQHrVc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7B1C4D8E6CA6414F948377F6C9A2235F@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pMcOQX/9t1CkVOvkBq6wdOJf8/m9fsXA9ladcTCVKBg2y06qpcZhOZqwaF0IjB9qmzJ98PYtIS3om1tBMWBJuRLtwOP5XaHIxiVAujWhj4i33+sntlD83mKvrNdN0TZbMjIdDQ9MnuHIbmRUHj8iO+gEgb1JGNkrLFe3yte1ss5ScsgESV3tdveUgIQijk8fKIpoodyXmYqeHoWod43KjBkKI8IyqOSGa04MnOpWPaGtyGFfRf5qL3+nYkc5jit9RKpz5489m3lpIPVGC7pI5ixsq6GqmTN19p6Fh9h/e4FfNnSrbPt+9NnPi3deCtrNKis6I/UHMLQa29zT6oESnw==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8PR07MB7602.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e7d3698-68c1-4a48-9e37-08df593ad505
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:02:12.6463 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vEf7JxLSzgTEXLk35waxZt2+SJVbGBb7e+uCNUjox+4p6PsKY4fR3rNTpAYuL1tZLbUtE6+cbWXaPGBHuZOGuJdyjlGyOwu7/KnByZlsHjU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR07MB136792
Received-SPF: pass client-ip=80.78.11.83;
 envelope-from=clement.mathieu--drif@bull.com; helo=smarthost2.eviden.com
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

SGksDQoNClJldmlld2VkLWJ5OiBDbGVtZW50IE1hdGhpZXUtLURyaWYgPGNsZW1lbnQubWF0aGll
dS0tZHJpZkBidWxsLmNvbT4NCg0KY21kDQoNCk9uIFN1biwgMjAyNi0xMi0xMyBhdCAwNzozNiAt
MDcwMCwgWWkgTGl1IHdyb3RlOg0KPiBDYXV0aW9uOiBFeHRlcm5hbCBlbWFpbC4gRG8gbm90IG9w
ZW4gYXR0YWNobWVudHMgb3IgY2xpY2sgbGlua3MsIHVubGVzcyB0aGlzIGVtYWlsIGNvbWVzIGZy
b20gYSBrbm93biBzZW5kZXIgYW5kIHlvdSBrbm93IHRoZSBjb250ZW50IGlzIHNhZmUuDQo+IA0K
PiANCj4gdnRkX2dldF9pb3ZhX2FnYXcoKSBpcyB1c2VkIGJ5IEZpcnN0LVN0YWdlIHRyYW5zbGF0
aW9uLCBidXQgaXQgb25seSAgDQo+IGhhbmRsZXMgU2Vjb25kLVN0YWdlIGFuZCBsZWdhY3kgbW9k
ZSBzbyBmYXIuIEFkZCB0aGUgRmlyc3QtU3RhZ2UgY2FzZSwgIA0KPiB3aGVyZSB0aGUgZWZmZWN0
aXZlIGFkZHJlc3Mgd2lkdGggaXMgZGVyaXZlZCBmcm9tIEZTUE0gKDQtbGV2ZWwgdnMuICANCj4g
NS1sZXZlbCBwYWdpbmcpIGluc3RlYWQgb2YgdGhlIFBBU0lEIGVudHJ5J3MgQVcgZmllbGQuDQo+
IA0KPiBGaXhlczogMzA1ZTQ2OWI3MTg4ICgiaW50ZWxfaW9tbXU6IENoZWNrIGlmIHRoZSBpbnB1
dCBhZGRyZXNzIGlzIGNhbm9uaWNhbCIpICANCj4gU2lnbmVkLW9mZi1ieTogWWkgTGl1IDxbeWku
bC5saXVAaW50ZWwuY29tXShtYWlsdG86eWkubC5saXVAaW50ZWwuY29tKT4gIA0KPiAtLS0gIA0K
PiDCoGh3L2kzODYvaW50ZWxfaW9tbXUuYyB8IDkgKysrKysrKysrICANCj4gwqAxIGZpbGUgY2hh
bmdlZCwgOSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvaHcvaTM4Ni9pbnRlbF9p
b21tdS5jIGIvaHcvaTM4Ni9pbnRlbF9pb21tdS5jICANCj4gaW5kZXggZGYyZmQ2ZmYwZC4uNTVm
OWY4MTlmNiAxMDA2NDQgIA0KPiAtLS0gYS9ody9pMzg2L2ludGVsX2lvbW11LmMgIA0KPiArKysg
Yi9ody9pMzg2L2ludGVsX2lvbW11LmMgIA0KPiBAQCAtMTAyOCw2ICsxMDI4LDE1IEBAIHN0YXRp
YyB1aW50MzJfdCB2dGRfZ2V0X2lvdmFfYWdhdyhJbnRlbElPTU1VU3RhdGUgKnMsDQo+IA0KPiDC
oMKgwqDCoCBpZiAocy0+cm9vdF9zY2FsYWJsZSkgeyAgDQo+IMKgwqDCoMKgwqDCoMKgwqAgdnRk
X2NlX2dldF9wYXNpZF9lbnRyeShzLCBjZSwgJnBlLCBwYXNpZCk7ICANCj4gK8KgwqDCoMKgwqDC
oMKgIGlmIChzLT5mc3RzKSB7ICANCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLyogIA0KPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICogUGVyIFZULWQgc3BlYywgdGhlIEFXIGZpZWxkIG9m
IHRoZSBQQVNJRCBlbnRyeSBpcyBub3QgIA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICog
dXNlZCBieSBoYXJkd2FyZSBmb3IgZmlyc3Qtc3RhZ2Utb25seSB0cmFuc2xhdGlvbjsgdGhlICAN
Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAqIGFkZHJlc3Mgd2lkdGggaXMgaW5zdGVhZCBk
ZXRlcm1pbmVkIGJ5IEZTUE0gKDQtbGV2ZWwgdnMgIA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgICogNS1sZXZlbCBwYWdpbmcpLiAgDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKi8g
IA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gdnRkX3BlX2dldF9mc19hdygmcGUp
OyAgDQo+ICvCoMKgwqDCoMKgwqDCoCB9ICANCj4gwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gMzAg
KyAoKHBlLnZhbFswXSA+PiAyKSAmIFZURF9TTV9QQVNJRF9FTlRSWV9BVykgKiA5OyAgDQo+IMKg
wqDCoMKgIH0NCj4gDQo+IC0tICANCj4gMi40My4wDQo+IA==

