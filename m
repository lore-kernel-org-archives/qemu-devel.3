Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41525606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=sXhcGvlS;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=tnH5TBcO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebds-0006IY-Nb; Fri, 18 Dec 2026 12:21:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdl-0006D0-Jy; Fri, 18 Dec 2026 12:21:11 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdj-0007d6-45; Fri, 18 Dec 2026 12:21:09 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvoKI2694369; Fri, 18 Dec 2026 09:20:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=bh1FGIQqCE1UlV7wd8IXF/sWe5AtyVBRpib+IdQtQ
 m8=; b=sXhcGvlSG0hFTVFdusFSuNFnoymKxZ1PqQWy9NmnMJtA1DF/noSqCCDiC
 toHMPGhUi2A7qHklFpPdZYgpJ2BzhfgEUA/kyCuUMELRv6XjvkJuECYUcSyDTmDw
 qVb32Q3lSQgCuN4RaWCVgBiJPYGZabx7dEM16Pdx6EMayhbQdegRy0+0/du3zXTo
 v8jYo2FxX98WmjQ8AcCsTH+AqDjBfAKJjO1pk5zjzy0J6SwQ2CYWuDfQT1NxPcca
 BTJ1pTVF7WVmwj8QpEaVdV4inVRgaqfJxkZgy5DOlAqxGXDOFGJ/Auw1Sn+dgcb1
 pBOT784VzvmLgJUwuD6jQbkDysvLg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11022125.outbound.protection.outlook.com
 [40.93.195.125])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcvbmu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hf2x6QIK4JC2vFs/o1Jvajkoc/opET/rqey77z4sIll4xOxzeZHYuJdmrJOBWc7nn6M2RWkKoC5dcvt525AXRkfWze9y0qhqpb7wKhvwttwkPumCulDhrV3YsR6ZaYKGjZHLUSEwzF3oqVVe8eNonAm7eIvR34QkfAiMYd0MWG9VCmu9xq6RM60sXnBJzHtiZ+ILOPYz3ZV8QmNYZJFJPCe0xN0mDIgwUa67xPL+8UPmMdcm2i/3yeJK8NYq++8Jftxcz4tRv8FaYg1Q+zDGRRzxXIjQ8R0nYZEATrcOUkj7zcD7s1dw9nvsA3sp/2n5mdlEdZegUlvJPmFaEt43GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bh1FGIQqCE1UlV7wd8IXF/sWe5AtyVBRpib+IdQtQm8=;
 b=m/Fm6nH16EypYo1Eb0AMfXZ3SKp3c3JNR1zYNR56rDLuiNHNMALbnbiUl75y0Vh0n0wW/5F/prdr14+2G0amSnDf14QZmdB3IwdylIK2pZdljHFaGpiE193O2LNLWYmrF8W2PjjMPfeDzfV3jZ574hwG+x7iUnCDKtfm/wXL5yItMtB3J1ok82HNI1xIApfDusZ/wdIOStfsrMWpMYOGrOmCwyyYJPcg5n1bAo3ghdzdf2Bc5/rTXuNkqf39tdBoG6odAuvELrc3Jo1Sbx4D2W4tP0xaDj2BoUEwI2IXhQoPNrUK8K/IF6ro8PE0hC0Y+Rcd3Dp1Rs5DLWKKb/y06w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bh1FGIQqCE1UlV7wd8IXF/sWe5AtyVBRpib+IdQtQm8=;
 b=tnH5TBcOTxUM9U8KdK7N4c1lbxDl4/L4a/CR59dpGAb4akZBMDohepln91mMcoUOmrBh2iEr54Pdn1Y75bSucCwY/wi6/oITy6sC2yEAPJ9eg3yNFaMQXdPnEDwVLXPeMDqe/TE0G23mgKsZdaMujppCbqT7B6dVF6ud3HldHxsNFyS2GDv6xaKwIepgi+17gOWLKVPMszSSS5K5HwebtYX5xJ9wgsms66fR0eTF6G/zwe2uzmS+00FgTUXQ53QC/9Xlaz3kj8Bf/YtgNcgkMKf/5v53FSFyMihiXbMTWQpazMCUogFEGEKlDsKZ+GR0ZNpz1e85vTv4Wjvwt7FjMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:40 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:40 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 03/29] hw/gpio/pca9552.c: rename abstract base QOM type
 from PCA955X to PCA95XX
