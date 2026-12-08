Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA95606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=POlneB7x;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Xd8W93NJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayj1-0006Nd-Pv; Tue, 08 Dec 2026 12:11:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycn-0006Op-7Y; Tue, 08 Dec 2026 12:05:10 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayci-0001JE-Pa; Tue, 08 Dec 2026 12:05:08 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjlSW167913; Tue, 8 Dec 2026 09:04:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=yQ0Qidr/+3qFvWsP0X46PSP4fCDSEhQDox7jjWqW2
 zc=; b=POlneB7xQU0p6lWmKf0cQrJ2GW8vaW9owDWWA6V7XLZfPyiM67MLftADx
 V3uqs4TqRWrjnri+EZgInLathwExqpLr2SlkYf+fIHubhDec5coG/I//LZyXcoku
 ijYTu2MlEIBcI5eJ4PL1lFKTH7xo8UOA0Di8Q8P7WG7Y5UGOMzwHaRf4H92kUoVe
 jS5a78TGVF0aK7oBvFlwA2Mw9wSu94dR/9ZDsQ3iPrLKmx2cTDXOOu9S51iTxHym
 mFXzag6D0RcJN1IElcBX+PSDHnpl0fVb+/Kt8YnoYoEDQYGQTk+qQWmNyUmPMxOT
 dmK1vY8HVtigAhF2n+NJVkm1h05vg==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020091.outbound.protection.outlook.com [52.101.201.91])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuq96-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lifRLg+yvUFiB0g1j7+vcqvkg3FK/ylWuMiL9ggtSCttWxyO2VSV76ss62DnMZi95BKCordCyWZB//keClkPDjMbvM6F7iBJgMkZzQybFiHUdCB4UHGGkMYd9ZN7VXHfN/0RYAdDAq5zQqIIHDvtJrEsBCCDaMFDJ4zYVZ3oL1p7uVhSjWAyNH04KDMTUenfuRxyt5A+Pt4irdf6MI3tzEsxCXwx0PIk9KFVFoTwKMYAYjI95L0h6GVX5Dyb6XoJClR2jkq4KRFXh9xX7JajCiaN2hWSB4epSVwNKxsP+6ugD7bPtkmuxHBI1NLgOZd5AFe+OW405jG0Tc2HaCRNng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yQ0Qidr/+3qFvWsP0X46PSP4fCDSEhQDox7jjWqW2zc=;
 b=htNyrOzHj1YYRHr46uCh3W7ehDyzqtM5xLF8rV4i79lk0PipQHqrkZ7mLNYR1HnTZwMaxzWREAJ0Qa8EdB6UkD11mwJ6vhT0svQKjg0QONh5UnUaTyijNu7dQwDYiAuyNqpMRVJ07H17woqSiyzQfvu7Y50i/U5OKCApKLslsDhf/fMQqF0i8MGH8GY8WqUJVTzF33F3esB4Os73DssPef87tyOs7S0kEbDngy7rRpgyOr54Dxxsqr18a/uJGPTgqBU4ekGiK0zQCVhROjGTO9ROwHu4TRq5cKuOQDd/bMpA9RyzQSCr5OyXmNXNyMB//N1yro6v5XHasMtH0xDWnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQ0Qidr/+3qFvWsP0X46PSP4fCDSEhQDox7jjWqW2zc=;
 b=Xd8W93NJD2Kb1OWOHptVhpZg2Iguif2hd7Y2eC2ZwZhfBoPGgiK2ygUWV8PIY0B+sRJ24AHMDF8tQBQ9MVB2CVo3iH8Is6RorabfLo8oLrsAijO93rLitvNoUE3eVU8pNR8D+NTCrvTyYAIhV5XoLcIl9wIvFEUfMyCko2KebydLXgcQQLhnL0a9lq3caj5THDRwrjh1m27EO3fOKCu6RPBDKtosMiFX0LstwHW+rfFO4aEMeHK9L505Rup7HdgDqG2gJlkvGcBw2MfmVHecqUPUVQ+DzXBsfN1KilD6qBA1+NmLyhjPlAeTrhFoKDI1v6R7OnmdsunDLvQL6+CtMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:25 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:25 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 16/27] hw/gpio/pca9552.c: move gpio class initialisers into
 pca95xx_gpio_class_init()
