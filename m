Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B15A606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=S9JPBAoT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Rx+2fCQH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg4-0001Mt-10; Fri, 18 Dec 2026 12:23:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeq-0007FD-56; Fri, 18 Dec 2026 12:22:16 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeo-0004Gv-9U; Fri, 18 Dec 2026 12:22:15 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFw1BJ1535115; Fri, 18 Dec 2026 09:21:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=LbirrQgotOeXzO6+Yzb6VmAYVS75fz7D6JK6JVOnO
 Ec=; b=S9JPBAoTWBN/pxHytOuTuBj5D4cAXiG9cAQz7kfcO868XMYFn+jLPgS9p
 0yjF+vAASArx6TpU987A4rQNi+b73VDkyKbUZeVeoG9mlYP+G6UnCwCEoVp0dLjt
 xnJlc1Z1JxuHvS61eZ1YMMQog/i+ESpGWggH8gLDPs7pAwTf0X85POWWsji38A+A
 P6HTdkabOqXqRJKG2ie/W47vRBL8r2+tEoX9ONXkvkkZOtUaQAex0c2o1CBIzAI+
 emAdT4Zr7P8fEk2j4U4EcEF45DAQiRMRtUm0xVWr7o7MnHhYnh1cv6qyYafuNMpw
 6vpzrCEJpO4VE8Xp4UWhn8bzdDucQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023119.outbound.protection.outlook.com
 [40.107.201.119])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmjatb1rr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BQY4atQlZcbk+0w7hAfMrEGbCTo1dqcTiMMfogoswAUi8MAM002VSP/XkOsV7Pl+q/tUyeMMFZUgAWrtXMUEk7vOHTyMtO0Is9pKk8ugAFzS71E6vi4hGWlTPxO4iOJ2+LSd0LuCCQjMjmYKfLczarrX1T3KKlSKORXHvrHzyvfO/bxI++kM0Keh7yfJQPzTDHuJ0GMdxd5oOf0ZwrcaKWOvjV4RhQ4SiWabTmisSWPUfoEdfMiKzy/jFGE+tgUYEmsB547NYkZQtjUtG8Lsb0f7cJcKHVrEcUHL6RkuL724QcC92NcY8w6lA6WtfKT2WS50bUgaGBdPvuBzQafrOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LbirrQgotOeXzO6+Yzb6VmAYVS75fz7D6JK6JVOnOEc=;
 b=bRbqjDC4EcAbPvWaE0iuDno98YmMDx9fqOP8k1TkarcR+OQTzDb9jNpcJqGmVVGdQjoPFWyOT18CdC1WCztvtjp+irYjRlu82/YjTFrXcx5Btaw1iPAswdqAKgyK42NBXcP1+xcFar3K6MIM1GccsNQ0vN0uV033Wqf4xz640ONVn/67HRzJy7kJwmyl6uCF75N/EsDywSukUFAMBYNq/adnmlyQXPhLSUbwplO0+Wh32lr5dqP2bf3uJf5xCZ9Axd70UhCfcpE+PCCE1XD1kBppTjyreg4SshWmM5HJlST3NJLjaL3k5kkJBjg456t47AB2cAG5j0oU265vCO26+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LbirrQgotOeXzO6+Yzb6VmAYVS75fz7D6JK6JVOnOEc=;
 b=Rx+2fCQHg9yU5E/4NZqWszhX5shAe9Oxx+wlcCXw+gf+yWgRezHWj+qZvgZ2itkITpwlCjJHvKm9x88pJeMNWJjL2+cug0l5l6IZjf8lD2jyW54m6JpAfIjQdoGYxNyn4diTJ7ElMt6kJN/8cGHdty9rKaCbV/8RyWENOS4imW9OaalQuYxZVoSYTmCDYVEYQLdtYnSjQKZwtPa3V2CihmdllbQ1bHA093Rci8xWgOvGdxmImM8aVA5YjMI1AeuHE4JsK1E/iGm1iHxj/CbekAwg2CfWR5rod63h3rodxcVtEA78mf7kHmQ7rrYo90N/aZ9y1vG5UPuA18EHAq92yg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:21:53 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:53 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 22/29] hw/gpio/pca9552.c: prepare pca95xx_{get,
 set}_pin() to accept lower pin counts
