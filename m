Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B93D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=I4AC/pA/;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=yiWzox9x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayin-0005pz-H6; Tue, 08 Dec 2026 12:11:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycY-0006Gv-Tb; Tue, 08 Dec 2026 12:04:58 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycH-0000Bx-AU; Tue, 08 Dec 2026 12:04:48 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekpxf1662181; Tue, 8 Dec 2026 09:04:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=+LKHFVh3zY4O5l2etJYCVgWVWl8xWLsYbweWGrXCN
 8Y=; b=I4AC/pA/97rvmHl6GigNUk9ykLmcVhD3ok2qoiOAgMrdK9HR6LumdHYVY
 z8bbMstGuFsadZN2/xmeqj48QABBOQlPjPGnO8rN0Jw92DtZJ/Pl/BvYkSjajJoJ
 UcZDPHQLDty7zIY+NmREF1s+UNNSYoqtlso30GmUGtLC198ZH6xckAoMUZls1Xmu
 3THnRVKIb7Ut1tKmpH1igTOen+Ybl3UHlv1ZrdytyANqaRa2Usy6IwsRl8czckvn
 JYZFHCh/L0C9iPOh5NUJHTDLtGSNDi5zMJ66ZqCMj4WFqk2WTyMLTr70M5PROrQU
 0t1bOS8QohwrBwjCF/Ma41iFuiaIQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11022073.outbound.protection.outlook.com [52.101.48.73])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4je0v0k8d5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YS8eXGPez0syEyPYYbPk3xATA5N4cH9wr3y6JWZ/ad0HoYsLeahpp2e+b7fZ9Gigsxie77Ye3NBdne6YoL3oPGJ5GGPaibk94i6+has44EDAlodvOxgmx9GILh6v1gfoyoK5QQijEPx2II3MMvDKTrWT1SZRp99SDRDRDFCg6cZxjWeczC06KZgj40ln1nLNAlUHwOBOxFjhFD9AqglUOkK8gHjDHUgQTNLW5FzJEmZzMpKfi9la8l6tYIrFuRSY1YvxHRSewPu8r63mbQB23e4rf0I5EdGlHTUoTPKO1iiC8y9tRiAuaFrZzezSo55Wn8KI5O83Z72EN2Icxj3oYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+LKHFVh3zY4O5l2etJYCVgWVWl8xWLsYbweWGrXCN8Y=;
 b=myca+4HMSStQ2ueGp1xq6Wvgnrxolh/L/OW6KEzngCiGD/FEqAo5rZPEG34PWMUw9oo2+N0+kmJ5C0c1N646GRHMi2aTwYkCkqNfr2hxzpMKia8s1AfIolDwY9bFtR7bYEfRZL1JagfqPIILNOgViENjx9+oKOmxP+SyJWiIuuB4SqHjQoSVnf40pb1fQ0pvsDixSHVsmYGWfwX8m+viUMXedt75j4S5R7fm7kGjmmgCo3uHJAw7GWzjILqP+0AxYHBGNAsLFP02HzbNx5tN4j+UFt14hXlUGnNKaCK7pwC0PQF3ewgO39AyT8WMoA7sYRAqg9fcS3sNpvk8YFULKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+LKHFVh3zY4O5l2etJYCVgWVWl8xWLsYbweWGrXCN8Y=;
 b=yiWzox9xDMmSG/WJvVLFR0KwZe6hU3pgGlHHTQdH8oFXjbWIyxajRUNIGuRV62o/KwyTtf/vHo/vCZXA5ZvvLwu+oQuOFXezbQD8IqmhR18vcngZ1wby1jZIDMY1fYhdWihabA0nHG+l1/+mxEZDHZBJDHFfcAXna2VRHM61jS7m5jbU9Jca2KG1T3ytoJzsXouHaBPaNLT/GIqVxO9QpKjnuaGMicMfDF74gqMfrNiix5CLiLQwj4ujrFqOwmwQWxV7NUZ4JwmiCBrd4izLTr/C556ntaFLPC7fJvUZQYT94M557ZMOdGT1ex9UD8GrDIGFGPOjgsVUsEbcUpOkDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:04:08 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:08 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 11/27] hw/gpio/pca9552.c: split pca954x_initfn() into gpio and
 led implementations
