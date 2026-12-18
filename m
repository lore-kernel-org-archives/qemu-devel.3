Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B53606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=x2SNcGnO;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Totffk7n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYdw-0003Nd-RH; Fri, 18 Dec 2026 09:09:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYdO-0002vb-7v; Fri, 18 Dec 2026 09:08:39 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYdK-0007x6-Oj; Fri, 18 Dec 2026 09:08:33 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfLsU3536584; Fri, 18 Dec 2026 06:08:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=/LGAvpRlhZ4Z86lBok9hJQJYsQAJZbKTDNUgAPiG0
 hA=; b=x2SNcGnOsAxgM2aDHSXcrGeWK5iQ8Urz/2PzHfAG5kZjaZIGZ9TxTiz89
 7hf/UMkyE5HI67QxUgNRRw0fOcNxnD9Wy6zKu6Fij13HfjphDkhJl5jG5Egn8s+U
 d8cSDORAZHB/zEQYnSGbYDHVciwsXU/8av0lSHL1m4us1kU8ZVW2MA7sA6c3Ndch
 1dVSlklvfh08Nyvz3/d1dwUyQyj9D1fkFdxYERpU7qm82IH31uwteD7LsKTHEzEt
 g94qiTlEjkASuPLix6an5uVZp6tTS3Zd026XKOH6X/V1KncG1V4po79e9fZINbun
 h5imSL9Ecfy2XdQQ8VQYlTLsuFdwA==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020130.outbound.protection.outlook.com [52.101.46.130])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nvuhh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CPHMpiXpgYAF1VU+TEMf5nLw1T7XuDwRHSv8pxVZUCaCOhLR4eo4HMKGWvtZHbOafx9rYAj9K+nKhxPkSqI7aLKFAODS3UWExsFI2Y7Zu305wD7G1GIdaoBYflmwX7a5ldKWEjjQ0+I+6lR625luHmLilrLtHgT/rRY2ttfJlpUrx/7joDpfkqcz+QAAt9M+2AB0OCEqlWJo4sLPFuMxKLkvLJ+ywP7A3Bf2GKsLGf+ycrQdRXoHQTjOEe23tSvCfV2Fg3PgvAaeqH1EHhz0f7Csi4nehkrM0Kfdqqyu49+eK7UspQmO4KQAYyFk3upYWeQkh93G/l21v78N0Ouspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LGAvpRlhZ4Z86lBok9hJQJYsQAJZbKTDNUgAPiG0hA=;
 b=f4Hz0vf3J7vuslhlkoWJ9VGG/L/4VtBHuf+MbAPG0YTyGGu5kyo0lQSuh4fnX23Ozx+H1B5t2FTtjjLKooAeQLNKWaEfZBzL652Er4QgE1+MMofmRmCb08+QZo4XNUGVaV5OogZX/33NqhL99uPYu6VP2xcfl1N6Oaf1WPJiaGFoZEOGqoEV+t4lYXWMjdqgc7Ao7w9X05k7JtZAvgVWCZlA/6z/8TCP6GNsGUDOz+JKLWLxqbHiqKP2RjLSfvm43HWdt8Nh93+jHs70sf9pcSyJoz3PEUau6GiOVJy1DX1ZOym25O7KunM2iTrHIBx8Rp9GMyWdwGPrgh24q2csIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/LGAvpRlhZ4Z86lBok9hJQJYsQAJZbKTDNUgAPiG0hA=;
 b=Totffk7nvlgywGjwZfFE46z1lFwROjwFMX3ALaXO+H0o6NBSH1xPXrJnpo1VyIS2Itv5547G/C5+QmHyiwfDX8dEy6C6hVRYAw9PUWBWXGVdszdWVZ2BFxC38kXY6v2TH3Bd9xbM+K2uF2ilepUd5lGpUA9M4xhvVcNgjxl1LesR/ehrpfGuRh5jgt8X69nYDRxXBbVs3s3OplFyE14sB60F+IMrUXpUxCWZILESEf/nTT7GFJ2h9PW5mLAZycbtsgEgGDWRA1ton7LOPLCkzP6rmQWFsLuFjA9sRQq1a/Cud9ZI+sq61kChE2RxZhtwWrYhYrlbNz7aDdhM7UFRPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:08:05 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:08:05 +0000