Date: Fri, 18 Dec 2026 17:18:28 +0000
Message-ID: <20261218172024.793692-4-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0130.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ce::15) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d520f11-9368-4fda-f224-08df5d2b3d24
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: dJ1lFVQOxo1g71TD08j/hEKiwyWaSXxK/sRAKdFN2MkVt15U/QYNjma6cP6QdTIQUR1yhO5RuPOYDFMJp+fqkWRO7OZd807cPhDEqC+VpusN5di21FOifAK42FzMPJEjpLyehn7/kGjQ1Ht5Iew/ms5h2o9vk9ABwSwEZXWtlBb1WWpkxtk4yIIp0h//yy6KVvsV7uhsW2652+Q9H9wwcDw78lsGK3k+2Lp9zxsl+p7JAjjPHFMmz5IhptkzdRR06jEjQf9hoUS06a3EHOP/6gEjUIT1h/D58uxLNhm8uPYSpZfZsbhtXDeaIgHSW7HfZWYhbHi1Ys7JAfv7kUBd/aA8S2RAL8I7Su15iSiCrU78KEJ3TZmZB0LulPfyiRi1Yj8Eg5wKdhJI5HhrG0HGoFcP/HxFzE0ZvhhAtZTrt3rDGZ6ke5hVN1VUIf27VvqOY28Ax4GJEJtsOoDYkF3GC5vJT46NIGGNkAfDPAD/fucP/Rj+Egx/wK/qkmSYQP8Uhjqb698ZufIHPqVYcFZjHrss+1/N+iAsbiMDTSF0aqDTtnb44ztaMwSgZTgvaIolge35ndtze9nh/rvk/YS7HXvyp5dpkoN+0Ky4ikQO1ePnujBFYuPEaQXQ0eFRNeg7X3WLyCIm/j/okE0pVwyLWfIIOyvRJXd18cSWvzqp3MQTBXekYMvgyE3GrQiSGXn1krtT2mNjSELIxWaBpMpF38ep6MadKeQYSOQswzEg89ptTH6KchyFs5Bj0Lf7h4z4
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lL6jkuG5h+WV2RFuFYt6VNmf1sN/dG1tE9qYHNrwi2f3ajWsGWBxpQo0oEY9?=
 =?us-ascii?Q?FUfhh8eH3+wNxqhr6l2Ow5Os+kJLVSmqPQG5ia/jr+Tr9VRNPXx2FieOUa/Q?=
 =?us-ascii?Q?KACLpWUrDzsfCC9rBM9VhH9M7UbowIhJVXcYej5mEMsRQxifuodPol87g1zS?=
 =?us-ascii?Q?NyiEn/m2hSDqr4F7arDPSkU34CrPR6p1rfIExDmx3cBr6r2VbGuJEYxTVsTV?=
 =?us-ascii?Q?at1cVMFeiyhqvlwQHvsph8zbX3hGWll7AfCVQ0+CYq1M4ew+LbSGVJr4A1+9?=
 =?us-ascii?Q?u05FdpP3SCjAe+1624LloayYSOuh8Fj9Ur9mUyAmtqboJqdrsv5BF4ZWF7YL?=
 =?us-ascii?Q?x/NskDISYGaAx0CEeFrOMgk2g2orO+uhtZbBoXAjptWkhp0/jwEt79vbjycV?=
 =?us-ascii?Q?NFb4FH+MSsdGltkfLp+DghxU1cYj4Dd4Fp0MkWLS/3A7WyevNzdJUmplLDJm?=
 =?us-ascii?Q?oFyZvWRBzBLlj1jC29JCRl0J5kETz105CuR0BXMrlnd29U5z97QNVoSMk0ql?=
 =?us-ascii?Q?ZsPHELN3tPSa5Sq8bG8+AMkQRVA9MaAForR0EsgCyTxJLz+lxgf0amS6tbBf?=
 =?us-ascii?Q?6n8jHZNr1dWHTEAtLnFWdW6F0Crvi4qNatrGxHQfd1jbqZFkR33WG4w+bzmL?=
 =?us-ascii?Q?wgbEPOul6dduCPQaJImLOCHcHFjsOLPKObint3UgD2wiXVzn4jQLNVzjGAHS?=
 =?us-ascii?Q?drW59t0MUkuyQ6g06Ss+6o+lR2zCGbhuhDQm+8ys7WW0ufp2hCTwloAE4tA+?=
 =?us-ascii?Q?IYVpq0lO5QENtIGWZbpfpNuoPQrvxO6AK4J6oLk5sR0zaSgcK96tDwbxbezZ?=
 =?us-ascii?Q?ZNWT0r6iUxt5y+A18BfRlXZ4Fc6Q3EtXFqcvYaqsoVm4xOtyyfpue9qYWwpi?=
 =?us-ascii?Q?5ZwZrk4/wzoMS7gXdDCDSRE7iKMWBDEj81tcl61xcJ8LSwDRuWHvm1/ixWHu?=
 =?us-ascii?Q?MLDP1V+u53QLzTvkPabWhRl3qvJ43URZQRax4tzXjpoXT8epS5IqXyP5Pfx3?=
 =?us-ascii?Q?DI4x7kjKMni4n/Tp68vyxKornr59nXN9CUdRrnXBq9MTsGdSCikiV/Jj4nLz?=
 =?us-ascii?Q?ZjHQ07rGTtnE4X2Q0Jf9i+EGw4V5+2eiPQ3spfVccKyLLkwxecdgQgXI7ph+?=
 =?us-ascii?Q?KZWkQ7d7T2ypQrA7PonwgaeB0ICFv2tRMBebQryz97Emx4ZzXu+urdTVuovV?=
 =?us-ascii?Q?DyXNNAIo7CiMDZot2x7gX8mkf/CfrBBROHL33U76AKqr7TmttV7U4Ldc/yKz?=
 =?us-ascii?Q?pU5b/WTI3DdcyJSqA9PPpATtukioT5p9Jwhr8fcr8edRCj6yBU7oDCQi1qo+?=
 =?us-ascii?Q?rbmrbJU45SCdXuo8PrI4Gd/byRJYaiZav8uW1VRtEE/6nphdgiMg73iAs3UA?=
 =?us-ascii?Q?WQjS19l1W9SPPnMcsho1A5vyzGGNdkRYVZRWS2ARGRR8GaDPsH8inv6drjy5?=
 =?us-ascii?Q?1hNerYfxPD+CAfkS71vsZV8iK7qcZOVjVlFq+keTJpEmodsFf3Q1UyJodnQg?=
 =?us-ascii?Q?0WbR/5mG31yXPbhZX7BWxZremNkORZA0R7LLVyn0e2V7idgMB7cfioSoIQv2?=
 =?us-ascii?Q?7kZ10UqSwcLzJbvKGkSdrTgGUBiH/n1R9m1rVs1pKCh7oDyKdZYPa5oEtA/K?=
 =?us-ascii?Q?l7I6/8fIEnBIGqipG3Q9PrI7bSVjurbY+I1szmemURnN15bcOw7+z+MU6Gvn?=
 =?us-ascii?Q?NLfq8tx0biBt3hx0k2XRUQsPnW9evV01RsdN/2Ty+C6ZGUFa4u+hUgMoLBhO?=
 =?us-ascii?Q?cFJxVjgBh8VSYNuPjayhjr2bjKlIKj0=3D?=
