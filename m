Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82CC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=JydwuZMq;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=bVx6/RPW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfv-0001Fw-Ez; Tue, 08 Dec 2026 12:08:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc5-0006D9-Tb; Tue, 08 Dec 2026 12:04:36 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc0-0007Hc-Nx; Tue, 08 Dec 2026 12:04:23 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkxbA540552; Tue, 8 Dec 2026 09:03:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=0eO9C0kLRrnc0QI0V1hHcXy8brCJPau2vN4/m213w
 pI=; b=JydwuZMq6pT4daplOmeVrAscKLRwd45HdOi9qJcdCRF4qfun3duM184+f
 facW8e8uYzqejbHsoOLkJzK0LWJu+gqN4s4fSPibh7AHd6Iy4O6gi8u6ILB+PayR
 rwtfEQR1PPOogXDlwnVGJR+xcX2YEv3lYtne3VQlXv9Z5k9b1gVo5YSdA5ToypXl
 OGBwHboojmmZQ4NdiI7A/SMIzqE/j9FrUL+kuWHVkp6gDPyBnBhzxy8dE2wKgeWk
 2nR4OwwUDPlTHuUojwz807eDY/mGfYo1xOXbwzNm3AeR0DhFMlSPuBsCBFM/6kf5
 03o18Oo1wb/YexDYBTqsJmTK6nmGA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023141.outbound.protection.outlook.com
 [40.107.201.141])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguad-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tFlvf+SWwm0sOlK9F6448Dujh3nmGvFOt/9T1pfKGmm910sXeLCNBC1Q/y7KZMkMuE8I5E9hj4oGkJOIfHLihO59ASm7ofiXgQq0VYK+TW3Ah8F0hfe1rZQZVx3DcZ6htMnc5bQIxG3MelAyT983HXhATwC1HRTSmE1McYW5gPdhK+g4C+Vj5zUuaqxfSLUQ5LCqlLv3/eFefv7dxwvbaD8uMu3S+WXkELoX60VzxaNqN6P5O8LkL1WPgIjX4goJ+cILv6oPhA2iYW3VQu6ZpXVB4DVK5CHj72nGCtJTVkngLEiCxBGZpDjohDQ3MrtCV36BohxSidt+k4cHiG88tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0eO9C0kLRrnc0QI0V1hHcXy8brCJPau2vN4/m213wpI=;
 b=YoLyGTd4V/xhZmE+oweubngQqNUFyMvrdbQu2yRp9FTf0nSWe6C1WwdF7mDp7JNjAPX2bREZg+fBGJEnzM437k7+UJl18xh1Uype1rf9JH55Fn6JkOwvIyEjlEvxAALVAALO8nMpYZ2BJ/LyWSpjWOWNxWkY3ipIevnYaGMRLICdt7Zc0AmmBux3L49bEiZFcNmQ/BeaEs487xcOFzpBxkNT+jAFl+o6hOeOlyYG2hakm2PvK8Znl5gszaZSQYXnUD/Px+zxQBAKorjivxD2Mt5sCtEJi4yH047XIiHc+DyoLVmlHH1WKFBqoYOqryHXYap7w90pAEWIC9zbpBaNVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0eO9C0kLRrnc0QI0V1hHcXy8brCJPau2vN4/m213wpI=;
 b=bVx6/RPWGDhMtKvH2u0JTB8csgYqInGrVOPNp1uTQSX7OsypScbOzuikR5JFdcrgx45Q/ipBPAmQP7VzM8dZppS+3LBW3zV3tJENvYQLInyavvqxk5FwBP4r2Z2reIqQZPTWI10cx6H8Tg+vNp4jtxOpJDITZXIXprwH5Z6IO36xol8vxvBk5KetnQ72V34HF516MKEPRYUVA/GaC38UF3p9bJ3Bzk/Mwf8dD/XjxhDrcQqQTgxmMJHSb2NR7zVqSoKrqoIAhZe1Fm2GHjAPqdQwUjSMUA0CSsy4Z99JFmJMslWALvw32WDPK7Xh+ef4Y0EaXB/y8hPE6QM/WCKJYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:52 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:52 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 07/27] hw/gpio/pca9552.c: add read_reg function pointer to
 PCA95xxClass
