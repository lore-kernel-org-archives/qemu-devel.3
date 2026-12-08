Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DDB606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=WF9qDoXm;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=pahmTufC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfv-0001Fu-Ma; Tue, 08 Dec 2026 12:08:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycj-0006JK-KT; Tue, 08 Dec 2026 12:05:08 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycd-0001Jh-BG; Tue, 08 Dec 2026 12:05:03 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjoF0168057; Tue, 8 Dec 2026 09:04:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=gkIOZWARJAZdsUmUicd9sP0D1CMSfPtQVEgsOQ2Xj
 1c=; b=WF9qDoXm25o/YoF6bNF7cM0zGP2nmVdCw0iUSoHI0f4Kscifz6Ib5caUF
 DYplUnANEygQDGnpujurzce0zlVVP5QnggaWqw6d7xsblj0kX++zquJq/st4+ON+
 ocijFEtZiUgF3rr3akmCRjXhJFbPmdU596Okp9EIvFcWV4bCMbTKHttxhWAAeDYX
 tTYTjWK0hOEbmwOsKI72sGVdxDf75tIOBXdEZEliSpbFpwVxDCR0FmSt7QRPH8S0
 StubPKqDDjAzj9qI8HSTsFta8qZkt+2ZG8ZuSRmAGpMvkkj8IyNZvaBeWNHbaEng
 QEwil0eZEJrM8LD+l9EF+ftuIr7kQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020091.outbound.protection.outlook.com [52.101.201.91])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuq98-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3Gw+H9EMPoH5m6yz8nN+ms8xgPX/dJP3HFiSXC6el2AlCuOZ0NU9KfXIO2MJTHUq0t2TcWciWVFA/871KQsiuE3C/bQUpGKtEEKRUbZEHhvQbvUQjmFN31heV3cfKIP717ImcOEqC49DvsydCd0WMQz39EmvJT3lYn4t5+d0gWfoTnnGo6eCPBZ7Oo3nMIkGghjw9LEFpzlwrcBv6/VTv8pLRM1Z2grrLTlnAwKzboadva4EXY1wj8NRiGkWvL/J0hK2OSGsCxr7bFnfljfj2F/eKI0ANtGoK2qTzFkg/8PcOKNQj8+94UlnaaOunEYYs8KYJMX4fOe+4ysH2DErQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gkIOZWARJAZdsUmUicd9sP0D1CMSfPtQVEgsOQ2Xj1c=;
 b=ZCv0XIWOkdCwHIOiY6pFqSCNcz4DnNMqUcEOxCnOJC4jOE++qog6cSrqPG4FLnTJHFTwtM2ZXd7GWlebQNCD5upMNXua5G5AYv/5gn75h+b0qK9Xwyi9nO9qL/VnFIT3l6HWPQ0thwFVTGk/Bm1mi3VFiX++hm9eIsDYC1aDHW6tobc61xCM0M0pq63cGgIsviN7m/OYvuNZINmUYR6KggbOrDtOtdw50lLnfcsnQ014eMVFR/WD013UUh88I3kpjkWC+FKQQsoLU/Rkt1ommSaQFSR8xaY7ZDL+ObL/aJaEhbPHE94hQw8/c4aYEtr3JtoB+KL0Ebu4I/pVkVcguA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gkIOZWARJAZdsUmUicd9sP0D1CMSfPtQVEgsOQ2Xj1c=;
 b=pahmTufCw20zdvTK+LPRXrzAaSeHHcgT05ZZbFnEF0dgviGpW/m4bPDArkciX+VW3zeJv3nP8tfLZSQiFZO4IRf7EsGYxIfToY0LDtNmRHepEeOMd0qaxFBuD9mIpsBLoRSUCyCSbmeLyIa7uLPlrnEzaSsWk+pTeFsAbMB43JbKeAewNbly8EF9exQt2LsKZwHeAQbpP1e+3xni31gZ0g97dih6pTAPzAMC7sIk2XYic4zRXdb8vKhX2fYwKHYtaWUwY1zABnujPmzztkEMR97DB5fMzHuvky8LU0wS4WujkJy/TWUAoZWkrm9zNI5oyT+RORQ/DiiFrPOeFV4hFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:31 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:31 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 17/27] hw/gpio/pca9552.c: use oc for ObjectClass parameter to
 pca95xx_class_init()
