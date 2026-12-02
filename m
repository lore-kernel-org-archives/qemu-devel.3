Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E20606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ObW9jKtg;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Wr+nxmnd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcGt-0003uO-Pi; Tue, 01 Dec 2026 23:48:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcGq-0003ti-4z; Tue, 01 Dec 2026 23:48:44 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcGo-0007yk-0f; Tue, 01 Dec 2026 23:48:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796186922; x=1827722922;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=Uhi5NaKKh7dhH52xL0Skv1VkAdjf9loX41nbWWeXodw=;
 b=ObW9jKtgoqZsFlcynV/WrFJw/cIPLYa9KOypD8h7AXX7y1K3sJTTBHfj
 gZJZp/8/m2JU7HiCI/XkFjNLgL1DAm2bgRY8vuKF5iK9r2iCtdFBzGlu/
 UZG+KC6KML6ScrlrSk+SchaIVBgq35Y1qg/oKAXLR5c31LJgo67DB5lP7
 T3jnhRWY2vOtp3HZp76yfUGuFIPs8iEOsKy+F1ctYQRHXTOFL85uLjQ2g
 6Bh1tUGEdKIvzH6mdBVfl9uAItdWKDBu4R0uCCetiErS44dY6RKfsKdJx
 aX8Jx66IVnTeQsyTm338C7trxPcoefhzgXDle9taHw95MBZ0WI1VH5iKs g==;
X-CSE-ConnectionGUID: A/M7Zg6OThGHYz52LIPmEw==
X-CSE-MsgGUID: 6VYUjhTMQvq38fQdIZUwDQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="158028108"
Received: from mail-southcentralusazon11013039.outbound.protection.outlook.com
 (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.39])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 12:48:38 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=czXC+NHTYggGn5SnCIBgGizZhfvuKTmL/4wRBf46B3CRo4NmRO1BlUzYhlNLFzk2k+eDdau5nKmy+r3Rq0lguTYZSNDp6QripGdpK54DiWB2wsuHLTguWTNrnMU7Lt0rHlJ3vElTv3gLbELwEcyoGQyKKvU6t3xmdEHnMmeIigwMxdieE9QdnfCDzWc5p/6XTS2ofSBH06XmoeJarPfcaEhO0jVVG60A2wZZntQ2PVVeDHkqSeYgpBtq1MzUxYtxkznvRmowls7iCNYnGv+oqGV2M3lUV4vyw7/fVRgZ06dQfCeFU+e0TuDq96TWYjlswZXz1LWQYGUjcklGOkU+wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uhi5NaKKh7dhH52xL0Skv1VkAdjf9loX41nbWWeXodw=;
 b=nq8gWtuo9lqOhlJyaWnfR2phVw9r19Qqq/abvS0Knt0/PoOSu0Op4eXh4/5BsHXq4BGgWz6HsIunpHh1JnyfiwhmamEEsfb8QgMwzqobIxZJ1SF0ACgFEk0WrctBp1k83SHi4Oka8I4ps6pZOFcgNop48dhfIXyEW3c0x3HJJScsML5g2JDdDXwo5YnO7ejC339gfbUdtLA35QR4RK/PoZM29x1/vfqfsLhRd1RB5U5Togzkzx4Vj87rTfPevB3Y7UJACyqT7Y70YeXfFPI6U/FahX+q2ma02SWRULJj5HgH6sLLLap30Ofd1+jOvdmqk+fLTAVQCEx3DO07jVWNKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uhi5NaKKh7dhH52xL0Skv1VkAdjf9loX41nbWWeXodw=;
 b=Wr+nxmndn2TktmrhX4ZlDV/K3wiEurEenWOMaovqtrByeFZHy8Q3Rrfuogn0Bh0YyneXiV7XRtTuranbqQMr2nyC+7cylu2NiIwrK8YAPUR2kfMGRRGVinVIialR7wWUZ+0AQYunof5ya4vL75ZyFTT/im9d0MF/9y59UjRQ/6o=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by MW4PR04MB7379.namprd04.prod.outlook.com (2603:10b6:303:7f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:48:36 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 04:48:36 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 09/15] target/riscv: sanitize mnstatus.MNPP field