Date: Tue,  8 Dec 2026 17:00:04 +0000
Message-ID: <20261208170322.2021845-8-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0071.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::19) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f91d093-e2fb-4d16-45a8-08df554d3c65
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261021123027099003|261009223027099003|261021121427099003|41080700001;
X-Microsoft-Antispam-Message-Info: fagpurfmkUAs1AxZ3nB+k2GEiu+n34TTojxDzFA/AgjiTS2cRAJD3ykwlmqi9JiiHcoQYeX4pDbxvbz5duxToBbcyNcLaFsikn8eXAtzBW0p/RIBlJ8SqLEbq7EwVzIpUssCJ9s0hQlgizCCqJiB1erauUW7kIN8PMtPc+Fcf6o2Fa0Jqm+6fYUUnB4pUdmdNu7fdYayu0pvLw09OWIW5qBwmjoTltT2wMhIidgHHqCHwUK2ZWop1XhPr5OmnLh6wU4/caG0vVTeFuyLh/TOeLLi//acl1d0KeE5V5xwbVqCNDqptS25WF0Gy2tnKoQ6pOMyvyBvw9WEqKIplWD3V9VIbrLfxjdkEYm/uuzuP76NwD8dQJWSLueQS196oAq7IBVgS0OAJnNwu11HKXLCCjf4bgBz+/PpQm+69ujmNGC26qsbHftY9pPE3SCL4oLVnNFbucGcenSlRfFqn+oauLbAvL/RdJOX5RuA2IQBxtdm0jNPD4E3QEjjD+JoKb/IqkRUdeneauEXLRlTDxHeL5547dJb76N96c+BPahgXeQ4m7/mnCRWHZUhTe+hkps1SXQW72RV38ZLJce4OhJKbKj0EeoFY1clsAgcmgJ+3JkvYzOdsal/B4CmPyZbcppSd39ziw9VDoResnYZD71Y1fjNf4OQwOGi9nocRRWZnYOoYNRNNiNDPCSoYKor92a4Udc6JmQ+jzz0gSQsS4XYOYLefuOVTUOuODUJoFHyPC4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(261021121427099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hu2eP6IMXSwJomHim9C5iro6eZHXFGnAj+eTqdij8HSqZ5O1+w4tV4mwW4te?=
 =?us-ascii?Q?2NNr8saaaaD4yt99TnYLqgrWh7Z+tCA7N2/Cniy0YaHyodYzltHBqO5eGM9p?=
 =?us-ascii?Q?PH/2EhciEcn/VXiCH7k6ksegTlUhGWqsOd9x80rC2qBzf5ZgTlGkbgsyJGeA?=
 =?us-ascii?Q?klr0l1KuiQY3zDAxca6MGVX+KFOWPBg+bcg0qU1pRtmGSSVJP0xYNMtMZbpx?=
 =?us-ascii?Q?7Nc+ne3+27pZu+iFdSqY4Oh1dXRc8DHib/MbiQkudbtgHxW4DIhqbNV6XeRx?=
 =?us-ascii?Q?ISMg5jysOrF1liPPAMakI2nah8L488rQLIW4Be4sZdJFAL2fKZpiioKpoP4k?=
 =?us-ascii?Q?sTPiVCOpSoyITjxM8o56rlhua8LEe8Shg4QTLrcbhBLNyRuSPzhirTof5dA7?=
 =?us-ascii?Q?vJ/AJo6GTmxL4/18eA3BDtgKOy90ofH3VAAH0u0zCQDNa5Jdl/caJWfBFKaR?=
 =?us-ascii?Q?EGYSBaf4Mgw+SdAaNMLjo11Wsn+eJ9mhXwTFu94GSkDj8yfx6dSHgsuOSXzj?=
 =?us-ascii?Q?IBMAwHPdK/Z+VVZ6siMAs2AVK6y7U2hOk7vp3ac1ZrqlckT71rLgr9cg0D1A?=
 =?us-ascii?Q?Q4QNw2P4crD/7anixJtitt6mXCS7QA12uRl6q+F7yiKtzNq5WuUy0G452cwA?=
 =?us-ascii?Q?rk8ru0g6mJQyyxk25LNIcbfWzn0u2tYUer71FtRLOzNU+OQ7gCLJuzvBzQMQ?=
 =?us-ascii?Q?A0KDy2EZaou3U3pW91a1hJEQheLpofN9qbc3AoZuUf922V1Vg70bTrtM8+yI?=
 =?us-ascii?Q?i50rJ4M/nMX74LfLz2xkJZ2LLB6Cev1OTEDimyc7s+7zoFxU0ZKtPlhoh1E5?=
 =?us-ascii?Q?Uz79UywlsGucPolgTtma+0ZeA21wl8x//WdgzWEableCJC0ZmgCV3Jnr/v/j?=
 =?us-ascii?Q?8hCgLSCD1cetIAhvpvllBV21S8Ms2MOxLzs6RFCw4+U5qF1TPXO9RSJ/HPVv?=
 =?us-ascii?Q?VPcAwcNKkGuJ2Oem96fIc3yXhI06B02a7fjs3TTNSwcnk+bTFEXUx/MVWX7q?=
 =?us-ascii?Q?ZXLxLIfT2DtNYLghlYSJ/BJdMTsgHImaHTySQhsxOol+ymxQfDStel1bUXQM?=
 =?us-ascii?Q?3l2crdAG/xdnzCOC9/qkUGen5+o2rL8GgFZ5Zlv2sQ9RP36efoqTBrMFpguP?=
 =?us-ascii?Q?Ol3DZXhN1qCpktPCVQ0SOftPaVZ93vEOnnV2lS/1zDmGkJSD5Ulj6+4HI1oS?=
 =?us-ascii?Q?8SB31jjWVnh+FtD5kgVzRnJ4/U6L67S1WIp+kbdhQKMWqY66U1ywk3bAREug?=
 =?us-ascii?Q?bPAUB8S+fdKSYZ4TL+v/uaXZMwtrxQXm0tHxj3Bj6lwfdN7uFvQTnd6kQ74K?=
 =?us-ascii?Q?eRGTdrt+F12WqxHMM4O7eOJ5nXxkbs5dLOBAf7whqoMoIaWVztEpnQCkpb4c?=
 =?us-ascii?Q?uo58Ym9VQhqCkYmaKWy1rnyX7GS435daD28EWvI69Y7VZQY3ysqr1btipSoB?=
 =?us-ascii?Q?4Je6YGweO5gYxk7X5Po9SY2DjWEg44oBUm2kMI5gBBPYNasgFsBGoxp/l17B?=
 =?us-ascii?Q?dIkwPya5+oAL2ycVu0Hw3uKGfxNmwESE3k3aw+96uV9IAn9A2XbA5qTwOFUA?=
 =?us-ascii?Q?4vcGtuYUpPtuAe0/rgccbzfD41+GZRFVXJLQ8kLRA5tfo/2PBC1YrceudxRg?=
 =?us-ascii?Q?l1DYCfSX9cXgrnJskSyLprdVlQk14gkc+lvPcyD7rF/Ozdoua6YvIS271VOi?=
 =?us-ascii?Q?SFtZUA/14I4HpGS3SansD2Dn0ZldbLZtASK/Oaa/V/Ifxpr3H8LESe6ah1ug?=
 =?us-ascii?Q?PnMpl64QAVB5Ba/oGaRs5NQvKdl2MEo=3D?=
