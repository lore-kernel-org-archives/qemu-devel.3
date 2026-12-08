Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A1B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=TGGcw8f4;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=e53b4il9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayjI-0007uo-LD; Tue, 08 Dec 2026 12:11:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayd6-0006fb-IG; Tue, 08 Dec 2026 12:05:30 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayd3-0001V0-EX; Tue, 08 Dec 2026 12:05:27 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8ElQ973609227; Tue, 8 Dec 2026 09:04:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=T6QiwehVnsHpAeODQ5+UF3v2sR7iAR7fzk2Mbc3Nt
 PE=; b=TGGcw8f4sZmX/X1ea3NV4d0ZVWxFrAtS3TyQjow9BdluaJsdzDy292772
 HcBaMZ7jv5gcD05vyc/gxlnkU2Xe2oii1bARkT/BnrGwsIX+V9POGrjTXNdKc6Oq
 JpjEKpZ6MqIeaJOnuWT/j69klivV5ulLRzjbQwasYOwfL7jBYyV0KF5WUaW/OF/7
 YvPcSdpe3EHEl4+VOFGWqMVSc5L8crVrAlYkWMHGHMM+tmrU8rRVBrmCPtTLnVKF
 vLWO/Z9CSBdxA6/uNdG1wXlKMpQpCDCw05IEWxkalzAs71idHxgRbtpGSlgAhzTe
 i3REG9c54YXKQb83uWMZii2gLoQwA==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021090.outbound.protection.outlook.com [52.101.57.90])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jedqm9aqn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mgbCfWwfyKATOCwFcied/132gls668w9pFkBemzHQApgiIbdGhLUyTiWzZuj0tDAiO4o6MIFiGBOw+AHu43EFuTTvyGb38bGxN7LqlUh2K9KHHr4VDAlBPdDtAGJGEPrG7uTewo4heZ7Fu8X5l05NsXd5L2DHXUTdR/G2k/cxLyEr05BIfc9XK6YuWPxb/MJUvhkLUdVI/OXyp8efap9ApamfKRDrWNtd6xOM5y+UTkAxRC1L6wG0+VJpP0s1iuO5jda7M1YBGJNPF0yTr3cY74FUt3cKKXZgtX+0tCWXIgGiYbmY6jL5e1cQz5wOqp7oFx5rqDnCwTl4R7ByPzeFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T6QiwehVnsHpAeODQ5+UF3v2sR7iAR7fzk2Mbc3NtPE=;
 b=jrLbYYbxlIw45kzeKgSUS33etoDRPbx3fTeIRWrorBdrba1+k4MOPpqsGCEwSnPQ95YlwNTlk9aPj3f+0q3tHm40WSNINopzB67dPbH/F+yhXzlfK7EcLpI+BnUk7KkwvZVhI8eh4eVFP9vclAihi8bKZU1kSx5G1cDsalksapxsiFB9B6sZWrgNOkbGvnai8j7E7d67A5yIJp1PAJYrQhhiDH6B5rwtzLqEJDqPFI++xqis7ZwyWB12BYBF0yU5/XZqKGcJQeXprQhOvrbSxAhmxN3YZsh7UsMgtArBSiMYs8qd8eAFNRW8O57CEZVz6qYxat45qsJyLP4A4csCpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T6QiwehVnsHpAeODQ5+UF3v2sR7iAR7fzk2Mbc3NtPE=;
 b=e53b4il9t3iVSmaBJeBkwlmRSX/axrAeSNXcc/O9Ziu4ghomi0feX2T5YfdpTMmE/phMemXztRxPCobiz4WR8DMe1kZlrOzM2RaXd2LStAX2qlgAZztByImUvRCLEeSopC2f4gYpChlDL95dRxnobAMq1eav+764fLl4q6bG8T7sHJ5w/jsbMhzMA5sFAbMxpH25N8GUyvlPqvew1vOkUAn8lGRRbFiU7sLm8pmPFpRmJw7fW+mIZGU/+L8OxrQBwd52AtUQPFAU/h9a7t8t5syDNhw0jBlHUjk6nO0lZ2Tf7miKh3Y8HSWeGopb9a8qP3rCU7aO6t9DCYQggTCCSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:57 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:57 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 25/27] hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO
 devices
