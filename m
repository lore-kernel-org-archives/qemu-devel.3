Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A22A606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=RlnFgEOE;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=YBDX20ap
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd7Oz-0003r2-27; Mon, 14 Dec 2026 09:51:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd7Ow-0003q5-IS; Mon, 14 Dec 2026 09:51:42 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd7Ot-0002JY-Vw; Mon, 14 Dec 2026 09:51:42 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDl1Du1984949; Mon, 14 Dec 2026 06:51:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=NqGje1Uiyy79+Z3vs13qmgvwA2+cPrc+aarhtiJHg
 JE=; b=RlnFgEOE/1BVTOUcYFf3gCZnjugzkJVbLLylly6aWkZYXiqYMyu1EnRJ3
 KN1jmEK3FUuS9OPcaAfyod7oXPhk9Ee1IugMgB64Ig4ih6lYBk/9+sRt1Rx19XOJ
 xO5BnrALsR8YVDTTyHljb2WMckFiWfHVSDlibHh7CGCteCbDIvupaaNl2ow1PjqB
 XEqKjKpm9VpwBe/IzB7FHs2FyeZj62DPsqobFqWKtSbcWj0hTVw4n5STBCCSST0n
 MrEuBOe6NJbgLlbawU2/xthTyW+CJjH8Wh0I5u/o7qBcsWlex08bOL25vdp5Ky3p
 0IytTj/2JiqJba+ZFsPj87toWltlA==
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11020103.outbound.protection.outlook.com
 [40.93.198.103])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6p03hpg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 06:51:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EPAB/aOP1iRbuVKe6T+18Y50DozdGBOIMbrR4PftU2c1gD3sfpXARIlbmplsUSyLnuMplIE57Cp77i6Mr2Etnq47cEwtUR2NNixciFcC/taWWgr7c2vEGLbuo0ZyLM6kWd8sUr9gzWp/SA78SQtoxOI0ly+nLoclw4KtIyVrOdNdVDBPH3ILIo5CFUVQ+mPiIRIkrA+G3X+eIZPfD0U+IZKw3GpmIL3J/dlWhsmVSy59EZbPrGY0rfGX9ZAECdTBFWQz97PENiy+eMukpceQNH4BNpuO1VT3IMssBRU490Z4pEgViJvIgEY/V15oSKznblan1kE+76PGUsKzO2bXOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NqGje1Uiyy79+Z3vs13qmgvwA2+cPrc+aarhtiJHgJE=;
 b=dtbteZMZqLFubd4+QCJpAu4SfUrNLEdVzRf+Sev84XS/b/eYBMb89ZOkRWHxD36Uti86ATedcFLl5BlKUi3c4e3RVcIq0i/V4099l1fqXjSEfugNhKSWXfb1AE5y7SBwePeTYVrEKehOATJRCvrdvGDYLcwSixrULeAxPZl1grE7FaZJ5pIDxh+keb4Pm8htLIY7bKOVONEEDq8eUG7cisbRVYJmKedju4RxQKl5CY8dN4ePGGo6UPuzsnMXpklulaAbVEETlaKkxrVQSHR5q1znWXSjJMrVnlYL3++VTzRYV3fnJYiuiocXf1YUmNeFOgXUXHRb/YAClGdSyy+CQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NqGje1Uiyy79+Z3vs13qmgvwA2+cPrc+aarhtiJHgJE=;
 b=YBDX20apAyY7CTMbVJrQ6nLJItm0u5BsGKnQ9TUteX9kgG2hmpy3TgSMIIHE87sPLyYZKYA75hbVNLlDVc3NoGZllaFgZd7Oy44veG4IxypS712iQT88UXjo9u3QskGIUcLRI7Ww9qGFrH4NwifPucWQn5KHxb5UHAk0R1pf3e46gJmRkZ6Jug7J0f7BfrijypwjxQhfz0kJKNXTk0FBjsImtP6tmhthdaE+BxfuszpfDdzaXzEyr2XpXOwq2eFlkN6+IvmbRLFGQNAi4vmaiCAcEoUGp+tm2MWB1iIFlO3sX9pAFJ2LlP1LnsF/+KpZ/43wC5aETal11VFmzk9M+w==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA3PR02MB10927.namprd02.prod.outlook.com (2603:10b6:806:464::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:51:31 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:51:31 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Eric Auger <eric.auger@redhat.com>
CC: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "mbawa@redhat.com" <mbawa@redhat.com>,
 "cohuck@redhat.com" <cohuck@redhat.com>
Subject: Re: [PATCH v11 06/20] target/arm/cpu-features.h: Remove SEBEP and TME
Thread-Topic: [PATCH v11 06/20] target/arm/cpu-features.h: Remove SEBEP and TME
Thread-Index: AQHdg0lUGjLljV/jgE2KHjA8w7/qLrdcrpeA
Date: Mon, 14 Dec 2026 14:51:31 +0000
Message-ID: <475F05A3-23B8-4525-8F77-07ABF3849777@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-7-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-7-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|SA3PR02MB10927:EE_
x-ms-office365-filtering-correlation-id: 9467d9cc-df1a-445d-ec14-08df59f1bde9
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|261009223027099003|38070700021|22082099003|18002099003|261026135527099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021135927099003|261026130827099003|261022115727099003|261028144727099003|261021133027099003|261021123027099003|261022113327099003|261021121427099003|261022075727099003|261021130227099003|10067099003;
x-microsoft-antispam-message-info: 3hW0Clfd75XU2m64+Wsx1oOPddJzkfKq2w6fYJGUvobS4Gq2Ch5ZZWyisZlIi9OkEPhDUGtSPIeuOfBFJORpOhYeCZN9+ZnQ+ijQlzSZUR6zb6MPMryj9MlTvEa10sPMJj94AIbFkrHcZ/xYHAVJUhgrIYIXq16sRSPRfNE3hbfvWOvmfOEomsAKDpeIN4s7n5B5XMMiKotquOKcxh41f5n184EuMY9liA4XeMhYalnTUOUXY2A8U9OihLoEcMDpQ99iBtrBlaH7A4UoIlY9aXuBW4vmVO2HFryw7w/3uXJqBdkPiN4GK+It36oOuW8XZiMy6Z9twkApFDNrWol853AsOkR/dJhafnyXr2p3T7Qq1EggYlLtLp/1Z1KhKmJxMP7h+0eOi29kJ87vvqsyZhEzza2jT7gWnRUso8LjcQfGIyDgNrUhJt+NdPnT9PiMybPssNR1KjovFo7LX2ppla4+gMzARnJY0HhYhlrvM0xfaJyxA8JYBt4uO8UgIc9aNZgHlu75D0bs6IDT/t7qeQaVeor5bqTHMoENoc1lDXxee0IQhVJkICQ1uMjzsma4rP11HPCRzYifoW6B4ULExu7v3y1qCEur5B3obLmknL7RThgW7rB6Gg0CCkQ9oyqZnuFckup4YZFaR2b3OUWPfU1cfWvsTLiWr/CCfcjRECYBfDGzM12L0twCWCSDy1htlVFST30WQHZ2wzLERuxMc8guN1HH5GsaYzB5yB+HZWs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026135527099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021135927099003)(261026130827099003)(261022115727099003)(261028144727099003)(261021133027099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bU1sd01vSDVRNkZwTUZYajcyOHRvdGE1SC9teldZcXk5NWVHejRqQTNKYmxz?=
 =?utf-8?B?cUYvUWRRL21kVERFOFpsckczVDhObUk5UDVuKy81dnc4RTRJVFk0bzlNS3hz?=
 =?utf-8?B?TjhId0tlTmFVL2dMMVp0ZWZTcGc2SDJpRTJYeWM1QXNQRVh1ckp5V1NKWHQz?=
 =?utf-8?B?cy9pYlhVQ3BUc3hQZE8wS0l0M1dQYTBFcUFWa2NnTTV6RHI4UEdkY1RUUk11?=
 =?utf-8?B?OFNwVWRFSHNmYzhwS2hyMXVLQTJGajdwK3lKSy9IaTJPeDkycnYwb2tZeFF3?=
 =?utf-8?B?MXhSekVqU09zTDNXaGlIN3NXTWd2N3ZVWEFHVjYvcm5Za3dRMy9SMkpYc3Vn?=
 =?utf-8?B?V1JMaDlzS3hKNWpDckYwSk9sMFZ3b3Y3OXFMUDBJTXdlQzlvMlREdnRYbXZY?=
 =?utf-8?B?cEJab2R5VnZJcisreERtWnpLQ25ObzBOKzNmTkRHeUdJSVdELzhDRElPbVdM?=
 =?utf-8?B?OVhoeHlNR0RKbnB6U21wQy9YU29LTS9BSWg0NWZ2NG5iTXRVQ0toOUZUQ3Vs?=
 =?utf-8?B?NVl2eGdGNmk5Zkg4UENXRXBmSS9QVytEU0Y1VVJVM2ltOFdLaCt3MkNJSHQr?=
 =?utf-8?B?SzAvVE81T0tDOVJqcS9yZHI5R0lRL1kzVWlzOUROdmJPRkdUaGxGVnJIcE9Z?=
 =?utf-8?B?OEdSSzhVeHpadEZVbFNYLy9UTFl3QmMwUUdrczRmRWd1ZzBsTHRSMjVNV1NL?=
 =?utf-8?B?N1BtVHlYNjFWdThTb1R6c2dZdmEwbm5nYVBlRHc3T2tvSHVPQ2U0a0cvYnE3?=
 =?utf-8?B?bDNXaWFnZGhmSGdJem1jZjg3WWU1S2VGbTJNQjAwRmFqNEw5LzB4QjIrTFVw?=
 =?utf-8?B?OUdmWkVRRUxxWnFQNXo4S215Q0VnVkR3bS92UEo4YUhFYk1URVJJb3FsREhn?=
 =?utf-8?B?OExkalFocS85QSttNGh2Z2EwR2VJb1YzazNWUVdETkRqUmk0NWt3R0RHWlpR?=
 =?utf-8?B?OE80VU5Ybk9ZRG1hNXc5U0IvYmRlMHhLbzhsZkZyTFFzUS9NcFFOVGJnVjh5?=
 =?utf-8?B?VURBQ05TOW9UcElOWS9FU2I4cVRqWnd0clYwdUxBdGY4cFZYQ1hpaTNwUUhs?=
 =?utf-8?B?V0xhTG82K0pDWWp2UXl1endhS1JScmorKzd5UVp6UDN1SitCaTNuZGsrSU11?=
 =?utf-8?B?K1MxeUJ1TGhZWkxpQ21OVU1VZlAvVmRsY1cxTWZDdU1SV2JGZW5NeVMrVWVY?=
 =?utf-8?B?RmRYampjV0lmdmg5ZjBXMGFRQnAyNUtuQjVFNjJ3OVJJMXlFVHJGeUlpNmlZ?=
 =?utf-8?B?WXQ0bkxpb1RLRko0NnRYNWJYTEdCQ3lmY3l4dUxEUVU0amdzWnlLSEFPdU5E?=
 =?utf-8?B?MXdpdHUzc1hkS2JQYlJXcTZiWkZ4RDdPMmVlT3lLWkZMWmtNNGRTODh5ZVU5?=
 =?utf-8?B?NXpLQks5RWZoL1I5Q1JEQ0R0S3NuVStsUXdIYmthVmRvZE9WekpCRTIvb0ti?=
 =?utf-8?B?b212aVBIMWY0OUdQUnhXWVF6ZXExSCtBTUR6bU5JK2xqeXdDR0tQSWZ5c0pU?=
 =?utf-8?B?TWorSkFJUlA0dHh2R3E2NDZNUVVoY01aajVzeVhtdncvenRNMHllY2hLQmhz?=
 =?utf-8?B?VzBqN2loYUJwcXQ4a0szdDkrUjMwek9YZXlJaUZkdTZvWnFOOU0wdG0zaFFD?=
 =?utf-8?B?Q2hELzlIVlFqSzFMOFA4NlhpWmk2WDN2b2lJRXpTNERiSzMzR2VRdHpDNTAr?=
 =?utf-8?B?ZDc4bzZhNDVlV3czSk1lZkxPUm81YmF5c1l4dWloRC9FelhPbml3dzJCVVlY?=
 =?utf-8?B?OERWY3lsV0NoaHptYjJCZDlaSENycldOWnBvdUIyVzJxcCtIZjMzcDBhTmJB?=
 =?utf-8?B?TkV2MWdOQ3pOMm0yRHk0ajRzWnQ3MUJMUU1BQWV1RTh5UzhZVWNkUUxJTks5?=
 =?utf-8?B?Qldmd1hWSXFnamQ3eWVGTEZkVU5MTWpNOHZuOHRqR3hrOFNDWFNFVWRPOUtX?=
 =?utf-8?B?OC9YSEkvZURzWEpxZjYxdEw0VEQrTURmWElyaHlmQ05VTzRDa24xZEsvZ0pD?=
 =?utf-8?B?bEV2b0piV3JKS2dja1FYMndQeXRBMTVkWlJwakREdm1WWWU1THFZcnZ0MXl4?=
 =?utf-8?B?VHBCODVDMk82L01jeU15aVZjcis4TVcyV0JtZUNON1lOUU1ndUQ0aHFqdVBJ?=
 =?utf-8?B?SkN5SGFSRjN5YllkNU95dWNnYkVObUtUdjB6N0dYZnBzeUFzODZqeFlLSFpn?=
 =?utf-8?B?Z1I4aWYwUmRDZFYyUkZXemJCTlpzUnVJZWJwQnFLaHlxU29OcWltQ0ZXa2hi?=
 =?utf-8?B?dEdrSHhvb1VCSTFRTmI1YVdGUWdYSnFyZGQyMnZ1Wmh0Y2FUSTVnR3J0Mmc0?=
 =?utf-8?B?MUFROWZBK1lvYlNHZ1Zha3IxOXVZaS9IekN1Smhzend2c2paeVlhZTFJNXk1?=
 =?utf-8?Q?9jfCD413VZ9Q/tCE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <124EDC9AD93F7A49810AB6E4770E3857@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MsowZajTIVLp9jVunYXPVgGeglBTMrFP87lqnOWLZnW1Rf5WYVkAKYn3Ikj2UEn4YSeVSJVyPsBdZmT85jZbfs2G6rNCt9MTeQ+wWzaI8QAMphVTBTczyHqPgROZeLf5ZWWHW0EEUdbcxelL1UjHKYkQe+/MEObBfwkncVNuP0i2GmTZz4Yh7z+bTJ3FOsHDSFhrPBEtsJjYn13XWxjKz37EgEbDtQSimRdQvnqi3SrJ0VW5kj6UkB1veNjdoemOM09V3GsdINrNvRePEoO3F6gtw530FJmKjP3ZOF9ZdEd1uWcDEHvLdJKuc0WMuRwq3BD2emHqUzaFqWYJ33ayDQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9467d9cc-df1a-445d-ec14-08df59f1bde9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:51:31.8072 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rJ6NYUw0i6vMxnXyQpXtZfhym+jeoQKCUulmd28pH91S7Z7VJL8IanWaK0+Dl5+xMQ3NxI3npDMi9tAFnMe62/3Zm/diu0uYyOnaqI265ms=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB10927
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX17tqKXSkHy7G
 fEOk0wuZy2F/HXHdBFDfPEoNBzKm+yOBi1wa3TASxQCgNl1JSHYR+tAi/WJgQHTIPToRbAgaLj1
 r8UNVumQAfi9StgBWHcbVTU6F6tCaL9lJ9/FIPF3PeaDPocS9Giaj9bN+p4U9rdYNMcb/fImr1s
 ecXcYzgr01LWzu5sCsey3eJsjCtA3kdz/+oDfbBYWeCve5rfVVhkutYxAYxsatFXnNLRQkz8YD8
 bjF7Us0+zGrOKlVER/4FAVnPGVrAb9OYUvnyUE7d8otz/ATNOLUCvzJoc6Aam7t8mXo22JJjXcn
 +4WPgQGW5TcS4g8/0m/UOSD7haf+8gY45EkZWcEqU77MBkEEdx9saq4A0UtP8D77d20IJ3ZzGpX
 kUHeJGoWPxi50/LeODBQ6oHtvAYmuaPQXPbOcpawO78YwG+1Z98j2nMXD7ab8Kqo26yR64q1feE
 lWt+Fqr1MQcVU8JiyrA==
X-Authority-Analysis: v=2.4 cv=UPhIjyfy c=1 sm=1 tr=0 ts=6b200278 cx=c_pps
 a=4nRh7bImp0HScQD0nwvrcQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=ejFI1t9_o7JPy1T91xUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ipvu5k1mY841bO1YSP7uJtr5-61LcCJw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX/eMkQcYZYwt9
 aSByj5zbCYqu6ktv45I+TGOsG5Hvqu9KIzxSFAwdTbWTZb9oJOmgagq6P1Mu4Qudw4jn0ngYaGQ
 7qtnNQe0eJqzZ07PxxdbLkijSBlIXYw=
X-Proofpoint-GUID: ipvu5k1mY841bO1YSP7uJtr5-61LcCJw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MzjigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gRkVBVF9UTUUgKFRyYW5zYWN0
aW9uYWwgTWVtb3J5IEV4dGVuc2lvbikgYW5kIEZFQVRfU0VCRVAgKFN5bmNocm9ub3VzDQo+IEV4
Y2VwdGlvbi1iYXNlZCBFdmVudCBQcm9maWxpbmcpIGFyZSBib3RoIHdpdGhkcmF3IGFyY2hpdGVj
dHVyZSBmZWF0dXJlcy4NCj4gDQo+IFRoZXkgYXJlIG5vdCBwZXJtaXR0ZWQgdG8gYmUgaW5jbHVk
ZWQgaW4gYW55IHZlcnNpb24gb2YgdGhlDQo+IGFyY2hpdGVjdHVyZS4gU28gbGV0J3MgcmVtb3Zl
IHRoZW0uIFRob3NlIGZpZWxkcyBhcmUgbm93IFJFUzAuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBF
cmljIEF1Z2VyIDxlcmljLmF1Z2VyQHJlZGhhdC5jb20+DQpQbGVhc2UgYWxzbyByZW1vdmUgY3B1
Lmg6MTc3NiAjZGVmaW5lIEhDUl9UTUUgKDFVTEwgPDwgMzkpLg0KDQpSZXZpZXdlZC1ieTogS2h1
c2hpdCBTaGFoIDxraHVzaGl0LnNoYWhAbnV0YW5peC5jb20+DQoNClRoYW5rcywNCktodXNoaXQN
Cj4gLS0tDQo+IA0KPiBUaGlzIHdhcyBmb3VuZCBieSBpbnNwZWN0aW5nIHRoZSBkaWZmZXJlbmNl
cyBiZXR3ZWVuIHRoZSBmaWVsZA0KPiBkZXNjcmlwdGlvbnMgaW4gdGFyZ2V0L2FybS9jcHUtZmVh
dHVyZXMuaCB2ZXJzdXMgdGhvc2UgaW4NCj4gZ2VuZXJhdGVkIHRhcmdldC9hcm0vY3B1LWlkcmVn
cy5oLmluYy4NCj4gDQo+IE90aGVyIGRpZmZlcmVuY2VzIGFyZToNCj4gLSBDQ1NJRFJfRUwxOiBj
cHUtZmVhdHVyZXMuaCBkZXNjcmliZXMgYm90aCBsYXlvdXRzLCB3aXRoIGFuZCB3aXRob3V0DQo+
ICBGRUFUX0NDSURYIHdoaWxlIGNwdS1pZHJlZ3MuaC5pbmMgb25seSBkZXNjcmliZXMgdGhlIGxh
eW91dCB3aXRoDQo+ICBGRUFUX0NDSURYLCBpZS4gIHRoZSA2NGIgdmVyc2lvbiBvZiBDQ1NJRFJf
RUwxDQo+IA0KPiAtIG9ubHkgaW4gY3B1LWZlYXR1cmVzLmg6IGRlYnVnIEFBcmNoMzINCj4gIERC
R0RFVklELCBEQkdERVZJRDEsIERCR0RJRFINCj4gDQo+IC0gb25seSBpbiBjcHUtaWRyZWdzLmgu
aW5jOg0KPiAgQ0NTSURSMiwgRENaSUQsIEdNSUQsIE1QSURSLCBJRF9BQTY0REZSMS8yLCAuLi4N
Cj4gDQo+IC0gU29tZSBmaWVsZCBuYW1lcyBkaWZmZXI6IGNhcGl0YWwgbGV0dGVyIGFuZCBhbHNv
IHNwZWNpZmljYWxseSAzDQo+ICBmaWVsZHMgaGF2ZSBkaWZmZXJlbnQgbmFtZXM6DQo+ICAtIElE
X0FBNjRaRlIwKF9FTDEpOiBCRkxPQVQxNiAoY3B1LWZlYXR1cmVzLmgpIHZzIEJGMTYgaW4gY3B1
LWlkcmVncy5oLmluYw0KPiAgLSBNVkZSMShfRUwxKTogTVZFIChNLXByb2ZpbGUgb25seSkgdnMg
U0lNRExTIGluIGNwdS1pZHJlZ3MuaC5pbmMNCj4gIC0gTVZGUjEoX0VMMSk6IEZQMTYgKE0tcHJv
ZmlsZSBvbmx5KSB2cyBTSU1ESFANCj4gIEZvciB0aG9zZSBjcHUtaWRyZWdzLmguaW5jIG5hbWlu
ZyBzZWVtIHRvIGJlIHRoZSBnb29kIG9uZXMgbGlzdGVkIGluDQo+ICAyMDI2LTA5IHNwZWMNCj4g
LS0tDQo+IHRhcmdldC9hcm0vY3B1LWZlYXR1cmVzLmggfCAyIC0tDQo+IHRhcmdldC9hcm0vY3B1
LmggICAgICAgICAgfCA1IC0tLS0tDQo+IDIgZmlsZXMgY2hhbmdlZCwgNyBkZWxldGlvbnMoLSkN
Cj4gDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvYXJtL2NwdS1mZWF0dXJlcy5oIGIvdGFyZ2V0L2Fy
bS9jcHUtZmVhdHVyZXMuaA0KPiBpbmRleCBiMGVkZWMyODM3Li42ZjNjOTcyZDk4IDEwMDY0NA0K
PiAtLS0gYS90YXJnZXQvYXJtL2NwdS1mZWF0dXJlcy5oDQo+ICsrKyBiL3RhcmdldC9hcm0vY3B1
LWZlYXR1cmVzLmgNCj4gQEAgLTIwMCw3ICsyMDAsNiBAQCBGSUVMRChJRF9BQTY0SVNBUjAsIFNI
QTEsIDgsIDQpDQo+IEZJRUxEKElEX0FBNjRJU0FSMCwgU0hBMiwgMTIsIDQpDQo+IEZJRUxEKElE
X0FBNjRJU0FSMCwgQ1JDMzIsIDE2LCA0KQ0KPiBGSUVMRChJRF9BQTY0SVNBUjAsIEFUT01JQywg
MjAsIDQpDQo+IC1GSUVMRChJRF9BQTY0SVNBUjAsIFRNRSwgMjQsIDQpDQo+IEZJRUxEKElEX0FB
NjRJU0FSMCwgUkRNLCAyOCwgNCkNCj4gRklFTEQoSURfQUE2NElTQVIwLCBTSEEzLCAzMiwgNCkN
Cj4gRklFTEQoSURfQUE2NElTQVIwLCBTTTMsIDM2LCA0KQ0KPiBAQCAtMzc0LDcgKzM3Myw2IEBA
IEZJRUxEKElEX0FBNjRERlIwLCBQTVVWRVIsIDgsIDQpDQo+IEZJRUxEKElEX0FBNjRERlIwLCBC
UlBTLCAxMiwgNCkNCj4gRklFTEQoSURfQUE2NERGUjAsIFBNU1MsIDE2LCA0KQ0KPiBGSUVMRChJ
RF9BQTY0REZSMCwgV1JQUywgMjAsIDQpDQo+IC1GSUVMRChJRF9BQTY0REZSMCwgU0VCRVAsIDI0
LCA0KQ0KPiBGSUVMRChJRF9BQTY0REZSMCwgQ1RYX0NNUFMsIDI4LCA0KQ0KPiBGSUVMRChJRF9B
QTY0REZSMCwgUE1TVkVSLCAzMiwgNCkNCj4gRklFTEQoSURfQUE2NERGUjAsIERPVUJMRUxPQ0ss
IDM2LCA0KQ0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L2FybS9jcHUuaCBiL3RhcmdldC9hcm0vY3B1
LmgNCj4gaW5kZXggYjJmMzkzZjUwMS4uOWRjMDlmNTYzNyAxMDA2NDQNCj4gLS0tIGEvdGFyZ2V0
L2FybS9jcHUuaA0KPiArKysgYi90YXJnZXQvYXJtL2NwdS5oDQo+IEBAIC0xNTExLDEwICsxNTEx
LDYgQEAgdm9pZCBwbXVfaW5pdChBUk1DUFUgKmNwdSk7DQo+ICNkZWZpbmUgU0NUTFJfRFNTQlNf
NjQgKDFVTEwgPDwgNDQpIC8qIHY4LjUsIEFBcmNoNjQgb25seSAqLw0KPiAjZGVmaW5lIFNDVExS
X1RXRURFbiAgKDFVTEwgPDwgNDUpICAvKiBGRUFUX1RXRUQgKi8NCj4gI2RlZmluZSBTQ1RMUl9U
V0VERUwgIE1BS0VfNjRfTUFTSyg0NiwgNCkgIC8qIEZFQVRfVFdFRCAqLw0KPiAtI2RlZmluZSBT
Q1RMUl9UTVQwICAgICgxVUxMIDw8IDUwKSAvKiBGRUFUX1RNRSAqLw0KPiAtI2RlZmluZSBTQ1RM
Ul9UTVQgICAgICgxVUxMIDw8IDUxKSAvKiBGRUFUX1RNRSAqLw0KPiAtI2RlZmluZSBTQ1RMUl9U
TUUwICAgICgxVUxMIDw8IDUyKSAvKiBGRUFUX1RNRSAqLw0KPiAtI2RlZmluZSBTQ1RMUl9UTUUg
ICAgICgxVUxMIDw8IDUzKSAvKiBGRUFUX1RNRSAqLw0KPiAjZGVmaW5lIFNDVExSX0VuQVNSICAg
KDFVTEwgPDwgNTQpIC8qIEZFQVRfTFM2NF9WICovDQo+ICNkZWZpbmUgU0NUTFJfRW5BUzAgICAo
MVVMTCA8PCA1NSkgLyogRkVBVF9MUzY0X0FDQ0RBVEEgKi8NCj4gI2RlZmluZSBTQ1RMUl9FbkFM
UyAgICgxVUxMIDw8IDU2KSAvKiBGRUFUX0xTNjQgKi8NCj4gQEAgLTE4MjgsNyArMTgyNCw2IEBA
IHN0YXRpYyBpbmxpbmUgdm9pZCB4cHNyX3dyaXRlKENQVUFSTVN0YXRlICplbnYsIHVpbnQzMl90
IHZhbCwgdWludDMyX3QgbWFzaykNCj4gI2RlZmluZSBTQ1JfRUNWRU4gICAgICAgICAgICAgKDFV
TEwgPDwgMjgpDQo+ICNkZWZpbmUgU0NSX1RXRURFTiAgICAgICAgICAgICgxVUxMIDw8IDI5KQ0K
PiAjZGVmaW5lIFNDUl9UV0VERUwgICAgICAgICAgICBNQUtFXzY0QklUX01BU0soMzAsIDQpDQo+
IC0jZGVmaW5lIFNDUl9UTUUgICAgICAgICAgICAgICAoMVVMTCA8PCAzNCkNCj4gI2RlZmluZSBT
Q1JfQU1WT0ZGRU4gICAgICAgICAgKDFVTEwgPDwgMzUpDQo+ICNkZWZpbmUgU0NSX0VOQVMwICAg
ICAgICAgICAgICgxVUxMIDw8IDM2KQ0KPiAjZGVmaW5lIFNDUl9BREVOICAgICAgICAgICAgICAo
MVVMTCA8PCAzNykNCj4gLS0gDQo+IDIuNTYuMQ0KPiANCg0K

