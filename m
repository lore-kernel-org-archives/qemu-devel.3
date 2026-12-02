Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB9A606A32A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=aPyf71Ma;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=uFbL3QCq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYd2W-0003SD-L2; Wed, 02 Dec 2026 00:38:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYd2S-0003Rg-Ho; Wed, 02 Dec 2026 00:37:56 -0500
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYd2O-0001x1-KN; Wed, 02 Dec 2026 00:37:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796189881; x=1827725881;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=gXnaji+i08/1gnpCOJDBrSbqqKMKKSEXSvzqYrdl3/g=;
 b=aPyf71MafFmv01rQe2rBw/BdpMj3s0RUw39ySymaa/KTg8u5f9rdj5Di
 XA9WrpcIOxLtLT5C4qzfQzjaoEbWpp4Ica/oecCJhKWl1y/6VW0eZo6+f
 GE9CHllYW8vTsifvKuuTtnynzEoPDn/MQc6IAT5/L9R8FHLbnhGobzJiK
 0guhN2oBiKcd3IpIX4rBsuKcKHuwQp1fGkdt+mhmDZ/JsIMapditu8/+T
 U8GaL+8wzUzE78HIzl64BktYIFod3629cmt8jxoHFpzUXLlZuEUhm70BI
 B6Ef/QrG8ZGBnP4nz/dqmzGPCRqbc1wvlusQ9A6OlRdQaSon4HPolmYu7 w==;
