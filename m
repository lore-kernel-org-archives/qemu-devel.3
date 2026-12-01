Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A280606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PbTJhwQY;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MF5ZGCKN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFmS-0001gV-NZ; Mon, 30 Nov 2026 23:47:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYFmN-0001g5-G7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:47:48 -0500
Received: from esa6.hgst.iphmx.com ([216.71.154.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYFmL-00026D-CR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:47:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796100465; x=1827636465;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=X8QGv8PJUcQ/UzR/r4zg7aVKGKHkGi2YOhh3BvA7T24=;
 b=PbTJhwQY1bdahySrzv0I91BckzDlE1L5cKQxAmWisY1PBr3Kyot4AC+m
 NiscMtaNNODo1ziaKlcZqOGUHTY7YvvsR7Qclc8SYavDjQ9U5T0B6GOQB
 yFqAYEtGVC8lQEnZhlGwOq9Ebby5xFQPo6uZ8ca67tilN2pyhrR3DMe0p
 bT9vm2Hoeh0gwGvx1xiPHZIY+exf64zR1oN1Pjp9WyT91kzkH+beH3Zkd
 icipAH9TlLVGVb0KpFNb7pnGkS2sbBxu147Q2M1i3p1U4BoFHg1etImeQ
 sOIuBYu9hilBtcHHS656hOnfHUpZKKbMZNTtjLpIMd4YEkyePhhpssWlG Q==;
X-CSE-ConnectionGUID: azM48Q6bSk6DHYBaXvb0UQ==
X-CSE-MsgGUID: LqwuIu+7SMWg1GCdj15W6w==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="160549338"
Received: from mail-westus3azon11012029.outbound.protection.outlook.com (HELO
 PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.29])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 12:47:43 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rF5R7g5qHbW0sOaf0w/gjLd2PJRPGm6JysSK2GjluKdL0QOlcVeNnZZFLPXC3tjWu+/6mOdSyNZrdoVizzKM/QVbPXTziwPNwimqjP3cUzjzriroc1bu3LiEpzdZ5N6GfOSQ7EAgATnlovSEPIEUl3WBkNR5O2AyUXDjfR7HrJJZ6q0G/zBi1blFHr+J3bcS46CU1XNlnrBXfKI4TTt/Xw512Ow7++/pYdokmfdI28bzFYfMxh9wLDLNoL+ASevo521oM34D/6l9VN/8K0GNuesqldmDF/BU0EyP2R9xPU8IkV9C9AwFKZtPkRCnEudXCR4HZMgtInp0CjNXyKK1Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8QGv8PJUcQ/UzR/r4zg7aVKGKHkGi2YOhh3BvA7T24=;
 b=rwuOGkcKen7kamkDWzVGYX7CA2Xnrc8Gi5WAHH/rtHE4C5Lk1NG4f58po2I+wciwo25+8Al6kKu0TVaSG+ZtSIZ/mKAEdhQez9soMaztwpWESqw3JY707fIqB/TrqLhUpiGiy6hFrH02rFL+3uvW3ghSlSXdWZ+MXZweY7wHWmxGv5DGFRmkM4d85yIwYEgjJtZl9g0NZPnqlOZw/uygCkPgefKi2y9MlMTPqmaUzZrr5ABY6pt+0eKq72nx8Vvnseyal51boXIUXrEOLWK6poSTT4ZOofiVs7pJZI+oUgggQiBv8Fj0GoacIweISSXkq4Q/PTm8lj35Rj/fKqCu8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X8QGv8PJUcQ/UzR/r4zg7aVKGKHkGi2YOhh3BvA7T24=;
 b=MF5ZGCKNj7UpwbH02qstFsenzE5fZPVE6VwEH5iZ4PNcOEDhPa/JbCLKKvC52fUA5MWoGmdZzKUV6b5TlUjwEiflIHAqA2oOayQZrmbCMsIZSl4YR9Qs3dNAISnsckHGnSY8ZXNSSBPD2tAu43+pBDerrc0aiGwbbboZWabLAxo=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by CH2PR04MB6678.namprd04.prod.outlook.com (2603:10b6:610:a1::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 04:47:41 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 04:47:41 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "alistair23@gmail.com" <alistair23@gmail.com>
CC: "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "dbarboza@ventanamicro.com"
 <dbarboza@ventanamicro.com>
Subject: Re: [PULL 34/61] target/riscv/cpu.c: remove cpu->cfg.vlen
Thread-Topic: [PULL 34/61] target/riscv/cpu.c: remove cpu->cfg.vlen
Thread-Index: AQHdcQw3e0eRplBkwUSNrPndKm+JsrdHvBgA
Date: Tue, 1 Dec 2026 04:47:41 +0000
Message-ID: <8dab9b449fa17b4fb89015a7f0c39dfe1459b746.camel@wdc.com>
References: <20240209105813.3590056-1-alistair.francis@wdc.com>
 <20240209105813.3590056-35-alistair.francis@wdc.com>
 <CAFEAcA8RFU+1DE80+QfaTUS+AYN9R1SPDEGF2EnkJZ_6hK9FOw@mail.gmail.com>
In-Reply-To: <CAFEAcA8RFU+1DE80+QfaTUS+AYN9R1SPDEGF2EnkJZ_6hK9FOw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|CH2PR04MB6678:EE_
x-ms-office365-filtering-correlation-id: 94cebd61-a80c-4497-062c-08df4f663ba9
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: ZEul1lKN4zfzokZAHaYUPy6Ij/OA5KuOED1xI++RnOTXFvCjqj7WRJt/blIaDdqoqsX5noNCnnIzkPPy/h9B4YNGp+OtiJCgiEGofcxCn1f/26XEqlr7r3XlWrRIx/B0ysTVM0/UsfXgGs9LmNBymGzSQkj8vpCbFUvYokVIN/xk/d+G/0X6sh6sVbkO8pn7aXZR3fSrx/qsJO5WsTrRNcwrxCS3lVyadP0Wb+Uh2siGdgxNu0q9l6wag384KVUWUbg8ZAjrtgW4UeFcvlAVIF9DyeQkzAXca7pJDbhfY17h1KloB1N6xDAwZZlAnyNA/Frl/kn6zM7T/i/Sg/jYcCIqorJgKiQkVHUYKefxDB2txire5iLhjAiwGSjRtIDp67sxlmXPMP3F65SORIY+FcOjsrnXxlRbq9KFp+3014qDiQVbLGNz+DxOQt1aA9twDEnpg1A64jbOM2G4IBcLK2a7gzcXZhAc8DQJsDSkwh0iY//j2CaD/ha4c3F6ttgEiwDOUhwrE/PkFer7s0hkxKwKA4L4cBafauMbN7PwclPGdDFxwBptmC1vIS/SHsbbXZrjNc7BdYuLo3CACaa8zf3j0alTybZw9tqLEyQj2lz1jkM+zNvdX2PDuw39moAE1YB/C1b18Fxj04dYUiWKMw6NENzJ4uP7L7MVbb9DiuubNkStJZF6FJJZCqFfwadBkZpqLWyf0wqTWkDUeiqhndkj2C1tMry2VPn7AOHrCfM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UDRzZ3ZORnR6THBwajhYdHJTbWNhOU5KbUlGbjl5VXErT3NQUE1VL0VjdkF4?=
 =?utf-8?B?RFRybUgwd2RlRGhsemFHQnZENHYzd0VwZFNueGNRU3BhMFE2bE5HV0gxaVZZ?=
 =?utf-8?B?ZnQ3cDd4aTM1UGJKdzNaR3d5S0pvbjhVSnB5V0krVGFGMS9KdEllVDFRZTN1?=
 =?utf-8?B?VEJCc3JGaDVOYmlLKzVMUGp0TVBxTE92cXU1TWJoQkc1OHNxUTJzL1FaWGhZ?=
 =?utf-8?B?ZkNScElLcm53QUlxOHkyNk8veWFCMU91bDZIc2FZVkEzaUJxU2hsdFhEN2hs?=
 =?utf-8?B?TGRoRHBDaU5ENHdjVnFXdVVmcElJNHpNZmZ4OHFMYW96V0ZkQTI1VmtDWVow?=
 =?utf-8?B?cXlPZG1IWjRPWisvci9VVjdrVVZSNE0rRVlzNktub1JuVU9iWVNQMUhMOTBm?=
 =?utf-8?B?bk5WT2RZeHJVdVJHVnVkS3RVakFxYVNGdFBrTk1YN1RlZDZkNmtINVh2eFRw?=
 =?utf-8?B?eWNLamNwbDd3ZDdOMjdoY3RpckF3cER3YzNDK2UramNPcW56UDFML254VGVF?=
 =?utf-8?B?WTlZNVpUa1hvZnl2dldzNFhwTk1WQTc5K2hPMmxLbHlYUGZFSU5TR1ZUVlgz?=
 =?utf-8?B?bTAzOXJoaWs2VHVrZUVVc1dINGR6M3FnTFJkNllCRGNVVkdVcGZ3eWZxclVX?=
 =?utf-8?B?KzJocGtXNXVKL0FtakQwN090cGZNejVEU1o3WkdueXJOUk9LbXJpcm5YZmtH?=
 =?utf-8?B?MlJQZHZQWjVFTVNkL3R0eXIwNGtEeXRvN1JxUi9wYmJQMDJ4NWpBUlBkUGo2?=
 =?utf-8?B?WjRFditWbWUvdVNFekdiQUphUkN1MmU5WFVleGxoVW1TOU5yYlZDc1ZIRVcr?=
 =?utf-8?B?NjdaN1kreFZSWUsxa1gxVFNwOVF1czBmbWN2MUI1eWF6NHpvOFFBNVptRDV4?=
 =?utf-8?B?N1JKTEgxRVlJakN4NmRLM3VuOE80SmRFUkdBc2hBVGpWREEycW41MzJzcG9p?=
 =?utf-8?B?UzgzZFdUL0l6WFNGWmZSUVQyVFg2V1pVcWRmWWtVV0psYVdWdDVRNEoxSkta?=
 =?utf-8?B?eHozZXVLenF6VWJVMWpueW1rVDNhcDU0Vi92d2llOGFHRE5ISjcvVmZ3UTZs?=
 =?utf-8?B?bGNhOFlhSUJOQ1pvT1hkZkxGWEorY3ZCaU1ITDcvSDlqcTBmcnY2MDM1eFdF?=
 =?utf-8?B?VGd5WHh5WW5DcnJLN0NxaWFFWFVMRXBUOXpiY09pV0gxTk5JRzdwWHlNTEdh?=
 =?utf-8?B?WTZvaXhwckFGbU9JS0cva24zMTljOHM3THZsUjN3eVBlWW9BQTBCd1JmcHMx?=
 =?utf-8?B?c09oM2FlaU5NMjA5QmdaNFI0QVJsU2IzYjd1TzZOQ2thWUxOOE5lYk1OcHky?=
 =?utf-8?B?SzN0eTAybkJjQmVXQlBXVkJTS0JQT0NTRzJjRlpJSWJGKzFPSW1vZTdBdFd0?=
 =?utf-8?B?SU9DY2VEYzNPdjRkRkQwRFVuamlGNTQxMVVyYnQ0Q3grcnhmcHpkRytFTW5W?=
 =?utf-8?B?a3FtN09YVTFEYmN0UXN4R2lubFZOak45RWpablJGYURQTHg1bGM0UkZiWWg5?=
 =?utf-8?B?SHloZWZ4M010U0JEczBhNWswNHV3aFpHN1cvSGJ6ODNpYTE3a2JBQkFqSkJu?=
 =?utf-8?B?dzJnZ0xjWXg0Y3hNQkhMRFdwcnVMZk1XNExxOEZ6TndUZC9iRlNpVEJJdkEv?=
 =?utf-8?B?WGtZREFGYlNQN3BlMy9zcG12QjFqbCtqbG0ydDduSnNqNnVWNXRWRzJ4enlx?=
 =?utf-8?B?Nk5HWktIdENvREpmY3ZpTytHYU1ycm9Lc2hmSHgxVDBTTE1vSXNLWFRpamMv?=
 =?utf-8?B?eXdiczBTZUduZUhSTjFsWFF2TW15cnNoWmFYdXNkbGp6WlloTkhpeW5VWnU2?=
 =?utf-8?B?dTlqQy9ubVZBZXRjeVpkdExpYTJrN2w5aHAwVjU0N01QY0JjZGt0UW1la1ZY?=
 =?utf-8?B?Z1grclQ5TEhydzlRQlpQWDc4ZEdVNytwWTZVcmhmVm51WmRNbHdlQUlOS1lY?=
 =?utf-8?B?L1pXZlVLVmwreUNxNDFzdFFrZ2lSUWsxRk9lV3EwRS9tYkdDOGxzSHJEblk2?=
 =?utf-8?B?cnFMZWFKRk14b3h6M0hYUEVlT1paRlNyVTJNY2hDWk9CV3J0bDRjUUNoU0V4?=
 =?utf-8?B?S1lnUUtKbS9MQjM5N1BFVWc0eWZPZXRSSTdJVUhjMHJWZ3VTUThHUXVmOHpi?=
 =?utf-8?B?NmE5ai9MSk5XWVZCbjdRWXVaMXk1VVZJK1dEZnR3c0tHS0ZzSi93Q0ZkazVF?=
 =?utf-8?B?OWZGS2FqYXVCN0JQYkNyekFtR3JHK3ZXdzhEblpuMnBHSnZjU3FLMitsbXhN?=
 =?utf-8?B?cGkyWEJPandlYWd2OTJqdHZtSnh1SFZXZ0dHR1NNeURsemNuZDIzbEdtM1hI?=
 =?utf-8?B?YzU4eWd5T1gyWnBYeU1uZnR1VmR2Y3hqMkF1Rkk1NWxVTytOL1ZUM0h2dlk1?=
 =?utf-8?Q?k0hzLjXC/I4esxW8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F0FB6CED4DA8614FA58A358C299A431E@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ET/rU2/mlS9A/GJfWkFr5m540jaKt+7NOo3iVxIyrhGg2iXAO/lQ3M58hK7oeCmYSENA83apx90+APVz6W+2nOu3G9FNTDiXc1DErO30em8ySUkXWTmtPlvrjNVbRmWjMZ/x+WKl61JfGOsW08uLoFqmw6Z5mV0/q+g1InzZLMmCqIlnojunZNnpXKViqSrJqJ5TzKc02v86OiVq5hRAfpbQ8nvSUao53Ea4ELApAIxqW1m2oc9LwfV8HY0PnD8qIjNK+N1a6BjK3Kwyx4DRuR7ZCMXBljBXz8JrkgBcfGgS6X61DiGphFPMOCmTxzaJGy+FSkLt6wCXVdvPZpJYIQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Lb0wtTCmvgL85ZTkrUlfMxA5ZoHnNKiaLdpmcUF99AcWhyEFTOT+OMaUB1nNhUkIJ0EfvklyA573voyYkb1bnNR0QzUfKV38NEpKAqroLGjiJAPC4Lof3wlbXDIK4Y/zGWMsryzRNyIj01K0C88Sp5QVtWukvkzpDRfp9o8TqvlYd58M05tPs83gL7xuCbsXQQrtavJ25lNUN4j+x6VrlqyghA2s9JuHL12LXAC0yxGYGObmf0Fbpc88KJjzr1BiRQazFwPaAo5S9W2F7H5UNS3WTqHqHq5LJ7rqslPAIK+8THD090bbLAx1oGttcTHtMNvyXbDnh1fQ8kGH2ypMFxwz72gEuirn83DEdPC4NheEZQJMow3ce6Z0w2i7Tcs4NiLU4dP0gM9WHimFWjNiEfmbZPHDbQH0u80eXC+Dk6Fihcu0Y1fkpPct/leaCBLEBY6yqwHroYphWZduF4bbcQN/ICOilY+jvfMi6TEa4DFOu7xqdLIusp93wi18bdMSdqZ8+sxlEQeCbuhrX/KOqgTqATAivQR0XRWGES12uT5y0MhUXVgYOZFHBnBgQdn/D6ewQsrAdZv90DUl88VvyDmGaqmF9t6ZSNmgGQ4Y1GBeiHwZUT9Img31zt923UHT
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94cebd61-a80c-4497-062c-08df4f663ba9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 04:47:41.5847 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y5H148d7z4DFrGdDATIdtVCTo++7UchjvqYxHaTBpXJxWG1WBZ3qdYfbdiJGTdtLLKXPqob8ny7V53ZplLSoem78pP+gpfASx+c+Iss/pSc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR04MB6678
Received-SPF: pass client-ip=216.71.154.45;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
 helo=esa6.hgst.iphmx.com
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTExLTEwIGF0IDEyOjA4ICswMDAwLCBQZXRlciBNYXlkZWxsIHdyb3RlOg0K
PiBPbiBGcmksIDkgRmViIDIwMjQgYXQgMTE6MTQsIEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWly
MjNAZ21haWwuY29tPg0KPiB3cm90ZToNCj4gPiANCj4gPiBGcm9tOiBEYW5pZWwgSGVucmlxdWUg
QmFyYm96YSA8ZGJhcmJvemFAdmVudGFuYW1pY3JvLmNvbT4NCj4gPiANCj4gPiBUaGVyZSBpcyBu
byBuZWVkIHRvIGtlZXAgYm90aCAndmxlbicgYW5kICd2bGVuYicuIEFsbCBleGlzdGluZyBjb2Rl
DQo+ID4gdGhhdCByZXF1aXJlcyAndmxlbicgaXMgcmV0cmlldmluZyBpdCB2aWEgJ3ZsZW5iIDw8
IDMnLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBIZW5yaXF1ZSBCYXJib3phIDxk
YmFyYm96YUB2ZW50YW5hbWljcm8uY29tPg0KPiA+IFJldmlld2VkLWJ5OiBSaWNoYXJkIEhlbmRl
cnNvbiA8cmljaGFyZC5oZW5kZXJzb25AbGluYXJvLm9yZz4NCj4gPiBSZXZpZXdlZC1ieTogQWxp
c3RhaXIgRnJhbmNpcyA8YWxpc3RhaXIuZnJhbmNpc0B3ZGMuY29tPg0KPiA+IE1lc3NhZ2UtSUQ6
IDwyMDI0MDEyMjE2MTEwNy4yNjczNy0xNC1kYmFyYm96YUB2ZW50YW5hbWljcm8uY29tPg0KPiA+
IFNpZ25lZC1vZmYtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNv
bT4NCj4gDQo+IEhpOyBJIHdhcyBsb29raW5nIGF0IHRoaXMgY29kZSB3aGlsZSBpbnZlc3RpZ2F0
aW5nIGEgQ292ZXJpdHkNCj4gaXNzdWUgKENJRCAxNDY3NjcyKSBhbmQgbm90aWNlZCBzb21ldGhp
bmcgYSBsaXR0bGUgb2RkOg0KDQpDYW4geW91IGxvb2sgYXQgdGhpcyBEYW5pZWw/DQoNCkFsaXN0
YWlyDQoNCj4gDQo+ID4gQEAgLTE4MTYsMjIgKzE4MTUsMjEgQEAgc3RhdGljIHZvaWQgcHJvcF92
bGVuX3NldChPYmplY3QgKm9iaiwNCj4gPiBWaXNpdG9yICp2LCBjb25zdCBjaGFyICpuYW1lLA0K
PiA+IMKgwqDCoMKgwqDCoMKgwqAgcmV0dXJuOw0KPiA+IMKgwqDCoMKgIH0NCj4gDQo+IFRoaXMg
cHJvcGVydHkgc2V0dGVyIGZvcmJpZHMgdmFsdWVzIHRoYXQgYXJlbid0IGEgcG93ZXIgb2YgMjoN
Cj4gwqDCoMKgIGlmICghaXNfcG93ZXJfb2ZfMih2YWx1ZSkpIHsNCj4gwqDCoMKgwqDCoMKgwqAg
ZXJyb3Jfc2V0ZyhlcnJwLCAiVmVjdG9yIGV4dGVuc2lvbiBWTEVOIG11c3QgYmUgcG93ZXIgb2Yg
MiIpOw0KPiDCoMKgwqDCoMKgwqDCoCByZXR1cm47DQo+IMKgwqDCoCB9DQo+IGFuZCB0aGF0IGlt
cGxpY2l0bHkgaW5jbHVkZXMgcnVsaW5nIG91dCAwLiBCdXQuLi4NCj4gDQo+ID4gLcKgwqDCoCBp
ZiAodmFsdWUgIT0gY3B1LT5jZmcudmxlbiAmJiByaXNjdl9jcHVfaXNfdmVuZG9yKG9iaikpIHsN
Cj4gPiArwqDCoMKgIGlmICh2YWx1ZSAhPSBjcHUtPmNmZy52bGVuYiAmJiByaXNjdl9jcHVfaXNf
dmVuZG9yKG9iaikpIHsNCj4gPiDCoMKgwqDCoMKgwqDCoMKgIGNwdV9zZXRfcHJvcF9lcnIoY3B1
LCBuYW1lLCBlcnJwKTsNCj4gPiDCoMKgwqDCoMKgwqDCoMKgIGVycm9yX2FwcGVuZF9oaW50KGVy
cnAsICJDdXJyZW50ICclcycgdmFsOiAldVxuIiwNCj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgbmFtZSwgY3B1LT5jZmcudmxlbik7DQo+ID4g
K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG5hbWUs
IGNwdS0+Y2ZnLnZsZW5iIDw8IDMpOw0KPiA+IMKgwqDCoMKgwqDCoMKgwqAgcmV0dXJuOw0KPiA+
IMKgwqDCoMKgIH0NCj4gPiANCj4gPiDCoMKgwqDCoCBjcHVfb3B0aW9uX2FkZF91c2VyX3NldHRp
bmcobmFtZSwgdmFsdWUpOw0KPiA+IC3CoMKgwqAgY3B1LT5jZmcudmxlbiA9IHZhbHVlOw0KPiA+
IMKgwqDCoMKgIGNwdS0+Y2ZnLnZsZW5iID0gdmFsdWUgPj4gMzsNCj4gDQo+IC4uLmhlcmUgd2Ug
c2hpZnQgdGhlIHVzZXItcHJvdmlkZWQgdmFsdWUgcmlnaHQgYnkgMyB3aXRob3V0IGNoZWNraW5n
DQo+IHRoYXQgaXQncyBzdGlsbCBub24temVyby4gU28gdGhlIHVzZXIgY2FuIHBhc3MgJzInLCBm
b3IgZXhhbXBsZSwgYW5kDQo+IGdldCBwYXN0IHRoZSB2YWxpZGl0eSBjaGVjayBhbmQgc2V0IGNm
Zy52bGVuYiB0byAwIGFueXdheS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL3RhcmdldC9yaXNjdi90
Y2cvdGNnLWNwdS5jIGIvdGFyZ2V0L3Jpc2N2L3RjZy90Y2ctDQo+ID4gY3B1LmMNCj4gPiBpbmRl
eCBiNTgwYjgzZjlhLi41NjE4NzY5YTAwIDEwMDY0NA0KPiA+IC0tLSBhL3RhcmdldC9yaXNjdi90
Y2cvdGNnLWNwdS5jDQo+ID4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy90Y2ctY3B1LmMNCj4gPiBA
QCAtMjk4LDcgKzI5OCw5IEBAIHN0YXRpYyB2b2lkDQo+ID4gcmlzY3ZfY3B1X3ZhbGlkYXRlX21p
c2FfbXhsKFJJU0NWQ1BVICpjcHUsIEVycm9yICoqZXJycCkNCj4gPiDCoHN0YXRpYyB2b2lkIHJp
c2N2X2NwdV92YWxpZGF0ZV92KENQVVJJU0NWU3RhdGUgKmVudiwNCj4gPiBSSVNDVkNQVUNvbmZp
ZyAqY2ZnLA0KPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBFcnJvciAqKmVycnApDQo+ID4gwqB7DQo+ID4gLcKgwqDC
oCBpZiAoY2ZnLT52bGVuID4gUlZfVkxFTl9NQVggfHwgY2ZnLT52bGVuIDwgMTI4KSB7DQo+ID4g
K8KgwqDCoCB1aW50MzJfdCB2bGVuID0gY2ZnLT52bGVuYiA8PCAzOw0KPiA+ICsNCj4gPiArwqDC
oMKgIGlmICh2bGVuID4gUlZfVkxFTl9NQVggfHwgdmxlbiA8IDEyOCkgew0KPiA+IMKgwqDCoMKg
wqDCoMKgwqAgZXJyb3Jfc2V0ZyhlcnJwLA0KPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgICJWZWN0b3IgZXh0ZW5zaW9uIGltcGxlbWVudGF0aW9uIG9ubHkgc3VwcG9y
dHMNCj4gPiBWTEVOICINCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCAiaW4gdGhlIHJhbmdlIFsxMjgsICVkXSIsIFJWX1ZMRU5fTUFYKTsNCj4gDQo+IEhlcmUgaXQg
bG9va3MgbGlrZSB3ZSB3aWxsIGNhdGNoIHRoZSAwIGxhdGVyLCBidXQgaXQgc2VlbXMNCj4gaW5j
b25zaXN0ZW50DQo+IHRvIGRvIGhhbGYgdGhlIHByb3BlcnR5IHZhbGlkaXR5IGNoZWNrIGluIHRo
ZSBzZXR0ZXIgZnVuY3Rpb24gYW5kDQo+IHRoZW4gaGFsZiBvZiBpdCBsYXRlciBvbiBpbiByZWFs
aXplLiBQbHVzIHRoZSBwcm9wZXJ0eSBhbmQgaXRzIHNldHRlcg0KPiBhcmUgcHJlc2VudCBpbiB0
aGUgYmFzZSBjbGFzcywgYnV0IHdlIG9ubHkgZG8gdGhlIHJlYWxpemUtdGltZQ0KPiB2YWxpZGl0
eQ0KPiBjaGVja3MgZm9yIFRDRy4NCj4gDQo+IChUaGUgQ292ZXJpdHkgaXNzdWUgaXMgaW4gY29k
ZSB0aGF0IGltcGxpY2l0bHkgaXMgcmVseWluZyBvbg0KPiBjZmctPnZsZW5iIGJlaW5nIG5vbi16
ZXJvLCBiZWNhdXNlIGl0IHBhc3NlcyBpdCB0byBjdHpsKCkgdG8gZ2V0DQo+IGEgc2hpZnQgY291
bnQsIHNvIHZsZW5iID09IDAgd291bGQgYmUgVUIuIEknbSBnb2luZyB0byBtYXJrIGl0DQo+IGEg
ZmFsc2UgcG9zaXRpdmUgYmVjYXVzZSB3ZSBkbyBzdGlsbCBzYW5pdGl6ZSB2bGVuYiBpbiB0aGUN
Cj4gVENHIHJlYWxpemUgZnVuY3Rpb24uKQ0KPiANCj4gdGhhbmtzDQo+IC0tIFBNTQ0K

