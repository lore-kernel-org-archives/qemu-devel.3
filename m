Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4986606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=qIk8fG6g;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=dHCU42up
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg2-0001E6-Qr; Fri, 18 Dec 2026 12:23:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebes-0007Gl-IR; Fri, 18 Dec 2026 12:22:24 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeq-0004g9-My; Fri, 18 Dec 2026 12:22:18 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvdS62972428; Fri, 18 Dec 2026 09:21:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=GLsVoNMdMEl3+xuQEC0wM+5yccTDx5vlGR0Kca5QR
 wk=; b=qIk8fG6gnC8zMIK6vB7n9o0X8VORX7hvyjiJW0yCi++i++IvXqkZNbaLi
 iFHGGaj6Z9QNbPH7ijMKKKCyYSwEeji2YLvD/5q7/5a2XWw8F284funocqwzGkt5
 w4E6ioDlimFnIGSjjz+2ZwZyZwvL8VTm4g0949FXUzAFJDV3WQX5ItVcXO82EuUj
 ygT8bAouD7kdfNwhiQREkBfAY+KOi7/6zMWXWHpDfCoFnj/awsQqOOf3pePfrmeq
 2JdEznTwTuO6kN9x1tQfWQwl5iqe5h6XEDfnAZevHCLortWZQiAo2yTBT9BQmtrU
 w3lv19vm7VdLdWz4r9+xXg8VGOB2A==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023099.outbound.protection.outlook.com
 [40.107.201.99])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmqd528at-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u9e+fr4xn3Hbt8utQjvEbRY6sKr3kx7GfRuYfeK/6SJUw60KkbNVFJE3Lx5oFNeqiBahlbjELLFGhW8rcFMJX538xCA5ikW8++x7bD5J/TfYoFV75SwGza/QCG5qixK7+teVd5iueTEam84tfEI7+mPRk5tyaP2YB2a+1Do85j4mjnwI3F2S80OcgKH7bleJ9AKIGklAQ5hVrldreYMJMtFDjbNfirHTskK3/ZSLIBLlZ30W4K0G9EObhvxEOkolU62MVg1Unwhdii+WUn35VvkYCjbJAlvfqYztoPlqKFFPXuzdCQRgig/JC6M4kdff0x2Xd1RTMG7/I0xchM4eYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GLsVoNMdMEl3+xuQEC0wM+5yccTDx5vlGR0Kca5QRwk=;
 b=C6Sybh+wutj4aSSZ5AhFV2115FFuYCBLsqNMGyFTdU5niib0BGAq8IkuaZhspRdvz8CyxGMlTsxAtuTNZ9eW3VQT9AWWtOZBrCwCbEV/vJPlxtOHUFoEygL4CUdX9n9IjwEWrKuoL0/LoK9nALcX5535kdsCc2WMREf9JteaeawFqxekrMXwuWHVfiesFwqGzOryCI6XHCXEeP4IuRALVM57GvgxKODHm5Ne/3oxgjvkF530eZ6yewdlfOcGORLvmM7aP5CjgITHYVqLNsroqCatIY0f+oGlZAPx7Cjc2M7ad6q18lbaNtN6JQf6LWW2wHOfDdWVuhYPmhSkiaMtsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GLsVoNMdMEl3+xuQEC0wM+5yccTDx5vlGR0Kca5QRwk=;
 b=dHCU42upPlsu91KXRUDS1AOBT7wH39Bf+x8Ckdk7bleV2y7pmlZReG40Bv0thQrkgBCWO4Q3ehaMoFj76LxHoY0tuuAV+r3RgN5hN+5nVHfkTuomnLRdP8Sj+GhyRCTSQDXtSZfqfGDQzbN8rJm6xmnNEFr2S5dOks7akCVqJsoRY68TsMghPlHFUQZ2312AW71QBfGitl8UZMAi6U6Ko6qd/6HTCxNcg0pNrHFpdrl6L/NngSr7IyzlNSxtfOpSKNnTnP0Ci/xBSIfZZD0eIP2ZGNMYlKvML9CHyoDF0ipSlqxHrVvtXoXg6NULfvkeTdgAiTCDVs/fA8sdnhXlfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:21:56 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:56 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 23/29] hw/gpio/pca9552.c: rename PCA9552_LED_ prefix
 constants to PCA95XX_LED_