Date: Tue,  8 Dec 2026 17:00:13 +0000
Message-ID: <20261208170322.2021845-17-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0023.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::28) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 30cf88e9-809b-4024-180b-08df554d501b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: Ye7SJxnqPLTbvdB7mrMGuo2pyMz2mUHYHJ6WIf+qhJiVSBEeEjOYzeEH/7/KnBEf5pU9q9Ba3OUFQ+IuLksj7/RN48InyZhdBwQ+uck8Z71KNT8/wh4uLB6uQPLlgXOxLSRYyUjqnWD3BL7PrUOqFROKDpODYvzeeRutT1hfdHfwJcfxOAC5e9aznV/lzVZ9svxNcJFZ6uYx9k30Jgo3epGzJA+O+/mf3fCo3slfRvWGVW9J4fCt3uMcBS4lnvCSZaRD6cBHbjhlWaCcPoNE1SVonvtRQgJygVXEwaGJ74Zn/vaiHLRTtsJ6uGuld8dtBSnYlZ66CmN+43MUFt/LItwefxUuK4o2r5rAHDjPCaXrzxFqvKRth/DTqhRWTq47ysV7DosfwcP4eLe6kcnVL+g52DwvjAJUQbbb1niWETybmwmkQZM5Hv0O7rIMGZiyuefrioZ9hECnM675rCU9WPzJfm3fVjWOn68aSrnck8nl6XhnP/LpWIr8sQdYZdtxpoXvZpzBP2hVmTzqO46jD4rJbrwrSRiq+g7/tY84Gxt8Ucszh5M2rLtZGN7SBCsEsuvQZROi9ZzPX4chCzwHxYWsB6o2UnCzaA0GqSkep8MXJ7A/6dN3pWN0xmFzGdKWOqNAeP4nqOKMwjI3aAOrFABvjtBW0iAuDntc/LAkKXzF7SOzC2a1kJNAKCPedTbUOkMnytazkfDjA9GmNY0YWEl5yz9XDtiDqX9zXB1oiw4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?M2jbgS1Ad1H5W81+1ri8FPJ+Ap7nTUNjYaSxSKkMjv0V1RDtlLkP9XWx4C7G?=
 =?us-ascii?Q?/aiIKPR0Y4xDMtTQS2AMsPkBMR9HlA6BPbZk8i7XxJaSLrLoWQIb/X8713g5?=
 =?us-ascii?Q?Q+cNZTzrF1yntG3nha/p6zpIZ5ceWmwkGMWT+OWB8VzD4xt8cWvCTAMDOwMT?=
 =?us-ascii?Q?xtYr7xNEPrCb0eu8l8VwfZEWiPqQghCoxu7+qdYp/AqRp0l9Iu/FT8RPQNf/?=
 =?us-ascii?Q?a4rxZ9Iv6tJpjKR2V6HBW77eGVQCPKD0EElSoSlvmpNnvqa5q+RWpu/PIq6r?=
 =?us-ascii?Q?Ko3J95+Nx6FjoH5HSUmTuTtV1Ejq77dp4W6LfBBDOZW5K86dNrj4/MWmnF2E?=
 =?us-ascii?Q?Ili3fTRmikGvNACKvJdz3KxSDpb367kl5N6ElLJ/2T5rri6ySWBvewuMMFpo?=
 =?us-ascii?Q?KcG0+PBN6u+Y79ml7j5uf6ceB+9RQr8GgYMy06YouJCFKvBO7qBsHYEv0wY2?=
 =?us-ascii?Q?bnivxeI3fo1gZjp6LQpClgRL6Gz+nWVjhpcvDlzvRM93fZ73KRhXBB0fWOdW?=
 =?us-ascii?Q?trNW9H0APNzVIP5jtQ8CQBSRvyDWZAo2I4iMrtep0gYIF2euh2vIxBU0fibq?=
 =?us-ascii?Q?qj0ZoatrMMa9NVhmSVAZz+nb9bK7a872KrkbOQ++kRqTQE//Iwc4x/dyQXkV?=
 =?us-ascii?Q?rzTe54O2ryB88dkRvh76VSkgpPkpwrrf8ODaWvSJ/EfRV99bdTP1cevKhi+h?=
 =?us-ascii?Q?3wAe8nsMRtsofQaBqWeJSHyx/Noa48UfZOFGeJxR+LwjyfOpLfsqrgrB/Qwa?=
 =?us-ascii?Q?YVgernEnyByy9sLSuzi0Avx/3vNkZoBMlPvb0azuT/6a9wg0STmFIEeShh6E?=
 =?us-ascii?Q?jsQgPA2pTZWEfLI7KNBs0YLFMSR1hzS7wRxaeu07UNgVxE7l9N1H5ZAnmW6c?=
 =?us-ascii?Q?tvAIeqkEP2bvTzECCiCCJTNFzBm+Cl43hddsf8X8ZNmwTK5PfvLfychxcqgP?=
 =?us-ascii?Q?L3QrV47I4YWWqTVUTCoEdQAA2WQgfaL7J/HR9FbUJHwVQjZ89piIScYVMnUb?=
 =?us-ascii?Q?7jmzrK7iZRCViO0Pf9Hh98hmBHRqV6BKnH/sbmK21oy52XlZlPvv0ZBHKHql?=
 =?us-ascii?Q?qwi762beTxPE8FeFWr75jlwAcWhLaxdTIUgAD+npB/o+9+8yyRuH9xTWpN39?=
 =?us-ascii?Q?V8H57CttMQfrT8qBMl3obWDgg7AKPFOT9fiC+j6rG5UzCHg/9gGH22FbUny9?=
 =?us-ascii?Q?jkxCxSa7Dihjq9bXC3rnUsv4bSdrMz1a0Fs+HMc2V6s4kKvqlYHQGWvpJdCS?=
 =?us-ascii?Q?Y8fiaNXnM9WMXQJV4W+szUhD/CNTwVSNx0F7YGRSickSaGvLxjoaNeGxF4q6?=
 =?us-ascii?Q?4suKm8PdqvSte4fIqstfwNhI6PRvQ85AsQ9jS6pO4LqSaRt1W78Gf9w4C4OX?=
 =?us-ascii?Q?jlkjO43eGimpowGTeg5pzvaESMbqx0hMYlohgLlRrV+qXoL7d+gy/u9b88sM?=
 =?us-ascii?Q?7/lRi6vKP3tfg6guQHlEv5RQW7MVBrIIu1dT0IZg8Hu0pUA5g+qD7fbe2kYD?=
 =?us-ascii?Q?sUcI4fKoUAG57x2q9zM7uRS6hhxtrZrKx2Y6h79id8RsS6AxH0RDScyt6I4E?=
 =?us-ascii?Q?2SZFMkxZ7+B4f0Pi3lxtiZbe12VGgSoCVp2qdPGCSRF9JTUWJCKnqVx8eu0Q?=
 =?us-ascii?Q?5JwKdkzK/hhv0blg9oAyft5uJwc8d/NDWwwzUpZLL8z8XDHUvCJT/F5keQyW?=
 =?us-ascii?Q?OLk+0a4uy0o6XnGDwAbCPqb10iPi8qBYWga4ffXBEJiLxOHixVgW6KNG46zl?=
 =?us-ascii?Q?9eJNqeam9ZSujt6WFeIfaWghrlvA87s=3D?=
