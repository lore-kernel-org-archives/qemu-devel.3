Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BBB606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=I1vDWyOY;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Z+vFtqy6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdc-00066H-D0; Fri, 18 Dec 2026 12:21:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebda-00064t-20; Fri, 18 Dec 2026 12:20:58 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdX-00059L-O7; Fri, 18 Dec 2026 12:20:57 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFttfe4112953; Fri, 18 Dec 2026 09:20:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=F4iedMA15ZupvUJyUEtoOXzkkmk2Zh/yrqSGM3TNK
 6E=; b=I1vDWyOYjbYTNI8wl2RFQaoZafpq+F+wMTwYR2/qp99xGcGVnug3MK53D
 2U55yiDQvwNxWgcHRsdvIlpPor5DVOAsNkTY4VYb9tcu/INg2xIMG12jiFga6/8m
 D2pF8lXRU9p8VmSaQ6PnFmFmyjarEIBlAChKhOzmKkO7+JAxFWzmkDExpbpP+9sQ
 bu7W0nRizVqKGBNHP73XMW1nXmLiD/gnxqXJ7BVOZfPP6HPvhEdQ5jc3IozAJTVw
 3acSiLrUtOThjU7noqdGLyZrw22tC8EvvDmgT5dB6UVmwuHsseOsHvz2TjxSJMcu
 CDOapzro2kxB2JE8dkEFQh0TdM2uw==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020142.outbound.protection.outlook.com [52.101.56.142])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkvwu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nHgPUCCkqsg33ADRDe3P4TflDmX/Z6LTFGbsr+168gh7JvgqRuHggago82YTSnrBCfKjxFNFcwJ9MTNsG0FXed9DJeqZQhgmm+IT2rR6kugqWEKykcrXZTDt+HlpCx32vw/hCz2vrWp5JeHduQlHc+7WPa7ueF6nKdF14mtTIFl6uRSu2gFIqVZ06fjvvh3LfcR5p7z5W89OMgpxSRxhxrXljat6GHAMb68N7/PTh9/RRZ+IMA6dQIapibfdgWNjR5DxIKNKvPqNAmax890t+FxaL5/hRtrVi3Db8vRe+qIwjhgBEnOsIVCov3FYHhH/MAJFDOdrEZsGAdz4EoAS9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4iedMA15ZupvUJyUEtoOXzkkmk2Zh/yrqSGM3TNK6E=;
 b=se1oJKJfv1PjXWaNnwK5EmwkbIyu05LYh4G+xRKReXu/oM2YNZhnAkFlU33fVx8W1VKYUL//ZMsmJmPQ7kKnYEqLRKBdy/MBJcSqBo632r3de4+TtDnjoi68YP26hAUPQppiFGnl3/SAMLtBUSDG2GCMtoWqtWz1noh3E0cAvUz9raRkWdhv0R/LzNx6z+nezGMBEqL6IMMiRF59+GboeBg0gNIHGMBBbkK2uCYc701kZ8N/VDHKFH8ohNLsekoMEZEoCPVM9KfyT4MkSoh4fMzR9EhD6bBvZytfbTj4MLy6PNguf8BGfLYYw9P2YGHDCTK5FipEeVFwALIwWfzODQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F4iedMA15ZupvUJyUEtoOXzkkmk2Zh/yrqSGM3TNK6E=;
 b=Z+vFtqy6gPP8gH4c5sd2FNA9AHKlbfuW2ebC3Zau0wdSGCOaPv1qDSbRrf8KhO52/CwqTU0qLg+C33vlpRA7kIdggfKRUGr6WCrSY7eO4bdel8hlUiJlcs0okpxF9GiqmQCf5OUpmPh6d77XKW8i9/4rrGLhhwuDfWAGNN0ng88TIUY9utHP11ggqM4+FNQa5rS4RDz0gvlFwcunDf3VsvYRLpXfV9BmWKk9Du6munWcgdTyViPy/gzNNtW0QuBuvT5wYPK/OhlVXbsSvxQiH8tOc3DCxb7ibxdutOLIHLatMxnKrNFlEQEWFRfxEpSwj9JECVQWa8a2bI57SIM27Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:36 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:36 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 02/29] hw/gpio/pca9552.c: rename PCA955xState to
 PCA95xxState
