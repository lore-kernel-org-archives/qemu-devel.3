Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725DF606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=YDBJDJhW;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=xazniKna
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdy-0006Ql-6U; Fri, 18 Dec 2026 12:21:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdr-0006Ii-OC; Fri, 18 Dec 2026 12:21:16 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdp-0000dQ-Ep; Fri, 18 Dec 2026 12:21:15 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu6mS2323582; Fri, 18 Dec 2026 09:21:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Dg59S1MGFVsiaYEppmxr/0y7gS5H4qsS06cI4uxcz
 qw=; b=YDBJDJhWBcRLBaIREL9wsoSQy4rOCc/mMXum4FfxRJS9PErC3y2rP3XzL
 2tw59vmjyIj2wXOdTrH8jLTqUtO3ninOEVQbWqGK84LspTJ0lcU8MzVYqTMaz7p8
 CusqIkKEJouD7v/boAjpIB8m/4FpGkJxpJi112NVyifuWmaPDYgAQn25NXFt/rEL
 U7Pk4ALX4CSeVgNqMcyJyXiZXTn5egraewfBnRrsi5tUiGEVREgfZUi2z9ZxGEut
 NsRw8amfJCjo8lKU2TTfnSfm+Nbqx1TeHG2RIU7LaN63M7+E9Qvatxzshk+wrzIO
 kusVCjgZJ3pcjKQshSqZ6Axc/CBrg==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020138.outbound.protection.outlook.com [52.101.56.138])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmj6db38j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FxTgUgUzjG0XvZlmKRKcjG//HxT2wOxPn/WmaQ3NI2nv0mTkThV0KMRK1OXT+dLY+pEvTSgsyefrz8JkXYFWbNXfKEl+wPQkUt6FFqFmW0zoJFXxWmsPZNiKAOwqflKdlZ15C0h+E8k8gowbwTXybN6rTN5L08x+ArEfTLleUhBiFLKBS04+nbYM+ri5YZY7/UXOXNkvAitF+ZWKNIz6k+rYyOCnDUBvwIuG+B7Oo1XPgN0JsGKUdkL+8uO0v/pPYGmgISC3AKJjVmgqqzOD0a/by3h+5qEaRpJkWpeZPk3KQdwa9yScp/4Ocatplx0bMrpPGRilo5bZ75RwDSk/eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dg59S1MGFVsiaYEppmxr/0y7gS5H4qsS06cI4uxczqw=;
 b=H8RDUp3eLDOQdzck/1jVTlMSEyavXfIaHdJ7c11YIN8wSq+USH2tLszfiqsuyzv6nf4pg2vmT5Y9Oxb+Hhk1j0gaXTOJ2VgrwTbRgjrSq3rmcup3mfCZxWgeFXLJlULjpGNH927ar/weJ/t2ra9JyUHt9mHF5FH4NPFJ8iIyYp+5LWq0XHmvwWpf49pRa6gaXd4FLjbMDF6GsKco4VAkbN+HnChwKanyDh2dV6t9x6SRmd9N1DyYzvn2IhdLXOIDkN961MJYkqrlndY3UyKMlvude3DJKAWud5wgFbkvSaM1DU9hShzzgum35MVIrAjLlwbJnY/yb8kJKDJPJbYolQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dg59S1MGFVsiaYEppmxr/0y7gS5H4qsS06cI4uxczqw=;
 b=xazniKna46SVYZJr9on2oDPPMDYZ6SB4HfF+mGhdrY8RWXCT47GoWTlSjLY5t/YTE6JHdaa261JdGjXSkvnqSPq3EQ+rMhv41IPTi0T3HkPXgaIOGq1K+GFwrqVQosbik9fuP4JxzPXZwyivsb3Z1mJ5Vnn+6cO0Uodpugo/rCTWmoxs0o6iB04vmZfRNZUsf0iFbrZ7TAQwhNbX5ajQRG93b7uOpL9ZXkhX8ZhkcnBqfAT0Yv5+T2tU1VHSJv5HnUYNiPFIGHY2MF3zx98Eb3W3scp0UldprPng0dFTq3T7/rYvBdyRGsug/PtIrWOlIw+EmOjfwYa8hP6GFdoPTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:00 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:58 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 08/29] hw/gpio/pca9552.c: add update_pin_input function
 pointer to PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:33 +0000
