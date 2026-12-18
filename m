Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430F8606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=nMm8Iq2q;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=vhigHCLh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebgA-0002DT-VE; Fri, 18 Dec 2026 12:23:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfH-0007ct-0A; Fri, 18 Dec 2026 12:22:44 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfE-0001UB-2m; Fri, 18 Dec 2026 12:22:42 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu4m71440681; Fri, 18 Dec 2026 09:22:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=vuTgk5Ut6YvyEV5R7qVlJd48C6i4vvhCB+VpzpvPX
 08=; b=nMm8Iq2qVljsiBQlSBa9UgnosDOAPrsKARIaOz6Ue58l5xqHkWaunEi6r
 0qoeO0hSbqpoUcHpGXdCo1JdiUXbxLaZjxCsTE2Thd/yW/LTmdT9GBLkAHRtN1cc
 DG6DmUEC19OUtbekEm5D/CsFFj8IkygSOIKudNMyPlZwop8WOgcrpj0NOuPm2skb
 ++nuuP3xGvUTJ9xSPWAC0vlBWGBX0v+w6yAkkzUQ0+98UjLQ5BNV87++4Q+3quXV
 JQ3U7hHExr7/bLafCt8Nrx21d1Y8whJb/o3aGPzC6+KNBEcPAUap+sv9zpSVw4k4
 AkJ/rudW+/MrnVix4KpYiAPDmgUjw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023088.outbound.protection.outlook.com
 [40.107.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrxwq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KEqAzeTguu6NEM5Qo5DeD0zqmZPDV2nBlF08jTu/TSYioattPrdgoYROD0M8oKTP9QDTDyrEXGBAolWhxhc2ntCtsz7a27OnGg6CI5QySTwZt6OqcZniGulbqC+4WdtC6xfa/XGRmJMYRCm2hvQHK/0PV3TLmqbHM20MAnxeJHj+mPTJmmuxGSmo6haV8jNkN/o3+fDEE7fHUhI56mfsVjvtCKw9SXvD6idw7GUP3X6gENLHd7yGZ1Vs5+j0/KdAsWrJwCnjxX8agqOOksatMOI8W+cvj40PZjUXxM8RiCetU7cFONSBiQZVgMm3E+qnx2/+fGMEQ1X4gb6hTNNqFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vuTgk5Ut6YvyEV5R7qVlJd48C6i4vvhCB+VpzpvPX08=;
 b=OFbja5zDWvFXE9r1iayGZafIIftdE386wh4y5YZX/fg36K3yt1t6y2dwVpz/YoOzxbQd6o9HAXuuqkeJ8SzpMRLkEJXIyg2I19L0vt1pvphH0fWlGfSFn8SEQvSyiSW5vE0+fvWHTrjwt/eOxufLEDIpGxi2hgPOs/EpCAoSTHVsc8/bwzWIUt9fEEIKPPl157DiYKnnhQl2GXNo4ckc/K7C8iRuRDY/1mDUwdKS2vgavV7o/isxf00BzyNwqj0gvAi0DwqopT4QHu1Go2JRmjBX/ZrNcaUs/+ihEEf7pUEYGcFaHPL5JVWqM7N1L+vItGCUmEVE6ovICrOWVBMavA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vuTgk5Ut6YvyEV5R7qVlJd48C6i4vvhCB+VpzpvPX08=;
 b=vhigHCLhL1rB5BjxmcRSn8JB8xveIaWX03MwHoG5qwFibnLmf0zWEJpyJ0/7Y3A9ETEyNdCpPZSq5YjNZ+AXIwZ3GQvc928KDAu2S+jcgo85rrL1ZRhqb6Cv6pGSmACWJMGqegsTT4DK52TzpQQcRAvqMb8ZaHo1Miz9fawI7GSSp623uama+fsrzd6G5cWn8mD+RpAQOyqlnN1IC0GCssiJnPZw2Yqvw3VK52R7qh9nD0/uCV/fcHz8zIs0DwRf1o2UB9brYfwHQlaGFK8SIXmBOaXHV9Md7RtblH2umeu++QmUYzi84yluxFuqzfvrD5UTYoPkgn8iPqF1gdIeeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:07 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:07 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 26/29] hw/gpio/pca9552.c: update naming of trace-events