Date: Tue,  8 Dec 2026 17:00:22 +0000
Message-ID: <20261208170322.2021845-26-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0003.namprd05.prod.outlook.com
 (2603:10b6:a03:74::17) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e8fbbfd-e852-4ef7-69e1-08df554d62df
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261022075727099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: dE33bEWjzFoDbA0MKueyTm8lSBtup6BWce5shmqb/pgkUbhwfp0jFR5n0GrOBb/H5K4/wTd27v8pYJUbyYOXglgBTp0Vu662VSW+VoXBxp2GnKTlm4tGIzSJO7R2YI6Em5fEx0aQQ59QECCZrGgvLsFQn1DwR4/cl6W3fkGOr1dHFWqDIEcGu5rs/bHWBfrMsdC7oSzAKFSUK68f6FpRvJuIf01fyvYLgpaZtpjZvluCpx1s+/uIpFMIQpp5dz0YC7i3rbx+pzIXLpMLimoWQ+ytQvVgPv8YVDNODGi56LHMpB4jVt/aZJU4C6AjwLn/OE6GA8oId+8HuNgApvSXBczZsCKngxZNvWVy48P8bdIge7LiMSoeoLUL7JVjG1GLe2N1qrHd79gt4c3fJFpfCuwwZ21Ot4Mg3+nzOVscjnKX86VUrXalRFrsDG9SdSzYi/NuPKNEZtVGbu7MTfb5Qng3GbP5u3bJEcO3L5oOgm63Tmd/kUmYQyCaQfEzjqXoEJnJTOyWoGPj3+w1JMY56ASjTt8Fnyz8ACyIW46HtEAiJ56qQ+uwucJirRyCVMVOSjXF0yohrYEDhsBsfFHC70ffakwYuqjxqTsRVTp6XgQ3EM29SqdWN3AkFfzKBVW1MoI0uulB6bWnRDaw5k+osnBQCzf174HVhscyUTjEt6FsBr/QGcC4QxuCNFpg++HWX2zB17HlK/M9uxq6KZTr8bRHEiaJFQHFE3OAXCn7of8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ObAim/MQfNGOrx8pXxGyiT/03dOcmO5qgaxD4wPDceuHOhqx06EdVH52+hWX?=
 =?us-ascii?Q?0aCIIEWf6juXnVbQ++7p5lnpbq6OetM+ckX1o1UUbMTMpbXaqf8becO4sqwT?=
 =?us-ascii?Q?mKFseqDFB8jsl8DN/mHGA0wanwWL7P40EbBvAON4tqVeAwPV7qBAN16TCvsh?=
 =?us-ascii?Q?EFGFXvJMea13glIRveMAFZR8g2I619AMh39IWJmwkpOXmqvfSzZvU5wVNEeH?=
 =?us-ascii?Q?oxZh9pg2McHW9iW2sIUSJaZ55MV52NB1cPiJPeaEIlDwgJZNH334F6/Naeyj?=
 =?us-ascii?Q?avWb5RS/H1hrbIS/r7q0Cpe8WOE36nxSqt5TZuxAV0jXLP8V3vViKgoFfgTz?=
 =?us-ascii?Q?KOqXaS5SR1DbKFbEHkFK4s2bxmFC/WDfF0c+qRAlGt9hLSrWjiAiK5K3673Z?=
 =?us-ascii?Q?gOKxVyZw6frhD+xlQuhUeZvpyuwoQyqfTgYxvuShiBJ5/FwJ5OvxQXXvP/+b?=
 =?us-ascii?Q?eCbL7LCduSba26Brp29khjA05OzAHNPzcUroQs6+dnGzjM1p0lUDpXA+T16j?=
 =?us-ascii?Q?2dMp9xibRPULd+Sl1Q6O5H41r2ySfJEXm4OnpX79IdiUTGnJN6hQdMwU/Y9S?=
 =?us-ascii?Q?0C8lKdKIulbqcLue2yCN+JzOJ/1ak1Jo8nHQQrWMZ0dTnyZzgnu9OyC+MW9M?=
 =?us-ascii?Q?kQhbtXsEHdhfe3tRDt9hZuXvmydY9gp8TToigbzBrmNifFnY0VhgGIiHcFWC?=
 =?us-ascii?Q?6SskaXKaIgWfmqBwaL7TtJZXamaJbM6qFEt1DrdlajdHB/ndaByrKnk/GDI0?=
 =?us-ascii?Q?qg/1GM1OS2ab/dqEWRNyupIu0IFPBG3qxfS5EwU9Lo/dkep36t2V9AZSana1?=
 =?us-ascii?Q?xtCvmVfjrd3MkjgDD6xQsYu6Znq0isqJSwdsXxJcNIXxPXZPzoHcWf1kI+MX?=
 =?us-ascii?Q?6mEOycdi6QC7KSgveQh2c8fZ2I6LlZkU04V+rgZVpljp3DdiFqzsBw6Uc+31?=
 =?us-ascii?Q?edgcTJddssAV7VIKBE1SRaVPMXrfdDR+p+CFcUcYXuGc4uU75urpeCcaLJnL?=
 =?us-ascii?Q?zz3umsuyEYt3amDnHQvY0adxV/RiL9CoijZ2apbWgR+ioPiy1ybeDY3JtCn4?=
 =?us-ascii?Q?oWMjTCI34UBpOBr3sg5psUY4kZ/4ZLjQbuAiPNA/UKzNzNAs9KLzR9GtuGCk?=
 =?us-ascii?Q?gfqrdNw1kArTleRMWKrwjrVNEyWg98iih0NrjOCVEszdx7s6kqdJf1wJOhEM?=
 =?us-ascii?Q?YlzPSw8GrJZQqyXexSbEl0T/TpQwYDwze9h26JJdhwYv6mKZ7z0h6ytFAslr?=
 =?us-ascii?Q?qrPE+DPqSM2fU3Ux8NhYR9/zLLw4fG047Y5PLayKx5T959IYHZmAlRJjsDQc?=
 =?us-ascii?Q?5KqRXsViBgKYK9gWKdaA1cTrj1i+3MtW361XgK4TiBXoAn8Yo3dRkKpNRlFL?=
 =?us-ascii?Q?YC1sMOrLPxesWdQohsLkmFKigrG6Uogo/q/EWcG8Y8LgHbJol6B+sHUTpmu/?=
 =?us-ascii?Q?ppokHvtTht103FqNz4lLrBu3ruNN8bZ8NaKrX++CAixnWqyPz+liOAk/62U7?=
 =?us-ascii?Q?Lg7jbVI4nbQL5+x8E8ksl7sDo1sOL6jgccZQP6tGvf6LEnd4Y1lcmcWrTnFH?=
 =?us-ascii?Q?Y9y3AhWccOEIDgbA23YpgQSCRlfLB8uRO+XaeuSzhdhMOcyTHSjQNbZUv+CT?=
 =?us-ascii?Q?yM9/2Ex/Ym1sfPjB3on3biZ4B80g1VwmHkbC0VObQ1h2E/RmRmgTK7zBeces?=
 =?us-ascii?Q?rjeMRuf8rtkeuS0lV/cT+L1sxMlONNWDw3GctZ7UnZcsjEBMuM7Senodg1hB?=
 =?us-ascii?Q?VLqzBgIPSNWPAVQnoZ7fYop5LV+njek=3D?=
