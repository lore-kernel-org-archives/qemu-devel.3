Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EAC606A698
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=eHNyVe41;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=UGy6nOKC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIz-0002KK-69; Tue, 08 Dec 2026 10:40:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIV-000230-Hm; Tue, 08 Dec 2026 10:40:07 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIS-0003SD-Cw; Tue, 08 Dec 2026 10:40:07 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogE168056; Tue, 8 Dec 2026 07:40:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=E30lAps0SxizuhrjD0t0zigeIBrQoPgJuyrNoWCvm
 A0=; b=eHNyVe41KFLo09+2U/r2QWu865PMfnlW8P0pJ190ayAVcCq5IDz98Jdea
 b9K/HlH2hHSPJamH49NA11crm2kqArXAXAvrNzN9cn88L6/V8hIB43DNirg/BXdl
 DS2adDyVsRDtCvAviZkfbBwnJ1Hi2lcSwuLBHulszpwu+eqDMhluB8+BiGL5YHZu
 XCkMAeIIAx44ktpjKCGgyY4V9TX5jC9qSg5pot9C0NGFr9f1/GNLutrmL/e6iKhf
 jHvnNN9qpr2Z72whkgSVA3+LJV3SXdozUkYN6onz8GHmUBbYcjX8wlU7d7BTZDi8
 jfgjC/bm7kJkG6745a47ea5QAi9Rw==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-8
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhed3h3TGAB5IkpIAGFgdQ8UvisOnVfP5A8i3/BidhlbSPip23p5LTroezFdANdn0r9cRP1fifq7KtBPnykYtpnWFLVSL9lWSR6FYzCzYJfwyiPdu9KPyVn30Y0+5N/9V9OTzw7AetfSMUHkyJhl1NjQ0dDTj6zBaywSdQD7qctZYuJL5v3PIjj23eWsk6M2q9hThCTBzuLuLSoww/i85kKZ+2ha/ipxj2/ELLRehgBvaiJGmMsRpQ/kwOO3sKTZmK1R1e98j9M8lMYC/W7lrPAPnCNbBFg8pSUUiJbvwaLLYL+xsPL6dSBpGN74KhAjHA1jiH0KT9wRWQvpjPbWTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E30lAps0SxizuhrjD0t0zigeIBrQoPgJuyrNoWCvmA0=;
 b=jIC4wZaLPIqba48Hs8y79bhKsEOdqv77AyMVlVaZU5VY8gIkuvkfhvZl2CeGU+LaLvTbYlb2BuNQ58CT4Q/PZOKeQp+26PB/DoGhaQVNqdsoGV4OsSEQ72hNL0EH10RxDLpLe94HQsxtD04KBUbd3u6MwfP2aLNWTY4EzFhNm6IYvJNDjI8rEfa7+lBl7XvokxGNXzegOcDX0MxZq7azcGGsERsztf+atCeSymO/DIi1HHJ38k/QPdELv3yVuxSPEXD26XrkNSjcBIv7bDNEn0Fd0rVeehmRIP1u+1VklOZbgkcY6w0E0sB0atpzC5CXTwIxVQqJrsMlP4HBt/IULA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E30lAps0SxizuhrjD0t0zigeIBrQoPgJuyrNoWCvmA0=;
 b=UGy6nOKCt22KPE8+BZAEjdANAKwJJVcb0A4DdyF0VSmuE/6YFGc2rIWZCMxviLZXmScAZXd9te3iDXJ6Rsd+WW0nmFCb8vl0j7f5EloHCXct7/9aICeSzN/4izszDiCrWt8ETtrE3vlRe4o7Yo0MsbDzK0WIjLcBiWSfVgGDFh3mlh7PXweEn4zclL3vU3ZlNZrCR/lcxbko5QAYq046yDONySSmu1VkGNjGZvIxuCdA5cPLdnBv7YXnlV5wbPc9cA8v/xBsBbf/5ZKaowoOxek3AUYOjtku8r0cwrutSKdKgbReFCmu4YsVK19KBxyMMjp9ok1U4pDbEozEZ6dO9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:58 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:58 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 07/21] target/arm/kvm: handle writeback to DCZID_EL0
