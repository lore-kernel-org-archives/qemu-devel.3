Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D584F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=PsGvP1jr;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=K3Vgno2p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebeQ-0006i1-Ee; Fri, 18 Dec 2026 12:21:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe6-0006W7-BE; Fri, 18 Dec 2026 12:21:30 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebe3-0003sa-Dc; Fri, 18 Dec 2026 12:21:28 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtlVd4091942; Fri, 18 Dec 2026 09:21:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=pp44KxUA7696cotir2ZvnAbx+AI+hZ423RsiYWcBf
 5I=; b=PsGvP1jrHN5MZJ0T5n2xBmBsrfsy+GtFJMqJZQYR5vuNtntm5/KnyvfDg
 sm6Bj2AAtBcrZFosb+nfVixuEJnLUbDzH4gq2xHtPZuHnZTkyXNBmWMzbA3CepOp
 JAeDyJyivXiZxcIT19j5XGQsv+EnWqaMSVN6fYUoVW6GMczFbLD+oD9g6jCRe2lh
 4ph9TByIWXyKC70x3i5Y5BBiDcT8YXk1CcBGLa8Y98qRBKKtFbcgTvsv0aBXUCgZ
 Ls7I+X7rDZUVncXE9tT48pXZkSt1ZZNgXGAB81MwkYBR6bba/TbrNohBt/JQAYIi
 fnUl7P4CqI7Kq/HBr2YoVTgBpNBdg==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020075.outbound.protection.outlook.com [52.101.56.75])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nw7cg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hioMx85K4g3O57UeSNVfsIMoiq8PidzwV4yK96//vluv5vWkZCd8qk8WN2RXgTiSAiJS44Rioe+Ta8ZYHqpxFzjVomNWfSH92OJizIEh5tNxbFcrdFi5Xk7xO07pq0KacR+xaufgjcwQo+jpgwO4uIxybfF0+RPrvy4AoVpHX9YG1dHsFVwuy/jvLcp6gQ5KI5Vok7Cpu/LiAUk0DHSFh7gn4g8t3FxPwyEPxjg6IkAtjAbyBUpYP7zRtyojgDJFf8fJmUB9qyxdmGEUA2GfT5teNQ5mS0/JXJEz0AGOgWqwtEd2W79XRRFsetL2KSGwgVdZoNGQOv6iW8qXgpO5iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pp44KxUA7696cotir2ZvnAbx+AI+hZ423RsiYWcBf5I=;
 b=fb4yBsGr4Joob5Ju35GY6QJO37cZRROftTSMfrDFFaFOJbibnwzBb8l77pawHV/sZ2n8npaBROgf1qQQ9MGhfgzPrSd1EmiH62g4+TW7h5MUzF1XIbsC2Al3owq/HPKsXLDJxecRKk5aPzgTZ49scQKzoMapnZ5yvdG5rRIk4LUbZhzv7CaCl9bcsXmpFGFOU9pbm87RMasxzN9ztLKYFtnJJND0mOgmIRrYZpdxDVvO1xZ2RbHfitfZ5K9pVexWY/uQKW/ZEFoldVWo6nxoeT0oKpZea+6Q1he4oIOzA6XHErDSyvAssPzYIxASip5SOYQrVSI0WR6df5ffswuvGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pp44KxUA7696cotir2ZvnAbx+AI+hZ423RsiYWcBf5I=;
 b=K3Vgno2pLL5TGKA8EjrIdCO5j+hrtvTc1yNysIZaM6wobkpe3YV9TQVylTOq01b3lJ2B/gw0tCBN5LoUfAIB+396YHVgCthd85uocnhXTJ8b8hXin2raO3WPsCWalfNFiGpd+DxtJN4+ysimdM25j0AhOzlUCgbth1kccFdvoqOR5qxxl4WFZubLL/e33rjF9CWpVR2/y0h3DsMj2a2cB7lqQ8fF6rR4trLxYtEd8hgxk/wxbhF2Di36jk4Qr9r/HjXg5SkmdIk4wtX2LW14R3xkYP+I+AoGAVIHFAdJLGl7HTbeV1sykN3M/cEdevqb0FYW8930aGNTrqL3ksA2Sw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:10 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:10 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 11/29] hw/gpio/pca9552.c: remove has_led_support from
 PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:36 +0000
