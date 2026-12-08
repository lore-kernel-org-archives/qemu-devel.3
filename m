Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B5D606A680
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=brAtgFf9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=XiuoAvOi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayj0-0006AA-0l; Tue, 08 Dec 2026 12:11:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycl-0006Nv-0Q; Tue, 08 Dec 2026 12:05:09 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycg-0001Li-K6; Tue, 08 Dec 2026 12:05:05 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjjUJ1834760; Tue, 8 Dec 2026 09:04:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=HssVuQj3yI7xfBKrY2losYC67zuvzTUDxb+SEvFBd
 UQ=; b=brAtgFf9+QX6f1Zc9vd5eUsH9D+ggi2lETZl1eUU3c/r8nAbnRtvWAvbg
 hDdi5TSVSjtFp6iJXpIOakEzOwA1T4cqC/czhNEaAdin7cAHl4/RT/QhQaAR0SF2
 jg6ktOx6Fes3lad2/XNj+ZO2SGSDYrdAW4M7vN1BPeKh8b2mzGo9kRXFh4rSyAw9
 qJvrkMdl8XUP/yfIg+QOtFV65asZLWq5ihD4zLr0uO+hljlDoxkKTkpNMfPSj47I
 HoOQ2aUYmE8VOwdaAA7hZjMZ7Ucqm2jKuGEbrg9tw0KHaAGxVh9cB+6LEL1CcW+N
 vxDzrjMotQauHDG3AvaMyw85j8I5w==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11022135.outbound.protection.outlook.com [52.101.48.135])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk0xk4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xlgNJDWH18/RkvTz1It73xCyqGfyt4i8Tja7yWMrMRjHYqm0tSPoV6YKStbdVY/jpnJ6r8PEC9O02QlrRGIcORZ33FM2UTHtVEYWuWuSYlEDGcpIvl0YnpQmoY0bxuhnT/z6Wu4/oFUurKxClQPeNgzZxgmHZF6Fzxq8krySnap3Y3iiR1rqA00IwwHaxmngFS6WTKwOomU58NyBZ57+3Lvvkou5/KS4Mx6h5zVZZapBmnctPEQvDVsWkISi063ppta3lAhyl1B4I6E6vFnn+E6sD2ISQ7j1yQmJPteL1pV3bBjh8x4LlPzLTrtijmmB2aCUR8CcsOsw91irfhRpSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HssVuQj3yI7xfBKrY2losYC67zuvzTUDxb+SEvFBdUQ=;
 b=q/kABWiY0geRBm0ShmJepdf2gosNfeXVxK9uE9xoIakZCQYODDgwpamYvH6AQND6X/Sd9nBStsC/ZW3Wo5e83+wMdvr8tUYi8TKOylO1R56ikVfXD/o2LieOzdDrhR50hxCtRckPV+hq/c5719tnv9IMXZUiTJq5qcQ8vPqjp7sugRB3rTnSaP74Vz8Jz+TXHE6sog9500L0AGoK4/dgQvLDf0QPC8f4nndX17WPppsXoTHzOpHiRVKD/7Vohb51z+UTynR73gAGnzFu9r8NKOgbXNZtOy5A8FMqcJ4SzFqcFmZM0LJpai/qsRz+F4KlP9KmV8LzIB3uxZH+rufL8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HssVuQj3yI7xfBKrY2losYC67zuvzTUDxb+SEvFBdUQ=;
 b=XiuoAvOiNQosYY8JdqRfoP/sMdFuSq4cAcR0L5/gxhH14gnm7rnjBFTEppKSvEQjbGA2EcSWZ2mUJwwKu/mW7AMa38L6F7+tGA4TR7M0QMoPQsLGYD3fKuT/E2H/WjUrI6DOGDOhZHZmql1JFuVkkZcHoDtf3bQsxIfrGW2iJ6ZYClL3uj7y1PfU1tJ8Xd7G5LZwm45sLCeY7ahao87dFffOfFSrKQCE4H/IUmzYU4Rw765lxVlJmIu/DaYMWVpk+QFDLIrV/P6BXzef0KuKx9sFfXuc7WQjfNXBQxgwwNLO+T855U6MLAHzEVWc/hbplF9TPKT5t7yZZXmjRpBMoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7544.namprd02.prod.outlook.com (2603:10b6:510:4d::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:04:39 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:39 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 20/27] hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,
 write}_reg() to accept lower pin counts
