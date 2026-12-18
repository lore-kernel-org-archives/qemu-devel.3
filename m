Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CB9606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ZpmEXAIP;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Frqg9fVw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg5-0001bm-SO; Fri, 18 Dec 2026 12:23:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfR-0007wD-1M; Fri, 18 Dec 2026 12:22:55 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfO-00044x-9L; Fri, 18 Dec 2026 12:22:52 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuIGE4113720; Fri, 18 Dec 2026 09:22:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Twcl46rDAEMPyZkFkCPPlSq6rtSUO+CDX+KoVTiV/
 kQ=; b=ZpmEXAIPZYwpIr+t0HNSn6/1JqUH+tK9X0aNLnBAV2HKJ9nUasHwCw4CD
 JDeZjIiypuxYvVxlg3/P1aWKH6wqVsp+5aT9C1YH5kwvYEMssuY6873m+2tYCj21
 iSdHJDqQrlwbObZkc9Lm+ZpS+Hy2C0pVpejHs47C5uFzspAqTtVZdGXVe3ntNWHg
 /Q0jv01sd2FH8C6KS7ZoIFJ+/pYjga8CE9Z1JFHT27anvdWZEMFwD5WDNZKe3z3F
 R3wDFetfHRTowJY6RQ8v4vp4o3Ky+EjYSeRGNbcLGy4Pbbmk7OlcfqdXF2oASofN
 I4ovFMJssrtsH9F8Z4pNoKMk/tyPA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023125.outbound.protection.outlook.com
 [40.107.201.125])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkw24-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOaBxJAy840E6nJV0bAmlZiz0MHkU5XxP1g9tGTv66n8qUopUIwGna8Mn+NumEe3ddxTwS4A9QcA+uXroP7yEaoxzjH/daixxAky14QYw66s4inhc+CJcKFS1i+uCj/n4BMQud74eW3wKklslP4uomXHNkqGn9PL+gHNgrS7OGWyDG9/fx1D6Jt0Cb2IpwnXAe2qvIRm0ZSqF51Fv5kHVnUb05zbA2HmhJQQCykljyQh0TkFSled7dDyNytgutGHBVjpk9a/QbCPzD/xceN2M+PJ7U7CiR0wPocZpGFG+xEy+Mxgrc6ltI0koLjW/Xl6DrS6p2wnF7nSPo+86xnfPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Twcl46rDAEMPyZkFkCPPlSq6rtSUO+CDX+KoVTiV/kQ=;
 b=ZH77g41xVy7CJaw73eUjFZgr8FhG3CH7HC2hdBG/PpregC7YXD1ZoVI6hsZlhKUL9bL0MIVJBhpY8SPHjhrl5EUZX+vdXim0GDthtdJdFHur7WEsSruZlZVuocy0TSrQ6moZEtLg0jCNg517Wf7kqkLVhp0uzyv+E+oKq2f1Lw3xFY+5dd+t3mPPZhSs1n8YzIAgf3xuvhLMlWaGIFwHtb9OZv67uxPloO1Gm9N0WqgLI3slqLpFExWPFfyXnkHfPOO9P9jXmBy+AIYGEibQ2aNJ1tMB9XX+sX0TwugjChboO/tkONQ4WQiLu8AJO8umEBqlXa/DVJ5KYxgejmgDtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Twcl46rDAEMPyZkFkCPPlSq6rtSUO+CDX+KoVTiV/kQ=;
 b=Frqg9fVwZJhP0MY6X8mCy+xSSojWO4xIh8bXq/Lu0kBR5nEm/X5B8VK/NSRQh8ClI7nQal6l01+1rOEPiD1u0oco+ujESzBwy+qEtJDy2VRsprYRePgJXie1GFNvJZHj5LscofXobtqY5sFCnIOOTdxK2aywbLU9hQ4gO/eL7piJ1ZaAzckfC/DRoHP4H/YpvS+YOOYsS1Wi62KL7VEB9IP7uxUH7fKoKT3/00MTkLa6u2r4HRojBQZXpIZLdaYypfU2YcA9Idr0bQShm3Zzepeul/QR65Hq8U2m3USieCYLxqVq7igjvyNr7kpQgln3PIn1jZXcgCQ7g9TjUib71A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:16 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:16 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 28/29] hw/gpio/pca9554.c: remove old device implementation
 and header files
