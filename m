Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E08606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=CNaNqgnA;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=XTbgnxgV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfu-0000No-Mb; Fri, 18 Dec 2026 12:23:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeL-0006hE-FO; Fri, 18 Dec 2026 12:21:48 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeJ-0007Jr-Oe; Fri, 18 Dec 2026 12:21:45 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuL714093295; Fri, 18 Dec 2026 09:21:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RcenmkbrQ04ECXWQ+Bb5LaMpUe8VtwLCjbKTL2P9u
 B0=; b=CNaNqgnAzAqQP6MNoCBPfB6i2vAKxAY1VtpJ7OvQiaFboBCaGDzP/IvF7
 7AJbfdiIoZ7Krs1hrC1ruiwGL1KYQy0oQc6hLHmAASR9Nda0goDXkMEh/mNIyOVt
 irGtiAcMTD7ZRTSKcI2bRB+UI9oY/3cYVAk5LNMNe/dw/XIsWuYKcFQnUHCY4PA9
 BsTRUB0kN2JqifNnLwaOuwQtx4oODQteOSe7xXcQTTS3ooqAnZ92rlFR7VvyYEi3
 owGru/KCjH6cOpvioUU1FrPqueNfkhQZrA9p1iDZVdafD3Hi6YGQ+MO37FqsgIL/
 wKALltFW8omF6o+4+gElQmU9coFYw==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022133.outbound.protection.outlook.com
 [40.107.200.133])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nw7d3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UIgUdIz+E75/z2zsUOgGN1xnnZapdOvoGK+wlwzFfBF4ryLXjQZUSWcpeeEch55EAk0oKnZ9knvYxFAp0is3Kc4CYyr/pc4qKWITEjZuGXyNMmt1VacN4FpphkXyvZn8QdUljTy/XW4TiQqkMp3St1D11yyPnugRphKBtXPgWCwyLRlk2qbLAk/+ZpNA5xMJZEH7eRVH7Xx/JBc4uePuKi8WlCOxD39MscWwk5CzOEkAh62vM4F19SMVHJsGpyxdtDkhypoxlyIU9hCSDx1F9ylICO4ChdK+B9cL3cHH0M9ijXZecqiXXTi9eFdSjTcbSSHAzza6yG9AG8ogc6jcDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RcenmkbrQ04ECXWQ+Bb5LaMpUe8VtwLCjbKTL2P9uB0=;
 b=KaH08Ok+tdoA3Gwmeql26J/kqGftuh4PGVgBmwvIQ7WsXwr6vGkmkBo+Pe8VLwAZVRUgg1mFt7QCQAnPZplJdax4s6PCSinciGpasZCfuUcPcCgtqY/85uIbxzAw7/fZvDCdvfkM5HjYMgBUhoMG84SUD9qHpQ4Uncs2JVxcUGljw89dAeshsOxMozno6WaxFWoYu83vKtaQuw35ogVAbZC7fIhwH1vdP9Jdtlo6ii3641BD88leFHn5Ibyg1N/g9ZxfS/9KfxG0FA2b+UDUicaZ9eagnVEzzUPhgwx638t0NS7YJbiRdyYZL3XLLVCy1dpirg19bREPp5JH2+SM0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RcenmkbrQ04ECXWQ+Bb5LaMpUe8VtwLCjbKTL2P9uB0=;
 b=XTbgnxgV6y+B2Wir6vXOC0SZSUBZL/a4KyxD+CXZK+a2VIxZhfOZNz1GMADJMcbsZDmCWMDLf89iFCuuId/NHJrNfAaGfF7YnQfZCz3m/BRzO5SyZlpTEVByF7llUXAkmxjDc+tYXH7AgvDJiqva26lVfwmfKz8evWS+k5EtyJzxnGW1T5GKppvhsxl+p8IBdm7POaZnE1snClfyRl8jHe3bkm7NL8hDcQX3z2zAOQll1t2mK/S0BXC5hKocQhW1+QJrHd/Hjsv1YTjW6YeX2Fc22Ewb6mEdRks/QpqtAF2Esdf89QNM1jp/u+BzR5avzTnLAb+oXpzN0T1NdkCgEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:26 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:26 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 15/29] hw/gpio/pca9552.c: move gpio class initialisers into
 pca95xx_gpio_class_init()
