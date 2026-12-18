Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E69D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=2s3gPH0c;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=TlB32Jcb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYSr-000805-A1; Fri, 18 Dec 2026 08:57:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYSp-0007yX-7U; Fri, 18 Dec 2026 08:57:39 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYSn-0007QZ-8z; Fri, 18 Dec 2026 08:57:38 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgmNM1042893; Fri, 18 Dec 2026 05:57:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=0hq64YBMFY47znBXDSCep/ne7PYqgHrHhv01lp8nq
 Bg=; b=2s3gPH0cFxK5qDSahMp/tAQTjdARQrS/36z2cVIV9F82XkLkq0N95rxb0
 dT9XVFAkj+8Tp0miRNm1zq3oEuxu2T+Loldu1lJO4BaNhpn+VVe0CAD0dM0OzGWy
 7espXnVOQi+N63o0INDEnTrz1cL+ulYcGlnJR29iYDWmep4F7xEyILkboRuxGT/9
 qzjpeHIBPXwje0+RbitMcuVib83F9NI2QlBKI9pdRlDxD5ofkPo16/nFcIPzYYX1
 GFbbLnTNmJsr5W5U0+EEnZev1mxJ5c6s6QN+2o7bzum0Zo7zrHqmVtf+pdLuGZzU
 WfmcUSrRtY/Rm8sUNXAxMnuUirv4w==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11022076.outbound.protection.outlook.com [52.101.48.76])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn2cf8e0a-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 05:57:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mXL/3i3AXNmUwvH1ue/IbWuAgnSzfC7aaDjswA660IajM0vpt39wAnnDRsNEf6N2Y6XZ2IYFSvahf4Ac7r2uApkSpzjJO2VgsrZ/4nniCn0wvMRUnDh49AFNW+Dm1d8Y9NTW1zTFKjELwyxUJWCfJcPsvkKneSpPlIHZg9DP5Jtw3mzOv3m2z48515dwLM7snhanpMikVFsrcUTid6Uqw2Y7Pq4X8v/O5YMXuF5OryBGcn5n80xLYOfl6hPqZocpBHQItYGsIAWIKaLH7SDBtcnoveZ1IUSg1EXTSwmAeEXHNm0p94l6HyH3t8OydhNEjVFPzopi9QMiLoTRw0n9JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0hq64YBMFY47znBXDSCep/ne7PYqgHrHhv01lp8nqBg=;
 b=jeuc52pVG0eitXCs0X7EVwY5meuaNqc3DjcSCcbU4bWxtr7qi+OtyMNLKo7XLNXQuAb6Bdc4PQadim5ZmgLYBjt+IeV9YMkS0SFlx5G1k3w2aHIjSlbj2//uma4jt9o2fwSH76Gcq6NhES+za/V0nnRkxoNP074ySy3eX/ItMKJAsivr/t22l/+8LG9HUPHOMmcqGYLJ6wxS9NCYKSoYR73y5VEPOwHJ0Qq/S/UOQp2MHgJJtTzB8Fk6VBT4YN0SQSxwNYFP2hbgydz0UVRBSAhV0c+aLLiXvafh3iuyG/RIZZAVNE2lqDLwgs2N8nnkSr4uQXO8ZvH6MDs4AVndZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0hq64YBMFY47znBXDSCep/ne7PYqgHrHhv01lp8nqBg=;
 b=TlB32JcbPekQELOwhk1zDqy+zs17DKyygpdSR7UANWeSbTWzyeRmjMsc7ZjKXMSHVYQqeItbR/3jjDxHcNSrEeTP+TulcUw9OodXC091i1+cRg+UCLxORl1nbv/q16bR5U8NlhCmVhlJN6byrFsmWcSKJ1F7T1V+gZbyywVcWTpTaKAUBdySvJcPXS1dIs64RPyrPGESV9xMfbbN15pNph9nAOWB2ocZ2PlkxY7aV589jOaRo3EMYaH3scRZibT9LMpiT14iTWEcAT5X4zOZFR4O5nmbi7oBBKJBl+MBaLff/SbssKiW5DrWz1W1FZEsgc7+WNUmISpbuS9PeZPRzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by LY0PR02MB362797.namprd02.prod.outlook.com (2603:10b6:404:210::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 13:57:11 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 13:57:10 +0000
Message-ID: <0b75ff6b-3d64-45a5-9b41-62ba0b98ca9e@nutanix.com>
Date: Fri, 18 Dec 2026 13:57:05 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 27/27] hw/gpio/pca9552.c: rename to pca95xx.c
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-28-mark.caveayland@nutanix.com>
 <reevu.1796840255.536081000.40792.29@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.536081000.40792.29@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3P189CA0050.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:53::25) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|LY0PR02MB362797:EE_