X-Exchange-RoutingPolicyChecked: jq3NUsdZWUEphmRWKA7bVnsqUUeAUI6AsMkrv0CgYQip9Li52QXPGIK+m3cJm1Qsyn3gEIqk7zLc4JxdnDzdFxH67oHuYO7IgEiuP5tY3ncAmISU+ryBkbVtJawR1/HZ5jrgDqZoyFnChCWcpDgW6f3Nx7Le118yT8+0UBXgLFdeKb1VarWxyUWlE3QenzfMGji9FrnELaZoAWRH3Ml05Fof7OPgK59vUNWhW7RJy4L3fBmKTJHQlmpm0gLMAMLz5nl1lKfrmH/Oq7RYYg/gqRSaAZKd5Wc97jd9oBw20Up5jG/B28cuS+uCgQtGR2bMFprTPzlJOnAyvkdvpCvqRg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30cf88e9-809b-4024-180b-08df554d501b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:25.5835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dk5w8oDSI1nNSWX8rlDf/y3MErbLcubNV/TAp5dE1fP1KFAQaLDp2VTIjHINk3rnsYdpcb3w2Zk+rv4dk+dEP14rSNRgSuAO4OHHHkS8Vps=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXwUHe02Y/y6ED
 sF1dOlppqvaRNxMze8f7T9XKKZcZLliYqeAEgfJn0i/2ckE2jT3gM60k8KqPCr5gfmUNGgVAa87
 oOctz8UNVheGffGFiWXRx1S+D6cfUDw=
