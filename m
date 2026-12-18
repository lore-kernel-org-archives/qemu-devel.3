Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595FD606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Q63J/PqT;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=nrhVmgQD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebe1-0006TE-La; Fri, 18 Dec 2026 12:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdx-0006QF-7I; Fri, 18 Dec 2026 12:21:21 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdv-00022J-Kq; Fri, 18 Dec 2026 12:21:20 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuA6W4093188; Fri, 18 Dec 2026 09:21:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=nDshDesCVrdtu05lRiNaORkHzRPvmgjg+bcpueK4M
 j4=; b=Q63J/PqThMOJ4mr85d+UpLdrRwfXrj1YK4JfNmdCilC81lVUwGZi6MnBL
 4KGLL0y/zpOd0/FtLw9oEdCOPlhEmi1SWFBmhtxGZk3h6vxZb8wonCmv4BMQB1MQ
 MO24YWiCMTmIoL0N4BFPOZSbd7WdUyArPdEivW0e+Da/W4gX0AjJ0kVWZ6MIHil/
 jOnqf6VLsQ6T5JNSlowTzjTaaurXnX1OhNqvFV5dC3XBWMmkm8SRdY6+X+IsPwJt
 bqSba8lh9jTm/AG58xWemuoZE3I/H4y4i7vwlUNMc1f43kXDnbA6HoQQKTfBOIS6
 4TAOmgfoxflKU0LXII6UDf4GqpPPA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023139.outbound.protection.outlook.com
 [40.107.201.139])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm35nw7c8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CQoM6s0MobHYE8oEjxikp0jwsYIsgchI3uoVIc/vAWiwg6gkgZ6z1yekcba7nmYX4pbPWgfFkhPxJV4WOYCj7I95PS1VWYDRv7kLKIehDwsZZOEcvJgtuIYXe6uHiZd11GfVzT+TwQJ3p+SAbl8ILi0HDVMbu3UaphyT3p3QVfge6DQsAT+m7eISIu4fmLIM+aCRkeywKbiFSR67vmonf/UV1VzEVaUPOFDSYNgLglfeDImh+fTTjUMXy8We1CdVzRKwCQhnyuJhpzAgixlUIpYwGVl4DTqdbjCxJoBBHMK4q/6Eak1dvfpRpQ0qjxBkyuadlN+g7HP+YUBAdVWmGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nDshDesCVrdtu05lRiNaORkHzRPvmgjg+bcpueK4Mj4=;
 b=uFSydawUc0TepbACpD3/g7p6f2CtPok+DccQLQuGvpHHlvBBbESYkMJrPUnqHUah0w1BwQHREehuwZuvHanrh9Uc1MtZfR7+t9QZpNN9HQMZuo2NYR6aA3MnJmayd5eM0UfgJHk87lpXu88eedByvgngD6PtTcR8GDdLwxmgKJXwhVfnt0OLjgaKbOwVmU/UYBpJD7CxYae/T/yFDyGNK48nDlDUoMG4ND4GQ5K0g9wwHWFApzFW2dGII/cKzaVhj4L5ApZLkqud+bLlcLJE+AEbefjWnCNhXh2Af7FrtBSTgdozrD8nsJE65gI7jf4T4EgaHm3xmhSNfSuqjnLkkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nDshDesCVrdtu05lRiNaORkHzRPvmgjg+bcpueK4Mj4=;
 b=nrhVmgQDXzz8od/R3GtWwY4mZsn4Uroe8lhBxt1yjvgnRCR+L0On4AFZxyly3eiFomgZbNgm9tFPS9Tdhar/rP7X6+MZnfpZvkINHKpe8FLQCC4VxNMtjC2QQk/oiOzCVyIrt8kIPe029d4yi1xFUEkDwfb8h7eYAGiump1b/PoWt+hBjuqG1RcMJXQ/HGRMcDa1rnC6PCwRIbjlIIxkTY7/Vw1jZFEESuVtjcoFUXUMFOB/PatpplsGCdqhFDxJG0b9+YhAeVVIm5U+oNpRwXbTIaszHLn0CVYUuYiwbi0dfl68I0+i8GC9DV6YYXrMLXbmJ4b6Sad7lM5aH20rkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:02 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:02 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 09/29] hw/gpio/pca9552.c: remove dependence of
 pca955x_cmd_reg() on has_led_support
