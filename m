Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3F4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=n6wabDVH;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=WzFqhrCQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYipJ-0005Eb-CW; Wed, 02 Dec 2026 06:48:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xYipD-0005D8-Ml
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:48:41 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xYipB-0006xb-TE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:48:39 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26qEZi597076; Wed, 2 Dec 2026 03:48:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Ccvt01+6Hzf5qo7Q25r5vr0CkV4n7mR3yHioQ3MVQ
 A8=; b=n6wabDVHklDVcY3HF+lJ71VT3XIPX4FkPK2ae8/neViUprW12C9mXk02d
 BnkjSkb/RFrf20anyGDgxiZTLbkRqIF9ZZExclyBWdbtfhY/eomcwqfYNPQQrRsA
 QWhUGDpTvdV3BaewCo2T0FlKoZwR43e906IujOLFuBbsJa0Nrgnv1of20m4Eo3Xx
 8KxV6R3yAgpZMNFvmdQmyN4uE3OfO/UwayiPC2VFCB0m6qh5TwTPmQBkUMuqGs1D
 UymoJ0vKPxRSKiaZgVA4ZiFh7uaU/xPeT0y3tLs1DF02nUcw1Kcb59dtR36K3deL
 AMkEXFEEamOnxkSJjQ4dvtJnxjkFw==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022072.outbound.protection.outlook.com [52.101.53.72])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4j9emvdwmd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 03:48:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GgDITeqAEuYCu/F+0EMcLQJ1vTpy9UyewfGWCdhx5eFuAqZH/hgVaj8Rla8m9EKfuQQIEW5ttHauR/KdMCwF9xZN888WtxiRrwiyhn5+HAs4f10VNNZuIl6m9OhbUDpxEFRDwjJxb4i0x5OZHF545x2/rf7rirfp3nc+bIXY3RK4JkFfpcL3l/kYh5GkphjE9yYfA/2cJwZAkOuBIf5Pn4inmmnhiaZLhJaVlq5p0oXpCalNIdLAkvm7mIUTJ5JhMQ90pyxkuRdGIuUIrHT3bu0IJBKlQufiatsFfx6RPosNflaO/TgBugjMtlU0sskbJVbJdqnZFW3xerWfmZAdkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ccvt01+6Hzf5qo7Q25r5vr0CkV4n7mR3yHioQ3MVQA8=;
 b=rmiACxoNOwFhk/pci+oTTuGZHnDPZclargQAZ+6MCiKyCfQvOgrnPcwNVPzll4hxRHB9amkl9xfhVUW0Ub2TrQQsZYBvzfPNy8k9yayp+O2o7JDlYkdT9zt6c4fpIkgr7gkOkQktOG2Ted1DL1XQqPB/5bOAkggpPDW5iOtjTBasSIYLqZPE2ANPqznZ+ii8wIAtPvSbyb2yfLcwQDqVgkx3EP83G4bteVsv1VulCdcIZHWOGraJ3SX3oXoxBWrrZBOM0zH+tk2Wm61BPTRKMUexjl7OyxsOoxgDzdfhqozeAQo5JAr3Nc92TaHDNyi1oGbMyaWB4g2z2btNC48nFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ccvt01+6Hzf5qo7Q25r5vr0CkV4n7mR3yHioQ3MVQA8=;
 b=WzFqhrCQ7Fa52D8xmEMF3hYDbrJNr6gGSAtaoWi7+lXHAGswwdz0k+6EiDbHz9PAeYzd73+xTTeVe0sXsoFrZgir8OhQEe/ALr+pwE++ABw63DRdlgbeWWeKHyP4HfCv2X2ZtIG8aZ3I3/niZUDnfavMUqmSp3XlT0AhzsnRzV9Ds1vHucPs6tatjNoH/mBl8i7A9IxkAXWYU+zO2IbIogUjkx7qVnAeiwrloTYNh1KBjjecNRJzn17iLnhsiyiC/MRqeMElZ0kxkQdfR/fyYb7OqjRlagnYrHbYSwKNeK4uxFx1ZG6MgxWfLRCoGM6IoCHdn8OFi43008YjRRdpIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SN4PR0201MB8743.namprd02.prod.outlook.com (2603:10b6:806:1ea::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:48:28 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:48:28 +0000
Message-ID: <62c3d8c1-717c-46ec-8606-08f95f83747c@nutanix.com>
Date: Wed, 2 Dec 2026 11:48:24 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: How to run the tests in tests/qtest/pca95*-test.c?
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: QEMU Developers <qemu-devel@nongnu.org>, Glenn Miles <milesg@linux.ibm.com>
References: <c9bdc876-1e28-4e2a-8f02-76f37746f56a@nutanix.com>
 <0BE01B87-055A-488F-AA79-04BBAA8A8932@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <0BE01B87-055A-488F-AA79-04BBAA8A8932@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P189CA0006.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::6) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SN4PR0201MB8743:EE_