Date: Fri, 18 Dec 2026 17:18:48 +0000
Message-ID: <20261218172024.793692-24-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0454.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:398::14) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 4590c2ce-3fec-4c93-a3c4-08df5d2b6ad6
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|6133799003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: DJAxULLg2WVC49yb1EEqOzhk3AoGg/wmTWg4z7irf1PhCX/M0yeh8jm+KkWsyxsVnH/6kIzcTpKbzI2vL1lf1YrLmZVbVTl5xbdhVRTI8ZWaMlEix4cQ6iODagqhBVNGrn9BVdVj+xNjzLQYSu8yYKbrO7FY1woAt/U0P6Lq2hcvZrYwXHe87fFo0UWy6UVKxya5SYHdpo+eyOB+TL0j2aArnbMmsNT1BMF7yY5bVhPcpdoT0SqUEbEyvp6z5uLTgmmUv1s/EzeJp8Ju51+JQUo4vDVN3r+OnjTFxBCSXEkie8kco8K/XU3gFjl3QEQOSjqJxovtXkEMr/ZpsHaIBK24jGtP+VXIjB1OjnnHVB5yRoaV+DmCCJnX136BlAdi497G2B8uwV7utFDSTOPlXzfJ4UCvIk4v9Ul97DE0Une3GzXinlR7B4EsDZ/LO/3T+nRnUhyHBcTy4c1mmw9KpD8+Ru50mqrTLsOBAr0fgmO/r4/gzGlH2m6UFD/Yw6/178qX6/VxWdhlHP32GqImvs84YXZd/BZb/jYS5zgTWgFPcUKmARcviC1mwV94DQJv37jAig9fqFJY+K29aL4vT78MMxQ10v/pFqs+HBE+aHZ2yvApgN4KQ3gX9kP23Vqhyc6gkWjGTrSFYfEcAZRlxoFXxp4f6ioeJtV9nLnGzOz/aCEGMEIbHtNmJtafAz/DLv1OzG05EV+u94Zw3CWQJjrmUxJ9IlbCXGD0vt2FwFY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LdytCZQA9yyqdcVFQt0UY7qPSfeGDFNg6v/kZku3A3Q79agQOkVamfdA6yf3?=
 =?us-ascii?Q?X1yXtvPq4xN46dVgEBtwinx1dps3QvftJV6zUaTfKbUO72dQWiwsJP2trENo?=
 =?us-ascii?Q?8+7rvlDoIafV2T/HVjnN2YH/AF4z7wSCaGKpCNSj8HNKq9URkhpmF5Bs+A3Q?=
 =?us-ascii?Q?zgUCEQ7yr2iLHfCWesmUMWXKmw9gg1UlUEp+RkL+YiYN9gBmB7K2J+Zec9cv?=
 =?us-ascii?Q?LzEo4yUYowfNaXxErodWoKLVEuIDUIjLfvTsPN4nmjZ44o9o7b/kMSGfOa3L?=
 =?us-ascii?Q?jg79FAWBXH816I0GWWIzQpvMD7rEPGHIvpfzYRvU4ZhKYHtpnFARrPQDL5ob?=
 =?us-ascii?Q?+yANKrlkYyuLikpUejgMuP6Xz6aTPOCzBbZauAL7xm5kVBIJqFooeWoIn7Bs?=
 =?us-ascii?Q?Oza1GL7E16c1JTXQoMNy5WSRgmmh7U3LAIYU4l6fF1IOb8SZ/KCjSixtaj56?=
 =?us-ascii?Q?UyibM2ww6X5673g2qCc4aArRWHN2QczADDJJdX47CeTtc8eQciapBYqn7g21?=
 =?us-ascii?Q?HByLhwAzDQRwA7muFPD6xyVwFBCb+fXRJA3Xhs7uCWjqwdL4g3oNUf9apATF?=
 =?us-ascii?Q?MWF948SeiqlErvMmP1gjd/39ZW5FJ+cZq4tG8Lsl3sYGir2nNn1Yo4nIw7eD?=
 =?us-ascii?Q?O3kgMZ4O0Cks6Aq0szKwDOjqPHsPwlZTeoJLkAWEHJxCHvawVqFXIg3GAz8Y?=
 =?us-ascii?Q?zAbL8CGMxCNiEv7dQap5QlUITvKyFVGcjJBr+hQC7STwNyPHIp6KSErLEAgm?=
 =?us-ascii?Q?z+Vk6nzau9J9Fxzw6cnntdsYz3AVBeWvVq1+xl+Ubppy/fwk75bMJA4ma7Is?=
 =?us-ascii?Q?dmOanqhSbYlHzCuHQvblAqpFe47Av+V9K6FGoUm72WuHMa7SUnIo9/x0Jt2W?=
 =?us-ascii?Q?7Yvea0GejnlxoySVC1C0x19OzICO3Yc+Tca0UG00lgKiX0UrrEF0fiiemfMv?=
 =?us-ascii?Q?xTpoilyUHuK2k2v//fiNmv7x7zcRUSF+FFjyweqWquuit/c6CjVTGvpBAagX?=
 =?us-ascii?Q?cbmCPP7ra/naWPwCuk50YtBbMXSIET6zx9TYO4dyIVlfsbHWsA2qp378kTDV?=
 =?us-ascii?Q?AVExmQKPELcj0nLeKiRTfpualeysDNdfz8netmvxoJCEAkNrwc2BZ3ORz4Wf?=
 =?us-ascii?Q?ZP50AmhXAE06yQatuJk93LmOxa9wmwFeMCTk0wMIcBvLRKjvoDCTsUbL0deJ?=
 =?us-ascii?Q?sX199VJNHvxenqqb7Ey7K71P4AdKHv2bvuwKm0q4Sw3XADpxGzR4lFPtQuc2?=
 =?us-ascii?Q?9/fT1ew/F/MsP38WWqGlAYmU646b9ifpg7Ydfiei0IXlgp6cPKVEuK2dplNB?=
 =?us-ascii?Q?i3lQ1qgGpbwsF+Ge+F3ZS4Lzss2a+U5KRkj4sWMK21sEd32ZeZTwf3IWESD+?=
 =?us-ascii?Q?n5C02rNR/ydYQOCmmORtrjBoVSJOGJlMjGsrOLN7c8RT2B1CfQ21axEPiBHM?=
 =?us-ascii?Q?ZnEbQa6x5OUbkSW/dwdCZJsqdxk3CQd0mWQiR3cY3ojxEIRu1cTv01yB0bmN?=
 =?us-ascii?Q?o6cTE47yJJTVHjZp+5Zqp3dMq15TAxjo4HhZzMQexemHznKwXsz9lMaFctCd?=
 =?us-ascii?Q?oluCVm52y7nNJHEf/yeeMm7N5XfCxbM4wNUkU83Fm+tXD9FGNeDSO9Z4Q0jd?=
 =?us-ascii?Q?EaKBmd+DNC//LsyLJWs9Bg3J/OCcZua42HGeU4acBvcvBnuLqh+bYU5330Qn?=
 =?us-ascii?Q?iIG3nN8Mz+vIRLJKzHnlQ6pW1t33wqIOUiNlZzC7e0x0porl6OQ0uBIncOUr?=
 =?us-ascii?Q?m1tzTGq5VXoKsma1T7x4DvLsvZ3AxQ4=3D?=
