Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E852606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Do8BLAuy;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=pQMTNOmI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdY-000625-8Y; Fri, 18 Dec 2026 12:20:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdW-000614-OE; Fri, 18 Dec 2026 12:20:54 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdU-0004UK-I7; Fri, 18 Dec 2026 12:20:54 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu03Q4112970; Fri, 18 Dec 2026 09:20:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=AXeiycr/xUIhm68z03d8LJVOtEpasoq1UWnV92QUl
 jI=; b=Do8BLAuyPY3EWYhlQdrqspZDCzV1x6DIbyDhAp55ajFbotwH667ksL7fC
 FAGzD7DUFBIPSb2Z+tACz6PThJmOwma/MakHknqxsm+1M9CWV/i9HN1OS1+oJGXt
 E2G16mdXulIYudHF9ts+W6wVAC9CtaZ4TlO5x7CD1f1wipnAuK8z65VZwYCblo3v
 iFsUDLYt1YBtOjOwQcbeVr/puUYJX/lpRkRW846bV2NJRoDEq+ADMOQGC0A28wfr
 m2S+RcYiGCN/CHdpfEieBPSOMR+QzUrcSBbHhiI6X2UWCMLYDpCa2zPpbVxKGhNX
 9N7GDI7PDCbJ5aLzu2lEZQPnwUrmg==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020096.outbound.protection.outlook.com [52.101.56.96])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkvwr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBTTGjDqvpymh/9HrtM3SwA+ii2/xdN2MJ//ALtcvzXFhSjBeilTglht90/5SvRi7fY78sn0jP1wSWpqhUfs2PIg6NGpiXbAa7/oZM2v/gJpASltFF0+8yUXzDKhD1lgy+p3osjjWj5tSLryD94zCsy0wrGly5g90wfS8OOzHq3QoeoRE9Nu4aaxzk/kUBuyKJQPneYHMUzdDNiH1wGQqphitDW7clif3aa7CWwWHbaiv7gh1n3Dnf2C02izE6kQ8azR0iaiUVfxOdne2zn9pCUpQ8uGRLFLDC380uM0tZCR6szi1ezd41YaAcW6ASIcly5qIAb6ObUulJcd0CW6Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AXeiycr/xUIhm68z03d8LJVOtEpasoq1UWnV92QUljI=;
 b=XNP+alvio/u0GD88ZEz47HyPTbfhRmuHINC+IT83khvq5vRyk1Z+OgKFyIcU+OZDpcYzmpSL7b4+/kJ1Ur/hkhBUrRn4C/gsmPpfOz7h/ACghKyj7LUH6QG8XzILl1Z9lOZaR7j74dUFNXdPfvnODcBlD0PfNE0IDgYfFcNAqnvn5HA4thHAHe8Vx/UdvHSkNICWE9UQy3MvuK2NVoAyfFBONfAvpzH6hnj7jiYqjNIthA270kdjj5PnaJLOmhA1ATEHdPBLwpp6vhSUCpDe53gp13cp6hi5v9Kz2Wv0mjRCYC+XfaYu3auk+Ijj5DUremAoSrmMmAZc1ahikgUoJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AXeiycr/xUIhm68z03d8LJVOtEpasoq1UWnV92QUljI=;
 b=pQMTNOmID5QmMqKJVmFBWuxy1zc7YcA+Ujh7j4xObkyyeN5aGixofYUwW13jGq3tii1/CJ8oDgbFXBxsGrrmZW/QlYxBp9YVBJLT2y/N8hDOtdSDghlZwj+O9r0CHOUMZ1JTcWQHeDG7UQVZLgitUf4S1ibUZ7p7FTheXw8O0fpUdWmYx6NaqXd3n7mk6vefEahU5n8UJd5XjJhaHpd+PrOoxnPIoZYifxaWlgVIKOkzSW7XeJL1uRJVGasyOzhqs+e+6TdV1MLdQoEjpj4r7o6k8L1cYaSauzRZpzYaZe/RNzwvEQj+54YEyBWhh8LDZN/6FFmzKQ/AdF6pqGiw/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:32 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:32 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 01/29] hw/gpio/pca9552.c: rename PCA955xClass to
 PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:26 +0000
