Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36E2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=xuOIrton;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=R87sKyUZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQBX-0006YH-5n; Tue, 15 Dec 2026 05:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQBQ-0006TO-3J; Tue, 15 Dec 2026 05:55:00 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQBN-0001tq-1o; Tue, 15 Dec 2026 05:54:59 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3HG8t504524; Tue, 15 Dec 2026 02:54:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=nvZNII8mqzaUlflJqLvRgP5YvkWCmG28xu1hrbRRl
 eA=; b=xuOIrtonYVRg0F5TvlNJfyIe9Z2YHumqy8PTTR3UpMooqYv5EHzPL6zqN
 yjaVmJEGXVTebEihJd9KbBPVqyfiybg5eKK79j4Ryr9NO1Nq74fXmPqEHFHsz92G
 9KgLxit41nvO98IGOHCCVQUhO4m7lfvtP8tpLeeIlopYuufF9/fXsvoQoBQACmey
 49b6SsP829QmLnRk75OL+UxfmzfqyBsp88Hn/fIldb1bAwQAO+o0WGzVV/QK5Z/w
 ySE7L/aoEJZhGkT1iQ26Y9jmIDkxsCRXcsJDl4EbNQ/UlOFLlmYnTLOGmnMur7h3
 g873HsOftRZOnKwz2gjhf9yNyjPkg==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11023099.outbound.protection.outlook.com
 [40.93.196.99])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh3fv67n5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 02:54:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YbxhsgDujTtnv79inTb7NIRGZpcxAQB0/lJnFrXAep3SKXSfKDtah2TRcgUvmvVW7NZMs3D5M3NchigD/O/JCyuMDrxGPKU8dRjHc8AJYZzcrikzLvj/vcTw/QvEoFr3Ys4liZxxzEFbrD73xNaNGe+JTefZHi7dAe5agVgMjTHCzvjTkWWcGgylYCchSrLu2jWfcf3kf0yv8HU/dBKPzOQKBOiy4qYvxleAjuIaT7d0iwp08FTkVO20VwhLzvQ81GfOwr2me5wGY/uGhTkz1ZON2rkdZdTL+0QaHESysoCPTOeKd5vmovKg7+KVK2b1r4IaX1RKMEEUlYZPz9toZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nvZNII8mqzaUlflJqLvRgP5YvkWCmG28xu1hrbRRleA=;
 b=WHGiodEZWFyhbMP35MeesbHwBpjheWRwGgkDSHbwCclCAw8xZaKEZAMkdtzLDCKZS2j8aouf8JGUxNp6P7Flp9mxS6I27adzVRrmgBrdvsNvsqtbsxYaSp6SqXrkReKyimsltyv70/WC2MhSMwuosOiyjI/gn7YX/WS0xsGV5K1vA2aVee0sVjefe0eyURIITt187bpobfMdLweptczplSJ7iT36Crh8yCwNYozGfs5t8SAh0GIC2vpLGjlHEIV3Y69JynG92JXtj/9dNR9K/XU/UaUvgjb+fAQULnLP7KGaM0eA67fZ65eOdqIasWhaGzTIkBXTuF8WWhDau6w6bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nvZNII8mqzaUlflJqLvRgP5YvkWCmG28xu1hrbRRleA=;
 b=R87sKyUZJ28KORfcPVVYw7QvW5mQE7Ji95prcdobjhJkddMMzyQrToNDGlFceQd7w0dMO4Jh3ctCIWnXTcxRySPTwrzrWYYEFKOXK+EXM8vbAu5VXy/QuBv2QW2ch9MKPhqrZ5cJdHyHbiTYECVycD2toSSkOlzZdftFklAQ1sThMZvGHs/QGMjlVOxIDCWJHFDan5ruOAIxhM0Aoq+b30bltQ7sQ3xzsuRZ73IFG5yOOwo66hdmFs2UpfSTBEFHZ8R/xS511lSqM4RdRmZcrGzFO80qBVnuRR1Dzmpmejq6bSdoc6tfKC8BtbUh/6OPtqiPI1ENw4cz7hRBXZmP6A==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by BL1PR02MB861867.namprd02.prod.outlook.com (2603:10b6:208:242::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 10:54:48 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:54:48 +0000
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
Subject: Re: [PATCH v11 07/20] target/arm/cpu_idregs: Generate tables for
 Arm64 ID registers and fields
Thread-Topic: [PATCH v11 07/20] target/arm/cpu_idregs: Generate tables for
 Arm64 ID registers and fields
Thread-Index: AQHdg0lU/u8U+/POik2JOIhxDwF30Ldd/sWA
Date: Tue, 15 Dec 2026 10:54:48 +0000
Message-ID: <EBB32633-376D-4F09-8CE3-959FDCDF0956@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-8-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-8-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|BL1PR02MB861867:EE_
x-ms-office365-filtering-correlation-id: 77082a95-768a-4758-e0cc-08df5a99d670
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|4143699003|261009223027099003|3023799007|38070700021|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: fyYBdGDN9UyQoXaLmq3gDpHcDy9qZa69UtUYDAXdF7GKmNWw2EoVjQe2bkjnkuj28tMMp8cWs3ds9GhvFLb5YTWt3GkRyvv96KopCnbAr1Sh/OHsyi5CbebYeJdWFb4CdME26vNjwIvBiR9yn+nDfjz46UlbXa4dSG8lYI2Ytr5QqpXSbrDBFLOL2AspDmMCBZ4RMoaLiIQ/oM57vQg0hBWP3YjqDqW1n4JdXFtfPjFqp6nTrhkeHX9eTTba//OZ3EOEa+thdyyvqb9ZcKRKH+OuTY4wkunhmdeZAIhxI5/l9JoHbL8PQrjiFeQ1UYxMcMx/XwxiEqkrdetWoekE2DyPiKuzuUQnh3Vi747qcs1H9sbA8de/QN2bTPf9FAkH8QQAzReTduzK5GDCJgtIi/RsCYulfMkg5k4xFvKj4wEMYG+fLvzdQ5bwdAtvVS5DMZ2K/txQONKuGGhoergAisjbfedRc/u8QVuRNMPUnpNY/pyWY6anvpXxZw4w85pEkMuckwWnYpAtgbs0jHHiRRO70rOncWIRJyxewH2eqcADwjA6oloDYJNxKE8uDummlHKgSvvEC8uwfcEZW+7fxz1zhxcBTSI3+8uLsSGedUf9MF9mi5jWrmDlvfqJm5F9ba6qMYREfx3tmR9m+/ezfo8VjuaZ4wyz64sKRe2Bb8BPtaqhmpeQyTDukLndBFQNm2rZUfPLYZNOHZmFPr7h+/plN2KUDy8GTc7GHxOLrb8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RjlaN04vdzZlMDFNVVNsNDhoUG84TXE4aVhQSzNVU2REZzRoM3hJbTlmajNT?=
 =?utf-8?B?OHJIYmpYVVJ0RUZrbjkxU0dWUDlxV29VL0ZmQ1Fxd1BmM3hVYkFRV3liZFVj?=
 =?utf-8?B?c3FoT1J6aGEwWGExbkoyRzBFOHp1SkMrVGxVNjV2eVZDZmRIY1VWcmRJM2c1?=
 =?utf-8?B?czQxRTJsNyt5YWczUWpORnhnQ0k5RWtDeDdTRFJObkRWZVRmSTBFeTF3NHIv?=
 =?utf-8?B?dnp3UEgyczdBUGtOTGdnMWRUWmlCejhnWHE3M1J5MmhvMGNodUQzOEE4THVo?=
 =?utf-8?B?RlhJVXQ1Z1lmbEhKYTVReFpaVXJITG1JZWcwTGkyT1pHc3VDRjNtSkhaNUt0?=
 =?utf-8?B?b2c2OENMUlByV3NMQ3FjSDJ6REVBcnZ5RlRyQmNiNFBTcWhwMCtESUlBcW9G?=
 =?utf-8?B?OEpaRndKdUg2RDllNmQvNXdYdXpadTNZVDF0TkVMSzh1eFhKQlNBZkVsQVVa?=
 =?utf-8?B?dzJXN2JpWVlPRWVibDVaL2N5K3Q5M1VsUXhSZWR2ejQ3YWdMSjRXQnRlTUxR?=
 =?utf-8?B?VmthcXludllFVzVIN1BQbkx1WUtwN3RORG9ZdTVtVUJkcWJmcytGQVVqRkMr?=
 =?utf-8?B?dVJiVkRFYlZIa0VWVG0wUnlYcmVCbXRZRlA4SVpIdTlxT3lGU0FyNWowRWxU?=
 =?utf-8?B?V3FzUWM3UTdGN2YvZmx6Mmk2czNVS2wyQk9rdkdzbGlpY2NmTGtEem5vaEE2?=
 =?utf-8?B?NHl3R0txc1FCRTV4N2FmdTFDSnl2NjJtU25sN1F2UTNRNTNZQ0wyaUY5SmV5?=
 =?utf-8?B?UXYzcTd0U0JOdDFQMnNRNFFKYUt0TFhJemp3L2JZK2pLOTJ2S2ZYcG9RQUxU?=
 =?utf-8?B?Q2lIaWtDb3JhTXFoWExDdXdKUVlHaXVnVVNhQWdZM1g4clUrMUNKeGNzampi?=
 =?utf-8?B?a1dJYmhScW15VmR5U0R5aC9MU1J6YjhzaTZnT0d3SkllTVdHZklyaGMvRFpQ?=
 =?utf-8?B?R0xRR3k3Z0JxdVFVeEZPSkFXWUlJUlUzWjlhUHZManc0UklKUlZGTGFGaVhy?=
 =?utf-8?B?Mk14dHc4TXc1dFEvWjQzcnVzQVczK1AvNXJxdlFCYlgxcFJuOWlDNGlYRnNS?=
 =?utf-8?B?N2xFNEFQa1VnMWNyc0N3ajFhak5mc1R3bVg1UXY5MlNTVm9zdmhBUHJWQnF4?=
 =?utf-8?B?bXVOelFacUpER2R5V1V6NFdybUVhOVBoeFR3MFVyd2IvbzdBMXNwYkRQUmpi?=
 =?utf-8?B?NEhUa1Y5WjJQN3BFaXVMMER2VGd5ZU9rNms3RXlNTDMxL2V0SGZhM3Z1WFU1?=
 =?utf-8?B?UGYvS0Y0M3NYTE01RFlYUzdUUXhMNFEycWZOT0NreUhNVUt1THNyOG9TZWRq?=
 =?utf-8?B?eDd4blAwUytuNjI2dWpDSXdvazVVQ0FxZTJ4ditLTmtTQlZKVy9WaUwzOXkz?=
 =?utf-8?B?ZlRhQW5YZjUxelFsSWJQSnFFcjNXT3dKbEJHRzQ5ZXBYcWhCWGhmWHMwZkM5?=
 =?utf-8?B?MS9EK1lTRDJxRkZGTGU2eHdXQnhrb3k0c1RueVpjckZNUXB4M2ZURTJUTHNk?=
 =?utf-8?B?YzR6NGlQMUNQS1FjbDhpTk1ic0hteUYvZWkvYnYxaTZDNHcwQTkrbDB6SHBW?=
 =?utf-8?B?cFNrYnFoKzlpcElnSTRYaCt1eWVUVnZFM0dMQjBINU8xUWYwR04rNHgzVTNs?=
 =?utf-8?B?eW93T0VIZkRJemN6dWdCckRlSVNBZkswSmRWMHVmYnVsRTFodExjeXJwRXh5?=
 =?utf-8?B?MkcyT3VRVHpITFc4MExidm42NDFqNytZVE43c042RVo5RGRuUDlKT2lDQ2V0?=
 =?utf-8?B?Yjg0ZndhV1ZOQWp2MDg4Z3JlRmhGRG84a21wczMrYm5iZGtYdVVPL2lMYlov?=
 =?utf-8?B?QmJLaXNibndkMEtwekpmNUZWOXhYb2hVQzdBNWVxQ3l2bjJrcVFzVDdObTdS?=
 =?utf-8?B?TENVYVpmMkJvSE51US9ISVliV1FreXhnWHE5dlM4aXFnRUhFNnFPUUp4N0My?=
 =?utf-8?B?RVdWVVZ5b1R4UWptSEZqM0NWZWp6U0VUcFVKdERXejZ2b2tkM0ZSWjNQd3ps?=
 =?utf-8?B?OWlCNWxTSk9mRzhMTE5xOFVqUnpZbFpoeFZVTkxpWWFZeVgwQnhoUTJoaWV6?=
 =?utf-8?B?US9KNmc0RHBvTDFnRDUxclR3bUVQa0N5WmxuWVZIOFdZcWp6MEhTcU5HdEhu?=
 =?utf-8?B?a01ubVNNQkhMTXNNYzJtWFk2aW1pMzZQM1JTRld1MHNnQldpUlpxeG5kZUx0?=
 =?utf-8?B?ajRJeldjbEdWZW1KaXRlSC9VTTRpRmZkcW1IRXkvYkU4NDQxZ3VmL1I5Nitu?=
 =?utf-8?B?RXpQaStyckllNDh2bXRFZUtubkVUMkNyN3VpY1FZWVA1UXlmL2xyUHkrc3lI?=
 =?utf-8?B?cEdjVmtudUI3SDFTYnVoQlhXU1o4eTNZZEw1b2ZlTllWck9ObUI0cS9uOXkr?=
 =?utf-8?Q?WTLhKqa//QM7lW0g=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F976100CE505484C9461AB0B42426123@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NUXX96OyqYwYK1u8U8PEKYnipW119NnB25D06p+oAbTlqaJx2f31vT+CnID0wq9YfgrAmHJtNn4lJgmpyV6clGGyHLKJ2ivYne5FYbMWkju/TUPmOeWLig3P2o4x4byNc8M8hPAEVjIW9rqtHu7sbbCR8HV/0GTWzS548n+5ogPpTbPT2DidAtbikLKYLnguZ0PZVL7oKO3Vif9A/8IIhNkj0ImrVoQKgobIK3udzqGWvp+QM2wqvzxTQ4WuyEwdDFFLltg7oX1o1Lru/jw7UxNuZkwwl208DlBQVW3dks5nvGY+aDn7k2kqlI3b5ak3OzDFT0RQkM5zx/TDmk8qCQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77082a95-768a-4758-e0cc-08df5a99d670
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:54:48.4076 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WMWEPAWkt6ih3FQjE5/tAiTQxWJvVAMFiWp7m9COZuJvHHzwZn0a1rNsowyVT4L4q4UTa4/y25wOUedu+Mo6pg7Ow24aB6JyRG+maHkFa04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR02MB861867
X-Proofpoint-ORIG-GUID: HZncP7gljL6rokKCe3HD-JNJEAil894V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX5dY0eLocRvZj
 hSmbm/u6iirn9cXrbbO4MZwrHEztEX/1Y8kcnUQ4dh6ol1zzbuQhwNEBpUJd1IXZzH4oOu8GttG
 vDlsjf02jsBUTYShekahcLTXAfD9C7mdN9RB/XEOY41mEkN/sbgKTlOg0jIYREJXCkGx19ApsxG
 2PLxEa3vNYAdZAGgHyRqkIWCoOGnC6aNv7sxgLllja7cRUFuS64aQJiZj7RA0XIrlghgI680Al2
 pNMjIg2rT7l73ABP4iwvyHZ8yLorFPh8iOqBYbHsKY1KnFlGB27XDsAuQlW7rSx4aEjTs10Eq35
 DH9/HDe4EEvuhF/9MCF7ypn57hZWIPrW8+Twzvsjsk7VTn7NFTd0AEbgw8lu2hJ8BP5bA9mc6Sz
 bnPBOLyuoU4ChwTutWAVepDBliX6l8JRen5jQ6xMTbN8fWDYa5IctNL2h6QVcb1Iuvou4jNz0ZI
 RaSYLXwuUXXiG1Ykfrg==
X-Authority-Analysis: v=2.4 cv=IL6XmQvG c=1 sm=1 tr=0 ts=6b211c7b cx=c_pps
 a=iMozJJ0ZMpdRlXWW5uynUA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=ej7JGTg_SEHw5oJ7-NsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX1u+77auLoXfE
 E4bMlSs3oibC0RBXT1rmQNPQkhS2q0W3s3KERviEGQmxhuc3S1OMz/lOG4Yz7KC+ePOBsx75rID
 nEo3814lGYRzrd5asn+tRJAHL7DAv3k=
X-Proofpoint-GUID: HZncP7gljL6rokKCe3HD-JNJEAil894V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+IE9uIDMgRGVjIDIwMjYsIGF0IDEwOjM44oCvUE0sIEVyaWMgQXVnZXIgPGVyaWMuYXVnZXJA
cmVkaGF0LmNvbT4gd3JvdGU6DQo+IA0KPiAhLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLXwNCj4gIENBVVRJT046IEV4dGVy
bmFsIEVtYWlsDQo+IA0KPiB8LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSENCj4gDQo+IEZyb206IFNoYWp1IEFicmFoYW0g
PHNoYWp1LmFicmFoYW1AbnV0YW5peC5jb20+DQo+IA0KPiBJbmNsdWRlIGNwdS1pZHJlZ3MuaC5p
bmMgbXVsdGlwbGUgdGltZXMgd2l0aCBkaWZmZXJlbnQgZGVmaW5pdGlvbnMgZm9yIHRoZQ0KPiBY
LW1hY3Jvcy4gVGhpcyB3aWxsIGdlbmVyYXRlIHRhYmxlcyBmb3IgYWxsIEFybTY0IElEIHJlZ2lz
dGVycyBhbmQgdGhlaXINCj4gZmllbGRzLiBBZGRpdGlvbmFsbHksIGluaXRpYWxpemUgdGhlIHRh
YmxlcyB3aXRoIGFsbCBhcmNoaXRlY3R1cmFsbHkgZGVmaW5lZA0KPiB2YWx1ZXMuIFRoZXNlIHRh
YmxlcyB3aWxsIGJlIGNvbnN1bWVkIGJ5IHRoZSBwcm9wZXJ0eSBsYXllciBpbiBmdXR1cmUNCj4g
cGF0Y2hlcy4NCj4gDQo+IENvLWF1dGhvcmVkLWJ5OiBLaHVzaGl0IFNoYWggPGtodXNoaXQuc2hh
aEBudXRhbml4LmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogS2h1c2hpdCBTaGFoIDxraHVzaGl0LnNo
YWhAbnV0YW5peC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IFNoYWp1IEFicmFoYW0gPHNoYWp1LmFi
cmFoYW1AbnV0YW5peC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IEVyaWMgQXVnZXIgPGVyaWMuYXVn
ZXJAcmVkaGF0LmNvbT4NCj4gDQo+IC0tLQ0KPiANCj4gdjkgLT4gdjEwDQo+IC0gZml4IHRhYnMN
Cj4gLSBpbml0aWFsaXplIHdyaXRhYmxlX21hc2sNCj4gLSBVc2UgVmFsdWVSYW5nZSBpbnN0ZWFk
IG9mIFZhbHVlDQo+IA0KPiB2NyAtPiB2OA0KPiBBZGFwdGF0aW9uIGFmdGVyIHJlbW92YWwgb2Yg
c3RydWN0IEFybUlkUmVnQXJjaFZhbA0KPiANCj4gdjUgLT4gdjYNCj4gLSByZXN0b3JlZCBzdXBw
b3J0IG9mIGVudW0gdmFsdWVzDQo+IC0tLQ0KPiB0YXJnZXQvYXJtL2NwdS1pZHJlZ3MuYyB8IDkz
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+IHRhcmdldC9hcm0v
bWVzb24uYnVpbGQgIHwgIDEgKw0KPiAyIGZpbGVzIGNoYW5nZWQsIDk0IGluc2VydGlvbnMoKykN
Cj4gY3JlYXRlIG1vZGUgMTAwNjQ0IHRhcmdldC9hcm0vY3B1LWlkcmVncy5jDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvdGFyZ2V0L2FybS9jcHUtaWRyZWdzLmMgYi90YXJnZXQvYXJtL2NwdS1pZHJlZ3Mu
Yw0KPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0KPiBpbmRleCAwMDAwMDAwMDAwLi4xMjJlZjljODJk
DQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIvdGFyZ2V0L2FybS9jcHUtaWRyZWdzLmMNCj4gQEAg
LTAsMCArMSw5MyBAQA0KPiArLyoNCj4gKyAqICAgQVJNIElEIHJlZ2lzdGVyIGZpZWxkIHRhYmxl
Lg0KPiArICoNCj4gKyAqICAgQnVpbGRzIHRoZSBwZXItaWQtcmVnaXN0ZXIgZmllbGQgZGVzY3Jp
cHRvciBhcnJheXMgYW5kIHRoZSBnbG9iYWwNCj4gKyAqICAgYXJtX2lkcmVnc1tdIHRhYmxlLm4N
Ck5pdDogYXJtNjRfaWRfcmVncw0KPiANCj4gKyAqDQo+ICsgKiAgU1BEWC1MaWNlbnNlLUlkZW50
aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiArI2luY2x1ZGUgInFlbXUvb3NkZXAu
aCINCj4gKyNpbmNsdWRlICJxZW11L2Vycm9yLXJlcG9ydC5oIg0KPiArI2luY2x1ZGUgInFhcGkv
ZXJyb3IuaOKAnQ0KTml0OiB1bnVzZWQgaGVhZGVycw0KDQpUaGFua3MsDQpLaHVzaGl0DQo+ICsj
aW5jbHVkZSAiY3B1LmgiDQo+ICsjaW5jbHVkZSAiY3B1LWlkcmVncy5oIg0KPiArDQo+ICsvKg0K
PiArICogR2VuZXJhdGUgYW4gYXJyYXkgb2YgYXJjaGl0ZWN0dXJhbGx5IGRlZmluZWQgdmFsdWUg
cmFuZ2VzIGZvciBlYWNoIGZpZWxkDQo+ICsgKiB0aGF0IGhhcyBlbnVtIC8gVmFsdWVSYW5nZSBj
b25zdHJhaW50cy4NCj4gKyAqLw0KPiArDQo+ICsjZGVmaW5lIElEUkVHX0FSQ0hfVkFMVUVfUkFO
R0UoX2xvLCBfaGkpIHsgLmxvID0gKF9sbyksIC5oaSA9IChfaGkpIH0NCj4gKw0KPiArI2RlZmlu
ZSBJRFJFR19TVEFSVChyZWcpDQo+ICsjZGVmaW5lIElEUkVHX0VORChyZWcpDQo+ICsjZGVmaW5l
IElEUkVHX0ZJRUxEKHJlZywgZmllbGQsIHNoaWZ0LCBsZW5ndGgpDQo+ICsjZGVmaW5lIElEUkVH
X0ZJRUxEX0VOVU0ocmVnLCBmaWVsZCwgc2hpZnQsIGxlbmd0aCwgLi4uKSBcDQo+ICsgICAgc3Rh
dGljIGNvbnN0IEFSTTY0U3lzUmVnQXJjaFZhbHVlUmFuZ2UgcmVnIyNfIyNmaWVsZCMjX2FyY2hf
dmFsdWVfcmFuZ2VzW10gPSB7IFwNCj4gKyAgICAgICAgX19WQV9BUkdTX18gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwNCj4gKyAg
ICB9Ow0KPiArDQo+ICsjaW5jbHVkZSAiY3B1LWlkcmVncy5oLmluYyINCj4gKw0KPiArI3VuZGVm
IElEUkVHX1NUQVJUDQo+ICsjdW5kZWYgSURSRUdfRU5EDQo+ICsjdW5kZWYgSURSRUdfRklFTEQN
Cj4gKyN1bmRlZiBJRFJFR19GSUVMRF9FTlVNDQo+ICsjdW5kZWYgSURSRUdfQVJDSF9WQUxVRV9S
QU5HRQ0KPiArDQo+ICsvKiBnZW5lcmF0ZSBhbiBhcnJheSBvZiBwZXItcmVnaXN0ZXIgQXJtSWRS
ZWdGaWVsZFtdIGRlc2NyaXB0b3JzICovDQo+ICsNCj4gKyNkZWZpbmUgSURSRUdfU1RBUlQocmVn
KSBcDQo+ICsgICAgc3RhdGljIEFSTTY0U3lzUmVnRmllbGQgcmVnIyNfZmllbGRzW10gPSB7DQo+
ICsNCj4gKyNkZWZpbmUgSURSRUdfRU5EKHJlZykgXA0KPiArICAgIH07DQo+ICsNCj4gKyNkZWZp
bmUgSURSRUdfQVJDSF9WQUxVRV9SQU5HRShfbG8sIF9oaSkNCj4gKw0KPiArI2RlZmluZSBJRFJF
R19GSUVMRF9FTlVNKHJlZywgZmllbGQsIF9zaGlmdCwgX2xlbmd0aCwgLi4uKSAgICAgICAgICAg
XA0KPiArICAgIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAubmFtZSA9ICNmaWVsZCwgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAuaW5kZXgg
PSByZWcjI19JRFgsICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0K
PiArICAgICAgICAuc2hpZnQgPSAoX3NoaWZ0KSwgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAubGVuZ3RoID0gKF9sZW5ndGgpLCAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAuYXJjaF92YWx1
ZV9yYW5nZXMgPSByZWcjI18jI2ZpZWxkIyNfYXJjaF92YWx1ZV9yYW5nZXMsICAgICAgXA0KPiAr
ICAgICAgICAuYXJjaF92YWx1ZV9yYW5nZXNfY291bnQgPSAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgXA0KPiArICAgICAgICAgICAgQVJSQVlfU0laRShyZWcjI18jI2ZpZWxkIyNf
YXJjaF92YWx1ZV9yYW5nZXMpLCAgICAgICAgICAgXA0KPiArICAgIH0sDQo+ICsNCj4gKyNkZWZp
bmUgSURSRUdfRklFTEQocmVnLCBmaWVsZCwgX3NoaWZ0LCBfbGVuZ3RoKSAgXA0KPiArICAgIHsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcDQo+ICsgICAgICAg
IC5uYW1lID0gI2ZpZWxkLCAgICAgICAgICAgICAgICAgICAgICAgICAgIFwNCj4gKyAgICAgICAg
LmluZGV4ID0gcmVnIyNfSURYLCAgICAgICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAu
c2hpZnQgPSAoX3NoaWZ0KSwgICAgICAgICAgICAgICAgICAgICAgICBcDQo+ICsgICAgICAgIC5s
ZW5ndGggPSAoX2xlbmd0aCksICAgICAgICAgICAgICAgICAgICAgIFwNCj4gKyAgICB9LA0KPiAr
DQo+ICsjaW5jbHVkZSAiY3B1LWlkcmVncy5oLmluYyINCj4gKw0KPiArI3VuZGVmIElEUkVHX1NU
QVJUDQo+ICsjdW5kZWYgSURSRUdfRU5EDQo+ICsjdW5kZWYgSURSRUdfRklFTEQNCj4gKyN1bmRl
ZiBJRFJFR19GSUVMRF9FTlVNDQo+ICsjdW5kZWYgSURSRUdfQVJDSF9WQUxVRV9SQU5HRQ0KPiAr
DQo+ICsvKiBnZW5lcmF0ZSBhbiBhcnJheSBvZiB0b3AgbGV2ZWwgSUQgcmVnaXN0ZXJzICovDQo+
ICsNCj4gKyNkZWZpbmUgSURSRUdfRU5EKHJlZykNCj4gKyNkZWZpbmUgSURSRUdfRklFTEQocmVn
LCBmaWVsZCwgc2hpZnQsIGxlbmd0aCkNCj4gKyNkZWZpbmUgSURSRUdfRklFTERfRU5VTShyZWcs
IGZpZWxkLCBzaGlmdCwgbGVuZ3RoLCAuLi4pDQo+ICsjZGVmaW5lIElEUkVHX0FSQ0hfVkFMVUVf
UkFOR0UoX2xvLCBfaGkpDQo+ICsNCj4gKyNkZWZpbmUgSURSRUdfU1RBUlQocmVnKSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBcDQo+ICsgICAgW3JlZyMjX0lEWF0gPSB7ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAubmFtZSA9ICNyZWcsICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIFwNCj4gKyAgICAgICAgLmluZGV4ID0gcmVnIyNfSURYLCAg
ICAgICAgICAgICAgICAgICAgICAgICBcDQo+ICsgICAgICAgIC5maWVsZHMgPSByZWcjI19maWVs
ZHMsICAgICAgICAgICAgICAgICAgICAgXA0KPiArICAgICAgICAuZmllbGRzX2NvdW50ID0gQVJS
QVlfU0laRShyZWcjI19maWVsZHMpLCAgIFwNCj4gKyAgICAgICAgLndyaXRhYmxlX21hc2sgPSAw
VUxMLCAgICAgICAgICAgICAgICAgICAgICBcDQo+ICsgICAgfSwNCj4gKw0KPiArQVJNNjRTeXNS
ZWcgYXJtNjRfaWRfcmVnc1tOVU1fSURfSURYXSA9IHsNCj4gKyNpbmNsdWRlICJjcHUtaWRyZWdz
LmguaW5jIg0KPiArfTsNCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9hcm0vbWVzb24uYnVpbGQgYi90
YXJnZXQvYXJtL21lc29uLmJ1aWxkDQo+IGluZGV4IDAzNjlmOTZiNGMuLjM4NGQ5MGM1MzAgMTAw
NjQ0DQo+IC0tLSBhL3RhcmdldC9hcm0vbWVzb24uYnVpbGQNCj4gKysrIGIvdGFyZ2V0L2FybS9t
ZXNvbi5idWlsZA0KPiBAQCAtMzAsNiArMzAsNyBAQCBhcm1fY29tbW9uX3VzZXJfc3lzdGVtX3Nz
LmFkZCh3aGVuOiAnVEFSR0VUX0FBUkNINjQnLCBpZl90cnVlOiBmaWxlcygNCj4gDQo+IGFybV9j
b21tb25fc3lzdGVtX3NzLmFkZChmaWxlcygNCj4gICAnYXJtLXFtcC1jbWRzLmMnLA0KPiArICAn
Y3B1LWlkcmVncy5j4oCZLA0KDQo+ICkpDQo+IGFybV9zeXN0ZW1fc3MuYWRkKHdoZW46ICdDT05G
SUdfS1ZNJywgaWZfdHJ1ZTogZmlsZXMoJ2h5cF9nZGJzdHViLmMnLCAna3ZtLmMnKSkNCj4gYXJt
X3N5c3RlbV9zcy5hZGQod2hlbjogJ0NPTkZJR19IVkYnLCBpZl90cnVlOiBmaWxlcygnaHlwX2dk
YnN0dWIuYycpKQ0KPiAtLSANCj4gMi41Ni4xDQo+IA0KDQo=