X-CSE-ConnectionGUID: hgNHl4shQL6IUQXYdSe7zg==
X-CSE-MsgGUID: FQHLtYDBRI2c4YMAkfkQLw==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="161296875"
Received: from mail-southcentralusazon11012038.outbound.protection.outlook.com
 (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.38])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 13:37:58 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nufy+uCcwxwOYoH4Hn+UbKDRYWwS58E9YvGfwcNrpD20o+2zTsuskY5bCUEvWWraEKRKICN6LH3oiuuUmmtnVe7mkZ0P//MLcgMiIw06qq2IpQ5K3Gxdcqb4uS/iKPo+hdMh6ibooif8PI8CUebuRxJhb43NCIXQ82e+vGT0Uvl8m9Oe9klHtY1c92lwQeNUpQEEVRYT9WLhGwx1gN+/0piZ1YSDZ62gE4H8mrLEZ5r+GHwQ2FN/1dPSj7Bbpu+9nZwkMPkTJzZKCvHAfQcJDvz9UjEtJEIrzQJ634/fy02sQH0oJKkf6J17JUWcL3pbSO5T3Jv4Znry6sNQ2R+gjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gXnaji+i08/1gnpCOJDBrSbqqKMKKSEXSvzqYrdl3/g=;
 b=lgNev6yPePefJj59fvlXhmaW0Q5IMBSz5iNufF/+iGOXDjhfynVIf/AAD7g8nm8EvrF/gAwYD2wjNB4f01ZyUSsBqdY6UZ+7y05SbWuRKveYh42Z9J23zPmb+G4CkIVn0Obh9aadkTf/X7Bi5BzXZ8dbrVu8ozyTLUKG4HJRlA1vB6yL93RloEz9LUDCgSOWheqlYSDEtzBSio/OEGTG8smU5kJt0ANvc6OhSTK4DDfuPbbHOM3W0obNdEIu64Y+OfYsqKG9rp7xSpKdkL8h3EpNoQ0JTGeaAlfFSUSvfIJe3cRM9Udd0HvGFB0myoqv+FM25g0odPIXG1YqLbTtCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gXnaji+i08/1gnpCOJDBrSbqqKMKKSEXSvzqYrdl3/g=;
 b=uFbL3QCq2yGT5Q3s0eaKyv8tJ8HiCyIhIZwlLEburlReK3cL8nzJSz1If2qZkSc5X58JPd1hT0FIEH2myNuYxVNwmXFM4ZCNaXBdDOEwmyD5E633FjrPFrcFW2uan+0ULw+e2Zkfh72NXA+W0FVecit4WfUs4H2/FzACzW6iAVc=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by CY5PR04MB994402.namprd04.prod.outlook.com (2603:10b6:930:125::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 05:37:48 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:37:48 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "portias@oss.tenstorrent.com" <portias@oss.tenstorrent.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "joel@jms.id.au" <joel@jms.id.au>, "zhiwei_liu@linux.alibaba.com"
 <zhiwei_liu@linux.alibaba.com>, "daniel.barboza@oss.qualcomm.com"
 <daniel.barboza@oss.qualcomm.com>, "qemu-riscv@nongnu.org"
 <qemu-riscv@nongnu.org>, "asrinivasan@oss.tenstorrent.com"
 <asrinivasan@oss.tenstorrent.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "mpe@kernel.org" <mpe@kernel.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>, "npiggin@gmail.com" <npiggin@gmail.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "pierrick.bouvier@oss.qualcomm.com" <pierrick.bouvier@oss.qualcomm.com>,
 "zhao1.liu@intel.com" <zhao1.liu@intel.com>, "alex.bennee@linaro.org"
 <alex.bennee@linaro.org>, "philmd@oss.qualcomm.com"
 <philmd@oss.qualcomm.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>
Subject: Re: [PATCH v4 8/8] docs/atlantis: Update Atlantis documentation to
 include the RCPU
Thread-Topic: [PATCH v4 8/8] docs/atlantis: Update Atlantis documentation to
 include the RCPU
Thread-Index: AQHdgTcfTHokrdFpSkCr7qSBc6asgLdJPBYA
Date: Wed, 2 Dec 2026 05:37:48 +0000
Message-ID: <531e5ec9fe68791c2c776320964c97416fce8d79.camel@wdc.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
 <20261201015436.3443-9-portias@oss.tenstorrent.com>
In-Reply-To: <20261201015436.3443-9-portias@oss.tenstorrent.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|CY5PR04MB994402:EE_
x-ms-office365-filtering-correlation-id: 490800e8-1128-4456-dfc8-08df5036664d
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|56012099006|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: Ma01paGdWUUemX85Gq0DUORfFqrWpkYGEQnWk6fl/I5JeWiIOVFCryw81pKC6q/37e8jlBSf7iFKfj1iZEQpJMoiYH98SKy+ZffofHynCL5APad/gMbEFvU2ZOGv0vyuDt9CcewYEoVLbnMuyS0Rj3l6G05qZvprXTpsQhqN1GvlmEJEgIGtBg7LYIu4Xmxu+LNUIH6jOl9laIBiJlod0TPcpjY8oF7ymKnjYhy6JB9sUmtsQJ0SJl1lcSv15xFtMw+q1g7r2VzL4T8S40jfSP6PjKkNgtxoRDBz0gmpsW1HwhYQexDtG+rXgUWv6xcGVu1PusDYVuo3ZAfpKYyYONemSgqGSGEDnkOkKeUz8TLeDQd/5zG2EsbJQq4IXUNeFbvvoGr+GrFqqnQoCwCN3IwHL8zrcQ7RZc6aDiRLGVkAjPc4JvG8kw7ldgZX/1rWcKFZvDhYbHUMQFyJRX1we3VvVZTMzsXD9+VOQGE4QnfDMjWPbkEJe2nM7Kj+7pAMb6DIfU7ODp72GVWM8IfJS/YnEVrC7GlpHatzH6kU73I3jLc5J/IRrf2ZoHItfau+b6j4r7aNfuSnchlEbdIpeu6p99Epd8/RtAtcLPnGbk5OK/utsaA8VG0ORJNzE/yCQZqgA4S+cFuVShOpophvPsTgzkLW63AOAPSpPewKeYPDSbpjLyGBI+v1fGEMG5F4P+KaR6sBxkCK6zKxSTIHaj0loDMZMjuNRvVi7tPrB6g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RkpiRkUyNVRMK0pENHByRll3cmNqU2FoMnlqaUU0Ymd4TGFDUUdLWGZ3MjVm?=
 =?utf-8?B?N2tMZjlBZW5ubFlPTWpDcFhTMWIrakZjSTRIb3dMdDdudkNrL1NMUTErSEh4?=
 =?utf-8?B?ZjVab0QxWkVvMWd6UHlxdUgybHlmM1pISWNlREpCZVkzWkVvTjZGR05OSGIr?=
 =?utf-8?B?TGJzME1tWklnT3JsdEdhUXB4Uk02czdhVEkvU3hZTHZHamwxR3ZzTWF2MHY4?=
 =?utf-8?B?QVRucEt5dGRUZTlFdE1PR1N3a1NrclZWTG1nYjlDRUNMYW1BcWpOUlZaZy9z?=
 =?utf-8?B?RXd4ak41UGZYMzhGTGlCc0N4MEFzWkxEcDNjU0FrSkw2V2twSG5QQnRFUFlT?=
 =?utf-8?B?bmVkVXJTUy9xbE8wekpKWHkrUTlYK0hCRnpGWEZaR2hJb2VHeTI1SEs1cEFz?=
 =?utf-8?B?QVFXK1NSY0VlbS9DLzlOM0JlNm9xVDgwWkdkYjg1cUNUMDU5NEMwblF5MDV2?=
 =?utf-8?B?djRZUHpyVHNwZ3o5Y0l0R2RRZzhJbkJsNGJMYWVhK2pGbDB5OWNZY0Q0OWZK?=
 =?utf-8?B?ZmpZbXhGU1c0djVIRHNraUlpNE9LeTdsSjAyWnl3d0V3eTYwUksxNEVqZUc5?=
 =?utf-8?B?a3dLemdZY3FEaTRhQjFocnFGMGdra1BvcEdHS0M4OFFudnRpU3NlZU9TNFVB?=
 =?utf-8?B?THkxbkYwV1U3UURJM05QTUFuZEE1K3ZXN1Y3WGZLdE5ZWFZIdTU3TjN1YlRM?=
 =?utf-8?B?aTlXMlJHa0hma0EvakR3Yjl0YXNKekVvcVVYdHduRHlhblRYdXhhZVdmUjhp?=
 =?utf-8?B?RjZUcE90bEFoZmw1RkRUZDlSSnd0dGRpU0xnbkhwRkF6SFBIdU90ZHA3VEFL?=
 =?utf-8?B?djUzeHlCWnU3ekpUQWJNdHdGOE1GQ1Q3bDErSXJOUERaOEdiRVQ0UTlMeEhK?=
 =?utf-8?B?MVRiZ0pUVER3RmIrQitBMDNVay8zSkdjM3l2a2dVOGQ4WURYNHprQ3lKVGxi?=
 =?utf-8?B?V01nNFQvbXZrWm9wNWo0c3QzQmxJVUN5T1hMbWIrU050K1BLdDRjeFlsVDFW?=
 =?utf-8?B?YkwzeTNqNnNuZ2RnUlgxSXNlTUJKcmpLRkZwYzdOVmZWZ1VCVHVqWFE5M2VD?=
 =?utf-8?B?T3pZZHRscThXd3hzWGdSZERBTjhpUFJJMmZrTVhaQWhVT3FOemk4OTZMUm0w?=
 =?utf-8?B?VUFjOTBqb0tvSXY1MEx5VlVkSmpNRmVuTUNpV3VxOGIxcFRNSFpIdVZ1bmRw?=
 =?utf-8?B?VnU3aWx6WEUvL1REdmdJSTViTURWT1prTXpKQ0svWVJxcmUyc2JRaDNNeDBD?=
 =?utf-8?B?cFBmRjRFVmY1Y1lHR3BuM0ZhajhITFp0TjEvMTZvaHowMzdYdktZQWtoVzlY?=
 =?utf-8?B?MzRWT2VwOTRna3hORVc4WUNzV0tWVDRTTnFOVjRYN2VaWTlyK2pFMk5PN3lx?=
 =?utf-8?B?TTdWUHE4enR5QU8wREJOYWVEN25aSXVHdVZRMlhQdmZ4bHlhUUZrZWhmVHVI?=
 =?utf-8?B?VFgwQlNibEJORVJKTjdVVTFPVTBBUFUvRFJNekg4ZzAwcEpTVTJmcjFhVTZE?=
 =?utf-8?B?VUt5WmJDK2s5UG5kcWkzNE5ENDUyZFMzRko0MlBRY3B3eTVyN2FJQmRoSmNv?=
 =?utf-8?B?V0EvM0hiQk91UXpHSzY4cTA1SXlPVVBLaWV5VjZPbENBZTJvTUJ2NDcvdXh0?=
 =?utf-8?B?T01mb3BxOGpVbGgvSDY3Qzc4VXpMSStpQm5OTWFnM2xOaEdITWY2SHZIbDlC?=
 =?utf-8?B?TGc0NXRuVG5jSDVnMWNyOVI3akNqZncyOGkwb1dXMzh2bVh4eXc0enFKY0Zj?=
 =?utf-8?B?ZlFtMVlxU3ZKdm9SNzVrUGRwcXdRYVEzR0MzTVpqOW5CSUFwaVpEd0htUkFX?=
 =?utf-8?B?Vyt4bXJjNDJWeXlXU1lFb0ptREdCMEp4UlFta1prNmNmVkxtdmp2YW9mc01i?=
 =?utf-8?B?WEpJcVlXM0tpeVZHK3Z5NTM3bC9FLys5UzlDVkRVVkhnN3NwTVR3Q3ZoK2ZK?=
 =?utf-8?B?TnNvQjl1ZTFYVm9SMDZYNDdHT2xmYjNieW01NWpENHNHcjFDWUpDZW5sbHVo?=
 =?utf-8?B?b2xLVjdkZ0dCcU1MQ0xOWUNuMFQvUlJ1cmJpRUpMZHIySnl0a3ZTR2RwQXpF?=
 =?utf-8?B?YWhiaFRUb1ZpYy9KaUx4Q0RnNTk3MkQ3c2t4Y1NYUFYvYmFrV2k3UnNXMk5R?=
 =?utf-8?B?Y0gvK2NEWFJxdDJaWWZrTTFtTXRXWVlrcWdZc0pLS0lrejl3NTVJSFRJc2dC?=
 =?utf-8?B?WGNxWHdXZS85eUR5K0hpVGkrRkJlajhvejhiMXRWZTFhSkRRR0hBQno2WnVq?=
 =?utf-8?B?OG9OL09kR05zdDQ1bWVLWERoK0Q1UTIyMnFtZXBKbmYwUHByUW9CaWZndURt?=
 =?utf-8?B?NTBTK2h5VVJ6ZGNmVzkzZVFndzZzRkpuNE5RT0hPMEJjd3RyNVRTVU92Nzkz?=
 =?utf-8?Q?v5NK93Xqo5UUR6NE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <21DEC0BBADB70441B26C71EF5EA94626@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lks9VFB5rgnGir+xCo4Q17tiW2BsDXYUlkvIA/Rs4Fp5+JvJST83n2xHqFC43zO1ODQj71E4QpuWxsYgZMq/Cy8Lcn13q4fDnLdLgymTB4az4g30m7uD+QAP+f97wEu/vLpa8x4y7T88zwuDRSqiR/8pptIJ63PLOXEzxikQmkZRDOnH0jc7/o9VtnlDImXFgggOVQKJbtrQwySHSD/+5HW/MBLtSI7jST7Ds/xLuO9Ybyft/4yTVzQhAlstQmp++AmaWbVkYmnzufuz4WJouREMxwL54lNTr3wrvaHOUzm8VMnB4FMkrPj6QtprCrz0r9EYVJ5LOlCxM+ETTfMcUw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: HpL0WfYjrkdJGoJ0w5UUbpt/dCOsy/IY8Oah1Ch4r4gO+dVFYK52wqpTXz+9ZJkj4gkxcS1/QBKc3Qi3FubnhTnnLXeZC5AreBIrPIAOciF9T5Kx4vilSKbCeN0uNU2wH8VGDSgcNh+PjlFc8SmqDQasyLexp9lzmJIXmgKfmClPV3xj5XcOKIJhmfylNCIGaZuppkrWhYSREyB6HvXD6u+suBZvWAWeb1+IPoUOAJ+q6mIrP0n7ybc8tuXqQXKYc5O+m+d27ChCizFo/Fw55M3JcctcmU82TtxPn8xzmDj2IA7YRWTmaa/A7wq04XUrcdj7cla/jnVVbG+fCwoVMprjFc8n6i+g4uJB0pkFxpcT/CVLjJ1Gg1mUqTrTue6givugQzolXtM9Mwgu2d25Ufp5GIa7SP3/XlGb411VJqOOIixGunqtUdNDHZBhhWKuvuu9EoigDAYQ4kiUFbPC66vSCMy7rDaWNlHZpIijIr4oHBKkrE/iUeZ5sK2lOEpk7++qELYM2ddGPteSLBtrk+E8aOSmYiRYZ17z1abaEOsAYX4qwb8Khppjwjb53wALT/8lHybbNqEKtVFz7YOdi68Jm6CEKssartJa4EtlPSD+ekQwpG7XgNj8PBky0sWa
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 490800e8-1128-4456-dfc8-08df5036664d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:37:48.4643 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hMoj9MWA5lfUV6ZfcqGnJEV18+WHWt+yBSIIfoYhFX7iXGndqcL16Rj4Hm9A8l5hWFxQanv/eUQkrb0iAx2xAdLDWcb84Jtd0Q5MyxZMiBg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994402
Received-SPF: pass client-ip=216.71.153.144;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa5.hgst.iphmx.com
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

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDExOjU0ICsxMDAwLCBQb3J0aWEgU3RlcGhlbnMgd3JvdGU6
DQo+IFRoaXMgdXBkYXRlcyB0aGUgQXRsYW50aXMgZG9jdW1lbnRhdGlvbiB0byBpbmNsdWRlIG5l
dyBtYWNoaW5lDQo+IHByb3BlcnRpZXMgZm9yIHJ1bm5pbmcgdGhlIFJDUFUuDQo+IA0KPiBTaWdu
ZWQtb2ZmLWJ5OiBQb3J0aWEgU3RlcGhlbnMgPHBvcnRpYXNAb3NzLnRlbnN0b3JyZW50LmNvbT4N
Cg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNv
bT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqBkb2NzL3N5c3RlbS9nZGIucnN0wqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgMiArDQo+IMKgZG9jcy9zeXN0ZW0vcmlzY3YvdHRfYXRs
YW50aXMucnN0IHwgNjUNCj4gKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQ0KPiDCoDIg
ZmlsZXMgY2hhbmdlZCwgNjUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRp
ZmYgLS1naXQgYS9kb2NzL3N5c3RlbS9nZGIucnN0IGIvZG9jcy9zeXN0ZW0vZ2RiLnJzdA0KPiBp
bmRleCBiNmQ4ZjhlNzdkLi4zNzc3NjMwMzM3IDEwMDY0NA0KPiAtLS0gYS9kb2NzL3N5c3RlbS9n
ZGIucnN0DQo+ICsrKyBiL2RvY3Mvc3lzdGVtL2dkYi5yc3QNCj4gQEAgLTc5LDYgKzc5LDggQEAg
ZGVidWcgc29tZSBpbnRlcmFjdGlvbiBiZXR3ZWVuIGtlcm5lbCBhbmQgdXNlci0NCj4gc3BhY2Ug
eW91IGFyZSBiZXR0ZXINCj4gwqBvZmYgcnVubmluZyB5b3VyIGd1ZXN0IHByb2dyYW0gd2l0aCBn
ZGIgZWl0aGVyIGluIHRoZSBndWVzdCBvciB1c2luZw0KPiDCoGEgZ2Ric2VydmVyIGV4cG9zZWQg
dmlhIGEgcG9ydCB0byB0aGUgb3V0c2lkZSB3b3JsZC4NCj4gwqANCj4gKy4uIF9HREIgbXVsdGlj
b3JlOg0KPiArDQo+IMKgRGVidWdnaW5nIG11bHRpY29yZSBtYWNoaW5lcw0KPiDCoD09PT09PT09
PT09PT09PT09PT09PT09PT09PT0NCj4gwqANCj4gZGlmZiAtLWdpdCBhL2RvY3Mvc3lzdGVtL3Jp
c2N2L3R0X2F0bGFudGlzLnJzdA0KPiBiL2RvY3Mvc3lzdGVtL3Jpc2N2L3R0X2F0bGFudGlzLnJz
dA0KPiBpbmRleCBkOTRkMDY0ZjRmLi41YTc0Y2M0MzAzIDEwMDY0NA0KPiAtLS0gYS9kb2NzL3N5
c3RlbS9yaXNjdi90dF9hdGxhbnRpcy5yc3QNCj4gKysrIGIvZG9jcy9zeXN0ZW0vcmlzY3YvdHRf
YXRsYW50aXMucnN0DQo+IEBAIC0xMiwxMCArMTIsNTQgQEAgdHQtYXRsYW50aXMgUUVNVSBtb2Rl
bCBmZWF0dXJlcw0KPiDCoC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gwqANCj4g
wqAqIDgtY29yZSBBc2NhbG9uLVggQ1BVIENsdXN0ZXINCj4gKyogUlYzMiBSZWFsLXRpbWUgQ1BV
IChSQ1BVKQ0KPiDCoCogUklTQy1WIGNvbXBsaWFudCBBZHZhbmNlZCBJbnRlcnJ1cHQgQXJjaGl0
ZWN0dXJlDQo+IMKgKiBEVzgyNTAgY29tcGF0aWJsZSBVQVJUIHg1DQo+IMKgKiA0IFBSQ01zIChD
bG9jayBhbmQgUmVzZXQgQ29udHJvbGxlcnMpDQo+IMKgDQo+ICtCb290IG9wdGlvbnMNCj4gKy0t
LS0tLS0tLS0tLQ0KPiArDQo+ICsqIGBgeC1yY3B1YGAgZW5hYmxlcyB0aGUgUkNQVSBtb2RlbCB0
byBydW4gYWxvbmdzaWRlIHRoZSBBc2NhbG9uDQo+IGNsdXN0ZXIgYW5kIGlzDQo+ICvCoCBkaXNh
YmxlZCBieSBkZWZhdWx0LiBXaGVuIHRoZSBSQ1BVIGlzIGVuYWJsZWQsIGBgVUFSVDBgYCwgdGhl
DQo+IFJDUFUncyBjb25zb2xlLA0KPiArwqAgd2lsbCBiZSBtYXBwZWQgdG8gdGhlIHNlY29uZCAt
c2VyaWFsIG9uIHRoZSBjb21tYW5kIGxpbmUuIFRDRw0KPiByZXF1aXJlcyB0aGF0DQo+ICvCoCBh
bGwgY29yZXMgYXJlIGluY2x1ZGVkIGluIHRoZSBzbXAgY291bnQuIFdoZW4gdGhlIFJDUFUgaXMg
ZW5hYmxlZCwNCj4gdGhlIHNtcA0KPiArwqAgY291bnQgaXMgdGhlIG51bWJlciBvZiBBc2NhbG9u
IGhhcnRzICsgMS4gU2luY2UgdGhlIGRlZmF1bHQgc21wDQo+IGNvdW50IGlzIDgsDQo+ICvCoCB3
aGVuIGBgeC1yY3B1PW9uYGAgb25seSA3IEFzY2Fsb24gY29yZXMgYXJlIGVuYWJsZWQuIFRoZSB1
c2VyIG11c3QNCj4gc3BlY2lmeQ0KPiArwqAgYGAtc21wIGNwdT05YGAgaW4gb3JkZXIgdG8gaGF2
ZSA4IEFzY2Fsb24gY29yZXMuDQo+ICsNCj4gKyogYGAtc21wIGNwdXM9YGAgVGhlIHNtcCBjcHUg
ZmllbGQgaXMgdGhlIHRvdGFsIG51bWJlciBvZiBoYXJ0cyBpbg0KPiB0aGUgc3lzdGVtLg0KPiAr
wqAgQnkgZGVmYXVsdCwgdGhlIHNtcCBjb3VudCBpcyB0aGUgbnVtYmVyIG9mIEFzY2Fsb24gaGFy
dHMuIElmIHRoZQ0KPiBSQ1BVIGlzDQo+ICvCoCBlbmFibGVkLCB2aWEgdGhlIGBgeC1yY3B1YGAg
b3B0aW9uLCB0aGUgc21wIGNvdW50IGlzIHRoZSBudW1iZXIgb2YNCj4gQXNjYWxvbiBoYXJ0cw0K
PiArwqAgKyAxLiBBdCBsZWFzdCAxIEFzY2Fsb24gY29yZSBtdXN0IGJlIGVuYWJsZWQsIHNvIGlm
IHRoZSBSQ1BVIGlzDQo+IGVuYWJsZWQgdGhlDQo+ICvCoCBtaW5pbXVtIHNtcCBjb3VudCBpcyAy
Lg0KPiArDQo+ICsqIGBgLWRldmljZSBsb2FkZXJgYCBUaGUgUkNQVSBib290cm9tIGlzIGxvYWRl
ZCB0aHJvdWdoIHRoZSBnZW5lcmljDQo+IGRldmljZQ0KPiArwqAgbG9hZGVyLiBUaGUgZmlybXdh
cmUgbmVlZHMgdG8gYmUgbG9hZGVkIGludG8gdGhlIFJDUFUgbWVtb3J5IHZpZXcNCj4gc28gdGhl
DQo+ICvCoCBjcHUtbnVtIG11c3QgYmUgc3BlY2lmaWVkLiBUaGUgUkNQVSBpcyBhbHdheXMgdGhl
IGxhc3QgY3B1IGluIGENCj4gemVybyBpbmRleA0KPiArwqAgbGlzdCwgc28gdGhlIGBgY3B1LW51
bWBgIGlzIGBgLXNtcCBjcHVzYGAgLSAxLiBJbiB0aGUgbm9ybWFsIGNhc2UsDQo+IHdoZW4gdGhl
DQo+ICvCoCBSQ1BVIGlzIGVuYWJsZWQgd2l0aCA4IEFzY2Fsb24gY29yZXMsIGBgY3B1LW51bWBg
IGlzIDguDQo+ICsNCj4gKyogYGAtc2VyaWFsYGAgVGhlIEFzY2Fsb24gY29uc29sZSBpcyBhbHdh
eXMgb24gc2VyaWFsIGludGVyZmFjZSAwLA0KPiBpZiB0aGUgUkNQVQ0KPiArwqAgaXMgZW5hYmxl
ZCwgdGhlIFJDUFUgY29uc29sZSB3aWxsIGJlIG9uIHNlcmlhbCBpbnRlcmZhY2UgMS4NCj4gKw0K
PiArVG8gcnVuIHdpdGggb25seSBvbmUgQXNjYWxvbiBoYXJ0IGFuZCBubyBSQ1BVOg0KPiArDQo+
ICsuLiBjb2RlLWJsb2NrOjogYmFzaA0KPiArDQo+ICvCoCAtTSB0dC1hdGxhbnRpcyAtc21wIGNw
dXM9MQ0KPiArDQo+ICsNCj4gK1RvIHJ1biB3aXRoIFJDUFUgZW5hYmxlZCwgdGhlIEFzY2Fsb24g
Y29uc29sZSB0byBzdGRpbyBhbmQgdGhlIFJDUFUNCj4gY29uc29sZSB0bw0KPiArYSBmaWxlLCBy
Y3B1LWNvbnNvbGUubG9nOg0KPiArDQo+ICsuLiBjb2RlLWJsb2NrOjogYmFzaA0KPiArDQo+ICvC
oCAtTSB0dC1hdGxhbnRpcyx4LXJjcHU9b24gLXNtcCBjcHVzPTkgLWRldmljZSBsb2FkZXIsZmls
ZT1oaWx0LQ0KPiByb20uZWxmLGNwdS1udW09OA0KPiArwqAgLXNlcmlhbCBtb246c3RkaW8gLXNl
cmlhbCBmaWxlOnJjcHUtY29uc29sZS5sb2cNCj4gKw0KPiArDQo+ICsNCj4gwqBLbm93biBsaW1p
dGF0aW9ucw0KPiDCoC0tLS0tLS0tLS0tLS0tLS0tDQo+IMKgDQo+IEBAIC0yNSw4ICs2OSw5IEBA
IHJlYWwgcGxhdGZvcm0uIE5vdGFibHk6DQo+IMKgKiBUaGVyZSBpcyBubyBQQ0kgaG9zdCBicmlk
Z2UsIHNvIHZpcnRpby1wY2kgZGV2aWNlcyBjYW5ub3QgYmUNCj4gwqDCoCBhdHRhY2hlZC4gQm9v
dHMgdGhhdCBuZWVkIGJsb2NrIHN0b3JhZ2UgbXVzdCB1c2UgYGAtaW5pdHJkYGAgd2l0aA0KPiDC
oMKgIGFuIGluaXRyYW1mcy4NCj4gLSogVGhlIEF0bGFudGlzIHBsYXRmb3JtIGhhcyA1IFVBUlRz
IGJ1dCBvbmx5IGBgVUFSVDFgYCBpcyBjdXJyZW50bHkNCj4gZXhwb3NlZA0KPiAtwqAgb24gdGhl
IGNvbW1hbmQgbGluZSBzZXJpYWwgaW50ZXJmYWNlLiBgYFVBUlQxYGAgaXMgdGhlIEFzY2Fsb24N
Cj4gY29uc29sZS4NCj4gKyogVGhlIEF0bGFudGlzIHBsYXRmb3JtIGhhcyA1IFVBUlRzIGJ1dCBv
bmx5IGBgVUFSVDFgYCBhbmQsDQo+IG9wdGlvbmFsbHksDQo+ICvCoCBgYFVBUlQwYGAgYXJlIGN1
cnJlbnRseSBleHBvc2VkIG9uIHRoZSBjb21tYW5kIGxpbmUgc2VyaWFsDQo+IGludGVyZmFjZS4N
Cj4gK8KgIGBgVUFSVDFgYCBpcyB0aGUgQXNjYWxvbiBjb25zb2xlIGFuZCBgYFVBUlQwYGAgaXMg
dGhlIFJDUFUNCj4gY29uc29sZS4NCj4gwqANCj4gwqBTdXBwb3J0ZWQgc29mdHdhcmUNCj4gwqAt
LS0tLS0tLS0tLS0tLS0tLS0NCj4gQEAgLTM5LDMgKzg0LDE5IEBAIGFuZCBMaW51eCB3aXRoIGRl
ZmF1bHQgY29uZmlndXJhdGlvbnMuDQo+IMKgVGhlIGRldmVsb3BtZW50IGJvYXJkIGhhcmR3YXJl
IHdpbGwgcmVxdWlyZSBzb21lIGltcGxlbWVudGF0aW9uDQo+IMKgc3BlY2lmaWMgc2V0dXAgaW4g
ZmlybXdhcmUgd2hpY2ggaXMgYmVpbmcgZGV2ZWxvcGVkIGFuZCBtYXkNCj4gwqBiZWNvbWUgYSBy
ZXF1aXJlbWVudCBvciBvcHRpb24gZm9yIHRoZSB0dC1hdGxhbnRpcyBtYWNoaW5lLg0KPiArDQo+
ICtUaGUgUkNQVSB3aWxsIHJ1biBgSElMVA0KPiA8aHR0cHM6Ly9naXRodWIuY29tL3RlbnN0b3Jy
ZW50LXJpc2N2LXNvZnR3YXJlL2hpbHQ+YF8sDQo+ICt0aGUgVGVuc3RvcnJlbnQgU01DIGJvb3Rs
b2FkZXIuDQo+ICsNCj4gK0RlYnVnZ2luZw0KPiArLS0tLS0tLS0tLQ0KPiArDQo+ICtBc2NhbG9u
IGFuZCBSQ1BVIGFyZSBvbiBzZXBhcmF0ZSBDUFVDbHVzdGVycyB3aGljaCBhbGxvd3MgZ2RiIHRv
IHB1dA0KPiBBc2NhbG9uDQo+ICthbmQgUkNQVSBvbiBzZXBhcmF0ZSBpbmZlcmlvcnMuIFRoaXMg
cHJldmVudHMgaXNzdWVzIHdpdGggc3dpdGNoaW5nDQo+IGJldHdlZW4NCj4gK1JWMzIgKFJDUFUp
IGFuZCBSVjY0IChBc2NhbG9uKSB0YXJnZXRzLg0KPiArDQo+ICtCeSBkZWZhdWx0LCBnZGIgd2ls
bCBjb25uZWN0IHRvIGluZmVyaW9yIDEsIHRoZSBBc2NhbG9uIGNsdXN0ZXIgYW5kDQo+IHRoZSBS
Q1BVDQo+ICt3aWxsIGJlIG9uIGluZmVyaW9yIDIuDQo+ICsNCj4gK2dkYiBkb2VzIG5vdCBoYW5k
bGUgbXVsdGlwbGUgaW5mZXJpb3JzIGJ5IGRlZmF1bHQsIHNlZSA6cmVmOmBnZGINCj4gbXVsdGlj
b3JlYA0KPiArZm9yIGhvdyB0byBjb25uZWN0IHRvIGluZmVyaW9yIDIuDQo=