X-Exchange-RoutingPolicyChecked: gNPS/PbwJh7IuCAsfCZPSzosPrRlNCdUH9onDPbFQa19Q0pyIVZ4xz3AYFPQbNgHO/8UKxGGzxbpHbn/8yfeMUCVNcHpiuo3fZ5PYgzaSxEhNVMJ3TXaSzOhB+vsCE8yVQveFmk9r8++TriqpOinukOO3CEcrtnuj1LstpDi24n2wt4+MLlqpzIMDjD6Xd0RSsxGLTV32HQ3yi9z6giToxGJGCtud9lj8wXHnKfQAMR3neNILxbwNhtgehQl969kjSqnRkuzBq0+CL4Mb0E14GKBovSw2V92vGb8X3l5TaeNev9dELWwtY4qwNIt80a5H3ZSyrTTzIjZ+FdOSwdUtQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4590c2ce-3fec-4c93-a3c4-08df5d2b6ad6
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:56.8331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WPuZkoFVBtn1sc3HLwgOcLIWe22tiToDqGdWfLqGyQzjvJQC8ojXGo2E8bVuVUPjxcxHHFvKN3mbRblIPP2U7n7kORKF+qaN8O5Xm62+/Uw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/kFqgCvtpRSo
 TLWI6lvM50zcnv1JuDA4jBZnxtyFw2XABR2gq77OcIO89ujBjrEuARLOh0qEJanzKKWA/48+fMg
 0hgNavq0GmG7x8TXz1fS5rT78f0nOOc=
