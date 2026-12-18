Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85FC606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=xzc+IAmu;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Mk1lbkyl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfQ-0007lO-6w; Fri, 18 Dec 2026 12:22:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeJ-0006gH-4m; Fri, 18 Dec 2026 12:21:44 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeG-0006s8-Ip; Fri, 18 Dec 2026 12:21:42 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuSlA2323860; Fri, 18 Dec 2026 09:21:23 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=7QFAnaeq9W6tSVhz6xStPhlhLKzcalCy+Q5cP+SwG
 cQ=; b=xzc+IAmusEhYfEZrv8ucm1X+ZQSzh0Sc1LQAYWGRjByGmhXBnGRv6uZoz
 DwvIa80mfzkjnpwuDpn9C8J8ZRPwYNzWxMDXS+2vSTbhCONDIFOCsEzE/Bbt1gi9
 xuG346VY0Y7yeq5ni4BiIHcCMzuFbJPU241VtgexNDVfrSl/xFRBnJC5q2KTmhm7
 YYiKl+NObg48Hbwt+Xqlyb6k0Ry8/b1XYvX9C5ECirhevzL4rY7mMiG7BA5SJ80W
 SNRFX4FetM3A1TZ8wo4jWuN+crEPj/xe2KULfqkNsJHty0dxggH335UrU7VZBmXs
 Xw+F0nQilWOFTjg2x4PUTG3B8voBQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020078.outbound.protection.outlook.com [52.101.56.78])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmj6db39c-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NrHgL0+ydYWZ/tVgXiRJWtiCEHFJQiXkYqhkBcZcxF/dUkwfbehQM6n1LRoakLNHp4Ryz5hp5tv/LfOLvtIrvO/0x5uXvbQDEQOSuaBqsMBr3xoS9aaYhvGY6VNxw5LdhIsmXY0No5cpzcxMvth6GayD52NngPqTOeRnv39b4UFeJgQ1WtT2RAeqhVr2THgpA4nr9JQiqwqaOLAJ3sl/nGDMZj+X58hr3FF850Ch9Pt5eqJ4zYfOA/mVtjxv0fOUDURkjiMXNDJAUHjPro0KhIdNasOj7uDYid3X5b4T8BiECWZifdv8Ssv42c8VToh2XqmNVY+GwJm7UD6NmH2rWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7QFAnaeq9W6tSVhz6xStPhlhLKzcalCy+Q5cP+SwGcQ=;
 b=sCxwhafaKLm/Om/1q0/1nEzoy4xWl/q7X1suxHAmkz1+QGa/YgtciTJcKfar9RiLRjsmEmlghe//VZq/HE2nCr45R1velsQAdrWnTNNbIuv9ZBe7Kk2+X4Hp8DpxmhQiqVhqTZ8kIGU/qmVI0pg+a5zypuV83AMPWNMrsCwnWbONxqx/9jmgGbRVb8v4i1vIdlJ9eH5IWPjAj5PGZsinPBhNhLZ7O3sc5XdCKkSfniaCTE1GTRQjfTieHtpPPxn9E8FSxeuYirczX85dtLb6Mo3vAb9Ea0JB/Y23+0NuAy9oUuqKE9eQ5wHolgCBLfCunSWHvH4f6sumPWq+XXPP6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7QFAnaeq9W6tSVhz6xStPhlhLKzcalCy+Q5cP+SwGcQ=;
 b=Mk1lbkylsU/uVZhFPE73fpfSWJsSdok3pLPPYQqH8Lo8FllXRyjHfMsNyLayGhbzT9xccZE91WcaUt0by7Pa9gCAC0VDidNjrBk2eX9A5+n1MRc9i5Rf32plkDLjmjDE4lKdRuN1MWNxm88L33yPh98hcXCj/zAjPa1TW7KYlAt1CWcwd1tQ89BwIfH9PlHslMiX8UYjo2NnuPUA90gwHs0QFhv7e2lnGu+ZVwrDcKvteSbl4c3K4OLE5iBe4+DqiLuarjmQLhq276JlWJkRj0uc6Alph6QjZ/g4JVlJYbw4n1Pja3bm7RvfmRbuWGssygo8ppeWhaGMcufJns2sfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:22 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:22 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 14/29] hw/gpio/pca9552.c: move led class initialisers into
 pca95xx_led_class_init()