Message-ID: <20261218172024.793692-12-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0073.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cc::20) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ae06c58-1b5b-45a5-0042-08df5d2b4f0f
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|6133799003|921020|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 1IQs8WW736WitwBvQnvZgyD0p2b/rQ33VHL8dypN0BqS5aXFerh+rwDyno/laUUpSAo6rBf3FTPygM03+tF+tJIHO+HslvbusantHKIZ2P7TeyY21Xt7NDHWOL9vVk3FK0IbfaiUMBQM1SzdF7/PLGHTw0vMsX4eM4ZQHtnNkMx1QAgTQ/eB/YsRRKYLlssAZdubn7yFp5gy1oYhVL7HNA7U5G/nMtQMx1GPnJn0mPrmBwqeiZrzcv9FJs+ETLxX4I19J4syf7n+JH2vdu2oktGDQjXBb5Nt4SQYl2kkhjrIMAvnUjhhcfnDYw3XQTYzonuaxAlYnzRIsrvcKEUJZVH/6Xa261+TPlc/jtSg0gtT8dTZIVVNUhZ6sR8l4BJbh+9el2zfR+MCksrVKg7Zr5dm7TbUvnHUQ8OMUKG8d7dF9uPCkcyvueQminzmJvAlMOpBNjpSv8xt3kIKZek4CNzSMgAND4dNVUVO6Hk9sHgEzbQg6K9/EXV2LE2xN/QZki/CqFNRPmhK9x20pu3vAfBcPnV1UesiqQZo6zXflxxfKeNMYRqrtes2mJ0BKmsUsp6qjU2h7bZ4GOHA2gS2BzBIddBjVqZZSCxrIhPobiffP05hH4WFnn4RT3T2Rxl7VzYRrbzPYOZ6IyIZApe86yG3/JuTGqulwmiouhtrZ+KU0ot4aa4qulJg0nSDJQ89oniKmP5iXe9EguugaJznhMrvspuN6AUe//l++LCDBQkiFaM60fTXFC0ebRKdYA9W
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QH4uLCAPgRowH6JWsdUZuKltDCyovi2VliADjzUjo9bm3CmWWKPywbpwhzPA?=
 =?us-ascii?Q?zRDWiWodz3S1UxcwzIKVhSokx9CpGMjcF0GRsPlDyquuzG2WnCNDy9k7rppv?=
 =?us-ascii?Q?jkPMFGlrBcOO1HLWVhwqwGCTw2jyw6VpqaK0KFNxuTzAxc7H7kcx2vxnxqB6?=
 =?us-ascii?Q?/0crp0X7Xy6LBQtl2CHKYeNXd5ClInxDCZftdC+JQEtRtDnwBUYgEWzkq/LG?=
 =?us-ascii?Q?m4f4DOE/a8UbDIaq0kHyL96hJdV2wJ9kf5BnW/f4Agzr08097ryD3ZMvk+dR?=
 =?us-ascii?Q?m+WDhjzs1rU3eyy/fiqWBYnfeRF1iMMiwpzoMpkgUVo39IzxAEn1fkisqafd?=
 =?us-ascii?Q?hZqwSeK/SvAnTKIDNrxTaPmADTyelFwwQiM7CRlsQYDzmDYbNUo89eJpiOe1?=
 =?us-ascii?Q?IxEJ1CMm9V7qi7Du4p/b4Xd/chFNLxG/S4Wg0VcYbuPAsaTfw6szcW6RTA5u?=
 =?us-ascii?Q?Yr3hCazXdYC5aqJbxAFITllVy9/PhfrEgVxnThX2Ue+qFP5xmSBUtUph/9OO?=
 =?us-ascii?Q?7Nx3wDmfED282cpWtTecIB/1JzlQ94MBvml8xS/KyvSxT2kNNn1Vp9gY4tiL?=
 =?us-ascii?Q?LPGcJB4d7ygJZH3UCLfjmp8PapLkv2ldTfMKLfnV+QvipdGuz/YxKbkov7cR?=
 =?us-ascii?Q?lPL2HC5J1vbtv1UCTQ8HWULlcsiueWPY5JcQTjtk1lrHBey+J7KfVb1gwsvt?=
 =?us-ascii?Q?J1Nfo5eBdYPLBKWUHJLKZMA5H2q2jTbbHWwq31gAuVyUpdLooEuX19zwpB2k?=
 =?us-ascii?Q?YAi4FhjrOVTsdyntM2g58yF5WZJqHwRmiEEwEOmdOUZwFnJYw72LkfyB0P9V?=
 =?us-ascii?Q?Z8IcW9XZnyndIHscjXX3vCzzjnYgjOSWQ/0f+Vpf3Zbw2ixcXdbEdp4KowUu?=
 =?us-ascii?Q?ENvCNphQCvwPHH/A+gXVGru64QaJAzRSxgLGvP8xpJvbvWkTpIQXxRsv4TDi?=
 =?us-ascii?Q?d8T5DgmKxgE9fo3pM+nCa7Q2bgokEV+KMNQePB59MPcHEOXoWfKjBj6ILDzP?=
 =?us-ascii?Q?2YFdSEZfKIi55m2VCinJrQv+40GYrLkXQnlyqz3Wc7qQfAsOYMvCFVFrzNp+?=
 =?us-ascii?Q?iJS5Zp03HyKGVvxfBSXlm7UV67d2ExRfKPheEwIwu1LVe3lE9H6E1PFf61jR?=
 =?us-ascii?Q?ZHgF5ObKAnM/Bz6GZjsfhlPw4xzivRF4XMb54VoygflcWZKVv37wIj0ks8oV?=
 =?us-ascii?Q?ixvDKpVC7+I1X2zNY0WMmDdLf8LdlJJZTuvk+mhg1v6vVhHMzyIH1BpaqOuQ?=
 =?us-ascii?Q?rxh+wAvTceJrN23K+NdOywGEGxGVadavDlQHpldrDqJ4h4Kyq1LKfDPtTRTt?=
 =?us-ascii?Q?vgE/i0/l9Q0XAcqP8eoKVFr4XhMc4pYGBra4wnbw/0cPHzfMTr1I75dcrmdw?=
 =?us-ascii?Q?1ATKgreAPquOkUhZWZaqQz4toI/VBGFsnunJHiktvZPs/vbB++Sfp+6ssvEd?=
 =?us-ascii?Q?yoK1hFZrdnT+c5G9t4pKqBCuWQzq7GypDIFLW+g2GCZgO7lyuvYzuFRQYCLr?=
 =?us-ascii?Q?g6ud0tn5Tx6NZMUwBothF4OOrgj/iJXdMwnlJy6Wed1InAJATDWbHJg6vwBh?=
 =?us-ascii?Q?27VBx6vJffrpWTe9BLiMWE7wI9GPy+HIwbN0TBl2poTSEt9x3yf0EH8BHsAZ?=
 =?us-ascii?Q?VCEXiKW3eQvahmYa2fqve1K8QQgvjV8wxKfCGN/yfkC2+BM3Dmgor1VaLmVG?=
 =?us-ascii?Q?RsYbXymlfi59X3lPWBxrXPCgpu30fIxBrt9bhOsTb+fp0J3Is7l/GsBoaPX4?=
 =?us-ascii?Q?7iLz1mZpvtMJqq/9YkNsm7c6u4kb2Bc=3D?=
