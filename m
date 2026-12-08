Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FA0606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=sNIsUPnh;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Cx2Dx3Km
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfH-0008P2-MC; Tue, 08 Dec 2026 12:07:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayba-00069x-ND; Tue, 08 Dec 2026 12:03:55 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybY-0005IZ-5h; Tue, 08 Dec 2026 12:03:54 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkpxY1662181; Tue, 8 Dec 2026 09:03:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=CFjyWp7EQRWrQAWL1S1Ism+w+q2FpR7LlEdxFfa8Z
 F4=; b=sNIsUPnhiYwtYu7pD0qXlMUMVouROZUVnvCfWYHKXcQ0R/H+/MV/HZUtK
 C9YC4sar/0mcIAmJtfs/6nf26V+dQwY4rOxl3u8Cg2DTL/eFuzcFrZXvZbybCJL5
 FLEy5dSGgfyxyxn8nYPBG97nlB7BhYp8cNzDEp1tJWR5Nnhik/rnktdfA08dcQZh
 UnQiwd2DJPGSuUBQ0sGlXR/bhiyeT0PEgZuYDnBuYgrbN2fqmPRuh5Et52ciNkwx
 NQiJDywj2HCGwFJAZBj4whQRpGscZnlxhVR7spDdbdjGAw6IFe+XrvGcvW3VOsL2
 aKSnDIV4el0LMd6KU6dPqLhAFd0vQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023131.outbound.protection.outlook.com
 [40.107.201.131])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4je0v0k8b0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HqYw/3ODYRn9Q7VPCYQZtxweceotZx5tma/UAWMibo2XMsgClWTowt/qHWJcr3Y86okePCUS/ROyOl5n5reil7+27XwCXKZx3Zr5oFPqwqnTWQ2npAunUhQ3t0MuYWJJaZeP6z9jnCNTWVkzLyniLdEDv3jImN1cq3dGH44JMOit0vpPt7PoFnBV3FoJ376YRFtDMna0Fb8c0bwO4AZS+J62HpE0NxoGj0288GixCbmQWYVOVqYOhhpTwUb6ite+UtEHvMMeYxXsSUFC9fk3Tw6WvHlD3QePMWKeI/1uqBdKuyB63W9k4bk45xsJXNYqCPpwIkfNMkL2+eno1su8WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CFjyWp7EQRWrQAWL1S1Ism+w+q2FpR7LlEdxFfa8ZF4=;
 b=CpimLdXQgaTvAhqbo+db/AjXHTbuWBsZKtOHG2c1j5lMqQzagkzav8hcdSntnx/CGrCxZxM17v8jtqfzb+YFwkwvJQ/MAQQBlwN+3+JyUIUG0n0LwlbWBY5Rt/TmQQT4jFSZsJqd9uBAjq2XXaTj4LcmkHKBe6DIl2zIyc5Mnr71w8R8XTKXU26gjlWhNlp+c98bC+49Yt0+3ns5kb+u9j/GrWzzn8/57WRoymqdLnUFVddS5pFksBZkDc6rXFWx+jTGUqQQcCnTmZuAcotK1oeMEOt8iPyXcjDRSWaXU3XIopBg8FjwtohNyZ6onFa42yot2WkEwP81DnUfZc+avg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CFjyWp7EQRWrQAWL1S1Ism+w+q2FpR7LlEdxFfa8ZF4=;
 b=Cx2Dx3KmnDi+GsX5hMZltetYyDIj1KTQaNPyaZpQYsXzKRxHcil+25dBShIzmECxmkzAT4U36aOYnVP/sxMywI8mo9P/Q+8RQ6F1B4ffkVhIutGwA9MhcQcoVDFfPbKAjQi7xamcECTGWFSGYEdkth3a+A+DaE7hOKAz9sJixcla4QK45oKdG4GRGYfqCRlbKy0q3cCzjq0G7+gwC+lhRQ49DQQUwQoZOEDh5Y7E1o+cqu0d15u3j2jQasDmERgutzj5KxbTlIRZzAER1iriOQzo0Lm4mh0BmuJUGlB47yIdRFjTbN3PvMaoUoYvI7fBBGEGULdtmI3VhL4Fp4u+jA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:29 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:29 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 01/27] hw/gpio/pca9552.c: rename PCA955xClass to PCA95xxClass
