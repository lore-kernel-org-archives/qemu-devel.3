Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1EA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Dh4Oj77U;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=QBkTjYHb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYG9Z-0008Lr-QA; Tue, 01 Dec 2026 00:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG9S-0008LW-FF; Tue, 01 Dec 2026 00:11:39 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG9Q-0003TX-BZ; Tue, 01 Dec 2026 00:11:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796101896; x=1827637896;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=oePa2vofkNuL86aKOcUuielHZO6NtfndJO8wvpUmi9M=;
 b=Dh4Oj77UMrXuVtf0K5XvadXG1iNxq0jBCGqnR2eTYnkDVnjmZgPwECIr
 ebvwE8zo+kpA01JzY+6NfI2v3Yu0SbvYEtDp2Ysm/VuD+XYncBLyzx9UA
 nG4uuACbiL1Zu5PloLI0ALe2UyrxxVMBvi8QwrJ9jRjxW896zan3FvDk4
 tblgCcYZ/M2f/chUKHCVuK64UBbul8KODQaYTnPNpRcXVEk2ezwlfgDZZ
 kSjLPL1kSNhEXJaocJf255yDQDXQ+EDYzY/ndY+3sJIx4lSU1P3j+k1KT
 r6CK0D754FI1ty5se92k9YUYpQFT2EQZAbafTdxwbZtnyYfiPrjLEFwsj Q==;
X-CSE-ConnectionGUID: SP9NXZAtQuGKv7LEoIsnXw==
X-CSE-MsgGUID: ieesmBQpRuur71a+stb/KA==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="163159826"
Received: from mail-eastusazon11011019.outbound.protection.outlook.com (HELO
 BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.19])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 13:11:32 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=viTKVPajjbIRdytcsX9aOXX04p18o4iSIjZcRC11TvgXb3+9kPXlcKFCt0TsHSh0XnI+Y9l+/2FIzJmfInUBxXdLiosQInrhZhSyV+5u6H4w2usvVcNTg/Qa2R+768f8am43QB+OW768MMMpHsPQnFVH0PsaeFCuDv0L/foz4g1vwGdD8vJQvRf7dqbiAtUm/WIj42+aUFDZl5qEU9dk0zJBmt3bwsDOTyAwJcTvHovK9/LnSfbMrCSykXEvhzRV8wd0iqTMywMK2sybds3QgkikZT85uavYn2PqbLYO6RjGvKlRWc+VibO8dgZtbKheXJn67uf0MYwQEOcCuDXRoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oePa2vofkNuL86aKOcUuielHZO6NtfndJO8wvpUmi9M=;
 b=SlgvIUTslvCqLr9SDJCAE2rsnhV8qPUyEveND7uZNzBSR38npsfBJn6Olb7C/AuJr4OuSgMdnv0pvumJqSnSKRd/qllo6gGkgW2w/Y1HIUlfZciHpG1UormecPRHNIKmHFhDulepb+IFKrdKvRAmC9DUsb9/EQ/pno+NWlN9DuCpQ0grOoddHAW1hq8WrWYeEEdxyeN4AXESDGdtBakTk6Fpy0qKHkne8y7FnRQrfvN1N0R3hMX/Vln9cHGXIZAaCSJXufeZ4rKaJuxxyfCW6KRk9qTcaXIbh5g14BFdOiAEUjgnQNhBtMudV4IA9cAK5zKiCbjLA82ndwi9OimoEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oePa2vofkNuL86aKOcUuielHZO6NtfndJO8wvpUmi9M=;
 b=QBkTjYHboiX1yFjvIMOSGfm1TK66WrCIQn6xQUx03aEezCiqzfLabHzlXndr4BjRsHsncZdBwNF53NJYMetZgULvpSbTD2nQJEdvMcbuK9qdl+FECTzbbjHNckYxuPP52QWhzqF0oMzDfU4osCE6zwQmN6fufjn6pSK+2adtIxQ=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by SA2PR04MB7561.namprd04.prod.outlook.com (2603:10b6:806:14e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 05:11:30 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:11:30 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 05/15] target/riscv: clear hgatp bits from write mask
