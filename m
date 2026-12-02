Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB14B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=YavrfAU8;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=f2CfV2cH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcT6-0001SC-6Z; Wed, 02 Dec 2026 00:01:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcSP-0000kj-Mq; Wed, 02 Dec 2026 00:00:49 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcSF-0002rb-JZ; Wed, 02 Dec 2026 00:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796187631; x=1827723631;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=y7OSimeHvdP9r2NtVNUgywbiLWgGot74t77rzL746l4=;
 b=YavrfAU8Hio76mTYcfM8q/oB+rgGaxalJYRi7ndi8gSyAuUDk1W5Lugq
 GCRKkpr+aV2lMWFDGJ2Zx6wb9X8ZCIvGMWVtadxTlut/LHxj/lTJbxTir
 6GUTRDySrQjca5gRyWFp+jpQUb5w9q3cOaNZk+O8NPh/sn6XpGFe7plR/
 Ow2G4nKZCB2VBdyog+h7m3WyFGamZSU+zvBxqiso7G1j3MBv2sye1eYJ+
 C7ADNNlUQvCefqXc0UTHcem4U2LDE9xfQm5R7ZDp8QoZzMXdPBByp4qO2
 bl8UwZ1sMX0X4870x7uB4vvcP+f8W/o5s7acwsjLOk9TRrK7+XLESWNvp w==;
X-CSE-ConnectionGUID: 4qe2ATP8S+OYLRQ+DsWQvg==
X-CSE-MsgGUID: 7imi0JWYR7i0PQCuUDpkkg==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="158028771"
Received: from mail-westusazon11010070.outbound.protection.outlook.com (HELO
 BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.70])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 13:00:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pK7bPf40gw78BUG6hieHVBOFv0lUiHHTGfu0KWtjgQlCqX3GhtKyZbfsR/xL+r6U+phFG07lm38K8/CZM1dY6Ql6boOG2EHu/XGOweJ8QTLu/NhyPVfEGyFdSESQ4CF4n1nA0efan7b93RQA3SY9DMVJqQ+4NaLUGEtL/Q11psKYQ81AYqqhEOozsjdLBBz1tlBVMDEGBTfW+AoshsbPktnGd9x1jNthdsqv4gIec+295UkbRfW8LLXSrYhECmNojdPoq1o5gNcQrLr/+/f68sLYkhda8H9HRZsI5QhthpMFR4iT0FVnhYcn9htG4HWNwN0iTvXFKJ+F+ESWWPvP8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y7OSimeHvdP9r2NtVNUgywbiLWgGot74t77rzL746l4=;
 b=J1qlJm9lZWhcOyX0Fjsf4fuSF8rHZm0QZ4MZ5jlYQQrNyUA2VqmvA9GgO0VTFz177rY9lmH+Do5hWUIJoRdwnjIFhTM6P14lTphXp5I0dvqwv9RhFTDpvl6Rc8uTeA3CUXwT110sB3Tb1cwMvIXdgd1GtoVsb3uc6lRsbHfIB5NLMCfFkF3+y9ypW3ltyTmqiUHR9r8cgqg2Qfde/zmIGwTgivnVmXzdDYMqKBbq4nQnh12R3o0EXLrWmKKs/iwObGKVERM4xNkYUAKuC0JKLS4jeEy961lCQg1TSaKY0khvQWM9K07w5XkOx1EqMiPx1NNgaANr3XPDkNDb8t6rwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y7OSimeHvdP9r2NtVNUgywbiLWgGot74t77rzL746l4=;
 b=f2CfV2cHSWRH7ew9CM8/tRB/KWLDSSMPqnL3cxDXtXjDw3YcsL6XaOkXCZu/IVj4QAqObQIimlLVR1cCZWx4gdBgKhB4lsCgV+01hRCeLZVYgEPe3hpJy9mTvjIJHW4ah0raTwhKUKRjIb1R8fChgkQOHQEk9uI/jI45ueK3lx8=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by LV8PR04MB9268.namprd04.prod.outlook.com (2603:10b6:408:256::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 05:00:24 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:00:24 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 15/15] target/riscv/tcg/csr.c: add mseccfgh CSR
