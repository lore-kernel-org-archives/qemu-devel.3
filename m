Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC5D606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=kxpjDuEu;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=KlyIMTwr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbiAj-000707-Aa; Thu, 10 Dec 2026 12:43:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbiAd-0006oE-Uw
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:43:08 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbiAZ-0002eP-39
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:43:07 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAAC6Vn3228369; Thu, 10 Dec 2026 09:42:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=OGwI8W1cF+p7r+HxnVAdA83zSCqwMQPPNPBCN6B4C
 5s=; b=kxpjDuEu7K8bZJaPxqQlEDVz8xH91d5t5m0yvTjtDItJALeVLhLTd5NEd
 wGuXe3izATA89JtoEd5va+Sx+p+wu8NyCsw/1XyB3zxZx0g5zmPATfxbLBlMWMjt
 PITsKfHaSmYrbrGLf0HkInGc9lO4J/YkbFq2sO4tS4sevZnyZwEnbDcbkWMuzw7k
 PuyN2jbj9Lt9mpiNxANff4c+5YBsX5tmUWE7BFrSHgRIiIhZpx0Ma8SOLru8Vpsq
 OrZNKLqFznBsiWMCKNlAWNroZu/9/oPe02Ogy71MUTU8hqeXwZw5TyNG61ofzKhW
 s+SvQ4Jb7XWnavBVoswdJkQud74XA==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11020075.outbound.protection.outlook.com [52.101.61.75])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jft4d128p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 09:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r5zYUvcQoRk77ulX9GpDLU3SKXg3CnhgraOpyy3tNYu/Joc8m0EyE9dnCOQlr86Xz1R4kJsozKcst7rAEy9JqbQb/CFBcycBlUEnvMwQdKd9L6l+JJvXAzbg83dpTq9vJQlOTg+8X1MJi/EjNf2j0BaU6jgVZ0Kux7dTgkdHOnGXsvcMU6NM0T2lqZQvHtbSSN0xpjb34oLErkfmd6BW7hWW2smxXkiTXCcHO8CntwoUCwmpkzCS2AaMnGZ+YYPTejXLO9OWkw3O0pvyWd8VsBjy236a8CoXNncdnoZtLxCx9Bel78ShBPIMcUygzJeHK/KGA3EDtpehiej6dHKISA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OGwI8W1cF+p7r+HxnVAdA83zSCqwMQPPNPBCN6B4C5s=;
 b=gBVNUqp6dTVzCkfeE7gdwt8DzUywz78tCeH1zkwkOwdGAoJEsXGUTqaPhc7LavTKAIv3PNpw9eojysS7oRrPZVt450MdB3f8vJVgsJgUTgpcG1LH9ZWAV6r0wkbddUY6opAiLcYMXK6uynxPsk2t2FeuApYecoMa8IZ6gOh0n10bVE1GkRSx/GD3GpnysqikJIO60PPEHVD/ewP9S818YX9k5dOWrfeSwL/93FJXXw5A1I68RlHqR1WYAX0VAZkuUGFCw/dY2anbVQEdPFtOVNIzIX5jnFqjNhX0UuckFM6dPvwFTtDsY+IwgEAOSrNZ3iuCeC8koMhfikJuY0NCBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OGwI8W1cF+p7r+HxnVAdA83zSCqwMQPPNPBCN6B4C5s=;
 b=KlyIMTwrLb5+3Pz+ebRu1lRZVre8OltO3poqlX13GkMY1l2v4aNuyBGHffFOi57E17HmXH+qeBV3uDMULm+7xuHivOg1X2LYf9zpFFxTeS84ay2Vu+PUhVaqOKqxhiRojBoOxcBWK5lHl9+S8kPdlYicyDMR2B6IciIWIguFUFqy/k2W08ovEszAmKubOLZ3lCBlrMPPv9nAc68OXKEu+CJgNJrRSWzNNdw502eBMigLSRh5tLdwNcAEm5NUccQWLjKt+63XOCpPAEC8RHCUIFuHGxRLN0pSDvUk9iziJBxK4NSNYvLN7xRgHfDS3MDTp7Z+5sDE/QUw9BMXTQtF/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by MN7PR02MB684800.namprd02.prod.outlook.com (2603:10b6:208:638::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:42:51 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 17:42:51 +0000
Message-ID: <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
Date: Thu, 10 Dec 2026 17:42:46 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0019.namprd05.prod.outlook.com
 (2603:10b6:a03:74::22) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|MN7PR02MB684800:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f664347-d794-46e5-c5f1-08df56e50361
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|261021121427099003|261026140227099003|56012099006|261021123027099003|261022105027099003|10067099003|261022075727099003|261102123227099003|261026121527099003|261028144727099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: ZWWuahyjy7WZ72sOxZ9l9GAaGk6jhuJMkAFJ37KvbzRZ3jQ9CB5mSxFFa0njplS6I9hEtJo80YEfl+iJiepu01yj8bT9oqwyOjbK/yku2m9PtSSTjT1dWNcOTtqkKv92ttNl3NLozLzEFH5iUyE+YZ+u67rSrL0IpkYBdA3GfD/t6jDxf8mlacKeqF16wOm0QRvi12eyOX8LtjOgCyhPS1lNXfkCitCKGIawKvRRKO5Ox/Ksei7jmjAAVCWaTVh9CXTUGgOwPEfQMRT20qEMvjWR6wDF1NwpTqMJxOG7CMZzGAga4FbJOZmRmELsHr9+fpikLE98yeL9epxjyRWiZ6VRUV843VuCqP9FggQtORoK7yxesD82VBItgVxFjH6Iog9R6s6yiO/7baTnNbsec9kuF6XfTNJjXfrDoeSKXMq0WAVSVoV6Fnl0rh4QD0r9tVFlTmhPZjceaaUoor8JX7blVCo8nCU1WUUoYCuF29IshEikyktsjhQvvHgbi+qxUdz1nMbQEm7iB8gmq1Te9M1CcwH3y6E62Yko4APUJ0I95gu/e/2KjCCEufdpO9/DdOLVV3Q35OD0vWwQRIODbnA/9lY7HCvPtC2ZqSE4cc/AqjOOnKXQlVPnkJZGeE/ZFm6+p8+vwblg8ORfnDFbpuAvkbWhASESTMyfi4Vzlps=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261021121427099003)(261026140227099003)(56012099006)(261021123027099003)(261022105027099003)(10067099003)(261022075727099003)(261102123227099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3A2eFRMelZYV29RYnM0OS9lVEJFODZhdnVBNWhzUkhaTmYwL3dUWElYc0Ew?=
 =?utf-8?B?Vi9hOUV4aHVmQmdrOWEzaEswa1RZcFFqcGEzVy9PUklJYmZkdjZxYTgyVXBX?=
 =?utf-8?B?NWJ4MDVYaFY1eTFUTVN4S0NscENPRkFhUVlvcGs4L21pQlhMZ0tNdzRYd0NT?=
 =?utf-8?B?aGNOUUo5N3ZpOXFRa3piVUYzNjFXOU9KUTR4eVZDRVkrUGVWdEJ0Q01vRlhP?=
 =?utf-8?B?UkRubTVreEJ3ckJFM2JMY1hLRnRucDJvYTNFRzNKaTdLbmkvakRma2JHRzd5?=
 =?utf-8?B?Ynp5YXVHenVHWXJDMXUrKytXOUxYYXJqam9vY3dqTkM5MllRNTBLQkl1TjFZ?=
 =?utf-8?B?K3h5Y0dlb1RGVjhpYVJYcGdhaEJNTTRlRFFGL0VVaWhzWFNjMFZtVCtxdUcw?=
 =?utf-8?B?cTFuaUlsRTdaTWZFNkxEV2tPc21XR0V6YmlJdFFPK2xwVDBOWVdOMWxhMmZH?=
 =?utf-8?B?UFhPRk9yaG5BQ2N0eXB3SXJzYjh3YUVObjh6VUtFb3BrS2FHRHkwekljUWFL?=
 =?utf-8?B?QWdRY3hGbEN1dmRzSzNCS3J5Z2d3K1g3dXNycGp2bTFHenlCQ21rRWZqeWs5?=
 =?utf-8?B?K0lJTjNQKzc3OGd3bnBsR2RWNU41OWJQWVN0T0VCRjFIT2tUbk8za2JsM0lT?=
 =?utf-8?B?WW0zcVJORkhVK1gzbnZ5cVh0T05CWi90M2NFSHQ0Zm51WkVDajJKc2xrellH?=
 =?utf-8?B?bzhyazh0UEJzVmJzTm41bEpLZFFBWnNpRjUwZzl3SWdXc3Y3T016OUh5RUpl?=
 =?utf-8?B?RmNNMkd0TXFyV21YZCtvZEVxeXFTdlFBbEJhaTltOTJHQUpMb2d5cks5MExq?=
 =?utf-8?B?RGk4dC9iSWNqN3ovSnduZC93eWZGMUlwNUxGWERjd3VZbHhNcXFhMGJRblc0?=
 =?utf-8?B?TE5kYmxGYkRmbndmejNBTXl0MVhiRjNZV2s2SnFmREFoQnNOSVFVdDdvSEd3?=
 =?utf-8?B?K1RGSjZGY2wwYnBXbGdIN1hyTTJDUzVlbEQxNTF4bm5XYjlVUmZJUGFuSFNI?=
 =?utf-8?B?TjhpdS80TWh1MjJCREJwaVpHRFJtYVFhck52R0NVS0w4ZVlpSDFrY3p2N01z?=
 =?utf-8?B?ZGwyQVRqSTFvTGxDVXN6bmdzMlNITkc3M2VIK001SEhzNDJaVGcrN1E4NVZq?=
 =?utf-8?B?WkNkU1ZGUU44eVZZQXNBWGdZZ0ZQTHNBZUNubXQ0RjVWR2J3ZFF2emM3R3FP?=
 =?utf-8?B?VkFMTTk3eGtDSm9ob2U1enZ4MGZ5cUlqVjFOOVVUa05seC92aFl5ZmhCWWZJ?=
 =?utf-8?B?QVBKVHBwZ3RnUU0wemxIelJvalY3UW50TUhSb3lIMFNqTFowMXlLd3VCVGta?=
 =?utf-8?B?ekwvWXhEOXo2MnJJTVAza3VYMGhlZFUybGdXSlRoUVBCcmJGaE1TbFJPSGZP?=
 =?utf-8?B?K1NPdGtVeTdreG1DZ2hNbG0weGxlbkNTUVNCOUt4ZTU0b3UvVC9xeFJ0R05x?=
 =?utf-8?B?T29KRko1S1lua2FRQWZ0R2NCK1pXVFVRZ0FDMzQ4RHNmVktxdjJTSVBlZUV4?=
 =?utf-8?B?UzRSZ2wwMUsrbWZ2KzFlNEUwSnN1bjlQU2srQjBCY281Q1p4cVIwQjhFSW9J?=
 =?utf-8?B?MFFmSm14WFdvY1pkREY5VWM0TDdTazFYaW1KVHlIdVhTRFUvaUdNYnc4R2Vr?=
 =?utf-8?B?VUNmOW52SnBNQU01czhocE5WeXlKU0hMYlVDM0pDZXlQM1ZheElOcExTVjJp?=
 =?utf-8?B?VWFFN1NqcVpzTFJPcXF2U1Z6dHZtMkFIZFFhT1M3ang5ekd2UlY4R1RRbWhq?=
 =?utf-8?B?OVpyb3psc1kvOHBwODFsRXJGRjlBRHJoOUQ5OTlrd29ERGdTMWh5cXNSOHJx?=
 =?utf-8?B?M2RXeUVmS3grVWxGUDFhVzRQSUlJeklXK29pWWVQa1hsWG1XZTFBck5uV3VL?=
 =?utf-8?B?MGJKVGIrQjNMQ0w5a2huTkpNaDdXUVJveFRhanVMbkZ2eTRTSGNEeEtqWFh4?=
 =?utf-8?B?VTZLRGhlS3E2eHY4SFZHSWtzWW15c0c4aDhSK0c4WStYNmlKQlN2dnczTDYr?=
 =?utf-8?B?dG9EeEQ4R09VdTNZV0VEMzBWTE10bXRIL09nZmhsNXJENGVaVTFrZ0FIbHRl?=
 =?utf-8?B?ZFRET29BdDVEREwrT2ZXSzBlbVovZk9HOVJ2SEdPbi9zTkNNUDRsVGplekQ0?=
 =?utf-8?B?TGduMEhBM2VacUpkYmRsM1JMbE1hd0UzUlNqMy9oVFRkTXVrZGtSZmVFVHJh?=
 =?utf-8?B?WUIzOW9tbGxjbXg4cTNyN01INDUwQS8wUlhGUG92R0ROVmxFZVRJRmVNRUd1?=
 =?utf-8?B?c2U5VUlPZE5zQnFJMHdvdGpRMlZHN24reEw3b1E4WllRUytvWWdxa0dsMUJE?=
 =?utf-8?B?NG1PeTlQeU00a1RSTGdwQ2lPMGlRdG5Gd2tjUTRpSVB0TWR3NkdSZDF5RzY3?=
 =?utf-8?Q?Bzj40RLCEwSLmq5s=3D?=
X-Exchange-RoutingPolicyChecked: D50F4+UZI68DFlKqVidCLftM1XQoRS6bdtLPIM290L1PJffHF3waDqhzVF6nc9NQXOV4Bb/jVUlhjuf9bksSPQ/KLEl+mWdiCNxRzGg+C60TQRK9r9hQFMnQsPABGOeoxvSW1O6iwqwVciUor+nrHRMOLw9IONF7h2H3s3HQpXrMLBaN8vpdcXpCN1vM+wK/xrphSejFfbsuaqx7FPmj9YS6coYapMSalSoHvxnwfO160OfxLNBGHk/C2HvEnJHyVeXry7avbaPqWk/d9xCMCiYRH8MSdjmTWCAKbE0CfylQj8jnb3+6j56JVpJEhKTaJCKS72HQMj79ZT4HrRCivw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f664347-d794-46e5-c5f1-08df56e50361
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:42:51.6445 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Tnkx8mbYBmqEnWmW9nXbn8gYIysVirwFWTnXR82w1ptDNmUJQOiHtNOFnAXVh302T0LDQU8P56aejtElLKPokjCoKgEcoReOav9tWpHQ34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR02MB684800
X-Proofpoint-ORIG-GUID: ez0s_B0AOxMz9iB5035JykstR6ZTNdjs
X-Proofpoint-GUID: ez0s_B0AOxMz9iB5035JykstR6ZTNdjs
X-Authority-Analysis: v=2.4 cv=Wqe+otfv c=1 sm=1 tr=0 ts=6b1ae49d cx=c_pps
 a=lGbZo3fvpWwFrLh1Calggg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=n5vXyMS_RtFEujwECKoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX4FCf/tkObXZp
 LM0VJE3Ob2XPDuKssE/FP6HhTJT5RQcMV3AMgqn18TkEMFZdtwLGET+fOV1Ql8Mf0gq6kwgyy2b
 tvXOEXDk2dkzV16wF0zqpvxsDMI4sgpecWWg/Z2cYjDPmXMMIHpYSnISW+QUAaDzdymHqZFAEha
 xEB62uoMB0dh13dKMIntAMHHKIpE38mzD02zK1pMpbTJEMiSg39pBCVTMPKT7PQeGaNhcZcF1BU
 uSd4GASFP2tsMXUNpBdO+ovQzdEBCfKGuZ9ksooygIxm4pFG7VRj0KQLZ/Jd4Kgli2Mr4k2gbk4
 p+CMBRrcvO9qYQA7zKOw5z3lIDRGuLjghNwot2I4jQip8IxV3uqUQpUb9qCYSrk/9czNz9T+J43
 vJdS9/kxyrthSSTCdKgqxDIjRX1w0CaEsJ0KQOY6N8MtdEnzSS5qYAPu0W9dlgJKv2MNeMEuN1a
 0vPFydHayuSzuSK7iaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX++SDI6rBYp7s
 177uRhyBrL4pEcxJ2N3EvIv1qywmPaNgAw7R+qEuUv/dVb9JkUiQRBeI2d8Ph3b8/fL3EZhjuJp
 iCZOsC3dRhhh7lQSWz2MBWeV+r+30Jk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 10:26, Peter Maydell wrote:

> On Wed, 9 Dec 2026 at 12:25, Mark Cave-Ayland
> <mark.caveayland@nutanix.com> wrote:
>>
>> On 08/12/2026 22:57, Pierrick Bouvier wrote:
>>
>>> This series is the first step to remove address_space_memory and
>>> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
>>> there is no notion of global memory anymore.
>>> The long term goal is to get rid of get_system_memory also.
>>>
>>> The plan will be the following:
>>> - create a private address space for each device access global memory.
>>> - When device is non user creatable, pass global memory region as a mandatory
>>>     property. When device is user creatable, keep a fallback to create the address
>>>     space from get_system_memory().
>>> - Once all the devices converted, we can add a safeguard in get_system_memory()
>>>     as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>>>     global memory is not set, you just get an empty address space.
>>
>> FWIW I think that this is moving in the right direction, although I'm
>> interested to debate whether each individual device needs its own
>> AddressSpace.
>>
>> During some of my previous modelling work, I've been thinking about
>> whether a BusState should always have its own AddressSpace which should
>> be inherited by each device (DeviceState) that is connected to it. This
>> was in the context of PCI and ISA buses on x86 but the same principle
>> should apply everywhere.
> 
> I think that where the bus we're modelling has a concept of "devices
> on this bus can issue memory transactions", we should typically handle
> that with bus-specific code. We already do that for PCI (usually device
> use pci_dma_write() and friends, which work by getting the AddressSpace
> for the PCI device using pci_get_address_space(); the AS is set up
> appropriately so the devices (ideally at least) see what they ought
> to see.)

Yes: this was certainly one of the examples I was thinking of.

> Where the device we're modelling is just something that can issue
> memory transactions and isn't on a particularly well-defined bus,
> the best way to model that is for it to have its own AddressSpace
> (initialized by passing it a MemoryRegion* that defines what it
> can see). This is likely to be the case for anything that today we
> model as a SysBus device. I think of this as the outgoing-transaction
> equivalent to the "expose some MemoryRegions" interface that these
> devices use for their incoming transactions. (The way an SoC or
> board model can wire the MRs up is very roughly modelling an
> "interconnect".)

I'm just about in agreement here, although I'm wondering why does each 
individual device require its own address space? In the PCI example you 
mention above, there is a single AddressSpace which is stored in PCIBus 
which is passed to all the devices.

Can we not use a similar approach and pass the AddressSpace into the 
device? For a set of SysBus devices they should also effectively share 
the same AddressSpace (note: what happened to Akihiko Odaki's "memory: 
QOM-ify AddressSpace" series?).

Another approach I've seen in the i8257 ISA DMA controller 
(hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses: 
maybe this would be a better for more dynamic scenarios such as hotplug 
and IOMMU?

> And for a lot of bus types, the idea of an AddressSpace isn't
> relevant: think of SCSI, or IDE. So baking the AddressSpace into
> the BusState base class is probably not the way to go.

That's a good point as in these cases the address space of these devices 
i.e. device index isn't directly related to its memory transactions. So 
this is looking like a non-starter.

> (For both incoming and outgoing sides, the support code in PCI
> is working with ASes and MRs under the hood, and providing
> bus-specific more convenient functions to the device.)

ATB,

Mark.