Date: Fri, 18 Dec 2026 17:18:39 +0000
Message-ID: <20261218172024.793692-15-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA3PEPF0004C298.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:108:1::8f4) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: bff6ff99-13b6-4b8d-ffb8-08df5d2b5660
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: lIrs3EFAmJEQpO9as68JQut6xB94+IFlPBJTWV4exG+F0ai/jGxmUGHM5NhB44wOzbhfktkyTykwTOmdiQx9ul6WGG18yDX/54T5Rq1VjaUxzeNrsZEatph13XIUbOk4aad1JJwyJVnO2DYqKvGCyEb/J2mnP7HRrsmX16zNe6b+b30KNdljXxVH6faei4ZvY9nyxw+hI/HYgvvXG9GEmN0xzBlRnnSff5zoRi3G9w9e9tb9H7YSXtqDlV32yWxS5JTybUbdj57bUE38bcF7y8ROZNLwqa6FP2wiigbLMJEDEenE4bWm2qRQv+OAwP4+yMBMB0d7YygeQgCppxPUdYK3UacBfMouH7gnbeHkJEY5xoHiQui3OR77umOHsOfKSlZHJ0DkFGTzeh1Bt3u+XTEt49nIbKmFOEKrdfgJYI2vguCmQSQPznVktNKrBtvGXEaTQQo80GFtQeSxqk9Ke3+q+3qyDAsYLueg3+YY/pMBoNg/X4LEXAh7r1fkYTeDji1X9McSAHQR7cb+Kfpk7Ev9QIij64elrlCHok13WkkVDmQskYQkuPs/5L4c9s2V3GJItHSCvWwaIh5icwYrezrmXl0dBEj0DXy3MIdBzfd7zLfnIi9mpA38Xf0ODmpfg61bkQlgFhRT9LwsjB9mTTL0v/ROh69vyzB8XHdF4xkdtevfmEOCwzv1QJVwKM1zpQ5AuHis1rISAcHZO0h8HqwBlDSO1HEr7LCU9cOu+ug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?quVTbIRW7uZZtGwdCTCGBAn7DQRWLjkm9uCMDMYJqvqIFRldH+7vv04N6DkH?=
 =?us-ascii?Q?Najq+no/2r+k9x+XwHQ0cs3HQPAN/Tg4kDMAnn7zTmri7JugKm+lHFgNoWiB?=
 =?us-ascii?Q?MLCLKAFil0Y2BjbiqtYaLc7ZdO4HTCVzy1F4mSIczkaz5Ck2Iko7WLR/9/2d?=
 =?us-ascii?Q?bPd6TVYOhW9HRCnzOYU7eyRPk2TTe6OqQFrtH8tjKGr7MmnEr9GcTzJDSRCh?=
 =?us-ascii?Q?LobWJqlOoCHMmBXkz4mAqIvWKirKkVoHIzCxYyWu1ZoPbRJupt3cp5/xzHEn?=
 =?us-ascii?Q?/cImwL1f/hpRsd+8MePBh0bXoxccJBfey9SiNraTpAO8HeEMHNYmYsSfTIq/?=
 =?us-ascii?Q?Ytb8KMtUzlCFXTbVeSbHhkWBuIzpQumZVIN5l5Z/CLuMpTtnu+I70eqbhdWs?=
 =?us-ascii?Q?IRDmUM3FH1oB74sZthq66qPakFYl2+QaIxNZ8HO41Mal4lX2NXCa7HfZAjCN?=
 =?us-ascii?Q?4eWIa8513zAmerDr2I2vtQ/aIv8+AeGVfhJgkMZozdiysbKhPCR3nuNQMp2Q?=
 =?us-ascii?Q?WUl73UKnqSUaXN4mqtCrICXebmqN44/EgIcxWHjkKRz90RLFtxMi19Hz3KP9?=
 =?us-ascii?Q?2BzuHbG8VKuCH6Z5zDVNLnwdLGLEbSiXwqUXxqemhcvpGSluY6Lo7hbBbupb?=
 =?us-ascii?Q?XeaJuwFRtc6QIYZWzImQxZrakE3f5vAwB5jCX9+hK5niSwfA/CkPZ9JQUQjI?=
 =?us-ascii?Q?oYHtAX6DgjgQp+U7gdnkP322GhISzqJV8poLXZJRKZJucQu3sPp6Lg1qp0uy?=
 =?us-ascii?Q?k9rZJ6zTowneABamFIIo3aRuOZ0Y4EOZ87xCz9KE0+vTvvEgmnl2KAPKH5JY?=
 =?us-ascii?Q?k3fLs7FUN4Yr+AGvWkft5iU1nQv9yIAdLTyuy0GBdARMcSUENghUfLDHlIdz?=
 =?us-ascii?Q?qbaM6tWc+jhReW1r4hew6S2MNH9I9HmpTL1woajFtP+0ZL1K8knut7dG6B6q?=
 =?us-ascii?Q?2tEGjhKmC9d79za+YU6AfOi88rpe5MQVkgxnzrqS1zLfgsRJdBeMqkjK/u5A?=
 =?us-ascii?Q?zQVQYcEl8dOc+Gs9GAZUQr7+mM7h5KKaksXfC/fJHJmujaFLv5mSs5T0FZ2R?=
 =?us-ascii?Q?/3yn199MUkmk3vBfd4EVGho7QkaYy4RwWn3q+CQkiMIjbXPivv/x/ov7ugwS?=
 =?us-ascii?Q?xyU0AVY7GGgEyAzxI888r9ukKiNVaVu37GAHBThHHe/gzOJPTopL9vSeHI2c?=
 =?us-ascii?Q?hxk7pWKkim3nT+NlPmLBQbrPQ+TSzLglh7rJUc003xggaQnDl1DEZNRBjbTx?=
 =?us-ascii?Q?jK/J29N+C899VZzfuaaVND46NmgL9HGGT5OaT0YOkU8eaVx//Uw5ocCZFn5C?=
 =?us-ascii?Q?VBMUEhjOzyB8ja0HE5RZ22v7HekIj9+V+ZPEG0GsEqEDkXlgjIcMaSJBK8dz?=
 =?us-ascii?Q?RaZ0FZpbeMo4n67mSDk9keJS5d5J588FuaduQWKIn68Ysw0uMWyvaof3Q4GM?=
 =?us-ascii?Q?MrHmM1R5qsAjioWEhA+GNhUTrN5o1idplhsfU1WUYXvVUmhQXayNoOjEJiD9?=
 =?us-ascii?Q?zFSCTcFj0FW8B60YlRGm13FN7bs0mz5T+6CYCBXAD3vVLZPjh2bATYrwfMi7?=
 =?us-ascii?Q?vp1BI5XFZSpfWHlyV4mn0G552xsnTeTVlKjD5UjwPKYIGKZbOBzgJVlVHXqv?=
 =?us-ascii?Q?Lbm7IgaeV80EzINMuf4a3sFHUg1bmF6jEVBE3ynpn0c2+PHckAgJGkvP07G4?=
 =?us-ascii?Q?knMd90p43pRTBPtMm7qnjS+yF/ExdKmVMmBvmJHA1kes+BLAMFzRuKJB7LsX?=
 =?us-ascii?Q?HXGcnUi99h4uWp4sfDVwPcnvHn5IStQ=3D?=