X-MS-Office365-Filtering-Correlation-Id: e5ac487a-93fe-4e98-f20f-08df5d0ecf8f
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 0fZfgDlPeIVV53lHPIEt5bOqj4qSrgkWTtFaNtbQYJnhsGrpZM5sbsaimV1wYRC/P2FIPNnBlwj+snQhCSEHI1SSV3+h1nPRUQcQwGwiByw4aCBBzbKZPeLQJD9etOqU2dDLJRpfACq1Oj2F87XI+5fMg5a0FuZAFcSkl+w0pX8I1MsGB3ExFZnOXTer0mY6IIyUyFjioMIWyKI095ZEcdmZADIzfA7cOBfNJneecndeFutN0dMBD931NZFc2V3QlgcORgCozQ4ZUSZDBKBDWycz7wM/QZwE2z9GP5/sH3UzMOAu2zjeWMDDPe9pBfL/WeL6IGLJsbubPzQkGUQycZyT8rhJgm9wI5nKohBwC8hypdxSBvC+gtyQQ8ROZp1Srd7+fdZPQBa6b4+vGs9yivuKhla/89UcHC7mLghow2+vJqHvh/m72JW84HsXoftMnN5pVbdEHIbrLON9crgNkpBhDQPLhjdvWShiR8+Jsn5ub4korRjRHKoRpvdwGArt74nyo/eVB7Z1tzSTAFVbbPCLndX8TBTjOVwp2ox8rA4mEcgTLHPz9EJyyxf/fAECku8u+3MzQw945IBF2GEyZyJEZD4qXdUDxBk9wfDKlZzpCy6fk4OE2n5iC6koN8NZ5L+c1qmxZ8dJItfdkEf5AXEH8BidhY5nqrrWs30MqzWHp3i0vO3IVZdmQM8QWYWs9VPo/JXWnvsSaqLputY8gcHAxiDehVGrVz//FIimSCc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WkNibFZwdldjeWc2OVhOcithajRnYW44eVFNRjRYYkV6WmRBWSttRlk3TkdU?=
 =?utf-8?B?YzFIYTlKc21LZ3dvQ3QzbXJkNjZrQXZYdXgra2U0eW5sYTRNWXh5d2JaNlpL?=
 =?utf-8?B?WDdRMC9pcGNpbU9id1RwSEZ6amtYYU9yMlQ2WTdveVJFYU9vcEdsMlpmNFkx?=
 =?utf-8?B?SXZiWGJldk5vR0cyNjlodVkvWkdhTTJWbzM1Q2lPQkMrQXV3N3RtdHZBODJM?=
 =?utf-8?B?V2drZ2VtVGxHKzlwb1FTOFpEUW9OT3EvT0ZWYlpZckJKdG9UREJsN2FhQnV0?=
 =?utf-8?B?YnpHa2ZVU3RZdURXbFl4aURMdUFyM2xkNUpFWTJjcW1QMkVmQitVTFkxQXlz?=
 =?utf-8?B?bkxWaml2MExyekFXdkdsbnFPaTFkK2R4RXoxRUVWWDZGZUlQY2dDNnR5cVhQ?=
 =?utf-8?B?NXAwSWY2MjVyQ2pmNGZGOFBpSWtoMlp0WlFZMldOeXdKNHRRMnNwTkdGcnlC?=
 =?utf-8?B?S0JZQ1I0OHlscGFScXo3RUVVVE1NYVVOeEdJNDFOUWVFMHFPSFNKMWdUUDND?=
 =?utf-8?B?aDh4K2E4TGEzdEFoTzh6bjNyNWxaNUo5SVE3ZXV0SGt0T1RITDdVKytPN1RL?=
 =?utf-8?B?UTBYSUNJQ3FGOTV0a3Q0QU1CZFh3Q0hXMWlmNHBpa2xvWEYwVDRzeGp4TW9q?=
 =?utf-8?B?a0hBNEU2ZE5aS3RDcVZ4TEpPM25JWkU3YS8zcTNMMkYrVHZHdE9HWStPZDVC?=
 =?utf-8?B?bEE3MStlVjlycWUzcEdPcTNCNU4xQmtaRnZRQ0ZEOVJ1QWlJQnlmcFhxL1cw?=
 =?utf-8?B?VmI1U0tOZk9tU2VPaFBVdFBjdTlndjdmbXVsaElmall0LzFWdzltV3kxQnF1?=
 =?utf-8?B?TkhhRVBoVUx3RHQ2TUpPN0tXZndNaDF0djg5dVNRaDQyNDdjVEVGR2V0Q2pK?=
 =?utf-8?B?cUNxbC8xY29USFNtUG05YXhYVGNJNG1EK0dwcTJxZEdNRk0wTVR1eitqUjRV?=
 =?utf-8?B?eXhxZXk0UngwTXNWbXBTK2piQWNMQ2VsYnVSN09mL1VDazRRUFVZaXRJS2M4?=
 =?utf-8?B?RjEyckNxYUl0ekh4S1RUcmcvZjJ5NTRuRjgyU2hnYjNob0paS2NQVmVQRWRU?=
 =?utf-8?B?RFhSMllwd2RKM2w0WGc5UWFmTWEyZEhYcDIwNy8xc0FGcXdKWU1BU1c0cmhn?=
 =?utf-8?B?WG5ZTkZncityeWNqbGNacmM2Q1lIZTMyQWNRbmZHR1hEMTZsSjRJRnZ0cUli?=
 =?utf-8?B?YTkvWnB1d0VXVnArdUhScC9zNnRYUmlaMXJHaUZQYXpaODI4alFORW81UXds?=
 =?utf-8?B?WDNUekRrS1lueWpXK3laNStrdzFyazFONmVBZDU3a21OdnkzL0cvNzd1dVJj?=
 =?utf-8?B?bU5BUFJnakEvM1E4MlA5ckpmdzJzM2ltaUV2TFQ5QjQrMDNwVUhGVzM0d1ZM?=
 =?utf-8?B?TXI3TzJOU2xDR25CazJiVzk5SnVTUW1RVGQ3dkhpK1NXS3JrSWxFVitUcnd0?=
 =?utf-8?B?UzU0TzFCZmp4TVFKcEMrSG5oamNDY25SNmxWUlVLWG9JaFp0eGYwZUluU01H?=
 =?utf-8?B?anBxNkN3cGU4SjVuajRpMXJiT0lNVEt1UFcrcWdDK0cvSzNoWEp0VHc3cUpa?=
 =?utf-8?B?bmFrdEZUSk1SOVVCTnpSQ0lCMTZrTGkwa09udzlXWjZxWlJHQnFUUHFBY2dN?=
 =?utf-8?B?aTJvZWZMQ2pRbFZraGtHQ1B0QzVGVVdnN0JEM3lSZ0NDaDFjd0lXKzRRcDVv?=
 =?utf-8?B?YVROcm5CV3dnZFBPODh0OWU3b056cVlFUmhZOUcraVJuSXVrOE1WUHlFUVZ3?=
 =?utf-8?B?dmk1NDNmM1p0T084eThwZ2NvL0tKKzFDTTVaNGdQRU11dFc3UXFDb1BnVHgz?=
 =?utf-8?B?ak5yNktpY3Bxbzg3ZUVYYlVkdnpiMEZLTkY0clFTWU9ucjVDWnRRQ3Q0ZjMr?=
 =?utf-8?B?QmpPdWVlQk9mYktzOHlBYTJZVXBOSnNOWjN2VXR6dGpwa295SnF1d0NZYzhB?=
 =?utf-8?B?a09CTE9aa3RXaDh5eEdCWHcwOS9GQUt4U3FUUEJEK2t2b2QwejJtdjhHcmtQ?=
 =?utf-8?B?clRtL3FNV0xrd0JzcGNaV2d3WTdvQndnWHBiWUUrZktYWEJGWnVCSEhCNVlL?=
 =?utf-8?B?UkRpb085NUd2UXZaUlo1a0U2UUhUSGhyczFQcW1ab2JSeG9SQjdmU2orNGJt?=
 =?utf-8?B?N3R4eEdnY3BmRFVrNUF2NGY3RGR5b2N2bHZnOEZoaEtmK254NlVVejZac283?=
 =?utf-8?B?c1NoYldXWTFuY2dJajJ5VGQrK0lBNERFUnQ4dlA3aHY2ZW5qckYyMmlHTkFG?=
 =?utf-8?B?THVGS1BVdFBFcDNkNWM0amNwQlUycWRoNENRRjFac0wyYWhLc1pFWVBXNkhP?=
 =?utf-8?B?RW5aNVBoMHpyQk5RVlFBMHJtR01KNEFpR290cHkrOWhaUUNWWUJkdE14MlBt?=
 =?utf-8?Q?CwC07iJ4GOk5ahr0=3D?=