Date: Fri, 18 Dec 2026 17:18:34 +0000
Message-ID: <20261218172024.793692-10-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0320.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:395::28) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 41e60449-f866-4ab4-cf3a-08df5d2b4a74
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: H594MJF8LPXPTjuC0wzBbu8kR4z97HwztjbGLobU759teO2cTk5P6OGxFC9eu8JWY1HS4KJuLCDSIszY2i46ADnHLX5hbUNCmNpCWHMtBCfPEnmCKaV11kFSyRFDk4gSkt2GRdSfpVq/tFT7yom97+wPiDiGXzgjDiWOwc7uTTLYlBgLyaciSG/95K+NTE5d8PbJd6KeUrpRJpfOj4tsyoRevVR1mffwxwo1rxtn9Cjd0R2bUSG2p5EWTX9y9axupwYSqYRdzsHCcVlVNUJZdL+DC8JUTaEzinLIaWbqXD4aB7QXnRwgMVFIDZ5uVVpn3Qa8+b7FNPMoXdMeGnFZq81E05fgU2SDiqC4DsTEX2C+hGYLtI2WmvGumShtAiOdwkCd6fHhf7F4Mi1A4NJlXH1K4VyjNzJpjU4tgJ9YGfDOzgMTC6yitmgG1/JCHNybAl5QfY37kxqMBCJ9aET4E5gmaeIENm1vTyobyoXnJupkofs3nM9pMb/22a1Hel1ILYCzaLhCrouAgR+uqQH/kLMJAvBvFzEXiMQNSMuNDvLTGLSG8tn0cg9XrBD+8clD5klgiQ6pXzhEl9Y+AZhXud8R6PxEt/ZYPDZDfCoZ9pIlJPe1C+3K9I5SofUL8GcUknOhMZij7lvgFquZ+/6iEZFGcIiho1WUlIH013MoVm4mX4hVoBDmas1jQXsYgeNU9Fxl5Bo1K8IVE0bMi9ftX5OdLQhOKMAjO5uMi+N/NtW/cHfnPivYRvRae77tbHAS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OSURbENOZagaZqxZ+XuQoQde+AnUFDHmC8+hSV0bV6ks6UozarbdVRIPA1xD?=
 =?us-ascii?Q?mlGR+pg5HaNHXx5Z3ulaIVIFPRfYXQAZg2p5l6kyze0tkHMxcpOd0ZPcvJiq?=
 =?us-ascii?Q?pO5arTXwCui6Agz5zv+da1/aTRD61oS18l/U2S/ObEbIAsma88SU8vAEyf0Q?=
 =?us-ascii?Q?IepmLB/eiAMSwzO/TXBhuD06seC/AmNojDbkmGVMluvGqWlKeALS9jBVmwqq?=
 =?us-ascii?Q?GeM/kE37HCTJMVZG7c0t6ycTy9zb4DzBGKrReTMnlzWQu1dFtIb2wD0m1s2+?=
 =?us-ascii?Q?ZgyIJrIJm8XfaxaK612nHQ3VUFJSHWLt420TpusTvWARNs+YIBAt4B+dziMV?=
 =?us-ascii?Q?fwCCUG1ge4rvKZk4YhkyWNp6gREwmIQSve5c9luMof6kh7cK7zM0/04YtJJE?=
 =?us-ascii?Q?5RMHvyG4n0Eoax19CzzNROLuc1W5sDeqX63qC5bYkMEyZZaRZpwQdQCD1xKD?=
 =?us-ascii?Q?psbwzUwl9X6xdQ33SzTkqaE3FZcemBgbKjKDW0XJSPSXiwKeWWbIqCKO50RK?=
 =?us-ascii?Q?l0ozoS0LiENHEZO5y+rkQi/LrggNSnKBBIlad4uu3g3w8j1d+sjvOsaNNCva?=
 =?us-ascii?Q?zLOYlHjN2xydw+vSiYtPetVLi9b+UyrXX2jmcOeGBUIRgqqkmAQY+WcSewUh?=
 =?us-ascii?Q?WO/QEw9PryFzI22a34GzlR4Ng3QAbjo2LbPSw1GaGBZzcY1WWW5QxYrBWyyy?=
 =?us-ascii?Q?DFu1LsxVrBK1VbJZcOrJK7rNWBflj7m3mvy1DdJPHTj9ULNdkhtfmTJLeiJX?=
 =?us-ascii?Q?DWfnjy5wTsJSZTcUQn4ouRj0OuS7DWjOUcfcGtCjeyRq+Hv0oTPUBRN22euN?=
 =?us-ascii?Q?1xCt57yqy6fMRO5R8S9p4XJ7JqVo3Sy807wHhW09P7NYWdlerWPFOYPYHKIi?=
 =?us-ascii?Q?vwDtAlxC+NYfbznZD/b5jcJ8WHW3KpkRmsZ53MYoEu4hHaNTyrr+x0MPZBbO?=
 =?us-ascii?Q?9BkZexFtGMkjdd6W8f4GNmu/2TJ883+xvPk/uvIRvYKWNgUNGRwLa5XOPaDo?=
 =?us-ascii?Q?dJy2qYSm2EI6vTsOlTNbDjrEkmdw30JClTEpMZKF/1ljBuh6FVgMltqsD2uV?=
 =?us-ascii?Q?LlZ9IlPqMJPyAfzf+z2KO9R6WHczbUdDvgfw6ZuJQdkYjOTFIHo9DO0wETSh?=
 =?us-ascii?Q?MOfSOKy6l6LO/fNuhLG9TKsSVw9N/xFGjAieVKlpd2JVC71kNcDWkIfojVBC?=
 =?us-ascii?Q?EE1iuSyXGadfRzj7LXPuQpZ9Ws+jaViM5JEystjeU77o09APSTh4n4+wQhtX?=
 =?us-ascii?Q?YzxDvT/Wktie8VicrvQFolN0InlgWQd3PhxE3xCjx6AI5fOcYuUxAuoimLb0?=
 =?us-ascii?Q?hGB0ziqY31zQMjZVmgh3uHoLwiF3x5MqDvBP1WiZSwMcjojmOP0Oe9ZzAPDJ?=
 =?us-ascii?Q?JNcRQ89vjBiWFTaBuqwdVRpo9gf5l5HKHzvsY0VYoIfDxPKCGa4bgm73Fm3e?=
 =?us-ascii?Q?YnF9GN75lgjxgu2XLNibiX+r43oO4UR704Ih9OCkuwLmusq+Ebq5tlzEbA13?=
 =?us-ascii?Q?EXn2h5JP1QfoiKE1tcud38SHedoBw5XWbVIwzzRsmQHuy0ELMJjh35gLFNvj?=
 =?us-ascii?Q?7tGIbv6vlHtBQQqZnySOHLXb8UHtrOA+aSdzv9niWkjDjsxFcD+OijViP1aT?=
 =?us-ascii?Q?anrFA7oC/XQ47MXDOIHkzAo9V49u865N06WoOnrAxbLq+lIFczqLAPXz2dhF?=
 =?us-ascii?Q?c0t+6raYB1ybvwluE8ylCLQrdmJrGx+Hrnz/osfCT4B29KjXx/24lEHVZFEP?=
 =?us-ascii?Q?JyDUxU8jO+5W1aQxbhWkIsPjWgGn10c=3D?=
