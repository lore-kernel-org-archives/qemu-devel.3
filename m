Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBCC606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=LToyGbtl;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=mIaZXSAV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaygU-00038q-6I; Tue, 08 Dec 2026 12:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycn-0006QV-S1; Tue, 08 Dec 2026 12:05:10 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayci-0000HP-Pc; Tue, 08 Dec 2026 12:05:08 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekw6O3649544; Tue, 8 Dec 2026 09:04:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=ZWEA7EUDeeNESLIkT4XLW4tBkqHnXyfKEEhbTYPhx
 HU=; b=LToyGbtlsrnds4FPQ5ejsct5u7BlMbw78M35rL73TuGjIsb6Uttr3LP+0
 Qs5jKP2d6OJMsu+/p6jM6eunLCsGXLsDg6Xp/CnaW+ZPh6F6pnc06mIDeXESPH7I
 Oy55WWBg7JG36a/qqIR9pPMt1NcmWsJqrCoyU8yIXmiPCbtBQmoazzeHYCrFhvdT
 Rc38fwtYLYm5i2M0Q/D51tz6IJJv/ZE9xzKOCjpUplB8RlW7SaM+fryEtLZL8q0k
 Zr77eEMvysLQyMZRPebTRnIQSTcYQai10y34N1BfADAbpzIiW69Eobmp/a04+Hr1
 f8S8SHQc42RQAPIpLioeqoE9/k6ng==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11020076.outbound.protection.outlook.com [52.101.85.76])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhat2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lZ2om00kEwYCEtjqMX0TVrXnv4J61jR15ePQ06p7uigz3iyrBLSyDZH30SpDaR1nmpjKBT4BoX5T+GwUwbhK1Hff0d0rZAbmel3RLH1bJAvOLC5WUgBQZ+Qf2v+XQ6WwXfVZckvRdGG0DDeho1PpzRQLrl2LnING0iGsymGx5onnyJdK0Pq5CfnEUAi++0HoVLlNNzGL9IkZFHyvs50fOP86r7rvnC8XhCYQDLV4g7+i8wqVdYiqCDkZz+tqg6OmLTqoENlg+vN1MJTFedBqa/LBhFrlQoChHnaE/dioiPKjkM+gqhq7K3h19oj+OwyUrI5hEOetckpGkrLuJnJbNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZWEA7EUDeeNESLIkT4XLW4tBkqHnXyfKEEhbTYPhxHU=;
 b=GBI1N46Vz4sGv7ooEBngWIKj7uPAdOMHyGe2VeD8tmb32fv4x+Ool2ccrRVIKGM8uZGitJlGwRtLd+yiVrygCSZnvVO7Sn6n8TtfleZn3jCJgYd3fgisCNr2iI5wuIISPZvDh7pyuxGDAl9e7/t8yiUH8oGVDlFQI+Vom1rFGQt45HmdQbDwpYRWmB7pcBCJs19Sq58lpm/o9yv3MZy1ff0jlp7qgGbtUWeqOWLDR05MHiogmEsfBvPUOfyp19Af10y1bHeIg04E0QawolC7wjulBEyQQiNZaFCXXxiWMGvCfhAgYN3zHSXB/D9LDBfn1mTRExHFsyFu8FxdOljzxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZWEA7EUDeeNESLIkT4XLW4tBkqHnXyfKEEhbTYPhxHU=;
 b=mIaZXSAVjBVEmygh6VS1cBvhARnMBqcmkvf/F0mha4DhmjqGYT4WXZGCZmoo5lCjogfSTfdU6JOqamnAcRNecUJDSDcdtNOhGuMc0YxsxOy0i8Cd/TLtBmFsT0SlCVD4ZUFfHezdw3qRGou2yPG5Z4d/v7BMpprWLzBH73NPfB2EPlsFwfNXocwmKO8998vGhbPH51/6gn0UvKXDIiD5jo5uOAPRT9EhcGpjQUZbx7QQNDQ4GQSm+9lVhOeFFNfeD6W9z42ebAuyZyxTY/+can9dXl8fRQaRA6MfFlIP+hyxZ8HUvH/imWLQDLF5XW76stvK/J6QhUGaKPIusMlBmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:14 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:12 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 12/27] hw/gpio/pca9552.c: remove has_led_support from
 PCA95xxClass