Date: Fri, 18 Dec 2026 17:18:40 +0000
Message-ID: <20261218172024.793692-16-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA3PEPF0004C288.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:108:1::8f1) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: d250e55d-5456-4f15-70c8-08df5d2b588d
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: iEwPZI4taBJH9DsIefDi+9W19xbHGGgOKN2vNrclxiiTDTcMchyeUxYiUkPOChlb76qHqrnqv7JVllGfo7Inuwg+fOKVsdMoc2kuFZMKbaHW2D4Exww7kcL8pDjEroGHgx0zBWOSZMhUNAoG8m2OIizPUA+KmAPG9PbLswGIuhMlbnGoGRmZ9DymV5kN0lQVN7wbM06EMrXKEsVewxQ1CNDmGqShmuDXJVo8pMKBHup5/2ASHMazwMSP1sZNtAAA0DnuNom8n/HlZNmHITP3u1MLyKDQftjU9dqe/jgmPZ7XO657DjzYlkyq5zaQ4HPIOYEI8RpeahjD9tqffKo9kuYmnephZGA9i5f30DHLJGCgUEIheyFDG6YaA2iwA5ht7uyPI45TP/oiSpRbpOQWXoyjalIeH9i8cXbRoXs5QZYLIwFCqKknOQsv/JbKJpyX/ymlTYWPF6g4wv7UzbzaxnHwNn6SDtYmZJZ53Z9SnLXu+6Ypkjac+9HWc4pCnYmzlgeFU9N5fGTnosxjuBMOxHbjwwgxf2yq+ZFq1tsSaYXJF/8E9wCoY1auPOHldcxk3occ+EwV0ElyCkHSuwOOk9jXlClb67M44HbICG/OqX1gh2DQfRt2G/prqLEV3nAVBd2Hrp8cnbNUR/B/tER6BR1UE6ujpQEdwTdxOc5qYbyQmdH4OqnLzb/4BCAWBg8r1DEkGxXSgLYAiwJPyOlOcZeL263WSBmssw+tPU8hp8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pUccdf5uyPpTd3/xgslZkkn9fXHGaWTYQUl3JnD0XxnV3FzmPP0gvAXclDHc?=
 =?us-ascii?Q?gkfN+4sPTGTFQylkcAgqqbughfTMKOqPCqGJdIPi1jfJI3aL73bRPHiBKyyU?=
 =?us-ascii?Q?A5IK+83emk5hPW4JwKGeexSknnWIsS1IQoAOG5NNnfM/B+zS512T1OLartd8?=
 =?us-ascii?Q?A9e44J7np33vuEpd04NYvmVYoSj5cnrnNmZekgmy1tVFT2elLtye4FDQ+O1m?=
 =?us-ascii?Q?sBetlhLbKch3rEywcRDGt0rPrdxp/dOaTwsbwzOUweVa1hwdnLKKpxuRm7NH?=
 =?us-ascii?Q?f+VBqQ/H7lEx5/oZDxNQIPdVl2NNBhsHbLAac8UYQO4zDyDWnmTjLFu0tssr?=
 =?us-ascii?Q?7ulwfOCaVkLhyNn7mfb3IYOzh0PMytmAvDVMUpWsWOSDr0e1AcC0f6OvNhdE?=
 =?us-ascii?Q?+M9t5LusBoTaOSnC2l99vUyiqq7/lxAiWeaOTfoVncJFRdQl+XHEW2hY2FdN?=
 =?us-ascii?Q?FMaKdnK5JxjWnnJw2H6ZXpaaYtW40wBR3/PkTr6LlG8S+TYL5iwB2EAdVaSH?=
 =?us-ascii?Q?IymCE5z6upewTK+ifpxgNgvMY2lpglXjuaEcYRRMNfS2FQH1iCPiFqJ2Pwwf?=
 =?us-ascii?Q?/aGphQU+qT6UTeoURxso6E/unY5iBWp9ia/Xj7/T4ySKbfsRMfI+ew+dKrWp?=
 =?us-ascii?Q?TOK3fbFKH3Ke987liRG4/DC1e/rbkCZgdhMKVUq+i5Y5gAsskYQYWFfrRUL3?=
 =?us-ascii?Q?lkbBkNWddwDuMPkhe7rdKljC16EP6cm2atvwUQOuXuLJN/b1fLiABAhRmXB7?=
 =?us-ascii?Q?FCrduAVpbSCYetjniD7e+1i/juYy7XioxWI0W/DBbFKcfbKbIUwxhxpuLn0Y?=
 =?us-ascii?Q?NeZX+kJUo341k2PMGb5hGwHSbkaW2DHET9msD/5NCBkCrKYdxVpletiAg3vx?=
 =?us-ascii?Q?sV3/WG2dg+Oz3/iNfPwB/1oUmxAY23Pa7cAfcpvak+az8wltn1u5Q9QIIitY?=
 =?us-ascii?Q?lGL1pliu3TQzR/cv/h/rMc7SjjwjYHSiYv4wdRFM4a2vPfZTZuDNJ9VYAYLc?=
 =?us-ascii?Q?mKkcwheG5qf5VN3Lzx49n22Byiqcf5G50aRh+/BgGE8Wfh4OGRZyFSw+GroL?=
 =?us-ascii?Q?NPnmPz7OpP2+GvjCHHpxq/DPD50+4wcPlGHgMSME2F0k/DBR/sasvdLBIAx0?=
 =?us-ascii?Q?j3zFCFOHE+/+upUTTAQizw+IfzKqIkdfU8RgXwF3tI9Mc+3kntuEXn4mS+ub?=
 =?us-ascii?Q?CnriNL2nLfnWje9qV7J3sAvhYa2GPeXfx1GrucKZilfAvxOMvMsFLZDl4B9s?=
 =?us-ascii?Q?AiZ6zECarEdDVRNxt+te0WFIDEcHEQdisjdgovf+nVh6h65kN04a28ZRKRtU?=
 =?us-ascii?Q?OgkIP+mjg3CWLotVW+Rt4+rxUZqbHqdiUcJQqso/y8nkgOPbkOnvcmea2PQa?=
 =?us-ascii?Q?IjWbH6Luw5iBetjKA/UrBSwZbVeXYlunJlx+Qf+Rlu9qPlTdqwchcDap3jeB?=
 =?us-ascii?Q?+yhZPbI1nz9hGEqqaq376Gsivj9PzgesSjTKlKICEOWF6hFRTGRljW4DptBc?=
 =?us-ascii?Q?zKThkt/VBrPDeUt4MO7d4tIYMJgKMV535wOAPWcNCY+Hyctu9mOE3dG4PHXd?=
 =?us-ascii?Q?wQG7ZoOWOX4dE3j39S1HKIudI3kLSLZGAqjJmoRPr8NBdKEzi9kyeMjipFP+?=
 =?us-ascii?Q?47X5fA/UyuIh2LyK7Ts1JeYLX3s4vz9r+H4F8GcYNcDe4bgwujqvhe3rc3I/?=
 =?us-ascii?Q?69gRKdWJ69++Md/Y+u6bMXIydcGuMlvy+BPEimWGIVI+Z2SykUUsnsy1WZ25?=
 =?us-ascii?Q?RB3j1qFYeClSHGAwuJh/Hs/3FAd+qQE=3D?=