X-Exchange-RoutingPolicyChecked: G9Bpx9czOcrE9QDJHUKd7iwFll4eR8z3D1MGTPCqGSP/IAcOqSNAxPj68/5rRWJ8tR3ePpgAx96u0Xv1EZU4rT5cceg9UcU8Dv8wY7Ryu6tY1QZLzSvhAODasEMD4X4MN0pgAN6mZHgTO6WK85BgXmeWnIjcscaU/ftFhP34M2nvaQXc8YfYpaNusQ5XEZTATMYsw2IgKGozwboBpcF85/+0Trf9AMTacfegPtb5Er+j3GkbxtM+gnSAzXbrwUG8R9BCvGFLqnbG3G3+V2VNJL4eY23um0onNQKQEdYllGhJPGY+gnNOJ0wz/qD8CSxEZeteZJHbMe3kHhbhsllNWg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5ac487a-93fe-4e98-f20f-08df5d0ecf8f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:57:10.4896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: txN81AM7pQRtmPzChJ40b10CTIGjl8qx2IHbnqWeRGtZq2QBRAXe26sgw94aAvlLgFMJG/TuIrI/o+8zmdynVzw+PT0BSrc1e5nW/JOn9zs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR02MB362797
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX0S9CNR150qXy
 4PDsLlz0E+LPONwAGxrLve1MtTQh38GtSOTeesnJ531bPLMsFBxdM96zla9zEdfPWCPxhAvtvbh
 g2EUZbiFEijBR/yHOuoMunBQZkZ75OFa7X5jcxdsgiGZtyORsPqoETmCyahdVJlXj75csm5o87y
 M19cl4CB2X8fIcBC9Wr2+ekGyW4RAnpiclP7qBwm5G84RsDuE3IiF2B3rdbZfTtbLiM8gjxOK3H
 WlJaz8+qQSJQMH2QYKowznP+nabV0bAnBnqbkdBHheO6faq3LsuDlUaJFVtGtYkvq3WNbyb51nO
 fE1rhGlStiG7ET86aMgYhvcu4Vxho1FL5o0xKIhs9RdBf+cHVWF1nOPigDZEd7uGyZmI+BgCl0h
 H42CxrGBav1SV0gVKHDmZt3pAkkYoyKx8RPmPRL2UBfRXshLiJP4ZXcmmFyhRU6YKUZmMidvJLI
 19deGE9EZKnZYMtrJ2g==