X-MS-Office365-Filtering-Correlation-Id: 70af2ebe-4407-4f33-f04d-08df506a2e62
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102130727099003|261026121527099003|4143699003|41080700001;
X-Microsoft-Antispam-Message-Info: WRSrg5x3NgU4IK8W6+8an25dzDPVeYidrlyhbkHTFVzj63xms6p9K0gECvhfRNB5VISmmkeTKdNNgHEb6JpDH9/4Al7TUa6bI0OsG/LqkWXexsbuE1DSn4PnAluNUSXFk+H63vPD2KBTeNidepEYRSPJ2TSpCC7141eL9Sfec5zZc23Nn/MG+1FwgVZ9RMb+a+BKvbFYysHVwfTQ7sK8VmN6Tt/SAwqat2l0imOBZv/AtlOjigd1Nr6LWuZlcz3PWozTlssPll4MSA+Bcs2SOqF0FhQ59VYABqRRh/PJPaFBffIR/YlAmJJ1SDx/R1VrNQvxaMZN4oLtc3JWZHbbKX0VkMlzWiklRCqE1MxXGG5Xr7Si8mEdRB0jVoesSyMfXKtplxOnPT8EhSXoGnUGgE1FGCX8hFZAjEzhbN8gzwwtpTJOfyeHDSKvEDZVR1FOWs8ZY94o0FuybY4K9SWRKRXUb3GNxBAqwMtlm1XD3Jd3rsjs3iFGjq+q0y0I4Qz68Tl2D5EqGeL5eZX3rkn4Sw3MbAz10ITSzR6NQ8DoVI0yITTD0ta2kGZ6aDZ5OyjfijHLY2ELX7/4SPbtN2Kzdq1z4atx1vpwT+PTDFGY6/tzLDhvm8LOFchygOWiZ/Z8OVdCUOxeSwf0RM19hn2MDH/PjMOy1gXNwpBV6ayNe0MyRSkohHIct7cm2TrdmHZ6anHAhuOexiyK10R+x/SfAaCfUQDrvB4dPuL/SfOUy9U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(4143699003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b09GeWZua0dMcFFOcXJSWHNnUlNVY0lYQ3U4QzdTVXUxc09XRmladXlKdk1F?=
 =?utf-8?B?MElocDJJYmZXVnAvT293dkdPMW9GN2QwT0QwQVRDelZuRE93TGV6MGN2azZt?=
 =?utf-8?B?ZnhBcGE3UEwvM3pJUVczTksyS2pTckM0L3FKakxtb3VZMG9SNXlGODMyanNl?=
 =?utf-8?B?YXZQcys2ejFUb1RISS9qNVEzWDdRUE5QUk9XMS93cGl3dS85aWpzalM5QUt2?=
 =?utf-8?B?c1Z1d2ZzRnRuanV3SXJabnNXSWlUam5xMXJjQTcwL0hoK0NES0pCeDRYdURI?=
 =?utf-8?B?RE5YS0NacmhYL2l2c3FuNmI2SDgwTk1mQ0VheGlSZDArSU8zNXNjMGlhMGNq?=
 =?utf-8?B?YWtWc1dnL0owNXV2M0ZFeVB0NkhrWG9rMU9GZk9hZmpvTG5KTi9UV0IvYmdQ?=
 =?utf-8?B?MHlSdVBxZlAwbFYweklmL0IxajF1bDJXaHBRMHBjR3JyK2d1eit4aTJ4TmFv?=
 =?utf-8?B?SnMrY3ZSdFRKZjdzMGozTXNzcWRWZjdSRG1SVWVNbEh3QXJ4RytkSk9yanBn?=
 =?utf-8?B?R1g5LzJGZytmQWFMdGVSampmRmVuZ2w2bFN3Z1czYkk3ZitOS2lISnJabEYv?=
 =?utf-8?B?QkpNQjRjS2RKYVJiQ0cxaVlsaVpFL1lMeW1aYkk0VTZnVlJXTXJSL0FHc0M3?=
 =?utf-8?B?WFBISExnRzNpUU1XNGdLRnl4OG9iKzczcDVwSkQrWG9vRm5QSmhKTS8yTm5X?=
 =?utf-8?B?anhtd0FlSUJJWlhQZDdDMlFDZWM3K0pkTkwrL0JLT0pSSEp2Tk9pUGhhS2lS?=
 =?utf-8?B?cU13c3JvZmZxc3JVTFVPMjAvM2pMR28yWk40NXVlVUkxOUs3bzNYMnp2a3Zm?=
 =?utf-8?B?ejNKbE1jZG5KV21mUy9WdnFKMWpMMHp4NGIzaWtWRHRJUGFCSEVnNUsvRzdZ?=
 =?utf-8?B?VkZ3cUhURVhpSU81UHc4eENscFA2NWdCQzVob3dWVmJEWWlVT3YxSVNVL0o5?=
 =?utf-8?B?Z2pIcmFHK2VPUDZ5UlNnd3hZZEx3OWE3OGtTWHE1V2JMNEd4enMvNko2TUJz?=
 =?utf-8?B?VnNLZlYvZUpkY1BBL0pJbldOdEo0d3RxbTc0UEtVSU1HRWRobWxpcEZHYllv?=
 =?utf-8?B?NHN3aS9BN0lZcVY2NEVEVkhiQnVNaEhxdVcrdUtrUzFqQzBEMVJlb0RMQTJi?=
 =?utf-8?B?bjdBbVdSMXVUSUFTRUJ2a25CclYzTmk4TDFDaE5SbUUxZnNhWElCN05TSGRT?=
 =?utf-8?B?QW1jRHdHQTF2bExRTDdXZ1F2NWErUE1uSEM2VTlFQWtXZUVuS0JFQ05hM1Vx?=
 =?utf-8?B?b2FMLzhtUzJoSDAxTk44OStGeVRaSkJOWGFKTHNUODBKM2U5bHpEV3UzNnVj?=
 =?utf-8?B?ZFZ2b3BCMTR5OXhJcjRZeWVmUGc5a2xwNTA2MTA0L2Zqdkxzd2I1WHFiUkpK?=
 =?utf-8?B?VlZja08vanVQUWZPR1E2SkREREFaajZZU0k2Vlp0UWpZSUtsR2lRbWxoVFJU?=
 =?utf-8?B?clllQ0RhUjdSY3BIc2lEamxhTVVLV2ZoeXN0Nk9YZE9ZTCt0cVVwanNYSks4?=
 =?utf-8?B?eFdpeEdZUVV6NFZDaWEwSFdVUDJHU3pCQTJSMlhpNldRZGVLUTg3cytUTTR3?=
 =?utf-8?B?bE5NWkU4Qm1wU0YyWjZiUGZLcEFJSzhhOXUzWEVQMFdJSVdsdVVQSjgxSjBO?=
 =?utf-8?B?Q1hNNWFPRlpRakphTTR3cVpLNTdlaHNPSHV5VkVZSkZjT2FuTTV3TTROQkZz?=
 =?utf-8?B?d01jaGJ0RHZHbkxqTDdRSzE3V1Z3NTRvcDczYktDVFpGLzFWNmtlOTZzUnNh?=
 =?utf-8?B?ZDNGMWFpUkpkNjZualhFcm1nbE9aUjNEbWptYmFlRER1QUZmbDE0aVA3Z2J2?=
 =?utf-8?B?QktrK3MrRmlLdXNHNmE5TFltdGpiVzNYazBPZ0lzaktFQWc3MkxWRW5WM1Rz?=
 =?utf-8?B?R2J3NEJ5Vm5xeVNsWEV2TEVES2VxUmVVUkJtM0lScTdocTAvOGpQdnRuV1Jo?=
 =?utf-8?B?ektORTZuU3JKdUg1UlExQVE4bkNkZ1AxdUFiLzRKaFRESXN6UldJc092dW5D?=
 =?utf-8?B?TEp6UGlpaWZHYXF1b3pXUDMzZFdKTFF4NnFaazVmQ05NUWpleEdINDRsT1Bo?=
 =?utf-8?B?UnVBeUtKOEh2ZEtBcndQVmU0R1M4QTJZbEJpSEEzMXdESkEvOVMvU0ZHQUJL?=
 =?utf-8?B?SHdMWno4K2wrM3pJSzFuVlRId2VtTFFEYVZzT1d0VGZTRWVxVlN2bEI5UGhB?=
 =?utf-8?B?MG4yOUFWNVBXZkc1OHhWSklRaWVDRUFrTnVjdE44VkloN3Jta2JGT1greGd4?=
 =?utf-8?B?Wjc3STNFVEVLVU5TK0JLTVVLRGJxSlFVcHpmRWJXTm0wM0ZuajRFeXZuY1Fh?=
 =?utf-8?B?Nks5RS9EZWUzNzhLZmExNGpWL2VsMDZTZlRPczhRNkY0STRSRUxqYjYwZlZM?=
 =?utf-8?Q?oCp1FvmXcBbjGAlo=3D?=
X-Exchange-RoutingPolicyChecked: Gvxoj7T83WzGejdL64vbX/nrofxWAuA53zoNuxXWkU0Qb0kArp6etye5xva8O6yi4ucW24mZ+fiL0KDzbYhWMZNSbNGq2q2S7NBN7/AaxzzT+slSHom3/a3qdZ/xdbwfH13QwKQdtDvfmKk+PfQ5P0a5tUG4jZR9zG7X5EpJWGj90wkjF/ljj+Fp5LrNIemd6TTKK5M+cnwBaLbVkBomXZFVlvmyv1iIMwbja1Kn1aGGkn9ePBe3ETtVaI/eahH59Z1jy5mWwzOlQAC2um+xyPOgQq++jFTgPTeQKI8S4rT8G26R8iMXLUPP60+Jh3IiDEyk+SAU75irWXPl8CpSAw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70af2ebe-4407-4f33-f04d-08df506a2e62
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:48:28.7324 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nGrQbZakIINpchK5NfyJePF2OYbn6xIBra7wjgkCpFGaHOo4ONt847nx2D1IdnccElE9ASC8lqnFrFeclsoIad1Qfsvxc51voKJcmXJN5jg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR0201MB8743
X-Proofpoint-ORIG-GUID: iPWfHk55_dqG5qc2AVy5Pq6fXoXiLBbi
X-Authority-Analysis: v=2.4 cv=fbc4WEQF c=1 sm=1 tr=0 ts=6b10058e cx=c_pps
 a=INeTqmUF62tx7pR8qDg5kQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=m4DGfu23dOQbtE9RZuEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: iPWfHk55_dqG5qc2AVy5Pq6fXoXiLBbi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX+i+ufvB/aS/7
 z2ScZ5nmlrEQvpDBoSU6Ng5z/mz1oUUGyQWriwBiH7fQbcfPZb1z/3IpkfO2gqmav9paEpsdI0A
 k6ybQU0okvLw61HWyCCaM+pc3MITG77NVVbFuVQ+GHhLetlSYhhO5IorO326I6KyLJVKWsm7zyC
 djPRqsERpASMDwkAK66F/gtPf1qM2Nct2ihGfukTmlL2PC6nDACFoCe7cz6bUyBV6yhTuIEt8Ww
 kzjPTBsOJmQLqZ2cO9jPrvC9jcBJc/vWFiN/+Mp+eFbnV5DxlvJ0P7X3zgNP69iow5m5VhfkkzJ
 dOyUwMvbUjTtqeG0hTsW/wpTAod/MUbU+KrLAtVOFZ74qjoIyLUpfh1Ix2LI4gqaYFuGfiQwS5c
 Jt9CXzoAchAdoVg4xTp1mZfvXvRgASqR0JqypeVWHnHLhBB+ooczBfKyJ/7jELeJ2JS0RQa60aa
 zs96UCkJpNAnT6XGrIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX60hkjfMphpXX
 gpXx4IYsTB4L/tgCvow3LMPbAQ0v83LyRtlfJy0a7tca7SfWcTYjfPyngKUDwzh6XjcOmTdGtDj
 2Lk44jLpMsqzhIc4vOvGCwrAq/xE7F4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 11:25, Emmanuel Blot wrote:

> On 2 Dec 2026, at 12:13, Mark Cave-Ayland wrote:
> 
>> Can someone point me towards a suitable command line for running the above qtests for the PCA95XX devices? I've tried various combinations of "./run meson test" for both ppc64 and aarch64 targets but they never seem to get selected?
> 
> Hi Mark,
> 
> There might be a more effective way to run them, but this should work:
> 
> ./configure --target-list=arm-softmmu --disable-docs
> cd build
> ninja qemu-system-arm tests/qtest/dos-test
> export QTEST_QEMU_BINARY=./qemu-system-arm
> for tc in $(./tests/qtest/qos-test -l | grep '/pca95'); do ./tests/qtest/qos-test --tap -p "$tc"; done
> 
> HTH,
> Emmanuel.

Yes, that works - thanks! Looks like the key is to build a 32-bit ARM 
target for the tests to run.


ATB,

Mark.