X-Exchange-RoutingPolicyChecked: PG9jJZlIVQuab+F1oZrFlkq/Uw7q8XNqk4DZxaY3QiKbHaZz59kuGNhImxAXz4eEk0wX5z/PQSnU7+EM2AHv1UARtbI4mc8MBjP5/CPSFv7gDfKnu6YewJgrZFF2bgY1niqZF9P4EYKyFMTDAgSIUz0mIGOX1Pu2YHtn/H8HyTEB5/6ti837V0PlwCbOFe5DN/jN9K2MAeUFs51rTtCUjZjlq70meQjPiFwd/82H3LKCVIBLcuVfMIU9icaqwgbqbw27BPqdJIa0GXdTP4JqcI3FJYbY9cBGtjFeYS9KlLBJCTkGJNp89Uvm5VYPvTOjXyK0vx3/WMEPpbW+M35Epg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bff6ff99-13b6-4b8d-ffb8-08df5d2b5660
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:22.5294 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4pgaCowTPQeeKz5e9C131mHPFba2KKr1xJ/CUHTSk4q/NFlyohLsL1iXOS4+e0WShKuy7PLpHl4wixpMs+8vslhRysJ2bOPF4lUqVlkhCL4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-GUID: oyUXuTa8_mpkPAAL2T2pdpdzbvOvqOzL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX2Y7FGlILe/h7
 thdncN83CxvRtenedkEcm9VR22tnLVJ+FP1HAFqj7jOLryGv2SDdbdrp3wBoRsGRm9ZaXVkpIyq
 mXSTDeMcLny2T3ql/VOP0Z2AOx6sojDmHr2PKvuWpYruZJp/+VxnAXiZkXWYhzFhbtmGXwr3343
 zLktPnuibXnKGop3uICvkwH7bzsVAj0F/WyeBS5qYtTJEcBQ5cOvtJFn5bx5fIxit1iJKeR4ghZ
 GV2XBTSX0w6rVX0zaimhSAj8lZ10DopSqhZ2V7hiZJrzxyNX4caGg9vyZe+340BKqkWo06NyFIM
 pU7vyGTW41BVfrpa8yiB6+cUPJzSlPoGvQ3EM3Ujyee5IDkuKuGK/dkJXE6K0BF9kYH6W++Xm2z
 0Yp0HC7cKW8VGaakm4fl9Z43x025HzO8PB8K/DjBLzBFt40PQuQTj4BJk7AnifnuVRmyJ+DKIQx
 bZq28woMd2SJZNM15Qg==