Date: Tue,  8 Dec 2026 17:00:14 +0000
Message-ID: <20261208170322.2021845-18-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR07CA0017.namprd07.prod.outlook.com
 (2603:10b6:a03:414::38) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: df28b7c3-121d-4a69-7ae0-08df554d5233
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: ZKteYLvjkEypsxX+QgrN48yrkneD/wwPT0fIF0SZDRAKjraNdpy1B36ccFoLLYbljswj4oKEyS67dV5Y4fO+wqes63GPGL1/pLl5KRUMfGt9yDYqaG/b2nCcM3gVFfIRWw1tqlaN3eR1xDb3rUbmNscvaIZ03RgG6wuUktQD7yUSGJtXn+lDG3siQ2lllHx4MTHZZwUBfeBrvr+fW7QfUBX1hYdmbk5hmhq+W0bm1h3KMWZhtDhcyaK1VZofKHoX9DXx+5BcINz8YCwQuDy+LaeC7rZGRCb7fIpjBEPK9Sop9EOjHHWQ0t2L8/Z8cayqLo3vXmeTK3DevDQGMADm7044/JNuIfUgPjrIr7TjcwBoloIughqMAnLzcjYLP/KvYQ2aswKUek4jJMB/eiUjMImoVsNaRIOK99tbuRhf2zxqV4WsHE/X0O0Hi18K+VjjtQaNHnFIzggLb68+nCtPcS+besTCnp0DpbMzFmyYXuaFV+etDSAKEcKRTAfpQHLP1/W6IP5wflVs2ftGRSB+bcoa3K9IKZBaEw1PdTE/+xO33XUJbrc0+evFtaJTjmyeRYHqg/PMWO9CwHcXNCZ0xPeCr/XE9MhhzBIwXc8RDz7lkPR3ar8k1PADDqp5j1+keRNtUIoX9NP9474d68wgIksBCxSfTLBaFRMDGzdtWj3gKIUYQF2hlrkLsgzJwEInCeCEJbvU/RiNFwruht6OY8xDOFiWQvp0zUabxFnkHmX6pxcopUaatXowWY7IjUIj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pBF/1tkMPW3Co2DlUaQskDBiOt+9lCsrc7aimwttik67Ukmrby0RRg36MuQp?=
 =?us-ascii?Q?P0DPPA5tmC1Hic2wWYYqMXatwcBjR7EW2MY4SiWUpL27i56l3G0tmgba1Jxk?=
 =?us-ascii?Q?zoHpU1zVc6rBLnrPpeIut1YozxDmQeMPL0BkQ0Ixfw066dczaZaptpspNruz?=
 =?us-ascii?Q?NaLMgcguCDs9YRDVwXRO2iZem2Edt8EsV7DEd+fbj6KtGSRoAyev5nFHl5oK?=
 =?us-ascii?Q?1iNfQ3INOPB/l51OI0mI875kU6BNfQuF6Q0wz4pLlRzLTn+IOtelYnPWgo7y?=
 =?us-ascii?Q?RsirRGQIZtyXxc0mxks/UL/boFtUaTIhjJNc4fUGK6Om0xN10dGAFg0nfztX?=
 =?us-ascii?Q?nNskZfd5im2CrTkXjzZ+40ubnrcYG3Uo4QD2aaUOMlXYpK1y5JjmfrGi6tit?=
 =?us-ascii?Q?sBZ68T0jaKrm0GseFtme7ptAGUmYq3kqcGZRTJZFF8xE+L8iin/+prnlzs4h?=
 =?us-ascii?Q?KboEsm67al+qWRKnKwRSX9yPNpuqmD0Paw97sxy/D3AcilgWgCRSdi52Qdr2?=
 =?us-ascii?Q?e6eP40tNyeX9FDldUZqrpDZeD7An3WoCM0toGEsQR4uYzuPNLeZgerU/C08v?=
 =?us-ascii?Q?68DHpsQOPVhtvy7Al7dWuHSa6f6buJ+UbN3ihIPiod+4fJp2OjmtMe4LLsFh?=
 =?us-ascii?Q?hb4YIiuHyLNtEjjSs/WIBK1m45TK6mn8cpBigFV+R2csW3w5TeIqEqUITHKg?=
 =?us-ascii?Q?Py5EhJImMIRbIeZztHXBNvG/DGN5V3MIz6HEyXnnPM2rMPBL4kOk7AEeRLY1?=
 =?us-ascii?Q?5TXp3ToF5QDMKK7xYJVd9/ByQfp9bTn2NUxn7iVq8CpSEkVyoXfEGY/5lRqR?=
 =?us-ascii?Q?pqnZn2lgxSR5DDyYP8Q0AJDoS/KjxL6kZJVKuOoCNiOg3HGW2c6fXeVJ6IU/?=
 =?us-ascii?Q?uto8E0mFPczxQpTHN6GE5UUZJZfIlGBrQZH70bJF8Lv/lvuLQqeEhzg6G6BT?=
 =?us-ascii?Q?wuxKGxIj9abSMPx6ZM86a2YJGOr4STBVf61OVsBqVKNbjB1qrXxoRHpt+kbI?=
 =?us-ascii?Q?7Ej/V+TIg5MVrdLUUoqrKZrGH2fmJ1xVwPjHNSwS/uLj+xuAuPxq0vsUjqjJ?=
 =?us-ascii?Q?ppmoLoWE+YowxCeY0ct6bg1cE61yAcvAhc2/kyHTc6AF1t8HsM9OKpTBroSr?=
 =?us-ascii?Q?yGvBgmv9oExiTZ3LxAUlkSkZFUrZzHurTJLFp4sUGDZgDZ76Fvd4CZ0Bspqf?=
 =?us-ascii?Q?ZWTDhCwSRYejbnOzZqECTOKrEGivNwYZiaZiIGIGaammSi2FkoReDuHBrIzu?=
 =?us-ascii?Q?c8swWvj0TTDsuF6gCNW/KaxCTKZI2FZ8lwEGhj5iSB/7CEp8QJYQPhQD8ieU?=
 =?us-ascii?Q?jK3bwoeurUpctbAlcuTL07fgq3183guH7MR31JR5GCe4fOcw0g1Jea9+lt7c?=
 =?us-ascii?Q?ydckalkeyCVp+eS5oqaDVJGG5HeTAIpqd7ard9JTBICUhLEr0cZQ9+zoc+c2?=
 =?us-ascii?Q?OjldRdSggymFHYBBA3S+xW8eXYvHzT4Jq225RcOBTNASnFKelemx0PvasUyQ?=
 =?us-ascii?Q?kn/9w/gNyYJSdD3e9KQUA7oYs1UmK2JmulTpTJCGWtN5Ztn+19yD/9IsO9Ic?=
 =?us-ascii?Q?8xmqdUwEErDBcpHTY4qbHMpziYelfEh7D/F5DPBB+WvFw5/MWr5P0EsaARYO?=
 =?us-ascii?Q?YZ6iAsGRH1mlN89ehK2RK7Xvn+oeUJut1dFAYR5NywOYuCBevfmgmcgiywBW?=
 =?us-ascii?Q?RPrNr7aexH2XDv6GySuk014kIXWH6UZyVbrmuHMIVND95bCz10CoaDs/lm96?=
 =?us-ascii?Q?/G9/Iwk95gTm+2SvMLGsGztgxapuXLM=3D?=
