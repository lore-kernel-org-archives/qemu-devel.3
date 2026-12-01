Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EE0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=J5zh/j2v;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=fDqgb8WT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYG70-0007iw-Sn; Tue, 01 Dec 2026 00:09:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG6w-0007ey-Di; Tue, 01 Dec 2026 00:09:02 -0500
Received: from esa2.hgst.iphmx.com ([68.232.143.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG6u-0002MO-A4; Tue, 01 Dec 2026 00:09:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796101740; x=1827637740;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=kGMdLsiqIEyKnAFXfPg7Z0JoqOxfO1uCAG9lxGlTY3U=;
 b=J5zh/j2vaAi+j6iVY8CKwEEB1ex9ZbrR8YzVB03HHzFERJ0RRxf/K9Tw
 Gcg7PPAnrZ5f9QjlYgIzfhZ/7hdgdGHNrBeShgIDAM5WxudjWolGVf11x
 oI1Ph3RZEx67WEWvavy3nqjEQxdxUpWFWKDmbxMGTMttVM/PXo/0V0c/8
 +RDrV4qlQAi/dO3WqmATOnMl66lg5g1TsQFB/fVaqhg2FIadFw1DbVWEo
 LwnxHnhDq/0TPMr/oGvESXT/MA8ho0EbSl2apSK7idbgIeNUBIRdG1wuY
 zQ6S55sN74L0obY98Mup+ySgKvO8apvswVGiessKcIiZB1VXieJfSEFQ0 Q==;
X-CSE-ConnectionGUID: NDQXkyQMQrWz0SAY8Av40w==
X-CSE-MsgGUID: hkqZjvuFSuyJV+lWNAgdqw==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="163159637"
Received: from mail-eastus2azon11010028.outbound.protection.outlook.com (HELO
 BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.28])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 13:08:56 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QJdhc3CmzMel8D3j0S+05VU4nJCttcYTIp6OHZ59i+YeIyHRBNeOkVQ0pHK1UN51G6NMOH8Yu/j3JdRNrHYI2W+wHPzSEfczIu5Rbx7W4K3KTN+0i5GmayZ5lwaZ0m9oV+8VxfsbGMfbzVWZ22Q9T6QabMhOL7KIizJsdSywisgN7L5Xixgj/6pZBGOgHQ3R+ZsTZts5s7kxrq9/YWCMXZ5C6v8gLSqPVZolMHEU82jhnVexGTOFbq+MHyggRK19+0pviJPE/fDUsuA8RyhglwhSIndQUnfUMBe4eRzvOx58TgRxwYWsx3ZKEtJpwmIJpdbi9E19tqbOwfOC4gRqPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGMdLsiqIEyKnAFXfPg7Z0JoqOxfO1uCAG9lxGlTY3U=;
 b=pnR8vnLxszVxT4M9nT60yg/G6z7FjiudtZCbC1zJMKOwZ8ZXG9AMl+BOgRISBjC5TC/8oHOojTTyjIRzr6ZmcV0+x53hdbHIX/oc1ypc/jXxEJZc0Z8t3VgqEn9uVuQ9ihon0xjl7b134FzSxmwhUomKcq1ml8cd54pRNEgKQxq9yz5G2TYin8z+Na/OS9wuZ2uZ3GWhCuL1ZRq/sRZgvtVSvVxWjf5KA4x5edIaSWzhF6dDpnnShYFigaCjOUM8SkaToibvZ/hWbfjs1LTiDnMAhIt3FJ5fIfUHt/KJ/XeXfjOjK6uhQnSKHQ1wBPBhioOekRbCz2kf8BAzQvhiWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGMdLsiqIEyKnAFXfPg7Z0JoqOxfO1uCAG9lxGlTY3U=;
 b=fDqgb8WTcYJbPjNYdTze4404RHiS88QkhkAKb9UAfjo1U98z/LUgWBlg2N356X4j6v2tJ4c+NFHhJMS6kWUFvw3L4ylvyPVkC49eA52JQpQRMATakIfnt4w6uchCoY02x3iUlXxTnowICprjG1/2gRxBQHe0IUpZLipT009gsLU=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by SA2PR04MB7561.namprd04.prod.outlook.com (2603:10b6:806:14e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 05:08:54 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:08:53 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 04/15] target/riscv: fix hedeleg writable mask
Thread-Topic: [PATCH 04/15] target/riscv: fix hedeleg writable mask
Thread-Index: AQHdfN/Qm0KkkN+zm0qSMnrmpYT2e7dHql0A
Date: Tue, 1 Dec 2026 05:08:53 +0000
Message-ID: <b70cc99986c92caa256ac21594bbc8d3e118097c.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-5-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-5-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|SA2PR04MB7561:EE_
x-ms-office365-filtering-correlation-id: bd83e0c2-c7ac-4b49-ff4a-08df4f69318e
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|3023799007|260925021911599003|260925021311599003|56012099006|261022075727099003|261028144727099003|11063799006|260925022911599003|261102123227099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: vPbxynFAW31Ou4lhQ8R9uOPjdvaaEcSofLy8k/mpaUa2mpDy4k8krj2aGlkoy29pPyw5G4xFHXcMq+f5GjYeK3qIU1JBdo13StjsAdazHcUuODRZ0/ICgHq2zJN9PKh9zAP/nRZKyoGKY9AqQf6H+EbWso9VPAsY3ydn4scYVRE8HbPbq7n6ef4cHkS/0U8p+DJq3w7Wn+aWonFdn6d+kZ+UhmcsmdBTOb5IfLMyhNjXH8XFFqdO5B1hCmMZ3mf4CmlxopGL6XPmWZ4rp5zXyJTx8/TMGlcpLwMxv7VdMSCPOBfC5karSGmZNY/1XH5E5LSIxyMpVtZl1CxrO6sgE11YtG98uIkJbImcYVGyPWk4vA/mLqIzMB6nDpVX34HcnRP9/RiKV7jryqsSNpDNt5U90XRoH7mIEpGyLHeqX7EPyoD5ZkQBY8AUU8VfzTMlfDLlba7+pJYCeJ8AY/316ULHGtYGh+MZTU/p1vollxNJmYqY280KXpj0Bgdqq8y6Wl9lP2WA/wE70jJWeVQiPpv6EyQ8W9PM29hjSXeKpe14JSFQHbBOdKwdvGlEhw4aeHX+10rTDRIa69H2NapSdIlUNgNbcQPBD7CMJmXQrMj2NPXdQZt4besFNq1+C1+2qF7mPuqgCrTCR31qJ+5lb1B3Mwn58rpg5tODx1Ht5TCQst3KgvtrrauYYhO5Wi8JA4SsNoM6psPevzoDEcQjSyHvAOLUX/cv88xrunxhs54=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(3023799007)(260925021911599003)(260925021311599003)(56012099006)(261022075727099003)(261028144727099003)(11063799006)(260925022911599003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VGtXUi8xUG9NeEFnTU5ORU5JNGFKNE0xWFFJZ0xVdytCdmsyYml1b09uY1FO?=
 =?utf-8?B?Z0w3MkF5bGJrUTBVZmo0a2R5M1FCWXBrSkZJYmNLMFNTRkVWOWhUTlRRTDc5?=
 =?utf-8?B?UlE5YnJZNEVmYlVIZzdNaFVJdmhENVpCdFhXSVFuYVA1R0dsMzZWK3JncVFv?=
 =?utf-8?B?dWtYTDA4djN1THZLTUxTSGNQTkQ2T2ZadklMbTEwN3BmeitBRk95Q3dpT2p1?=
 =?utf-8?B?c0tmQzFxSW9jWXlvWnpUMlNkSHRiV25kdmhPbytyY0tBb1dRdnVjdlZoZ1RZ?=
 =?utf-8?B?VlRlQzJSNlh1eGhRS2NUS2gxL0czNEQ0bEhKa0lxMzNQQ29reDhqSlk0S0NU?=
 =?utf-8?B?Tjk5V25TQitLOGVSRFdQZlh4eW5velBNNjBmR0hFMERvSDVVN0pEVyt0YVRa?=
 =?utf-8?B?YzFTWkIxV3ZzVlVVMUhCYUxzZUJaMGVleUVpWVBBcW1CMldVR3preTlMa2Zl?=
 =?utf-8?B?Ry9GWVppeHhXNExyRTJOUm5ZRlBvMFo1RGR4ZGUvanh2eHEvNFluRXNwT0lq?=
 =?utf-8?B?VXIyWmtNZWFLM01lR3pKc2hOUWtENUk1Tm5OZkVocjBQL2Z6bVNoUWlncHdO?=
 =?utf-8?B?aXVvQnpwRFBvUHNmaUltQUlxcDN3dmZHbVZMTXhObUdEVVovZUc1WnFhSkdV?=
 =?utf-8?B?THF0aE5jRFp2TmVUN2VNQ2dGei8vVHhzZk5VdDlPc0NWQTZhbU9mSnp6WmE1?=
 =?utf-8?B?RFRWQ3BadUZPTi96OGNLakNZbGdTWklEQ0gzeDI3UHFxZmdTeCtKUWczbWZM?=
 =?utf-8?B?aUlsN3g1d2xYUmQrUGI3c2NyTDVMYlgrMWtYYkRQMDJoTVFxbU01cWJEbXJx?=
 =?utf-8?B?RWswL3NZVCs0MStKMGdROHFlUUZvMncvTWtzMXhZWEJ2TmpHMGRVeG0xTkk3?=
 =?utf-8?B?KzBHWmxXY3RXeXFubis0SXUvWEhLQzJMdSs3UmxOWWhqTjI0YUQ5cVJyTjlK?=
 =?utf-8?B?OWVJWk9hcld2dDlETGNBMDZXQmlzZ1N3OTlPNHp5RlowY1pyL3ZaSC9lVWxo?=
 =?utf-8?B?R3pTUHlHUnd2TVJnUUw1VVNpTGM3SnJOSytIV0hLdmRzS3FjaGJVRGZPcXZI?=
 =?utf-8?B?WjMyaWRSVkwrZURpNk5CZEtLQnZSNXhLVnhZcU1lMGV2UlRJL3lBSVdza0hI?=
 =?utf-8?B?WEliRmhCOFVIN1Q1Z3hncEhMOG04TTdRcWYxVzY4bE10ZXRnbHhBdGlSMTk0?=
 =?utf-8?B?Y0hNWDNhMllDRWJzU2JsOHRvLy80VVJBTDBOZHFXN3oyWVVGRmdrVm9JT3RD?=
 =?utf-8?B?Q1cyekNJRythdVRnN2NVWlNhYnU2bHZrQmp0ai8wSnl2K3BwOTMrYVFTY0xn?=
 =?utf-8?B?SE16TVhOVnJiY0s5WWFiOHcwejV0dnVRdmROVmdMZzhVVkNwSmYyNW1Ha1N1?=
 =?utf-8?B?L29tYXc0ZkRNU0ZVK3YrMGFOZzRxdEdPK1JVRVliWExmUlpPM1VzQXVCeThG?=
 =?utf-8?B?YnU0MVRjWm5KemtJendna2NOMGt0M2QwbW9tcDFjZ0J6SHg0eUlHNFhucm9X?=
 =?utf-8?B?V1Q5M3J0VFlSVCsvWU1pcXBkZ2VVMmgxNGUxOWZGUEpTTHAydjREQnVxclRl?=
 =?utf-8?B?ekF2N0duemMvWnNlMDhvcDZpVGk2T2FCVU1vSmxPdHVubjVIMmZSWElac3I3?=
 =?utf-8?B?MWdOeHNHZkQzWkJHVVB2NVpDalN4NjZpRDJ0OGRHbU9CMGJpMVI2Vm5XSkJm?=
 =?utf-8?B?aUQ3V2NlSWFiN1dNZGRDWnBnKytzUUFFdS81SzM2K0gzdUpzM0ZIVjJqVzJo?=
 =?utf-8?B?QkdPcW5DalRtQ2JpVCtoVkRpYlQ2TjgwK0VYVWFESXV0RS80bU5uc1RMc0Ix?=
 =?utf-8?B?STZCMkhoWEJUNXB0YnhTcWhNVHB5UWxwN2V2emNjai95M2ZUc2Z0c09DQndy?=
 =?utf-8?B?eTVsY3RnY3MyZVMvNmNNa00xWklWWlJaTUlCSEhVcHBZUm9QUTgyVzkyZWZN?=
 =?utf-8?B?dlJiT3A2dWtVWkV5YXBaTFNaZkxnRVFPRy9jMWlFbXZBb2VWTGMxVFVjOXhO?=
 =?utf-8?B?NWkxVlJqdDY2T2lPZ2JUS3BXeHhLcXA0cVRrOFdhTk1lZGEybGkyL1VTQkhn?=
 =?utf-8?B?RjJKZHIxdWFnbDg2Q0poQ0VVWFF2R0xNbzNQKzdwL3RHL3BxUXJJcEQ4MHEz?=
 =?utf-8?B?Zk5sZXV1RmIxRnJheFpmWjlaU0REYXZ1MWVDQmhiRzJ0U2JLd0tpa1NDdGha?=
 =?utf-8?B?MkxZTU0wdDVlZFdXTERnVDVVVWNubURFUHRQUnBDMmhKNE9VVWpIVGFOSXkr?=
 =?utf-8?B?ZzdES2JIRjB3OWdOMkU3ZHN3S2NhMERaQk80NnhxZ3FPVHhUSXQ4UlZNOEpF?=
 =?utf-8?B?ck93SFNHOFA0YlhScjl3SVpRNGtJUlR2T3BGQ2Jsa1MyVkV2R2RRSDI4RmNS?=
 =?utf-8?Q?6NsK9/1LO6mReUUM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F8BD4205FA613B4992898B21DAB127CC@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: N9Lb0bre17P1+deaTMss7Xc6DRjnZmzQ2nFEW9+Eqhd5cczK+r1WPEpfwavom7qsvYXrqowQEEibwNI1xuKKt9iiBIghQjWnkCU5+M4frqnKrCaB6665K1qTX/Pp37LDAKTD2tcRso5vqBG8Td2KJwn549eCscvC38pBlorWiyqB+2SEvOyl8S+1R1kOWPqpWY1Kf4W7xN1iTfyYRMeG94CCPcQDI93gg2cm10Y73x7NxdzAuVCgQHYsxOb3FUzigjgHaruqP/RI0oqX5T5XvPPuVktMKpVdRZZtPa2LCnic/SYobUlnvAvrcq0Yu8IZg9EFrELeQjmgBvTm9HNAXQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Wt6bMd+M4DTuG0geUWBXX+Wey96xPt2/jUdsIKPwlqmmWYQLRrF4sJiaW6hFA0h482vu9zrXstl478+ApLTSwKrQnJVgk9JM7Jrx1zh1AQJXiY6v8KHtNNjqthI7Qgc2VEAD9AmlWDJRLLitlOg9coEFKTuMAemCYSb/YP9jlwl/GUzIU8IXVnKQEBoR4nd2LuPkPHcDwv1nHLbI+6O3fskAXiMdtCONDN4JwhyCTHN8VStjrYqpEVQrFRULNRFCfXcfRvhcMhQl73fEaHRrL14CrUxeLPZxpEYfB/9AUFo2dLznLoyw8OYr85irdJ62M40aC/TkCV8oCgdO1rFC5YYH9oFdD+77uIRTc5g3jo+VIOf30mr3fGAJRRaLOZOEYbAggH0W7AvxAOWPusu47zN6Q/+69jMDqAYgVDifZpiFqFzus7hU3zCpQ8560TQkdmDdtF/o+i57UXVunrEOq2XLGNy0Iz3Ao9Ld/TpBJjGn6GLgSINzayt3v/ssbdkeSQ33O4jHoAwmUv/RLBc+EAGeI1JZBotSUAwPj7oGmewqW5eMMKxeHFrgz9v4k32DwLpMLhplFs/i62kxyUVECzVtXY47ePpoPDK9xTX4u6iOTMSVdKCruhMiGuEztAfS
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd83e0c2-c7ac-4b49-ff4a-08df4f69318e
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:08:53.1010 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RCH1pIfcCwrz/3T9SOylqMG2hpDkwS0KqFhazOcqdfY/uM3gKKcWY2IZJLk8ivFyx0m7HXIazDSF+d08DAbI5K2SDwGGcI5hTVpUKiTbGLo=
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
YSB3cm90ZToNCj4gQml0IDE5IChoYXJkd2FyZSBlcnJvcikgbXVzdCBiZSB3cml0YWJsZSBpbiBo
ZWRlbGVnLCBpLmUuIGl0IG11c3QgYmUNCj4gZGVsZWdhYmxlLsKgIEFkZCBpdCBERUxFR0FCTEVf
RVhDUFMuDQo+IA0KPiBXaGlsZSB3ZSdyZSBhdCBpdCwgaGVkZWxlZyBiaXQgMCBpcyBvbmx5IHdy
aXRhYmxlIGlmIElBTElHTiA9IDE2LA0KPiBpLmUuDQo+IFJWQyBpcyBlbmFibGVkLsKgIFJlbW92
ZSBiaXQgMCBmcm9tIHRoZSBkZWxlZ2F0aW9uL3dyaXRhYmxlIG1hc2sgaWYNCj4gUlZDDQo+IGlz
IGVuYWJsZWQuDQo+IA0KPiBGaXhlczogYmMwODNhNTFjYWZmICgidGFyZ2V0L3Jpc2N2OiBoYXJk
d2lyZSBiaXRzIGluIGhpZGVsZWcgYW5kDQo+IGhlZGVsZWciKQ0KPiBSZXNvbHZlczogaHR0cHM6
Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy80NTkyDQo+IFNpZ25l
ZC1vZmYtYnk6IERhbmllbCBIZW5yaXF1ZSBCYXJib3phDQo+IDxkYW5pZWwuYmFyYm96YUBvc3Mu
cXVhbGNvbW0uY29tPg0KDQpSZXZpZXdlZC1ieTogQWxpc3RhaXIgRnJhbmNpcyA8YWxpc3RhaXIu
ZnJhbmNpc0B3ZGMuY29tPg0KDQpBbGlzdGFpcg0KDQo+IC0tLQ0KPiDCoHRhcmdldC9yaXNjdi90
Y2cvY3NyLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDExICsrKysrDQo+IMKg
dGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkwqDCoCB8wqAgNSArKysNCj4gwqB0
ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWhlZGVsZWctd3JpdGUuUyB8IDU3DQo+ICsrKysrKysrKysr
KysrKysrKysrKysrKysrDQo+IMKgMyBmaWxlcyBjaGFuZ2VkLCA3MyBpbnNlcnRpb25zKCspDQo+
IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGVkZWxlZy13cml0
ZS5TDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYyBiL3RhcmdldC9y
aXNjdi90Y2cvY3NyLmMNCj4gaW5kZXggYzk0Y2U4ODU5NC4uZTEzMjY5MDM4OSAxMDA2NDQNCj4g
LS0tIGEvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiArKysgYi90YXJnZXQvcmlzY3YvdGNnL2Nz
ci5jDQo+IEBAIC0xODM3LDYgKzE4MzcsNyBAQCBzdGF0aWMgY29uc3QgdWludDY0X3QgYWxsX2lu
dHMgPQ0KPiBNX01PREVfSU5URVJSVVBUUyB8IFNfTU9ERV9JTlRFUlJVUFRTIHwNCj4gwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKDFVTEwgPDwgKFJJ
U0NWX0VYQ1BfTE9BRF9QQUdFX0ZBVUxUKSkgfCBcDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICgxVUxMIDw8IChSSVNDVl9FWENQX1NUT1JFX1BB
R0VfRkFVTFQpKSB8IFwNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgKDFVTEwgPDwgKFJJU0NWX0VYQ1BfU1dfQ0hFQ0spKSB8IFwNCj4gK8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAoMVVMTCA8PCAoUklT
Q1ZfRVhDUF9IV19FUlIpKSB8IFwNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgKDFVTEwgPDwNCj4gKFJJU0NWX0VYQ1BfSU5TVF9HVUVTVF9QQUdF
X0ZBVUxUKSkgfCBcDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgICgxVUxMIDw8DQo+IChSSVNDVl9FWENQX0xPQURfR1VFU1RfQUNDRVNTX0ZBVUxU
KSkgfCBcDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgICgxVUxMIDw8DQo+IChSSVNDVl9FWENQX1ZJUlRfSU5TVFJVQ1RJT05fRkFVTFQpKSB8IFwN
Cj4gQEAgLTQ5NDcsNiArNDk0OCwxNiBAQCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24NCj4gd3JpdGVf
aGVkZWxlZyhDUFVSSVNDVlN0YXRlICplbnYsIGludCBjc3JubywNCj4gwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHRhcmdldF91bG9uZyB2YWwsIHVpbnRwdHJfdCByYSkNCj4gwqB7DQo+IMKgwqDCoMKgIGVudi0+
aGVkZWxlZyA9IHZhbCAmIHZzX2RlbGVnYWJsZV9leGNwczsNCj4gKw0KPiArwqDCoMKgIC8qDQo+
ICvCoMKgwqDCoCAqIGRlbGVnYWJsZV9leGNwcyBpbmNsdWRlcyBiaXQgMCwgd2hpY2ggaXMgd3Jp
dGFibGUgb25seSBpZg0KPiArwqDCoMKgwqAgKiBJQUxJR04gPSAzMiAobm8gUlZDIHByZXNlbnQp
LsKgIEVyZ28gY2xlYXIgYml0IDAgaWYgd2UgaGF2ZQ0KPiArwqDCoMKgwqAgKiBSVkMuDQo+ICvC
oMKgwqDCoCAqLw0KPiArwqDCoMKgIGlmIChyaXNjdl9oYXNfZXh0KGVudiwgUlZDKSkgew0KPiAr
wqDCoMKgwqDCoMKgwqAgZW52LT5oZWRlbGVnICY9IH4xVUxMOw0KPiArwqDCoMKgIH0NCj4gKw0K
PiDCoMKgwqDCoCByZXR1cm4gUklTQ1ZfRVhDUF9OT05FOw0KPiDCoH0NCj4gwqANCj4gZGlmZiAt
LWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBiL3Rlc3RzL3Rj
Zy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBpbmRleCA5NzU0YzJhNTVhLi5lMTc2NTg3
ZDFkIDEwMDY0NA0KPiAtLS0gYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGQN
Cj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxkDQo+IEBAIC0xMzEs
NiArMTMxLDExIEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgwqAgJ2NmbGFncyc6IGNmbGFncyArIFsn
LW1hcmNoPXJ2NjRnY3YnXSwNCj4gwqDCoMKgwqAgJ3FlbXVfYXJncyc6IFsnLWNwdScsICdtYXgs
c21wbXBtdD1mYWxzZSxwbXUtDQo+IG1hc2s9MHhmZmZmZmZmOCxzbWRibHRycD10cnVlLHNzZGJs
dHJwPXRydWUnLCBxZW11X2FyZ3NdLA0KPiDCoMKgIH0sDQo+ICsNCj4gK8KgICd0ZXN0LWhlZGVs
ZWctd3JpdGUuUyc6IHsNCj4gK8KgwqDCoCAnY2ZsYWdzJzogY2ZsYWdzLA0KPiArwqDCoMKgICdx
ZW11X2FyZ3MnOiBbJy1jcHUnLCAnbWF4JywgcWVtdV9hcmdzXSwNCj4gK8KgIH0sDQo+IMKgfQ0K
PiDCoA0KPiDCoGlmICdxZW11LXN5c3RlbS1yaXNjdjY0JyBpbiBlbXVsYXRvcnMNCj4gZGlmZiAt
LWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGVkZWxlZy13cml0ZS5TDQo+IGIvdGVzdHMv
dGNnL3Jpc2N2NjQvdGVzdC1oZWRlbGVnLXdyaXRlLlMNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQN
Cj4gaW5kZXggMDAwMDAwMDAwMC4uOTE5ZGUxZmIzZg0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBi
L3Rlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGVkZWxlZy13cml0ZS5TDQo+IEBAIC0wLDAgKzEsNTcg
QEANCj4gKy8qDQo+ICsgKiBUZXN0IGZvciB3cml0YWJsZSBoZWRlbGVnIGJpdHMuwqAgQmFzZWQg
b24gR2l0bGFiIDQ1OTIgdGVzdGNhc2UsDQo+ICsgKiB3aGljaCBpcyBkZXJpdmVkIGZyb20gcmlz
Y3YtYXJjaC10ZXN0Lg0KPiArICoNCj4gKyAqIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5v
bG9naWVzLCBJbmMuIGFuZC9vciBpdHMNCj4gc3Vic2lkaWFyaWVzLg0KPiArICogU1BEWC1MaWNl
bnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiArDQo+ICsjZGVmaW5l
IEhFREVMRUdfV19NQVNLIDB4Y2IxZmUNCj4gKw0KPiArLm9wdGlvbiBub3J2Yw0KPiArCS50ZXh0
DQo+ICsJLmdsb2JhbCBfc3RhcnQNCj4gKw0KPiArX3N0YXJ0Og0KPiArCWxsYQl0MCwgdHJhcA0K
PiArCWNzcncJbXR2ZWMsIHQwDQo+ICsNCj4gKwkvKg0KPiArCSAqIFdyaXRlIGEgZnVsbCAxIG1h
c2sgb24gaGVkZWxlZywgcmVhZCBpdCBiYWNrLCBzZWUgaWYNCj4gKwkgKiBhbGwgdGhlIGV4cGVj
dGVkIGJpdHMgd2VyZSBzZXQuDQo+ICsJICovDQo+ICsJYWRkaQl0MCwgemVybywgLTENCj4gKwlj
c3J3CWhlZGVsZWcsIHQwDQo+ICsJY3Nycgl0MCwgaGVkZWxlZw0KPiArCWxpCXQxLCBIRURFTEVH
X1dfTUFTSw0KPiArCWJuZQl0MCwgdDEsIF9mYWlsDQo+ICsJbGkJYTAsIDANCj4gKwlqCV9leGl0
DQo+ICsNCj4gK19mYWlsOg0KPiArCWxpCWEwLCAxDQo+ICsJaglfZXhpdA0KPiArDQo+ICt0cmFw
Og0KPiArCSMgQW55IHRyYXAgaXMgYSBmYWlsIGNvZGUgMQ0KPiArCWxpCWEwLCAxDQo+ICsNCj4g
KyMgRXhpdCBjb2RlIGluIGEwDQo+ICtfZXhpdDoNCj4gKwlsbGEJYTEsIHNlbWlhcmdzDQo+ICsJ
bGkJdDAsIDB4MjAwMjYJIyBBRFBfU3RvcHBlZF9BcHBsaWNhdGlvbkV4aXQNCj4gKwlzZAl0MCwg
MChhMSkNCj4gKwlzZAlhMCwgOChhMSkNCj4gKwlsaQlhMCwgMHgyMAkjIFRBUkdFVF9TWVNfRVhJ
VF9FWFRFTkRFRA0KPiArDQo+ICsJIyBTZW1paG9zdGluZyBjYWxsIHNlcXVlbmNlDQo+ICsJLmJh
bGlnbgkxNg0KPiArCXNsbGkJemVybywgemVybywgMHgxZg0KPiArCWVicmVhaw0KPiArCXNyYWkJ
emVybywgemVybywgMHg3DQo+ICsJagkuDQo+ICsNCj4gKwkuZGF0YQ0KPiArCS5iYWxpZ24JMTYN
Cj4gK3NlbWlhcmdzOg0KPiArCS5zcGFjZQkxNg0K

