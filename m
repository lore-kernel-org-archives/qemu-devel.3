Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1A6606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=agK/rRwF;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=habF5cwu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfz-0001bl-2q; Tue, 08 Dec 2026 12:08:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc5-0006D8-TR; Tue, 08 Dec 2026 12:04:35 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc0-0006zt-UT; Tue, 08 Dec 2026 12:04:23 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekvd83649541; Tue, 8 Dec 2026 09:03:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=FX7xSaSUxEjhXCvpNQrVrRa0ksDNPZR2VfKpzcQRL
 Uk=; b=agK/rRwFlARFaWVJXF5eE+uDka1rWDa2ZlZo33y8/FvVfmnumnqV6EJCg
 2a5AomvV4GYTvLbb1lN0N/jm7K79ipgYkjk4MvNij430oKsZpVpVyGrzHNg5i4s3
 4HIcyTLYxoaTR6gu8cfvi4Ywgp4gxUJVj6oD3myRLMWnR9mh3NazGWTwYxLCjaxt
 mLDtW3R2z9KHR7fDeVlaRpqnlQEFLC8dgrmB+hqhRSFSVOH0tF3nfvbMSRIvYlOk
 E3LWv3Ig/gmzKgD9XN2ZHl/3Efc26mOkkF9CrR89gwN7HPGlXFDLUqLQ6MPHKy1O
 yIzXy9ilHMTGXrJxD5RwW85ILJzsw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023134.outbound.protection.outlook.com
 [40.107.201.134])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhart-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+26ozF8Ut7mvgFoOT/cAnCh+aGVUF7mk8Cfi++SRmPPsehtqR+PStzFq8BQwEwMv9MWznnx9npFmkaagy40NPNLlHhgNp8nPUTnBeXIt6zNGPfpPOaw5JKb4l+9BuePWBUU4Ug/PJEEZ/MRpEYLPjskddWP2ZeDadKqSjhrw0973LJCYkRc6bvGidVg3SFZnyErUAKAaWH6jPw3P4LPaPKclOI0ssbW6PfjOusjufIt73o4uCIBtZJ1R1ZmanAGv02hXJHaLcnjidU0ShBUfXll2x94ODqe63PLG9HkNhuCxbOMPB8qfQ3pbzNLFzL1eSBoLSRHj6d9r6zthr6WFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FX7xSaSUxEjhXCvpNQrVrRa0ksDNPZR2VfKpzcQRLUk=;
 b=FfX+ohtOh47sAfrM3BJwP4hfDFTApYI16OXdnb8NF3SZTl+iUIqPiS7xM+x8rPristwwyykcavMpZsYmH8vfl3JDdHMgCAJPjuLdKyTOecqi8kX4MMTZcDvvgd79wXSJdTtTGLJHMkjM+E7fPuDhFyl8HVlFv9owAkZBf1Hz9+JBLc9ZToELpCzf7ptdAd1YXk/lffOjk4HUatGHSNzpYc9EVOHHFmCfE3Abl7XduLcfnyg5gmNQYmYbuQDlFRvCFDytm0X1xZEFG3Wnj12S5ih3jX6mAvICCVAOD/R8VsIn8oK1da9DagMoYuuaNoTFWkitOvUAju6uWq5wNst8WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FX7xSaSUxEjhXCvpNQrVrRa0ksDNPZR2VfKpzcQRLUk=;
 b=habF5cwuRIVkuKeSiOICo5BoDKaGXzS6Fh0yqIzmPnmZIwFQoljwzq+N9uljiLl8wkx+24KpMQksOYCWbFFDTe8qGJapoM2WM7K5/0QbZfBE8o0d5exhM22tMmN6/vTWI2wwk+faU/0ADZjvri5cAS7+3Se3DPptNeFs3bWqHbNlRdKBpA06d9l4O8tK5vmxvb1Pb1sCIPP3UN6+mEfTeJVZ8yiyaw/pLntmNVvODlQhg8JFKof87tL72O+id9ulreyHoywOTDAylaVykJsMmernl7JD6CQoox6DFduZ6DmWEpUd4sH9LSh9XNaIbBRdzDhhciNjpbcT6x9de6CZwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:49 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:49 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 06/27] hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
 pca95xx_led_pin_get_config()
