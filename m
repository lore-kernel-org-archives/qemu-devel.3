Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D466606A338
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=g0fCms95
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYRGc-0002E1-8E; Tue, 01 Dec 2026 12:03:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xYRFN-00021u-Fh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:02:53 -0500
Received: from smarthost1.eviden.com ([80.78.11.82])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xYRFK-0007OY-0h
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:02:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1796144546; x=1827680546;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=kXhlgaWrcuor5tRXfyQ2+YmRhuQQeosVpT1BcGrlyUE=;
 b=g0fCms95nuc+SVjWx37QueAFua5gcrff9NUpPjEvqzpZAqL3/FfjlI0M
 FE0gmJ3QeMNfhihjm4lK8wcpbqauzHKSQ6EKhjL1by12j51O075P/mMrz
 plp17BCOnlSPuXLgLhqlf6gJiliZ35AQ8BHAu6vsz8bAj3/AJDzk33c3u
 Hjn6XjIv0nQzoIrUJPKyFma9s0RVgXWXuoekTeZ0CY6LEkaYoFgt3r9HL
 e8p41etGoHvPNtusAtV1CNbOwlLBfUpYM9kAeXKK6qowUik6c6Xuo4Xwu
 D6tk8gqMMomXVfNFzGxWGqxy4+pDkiaMHw7dkYMFbbvzTLMC1LIHaD3BE Q==;
X-CSE-ConnectionGUID: othBoaMXSgmzVDOeWf4abQ==
X-CSE-MsgGUID: SLZ+oXuuSiWT28pCThBZHw==
IronPort-SDR: 6b0efd9b_yDUkUmy94MC+5KhvfMTmYRJ7iINH63jzdWdszSpU1ttUAzz
 Lo+j2TN2Zs47DcUORGlTNmg+Be9xb5LMEKI71uQ==
X-IronPort-AV: E=Sophos;i="6.27,245,1787004000"; d="scan'208";a="49275580"
X-MGA-submission: =?us-ascii?q?MDEzhiLp9lxoMTo/n4GouNj9/ufq4sghKdEkTT?=
 =?us-ascii?q?yLSjo32MhxEgKX89Q01oVa6lowNLyyWxbU/36Ov0bGjBEettzOwpluKg?=
 =?us-ascii?q?P541XimR43U99nRogKULdMzb3tEljSI/8gSygUxga/kRIlsGw/qX6Q1k?=
 =?us-ascii?q?tiQMBBHdQqv/RDRB9yeKo9Cw=3D=3D?=
Received: from mail-francecentralazon11013004.outbound.protection.outlook.com
 (HELO PA4PR04CU001.outbound.protection.outlook.com) ([40.107.162.4])
 by smarthost1.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 01 Dec 2026 18:02:19 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VxSgvEK0vYmuTwIEwdRo5FQJxHw9woWIkoV25imdnOZu6PCitJXtu82UcDeUmQZ1o1aQpLWnc+WWJgB12PcjC3mNbcG9TPYLWIExFQVFDcNtgelJn/nK+THrFXQLa4eYW5YzCe6VmMI2e47fRk/D1JOYHrvECMbDZF86nYwgse/OM+nwfm/2D/1v8QRCHnAaj7kIwtrJIUp/BWlTKM4/hTZyj3SwnmHtFRA8UG8o0NaTqNhxc2lz82xW4hKzt0QD8KGJ+c3ZQkudggoM1sjHij2ylbuJYODJhOt93nkgTZbUnPzELw/WVJnrq8deu/puclOvUtFKRyD+qhI8U5EB7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kXhlgaWrcuor5tRXfyQ2+YmRhuQQeosVpT1BcGrlyUE=;
 b=FfW7CnmuoWgijS7g4qYjSgd5WZnJQijJ4xEltM4J55XSmHogNVDSaMJbKKqfR+8HX1+ya2XAHfwD/tUUd/iJfj/zTZJa8uPKcyGXGyu36a6ciXgnqzRO0zmwefL6xj3edPUOdq4F93bHZ5x5SYGwuN+BS/gGplK/1tuxNhExtZF0CKLyw3IAmRwEuuRWFup/7COmhCB1kVBYYlH3XRPFilncQiu8s3x6V3yA/mScVMOarbacVnV7NApJT+RyoRSxHqSB7cM8PKeqM+XV3Xjhrbogxa+RAciJfw1Mglw+sdj0d6gCVU4ZRX2qRythE5+euz8907oqiv/oV5368E1laA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com (2603:10a6:20b:24b::7)
 by AM7PR07MB6344.eurprd07.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 17:02:16 +0000
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf]) by AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:02:14 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Sairaj Kodilkar <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, Ani Sinha
 <anisinha@redhat.com>, Igor Mammedov <imammedo@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Marcelo Tosatti <mtosatti@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>, Yi
 Liu <yi.l.liu@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "Vasant.Hegde@amd.com" <Vasant.Hegde@amd.com>,
 "Suravee.Suthikulpanit@amd.com" <Suravee.Suthikulpanit@amd.com>