Date: Fri, 18 Dec 2026 17:18:51 +0000
Message-ID: <20261218172024.793692-27-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0040.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34b::10) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f6885fb-253c-4dec-c79d-08df5d2b7147
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261021121427099003|261021123027099003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: 98qSCTOMKMfVH4+0kxOjo+MBYynF2aEw8FqhwK7v5GDj2MRa3DaYrig/v79GThnDNMybYbEvYhA/1omjOuci7trWC5sMsI7K2zyEH5Nde3JtAb8Y1fo/bfoIxqpCUY0GjHo3OMOGmvaLXOFVyjiakOTE5Mow6l765tSWErcz9BIBdgHj2RsAUAO/59uqINx3Bn6GvVcSxQxVvgFSZGBdp4AYjmd27JeD9gJfSp3sez8Zlv80Yx9JO9Njas3+riHOR8QC4/IGe+WNDMdtUeSREQsiEkXAlspNcomxSMyBw4Qo8ERFzEyk+6Gi0mwrVKJ8utOUM3ENXdWoUg/0xXXOXNaHRF2pgiuYnnm7b/FZCzWbUy+1jJX5c41tbMlZOwJK3XToLmH4lsPi1wYvauPRsPxrf7z51W1QC9yaImLjixCl17FmRT3ajAORUL0hmcJmLbNn7a0I7T1V3suwdfBmzqs9AqZKAPkKOphdXzqDquqyJ2lCwFr4WcDQ1KotPHv0yIRow1QfUezF4nvU5KaN29h4yiQRL5/pqcWj+iXNFTHagmHMAo7FsmYx7QaDatG1ZnxOckRC6/pE+kntB65ndV42SEL+J1xZ/fodQtWVGfq5ml1PUQ4/o4ia1BPTLWFd9YLYPBDCtfFrr6KVl/zbRqHmlnApWPEq/RQpWIgpkmYhDtAq5guJurhL3sbwRx+aVHYEf0XX2/y8wgDdgZOHw8pyefS7XCcjCCUbtIcebhU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6mi1kdesnWHUvddqdrm42osEeyi2B9VN5PUNAJzaLihI7zdbHLb6vudGrkiH?=
 =?us-ascii?Q?NNIrbFhQzStldPShQhQutrOiJTt9M+9VXYys8Xl1ofd6nEAh3+AV9HNxjpK/?=
 =?us-ascii?Q?N+gsBzW/P8XOgWGhpeVbrB60bpiGtbZv8K7K2jPalN+FLvSIBz01C4ujw9vw?=
 =?us-ascii?Q?qLtpNSdg47Fph46bYAqjDATMm/0/z5toTD3CUAmoCuRQdNVJXy+At8Iiv7ux?=
 =?us-ascii?Q?mRlvcGSx9iEJmoT7AwGON/82/uiqDld6utMJR/E40SO4nSzMkJ1dqKVISWM/?=
 =?us-ascii?Q?kW2cQrle3QHSAaqdYu7tAzhmesJlAsRraPgu8+1Qz/V4BpfkJtyJiDj+FoJq?=
 =?us-ascii?Q?7QT2EQT8lxTq38vY0Du4/9FISXAFPlWYfhzHV2lNsG4L8sNH6jk0rB0g178U?=
 =?us-ascii?Q?EX2MtarQj7ndmzRaE5qbWBdZS3ytIYfFU/nNW7xMA4HX27VV5eFlvW7GU6PD?=
 =?us-ascii?Q?tICmyF5Bxo0v0Wt0gwzuwItc+7xMZIdANltpfRN53fR+2u3ifjkJVZXzYNSd?=
 =?us-ascii?Q?7SIne6UMwoR4yBzVPwmXY1uDiBrT5NwGHJWM8z1FBem+U8OHp+ocL8okdc3p?=
 =?us-ascii?Q?ZTVZ0AcbcOkhwU9epny4/3RQL2KUijdhqGAJi6E+oYZYGdAv8dXk6rAqU57K?=
 =?us-ascii?Q?bsNTQY/Z8scdak6ctA2RKyWihBJrqyVVsa5mB9P6SPQTcCZY4nyTbSUxj9YG?=
 =?us-ascii?Q?1KImNkNlS9PabS1ufIVNL6AM+Ey6NoV9rsNcl3A9a3XpqzRNEPVUdJtp1tSI?=
 =?us-ascii?Q?1lr7YPphSw4kZHchyvnxip1TkMl/DzVF5WtM0BWUld9PiM2163ybgnLaHosg?=
 =?us-ascii?Q?r4AOkrL8PFsKfNHhonJDanqk4FzPjhxmotRHFGTMYeO7Nw5fj50xrTK5lkrC?=
 =?us-ascii?Q?1PP2b/7h2KB5Hz3TgNKDxWtVeAG0MqPt70ItNtS5JBylddMp8IrZNIgyUzBl?=
 =?us-ascii?Q?+RRCi2jB6z3PE2SuUYp+P5Kz/OzNJGAMzDvivlSrE25kodg1EfuwbkjzrApz?=
 =?us-ascii?Q?9DEQFJ8jRpXoOLTGFSipV8tGXxhkPnh0Qx+lBmxJq76ZWd3z8t4m5UnCRslF?=
 =?us-ascii?Q?0/YhB252N8Vrlpu8RpZz9mcQ3y0eWQKlzp0oYLFEINJLJXeklpeQn4l+vs12?=
 =?us-ascii?Q?GSrbBC4bg+OZPUTxXp4Xw0BBfVmSVLV8w/agXniPHv+OI3U3U4/gzHx0oLbv?=
 =?us-ascii?Q?v9mXD2HprFL02a5mO78g2FzuWH2CaNEc1vAHkvu7NJOIqZmvj77PYcdBiApb?=
 =?us-ascii?Q?zwrFr8p5KH07YmnQF69R2lIWF4bkFBDTCZg6mGBY3qczkfIGOOHwZfI2bgLk?=
 =?us-ascii?Q?G37OpUmGKtGzOOIXZFxu+6bI6Q2OduUXmJ9l4rqzjDKS2Cj5ZbzzBe1/jAty?=
 =?us-ascii?Q?9TE5wB9l/fGukFbRqh4+O3JdTLI7kPc6/MX8so13Rg24riIdjYUZbWFv67Bi?=
 =?us-ascii?Q?Xe80BgOlQmDwEJmcptD76+XeIPngXRDnSC6UCljTEFAlTa9d0/smnYr1jqkF?=
 =?us-ascii?Q?pbQ9/qt/759kmylfPC8xGrafFZfmBxqBi4O6Gnk3pPjFwFVRfj7+EgDAa3/b?=
 =?us-ascii?Q?dMVNe0GIZ/D71NEQ1qKLsCMY0fB4Cx6P68Y1EpaSnsFVPtuXNpFRNvCbvrHW?=
 =?us-ascii?Q?LhHjSFhlaIUQU4iDusrPFccWsplNM7HV6bp7TQCTw9Frszm3sdeV3CsW/sNg?=
 =?us-ascii?Q?p3k/hA11g440BkRrbs3dzV9U807XGg2z0Hv9IIcWmiektxG/s7JIsUF/6pkd?=
 =?us-ascii?Q?c/YpfzrPESHANEeefqi9GV8U+oUNwI8=3D?=