Thread-Topic: [PATCH 09/15] target/riscv: sanitize mnstatus.MNPP field
Thread-Index: AQHdfN/Yb3c3qL4CdU6J77qkN5BxnbdJNweA
Date: Wed, 2 Dec 2026 04:48:36 +0000
Message-ID: <4061456830cacba0a8273c95c100fc5524fdb6e5.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-10-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-10-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|MW4PR04MB7379:EE_
x-ms-office365-filtering-correlation-id: db238247-1178-46c9-0056-08df502f86e2
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|4143699003|11063799006|18002099003|261009223027099003|22082099003|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: ABhQYco7L7HPhq82vHjiTqg4mK8TrdZxyDqUkGDpMEvcpWZJcC9NxImJqGBil/YY0V5FC3bKARsuLgzFeJDvp2BkJwo8AaO0oelkXtwe6ZIBTPTTmkS3ctnRmbD3/XKt0HJOXj5WD321ALu/eBQskxeuv9/AtzpHNThkZTPHK/lgx5kM7vVyp5TUVpiugTZqF+1Rvwkn78mM1qUAguT1mpXibdcdZdqNdM8FJukO7ZsVZqfmvdfoK892GxXZb8nvQPoCHSUROmk8eeF1ZDov+/ls1fT25IUo04skEfkSrBLSt48YzQHyTxhTaaQshZznQwZzKm04wx1Jo7RGWTuklRRUR3KgdYwHDfgT4EnGiAkYd11Wy6PpSi69IZgQzskEJEMY8dKZLbl2GaLJt9i00AqmuN6jP3/9l/JE6eFHYlzLftBHnszcB7Bx35nP2K00PxIR9SKZ799OH81ovM1hPMYUnz+f0B5qarNSzGzsdxhgDtd41oOu9JajWRt7G6U2LyHK+i4I3E60/v3O1mboqYm4SbS9tTAdN4OyxqIQjVM2iniv/sZ64mNxUxKGNdP2O0CnqQ3PySEypdQswo9gec3uqP7fP8hre/Db2dAObzToYeV6XQwm30k4rqEZ/qiM+MQ7hkHxYfKTOThLPtEB/0BETXN38mMiVo+XfZ2ntspefuql+OE6ICNMe7HYa0caoypQ8lb1WOV9UJg9MYphvct/J/iObs7EyH1bZAc27T4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NzAxL1ArTFF5bkljUWdNTEpWTGtSaUxuNUZzbDR1RDZxOGY2NnNDWitRbDlt?=
 =?utf-8?B?Qld4WEQ2WWt3NHJaQWdsZUVKVzRLb29xQnhpc0FWelNYWkZVTitPZmdyekJx?=
 =?utf-8?B?cUNmdUhBOEJtNVdDT0NSRmcwVFF1V1RvQW1jcmZ0THZ4ZzJEeUZFWkZCQWlZ?=
 =?utf-8?B?ZjhNNDduL3UzbDhpWG1OQmV5ZzJ1Z2xCUEg3bU1WbXNoZVpPbFE4MVVQVDFz?=
 =?utf-8?B?YlNmc1JpSG9VUVFuN3JuVklicEVNNFc0Qm9LSkNHTDJsbzhzTTdSS05KQVcv?=
 =?utf-8?B?ZWJLUzdJQThvYURmN1VxRFRPTXZQVVQwdUdmRUI3UGVhQU5FTE1FWWRGak1m?=
 =?utf-8?B?cGNsSVh3QnNPMXBuWng3K3JZNGppVmlYZ3p1L0NLY0dMcWJQSkg3MUxYM2Zr?=
 =?utf-8?B?WEdDbjY4RlB2ckVKTDlIKytSb1JwYk5TQTJweVFvM2Z1dktzSWZuTmVkemVM?=
 =?utf-8?B?bzd4NVBsaWRXd0RxTFNvSEZzMzR5b1kzMThqOWt4WEE1Y1liUjU4SXF1WXR5?=
 =?utf-8?B?SzlUc212a2N5Q1J4SDZ4Y3JwSU1rRFZRbzR1bXBhWDYvUE1MZGFsK0cxa29X?=
 =?utf-8?B?NXJMaHRFZ1BXMkdtejcrdlRsTTM5K1FvYk55YlIzc1ZIc091NUpLLzFqQit3?=
 =?utf-8?B?WkhkSlVBeWRsdXhtS1hMWEFQSXBjWStUSGRVVzRoVFBPOWpvSVIwMlVkSVU4?=
 =?utf-8?B?Q0diRUR3MEk5NGk2OEdDVGl2RnZUM0cxVlhkbjRnaFBob1pOUFkwVzdmbUVk?=
 =?utf-8?B?L3FZYlk4QUxPTXNiaSthNGxRcjRxd01lZldWeGhQUTdnSDByMU5mQzVKcEky?=
 =?utf-8?B?U0gzem90U3ZOTGptVityVlZ3Vlo3bHhRNThoa3RMMkpGTUdtT2l4YW13YjVP?=
 =?utf-8?B?SUtZcnZlcjc3YWRSbGQ3WFgzbDZrcS9zek14aDMzZ0I4SDV3eExJUy9pVVdp?=
 =?utf-8?B?U0VLUjdXMEp1UTEraXdVazZpZ2JHNjRzT25TOGxhLzVVNHk4WHhRSDJ3aFpH?=
 =?utf-8?B?Q2ROOTVqVTQ0TktvZFJIL0Y5dU5sdmJhSEU3Q2JwdmxrWlNuUFpMdnFuRWZN?=
 =?utf-8?B?OG5FS3ZtSE82ek44OHBNWnNxd2ZNY0kvZWZzQUoydGlkenNxanU1OGowZ2tt?=
 =?utf-8?B?SEozRURZWEpKa0l5RTBndThUYzRUT2U1SmJrWnVFS2N3Umw2TncwaEdzb3hl?=
 =?utf-8?B?N05KcXY5UTlMUG11Qm1SZlRKS2pRNUhGRjZTc2VMSGhNNGZmV0NVL0c1WndI?=
 =?utf-8?B?MlNlbzVYdlZ2TFNTVW5HcjRjbWdibVRIclM1NkNLZTBESkxXSVZ4NWdRczhm?=
 =?utf-8?B?MEhCOUhPSVQwb3RMNGJQYk5HanBrWWp4VXA1WmlQc2FKcDM0eEtDbjZTNUsw?=
 =?utf-8?B?VDVudUJTTTFrZHhTYkZtRXhDZDJNd2JyR3owYlpFT3dXUVE0NmZHNnZKYVVu?=
 =?utf-8?B?OXNlV0JOOWZlbW5jdFY2cE54eHZEU3krU0pObDJvT0FSUFdzRjNrUTRIZjBG?=
 =?utf-8?B?Q1NoRmJqcHViUVI4MjdPRXFkN1lTMlNka3R1TVI5dmdNSHQ2ZzEyemtJSlBD?=
 =?utf-8?B?bU10RXcxaVh6SzBna20vaDk5Ry9CTllIbXpDY2NKd1V3bnh0a3J4RjFGWXNa?=
 =?utf-8?B?OEY3ME4wR1dZOXFmb0xVRFh1UlphbzlHTGx0NkkvR3NaNFYydHk1cENvZVdk?=
 =?utf-8?B?NERuaUJSNXpKQ0pSR3pDaENYNFJObWxWY25BMnZERmRJYTA4d3BFbTJHNGo5?=
 =?utf-8?B?Ymh3WWZxSks0M20wUlhxMGpYQlByVy8zU3BOWGNobE13UEUvcHdvYVdnZll5?=
 =?utf-8?B?dVN4SjFTbVREelhRdkVidkNNSC9UTUdQWFlrSjJ1aXJZNS9uNTVsZmFTYktm?=
 =?utf-8?B?T2ZhQlJXQVpjeG13Zk5xMmJnZEFsR25QUnBjbmtaWjZ1VmRoMlhkUWt2WFVY?=
 =?utf-8?B?VHZCdGhzSklNWXVoOTltQzY1ZjMxSHRyeXQybEFaUUFLK2lLYWU4WExCRUJk?=
 =?utf-8?B?NG1nTzBlTnR6NjBxalVmZ0xiOUJ6ZVFzYTBDWmUxbzYzWXRwNFlYT3plbkow?=
 =?utf-8?B?SkhoUG53c2F3eXJTOW9NTXJJQ3VBYnJaeW10UThnTTRweGU2czJFZG9QdnNW?=
 =?utf-8?B?U2Zha1dXc29ZWWpYQlpYVmtmeWwzandPZk1tUGRMY0FxMDI1UGlvSkYrSUpl?=
 =?utf-8?B?TjVBclBTSnFmTENCVkhCUFNib0IydWlLV1NvbVhpWEhaeEZqT2xSN0l4WnBR?=
 =?utf-8?B?WEFZNHVYdFkrd0ZLVFcyV3dsZTk2U2UyMFJLeCs3dUtKY2FuWHpSblhRYW1D?=
 =?utf-8?B?SlBZT0dVTzFoUkN0U1NhYUxOekxUWTRNVnhCLzhTRjU0VXgyVUpMYVlJUlZk?=
 =?utf-8?Q?Yb5KgiA+ZTEN98L4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3900D932C5A54B448CB8319B2B4E4C29@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HdFvXosB91McwrcGj+eMe3GrhHYtZt6zPEWQX6Ee2qJzfXRoDNGIUbIM7ZM+HioaG9/j/gjysclTKpbZbVBHRryq/uvqVyE3QB8Bb42P7dpYSoeY/v1T2l8kyw7Novi7dDZKdcbKyx2vGkJw1jSpu3fZh7JC8qwwEl/wg4YugCQmQVC/cB4FY4CgBkN6AJrI/GB2XzvRWPNsxrgtbvtuNujqAFzsuzQC2j+QTqrlardryq0paNyMpfKOK/PgHZLo46SwbTJWMcTyYFP3ppNDiQSJQmrAa2Hn6ADDy3XJbKRLTZhgtNkVexGuYNhT0yMY5Vn2p6+UtsNd1TvVDBwsuw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: r9FTtvkUUoXXAV4V+9731u+Jq/VtWMHhMLDLTXIdUUSPwTeECjtQ81GMGb/VsUjBBlLyQiz031abaQX/IgEL9LPhroCU54FMDTswOEstLehJo9CLlxRF8wSUP62Qx1iTdEApX1TMIrpNPoWML8IZunHy7/fRKiZIi8Tsg1wczqD9pM27CRqiNTRDne4T1+yeEDMmwHRSALZI+putS0eQLwnnLCtsGniPbsPax5DuEGexcrTW5WXofnoxcjTSpFok4EaomfVhXPGuUt8/Lv8RrxAkfyk9dafZTkmyn7xiQOEKGSTxUqt9LFqGe4ixdyoD9k/zuPm3D3NnB6iTj9qSn95Yd7nSAOa2Q2Sr+Uf+z8+DqHB0a30/yhS7psdsx/En04Olm57itvip1Q3ksKs3HtQwDv8nvZQ4k6J/CO1V9Y+2nwHgkI0lMl3HrKxsCG5i6oPPR9KhFVZjrFQx4VThhwJ+E354RVWPn40HXvweKKzsxr4pD6pdxWzNfIjvAuzBoJGN5grtiLtcCrcVQmtIkhzAZ4hUOYwJYAn8oW1RI4j5DGrgS/hTqGZ8WMzxpH5lOvSbAI1w4pBtZOABgh4z5INg+mk7TwJldyorhti1IcIKGzUsp0N7LP1DMxEXwul1
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db238247-1178-46c9-0056-08df502f86e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:48:36.6260 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: z2Dmg79LlENfXl0cVJ5quce40V5BNXkE0PMusvrYvf72PDnQ1J582QH2M3SxRH7ueEMhN/YtiLhPHo7/OFBP84AogIXBf/V06m6ouEKqI00=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR04MB7379
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa4.hgst.iphmx.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gV2UgbmVlZCB0byBoYW5kbGUgbW5zdGF0dXMuTU5QUCB0aGUgc2FtZSB3YXkg
d2UgYWxyZWFkeSBkbyB3aXRoDQo+IG1zdGF0dXMuTVBQIC0gZG8gbm90IGFsbG93IHRoZSByZXNl
cnZlZCB2YWx1ZSAxMGIgdG8gYmUgd3JpdHRlbi4NCj4gDQo+IEZpeGVzOiA1ZGI1NTdmODJiZmYg
KCJ0YXJnZXQvcmlzY3Y6IEFkZCBTbXJubWkgQ1NScyIpDQo+IFJlc29sdmVzOiBodHRwczovL2dp
dGxhYi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQ4MjYNCj4gU2lnbmVkLW9m
Zi1ieTogRGFuaWVsIEhlbnJpcXVlIEJhcmJvemENCj4gPGRhbmllbC5iYXJib3phQG9zcy5xdWFs
Y29tbS5jb20+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFpci5mcmFu
Y2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+IMKgdGFyZ2V0L3Jpc2N2L3RjZy9j
c3IuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfCAxMSAr
KysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGTCoMKgwqDCoMKgwqDC
oMKgwqAgfMKgIDUgKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LW1zdGF0dXMtbW5zdGF0
dXMtbXBwLlMgfCA3NQ0KPiArKysrKysrKysrKysrKysrKysrDQo+IMKgMyBmaWxlcyBjaGFuZ2Vk
LCA5MSBpbnNlcnRpb25zKCspDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNj
djY0L3Rlc3QtbXN0YXR1cy1tbnN0YXR1cy1tcHAuUw0KPiANCj4gZGlmZiAtLWdpdCBhL3Rhcmdl
dC9yaXNjdi90Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5jDQo+IGluZGV4IDgzZWI0
NGE1OTAuLmFiMjc4YTk3YmMgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMN
Cj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBAQCAtMjAyNCw2ICsyMDI0LDEwIEBA
IHN0YXRpYyB0YXJnZXRfdWxvbmcNCj4gbGVnYWxpemVfeGF0cChDUFVSSVNDVlN0YXRlICplbnYs
IHRhcmdldF91bG9uZyBvbGRfeGF0cCwNCj4gwqDCoMKgwqAgcmV0dXJuIG9sZF94YXRwOw0KPiDC
oH0NCj4gwqANCj4gKy8qDQo+ICsgKiBUaGlzIGZ1bmN0aW9uIGlzIGFsc28gdXNlZCB0byBsZWdh
bGl6ZSBtbnN0YXR1cy5NTlBQIHNpbmNlIGJvdGgNCj4gKyAqIGZpZWxkcyBhcmUgbG9jYXRlZCBp
biAweDE4MDAgYW5kIHVzZXMgdGhlIHNhbWUgZW5jb2RpbmcuDQo+ICsgKi8NCj4gwqBzdGF0aWMg
dGFyZ2V0X3Vsb25nIGxlZ2FsaXplX21wcChDUFVSSVNDVlN0YXRlICplbnYsIHRhcmdldF91bG9u
Zw0KPiBvbGRfbXBwLA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdGFyZ2V0X3Vsb25nIHZhbCkNCj4gwqB7DQo+IEBA
IC01ODkxLDYgKzU4OTUsMTMgQEAgc3RhdGljIFJJU0NWRXhjZXB0aW9uDQo+IHdyaXRlX21uc3Rh
dHVzKENQVVJJU0NWU3RhdGUgKmVudiwgaW50IGNzcm5vLA0KPiDCoHsNCj4gwqDCoMKgwqAgdGFy
Z2V0X3Vsb25nIG1hc2sgPSAoTU5TVEFUVVNfTk1JRSB8IE1OU1RBVFVTX01OUFApOw0KPiDCoA0K
PiArwqDCoMKgIC8qDQo+ICvCoMKgwqDCoCAqIE1OUFAgdXNlcyB0aGUgc2FtZSBlbmNvZGluZyBh
cyBtc3RhdHVzLk1QUCwgZXJnbyB3ZSBuZWVkIHRvDQo+ICvCoMKgwqDCoCAqICdsZWdhbGl6ZScg
aXQgdGhlIHNhbWUgd2F5LsKgIFNpbmNlIHRoZXkgbWFwIHRvIHRoZSBzYW1lIGJpdA0KPiArwqDC
oMKgwqAgKiBmaWVsZCAoMHgxODAwKSB3ZSdsbCBqdXN0IHRoZSBzYW1lIGhlbHBlci4NCj4gK8Kg
wqDCoMKgICovDQo+ICvCoMKgwqAgdmFsID0gbGVnYWxpemVfbXBwKGVudiwgZ2V0X2ZpZWxkKGVu
di0+bW5zdGF0dXMsIE1OU1RBVFVTX01OUFApLA0KPiB2YWwpOw0KPiArDQo+IMKgwqDCoMKgIGlm
IChyaXNjdl9oYXNfZXh0KGVudiwgUlZIKSkgew0KPiDCoMKgwqDCoMKgwqDCoMKgIC8qIEZsdXNo
IHRsYiBvbiBtbnN0YXR1cyBmaWVsZHMgdGhhdCBhZmZlY3QgVk0uICovDQo+IMKgwqDCoMKgwqDC
oMKgwqAgaWYgKCh2YWwgXiBlbnYtPm1uc3RhdHVzKSAmIE1OU1RBVFVTX01OUFYpIHsNCj4gZGlm
ZiAtLWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBiL3Rlc3Rz
L3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBpbmRleCBiZTlkODkyYTk1Li45Y2Q2
MmMyN2U5IDEwMDY0NA0KPiAtLS0gYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVp
bGQNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkDQo+IEBAIC0x
NTYsNiArMTU2LDExIEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgwqAgJ2NmbGFncyc6IGNmbGFncywN
Cj4gwqDCoMKgwqAgJ3FlbXVfYXJncyc6IFsnLWNwdScsICdtYXgnLCBxZW11X2FyZ3NdLA0KPiDC
oMKgIH0sDQo+ICsNCj4gK8KgICd0ZXN0LW1zdGF0dXMtbW5zdGF0dXMtbXBwLlMnOiB7DQo+ICvC
oMKgwqAgJ2NmbGFncyc6IGNmbGFncywNCj4gK8KgwqDCoCAncWVtdV9hcmdzJzogWyctY3B1JywN
Cj4gJ21heCxzbXBtcG10PWZhbHNlLHNtZGJsdHJwPXRydWUsc3NkYmx0cnA9dHJ1ZSxzbXJubWk9
dHJ1ZScsDQo+IHFlbXVfYXJnc10sDQo+ICvCoCB9LA0KPiDCoH0NCj4gwqANCj4gwqBpZiAncWVt
dS1zeXN0ZW0tcmlzY3Y2NCcgaW4gZW11bGF0b3JzDQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cv
cmlzY3Y2NC90ZXN0LW1zdGF0dXMtbW5zdGF0dXMtbXBwLlMNCj4gYi90ZXN0cy90Y2cvcmlzY3Y2
NC90ZXN0LW1zdGF0dXMtbW5zdGF0dXMtbXBwLlMNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4g
aW5kZXggMDAwMDAwMDAwMC4uYjNhNzM0Y2NmMw0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL3Rl
c3RzL3RjZy9yaXNjdjY0L3Rlc3QtbXN0YXR1cy1tbnN0YXR1cy1tcHAuUw0KPiBAQCAtMCwwICsx
LDc1IEBADQo+ICsvKg0KPiArICogVGVzdCBpZiBtc3RhdHVzLk1QUCBhbmQgbW5zdGF0dXMuTU5Q
UCB3aWxsIHdyaXRlIHJlc2VydmVkIHZhbHVlcy4NCj4gKyAqIFNlZSBHaXRsYWIgNDgyNiBmb3Ig
bW9yZSBpbmZvLg0KPiArICoNCj4gKyAqIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5vbG9n
aWVzLCBJbmMuIGFuZC9vciBpdHMNCj4gc3Vic2lkaWFyaWVzLg0KPiArICogU1BEWC1MaWNlbnNl
LUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiArDQo+ICsjZGVmaW5lIENT
Ul9NTlNUQVRVUyAweDc0NA0KPiArDQo+ICsub3B0aW9uIG5vcnZjDQo+ICsJLnRleHQNCj4gKwku
Z2xvYmFsIF9zdGFydA0KPiArDQo+ICtfc3RhcnQ6DQo+ICsJbGxhCXQwLCB0cmFwDQo+ICsJY3Ny
dwltdHZlYywgdDANCj4gKw0KPiArCS8qIFNldCBtc3RhdHVzLk1QUCBbMTI6MTFdIGFuZCBtbnN0
YXR1cy5NTlBQIHRvIDExYsKgICovDQo+ICsJbGkJdDAsIDBiMTENCj4gKwlzbGxpCXQwLCB0MCwg
MTENCj4gKwljc3JzCW1zdGF0dXMsIHQwDQo+ICsJY3NycwlDU1JfTU5TVEFUVVMsIHQwDQo+ICsN
Cj4gKwkvKiBTZXQgbXN0YXR1cy5NUFAgdG8gcmVzZXJ2ZWQgdmFsdWUgMTBiIGJ5IGNsZWFyaW5n
IGJpdCAxMS4NCj4gKi8NCj4gKwlsaQl0MSwgMQ0KPiArCXNsbGkJdDEsIHQxLCAxMQ0KPiArCWNz
cnMJbXN0YXR1cywgdDENCj4gKw0KPiArCS8qIG1zdGF0dXMuTVBQIG11c3QgYmUgZXF1YWwgdG8g
MTFiIChpZ25vcmluZyB0aGUgbGFzdA0KPiB3cml0ZSkuwqAgKi8NCj4gKwljc3JyCXMwLCBtc3Rh
dHVzDQo+ICsJc3JsaQlzMCwgczAsIDExDQo+ICsJbGkJdDIsIDMNCj4gKwlhbmQJczAsIHMwLCB0
Mg0KPiArCWJuZQlzMCwgdDIsIF9mYWlsDQo+ICsNCj4gKwkvKiBTZXQgbW5zdGF0dXMuTU5QUCB0
byByZXNlcnZlZCB2YWx1ZSAxMGIgYnkgY2xlYXJpbmcgYml0DQo+IDExLiAqLw0KPiArCWNzcnMJ
Q1NSX01OU1RBVFVTLCB0MQ0KPiArDQo+ICsJLyogbW5zdGF0dXMuTU5QUCBtdXN0IGJlIGVxdWFs
IHRvIDExYiAoaWdub3JpbmcgdGhlIGxhc3QNCj4gd3JpdGUpLsKgICovDQo+ICsJY3NycglzMCwg
Q1NSX01OU1RBVFVTDQo+ICsJc3JsaQlzMCwgczAsIDExDQo+ICsJYW5kCXMwLCBzMCwgdDINCj4g
KwlibmUJczAsIHQyLCBfZmFpbA0KPiArDQo+ICsJbGkJYTAsIDANCj4gKwlqCV9leGl0DQo+ICsN
Cj4gK19mYWlsOg0KPiArCWxpCWEwLCAxDQo+ICsJaglfZXhpdA0KPiArDQo+ICt0cmFwOg0KPiAr
CSMgQW55IHRyYXAgaXMgYSBmYWlsIGNvZGUgMQ0KPiArCWxpCWEwLCAxDQo+ICsNCj4gKyMgRXhp
dCBjb2RlIGluIGEwDQo+ICtfZXhpdDoNCj4gKwlsbGEJYTEsIHNlbWlhcmdzDQo+ICsJbGkJdDAs
IDB4MjAwMjYJIyBBRFBfU3RvcHBlZF9BcHBsaWNhdGlvbkV4aXQNCj4gKwlzZAl0MCwgMChhMSkN
Cj4gKwlzZAlhMCwgOChhMSkNCj4gKwlsaQlhMCwgMHgyMAkjIFRBUkdFVF9TWVNfRVhJVF9FWFRF
TkRFRA0KPiArDQo+ICsJIyBTZW1paG9zdGluZyBjYWxsIHNlcXVlbmNlDQo+ICsuYmFsaWduCTE2
DQo+ICsJc2xsaQl6ZXJvLCB6ZXJvLCAweDFmDQo+ICsJZWJyZWFrDQo+ICsJc3JhaQl6ZXJvLCB6
ZXJvLCAweDcNCj4gKwlqCS4NCj4gKw0KPiArCS5kYXRhDQo+ICsJLmJhbGlnbgkxNg0KPiArc2Vt
aWFyZ3M6DQo+ICsJLnNwYWNlCTE2DQo=

