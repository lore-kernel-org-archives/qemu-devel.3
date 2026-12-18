Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5350D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=fIDw92N/;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=svlg5nDX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg6-0001dW-66; Fri, 18 Dec 2026 12:23:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebf8-0007Ql-5U; Fri, 18 Dec 2026 12:22:39 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebf6-0002Ye-CO; Fri, 18 Dec 2026 12:22:33 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtxLu4092077; Fri, 18 Dec 2026 09:21:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RNn4vOW8SMAvd9wAGQy8jx4MzoNIipDxQegzIyFOW
 cc=; b=fIDw92N/AILcoMb5vsQeBs1vNL3h3JTpk8lbOfXqdYNMMy2xeaM49wAkS
 WfcXuzWP0L6AQZWnzJjFqpJ87x1v+ADzhGXzypvWPPlIi8YjbZnrtryM0p/I6vqt
 ajdVzgJaUKFcJuc3GUd3xiM3uSq22GM2hKPs/du2jB7mx1zC0R9IEjjjKtu1HFok
 /e5A8Q//WkzIFGdV1jumGgr+nFARL5+4lyi9u+A7o47r59RF0rOzicQmd0Z4Cwp9
 m5Br8386qvmi0gi72k+qlr3Rh64YbuSDfhNZ0CXPIJOwpkXd9V6DNnBDbd2Wg3BG
 ScMs7BW4AOidrsiDof2f2Ynke0EJQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022099.outbound.protection.outlook.com [52.101.53.99])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nw7dm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QBjx48OFJmyjIV/OYrFlSeoSIEO3P3+ZaxNSTrlI7ENB84+0Ta1rfN1J2SA2bMuiq60Sp9ThzE6btV0LP/G9CSyZfbB+iJoE1G0VYNiHaIzEhlJWKgPeIOcWxFpAzmAGolOrPWssBUxPSeE13QGDPVAi4qyHs/1WnKO9khwu4mBiXGFKLSzgkrsXTMY7AeGiew5M2Am9OCH74qx+em2k29StGQBGtd8UxFRKhY3fma1ILXgrSShLlRJXd95iur/Q26KPk9DlQTLGo5QjKIZUqVeUwNJplKCVYxqSQAb9ORz0uruN+FDlRntr+EzRvPn/XqFDLyK6ZsGos8Y6J+YE2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RNn4vOW8SMAvd9wAGQy8jx4MzoNIipDxQegzIyFOWcc=;
 b=kCzNDvKJGEm6CBXQ5/FDR1X3EQ+r1YLlDAu216qqGRFS7Hbg3AAEn6pwCRMTrAYjyd4vUTlTcdpFXvqXZNFuUjAmAg/SUElPx8OF5z0lEz7u936PRQGzsG6c/FTqOmy43Jen8DwvPlAtM7y/t3XeJY5RgB8Mztf4C/4wFGuPZbbmkDp3hJo/k6GQSeRitTTb0Wo+dMCllkDFTLpVtLqV8gh/DQKm39LHYvmvvgHyksU1U68Rb3wZ6jewjWEoUOg+IXNcgEQpgDGJIIGSDPoPSjIadN0VHWH/PAfNlwE0vZ/SgklAsOh/2phtv+LELeQe8C4HQOVMMoMyU4k+jUxiPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RNn4vOW8SMAvd9wAGQy8jx4MzoNIipDxQegzIyFOWcc=;
 b=svlg5nDXqVLr/iijAVuKVSszBJZdsnP+4jnJZ8oHIMCX554G9Qqz5hu9oZ0gAIxen3PrlM9c7G8UdXK3hQZFYxnEL9PEiQKRjQX2OSZLDLOAEbDqBtb0kmmdr+69DWOSpZqC2pFIFup0SnV4TRSvsjiOuTC44lwYjl7ZXoPXYLQlDmFh3q3YJdAOlkc3gjP/+Ujf0F8UsboUcIslMS4nUfwq5Sn92A+WduHMEet/cmw9O0T+Q641+OoHgeMmtmhV7NPfOmjk1AnCQkCVjZBerd7ouUkiEju5w+TMC/21nqylvPZRcLAeIGQ/qnEcNLgk5RVe3havGo/U4XXQE4ix8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:21:42 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:42 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 19/29] hw/gpio/pca9552.c: prepare pca95xx_pins_get_status()
 to accept lower pin counts