X-Exchange-RoutingPolicyChecked: iAOZQmJVa5+V/MhAq/YdFLCfQAwduXBYiDEgrSp+9zzbYbJWVFyHLtkLzTP9ocmGKMn7+/vo22UjW0C9VAbl5rXnzMw4c3Z5JW2sMflHDNG7YYmpSNj2m/kXI8HyxmBLfHaa+wO20mpxm1Z/OllbRBAhr0ZUw+o5ZFIafs5kq8s0yVEXtetXnf7waBwGkgrAqoXvMD7Hf8lY5cKC+MY19iJ9879pnnyqaOWLlV5SXk10hA1b9bzoIZVNJKsGF8fBpG0Sf6HKwlKE9VgDyMrcKBzaW6XOR1t3oik57eakgTO1kNaniuiSFdxWiaENodokkD+xNruw4iA8GcFB02a3xw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f6885fb-253c-4dec-c79d-08df5d2b7147
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:07.6875 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eCPKQTGsX1o1iqs05rg0EQKyDRwZbw7FMivLwmwQpNPh0S+NPahPolgdRxLk+hIuL7eHYDeIy+/zck/qa3he7n9lMRXYUHFuU9u+XGkOo4o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX41HAB0IZJzdD
 y5NlRW3O07beTTDOjlaJezw0v7+M4BvTxJQrgUxLBMVpikxT+GZNhKEE7jHfwwOc6aMC63BxBhr
 kmvdl3XuSFAXgyk0G5ZD6WrnTQhkLyt75sXtizZMPZwcPhr5KJnsdzqnkS+/jQZlYpAXFyaC7HX
 1avULzx6DLd+w1Ues2WlzYLG/g2IF9h6po3XhfwYTwCqLTeopx64vMd8+8yag9zXiQ7TGYx/A5S
 ivL6ElPdq8XZd3+F/KoceuuFhY7YJ3znZmIkTo6sFcO7Zl5s6prVWb9hosKvWzRwwiiIExMMlr0
 WkANorRTASNAiHUGHoF4zyLBZKK3W5GF8dMLPNTnikYkRd81bxXhecCfp/cTsfpnOKeKrwEpwKc
 8nlQQ0ZctlHclSE8LR+jYaL+0GbiGlAKLEyT4/yDB1cSDRWmLfjuRnyp5fPC4a3sTbo8fJGm4kZ
 fM0qFT+5uzKB5G+BfVA==