Date: Tue,  8 Dec 2026 17:00:17 +0000
Message-ID: <20261208170322.2021845-21-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0265.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::30) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7544:EE_
X-MS-Office365-Filtering-Correlation-Id: 3496fe84-6284-4d9e-bde9-08df554d5861
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|921020|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261009223027099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: bqVSBNZ6hEMJuWavSN2lSGkUxwu7bXHYiGQXoGXhEeZ5m1H+ZYZ6R3H/jz9R0F9+rPWl12jApAejYwNiD2jxh/Tc31f9tjgR+GRelO6BhugcdpcmDpfqLZOBT/pyLxg9klqX52+CoivCkAh3mC+77LVBVvs1qk5jDVKNlYyPWdgxb7ZCE2nOSO8aWTzXlopFOF4Ivft1NRuwa3jSKMlbjiELfffWnj/GnUoWlZRgCQbFYkA8Li50qfTBs7WvaO6GEHO3z2Ew14m3P3Mt/bIdGtTmjmna4bYeuOycLzOpIvPoi6R4Wew7fz+bozE4C3eaFJECxwn1ENjaLyJWPuyZb272HsI9QrHL7bjPW0Hp424pG30lJHxmXK5EVNWnlkweGIOMmDmjfuVFfzUAhERpAQ/bkM70RaHQJE/jeoJ7CXqoYMy3+4WfXNsmxhrYg8feBo5ti8OQXXbJaPlqbyVXfBdLQ9jMat2fYNTpGTbC0pzNF7V1hTnsdQduP/kEyfjns9VbSRvcKRCh0X1rTy9qHWOutR/NrxialyauJdpL2sdi5YTaf85G8MhgPU5BBnAgemMHchwyJTGGqVU+T43k5KvPVJs8Q2108asGM44YP+GkdxUdsybrqZvjDvqO6J0Fm3bSzhh8CqHhNaZdp5bNy6IfP1uZKsvg9PNl9TJj1hwbrOboa6vcsDu6WCAKhVUV8OmVjlAqO8HDM0XXF9NzFAUUqR3daiqYVm7ruWTraBo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(921020)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WyzLUYp0JGM26/cGvZo0XItXgYfQRuV+9kjdGczlEei0YgNyF7sasF6BPDDv?=
 =?us-ascii?Q?sFuvvSdpSzKgBuuuLqVlPGOifDJRKJ3LLBLv+rVBM6bBdcB2E8TLV52/9Sp7?=
 =?us-ascii?Q?oQrQEyBp5HIaEf+ftUeGz1gIIJIMZaYRPw/UHWBm5zUQa0ZnFEuLtKc9Sbh+?=
 =?us-ascii?Q?KFLVOmHX6Ga0lDlwuEAPNt21e0f4w3yWfLt69RtbPo77CSg8ZZsNxBa4tjYA?=
 =?us-ascii?Q?GgJ3RV0fKKmjBzwp/VkeN97L3Xv/d+U0f6+nWMO14KakoMqyrq/8CwuGbPpo?=
 =?us-ascii?Q?Frwv85beIjdWpU1JOQxmW+BHFagHi/X0rP+QUTSodrUp/zpGLfWHQsJlJICG?=
 =?us-ascii?Q?rq+M8o8QatLeqtKXxIb3SuDkUBrQPiE/ycE4F12Gm1EWGvIxaHj4QNAWHNAD?=
 =?us-ascii?Q?1qZMLeu+xBT3yWmYsfVpdr33P9ExWWbBEXosqEgsyqLVHdaIKq++Dfxwy6Af?=
 =?us-ascii?Q?Q6zqyteGOBAfvZPMhBFOtuZymkPIDQOl+TdvlSkUFrTTyISLTOafdzj9D4lH?=
 =?us-ascii?Q?2Aa0HZbBb1/LnqgEZWXSBNrduEnffcNqtlBR6iI8kN9/3K4ReBB6xww7T1v/?=
 =?us-ascii?Q?tnJa3tWBI1gZiEVKYUbS162MmgYcoM0xm1BWSIEoo5OfbCOjm3ha5McIRdtb?=
 =?us-ascii?Q?FFbVWQmdmenbY/d2Nn847yRcSUQ86r81XyxuHMzhwbnlrsCEydTLwsyqcn2M?=
 =?us-ascii?Q?udr0TFj12jDKbzKnUB/r+pzHGSni0ifGqpOJK7BeOYJ/mUIxC21Nu2iabEsA?=
 =?us-ascii?Q?Bf3Cm5Is+dvHQR9gry7pO7voGnsOXDEug6Wt40fXOyCpa+az0uSjOD5rEt6V?=
 =?us-ascii?Q?orBE4nuPBN5jOOqSvx4STsWeSKSkwNd+D126wp1w0SA9BOEk67bxtHBkDIfO?=
 =?us-ascii?Q?2/Oao9eEkBM9L8T6rXcdiyejNVshcIRsEXVepQYJgFScBZuwmFqOYRALpACk?=
 =?us-ascii?Q?Ajx+TmE7kNxX5InsAjIOBXBmo1hm6E/ovifP8Ta061bArR5k0aRcegwrUFra?=
 =?us-ascii?Q?7RIXwLaVCM5cknj5uMNhinX0l4/VlksantM5w/RE5tL+lEM84Aynhs8HiTKv?=
 =?us-ascii?Q?/vYH6Tsx2A1Hu2SyIee8tMsKcn2mERHGQRgWHkiM0z289o9XJ15zGafKR3yT?=
 =?us-ascii?Q?aoIBzThHhwSm1fpiA/8F1VMvnw/z048lvszgHqFrlSNHpQunDAdkYlzPhKRH?=
 =?us-ascii?Q?ZuKjDfXMz5dXV7YjDgM0FtkoT7fLHhhjPbbBBBzN7CJhnUE8vIp7afLoTiOC?=
 =?us-ascii?Q?8g5tTCm7ZQM80cm5DZQMwLMuOmgV26bAW1V9QpSrCLhBJx0e/NHbCkpUBMF8?=
 =?us-ascii?Q?Z6t/euLTb6XefdWurfCqhSjVBpjHZn2HPzqiC7xnmb0P9BL7MC44+/rzr3f4?=
 =?us-ascii?Q?MLFRlaA73a7t0zQKg4gLoQ7Y6ELwLxH95i7+gVVXT9HuRLwM28rZsuEOvkmR?=
 =?us-ascii?Q?h59s7INomwlr0tftNgBg2xZNk1lkMFW8+CBhYUfZRQW0Smt+gl7q8UejWhod?=
 =?us-ascii?Q?8hLQDw9hVZUS7FvxxJrIS6weHiXvUBAtGmjaae2RqXyRo9+5HycWLVfi59jq?=
 =?us-ascii?Q?DGJbM1bce3WfaYTKUFcwm1PoIxU4b9sk2XKgEBE4UWdT97i3rbVdojCO27Ew?=
 =?us-ascii?Q?xYqCzBJkoERKTggfG2seJIRVI8VATA/1/dn8oemjuIsJtt/z49DTqzduXSaN?=
 =?us-ascii?Q?o2IHSVKDuLCehCjjt0pqx8Vs5zy0pp3dneZnPFkUOv28vaneT5t9N1KR5SFa?=
 =?us-ascii?Q?drZmOjv+fnpnEGkzHE7hA2fCq7U6cX4=3D?=