X-Proofpoint-ORIG-GUID: UxZ7zWQEwMMmvsWtZvfy6Z-5X1yL2MTs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX57N/Yr0LXSr3
 RY+yXzL1zK6qNwTGXhXtLWV2kneAcmHV+NDyEeUxvVvZtsVRVTFKpe44WVLz4FA+6e+N/C8RsRG
 eak1cU/1Mg8WLvtG4ApkSwW1G299iXYlUNMS9g2IZag1u0hElko+7M7OzKn4CCcdy7EXuQ0imnf
 2uGhhpYZy9MNu1/Y++yIQUyC5W706wOJJWqE9BM3qKyIOIFnjW1Id0PcRuqNK8c8rUggKAF6m90
 xEEWDc43KkkZcMSZLuq32VNq3IsnWnNZpVb2CCXPcfcsILePZBeI86HmUyLh3sc48ar5UdOLIEg
 v4Zlq75gpMYotd3yluv0GrH7vqgFE8se+ZP1qvuzGPvyi5WSCMwmJXVKiJGcmMoAzS1kVn4HnQ/
 6WeEhTfz7evIiOvFTpCIoTeoehQrOg09no7Jm5NW++JXGMjySF7NXI7FOqv2e2CEXkvBrg/x+/4
 HLMkGsRFIQISCeH+JEQ==
X-Proofpoint-GUID: UxZ7zWQEwMMmvsWtZvfy6Z-5X1yL2MTs
X-Authority-Analysis: v=2.4 cv=YKUKWhGx c=1 sm=1 tr=0 ts=6b256bb6 cx=c_pps
 a=swu9HWZHTc4gAW/9Xzq+iQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=KOictX2jgJO-aQh0FlMA:9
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This more accurately reflects that they can be used by other members of the
PCA95XX family.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 96f940e523..c84d116adf 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -65,10 +65,10 @@ struct PCA95xxClass {
  * Note:  The LED_ON and LED_OFF configuration values for the PCA955X
  *        chips are the reverse of the PCA953X family of chips.
  */
-#define PCA9552_LED_ON   0x0
-#define PCA9552_LED_OFF  0x1
-#define PCA9552_LED_PWM0 0x2
-#define PCA9552_LED_PWM1 0x3
+#define PCA95XX_LED_ON   0x0
+#define PCA95XX_LED_OFF  0x1
+#define PCA95XX_LED_PWM0 0x2
+#define PCA95XX_LED_PWM1 0x3
 #define PCA9552_PIN_LOW  0x0
 #define PCA9552_PIN_HIZ  0x1
 
@@ -162,11 +162,11 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
         uint8_t config = pca95xx_led_pin_get_config(s, i);
 
         switch (config) {
-        case PCA9552_LED_ON:
+        case PCA95XX_LED_ON:
             /* Pin is set to 0V to turn on LED */
             s->regs[input_reg] &= ~bit_mask;
             break;
-        case PCA9552_LED_OFF:
+        case PCA95XX_LED_OFF:
             /*
              * Pin is set to Hi-Z to turn off LED and
              * pullup sets it to a logical 1 unless
@@ -178,8 +178,8 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
                 s->regs[input_reg] |=  bit_mask;
             }
             break;
-        case PCA9552_LED_PWM0:
-        case PCA9552_LED_PWM1:
+        case PCA95XX_LED_PWM0:
+        case PCA95XX_LED_PWM1:
             /* TODO */
         default:
             break;
-- 
2.43.0


