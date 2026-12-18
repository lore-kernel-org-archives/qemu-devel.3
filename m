Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2B606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=FU0oOoJp;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=RiFez2u/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdV-00060l-TI; Fri, 18 Dec 2026 12:20:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdT-0005yC-BN; Fri, 18 Dec 2026 12:20:51 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdR-0003Yy-3F; Fri, 18 Dec 2026 12:20:51 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuBWk2323656; Fri, 18 Dec 2026 09:20:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=oCoaeo/ohEeeV
 EZeswlior23HxTSw39rona5autXmnA=; b=FU0oOoJpxLyeqQQZ31xwtfQFUcIjB
 Btnm4XuJMuAZIsW3fbwyMxqddt5DX/5e4C2LLX39r/XzrezTWDULh4GZnDKDeCOF
 nCbYa9cAOhiTqEsIj7Pyg4gh/UrfK1eptkY9OYDXiXT130CjfZntEG+i2Oxl+ce2
 H0oCV7s5qZDo5fKO8S0+hh5bDV0veRDogkJ52IX8h4v409Y2Sg5NolY15YywSXcr
 h9lPiaJSMKwuTHc3B9fnFt2FkkpvG5VLmh4EpeYt9ygcRmOkalVmyCIMLClNAMgI
 47PRh6xA3gyhGXB6fpPMg2UqlThKBYd2jTlHSkBfLF1SkvxC5xTHjiNvg==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022141.outbound.protection.outlook.com [52.101.53.141])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmj6db37g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qQXuFCDd5ENLkpQX5d/3ZmNFGrjIPS5Ywqah6xMVXCAdqrQgbXN8cqqcCP2xhNSYNQKcTchfUuH9GH6Mrz/U+VIqVE5QUfoPUOTVRQbx3ZVCkFj4fZtMTxLPj+lX2qVifVMADgLRHpSUU9q5IXtQdQs1JHBslmSoCm6ErNcf6CS/1HwEVgLVcH5g4xEA6Mrvk91+Fd60NI9dNT5VFN4RCJ3CnDgMMP/ypkPXHH57aa9h8ssN+SExRu0Z9E645vcQjZY4SXgxZG62IZPmu2NVeI2iV/5CrM4Up32jo5odXi5La+GoEy+4t4TaQ521gznBqnymstjR1cmVFM6nqFbOJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oCoaeo/ohEeeVEZeswlior23HxTSw39rona5autXmnA=;
 b=QzNn6NmTZxhIRw6droShjIFRnJ+CUhBDbYZ1WjsWRhmziy+ov4iIPiYvWtaIe1H2g2BvpB0kLIYBneoaCB6UaVe7OTst0EntAwSkRNaqC/p/cUy46VMPYWVkJP4WuiXd7yAw+axthQXSoojLmqMomcYGlywROZaEmxZ51IU9NQ55us1pt66XmhH3s53VPIckb1kjXlKondiIDLSCiY7S3BGK0FyxdiakVvlFgtW0RInb9wXoctkxyXtVvge/Roa+HmDw/okcAKhTzuK6UvuIyIzra7Au2WgEG9dZJlxJk6tzo0M8I5xncvUBdkWsPeFp5D3ZQTs4Yxzo8CsNhK3MDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oCoaeo/ohEeeVEZeswlior23HxTSw39rona5autXmnA=;
 b=RiFez2u/pwECEDkVzV9zNfcSfk5bAm2/XyobWOZaV5Svv7qBlwp8b6VgGktOUAWxT3rR6UOUgoy4jryt/KOMsAuGIbY0oxCQ52jZ2sObj6W6++k08LguF9aJ1GUX6biE/ci8Bahy5gATutyUtwy6ktqju0GrJQXOHD3js41SsbLvoJypU02gIcdVFr2ztNQh/Isvb121hjk68rfUzIpLv/aJj34RPWUGqapdI2bv0q3B+DsBTT6eJkSHMYu1tcupb2NiBuvZuIx0W1Bsfa93dfbxgzHJmkLFQ36UIerBq8m9WKaM5rIhvQlShFQrmMagsZxa+RtgR9/+i7NN2fmXgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SA0PR02MB7323.namprd02.prod.outlook.com (2603:10b6:806:ee::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:20:28 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:28 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 00/29] pca95xx: merge PCA9554/PCA9536 devices