X-Exchange-RoutingPolicyChecked: nYOcz1h9RmFgdGXwz96o3M/kuKW50Fu+Ik5fpwNkqAmnYsL6Fi9MgFYB34thIgSzRUaQ0AgIZUvm9CqgNXwIx/1a6UgCoVqc5pzQA9mtRmFqc868+12428AJGLoNtk6VaYShRMN482U3fYYH+6tAGrXpayxKiHkcSenxmFu6Ixgfs+FSbcbcnA3kpXRsd9MqSgpi44nNf667Knv39vgE0QllHJS7MLPspOYDyq9Af3yZCYeMCx3PpZTJx/NTVFVsm3Bcux81+Igwk13D+7T0z68SxjeJ2lZhEilQbQ32fb+n4vNug7p87LJMkrcbv8msVXO1AzOUl7rp8FH5tpY6pA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ae06c58-1b5b-45a5-0042-08df5d2b4f0f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:10.5727 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P+qxQLzwZHdT2/Lj8sP0M0DSVBcD3dtOLab2umMcHFP24Jru2faiS+AOhY3dBM+0wnehkY92q3XU+jt70vVablbuqO0KQgK7HmYMO5JmigE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX0ZhAUmTSRlfW
 qy8uMoD/TRePCRUpE6q08dyIF6W3nNxgEcBeeWyp24b0f2nZmd2xfKWDdWaN3HlHdkNqtTJa3BU
 mmP+eRPGZMu/XFFUn5OQ7KoW0mpsL2BK71ROmmEN0Pd/l5MEDVFzFgMwzSIQE1ik5VYBX2byj8B
 PXLK1KDTsJYlNvcmr54di6LcaZvLmxEGKM1gS+m/cqMWYE/tLLN7xQznoI9OTZtkx1Ty1KPmEzm
 /rpMT2bUIadeMikhHQI3ezllWZ+rx/HY+mHs89kfhcMFW3Fg+3GAFwsOmam9DUZlMMpDUlio6Ov
 9GIpTiun1kBly+rF29H2WkZGCqA0udj1ErKVmSZXffhr66sQzSHVmF7ns/iAESQpaJMo/SYkNY5
 dxwdG21QFYXYL/ZrwEuHOwlWotUBhlXwirBRA3BtXryVIdMgnSezdCo5//Icb4DzN3tVGYWJ1aZ
 Cgf0n0oc8T8HVo6WE5Q==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b256b87 cx=c_pps
 a=JPYgw6djPvulOwJF0XPiqQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=kVV12-zX4mjAEli9FVYA:9