Date: Fri, 18 Dec 2026 17:18:27 +0000
Message-ID: <20261218172024.793692-3-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0140.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ce::8) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: ecc6bebc-ba1b-4c7c-9eac-08df5d2b3aa0
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 8o7Mj3wUpy2Jw+M4NPy2owjEF1/4pckMxhmbr60gv5GudvUUnL41sFtG5wM7mbhLtpNOM2ExdzZuP1JrmdEezZz/E64umBUrCoMaHjAj6yaJfwDS7+JFs5AoSL/HQheuecOktzsjlW7Dsk3Pe9JtvA5cZLG5Jv1Usqv+ZMRMScu7lE7vGTwt1aDLzTthCZ7kZVG+bmIrkwODyYu4tog6fCsAZFuzTW0/1qMcQIqfLLYK6VUC2qnzn63JAU3YBozu9+9Tv4Vb4NQuOMOAfWTQlsifj8iwu6spCl8a+W9hTlLawvw/t486QXNE7/FmuHEktks96qdaVWLMUZNrzufEUz+cOeSAvYy0Vt77mIxepZhAr861NnQ439N5SrqDvEnnrmiOZq22POXtIbAekoU4OciddHcyb8+P9iE27uwwf15wR6mErUCnLcVqkL2YkO1c3lO4J0lzeF/7sEzqZ4VADrvAdkplXZlMfzSUhF3fboCSJilRNRGXEUfdqrFh1blm+VPbLVFZpFq37xJzZOQ+jKkH7py89YF0h4TLEGP4jLjZHIWTbOoVLzIqSzsDKsgRX5wfsbriSJD365tQNe8kFwVZmScylEYqgR/JlQNfTCE1EdAMis3kIuw6MpJI9uqcCqPr4dp1VUSAO1n0y/SJ3sWqm/mltR7StXeDcyERVsRuxbaa9NtO5utqUvfwFmPI8/KRi1RAzD7WubiTzHCFj/c1MuZn5uxjG+WZMlmpOUrn/oSrBSGpzT1z0U73NNgQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LyZKLouay4bs66KTliE+vWCb2FpasM/cqSm5FO3FC1bKXpfowfwI2xsYUUoJ?=
 =?us-ascii?Q?7Axs516KKYvEYafZ9yVo1am09D+ge55ju995euH7AZ1TeBabt6ArLUqxA1TN?=
 =?us-ascii?Q?VQ8gDyKmTAyxKRBU/VyZVlZCG+FUYlfAqTPF0gzP7omT4lVInAZuY6iXVSBS?=
 =?us-ascii?Q?ZUGwtAM9kia9jAWAh2yuGnKfwFiXbnY2CTxQT4o/vyDtHCUTEhkw3AZnogiA?=
 =?us-ascii?Q?yLC1yWc8la5B2KIPfK/xA+/1Uq4M9lhOgHDu+DPTiNuF7SBy90hxYVDS/IvT?=
 =?us-ascii?Q?uBHpzrQQC6395i4HB5BiMlECk4IZspwpnKs/VH33riHlwL1ryPgD/8a231qb?=
 =?us-ascii?Q?Sz46OB0/krFRkn/chLuJqj7ZyV3ZB4VL+J9aWL1esYP+AON9KS4SUHS+5Tjj?=
 =?us-ascii?Q?rwu8tPvZGAAHOd+Zrvhndvtqev9xtR7KR/KlQ7XubF22xQRlAnV5usjrtsDu?=
 =?us-ascii?Q?rFzJ/V9Hv0A4yiHO/EePVN/iLdy1wbTbvFWcs4gO7eJrjhH2722HkoQsLhZ1?=
 =?us-ascii?Q?noVCX6wSCeURZlFLeb3B6VmATtu1gCbQnkBM5JwAnjAjyKey42ATDLdTojIT?=
 =?us-ascii?Q?iUr/XgG8jzjEZeHIfWjfPbRI3o2cXJcUCFV3zrbA9lwy9hHhIQ6iVL8NHILS?=
 =?us-ascii?Q?jp0c2gQd1mjruZF8IIpJpXOctimJqfCrCy2a9vfrtW6VitahW80RrKWSvVo5?=
 =?us-ascii?Q?zAt0dHNiwJ41Vsy3IIGeI+kJRU542iewG8w1wnuY7oIOIxZkYKqVJg5yUYV8?=
 =?us-ascii?Q?8dghN4yW3wfUQAEd+syxZzb0DwlEeJ5NcqY+8WyrCuUzZMVXq9P+tBuvLei5?=
 =?us-ascii?Q?skUX5imGwr5rhNUE2qLHer8I45KymJCPG64j/K6AWGJZmg4XzbeRZ2nV5sa7?=
 =?us-ascii?Q?JCR0hNnVY52W9aJQcFDrz6lvo2VR5VpsLsX4ei5tMApaGwQM7i6oeoRjg/Tz?=
 =?us-ascii?Q?H5ishabrvKDO0/dJxIBYlLzoY+kkzJ4+IcPbaCWFgjLGv+Cy8KM+oh2psJrD?=
 =?us-ascii?Q?4ICqk3Y1UmH0Byezv6RGxvSal3TofVfDv+EX/prhRKfA927efFzO559h5Rxa?=
 =?us-ascii?Q?Fnk7IACp70XD9HEdrAmBwUphR7JyqEUuXx/sFzxqKBX0fFel04NSfdu/K4mj?=
 =?us-ascii?Q?Q1z+WQhohNT+PhZXdSMq5naSjXagP1BYb0XZNW9oVTnXZ7SUfp0fOJxys669?=
 =?us-ascii?Q?bjWmDFpPbxAqmv7VmZjYtemdA26of0CgKc3A0A9GPOso3cZtA7/BEwEnZVZY?=
 =?us-ascii?Q?gbnhB//DALl2YvjwalprNGM1DRbuJHdifKOXXWdE9dTuCfdr0NZGeDBj1SRD?=
 =?us-ascii?Q?KcW2SKLK5+95187gL8RJW11MT2V7sS2OoE54PP5aHqQVtR3JDi8jMoLk3LJa?=
 =?us-ascii?Q?wz2esiDvAYbXlKXto2wGE7xj7qsf/MZSDaRsIM4yn6CnuHtk5hhfneLWmUBG?=
 =?us-ascii?Q?MBfEe6xYdvmJjGP4BcPjXJMUAIVfITnqb/IJfqM879wKmDGJlKFGXmVg0+Id?=
 =?us-ascii?Q?2BJ+5i4V+287sw2gFHR+y6hRQSn961D5CIwR1KKS0FtWCuruDsYv8ONVT2lC?=
 =?us-ascii?Q?7YjdM6x9U+fg8GfCYeqesOmRvIO3YHY6m9itkPvAGBt5xqno1ON54/f5+64F?=
 =?us-ascii?Q?SIEw6NrF2jPywJArRyytV0Abny+wFS0XLyJtzK0AfTEXW01d7C6gHSstjPcU?=
 =?us-ascii?Q?F7SyTOQVZMyVO5FpU0rP7gUmWRFFv2ouV+9b6m1cO1fsID3Cwi7iX9gr348f?=
 =?us-ascii?Q?s7wZoHdCu29I7lOfY58hv4ANvbiGxH8=3D?=
