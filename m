Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1CA606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=eWfwRhPZ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=HMxmTRsP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd79d-00066y-5R; Mon, 14 Dec 2026 09:35:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd79Z-00065L-4l; Mon, 14 Dec 2026 09:35:50 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd79W-0001YX-1n; Mon, 14 Dec 2026 09:35:48 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDl4D11985852; Mon, 14 Dec 2026 06:35:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Idikmu699KckygPigJZohZuh6DqAyNk0k3hxOdJ8t
 us=; b=eWfwRhPZK1TPdv3V94khMxARiif3w2NgE/97kpR4gqE/fZnisvk3NFOsW
 1rZpVFtjCTykh93UGGt5hkm2Gi7phyAQRwF8eyuwdIrxlqkwwtsK6tBml76yy/N6
 aClqdAhniQJ5lpSt9S4RZXrzIFekgFdL7TE0utFXHpmb+VcCk/yHl4epdM98R4vX
 ujfZXF+kSasg9+w4d2U6IqYJMMhn5eSOBesz/KtkjFmOcan9YH76owp275LO8lYN
 tfbj5T5wQQMo7na07aNUJ2RtUeSjv9DreSVZANGCs58kApRJ+GbRhCctqoQM4kx7
 20CKMus6GuS610MK7RakR14fOkaLw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023080.outbound.protection.outlook.com
 [40.107.201.80])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6p03ge9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 06:35:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rAvI4h4tpcDv5T30HSIBaHokIq3A9nEyA9SxnO3Hx+B7NVpI2J8zIs27jrm1kPXdUnmPjdU0Sq268+bZqPUQ20AtHi7ZtI9NkONT9Oe2l/dJHMsyXu2n64EiOPJcwJm4Jt2rYPan5Tx1tCTF9d+zX9Z7GQNwM1u1SzyYoT7U2OeVhbKfBec4vxDSzp39KjxF+M4AwIEqu6gebZsrxwhh9t3s/kiJ9CSq/US3IwkjpS1Ll6/60JoHoLsBiMKv89a92tsVCU6gMfg+vTeQHNEe+gVBI8nS0XVQnl7+gx4TsVP4zOSCdOI+7o+EH6+pO5mtK07kW/2a+AWdjkQZSmjLTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Idikmu699KckygPigJZohZuh6DqAyNk0k3hxOdJ8tus=;
 b=pZvgxLlQxcXHEC1waIAWV5bmfbRpEFqP+w4ciR+cumoR3Qi6A8sEo+SyV82puF1TOUg6ONvYbns5QNuyTYrlgYozY3zq1pk7mPKgknfc1xYdPT3VhChWuWVZRw3D7jghb7ynoZTApnnOteKa3/QHo581/McRaVRSTWzl4njbAHYCGt7EfXh0Fqnaruj1lxwBQm4tcd8IpOC22zoMF/7T9knpDmf5nPkwQ/2G74QK9eikKhn6f2WLWeogPzc45q/9XA6ab3VplUOz7KLOGLx06S1JXA3yl1wJfxQ/cUvYpcluQhXKizFFozkCNmSH785agTzK2qpl0KQhpNX//bCMrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Idikmu699KckygPigJZohZuh6DqAyNk0k3hxOdJ8tus=;
 b=HMxmTRsPHCA946pjXqgAnXOrLQLEQ5XgWBkvjFOk/UGrbQJqRp71NzYH/aVRCoSeRZmp5+E/rUaT5ra3JvIwvbwxO0Cy7PU2abIsLOpG+zmZW0+8Ep7N4PHFUkHzc+QaLi5rO9AVoQIcRVRrf+ONg7wtAyzXN6mtSpXEmiYt399Nt0STWcJO8zVtC79x3xeJufoxdPDgmYwd9yxnLf35h0Cd8Hi9YmeSbySmhHVWzIyLWtGIf5sPU3FGq01RYw5h5CSj/jC5XzYaVX+4cBNIfTPuiIRCXCaYEU/rqSCcQFptEGGeI7p5ocP06xzFnW5WpPUxF/SHfPtq5dcPnFtceg==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6480.namprd02.prod.outlook.com (2603:10b6:5:208::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:35:39 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:35:39 +0000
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
Subject: Re: [PATCH v11 03/20] target/arm/cpu-idregs.h.inc: Generate with
 script
Thread-Topic: [PATCH v11 03/20] target/arm/cpu-idregs.h.inc: Generate with
 script
Thread-Index: AQHdg0lOwEw7VBrb30S9XdY771CNRLdcqicA
Date: Mon, 14 Dec 2026 14:35:38 +0000
Message-ID: <E9862ED4-E933-4EFD-AC82-41E98A2D84C2@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-4-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-4-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|DM6PR02MB6480:EE_
x-ms-office365-filtering-correlation-id: 036c28c7-3401-4616-94c0-08df59ef85fd
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|9063799003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info: 4idpf5yVh86CmqZqfPkaV+lmryCkIN4oF9eXjxXSbC9/5LE6luEnLnmX6AbSZW6TkJhZd6q31AQZShb5M7M3FQxlqwdUla248bED61xokJ4KP9pxcTkktUoNTVQZ8WL7y+gfvpz7I/WDsiFptfyxYylyStGTpG/V1njZx90EAKbEPR3OdgyV1qoRyc8JK+xu4D+5CiCzjCf/t9jpDFMMTUklws4bgPjUkopmiRh9EDcDPpczUPoIhcDBW02VShCt8tynGkan4+m7yRzjeSUlhR9oHwmcT5oo6l2diXmdeLxrYLUt9cVAMpviHtJz0C0nAajpk7R5n7kV2syvFPw8wDFm5QJb8wHBip/kq3/omu28nr1Cy1axLQH7Ew2r5SkX0ipJxgALc9v8855/AzBJNyJ0KcO3pzlrSfiw5UJhL+c7iSbcL7LY6AF8+msfDIDQn9PTkptq2WyheufmakhnXwvMg7NRe1VOrhjPif5Z7oCqSVSzIoW87pCd6Z9LM15tDYs9c0UBT7qtQdwbxTEGiEm0fipi7ktxhE67JLUux6n1r0IeJDAa9ofXvBqlLCTkTw/qRrzwtQSrFo9qKLuci7BAtkKyFgU4HUzwKu/I+6X9hXIaX1GBvMiP8r0xJETg4M77SAZRPvXq1zmYpVxwwNbah6u7AhVjXapzgOWDGg77q11w0zsoF4oeTpfHdFbdJvLT3XcpcyngejzV5h35zj6qfiT68cefnle7y7bVOuk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(9063799003)(6133799003)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?HvnVE37/+nha4DVygdvmhaS+QS6Qtq9DZL6yjA1SdMlNaj7n7uKszUYWQnae?=
 =?us-ascii?Q?P9sHnPf8+hLHROTv+lENcqLIUBXDblbUP/OSxK0+QkYQs6v62h5peg3vGMre?=
 =?us-ascii?Q?TDjTA4lB/vOB2c38XfljEhNC/PW+3cjjv+tDLeitFZYKYLtKm5P8kC1waS8D?=
 =?us-ascii?Q?4Fw/9lHMJvB3WKjzSQvE1/u85TZi20yX5yh/Dv/fRBj+M0S0xs89dtlK3tT0?=
 =?us-ascii?Q?52z5fMvGZJRwpD7dno/VDedY57IDwX+5ApkIFmxtt0AZesNivWjajz+F55cz?=
 =?us-ascii?Q?L04fkfaAZHDShUCjU+2CJOPfmKjxwniP0g6xnoNVNDBBwUeUfZteANprQ7Hn?=
 =?us-ascii?Q?/87jHT+CQKXIBgOBEGPUdTDCrdhOPFzBPe3sbs39ve0C1hsoDkotWne2Cy87?=
 =?us-ascii?Q?Ee/zqDFk7muuFBuoUUqS+TnBIQp85gpgC3LBIdBW3+VJNMTTQTi2QJJ0ktvh?=
 =?us-ascii?Q?SaR1dSsvrMsobTmxLdO+sRQFkXg5nwZjpXqSVjrBuHP5iUr5KrUPXa0zMNPk?=
 =?us-ascii?Q?/WmFgnBSalcnrbjfSBKgAcfndaEMrqFgCe4eR+46MFFLFpuIq9vlMXJY6pT4?=
 =?us-ascii?Q?/1eibfSH4w3GAzjXbDwVUS0KI6SS02IRFJ2B2dbjg0V7IQUdR8+PWoAuRdDJ?=
 =?us-ascii?Q?tGQg7RBIDJSoTJz/xuRlLA4ec67S0A3PUDqVDGg73wntujRFxpkkOCy7atkj?=
 =?us-ascii?Q?kAERiZhBqxG8dJW5S+T3yu1wKR1UbNg7E/npiAMJp/+VhuJY48mP5t6Iml3B?=
 =?us-ascii?Q?txvEAdagh/hFwEJ6PnZlPGul7MYPckI1VNpwyzvHv1J5Fj9YbJ5OrZtTs60y?=
 =?us-ascii?Q?6IXCPNN+te06yAXtdXJohclPnGYrU400cjMZm1Ea04OVAhNjEOhXUfx6TRj/?=
 =?us-ascii?Q?5Cjr+62HA/V5a38bcZkfcTNUF8FMXYhJlqV0JKhBVnBj/wS0gGQPUfwu0idL?=
 =?us-ascii?Q?omHRRLU51w/7zwTSLWFPefh0r6IGJZRMPN+AqhcFYfaff/BLefPb9jM1XnsB?=
 =?us-ascii?Q?Imimskhbav2Aul/QpfOrurSuOKG+E9a0/uUqGcCktzMTvinrzyz5e6yDoe8P?=
 =?us-ascii?Q?7T2sbq5FFbJBNVB01SlS+zybBsYFXipyZtFEsH8A7jVnDSYLhJF8wMOxBSQV?=
 =?us-ascii?Q?aZ/NCcx8c/D3K+alptK5zZFY5qWWYKpKBwrnIAIzpAgyJcT7ufwVGp2enogt?=
 =?us-ascii?Q?OOlz6wrZOvUryUcmRSFF5zJAe7WWXWev4qjGP9eqsZmQ7VjuTeSj2y+JIAL/?=
 =?us-ascii?Q?QMxHtvNq/Q0xxfNDyLq17Zz3diwZiAzz8wLXVPni3RXuGfF90peITAjdvn87?=
 =?us-ascii?Q?RyUfTK3rvD0UC+0iFlijVgMrxMf4IwegKuRzRQ7aXqKP+toBpHkO+CZyaxBn?=
 =?us-ascii?Q?gJ25y8uIl35U0JdNeEaU9MPMF6byqCikWAVPwQstvzCA0v4Hvs6E2wz+caB7?=
 =?us-ascii?Q?PLlA040IFMNT1jwPlPSuARLi1sVX2sp6Jh+A3h9Rbv/MEX3KzwGS3GG86hJ2?=
 =?us-ascii?Q?12FdYWaOP7djt/4JNb9Y2NNnbBu98igPRfLd/b3X+Sl239FDIGs6OP90FXqS?=
 =?us-ascii?Q?fH687hhYu/UYX1labAHB0EvLwnD1ov+RmrxcynC28v7UI2vllL5nHOo9rVSW?=
 =?us-ascii?Q?A0MaDuEJGtKv2Wkif5cQSw4UXRDLedGvj51x8RN8r/GzzaOpOF4mQrpw5Irh?=
 =?us-ascii?Q?K9Duj6W75G1FAdmKmiRnn4MyR7BPXmVRiSi/e4Vulkz6AkNgGl3V+jyPMfNh?=
 =?us-ascii?Q?ZD2Fui5hLTpIb9j9aH4DAMG3tPLn7SE=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <A1460042E2C66349A9868156D178B67F@namprd02.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TXxlWoFAFSwlv9kVb7tblglOzfzXhO85FS+Y2hUf15vGCtHKliVaZPY+DeeVpEqmSdefJpzq/h8dfc2/NhQalvwArSAMnul3NpJZkXnvS/hGdY03XSktgXCN6p4bmwn0ZgLou5MnBQk62GIqmFu/VoDkCGXz4wlR0WtSAXIY8mZFZsyo7CVC0EbSz5QNYqP4WBFPFbzPyvSoBKpxjrEeLQpNcQ5AgzUGuYyNTOlVI/0QU/VIKlkYphQRAUlgypALIgsxUcjSlP1BhZgfgPyUcG2kMCud1O2vVcn9kUlNd7Xw/bbrLVNzLUqUXOkm+6msn3FvbzfQD8g8ymaozZ+Q8Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 036c28c7-3401-4616-94c0-08df59ef85fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:35:38.9806 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B2OP6yA+xCUzArLNfFJRKdm/LSHEzyKrwcDC024GQL1r4oo8tmb5Ry3djiSGfena8aC8VJSEsxBwfYjsGiN1ymEi/6szBD4XojfYcwUzsOE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6480
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4dYQB33gREG+
 wLBXkA3yEWrRhbX9d/BPobFGII/sxRPAi2bF6/C/AJkAeHCHO+7mdaF3P2VTjCc8Znk6f2NbpeF
 jIyvWn6j1kK2hxTpdgSefVZWDYQrl2P80nwMT34PZ+dLe5t4gRUzrLkm6KrdjI/hlBuvzwS9nvI
 umfhwc21gQlL0pl77LKIonwSIL8uyAuzBIb2VWJotrCG8szxtOmW9DaqCfvTXpLBbN8QjvgEN5f
 aoevvFG/cb+rwpdm02cyUQ3OChzV6gcLRrir0DS0iINjrTtghLbWuOP90dOrMIVV7VZhI9srFhM
 XBoni26udBIYtekHn6CFKd78qIuqlTpg5RobiNVUlpl2jD34P659q2sgPjlCqVK03OMgpUSq67S
 KpCDssfUcJ6euhHFW2B3uWmt9x3BFrJXo6XgvuP2qcDeIb2+fFaq8fndBteJA2DUtcG5vcJnJZh
 BQuGtifuRvWAI5lxjSw==
X-Authority-Analysis: v=2.4 cv=UPhIjyfy c=1 sm=1 tr=0 ts=6b1ffebf cx=c_pps
 a=cfv+jupdUrUvkxZLjajzrw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22 a=9IcEGNjZcl0le5Law9oA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: nYtrLaZK0MiQUX-VYJog7D4x1sqNddVp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX45fdZxlsho25
 lfOEuHWDrXcnZjrlNOHtKT06Kze9Xw4EdCdg/t4Sa3u0Z4wFIkyoMc6ZhWOxhmhwhF9bMAnzd/G
 yXqlEoUdYQB5mezRP38QjX9b/wSm//M=
X-Proofpoint-GUID: nYtrLaZK0MiQUX-VYJog7D4x1sqNddVp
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> [...]
> +IDREG_START(ID_AA64AFR0_EL1)
> +IDREG_END(ID_AA64AFR0_EL1)
>=20
^^ 0-31 is IMP-DEF; they will never be writable, but at least
for named CPU models, we should have those fields to verify
we show 0 to the guest.

I can handle this in my series if you like.

> [...]
> +
> +                    # In json, some idregs may have multiple fielsets, d=
epending
> +                    # on some architecture configurations. If this happe=
ns, pick
> +                    # up a single one with the largest msb (known one is=
 CCSIDR
> +                    # which is currently skipped)
Nit: CCSIDR is no longer skipped.

Thanks,
Khushit=