Date: Fri, 18 Dec 2026 17:18:47 +0000
Message-ID: <20261218172024.793692-23-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0181.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:344::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: ce33e87e-3941-4e79-e728-08df5d2b689c
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261102123227099003|261021121427099003|261021123027099003|6133799003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: mmhe7wA6Ab123Az9cyE19r07kpaPAdcHWOOBxSFIUR7A2HJjuc9HPmInFazgwcL2Y5yV8EmHZB+HXU8iTbekE7qvAJAoZZ9KwJMoeKJHZ9cWtnxHUGt/JxkUqETu88VUL+5f8xyFSl16fvKHdrVtxa78xXPsRGdJG+b4UObZbDCA02Z7QpwmtXMwXE78zlmkXp2cRJUUO/alb/UZp8uL+H0kqHUtilzzqaxtJRpd+b5HUf/PxUX4H0s4adM/yToPeXvg7bc4kpU58MzIqhxHPjKP02GwJQTERgskXlL7L0cmM1SYZl5Um+D1x1ENqfqRuD1JK/HFCx4uEtxlaTq9618lBE88g3qooR1ecEHecNEZgxMJC3PxsG9vnY/b2U4mPj0Ub/sZsL6Eyes9Ib+oDtTZo5n8BHvBFWoB6zbPlvEoZpE/0ho1v8WtmTI+1Gd4HLctXfATilpth7AJ2h48aSjQiLFNPCf1Ji5NBbomNRg7yQixn1GHg95Cog1MJYbg+/quvb1PpWU5dz3G+w9Gd6SECL9xToN5MenGnsE1ZIUApS8GdhHtqHciPzGKG+t0TBMRvnuL9Uni/EROZRlKvlYRLqa6wTT8OTutA2qI/efRvbIeBMB+k/Y0wmKAZcoF75dMOlZLWGnf/8OERNRUNZachyQVpSXfdCiyeXkvL++AgJ3+LR4sHfzIIKKhks9QQFGCUs5mM5sjvJcJAcW+8IguwOLgmasLpYBIzzhE7J0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261102123227099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cbno2cAwHL3KCR5y+g/cg5fzuAmsCh81rJJnEjAZcmbKiE5d74Y6vQnlvHVJ?=
 =?us-ascii?Q?LRswQ4iAKgTv6mm+d2n31XjZl2OZYpBZXd1nZVCHUVbvi84IhGsIA0GG6IKq?=
 =?us-ascii?Q?zQXojONTmZES9leAee69bRKaTAqfbPa6sSUl2u57Q3JJBFlXuTq3UfYOskiP?=
 =?us-ascii?Q?zwiMKFJ5fAaUpQ46wGBRqgqbvYeF1jJCLI1Y4pR4UAMbWo5CB6PsJr5gycel?=
 =?us-ascii?Q?5qq/xa9f+YL8ilIRyVOOZTI/MhI6ryMK5JE2fEOpv9AKgeBIAnEK2jyb6VWT?=
 =?us-ascii?Q?+Vt/qpeH5hjOxn6RJh9Gq/NaHSvIAU8F/ymbdPIvYsk5FNOGCozIo8MIUSwU?=
 =?us-ascii?Q?EKsXf+KUfgpMPQImy9vMfp0dG1Svhy9LNQnPheOUVzeAtNPiR9SvFz1El4DP?=
 =?us-ascii?Q?lZoJOeWilg2bmqa4IBHfdfVV5KFsRgMFK4QxVAm7HsOrDMi0m/5J2/Lb0Rfw?=
 =?us-ascii?Q?gwrPvZa9hjtPUQDUvUCIkXB/2GGHBUHyc/TZ8D7YnM1SFgWQTB7+h+zz8Rau?=
 =?us-ascii?Q?UdlcHXeCSPrBDYB1gz2H9OJDswWSX0fXv5SulUslPFRrpPziY50bMpkYA96U?=
 =?us-ascii?Q?dSSxDlI5/CK+DjLSnnavof1RDt5dWR1mcZlHW3gTOX74B0nBEAzFBfiJ7kBx?=
 =?us-ascii?Q?6OUw8zYWaoLNNdGlOeMOZ4F+ky85+tkrpuEd3DRwovpYcghJtdqqFO4fLvjw?=
 =?us-ascii?Q?Bi9pcdC0QXP70J8mbWJCJtGXZqpZDol15VV3XNe0Io9i3IaOzcEUEsH+YpYi?=
 =?us-ascii?Q?e/XSUmO9uLuPzEAhCD7Uxx9Bsf7sb2Ac7zbwam5o2PP9RhB7y4htQLE/q4/k?=
 =?us-ascii?Q?CC94k/7K2MZtrLGts6Nlj2QIcUyml4e9V3hgJmN7uioTw5oHbiAnafeHlyMo?=
 =?us-ascii?Q?5Os8HkgfmsY9IB3dDCxBOgEcvDT7PGujt+RzDRGLeCOS/Ey3azXuIqLgKVX2?=
 =?us-ascii?Q?a3XLD+sn5cHad6MiHmo0bZ4665/B6XukSm1R6awy5vwaxmIqpqagSe4LtycG?=
 =?us-ascii?Q?n/5u4AP+1AGmBPl00GJiRGUYgDL5Zi4wwQiNdHDF5rZUaKV0NPeZtjuFXBA0?=
 =?us-ascii?Q?bgbE0dEqevpwQLg7Xpu26Bk4ehN947NDQRdOeYtaQHS74mR6EZ8i148rd3j4?=
 =?us-ascii?Q?91CMiQr7KDr+kzRvrXxGiHGtQt40QdMrFejIvp/GLxDAV4daflCzSJlvnf7x?=
 =?us-ascii?Q?9Mkf1xiaVu3mh8jXTY1GKKcqRO1JiMhtcKe+nfG4VJSyoRmQZXRbglsMG3Ea?=
 =?us-ascii?Q?ZDlA/LyRo+AacZSrExm22RU7NtBrviMEqLBwiYEtprLuMA14AfTElQKXo4Iy?=
 =?us-ascii?Q?8nx44uGDTP8iksrZ68VpKWudUI5s0f175kAxC86OgUFT7fmE20kcxbUyvvbP?=
 =?us-ascii?Q?XXPJrwbAVgHU+ivQGj953QHpvff+b90K6kBjM2bKGNRZ5QW6p8LqLJgXn3E+?=
 =?us-ascii?Q?gUc2M2Y24ffwFDrEyecpG6pXsh6D/ElYNEEf+lXnZAospqwmE0BAn+5n4KaQ?=
 =?us-ascii?Q?pzuqhxyoAwi4C9es3sHfqcQFw8VpBXhVkq/MWuqeve5FkVpTPuRyvr9TFtXm?=
 =?us-ascii?Q?MwfOGr0491xVoV5XZupgri6PvtcVCmxKw1i9A3gmSs29OCjaOW9iiJ1sz7pV?=
 =?us-ascii?Q?P+0+8iahHgtbmZ5TAoNqOwBvgeffUBgwIZOrDg1wYOKdpFBqS489wB5If15B?=
 =?us-ascii?Q?EQk6Xojeo+2hnE2vA0X30hoIPnCdqp83S6R3nUsNV3Qhn3n5TndoPQMh3PS4?=
 =?us-ascii?Q?PqFnJAo9fnNcRXSMCQMiFY0LQemN2uA=3D?=