Date: Fri, 18 Dec 2026 17:18:44 +0000
Message-ID: <20261218172024.793692-20-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0160.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:347::20) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: c2af6402-596b-4798-f288-08df5d2b621f
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: KfhmHbiyuU4q3/I9NEMf82Xw4TVRXG732JmRyhwiQpIzipEJfJTiULmIXQxmxR2qaXfvmqlQo+eunjniRLIEeRwHz6x/eJY5U3NuWPy5vfuYXWQPNmLovdBMhYx3yJ50vBGIhc8BNIyj8wY9oIkqc8wh7J0WBFYwAJrUS8G++1MaYZQgedFiBEJsWH1dUdp5otmeL03I9d+g1OWlNL137pqW1MlRevcUv3vvI2lQr9rtOCCs38AFgOxCQduV6uepIwNYJCG/6bW7lmqMimHWalcGTKi7YnpTh0ytHIUSq9odI2aZXK/eQS7fVdBmUrcPbgJTg3DSqj9UFxn9bSfZNARHZ0GOP9IUmRKlY/MmJ7nuyV/h8KokVgm2rNH93h6OFgvwXXo7YCdGJsqahCwGcP4JxuI9714FWg+S3aKLCRzp82quO2tV+CQAGGmU0AKtBWZlyfLsHwu+4tqy4wB+hwbXNgjrer/cVvK3wFLcR5g2eA6s30AelclYpJc0JvSklcAmgAOGHt2psTRAho75YHYXbF2/GBJWhN98RJ1TxSIiozQW3CBmqWyiuv9rynPhWIGAyY4WqRTxMmWWa9dMjiXrvH8mxrwMzKWpQ9wQk5dbWtcUOkF3XGERJYXQiwQGPgjEzPGh60Gf/CQdRXr5huk8KSO1z67a85RlxOUpssudO63riXs/q6BPJfqO/XT6MkJNVGFHszcpkjKnWMst2KLlT5f9slb9X4jwb7NSPgg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vdThaH9n923+B7Oxan7tFHqFgG6yOuoW5udmwGwwlLb3DXT4Jz6ULpNeGzgT?=
 =?us-ascii?Q?7n2gjppbr/5Jo9eT5ncQbAJFnznJKqJnhmRpiujZegx0APc3JMgKGDm/7MDU?=
 =?us-ascii?Q?Xiq/4PZ+aaCNGIxfFgVvnnvBjRcJQJnKam6D7jyV0sNRuen78L+q1bYioZJr?=
 =?us-ascii?Q?D8nBU24UJUCk4mIwEYDJP4t+u1nzsMyInCyd0+++R8StULQaobr6yYmGWNHh?=
 =?us-ascii?Q?FkZ+6KPOnxmRFOqxOm4crxWIEg86WXa6I5j4X6SFtyMBqcKrQ2n1GC0UXrou?=
 =?us-ascii?Q?aBpkVic4iDOAvASHAng/RBjmRX9f3MjjYvEZ/gkZIk4G+7tAU0LukCSBFsvf?=
 =?us-ascii?Q?di/+5CwCgtTtQsJh5bT0925nh5+8d6NXTg+wDxAvC5MyQ72C+aho9NlHaqnb?=
 =?us-ascii?Q?/M3W5j89KqjWU9+lMrisesLDfL9c/zS3rtBEMxDvRJhGGrLJuSi8sS56XUda?=
 =?us-ascii?Q?ow0xUaAYjXoCzY5SxvE3NVP8+8bMopDRWPYxYvGElheHIA1okQtLD5NPvg9i?=
 =?us-ascii?Q?J3zFVNX4xi/REZ38w2xobuuW+G+hJ26w/lkDvEnJ2XxMxta8hJkiVBqZNTXL?=
 =?us-ascii?Q?Db/7XRJ86MXbnP+O7zw2cMUw00zqkg5QIfIuLSSlBya+nF0we+4369qw68F1?=
 =?us-ascii?Q?Zlj/hdB8DZDN6IKfq/RkxK+Tun+3krDRy/Cth8EgstIODK5+cnjkcleY8FiM?=
 =?us-ascii?Q?DJ1Rui6I+aNAdvJdMkbd/Mfo6+YZt2T/oPMe2Tz07r1vsN32oVrmqGm2j5RQ?=
 =?us-ascii?Q?vGnMeujjly/teLQ21AMfTLcWJYCQqP+MR0s/g3Yh+zwe3t2aUR9lnznu2DK9?=
 =?us-ascii?Q?21B7sGR+BYIIeH7Ea0M00cQ1xUG37f+bRL21hXQUud8Rg4y2d1xwAy9mQQvY?=
 =?us-ascii?Q?ZY5A/+NknNlaFHygUMKJfA5iJ8JH1Vq+yijV+eAfadkLI3RCNnYbf28U6aVK?=
 =?us-ascii?Q?vxd4Jd++5E00XmKIkhua2mqqI4id11cGYDbLhK2tv9mglMQs0riXH3+M3gZr?=
 =?us-ascii?Q?Q/m2N8WSxZcMEEbhM98J23G+xNgnkAdnRSc2ZjEdz+KgBhFrP35e5iUHGk7Z?=
 =?us-ascii?Q?dBY5IZfr2MZddsI2Dl50N8AmhkjrKl/JDik4b9ZfIJAHcFjepfiBsUcN5Lys?=
 =?us-ascii?Q?aJYrHKNGVs7PfM2W3hY3rKlK0VYknhNPK2SP/W3sqwxu7Uz9eC+abxLcC9mu?=
 =?us-ascii?Q?5mDFew1A2L8AKVoWvf+MTu+h9Rjg+HDkiFVu9TIXoIE4Efr9pSMsyhdahy09?=
 =?us-ascii?Q?aZNk3e7bJJNU646PfpQMThjVUT3dG4XWtMncDH2y/vsGWnW54b/h7gS+viE1?=
 =?us-ascii?Q?2eOP3A1AonL4y0Xtn35CdG1NtP4+Rl6iDHlATU+F+L30vtBiYx2zR0a+Hv0w?=
 =?us-ascii?Q?eAVMh7Ln9CqMWJHScAoZmnen0O6jNeCJST+i9MRBziYtw3BanPUGpY33xFhF?=
 =?us-ascii?Q?A5SJvFY/DvNEAIJM7HGl0f6cigXxNc0H91SHJz5fIPVpYcBB7+gO+CsM3yjA?=
 =?us-ascii?Q?dyES0S2NfV2lLsS5MdapliOZVfGssaCOrtFk6sWM6jpDCxil6mq7QzdXWq5M?=
 =?us-ascii?Q?vUqL9vBz6mzbHST46RTeSXs1Bk4jhi7t/wnHgrdZmdQL9AFUH/Iv9lHvy1T0?=
 =?us-ascii?Q?c+R4V+6Awk6ojLaV3cYk6/+DZR5BP6s0dYQ43B2JNMBUYq99BAZ/DwsbyaTG?=
 =?us-ascii?Q?CW1VKTWcUSXkWHPw87ooH/7lln1j1ppjvuuy3NvdMVFhtAol95IvadagBzdO?=
 =?us-ascii?Q?MMHGo0a/P1Ao+CsYuM82kj+JqVRoM8g=3D?=