Message-ID: <20261218172024.793692-2-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0382.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::14) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 3048f910-e0ee-4b40-b13a-08df5d2b3851
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: xBR/fxfPb0R6aEZBnLCFRvjjq1kUWrwGwvZAILxayNh5hFAf3xUj0qonyldRoYaG2aT5UsRWl60pRtuRIaTDKVyK4ly3RmVoVj+cGTypiw5xG8PoI/gRmSJkCc/iab9+B9BxGXC7oVQI48VKO8EM2OV6fFUwh+GA3GMqkS7bT1L1l5PuRVFZqUumGp3rA96NoWL/Uiuy4I5l2XGAhvFiB+PIFk2Gc60QiwfDt7M54nW9LroiHc3vjYa4VAYEi7t8hXxGwrqMxWzRhKqgICMc9RSKQVyeDNc26PmGIBlAogwUQFlUNDYWKN2THYtCnC0DJACRaJ8XIMQM1tt+G7FO3NR0A+GPjPEkyE96jGGVM0HdbaO3D1FNlss569EvLg9mV7HZu11/+qiuS+rJbskpNhLPP87vkY69NbkeIwYD9SgkHVYk+zhkGWui15G1gPRvrXYz6DH/63Ir0KbTB3accbXXf2UKNd/sle3WXPMmBeFDQqZ43kWdGtHY3o6Lc5f+4x6GD/BLiOdVPvDKsWQwcN9R9b0qMQMkRGDQVXCyxCvBtxE9HAn+Kq1jgI3YWVzlLEeTwxd8DGO1S8qlMM1/ug5qSYwumpseagVy7Ofn5BeRZoNKjUZG+JT4N5t5euWvung9MKLO5bvK3xcglcAZxeCZEloIgrK5uvcOKaDnVN0P2pt3m2w0NWCskEARi3e7L9KikXfR7wCeRCl/187Xe73llLlih+5V3F5Mv0IoL2RQr7ASEdDBe9Tqt/uxFXSr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MCTeW7EIaXnMXZ092tvz1I7295iLZqomJzkny3TmtxOi+hnKR2/PgzusoUu6?=
 =?us-ascii?Q?XE2HwCv9yTt8amT5Xx5VV5LBi4/PHEXq+E/NjJwWovaSrz8xzfQcs2uCLAVd?=
 =?us-ascii?Q?MVfhZU90SffY4XCLNkdxCbO4QHhcenuUJTkqmzgEJxxwFsz4UoL+RLkDAezl?=
 =?us-ascii?Q?smDAnSDFWa84JN+kdazdP43VBXG1714c1eCBK14jQ5fIb5bTjce+lTbx5JIy?=
 =?us-ascii?Q?1RPoX8Gf8cG+ja6moln4P5mRynL/FJkTGQkMlKn3hyaTJ75xgpBQYIT/CLov?=
 =?us-ascii?Q?Ts5q9gmIN1tt+JY2ySE/SiEyGB81n+NaeISvhHbeQuo+o55Gu6cALuunY2iq?=
 =?us-ascii?Q?TGvIbGQQKeNTgb1hJbyTZqwl/Fx/hMXNf+Cd/2UEry3xq349vF5pKTC5qMYQ?=
 =?us-ascii?Q?3RsEBHPt/95u65DzvMKHD+mLDyVyzaSvV+0HS2MggHDlIr3qdg22+BTtJmXX?=
 =?us-ascii?Q?WBryZ/X60eZRjjhszslXMMR+Y5YdAnpFpLbW88o7O9nFnbDt9MZNE91eT3Cm?=
 =?us-ascii?Q?EPM/MGzqvayyLWRD4sp9sbd5Q0De0HJ3u4jMHNCdY45DSQz17hbfwKdko/KJ?=
 =?us-ascii?Q?CUOTIJzOPO/aDSBADtO/LLlRXsu7hurNd8vWKfky1Qpj6RYCqcGa+7bdfpsf?=
 =?us-ascii?Q?kG678YvvUJEKlbSX+0egpp6w7JH135bEtIUepb1BmDd9UD3Jy5DVh3YmB5QT?=
 =?us-ascii?Q?F45moejP6/a7xTSPplMlVUHtufgNs2fC5KIp1soPBD758nFp02ccfXSYJeXM?=
 =?us-ascii?Q?q2wglRkJGu4B6EizrFPuKTU3TZAlja+ZsmH5Lu6+6hZviquWHyPQXtiPTuzs?=
 =?us-ascii?Q?o+Hplx8CyECbi9zI5J0MrOhE5+z3ha7N3opoUZk7FimEJzTViP6H9xtRlUc2?=
 =?us-ascii?Q?0StH0DFLEhGJ1lK0gx/+fw/hM+CUT28+QRJ5HKGzI+PQUzERRCLtpwHOI9+M?=
 =?us-ascii?Q?VcxL5cmGCeVhxp+vj0VP3RnrqmJbsy89qeIQdmi7JLfvhFzoBgirrTLqLm/U?=
 =?us-ascii?Q?q5uYAzH2MAemAC5DXl04DsUA5RXX2zvslPmYv4xeSOOBrIHLTY1kXuNFodrv?=
 =?us-ascii?Q?LsyP32K7j03PlAvJ0mcwG91DLkKXHZrvcTN19Nos0sRM9qzVygpCSyJWeUJv?=
 =?us-ascii?Q?m0zxWQyPFUbFSWmtKmC24lwXMBmT14AqaClQkYR6CXLZIXIQbPdjCp55sKqS?=
 =?us-ascii?Q?YmV7S03e9zBj0UkezAUsPMuarpE5IDIZEv/6TYhKrHKFxFMonVIuP+bV1h9q?=
 =?us-ascii?Q?dQzxELBUFZqgtm4cD/kKek4OXQwi5WuSMpxyPmkTxwNS+3yvmwGipfBJ/HVY?=
 =?us-ascii?Q?CdVJjbVNaIteiFsfT2xghH65PVBr5BXDOLH1cyHlYzMguO5yew4pCugn7N32?=
 =?us-ascii?Q?/uS9z1PV20JRGua4UYziu/64jtDPpNS5EHwVw4Y6HiOaG+ouVJSg1eLPqOB7?=
 =?us-ascii?Q?lXx2LmZq4Fo0PriU+DrRGQsq0LDJpJu+HPIdr3XiqbqPsNjODWSS1VEgj9lQ?=
 =?us-ascii?Q?c2pjXS+tHcWiAMhOi13NKjSZBOPm0xP+g4sIn6pTC58ntKmc5IrCcfyLiqWl?=
 =?us-ascii?Q?qVwekIET0Snt46Rx90bKBcFKUyCflQMwcgJiTM2IYsWZtCLnJ8edNduWkyzd?=
 =?us-ascii?Q?LBZtstg/en697/ggYa7vf2QyK+5rCu2i+w1HycdWD5BTVPcdFeLyAFB/pIyv?=
 =?us-ascii?Q?QvU36khD/FG6iF/g+NJmea+wuN1OvNcqDRlEbbK1PhcBPGlr7Q6YFJ+5+cip?=
 =?us-ascii?Q?ZxsDEiXySs+FZ2Jt+2DnZIKEvQgj/NM=3D?=
