Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DB7606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=OG5VpjbG;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=x1frwYtb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJG-0002kG-R1; Tue, 08 Dec 2026 10:40:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIo-0002EB-6R; Tue, 08 Dec 2026 10:40:29 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIf-0003aE-TG; Tue, 08 Dec 2026 10:40:21 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv7x540495; Tue, 8 Dec 2026 07:40:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RjtVQRwa7NmkHtv9XoENdbyZzScfrcGveLnC7LOWI
 j8=; b=OG5VpjbGWJTfO+1Tue00xBEL9LK2QZRwdWogWdHB5Ow13LoJTbHE+kbdN
 i+UPeo0suQ5Xa0QLPR5+vM1kaXQy4ugsEExg6jdzHGO+5xcHw8+wg50O5kJgc8Qo
 +UcE3EYxY7oA+9UDTHF7gl/LkUoBEIQHc2OHK85rHeCVRAWgRuCPk9edXlInCojX
 tnir7VAp3DmvAzacqjePOJnXhWfrNk0TRbPx4cWd1HW+Uez8IN/HHIndGlTLUQQa
 O6RZGELbKBkkMicrSj0uuN3WV7ajgE2u3KNfgGOVWnxovuXld7ETgR1j+Wg/fyLq
 GSi5VHyYLykRnnQ+azrRYwhBgN9FA==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-5
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NFvFQaAaoo+0ds/2T4KV+c/e+Gpnc3mQSq/dDI5KHZ2XSv11caqVk6hXwwrAs7C8gQbMFaZk20I5U1DEoL6RNR7pUQd3wfFB44+z+lGLZ+JYhTCScF2hUF+k3qLTBIR78ldI1f7TfzWeKT2w0d10eNoZWtauzyZHYdmsntHrOvIIjP2m0IJkyhhOhXDaqjO37fb/Sl1BCEpNtzR7XSJ06ndYgJhYwq1pIBKjl3GN86KNaetgG2Km6z7bTj7TW+q/Rq8Lf1Yh1dIiwIU9M/rqFBbnixOUrwSj9IXyUFACWRHHrPHHfFcbaZm/YtQeOO45hshuYI2M0lG4ko9qj0E+gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RjtVQRwa7NmkHtv9XoENdbyZzScfrcGveLnC7LOWIj8=;
 b=qWfGTAUS9nGHprm/9LVccvPUPDlcAQbr/HqBUHcx9q0WvPHbBF6W95lPaeimZDxfRo/yLOiFYufTC+5QezSZeVDLHBsyhTeGGjRRzBKvcY72Lbvcjo2FI19xBg4jnnf2gDalHJPz/E3w9x5UqeX+Zeh7lEbyhHWcU4Vnqhnzig1jwRhIiSJXfBOx9ihkoX9IEx1Dmwv7sW/8L12PqRcS5/sM1wS6uj9qUIXWYQJHoReXMu8wlrQLJH5BBTakbX5xeLshdhhCchmVmm1hWJM+fSkfhUUxgGwgzTbafF11o3HFean2vMFtGZYKgwZdSIPMwO+9Xoa8WT8XHfWpu1TgGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RjtVQRwa7NmkHtv9XoENdbyZzScfrcGveLnC7LOWIj8=;
 b=x1frwYtbyio0B5XCEXCnR1si69KmkwIxhC+2CIw2eOd4LBZvf4bpZJegvFerv9si1NdnPXqWtouiQ1PnvGOcQgQCrJ7ey1Aw8RX2bbhUxv8QCM/qscFKpjD8KS7o9jJ5fYDG0qrUfDOdwqJ+C0ils1kRv2js0hJdtbIxD4FBrws3IyJV09XEMO9clvmu+2oLnvFTXGTgzeKPxSKfQMS4Answf5HRmN15nFTHx7LP5mm2enxpodLwOO4HQ8Kdw2qODnVy28fFWYGxD5sunPzwTffP5zzuVS8afZ7wsCHlVq5ymduTQxE3WixAYX+rV/Yy6FUmN4/wy26HPMTmlxJQRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:09 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:09 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