X-Exchange-RoutingPolicyChecked: f7Y4/JTXLK3VjsLcb0Jvgp+21U5ZbNLzRJfDF1ZPMFxSF4oeloI9uELzUJ62bok0hvfQ8OkwAcciR1L6KJaKUM90S72SqKQkORF4lr9AXYx7soD98fI6cwwh5gybQDKuxnKNcVa4cp7KaTU+gilPYQ8yP7a+a+3hKJtUSsYYl3Trci4fUynCyuj6U6JWbbpC6DBExvQM1Ta5aRiQ3/iRIZEeRBJ7mzVetnbJfdYxBZRvaqPFVjYEPQ80eFxVFBbLwHSNrKnX9XiTxWSRzj3vgC5KgGVMNhjT+FhvScNS6NNNEpxmAVkszwPJf4O9UyVfKkVULaAuegyzmgqYLlygaQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df28b7c3-121d-4a69-7ae0-08df554d5233
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:29.1048 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hceFnpDtzZbl0Gy0gW/uyjKTVFz92+t3OmntQal/X9tuNl7XAHc+4g+8FeVBwUcguco0wUnKH1o2caU/yEPnvR2/WtGV9nkk0zsZM0xLLwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+XcbkCFCpcID
 +WaBjJL+Y0lySWsJ8V8LAc24SwghCCjbcNKsSIgKuHnoin34Rtk8+wDkHD2sQGQfR3GVdoDjR07
 Gn9ET+EcN2vN06nPpvJTElaiHjWbh6U=