Date: Tue,  8 Dec 2026 17:00:08 +0000
Message-ID: <20261208170322.2021845-12-mark.caveayland@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: de983087-9991-4831-506c-08df554d45cd
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|376014|1800799024|6133799003|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|22082099003|18002099003|56012099006|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: y3zkuXniw9JNMUbgpMzYikCWhB2yl7FqIhBTvqu+w4X7lKP1Ncd+2XINOS3k5S2Q6ftx/wke46eDvydMhJa1gyd5VUdqDreNEblyQKWE4DJSCaHRLeWQXufatqrNouIDTnhENEe1o46nQExVfcpTIhrC6DbYQp70hTIaMs40G+Efl5IL/s24OFWIkHbt0CK/8Cfa8vvZyIVY7+JypPJcXCJ46R1y0M5Zf4zI+YKQD/phAVcmbedijEfDcJXFWB/uJWaE02HhXxWilSvPtIEDNpC0KxnD6+hN0gkubTOvahsUGUL/PaDtiB6pUj/sf3nJ20mAJ6n8wG14KFPZOrKAmtw4GZaBZZ0dmHnxSdLuauFRdRVsXoRqa6tVrj3jqV2EYgYdl3H0Pl1+mE+4KbPhWS5rLxHHSWzJh8RWAjr5ilTY9ovAY85jqJqfzlKUejcQDecLvKFXEYvUpQsLxODihdNnFQV7yQj837DGIKHOUqXEsgRXUPzyi6kFoy8D4iFlH0k580AeIs04wPSFo4++UzOSFgfve9E4ScVxqKQVwYKf0c79zveEL46BbC6Gic1x1HKCsGVbAW0kyfgovhV5kdtlsymyYBTEzI3+nPrcw8xiPobYxdQhPkNqAuFwdHqPXq0kx73uLXY6KIjC8Q4TWdBYDVAWQDWtaL9oHpYM+JjBEMBqBumCScPhUIu5tqFOKKS/anXhGNx+D+1eDVXnz/jfbLcxR9htraVXn7oTcj3rjukDDdrHhNy3W+VsLZ6C
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(6133799003)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S0qahyHepnm/tEUUuuJ4aZVYrU1GlIBJiDXX2VhMT8h2K4Kt3lpXbJQBxW90?=
 =?us-ascii?Q?hYdMU71aWXw6wJZY3x3smAAAySWUp9euPr/mox8wAw5ZRIhGV2NgQG1GcRXu?=
 =?us-ascii?Q?gMBMTqBK3U18Y0YVC9ib7Jxllqi6e6pW1EsACqu5UuaPReyKSW86gGmjwq+Y?=
 =?us-ascii?Q?cLqH56htZtF9Kdwe5L1tBL/9K9PnNpQPSY46TM62DwAsMClkTBNMSBsogxT6?=
 =?us-ascii?Q?/vmZw9rU4ivPokp3k7S/lkjzxi68UgWmTOSCm7USpS8P5CmgbbnC1/z9hSDm?=
 =?us-ascii?Q?zZIk0De67S2P9ln1+fqoMA06i69mWT2f+8XywnFuc5fFRN4hJN/XngxWZXe6?=
 =?us-ascii?Q?kD5qMyTU09jaBPTCwmcxhVKXyXXif72gapOeuDEmoacU2diCGp1DQIlfBPRT?=
 =?us-ascii?Q?xoMNlAb5tMnvK0pK/7UfoDzFplbRCD4bodx3DSqd5PG8qM5TL5ZMyFD0B0N0?=
 =?us-ascii?Q?bLc3uzrC7u9GpUAVXYtv2pqhUUlhpJydaOw/vsFxVtfo+CuwzkIB+JmEMACe?=
 =?us-ascii?Q?1rM7J1hM+gimNYnVkIuKoNns1Bgp0jLUYJBp7zAGgo1s9IkkhMmB8naZbXso?=
 =?us-ascii?Q?1mhTViu5l8Z2HOSTaFFnWZQHkDezXdDy4vr6qjEY2IBxo/ActE+7B5pJseTm?=
 =?us-ascii?Q?8MOSI/ET7v0cC2galLpjFmOUsJPZGIcgMZ4XUiNKJh+gdrlP9Hgy8M3BC75u?=
 =?us-ascii?Q?ySxbOU00Ndiy/4tLNlhCdVtuaNrfB8Ah7ijoUq8wt3T3uksKrLwmQOINBg3w?=
 =?us-ascii?Q?m4BFO8QpHojATlJyWJBdIJrpeAX9K2M1Vdw5oyfFVkMAKLeGky2wqb9wsRgZ?=
 =?us-ascii?Q?fHf8onj/0jcmrtm/PUjc3uVw6jBvdew34mGufX99MVxO30NJIyYMmJ3nWk+g?=
 =?us-ascii?Q?2L6B2ae2yusOZUkQLwazSqZX0BGndQBIsIILAfqAqcfeZZdCbL7u8YBu4bjR?=
 =?us-ascii?Q?IrytBg7cpFJp/XqzoGjWSd6cubbKPU5oDr2K5ZpbNO1J9tkGYLB3KHYkPnXf?=
 =?us-ascii?Q?DAmtYHRQXjmISA+XIfk6lRIW0aAa5ZWAhY262Ll5+XTshT7c0ZreCSFvw7WE?=
 =?us-ascii?Q?/dc69aW8b0VWDGbyZuHhIvsLK1gy25s/pHjSi970/EcpVcol9x4qsPJbASp3?=
 =?us-ascii?Q?RbR26MJBPEdfopLpEwx/RYntQSIxtYqYBEENhpm+AaZTnXAvVoLYfMJxOLt1?=
 =?us-ascii?Q?s69ZrRCv/S5enfCK2o6BNpny6MZ5ivQYWMKVxGHGNntJ0hRPXZ+G/d7dfgmh?=
 =?us-ascii?Q?LOuDtz/klvsfgdfASatS6HZoAzT50vUqumJMxP4b9IHvskU9Dy31+S328Tk8?=
 =?us-ascii?Q?0SmiYIyTT8/qgep1Vhlxih2+9B+QFTGCmPOZaD5Q/H5j7lGjDxHy+OrVoCSK?=
 =?us-ascii?Q?8Pzec2pqld4oSo1+EDocwbj4LlR0ffsAYYSjCZpRG/wuCGXx5PuZjOpV30SX?=
 =?us-ascii?Q?L5d+ofKkTOXXsmkVRD6dv840+1Mu+O3T+khzf8wnSS2Gy5pSiqvSwBzB1ocP?=
 =?us-ascii?Q?I92JxiCRdRPfPMP8Y9RRjhfrKo9OfQIHHPDS+K+cXTs+10Ry08xi9VSKj2cK?=
 =?us-ascii?Q?DQhJAniDqtjLy/+6sg8s8dUx5rGClx2WbQJa6K0t4onKmTnmAhTIDacGA3W0?=
 =?us-ascii?Q?pB6kDAKjdbbBVjgySNtQpOQgwXZx0/aNkbz8zq8AjYHS3X/4qcqh8wOCX+GK?=
 =?us-ascii?Q?j5wMMoZ5sNS82RVLqSj753zj9aFLBrYSs3sosaOTo8dhohTfb6xJOPBg6KjS?=
 =?us-ascii?Q?vHGlK9nQf5WadcbGq409AIok61KeYI0=3D?=