X-Exchange-RoutingPolicyChecked: JFCpgyLwbfNcPHLkMpoUyHJC7NKgxG2uB/9Ct3oDYGgqJmdGcK82EhMP2xxDOIM7LuzQ+6r5/ftM2U6qWEtCVqZlptJTyh+71hTBA6shYEBQJsGcawT1hBe+4qlFM3ELSS3wN9fCdlB5lqEjDm00XzCQrBIiNOFbF1QQn5m3G7AIAAExyHTMkAYPuo3QbZFMVbhMXLM1QOC8gWljavR4TyxlgRzjFCHKUxPWTAzzD7EOxa/xVV17xFs9DRZs3qFGzG/6xQP0r1PrzOX6hqSV+WXfHgzE7v9NuPgUosy57alYRcquoHmQOUFohqsP/c/fm1mI9QyS/4At22M7pave3Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecc6bebc-ba1b-4c7c-9eac-08df5d2b3aa0
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:35.9792 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yc+iTlcOXFmg9aEFDVwsY7xhHFqYb6qoHObI9yBqpLM3QzqOzBBQuQpH2RkU7Va+mJzXx9Wmrs4fM37oOdyLNwGaCvhYMkNIj1diQFF8h0k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX8/PUfo625mM7
 kG54jPvrUT0KYsfHilWp+Y6bL/o6S/chp9AIL6Nr3XQQfzSys25JQnw35u18qVNfnQwcUNHJdb8
 gFSjx2N9ZRcI6KLxZmDUtA5eRojPqwE=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256b65 cx=c_pps
 a=O/EYF111MzuH6KO3ZCP4VA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=8DOkKrFk-xX3yQNyDGgA:9
