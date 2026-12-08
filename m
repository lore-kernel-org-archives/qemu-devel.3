Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8CC606A333
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=en5xGci+;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=WE33Zf44
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaygQ-0002sX-HL; Tue, 08 Dec 2026 12:08:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycH-0006EC-5C; Tue, 08 Dec 2026 12:04:52 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc9-00085j-OI; Tue, 08 Dec 2026 12:04:36 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjlSR167913; Tue, 8 Dec 2026 09:04:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=yjaIUv0baJnwmPz6SX2e1stoybgk7LK4DL2XC4msa
 Js=; b=en5xGci+QaRXbmTUgH6sxb/ZufbdYeKqRzv+u04fQ6aWijqLC4vwJJWg7
 5HzsjcBUmxg8vyvzthRjilJTXt+Mxru0y1uX6EcxfFqyRq1APyjpWT9Tywmzqgjn
 XoXcPuaLYnOtCSs89+zJO1G1vIKyrOD01poBByONG21ItX9LYFKqM9q+LGngd+Kb
 BWInjNc++emb/M+NFL5l5M9b9rT++vbLBabuNnFohAJAqXkEhE1YNkegSkLc7Zrg
 xNdDAJgt5iIFw0/YL9TZyktmBekJIFaHaHBKtIeDfz5JAU4F35H0H5n5jfOYyxyq
 l9Ex7Qy0atN7kepcPG6Ym5YWruMhw==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020142.outbound.protection.outlook.com [52.101.201.142])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuq82-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EFLcyJexySfoPKpfag6JHiH8TLCLW2QGvKllZi3l8TYFUp0ZSW1HPYyOTNLhMmmWRMfY/hDywhJJbJye4ugKiO1DJydhT13JDtsL3HJ9KIeio1N0ldhqDGv7DxBhlygFWDVT3JPunCrDMFABhDmYrvbI1ec7niD5GlM9lLUSH+z7mX8PoEBRbURWB1lOehuwMeXf4WBz7l/yBsUXTlekcgDipMJJMXpOS4FLpfaP2lNfKm2Ofj7JJlAGfvSbzjFkmh21bn2C5koCIefhNFPFtYbplfzkTl2+1YvE09ilPaMQo1SLPsitQbX9UHBw9aZInRs5giwuO9k+i+kuuC2lWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yjaIUv0baJnwmPz6SX2e1stoybgk7LK4DL2XC4msaJs=;
 b=vjBW9N6BKTZpBfatctZizUHnXvKDLjr9D+h4NF3m3E2QMG79HCfVUQdnEI0YccY2gzIBMJW4mD7CstgEH8e4doFrsZ2EnibgerSs3gtXBIm65jMhnWKf7HxddkEGO9SI8gzKgWTCtJxoYVir1GQwpj+tw6bHAM76ei6fVBP2Rsi0vcK+ooqYW6ENKrL2mqNshA5zAxm/UV1SgaDg+9hZcswa4k1BAWGl4IG9/tnEOrqCGRM0YPt8YZFMePaEVuLUPWq4gpdHOn8b6BNDJbtnWP54ZnVunX8xufRiGoGAi69hGJFj82CweWKCP6M07w2gTGd58fZBuum2TpGxT8YfnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yjaIUv0baJnwmPz6SX2e1stoybgk7LK4DL2XC4msaJs=;
 b=WE33Zf44pXLiSrf/RtP0KfPyBWWNnpJlSD4CCevRyfkfmFnbrxEDx0XVXtk2VSWvZxxF6NYb1SqPlTFwInyQrfj0Mv9nKHobYaMD/FNhzxD8PXfu5miWvhvuxxHzahjuAsVYouhlCfJ6h5+5D0kRsry2w3yGhSYwgseVrvx8Eh5nndi62dza5rm0FnUKHEYCHzKkSQbYktWKxGisBsf8KOlmlBUXwFFUneH1O6sSlTOQn+56SWOrffjtGzIn4uAooopjHrC3EQWnfNCcGmjxsT6d8UQYGtGLmYRJM+nFNXCDzMQHIm9mw2CkOx+qVuSBg7MyCMZYzEZ0Ua2b1efBww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:05 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:05 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 10/27] hw/gpio/pca9552.c: remove dependence of
 pca955x_cmd_reg() on has_led_support