Date: Tue,  8 Dec 2026 15:39:22 +0000
Message-ID: <20261208153936.1773531-8-khushit.shah@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: bdfb830f-cf61-4964-502e-08df55418331
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026135527099003|261026140227099003|261026121527099003|261022105027099003|261026130827099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: O8vzJ8W9unn5xOmspQn22jLWXoTmYtSjEkG+VELQlQ14I+creuiioWKju9Ef51R/zITOSJ0nubQAdjrL1DFJop0F/myC/7S5GTfcVexKhwp2D5kaSko4zFTE+WLx26SrnhRZZJXqBl5V3/AlH8pQqeGc7UJuBKSJas0OrIdcpNdpYfYtfdlFcqnN6qVRTjAzoc8ZB1Efms9/CBh2tUoqUktcYszyIMZNVUn4Cbr70LKQao1b/X+Wm0PK8x4vTk9l/Q/25Airqr8w7jnkEvHPlz18wzSIqGtYPAxIXK1+vKNUr51yvMSYO3TheCSc8ANOiIAiVev5IygVziMY0fplfsUvbMl9MovK13tDtf5qOCM7xBxXm9V0KkrkGtC4viTNQmO21I3FkHJNH1NBoWXNd9XzBm7SX4DbiepEa2srMZdE2u3Jj7fobN3KV+HK9i0K/RlZ/ApBJhLdXKNRTqTkACfW8oJZg3rsOmuhdkjAdWGIHQneqsuYKs4U2JFIxHWJIsGO2GTQr8sca4jMqXbHssY/LY1t+f0m6K1JyxgCRWABoXb+blgs+UTN+G2We0kaDqOQcMFQbkw42cr9BsCGpyCztjr/ixt+QHNaIWTWlZLkcrs1wPmV4aeQlmYrMS0xWJ5zoGlMsV9uSmMD1W1RleR1GW8BoZLsUIe273QxSMo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4z+2QHP7iDAljX8JSg9wzzTV/7Rv4kSLJtdTVnuSdWB+4AODdtvn6oZx/beI?=
 =?us-ascii?Q?wiyN0I/ncALS3mNeld+Du5qYJab14y96a7nMa3NceNyJfvIhV4X0E7IlpxSx?=
 =?us-ascii?Q?5RjeFrEq/nkzbaUrif6xwVh/+0Upc0JomLZYs+xeBKW8qqjRv2DE6N2CgvlF?=
 =?us-ascii?Q?H+My1Jc+hKz46HtkoX0YedwfAvIu1PYG5Ep8nkkGgzVmP3ehJFBAy/RVSOmO?=
 =?us-ascii?Q?CONgH+0ZF+jjb7vhqVRZbf5Sktx+QD3TBvKCTMfhLicM+Dlb4vhHpO7ucq8Y?=
 =?us-ascii?Q?41QQwz0ckn03Pp2PKkRz31vukluXmtVgXOXBMbAodWdu7iMGdEInIaldXsO6?=
 =?us-ascii?Q?roL0rNjH6dUpY8pP/LXWI2RMZKrQZH+eIO/jED5u5Zally9xiFk1cL242MgV?=
 =?us-ascii?Q?hNWJc29RRMZQB1qn4PpqSQNcpHnPiNWbf74bOOWS7DNo6dKb/tUAYGr2huQQ?=
 =?us-ascii?Q?xm1ATpMy8o0eCZEVm6aukFs29qABBqa4sf5gElgvjkC3kjLc90CQom1eSn8J?=
 =?us-ascii?Q?NvqmmbOHPEHwn7CqpG4/kua5ZKhqlb3dEhkHCZz56o46Uz4Lg2K4Ylp1yYjX?=
 =?us-ascii?Q?+mfVFumRbfV3hFIycJI3t0MnwV5JVbhmUJm6SQIEvfnI+dkcjWJprfBxiO2R?=
 =?us-ascii?Q?7RK2RscfS14VzIHFF24SWlD9IXhm6NipdpkDl1BYw53som5eD5iZ8oIWeSHN?=
 =?us-ascii?Q?gNP2Ci9ICMKh/xGSovK26BOpf1ABq94JlRsGH9XMsP74VUzL06ewHv1ZUANg?=
 =?us-ascii?Q?YFW3oafk6BL7kE/uUEL2RCfOJwHADJPMwiqjXH6F9kwKvHiqPG7qBqHXoy/R?=
 =?us-ascii?Q?+YT6NjTBckEf/hf++jx/+jmuG61vmYOD0/xFPuTfxDj9/lrTUKwcdZw8Ag6b?=
 =?us-ascii?Q?2eO+JEhzseb2XkS5Rd46fpcykACNTV1pTaUSnoLBpI0xOAER1bfu0HjbLFIk?=
 =?us-ascii?Q?/lFOLupHE+YmHNVbnTz+saDHsnybjzdVdxbONC6zFjiI7lA9zZIMxZeayYhz?=
 =?us-ascii?Q?JobStUtRvxkjJnkdIGdl3geMB8eHcqovkK9UaNOU+8vmphyuwgs038VfobpN?=
 =?us-ascii?Q?+DZXgaaoEIdtw5YfMKlHkEuYRW+GoYMCw/AgcppTJTr/2UMiqXhgxTlrZ3Xl?=
 =?us-ascii?Q?n8yNRZ6mz0HyeLNAsc90Oq57f1qzIdXGqyH3xA6ce2cR1pPyv+8H6RUMyBjR?=
 =?us-ascii?Q?SV/oDF00NCS1weiBEZDHfOYngR6e+7WLeWBYa/bf5LwsQMO4dXPTxfloOUFy?=
 =?us-ascii?Q?vUvqeum5eyxYgvxf6iYCw7rgkue73nsUor4mRNZqqqHGCuzoDVqozNaIHfeJ?=
 =?us-ascii?Q?nZshtTPfz8cT+az0kxgqEGSi5O6/qMAfYTaeJbYC7lFJbNmVi0rwKg+RxTuT?=
 =?us-ascii?Q?bk8vDiZUtAW40baNTdggG81dnUwbkRclQpEnEmPpCeU1WSQgTIdjYIvWS1Ft?=
 =?us-ascii?Q?XIshRCNNcE8+QjenYZuHWtUaw84PFmcjEAFOevcHRSKa2vTKo7NefsvacI11?=
 =?us-ascii?Q?DZKjknxVlQOBWHXN9vlV33yXZqmpWeIAV7TceGd+05D72tyE0fzH+yxpQWLz?=
 =?us-ascii?Q?+S/sN6C+DphceW/6C6TZDBRiwkh5YjKE+ojhf7LYurVZqDDlDZIQEY7N0mdK?=
 =?us-ascii?Q?TMoVwoJkCSNsgVCFMhobwHlZvDA+3ajMB2n99orCqH4ftf4XjAnG0ASG4ZEN?=
 =?us-ascii?Q?LkPfXE9tDsJ/VbywCDpPRv3koBXH+AoTKEktdVIfGAsbRY9btAEZVsLVsZM5?=
 =?us-ascii?Q?NvjWNoVB2eGk0QD4pwu7wb9m/iIpHaA=3D?=