Date: Tue,  8 Dec 2026 15:39:34 +0000
Message-ID: <20261208153936.1773531-20-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a3fd9bd-bf61-4247-b864-08df55418a29
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|260925022911599003|261021123027099003|260925021911599003|56012099006|260925021311599003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261022075727099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: vthcHLUOUSd3akK7w3Koui3GNYPiXDbUBRezA/ReNoEVMTFFqBBOJ3AkdxXO9Ayw4cXOP3NCiYryV3vh3UMyqNc0nX+wONXYHgzxBdoKgcUh7JYKrRFKDN6qR5c1KCj6itlw1Qc42LPRDKuHrExW9qbMmEChkSf5NaoElcn/7/b+vc0pHh1l7WEgmSghqnelkroHWqZmRWl0APCWIlPaOk0J6A5ILHle505i740Q9VRXr6HuXT2pc2f/vNlRfHWUA/IxNhwcxooygSHxhUGy1+3GIIYgUDqMjxXg+XIw7zgOYLNZ5Bd7UkEmIGQlunGeAxR4j3LHw1xWFt29TPgzHT1CgWjMUrI4wdHRWLUlm+T4KTwd4Kt48izExYddzTeCKN/yzgfgrUloJYYqpoJUg3doU4jjn88iCUR+a+H/9yDi0gLBCZBHLIeVyZH+6/rpLaofpVVn+++s2B3xQmED2DD5Aj+73+jAVcflYoav2P5x5TwVGptNjhaodUHu4wqQh/rfDcy62jx6nqddrdSVIH00SdTQ9I2gPGDkXiyOpo/jUya4rd1TMIjU6wBNaq5P6BrX2sWv+HFqUAv22YIhgEuFf5hbmXL6SJAD6KZ5siOgmKRHlUuN9jX8IyHj+KU00Dm7Bcz+AFXTR1vP67+/MQqXoPI8KlnCRS/DTAu76Qo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(260925022911599003)(261021123027099003)(260925021911599003)(56012099006)(260925021311599003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022075727099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?k4gcSk9i2DzsE0Bcu1Lg7nqIs+lOxxrRngBiMNrSXiPwJKCdUX6Ou3HhxMt2?=
 =?us-ascii?Q?SbUdnaXNqGd239L6R5ohwTSodIDOLspkHGm4LpIMuW5n71CXTW6yFdBb/s6M?=
 =?us-ascii?Q?nUeg9BlCpsXNIkJSoWlWZMnoPiidJWEWRh3LYlnuNazIr8vtB2lF1BuYAAg3?=
 =?us-ascii?Q?bxMBgrlkdr0C0ApEyRMsgKn4Lqu3TsX9ck+2IPYlBxkwPdHG3vh9Q23BaWnC?=
 =?us-ascii?Q?25jhFm4CMNJQeVdlzTfIXwG+zMpCY8QrWvaeb1JpmrciuDMi9vAPYYJe62QJ?=
 =?us-ascii?Q?Q2lOOP8eMV56C+5uWoQ11P8mEc/ICshPWUD7yoTwRHBvoFYzhix8CQkEDR/a?=
 =?us-ascii?Q?zeic9OKRzqM6OfMpG7ImsZKMx6VmZhx4xXLw8w5a80qaaQBevrNeRdIbJZP8?=
 =?us-ascii?Q?qFCoA3K72p1mbX8KGqpznkign182mWTbEYdZ7/EWvJUuiewvKHjshqE2Q+VK?=
 =?us-ascii?Q?0uc75iiOEmq+BVu16MGeHnWwGYLheNSWcEsbIJXUF8NMAErl39k6OXZC6yIL?=
 =?us-ascii?Q?8FiqAVsYK9umW332hxwQAbKexS3KCe+8qjiyyNNESMU1ztONW8cdBuRY0XSg?=
 =?us-ascii?Q?e/zFAL7v9mVlK+gaSRuVBOIDXBlbRxed0ORpbiAYQJAbv7zmGagfOOepQwgu?=
 =?us-ascii?Q?fQaLPOeDGEmQq6WWn/GsSUws2YuRBAuFNPjbRVfmTEeDj9U/WujxWwYKlQuP?=
 =?us-ascii?Q?CSIagDRfIjGEr8uOqWtZnluq8F/1Y2UkROYUDZkAoSaP0zkLebOSioLx+jfy?=
 =?us-ascii?Q?RjSvr+FyPeQQYv9cMHfFkWA/SaQBmK3yOQ8PeddJrC4vujYu/hsYTN1A+oNK?=
 =?us-ascii?Q?lV+CoCqkkN0h9DUOMirPODwqEHImD9DELJit17vDURtL7MOAwt9BtxN4C/wW?=
 =?us-ascii?Q?AFOiVzJvTBQukhXayvGR35OD9uzodnXmvbi8LF0JPI71m0Q4UmD6h66rgrEs?=
 =?us-ascii?Q?mZjq9faZM5g040vJAlmvVjGGnzbp3cQqqsbDzB18VoTEY6z5Abt+nzc1YAMT?=
 =?us-ascii?Q?ITXn1MMnFqgO+mKT9PbEilgdDcT6yq7CcApWBy/JcF2/K7ZTR8L1x/q5wbW4?=
 =?us-ascii?Q?gv8V5HUE+KjXH16e2wnkU4m1guXImWKMYBW2lGc26lsDDsl5OIiHFdMWBq2C?=
 =?us-ascii?Q?CU1n8sRJCPG4pqKL4bPmMcCTJ/2oq5zO3vPUxZChFo7K6TLXScWuKTUEntO7?=
 =?us-ascii?Q?U4L6Nqc3Dd5GYjXcN5IT4SDKPfqcDAjplhgZR+VGl9KFvIkR9/Mv7YU/ZSD/?=
 =?us-ascii?Q?X88hYaxR2Di2Pq1VFv9ccOraWfCL1Tf0hRTll1Ulm+cQyI9+N5GpkLJFkp8F?=
 =?us-ascii?Q?7PWJfl32YNn+Y45+t+BZ9UqhwZVBkOvy/c6PauE/PE1HtnbjHUSVb9rNfrLY?=
 =?us-ascii?Q?CMMZBsSTki0jqK5GRd/w3GiYh4EaNnuEUUb5MrDrc7jX6mpGVIAUBXMaBFe5?=
 =?us-ascii?Q?Y1kl6t4J0dAE6pf1t+Wdwrm7xVs9S2BYn85/SE3qr42buq2ypBJyl+xfexQQ?=
 =?us-ascii?Q?wJAueBWXVIC2b70TfyAH22xzyoVLXTz2NUtxD99dH+ZhVyocBZ+tQZ72Wc3q?=
 =?us-ascii?Q?v79mPzvLXzMMvpWW4mvWk3tuxzDiRl99xMj1WEhRBX//lYfJezWyLF/1Dnfn?=
 =?us-ascii?Q?Pi//R3mwe5SqFZZO1dujAsIAQ4C9mZZZmNTcnEiphJYk2m9E6Ajqx6TPzZKX?=
 =?us-ascii?Q?3rS6XJ8DhKboHjTEqr4hRcM2hD3Rh62EoUcYxeBsGTeMLxtZ3Ru6gHv2QXve?=
 =?us-ascii?Q?mxXaAf4KN3x1w1lffyDsGNBR8zPn/Zc=3D?=
X-Exchange-RoutingPolicyChecked: BhW+USaPqmaY500CsIoGZfggAewxgD1GA7DwecZ/hL1cf71poA2nUI5DupPGmhWLKATiWuL4TDIILbl3zIpCJBq/oy7xVNbZn+SlCE0VE7xCvIhmaFSMrpM7BFoGxNB/e5N/Tgv7ooVc3SY4Nr2z0M4Cf56ipe3psfeeHSQGC9ceCEBaj32SjI9el/JPOi/kBPmm1eQWDUojWlA+skHOUWBHDHvqSUG0FViQ0gIt5/+CRi49zp4O8n901V2d1cuXnpWOnslo5DI209g6goGafQAL0P+XC9JEbqcssYlKKBjmfGoGOS1SgqGAvcs8XOvwtDoj+VNLe3DevfTI+/RpoQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a3fd9bd-bf61-4247-b864-08df55418a29
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:09.2701 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dev2UTdzSTjmCxqUG//dv3iE3GpzeN7mek950RJijV8FvkmidOuHATxLF3dIp5DPji8XrdN+vFEDy7FaF5DzAYkoduAPPAt840zGZVs8NA4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX/A5gBOGPA+se
 S2/VlGw48bEklQZaLAWpgeORZyEO2lUPd9ClDdtmKCrm2vBjt1VSM+mZMhDXd3kKEcywWl9d6Bn
 P3tRb5cIyJAClBAX4P3htnwyALpN25k=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824dd cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=pZI_S8fJh64DT5_pdnAA:9
X-Proofpoint-GUID: k9qFOGPZffZdqjnAYxKUFMvx_S1T9KeH
X-Proofpoint-ORIG-GUID: k9qFOGPZffZdqjnAYxKUFMvx_S1T9KeH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX+aixHxDyaglK
 EOlaXxJt9uBPjJDTcH+FKLAN2gF15K66btnCv59UY+5g0cxxXpM62I/86KsPyo+jfDFj+/pr/c4
 dS4N+us/+9J6xLD6BhuxysOcN9WN/JRQK/ZCzBx3BAt4JE6OrEx+n3ziCGuIjroikLqIykM6Ud4
 xkZFXIc9ZzlSfNaKrXEjd9b9Zq92UcKOliUQ7pAfUpZZ4ykzYIcs+USg572ZBA80T+K5f4Yo1yC
 CAbePOrfLrIUt8wrmZxm1jTLWDIVE8l9HJF53u6LPT8g3DwOKh94IXdhjU0GhIlok+mP+GiZ5nw
 xmL8ypLXaHzFq3WQhUH40CZah6/rLXbv8YvHaKGm3OOogH3pxHD5RrLaMeWvoPJrhdkvUOBuNlC
 TxtF2D6Td15OrAOASWxEddHpNPgxhXSdMbFwsiS6jD5zpb1/a24DsRh6e8J/hcEc7xeh2RbKafo
 TygwPgunOOzOi32qPzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

Introduce the 'query-cpu-props-info' QMP command. For each CPU model
property, it reports the type (boolean or number) and the set of values
supported under the active accelerator, host and machine state.

This helps the management stack to discover which values are supported
for a given CPU property. This is especially important for non-boolean
properties, where knowing that the host has value 'x' does not
inherently reveal the full range of valid values supported on the host.
For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
(VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
for a guest. Note that the returned values are per-property only, not
every valid combinations of the property values are supported. For
example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
valid combination, and on Arm, something like SVE=off and some SVE
related ZFR0 fields being non-zero is not valid.

For numerical properties, the supported values are expressed as a list
of inclusive {min, max} ranges. For boolean properties, they are
represented as a list of true/false values.

The command and its return types (CpuPropertyType, CpuPropertyInfo and
friends) are defined in qapi/machine.json rather than an Arm-specific
schema, since the concept applies to other targets (e.g. x86, RISC-V)
too. Targets that do not implement it return an error.
(The following commit implements the command for Arm KVM.)

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
----------------
Changes from v4 -> v5:
- Added machine state as a constraint.
- Clarified what we get and what we don't get from this command.
---
 qapi/machine.json          | 86 ++++++++++++++++++++++++++++++++++++++
 stubs/meson.build          |  1 +
 stubs/qmp-cpu-props-info.c | 12 ++++++
 tests/qtest/qmp-cmd-test.c |  1 +
 4 files changed, 100 insertions(+)
 create mode 100644 stubs/qmp-cpu-props-info.c

diff --git a/qapi/machine.json b/qapi/machine.json
index 18d9dce849..de2955b156 100644
--- a/qapi/machine.json
+++ b/qapi/machine.json
@@ -2345,3 +2345,89 @@
 # Since: 1.2
 ##
 { 'command': 'query-cpu-definitions', 'returns': ['CpuDefinitionInfo'] }
+
+##
+# @CpuPropertyType:
+#
+# The type of a CPU model property.
+#
+# @boolean: the property is of type boolean.
+#
+# @number: the property is of type unsigned integer.
+#
+# Since: 12.0
+##
+{ 'enum': 'CpuPropertyType',
+  'data': [ 'boolean', 'number' ] }
+
+##
+# @CpuPropertyValueRange:
+#
+# An inclusive range of numeric values supported for the property.
+#
+# @min: the lowest supported value.
+#
+# @max: the highest supported value.
+#
+# Since: 12.0
+##
+{ 'struct': 'CpuPropertyValueRange',
+  'data': { 'min': 'uint64', 'max': 'uint64' } }
+
+##
+# @CpuPropertyInfoBoolean:
+#
+# @supported-values: list of boolean values supported for the
+#     property.
+#
+# Since: 12.0
+##
+{ 'struct': 'CpuPropertyInfoBoolean',
+  'data': { 'supported-values': ['bool'] } }
+
+##
+# @CpuPropertyInfoNumber:
+#
+# @supported-values: list of numeric value ranges supported
+#     for the property.
+#
+# Since: 12.0
+##
+{ 'struct': 'CpuPropertyInfoNumber',
+  'data': { 'supported-values': ['CpuPropertyValueRange'] } }
+
+##
+# @CpuPropertyInfo:
+#
+# Information about a single CPU model property, including the values
+# the current host, accelerator and machine state supports for it.
+#
+# @name: the name of the property.
+#
+# @type: the type of the property, which selects the layout of
+#     @supported-values.
+#
+# Since: 12.0
+##
+{ 'union': 'CpuPropertyInfo',
+  'base': { 'name': 'str',
+            'type': 'CpuPropertyType' },
+  'discriminator': 'type',
+  'data': { 'boolean': 'CpuPropertyInfoBoolean',
+            'number': 'CpuPropertyInfoNumber' } }
+
+##
+# @query-cpu-props-info:
+#
+# Return information about the CPU model properties.  For each
+# property it reports the values supported under the active
+# accelerator, host and machine state.
+#
+# The supported values are relative to current CPU and machine state,
+# changing CPU options or machine options will affect the supported
+# values.
+#
+# Since: 12.0
+##
+{ 'command': 'query-cpu-props-info',
+  'returns': ['CpuPropertyInfo'] }
diff --git a/stubs/meson.build b/stubs/meson.build
index 744fb759a2..10c373c44d 100644
--- a/stubs/meson.build
+++ b/stubs/meson.build
@@ -90,6 +90,7 @@ if have_system
   stub_ss.add(files('qmp-cpu-mips.c'))
   stub_ss.add(files('qmp-cpu-ppc.c'))
   stub_ss.add(files('qmp-cpu-riscv.c'))
+  stub_ss.add(files('qmp-cpu-props-info.c'))
   stub_ss.add(files('qmp-cpu-s390x.c'))
   stub_ss.add(files('qmp-cpu-s390x-kvm.c'))
   if have_hmp
diff --git a/stubs/qmp-cpu-props-info.c b/stubs/qmp-cpu-props-info.c
new file mode 100644
index 0000000000..36b0530b98
--- /dev/null
+++ b/stubs/qmp-cpu-props-info.c
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qapi/qapi-commands-machine.h"
+
+CpuPropertyInfoList *
+qmp_query_cpu_props_info(Error **errp)
+{
+    error_setg(errp, "query-cpu-props-info not supported on this target");
+    return NULL;
+}
diff --git a/tests/qtest/qmp-cmd-test.c b/tests/qtest/qmp-cmd-test.c
index 5138582bb3..3fdb5e4080 100644
--- a/tests/qtest/qmp-cmd-test.c
+++ b/tests/qtest/qmp-cmd-test.c
@@ -101,6 +101,7 @@ static bool query_is_ignored(const char *cmd)
         "add-fd",
         /* Success depends on target arch: */
         "query-cpu-definitions",  /* arm, i386, ppc, s390x */
+        "query-cpu-props-info", /* arm + kvm */
         "query-gic-capabilities", /* arm */
         "query-s390x-cpu-polarization", /* s390x */
         /* Success depends on target-specific build configuration: */
-- 
2.50.1 (Apple Git-155)