X-Exchange-RoutingPolicyChecked: pLY1eyiOYRXlk702UkLxEAWt8SBwhzZTLMZ4GGLq1AbTpCtaQcFb5V55aW2oqSIvmvQGQf5ZgxaARxHj/qWw03lodF82IcvKDb5Z1Dr87M3bEjDcDFPb/CFi4cvhqBHdYEBljg/dtVL245I8c6q3BxvABsjnjNF1ohuDAIFoSShBJYn34Ax5wBKZ8SRK5N3V534xGGdGyB38IudP+bAUh2R7LkxHD8fCzRTlSD/3SmOvqJddkW0MbYob5NnYoPfNtWJo1X5BoolL+Oz+2eGICwSKZLo7X/3q8+1z9PBChdSpxSlt98XRXYDdZspdGAFogInGnCjmiuev+KnAzinZfg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce33e87e-3941-4e79-e728-08df5d2b689c
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:53.1222 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dv3thoFdDEwaT3lu7U4UMBXfKCpAQqmKraog46XUvQYg2pSOTROHZ+F5Uj3x1rdhS3kjoypGdGliAFOcNCk0OanejLuqXU7VOOSf+9tvfvo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5cn4QVwrl/R4
 lUCkiO606p0MWae/nuEa68TjMg+6m6ZGakzHBjOok5SgY8oa5hiAMCpJ3OporH25ShYNF5rabDF
 WGkFgahBRwUN8XGfneMLv4YAE35pgMMvM1xWk+z4oFf0Z1xxqLaSHYcVBZpNXvEtvmcsHtP5OmM
 3XfDVVXz4KYKCHIOY4QQJBcv6JXdAcfAgTNGgCWn6GVmgEQNff49kirOXF28lx/9KXmFRg6JEWE
 5S3T1N1oDBSDy9y2I0IlMzbm67Iuns1gpUUwlO7gqaOKSy9BAU55BRGi/FPaOLncerEGFopa6hB
 RvVLeenoglXZ3VjzJlP3RVsOHDKWHzw9g5fp+MOacdJpTp3O7uPlrrVQUfIWA6W7wG/rvGZJhv/
 NbBtu8aZHCRU4TIrlugwRaqbNk4rBLEQ9bSlNsZywF1tT36qTNuLo52ngWojTBbdcRoPQhcwQ2t
 Lm5wMzN5WvUSBhpWdPg==