Message-ID: <4e03b4aa-08b0-410c-abb5-cb9674ba7ba1@nutanix.com>
Date: Fri, 18 Dec 2026 14:08:00 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/27] hw/gpio/pca9552.c: prepare pca95xx_{gpio,
 led}_update_pin_input() to accept lower pin counts
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-20-mark.caveayland@nutanix.com>
 <reevu.1796840255.535206000.40792.24@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535206000.40792.24@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0161.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36c::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 88c1d233-917a-404a-4abe-08df5d10560f
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: qj/3PC2FeywX9XzqN6+97N2jRWDExsMQpDb3bPkbyQET3eOsX2+Ps6OqS2gKNDKunS5YONN+2TUyiiJKGUnImC4mjJNUqI2v+Vrf7lmACtkm5onxS8a0hQBLWcXFL2XloPNqNuZNCz3+tYllflrnL45FBE4wVZyKv6iOCQ+Iv5TRkwv0a+zsB80WRd8R3h9Inye8HWiWuxgCYK4/hIpXlBlAVmDpmhRn2giBn3I4ZaGjXE9hr2KEupvjCMKm+LlAnmkijXDFSfM4JxRbc+pLzPZS6ple/LYPAFFXW+B+zPCC+iLwKwPQ3Hwgmqz14twnlrSatXD0klzBLW1q50+K4t1e4xW4xoxy3BJCXZByrSuore/itp6kr9iYYuQsSFqoxSAmI1d5t89xFHho7bIRuOu1SNtWTftsItFYsC3Vlrse9Ac7VE+i/zP6GRIvP7U8Gl8TeXaiWOId4YIipv6lQs/gyzi2ymh+2jvAx3OhH9PkFmVXS5Q08kgaxqH+xuZtP9K68dZE6OZJ6agNOo0XiSfk53Na3Iyu50JJLGO5oKUz5nnaf7i7IIZk2VEcjw9ezxOiLPAhy67BWq0TZZT/WfStQytdddxOgsp3a97cXc8SwQJNEwAm9Pb+xavF0/nDvnX39885kcoJ5r99D/pTaONqOa/HEfVSExk8cOAYba3nfVILjNxlapW+AdMDBGLxg5VUfdj/dj72Ka6s4xKCa6DID3/DmDLd52DdUDI4JSw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dmM5bW5JdGNZRTRwQXB2MVFZSkFqMjdURVZCY3Y1bWlaQVNKd2doVW43VkQ0?=
 =?utf-8?B?clhDY0hDTXNrZzlnQTVPdzFVWjVWWGYyKzl5ZzFRcWJDYUNpUWFLR1F1Nzdp?=
 =?utf-8?B?bWoxaDlLdEY0a29SOEhVR3Vkak9OMGt6WmhMR0k1Y1ByMHdOeTBSWmZIOGwx?=
 =?utf-8?B?cGV4S1MvMTBpbGVYeEZjM0I0bXp5R0tjUUJTNkhwM1R2RDlqMVdPTTRPM1FL?=
 =?utf-8?B?Q3FDMDBKdzFwUWJET2VDeURZQzVYcml1elZ3Uy82NXV2UjVFZUdYd3E4WENq?=
 =?utf-8?B?c0pKdXlFbXJIanovUXlPY1BGUk5SWi9HSlorYkxXRkxJQWNHNXhVZS9jaEIx?=
 =?utf-8?B?WTZxQThoNlRSZEtRL2JBR1lKUGFkVElCVVBrVXBkbjVsKzRDcTVRL3Y4M3JF?=
 =?utf-8?B?YlUwUU4zSkFqUHdIK01GdFFoNWdweG1CVTA2QVBYaFMzK1Q2aVdoZjFMNThC?=
 =?utf-8?B?ZFNpKzZNVUpSS0ZXWGJ3QjJBRGk0cXJBeUhFYi8xZnJjMVAva1ZOZnBHS0hm?=
 =?utf-8?B?MHYwOEsrK3g5QWMwUnB3b2R1bmM2WHZVTVpCOXBIak13TGFSV0lyN0FUK1pl?=
 =?utf-8?B?UUVOcFB0bVNnQnRJUEdMdjlxUTBOODF5MDdEWjQxbVRNeWk1VldnZ3N5QVlW?=
 =?utf-8?B?NjhGS3FIWm9tQ0ZJa2ZuQ1VLOU5URE9OalFYZVJ2U2hnN0puNXdlT3pENFFZ?=
 =?utf-8?B?bHpqVHlCMWJYSGR4VFlOV2R1K2RKclVKTzJkSzh1RGdpUVNibXh1UEpXRmZ0?=
 =?utf-8?B?ODQ4TTFHY2hqNEZPenF4bmFoWFlBRFYxdlA3RjFoSHVtRnFvWUVnSlJmTWpO?=
 =?utf-8?B?TmI2TkNXZ0p2NCswZGRtUEpIbE9xUnRtNUV0NVVreW5PM1pVS0RyMU9heXli?=
 =?utf-8?B?Vjc5KzlTWnJFdmRCeTZsdW5ubmtsWEt0Mnl2cCt3cnFsbkZGMWRhUGVNZ2hZ?=
 =?utf-8?B?L1FYdmxxNkhCWEdJQis0OWVFWThrNUdNaWJpdnFtZ2NWcTA4ZXp2alJQNm1X?=
 =?utf-8?B?MmcvbzRvSlhIdGNyMWswZE5MbjZnb2MvWVBZenF5WG5wTlpQbFltZVNVWFNJ?=
 =?utf-8?B?WklmWW1wbVA5eDVNZlFHOExRNUtHbkpyTFlpQVhCdkd6YjZodHRzZmlYZ2pS?=
 =?utf-8?B?VytpL1BCK0VDWGZuczh3NGJUTC8rcXlIamtBdU9vTy9UR00wa2tjM2VZd2dL?=
 =?utf-8?B?bVVwQi9Ed1BhMkxxZ1hzS1Flam04VnVFWXp2Q0VHQThaM3BBeWQ0NG9tcjhC?=
 =?utf-8?B?ZlpYYUhKbGZ0V3Q4cEhIRXUrOHZLNHhCcjRMSVhBUW45YTJLZExPQXRkUkcy?=
 =?utf-8?B?NjNNNHEvaUJORlN0VlIvck0xOWR1aDZNMm9ZN3phODV6dzNlUVhYOHZ4YVNh?=
 =?utf-8?B?Syt3NnlVaXBGdUhnVDBUdk83aFBRSGFsT1hiVE1INkVkalhXU2F1ZkQvSkhN?=
 =?utf-8?B?OE5wRnVaMDlnUGticUJHMHd0bit2YmJrcTBNRWJ4WWgzTlB5dXBpUEF3TWZv?=
 =?utf-8?B?Uk9BRjZITEcwMWdLenpVREVlZkRxclo0aDd5Wnh4eW5QVElPMVhzd0RIbHRO?=
 =?utf-8?B?US9IZXpXdSthWjFvL3hONVhLNTIyQzBIQTJXeGR5N1pNNzZSUVJtUFlOcC9a?=
 =?utf-8?B?bHBrbjBVdjR6ZGxsUW1MM0xtTnR2eDVhUk1ITXNtZk5UYjdBZG42UENjZGhX?=
 =?utf-8?B?bHFySnJ3S1ZtWG52Zks2U3dMa2cwcE8wb2pPeDVOYnNtV0x5dEtnWFVzbXpi?=
 =?utf-8?B?REtDNlVmSHNHKzFHSGQ0VWNORG8yeWl5Ymxibjd6OTJMZGZhMlBxTEQ2MWFU?=
 =?utf-8?B?TEFkM1RCMzB1NDk5b0lGallIdVQ4SldTb0EvZjk0djNJRkdaNmdaWkFoTjV0?=
 =?utf-8?B?MHVmd3IzdzBEcnNWczQ3OVJ6TVQwQlhYY2lxUHpvN2hZMXJ3MmZlVk80N01m?=
 =?utf-8?B?MFZsV245UXp0ajJZZFI0bDUyQVlYQ0RpVnV6VzdkQVlSM3lMcnpUT0tJakx0?=
 =?utf-8?B?QjlKR2hRbHpTZW1zQ3JNdE10N29tZUdLOThxdCtaOC9CaE1WV3ZsOGZXZlpQ?=
 =?utf-8?B?TXF6UDBIYkRoWVJyTEE3UDJhY2hBa0dyWE9nK0xiVERQVmZzZlcveTc2WUVl?=
 =?utf-8?B?ZnRWSzFvckR2aXhRdUNaMFBwcnd0dklGYXhoNE9QcGMyd0EzYlFiZ25rekQv?=
 =?utf-8?B?TE5wYlRvMVI0Vko3U3A1aDQxSEppZTQvdExvTStNeUNmbDZkQndINUF3L1Ny?=
 =?utf-8?B?TFdkN2swbUpmd3pnUEtmWFZtenQxdHlibU1KL2I4dnJrQytNa0F5M3ZxcXk5?=
 =?utf-8?B?alFPaERZZjllWmVCRG5YcklROEU2WkFEVnpnR3BTTFRLSmVQTlZGeDB6Wmxo?=
 =?utf-8?Q?EfSTb6/6eEGLIHa8=3D?=
