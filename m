Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D0D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Bzz7e/O3;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=hE6PxzC9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayjE-0007eW-13; Tue, 08 Dec 2026 12:11:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayd1-0006bz-LH; Tue, 08 Dec 2026 12:05:24 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycw-0001TH-4G; Tue, 08 Dec 2026 12:05:23 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvAG540451; Tue, 8 Dec 2026 09:04:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=GUEcJ72YanYRKW78gEc4soyoNPi1/bSQZKqgcwp1L
 zo=; b=Bzz7e/O3TD3zngLWIFbDIN7BzSMkkqt0zkyqzQyIQDqwoYM/ZAs09AsQi
 i/T1Xy6XsU57UlNaTX5+kRs3YhlBCb7t2hJkZ3QIKYFWbmbHNKpVC89NDuRRUEm5
 18NzSf2CHsboHGuQSasSpBRqSu/nMMywFVsy5w2mkzOo9tQ0jBzHUNV/VQ5/iAPO
 bK8YBvPdPZx+E9dyXT3MH7gmapKMZFyTR02zuwzLj/G/V2wLFwFdYXQnQxUiEHDC
 l6DJx2Npjo3teNOSganG0BDfE0/Jgy6u1Cgcvz8b6hJf3fJ8BG5rGoe+jyqm9QNW
 Y9xHnHBoeilRNqc4DPD99XD2TLk3g==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021078.outbound.protection.outlook.com [52.101.57.78])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguec-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SYNVufp+Ia16HUclCjOGMoQXaXtc5CyYnachauQpeI781DH9yXDM1wbpkbSwJ7CzY26XnMFf2MGJ4EkTyP5m+KlHp/MuhXv15e0TFaM6P8nuDRm2gFKoVEtIyp+K+Ij3/v6g9qmQZInwfplL1ZiIhtLKv2WciANfbKJw62SRx+owVEiH7FqgpTFXNEgpizmqVtKN4zsZnEEyK/piJN1Y2AYefA22VVw1c1SVwYOi6rYZJ/01iZ2BI5ZjWdam7lE9uAGqAHVJeoX7aGIgAcTtU0iqRkdXvGFvJPLUXONbol1+e6Z/YQfK8m4nwAqtckvsmjgVPoca3L85MY8al/SwZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GUEcJ72YanYRKW78gEc4soyoNPi1/bSQZKqgcwp1Lzo=;
 b=q7szHHAR8CjWzL3sFfAC5mFc7zcRETiAbMAgAZtYhTm/s9Qp6izxJBWdjDkXPR4kcMsvohrOPHwc49TICeZj+28fKx22JXb+uiMZw7Vh2RdM6FQUq5TuLs3JpWxOAF0YcEhbYTIVBym6C1UmnaLas5H3BUH8SaWpqm5U1Ki2lROxqKnjZOsPfnCw79xdMdkuNit3Nmj6K2Xqv5AS44S8FrgjIwK6CautwqCr4EiN56JU66IXhrMVpVJbEH256+3PgPTKajxeyhN2nqm44deK6AaLtzwg48e5lLxVN2bc0uroWeHw+pOoUv98XpDyNpYj/6u8AaU+3TO/coexyfV/dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GUEcJ72YanYRKW78gEc4soyoNPi1/bSQZKqgcwp1Lzo=;
 b=hE6PxzC9IyTZmXPHPEeaJbmMLNFX3IR+od/a0k8qQQQr2o6iVoobuxvJV4CXP8ufU9mtAKjYaO8sKwZ4IuSeML0x7+ShTApYS/r5r3sERQJIYrnyoQuNJ1TTXjBiLsxY0zQaIjqt65/K5Y2hF1rEdSUjJ6m7S0fSma895O7hSKJ4RFgxG3m8N2bHHgKgY3gtCGFqMeTY8W/BzB4f1AlkgfcEaY8+tAAXgJcGCX93PvSG1xNDjM03aJ+Vso6TsKGxor9rGQPRNcm3fWEXvp2NcpUNsCw6YQJTXdG2IUZj+fMVtED6Lrg4786fTdM6WNjO76sDXn45sncI9RU/uEq8nA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:50 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:50 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 23/27] hw/gpio/pca9552.c: rename PCA9552_PIN_ prefix constants
 to PCA95XX_PIN_