X-Proofpoint-ORIG-GUID: 1wFpN0d-tKIco-5ugzCvlgMEXjoRKNLP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9Bg0cIzbOajb
 S+ryR9O3hKudAx7u+tjk1f4XfXd9ytSAQRblirLrmGVg6K8CgDOc3gcLhEsor73VvdpGQLaEdg6
 F93MSyyzQiCo7oAP+bijpTVZlbR53AeOakrIsksDr2ohdzcvCalycSqLy9hOs4jJHpVJGkDrWrP
 4BSCgUvT+nrpE5jortGq23fL/uamdseRhW6ytgqGl5P051gHjP9oebYtyAm+9cR/DXjdALvEShV
 t3+o+rv+bolg8i7quZ6SE748OrVyAG0OADguCvmTfuQ7uvt+ahy/TD7ObZ6raUhWMiPEQqhFKCm
 LekkGluT6EqpL+8n3/r0gE/LeiRzqAo4dySqlXRoNXSo5loOakJ4dS64aoX5vrWHX4dJhiEKP7B
 /cVfXb95TrduDv6TJBd18gMfWXPYO2D09yYdIB4qKNUpqVhuM9VLFjoh1vY4++b0o2q+smDwFSy
 eGaBQqPSFKD8VQorjZQ==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1838a0 cx=c_pps
 a=XRAB2LWAunOdTDivPrw6VQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=y3-mk_EYyZESg4nSBMsA:9
X-Proofpoint-GUID: 1wFpN0d-tKIco-5ugzCvlgMEXjoRKNLP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is to make it easier to implement other PCA gpio chips in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 08afe974ac..66cbdbd54b 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -689,6 +689,17 @@ static void pca95xx_led_class_init(ObjectClass *oc)
     pc->update_pin_input = pca95xx_led_update_pin_input;
 }
 
+static void pca95xx_gpio_class_init(ObjectClass *oc)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->autoinc = pca95xx_gpio_autoinc;
+    pc->max_reg = PCA9535_CONFIG1;
+    pc->read_reg = pca95xx_gpio_read_reg;
+    pc->write_reg = pca95xx_gpio_write_reg;
+    pc->update_pin_input = pca95xx_gpio_update_pin_input;
+}
+
 static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
@@ -722,11 +733,8 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
-    pc->autoinc = pca95xx_gpio_autoinc;
-    pc->max_reg = PCA9535_CONFIG1;
-    pc->read_reg = pca95xx_gpio_read_reg;
-    pc->write_reg = pca95xx_gpio_write_reg;
-    pc->update_pin_input = pca95xx_gpio_update_pin_input;
+
+    pca95xx_gpio_class_init(oc);
     pc->pin_count = 16;
 }
 
-- 
2.43.0