X-Exchange-RoutingPolicyChecked: AwwAtfrp15tZIkT8V8TlleeqsNurjWbdqoTvZrXuf0Lm9Mn+dLfNfdRjP7OgppZpXJwicHQgka866mzAjnYYUU6ZUXdRrPNWtb1f4iGHeyCck5qc8Veo8PRPsCNZ0Qm1cpzSYKuPASd9iD1gCWILO9jUvscgkpj1n4105ax/fipxVg/v2g2lRXCaUhzzi1ZZUyM0FPHdliS1us7m9SsNw+OF3HqqnzTDvZq3xtBJeRFkKTeP414xdIqjc+U9rRt7PI1bCC8j3wtKZxt1BoaCHVOOSJNVx2weScUz+RzSzvcvJD9t279o1EdBNwLceF4IGhXCUnu4NwS/361OsrIqtg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2af6402-596b-4798-f288-08df5d2b621f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:42.1957 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4XzVQnME8OmnYDwZIq9s1WLFvJvEVXF65UUq2AYR3qcGm/rjG6wP/b/bzO+twxi2SGzLsEM75m2sKhpgTFTSbThbM3PkAwrU7fwZnvmCoRE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/PjebE/HvEvl
 xp/hW/fH2SYps3dx+Fuv1rVt2i6YnPuemiRUlY4fxRRYXUQepwC/Z3LEU9IVYZhP7wnO0R4pT7n
 ffpE6cfSnDg+XODVadOKmKknayysbwpoehiDsw5ukJEvVnvw301cQl7WAXNNPD10K+ROPQL2+mC
 pKUNcydWHPi3cjv4jSaSF44XoQKxlw7x7excFQQiMqga1imGCdSGegQoX3UGwPEHqUoAIB6NLKt
 9n17riICRKmXtxBR1JX/vkFnEDPiRUJvRLstyHkqMh2dWjyycKjYynlnh6Gx9U36dlRBZcFGtQW
 u/05VIw3aUOEngv5bfPJ7HkKUANOl3j8szUnkeZl0kd3blYe4ehd8BJ0UV9LsUjua8vAxpeG17R
 xQli3YjZ+iKsk09Gv7sYfkZoqCZ136QCe7BYj8jdq26CMKblAYRMmb8QjoEKrnURbFwGRhbjkVm
 I3AouC8izrGOkR7LBbQ==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b256ba9 cx=c_pps
 a=qlJ2pVgRLkKXdQ82XtY8Hg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=Ivn7krPO90RGZorobO8A:9