Date: Tue,  8 Dec 2026 17:00:07 +0000
Message-ID: <20261208170322.2021845-11-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0067.namprd05.prod.outlook.com
 (2603:10b6:a03:332::12) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: b53f23f0-299f-44c3-f3ad-08df554d43b6
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: 3t45PKK8HTs+2tazIhneRQadv9NPmZyesmvdid0t1qGZMLdb8cXaR+FGPk5vWa41NZhsK3/JyT4uuppq0AMtlNxpjZqO+eu3Khq5PWOgvLtqT2ynEoGHwULpX8VekglaQ8m+eG1f9cDWS8zf17f1mjStGmzLG3zFLyVWwdHf8oEse92HkL2Qkft4cIO+WiG9RtXjbhPEKOo5pMFZc9WNEa60/fHeihdMi2W+oH1LTUWVaDV/zqyEiHwkv3itMUBuJCMixG079ab/2rygGdULinAMhYs9B1C5Orun29RR7Fv9Q15c0M9TWvFgm7wB2o52yc2c2LJeBJF8/VpVLeXX7dsjH/GHWkMjYSE4f7kZ7iUVGmluZLNPXA91IxuFRJ4/MCDZtCkwUcnvY6ThotMsq18gtC9OlIv6VEstm74E1/ccXMCupt50wXfjji83q4GPKvZkHPX9+Rj4orz1niD6dd7YWi1w75lKeHlirw/QP9BKEviHm/EJKfJlPr4+jzZZPwK1KNQTMGfHz6x5o3slCiq+k3Z7/TvSwqXFdD9y4S5wNFRj3OoDMQk861Qr+b3RhkeGGoR4bhUT5mDmoTqsgrHt4RCURkl1s2ajvGpHSEETsPnM8FLI+ii4cIF9/9BXLHKWALBubzwhoXOoB4D1cW6VAS+jQ4SA0ARq6a2AV4Cbae/Rj/XK44gqf9RcxI9ilsWxphu0rc4aX6JPRVI4hPP9V1V7pH2FWRHb7BaDn8B6lX74185OBNx0fATlpn9Q
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QxtWyJCXq3ySxl4dF6ItPibRL7MBlg2nEF2PCN6dg8+fDJXA+KnVsANTSyCh?=
 =?us-ascii?Q?7NDOo/J7gEvzLWRVa3JPqE3WaSowsYcWaanUdQ/oHNURyLNcM3fZsyBYRYXK?=
 =?us-ascii?Q?zSmacOGIvmMfZaHTQ8R+YQ1GBbARwiGIRV2hyxQBRYLxJ3HoKnXbg2OU+E8D?=
 =?us-ascii?Q?eAgAnBLfN05ER3drujj0d+scM0Dx2a7prjsgulMDrc08EGQjCbSHY6iOHoSh?=
 =?us-ascii?Q?/vhaIvCVVD7waAaW789RI84DEfuPZfW4gVOJUaP+NHAlw/DxdbGKEe+31udp?=
 =?us-ascii?Q?v3gGFTSR1frdcih7zpW5w4RI1WaxkLgmEwXft3DU1GiYtrcpoRghwMUohddi?=
 =?us-ascii?Q?MWs20IfBB0TK6CtvaA1C4B8ggXJp7KXNU+6Ibd5PuDLQcf8DGh9aQ9zHt2GO?=
 =?us-ascii?Q?zSvVsgmF6fIWZFthpjHnf07foitoOvQDOwWLs/9jbI0ovzLYdcN8wOwekwHe?=
 =?us-ascii?Q?03KdawGpLz6yEEJ8KJRIE7swGJfhO5bHdQNDZJwsGO9tyr+RlOSrRKSYjmWu?=
 =?us-ascii?Q?mezbn8RxJ7lz5ZdK8mJk/Ecj0MzuSlSuYZ3mPAvSzd4vB1Jfj8Y9ZgoD+HE+?=
 =?us-ascii?Q?u7Vmvy4jXCtscruJIRoMPww5Ggt2qvcTVHY95j/hpavC3KH+Y56U49JXWGMQ?=
 =?us-ascii?Q?FBuiWrP59BMvVCf+G2NzOK5Da8KQMeJGmfcW8aDE0Hb78rxsj0lYn/FthDON?=
 =?us-ascii?Q?86UQri1ylTmUfpVOxF4YQWWKRsDV/99OO78c6/dEbI9Ay7RP8TjpzKzD0iAe?=
 =?us-ascii?Q?OyQVTRJWkkyF4LCtpn95gJsyPcZRBoe5+BzLkDUnRbfRbgKh/ArA0DipwA70?=
 =?us-ascii?Q?V5Q4P1LxbooJKUn+nyv2AJ9oxKIWwIebe2vqbdmgD9Qqwgv6+vX61U7eB2R5?=
 =?us-ascii?Q?boSwvI4VM+qsILoi3+kn60/BpszPVT+1J8hQ+90LkTyFFN+UrTikEtJy50FA?=
 =?us-ascii?Q?EFlA2qRHlUi92CxtwcA+EeE6FW10ZlOh4kZh0e+9TSQoFLg3zJIntcJ/iCcF?=
 =?us-ascii?Q?YqBly3tTzIZDUby/V7IZxtIok1uJ2SeYDao0/5E+MOG2Q6ESThLVZ37VEbcf?=
 =?us-ascii?Q?N0Ku/N3PLoR6h0ScDD1KOYMLR7OZIiLJOl/cg0obj74SAvalIBDJ/v0YMmJm?=
 =?us-ascii?Q?RtMRtJCGScrUDzvoJH0a8J0sKxCaaJan6G3HHUBsLCO3TTwk1GYaG89t5M6n?=
 =?us-ascii?Q?BflmrX8H81Q689uhTU9dNNaNyTO8R+IqjKk5ATVTqJOhSR4/JoiAszuvdMow?=
 =?us-ascii?Q?yXvyznSoxeTx81vWeKk6w/E9+EPFYhj5IFf6FPFh3EWdogdRTOUU+7mnbUaq?=
 =?us-ascii?Q?KHVWjLZA+RUxcCLUgc2INBU54k7UaCOdtrJFxGHzpzc+KjtzM192OnMsEKiT?=
 =?us-ascii?Q?YEMy/XZi5L3aqyfjn6reaGnAHAueYutToLlpdH+4FL/QPJQSql8fTJXJiVtb?=
 =?us-ascii?Q?b8shOs391UiaHdaL9w27be50jdUK5GRSV6P5poEBWSkoGR7GR527nfSV6Q2m?=
 =?us-ascii?Q?ccOXi6TStAs/sEAFChKWFKJ/DelMfkhVubhqYM2kurZ49DbTeW5XBWFyd/bO?=
 =?us-ascii?Q?pkoVdep4RI0Y5ybvib3mtX9USJTvx8CGOpl7qXeLIvFvzGGF3tKVkt4hvPEK?=
 =?us-ascii?Q?Ewwj98SKW1+HxpEXUt4oD42IKRcyMJxZ0QI4js4uVy6XDbsW4rpUGQoQ31Kc?=
 =?us-ascii?Q?JQ18PJUEoG2dHm6WYgv2YF2D+9bT70gAWBebJRF24Zcvc8zT6SUp1DbjSCZV?=
 =?us-ascii?Q?2XdH0CT1ffFqz9N5uvP6sIxGVsBukEc=3D?=