Date: Tue,  8 Dec 2026 16:59:58 +0000
Message-ID: <20261208170322.2021845-2-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0004.namprd07.prod.outlook.com
 (2603:10b6:a03:505::10) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: d71d9e14-19d7-4eeb-e557-08df554d2e60
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261021123027099003|261009223027099003|261021121427099003|41080700001;
X-Microsoft-Antispam-Message-Info: iokpeAOIU1+3OUvK5zl0H213RHlwr0qIeuK2nM9l1unik9dPYXh+L6eYToHUGwyOAfXJesYKIJWo0lirzrCeQgi9XnD0eYOiM1mROwmkoI52FOhpkpwVE4x8z65Mzj37BGfO7uICXT57JeyTJKqN2Yo5Z5cxkuq1HTKywkkE1CdCai8OZda2eGDPW5ADesZe3Z5+vTydWT4YgCZ1cgXSNpDLZpc3iSA/ThmasA0/19fQutDaaYpDJhJy83/SBoD8IDONNEf2WJK0o+SRZY6hO78kzR3dj/tccHdHm52QUhF77jtv8gS8FyEI+Bnab8Hlc13eRhE22IcHACG2yyDBkcF0l2BAI620WGH+q+40mThRm2AzQDLUZup6mfvphjf7geBKOA8lKGd4+xQr2UX8SkJhL3+5zfaIAVfJoOUMtsHt1+P0/k9RKqNDl/JWhxL6H0V4IBhF8KFFEtzj2IO7XwQhWjOJdGlVLFGFp8OqZXQN5bM48LUAKAZqU55FFmdcHLZRGH3/mTbKO2S+Ge3rcBOWve8OQ17lTqHFU3xhtr6VAe5t6bRsBglfw7KIUC3lmWPvgQ2AOL1w35zK0pmFeOBATlrQB5fej2IeAPaVGD+3x+sWa1emj3w3Vw0wOuRILVO2IFsNOl2jGd5g9oOpu4zqhwwWQOqvo2kOrJHRclwvTTwLXSzgpmS42IUnuTV3lD0BX/nEsZEMe5fziibiKtXNOAFwEb0SX9Q5sCGXPRmMTCc4xwNO2SIcRiLV6Z4o
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(261021121427099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0esYbvwrPwVlimXgd7s3IIochcTPlnoEen8U2EhEmIgIjSchX0GW6ifumru+?=
 =?us-ascii?Q?X/LlwZLjFc5XDgcEQPjSz39eCyrz6+q2ga9G3QBcGZZk1yKpQkIuHd8D82tz?=
 =?us-ascii?Q?mNir/4cRE6mFFWSR67jf0tIHQ0jYidIDaz3FlTLIeGzNMQ01whnEPqiZUeEy?=
 =?us-ascii?Q?2CgljtKCkvg2nKOscFLTwEzA8D2V5sJpOgq8UMVnOSGI+Dzicy4iOargiMq1?=
 =?us-ascii?Q?WQVT0pR9ULip18iK4XnHwNb5UuvWaazoxwdRJoO8fBDeMiVNn+fm13t/sKl2?=
 =?us-ascii?Q?XatrzyEIBEloAjJao7NZOMXeA74p/P24KV9D7nLLlKxsdOfbD40Za8FVPsvi?=
 =?us-ascii?Q?/3HxvXNJlJqW5Cn/s/5tqM6AJCBHJNv41g8SYpjfSPGkWTQwZolaqFX471Ye?=
 =?us-ascii?Q?yo4M7Fza1V5gBeNLv+9pabEgyPcMdoPde9i3Cty8SxSuHBr9PFyjXQphiIDj?=
 =?us-ascii?Q?sARjtkE4CkCcMNnfcaowjk1gP6r2d9b+CDTOhVzMKnoySdQzakR62X88brqj?=
 =?us-ascii?Q?KjZDQE/S+OhnvpoHatfwv3IPoeiAKS+68yIJagCecpRK7Hl/NMs+6oXadIje?=
 =?us-ascii?Q?A1lbo1vpFbX8WVtT0zfMWu7V8EYUQchyIY5i1LP1fQKnlik4dXsM6cc8IEOg?=
 =?us-ascii?Q?lNeqyn8/rWl++DqCyk35by2d5DfnZVlYNvA+9RPN28fUnM7LaO+Lf3oshXVF?=
 =?us-ascii?Q?68gCjay6JC+v4b5CepCAEsuSH7BFCFZKeD7Dxiz1Lrn/zpojT2tk9B1KjgFz?=
 =?us-ascii?Q?kAkmw6/ZD2BSHX7ynqjXkUFcgRvoOrwnKBef0azDav5WttI2Z4Rxv0/JFwqy?=
 =?us-ascii?Q?P4sXLsEujgL1K/gVV6ffxf39Btg3EFDMuPiEId6Q8Q7TEHUSxsNA9pcqF691?=
 =?us-ascii?Q?hDbAwwtj8YkH1JwxZIFczb956Oh015x5csklsPIqMCjF/vOKaJwyG04fS9zq?=
 =?us-ascii?Q?XeU9vDnWMFOsj6e1VuHYMYHQW3OKVOAgBsFD3RwAZr3yYIcZnizYgvt8Lc0p?=
 =?us-ascii?Q?KTgyH99/DUABFEZKcl04/+OdKd1XHsWch5p6MJ8AS0np9AgKtFgyI9jq99MC?=
 =?us-ascii?Q?a6Olg2Ixx4VBW6ThlDpwvz5v9edoWwwo4HmIlNIXFFVN28ywKhnDE0kiL61c?=
 =?us-ascii?Q?acR3JmnBLasEQa4jQBbaZU3wg/0t5Cd3XrKsf9XvBuZ2VebydGYyZXx1DEI7?=
 =?us-ascii?Q?m7W5AW49KWlFvWyRgmIcpJ6o4SI4/VPdQhzuXJSPAKd+wH2WcZs250TRM8ol?=
 =?us-ascii?Q?4ry188adAyOYvt8jEjn8Zf+Ap3Zuikj7KSq3UYwwi82TkGFvQpI/WEy5qBcx?=
 =?us-ascii?Q?VcFpIuyjkxYDLZc7qmNd444/SymDZORZ+PIs4wp4ZqKHSjKSN0j09Xn/2gU3?=
 =?us-ascii?Q?g5b6SVy1/qSKiT/fkH+i4Jkn+om6x7/dYI0OhLCGMf0LMsWNDjxvIHFy2Dz+?=
 =?us-ascii?Q?LUT32GpYx2A595hhmNcH2/FN5pmY4ec4Qj7XbhBvPLoyETSBrv/7VM/mwOTb?=
 =?us-ascii?Q?4dt6KVHsFnkA8OS3rMXdxXaM3CyxPPyEVtE/O9OUSYBnQNbCZg4Qg4plNs1X?=
 =?us-ascii?Q?AiboY6Uyd9KFkuRT4dQQVcwQtUq3JRYvNvNurmRyO11VgcMxNdZ985CtTPHd?=
 =?us-ascii?Q?VDw8kHNxV0qo2oi+P5tYq60AhYHCSHaY29D5Yp/MSGbn13myr+Ccx2hBq0Yn?=
 =?us-ascii?Q?mwZczIirTkCiNzK5q6pXruNTrJ6SBlMY+rwSpc8i2qGenEsG/j7vjgF/433v?=
 =?us-ascii?Q?6+JmHk/zpnHCS4buIDw2xlnjdux7MqY=3D?=
X-Exchange-RoutingPolicyChecked: oUY8+z5QAGs6U2lUAuFNTpafQPHm4HCC98i3JWlfZvuqSVJ7iGTu3J5737fRQmeHgeJQG6yuMlxYfu9A+DlP0jWw1XFRNQD7D9HIE5OQlIZQKv/DjRvHHD8HOknDv+crhzap3UHgACX/6Ui2Mm62tod/GE3+gyI185FOQVs/1JIUu6V4SxGF5akhCJLHZHlLqZ73VhR33a5yz04WESW8KOryiv44EQZTSN6VkTgYjwQlTgEAUmRZdaO8lyC6JzHMcyqVbaiexmeahGwfUhiatHKMbKCdjoJtvZJlagzICcAZO00Rm6If5mc00nC8ad6ibRVy3u/LFMSUQgFJmifQ2Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d71d9e14-19d7-4eeb-e557-08df554d2e60
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:29.2116 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7/uIgWj5UIR5MYQFnGboYL7WfA1ItlY8RgDEEy5yo9/dOn3h9UDc3nQTjZqTuHLhpsy6wfWG06RMdpiLjANpuJDUtHGWpHsaAY7n11iqsk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXwxBLM3iVzp/g
 Yx0v/cejGhBQwzoHrIaVAzK6i5gI5AwbCsniaZyfy9YPm3hrKZlGAAdBflJt2FQUVeIew56qPdU
 EzguD+bGknyiucrq/ejWzFaRh+Y7F0w=
X-Proofpoint-ORIG-GUID: W8yr4-2CPTYQFd9kwQ4n-N5cJDEg6Hvn
X-Authority-Analysis: v=2.4 cv=BJ8mP1QG c=1 sm=1 tr=0 ts=6b183863 cx=c_pps
 a=YiOwH4ClqGLeqjbxKXDYtA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=QczeebyPFq4LWPfDtqoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXwzqouzIdNCeY
 dUIChREhsD7ln32sxp82RbAuunHgRoqoXV9zocZMRqWggiWII7zjkMHwxKIjIzuQQtbz8hqosr8
 VaNhdwwK+BDZJfJisgdbNVZhkfhD1LRVRXC3fh9327KYzKAwLD79WGkBBqo/tFygCrUBo6LVhmg
 sLKEM7o0teyvOlQ1lljC7GiaZVVg3TO6b/4dz67EW6plUfmrvk8hF9ns2TrdnzCR2/hqUF0o23L
 XJQdKYO2eQprxgrSXqJbby6CB3bZRxkna7bhP2uyUAU3vYy7f5EVTto8Ijm2MGk9qfssvWUDVyS
 kI3VdiH+54iBfgpcw9YkHQIW4eCnYfAAjPwds+kR/x6EA0pe8wWL0dZbYASXKPRyL3zKmdaeTvF
 OY4BS1NfJBmj1jgl67y8Jr5QAIuMAmHN+v5o73V8SoAunEgMA58/H8U76meuxZnUAUA7iCU6Urc
 w+XUcLStayZO/FGfxgQ==
X-Proofpoint-GUID: W8yr4-2CPTYQFd9kwQ4n-N5cJDEg6Hvn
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

This is a better representation of the chips supported.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 90ccf5170e..b91fb6cf74 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -31,7 +31,7 @@
 #define PCA955X_NR_REGS 10
 #define PCA955X_PIN_COUNT_MAX 16
 
-OBJECT_DECLARE_TYPE(PCA955xState, PCA955xClass, PCA955X)
+OBJECT_DECLARE_TYPE(PCA955xState, PCA95xxClass, PCA955X)
 
 struct PCA955xState {
     /*< private >*/
@@ -47,7 +47,7 @@ struct PCA955xState {
     char *description; /* For debugging purpose only */
 };
 
-struct PCA955xClass {
+struct PCA95xxClass {
     /*< private >*/
     I2CSlaveClass parent_class;
     /*< public >*/
@@ -88,7 +88,7 @@ static uint16_t pca955x_pins_get_status(PCA955xState *s)
 static void pca955x_display_pins_status(PCA955xState *s,
                                         uint16_t previous_pins_status)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint16_t pins_status, pins_changed;
     int i;
 
@@ -129,7 +129,7 @@ static void pca955x_display_pins_status(PCA955xState *s,
 
 static void pca955x_update_pin_input(PCA955xState *s)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
@@ -199,7 +199,7 @@ static void pca955x_update_pin_input(PCA955xState *s)
 
 static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     if (reg > k->max_reg) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected read to register %d\n",
@@ -224,7 +224,7 @@ static uint8_t pca955x_read(PCA955xState *s, uint8_t reg)
 
 static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint16_t pins_status;
 
     if (reg > k->max_reg) {
@@ -274,7 +274,7 @@ static void pca955x_write(PCA955xState *s, uint8_t reg, uint8_t data)
  */
 static void pca955x_autoinc(PCA955xState *s)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     if (!k->has_led_support) {
         s->pointer ^= 0x1;
@@ -296,7 +296,7 @@ static void pca955x_autoinc(PCA955xState *s)
  */
 static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     return s->pointer & (k->has_led_support ? 0xf : 0x7);
 }
@@ -304,7 +304,7 @@ static inline uint8_t pca955x_cmd_reg(PCA955xState *s)
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
     PCA955xState *s = PCA955X(i2c);
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
     uint8_t ret;
 
     ret = pca955x_read(s, pca955x_cmd_reg(s));
@@ -358,7 +358,7 @@ static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
     PCA955xState *s = PCA955X(obj);
     int led, rc, reg;
     uint8_t state;
@@ -395,7 +395,7 @@ static inline uint8_t pca955x_ledsel(uint8_t oldval, int led_num, int state)
 static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
     PCA955xState *s = PCA955X(obj);
     int led, rc, reg, val;
     uint8_t state;
@@ -435,7 +435,7 @@ static void pca955x_set_ext_state(PCA955xState *s, int pin, int level);
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
     PCA955xState *s = PCA955X(obj);
     int pin, rc;
     uint8_t input_reg, state;
@@ -462,7 +462,7 @@ static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
 static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
     PCA955xState *s = PCA955X(obj);
     int pin, rc;
     uint8_t state, config_reg;
@@ -559,7 +559,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
 
 static void pca955x_initfn(Object *obj)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
 
     assert(k->pin_count <= PCA955X_PIN_COUNT_MAX);
     for (int ix = 0; ix < k->pin_count; ix++) {
@@ -594,7 +594,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 {
 
     PCA955xState *s = PCA955X(opaque);
-    PCA955xClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA955X_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
     pca955x_set_ext_state(s, pin, level);
@@ -602,7 +602,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 
 static void pca955x_realize(DeviceState *dev, Error **errp)
 {
-    PCA955xClass *k = PCA955X_GET_CLASS(dev);
+    PCA95xxClass *k = PCA955X_GET_CLASS(dev);
     PCA955xState *s = PCA955X(dev);
 
     if (!s->description) {
@@ -633,7 +633,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA955xClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA955X_CLASS(oc);
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -646,7 +646,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA955xClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA955X_CLASS(oc);
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -662,7 +662,7 @@ static const TypeInfo pca955x_types[] = {
         .instance_init = pca955x_initfn,
         .instance_size = sizeof(PCA955xState),
         .class_init    = pca955x_class_init,
-        .class_size    = sizeof(PCA955xClass),
+        .class_size    = sizeof(PCA95xxClass),
         .abstract      = true,
     },
     {
-- 
2.43.0