Date: Tue,  8 Dec 2026 17:00:20 +0000
Message-ID: <20261208170322.2021845-24-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0043.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: a808899b-822e-438d-f767-08df554d5eb3
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: BZw1o24D7agxBi21vD7Yr7z0QLofxUJcQam6G9JgRR8A8dnOoETGW+E0Cf5tYaWXuYPwr6vHtVjvxu5G+JN+c1Oe2qD58vmuxNbvkbHWbvHoPKvIu1LuqORz0IBb36lYUH0KHoQD89v7Vd9MnHMFHthVHbCkGIWj9uvhyHqy4u7wWcTkCZcN56eWcLL9g1WLvjUsIWGpe+Su4OotoIcMlgeDruQxCyIT2O0Qr+Us2oA9jU//12V1teTzq8J/AoWsWC+m7hMDqGx0yEc3D86N5bhhVVYcQDdXWGA45e6wqYW2cCHT4Ckf7XmSEM5zcGFxfnx5hyLRh/F/jSmxo0ClehjNAgyQKN3Bs9pUKmE9XPUpVopOQoHyZRYe1R0y8zOrxOu9Z71zlBeWBFVkkbW2NvSOQBirdc0Go8WiqR0gqcQTd0WgKnUw4ougg54iCwY7MqeT4bmujU/IOraPdXvzPz1SlNCMnq9S+zaTHB/YwV5wXp6p+98Ti3fJCU5EFINpRSZ3XqCyhJeoXIkeM7uLtnT1XfjE8NXWxxdVBZraULfJZ4AR7h/+14zuqrapUWKL3R5T71zYAzsO4eluWMjwJuemYX9jybJj8a4pDqvgoi6MjIt8I2iI+Ibck0N6NBDiVKJLIEwWi6r4YIp6gT0VRChc5I5jHWTCGjTb2jYhywg6Q2gsbJP6UYsNdMoqYeSekHONkiGFXeNOIqW6VG6gFYkJS7drGRMbMfU/Dz/s1jg8WlqYFC7bP2lKeksGdmSt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JOwTbOxGdU1w+FgIkMoCOEm7eXDablWE+DCp5O6xwZn52fxkk0XRkJRXJkJw?=
 =?us-ascii?Q?oS5XG5RlI4cWcOl9PrVbrT+Z8UP19YlLnbhcbW7feWviDlZvn4iFN4LkYQz4?=
 =?us-ascii?Q?buRPp6mfhOFCwlRbcMIJ8IOTwkarqzzPruFd5ZJg+lRq0mvCaZOo7KIctfmS?=
 =?us-ascii?Q?aRaJReHQ70X/+Nuep/1qj5Z7XZipF6PxR2tWm4u635li5KhyIExlGh0oz4pl?=
 =?us-ascii?Q?xDM8DccWDBF06T/UpUtPfNI/MHfEV23bdmQJCHYwVl0jOHEf421EIhnswbjh?=
 =?us-ascii?Q?qqvSw9xV5MquV+TjEblCXmLIA7L6YYk1xQ2iID07F44nBZVQix0FMpKvVyrP?=
 =?us-ascii?Q?4rIjilSgW/VciGGFyaqxjku6RICU3+fqNw1sHPbm+PnwWvjnsjiiqkvLYNnH?=
 =?us-ascii?Q?MOksNHnIePISskWvjtcaPha9jnJXwRjL6Q4cnefvprbhtStjQlumRJKii3By?=
 =?us-ascii?Q?IPhJROBJEVZZkFiwKTIsoWyzcQJgrGjvehfxKXtEv+GTu58A5D7CFrk1tVtU?=
 =?us-ascii?Q?+2cg1yNwKqF82ra4U3Xn6uBBzOVT4idrNTfaZ1wrvp+dRmd6SA6U/3JMBTBQ?=
 =?us-ascii?Q?noJGp0ypjKqYmyjjG83CaBb0I8TyNI5feD0otCHg8m4tGWHPEAHIpvYEKWBA?=
 =?us-ascii?Q?zyYa31+wZHjObwK1NtZ4couCySom59/WACzk4yGpeXg1z/pMB/xR5Lsn9sBh?=
 =?us-ascii?Q?H76aTe2oxRYDs9c7IzVbumjwPDK+UG6ymedP8a6hELCyEOHR/EtvcBSKUla/?=
 =?us-ascii?Q?ltAb64V0aSsyxwwtFdeYbkbJbr2t3/gEh/jPiHeSJ3L6NeoIwppcavv4NODm?=
 =?us-ascii?Q?TjTk/TEibIQYM5Eww/S7jTAJrXiOfvUOZsTCZZw6LjE7qywqAf5htoJ10X8s?=
 =?us-ascii?Q?wCdQRzgReci33e/CmDo88oPZOYp2bTB4lrxPabAT/wCZAHW+ZkueGYdeW8c/?=
 =?us-ascii?Q?yNiInCQsdOqFwJBJR65msfQe6xg4UeaWsSH+tDYep6QimwPeB/jpnqX9mFz8?=
 =?us-ascii?Q?wKm/peAZw/W8yZlSXV8jEEJGGQj7DGFl3cNsRIvPrkm9C5NucDe7QOztmDP/?=
 =?us-ascii?Q?jpXrGnd5zZu+ggQkUhjpph2ba/d+GvztXlPYfkUgXvnrWxPnCQl5SH/LpGTb?=
 =?us-ascii?Q?8Q7TuQpPktR/Ymu2KHu0aJF5glTo5ZRZ8qnEgJYk2JpgIrsJ89hhM2iSi3mk?=
 =?us-ascii?Q?gugrTf5THrFN37ZthZL8W9fBjT9eSXB1dZnCMYVFuwynB9pP3JsjaoUGA339?=
 =?us-ascii?Q?9Mf38uCwbWQHEeIP+gbYUYJiFyGmICziZfHmBln5x5kUjTu9vGkP6CeDukv3?=
 =?us-ascii?Q?B/cosLzcAasZvJBJBAU5oOsStRBczxyMF6W1RHYhxAOCI94MG761MxI1WcUf?=
 =?us-ascii?Q?2ZYTsVCPsIqJuTfJouAe2TtqlX8vaKDGPYEqHIaJQkEgt9lL1P1pnR1TyHO4?=
 =?us-ascii?Q?unSxRJ6f/3nOLtVnbOSs8XjTF/Z1qV6ycrwxXEFvde13bc2I3GYkPeJkks0b?=
 =?us-ascii?Q?DABz8Ns4yrI55IlY6dbGN2J92kaIzsFx3/g3xsLsSAhj52MCk0Ddh6iYnG3X?=
 =?us-ascii?Q?KxwwFbE7Zc+5SoCxHvJkcjjho3eH5a9w8WK5CEwnwQNGbCZn6kqzmE+nyXz7?=
 =?us-ascii?Q?JowcNrSHK1SNRss2f7THibKJK1O7vQgj4Pnq1xr/43wgwiQG9rwu+CZ/LbRw?=
 =?us-ascii?Q?mB2XPg++H102rWOQ8kJVkEHXjLAWlGXCAtn8+n2y55VH9A0VoRC/OYyoLhAe?=
 =?us-ascii?Q?SUSSCarQWFKd6vNrefRzSgLQbkcl15U=3D?=