Date: Tue,  8 Dec 2026 17:00:09 +0000
Message-ID: <20261208170322.2021845-13-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0014.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::25) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fd4090a-1d62-4a1b-68b4-08df554d47f3
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261009223027099003|921020|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: J7jwHCMRywhMZx2Jpx2IClQq0PZQo1C93PWsT0qiMXWiJM1joOeq3VJcy8AVIuFWGInVp2ApHUINP8JyWy4HKh27jufU1CbGU1BjAGNpNHniBTXhy6HaOgYNTMKMD9ECjdFaPux0IWh66K+Gz/4h0FWSFbAdoCY9qza32es0id1Muiw7LErTuaDgE2TWkMJYBcHYm6UmQsoNTWlvJhT6PXLE/91dBd0H5xWmTjHJ0FKZHtsEwE8qNP3NqG+xhNcM+JUrBjFTq3v44+9IGkTK/evmTCpA1hTXQc+4OljmYX6jurT6hIizdDkW/ho/tjqnYu22hrG4akniDhTb5iUNe8zFOjGCmtcN+tMFvL2ZRJdIoE66q/wYX6NLTWpYEL3J11sUTTgOxhFI4I1Sg05UQz0k3EFGLei+1gaV2POy6ChwmQg5c+g7ROgx41u2IVyUlnBjAkXcfihIQdOdsH4kvpS1N3X+gPidE2qaD3J60AdGklq7AAG12OryL7ryLI+Kqn4Aw1oseCrKDV0jinAyv9CGJY+9NxpJ+2YgtviWeIfJDtJl5Ql7jBnrQVM1jxyZti1tB/B1Oe+bYTAAZklO0RUusgudaohFrDA0xRXNclhpAqEqDdIn8E73IvQAoSwj5x3xzTirGnJnYbASiBphTVQ9RjuyffRzGcOLdbnAEXLPMH/uPqzwCEUmT6xfNi9wuWpTMzPQmr738ldvjzZZqwVbgXfIAqjxUooRsNvownAFaiVWEKI3japhgqeyRXFl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261009223027099003)(921020)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cLLg461dqVvZ9QjQdwaYPGO2iRpzRuinjMiec41HesGdw0aMv4dmvcBpjtsZ?=
 =?us-ascii?Q?RdIBRK12imfd/LgFb3jeZqFHymwFF5Z1wuu3ecVmvW4ow+yEFtHkFxCW37zQ?=
 =?us-ascii?Q?Qx2xc2S8dKkPNrRVZ6FrmdaFFv+7Q+Ev9l8qBa5grmMYH4MMRipDfGXQKvFO?=
 =?us-ascii?Q?PHCJgDzOKkQx7CSXlcn7NouO+0liA56lF/MHW/o+C+grqAD3MLHLJzTZ0I3n?=
 =?us-ascii?Q?2X/lxz+he8VFAMrSaqWKIyibZP9OqN2hqsNzVlWZj8iP0XxM0ThViLsd1jRf?=
 =?us-ascii?Q?Gr5wA4jXy9+nyTZ8W0w9CBbd18p69qqqKk474OnV4ZQ4nelthAfh3WvccpGQ?=
 =?us-ascii?Q?SyvTTS8IFnX4imvutviiYCN3si100RXgycHX696c6i6CZmZcGNhX3bdKPRna?=
 =?us-ascii?Q?DRajWymf2YAnb1LWrx5OvPIPomeuL9sFulu0poamPLYr9QN9FjxoQo0FjEIN?=
 =?us-ascii?Q?rE2SqrzSGf3SDJ6IzU4S9c2bJjtizZVd3JsBvJHA8ZgRb9eql7KFs0i7mdeu?=
 =?us-ascii?Q?FK0c7TOGkWXHY68uxCPQk1hxbBNDwigICUVyCR1P0cI+POMI7ETb2CRVk+rZ?=
 =?us-ascii?Q?VnGfi9zjkiROdixwqAcOf9SNCSYEb3iR5DR9DX0NY1lslxaL8Wj55w1lEaXL?=
 =?us-ascii?Q?J/3ltsOEJfAZcvrF50wdJ21WqniWFWJRFkCFZfUVoY0U4zegqThQZythfubg?=
 =?us-ascii?Q?1F6mESUQerRp2kgGR1OajLK0QBhVcCd2Y3YfI+8E12rLJ2ojCalKG382PuNb?=
 =?us-ascii?Q?ldMPnuOpqw96wMbetSSunBvQ52MAtX5ps48bTRIANCydv7VpVpIyhdg+UYZ1?=
 =?us-ascii?Q?Eptt7YVZB4VEFkuAhYbEG4ZhjdS4b/M1nGIfhn+kQNusVgsOT7CLDmsuJQIt?=
 =?us-ascii?Q?RP5rMxIPsbODCYnar1WYkXswJjr3RZvd0xkFELdkDe2pABYpLukis6dXGHRk?=
 =?us-ascii?Q?CG6Q+vapD1wnpCS659McVJzHExPXmf64NspaMzegkUNJb97+pugUQrJmA9DX?=
 =?us-ascii?Q?1F11/EOShyvq78YNf1i4nmSRJ/hu4X7D0fKDAqHiuBEJ5gGmeJcTc5916VDu?=
 =?us-ascii?Q?XaN+ai47oslnbee6PGg+mrWjUzhMbPZWh9FYC+N3LUoD6P8r8utBZKluhkf1?=
 =?us-ascii?Q?ZLDFanzvollQPDo1lEmmBpXCocgPBDxEgHBhdjpYCNW0attvhq/ngZO+1jis?=
 =?us-ascii?Q?AU8imc2hoqUa6bqiQSp3rek9LX0C2Gkn9kp1wcG805Nge3kVaEyquLbyXACM?=
 =?us-ascii?Q?lLiuZgSpsJb354Y4X+Vts472mCW/L819WQAI9AyNjsEv1UgSYTnY7AkPKL0f?=
 =?us-ascii?Q?zZqfneJNvQ7ZtqrXJj/qcl0H2bp81Bph7/ISyK1iKWCXW4wKCMbOqKTxwbAf?=
 =?us-ascii?Q?tKv4Cir3Xy+DwPuIQBM+lp0jzIBoO8sS7XAeXtVhYUw0HwI1rMxKyf4NUZXY?=
 =?us-ascii?Q?AeHr1wrrGC8xfDHdgTenXCpKD7VMuRSapGO6SeiM5Sm/d9cTdmgJPONykEHp?=
 =?us-ascii?Q?p7NnYCyYOGssTyAKoyKHssFrUaRHiH7ESP8TTLtrq3KnYjC4KIEfkO5J35nr?=
 =?us-ascii?Q?Vd54DFvPsl4BQuZpLEePXQEvNHC7o8Z3TnQL5XYWip14L7nETbYUJOBC+6gC?=
 =?us-ascii?Q?DXBvzeVhi1tc9s6ZV9qd6+NgKPVtsZV24z0zXy9bJ34T0ZOSXjxhqBFX9Dbo?=
 =?us-ascii?Q?pfCjEwBHjTD/GHkaptlJ6IUAuF7fYrDdArEMwQDslp1wsqVn0WZnQdZhs8uB?=
 =?us-ascii?Q?30Ne+GJfEVN4/vbTZ3KmyzwRaRAt8cc=3D?=