Thread-Topic: [PATCH 05/15] target/riscv: clear hgatp bits from write mask
Thread-Index: AQHdfN/RJdeKTltxtkSSKI5cYJj8TrdHqxcA
Date: Tue, 1 Dec 2026 05:11:30 +0000
Message-ID: <42f8df5f94ccc7fb0a07bb7f4c5fe3d4ec001992.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-6-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-6-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|SA2PR04MB7561:EE_
x-ms-office365-filtering-correlation-id: 5f3c9a2b-dab1-403f-a23f-08df4f698f48
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|260925021911599003|260925021311599003|56012099006|261028144727099003|11063799006|260925022911599003|261102123227099003|261021121427099003|10067099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: AXazVq5l1os4jlS2r15rCzK/OlORnXTKY7ZL3j3GOfFGXySCINf5PPN1DAfHnsAKHmkaMoC8JLK13ivG2o7quW/XUBNnR4k5ISFzyd+5bDaCKEETYdirnAfqer7v+4pJa17lvJtkm6I4DMeA94152QLBccMN0XU9+2G/7iwUuxWtk1sI1pwmbYLyzgX7eBHs0eTRrQRzCR7Pi7bvxLHhEkioFAXgZn3g/wDvwV+wzcHPZ5xUUSMqzaUOoIlsDbhFPM1XRKDmMVNXjHRyMx0MZvVjpYsYPIgKn3SrioH4TsSLEL5//4D6Q26QmXbPtL/4fVZsR4eKS/I+HPgjYsg0HMMvBh/t7Zkd8vwBkesEaQQtoh0Jk6sABFh303R1K31RYJOud15gQWkrfBr8Z6K62WRjU3nFvyvURIkWjfN9QASTbgQw0fH0inuNFrpGvvRCqhONsY0oom/8ql2nFS0pRZwqTaHqNxWVaVE44HN8YB/GTh5yPq0Tn34ipHnbMZiTpTzvIpWfoW3RQV8aQ1N2r5+NKXFwoFs51I7XOzyczpzQlWT1NfIleJdZlohKSSyLxMrE/cegrq+jCk3Ka+qm9Af/KwKRfhapobkJEzJMe7wCFlHrujkPqtzpaajAT2MHuY8v91ktAtWExN2Ftg80Q6SO54y6EgLjAEnzkz1vbwmDtZXqrhincPFRcbxGcmVv9Y4fsh4sUU80NIpD1jqFhNcgR0Fct2XsNReRnsZvDL0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(11063799006)(260925022911599003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V25WRzlGRW1OeHZoWGtXRWtuSXBqTnB4Tk9DT1ExSCtJZS9Cb3hqV2dCaFY1?=
 =?utf-8?B?WWpLNUlmWSs1MXJ3bVJNRndkLzA3aHk5Ri9Hbm9lanBTUEhldEkvbmFsZzI5?=
 =?utf-8?B?aGU2dy9OSk5sVnFhcUd3VUJWTndhYnp0NzY4bjR2YnI3T3Awc2hMaGlIaFlX?=
 =?utf-8?B?ZWVpVkFEdWRoMXhZM3BCS2JxRjdlTmI3d2piaEhEajJoY0ZqSCtCakgwbFRi?=
 =?utf-8?B?cjZ5Nnh6SC9adjQyK3ByV1BXUXk4SDF2aWc2ZktyLzQ5UVNxaDRMaTdQeCtG?=
 =?utf-8?B?eDUrMDNuQ1ArV2p5VGNOd1E4bVFoN3FJU1VjOVREYmVwZjNsMkZLTGxYZ3B4?=
 =?utf-8?B?UEptUEYwbVIwRHBmdU9BZzljSUJSWEVQSVEyNnl5K3VKa21MaVJWY2cxOEVw?=
 =?utf-8?B?OGZ6RHNUMXJOYlRPMGNYOTFkZy9SZHdZRjJyNDExaG10d1NsSnRJK2dldlVk?=
 =?utf-8?B?YzlQYmlydWtXcXdzTldzdVhIOThhZkVWU1JEZWxzM2VyeUFJTThhdEZDbnlO?=
 =?utf-8?B?anFkcUUxOEtZREdLdStFYmVUaVBwRXVJV1pXQjRJL1NxWTV2K1hGQmozUnhj?=
 =?utf-8?B?enBwUXliN1Z3MjhoVXcyQ3FOdjNURjlmdjVmTFpWUWk1Z0U4UFJoa3hxamtO?=
 =?utf-8?B?VFdQREFhYktqTTVQVjd4a05UZ2JDNGxOZnljWTNla2dnSTAzMkowQ21nRHZZ?=
 =?utf-8?B?VzVraTlEdWppOGczaHdiNW8vVVhLcHJCT0M5MzRUR0JsZXdMdmtsNGRWckJV?=
 =?utf-8?B?UjRPSTArSGtBNVp0Y1VWTFFsQ0pqR3oyb01xd21WM1ZpQUFwalFtTU9JYUov?=
 =?utf-8?B?TGlHalNmNklxZnJ2YjNEOVRMTTJoYXJkM1IxNFRYU25zT0pEY3o3Yk9tREJt?=
 =?utf-8?B?TDhIOHg1RXVjMHZVZUxwUUZFOGpQOXJXaTN0NEJ4OXdZb1l3VlZlYTVZczNX?=
 =?utf-8?B?cGhKdDRLeTVzdzI0d2hQbWZpTHBmem5xUVVQb2VGZEVsbWNSS1d1WkJsMGU4?=
 =?utf-8?B?WFJ1ZkdLa2hpSit5VzcwUlEwN3BsQXBLSmtKd2hhSTVFNW9nVzZwTnA5RGsw?=
 =?utf-8?B?Z21mUkhMTTVXZlNORXhhNW1PY29GczB6aERzS0d5NE5PLzhmWGI0OXJOd1RV?=
 =?utf-8?B?UWMzN3ZXUHBvM1dNOTRnWnk4WGNDRG5FQU1ZdUVLRXkwekxEekE4anFLWEIz?=
 =?utf-8?B?U0lXT0IxNCtXNG1HM3prdDFJaVJVMkd1YWJwYTl1M1hCUnZ6TE5OWVlXU3VN?=
 =?utf-8?B?UWllcjB5eG52Ulc1aWFoVXkwVk14Y25GaHNXcm5zTStnZExVdXhhKzhTOGtT?=
 =?utf-8?B?UGdWV1Z4ZnUxelpUMGV6TFpwUUJYanBsSkdmbUNnN3RuVHZCUE5iWnhmYVB3?=
 =?utf-8?B?cTBsbFB6ZE9CbVZ2RWR5UUhUeEFzdXlIVUhMbTZtL3ptYWtWNldNa1JSRVQz?=
 =?utf-8?B?am1VejlXa29tVFlWRTZENGpnUzRLVmE3bzdIZzdncVNuaWtpOXdRSzY4cW1q?=
 =?utf-8?B?Y3gva05INHlTTzFkZnR0TGJxQzN4TjZKamV0OFBzTGJaVVZHU1Q5VnEyNVJr?=
 =?utf-8?B?WDhQdVVXcTh0TjlRTE8vUFBiY05FWUkyS1IwcmV6Rm16TFF5Qkd4SG1OSHgy?=
 =?utf-8?B?NENVZy9BQTlGT0szdkxpZGdkVFE5VFJTTklMM0dIN2djaTNrbFB0RDZYQzZX?=
 =?utf-8?B?eWc3dFlaanM4a3ViczN0Y25ZSm42bVBibTlZYUhZMEYwdjZtNGVLSnFvUkpE?=
 =?utf-8?B?bTlwZ1FGK0k0dUN5UDRDc3Brb2hYUHpVREtOblJxVVA1Q2NGandBTHd5NSsr?=
 =?utf-8?B?TjZES3JzZnRZS3hUQm55ajBJQ1NRRE9CNEEwU0tEMzgvMUQ4Zk5QNFhZMDY5?=
 =?utf-8?B?d3Jra0xJTVBCdXIrMmNuN3MwZVBHSkxhZU1BWEczZnpza1p0NmhhNE85eVJ2?=
 =?utf-8?B?ZW85YllEblFaUWRnTmtSYllBNUxJaG9JQ1d6RHNuaFVBZmhlYUZwUi90WlVL?=
 =?utf-8?B?djg3bGxtTmIyVVJROURiZERXNkZXSXQyK0w2djVRdTJFbXMyYlJxSEJLQ2Zs?=
 =?utf-8?B?VnQ5aHpjYnMyTmVDdGJtdjJrTjdOZWZXQmV0NjB4THQxdWJOcWREaVY3ZjNL?=
 =?utf-8?B?UHVETzBNeU52SW0zNjZCZ2c1TXFFV2dEZzdvMWI4eXZQTGJ4b2JZNDBjaTJy?=
 =?utf-8?B?T3d1SEZDRWprNHdJQ2J2N2s4VmVZdVFIRW9OVGFpVGFMbERmem8wQnVFOFc3?=
 =?utf-8?B?SkFSeVh6RWpxaFVBejRjVXJka0h0S2ZONWxMT3RaL3pQcVcveWU2NnBjZkdD?=
 =?utf-8?B?R0hkRE5YNUNkRVVaNW9rSWJoeXJDYmZKQ3MvQ2NEUWtoUDV6ZlJGdGNJcFQr?=
 =?utf-8?Q?14EMd3l9uBxj7eIk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <43242D6189BFB2438AFA549D5476187F@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iHdNJdH9a4HI1lwU+4hFFv+veTEHuxIaY/979J+RdLaMoPYYpCX4PeX3ZLAS6m6GPc1j3qO3/XUvb7e18WiScyEIY357IpG7RN/2G5EC4KjOwYfYlX/Vvy/giQ21UGMzJlsZCUpQ54oWDMugJYMnYiDdTW+qjUWgCeSYksdZt8ypDyqEOqahUPMEv2TuP8lsHuB+LOM12rdDuOU08lRsJPdCGU1bKsxwJPmKfIvW2zFyFNK1RfrLw2c0MPPfRTTg1oZ4OGAzr+sG7KSVqL8nnznOZnfhgmg8rKM2/XMgHvl4Ju31nY4A6ohzSJxJwhtwFfsOtAEjoIbAx/q1oNB/Ig==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +ufAFF9dy4OLtJr8b1R4ZF3LxTqkde+2tiWuyeqBzWK77NloF/695DYJmmK8xKOKJ2VANKTInndfwuC/O85H9rxLgHaktLHgy5aBuEWUSg6MKFjbKMpQ0YNylq4KgwLQVaQ52Qnywc5aR1vVeUIXJNnx5SV9HxvtEA36GA0tT6bcuPL6J9lWF9ey2MKpYeCm1NBiOcCRUmpwuv5XF0vRpizG7E5t4AI0o2Gg8OyhVY9PFfBfN/tOaz9nPfWbDeAWYEyOeL1vLPVQDtV2cMCwiO4ZzkRV0ZJXuKu++Tbngi68D8CX8VzFCyZWLdLHrXpUUpu607hSTpZKLrg/6yMwz8fGay51TccjGfhIoqVzrb+sDaxN9L+xKU/BtGlnvXD3ePAwSYV+Ki+hSf9jMLXwRmPnSnr/+mz6AFARuSwLk3hTpvGc/iOlivhi1/EGNhr4IEmgM/yZKlm9SrmbitfUA8CEF2mPYRsUbQC5B2u61SzIJfGIZ2jwLFxO0IFN25aUTQtmKi7oliLZL1QI+ef2y2Albq15GLsQN14m5YnwD9ChVoOUgN6obzT5s+biebyMTs2flVe7d4aQcqt6gHnuvIFHwCoaHjUU6KXg4pConzFMvLAJCV0ZZv4oCd6/E+Ed
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3c9a2b-dab1-403f-a23f-08df4f698f48
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:11:30.3524 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fdzuvwkVbWYmAEoMtUtjS+ganfa0ubLxthhMns6TXfQrxrqWQSTjTWAyksl/ep7IOkDC4s8USNGDftSrIbwYUnoNc9H4vGPzXciP4rOuHeo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR04MB7561
Received-SPF: pass client-ip=68.232.143.124;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
 helo=esa2.hgst.iphmx.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gV2UncmUgYWxsb3dpbmcgd3JpdGVzIG9uIGJpdHMgdGhhdCB0aGUgSVNBIGRl