X-Exchange-RoutingPolicyChecked: a2U2HBVYvlA700Zg6eVFde0J4RGelq+5bePNBSDaDemkI8xZ1ajtkl5IoTbbhTH6hgY8g8Zs9G5C+n+eNeesJSi280Q2i1mJRDc4T24WPaP98V+0TVLPJjf4a5f5nO1lWUY0dgfXTFSU5WPEGReZ0HUzBfVxwyY13BvoONV0CiOE0fLWySIxDqwVvJpnzvuijAOpNvwO9sr/vr2tSLQ4IfN6JjJ+VgqX/XQK5lZAgc+tDgd9CaTRMZVIyz5D4gVBuexy/GJlU060kujMxAns1F1NjIA8P8btOv1FnPr8bmnwf70C2++4zIKUZtTmXCzrODT1L1dDyUhhcluHDyKUuw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a808899b-822e-438d-f767-08df554d5eb3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:50.0627 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r7ohBjQurcoRiU82eVqlGXJvnEr6/RdIwfom+yUhn+rPltRnIJuygEvsgTo9lH8XUv72NEETuiCkah3rZCADG2lPjerW81S72XBi4wUyIU0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9EXz5sTI8iNw
 Ja9oTqGooTACXG6166DX1sH/Z9YkQ9EubHYFqxLohsmVCe1ThfaK2GqdtXrglQQi0/fwepDsjEX
 oJE8uC2jPrKeOTh/bRR5tJZkwv93nn8=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1838b7 cx=c_pps
 a=sajROsZvL5DJSFuOmYePsA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=Nr5ha7wEy1fMItnlo2gA:9