X-Proofpoint-ORIG-GUID: WSz2NegtC6CiAcmPFow2hBRwMrSmipyv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXzQ8diNHmPCWf
 3xtqmIOyqFxq9InKaK6Nmf+5PtWiABk+YvEWWd5m6tHt8GQknWLslvuEKo+/LxmM32gdw1sHZFz
 3jd4CPyObQP3tix+Q20jaDuRBhOPr7TG+jTOMCgJO6FRqzSGWPWKmOPIiXYPmmTV+3uqRnyvomp
 DAUht5B4y8SfQAa+MFfoWmd6baqqKt7M3dFpaaHsPctd9FlgmXOFC0X5yG90noiEXUqnhulzNtE
 wQKQP326KSrzXSsdXFRo+sxJ7O+ZTGkuf/HJqZwr0pI+WoqE9l7AB7zTzwulhPQA4YFauEqQ8Bw
 ata4wp0xJzMil5WeGVSbFbf1ft9O5TdHYcN+zTIRRoFnQpO/yVc0C85GZEcywuQJLXSoX9Ffz0q
 xM68HJDDoPMNNPPCnWZinckLqSCr+Z5izl/+JiBqQsoptxv6vkMQDRopxF1c7j0wFA8bA/iTpWi
 SVQyLiPsbQKHuDFGzWw==
X-Proofpoint-GUID: WSz2NegtC6CiAcmPFow2hBRwMrSmipyv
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a better representation of the chips supported.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 60 +++++++++++++++++++++++------------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index b91fb6cf74..221091925a 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -31,9 +31,9 @@
 #define PCA955X_NR_REGS 10
 #define PCA955X_PIN_COUNT_MAX 16
 
-OBJECT_DECLARE_TYPE(PCA955xState, PCA95xxClass, PCA955X)
+OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA955X)
 
