Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC96E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=XFAfb1YR;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=IQ+POc0h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfr-00008y-V1; Fri, 18 Dec 2026 12:23:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeJ-0006gI-54; Fri, 18 Dec 2026 12:21:44 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeG-0006qQ-MC; Fri, 18 Dec 2026 12:21:42 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtov24091948; Fri, 18 Dec 2026 09:21:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=rpADH9yHT3DG5t4j07Yy+WMN9qbm/+PhwvM7yicnE
 SY=; b=XFAfb1YREYazOQwGz1/ODDsS/3DUQ2Punw15vzgjhyQMNAnY3C8u9yVGM
 xaku36ivqt8m12joBZcs/aKa4Y2M90eCu0PnEjCtjHxM++rh40UfLiisfuCwktox
 C6tgouIN6Wv6fusoJroEjdAv2JtnU/vWNgnfV+ZK1LIoHbG04MjC7il7jmjPSBlN
 EpABnxRZSLjg9ZEMEI9Rci7u6Smov2XSFIQ8sNzOB3bMx9EIdUbPfOq5YjIOqdEz
 kY3ze76qecwCFXvHQ24RWg2fnEKgg1N5GJ/lEiNwsoDWidyJYVkOj+bK/V1ZuflC
 CCUIA5/TCFpNY1gSw0c5bolQMrNEw==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022112.outbound.protection.outlook.com
 [40.107.200.112])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nw7da-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u26Nr3jnIxqDvfHlaFpvyjL+yI+Ck6mX5iCLoJXFBtq/vck/JYG6gJV5a/uZ5p0yViZiFKXzBcOMWsNEimu94J8jHsHzzTIVRKiAaaw9zrzLvZL5VCc7Tepil0S0kQzqAdwvIVpYpxieY8pzr7Q4xhcUyOQU8eLNoXW2tkaJuZBqCj8J/ccvpnS7TDoKwXPcYsHMY0r7oF12BRATwJNzH9FY9KxnGzZzoZTZ1x/sBmEzCVCtJVvik5n8tYkgKPkoRnDH/qAJ0cVLaAqRw4000TLJEt39eXvosFhdPvH3wOErw78xy3HLQZ6G2m31uyPMQBgvszWI7lj4sYViBTdNFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rpADH9yHT3DG5t4j07Yy+WMN9qbm/+PhwvM7yicnESY=;
 b=BVlUbxIzSctnd7NxBr8FC4tTTLMb/fEDAclgM4maXgWvSXwzHBAW29mqOMP235tIB/3mGu98v6IY4ql2vxr1aYeLQGm+jSJPaPcVIOwxvrCqFwPZb66ADgY2tTVEq4l1MacT8NONS+bDqDvep8ctmkiZwprVfdceC98yunhNRbvk5OXueDZHoKLtc1C0PWRWhIaF/FEJqnLrs8308D9WpgEyXA3H2wqRIPNWpzyL/NMf5WRmfHCT+u1tmZ04YA7Mp0/o2BD7UwaK3nSRogUQuJfJRzR0BnIMqH3zAukjvV9rMLjAp6itpS769hSpKnlv5WsiXuonkHvQQNNsGB4EDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rpADH9yHT3DG5t4j07Yy+WMN9qbm/+PhwvM7yicnESY=;
 b=IQ+POc0hitpeRsgZxqXUqzVlQAZKGYqBcpUNyT8Qe489KYWk9LTvGmlEczvJ0hP7hfWM3HqA8yuTc6KgovkSswZv+Qhk3qXkS/6dAaZL2uMCzFBErANBRRQYyWBhqdSqafdZOP//bEXCCtNVRhmJrLIBI2KQ5fm/F6qvEtyp4+U5yU+XuqduA9D5qwQKyNsvCqlqkmhEqZ8i+jDg94FDCB8qzX9rp6KUNgiYnXQVzSWAq395yLYBefh5N8IcNo/dOFRGK1PZxU+kuxG67FSdAy/QEDBlKvkprbF6eYxaEWnXExs+winrh+i2w8dO5geon450MlyELvuwHdgEuaNDlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:30 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:30 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 16/29] hw/gpio/pca9552.c: use oc for ObjectClass parameter
 to pca95xx_class_init()