X-Exchange-RoutingPolicyChecked: dyvwXh/p7ISUaEBvaXWBAb/9Z7LstEuBrwLlLnJUQtn9SsBgbVF5K/5OeJak8F6YaugjKvNOiRRZ80aZ2iAr/tuGuadUeNlS+LJvbMhAxbP5WVVYS8cjSurnHUMtLmoMd/QKszarV3NZTrP1UsUd97f9k21+I7zA8kI7rLTYVNwsTUDvccCcfHWAjjniPDhIdrbm4nGAbIiCjicVE9pzARJrniSPVaQI7VW1E6pgXixXJV4pVzh5leHQIK9CvAMez4B6yisaEVbIpLX6MDLKlafkwdsFSFJp5W77EzHUVzaipjpxVRptP7Dp6NS9BxYcR+fmd+i0QadwPFtWh8B4Vg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d520f11-9368-4fda-f224-08df5d2b3d24
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:40.5391 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3ixanGYRjya4ju/QOiMIS9mDRIZ/Z5Gn2tpvoq5F18q28FjQvGj3dLSFqWVDbSwYmLM9safshnne831govjE8qgcfKYyxSXPHVBRNqcjsSc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX2I10WxLF2Ugd
 +NwCU3WgtSNzD8lgvv7YG0aUSatFxrb8dTSmAwDZIDI1dA9OhgxtrqOHgH3MXR3yCazDqUPX2LX
 QWbmhdaYLJgBKZPc268bOGzS//U8vl07hbPwamEOF0PKqplTEdeKio4Gyl/wTT3yeEH89EqZvNc
 Kqb9VgHKB/a47WNW1FJq5+Y6GvnFxTdMZ8tOCiClMx3Xn1xH7G51CXA41egB7eN4PPkD4Ec69XM
 0ZvJXxBGUi2x+iJ78V5fJgcoKSYVTc4IR38QmZ4bwbIZRarBdrDluBQQZJUTaXpRx7K6MOpPtio
 kgDaPxxnKDPvlzpy4n6vRPGFieM6qhE5i1HHiNV9ZvMoyR9g8X4P7urYeIjC5sfXkaxBhj8VnfI
 lFYGGegS5wPwWOt5SW+YmCYbdrJBQrcyX8sM/y1HIjx2i9MeE/zkCZ7spCXLQy9beIijuzsTTgX
 rG4uQJXomsZqaNyR0nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX1sqN3gC5chzi
 skuYop3ujQDkYgJFqDOdv+iAL4gB3aAMNecToHMAQTkYNkejR8F8GghkmrfR27WH8PDq/brbZER
 OMxqrR96NMdwixICpUQQIwzqhHf8Rdk=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b256b6f cx=c_pps
 a=Cjv2mA+u7YWQeGlDvlytMQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=TPEigibNeT5aMA58iukA:9