X-Exchange-RoutingPolicyChecked: ZiZx9p4BDfd9zhPjFJZOElNuH4CChq+RQwRQ8oYvDXxFNMtllCCj/NoxTATiWSgks+c0eWcWnpWrWFH8Zrbn4F11T0CfV4s4DDAnuj08YlviQwyv5bdYeK17Ia/yl0QV4ZHCK5IPuD/J0waxclsOomsVOuEVcHmFBxyZ7wKU/ttY7bDz7LAbnmD5Ni8GG84tQBnf0ew/wQ4aAdQV3rxcTkCrCCWEiYI+3e7laZ+DyLl5vymg036f9qt5bOxl6JXoe3wsfhOW49XIlr9Z864pjhPLtNyZ9QOm0tkV+7dOCRSaLn+Whk7SdIxXKYIMoP+0Bag7yPXgqSFEPg3enNFT9Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3496fe84-6284-4d9e-bde9-08df554d5861
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:39.4324 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VyHZg+m/bXpV0TgttBj8dIv6LWqlilBX1NpGWy/PxgpkjySKQGRAxEbRtUo0dwtCkrdf1rti1FbOkahi7PrJRQWu+NuxjRO+Qr8gBIbMz9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7544
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b1838aa cx=c_pps
 a=t0r2+/30QIHS/RTi0JYnDQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=Eq30Ok7B6yhu-rv_ZhgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+/F3ET80PNCi
 Ic9+5177vUE+Tok0XRPgK/byj/NXiCT95Dkujvs900LV4aDowxzw/ELwMhtMCcSyNgTAsGfhsRv
 xV5dokLQro2F6bjWHIq0T2nngj4i1NclX2LaRrc1l3A/mZCyXuq2LgkiglX/n1XTpHaJ6sz1CRn
 dzY5VqqJP6u8uSwHWRwhY8N3UxXOUKafQlLEPznM+K1c90u6DBc1l5dEd0XBV61j+nhhSivcqB4
 jVOaquD7+pvR/PbZZQ6ARfaLJGrwrkc6N11aksEM8LeOhz/ruXiBVY/FrizLJVCD+8tvuYGDaGE
 XUoxywyB1VSQT6ld72Yo1viOinxLdEIF6r9v8r9otpifMfZQWUVjxw13AcdHj7+zQJBQLnBzie+
 RubV0LT8wQgNI7QBReRz1ZulBQeoKwYHTsD5vIZgYI1GH+SaSMgADvgYix+35/CJsNHqMkM4qX+
 wiCe02sJ8aPuOpWocng==