X-Exchange-RoutingPolicyChecked: MjhZDKWUFZTkncVdH6o+sMfutJ5G5UpQtGawVtF87tQavnTP2MS0Bv4xOt43kkRZTp0k58Xp2mRGib8dJEVabuilMOS5ti+LON9PEnPr1OCZYmft6e9sCvDs8Pd/7+ipmt/v9xdjFG7MEEOXwsuLN9cS6lLdZ91Xwztn1ucW4gU9vG7oISv8FV7cnxzrUEI2brty+FqK1mitUNOUBRqpORYJ8h9wuSlot1k0wmbJ3ezKmNKxoO7uL1dL1ba6gzPKNTxoosc9DILPZMgqDJffJ5vchGBlONNfIybxzahwq8WG3fyA7eSKwiyOE4YI12m+1DrBuY9M4eWq0LveaLqwKA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de983087-9991-4831-506c-08df554d45cd
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:08.4449 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nEAuM5TFR33JgWZ2a8YZT5s5gTaiPglsOqLMR5E0EE8HP+sDmglppUqR68ZryifANaqrkAgHgaqmmzNnw6hAk8uIn6zRW7lLNxeR9pv0uJM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX5Vz1BzdPrepn
 kTs7hdZGsyj35HgHhL8RJBwVCNdfUWFmSrn879P1h+xQl2C1PZR3Hlr5gs54WE9qsGaITFpMoWo
 30ysPGWUInK7gEqcsBYTCpuV4kCPmRw=