X-Proofpoint-GUID: 3C-ZGWqDc6RQZqmgIFywN_lu4lLjxl-S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX0MqJIwfXbC60
 hWBZkphwxPUAwFyLZLtjG2IYJLZifvfiAP9Hz1WVKgVQNQx/t/JWGCInd5YVIms9B7YYYdUuzxb
 Y9taeUHT8SL3y2iq14BwTcbzu103QQ4=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b256bc0 cx=c_pps
 a=jWRXmI6mcjnANfzW2AHPyw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=j2z0oxecPoz2VdNfoMcA:9
X-Proofpoint-ORIG-GUID: 3C-ZGWqDc6RQZqmgIFywN_lu4lLjxl-S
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

Change the naming of the trace events to reflect the new pca95xx prefix, and
also update trace_pca95xx_gpio_status() so that it the upper limit matches
the current pin count.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c    | 8 ++++----
 hw/gpio/trace-events | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index c05566829b..f5c5ceba8a 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -117,7 +117,7 @@ static void pca95xx_display_pins_status(PCA95xxState *s,
     if (!pins_changed) {
         return;
     }
-    if (trace_event_get_state_backends(TRACE_PCA955X_GPIO_STATUS)) {
+    if (trace_event_get_state_backends(TRACE_PCA95XX_GPIO_STATUS)) {
         char buf[PCA95XX_PIN_COUNT_MAX + 1];
 
         for (i = 0; i < k->pin_count; i++) {
@@ -128,9 +128,9 @@ static void pca95xx_display_pins_status(PCA95xxState *s,
             }
         }
         buf[i] = '\0';
-        trace_pca955x_gpio_status(s->description, buf);
+        trace_pca95xx_gpio_status(s->description, k->pin_count - 1, buf);
     }
-    if (trace_event_get_state_backends(TRACE_PCA955X_GPIO_CHANGE)) {
+    if (trace_event_get_state_backends(TRACE_PCA95XX_GPIO_CHANGE)) {
         for (i = 0; i < k->pin_count; i++) {
             if (extract32(pins_changed, i, 1)) {
                 unsigned new_state = extract32(pins_status, i, 1);
@@ -140,7 +140,7 @@ static void pca95xx_display_pins_status(PCA95xxState *s,
                  * This is not the state of the LED, which signal might be
                  * wired "active-low" on the board.
                  */
-                trace_pca955x_gpio_change(s->description, i,
+                trace_pca95xx_gpio_change(s->description, i,
                                           !new_state, new_state);
             }
         }
diff --git a/hw/gpio/trace-events b/hw/gpio/trace-events
index 5ef3e0b8fd..14350c5764 100644
--- a/hw/gpio/trace-events
+++ b/hw/gpio/trace-events
@@ -19,8 +19,8 @@ nrf51_gpio_set(int64_t line, int64_t value) "line %" PRIi64 " value %" PRIi64
 nrf51_gpio_update_output_irq(int64_t line, int64_t value) "line %" PRIi64 " value %" PRIi64
 
 # pca9552.c
-pca955x_gpio_status(const char *description, const char *buf) "%s GPIOs 0-15 [%s]"
-pca955x_gpio_change(const char *description, unsigned id, unsigned prev_state, unsigned current_state) "%s GPIO id:%u status: %u -> %u"
+pca95xx_gpio_status(const char *description, unsigned pin_count, const char *buf) "%s GPIOs 0-%d [%s]"
+pca95xx_gpio_change(const char *description, unsigned id, unsigned prev_state, unsigned current_state) "%s GPIO id:%u status: %u -> %u"
 
 # pl061.c
 pl061_update(const char *id, uint32_t dir, uint32_t data, uint32_t pullups, uint32_t floating) "%s GPIODIR 0x%x GPIODATA 0x%x pullups 0x%x floating 0x%x"
-- 
2.43.0