Subject: Re: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Thread-Topic: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Thread-Index: AQHdgLQeK2eae+TSjEapHPUUpDiTm7dHysIAgAAZmACAAIWpgA==
Date: Tue, 1 Dec 2026 17:02:13 +0000
Message-ID: <421f03b3c4609114726eba80b07e1381977a406f.camel@bull.com>
References: <20261130101237.1416-1-sarunkod@amd.com>
 <20261130101237.1416-7-sarunkod@amd.com>
 <380c6454d556d234ca52f8df2bc481177b9e28a6.camel@bull.com>
 <2a384ab2-19f3-4432-9fd1-b9f3d6ab0794@amd.com>
In-Reply-To: <2a384ab2-19f3-4432-9fd1-b9f3d6ab0794@amd.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: AM8PR07MB7602:EE_|AM7PR07MB6344:EE_
x-ms-publictraffictype: Email
client-request-id: f1d8854b-9287-4ee7-ae5a-a1b3fb29d581
request-id: 6dd4cdd8-125b-40d3-ee18-08df4fccd8e5
x-ms-office365-filtering-correlation-id: 6dd4cdd8-125b-40d3-ee18-08df4fccd8e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|18002099003|13003099007|921020|56012099006|10067099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261022113327099003|261022075727099003|261022105027099003|38070700021|22082099003;
x-microsoft-antispam-message-info: IvcKPMWoFmtOFYA5kbOf051tFFCebadT7e0rVnJiWgAkNJPAejMY6wq/dr6KBIiXgI7dSqsP0/Vbw/wH1DDXtVl90yCEVmK6J0VadVpZU8nAQanY3s9AthPjyHY/IQRvdubVSiAx/Bd0FY7YkXQILROxiYVIiLmNGboZabP1Q6FkHViWWyZOD0cK/2VaIvdw/+/kTqDUmpavkZNbdqeC2jDeUsHFoc4p3ilsySoOu54U2giyU+av6AaUt8+GRtF4qVlNhoSHQ9Av738KBiu0Rv5sQYCnWNiBleXPW3IYmC2nsugw6xu2AG9bbwAsJcKHC2cBOvh1qOCbv1slOkoT35VxXg52aDiIGUGRKmXjhz9ZWNyVgYtriVWauYdD9jnXbGR30w13TpR0Y1qdnxZSZDjVwJWSbPngQnQXmC3EYqme8QMdlXnCzfOiLMBKTOzvBLjYUkwMfvisKt+mIb8RTI0pL6vQoYWSYX02SXmucmC2muxhzamsZTsByT4XL3ag4GR9EVUhT9DJUaMePwTR84HWDIeEG+qjkWKldzkBTVfTHtAuMcOygV4QjCo27//YCFRIOieqUz2aDM7r7mkfApUsbjUBSPJrvdrYDcufBPMmrBIC5CxXj5DfuyulNe/ctcSnye3q7I8XlNmKRX+A6YXIzxvS1JqUB3doaAyB7+kT2KAjg7vdrSQPIWZqizC2w/bBgE5JLbPteCMY2BbdfIvSJodqY/n8yAxvjHbQd+Qm5bn1Inx21Lh/xo9Hv+Mk
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(13003099007)(921020)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022075727099003)(261022105027099003)(38070700021)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RUl4UnFlNnh2d0RvUFRGSy9kb3VzNUdrdjFwSmwxc3ZOWWQxRjFXdlBUZTk3?=
 =?utf-8?B?RWZHaUlLL21ZenpnVEViVWJzSkNGRjVnaUYveXRGc0RGY0wvWnYzVC9oKzJB?=
 =?utf-8?B?RTZPNEpwTlZLb0tFTDlCUDJBeFo2SU85Z3U2Mm9jRnF3a3BzVERLYWQ5cW9r?=
 =?utf-8?B?RHRvY05KblhaUkNjbmU0aFlxLzFvUFdpZlNwWnRMR3hFMlRjUVpNVkhUV0g3?=
 =?utf-8?B?Q1dTWWxZbVNEVzFlY3Fvc3ZJdUZoaXkyY0ZFUThtYllTRkN1R1dXcFJXVlJj?=
 =?utf-8?B?WjlCMC9wVTZNRUVhbmtWUXRMVnUwK1o5RlI4L0gyMnZnV2t5b0p4OWdQUUgx?=
 =?utf-8?B?Z2NCbEZpWU9mL2Z6alpyR0hxdWUydGhrL054M0I4UGI2QUlldTdTZHVNTW1z?=
 =?utf-8?B?dmErU1MwQjZYZEhGZWlFTVpaRTdmeTR2andQR1ZVK1ZnSEY1cXNQVWdwQXBK?=
 =?utf-8?B?ZmFReVpqMG9BSHVVc24rL3UrM3Noam9tNWhLYWZtaWZkM0VmV0x6NWNxTTBS?=
 =?utf-8?B?ckFzUURmWkVJSXFWMGxlNHRObE9sNW4rZmZ2eGhjcjdhb09ON0xpQjBQWEZv?=
 =?utf-8?B?bE5QWGRmZlNDVGtWbC96aXdXNGNJVEpKMjBBSGxuYkxwWXVBcm8rbVJkVGdS?=
 =?utf-8?B?N09UQVVmRkliOXNsc1lIM2RHZFF2dnNxL1pIckxrakVEZGJrMVV1Wk1uYzl0?=
 =?utf-8?B?T0xqUGZ4QVZCY1A4S2RzM0hrRFFBeEllakRBWk05K3lWUWxoZXNJZnoydlJL?=
 =?utf-8?B?YU1vVDh5d2hZYk1NWXQ4TGh3OFdDVllZaFliV0NsY3dwdzVqcTJUU1QxeEtL?=
 =?utf-8?B?R24wYS9GNjI5Z2FJMThYNWVqNDlVMXVJZWR3cDNvR1M0Wnp1c1QveG5NUlkw?=
 =?utf-8?B?QWRIZE4zU3lrVmhBcXU3dUYwWjRvL0U0ODJiNnJ6R1RTNTFXL090TEhlNm1H?=
 =?utf-8?B?Ykdla2tPZHl4QVY2QnFrVTlOVW42b0k1SXdCMDMvWk9ZaU1CaHV6U2YrSWcw?=
 =?utf-8?B?WHVGajVHNVl2bkZTWDJEb0ExZVNscnlPUC9vMHBRdzY5Sk10ZGdScjY0T3d6?=
 =?utf-8?B?dXRlbGFwNERUUC9Hb1hlWnpybThaUE1NTXFQcWJhUHI2aXNSWmRjWHN0U0tJ?=
 =?utf-8?B?Q093UlBmSm9LdGdRTnNTajRiaHcreG5uVGVKZjdleXFvZ3IzK01NdWF6RzVu?=
 =?utf-8?B?L0dMTnFNUERCTTVqQ1huM2c4eWErZXV4VkZVSGd4VkliR3AvNEpCZWJCL0hY?=
 =?utf-8?B?WjZtK2crKzRsRmExeDZlWnRZRUxkMWpzSThGVEluL0draWszenNDN0hwdXU1?=
 =?utf-8?B?aWVKTXU5Nm5YOForMFo5LytjeVZZSmlpOVh0dFlQYm1Wc1pKSzVvc1dTbXRt?=
 =?utf-8?B?bWJBQ21QYjhUc2UxRi96WkZsVGc0OG12bDJhZmtEejNhTlljNEJJalNFNlV2?=
 =?utf-8?B?WlcrbVRSU2xvQm1rQnE2TkhqOWlNanFCeHZ1VHVjZUl5VDZtekp5ekNDQ3BL?=
 =?utf-8?B?emMzMG5QYll5anB3YnNjbVpDN1JFaDZOM1NHVU1CampNbE9TM0hzSGFoVlZ6?=
 =?utf-8?B?aTBBVU1IMEhMMy9LbnRmcUFZZ0g2Uk5jSDR2Nzl3ODZUeVIxVy9Ya1FNcnZ1?=
 =?utf-8?B?MXYzb09nMXVZQWFKVkMxMGg2YjRQWVBlcGZNbEhtbzExeDZLUG5SRW05OElw?=
 =?utf-8?B?MldiMER1NWg4RVdjRExqNFJQY05vQkpqQzErbWZRZ2N4bHMwN2dSVURWTnho?=
 =?utf-8?B?YjlkZ3g0bDZlaTJiY2FNbmhoK3FuRklVWU9janlTWEl2cEVGK2QzOFVSOGRM?=
 =?utf-8?B?a2llaHRPYzlZQkllaFF0cUFBRSszNTNzY3FoVDdtVmpLdzRydGxpU215dHBB?=
 =?utf-8?B?T29XTEhiemN3OXVaWVh0L1k3cXFXZjRQdXBhZ2gxa0lqSXdvT0NXanh1N3p5?=
 =?utf-8?B?b0JkMGpLQnBYeWoycFlRTmkwY2VTazc1WkxKaVNKV3I4aDE0dEF0RkJDZE9n?=
 =?utf-8?B?T2ZrUGhjNzZYb3RMeFZFZXpJK0VVY2VBWTdza3kxZ01YNUVtY1ZPanVxUkdY?=
 =?utf-8?B?M05iU3hFczIzMlZsdzFCSThBak9GMW5neGMwZVkzK3dRV2FFSmtEcEJDQjFN?=
 =?utf-8?B?M3pCeEtiTFhON0hPZVZwb00reDlaeTNZSFBBdjc4TksxeUZIS0tsRmlzSm1N?=
 =?utf-8?B?MXA0aWdMU2NBc1grb2dvR0VjWmtwMk5kM1ZjMk84MEsydGdQREhTNnlkRVkz?=
 =?utf-8?B?OXNXVSszWVQ2VlgwWmM4WHdTK2QybG5oeTJ4NFR0OGJndFVJY3ZWdnI4bjJn?=
 =?utf-8?B?bTd4R2p5SG9JY2NoVWR1b1p6VDR4SGRRSGhSdEJsQS9vNUtDaHRlNTBYYWl6?=
 =?utf-8?Q?3qxeawreZ4+UsaQc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <02523567C61C46479C9D86303A884A13@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SH4guMVAEemW2tx7mVi8StkABXe3KmqEsWpnShkYouF64vM24InCvUa2OBNfE9TM9ScqYJH+0tLJ1pj5RYDKFHQaHqkX2FJqhyKZOrnxaQ24qpxZu9pjrlj7k/IfW3eSaBT4wHAbpI5RSelXmyFVHlnO//3BK2jkVqj+f5gVnmmRDA8kazLGLa5MASvEIN6KcNMEi77tXDeQG/TPaFbGwPeIOBtksFf+j/5rlp+70zr5fjQcMKIpBrZQ2bOBiwWTWS2jZMRRlqwwecURecYEcpI8DdCXKSWtns7k/y+WMISPaxw45nmhhmHycAeREm2R+hSxIbFfZYKYcEnJ89LFoA==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8PR07MB7602.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dd4cdd8-125b-40d3-ee18-08df4fccd8e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 17:02:14.0223 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0i3IyrKMPzdCJscyFnPnPPyKXAMbh5TWBLCZWSCKJIfhZgCLgAvLm9xsMiZau0qtzHnthxGzcesBazh06eWvH5feSji/FJgDzGBg0yny6Ns=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR07MB6344