X-Proofpoint-GUID: NbyP9bM7QmLPcUKZyjJVqotou-kJ1fEo
X-Proofpoint-ORIG-GUID: NbyP9bM7QmLPcUKZyjJVqotou-kJ1fEo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX2RDOkGVgx6ST
 dttGwc8vaaLZ0+BXX01Vu0CgoQcph1OZxoH+dhGPRgCLpB0AU8g3tARPsV4InTsecIti5ZTLsO4
 LHmqoLhmBec6Dh90zCFUl6/N+kZvXmM=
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

The function is currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future. Introduce the supporting function
pca95xx_get_regs_offset() for use here and soon in other places.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 include/hw/gpio/pca9552_regs.h |  7 +++++++
 hw/gpio/pca9552.c              | 17 ++++++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
index 5a6bb03396..01636937ab 100644
--- a/include/hw/gpio/pca9552_regs.h
+++ b/include/hw/gpio/pca9552_regs.h
@@ -9,6 +9,13 @@
 #ifndef PCA9552_REGS_H
 #define PCA9552_REGS_H
 
+typedef enum {
+    PCA95XX_INPUT0 = 0,
+    PCA95XX_OUTPUT0 = 1,
+    PCA95XX_POLARITY0 = 2,
+    PCA95XX_CONFIG0 = 3,
+} PCA95XXReg;
+
 /*
  * Bits [0:3] are used to address a specific register.
  */
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index e60eaa25a1..7ff704e925 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -83,10 +83,25 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
     return extract32(s->regs[reg], shift, 2);
 }
 
+/* Return the offset of PCA95XXReg in regs */
+static uint8_t pca95xx_get_regs_offset(PCA95xxState *s, PCA95XXReg reg)
+{
+    return reg * s->regs_stride;
+}
+
 /* Return INPUT status (bit #N belongs to GPIO #N) */
 static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
 {
-    return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
+    uint16_t val = 0;
+    int i;
+
+    for (i = s->regs_stride - 1; i >= 0; i--) {
+        uint8_t reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + i;
+        val <<= 8;
+        val |= s->regs[reg];
+    }
+
+    return val;
 }
 
 static void pca95xx_display_pins_status(PCA95xxState *s,
-- 
2.43.0