Message-ID: <20261218172024.793692-9-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0307.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:395::9) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 065e6143-cdab-4b67-c959-08df5d2b4831
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: yZjrLlA3+BI24xb+r/swxiQZW6DYQ6OfaiHGKMmAm/dcUFGbw83yhfuSu3MbMWsr8qE3nNCMsUUlizIoLjmeEwp2S09jgR/ruW/G5DzkVf5N4xam12RJsNm8ZFl01qWlrCAmKV25SFHASk9u6taczx4NJEKL0pRn/dFv3gHE2z2tgDKhJkotueCTzViwnrOSJYYy0K9onpEQcXpMwd2f7JgIlmKdv3A/K8TEDZwfK8vUyP6fNkmpm+lWVlAObc/XxnEOYSfH/FyfyKfRyfKbDObmDPRinGmF421SuhzrX5jQ3pZWhwQxPYHJ1Ew79rVKWAR24mufjCaf+oQsraYiXkCferrOCOxiv0aKMkMNfxDR54nnii1zURMvUyWhMnVwLuFqFyjLD7fNU4QrC4r+179XVHoNx/OkNAviaQynle7XGUhA/hyPcdXrzCqzpVvm5UcrBYuIkfCy7NrZsBnRl+jjao4pIulhpr14WhstfCTv69VL5p/NJ6JNuFaNj6tdefhGBciD2geQ5u2iAWMQFXpBf5qbbOYfUcx/0yvUOsijyQIP0bYuRWSoudAd296O4WuaMIgXJ3G0CiXdgdVXc0wlLS0YHhlCI6ljoqzB8mBzE6H9gqKtt8BDeAX8JPF9Dh0BBvlYsesznPD48CxSTKqW+yDeo7dr+1V9fXfqZ8CFbv7xTU/9g7udxjWTTpbVwV0YTTmXWToh8Us2nsd63kCMsAOplrm355mbFJWexvo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OCmM9iJuekTqamrFxUrmAhJStznNyBby6oeZ9OFXtHDKXYHjK6lfxPv+mocY?=
 =?us-ascii?Q?EYlF91JuIuAfjs7k0RoWn1qlco+2z4DleMBukOha2f60t1S/K6MCDqmkb+Ri?=
 =?us-ascii?Q?bDVkvYHA+LkWnuW2H3eIpl2NM1WD8/GsaF/9uCNOVjgKnuI6xiRfpxIxe5ht?=
 =?us-ascii?Q?IUGToKcgreoGEbI8/xnsEgqip4UNGAWB34t5zsU3jkQ7gpqcVARh7NhbtzJl?=
 =?us-ascii?Q?xI1MAqL9cgFDVeDNYmVN6I0qWxTeO9qSezq7tUUmUictF+MiLyqkUIVwZN6o?=
 =?us-ascii?Q?+7d1YfXR1qg1h4HeCm79LyrbSBoEI5JYtWKiUEclvx+psJ5fOeeGdzfGd0Gw?=
 =?us-ascii?Q?ZFqaeTCai4ye9OvR1IMb9qJsBTMyDWGbAan0EqG8AZhxFk/mcBuxNqma7tL1?=
 =?us-ascii?Q?i3o+Fu+auTzhYDNo2A1QyAN+CJY98s7V1cpmrBHMA4dTMfZDZYFdvhqFZj0S?=
 =?us-ascii?Q?6VzYgQFSqwfBK6rh9ZWXWe9JdTSpTrA/lppdjuU5Bg6VQLZdNLo5CzV7kiE+?=
 =?us-ascii?Q?DCtemrpD+0L5IIpFI8LozNsOHZWhV6vw/+AxMLquyFZgTBQ7LGqG4RBIRbqS?=
 =?us-ascii?Q?K1lM0/9ejl+K46sYYixJ8hQZdh//URRMg/f6pCwGfmfA3VhJI0pi72jhJhp6?=
 =?us-ascii?Q?jCY9MDh3bkDIVSSaZVWgIghh3EUyeVTchgWR/jI5UWUXv9JKUi73nvQxj9He?=
 =?us-ascii?Q?bqSpzKY6pEnhPP7aShY4Yja2WWJH4puHFtEWedUo6FYykOeUIQepC4K3sDFn?=
 =?us-ascii?Q?6bSHChLLhbS/2ld90Zc5rruZCzULMr/oW59b7n55KzEe2tWM/l9+mo0XC40f?=
 =?us-ascii?Q?tTrCP0ZXMdDmuoPCKQi7w/Lk+TQZF4fANb8OnaDNK+S6AXbZS7K8zuDcQmHo?=
 =?us-ascii?Q?wXKrlyGhYFuxbZH/tlsFEU/HNy5ifWl5laJEegHdwQKh4v4XSj5NNC9KHYMA?=
 =?us-ascii?Q?SOKQn64fC3PkWOoiRTpfd910ma3ecwuhrsB19EIncopNh1xfB+xj03vgU9ld?=
 =?us-ascii?Q?dhz0ncnQ0y7hxdq5efNptGamD4nSUaUxBgUt1tjF7/x5Xz5o/ItvKmcyeBDr?=
 =?us-ascii?Q?97onasZrQrDHva/79wvH8rf8w1OcvhvUoroZUYSschZAb1PHX6Lxz51FCiMN?=
 =?us-ascii?Q?S0pYOQzjhY3hA91XebAZBVao2+oKfYr/E3hRUzAZ7TiJW/chIWspQeYohLe5?=
 =?us-ascii?Q?EVBGgBONOIoWNYRBcRmlF8nZF6isOWt2eNXdKekRgWrvW4S0tZWXFTnEESYb?=
 =?us-ascii?Q?hBUkjbzoQj7bTadXMGbxexcCFurFv/zyMT6mRsQxVOb03bx/N2KKspJyGjRf?=
 =?us-ascii?Q?9I2vlx4zTFOOIabS1sbEJOuroNyDMPK/CLLZbU5mSWAxyVekIyGaKOT+jmA0?=
 =?us-ascii?Q?HUlOIN+5B/EXoz2J3LNONzYnc47s1QqPpCrgu0XG+Zdc4167hLWiDgmEHsBt?=
 =?us-ascii?Q?uSm2MLZPYB4nXRvYVoFvPW/ek8usytfnrjLGTLdYRU3KEaIhx2GMWy5omN9m?=
 =?us-ascii?Q?WADRfzZ/1Tuq++iWOUhtrPLCVeFIEhIE2ty71N/gaRAabZJM0/Nv3820698T?=
 =?us-ascii?Q?8WsjZtOt6s9wQMZpcd7/uvI64gmw/yEivLZzVoJQVLNq8WZXFyV5pO3WlGxa?=
 =?us-ascii?Q?kHCbg1KS9cSgKkQWV+Ra7CGjrpcMyJOtdaxsWfr80NeHeX22bfUXWp7pEbFp?=
 =?us-ascii?Q?JRTmV4+V4qs6RoV345s/o2PZC4mH4wgq3ElMfprKqhuuSKnssGCLZnfjk5M5?=
 =?us-ascii?Q?2lR6cyl1t6mCFF9RsmJH6zNtr6I1ofg=3D?=