X-Exchange-RoutingPolicyChecked: g4kNcOF9PcAZUZpa2XrFEYhI4NyBnUjFF25n4+rxAN9L2f9GQOM+/MaRPvjKEGjumKYHse9eLv5TyRyDlvAD80YKon0ppFCGVVEbrIsriMGRrd+QoNKNvWSuPphcDqLhTUXTPik3obXFm9WNyn7luNBY+lukk954oj7DLgrDqMKYS4wg8uHPIR+W5BBEjCLLOHysZQRktV6a7Z15NjKg+dndkODevyOVD3LSr6+TB5c7VBxyKry4IUulxPLr6v2TSQnbCY1V+An1V0TeTE9LNSdySwgmbyGapPhRY4v7iVQ+p7Tx/79JKlUOlVIuGhq9HP+Lq+7K6kuOJsH70MQ7uA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e8fbbfd-e852-4ef7-69e1-08df554d62df
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:57.2241 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: srrKAJCoXVUgOt/ZlDw9AXIaTgyFbc6CZ5K0b7U7fk0+lswypY0m+QOQ5jhP0uCefRMOtu7UpvRh7ChRZf728n19klwX37VGbJS/20IAiII=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX0sJiHNhcNpYJ
 1ftmIY/Xm7VeCiqJKAOHLkhep6SCCxB7qhPo9r4gi6SmfMf9S4eCjFS/QMNG3XFIr9yS7VuFiqN
 321kcuIImjPRO2sHSCq3+88XpbblEVjDXDGGQCdfeghbRguW5ejNK9s6H02p69ryq2Cid6mGA8S
 SBqLTzxdw1QndKnjfoDyBL8WAklvkbn2maD1zcUngejRunE33yejtmngN202rrFUkKG8IK7PnT5
 DRCgmFR8YokKMYMGSXhhNG5GQONdzlVR1bFDGPzO1ENie9DtJ1plwVM8XIA24Zprl7xA77SW+aY
 s0kLFh7WcnS2uH5z9YXIoeda//0zUc04lJ9NVanB2Mjr7aq6+f5VLV39Y5f2Kwj90uFkQOwYCUI
 vzPVReDIYQViCpGhDmxbLbmFt4NPvK4d1s/0mGMAEQf2RZ1xs0bzXh51xD7pTz/Cdi4Uor84rEv
 BatFjM+pIXGLLV6du+A==