X-Exchange-RoutingPolicyChecked: a6ifZApbiB6UapcuA3WgXyg8ru60xrsInKKcq7ddmFI8ajf/bpzr3KX+BybUDrOOgzqXjCUlR9l1e4ofmyraBQR/h8gm5X6xpwrMOVhNf3r5G34yi7HIvOmosJT8cUV9b3fvFrKq1fwCEEDOP258dScQUx108Cz7rUQoLOXoQ6tvEeD4Mmaw4zybJji0cMnIKu26R2V16lkHeqhoeXtx0rnS+yt+9M8AgXh66qQmPdFKKGZv5e/ElCqZ4fDxvDecZi9fDrggTX26la+yE78I5zlXkhVITqkY6B6/UrXpbAVKMkwioM5XZtu5Vd4axIx8N7OfCF98khUM2RIpyGo2ww==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d250e55d-5456-4f15-70c8-08df5d2b588d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:26.1211 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hkpyOkQb0ZWGgpJ9gc07EZnmZ5EJLnYYOhdOUB057yA8MiO9I9U5y0KYTlysb8uKyMdZ5B0JqjtmNr3hCT0ztoGIB8j5B8B9oH7HF3zK7BU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX6WHStnUHP59C
 AllpiURyj6BBpFyyE/fbZ08zmZ5eSFojSH5wvf+lDqaq+f6VJZLfVUwenHt+nErBpOY9a/1HCtY
 IXtDCR0QPFLRc8cxvB+skW5L6fkyibnnf4rJGxetyxZuga+8bg8eAY8ZFV2Bnz5uJUAT1gID3VY
 4ySv6VGLPMChMNgmZnCTDTFh3oCetgojwmj2jAVgwQzph6KTZGiGS7jzR/U6+UwKMWNvQgNEqBP
 eiOt69YQ/QsQ2CDhf6A7Qptpj3zRuvqXNm7uqD2WPF7GKzYAuwFMyforuRSMd9fNPgCOZt6vRFV
 PiQeOnY+HW7SZVml3ZXaEvziB9Dgvk79+gEkGWak8vzZGccqwJqDSb5XUdgkxfI+49VwVDaW91s
 ima2HT4Z05iYL3eFNMNla1cI7/vcB1xnQFd3R5NWV83ONR6F/Z9T85iI+l9f3NDAEjknDwa6aR7
 z2I7XAVHMEcZvZnWa8w==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b256b97 cx=c_pps
 a=zIlxSkAlgAN8/7mUobs3rA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=0DJ5cNK1d2Y8ZPB79AAA:9
