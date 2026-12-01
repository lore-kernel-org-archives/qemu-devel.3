Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30475606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=e8vaTQYc;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XEeTg7ut
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFsq-0003OE-PG; Mon, 30 Nov 2026 23:54:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYFsp-0003O1-CA; Mon, 30 Nov 2026 23:54:27 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYFsn-0006kJ-Hu; Mon, 30 Nov 2026 23:54:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796100865; x=1827636865;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=O71qN5496cJ1Bf3BcZI0KnLtnpEP6zlBx3IV8aP22jg=;
 b=e8vaTQYc/ZO1tM8rZHslfou3WHJjvCATiG8zVyltv2VHQKtf6YjghoK5
 4bFjozpieG6vsq9ptyCXaBIS5l67LmM46qExrewjU/5E4Gg1MO8HZ7BVg
 xj4/YqwfKuw6KH7tar43OQmaTZ23kIMEPaQrS+DFQQZ67/LZajp45VcSg
 9+7/EfgiWiodykR87pT1+iaSIjEdPCZwqpdwaX88K8dQYL2UBmHj1exDL
 3ifTerv8nG9qHZq36FKZStEGESUX4Cb31SRjlwfplOcsa4Yp0q9aIfx/c
 qtQrYGfb5rCaq34IKLUGBotrS3gzkYgQv9+d01ozlomnoGt/vEO2PK7RW A==;
