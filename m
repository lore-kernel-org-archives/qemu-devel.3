Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82949606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=TcvGja0e;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eTlGeHRd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGAf-0000mo-P3; Tue, 01 Dec 2026 00:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYGAd-0000mc-TW; Tue, 01 Dec 2026 00:12:52 -0500
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYGAa-0003Vi-TR; Tue, 01 Dec 2026 00:12:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796101968; x=1827637968;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=IEMIu7HAcooLM/cigMkAf0AdjCARgWO+5PqOyYEd79Y=;
 b=TcvGja0epnKTgnK8plv98pfcTg5iTjIrmRvlhM41Zb6JZeukcLDE4F2a
 q2nCP1wFDsKFamg3s0QvtpHHrObrPcUUki4lTkkH8EGcbNnDe4LDmss3U
 wJjMPbIDWvk4oXFtm9G6djERTlMiFjAKl9ugB3epGAitEbUz6HXZJp055
 rm1OvyWDjZmQrf0UctkocucE3dZDfKRU8fKqwzMHQmJ54cXZVzYFeiBZg
 EhzS+/Gp4MZdTka7h1S9+ta6Ky3yIiMK/OWraCYA/jNRBsejLiC+2Nz/C
 a8wSewuh8X6BaE0L9biSiQ+4iNB6RIJ2hvTYxTQM3j6PfGCj2XUMdYMEJ Q==;
X-CSE-ConnectionGUID: aNHSPSBDQUWwwhUMR+htNQ==
X-CSE-MsgGUID: HWtTnH1pQGaSwp70H32zeg==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="161195518"
Received: from mail-southcentralusazon11012022.outbound.protection.outlook.com
 (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.22])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 13:12:46 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QkFMCZNyTC6LByMhfxMolPBtFMIVy20OEXZR5APGcC3Amt07qEMnBiFO98lTUAP795SKK5b9I0yZm9sSgUVEOeh8fgRLKTf3z3t24CIc8S/j7nbn2S7wSSq7EoYgDOHPnS5a2Vxn2VWz0oYSh0yX93e0L4Yja/ehEbqmx4LEEs4bRH5oV+txEl8FGVBUbdd3mYnpgAKSmnoDpaS5H+Eu/C3Jx6j9qntG6ARre2zAFjCY9rwhpv6fFQdh7G1B9R2NdvRAuQBsNBqU56oYG08t4B07ErEzB4tCeFXuIhkrkz+3Ipqm+rgbQN1xwGqsxRJe8aC5uV8LjJDHh2A8AH1qEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IEMIu7HAcooLM/cigMkAf0AdjCARgWO+5PqOyYEd79Y=;
 b=lZz9tvReF5uMU10sjblE/9IRSap3iBlU2HKEpbJUt/noCE6fsjllmKulYOoer2hUeMGDhPVX/0fnRTufLFrRqvLMcBL4x+LAh3lAoDnFfLSz3YKqIrcfRh8chwsbZhA76wFbV1PUFlq1V43ZYHLQVgtX5T3c+9sZRcweMtUAtvSN1rYXifp1fDBOSeNYtFPhenrAmaEsTRBWeb2ZWfcSHDfpVK3leQD87487yqU066dp6dLnm5UW/aPbMiPismg1hJB9WfVVhWnqmwE/qaeAkXUe52XYdPz8QwQagpCCRG3qf7aIN2Z9tkYt6fOJYQGSWxHkUj4YwgLl/KVcT6G9gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IEMIu7HAcooLM/cigMkAf0AdjCARgWO+5PqOyYEd79Y=;
 b=eTlGeHRdS6X8uQtE1vH0iG+Zzr+I7Lr0Tfxl8cTiUkvwYmDYqPSXvjKlqFlr5XmPTX+nw51LQMX7faNqsvo460duI8wxv6Uy4tip6+Ydzr88mF6rkTtLR6SG9zTnccUI2w6MENmpQYqS2j67F5YFVf3CBU0B04MTMyWlt3cYyBc=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by SA2PR04MB7561.namprd04.prod.outlook.com (2603:10b6:806:14e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 05:12:45 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:12:45 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 06/15] target/riscv: allow hvip.VSTIP writes when
 (m|h)envcfg.STCE is set