X-Proofpoint-ORIG-GUID: O41Tw77ts-ic5w6oq_PLBiwf1K3viKvQ
X-Proofpoint-GUID: O41Tw77ts-ic5w6oq_PLBiwf1K3viKvQ
X-Authority-Analysis: v=2.4 cv=BM8mP1QG c=1 sm=1 tr=0 ts=6b1838bb cx=c_pps
 a=xDfafPpXm9yecH14ZOSShg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=sJWAqm1WkClM1s9AsbEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX5qdpnyZX3kkf
 YZvT68OjHMO1PiWqcoCuvZxd+kK6eZbE8MOh/fpO0XTv81nSC7Yd0WmELOg4nUFys9p6XBL4eKG
 euK1N2qSdWmV9r/fr4Iahls7NzUCnpA=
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

Merge the PCA9554 and PCA9536 devices from pca9554.c into pca9552.c so that
there is a single implementation for all of the GPIO/LED devices. Combine the
separate Kconfig PCA9552 and PCA9554 definitions into a single PCA955X
definition to reflect the updated nomenclature.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 include/hw/gpio/pca9552.h      |  2 +
 include/hw/gpio/pca9552_regs.h |  8 ++++
 hw/gpio/pca9552.c              | 77 ++++++++++++++++++++++++++++++++++
 hw/arm/Kconfig                 |  3 +-
 hw/gpio/Kconfig                |  6 +--
 hw/gpio/meson.build            |  3 +-
 hw/ppc/Kconfig                 |  3 +-
 7 files changed, 91 insertions(+), 11 deletions(-)

diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
index 618b79b367..e0bc0d1a60 100644
--- a/include/hw/gpio/pca9552.h
+++ b/include/hw/gpio/pca9552.h
@@ -13,6 +13,8 @@
 #define TYPE_PCA95XX "pca955x"
 #define TYPE_PCA9552 "pca9552"
 #define TYPE_PCA9535 "pca9535"
+#define TYPE_PCA9536 "pca9536"
+#define TYPE_PCA9554 "pca9554"
 #define TYPE_PCA9555 "pca9555"
 
 #endif
diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
index 01636937ab..5cf3c90d2d 100644
--- a/include/hw/gpio/pca9552_regs.h
+++ b/include/hw/gpio/pca9552_regs.h
@@ -46,4 +46,12 @@ typedef enum {
 #define PCA9535_CONFIG0     6 /* read/write configuration register 0 */
 #define PCA9535_CONFIG1     7 /* read/write configuration register 1 */
 
+/*
+ * Bits [0:1] are used to address a specific register.
+ */
+#define PCA9554_INPUT       0 /* read only input register */
+#define PCA9554_OUTPUT      1 /* read/write pin output state */
+#define PCA9554_POLARITY    2 /* Set polarity of input register */
+#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */
+
 #endif
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 67d8a9ea8d..45aea7b87e 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -651,6 +651,45 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->len = 0;
 }
 
+#define PCA9554_PIN_COUNT 8
+#define PCA9554_NR_REGS 4
+
+/*
+ * PCA9554/PCA9536 were previously separate implementations with different
+ * array sizes: preserve this to ensure migration compatibility.
+ */
+static const VMStateDescription pca9554_vmstate = {
+    .name = "PCA9554",
+    .version_id = 0,
+    .minimum_version_id = 0,
+    .fields = (VMStateField[]) {
+        VMSTATE_UINT8(len, PCA95xxState),
+        VMSTATE_UINT8(pointer, PCA95xxState),
+        VMSTATE_UINT8_SUB_ARRAY(regs, PCA95xxState, 0, PCA9554_NR_REGS),
+        VMSTATE_UINT8_SUB_ARRAY(ext_state, PCA95xxState, 0, PCA9554_PIN_COUNT),
+        VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
+static void pca9554_reset_hold(Object *obj, ResetType type)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
+    uint8_t pin_mask = (1 << k->pin_count) - 1;
+
+    s->regs[PCA9554_INPUT] = pin_mask;
+    s->regs[PCA9554_OUTPUT] = pin_mask;
+    s->regs[PCA9554_POLARITY] = 0x0; /* No pins are inverted */
+    s->regs[PCA9554_CONFIG] = pin_mask; /* All pins are inputs */
+
+    memset(s->ext_state, PCA95XX_PIN_HIZ, k->pin_count);
+    k->update_pin_input(s);
+
+    s->pointer = 0;
+    s->len = 0;
+}
+
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -789,6 +828,24 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->pin_count = 16;
 }
 