X-Proofpoint-GUID: l2VtFWKLYBZaco_qswrymU-bhUPslofu
X-Proofpoint-ORIG-GUID: l2VtFWKLYBZaco_qswrymU-bhUPslofu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX+QELtQb77wkl
 NQkgycIB6aOB3VZjuvbPi7XprLU+lasjfL2Iml78Lj/l5pgKNy34dZA2yOjvFfG0Vx/W1wL9FQP
 EYO/AqJIaLihRpCq+YcKZ1k+eD4moug=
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

This is to make it easier to implement other PCA gpio devices in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 224af667d2..77dac3401f 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -689,6 +689,17 @@ static void pca95xx_led_class_init(ObjectClass *oc)
     pc->update_pin_input = pca95xx_led_update_pin_input;
 }
 
+static void pca95xx_gpio_class_init(ObjectClass *oc)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->autoinc = pca95xx_gpio_autoinc;
+    pc->max_reg = PCA9535_CONFIG1;
+    pc->read_reg = pca95xx_gpio_read_reg;
+    pc->write_reg = pca95xx_gpio_write_reg;
+    pc->update_pin_input = pca95xx_gpio_update_pin_input;
+}
+
 static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
@@ -722,11 +733,8 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
-    pc->autoinc = pca95xx_gpio_autoinc;
-    pc->max_reg = PCA9535_CONFIG1;
-    pc->read_reg = pca95xx_gpio_read_reg;
-    pc->write_reg = pca95xx_gpio_write_reg;
-    pc->update_pin_input = pca95xx_gpio_update_pin_input;
+
+    pca95xx_gpio_class_init(oc);
     pc->pin_count = 16;
 }
 
-- 
2.43.0