X-Proofpoint-GUID: ozfNkL-sPsB4up-U7bhXVU-Jwlmgra2u
X-Proofpoint-ORIG-GUID: ozfNkL-sPsB4up-U7bhXVU-Jwlmgra2u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXyGFh0m2KC9Jr
 CJNkxfLPcHn56Wr/0uhTLWCkCUf5RwEoOIotyo/tbNod+u0oSZKM5tuREFj+Q+x78pXzbvCM6NK
 dTmG+PoGJcEnwk+Lc/vqvqUjPzjiwVc=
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

Now that the gpio and led implementations are handled via separate functions
there are no remaining uses of has_led_support so it can be removed.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index de699630bf..d529db6d2f 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -58,7 +58,6 @@ struct PCA95xxClass {
 
     uint8_t pin_count;
     uint8_t max_reg;
-    bool has_led_support;
 };
 
 /*
@@ -705,7 +704,6 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->write_reg = pca95xx_led_write_reg;
     pc->update_pin_input = pca95xx_led_update_pin_input;
     pc->pin_count = 16;
-    pc->has_led_support = true;
 }
 
 static void pca95x5_class_init(ObjectClass *oc, const void *data)
@@ -722,7 +720,6 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->write_reg = pca95xx_gpio_write_reg;
     pc->update_pin_input = pca95xx_gpio_update_pin_input;
     pc->pin_count = 16;
-    pc->has_led_support = false;
 }
 
 static const TypeInfo pca95xx_types[] = {
-- 
2.43.0


