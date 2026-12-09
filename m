Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB4A606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=PGkij67k;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=mlO7cTpk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbG3v-00044G-R3; Wed, 09 Dec 2026 06:42:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbG3t-00043x-SC
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:42:17 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbG3q-0002zX-UT
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:42:17 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ARwpg284147; Wed, 9 Dec 2026 03:42:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=jcU5LxxeUzUVQ9AzGtyA124dTUsaxn/cnDhHB97kI
 Bs=; b=PGkij67kA9M8miAqlNa+pj+e38BDFqJdVr+xJOnkcJm47qMftBEMREoHP
 WFAdnZZyr+WOjqQBTmXLePPfAUkjWuf3BNmAVLQCWfiacv/JHyjIiLRlGcVz64iC
 b4hDNJTwVXg/QUKpksu0Gkhdh3Y/tz/i1AgpT8dGvpnSV/0RihOTAeeaImDV6Qnk
 F/wEDwu0FaF+Jv2GT+Pht5BeTNagd1avUyrCbWoeB5ylILfwAOg/IW001fL2RL0j
 mcqKKzGv5ppt1IANdtZ+Y5l7vEbgrQNSf4SQZy/Qqe+HOH2fu93w9GbkbMrPQhh9
 1E2d9NPB3DMQaAPeA1neS2NNO3G7g==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022106.outbound.protection.outlook.com [52.101.53.106])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4je3s3cxe0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 03:42:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SnrdBAZ3R02GQLVl6rZ8lP9IECHuC/h9dkPm57cnz+5Zh1EF0sU4uk+XaNWgWdlUnIrxlD1suo4Sqo/jVMZS5FwGkuG7mN0gs5y1EIv+LhphEKmt+wyc/amQG9XdNiX0SsdzS9FeYoGngcUrJdHG8ZRHu/L4csUbUj6gGNHQAHrTRExMQ8OPihs6CEQNoPKfhsu0ZD2TRE/s1kTXDNtn1m8o6GxWZxt4vdXFAg2OIpkH3HR1WwDqM4IV5j9JRKzRc+Zy97NYwgrSBDssk+RFEMqn+YYmVli/Fd3AY7a4w37kSbML1h7m+IGBBJ94d6s4TsQYh3fapRezvar88/vQQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jcU5LxxeUzUVQ9AzGtyA124dTUsaxn/cnDhHB97kIBs=;
 b=tSZxmZuG7aE7DnmbrAa53fSig2l8/ho8OhEzCx3hLYWiXt/FZQDM9yhZJUpmnIc3PiVYCfYRuTwbXAyM0A7cKj37gpmY4HpkVwIczZFD8ZTL3CB5irxys6SkxhJnpimJmLJlFEAIPJj76Qhr/ZB5ZNjLAhxWkOL7FYDP+LlKsLRBNvNJjIYS2+K5+ztu1Ew30n6+5xo7lEAItEDhtj1rUG2sXACoryr0KH0y7Mw9PMnNT9NWxnl9czrp+fwN8gNSt9Mn0h1gqIJ9SzbRIf8kXydjh2gIQ75U6qvdoQvpTaNRKUVsoVzAJ68Kly1xzZ6ish0xHWXjmnlunGkNcos4FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jcU5LxxeUzUVQ9AzGtyA124dTUsaxn/cnDhHB97kIBs=;
 b=mlO7cTpkfylVBXT3C05fVq8a1BAYxizhvjH/v4ZPIrm5VDo+ZJRJqX0jJEfnplwMDQ3tYsoAxt0y3VFdTbO8Z0NJ/C04btPz8CQ1XDc5D5lYVfGh0430OLGoI5XJJUtRUK6V7BCHktYN2kiHsVQEIKE5Zv46n1t8hHbxpsK6IXNhkqpywx/1Lb1qz/bP8+b071VUeNQBg2EfGSJcX1Zp0f3PSLLQIGDwAG9QaorPyMUyYTcHh2SNa1DEFloGIUmikCq3pT2NuUS3FOztS6vPEh8CzFse5VTlWVeaDMFb4pmmQSTgzpTp308hhC6VVWULZlual6W2kku2CMREIAPUUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by DM8PR02MB8037.namprd02.prod.outlook.com (2603:10b6:8:16::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:42:08 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:42:08 +0000
Message-ID: <b2bf7e2a-614b-4695-83f3-3898d6247ea4@nutanix.com>
Date: Wed, 9 Dec 2026 11:42:03 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] system/memory: Convert MemoryRegion properties to
 class properties
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261208-memory-class-props-v2-1-f12d558dc98d@gmail.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261208-memory-class-props-v2-1-f12d558dc98d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU6P191CA0020.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:540::27) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|DM8PR02MB8037:EE_
X-MS-Office365-Filtering-Correlation-Id: f3bc27f2-760e-4629-056d-08df55e97472
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261009223027099003|4133799003|18002099003|22082099003|261022105027099003|56012099006|261102123227099003|261021133027099003|261022113327099003|261026121527099003|261021123027099003|261026140227099003|261022115727099003|261026135527099003|261028144727099003|261021135927099003|261021130227099003|261026130827099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jazcdXReocmUHstLVQ3swdRfBJf47UGiBNelgIZr9Xp9YbV7GUusLwA9eELPVYqCG0CAyCrwYa0OxksyZqsxUEu6Nodi+DYJ/8s6PWGu31IEDlk1LE3bgtNLGLYy/dd/rwy84holvNbvkmPY+EVXIQihceAx4+3zclO7+aSKgO+FUxMqtaT8821tm+CslEHs0P/PTvROdAoJA4fmRMnhs1SDUIdAhbTuR6V/WSwyQZFBL2YYCXK6j9QdumMWkrSQ5Qf54CeIIwEDDKrF37GgFNmFyKc6vnQAqMTk90zI9X927EqPjwH3pt5xzF/iSY9MdaMh2jU1avaMt7S7NOTODS/mkYevTdYP7/ez8AtBcsF8nq15JNL8Q0NHopPiHyqihcWjmGTJh5iX0pnicVZh4ZMa4vtF3JbZzioklByofFgyX+i01lBKU+o7YQgNnp4dIR9i0DzmYWk8kIa+z2cIztOkwbPOpz57CjviJOzV/YqvnltXcleofVzCM3AdeCFSkJLr6NAp0AQ0VkLpjW5+bRIFsNPmSk2zC5YAh8GsGTkAyiUafWjNs5ZnGfznZb6x5VavARBPZmNELbds/m6xO04Rld9YvTuUSkIm/opWHeQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261009223027099003)(4133799003)(18002099003)(22082099003)(261022105027099003)(56012099006)(261102123227099003)(261021133027099003)(261022113327099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022115727099003)(261026135527099003)(261028144727099003)(261021135927099003)(261021130227099003)(261026130827099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VDdNd0hzd3hsREhwOU5iVzJSTVl0YXpxZGowcFo5VVIzOE1LVnQxVEtGZ2lP?=
 =?utf-8?B?c1BjcmJQcUVCNFlXdE9JaVpCQmtKenJ3aVRkK0hLQzVCem5CT0YvdXQ3VUlv?=
 =?utf-8?B?K0J6WTNLUnVzVnBid2JhZDlsWVNleE84UlJXNnZuZDIvbDFrNElYYTV4bExX?=
 =?utf-8?B?Qy9XTWllSjkxWFBKZVRuc3o0ODE3b0x2NVJIVVR1eGFwVFpFUHF0bnZqRWRH?=
 =?utf-8?B?dG8yTmVvSDM4QlU2SHRMM3VFOVFxelB1UU1MY2pQb0U0UjZDRUczSGVEUk93?=
 =?utf-8?B?NDgxaHpqcDd6TzFzUWtVbXM4M21ndDdZQmZYR0J0czZKaTJDNjBvYk9NUlYw?=
 =?utf-8?B?cVNIOHExcVhxWHRjaHRKeitBU0prajlJR0Y2ancwZG1PdW4zbk5hQlpwbi9O?=
 =?utf-8?B?eEd2TW5IU1FzTEsrakpUajdBbEJ5QTJSY0d2eFcvTmJ4UnIyYWEwQ0xaYWhl?=
 =?utf-8?B?ZTdMUEwzUnBuTldtQlNtWS9iUkZaOC85NjRhWUhjZXBlemlNaTl0SEI3YXkx?=
 =?utf-8?B?YkJDMWV5M2J5bTNHUTdSS2dyQmpqWDhaM1FFeXdVVjhEMi9SbXNTeUFhZVpj?=
 =?utf-8?B?OHJRcHpMdXhQOWVhQXgvdHdNVEFvbWhKdU9SVnVhTms3K1k0NEpvNWN6Yllu?=
 =?utf-8?B?d2hrTEk1TDNLQjVCcE0xTkNvZHQvWjdHV3htTUJNTVFobkNHaXJSVmZsT2dq?=
 =?utf-8?B?MmRrQ2paQS9NWlBROVV4K3lnbE1uOUVVYUdWT290TGtlTmFZUktXVmR6ZUlR?=
 =?utf-8?B?akFFdHhmVDAxOTdnSEdmUE5wZ0dmVTI5VXJkek5sVWJEUm9ReUpaQVZ4K2Jt?=
 =?utf-8?B?c1N2aGpwWnFLY29VN3daK1RIZVlLUTFXeHJDNjVJM1FaTFlhVzk5eG1aeklD?=
 =?utf-8?B?ckZOcGw4Rjh0S0tiY3d6WGhETG53d3hTclVDNWNuMEFKbVg5RzlQbU1oMjA1?=
 =?utf-8?B?NzVYbXJDMzgxcFFaV1l0YjdvQktrbGJ6UitUbFgvME1kMzFBQlZEaUJHSHBq?=
 =?utf-8?B?NU91TXl6NEMwdjdhSWpCSHhldHRPUGt2NGxPUjEyN1Bmek9wWjhqd0ZKa01s?=
 =?utf-8?B?UlpjamxoQTFwb1Nid3FIeWVpdjJ3RFdUdTlJRTMweUJ3OC92S0FTY1hTVW9t?=
 =?utf-8?B?ZERRdFhDK09FOGFDMlE5TFUwL2xXcWJmMjR0dzJuTmRUMW1uV3BuVFFrZkY4?=
 =?utf-8?B?aFJrN2VxekVVOTJBc1pZM2FDN0JUN0loRktZc01RRnd5RUpzdXVMbXA1WDdj?=
 =?utf-8?B?YnI2L2ZJUWgzOWdBNkRlL1ZPWDkwbklZYkdpcEg3QXpTazczRFl2eGZkeWNB?=
 =?utf-8?B?V3hMSjBMOGZEUC9vWUZnK3l0SW5kejRDOW5JbnZvOCtrOWkvTTF2NE5pWlhP?=
 =?utf-8?B?OGFBQi9EUkVEakR5cWhMUTBPeUNkdWhGZzlxMkdMVXdsVlRtaXJVSzhzbmxO?=
 =?utf-8?B?MExlNFFFUkR1dDlMQjhEYzVCZDFuUUt0bWdJWXBjNytWUWk0NlUyQU05by9M?=
 =?utf-8?B?TGx4WEdFSWdUdjA5YzVZaXh1dXd5RU82NFpTVkdKajgwN0cwVlVWTXRMOVNQ?=
 =?utf-8?B?WmFjUyt2YlQ3OWxjT0NLZ3VSbkRMUTJzQjRKUDByMURWU1B2NnA4OGpNSit3?=
 =?utf-8?B?dUxxZjNBWVl4MnF6TVJIU2J1Q1d0Y0xSbkZkbWc0OERrU1p5SmlBaDkycUhV?=
 =?utf-8?B?cURUM3Ntbytna1dLYWQ1TFhMWC9tVlE5a0dJWWtwQkRrcEdEbGVlRUl1WUtL?=
 =?utf-8?B?MGd4MjBJTU44SEZTNFhpRW5sellkVXBKYmN6OHNoVXZpNmk2TGloZTEzL0tK?=
 =?utf-8?B?ZXVwazhjNTY3N1I2SnZTcnR1U0pQeitLWVZ6RFEzOXRCOThscXhqRWJ3c3dF?=
 =?utf-8?B?cmt0RzBjNE0vSGQ4NHM4SGJWZnFjNGdqWHB1M3FNdCtBQ2VOR2JkQ3plaWJu?=
 =?utf-8?B?NFBLbUNNWlAyUUJpd1I4YnFhQUhhNWdVZFVpbXJYaWpkK0Yxczk5dlJHd0tw?=
 =?utf-8?B?R0ZDc0RWTTc3aEdBdElWaFhYYjYrSWFMTVJuYjFmVHN6ZTB1a3NJcThQVGcx?=
 =?utf-8?B?WUlzS0FEcVJzYjZZS25ldzZzbkdQVWlDclJraCtkYW5RcS8xVGgwZDhIdXVC?=
 =?utf-8?B?ZStCem1SY1lYbkNDVytRSVVyS1hkMUdXS2JlWlUrNklQWlpEQzIwNXRCOGND?=
 =?utf-8?B?aWY2Z29lMVk0VGg0OGVuVkJCK1hpMFNva3NlektKdytMNk41MU9aeGRzWG5v?=
 =?utf-8?B?N2o4Q0NSSTFxNTl0dDRjSURyeWdPcDlNSU5paXBFOVpOd0JJK2hWNmdwclZj?=
 =?utf-8?B?R2JNYTdJOXgrQ2JJWUZ2TW1yZTJLSXRxTWZRTXhuYWI0M0l5NGppTDBhR09t?=
 =?utf-8?Q?JnmILiPtfrSNAJn8=3D?=
X-Exchange-RoutingPolicyChecked: OM7SFqCkUfTxiaCbaWj0tPsBQ1Km2p7YMhPIFWmh6fb0RtWzSv4gE920SwgS9L0sBOVbILXhfei6iEdoE743zk77l50dfzt3Ghs2F4zqqkNgFhliJuRcjy07sxzKJt8kiux+Vgc2e013rJaV5PybBFXCyB7hd1dBI3JclyAjHbId/vArJkuhtC5Ui46K6bN4NfyHyloPyG9jzpqQ+vbhMjnEjDunBay7SpZSTsbf8+/Ao9OUCAt+WNg2QEKm7sHIV5V3GsU3MxUoq0JhIlK8NxSAKXJu12zZm2odiOgXuZdERdNKaUxseRXAZc03GHEQ+HHLWzYYxxE0Z7i+D9JDnQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3bc27f2-760e-4629-056d-08df55e97472
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:42:08.2470 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xdNWfgGzyrHiBieLciJKa182Ux2VdfH926+oj/kgTWND6Iiohc1h8grA+daiVAR6r+9AbSoZubbRjIK+ipnmP92VlpgQAOQwob6WcEvvEog=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM8PR02MB8037
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX3lT5SCm7NKVi
 708aRf1ohmb8GHdrCASDDyX+ed1NA0lFXvDQ02A+13YhwfAT3Bazsfvru9fSrMtseXiikCYdOMM
 FucHOapCRpTNwwd1IMqwDS0G5Gf73e3/oUukDsiNEg9N4/lxUvNGCnuoVs+C5x3QqLFLMdyu9cv
 nbd23Vh6Ad5lr4cQv47dg8UPYJUlYz1XD1GKnC6xMMptJblaVtSKvlMIHE9f8KncFMBTgSA9QlX
 /Stmgop2BokhO3hGeeKqBN4AeWE91f5AFVA7nC0N0O7VKRZihofcfHLpi+KR3ovVQObXAxJ62QE
 cMFAuI5mVNAJ4jGDdWiphg+CpBXeyfa9eqhciqLmLaYcbjgt/Os2g0V07Kc6iKL7ch1SM6diaYL
 ZgCijUzPzbrWx4PcdASOSWpzZlteIEdVvf8pL0bfq4he9UWjJ3m1x6TEQ5jaJa0CaIWpIM1Q01X
 +w7kmxhOMSVJ2IcoyzQ==
X-Proofpoint-ORIG-GUID: rwkYEcvfF0ffpdvOIWoCiBlzD9iiLRL6
X-Proofpoint-GUID: rwkYEcvfF0ffpdvOIWoCiBlzD9iiLRL6
X-Authority-Analysis: v=2.4 cv=N5W8hG9B c=1 sm=1 tr=0 ts=6b193e92 cx=c_pps
 a=lgz4Zsbfm4nnj/Www8P8jw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8
 a=EUspDBNiAAAA:8 a=64Cc0HZtAAAA:8 a=m0zsnPaqvZ_MdwN_SyMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX1yKAfv2UTFNH
 SM4+Blf2CNrVv470KZZdCjbt6e5iJ3Q6psB1ZPk0XSiw/cVziOwZamrdoJ/NgW0mtFnYB6eBMLn
 eRZsBcG409tMrNytdKezHKJ19G55ido=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 10:44, Oscar Alejandro Sánchez Lucero wrote:

> Instance-level property registration via object_property_add*() is
> deprecated in favor of class-level registration in class_init (see
> include/qom/object.h).
> 
> MemoryRegion objects are instantiated heavily across all target machines
> (for example, 75 regions even on a minimal arm 'virt' board). Move the
> "container", "addr", "priority", and "size" properties from
> memory_region_initfn() to a new memory_region_class_init() callback so
> they are registered once per class rather than per instance, avoiding
> redundant per-instance ObjectProperty allocations and hash table
> insertions while allowing class-level QOM introspection.
> 
> Verified with the unit test suite (111/111 including check-qom-proplist),
> qtest-arm (44/44), recursive QMP qom-list across all 75 MemoryRegion
> instances on arm 'virt', and live QMP qom-get queries on both root and
> mapped MMIO regions.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Changes in v2:
> - Drop unnecessary QEMU_BUILD_BUG_ON() on hwaddr size (Philippe Mathieu-Daudé,
>    Mark Cave-Ayland)
> - Link to v1: https://urldefense.proofpoint.com/v2/url?u=https-3A__lore.kernel.org_qemu-2Ddevel_20261204-2Dmemory-2Dclass-2Dprops-2Dv1-2D1-2Da58840aa9cd6-40gmail.com&d=DwIDaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=0TCzeuNBeax3XDYh2YxmON0BPvTd40r3sbgUT2xbOqx6bl8sqJ08QoGaiaPSI9B-&s=pYz2rVYpGCZGmHnD9xO-TM28uNsL6wPkkwRcztdBwV4&e=
> 
> To: qemu-devel@nongnu.org
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   system/memory.c | 39 ++++++++++++++++++++++-----------------
>   1 file changed, 22 insertions(+), 17 deletions(-)
> 
> diff --git a/system/memory.c b/system/memory.c
> index 56c5dd6c8a..4c2c03e10c 100644
> --- a/system/memory.c
> +++ b/system/memory.c
> @@ -1285,23 +1285,6 @@ static void memory_region_initfn(Object *obj)
>       mr->destructor = memory_region_destructor_none;
>       QTAILQ_INIT(&mr->subregions);
>       QTAILQ_INIT(&mr->coalesced);
> -
> -    object_property_add_link(obj, "container",
> -                             TYPE_MEMORY_REGION,
> -                             (Object **)&mr->container,
> -                             NULL, /* read-only: no check means no setter */
> -                             0);
> -
> -    object_property_add_uint64_ptr(OBJECT(mr), "addr",
> -                                   &mr->addr, OBJ_PROP_FLAG_READ);
> -    object_property_add(OBJECT(mr), "priority", "int32", &int32_type_info,
> -                        memory_region_get_priority,
> -                        NULL, /* memory_region_set_priority */
> -                        NULL, NULL);
> -    object_property_add(OBJECT(mr), "size", "uint64", &uint64_type_info,
> -                        memory_region_get_size,
> -                        NULL, /* memory_region_set_size, */
> -                        NULL, NULL);
>   }
>   
>   static void iommu_memory_region_initfn(Object *obj)
> @@ -3650,11 +3633,33 @@ void __attribute__((weak)) fuzz_dma_read_cb(size_t addr,
>   }
>   #endif
>   
> +static void memory_region_class_init(ObjectClass *oc, const void *data)
> +{
> +    object_class_property_add_link(oc, "container",
> +                                   TYPE_MEMORY_REGION,
> +                                   offsetof(MemoryRegion, container),
> +                                   NULL, /* read-only: no setter */
> +                                   0);
> +
> +    object_class_property_add_uint64_ptr(oc, "addr",
> +                                         offsetof(MemoryRegion, addr),
> +                                         OBJ_PROP_FLAG_READ);
> +    object_class_property_add(oc, "priority", "int32", &int32_type_info,
> +                              memory_region_get_priority,
> +                              NULL, /* memory_region_set_priority */
> +                              NULL, NULL);
> +    object_class_property_add(oc, "size", "uint64", &uint64_type_info,
> +                              memory_region_get_size,
> +                              NULL, /* memory_region_set_size, */
> +                              NULL, NULL);
> +}
> +
>   static const TypeInfo memory_region_info = {
>       .parent             = TYPE_OBJECT,
>       .name               = TYPE_MEMORY_REGION,
>       .class_size         = sizeof(MemoryRegionClass),
>       .instance_size      = sizeof(MemoryRegion),
> +    .class_init         = memory_region_class_init,
>       .instance_init      = memory_region_initfn,
>       .instance_finalize  = memory_region_finalize,
>   };
> 
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-memory-class-props-6469c2a680c1
> 
> Best regards,
> --
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