X-Authority-Analysis: v=2.4 cv=SInXx+vH c=1 sm=1 tr=0 ts=6b253bb8 cx=c_pps
 a=xCxiqQzq1gljYw3WCSuH1A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=3jRjNNp-Is2R99Z6pYUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: oN8j8vHnJGbEA1IRG8sIxcZbVDGNUvRj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX+kBDh/vrgUi0
 8wwtEl4a1IJvR1OqaSmzLB7PNB4Y3HcQuJlBLOlQH4ourYXiqlgBo6rLLj41HiaqwE7Sp+g9b/X
 MkOUaChTPfx05DjBt5ZV6060PnqXdZY=
X-Proofpoint-GUID: oN8j8vHnJGbEA1IRG8sIxcZbVDGNUvRj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:24 +0000, Mark Cave-Ayland wrote:
>> Update the filename and its associated include files to reflect the updated
>> nomenclature as well as the entry in MAINTAINERS.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca95xx.h
>> similarity index 100%
>> rename from include/hw/gpio/pca9552.h
>> rename to include/hw/gpio/pca95xx.h
> 
> The header file is renamed but its guard is not (HW_GPIO_PCA9552_H).
> 
>> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca95xx_regs.h
>> similarity index 100%
>> rename from include/hw/gpio/pca9552_regs.h
>> rename to include/hw/gpio/pca95xx_regs.h
> 
> Same here: the guard is still PCA9552_REGS_H. It would be better as
> HW_GPIO_PCA95XX_REGS_H
> 
> The hw/gpio/trace-events file section comment has not been renamed.
> 
> Emmanuel.

I've now fixed this for the upcoming v2 series.


ATB,

Mark.