X-Exchange-RoutingPolicyChecked: TGTQuhAVhfIxEHN7YTAAQFqiJ9+IVLGb75VANMuX+aivplFe7BExOFDhxZYSFuGfYXaV3saFoQ5qLDarTQICnmgR4h0SlC7ZVVDcfpP4Qf5duRWyMMmS5YE2q/hTmm45mCH0+WIhPdWMVs0kZnCZQztSbiO5YhibOc3MkxKrXttnvxYkd/3IHZPTPqeKwiPNW6f/dSoWTGKgblXl5dFJcgbyq6BfVWa0lmgIKurcCDq0hpjKouCUJ7DjubKHkGJEssY1Dz94z9gd37t3zoflpAm/sXnLA4EQLB0zvkPP1HsMKIw5k4hg8diaB3mq8PeBK6pbd5JmlBDCQ+cALmUDcQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f91d093-e2fb-4d16-45a8-08df554d3c65
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:52.7079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X889EdWcNBxrWWNGNcA5KtTRvI972Z8+BIw7CpFUVopgrn0OyFej012YdBL0eDfujxe29slPebVrv04mzbm7jejvTUEOEwfyckrnrJQdpmI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxBCG8DwzNqOi
 I+PRJ5W4VJ85U4mytTTdSWk/qCfTQSbUDtbuIRCBrLypjRipBDlgktI7WIELtw3v/F+zfHFGfAo
 OT2ZENr63rwHL7VUZRD4jqB8Z3qOUUk=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b18387c cx=c_pps
 a=Fw0ky2jKRwgN+c0iFCliFA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=rUY-rs34dmxboz2oOqEA:9