X-Exchange-RoutingPolicyChecked: eqjWcQIxg00ADsteQ7hE4kSC7Brn4Cl7rdKXrEKfJZW5iMhhzkKVW9gLZDwOcTlvF8jto/JUkMQdN+L7P0tPkyIqmg2Wo9FJspmgNt/lhZBXTp6RPU2OhSs6BXw1Fi/pM0262cHUu2La65g4a8Rarz+jiW8I+AjpC++x5FYLGS1gHtFxR3jpdGDUNgKcM13HuApr4Pz9ycjTjNA038TF++U6CDylvJ3ZLi9p15UQae6IZl5kXIxL3yb47xpAY/eoOF8L9kN0NIZvNflT67m5du8ztabCFDxq8FyBil7eYe64Dr7d+oJwMYw2bp2VdpYeLfmbIXjBSYsleZ1YUIqRTg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 065e6143-cdab-4b67-c959-08df5d2b4831
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:58.7165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wcOdXhOJRGKtGGvwHwvQPAcLF8v/qrSvkjHLjpFj35A9r4dPCqNXcs5RVOaKUrrZCQUyVl1WAiZHyGdOJMUw4hT5LlTy3ABMaZYLkHMd4us=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-GUID: 2PvVw1d7Y0C3NerVYJ4QzbE-3e0bbZf3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7aATf3c8xLPd
 Duv0l8b0zVYn2AcSMcCEBfS4wqVkNRv1ROgKQEhad2sLM6S7D0L3FCrLL+0URyQebI0j8/AeY3V
 dKLWOm2t5uSdEQbp4eDOys5xHQSu4ZFPRyhZMhsih8FFXcBM3Ku+ke7vUt87z3mo1Zj9tEepupz
 sNahA6BeB32BoGV5vjcfFbPr4omdo2ySHKrsS3f1oC8djim1NjL1BSaX4BL9z3S25rrydC+AMV9
 p+hMoWLAHvHteXvUEpU5El3Kt2G8jK+pXykPC8r8n59sxZG132G/Q/Y1VI9+1Sg7wbdotlxNnNa
 6ynLFkj7HMBXsdtvHbDqvnIBJ+2znisSJNEGTc28HqXmKnJYgcklyhw3qF26O5V2hN3dVgo4xYw
 vtY6nv9kkjBrUbpvsQyl9j5yqbsA5R47IRw2/OTxcwdR/mmoMTsPOM62sgUU+O8vt8a2b7uXqyf
 tDB0yNI10/0dUtKR27A==