X-Authority-Analysis: v=2.4 cv=Vf1ir1p9 c=1 sm=1 tr=0 ts=6b256b93 cx=c_pps
 a=+st+RhWFlpwsdOuRE3jNSg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=-OwMk7oB2glasCyld4UA:9
X-Proofpoint-ORIG-GUID: oyUXuTa8_mpkPAAL2T2pdpdzbvOvqOzL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX4oQQ/9cj+Bqm
 2bDyMVZDXc5Pedx2rHgvm44nd5EVolvAaEXhlZcQDf6FuCfbBhhEqHKS0o8/vdZYSO2YzA5UI/Y
 tzXfoJMsTA8r0/D6rJWUG5xh6S21D+U=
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

This is to make it easier to implement other PCA led devices in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 9066242227..224af667d2 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -678,6 +678,17 @@ static const Property pca95xx_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
+static void pca95xx_led_class_init(ObjectClass *oc)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->autoinc = pca95xx_led_autoinc;
+    pc->max_reg = PCA9552_LS3;
+    pc->read_reg = pca95xx_led_read_reg;
+    pc->write_reg = pca95xx_led_write_reg;
+    pc->update_pin_input = pca95xx_led_update_pin_input;
+}
+
 static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
@@ -698,11 +709,8 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
-    pc->autoinc = pca95xx_led_autoinc;
-    pc->max_reg = PCA9552_LS3;
-    pc->read_reg = pca95xx_led_read_reg;
-    pc->write_reg = pca95xx_led_write_reg;
-    pc->update_pin_input = pca95xx_led_update_pin_input;
+
+    pca95xx_led_class_init(oc);
     pc->pin_count = 16;
 }
 
-- 
2.43.0