X-Exchange-RoutingPolicyChecked: k4JmaksqhCPDGgawHqNObybo7Ux27NmXt9J/K6I9WBZ3OkFnXVCDtixm+fH6uQeMbd37BMTlDL/IDziYr8fdXTHx45TXc6vcT5N/2pUb/JVznKbgxdmnkqRJ0MBWTW7Q3aYyv7/Skgef4FPYlzQI7lXUOZdyQfFGJm2LDIX3Qu0Eg/e0PxNWg1G6xoFTNQAiwEtCSBm++AhrtKqFZt7NAQDt5H7uaguISIqTV1F0q0KmcbonN05TtqlIRLUezkLdU6GMEKgKs5VHPipSHZ8UtVSn0hwkLisoowWFWPaw9YHyHsoUYwa6/Qj8605mNsB2DVUz7Be07DdoVVspl2Tr3w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fd4090a-1d62-4a1b-68b4-08df554d47f3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:11.9260 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dhL5VxrX5rUvqSPg2AfGsL1bZvPpofbc8C+Q1ZLQe6OuDvxmN08wAIQjIyd5VEHrhry93GbISznW33NFJ/jWKR2W65wgtba/inZs74TKPCw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX20KpBn2Ld4X1
 HZdOslQbq5oP8o5q1OTHmDL4hLX00h4FrcbMiqBoKhiYZBgKXjkRg3/6ktUnhpgO3rDklvm+gee
 AK7lawTw6rmuXkA4aHv/Falm5UVU3no=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4eVBYGCqMHM/
 aBBTVqzxXsXrKXH0n+Ki/U2dLzWvREDC4NNNZ0HzXzufrh1USpk+hILfsaSVFT7ZxYu57gNcNMb
 zBscr3wNeNGQBYmiT6gr6SY62KTv185DLVRstZzsT6y+mAvIRaWRpgZB7uZUoqEOfn2+Q5/vlfk
 9mRX2FWK6xzT//ueYnwEYcrwuQ3D/QFAhlu/wtrvAjhelPImnw5jxzXSACR3VTnmgTDIeWuC+SV
 8jf8qU+GNhLCXMEI344xupm6rTPDVaDZtFilpSwTGzM+wdHkR6OfWghh7nN2LaDsIJpkZaQueny
 LqInGtSi2thXh+IFYmDZLMmOI5sDvGMElIf/pHWsl7X4xENRiflwjn8e5wAakWNGKIs/4sRxMYv
 cg4iXVK7BIcilfMvZpGrNqqBveDsjkfOIG1VzDyLpmBfPMYBlbqyidHKkrmWid2AvZRC0Vj3jqW
 n5GQlqg7UYles0H6/8g==
X-Proofpoint-GUID: 50hm3u9Zjtd98QG53l7YwqVwFnmIoQ6j
X-Proofpoint-ORIG-GUID: 50hm3u9Zjtd98QG53l7YwqVwFnmIoQ6j
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b183890 cx=c_pps
 a=PU2v30DqrLDYHXTVxoobRg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=5hGRKm71sGcLTAAUO64A:9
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

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 0b4d064fac..b492f76059 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -58,7 +58,6 @@ struct PCA95xxClass {
 
     uint8_t pin_count;
     uint8_t max_reg;
-    bool has_led_support;
 };
 
 /*
@@ -705,7 +704,6 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->write_reg = pca95xx_led_write_reg;
     pc->update_pin_input = pca95xx_led_update_pin_input;
     pc->pin_count = 16;
-    pc->has_led_support = true;
 }
 
 static void pca95x5_class_init(ObjectClass *oc, const void *data)
@@ -722,7 +720,6 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->write_reg = pca95xx_gpio_write_reg;
     pc->update_pin_input = pca95xx_gpio_update_pin_input;
     pc->pin_count = 16;
-    pc->has_led_support = false;
 }
 
 static const TypeInfo pca95xx_types[] = {
-- 
2.43.0