X-Proofpoint-GUID: KbEiGPMi5PDNiw_JeO5VS4P6oNyyhvhu
X-Proofpoint-ORIG-GUID: KbEiGPMi5PDNiw_JeO5VS4P6oNyyhvhu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+5b9wA9FTgjr
 6LhG0KXrBewvaF6g16NOzo/7uWemNXpb7NjdZ338AsQ44Mr0I++bsohgrX4Ji4EjJrHjLcAARl7
 tpYJaYg4qc/qsv1EFpxUUi7cQqA6SKur6NDbPQZy2xwRVGS/MmkmrDsdHn7rhwLX0fULxWhVwnE
 W/beCFYOV/aZllAS22N0k27gZjG2CwrcWncbJcBz+GA5nv3GZeietT6MLAQFneJgOCGgNmLZrlU
 5Wol/Grc8bY3UL4nQrTk+22kJvuQ/8ovClM3KwchUfSbCR12OFDxIiz0KjSllV1ptWNOU7rshs9
 5PGxMB0Jnj9v6KZKdb32SAEoPPh+9XEHCj1LixdkDZWqqQ3E5hqmhGprQDfRUJ2cpGMpy1vcjYz
 IdxC9cVLfobQUh2J/am5xLbNtjeHKE8NadsyjVaEbEvxm6BHlAHuUjB4oDfhLZFXGjtWkCoDjic
 fxjqFF3aLNAkaHSCPjQ==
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

Split the existing register read logic into a gpio variant pca95xx_gpio_read_reg()
and a led variant pca95xx_led_read_reg() and use it from pca95xx_read() which
has been renamed from pca955x_read().

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 48 +++++++++++++++++++++++++++++------------------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 12a2ca3248..b138627796 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -52,6 +52,7 @@ struct PCA95xxClass {
     I2CSlaveClass parent_class;
     /*< public >*/
     void (*autoinc)(PCA95xxState *s);
+    uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -174,7 +175,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
             /*
              * The input register holds the raw pin logic level; the
              * polarity inversion register is only applied when the input
-             * port is read (see pca955x_read()).
+             * port is read (see pca95xx_read()).
              */
             if (s->regs[config_reg] & bit_mask) {
                 /* Input mode - reflect external state */
@@ -198,7 +199,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
     }
 }
 
-static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
+static uint8_t pca95xx_read(PCA95xxState *s, uint8_t reg)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
@@ -208,19 +209,7 @@ static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
         return 0xFF;
     }
 
-    /*
-     * On the GPIO variants, reading an input port returns the raw pin
-     * levels XORed with the polarity inversion register, as specified by
-     * the datasheet.
-     */
-    if (!k->has_led_support &&
-        (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1)) {
-        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
-
-        return s->regs[reg] ^ s->regs[polarity_reg];
-    }
-
-    return s->regs[reg];
+    return k->read_reg(s, reg);
 }
 
 static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
@@ -322,7 +311,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
     PCA95xxState *s = PCA95XX(i2c);
     uint8_t ret;
 
-    ret = pca955x_read(s, pca955x_cmd_reg(s));
+    ret = pca95xx_read(s, pca955x_cmd_reg(s));
     if (k->autoinc) {
         k->autoinc(s);
     }
@@ -357,6 +346,11 @@ static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
     return 0;
 }
 
+static uint8_t pca95xx_led_read_reg(PCA95xxState *s, uint8_t reg)
+{
+    return s->regs[reg];
+}
+
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -380,7 +374,7 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
      * reading the INPUTx reg
      */
     reg = PCA9552_LS0 + led / 4;
-    state = (pca955x_read(s, reg) >> ((led % 4) * 2)) & 0x3;
+    state = (pca95xx_read(s, reg) >> ((led % 4) * 2)) & 0x3;
     visit_type_str(v, name, (char **)&led_state[state], errp);
 }
 
@@ -427,13 +421,29 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     }
 
     reg = PCA9552_LS0 + led / 4;
-    val = pca955x_read(s, reg);
+    val = pca95xx_read(s, reg);
     val = pca955x_ledsel(val, led % 4, state);
     pca955x_write(s, reg, val);
 }
 
 static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 
+static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
+{
+    /*
+     * On the GPIO variants, reading an input port returns the raw pin
+     * levels XORed with the polarity inversion register, as specified by
+     * the datasheet.
+     */
+    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
+
+        return s->regs[reg] ^ s->regs[polarity_reg];
+    }
+
+    return s->regs[reg];
+}
+
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -640,6 +650,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     dc->vmsd = &pca9552_vmstate;
     pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
+    pc->read_reg = pca95xx_led_read_reg;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -654,6 +665,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     dc->vmsd = &pca9552_vmstate;
     pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
+    pc->read_reg = pca95xx_gpio_read_reg;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