X-Exchange-RoutingPolicyChecked: Bca82mOS05nGOHdSXi4xequldV0MH/wDs6W4P/2HopVNb+E1vWlqd81WnLXVT6Y9E/08Zz8K+zJPQgfk3WTlSq6RxHo8PLJ8CJaJRIemATqLUbr/FoN3e8qHvJzwAdGuiCH5uJxOx3++ioYLzFo0saGz2YQjPcKqbESCwIOWaahMYfRoCqpnFPw2bRdUTsOIKeiszclGP/KCq9KFtUdSQdmu0cgmZTLBCpSQijVg/pWAi4nnLF4iB0SnrvhgVkIpKRSfN+7SvFBK3qwukeljp6rGr0i/i/TRzSfVs6YSQbiqUBFKDsdnkeXvoGnBaqPc4S9CoO79hsitM8aINusFGg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88c1d233-917a-404a-4abe-08df5d10560f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:08:05.7162 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yIcUlCaRYMOmHy4s04MqnHlrIUO7SE5jvIau56vmnTV2KGZbpb0u1TN5+JGq9/O2G61E75kPTtdoh6isZlZhYEH/UVIw/d7BD7R0k72uzA8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+SKC3+DSjzYi
 bvOURPXFEXOYuSALO/S6c9VdYvLjy+Nz1sB5ON9rqgEujoN1V00wvFb3+ZIgqE1Q7O9Fo3P/8Bz
 tmtuQDQ5u3QR1EQfCnE8LOAXpfx98poUdPrj2gpG8Y/fDK387+KIYznfoajvNU3Vr7ERcDrXP2v
 xqYEVzxml/zCU2kqQq2c8LeB8IuKJ2VOdBp4my4+XBA6DiWhAmkuwzp4GGUhd9irE5v+qQG2fa4
 fCpOXe8kosEk9IIPPsCq0JV10HB0eJfuL1MmMoIWgMDHHtUyscPxcKz9W/KJYBHjrixq2s4xOcf
 FLbgCNieFnM8zuSHW3Ds/8HeDWDUYSEHImXHV/T5imC6FAyRApX1MeFC65SrVkJPN7N+QlcIpkz
 kXqVvBtcPbJG0a9Y4Sb9z3zSh/8hVS5qYbcs3lWwhoAmRhWvGOw6cUxojFehp2gYCuxlo/YeuNp
 6Rc2as2WLMdYfKlqloA==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b253e4a cx=c_pps
 a=9hhwatWKa7/vLw/BZzsOGQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=XSKUwysvmgW6RKu0TlIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: vaS8Q54bn40xk558cSDQ0YpYqVZxmNuW
X-Proofpoint-ORIG-GUID: vaS8Q54bn40xk558cSDQ0YpYqVZxmNuW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX/Y6QXYWgReAm
 8OWYKGGw6PCAtx6EyvPRN3DT4Sy+jc3CQTMean9W24ZheHgmq+diWhx2rIu+5aTxQO947I/RNsO
 2ux0333DI91Q2VSbkOaLl25BvYfKQOs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:16 +0000, Mark Cave-Ayland wrote:
>> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
>> registers, but this will change in future.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index f1dc7ac9a1..d6183d5f83 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -206,14 +207,17 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
>>       int i;
>>   
>>       for (i = 0; i < k->pin_count; i++) {
>> -        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
>> +        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
> 
> nit: pca95xx_get_regs_offset(), which itself relies on
> PCA95XX_GET_CLASS, is now called up to three times for every pin. Maybe
> use local variable(s) and just add i/8. The same applies to
> pca95xx_led_update_pin_input().
> 
> nit: The line breaks are placed inconsistently with the '+'.
Both of these are fixed in v2.


ATB,

Mark.