Thread-Topic: [PATCH 15/15] target/riscv/tcg/csr.c: add mseccfgh CSR
Thread-Index: AQHdfN/hIdZfWtdREEmX+q0dR9LSRLdJOlOA
Date: Wed, 2 Dec 2026 05:00:24 +0000
Message-ID: <2366d274857e661d131fab319a46c160f707ebf9.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-16-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-16-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|LV8PR04MB9268:EE_
x-ms-office365-filtering-correlation-id: 95bd3f76-6296-4000-ec21-08df50312ce6
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|1800799024|376014|38070700021|56012099006|261026140227099003|261102123227099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 67vTFocK/LdhhMWnaw0YF9MeV5N+xoKlpoiw4I75oSDW7ZS2hqOdHwO2BHTupl46qhi/4lL/w5Y2O1Sl+h08Xn8GmunzoFhFikkuGAViJgfMPXUIK0FP5fflfNGlShCTS9s/xL0SKiIlvn9bNcMYVXvzTi7pQlvk9+Q2ZhaFbgygZPUhUcyg/oG+DsIZpV3qSGbDgzvvJncKrv4bvpmthgk4Lz1o5Ku7tNl2f6Nq5zqJrhIgkxLD4JsKEvilxazCQc+iqE9IwZ10pz5AZWHW2JYbESVUUEP2IiuvnT6HFo69A2uyQPUQQsS2SHXiIkQbcSGdGK++TK2qV1f3gTWDWfWzB3Xhk541kp71UQRVWtSi4P8pBg1/CxDDTQhinDHm5Z4Amrg/LbC5vdlTSc2txA0ML1NfdM8pt1vCV1EqmSVOjFZjX0YNMXQNr/NIzYNY1x9y2q/DHqTQzyXm3qEE9P7f53bc/2zNRwiLNVAJ3XWL5AhOn5RKfep7MG8kIq04a9o9kaqQTu1KaktrUg5A1XxvIn5nnGEiX+k/YmpYoLs5Run7Z79U34tS5Ggaw/jIGg/EI1SvQslWMODsHsvwpu4xrTjrC9484JcoNPb+H25+lsYoU2wQjrFSV6aJtOMWCNF2jgrVPiIZQYpNgFaphk3yxDhHuudr5sVVBxQaViiYUMJbctXEIiU0xP8j1lqrJPcDobReQLAfzoekJ+dJL+qevbThDyJ95tuqrGfmqHk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(38070700021)(56012099006)(261026140227099003)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RmV0UzNwZkVFM2lqT1huTEZwMEF5bzRjazJ1SHltWERyb05kY2duRHBTSmxE?=
 =?utf-8?B?Unk4eE9SYUFoM1NYZHI4aXM5a1lwdVdiRWI4bGRhamVpMS9YU0VxVWhSNWRk?=
 =?utf-8?B?UVlxamlBZmEvU0F5K3p2WXpKTy94c1VpWkxGQitCSzBkQUxnUEtqN0tERUpD?=
 =?utf-8?B?bzRmbElSRlIreEtuUlZvWFU5aUJuUTVNNENXQTBjdGY0djZWYmxUeW1zVjRi?=
 =?utf-8?B?ci9LSEtMeFFRZTJiRndKRXlxN0xKZDJUSDgvaWtERDM5bTZvblJVMEtIdHBR?=
 =?utf-8?B?cHIrdWNpVFZkeDZUOUpzRHhFV09kUHZvQ3lKYXRFK09wU1FIM0ZMK0l6N2VN?=
 =?utf-8?B?RUoxaWlpejUvL1F1a3ZONUtsZkFLYVJNUnZKeUtOSzJvSWVqUm9LdDdYV2Ju?=
 =?utf-8?B?RlNXbi80cExsRElqblpUeUNCVVc4QnpWOS9USExNdFF4OVlyZGs5c3BpbEYz?=
 =?utf-8?B?bXhIZERqOWtTLzhNKy9pUGNzVkRMMndoT2w2b2pIa2hTY3NlN2wvKzdYdUF4?=
 =?utf-8?B?MnovOWhaVUg1blozeEVHNEZoNzRBcVNQQXNLQ1JucDNxTTRDcEt1RmVlY0dP?=
 =?utf-8?B?NmlyNUZMRTZHOU51b25kbEY1WjUvRUcrSEF5OEliQytrdEREeHBYZ0VLSXp5?=
 =?utf-8?B?c1hQZGwxN0VqYmhSNGdiZmx1TFFEUElPSzVLS05jamE4M0c4VjQvTkl2SkFO?=
 =?utf-8?B?cElLd1FvclQ2WUllQStNZDVuYldjV3NwaUF3aXhld2tydG5nUS81K1dETG9Y?=
 =?utf-8?B?ak90cXRDeFVTcTlqZmRXeHhSbFFIUTFuNm1CSG9YdlNORFB5NGpPMitKUUg0?=
 =?utf-8?B?VnluVng3WTRNTVlJSnNSK09mNElGKzA1VmRrcmpMM20rWXdlWFpKVXZNL0w3?=
 =?utf-8?B?b3plMnBIK0piS3gvN0Vsb2Eyd1hSVEpFZ0RuS2pnUXczQVdFNU82ck9pb3dR?=
 =?utf-8?B?cFo2aGd3WTJVUGVxMTBiV052eG1JTFhCRXcrdE5wZTNrUER1RVN1azVaTmFD?=
 =?utf-8?B?eEVqbWs5ZDV4eG5BNFdrT0JmczA2aTI3cTRucEhNKytvcjdCdm4zRlc4MjFG?=
 =?utf-8?B?Uk9rQ3ozemdQTVFkZytkcXBrY3NEeVZodW1GME53U09nOEo0eHk2YzZLV3Ax?=
 =?utf-8?B?QjZQWCtOcUVKMWhtM3IxK3lHZWVsaFBoQXZNNG1hbU1lU0VjRHpYWXFFVlJV?=
 =?utf-8?B?bUhQeVBxcTBKWmJsaWhGdlB0VzRnN2p3dVFaTXo3SWlNUEwremU2MmJkSXlr?=
 =?utf-8?B?cW9GU25hY1lEN0w5Z0tQWUhmMnBjSE54ZUJiZzhuQ2ZnczJ2Tk5QUFUrK1ZX?=
 =?utf-8?B?bnNReEFXbXlTYlpreWp6YWJHQ2NQTUNMc1kxb1pDcUZpalZWRk1kcysrcGU2?=
 =?utf-8?B?RDJubWZQbVZqZ0JLM3pvWm90OURhaXRJaDF2d1ErNmxvTzNMd1F1VHI4enVk?=
 =?utf-8?B?S3h1VVloTkV2WWhPV0pORGxyWnJuUzRYUTFONk1WWUdkUXR5UWoyWURKWTQw?=
 =?utf-8?B?dlUvTndNTWNiendTMitXSytrb0hlNFJqNmxZNW9rUTFpZjYyamhtSEQ0Tjk1?=
 =?utf-8?B?ckNyRXlzaUJxbGFjOHErOTRURzFYdE9Md0FrWHZEVENOY0tYckUzb3kvdFQw?=
 =?utf-8?B?QkMvd0xzQko0NFdoRVJUZkxFczBKeDA1L1dkNjRKbnBEdUYwYWdrek4zdkcz?=
 =?utf-8?B?YWR6VktLbWJRdlByOEVBT3lUdi9rZmEvcVZrMkZJaTczb3BYMi9YckdrWDR1?=
 =?utf-8?B?a0NqNmxTSC9aeC9IQTdLci9WbVhmVGdqMThFTUY1ZTd1V3FrRnBudDRPRU95?=
 =?utf-8?B?ZWc4NmpndkNNaWpXZTd3YzF0U1ZHZ25JYllybzN2SVpIb21UcG1VTVBQWnpE?=
 =?utf-8?B?NkVpNWlkSzN3T2NrbCtBWDU4OWFRK1NXakx2R2hYazFKQ3UvMHVLalRlNWoy?=
 =?utf-8?B?dkRNcVNaRXAyMi9pcEd0OWlwY01SR0xtQmd1cGNtTzFXWGFlQ2c3ZmtyOEJW?=
 =?utf-8?B?U0FiWUZ1M2NyaUxFaWN4RlJXMWxRSE1sVmRRWkNZbGYxT1ZDRUx3MGI2SWll?=
 =?utf-8?B?Y3pEdkhrREJrUjRyS2UvUExENGhBdUIxVFFjUUQwTWJ3MDB1R0JhT2x4MENE?=
 =?utf-8?B?b2ppU1JuZG5tamdTV1cyd0FHNUhmUWxnR0ZJZldTZUZCVURkaWttWVE5NzJ4?=
 =?utf-8?B?c0VwUVFKYUwvbm1JLzRSazBiSEc3emhyRkwybzFuQlpRNG0rczVVR3RoVjMy?=
 =?utf-8?B?cEZiNlE0OTRtN21VYlNBeGdYOFVDY3c4WHZKMVMycldVVGJYaldSekV3cDZa?=
 =?utf-8?B?OW95V2gzSlc3aWRGMXViN2FVSzd1c0VtRGdBR1BCcFdWWWRqczhUcGpWeXp4?=
 =?utf-8?Q?cWJeHWwH3TsrYgnc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5616AC93A793814EBA74D57BE3FF9EB1@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fGtfDvzgRnRgUklGKUC/mAmTUihpiMetrqKEIl/M8GM7mNyiMTeP9mb84d1lSM+8vveAjrB1S791HyxJj/ENDF4nl62r/9HonlaatQg60GxMgwzpHaokGSuFo+lMFajHcI20nIQp9kKc8/npfzOaTzYg+rOUzAJdM8htLznc+01ds+QvnoiCaOW4wCYOZWrTCsdfa5wHCmRuI0ve2jekxa6SDJ1xRrzuVvBOYOE/cR6ifnc6cdsBBgic/VeYBLlJxZUnVPTeM7hPDLxMFzxv30cY1qaTzOizEm3k7ahd339t66+Y+vnryyDnlTWDmQgyhKREggx8b9Ym8k8jmeKehg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5vKdqjNdbKc4Qql10YhkW2qujn36wTwsukYVRt9mT6+T0Mrjjacu99Kb6MQ24L1Jx1AjgsBXPkDRk/U1I4truL/9Qtyq/lqAATlmIkaF/WU3rEQMZc9Q6qemSKj8jeTeITngZRXdc6feSVhniuduh8sz1NT69uJpy9Y9hzkZrWUEhOgBHzx/8eS9OZR6Cu7RfGpkTd/GAvwMYDT5VIGKhYBFflar0l5oqMrNP/fJlpdMp7FJPcRcQ8fqtX+xG7zpqY/8ebUVrJ4YUO0LjEP8OlA4OO4747CFZehHYSY3jvEj94ywxjuQiLSOL+Owx7YHkWLCEs9/YkjlXtQm6Rp8r0k7//B1htfbatQU66lHzIobLx+0/QHveKK52rTntycjCCADTW+l5IMFKsN3DSZXftHQ5CkLlqiKHHhF7p1E817jlIeKIZX9MDB+Pko05/SajIwtprqpX6Q87VzTY2AAD6KzhDuR9XrqhO8N2ujgEb9LKwMMKWoxX6ipuoH5kUGMOdprFtGyTfzkwjC7wP9N/HRbbb3EJDxX9Kxqgn3P3dEHaTNhJ9qbYzReb7OXZCZ4QNIJAZvrl69UJyqw7gTQc1O+DnT9F8QAVyw8GjvjOOK7z2QFWSQ6Qdo6QyMvhwLG
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95bd3f76-6296-4000-ec21-08df50312ce6
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:00:24.5745 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZRs7UrLcv9ZGL2/RpRyXD+H9uAxQqFScDn+CWdEpKCneDv6i9DnFdWu8Orw7582yN+yduskQwHLpVSLBi5MKe3TTykidR+9BlqPkyJ3iKAE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR04MB9268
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gRXZlbiB0aG91Z2ggdGhlIG1zZWNjZmdoIENTUiBpcyBhIHJlYWQtb25seSB6
ZXJvIHRoZSBzcGVjIHJlcXVpcmVzDQo+IGl0cw0KPiBleGlzdGVuY2UgZm9yIFJWMzIuDQo+IA0K
PiBSZXNvbHZlczogaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19p
dGVtcy80NjgwDQo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBIZW5yaXF1ZSBCYXJib3phDQo+IDxk
YW5pZWwuYmFyYm96YUBvc3MucXVhbGNvbW0uY29tPg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIg
RnJhbmNpcyA8YWxpc3RhaXIuZnJhbmNpc0B3ZGMuY29tPg0KDQpBbGlzdGFpcg0KDQo+IC0tLQ0K
PiDCoHRhcmdldC9yaXNjdi90Y2cvY3NyLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIHwgMzINCj4gKysrKysrKysrKysrKysrKysrKysrKysrKw0KPiDCoHRlc3RzL3RjZy9yaXNj
djMyL3Rlc3QtbXNlY2NmZy1iaXRzLTEuUyB8IDE1ICsrKysrKysrKysrLQ0KPiDCoDIgZmlsZXMg
Y2hhbmdlZCwgNDYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdp
dCBhL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5jDQo+IGlu
ZGV4IDQyOWQ3MDkzYTkuLmI0Mjg4YjU1NzYgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi90
Y2cvY3NyLmMNCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBAQCAtODA1LDYgKzgw
NSwxNSBAQCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24gaGF2ZV9tc2VjY2ZnKENQVVJJU0NWU3RhdGUN
Cj4gKmVudiwgaW50IGNzcm5vKQ0KPiDCoMKgwqDCoCByZXR1cm4gUklTQ1ZfRVhDUF9JTExFR0FM
X0lOU1Q7DQo+IMKgfQ0KPiDCoA0KPiArc3RhdGljIFJJU0NWRXhjZXB0aW9uIGhhdmVfbXNlY2Nm
Z2goQ1BVUklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8pDQo+ICt7DQo+ICvCoMKgwqAgaWYgKHJp
c2N2X2NwdV9teGwoZW52KSAhPSBNWExfUlYzMikgew0KPiArwqDCoMKgwqDCoMKgwqAgcmV0dXJu
IFJJU0NWX0VYQ1BfSUxMRUdBTF9JTlNUOw0KPiArwqDCoMKgIH0NCj4gKw0KPiArwqDCoMKgIHJl
dHVybiBoYXZlX21zZWNjZmcoZW52LCBjc3Jubyk7DQo+ICt9DQo+ICsNCj4gwqBzdGF0aWMgUklT
Q1ZFeGNlcHRpb24gZGVidWcoQ1BVUklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8pDQo+IMKgew0K
PiDCoMKgwqDCoCBpZiAocmlzY3ZfY3B1X2NmZyhlbnYpLT5kZWJ1ZyB8fCByaXNjdl9jcHVfY2Zn
KGVudiktPmV4dF9zZHRyaWcpDQo+IHsNCj4gQEAgLTU3NjIsNiArNTc3MSwyNiBAQCBzdGF0aWMg
UklTQ1ZFeGNlcHRpb24NCj4gd3JpdGVfbXNlY2NmZyhDUFVSSVNDVlN0YXRlICplbnYsIGludCBj
c3JubywNCj4gwqDCoMKgwqAgcmV0dXJuIFJJU0NWX0VYQ1BfTk9ORTsNCj4gwqB9DQo+IMKgDQo+
ICtzdGF0aWMgUklTQ1ZFeGNlcHRpb24gcmVhZF9tc2VjY2ZnaChDUFVSSVNDVlN0YXRlICplbnYs
IGludCBjc3JubywNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdGFyZ2V0X3Vsb25nICp2YWwpDQo+ICt7DQo+
ICvCoMKgwqAgLyoNCj4gK8KgwqDCoMKgICogVGhlIGhpZ2hlciBoYWxmIG9mIG1zZWNjZmcgaGFz
IG9ubHkgUE1NLsKgIFRoZSBzcGVjIHNheXM6DQo+ICvCoMKgwqDCoCAqwqAgIlRoZSBQTU0gZmll
bGQgaXMgcmVhZC1vbmx5IHplcm8gZm9yIFJWMzIiLg0KPiArwqDCoMKgwqAgKiBFcmdvIG1zZWNj
ZmdoIGlzIGFsd2F5cyAwLg0KPiArwqDCoMKgwqAgKi8NCj4gK8KgwqDCoCAqdmFsID0gMDsNCj4g
Kw0KPiArwqDCoMKgIHJldHVybiBSSVNDVl9FWENQX05PTkU7DQo+ICt9DQo+ICsNCj4gK3N0YXRp
YyBSSVNDVkV4Y2VwdGlvbiB3cml0ZV9tc2VjY2ZnaChDUFVSSVNDVlN0YXRlICplbnYsIGludCBj
c3JubywNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB0YXJnZXRfdWxvbmcgdmFsLCB1aW50cHRyX3QgcmEp
DQo+ICt7DQo+ICvCoMKgwqAgLyogU2VlIHJlYWRfbXNlY2NmZ2goKS7CoCAqLw0KPiArwqDCoMKg
IHJldHVybiBSSVNDVl9FWENQX05PTkU7DQo+ICt9DQo+ICsNCj4gwqBzdGF0aWMgUklTQ1ZFeGNl
cHRpb24gcmVhZF9wbXBjZmcoQ1BVUklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8sDQo+IMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIHRhcmdldF91bG9uZyAqdmFsKQ0KPiDCoHsNCj4gQEAgLTY2NjUsNiArNjY5NCw5IEBA
IHJpc2N2X2Nzcl9vcGVyYXRpb25zIGNzcl9vcHNbQ1NSX1RBQkxFX1NJWkVdID0NCj4gew0KPiDC
oMKgwqDCoCAvKiBQaHlzaWNhbCBNZW1vcnkgUHJvdGVjdGlvbiAqLw0KPiDCoMKgwqDCoCBbQ1NS
X01TRUNDRkddwqDCoMKgID0geyAibXNlY2NmZyIswqDCoCBoYXZlX21zZWNjZmcsIHJlYWRfbXNl
Y2NmZywNCj4gd3JpdGVfbXNlY2NmZywNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgLm1pbl9wcml2X3ZlciA9DQo+IFBSSVZfVkVSU0lPTl8xXzEx
XzDCoMKgwqDCoMKgwqDCoMKgwqDCoCB9LA0KPiArwqDCoMKgIFtDU1JfTVNFQ0NGR0hdwqDCoMKg
ID0geyAibXNlY2NmZ2giLCBoYXZlX21zZWNjZmdoLA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmVhZF9tc2VjY2ZnaCwgd3JpdGVfbXNlY2Nm
Z2gsDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCAubWluX3ByaXZfdmVyID0NCj4gUFJJVl9WRVJTSU9OXzFfMTFfMMKgwqDCoMKgwqDCoMKgwqDC
oMKgIH0sDQo+IMKgwqDCoMKgIFtDU1JfUE1QQ0ZHMF3CoMKgwqAgPSB7ICJwbXBjZmcwIizCoMKg
IHBtcCwgcmVhZF9wbXBjZmcswqANCj4gd3JpdGVfcG1wY2ZnwqAgfSwNCj4gwqDCoMKgwqAgW0NT
Ul9QTVBDRkcxXcKgwqDCoCA9IHsgInBtcGNmZzEiLMKgwqAgcG1wLCByZWFkX3BtcGNmZyzCoA0K
PiB3cml0ZV9wbXBjZmfCoCB9LA0KPiDCoMKgwqDCoCBbQ1NSX1BNUENGRzJdwqDCoMKgID0geyAi
cG1wY2ZnMiIswqDCoCBwbXAsIHJlYWRfcG1wY2ZnLMKgDQo+IHdyaXRlX3BtcGNmZ8KgIH0sDQo+
IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zZWNjZmctYml0cy0xLlMNCj4g
Yi90ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zZWNjZmctYml0cy0xLlMNCj4gaW5kZXggZmZhODhm
NWYyZi4uMDFjMjk1NzdlMSAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1t
c2VjY2ZnLWJpdHMtMS5TDQo+ICsrKyBiL3Rlc3RzL3RjZy9yaXNjdjMyL3Rlc3QtbXNlY2NmZy1i
aXRzLTEuUw0KPiBAQCAtMSw1ICsxLDYgQEANCj4gwqAvKg0KPiAtICogVmVyaWZ5IG1zZWNjZmcg
Yml0cyBVU0VFRCwgU1NFRUQsIE1MUEUgYW5kIFdQUkkuDQo+ICsgKiBWZXJpZnkgbXNlY2NmZyBi
aXRzIFVTRUVELCBTU0VFRCwgTUxQRSBhbmQgV1BSSS7CoCBBbHNvIHZlcmlmaWVzDQo+ICsgKiBp
ZiBtc2VjY2ZnaCBleGlzdHMgYW5kIGl0J3MgcmVhZC1vbmx5IHplcm8uDQo+IMKgICoNCj4gwqAg
KiBXaXRoICJydjMyLHU9b2ZmLGg9b2ZmLHM9b2ZmLHprcj1vbix6aWNmaWxwPW9mZiIgd2UgZXhw
ZWN0IG5vDQo+IMKgICogYml0cyBiZWluZyB3cml0dGVuIGluIG1zZWNjZmcuDQo+IEBAIC0xMSw2
ICsxMiw3IEBADQo+IMKgICovDQo+IMKgDQo+IMKgI2RlZmluZSBDU1JfTVNFQ0NGRyAweDc0Nw0K
PiArI2RlZmluZSBDU1JfTVNFQ0NGR0ggMHg3NTcNCj4gwqANCj4gwqAub3B0aW9uIG5vcnZjDQo+
IMKgCS50ZXh0DQo+IEBAIC0zOCw2ICs0MCwxNyBAQCBfc3RhcnQ6DQo+IMKgCWFuZGkJdDMsIHQz
LCA3CS8vIFVTRUVELCBTU0VFRCwgTUxQRSAtPiBiaXRzIDEsIDIsDQo+IDMNCj4gwqAJYm5legl0
MywgX2ZhaWwNCj4gwqANCj4gKwkvKg0KPiArCSAqIG1zZWNjZmdoIHJlYWRzIHRoZSBoaWdoZXIg
aGFsZiBvZiBtc2VjY2ZnLCB3aGljaCBjb250YWlucw0KPiArCSAqIG9ubHkgbXNlY2NmZy5QTU0u
wqAgVGhpcyBiaXQgaXMgcmVhZC1vbmx5IHplcm8gaW4gUlYzMiwNCj4gKwkgKiB0aHVzIG1zZWNj
ZmdoIG11c3QgYmUgYWx3YXlzIHplcm9lZC7CoCBXcml0ZSBhIGZ1bGwgMXMNCj4gKwkgKiBtYXNr
IGluIGl0IGFuZCB2ZXJpZnkuDQo+ICsJICovDQo+ICsJbGkJdDAsIC0xDQo+ICsJY3NydwlDU1Jf
TVNFQ0NGR0gsIHQwDQo+ICsJY3Nycgl0MCwgQ1NSX01TRUNDRkdIDQo+ICsJYm5legl0MCwgX2Zh
aWwNCj4gKw0KPiDCoAlqCV9wYXNzDQo+IMKgDQo+IMKgdHJhcDoNCg==