X-Proofpoint-GUID: uSnOGqzKBzu65cHgC6ReHsaXlpGBk1CF
X-Proofpoint-ORIG-GUID: uSnOGqzKBzu65cHgC6ReHsaXlpGBk1CF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX1l68K4IK4FSF
 SDAC0WhuckQoxaTFedCWd2ton4St71ACGO1JpKV6DCHrNqhhb+/CUAujOSZSVyYXMrMyNEVbGc+
 MmiW66ODjZZ13AF4FD4XoNi8IPeDkC4=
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index d6183d5f83..c40cc1502b 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -478,8 +478,12 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
      * levels XORed with the polarity inversion register, as specified by
      * the datasheet.
      */
-    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
-        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&
+            reg < pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+            pca95xx_get_regs_stride(s)) {
+        uint8_t offset = reg - pca95xx_get_regs_offset(s, PCA95XX_INPUT0);
+        uint8_t polarity_reg = pca95xx_get_regs_offset(s, PCA95XX_POLARITY0) +
+                               offset;
 
         return s->regs[reg] ^ s->regs[polarity_reg];
     }
@@ -489,20 +493,30 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
 
 static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+    uint8_t pin_mask;
+
     /* Handle read-only registers */
-    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&
+            reg < pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+            pca95xx_get_regs_stride(s)) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "%s: unexpected write to read-only register %d\n",
                       __func__, reg);
         return;
     }
 
+    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
+    pin_mask = (1 << k->pin_count) - 1;
+    data &= pin_mask;
+
     s->regs[reg] = data;
 
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
-    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) &&
+            reg <= pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +
+            pca95xx_get_regs_stride(s)) {
         uint16_t pins_status = pca95xx_pins_get_status(s);
-        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
         pca95xx_display_pins_status(s, pins_status);
-- 
2.43.0