X-Exchange-RoutingPolicyChecked: FCqQOLR6RypQyQKv18Nyggz3Sl1xrT5lq0Ii+8e7D0ru3/doh5DQ3Knt/UE3CkLXUOXifSn58CS28XUfekY+ejVEu60syhe3M7mSNLegnEr+6T8mW+rktmWxtPeLJBxJJt6ZzITRXCR8ED93s74PGO/BW4MGDClGzXWUosHdbHWkLndLS9dUOR7NoF4GMeVzex5nySblofiZXKo/IxXUzatUzaSuvhBS46DKyB/6niFZkMxDW0KOYMFTDKIgpeRFPlczCEPuVEYtoKyX3lLQYMytHz5hQ4VMguBj00YtDKIUqYmOAbDyEozkXpSj5E/pmgsBw3N4ido8kN4HQvIxYA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3048f910-e0ee-4b40-b13a-08df5d2b3851
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:32.2590 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: baw3skQaTF/s2hORfvFtNzoN9wQzQBU44a8WvOH3jg8hstwz9W8z58fwF9i72OBivhtvILfPZuquYF8nWjJZt/tYDMKtMNUHRzNEnZEYOh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXzghP3Aar1qb4
 8rRLiyjSKtE+gGKzNMpuyj5kreXwVRoR/F7o4fCn9PI6FlLILWObEjkJgyLV4c9jIVknGunhdi4
 Ay2WfYK3Rf2I2uDDXWNUwAWuu2/kFBk=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b256b62 cx=c_pps
 a=NO5CczpcTQW1gtzKHD9VpQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=QczeebyPFq4LWPfDtqoA:9
X-Proofpoint-ORIG-GUID: rcW4SZ6BuwGS5-kLHD5rT5GB_z17h8Zt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/UbaFFJHXQ50
 FXCmV77Y3KtUQ2hClRDFWxUPJWUBq2wJWllz3hwPNx5fbs+soGkYAn7A9VXSt6Wv3bkeQnV4L3x
 RY9wnueZuDdaQRNT8j/4DIAthF6MSTeke4VZRL5YkvTkj4VP5UMmkkoZ+A5/88nQdOGMCsGbSua
 KYonCiUEcHW/x2Awo7jqhshFqAm8QySWnqvkaVyh5LWJgLgeZSWSa+NbGnj9MBzoetXiQeCDw9e
 sremNdN+ODOfaVDpfVdd1GcSNJXlTiF9uVCKmaR4JtfXj+Dyz9xSsUrb0MIcHhvnoUetEbxKQ/4
 R0NvZiZkAw72pCLYaXHyr8JsXsMlW4YJBLQLi/EVHFEYNm1lW9mPCoxFr7IDfyJN6RRkUY2LgGA
 y6VbifNU3uOzkRkxpnyaY3JmvgNTSc/4Kn+MV6LixtDtFomyd9dRrUvSXUzqRPRBLHkxXpOa6mi
 LeTAPYTxLyXPB7Zef6Q==
X-Proofpoint-GUID: rcW4SZ6BuwGS5-kLHD5rT5GB_z17h8Zt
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

This is a better representation of the chips supported.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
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