X-Proofpoint-GUID: qPgIPSsig02KFOyfasdroR6GnQaX4O-G
X-Proofpoint-ORIG-GUID: qPgIPSsig02KFOyfasdroR6GnQaX4O-G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the same time rename the register constants PCA955X_NR_REGS and
PCA955X_PIN_COUNT_MAX to match.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 include/hw/gpio/pca9552.h |  2 +-
 hw/gpio/pca9552.c         | 91 +++++++++++++++++++--------------------
 2 files changed, 46 insertions(+), 47 deletions(-)

diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
index 5299c13829..c2aecc7f10 100644
--- a/include/hw/gpio/pca9552.h
+++ b/include/hw/gpio/pca9552.h
@@ -10,7 +10,7 @@
 #ifndef HW_GPIO_PCA9552_H
 #define HW_GPIO_PCA9552_H
 
-#define TYPE_PCA955X "pca955x"
+#define TYPE_PCA95XX "pca95xx"
 #define TYPE_PCA9552 "pca9552"
 #define TYPE_PCA9535 "pca9535"
 #define TYPE_PCA9555 "pca9555"
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 221091925a..708a9bd7e8 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -28,10 +28,10 @@
 #include "trace.h"
 #include "qom/object.h"
 
-#define PCA955X_NR_REGS 10
-#define PCA955X_PIN_COUNT_MAX 16
+#define PCA95XX_NR_REGS 10
+#define PCA95XX_PIN_COUNT_MAX 16
 
-OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA955X)
+OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA95XX)
 
 struct PCA95xxState {
     /*< private >*/
@@ -41,9 +41,9 @@ struct PCA95xxState {
     uint8_t len;
     uint8_t pointer;
 
-    uint8_t regs[PCA955X_NR_REGS];
-    qemu_irq gpio_out[PCA955X_PIN_COUNT_MAX];
-    uint8_t ext_state[PCA955X_PIN_COUNT_MAX];
+    uint8_t regs[PCA95XX_NR_REGS];
+    qemu_irq gpio_out[PCA95XX_PIN_COUNT_MAX];
+    uint8_t ext_state[PCA95XX_PIN_COUNT_MAX];
     char *description; /* For debugging purpose only */
 };
 
@@ -88,7 +88,7 @@ static uint16_t pca955x_pins_get_status(PCA95xxState *s)
 static void pca955x_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status, pins_changed;
     int i;
 
@@ -98,7 +98,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
         return;
     }
     if (trace_event_get_state_backends(TRACE_PCA955X_GPIO_STATUS)) {
-        char buf[PCA955X_PIN_COUNT_MAX + 1];
+        char buf[PCA95XX_PIN_COUNT_MAX + 1];
 
         for (i = 0; i < k->pin_count; i++) {
             if (extract32(pins_status, i, 1)) {
@@ -129,7 +129,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
 
 static void pca955x_update_pin_input(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
@@ -199,7 +199,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
 
 static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     if (reg > k->max_reg) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected read to register %d\n",
@@ -224,7 +224,7 @@ static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 
 static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status;
 
     if (reg > k->max_reg) {
@@ -274,7 +274,7 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
  */
 static void pca955x_autoinc(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     if (!k->has_led_support) {
         s->pointer ^= 0x1;
@@ -296,15 +296,15 @@ static void pca955x_autoinc(PCA95xxState *s)
  */
 static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     return s->pointer & (k->has_led_support ? 0xf : 0x7);
 }
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
-    PCA95xxState *s = PCA955X(i2c);
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxState *s = PCA95XX(i2c);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint8_t ret;
 
     ret = pca955x_read(s, pca955x_cmd_reg(s));
@@ -332,7 +332,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
 
 static int pca955x_send(I2CSlave *i2c, uint8_t data)
 {
-    PCA95xxState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA95XX(i2c);
 
     /* First byte sent by is the register address */
     if (s->len == 0) {
@@ -349,7 +349,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
 
 static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 {
-    PCA95xxState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA95XX(i2c);
 
     s->len = 0;
     return 0;
@@ -358,8 +358,8 @@ static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int led, rc, reg;
     uint8_t state;
 
@@ -395,8 +395,8 @@ static inline uint8_t pca955x_ledsel(uint8_t oldval, int led_num, int state)
 static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int led, rc, reg, val;
     uint8_t state;
     g_autofree char *state_str = NULL;
@@ -435,8 +435,8 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int pin, rc;
     uint8_t input_reg, state;
 
@@ -462,8 +462,8 @@ static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
 static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int pin, rc;
     uint8_t state, config_reg;
     g_autofree char *state_str = NULL;
@@ -510,8 +510,8 @@ static const VMStateDescription pca9552_vmstate = {
     .fields = (const VMStateField[]) {
         VMSTATE_UINT8(len, PCA95xxState),
         VMSTATE_UINT8(pointer, PCA95xxState),
-        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA955X_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA955X_PIN_COUNT_MAX),
+        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA95XX_NR_REGS),
+        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA95XX_PIN_COUNT_MAX),
         VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
         VMSTATE_END_OF_LIST()
     }
@@ -519,7 +519,7 @@ static const VMStateDescription pca9552_vmstate = {
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
     s->regs[PCA9552_PWM0] = 0x80;
@@ -530,7 +530,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS2] = 0x55;
     s->regs[PCA9552_LS3] = 0x55;
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA955X_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     pca955x_update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -539,7 +539,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
     s->regs[PCA9535_INPUT1] = 0xFF;   /* All inputs high (pull-ups) */
@@ -550,7 +550,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG0] = 0xFF;  /* All pins as inputs */
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA955X_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     pca955x_update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -559,9 +559,9 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
 
 static void pca955x_initfn(Object *obj)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
 
-    assert(k->pin_count <= PCA955X_PIN_COUNT_MAX);
+    assert(k->pin_count <= PCA95XX_PIN_COUNT_MAX);
     for (int ix = 0; ix < k->pin_count; ix++) {
         char *name;
 
@@ -592,9 +592,8 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 
 static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 {
-
-    PCA95xxState *s = PCA955X(opaque);
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxState *s = PCA95XX(opaque);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
     pca955x_set_ext_state(s, pin, level);
@@ -602,8 +601,8 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 
 static void pca955x_realize(DeviceState *dev, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(dev);
-    PCA95xxState *s = PCA955X(dev);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(dev);
+    PCA95xxState *s = PCA95XX(dev);
 
     if (!s->description) {
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
@@ -633,7 +632,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA95xxClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -646,7 +645,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA95xxClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -655,9 +654,9 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->has_led_support = false;
 }
 
-static const TypeInfo pca955x_types[] = {
+static const TypeInfo pca95xx_types[] = {
     {
-        .name          = TYPE_PCA955X,
+        .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
         .instance_init = pca955x_initfn,
         .instance_size = sizeof(PCA95xxState),
@@ -667,19 +666,19 @@ static const TypeInfo pca955x_types[] = {
     },
     {
         .name          = TYPE_PCA9552,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca9552_class_init,
     },
     {
         .name          = TYPE_PCA9535,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca95x5_class_init,
     },
     {
         .name          = TYPE_PCA9555,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca95x5_class_init,
     }
 };
 
-DEFINE_TYPES(pca955x_types)
+DEFINE_TYPES(pca95xx_types)
-- 
2.43.0