X-Exchange-RoutingPolicyChecked: SNvymiMYGHLk99EAaFC0rIxwANedqC7E7IwsKyW9r0M0opg31JaAjd7toXKceQnKEMzra7JJynwqEfG8yEi6I5zyA1iwFLJtt9dM5eTGPa3jT85HO6EENwA50a/HlSzRKxORyDS2OmWlWj3UGCgq5lF7AbmHamHm2pLfAcTqiQDr6mECsbifRGDfYDc3O9k9jxBNQ+Bp3On19Jfh5Ow/mPB1QwGKv2DKgPs+cfOZRt16sBYCeovhtoM9eotOLJrwByh4AREGTPoBfv6yRN/Wlt7uHNrvuQuBDPPWTScceid6fHAdR0GPvSAt90KbzgaWU+CDrEov/6zXUg1eHJdK4w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b53f23f0-299f-44c3-f3ad-08df554d43b6
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:04.9883 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SXX/v4wnTb7LFHFY6Ic5libAhuvXKC3c89OR5rqUTbhx4H/BKteElADhbjSNXB4uVEbCga6CgNvYNC3lnQ7sOeTLTPGuGIhajWhZ8/XRpro=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4E0K66qnVsIm
 NX0v6YAWB3NpD/wVQCYSXu8z1NQlosOcNGUggokoeK7ZrAJwHVjhZMVNiL3jlH4u9QMJNOdgNjz
 hREdl5I/5AdCK0mVrecQAt3ooxE84g4=
X-Proofpoint-ORIG-GUID: JGgSPWEyJT5wUTWi3Tdg2o1iVssfIo1H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+/BpLYka4n7Q
 rtOvyJ4XkIqo19Eb5r7x72zhUN4k4LTHDdk1JmJViIO5kt9xtetBvfesM2RFL+T9nfHeCdFSUSN
 XCqzUbTuv5S+LWNYT2shBRO5roMkI9ovALkRbFxPqpjR3GRW6czPnHC3BUakIvHCMDNk8t6N20h
 JaVA5sUQlWUzJLUKAU/MnbLpJx/Dmr3chkjaj/czO8xEvz0KdGMI603mof8UqM+6W4R3XCTXRdU
 Ed+6NZfVuoBOSmA0NVJNy5ClWH28JFB2OmNaOp9M/jBeYoWDHu94npLlGGVcXRK9jtEvYBVoiaG
 tu6bXTGb5GtbQZKMtFhzTmPedqQwtWKlqiyDVxg+DuaLnX7N+fTC2Z+d6jtbRnnCdcepJN2mU4y
 /7L1sJtmLdmCwDmoPUSMVHFGrlJ1Gi8O3mY+C2JSgfKvRAmoDYruVXZNz1JHd6eGO2k5RsAG+VF
 rgYIJU45Abt1tpoG3nQ==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b183886 cx=c_pps
 a=WWvtTTXudCa9tqu193PqFA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=ZHbcQUlfrMRJIjnk8XIA:9
X-Proofpoint-GUID: JGgSPWEyJT5wUTWi3Tdg2o1iVssfIo1H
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register mask in pca955x_cmd_reg() can be calculated as the next power-of-2
from the maximum register minus one.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 6852cf2826..84a9eeb053 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -296,7 +296,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
-    return s->pointer & (k->has_led_support ? 0xf : 0x7);
+    return s->pointer & (pow2ceil(k->max_reg) - 1);
 }
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
-- 
2.43.0