X-Proofpoint-ORIG-GUID: 6RNKf05ypbb9-ZGOfLWsZLrqPL2UdRJ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXzJgA8opPYcBD
 dd9oPgAdKejqSU0LrAIkRuFHnSoB3XLG5JOClEUSDa0XkjzB3pvpvbl+iQJK34tj2jtP3/Vx7mH
 ot2fdBt9AjkYErI6A72n3oGNnrzciyZQ9bqvcJJkzmYj7+1IQ7aOBfxmXOCIbwdrXr+ZCvGyhgg
 T8tx2XcdXovEK7v74nNYLceIKvo3w8y0/DVDRQ3bO4qv2ZysxNyqwF1ox4WClHYtz67UtHJ5I70
 qrP4/omOvDxeUQEnT70coagL/lhMDUflxPYoelI1lwYIBwV4YHFpNIt1yHRhTc7HWDrdTOMTiTZ
 UoALlZJanWPcr8Jm/QfnHvq5nIJYe88Nwet1llyUeJHPWgn+2P3Gy0Bz/43P6BjM2v7AotmPnJR
 lMmvYLmRO2grqut52mjK40L7wm3gStk/Atte6Sixz+2YpUk4bjZU/0yGe6T0cooG+OYwMo7MSUF
 cMTVO6PVTRegOjvDo1g==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1838a3 cx=c_pps
 a=XRAB2LWAunOdTDivPrw6VQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=XXg1QvqcVBr55y5aCaAA:9
X-Proofpoint-GUID: 6RNKf05ypbb9-ZGOfLWsZLrqPL2UdRJ1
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This brings pca95xx_class_init() in line with all the other classes defined
in the same file.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 66cbdbd54b..1d8fa73b9e 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -700,10 +700,10 @@ static void pca95xx_gpio_class_init(ObjectClass *oc)
     pc->update_pin_input = pca95xx_gpio_update_pin_input;
 }
 
-static void pca95xx_class_init(ObjectClass *klass, const void *data)
+static void pca95xx_class_init(ObjectClass *oc, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
-    I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    I2CSlaveClass *k = I2C_SLAVE_CLASS(oc);
 
     k->event = pca95xx_event;
     k->recv = pca95xx_recv;
-- 
2.43.0