X-Proofpoint-GUID: wU2RaYXPCwoJMQYdfprokwW4biqxJDph
X-Proofpoint-ORIG-GUID: wU2RaYXPCwoJMQYdfprokwW4biqxJDph
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX3uG5GtmQVDOz
 SmbWKAyaTdHzzGf89yVWMWpoZCUy/FMsrEd2ekEkO6VFPOtb2SWEvJfRDf/xsI8bImDRC+Zyozg
 wmtadZvtw5wyKBOkHUlaL76oDdb6NpfDJ21PZxQr7AtLuvPaJxn5eKTo93eiR/Afo+21bUjF3gm
 wPqZJkW0w9lYB7xWJ/lFEZYm5FZ7I9kMoHh+FQDZnjdCN9SUW/zyhQyoKzpKSUQnR+5aBFMTDhy
 sh5afAnEhpkSwgDUsmFctPz4ndPnZ4T2FfZNq/iVOf8OeODvmJnFPdyMTXBHaEhnda7NMVZWSLP
 N0YgRpudLPPVShZBrnXPm9DDpZq3AiGslZ5BOhdcDNc/feylYZhkQxwhpifTy2DOBhm+l9C/TMp
 ZY3XsPXmkZfavm0ylzvCRbQw0GAQTDcdXh5Vu3LAAPGNy5f8L+jaAWUgwSiH2K7yzMVD3tNhTIH
 InbHxVorGCzxbKIbAsQ==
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

This more accurately reflects that they can be used by other members of the
PCA95XX family.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 7a0de62734..0e2649bf7c 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -68,8 +68,8 @@ struct PCA95xxClass {
 #define PCA95XX_LED_OFF  0x1
 #define PCA95XX_LED_PWM0 0x2
 #define PCA95XX_LED_PWM1 0x3
-#define PCA9552_PIN_LOW  0x0
-#define PCA9552_PIN_HIZ  0x1
+#define PCA95XX_PIN_LOW  0x0
+#define PCA95XX_PIN_HIZ  0x1
 
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
@@ -180,7 +180,7 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
              * pullup sets it to a logical 1 unless
              * external device drives it low.
              */
-            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+            if (s->ext_state[i] == PCA95XX_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
             } else {
                 s->regs[input_reg] |=  bit_mask;
@@ -226,7 +226,7 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
          */
         if (s->regs[config_reg] & bit_mask) {
             /* Input mode - reflect external state */
-            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+            if (s->ext_state[i] == PCA95XX_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
             } else {
                 s->regs[input_reg] |= bit_mask;
@@ -591,7 +591,7 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    pca95xx_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
+    pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
 }
 
 static const VMStateDescription pca9552_vmstate = {
@@ -622,7 +622,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS2] = 0x55;
     s->regs[PCA9552_LS3] = 0x55;
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA95XX_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     k->update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -643,7 +643,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG0] = 0xFF;  /* All pins as inputs */
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA95XX_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     k->update_pin_input(s);
 
     s->pointer = 0xFF;
-- 
2.43.0