Date: Tue,  8 Dec 2026 17:00:03 +0000
Message-ID: <20261208170322.2021845-7-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0013.namprd04.prod.outlook.com
 (2603:10b6:a03:217::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ff52ff3-e11c-4dde-695a-08df554d3a83
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261022075727099003|261021123027099003|261009223027099003|261021121427099003|6133799003|41080700001;
X-Microsoft-Antispam-Message-Info: bTZKO+0flZvhln6utoNh87UqKDXVnTZW1V32g85ZnrtoQl3/XUANtYrpVbJojYo0dF/Ik6KLCHEp5BUq1/r3tyrLemKNQ/iuoDeHBQfhMd4FtQiVqD42awRmQy2vMzJ+RdBf3ElAZ5ybIQ2pLCsrWEZdRfCM+rN6DbM+PWpcJh4tIgBmYKfHB2UdY4PH+/ks1Ij59aD90zz83PG9JJKHnUzZJnEv/SSdGvrmea97dzth7T1ValYbCLyC0/8onxHva5PlLZ+qD11n8Gj1yiJprhFT8RlqbOesk8OpK2TTdRSwBAU5TTVPMs+T3YCNlaB3eIB8xdbWusXj5tucrbYWUZZNYyTfAq8zJxyL757D5YJNV35jxvsMtdeaIByHDcKqPpny6V2GyazaYoBZWB8NQC8ws2EhUKNbUhOEM6Ue4CC50+8+hkZ4i3Gc6/7mn9rD9eGRQiFW3CHkbm+mMoSnuco9GDIlvwAuOnxNFRqm0g0MRJPJoeEKuUxt92WjdToKj2dFeajxqDCy5gHZEgEBnmM1m+4DX+Z16BLqgN4r4yVFGGJEOAmhAtkpJ1aOG2QfoKZqCqFvZoNVn8xAJrmulfpOYfcyQZQTnNqA30xGtxvwK+pDqHab+Qrc5MBaORpxvghLNhgqVtddmbv3Y3FntHOpTODfFvTuWFlEqM8HxOC4ISQlSAdVd6a9KDb3vS58bZ4iue5sq99MHROJM9pkMoeU8rqkSxz9bUyBPxRSGzM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(6133799003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UFjreHloh5MJyT27Ser+E/ZE3DgY6V8ioFvzAmd+7KCm1vYogMPKCh6O90qi?=
 =?us-ascii?Q?0707Duvp4AI6iy5M70WJipAPX8BrXrDTG6s3yrmMTd6YjKAoivnogOvg/PpJ?=
 =?us-ascii?Q?zYJypU/C5SJx5Em+wKNmiAidhXvs/mIum4D/IuGtPYRAveVPnzg0n26EuBT2?=
 =?us-ascii?Q?U6++EiKz0Ba8cQfBCUYb6XQW6ELD3zyHB9R75wKzw75MJjzCrYtIh66+1VTp?=
 =?us-ascii?Q?KqWuzi/oqmlWhkoDkEd838qRwFX8G0vFuSSzvOomb2rHjzcakPWdTVqoBQNZ?=
 =?us-ascii?Q?8uv2cUQtOfIavmxvXSNV1Ibs5row+Dw2wm5a4Wh1VYJ58wR6oXdwON5K7KBi?=
 =?us-ascii?Q?tbbRoAQrZWebt2nIwf36goPaZPgkzMgx6l9p8vflxYKMP5fqbXePCen3T0eN?=
 =?us-ascii?Q?orSueqYjL2O5xZdBbQg8wwic8d3Evgu3RSpZBgy6IjpXqVGAO1Nl7Rj7EEDX?=
 =?us-ascii?Q?f6oEnW5feJhA2Eiq3CY/+RXknh9ASWxRR8YTCNxbvdJT6CD0a/kabFmYC9nX?=
 =?us-ascii?Q?7Ysr8zYgKXdK8GghoS88b/n8DO2QtNNRIIuSGj3WUF1DWzm7dO7F3Nfs0bNV?=
 =?us-ascii?Q?FrEpl36h9eFv2pW2MJZfLjEboowb6uGWpomBJ9Zq66wIr79yfo4331/ylFy5?=
 =?us-ascii?Q?+yCFzGp5lTJ+LO7y6Do/HZanYRQ6Da9Ru3ZjrkrLYPdmftFIXas70cePdARj?=
 =?us-ascii?Q?/KLJivufXE/PcL/xC3TMpfvkndWRTkaFf9fSzvDObm9l1KK9MaCfney3Q3uW?=
 =?us-ascii?Q?1w0XTLMV/l5ZDzf8QbWbm40aAP+pls4rZsobCTyDzIfitn9ffac1HHSmtcxg?=
 =?us-ascii?Q?wiJ5tBdt7RQHhFF263QGze+3JP9zp+1dKbotn1FPNSd6zPiaSgKMNDo8LU0l?=
 =?us-ascii?Q?3hS4PWW6/X/smSDd9ybikEjTyonaVYr1Evoy36ghNs5KnKqyaINbYvzfpmrF?=
 =?us-ascii?Q?5B+Z6G4hT7NAzXuSyC45T8+Pcq+nl0+ydYn9FF9roHeHoUF/bRZWi/Nx+XGz?=
 =?us-ascii?Q?rsZ6Fd7ZtdaxweRc6iZWwYrsJkN/gOUtOUuPG3s60qt5kozjAgEoXhY3ysd0?=
 =?us-ascii?Q?mJaUXE2JTh5E/sj0PH5t+of+BihO4sj5x5bVAswAR717pr5fg0kmcKvPcdwd?=
 =?us-ascii?Q?qCq9ks9mEj2kyX2zQjoydHW8/S6cycwd85dLN/7kokLqK2ac+OEWIjWw2CHV?=
 =?us-ascii?Q?ogRcNI8pKloZwHwYSeVe0Ztr/Cp6jMM0d2x8Glg4ELVT9jTuLuUB9QlGmKsl?=
 =?us-ascii?Q?5IIFdjXkVu/DHDrYFfpuxZ01P/DQMulsQxIvF+ZdrtFW0VSIEiZy1Nzffl6h?=
 =?us-ascii?Q?Phid2YoS0BA7KOvhmYKFza1a86RFfL6+i6EhnH/diNqnff+cNjlEEhWbSwx5?=
 =?us-ascii?Q?kDMLO91fb4yE4/HW/1EO6yU77nrzZEZvXtd8Y50JEijkyyfcF4AVzpImafp5?=
 =?us-ascii?Q?DLz+rgoy65d6QP6oJmAVYajirKmELSHYk3AdvPx83psB9ajSAvx8hW3IWBfp?=
 =?us-ascii?Q?wDpDC9PCH8pSSwJWylkXxw3jojb2cRq09oYIe2s2rZ9nq0oTjq57A36UiUNm?=
 =?us-ascii?Q?AOMvJ0tlahxbDEBlEYQctchG28iCS0cHxKG8rknhcqm7kTmIkM8oiPOcaMeX?=
 =?us-ascii?Q?PfZpAuAHSPBizVXvFGjmc+RcFon9w5SrIQPQBVMCOcdpn7RL5TIEDXlcvNp8?=
 =?us-ascii?Q?m424cE7kZ+c9x4QBkHoXUTTcS0bva5MsgtsXqdICA/pg1iuY3K2l/gwFbrIV?=
 =?us-ascii?Q?U9bDQFNlgazAwE7bb3+VfevXCjc5E2U=3D?=
X-Exchange-RoutingPolicyChecked: NiLknAjYaEePOEvlzqcAdWaqbi/kJqdkG9m6fDLNbHPKC33PJj6Ta7676kan0T0oHG1kkkwdGgoIaHDOnI3WW6mdzEBqhDV4KrD5QDzONJRVsh/IkfYD/MVkcxydbU1gmxOyaicre0r6TufMPxQm1TbjNdd+KmDnA6E356bV6VWaFz2HjGAEo5XLE8fIk54Qtjr19O7QahlF+UyN6KflWi++igW9Vgo1ikXBgc3nYQjBRX5eSyBxPqh5kZutpIyrxUJI3ckS07iHHVFNW2UB/Qan4lD5YhG0y3FktG3IVqhLMMbIYVVqURt38UD2WF2oagoaB/ODFpWtXFSUBWkaxQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ff52ff3-e11c-4dde-695a-08df554d3a83
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:49.3816 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nCzWDB0K0+sjvCy5FtCfdGUc/WIopB2MD5GMy4HWOwaTg3KiIG4cJYFSPDRPL0IswYhqS9mcXVkA5UerwLEatL4a6MPAXmD5Urf2tbjMWrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXwkY/fvQ37N2X
 UlIj0tUUMx7ZHx3t3NKbmkMdUyCVb7K1znyqATCaNPC6zPFFimJkj1aZItj835RC6Oifp5COyM7
 0ZHsRtFEmTUX0L92w26wbXdOo6sTNHE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9Ohp/uYlanY+
 o5E7ZYjhlff9euP3PLIvqylmeF8dHgiII/U54dPOWs177t7HgCvRb2xG6JAdh65OSTrdDB/OH6A
 JMDI1XFqy0lmZ9sNN6Gf0PzPpBNRcw5chegRz/ZKEtvQPqk76JIxTOdQN5t53G93yGCMKtZwWLV
 WDU8NRyXidujJ/WNu3O6qcCZQvvvsNkouIPOTn8MdYolrXmnrzqaF4cjvGB01joHKuWP2lkrNM9
 kfvmLUk7Zzbl+jGzn4s6GYPeW/SxDSI0Yttumm0/bTL2OYHnwCRHWK8jTc1ZS1a+LwPYSVfcVMq
 TyW3Stt3jpe2XcgHqv7i6mcMn6SOSMUK3pIqN+o7Cwk2fPWJsv6MJHRQ/KkIWQemq9wrvagB9cU
 SQBfYcw3oPpfYgg2zILUyHBW6YIm/iSjHqks7UBLQgLz7ET5gOEsVEOdjIf/DabB0z6Zrxnf33A
 1v+fqQF9XhSG8X/EDwg==
X-Proofpoint-GUID: s8vXdYEYY1Jmox1Rqgrw0m1tDmchrkVw
X-Proofpoint-ORIG-GUID: s8vXdYEYY1Jmox1Rqgrw0m1tDmchrkVw
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b183877 cx=c_pps
 a=1BOVGqFqTWJq7wXoTNd6ow==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=JeyfVy3tctrFR3ga8E4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

This is to indicate that the configuration is only used by LED chips and also
to bring the name up to date with our latest nomenclature.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 4b9c885045..12a2ca3248 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -72,7 +72,7 @@ struct PCA95xxClass {
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
 
-static uint8_t pca955x_pin_get_config(PCA95xxState *s, int pin)
+static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
 {
     uint8_t reg   = PCA9552_LS0 + (pin / 4);
     uint8_t shift = (pin % 4) << 1;
@@ -141,7 +141,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
 
         if (k->has_led_support) {
             /* PCA9552: LED control behavior */
-            uint8_t config = pca955x_pin_get_config(s, i);
+            uint8_t config = pca95xx_led_pin_get_config(s, i);
 
             switch (config) {
             case PCA9552_LED_ON:
-- 
2.43.0