X-Authority-Analysis: v=2.4 cv=Vf1ir1p9 c=1 sm=1 tr=0 ts=6b256b7d cx=c_pps
 a=DeTAa6nyoFilAy9LoZdG1w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=bsreN7_yTaUc0HtUlJ0A:9
X-Proofpoint-ORIG-GUID: 2PvVw1d7Y0C3NerVYJ4QzbE-3e0bbZf3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX+6hZR65gIbJX
 oajOnhLXPAH2VKMXem/oiHLZjJ5NLBNXHYLeeybD1TcR9WsdBvW8IZTlFqK+ln3EUbk0tOfIOK+
 QXlam/JvKX0gg4VWMU+Dpxu1GSGTJhU=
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

Split the existing update pin input logic into a gpio variant
pca95xx_gpio_update_pin_input() and a led variant pca95xx_led_update_pin_input()
and use it from its relevant call sites.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 126 ++++++++++++++++++++++++++++------------------
 1 file changed, 77 insertions(+), 49 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index b0c0c6cbb2..c5d37ac7f6 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -54,6 +54,7 @@ struct PCA95xxClass {
     void (*autoinc)(PCA95xxState *s);
     uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
     void (*write_reg)(PCA95xxState *s, uint8_t reg, uint8_t data);
+    void (*update_pin_input)(PCA95xxState *s);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -130,7 +131,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
     }
 }
 