Date: Fri, 18 Dec 2026 17:18:41 +0000
Message-ID: <20261218172024.793692-17-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0409.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:39b::26) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f1dc774-6be1-4476-bc3d-08df5d2b5aee
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: yuTbB7tgIgpRgg4AkmpzRH32K4I8mnAOAfeWc+ZY8JiBSZrfAxrZAJR7Xqau+Hwkz7YososYc9+XpSIxlMM33+rqNcsRvTAulHdUWrZx3B47EwrApuuZFgY62ph9DK8DkwS25UVjdgOWVWJUe76KhoQAW22bqLvK/gLHhS1g542VDIKYp+j/E0ikrTyrM8KPY14Smj5nFL0LlYK7zdGrXtNtFw1+HN4vZitCxlxDwbnwUgWE82xPMVY2aUNGGivEw44PBpKEAVT+EAbfVZ4CPdb4IHQgBbFb+iOS4L3WvjK0sY2Lx9to/f4tTaOOgiLAvhMD/4u52hc0MFQXQdvs8ef3QhxqZeMtvzS6ahJ5sHi61IvZQKiphJdsUvjphAS7cNPAjOt1CzG+8oOGjLekHNB77qvoAm/Dk5mvGdQSTYQ1WT/mzUW6sIUmfIVpuV820V5RqaiRBMbMC4MMZnRtAtqU5Njel8peGbYrfddALcLuzsjNPM9ajuS0aVfi8hjfcLt5t7hXwNJ3yzcB7aSlpZyka40+Yc0rZvduaSVl04aP5qmQ65aGgdhvdmspd0IKkRtMfZ2ftjMHOTEwpfaeYSNNfm6jX21F1J334iWEcD8qBWYI9VN4CJzOXZ/UwvG80uuYZ0Kuh5s/GCnd57GwUhckY0YhnYnpTXSZE4sqrFqccbH/vllRJwuBtUSGHqCzhozO+TWfy165KfWRB1rdmWWTnalCvAdfFHz5M1MP+wKmRB8sWnTBrgni1zgE0Sox
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V93P4bRe1104TG/zTfvZYjgAxgZ0zp2BpJ/yrQ+5pnDRtrPaDhI3wn4MB5G1?=
 =?us-ascii?Q?PYi/7zzehh3ofQ88Uz+ls4P6GVjR4VsSnJgMF62zQFFwQBUO8am9KS74pWNI?=
 =?us-ascii?Q?ajfg/yQ92ZIW5UZcuXsTsoRsOFbhIq7fmZ+IMOyeQNtFnUcCkNmPnc9eyQUY?=
 =?us-ascii?Q?/YcbVcqoRVBay/XKoVKy8nge2K9fAKzJ4BGBiAb83fQu/ufraJBkVlHId7h8?=
 =?us-ascii?Q?n8fxCx783MvYx+L9lI72XIg+CqDtq8tC3xuyrxmin/D3kmjRKfMDaZDShMMQ?=
 =?us-ascii?Q?cgtlyspgzjtJXpEgiWQ30Qc45PTFSrZ9ql+NY+ImF+L2rwxcXnh/06nA9kpK?=
 =?us-ascii?Q?FOnJDKXfTzWmaJCrK3n2hv4JGUvCNr5Zc2MN7tpriYttiD1Y2m5+8KEO6qDK?=
 =?us-ascii?Q?spDVtsIWZ26xM6JQWcJmNPK6wjmI9aMvSBwEV3Q2MPJsmwAIQJ+nkFte6QeZ?=
 =?us-ascii?Q?0V75/rRyuZfjbFJjYW/vjSdQ58CuPWq/BEt8KJkewj95lW5fFVjqqyxafcmA?=
 =?us-ascii?Q?iCRz8qh8okNIc4zBWarBhP007TAHx9+rNUJ6GIgYAVRX4NzUABYoSmGQNlTC?=
 =?us-ascii?Q?2ID8K5u14MZ+29vIIHWiTYlEnbYteh/Q6KooUJ3WTRT8KgYuPoz1uEXzZUzN?=
 =?us-ascii?Q?BnbH0BpmTjujvRGAv41y4f0l0W6SesXokPP85apsjkzO00ovNx1NekGpfOms?=
 =?us-ascii?Q?yWvAUqI8AGa2OkxQM9lxaiHAAgEZSehpmFRDcAModIl9UY70/QPgZuNooZvz?=
 =?us-ascii?Q?7Jsg6u5n4w0Sfjxo0ccbYUay7jD6SCKXqWH/+LtXMw46sJHkX1p5AVwDT9c3?=
 =?us-ascii?Q?BaJIUN/vz3ZnFOEybuBG3U30nfYGG+MYFZC6/PEN/1q3/kYotWSxBY0AYjn7?=
 =?us-ascii?Q?pB3T54XjllELpUpcc3iikDsmfESZID1SEq0oRXYEbss228SwPt0l+xSQK2Of?=
 =?us-ascii?Q?AlCpqMDJ2wKMJfkY/Pw0F1GaI7n8zJibs5ysPYQ2SuEk8HjOsK/mfaZQ12IA?=
 =?us-ascii?Q?vAB32HhjXGDIcCoKhKyttOpP11NmDaQEn96TNBuGpjF+RiCS3uXE4rGNks7o?=
 =?us-ascii?Q?4iDKYgLCJiFo13KVTCIMyabQOAF3ksNyMK6uiaT918z5hnF9FCRR61AKf48v?=
 =?us-ascii?Q?kzvWVwjct3/ibKjsIPjXHMGORB+mbKrv4xOF3v3FSkRWFXGFbyhdYjT9EW/B?=
 =?us-ascii?Q?gMEf921dXSoixLXCws6/CzDItuSWooxUpYcgrEJ3KoEitCRpQw3v/Gq2FdvX?=
 =?us-ascii?Q?V3YLTUm//7XSLqSWAQVhaBhuSqDIb8IEADe7cphWdTozQSK7TK/zLN9/tjOk?=
 =?us-ascii?Q?zy4CzEwTU3RPZzPq1ROrRrpoPzC21G1gceNEYINLS+wAhUsGLs90yjAo7BC7?=
 =?us-ascii?Q?0Vy/iNlbhVt0WJQyw05sMT+tft1JMI0jK/yxZVbZ53kVNK3aMSsZGOhaYm+1?=
 =?us-ascii?Q?Lu1YZ8M1zfL/yo7FwGyoikIZSKiuWLbbWEyjzdrOjFpBeZtbRC8F3g64dn/E?=
 =?us-ascii?Q?51XFIxAs/8ApGlBV/sb9Q49ZFA5pieMvsXFhU7MWkd58i+adRAP9KIJQ2jUN?=
 =?us-ascii?Q?VPNZZeonvFM1+K8dZ55kc6glXiRH5exNzgJBNJy223M051Z5iwocDFCKjthI?=
 =?us-ascii?Q?1bx1rhTJJejYE42/VFdoLRP2+vRQuBRhPUaBv6OlUY6YGKFZyho9a5vtphXo?=
 =?us-ascii?Q?1nC2NYVK/1G+9uhe2DaUmPdvL0Os+LZsXfu5X2wbUvQ6Jy6kJ+MT9Z2IM/2N?=
 =?us-ascii?Q?Tv/oL79PLHOxB4XYYJUPUiP1fye3t6A=3D?=