+static void pca9554_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    rc->phases.hold = pca9554_reset_hold;
+    dc->vmsd = &pca9554_vmstate;
+
+    pca95xx_gpio_class_init(oc);
+    pc->autoinc = NULL; /* PCA9554 has no auto-inc */
+    pc->pin_count = PCA9554_PIN_COUNT;
+
+    object_class_property_add_bool_ptr(oc, "hw-dir",
+                                       offsetof(PCA95xxState, hw_dir),
+                                       OBJ_PROP_FLAG_READWRITE);
+}
+
 static void pca95x5_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
@@ -802,6 +859,15 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->pin_count = 16;
 }
 
+#define PCA9536_PIN_COUNT 4
+
+static void pca9536_class_init(ObjectClass *oc, const void *data)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->pin_count = PCA9536_PIN_COUNT;
+}
+
 static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA95XX,
@@ -823,11 +889,22 @@ static const TypeInfo pca95xx_types[] = {
         .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     },
+    {
+        .name          = TYPE_PCA9554,
+        .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
+        .class_init    = pca9554_class_init,
+    },
     {
         .name          = TYPE_PCA9555,
         .parent        = TYPE_PCA95XX,
         .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
+    },
+    {
+        .name          = TYPE_PCA9536,
+        .parent        = TYPE_PCA9554,
+        .class_init    = pca9536_class_init,
     }
 };
 
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..73478510e1 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -547,8 +547,7 @@ config ASPEED_SOC
     select DW_I3C
     select I3C_DEVICES
     select DPS310
-    select PCA9552
-    select PCA9554
+    select PCA95XX
     select SERIAL_MM
     select SMBUS_EEPROM
     select PCA954X
diff --git a/hw/gpio/Kconfig b/hw/gpio/Kconfig
index 5ea2c5f427..0f416e836c 100644
--- a/hw/gpio/Kconfig
+++ b/hw/gpio/Kconfig
@@ -19,11 +19,7 @@ config SIFIVE_GPIO
 config STM32L4X5_GPIO
     bool
 
-config PCA9552
-    bool
-    depends on I2C
-
-config PCA9554
+config PCA95XX
     bool
     depends on I2C
 
diff --git a/hw/gpio/meson.build b/hw/gpio/meson.build
index d60dc42ab3..8510fb09ad 100644
--- a/hw/gpio/meson.build
+++ b/hw/gpio/meson.build
@@ -2,8 +2,7 @@ system_ss.add(when: 'CONFIG_GPIO_IMX', if_true: files('imx_gpio.c'))
 system_ss.add(when: 'CONFIG_GPIO_KEY', if_true: files('gpio_key.c'))
 system_ss.add(when: 'CONFIG_GPIO_MPC8XXX', if_true: files('mpc8xxx.c'))
 system_ss.add(when: 'CONFIG_GPIO_PWR', if_true: files('gpio_pwr.c'))
-system_ss.add(when: 'CONFIG_PCA9552', if_true: files('pca9552.c'))
-system_ss.add(when: 'CONFIG_PCA9554', if_true: files('pca9554.c'))
+system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca9552.c'))
 system_ss.add(when: 'CONFIG_PL061', if_true: files('pl061.c'))
 system_ss.add(when: 'CONFIG_ZAURUS_SCOOP', if_true: files('zaurus.c'))
 
diff --git a/hw/ppc/Kconfig b/hw/ppc/Kconfig
index 347dcce690..4748f1ad36 100644
--- a/hw/ppc/Kconfig
+++ b/hw/ppc/Kconfig
@@ -37,8 +37,7 @@ config POWERNV
     select XIVE
     select FDT_PPC
     select PCI_POWERNV
-    select PCA9552
-    select PCA9554
+    select PCA95XX
     select SERIAL_ISA
     select SSI
     select SSI_M25P80
-- 
2.43.0