X-Exchange-RoutingPolicyChecked: eczlyEMRz7+6UfuTqxbQOll3F3lbKsmhoXrCdgyk6OHwgIdMnOY15yQDb8xmnBgXcFKQc9Zhl/6ptPcjpWiD7qPDhE0jaxfR4kO4plbXdmSCm3xj41i54hQoJOPFOcW1S9Rkp5qy572Qg8wo4vkVe7qlAjYi4efp+S9pfzR/DuOV43smj8EuGxxTUtXRs3v3hJeRcI5C9SwKkdsgizZj8UgNrp2UhnR79sOD3MZXofonLMjzPB4c4Lt8gr2rD/4ghTjdvg5v1lSUDnHqM+XbsTdDmzE7zQirr/TfQ43o53z0G3t55S2H2t8eifDr5phVflD5lQv8F6BdgPHGu4HgIw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41e60449-f866-4ab4-cf3a-08df5d2b4a74
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:02.5636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pmlGySZ/5guuW8CCiEzfWNnAkBmaHlmklL8L8CgcGMikpc3/a6V0ZhGFXemjGt7+dzPv7G3GkDECvHXfq9hQ6L7U7qlLeDZGPOQ1HZxvV2c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX1NdeNpIXX+L0
 yIROtQsZrnK49bppQXTOw5+ZqE+OhJXC73wAKcVkekaXg05OtHkjhPziBnqlY8IZAe2UdRdzMy2
 yuainPqKilHF+B4LKzu3z3rSYZBtj7cKrEdUz1knqs4wFJs2dFeOE/nw36/rzGsrKH0yrjVEQYE
 5lk02rx2WUtPMhRskFk+aLNHNpFBYaMj7iTMQ7V/W1yg/FZd7CybtC0VpMBXGL8TU8eXXSeZnEJ
 8SHSvZKWtEMWfDkjXJcnedDreCBfwnnUdG9auX/KZiHUQN2nhO41jqxHWoEWOKY/TkS+7fgcgtK
 PZBlzkq8rlErm6RPubZgFPl0j7p+/4q9w3XxPenJGmRvOGVhlOCjLwKl2t0Jz21kcnABC1LY8Wm
 ft1CZPkWLWQQDNuNUOX7rqyPrVzCX266gVyG9pI9SNeFtcxmd5acFwQTjWZXcvnIrUnymYd25lS
 nV0R1xp4ZG0SyyMuZSA==
X-Authority-Analysis: v=2.4 cv=S+9MU4sP c=1 sm=1 tr=0 ts=6b256b7f cx=c_pps
 a=3S4Drl1XJvmPajLigRaLYA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=ZHbcQUlfrMRJIjnk8XIA:9
X-Proofpoint-GUID: IeyLfDeBujGrhcohVQL3sy825uFJK7ye
X-Proofpoint-ORIG-GUID: IeyLfDeBujGrhcohVQL3sy825uFJK7ye
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX6pGMAcjltum1
 pE4r18SeQnFRPq7yp6fAbGGlBtrN5+xf9b41Us8tWW/7c1hKpVOn/15Rq0PEjz3Pt2PtmY63Mn1
 WDAg8QSpj5vfJ4WNyK/0Z19fnDQSSBM=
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

The register mask in pca955x_cmd_reg() can be calculated as the next power-of-2
from the maximum register minus one.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index c5d37ac7f6..e147385a69 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -280,7 +280,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
-    return s->pointer & (k->has_led_support ? 0xf : 0x7);
+    return s->pointer & (pow2ceil(k->max_reg) - 1);
 }
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
-- 
2.43.0