X-Exchange-RoutingPolicyChecked: PGYwXhNZC5SygTdeRQDN9EeKM3lKheJiuMx0heBk9ztpl0OSvxPbyB/O9RBMgmHPvIcJFtf1gRhdptfgr3OMrekwpbzAS2Vsg7OMoi22mWgHx/0KAaAlitZcLa494/mxDfhoejt9PnV/OMQzdMtxK6b6TqxBlStR09uMPA8o6fy3YUodQSTPFlYW7WPXK+wMkhIpKykesE/hrOgb4KzaguxPckkVIFeNnrCdEWgMVg+r8gKzjV7FsjEJw5UJWkLIbS40EJEPAvPzvmYFBhRZmzz/Ibt/TUUK3pi+hSVpxSPjWEuNxOY6EHRwXdYv3ku5HmOz5dS9j+ugTL+zJiEhKw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f1dc774-6be1-4476-bc3d-08df5d2b5aee
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:30.1854 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TJihVsc4akK6LoQ5tpLKN6bk05wIqYmHoCouOJC5DcTc1IMflUtLu48D34WjXtOk33zy6UgUz6LNGxY19TuxTVj4H2h/XUP8dQZV5zSPCZs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX3OUw7F9U7OUx
 kj5Dv20MzVz5KN4y/yrNEaaDGQeszMMICIGcjKE/OhD3+f0p3AI8YA++/B20wXTMLemZtY6jBFZ
 FG3k+hXLwd9UtWXrmQn78L2XNZl+r2/gEyFRuCji3O7aStU+EpNwEEQ7gsRPANqtYl5/4OAOYcO
 WKKoojDnGGPxpPNKjTIz78fVS9t7QEeHZsv3FSiUnihiyjScYHOASSWHLL3kWJ+t6XSD3DUJOIJ
 WWeFuHxtoNeumFIavzpCWS+1tNCq5Y13AfoWZqQsoPibAO9t4Th4fKMHFVhlTTPlT1TiYlzx2aK
 vXcFX0LLco5CenAV1x2HQgrQ1p/it12PURMb2qHomS6CglsSvtX0wcAeKDZ9pZJAb2X1UoAUhHS
 pwsqCkEyLcWEBXETxiQkCl/wfW/Yr8IGRDTYRZQX5h+ULGsh6qw/+Kvd4OB4Iu2+LX1mmH0Bqzu
 Ca/h5As3xh50EAnP42A==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b256b9b cx=c_pps
 a=thPb+1yXIQ2gbI/xx6itCA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=XXg1QvqcVBr55y5aCaAA:9
X-Proofpoint-GUID: s_oGEDzSEnmJfJroK43IDpudHTx0mpfo
X-Proofpoint-ORIG-GUID: s_oGEDzSEnmJfJroK43IDpudHTx0mpfo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/DTSxPhyCBIr
 RVk5+X7FnBi0p7HYJVmq7M4SGqX0sNhg30PzDEdAj3WHh224jAP4e+2rO5qti67yCuNOnYPGPXO
 pcuRLbL8/QTdxR2VHZrGwIeyq3l8tw4=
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

This brings pca95xx_class_init() in line with all the other classes defined
in the same file.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 77dac3401f..d636dd68cc 100644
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