Date: Fri, 18 Dec 2026 17:18:25 +0000
Message-ID: <20261218172024.793692-1-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0230.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:372::6) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SA0PR02MB7323:EE_
X-MS-Office365-Filtering-Correlation-Id: fb7195f3-e552-4bc7-99cf-08df5d2b3601
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|6133799003|3023799007|921020|18002099003|261009223027099003|261028144727099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: /oe9L6KTjozLbAthDJIN60yX0pa4KIEDqXBWbYJfujRHY14Mtwqe8M2RRZxEYnqHDBnlOi1q+6iY1W5lWZtj9IXJzPhpYViPeA0V7IKkfEHTxtmonjIPS5+WMtNHPJGflT5dLseU4I8245v5D0PVvg/O6pfyh09FKlK+5EMTNOjew3qR7/0OLfJteS7EMucRodAD+r4Ur6XsPVdc7II56/YPlKiDTX9ICEgvdwUuThvUnI8I/6rDK60zf0tqV+N99hMrTUpZq2e/6MtRFWKzofybSjjSNfRfo6fHWNVt0EEvROYa8maiJmvmYzwrnC4n3RxjdgtQyhG7y5TM+r/TA3m9fTBPk6uMntjymyOo+qvqLZvHb37z1sz3kP81RNDfR0/QnRgsEtof4DaPSuYegqzcrGf5/iA2dnzg2e3rYg0Lq/abmAvVPtu/dUQ+zXb5ofbHUUMSbmJu6ujTvSyzF3sYiq/cOycHzgo+LFPjOgyUEAfTKmr1NcpcsOaGwmDXeBC1mlklekFLNFxtd2hNpDG4vOCCObJ3aoaXhxAgppgMr5/koA/RMld4bIo7fciPjvvggXrCipXJqRfbDmLTkGq6lzPYyycBG/TqXdTast3p24ZBHAPC+tcM+DfNCY9ToAD/t6uwZJoSJk05OcycqyvQhEq6l2f7a5J/LZGvCMi7UalreWl+0wuQ733GsX6W
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(6133799003)(3023799007)(921020)(18002099003)(261009223027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?d78gdQzkOH3qboHNll76ChHBE4+od79COYXeqjrT/yYjXwEHsaJIa7svzCrd?=
 =?us-ascii?Q?7ilsO0ICRSvl1xWpy1NVWL0cR+zuEsrMKKiOB9ImTbp4CbKVFmpyGSsRPHDu?=
 =?us-ascii?Q?pW9PtY5YAq/mp1Bt34ZSrh3iXwPt7PvMWk/4gHto2vKvDbUa4aSvQkz85ZYO?=
 =?us-ascii?Q?nfHjz4RNzHET+rzyN3H90FjJ0r2dpZnkm2lhY2E3H1mlDkF90JFGxWYG0D7E?=
 =?us-ascii?Q?ZXXz0fLLD/ZyLfGJRmCyzJM8HMSnku14NP7njmfRzqBXr6VfjnBG898jv044?=
 =?us-ascii?Q?JoquU8kIrbiIrO2GznkcN4HbyBjlgp9bThn7H/JED8uuyH46m2+ZekiG4+Q7?=
 =?us-ascii?Q?HV0LTdwP0Fy8g+1MMvdKmbkEd8gPvfa/f7QJhcV8GY0GPtnd1UOK11FRl1MI?=
 =?us-ascii?Q?83qriICCF6L4Fx5EJkDjqt04Vvrfo3KR1r2VkLS6qTXUDVWBY7W4TeA34tqI?=
 =?us-ascii?Q?c8odW8gDFd/h6Ip9wrvFsNhx0HzE8NPLvvcFtWdwp11HE6U8tSaeB2NSHhq7?=
 =?us-ascii?Q?llksOmczqIMkmr5LAH5iLL6dsnNoRGlWFegGwq65mnCbx8zmJc1Y+tDHRnH+?=
 =?us-ascii?Q?uo2mYHXpinPXZIuV1vKM8mjdVVzxEdTZ2ZW5upgtxi/x/9ifep87DEnSgjqM?=
 =?us-ascii?Q?EaLWrNr3LRyBYO9KbU5EZBQQwa+KUlGOHmB2JSMDFsmgVuKP5N3xZLrsclax?=
 =?us-ascii?Q?8lrQzGfeihzk3wlOzwlT2wmNgjTmTz3yC5GAKaBDgzH17PvTTPYsmghrDrlh?=
 =?us-ascii?Q?GBvfx+3ofhZyYxUg1Rz0HsNbpctIC/VcxTwRjkDPLIoAtskgDxHgfE7t3EvI?=
 =?us-ascii?Q?BuoTy6o1bO+IcvFJh6Mxofoa3KqSJkKH6kvM6AwIXHHJKoilK8qTemuetwIr?=
 =?us-ascii?Q?BoxahweexWQYsPdJHh2mjAwusBQ9zRuzFBiVd7pXNZVwJ//SWifcf8rJjk1d?=
 =?us-ascii?Q?BdORTaSbd3yf8Li0WOWMR0oOzgsNcKoyq0gUabSESdO1mCJUWIFvvGZlyOe+?=
 =?us-ascii?Q?W87KQr36uzhKH1DG44tD7sjarKZ5t4t/ei1iB1FIebB5BMfgEZ3ieBygc2B0?=
 =?us-ascii?Q?hCW/EvdVQ10+KxTCCM/1kzYjvnMedUZY4GsM60Xf51neJC8ss+856sQ/Kbvw?=
 =?us-ascii?Q?g0Iy7/PjXmFyuYz969DKkGa0dHv4HbgdnHmlcT8zwZGgAxvL8pThmcxpRdVj?=
 =?us-ascii?Q?sAHq1+gHPtbnJwuGIhHMlvCInTP/ITxAwgWlzjKZ1quGEM8YLB24BXIGNhMl?=
 =?us-ascii?Q?nQ2RlQPuIUz9uhWRzwtOHjsh4SJTIyFGYTeuWKX0yI/pNDS8V7yZW/8/4pqH?=
 =?us-ascii?Q?VfZSiD9ph+8qugE8Q6IL1So9N5yPyHtinNeTGvxMv1kRPge+DjRUAVkAtfLa?=
 =?us-ascii?Q?E8PaL/XZa5HwzSJ3V+nMFiR4LY6dwgG0pv5Qx7VZ0zgNEt2xSpQUSJ8PbDUK?=
 =?us-ascii?Q?KwSs2VUXvxwYD2yqLeVZqvr1kbVmyqe6gVADEL3WEyN/cuX6w0GiW8GSvlPy?=
 =?us-ascii?Q?XijTuyv0FUHp6adCeToP2QLsGnElVdsHjgQbj55zajtqU4XG+UOS+K+sW1ck?=
 =?us-ascii?Q?R0EMeainmEAtqdhyDwC/EkG7IQuhwfvvQc6MYK0hlD5vWN4YCSnNuS4Bv02b?=
 =?us-ascii?Q?R/iqvJbCfrtONLNM9Md4NaqrX5vRqgLDx1ZIWu8NYQH7dKoYDJdikK1hbvHM?=
 =?us-ascii?Q?V+GhM/xxIyK/P7cXqvEyVzcWit6ibOEoAR9wobkyG7diwb9ddflYBnR/D5AO?=
 =?us-ascii?Q?93y1akr2LuS2v8nxuxOPNj5T0yPT+ws=3D?=
X-Exchange-RoutingPolicyChecked: A/5op4p12gktDZVWpS6UV2jbTqK0Kvv5rlSbmoTsgaiRt/8e970JixCubV3KXF/dUALPxwcuQlBiMxW3Nho0RfH5VQIFCwamJaMgY3YFTcjnJw7O4kiMi1xXumth2AuyKW0BIG7+tMh6Wsesrr7p6utPMGJ4QibOpFbHHuwbqyEHy2tvaBvmI090FdvCGjNYukxiUrU57oGK5LLCxBD49/TVYd6hI2t+9t837A9axJeo4OqldnKbPC2D12nvWZpm7uBSM2ovfPgxvos6/AzQVNMnsL0Yh1iTwW9U8hrAvoiZu14BUyyhqQNC6tJ5LoaOD8tiKgjMV7C4ErBRJSKp1w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb7195f3-e552-4bc7-99cf-08df5d2b3601
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:28.1980 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XUVJJMYahGLQxMRYAgYXSaraEjH1eCGhxclRdXPfVaSfLSDFRssctH/sZzv34s0coopNTR1J0ggq50oYzspnpCmHo+kI/8CxOZkCzlRELk8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7323
X-Proofpoint-GUID: 0zvbMCACMFEpqrPObeSujS9hqnO14_R_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OCBTYWx0ZWRfXy+mxT1WVLduZ
 z6OOj9V3+lgbY2uy/syC+unKJFjAMTtAKvcmc9lBLHg0grUjNVFdvTz0SJnzZnOL5S0yHDx5qlt
 wsXaNBy9V+7/oV7fkRrKX5ZW976a8hYYX89e0sdTlYF+3cl11LDineYHYvdhOaS25KGHa1q3pDc
 8KqLjCxCJv0plDzHrYZZ8VdTaWbq73UtJ17U2hZoV04i5CoaTi9N/5Q46gcF9oFTCGV0AngIWzj
 awXnZu1UTpnOJwDW7740rtSJf1IJoNV8PcR4EO+uWBimX9mlOSfumquMj4bzHEB2RUzoAcv/Zel
 MfIh8lEah68x/0+T+iDB3Zhk065GKbXAaeV7YyYeqsMUa2dw0ms1nin83/HMLcAq7Wy4iP5NX2B
 5+pdsT3xUp/YWjdqfb6ifyQN43MW5xasull+jg1Ewa59RPGrd4t48t0O+hTHZvckMmh8oWgrcGT
 0hUvaWcrdHcKueIzupg==
X-Authority-Analysis: v=2.4 cv=Vf1ir1p9 c=1 sm=1 tr=0 ts=6b256b5d cx=c_pps
 a=wck1Q1pII696GML7qL2HzQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=GaQpPoNlAAAA:8 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=zyFxxbM2uXTzf56z9pUA:9
 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-ORIG-GUID: 0zvbMCACMFEpqrPObeSujS9hqnO14_R_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OCBTYWx0ZWRfXwgovvH0+N7JS
 OZ29mxDkoc0pBaNDUItBX7wENQv/JLQhP3qj2RVZfUMVXkc8SNkDAKsHWvKrI6M2hNq6a3I+iid
 Cenb+L4DKdZAPytMVsQdMQ9bcAZCFpU=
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

As part of the recent QAPI schema work, Markus proposed a series at
https://patchew.org/QEMU/20261106110440.3552588-1-armbru@redhat.com/
which requires the introduction of a separate base class for the
PCA9554/PCA9536 devices.

Taking a closer look, it seems that in fact these devices can use the same
common PCA955xClass and PCA955xState in hw/gpio/pca9552.c since these
devices are all related members of the same family.

This series updates the implementation in hw/gpio/pca9552.c to allow support
for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
are updated to use a pca95xx prefix indicating wider device support within
the file.

Note that this series consolidates the gpio/led expanders only: there is also
a set of PCA954x i2c multiplexers (e.g. hw/i2c/i2c_mux_pca954x.c) with
different functionality which remain untouched.

The series passes "make check" along with a Gitlab CI run which was helped
by previous authors adding a comprehensive set of qtests to cover the various
bits of PCA95XX device functionality.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

v2:
- Rebase onto master, many updates based upon Emmanuel's initial review, add
  Acked-by tag from Markus


Mark Cave-Ayland (29):
  hw/gpio/pca9552.c: rename PCA955xClass to PCA95xxClass
  hw/gpio/pca9552.c: rename PCA955xState to PCA95xxState
  hw/gpio/pca9552.c: rename abstract base QOM type from PCA955X to
    PCA95XX
  hw/gpio/pca9552.c: add autoinc function pointer to PCA95xxClass
  hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
    pca95xx_led_pin_get_config()
  hw/gpio/pca9552.c: add read_reg function pointer to PCA95xxClass
  hw/gpio/pca9552.c: add write_reg function pointer to PCA95xxClass
  hw/gpio/pca9552.c: add update_pin_input function pointer to
    PCA95xxClass
  hw/gpio/pca9552.c: remove dependence of pca955x_cmd_reg() on
    has_led_support
  hw/gpio/pca9552.c: split pca955x_initfn() into gpio and led
    implementations
  hw/gpio/pca9552.c: remove has_led_support from PCA95xxClass
  hw/gpio/pca9552.c: rename pca955x_class_init() to pca95xx_class_init()
  hw/gpio/pca9552.c: change pca955x_ prefix functions to use pca95xx_
    prefix
  hw/gpio/pca9552.c: move led class initialisers into
    pca95xx_led_class_init()
  hw/gpio/pca9552.c: move gpio class initialisers into
    pca95xx_gpio_class_init()
  hw/gpio/pca9552.c: use oc for ObjectClass parameter to
    pca95xx_class_init()
  hw/gpio/pca9552.c: introduce regs_stride into PCA95xxState
  hw/gpio/pca9552.c: add g_assert() to ensure pin_count <= 16
  hw/gpio/pca9552.c: prepare pca95xx_pins_get_status() to accept lower
    pin counts
  hw/gpio/pca9552.c: prepare pca95xx_{gpio,led}_update_pin_input() to
    accept lower pin counts
  hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,write}_reg() to accept
    lower pin counts
  hw/gpio/pca9552.c: prepare pca95xx_{get,set}_pin() to accept lower pin
    counts
  hw/gpio/pca9552.c: rename PCA9552_LED_ prefix constants to
    PCA95XX_LED_
  hw/gpio/pca9552.c: rename PCA9552_PIN_ prefix constants to
    PCA95XX_PIN_
  hw/gpio/pca9552.c: merge hw_dir legacy functionality into
    pca95xx_set_pin()
  hw/gpio/pca9552.c: update naming of trace-events
  hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO devices
  hw/gpio/pca9554.c: remove old device implementation and header files
  hw/gpio/pca9552.c: rename to pca95xx.c

 MAINTAINERS                                   |   6 +-
 include/hw/gpio/pca9554.h                     |  39 -
 include/hw/gpio/pca9554_regs.h                |  19 -
 include/hw/gpio/{pca9552.h => pca95xx.h}      |   8 +-
 .../gpio/{pca9552_regs.h => pca95xx_regs.h}   |  21 +-
 hw/arm/aspeed.c                               |   3 +-
 hw/arm/aspeed_ast2500_witherspoon.c           |   2 +-
 hw/arm/aspeed_ast2600_anacapa.c               |   2 +-
 hw/arm/aspeed_ast2600_bletchley.c             |   2 +-
 hw/arm/aspeed_ast2600_catalina.c              |   3 +-
 hw/arm/aspeed_ast2600_sanmiguel.c             |   3 +-
 hw/gpio/pca9552.c                             | 685 -------------
 hw/gpio/pca9554.c                             | 359 -------
 hw/gpio/pca95xx.c                             | 938 ++++++++++++++++++
 tests/qtest/pca9552-test.c                    |   2 +-
 tests/qtest/pca9554-test.c                    |   2 +-
 tests/qtest/pca9555-test.c                    |   2 +-
 tests/qtest/pnv-host-i2c-test.c               |   3 +-
 hw/arm/Kconfig                                |   3 +-
 hw/gpio/Kconfig                               |   6 +-
 hw/gpio/meson.build                           |   3 +-
 hw/gpio/trace-events                          |   6 +-
 hw/ppc/Kconfig                                |   3 +-
 23 files changed, 981 insertions(+), 1139 deletions(-)
 delete mode 100644 include/hw/gpio/pca9554.h
 delete mode 100644 include/hw/gpio/pca9554_regs.h
 rename include/hw/gpio/{pca9552.h => pca95xx.h} (69%)
 rename include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} (74%)
 delete mode 100644 hw/gpio/pca9552.c
 delete mode 100644 hw/gpio/pca9554.c
 create mode 100644 hw/gpio/pca95xx.c

-- 
2.43.0