X-Proofpoint-ORIG-GUID: 069vcLtW8p41a_Y7Sw_nQkKOOWi5ZmvM
X-Authority-Analysis: v=2.4 cv=BJ8mP1QG c=1 sm=1 tr=0 ts=6b18388a cx=c_pps
 a=o5n9MpPAMAXLgzyrJXPTXg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=acGggoeSWQWOOk3M5ZgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXzT7lerFQ2wfW
 c8Fpu+Q3gOorRjGVhLQjwL43C+9dXMT0QNezYd1zscpRsTpuGdSw5arhZjZKaURYXmAxqsVUfFz
 rL21eO2PdCgEvBLnT0BnJ5EoPgjzFbsXpz7LmzQo3oSU+T9ckwxMK6o44DDHpjM8ouf/Lg3t/tg
 XMHgoZa28m/adavqkrfExHWEDHaSNU9dQq8PAmsz2/ecp7igbRGcySEoRqCNh5GTsqk0Cc5Xphx
 R7RCA+yVhFhrxU2ka00NkKSThAbMjMbFJK9yeaSieUuq9RnJYc7uZSvDwOrQYCpqYrPbhXbKUZV
 iVKpmazqyIuYxsQD3sUT6noOVl/yhDnpYU8oVhtjFK1eeEiGJvPlULDuBxGVAsuEPYlGKCqmCWH
 96HwliMnaqjdjSm6wZtNQQhNUqWpBJD8t1xKIVg2xN2aN18H6L79yJBZaSBoU1wvfK+J+XkUdby
 IOdbTBjQ1H4NkgUfaxw==
X-Proofpoint-GUID: 069vcLtW8p41a_Y7Sw_nQkKOOWi5ZmvM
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 84a9eeb053..0b4d064fac 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -609,7 +609,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->len = 0;
 }
 
-static void pca955x_initfn(Object *obj)
+static void pca95xx_led_init(Object *obj)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
 
@@ -617,17 +617,26 @@ static void pca955x_initfn(Object *obj)
     for (int ix = 0; ix < k->pin_count; ix++) {
         char *name;
 
-        if (k->has_led_support) {
-            /* LED variant: expose the LED selector state as led%d. */
-            name = g_strdup_printf("led%d", ix);
-            object_property_add(obj, name, "str", &str_type_info,
-                                pca955x_get_led, pca955x_set_led, NULL, NULL);
-        } else {
-            /* GPIO variant: expose the pin logic level as pin%d. */
-            name = g_strdup_printf("pin%d", ix);
-            object_property_add(obj, name, "str", &str_type_info,
-                                pca955x_get_pin, pca955x_set_pin, NULL, NULL);
-        }
+        /* LED variant: expose the LED selector state as led%d. */
+        name = g_strdup_printf("led%d", ix);
+        object_property_add(obj, name, "str", &str_type_info,
+                            pca955x_get_led, pca955x_set_led, NULL, NULL);
+        g_free(name);
+    }
+}
+
+static void pca95xx_gpio_init(Object *obj)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+
+    assert(k->pin_count <= PCA95XX_PIN_COUNT_MAX);
+    for (int ix = 0; ix < k->pin_count; ix++) {
+        char *name;
+
+        /* GPIO variant: expose the pin logic level as pin%d. */
+        name = g_strdup_printf("pin%d", ix);
+        object_property_add(obj, name, "str", &str_type_info,
+                            pca955x_get_pin, pca955x_set_pin, NULL, NULL);
         g_free(name);
     }
 }
@@ -720,7 +729,6 @@ static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
-        .instance_init = pca955x_initfn,
         .instance_size = sizeof(PCA95xxState),
         .class_init    = pca955x_class_init,
         .class_size    = sizeof(PCA95xxClass),
@@ -729,16 +737,19 @@ static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA9552,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_led_init,
         .class_init    = pca9552_class_init,
     },
     {
         .name          = TYPE_PCA9535,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     },
     {
         .name          = TYPE_PCA9555,
         .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     }
 };
-- 
2.43.0