X-Exchange-RoutingPolicyChecked: fS824DYpqI08uVzzEg4h04XdHJJ+HFbfWnEB+reFI2qo+MHfvyMU8emwXWRRg+HS9YDBiWJ8XvTZTuGOlLCRCr3eyLRSaBfJ4HBDUud+pbmQWDt2zxW3ws3+s4EWC8C0bBlW7NefoYXU24/05ksd45cNGiTY+r7s1XUCMvFgoNxDUtrGD6hqxAi+/ZH/K9Lo89LpIer//9vO6Ca5wzQraJN/xY8NaGQP/lz7FvwT+dLVAzdmOwUOKkRJypON3tGsAG0boJmBBciefrZYkTCo06SWjM3gLddM0rBud1CmRuqAQHajIZCO5IDT2kfEhYINyw5NzP+zHHjf9jSF5NZfsg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdfb830f-cf61-4964-502e-08df55418331
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:57.3755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6jYhHR8X2z8/CrNFB5g252IFFoX2D1CHnFTd1L1Gv8uwVuVJ8NpdzyasusqCD2rLoHa3r8q/4RvFgK6qeYOkSQhdPnZHnoBSpUbdc7p2mDM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX03GwRAEN9TIh
 xhQ/Sr1g3dOdbFy0siDvYIz4xFqcCDBRqHKhSbEFXnsG7a2WlafbLnad+r1gGvzZdbHtDtI8CfK
 Q1s+YEegLWPhauuo9DrhPJGAr6QuJ2Q=