-struct PCA955xState {
+struct PCA95xxState {
     /*< private >*/
     I2CSlave parent_obj;
     /*< public >*/
@@ -71,7 +71,7 @@ struct PCA95xxClass {
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
 
-static uint8_t pca955x_pin_get_config(PCA955xState *s, int pin)
+static uint8_t pca955x_pin_get_config(PCA95xxState *s, int pin)
 {
     uint8_t reg   = PCA9552_LS0 + (pin / 4);
     uint8_t shift = (pin % 4) << 1;
@@ -80,12 +80,12 @@ static uint8_t pca955x_pin_get_config(PCA955xState *s, int pin)
 }
 
 /* Return INPUT status (bit #N belongs to GPIO #N) */
-static uint16_t pca955x_pins_get_status(PCA955xState *s)
+static uint16_t pca955x_pins_get_status(PCA95xxState *s)
 {
     return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
 }
 
-static void pca955x_display_pins_status(PCA955xState *s,
+static void pca955x_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
@@ -127,7 +127,7 @@ static void pca955x_display_pins_status(PCA955xState *s,
     }
 }
 
-static void pca955x_update_pin_input(PCA955xState *s)
+static void pca955x_update_pin_input(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     int i;
@@ -197,7 +197,7 @@ static void pca955x_update_pin_input(PCA955xState *s)
     }
 }
 
-static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
+static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -222,7 +222,7 @@ static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
     return s->regs[reg];
 }
 
-static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
+static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint16_t pins_status;
@@ -272,7 +272,7 @@ static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
  * pointer stays within the addressed register pair
  * (input/output/polarity/config), as specified by their datasheet.
  */
-static void pca955x_autoinc(PCA955xState *s)
+static void pca955x_autoinc(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -294,7 +294,7 @@ static void pca955x_autoinc(PCA955xState *s)
  * the GPIO variants only decode 3 bits (the command wraps into the 8-register
  * window).
  */
-static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
+static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
@@ -303,7 +303,7 @@ static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint8_t ret;
 
@@ -332,7 +332,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
 
 static int pca955x_send(I2CSlave *i2c, uint8_t data)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
 
     /* First byte sent by is the register address */
     if (s->len == 0) {
@@ -349,7 +349,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
 
 static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 {
-    PCA955xState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA955X(i2c);
 
     s->len = 0;
     return 0;
@@ -359,7 +359,7 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int led, rc, reg;
     uint8_t state;
 
@@ -396,7 +396,7 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int led, rc, reg, val;
     uint8_t state;
     g_autofree char *state_str = NULL;
@@ -430,13 +430,13 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     pca955x_write(s, reg, val);
 }
 
-static void pca955x_set_ext_state(PCA955xState *s, int pin, int level);
+static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int pin, rc;
     uint8_t input_reg, state;
 
@@ -463,7 +463,7 @@ static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
     int pin, rc;
     uint8_t state, config_reg;
     g_autofree char *state_str = NULL;
@@ -508,18 +508,18 @@ static const VMStateDescription pca9552_vmstate = {
     .version_id = 0,
     .minimum_version_id = 0,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINT8(len, PCA955xState),
-        VMSTATE_UINT8(pointer, PCA955xState),
-        VMSTATE_UINT8_ARRAY(regs, PCA955xState, PCA955X_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA955xState, PCA955X_PIN_COUNT_MAX),
-        VMSTATE_I2C_SLAVE(parent_obj, PCA955xState),
+        VMSTATE_UINT8(len, PCA95xxState),
+        VMSTATE_UINT8(pointer, PCA95xxState),
+        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA955X_NR_REGS),
+        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA955X_PIN_COUNT_MAX),
+        VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
         VMSTATE_END_OF_LIST()
     }
 };
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
     s->regs[PCA9552_PWM0] = 0x80;
@@ -539,7 +539,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
-    PCA955xState *s = PCA955X(obj);
+    PCA95xxState *s = PCA955X(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
     s->regs[PCA9535_INPUT1] = 0xFF;   /* All inputs high (pull-ups) */
@@ -580,7 +580,7 @@ static void pca955x_initfn(Object *obj)
     }
 }
 
-static void pca955x_set_ext_state(PCA955xState *s, int pin, int level)
+static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
         uint16_t pins_status = pca955x_pins_get_status(s);
@@ -593,7 +593,7 @@ static void pca955x_set_ext_state(PCA955xState *s, int pin, int level)
 static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 {
 
-    PCA955xState *s = PCA955X(opaque);
+    PCA95xxState *s = PCA955X(opaque);
     PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
@@ -603,7 +603,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 static void pca955x_realize(DeviceState *dev, Error **errp)
 {
     PCA95xxClass *k = PCA955X_GET_CLASS(dev);
-    PCA955xState *s = PCA955X(dev);
+    PCA95xxState *s = PCA955X(dev);
 
     if (!s->description) {
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
@@ -614,7 +614,7 @@ static void pca955x_realize(DeviceState *dev, Error **errp)
 }
 
 static const Property pca955x_properties[] = {
-    DEFINE_PROP_STRING("description", PCA955xState, description),
+    DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
 static void pca955x_class_init(ObjectClass *klass, const void *data)
@@ -660,7 +660,7 @@ static const TypeInfo pca955x_types[] = {
         .name          = TYPE_PCA955X,
         .parent        = TYPE_I2C_SLAVE,
         .instance_init = pca955x_initfn,
-        .instance_size = sizeof(PCA955xState),
+        .instance_size = sizeof(PCA95xxState),
         .class_init    = pca955x_class_init,
         .class_size    = sizeof(PCA95xxClass),
         .abstract      = true,
-- 
2.43.0