Date: Fri, 18 Dec 2026 17:18:53 +0000
Message-ID: <20261218172024.793692-29-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0395.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::26) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 420d68d9-b0aa-40c1-f222-08df5d2b7692
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|260925021311599003|261026121527099003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261022113327099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: Kr2yZMPfcBy5gPRGMwUYnWoh8s/u9Hq1KC75UfurYnF6Akw5VcOT8TuctrizGeWrnUtUevTgjYaH74BErVjSODbJEVv3TC0nXx8y3SKJL17nk6ROPGfd117LZ1rxOgOcdXeVurqxWXHPX5oG93cdxJnwmup+zHUTrxC0B3kEzSSdVlspvj/xoMz0nGaI6Uk9L95eDFdFyQCUN58p8wpLTbTSLJsgVpeRwePYt2hz8/zG4w3OOG7M74VXKHdxGkcgrwbxZWWUvsJSrhb1uprhvTPRyPj9eUGCvAb09StpPQRFdFSqv9Xwx02AJ0sMCW3NZsQuqIObyw1qS0zafG3+qmvpmLnNoI+AtXF0GjaAwQcBBvPfs6C38LYV5ckBXfkQ+2z/qllYo9ddDaBc5Scj1OnmAb+qTAr8+6fUGJeV5Jj8lURb4Q5GSuq7KOd1S65SxsEtGfyTBXypT5cDcrG4djxk3XJRsTP3uKP4KHdiAb2d71o2aqhfpQf1FQlmYnoI157qDxJ9ZkCp+QE0PRcuOLFNCJoTpnRjqyn275jUwWzKRTnE2/H/C+iNzZE2lFsZuWMgG+VXCWPI7pyn9M+JGMaGtFmDpeMqXFOP9sic/B8dQJvg7qweQ+9KkciSAwyF4y222F69lQbBjZK4btBiTVj/Qcy5pgAiXGjKFFyckccFuAyh5r69iYl4Ea+CX3Wf3jy3m2ZyrNoNROAwCVJEX8TLxNC8Pfuz+g/2T0Lz/kQi0N7m6bri4cD7sYCZr160
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(260925021311599003)(261026121527099003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GPRSyKqaxgBLri6STr959M34HZ8TU3nD/Q1RII3lpgy9yadWASBHQHw5F+OK?=
 =?us-ascii?Q?qZxdCFWf4bsoq8CqFdQqUaOyJXFZETrSp4Xt32VY/4a83Zeo6yb4E40GCImZ?=
 =?us-ascii?Q?DcagZegWX/eTeGhpiHPHllX8NRG74mliJ6FZsCK4mv6ypyxa9my6apvIgD4y?=
 =?us-ascii?Q?Q3rZ2um9VMJcndq9Imw/YyNEp7CdT5mdSTZFZ+06AIJ4ow6igKVBtArV9+07?=
 =?us-ascii?Q?+UL1JxZN1pt9gOe0bwyG6ORKt4C/DVh87g76ZmNzz96VMDoV8LTDmQ7JgXjs?=
 =?us-ascii?Q?mGjTvcDTj5cstXX7QWN+5XaqST+GeUOR5hNJ4hv7ahqvK0bqobYtoS4NyTzB?=
 =?us-ascii?Q?CtKpkeQDPXN6dfNM2dYN+eehKgYf5SlA7bLc3hQmytp4XpsJepzwsDDGEWD/?=
 =?us-ascii?Q?ZzeTHWg9sLQ9h9axhkEWkypuShlzPAwWaDHLnDbuOpB3a9GcRZyHIoJbJdod?=
 =?us-ascii?Q?YHJx4YecObBp2Zzd4FUlsQIm2xlId6WMRDFGYTMC6wjLiaA109TD2MkkJXwB?=
 =?us-ascii?Q?88C1ZxbAowyknhxw8ziKhJH+ZiWC468+d63pFN2XG11D0UnGXTiNxyDQq2pp?=
 =?us-ascii?Q?UZ/lIYhzCIDSW60+Pst7Jz/w2EF/Z4SZmm6mWhQkZvoBQaJHzphvN1A4GmL/?=
 =?us-ascii?Q?gOfnm/i+jMkK3huv8jbm83z7Mi5RGqa0zcBZT4q3RE+J7T+WI3IDIDqtRmbQ?=
 =?us-ascii?Q?d4F7iDTbs1ofu2899FQZ6cKXFQozCpRFvTH/GlWopKJQ30gRMD+UoZyCffdR?=
 =?us-ascii?Q?Q3pBk4mcx4+odg9Bh0aj9uo2xQ/xM3dgw7QmgoDIQnsIx4aPIZ6gmSnkSz+u?=
 =?us-ascii?Q?N8J/eDgMHZOZ35d37vTEMKK/yej/xoYwGR50Q8AXoBZsEo/TEl9s6HlTg6+V?=
 =?us-ascii?Q?/CtOUyBUvjIeGgYk1wM3csWdaRq7ZP5G/ymEylsvK4mw+6Otw4a6/wb4C/NF?=
 =?us-ascii?Q?vNP1nzWGdo/WYBeQr7AkSIWE2H8618uRPRqw+qFuTJ0fzj3v0QtKXmL1Tcuh?=
 =?us-ascii?Q?S8p634t5w04/G9jhvKaVaFHkm5s+u75CtDbkn+Fn3s0NigQTaHF+3QLzVH3V?=
 =?us-ascii?Q?Xr+oNbvHvPJLTrHVCGxLEOAGSZlBQoVVx7JL1pcuMdw62Wb7Y68cTosmHoGw?=
 =?us-ascii?Q?bB/2jnCNhYHfj1MLiQNYzcKh4LaU3wyZi1sJvp9Gel3R5dkBt09c2A9JO1n7?=
 =?us-ascii?Q?S83lKi5iSTbQUX+H742gAghnMsQPpwDTM9SBbe7GNd3T2loJzgJHdjrEiNR2?=
 =?us-ascii?Q?Ea8tjvrZQVGgprHMSHZLnXkNOncjWlU+txa2Fx1qxl61UR2FOpRdiyBg5F5S?=
 =?us-ascii?Q?Oshx43r5RVQvCXEKhXpqxQCBE4Y2Qnrj+VqH3hn5uGREKWHoq0IxIcm9TDuU?=
 =?us-ascii?Q?BmuGQxwm1ck4WLkiZfCTxpVBias8MIdWq6+K29260zE7gYbHvOjIKU6PcO+j?=
 =?us-ascii?Q?Nu0AFbcsQiufR7kkUpq2Y9dYnLAUODzzuyT9OeM1TJuLPyQcaZMFUi1oco4K?=
 =?us-ascii?Q?o2NEGKQMPN+mGxO1iVZRHCvz+slRjKoDoI6N9qYJg00hFGOTBSHPt3w1LAZs?=
 =?us-ascii?Q?Bs3FTn5ZqLZi4OQndM/b4g1JpVlchdVg4+q1f4aOSbUTwb9wQYm9rRtbE+fl?=
 =?us-ascii?Q?3NQ4aV7F+XNuLPHVp1ZVBtsTAAlkLCwcy4PHx+uWCJBTgxROg/4Y8jFlN8r4?=
 =?us-ascii?Q?FxBiCylymtr8VE3GaatLJd0zNenUxrN4nF1yy5ybLFcxH8GS7iQjKkMq2Grb?=
 =?us-ascii?Q?J03cmovTy3X8g7ZaFCBssx3Dss84gLA=3D?=
X-Exchange-RoutingPolicyChecked: lYTjsayCq0FkfFCn+43duiaMNiOWdPJnK2kV+CZ+cjR8ZTSE3mUop3f4GSwy6Cmme7vhK2/qNQ2XCAadPb5SXuK5aidhVI4ehlGETm93ChEHmRsC9kLRBtOZyFH3eATEPGurEB66meuuZYKWGeObE+T0jfnFxSOrSYdksHWpGLlxXktgzbuYV9Qno7V7lE7GUrFqoItmQ/2bo0QEdYrP/5lQszjAVURvD/Ianb8f0OXo58JilIDiUFXv5IxbchOu16uUoNtdND1bN2FjUVk5HxxjzbU+1qjLIeIKnMeKzhSlGNy2gE/Fj0o0G58/TWlgVFiiP8Cx2iM3udAiIU/Gaw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 420d68d9-b0aa-40c1-f222-08df5d2b7692
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:16.5447 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nImWkjmR5bqw8Jq+wjKacYf2FfFhJ7uUPnm35x8XQ19X7K7F48XtCuWCEWrnQOZZIkV8DojK94HFNoydM/0aszsZn/RX+5bQz2Qv+rrHKoY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXwNso8m7HMXGy
 xTodUT+lCB+M8aumQNBtszsRtUm5UlPxC2htu1Th8FD3VdluEKsT/S0aQm9QLz3WjkoBGenb8S/
 Iap8v2wEFqu/zxRwnVjf4F0qwxJx1K0=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256bc9 cx=c_pps
 a=g3nsf9Nys+dPEIjP5hMVlQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=eHD2BpAdMdAMUtAsYEIA:9
X-Proofpoint-ORIG-GUID: 2oWQNk5otfeBTB0KfMTOCkCUI5m6V9A1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5MiqSHrCrYes
 /z/t77QO8PeDkio5Ud2XupInlRtg6kFR2BZSAOoOUwkbzbxRNnZd4oKICTr6GQz2y4eGOArKtaX
 1bsUAzgi6ZsEI97LKl2C8SmBFckCKBMza0oyw62PAxGI+s7Q8K+ViGBOqa5DpzRZnggeQUSwXgp
 Uv82H8OhFomgsRrdq8Jvu0x9owPFQ7tq286aa6i7LtglMHWdUSFlIF1L7GX8WXa+rv7km8yTnqz
 SDpqEPYJ1Mo3E3ro395ZI5LcZpTov32YQ3Al2dp9EKfzyd5v0ur27dmyH3AAO1h8Et2LpKfeF4e
 jnz8Xj36BYjzSFj+hS59cag87JLP4jO1A2IwhKf7+tqrgREGcolJ6dViYc1Ua9j0kXBZGI+Ke1E
 HP2iFL2+FTsxM+YwILtiUGejC7OEAYWoQPVDssqARpZZO6dNobTTR9VCXBtybDuXBgjaDWyHGxs
 HQ0XnivD6lNBNDNzpFg==
X-Proofpoint-GUID: 2oWQNk5otfeBTB0KfMTOCkCUI5m6V9A1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are no longer needed now that everything is contained within pca9552.c.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 include/hw/gpio/pca9554.h      |  39 ----
 include/hw/gpio/pca9554_regs.h |  19 --
 hw/gpio/pca9554.c              | 359 ---------------------------------
 3 files changed, 417 deletions(-)
 delete mode 100644 include/hw/gpio/pca9554.h
 delete mode 100644 include/hw/gpio/pca9554_regs.h
 delete mode 100644 hw/gpio/pca9554.c

diff --git a/include/hw/gpio/pca9554.h b/include/hw/gpio/pca9554.h
deleted file mode 100644
index ac835371aa..0000000000
--- a/include/hw/gpio/pca9554.h
+++ /dev/null
@@ -1,39 +0,0 @@
-/*
- * PCA9554 I/O port
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-#ifndef PCA9554_H
-#define PCA9554_H
-
-#include "hw/i2c/i2c.h"
-#include "qom/object.h"
-
-#define TYPE_PCA9554 "pca9554"
-#define TYPE_PCA9536 "pca9536"
-typedef struct PCA9554State PCA9554State;
-DECLARE_INSTANCE_CHECKER(PCA9554State, PCA9554,
-                         TYPE_PCA9554)
-
-#define PCA9554_NR_REGS 4
-#define PCA9554_PIN_COUNT 8
-#define PCA9536_PIN_COUNT 4
-
-struct PCA9554State {
-    /*< private >*/
-    I2CSlave i2c;
-    /*< public >*/
-
-    uint8_t len;
-    uint8_t pointer;
-
-    uint8_t regs[PCA9554_NR_REGS];
-    qemu_irq gpio_out[PCA9554_PIN_COUNT];
-    uint8_t ext_state[PCA9554_PIN_COUNT];
-    char *description; /* For debugging purpose only */
-    bool hw_dir; /* Honor pin direction */
-};
-
-#endif
diff --git a/include/hw/gpio/pca9554_regs.h b/include/hw/gpio/pca9554_regs.h
deleted file mode 100644
index 602c4a90e0..0000000000
--- a/include/hw/gpio/pca9554_regs.h
+++ /dev/null
@@ -1,19 +0,0 @@
-/*
- * PCA9554 I/O port registers
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-#ifndef PCA9554_REGS_H
-#define PCA9554_REGS_H
-
-/*
- * Bits [0:1] are used to address a specific register.
- */
-#define PCA9554_INPUT       0 /* read only input register */
-#define PCA9554_OUTPUT      1 /* read/write pin output state */
-#define PCA9554_POLARITY    2 /* Set polarity of input register */
-#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */
-
-#endif
diff --git a/hw/gpio/pca9554.c b/hw/gpio/pca9554.c
deleted file mode 100644
index 07bb00babf..0000000000
--- a/hw/gpio/pca9554.c
+++ /dev/null
@@ -1,359 +0,0 @@
-/*
- * PCA9554 I/O port
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-
-#include "qemu/osdep.h"
-#include "qemu/log.h"
-#include "qemu/module.h"
-#include "qemu/bitops.h"
-#include "hw/core/qdev-properties.h"
-#include "hw/gpio/pca9554.h"
-#include "hw/gpio/pca9554_regs.h"
-#include "hw/core/irq.h"
-#include "migration/vmstate.h"
-#include "qapi/error.h"
-#include "qapi/qapi-builtin-type-infos.h"
-#include "qapi/visitor.h"
-#include "trace.h"
-#include "qom/object.h"
-
-struct PCA9554Class {
-    /*< private >*/
-    I2CSlaveClass parent_class;
-    /*< public >*/
-
-    uint8_t pin_count;
-};
-typedef struct PCA9554Class PCA9554Class;
-
-DECLARE_CLASS_CHECKERS(PCA9554Class, PCA9554,
-                       TYPE_PCA9554)
-
-#define PCA9554_PIN_LOW  0x0
-#define PCA9554_PIN_HIZ  0x1
-
-static const char *pin_state[] = {"low", "high"};
-
-static void pca9554_update_pin_input(PCA9554State *s)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    int i;
-    uint8_t config = s->regs[PCA9554_CONFIG];
-    uint8_t output = s->regs[PCA9554_OUTPUT];
-
-    for (i = 0; i < pc->pin_count; i++) {
-        uint8_t bit_mask = 1 << i;
-        uint8_t old_value = s->regs[PCA9554_INPUT] & bit_mask;
-        uint8_t new_value;
-
-        if (config & bit_mask) {
-            /*
-             * Input: the pin is Hi-Z with a pull-up, so it reads high
-             * unless an external device drives it low.
-             */
-            if (s->ext_state[i] == PCA9554_PIN_LOW) {
-                s->regs[PCA9554_INPUT] &= ~bit_mask;
-            } else {
-                s->regs[PCA9554_INPUT] |= bit_mask;
-            }
-        } else {
-            /* Output: the push-pull stage drives the output register level. */
-            s->regs[PCA9554_INPUT] = (s->regs[PCA9554_INPUT] & ~bit_mask) |
-                                     (output & bit_mask);
-        }
-
-        /* drive the per-pin GPIO output only if the pin level changed */
-        new_value = s->regs[PCA9554_INPUT] & bit_mask;
-        if (new_value != old_value) {
-            qemu_set_irq(s->gpio_out[i], !!new_value);
-        }
-    }
-}
-
-static uint8_t pca9554_read(PCA9554State *s, uint8_t reg)
-{
-    switch (reg) {
-    case PCA9554_INPUT:
-        return s->regs[PCA9554_INPUT] ^ s->regs[PCA9554_POLARITY];
-    case PCA9554_OUTPUT:
-    case PCA9554_POLARITY:
-    case PCA9554_CONFIG:
-        return s->regs[reg];
-    default:
-        qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected read to register %d\n",
-                      __func__, reg);
-        return 0xFF;
-    }
-}
-
-static void pca9554_write(PCA9554State *s, uint8_t reg, uint8_t data)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    uint8_t pin_mask = (1 << pc->pin_count) - 1;
-
-    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
-    data &= pin_mask;
-
-    switch (reg) {
-    case PCA9554_OUTPUT:
-    case PCA9554_CONFIG:
-        s->regs[reg] = data;
-        pca9554_update_pin_input(s);
-        break;
-    case PCA9554_POLARITY:
-        s->regs[reg] = data;
-        break;
-    case PCA9554_INPUT:
-    default:
-        qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected write to register %d\n",
-                      __func__, reg);
-    }
-}
-
-static uint8_t pca9554_recv(I2CSlave *i2c)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    return pca9554_read(s, s->pointer & 0x3);
-}
-
-static int pca9554_send(I2CSlave *i2c, uint8_t data)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    /* First byte sent by is the register address */
-    if (s->len == 0) {
-        s->pointer = data;
-        s->len++;
-    } else {
-        pca9554_write(s, s->pointer & 0x3, data);
-    }
-
-    return 0;
-}
-
-static int pca9554_event(I2CSlave *i2c, enum i2c_event event)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    s->len = 0;
-    return 0;
-}
-
-static void pca9554_set_ext_state(PCA9554State *s, int pin, int level)
-{
-    if (s->ext_state[pin] != level) {
-        s->ext_state[pin] = level;
-        pca9554_update_pin_input(s);
-    }
-}
-
-static void pca9554_get_pin(Object *obj, Visitor *v, const char *name,
-                            void *opaque, Error **errp)
-{
-    PCA9554State *s = PCA9554(obj);
-    int pin, rc;
-    uint8_t state;
-
-    rc = sscanf(name, "pin%2d", &pin);
-    if (rc != 1) {
-        error_setg(errp, "%s: error reading %s", __func__, name);
-        return;
-    }
-    if (pin < 0 || pin >= PCA9554_GET_CLASS(s)->pin_count) {
-        error_setg(errp, "%s invalid pin %s", __func__, name);
-        return;
-    }
-
-    /*
-     * Report the physical pin level. The input register is kept in sync by
-     * pca9554_update_pin_input(): output pins mirror the OUTPUT register and
-     * input pins reflect the externally driven (or pulled-up) level, so it
-     * holds the wire level regardless of the configured direction.
-     */
-    state = (s->regs[PCA9554_INPUT] >> pin) & 0x1;
-    visit_type_str(v, name, (char **)&pin_state[state], errp);
-}
-
-static void pca9554_set_pin(Object *obj, Visitor *v, const char *name,
-                            void *opaque, Error **errp)
-{
-    PCA9554State *s = PCA9554(obj);
-    int pin, rc, val;
-    uint8_t state, mask;
-    g_autofree char *state_str = NULL;
-
-    if (!visit_type_str(v, name, &state_str, errp)) {
-        return;
-    }
-    rc = sscanf(name, "pin%2d", &pin);
-    if (rc != 1) {
-        error_setg(errp, "%s: error reading %s", __func__, name);
-        return;
-    }
-    if (pin < 0 || pin >= PCA9554_GET_CLASS(s)->pin_count) {
-        error_setg(errp, "%s invalid pin %s", __func__, name);
-        return;
-    }
-
-    for (state = 0; state < ARRAY_SIZE(pin_state); state++) {
-        if (!strcmp(state_str, pin_state[state])) {
-            break;
-        }
-    }
-    if (state >= ARRAY_SIZE(pin_state)) {
-        error_setg(errp, "%s invalid pin state %s", __func__, state_str);
-        return;
-    }
-
-    if (s->hw_dir) {
-        /* Warn and ignore if the guest has configured this pin as output */
-        if (!((s->regs[PCA9554_CONFIG] >> pin) & 0x1)) {
-            qemu_log_mask(LOG_UNIMP,
-                          "%s: pin %d is configured as output, "
-                          "ignoring external set\n",
-                          s->description, pin);
-            return;
-        }
-        /* Drive the external input level */
-        pca9554_set_ext_state(s, pin, state != PCA9554_PIN_LOW);
-    } else {
-        /* Legacy behavior: force output mode and drive */
-        /* First, modify the output register bit */
-        val = pca9554_read(s, PCA9554_OUTPUT);
-        mask = 0x1 << pin;
-        if (state == PCA9554_PIN_LOW) {
-            val &= ~(mask);
-        } else {
-            val |= mask;
-        }
-        pca9554_write(s, PCA9554_OUTPUT, val);
-
-        /* Then, clear the config register bit for output mode */
-        val = pca9554_read(s, PCA9554_CONFIG);
-        val &= ~mask;
-        pca9554_write(s, PCA9554_CONFIG, val);
-    }
-}
-
-static const VMStateDescription pca9554_vmstate = {
-    .name = "PCA9554",
-    .version_id = 0,
-    .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
-        VMSTATE_UINT8(len, PCA9554State),
-        VMSTATE_UINT8(pointer, PCA9554State),
-        VMSTATE_UINT8_ARRAY(regs, PCA9554State, PCA9554_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA9554State, PCA9554_PIN_COUNT),
-        VMSTATE_I2C_SLAVE(i2c, PCA9554State),
-        VMSTATE_END_OF_LIST()
-    }
-};
-
-static void pca9554_reset(DeviceState *dev)
-{
-    PCA9554State *s = PCA9554(dev);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    uint8_t pin_mask = (1 << pc->pin_count) - 1;
-
-    s->regs[PCA9554_INPUT] = pin_mask;
-    s->regs[PCA9554_OUTPUT] = pin_mask;
-    s->regs[PCA9554_POLARITY] = 0x0; /* No pins are inverted */
-    s->regs[PCA9554_CONFIG] = pin_mask; /* All pins are inputs */
-
-    memset(s->ext_state, PCA9554_PIN_HIZ, pc->pin_count);
-    pca9554_update_pin_input(s);
-
-    s->pointer = 0x0;
-    s->len = 0;
-}
-
-static void pca9554_initfn(Object *obj)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(obj);
-    int pin;
-
-    for (pin = 0; pin < pc->pin_count; pin++) {
-        char *name;
-
-        name = g_strdup_printf("pin%d", pin);
-        object_property_add(obj, name, "str", &str_type_info,
-                            pca9554_get_pin, pca9554_set_pin,
-                            NULL, NULL);
-        g_free(name);
-    }
-}
-
-static void pca9554_gpio_in_handler(void *opaque, int pin, int level)
-{
-    PCA9554State *s = PCA9554(opaque);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-
-    assert((pin >= 0) && (pin < pc->pin_count));
-    pca9554_set_ext_state(s, pin, level);
-}
-
-static void pca9554_realize(DeviceState *dev, Error **errp)
-{
-    PCA9554State *s = PCA9554(dev);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-
-    if (!s->description) {
-        s->description = g_strdup(object_get_typename(OBJECT(dev)));
-    }
-
-    qdev_init_gpio_out(dev, s->gpio_out, pc->pin_count);
-    qdev_init_gpio_in(dev, pca9554_gpio_in_handler, pc->pin_count);
-}
-
-static const Property pca9554_properties[] = {
-    DEFINE_PROP_STRING("description", PCA9554State, description),
-    DEFINE_PROP_BOOL("hw-dir", PCA9554State, hw_dir, false),
-};
-
-static void pca9554_class_init(ObjectClass *klass, const void *data)
-{
-    DeviceClass *dc = DEVICE_CLASS(klass);
-    I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
-    PCA9554Class *pc = PCA9554_CLASS(klass);
-
-    k->event = pca9554_event;
-    k->recv = pca9554_recv;
-    k->send = pca9554_send;
-    dc->realize = pca9554_realize;
-    device_class_set_legacy_reset(dc, pca9554_reset);
-    dc->vmsd = &pca9554_vmstate;
-    device_class_set_props(dc, pca9554_properties);
-
-    pc->pin_count = PCA9554_PIN_COUNT;
-}
-
-static void pca9536_class_init(ObjectClass *klass, const void *data)
-{
-    PCA9554Class *pc = PCA9554_CLASS(klass);
-
-    pc->pin_count = PCA9536_PIN_COUNT;
-}
-
-static const TypeInfo pca9554_types[] = {
-    {
-        .name          = TYPE_PCA9554,
-        .parent        = TYPE_I2C_SLAVE,
-        .instance_init = pca9554_initfn,
-        .instance_size = sizeof(PCA9554State),
-        .class_init    = pca9554_class_init,
-        .class_size    = sizeof(PCA9554Class),
-        .abstract      = false,
-    },
-    {
-        .name          = TYPE_PCA9536,
-        .parent        = TYPE_PCA9554,
-        .class_init    = pca9536_class_init,
-    }
-};
-
-DEFINE_TYPES(pca9554_types);
-- 
2.43.0