Received-SPF: pass client-ip=80.78.11.82;
 envelope-from=clement.mathieu--drif@bull.com; helo=smarthost1.eviden.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCk9uIFR1ZSwgMjAyNi0xMi0wMSBhdCAxNDozMyArMDUzMCwgU2FpcmFqIEtvZGlsa2FyIHdy
b3RlOg0KPiBDYXV0aW9uOiBFeHRlcm5hbCBlbWFpbC4gRG8gbm90IG9wZW4gYXR0YWNobWVudHMg
b3IgY2xpY2sgbGlua3MsIHVubGVzcyB0aGlzIGVtYWlsIGNvbWVzIGZyb20gYSBrbm93biBzZW5k
ZXIgYW5kIHlvdSBrbm93IHRoZSBjb250ZW50IGlzIHNhZmUuDQo+IA0KPiANCj4gT24gMTIvMS8y
MDI2IDE6MDIgUE0sIENsw6ltZW50IE1BVEhJRVUtLURSSUYgd3JvdGU6DQo+IA0KPiA+IFtTb21l
IHBlb3BsZSB3aG8gcmVjZWl2ZWQgdGhpcyBtZXNzYWdlIGRvbid0IG9mdGVuIGdldCBlbWFpbCBm
cm9tIFtjbGVtZW50Lm1hdGhpZXUtLWRyaWZAYnVsbC5jb21dKG1haWx0bzpjbGVtZW50Lm1hdGhp
ZXUtLWRyaWZAYnVsbC5jb20pLiBMZWFybiB3aHkgdGhpcyBpcyBpbXBvcnRhbnQgYXQgW2h0dHBz
Oi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbl0oaHR0cHM6Ly9ha2EubXMv
TGVhcm5BYm91dFNlbmRlcklkZW50aWZpY2F0aW9uKcKgXQ0KPiA+IA0KPiA+IEkgdGhpbmsgSSB3
b3VsZCBoYXZlIHNwbGl0IHRoZSBlcnJvciBkZXRlY3Rpb24gdG8gYXZvaWQgZ2l2aW5nIHR3byBl
cnJvciBtZXNzYWdlcyBpbiBvbmNlLg0KPiA+IEkgZG9uJ3QgaGF2ZSBzdHJvbmcgYXJndW1lbnQg
Zm9yIHRoaXMuDQo+IA0KPiANCj4gQ291bGQgeW91IHBsZWFzZSBjbGFyaWZ5IHdoYXQgeW91IG1l
YW4gYnkgc3BsaXQgdGhlIGVycm9yIGRldGVjdGlvbiA/DQoNCmEgZGlmZmVyZW50IG1lc3NhZ2Ug
d2hlbiBhdHRhY2hpbmcgbXVsdGlwbGUgaW9tbXVzIGFuZCB3aGVuIG1peGluZyB2ZW5kb3JzDQoN
Cj4gDQo+IFRoYW5rcyAgDQo+IFNhaXJhag0KPiANCj4gDQo+IA0KPiA+IEluIGFueSBjYXNlDQo+
ID4gDQo+ID4gUmV2aWV3ZWQtYnk6IENsZW1lbnQgTWF0aGlldS0tRHJpZiA8W2NsZW1lbnQubWF0
aGlldS0tZHJpZkBidWxsLmNvbV0obWFpbHRvOmNsZW1lbnQubWF0aGlldS0tZHJpZkBidWxsLmNv
bSk+DQo+ID4gDQo+ID4gT24gTW9uLCAyMDI2LTExLTMwIGF0IDE1OjQyICswNTMwLCBTYWlyYWog
S29kaWxrYXIgd3JvdGU6DQo+ID4gDQo+ID4gPiBDYXV0aW9uOiBFeHRlcm5hbCBlbWFpbC4gRG8g
bm90IG9wZW4gYXR0YWNobWVudHMgb3IgY2xpY2sgbGlua3MsIHVubGVzcyB0aGlzIGVtYWlsIGNv
bWVzIGZyb20gYSBrbm93biBzZW5kZXIgYW5kIHlvdSBrbm93IHRoZSBjb250ZW50IGlzIHNhZmUu
DQo+ID4gPiANCj4gPiA+IA0KPiA+ID4gcGNfaW9tbXVfcHJlX3BsdWcoKSB1c2VkIHRvIHJlamVj
dCBhbnkgc2Vjb25kIHZJT01NVSB1bmNvbmRpdGlvbmFsbHkuDQo+ID4gPiBSZWxheCB0aGF0IGZv
ciBUWVBFX0FNRF9JT01NVV9ERVZJQ0Ugc28gc2V2ZXJhbCBBTUQgSU9NTVUgaW5zdGFuY2VzIGNh
bg0KPiA+ID4gYmUgcGx1Z2dlZCBpbnRvIHRoZSBtYWNoaW5lLg0KPiA+ID4gDQo+ID4gPiBUaGUg
Y2hlY2sgbG9va3MgYXQgdGhlIGZpcnN0IHZJT01NVSBhcyB3ZWxsIGFzIHRoZSBuZXcgb25lLCBz
byBhbiBBTUQNCj4gPiA+IElPTU1VIGNhbm5vdCBiZSBjb21iaW5lZCB3aXRoIGFuIEludGVsIG9y
IHZpcnRpbyBJT01NVSBpbiBlaXRoZXIgb3JkZXIuDQo+ID4gPiBJbnRlbCBhbmQgdmlydGlvIHZJ
T01NVXMgYXJlIHN0aWxsIGxpbWl0ZWQgdG8gYSBzaW5nbGUgaW5zdGFuY2UuDQo+ID4gPiANCj4g
PiA+IFNpZ25lZC1vZmYtYnk6IFNhaXJhaiBLb2RpbGthciA8W1tzYXJ1bmtvZEBhbWQuY29tXSht
YWlsdG86c2FydW5rb2RAYW1kLmNvbSldKG1haWx0bzpbc2FydW5rb2RAYW1kLmNvbV0obWFpbHRv
OnNhcnVua29kQGFtZC5jb20pKT4NCj4gPiA+IC0tLQ0KPiA+ID4gwqBody9pMzg2L3BjLmMgfCAx
MCArKysrKysrLS0tDQo+ID4gPiDCoDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pDQo+ID4gPiANCj4gPiA+IGRpZmYgLS1naXQgYS9ody9pMzg2L3BjLmMgYi9o
dy9pMzg2L3BjLmMNCj4gPiA+IGluZGV4IDFiMTEwMWFmMGM3OS4uMjExMzVmOTg0ZThjIDEwMDY0
NA0KPiA+ID4gLS0tIGEvaHcvaTM4Ni9wYy5jDQo+ID4gPiArKysgYi9ody9pMzg2L3BjLmMNCj4g
PiA+IEBAIC01Niw2ICs1Niw3IEBADQo+ID4gPiDCoCNpbmNsdWRlICJody9jeGwvY3hsX2hvc3Qu
aCINCj4gPiA+IMKgI2luY2x1ZGUgImh3L3VzYi91c2IuaCINCj4gPiA+IMKgI2luY2x1ZGUgImh3
L2kzODYvaW50ZWxfaW9tbXUuaCINCj4gPiA+ICsjaW5jbHVkZSAiYW1kX2lvbW11LmgiDQo+ID4g
PiDCoCNpbmNsdWRlICJody9uZXQvbmUyMDAwLWlzYS5oIg0KPiA+ID4gwqAjaW5jbHVkZSAiaHcv
dmlydGlvL3ZpcnRpby1pb21tdS5oIg0KPiA+ID4gwqAjaW5jbHVkZSAiaHcvdmlydGlvL3ZpcnRp
by1tZC1wY2kuaCINCj4gPiA+IEBAIC0xMzIxLDExICsxMzIyLDE0IEBAIHN0YXRpYyB2b2lkIHBj
X3NwX21lbV9wbHVnKGNvbnN0IEhvdHBsdWdIYW5kbGVyICpob3RwbHVnX2RldiwNCj4gPiA+IMKg
c3RhdGljIHZvaWQgcGNfaW9tbXVfcHJlX3BsdWcoUENNYWNoaW5lU3RhdGUgKnBjbXMsIERldmlj
ZVN0YXRlICpkZXYsDQo+ID4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgRXJyb3IgKiplcnJwKQ0KPiA+ID4gwqB7DQo+ID4gPiAr
wqDCoMKgIFBDSU9NTVVFbnRyeSAqZmlyc3QgPSBRVEFJTFFfRklSU1QoJnBjbXMtPmlvbW11cyk7
DQo+ID4gPiDCoMKgwqDCoCBQQ0lPTU1VRW50cnkgKmVudHJ5Ow0KPiA+ID4gDQo+ID4gPiAtwqDC
oMKgIGlmICghUVRBSUxRX0VNUFRZKCZwY21zLT5pb21tdXMpKSB7DQo+ID4gPiAtwqDCoMKgwqDC
oMKgwqAgZXJyb3Jfc2V0ZyhlcnJwLCAiUUVNVSBkb2VzIG5vdCBzdXBwb3J0IG11bHRpcGxlIHZJ
T01NVXMgIg0KPiA+ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAiZm9y
IHg4NiB5ZXQuIik7DQo+ID4gPiArwqDCoMKgIGlmIChmaXJzdCAmJg0KPiA+ID4gK8KgwqDCoMKg
wqDCoMKgICEob2JqZWN0X2R5bmFtaWNfY2FzdChPQkpFQ1QoZGV2KSwgVFlQRV9BTURfSU9NTVVf
REVWSUNFKSAmJg0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCBvYmplY3RfZHluYW1pY19jYXN0
KE9CSkVDVChmaXJzdC0+ZGV2KSwgVFlQRV9BTURfSU9NTVVfREVWSUNFKSkpIHsNCj4gPiA+ICvC
oMKgwqDCoMKgwqDCoCBlcnJvcl9zZXRnKGVycnAsICJRRU1VIHN1cHBvcnRzIG11bHRpcGxlIHZJ
T01NVXMgZm9yIHg4NiBvbmx5IHdpdGggIg0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCAiQU1EIElPTU1VLCBhbmQgdGhleSBjYW5ub3QgYmUgbWl4ZWQgd2l0aCBv
dGhlciB0eXBlcyIpOw0KPiA+ID4gwqDCoMKgwqDCoMKgwqDCoCByZXR1cm47DQo+ID4gPiDCoMKg
wqDCoCB9DQo+ID4gPiANCj4gPiA+IC0tDQo+ID4gPiAyLjM0LjENCj4gPiA+IA0KPiA+DQo+IA0K
PiA=