bWFuZHMgdG8gYmUgemVyb2VkLg0KPiANCj4gSW4gdGhlb3J5IHdlIGNvdWxkIGxldCBQUE5bMTow
XSBiZSB3cml0YWJsZSBmb3IgQmFyZSBtb2Rlcy7CoCBJbiB0aGUNCj4gJ2hnYXRwJyBzZWN0aW9u
IHRoZSBzcGVjIHNheXM6DQo+IA0KPiAiQW4gaW1wbGVtZW50YXRpb24gdGhhdCBzdXBwb3J0cyBv
bmx5IHRoZSBkZWZpbmVkIHBhZ2VkIHZpcnR1YWwtDQo+IG1lbW9yeQ0KPiBzY2hlbWVzIGFuZC9v
ciBCYXJlIG1heSBtYWtlIFBQTlsxOjBdIHJlYWQtb25seSB6ZXJvLiINCj4gDQo+IFRoaXMgaXMg
b3VyIGNhc2Ugc2luY2Ugd2Ugb25seSBzdXBwb3J0IHN2MzIsIHN2MzksIHN2NDggYW5kIHN2NTcg
YW5kDQo+IEJhcmUsIHRodXMgbGV0J3MgbWFrZSBvdXIgbGl2ZXMgZWFzaWVyIGFuZCB6ZXJvIHRo
ZXNlIGJpdHMgYWxsIHRoZQ0KPiB0aW1lLg0KPiANCj4gRml4ZXM6IDEzNDlmOTY5NTIwOCAoInRh
cmdldC9yaXNjdjogVVBEQVRFIHhBVFAgd3JpdGUgQ1NSIikNCj4gUmVzb2x2ZXM6IGh0dHBzOi8v
Z2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDU5MQ0KPiBTaWduZWQt
b2ZmLWJ5OiBEYW5pZWwgSGVucmlxdWUgQmFyYm96YQ0KPiA8ZGFuaWVsLmJhcmJvemFAb3NzLnF1
YWxjb21tLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZy
YW5jaXNAd2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqB0YXJnZXQvcmlzY3YvY3B1
X2JpdHMuaMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCA5ICsrKysNCj4gwqB0YXJnZXQv
cmlzY3YvdGNnL2Nzci5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgOCArKysrDQo+
IMKgdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkIHzCoCA1ICsrKw0KPiDCoHRl
c3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGdhdHAtcncuU8KgwqDCoCB8IDYxDQo+ICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysNCj4gwqA0IGZpbGVzIGNoYW5nZWQsIDgzIGluc2VydGlvbnMoKykN
Cj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1oZ2F0cC1ydy5T
DQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L3Jpc2N2L2NwdV9iaXRzLmggYi90YXJnZXQvcmlz
Y3YvY3B1X2JpdHMuaA0KPiBpbmRleCAzNTc5Nzg5YTFmLi5kY2QzZjIzOWZlIDEwMDY0NA0KPiAt
LS0gYS90YXJnZXQvcmlzY3YvY3B1X2JpdHMuaA0KPiArKysgYi90YXJnZXQvcmlzY3YvY3B1X2Jp
dHMuaA0KPiBAQCAtNzQ0LDYgKzc0NCwxNSBAQCB0eXBlZGVmIGVudW0gew0KPiDCoCNkZWZpbmUg
U0FUUDY0X0FTSUTCoMKgwqDCoMKgwqDCoMKgIDB4MEZGRkYwMDAwMDAwMDAwMFVMTA0KPiDCoCNk
ZWZpbmUgU0FUUDY0X1BQTsKgwqDCoMKgwqDCoMKgwqDCoCAweDAwMDAwRkZGRkZGRkZGRkZVTEwN
Cj4gwqANCj4gKy8qDQo+ICsgKiBQcml2IHNwZWMsIGhnYXRwIHNlY3Rpb246ICJBbiBpbXBsZW1l
bnRhdGlvbiB0aGF0IHN1cHBvcnRzIG9ubHkNCj4gdGhlDQo+ICsgKiBkZWZpbmVkIHBhZ2VkIHZp
cnR1YWwtbWVtb3J5IHNjaGVtZXMgYW5kL29yIEJhcmUgbWF5IG1ha2UNCj4gUFBOWzE6MF0NCj4g
KyAqIHJlYWQtb25seSB6ZXJvLiIuwqAgVGhpcyBpcyBvdXIgY2FzZSBzbyB3ZSdyZSBjaG9vc2lu
ZyB0byBjbGVhcg0KPiArICogUFBOWzE6MF0gYWxsIHRoZSB0aW1lLg0KPiArICovDQo+ICsjZGVm
aW5lIEhHQVRQMzJfWkVST8KgwqDCoMKgwqDCoMKgIChNQUtFXzY0QklUX01BU0soMjksIDIpIHwg
MGIxMSkNCj4gKyNkZWZpbmUgSEdBVFA2NF9aRVJPwqDCoMKgwqDCoMKgwqAgKE1BS0VfNjRCSVRf
TUFTSyg1OCwgMikgfCAwYjExKQ0KPiArDQo+IMKgLyogUk5NSSBtbnN0YXR1cyBDU1IgbWFzayAq
Lw0KPiDCoCNkZWZpbmUgTU5TVEFUVVNfTk1JRcKgwqDCoMKgwqDCoCAweDAwMDAwMDA4DQo+IMKg
I2RlZmluZSBNTlNUQVRVU19NTlBWwqDCoMKgwqDCoMKgIDB4MDAwMDAwODANCj4gZGlmZiAtLWdp
dCBhL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5jDQo+IGlu
ZGV4IGUxMzI2OTAzODkuLjY5ODkzOTNiYWMgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi90
Y2cvY3NyLmMNCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBAQCAtNTM1NSw2ICs1
MzU1LDE0IEBAIHN0YXRpYyBSSVNDVkV4Y2VwdGlvbg0KPiB3cml0ZV9oZ2F0cChDUFVSSVNDVlN0
YXRlICplbnYsIGludCBjc3JubywNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdGFyZ2V0X3Vsb25nIHZhbCwgdWlu
dHB0cl90IHJhKQ0KPiDCoHsNCj4gwqDCoMKgwqAgZW52LT5oZ2F0cCA9IGxlZ2FsaXplX3hhdHAo
ZW52LCBlbnYtPmhnYXRwLCB2YWwpOw0KPiArDQo+ICvCoMKgwqAgLyogQ2xlYXIgSEdBVFAgemVy
byBmaWVsZHMuwqAgKi8NCj4gK8KgwqDCoCBpZiAocmlzY3ZfY3B1X214bChlbnYpID09IE1YTF9S
VjMyKSB7DQo+ICvCoMKgwqDCoMKgwqDCoCBlbnYtPmhnYXRwICY9IH5IR0FUUDMyX1pFUk87DQo+
ICvCoMKgwqAgfSBlbHNlIHsNCj4gK8KgwqDCoMKgwqDCoMKgIGVudi0+aGdhdHAgJj0gfkhHQVRQ
NjRfWkVSTzsNCj4gK8KgwqDCoCB9DQo+ICsNCj4gwqDCoMKgwqAgcmV0dXJuIFJJU0NWX0VYQ1Bf
Tk9ORTsNCj4gwqB9DQo+IMKgDQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0
ZW0vbWVzb24uYnVpbGQNCj4gYi90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGQN
Cj4gaW5kZXggZTE3NjU4N2QxZC4uOTY4NDYyODAxNCAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvdGNn
L3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkDQo+ICsrKyBiL3Rlc3RzL3RjZy9yaXNjdjY0L3N5
c3RlbS9tZXNvbi5idWlsZA0KPiBAQCAtMTM2LDYgKzEzNiwxMSBAQCB0ZXN0cyArPSB7DQo+IMKg
wqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MsDQo+IMKgwqDCoMKgICdxZW11X2FyZ3MnOiBbJy1jcHUn
LCAnbWF4JywgcWVtdV9hcmdzXSwNCj4gwqDCoCB9LA0KPiArDQo+ICvCoCAndGVzdC1oZ2F0cC1y
dy5TJzogew0KPiArwqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MsDQo+ICvCoMKgwqAgJ3FlbXVfYXJn
cyc6IFsnLWNwdScsICdtYXgnLCBxZW11X2FyZ3NdLA0KPiArwqAgfSwNCj4gwqB9DQo+IMKgDQo+
IMKgaWYgJ3FlbXUtc3lzdGVtLXJpc2N2NjQnIGluIGVtdWxhdG9ycw0KPiBkaWZmIC0tZ2l0IGEv
dGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1oZ2F0cC1ydy5TDQo+IGIvdGVzdHMvdGNnL3Jpc2N2NjQv
dGVzdC1oZ2F0cC1ydy5TDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4IDAwMDAwMDAw
MDAuLjRiZGEzYzM4ZjUNCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi90ZXN0cy90Y2cvcmlzY3Y2
NC90ZXN0LWhnYXRwLXJ3LlMNCj4gQEAgLTAsMCArMSw2MSBAQA0KPiArLyoNCj4gKyAqIFRlc3Qg
Zm9yIHdyaXRhYmxlIGhnYXRwIGJpdHMuwqAgU2VlIEdpdGxhYiA0NTkxIGZvciByZWZlcmVuY2Uu
DQo+ICsgKg0KPiArICogQ29weXJpZ2h0IChjKSBRdWFsY29tbSBUZWNobm9sb2dpZXMsIEluYy4g
YW5kL29yIGl0cw0KPiBzdWJzaWRpYXJpZXMuDQo+ICsgKiBTUERYLUxpY2Vuc2UtSWRlbnRpZmll
cjogR1BMLTIuMC1vci1sYXRlcg0KPiArICovDQo+ICsNCj4gKy5vcHRpb24gbm9ydmMNCj4gKwku
dGV4dA0KPiArCS5nbG9iYWwgX3N0YXJ0DQo+ICsNCj4gK19zdGFydDoNCj4gKwlsbGEJdDAsIHRy
YXANCj4gKwljc3J3CW10dmVjLCB0MA0KPiArDQo+ICsJLyoNCj4gKwkgKiBXcml0ZSBpbiBIR0FU
UCB0aGUgc2FtZSB2YWx1ZSB3cml0dGVuIGluIEdpdGxhYiA0NTkxDQo+ICsJICogdGVzdGNhc2Ug
KDB4OGMwMDAwMDAwMDAwMDAwMykuDQo+ICsJICovDQo+ICsJbGkJdDAsIDB4OGMNCj4gKwlzbGxp
CXQwLCB0MCwgNTYNCj4gKwlhZGRpCXQwLCB0MCwgMw0KPiArCWNzcncJaGdhdHAsIHQwDQo+ICsN
Cj4gKwkvKiBoZ2F0cCBleHBlY3RlZCBpcyAweDgwMDAwMDAwMDAwMDAwMDAuICovDQo+ICsJbGkJ
dDAsIDB4OA0KPiArCXNsbGkJdDAsIHQwLCA2MA0KPiArCWNzcnIJdDEsIGhnYXRwDQo+ICsNCj4g
KwlibmUJdDAsIHQxLCBfZmFpbA0KPiArCWxpCWEwLCAwDQo+ICsJaglfZXhpdA0KPiArDQo+ICtf
ZmFpbDoNCj4gKwlsaQlhMCwgMQ0KPiArCWoJX2V4aXQNCj4gKw0KPiArdHJhcDoNCj4gKwkjIEFu
eSB0cmFwIGlzIGEgZmFpbCBjb2RlIDENCj4gKwlsaQlhMCwgMQ0KPiArDQo+ICsjIEV4aXQgY29k
ZSBpbiBhMA0KPiArX2V4aXQ6DQo+ICsJbGxhCWExLCBzZW1pYXJncw0KPiArCWxpCXQwLCAweDIw
MDI2CSMgQURQX1N0b3BwZWRfQXBwbGljYXRpb25FeGl0DQo+ICsJc2QJdDAsIDAoYTEpDQo+ICsJ
c2QJYTAsIDgoYTEpDQo+ICsJbGkJYTAsIDB4MjAJIyBUQVJHRVRfU1lTX0VYSVRfRVhURU5ERUQN
Cj4gKw0KPiArCSMgU2VtaWhvc3RpbmcgY2FsbCBzZXF1ZW5jZQ0KPiArCS5iYWxpZ24JMTYNCj4g
KwlzbGxpCXplcm8sIHplcm8sIDB4MWYNCj4gKwllYnJlYWsNCj4gKwlzcmFpCXplcm8sIHplcm8s
IDB4Nw0KPiArCWoJLg0KPiArDQo+ICsJLmRhdGENCj4gKwkuYmFsaWduCTE2DQo+ICtzZW1pYXJn
czoNCj4gKwkuc3BhY2UJMTYNCj4gKw0K