X-Proofpoint-ORIG-GUID: _XqWtk_O5u7R14Q2Fqxfe2915TW1UtLk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX63NpEnDc3k4C
 XzvDvKb7c9Km+zQHDrWjn63cXectk8P8QLoa1LBqcYCxEw386+Dyds6lIL9khI8TDjbf0X6jIIG
 9H1QqOvBq7lzMoV8aYT3wh6H+qW7fGDG273ijQrnuaUnPJpIv/EqpD7lrzpUqM6ro8IG8yXqdJq
 8ewIVzurA7LkAAV+Z5xV3VdJLScj4Nk+/5kB12733l7TqjPb+U0UB+1ttFUlffttjlwPJUPVoDI
 KnzSLkPCnsL14dCnKu98n3caDO2UyqRBQ4YXDRN6b3n/t3Z7V/+zTIV5kaH8ZiWmY9EhC4UC12R
 hrny4arDykODpjHFl1OsuyniZzyji9FlWSIqxk0OWulcm37S/6wlsp/vo6Tlkr2Ijl2tEbmPWPv
 BxN0f4Zy1keS1tl/oD3dauQBTSXPICJot7hzgfrZG4QBJi/vCYpLN5QYJ+djJ3gQOCA5JxId2/G
 vl3qDa/qC4i/+qvHbAg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824d0 cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=lmvhkgJQQNDRSpuO_9oA:9
X-Proofpoint-GUID: _XqWtk_O5u7R14Q2Fqxfe2915TW1UtLk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

As DCZID_EL0 is not exposed by KVM, check values set by named CPU models
(or users) with the host value of the register. KVM does not trap this
register and the guest reads the host value. Hence, do not allow setting
any other value to the register.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/kvm.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 2253e7cc09..d908a14967 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1316,6 +1316,21 @@ kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
 
     reg = &arm64_id_regs[index];
 
+    if (index == DCZID_EL0_IDX) {
+        /* Not exposed by KVM; compare with the host value */
+        asm volatile("mrs %0, DCZID_EL0" : "=r" (current));
+        currentfv = extract64(current, lower, length);
+        if (currentfv != newfv) {
+            error_setg(errp,
+                "ID register field %s.%s: fail to apply new value=0x%"
+                PRIx64" (current is 0x%"PRIx64")",
+                reg->name, field->name, newfv, currentfv);
+            return -1;
+        }
+        *appliedfv = currentfv;
+        return 0;
+    }
+
     kvm_idx = idregs_sysreg_to_kvm_reg(id_register_sysreg[index]);
 
     ret = read_sys_reg64(fd, &current, kvm_idx);
-- 
2.50.1 (Apple Git-155)