X-Authority-Analysis: v=2.4 cv=N8q8hG9B c=1 sm=1 tr=0 ts=6b256bb2 cx=c_pps
 a=tazeFacR/Pj0MPaa4yAiNQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=JeyfVy3tctrFR3ga8E4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7vcuPLJvOlmK
 n9xpXNMzKFbs+4cCnGtc3sWgLAnqU/VOYThguwaOxGhhdTPlI6RB/z0EsOu5s74JgnI4DC0Q/tw
 6w+1wz1x0YChYYEYZQLLh45yvQnsrF4=
X-Proofpoint-GUID: bKXq68V7eBLq2dS512h1-D2zAC0k_xAP
X-Proofpoint-ORIG-GUID: bKXq68V7eBLq2dS512h1-D2zAC0k_xAP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index afda817a56..96f940e523 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -537,7 +537,7 @@ static void pca95xx_get_pin(Object *obj, Visitor *v, const char *name,
      * Report the raw pin logic level; polarity inversion is a read-time
      * transform applied to the INPUT register, not to the pin state itself.
      */
-    input_reg = PCA9535_INPUT0 + (pin / 8);
+    input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + (pin / 8);
     state = (s->regs[input_reg] >> (pin % 8)) & 0x1;
     visit_type_str(v, name, (char **)&pin_state[state], errp);
 }
@@ -575,7 +575,7 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
     }
 
     /* Only input-configured pins can be driven by an external device. */
-    config_reg = PCA9535_CONFIG0 + (pin / 8);
+    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
     if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
         qemu_log_mask(LOG_UNIMP,
                       "%s: pin %d is configured as output, ignoring set\n",
-- 
2.43.0