-static void pca955x_update_pin_input(PCA95xxState *s)
+static void pca95xx_led_update_pin_input(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     int i;
@@ -141,55 +142,72 @@ static void pca955x_update_pin_input(PCA95xxState *s)
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
 
-        if (k->has_led_support) {
-            /* PCA9552: LED control behavior */
-            uint8_t config = pca95xx_led_pin_get_config(s, i);
+        /* PCA9552: LED control behavior */
+        uint8_t config = pca95xx_led_pin_get_config(s, i);
 
-            switch (config) {
-            case PCA9552_LED_ON:
-                /* Pin is set to 0V to turn on LED */
+        switch (config) {
+        case PCA9552_LED_ON:
+            /* Pin is set to 0V to turn on LED */
+            s->regs[input_reg] &= ~bit_mask;
+            break;
+        case PCA9552_LED_OFF:
+            /*
+             * Pin is set to Hi-Z to turn off LED and
+             * pullup sets it to a logical 1 unless
+             * external device drives it low.
+             */
+            if (s->ext_state[i] == PCA9552_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
-                break;
-            case PCA9552_LED_OFF:
-                /*
-                 * Pin is set to Hi-Z to turn off LED and
-                 * pullup sets it to a logical 1 unless
-                 * external device drives it low.
-                 */
-                if (s->ext_state[i] == PCA9552_PIN_LOW) {
-                    s->regs[input_reg] &= ~bit_mask;
-                } else {
-                    s->regs[input_reg] |=  bit_mask;
-                }
-                break;
-            case PCA9552_LED_PWM0:
-            case PCA9552_LED_PWM1:
-                /* TODO */
-            default:
-                break;
+            } else {
+                s->regs[input_reg] |=  bit_mask;
             }
-        } else {
-            /* PCA9535: Simple GPIO behavior */
-            uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
-            uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+            break;
+        case PCA9552_LED_PWM0:
+        case PCA9552_LED_PWM1:
+            /* TODO */
+        default:
+            break;
+        }
 
-            /*
-             * The input register holds the raw pin logic level; the
-             * polarity inversion register is only applied when the input
-             * port is read (see pca95xx_gpio_read_reg()).
-             */
-            if (s->regs[config_reg] & bit_mask) {
-                /* Input mode - reflect external state */
-                if (s->ext_state[i] == PCA9552_PIN_LOW) {
-                    s->regs[input_reg] &= ~bit_mask;
-                } else {
-                    s->regs[input_reg] |= bit_mask;
-                }
+        /* update irq state only if pin state changed */
+        new_value = s->regs[input_reg] & bit_mask;
+        if (new_value != old_value) {
+            qemu_set_irq(s->gpio_out[i], !!new_value);
+        }
+    }
+}
+
+static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+    int i;
+
+    for (i = 0; i < k->pin_count; i++) {
+        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
+        uint8_t bit_mask = 1 << (i % 8);
+        uint8_t old_value = s->regs[input_reg] & bit_mask;
+        uint8_t new_value;
+
+        /* PCA9535: Simple GPIO behavior */
+        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
+        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+
+        /*
+         * The input register holds the raw pin logic level; the
+         * polarity inversion register is only applied when the input
+         * port is read (see pca95xx_gpio_read_reg()).
+         */
+        if (s->regs[config_reg] & bit_mask) {
+            /* Input mode - reflect external state */
+            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+                s->regs[input_reg] &= ~bit_mask;
             } else {
-                /* Output mode - reflect output register value */
-                s->regs[input_reg] = (s->regs[input_reg] & ~bit_mask) |
-                                     (s->regs[output_reg] & bit_mask);
+                s->regs[input_reg] |= bit_mask;
             }
+        } else {
+            /* Output mode - reflect output register value */
+            s->regs[input_reg] = (s->regs[input_reg] & ~bit_mask) |
+                                 (s->regs[output_reg] & bit_mask);
         }
 
         /* update irq state only if pin state changed */
@@ -342,7 +360,9 @@ static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
     /* PCA9552: Update on LED selector register writes */
     if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
         uint16_t pins_status = pca955x_pins_get_status(s);
-        pca955x_update_pin_input(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -455,7 +475,9 @@ static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
     if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
         uint16_t pins_status = pca955x_pins_get_status(s);
-        pca955x_update_pin_input(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -547,6 +569,7 @@ static const VMStateDescription pca9552_vmstate = {
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
     PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
@@ -559,7 +582,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS3] = 0x55;
 
     memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
-    pca955x_update_pin_input(s);
+    k->update_pin_input(s);
 
     s->pointer = 0xFF;
     s->len = 0;
@@ -567,6 +590,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
     PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
@@ -579,7 +603,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
     memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
-    pca955x_update_pin_input(s);
+    k->update_pin_input(s);
 
     s->pointer = 0xFF;
     s->len = 0;
@@ -612,8 +636,10 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
         uint16_t pins_status = pca955x_pins_get_status(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
         s->ext_state[pin] = level;
-        pca955x_update_pin_input(s);
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -668,6 +694,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->max_reg = PCA9552_LS3;
     pc->read_reg = pca95xx_led_read_reg;
     pc->write_reg = pca95xx_led_write_reg;
+    pc->update_pin_input = pca95xx_led_update_pin_input;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -684,6 +711,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->max_reg = PCA9535_CONFIG1;
     pc->read_reg = pca95xx_gpio_read_reg;
     pc->write_reg = pca95xx_gpio_write_reg;
+    pc->update_pin_input = pca95xx_gpio_update_pin_input;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