X-CSE-ConnectionGUID: 9GwDRKxLQ7q2RY/u5uDlgQ==
X-CSE-MsgGUID: 3M0YXaR4QYKLM3yoWjFISA==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="162101196"
Received: from mail-westus3azon11012067.outbound.protection.outlook.com (HELO
 PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.67])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 12:54:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c58lS+udBYsKACttuI+Qgl/lYQCdo40qvc/QuDRmU+muj6SmpAZy3JfTC/A6BafB3SdzqXH3XhL+WSOdPh4g5Ehzu74TT81wSS1moZ4HH30b+LkzlnZFfEXQ9pliqaTdcTNn3koAR1+MU55DvLT+SVOB3dwo9FwHMdKGEaHwUbdd578ZO8WvlKuWZiOBDrT0yYaLJ8JF1rjd9w50iQM4RIdLgRZ/CWoRvkipHExbOlLKXqGl0V8a6NNVlcb7lixfiz39XFuenJlm+dJ+/D1AivvdYtUPzQlobJxbXjf9ngZJ4505ngfl75fz8Uvcs1aMfZvrIgRakR8BYYoyzHX8FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O71qN5496cJ1Bf3BcZI0KnLtnpEP6zlBx3IV8aP22jg=;
 b=IhJ8sXi30LIsGg6uYF4uffSnMxSlnPG79gBOwviAPvKvVpfck9UFUQwjLDeqLpitnjZJbeikJMEzKum4MyykEfN/wrQvUhFBISzpbkPkksyM/aAcUxSJvGBxrzKOrTn9Pi+B0s8bC0iOKDOzru3qRrHcvkNbO2Bz6501x6nwIuxrWN/wg4rXVoRXDy/ysO2UkHUlcit4gUGzDGGOB0k21TOzgjr97iWlWb/J61MkZ006eO62WdBDQ0vguDh2W64RZPH9+uBsK5zx8Z1kUJeQcSDfrtvFWGvb9ZiHBQDhqc0y0azN93B8RAFUOuf9S+00NESr8+onX0nQ9JrrwrFWBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O71qN5496cJ1Bf3BcZI0KnLtnpEP6zlBx3IV8aP22jg=;
 b=XEeTg7utOwkWYREyJ4Ao9pU9maH/an/V+XRmpvY/4HZys7wd7ADB2l1OFMGDBIC6GzCyvpaTAu4qyNi7smyJy1orUcvhVpCNPRvykanctkDfQr2BxtkAFvV9ymAy0H7ynLk5W6vJxxrzb1Qffye28zlYytHgk4wRoDv5Rdnn74Q=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by MN6PR04MB9683.namprd04.prod.outlook.com (2603:10b6:208:4fe::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 04:54:20 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 04:54:20 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "pierrick.bouvier@oss.qualcomm.com" <pierrick.bouvier@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "fea.wang@sifive.com" <fea.wang@sifive.com>, "frank.chang@sifive.com"
 <frank.chang@sifive.com>, "quic_gzancane@quicinc.com"
 <quic_gzancane@quicinc.com>, "jay.chang@sifive.com" <jay.chang@sifive.com>,
 "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "gzancane@qti.qualcomm.com" <gzancane@qti.qualcomm.com>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "brian.cain@oss.qualcomm.com" <brian.cain@oss.qualcomm.com>,
 "mburton@qti.qualcomm.com" <mburton@qti.qualcomm.com>, "jim.shu@sifive.com"
 <jim.shu@sifive.com>, "max.chou@sifive.com" <max.chou@sifive.com>
Subject: Re: [PATCH] target/riscv: add SiFive S7-AD CPU profile
Thread-Topic: [PATCH] target/riscv: add SiFive S7-AD CPU profile
Thread-Index: AQHdfpdNdLcq/yd1uE2oAakOaMrFp7dHot2A
Date: Tue, 1 Dec 2026 04:54:20 +0000
Message-ID: <011f230320ee1458615f3d6a6ab40de8ef3b9125.camel@wdc.com>
References: <20261127174640.406897-1-pierrick.bouvier@oss.qualcomm.com>
In-Reply-To: <20261127174640.406897-1-pierrick.bouvier@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|MN6PR04MB9683:EE_
x-ms-office365-filtering-correlation-id: 58781068-a59d-4111-a117-08df4f67296c
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: Vn4uAjbZGL7Igx1t0rMt/GrRuGiJxwcNkWvhCkPJ06DAaAmd+STTMfg6dVKtjJLMY9S6rWh7TGHRzEO4FOz17R4h11vVPtq7y/Nza6puY4vfuNR1H2iu4UCx2jc9mBlFgSq+VCU+Eed/OUX+m8kavAikVJc1CFlot6gxtFT5yW//TSZeF/DxhXUQf32t8xDWAqMWpCK+sZPVqpyWLHAoOjaCDOhnyx2s20gQFEuX4qhNzTaTGv4DODGfipVCxXb0EwnauMYqSTloDoi8r10eHVvpAvkRTOsjbqSTBfxi21DzAItY8iBd8aIQbBJqcoq7bck0R2Qnl+QS/llNS6Alqg3xEnDJfTVdGne/d6R8CsXcW2eY0AYcYfO6l/gcJ54K/W8Trlcrfv6EXj4mjgGP3ZuS1hsprGTEwg7n1t6DuuZWLhonp7jmo5nSYLIfexB2Pl2m1Bl+QrlAIJVm1hkqeFWxhlHa0q37hLqS1IJMjX4C8M+JXBulGqpfJMRndd1snHoLR11LT9qL5eNyahvymTvBzXuSppyk/E0nyn8TWcOoKI/PARGO3cK7pG2h3cLazO2t/86Fya1VYUTm/FzXzg0OAL0cAz9+hwM1gdWsLczLJj8hYoQUUpGeoPWU9RatYa4dIcbX1v079PJR8NScly9s0gQKLrJZTi6wJT1fmHbbKGr48gvZGIemsz3C+TbrlImrhGddnfK2cJVdlYSalelgtLaFNwFxYyJ6fV4vAbo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NTljN05xUGUzaG9TVUkwVmVXT3pRdTk0MzBKbzFjVEo5a3pWVXFLenhGb1Rv?=
 =?utf-8?B?VHNrWUxHWFpsMzg0bk1HZ2JjNlRHZVNRbmQyWlBYUWRaZEluVDZhYm1COVhC?=
 =?utf-8?B?Mlpna3p3ZVpoMGZGTVpEOW9RM2hVMDFQeG00WnAvUDQ3NDlqRWJIRHZGNUhB?=
 =?utf-8?B?bnpSWFpUYXlWbXVqMllad2d5bHZLV1R4dXpYem9tbm1rRGxsOUkyeXJSQ1NS?=
 =?utf-8?B?c3ZCTmtDN0VQNm9ZSCs3ZGNtKzhsN1FVL25zWFVIeDI1MGxKVVF1RWk5ZzhC?=
 =?utf-8?B?VDJxYXBGZEUyTFlBVE83RkFma3pMYW12STE4LytZcDBWYVNpUzVGS0l4WWZW?=
 =?utf-8?B?b3JMLzNKWHQvbVlQcDRxbWErMVBuZ0NzWUgvRUdUcUs1NHQ4bTM0UEJxUjB0?=
 =?utf-8?B?QmhhNnpQMW81T0RHVjRIOWk2WGZDcDFJclo4OUljRW9yUVZ1N2gwYnpVZ2V0?=
 =?utf-8?B?bTJEejRhaU5wOWhwdjN6YVJYS0o4ZHVqWkZWblVkT3krNWprL29jb1V0cEhG?=
 =?utf-8?B?UURXS3NmZ3BUTllSNE9Cc1Nnc1BubUl3MVdIK0FQYWxXZEZIc1hsbzJpb2xm?=
 =?utf-8?B?OWZUWVBoR2YrRkFsSHBBa0svRk1qU1RCbGE1ODFwaVFxQ09kTGtDN1MxTWFY?=
 =?utf-8?B?RFc2UkxkM1V2YnBIWVd5dDNKMFcxQWNFTmdHTEF3cC85QWpLUVlUVzRhQ09W?=
 =?utf-8?B?QnZsd2JnREw1RHBYdytUT2xpc2JTbG4zck1DK01mYnp5Kys2cGI5TmV1ait2?=
 =?utf-8?B?dXp0bXVVaUNLUHNaY1p2N3p5dDdWQlJOVDdjZlFNWkpwdnYwUHBoeWJpeW9j?=
 =?utf-8?B?NXhXeldSSVhkWXI1aGJ3MlRkZ1VGVkJqbHJwZUJ6bjc3U1F3U3k2QXN1STAr?=
 =?utf-8?B?c2RxK00xb2daa1hFV3h5TW1EaElseVJVRXJZUXYyVTBJdEF5UU8zMnV3amJW?=
 =?utf-8?B?RTFPWHltbVFqaTlZQW9aYWZMRnJhaG9NMVVpV29aMkxab2JVcExCUFRhMGxy?=
 =?utf-8?B?ci9mMnZ2eHk5ODV4SDVNbUU5eVM5VTVzb1FCVnB5REM5N3loa0VtdS9MOUM3?=
 =?utf-8?B?VU1sMERWNkJGZW9sUlNjUTArOUdYVklOa2ZGUlhwb21aVm53WlMvSmYrYUds?=
 =?utf-8?B?TEtVK0VOSGMwMDVBMDVSSHdkZ3paeW8wN0ZIYlJzWTZGdlFlejhETFFhMHlO?=
 =?utf-8?B?U2xIZDU1ZnRMVTdrNmNrYSsxdk5vR3hPVzI0aUtZRWFlOWE5TVN4dHpFSWxp?=
 =?utf-8?B?V2lleVJ5LzVPWEhGMkRCUzVFOGVzdjUwaUJpbVgrNUMydTh0NnZFTTZ4OGY0?=
 =?utf-8?B?SXZhdmNQQ3pneDdIcnpXTzBaSmpFc1BGbG1MajgyelgvTVhwdkdLbWozQmNS?=
 =?utf-8?B?L0lLRVJtVy9mcHI0OWxYTWtrdDMydm9wNmJPRkEzVHFyVlpGMlBrY2hwbGd5?=
 =?utf-8?B?cnljb0NLYUU5ZE1XSXQ3L2dxelpmM29OOTY3TVd1S2tISml1SkExQnQ2Nkxz?=
 =?utf-8?B?Wm50YkF1OU4xRXpIQmo2bCt1MnpDaVNDRXBpUTVTUWczNHROaUxSUkZ3end2?=
 =?utf-8?B?dUhHNXJmUVB3cFpKeTJUanFOOGZmbVRYVkhIVG1kampCdG9QL1VyMTVxL2xM?=
 =?utf-8?B?YTdraXpRNjRxRXNTUkltaWE3bzRHWGFWMlZwQUoxcDZwUjIyWUdQaUE2cU1j?=
 =?utf-8?B?MVhabXhyTVp0TXlPQmR4OFQ1UFRRZmZMS1ZqVUhSbVlZSHFXUzI2ZWFsdjA0?=
 =?utf-8?B?N09vQTBJS29sbFVra3pSc21ka01EdnZxOHo3dE5OWXdNUlA4dE5rZ3F5V1Ax?=
 =?utf-8?B?eGE3blh0dXhHbVlHY1k2aUdNLzR4WllwL1JXZ3hyMndCemRPR3l1RGNIdFRJ?=
 =?utf-8?B?bEFsYi9XRkl5Z1RQQnE2bUdzTlIycWtBa285a1F6NHVJU3Q3Z2tQWG81MExD?=
 =?utf-8?B?Rms5cmVzSTAyc1JCSTI5cTd5cnZEWmYzVTNsWm1rRlR4OGd6SXBjai9LZ0ZH?=
 =?utf-8?B?OHo2QytNT0NjbVNOUEVFaFdaVVErNDYxT2VWdG5pK3k3SSsxVTdhWkdySlRU?=
 =?utf-8?B?ek5pZnJyTXNrME9hZ2REcWlabStDRUlWeWc3QnZrcW9GSlE3Z3dubDFYeU9V?=
 =?utf-8?B?Z0FINGc4UllSbXNLd0dXZndSYlFzclIxa05hNHhsemJjcGE4NVlFTTluVFd1?=
 =?utf-8?B?eEJGRDV2dlF2dGJRa3lBNmlqL3YwbGUzVW9LK3RTNDQzWW1TSWo5dVdObVNR?=
 =?utf-8?B?TGdFSEREQ1JJVElOYzRXOUJyZ3V0alJvOVBJakJUODN5d0ZqOGdZY21YakM0?=
 =?utf-8?B?TlVYaFg5VFdSTUZBODJaZ0lZQzBvN1duN2tMZWl1SkhmOXVVZngraFFoTnBw?=
 =?utf-8?Q?GKuEyWObxf6YBV+Y=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C7AF204C79B9B546B68ED13C4D199341@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iQF/KPFfuGzXDhDe3u1vL8PDYQmfRU7PWHf4wtCitB2GekKqtl7W87KKDmjGuSnZtZwasAQ4C8PhRwI+hGLgCkqYRfhOEULIEQWGHedUUbEdjqnaMkVRxbdvD3CxtPzKS1C+QG0rV5CHKcfa9d6xvZWbkgFD3yWxKGuGGFNkbQauxstvsOe5GK8dB04yJ5b39z6bDOKAdMgLbUzYZE0cQs1WkZsgqn7fprnxjOXXAsyDGKN/z8umg2bvhs92XEHFYvDcPNmvzTFTGYsgaoX+Okyimd0VhJ0iNTloZlJMPAd66l6XiKPHHcyBFI1Gph4UvPEtYFTqmg8l3CxcDr81Cg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: AirU4cg4NE0Jb5GIKRR2ube349iRglmnq0NYkCLIrzYr0Wd3+NbIx1XVaxMTXsKyx2erZszIvPSbtVarCd2mQS95tO22sFJk5+V/GB9/i6C/Twn0WpFFZmYLDGiPPMuB9Jg90PeN73ri73xFqD7NdyRt7OskAMl7th1SAOjaUQPFtvWGLt1b2tOme0N5+O44+qI3xTNU4+6iL5wHFIaOn15wmy7/517UTvp7+nrTmX5w7EKIE0euDLsExY4D5fRGqgVVFQrB7vPF2NIPyHjPtSx4iHxJ2xbbZmEzGtQdZAXX1s6BU1hvlZMoNjB+4DGkdpcTjMP0d8q42LxHsVQi5ezssObDLtGzUW4JujlkAyKd0CpqWBSGp6JsdLC4I1YTrbNJ6zBcIf4BfQR3+M6rhmTzF4K/ygI2w47D4BEX3+h9i+yirQwrwJy7GxxGGFU7yiAzqsqBdbY/bcIAnfcDMDtpj1qnD3OhjBW9CcFhefF4uBNmmyczK8l+l84cheGujY2zWTCVUoKYvILqnhRgY1IXXKPGvTd4T+YFr2FKEafmO1uTmTl4wQ7jGXwFMNEVD+FDBn8J+tel84ZHpliOWHDOgzkcwoZuaJSRKtNuoSN+zYJKwOXG4wbS1QLm6qQN
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58781068-a59d-4111-a117-08df4f67296c
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 04:54:20.5081 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qM8YnFfAZz9P3ddWEBcumr9eaIDfNBO4lKi0NWrjnr0fWjmTvbrRiyqAmCWdsQtiweeEZeJx7aRLgXdmJVtiA4zx87Npb++uvXewKICVL+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR04MB9683
Received-SPF: pass client-ip=68.232.141.245;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
 helo=esa1.hgst.iphmx.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTExLTI3IGF0IDEwOjQ2IC0wNzAwLCBQaWVycmljayBCb3V2aWVyIHdyb3Rl
Og0KPiBGcm9tOiBHYXJ5IFphbmNhbmVsbGkgPHF1aWNfZ3phbmNhbmVAcXVpY2luYy5jb20+DQo+
IA0KPiBXZSBhcmUgdXNpbmcgdGhpcyBjcHUgaW50ZXJuYWxseSBhdCBRdWFsY29tbS4gQWZ0ZXIg
YSBjb252ZXJzYXRpb24NCj4gd2l0aA0KPiBTaUZpdmUgZm9sa3MsIHdlIHB1Ymxpc2ggdGhpcyBp
biBjYXNlIGl0IG1pZ2h0IGludGVyZXN0IHVwc3RyZWFtLg0KPiANCg0KSXQgbG9va3MgbGlrZSB5
b3UgYXJlIG1pc3NpbmcgR2FyeSdzIFNpZ25lZC1vZmYtYnkNCg0KPiBTaWduZWQtb2ZmLWJ5OiBQ
aWVycmljayBCb3V2aWVyIDxwaWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+DQoNCk90
aGVyd2lzZToNCg0KQWNrZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNA
d2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqB0YXJnZXQvcmlzY3YvY3B1LXFvbS5o
IHzCoCAxICsNCj4gwqB0YXJnZXQvcmlzY3YvY3B1LmPCoMKgwqDCoCB8IDI0ICsrKysrKysrKysr
KysrKysrKysrKysrKw0KPiDCoDIgZmlsZXMgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKQ0KPiAN
Cj4gZGlmZiAtLWdpdCBhL3RhcmdldC9yaXNjdi9jcHUtcW9tLmggYi90YXJnZXQvcmlzY3YvY3B1
LXFvbS5oDQo+IGluZGV4IDYxMjM0ODQyZTNjLi4wYWEzODU0NDA5NCAxMDA2NDQNCj4gLS0tIGEv
dGFyZ2V0L3Jpc2N2L2NwdS1xb20uaA0KPiArKysgYi90YXJnZXQvcmlzY3YvY3B1LXFvbS5oDQo+
IEBAIC00OSw2ICs0OSw3IEBADQo+IMKgI2RlZmluZSBUWVBFX1JJU0NWX0NQVV9TSUZJVkVfRTMx
wqDCoMKgwqDCoMKgIFJJU0NWX0NQVV9UWVBFX05BTUUoInNpZml2ZS0NCj4gZTMxIikNCj4gwqAj
ZGVmaW5lIFRZUEVfUklTQ1ZfQ1BVX1NJRklWRV9FMzTCoMKgwqDCoMKgwqAgUklTQ1ZfQ1BVX1RZ
UEVfTkFNRSgic2lmaXZlLQ0KPiBlMzQiKQ0KPiDCoCNkZWZpbmUgVFlQRV9SSVNDVl9DUFVfU0lG
SVZFX0U1McKgwqDCoMKgwqDCoCBSSVNDVl9DUFVfVFlQRV9OQU1FKCJzaWZpdmUtDQo+IGU1MSIp
DQo+ICsjZGVmaW5lIFRZUEVfUklTQ1ZfQ1BVX1NJRklWRV9TN19BRMKgwqDCoMKgIFJJU0NWX0NQ
VV9UWVBFX05BTUUoInNpZml2ZS0NCj4gczctYWQiKQ0KPiDCoCNkZWZpbmUgVFlQRV9SSVNDVl9D
UFVfU0lGSVZFX1XCoMKgwqDCoMKgwqDCoMKgIFJJU0NWX0NQVV9UWVBFX05BTUUoInNpZml2ZS0N
Cj4gdSIpDQo+IMKgI2RlZmluZSBUWVBFX1JJU0NWX0NQVV9TSUZJVkVfVTM0wqDCoMKgwqDCoMKg
IFJJU0NWX0NQVV9UWVBFX05BTUUoInNpZml2ZS0NCj4gdTM0IikNCj4gwqAjZGVmaW5lIFRZUEVf
UklTQ1ZfQ1BVX1NJRklWRV9VNTTCoMKgwqDCoMKgwqAgUklTQ1ZfQ1BVX1RZUEVfTkFNRSgic2lm
aXZlLQ0KPiB1NTQiKQ0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L3Jpc2N2L2NwdS5jIGIvdGFyZ2V0
L3Jpc2N2L2NwdS5jDQo+IGluZGV4IDE1YzI3ZjRjZTQ2Li44N2IxNTY5MjMyNiAxMDA2NDQNCj4g
LS0tIGEvdGFyZ2V0L3Jpc2N2L2NwdS5jDQo+ICsrKyBiL3RhcmdldC9yaXNjdi9jcHUuYw0KPiBA
QCAtMzYwOCw2ICszNjA4LDMwIEBAIHN0YXRpYyBjb25zdCBUeXBlSW5mbyByaXNjdl9jcHVfdHlw
ZV9pbmZvc1tdID0NCj4gew0KPiDCoMKgwqDCoMKgwqDCoMKgIC5taXNhX214bF9tYXggPSBNWExf
UlY2NA0KPiDCoMKgwqDCoCApLA0KPiDCoA0KPiArwqDCoMKgIERFRklORV9SSVNDVl9DUFUoVFlQ
RV9SSVNDVl9DUFVfU0lGSVZFX1M3X0FELA0KPiBUWVBFX1JJU0NWX1ZFTkRPUl9DUFUsDQo+ICvC
oMKgwqDCoMKgwqDCoCAubWlzYV9teGxfbWF4ID0gTVhMX1JWNjQsDQo+ICvCoMKgwqDCoMKgwqDC
oCAubWlzYV9leHQgPSBSVkkgfCBSVk0gfCBSVkEgfCBSVkMgfCBSVlMgfCBSVlUsDQo+ICvCoMKg
wqDCoMKgwqDCoCAucHJpdl9zcGVjID0gUFJJVl9WRVJTSU9OXzFfMTJfMCwNCj4gKw0KPiArwqDC
oMKgwqDCoMKgwqAgLmNmZy5tbXUgPSB0cnVlLA0KPiArwqDCoMKgwqDCoMKgwqAgLmNmZy5leHRf
emlmZW5jZWkgPSB0cnVlLA0KPiArwqDCoMKgwqDCoMKgwqAgLmNmZy5leHRfemljc3IgPSB0cnVl
LA0KPiArwqDCoMKgwqDCoMKgwqAgLmNmZy5wbXAgPSB0cnVlLA0KPiArwqDCoMKgwqDCoMKgwqAg
LmNmZy5wbXBfcmVnaW9ucyA9IDgsDQo+ICvCoMKgwqDCoMKgwqDCoCAuY2ZnLmV4dF96aWhpbnRw
YXVzZSA9IHRydWUsDQo+ICvCoMKgwqDCoMKgwqDCoCAuY2ZnLmV4dF96YmEgPSB0cnVlLA0KPiAr
wqDCoMKgwqDCoMKgwqAgLmNmZy5leHRfemJiID0gdHJ1ZSwNCj4gK8KgwqDCoMKgwqDCoMKgIC5j
ZmcuZXh0X3prdCA9IHRydWUsDQo+ICvCoMKgwqDCoMKgwqDCoCAuY2ZnLmV4dF9zc2NvZnBtZiA9
IHRydWUsDQo+ICvCoMKgwqDCoMKgwqDCoCAuY2ZnLmV4dF9zdmFkdSA9IGZhbHNlLA0KPiArwqDC
oMKgwqDCoMKgwqAgLmNmZy5wbXVfbWFzayA9IE1BS0VfNjRCSVRfTUFTSygzLCAyOSksDQo+ICvC
oMKgwqDCoMKgwqDCoCAuY2ZnLm1heF9zYXRwX21vZGUgPSBWTV8xXzEwX01CQVJFLA0KPiArDQo+
ICvCoMKgwqDCoMKgwqDCoCAuY2ZnLm12ZW5kb3JpZCA9IDB4NDg5LA0KPiArwqDCoMKgwqDCoMKg
wqAgLmNmZy5tYXJjaGlkID0gVUlOVDY0X0MoMHg4MDAwMDAwMDAwMDAwZDA3KSwNCj4gK8KgwqDC
oMKgwqDCoMKgIC5jZmcubWltcGlkID0gVUlOVDY0X0MoMHgwYTIzMTEyMyksDQo+ICvCoMKgwqAg
KSwNCj4gKw0KPiDCoMKgwqDCoCBERUZJTkVfUklTQ1ZfQ1BVKFRZUEVfUklTQ1ZfQ1BVX1NJRklW
RV9VNTQsDQo+IFRZUEVfUklTQ1ZfQ1BVX1NJRklWRV9VLA0KPiDCoMKgwqDCoMKgwqDCoMKgIC5t
aXNhX214bF9tYXggPSBNWExfUlY2NCwNCj4gwqDCoMKgwqAgKSwNCg==