Thread-Topic: [PATCH 06/15] target/riscv: allow hvip.VSTIP writes when
 (m|h)envcfg.STCE is set
Thread-Index: AQHdfN/UOUGWoMRyf0eKO2KZxX9pZ7dHq3EA
Date: Tue, 1 Dec 2026 05:12:45 +0000
Message-ID: <d87d5b4b4f0f304802808876b5d5fed2a200567a.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-7-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-7-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|SA2PR04MB7561:EE_
x-ms-office365-filtering-correlation-id: 66e022d2-1383-4573-af27-08df4f69bbd0
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|260925021911599003|260925021311599003|56012099006|261028144727099003|11063799006|260925022911599003|261102123227099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: 6bV/KJ84xTmbe53PkCL5UZeSivW3tX+cneInvTbJ9PXeKmFUHyZ4qVTpyb47lViTlQEc5g9l+qPn3SN+9bY7R8cyDynLHkhqTBAINneKKzGscct95FaYbHhwEow3gHa4WkH9XXYOxfJaM2tsIMneK0LeYqKc41K8zcBRVJbgC6PKY7ghDkqsjo8AkX4yEcI65rqrZ+OgUENaKyrAh9AoeWhEoea0bVgGF6QiQnsNpAZDIC6IqIKAK5TzhALIy4RPZw3J1P3XOb7KBvL3r8Vhsas5fNTNU776qxWyyoUZxOm0TFbxD7PDdLowOmEssHbqQZ1uzb78bOnaIdKPaDflmk6eH0RT9A2qmSKTyBJicr70/MMWNsd8DwJp7WPLsteWGReZr9ZvUsiR+8Y7byoI9n4dDfQVhDRjJmC7J54bixh62c/0zRje/ZlqriAv7XKvM9mGcR3GoEhraphCYdVtP+neGH43iIV/r6mfNhCWJrI096Hwkc3LgH/X9TyoUc3XOjUWJBw2zriwtiKRMc7xjkAmbtlSxvUCgY9zwZOuFNpDSY+JYiN5F00ngv+YnKDmXo2nM3scWnazcMpwgDOoYumY7VgbHGVnpeZDM4z277XDFP7hActseaKGROaZRI7279QIbsAthAfVR4pp3q90WEIsNjOVgfkWIGQyWbY81H7aK6uzkufyErJv5NbqgFWZyhT07tJuZNNbqQqdzozs0rfz1jv93a1ySdqDo6vDsB0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(11063799006)(260925022911599003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SXhEQ2kvUjNoN3dKTlAzVW1KYnJzRFF1WXA2a205ODZXeld5TjNTWU0wVFht?=
 =?utf-8?B?YUQxRG0ySXVDTk8rSFdhTE9vTWU3K3QzY1JxcGZaWHg2N1pneTlUaGFtNGl2?=
 =?utf-8?B?NDhCUHhiRER1eVE0YlJMakZobHVqL2RQeDRudHAvTlIyMytvOVdmamIwK2cy?=
 =?utf-8?B?a1ZOWVZaY0ZIaXhxV0g1OTdJbExVQ2dtVUsxQVJZeXpjMmRqOE9nejZLc1VV?=
 =?utf-8?B?SWNXWUJscnNCczZTWEVveU8vWHRBVFFQQUVsTVlGMkFFMTU3ZXhKbGRCdFAr?=
 =?utf-8?B?Nnl5cTZ5b2VrMkY3eFBJWVBRajMwY3I4Njk4M2dEY0hkdzRoUVBzNEV3Y2dk?=
 =?utf-8?B?V2hScW90OTlzR2k2MWI5KzZKN0lkVnA4SFNnRENJQnowOENTNnI0cjR1RnFK?=
 =?utf-8?B?T05RRzRHYnZnRnRObmpCNi9yeGJZME0rR2dER3l3SkVTVXlhOEJpZW5oMGRP?=
 =?utf-8?B?bXMxeWdpbFIvcWNEeWRxZ1AvRTdzclpvbFpJbHZnelAydldSSTVxNmZyUVpX?=
 =?utf-8?B?WEVpVWVBeVhIWmhrWktFVVZMazFCSExPN3VQTHlSdFJpNTU1eVZDYllPKy9o?=
 =?utf-8?B?Y0Y2V1l3eHNpNUhjTlB3SzBnOVZvWkJjck9zRmFyb1ZJdTBqVElXMno2YXcz?=
 =?utf-8?B?UGlqS2kyc2RrM0g4QUVJWGZZbzFQR2tPcmhkQjhlYmE5MGpKREJQdW1DQ3Bq?=
 =?utf-8?B?dlR0Z1VldTlodHI4T0c5cTVlVGpQVjN2YmFNUzRsaGF5RWkzV01nOXg5VXhW?=
 =?utf-8?B?bzM1YVRWd09OVUZiY3c2aERiMHFqSGx4a3pPNis1cWlzQlczMlRBUVN5ZG9l?=
 =?utf-8?B?a2IyL2lvNWZGNzNFQ3A1dUZPRTRQQjhQeWpQZy8vYVNVZ3ZZRUkveE9QSThq?=
 =?utf-8?B?eFpYcTB5WHNtR2YyQVJyMVpGdllnL3F0MDh6YWJCZ0ZjUXc5cEx4ZlFRMWFj?=
 =?utf-8?B?aHFZM2VQeDFvM2FoMm51bG4rY1UwMFhjcjE3RVJDZVozMmFweUxkOHZLclE2?=
 =?utf-8?B?SDBTMndqSFRHMlFDdmtCWGRtSW9UZzBMRkhWWm1iWWJObnduNjBGMU8wZmFI?=
 =?utf-8?B?aTVuMVVEQU9DU2FVTXlreUx0d3NEVUxQbXptMWpabjZYaGpzMlBVLzc1Qnh0?=
 =?utf-8?B?YWpJL2Jlc21lQjVHZzQ4OFE5aXJwa3gydXpQR2pmbENQNnNieEpzMS9YUkNv?=
 =?utf-8?B?RURabmNzTzlscDNtQi93VXkzV2w5WHhoNEkyQ3VNNmxVcnF5SGJvcXBCUzZU?=
 =?utf-8?B?alpvVEVXaGxKcjMzdnJaZWFMVTNGcVBiR05ZU0RUMzNrd0xnMWx0MUdzQ1RD?=
 =?utf-8?B?TmIvbm40Uy9iczByb3RPaHBhaDByazMvQURMc21xcWZIOEYvNlNnUHplL2Fl?=
 =?utf-8?B?TzNObjd3NVVwN3ZXa044T05ReVFIdVFjU1JFVTRJSTViTTVNb3dmc3pDUkdM?=
 =?utf-8?B?Nkx5YU4yYkxyaytHekVZZDl1Q2xoN0ZFUURKMHdGTzExNjZMSlN4cC8wVUs0?=
 =?utf-8?B?KzY4aXpHT05IbGxmSXU4eWg5cG8rN2w4Zk9aVmlkWlJjYmppTSsrbkhVOG1r?=
 =?utf-8?B?empqSkxmWDlCaWRrOGdtbkRGbWkyT3lITmJpZGg0akk1aUpBWW40azl0Q0NV?=
 =?utf-8?B?YXc1R1Y5b2NGUTRIU2Q2ZmJiV1R5UlFNdnB3cTI1M2theUJMSTNka1pVbGhO?=
 =?utf-8?B?SUUwcWc5RFcrcUsyL1FNaFl2bXlyTXE0WjNqSlhjVGVoeUlXRUw3eXBpRHlM?=
 =?utf-8?B?NGM5eGIrNGRqazA3OWpwQXkzQXNGTVZUM3ordEtYbExyQ0NKUGN2ajdjN011?=
 =?utf-8?B?eVRjdkVQOEpKbUFxQTNHZm12bUJ6cDBNdHYzWXRzSGhhbjg4SjVhNEE5RWRh?=
 =?utf-8?B?NEs5eG1ZOFZwaXdjczdwMThZS3I5bDVWY2lNbnVpbGNVZTh2YTQrREI0cVpW?=
 =?utf-8?B?cFhUOGg1bGxZci9wMmtjaUJVSUs4dmdZdFZrcVcrN2JteVVtK1ZhcENXYUlX?=
 =?utf-8?B?ZVhuUGloT0pQbWtsSzVPczNvRGdIRUo1Y2dmNmI3cFViMnNEZ3huQmdsZmVW?=
 =?utf-8?B?Q3BhMm1HL3JpQTZZbjdNWjc1dC8rZC9tSUovQ2Q5WGdka0g4eDJ2QU5RanhT?=
 =?utf-8?B?dmgwWUIreEhEQytDeTNTMnlLZTNTejJwR3Rhb21URDRiRzd3UnA0TVpLY3Q5?=
 =?utf-8?B?WjhoYUpoU2xqcHJueGx2c3ZITlVNMG56YUFBbEFuRTI2bDNXaEoyeVIyRHR5?=
 =?utf-8?B?VkRKTHBJUnk4VnJRSmZYUFE1a2xOQWZ5eTdwZ0RENnBncWVGM1R1aGU5N2Rw?=
 =?utf-8?B?K2dOT0xKVFkxU003V0pQQUtuQ09nOC8xbEVrd3ZNWXZwcE1tZDZLdDRTa0VR?=
 =?utf-8?Q?QQobRSsSqLl3Bpcc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E40D29D7B8880B4BA639CB9A31CBF006@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cHJlki0crDEfv6z8WdQ6KshweK3+8xp7VdXwtnPf6s0S30Lps00LYF8K1kzKuFUrJxbPZLMNSe0JEm9K1oiQU3nq3O6myIdkL9DU3u32hke5+KpbG9QvmX5u/6EvqENgknWKXqx3PbOKUfnu1tMIQbUfpXs+RAGZC6rEPJ7aPdDXuMErjkHApKEa5yIcqsm3XYASnYfToVwGZEQwM+1013zSSmL5+jIERPlpN5lA78fC1z0EyT9x6FIgx3kQzA1m/LWSn+0CzcYa/cXKMQGMiG/OxuikxENmIS0NNIbeLfrAz97FO2ElIpQbeC/T3xWfdnZQIsyTHX658WL9phGhZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: GL5NEw29ZR0zVGNjHcHPCqnJQwpe6rADDQVeu2+wHloKvwSOXnA39unHW7Qa1zbrH1rF0MhtczWnIrrD0DMZEczqT/SrerqxH3ZsqRiuCrI/6PlOEBTlrec/XrOSDzMupVWrSXZbOExHf6Wi54/mU2tXHk5l1JMBPTJ5tyB+VUAzWjCj2pFS/moxPAHLxbrZnqGL2cPjIMuJuAIUZRDGOIaNbMvKYtX2+/uJ1yBohIhj2aqCG4LK0cdfcxOeaaqSm8OYXE40Y31B50wfkz4ditGlXXr1dBUY/dRJqyp545HFpZhfDQAh6IC8ehYLTmaKwePPi807waT+pSRl2PTGwt6UXV4hrDUi3L9Vr4M7y504zTapd4mGMcB4jjImYDhM0v2CkLHzZCR5SUKKm0lUT06sM+gQjZd6l7EqsvBOEcuYmxFtq5ppHbMVDDVHQyKlWXDyy/NtJKRcZENNzM2nx82INFe4IQ8MpVcrcUIraZ0MED/CBkx1/j+MFSUYEKDGZ3Q/eACEPCqQIXLx2hr6yFfy+IG4nUgQahpSSv2HE5YZekAhRmI7k2MDYzXCAPJsKdPx7gSv1RqGM9+v9fhyIJlmfWSEwECEmZ/eKOx3x/SydfoffoHGqcJrqff/drWU
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66e022d2-1383-4573-af27-08df4f69bbd0
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:12:45.1056 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: arBmOwTz6TtGurGLVv+j08fWtj8MYfWRnbN1kYDoBnrb4hhiuy1qZsZRD4hw4alvwEkHDUQU0CxyvvFx2G5CuFUEIdn5EKa2v3QzAUb1Pu0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR04MB7561
Received-SPF: pass client-ip=216.71.153.144;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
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

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gUHJpdiBzcGVjIHNheXMgaW4gdGhlIGh2aXAgc2VjdGlvbjogIkJpdHMgVlNF
SVAsIFZTVElQLCBhbmQgVlNTSVAgb2YNCj4gaHZpcCBhcmUgd3JpdGFibGUuIi7CoCBUaGVyZSdz
IG5vIHJlc2VydmF0aW9uIGFib3V0IGh2aXAuVlNUSVAgYmVpbmcNCj4gd3JpdGFibGUsIGkuZS4g
dGhpcyBzaG91bGQgYmUgdGhlIGNhc2UgYXQgYWxsIHRpbWVzLg0KPiANCj4gVGhlIGlzc3VlIGxp
ZXMgaW4gcm13X21pcDY0KCkuwqAgVGhlIGZ1bmN0aW9uLCB1c2VkIGJ5IG11bHRpcGxlIENTUnMs
DQo+IGlzDQo+IGZpbHRlcmluZyBvdXQgVlNUSVAgYmFzZWQgb24gdGhlIFNUQ0UgYml0cyBiZWlu
ZyBzZXQuDQo+IA0KPiBNYWtlIGFuIGV4Y2VwdGlvbiBmb3IgaHZpcC5WU1RJUC4NCj4gDQo+IEZp
eGVzOiAzY2IyZWRhZTc0MDEgKCJ0YXJnZXQvcmlzY3Y6IEZpeCBWU1RJUCBiaXQgaW4gc3N0Yw0K
PiBleHRlbnNpb24uIikNCj4gUmVzb2x2ZXM6IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2pl
Y3QvcWVtdS8tL3dvcmtfaXRlbXMvNDU5Mw0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgSGVucmlx
dWUgQmFyYm96YQ0KPiA8ZGFuaWVsLmJhcmJvemFAb3NzLnF1YWxjb21tLmNvbT4NCg0KUmV2aWV3
ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNvbT4NCg0KQWxp
c3RhaXINCg0KPiAtLS0NCj4gwqB0YXJnZXQvcmlzY3YvdGNnL2Nzci5jwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCB8wqAgOCArKystDQo+IMKgdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21l
c29uLmJ1aWxkIHzCoCA1ICsrKw0KPiDCoHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaHZpcC12c3Rp
cC5TwqAgfCA2NQ0KPiArKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+IMKgMyBmaWxlcyBj
aGFuZ2VkLCA3NiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiDCoGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWh2aXAtdnN0aXAuUw0KPiANCj4gZGlmZiAt
LWdpdCBhL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5jDQo+
IGluZGV4IDY5ODkzOTNiYWMuLmE3MTVmNDhlMDEgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNj
di90Y2cvY3NyLmMNCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBAQCAtNDA0MSw4
ICs0MDQxLDEyIEBAIHN0YXRpYyBSSVNDVkV4Y2VwdGlvbiBybXdfbWlwNjQoQ1BVUklTQ1ZTdGF0
ZQ0KPiAqZW52LCBpbnQgY3Nybm8sDQo+IMKgwqDCoMKgwqDCoMKgwqAgLyogU1RJUCBpcyBub3Qg
d3JpdGFibGUgd2hlbiBtZW52Y2ZnLlNUQ0UgaXMgZW5hYmxlZC4gKi8NCj4gwqDCoMKgwqDCoMKg
wqDCoCBtYXNrID0gbWFzayAmIH5NSVBfU1RJUDsNCj4gwqANCj4gLcKgwqDCoMKgwqDCoMKgIC8q
IFZTVElQIGlzIG5vdCB3cml0YWJsZSB3aGVuIGJvdGggW21oXWVudmNmZy5TVENFIGFyZQ0KPiBl
bmFibGVkLiAqLw0KPiAtwqDCoMKgwqDCoMKgwqAgaWYgKGdldF9maWVsZChlbnYtPmhlbnZjZmcs
IEhFTlZDRkdfU1RDRSkpIHsNCj4gK8KgwqDCoMKgwqDCoMKgIC8qDQo+ICvCoMKgwqDCoMKgwqDC
oMKgICogVlNUSVAgaXMgbm90IHdyaXRhYmxlIHdoZW4gYm90aCBbbWhdZW52Y2ZnLlNUQ0UgYXJl
DQo+IGVuYWJsZWQuDQo+ICvCoMKgwqDCoMKgwqDCoMKgICogTm90ZTogVlNUSVAgaXMgd3JpdGFi
bGUgdmlhIENTUl9IVklQIGF0IGFsbCB0aW1lcy4NCj4gK8KgwqDCoMKgwqDCoMKgwqAgKi8NCj4g
K8KgwqDCoMKgwqDCoMKgIGlmIChjc3JubyAhPSBDU1JfSFZJUA0KPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCAmJiBnZXRfZmllbGQoZW52LT5oZW52Y2ZnLCBIRU5WQ0ZHX1NUQ0UpKSB7DQo+IMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtYXNrID0gbWFzayAmIH5NSVBfVlNUSVA7DQo+IMKgwqDC
oMKgwqDCoMKgwqAgfQ0KPiDCoMKgwqDCoCB9DQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlz
Y3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGQNCj4gYi90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVz
b24uYnVpbGQNCj4gaW5kZXggOTY4NDYyODAxNC4uODdhMjYzODllZSAxMDA2NDQNCj4gLS0tIGEv
dGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkDQo+ICsrKyBiL3Rlc3RzL3RjZy9y
aXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBAQCAtMTQxLDYgKzE0MSwxMSBAQCB0ZXN0cyAr
PSB7DQo+IMKgwqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MsDQo+IMKgwqDCoMKgICdxZW11X2FyZ3Mn
OiBbJy1jcHUnLCAnbWF4JywgcWVtdV9hcmdzXSwNCj4gwqDCoCB9LA0KPiArDQo+ICvCoCAndGVz
dC1odmlwLXZzdGlwLlMnOiB7DQo+ICvCoMKgwqAgJ2NmbGFncyc6IGNmbGFncywNCj4gK8KgwqDC
oCAncWVtdV9hcmdzJzogWyctY3B1JywgJ21heCcsIHFlbXVfYXJnc10sDQo+ICvCoCB9LA0KPiDC
oH0NCj4gwqANCj4gwqBpZiAncWVtdS1zeXN0ZW0tcmlzY3Y2NCcgaW4gZW11bGF0b3JzDQo+IGRp
ZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWh2aXAtdnN0aXAuUw0KPiBiL3Rlc3Rz
L3RjZy9yaXNjdjY0L3Rlc3QtaHZpcC12c3RpcC5TDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+
IGluZGV4IDAwMDAwMDAwMDAuLmY4OWUzZTMyYjUNCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi90
ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWh2aXAtdnN0aXAuUw0KPiBAQCAtMCwwICsxLDY1IEBADQo+
ICsvKg0KPiArICogVGVzdCBpZiBodmlwLlZTVElQIGlzIHdyaXRhYmxlIHdpdGggbWVudmNmZy5T
VENFIGFuZA0KPiArICogaGVudmNmZy5TVENFIHNldC7CoCBTZWUgR2l0bGFiIDQ1OTMgZm9yIG1v
cmUgaW5mby4NCj4gKyAqDQo+ICsgKiBDb3B5cmlnaHQgKGMpIFF1YWxjb21tIFRlY2hub2xvZ2ll
cywgSW5jLiBhbmQvb3IgaXRzDQo+IHN1YnNpZGlhcmllcy4NCj4gKyAqIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyOiBHUEwtMi4wLW9yLWxhdGVyDQo+ICsgKi8NCj4gKw0KPiArLm9wdGlvbiBub3J2
Yw0KPiArCS50ZXh0DQo+ICsJLmdsb2JhbCBfc3RhcnQNCj4gKw0KPiArX3N0YXJ0Og0KPiArCWxs
YQl0MCwgdHJhcA0KPiArCWNzcncJbXR2ZWMsIHQwDQo+ICsNCj4gKwkvKiBFbmFibGUgbWVudmNm
Zy5TVENFIGFuZCBoZW52Y2ZnLlNUQ0UgKGJpdCA2MykuwqAgKi8NCj4gKwlsaQl0MCwgMQ0KPiAr
CXNsbGkJdDAsIHQwLCA2Mw0KPiArCWNzcnMJbWVudmNmZywgdDANCj4gKwljc3JzCWhlbnZjZmcs
IHQwDQo+ICsNCj4gKwkvKg0KPiArCSAqIHdyaXRlIGh2aXAuVlNUSVAsIHJlYWQgaHZpcCBhZ2Fp
biBhbmQgdmVyaWZ5IHRoYXQNCj4gKwkgKiBWU1RJUCB3YXMgaW5kZWVkIHdyaXR0ZW4uDQo+ICsJ
ICovDQo+ICsJY3Nycgl0MCwgaHZpcA0KPiArCWxpCXQxLCAxDQo+ICsJc2xsaQl0MSwgdDEsIDYg
IyBiaXQgNjogVlNUSVANCj4gKwlvcgl0MCwgdDAsIHQxDQo+ICsJY3NydwlodmlwLCB0MA0KPiAr
DQo+ICsJY3Nycgl0MSwgaHZpcA0KPiArCWJuZQl0MCwgdDEsIF9mYWlsDQo+ICsNCj4gKwlsaQlh
MCwgMA0KPiArCWoJX2V4aXQNCj4gKw0KPiArX2ZhaWw6DQo+ICsJbGkJYTAsIDENCj4gKwlqCV9l
eGl0DQo+ICsNCj4gK3RyYXA6DQo+ICsJIyBBbnkgdHJhcCBpcyBhIGZhaWwgY29kZSAxDQo+ICsJ
bGkJYTAsIDENCj4gKw0KPiArIyBFeGl0IGNvZGUgaW4gYTANCj4gK19leGl0Og0KPiArCWxsYQlh
MSwgc2VtaWFyZ3MNCj4gKwlsaQl0MCwgMHgyMDAyNgkjIEFEUF9TdG9wcGVkX0FwcGxpY2F0aW9u
RXhpdA0KPiArCXNkCXQwLCAwKGExKQ0KPiArCXNkCWEwLCA4KGExKQ0KPiArCWxpCWEwLCAweDIw
CSMgVEFSR0VUX1NZU19FWElUX0VYVEVOREVEDQo+ICsNCj4gKwkjIFNlbWlob3N0aW5nIGNhbGwg
c2VxdWVuY2UNCj4gKwkuYmFsaWduCTE2DQo+ICsJc2xsaQl6ZXJvLCB6ZXJvLCAweDFmDQo+ICsJ
ZWJyZWFrDQo+ICsJc3JhaQl6ZXJvLCB6ZXJvLCAweDcNCj4gKwlqCS4NCj4gKw0KPiArCS5kYXRh
DQo+ICsJLmJhbGlnbgkxNg0KPiArc2VtaWFyZ3M6DQo+ICsJLnNwYWNlCTE2DQo=

