Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A504E606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=m3weK3Rc;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Lw7q+2cs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaum1-00068U-VN; Tue, 08 Dec 2026 07:58:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaulz-000684-Vy
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:58:24 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaulx-00053I-78
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:58:23 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8CQAga1533311; Tue, 8 Dec 2026 04:58:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=pp5rmJ4eZ1t1M
 2rTVB67ZrZ9/aSpt2JgNXr9pquXf5k=; b=m3weK3RcjKaRQgSc2d+rwecK3t+QN
 rtogf/jPP0iXYd+RR78vPRVxDg6+4k+QC/abMmX9As37aZQREYy7zXc/ysiv0rHT
 AUU3ENa2ZyI/46KnporDSzCCfC4DzvG8liYV4kIx3oXEAd+xBbXAKksoiu28CcEA
 zuf4Xq4Y4TLuQCVE/rrU7yeoSIIX4qjbiq+ExdrH0Dq2dHJ3WzdNadCzJDUB6Fr1
 JC8e2l1DmkiHPRvFiaZGpQUJnpjBIgC87PzitBzevjcZkVz/JersSZpP1o36FnQD
 P9fJVaw6VRDspqyE4Dbu2cAOQI8Br1WF/ie4h1K3AEie377l+jshsq9yg==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11020079.outbound.protection.outlook.com [52.101.85.79])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk0bcq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 04:58:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XCAd3ai7IEtO4K07DYrmbg7O/5ZaISpngUmZw5zWgQrKmHVFqYG3QARy/Cjl/m5w/eLl1svPozy41FnZjYR47u71tJLrecAHehAfCCt5c+G8Xcr9a5U3wJ/gEaL0XAx21T3iY4VzNYIqz1jloPYRYTKTrij4+/xs/ygORe4x+ZqYvwMR9BLFzkNa3GNW2/q6UHBGglsTPK9eF/tkHdC/DoLByeUonx3ispuPdXIYoixpx8HKdAT/EkwRh2cqGE1OlasU7HTk4HXdilR+rUdm1iXhDFPgaD5YJyOyJCpNZ2TttiimLl+TLUFdBcHl/zEMl3mWJ28Mo7yJXDPG4Tj5Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pp5rmJ4eZ1t1M2rTVB67ZrZ9/aSpt2JgNXr9pquXf5k=;
 b=I5wjouuR7JFrvy4MfTC/W5Z4CR3VbLdbb0AFAVX8pp5Dexp4ZAZtTuli8oskhdscsg+lFuCWrQjeZEt5hDrY83Q0K4JqcG64Xm5k5BILH56C30v2xxGVJhCZhNU/BanOf5uP9ndsLtnIJWl2hnDSR1+hbcc6BzUKzuT8ycvY6esqE3tOGejXJ8ftqFarOzrSc7E32cX+MsaTa3jqZxIIjPJKs6Zkrd1V9JEDVEIWcSpmXKp7QPgHxjV8qFVJON7th/eHQQQuVCldNQAVnwu1/7zGRjCni5ysPA8ZyCR6Sl8fOcTQ05pNmT/sdbghEQLYqLLqMB88W3TI+CTW1i9Bcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pp5rmJ4eZ1t1M2rTVB67ZrZ9/aSpt2JgNXr9pquXf5k=;
 b=Lw7q+2csuD6JQE3k5ET2CJh0pqnb/Ce0OSicmTTzEo97eCfgzruN26FK1DKS77WtptRSsQUEdHkKRs2WNJBOaiJ/1AFc5Vy6nMPibAuVCM7kNQWg66aUTXYTFJKzTBnZQwRoYkQR4bsoVkSqUVLdCH/THHPDvXGeY0GnSuyOlOzkUpWmWFesIMgvR/XL3rcbzI4bXr7+VfraNMfZV5z5CLXNfzDBzVUm8EHQvPz+yVXeU5scj6qz3/0MmQT3g6l59IL10v3kpPUtBMGl9QwunSKdEZ7DicczGM6FIdJZKnGT9SSv/4aAouqDDu7E6xsQwmxY60gnvvFNRdzceJycBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ2PR02MB9706.namprd02.prod.outlook.com (2603:10b6:a03:540::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:58:17 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:58:17 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: alex@shazbot.org, clg@redhat.com, qemu-devel@nongnu.org
Subject: [PATCH] hw/vfio: use object_dynamic_cast() when iterating over
 AddressSpace containers
Date: Tue,  8 Dec 2026 12:57:44 +0000
Message-ID: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DB3PR08CA0015.eurprd08.prod.outlook.com (2603:10a6:8::48)
 To PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ2PR02MB9706:EE_
X-MS-Office365-Filtering-Correlation-Id: 9895b0e4-a057-4a85-5447-08df552aed5a
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|6133799003;
X-Microsoft-Antispam-Message-Info: IIIclZwsEdUsKO3Q5nBXFw78UAjAH2cPAyqA9ztlCNNUptbU/NJqVKIBrDYCOaHSAd6Vcb/EwHBQJRO5bdeAlS076RSAd4NkTa4LUbSQg273j1ITunxfeL+ZlIScGcYrb8ORL82+ouNp1n6MuCRhz8P+hQMR4DMXZpFAEalIobQrJfs0MV8KB0HyMeV/oHADZjAQAqGweSqxNMfHgAeXuny/9xNjE9Z3+FQQD31jN1OuHiWzCZaQLff2undeQ+dJyVpObxOQcHPUdkACqPVrNkJzVqX1kqUw4bSPhaqPl//Ef0ukiuED+PfPJKm2SItHjeEJ757DgOERtpupo919UwtgbFw2vK29z009Z3O3z2n8WlBsOJV0r6pGJInOiOORXBdjrZwjqtyxgHVDltn5ouHM1wpFihHDpdpsku0HEDkPj3Q5jqh+Zh0Qn8A6fpPbvfGQZX+8n7x8brs8NJYJfkMXYu66fAPTxwde3un502L8IwglPc02jjHB/jOipH1wOOYbR2SqfjtSKM1GhePervVkR5bzt+LS/5xHjIG4RFAyzBTI9mgkBc/ny2basbJzl0d1CizIO07mP7PhGjDrAgBHRpU0JwEhoqPVoi+XAXm+7zpwIPKUtl1xr5jhw46az9z0mM7idQ5Gq1kLr23W19PH47zaC/yIi7/icffW2Ns=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?N21RS00lXwZ9srVM04NiFCMGOrbJekB5AXQpA4EIwMQF58FS+blwCzputJhV?=
 =?us-ascii?Q?k0VJ3rNc8S869NONP54WVItS+uuNBhxMTMD62eDJqf7ngQAxTjFOeIEBsiZl?=
 =?us-ascii?Q?3NqzHCXJMvxy2zWDk+q1UM7KV3g/qtVicCwgR8jwAElsjaXlK2sVIZD5cKPR?=
 =?us-ascii?Q?+3Gr3jKp71tY570oyJa+ZLG1hDh0ffuqJkMotl9uKf/i5G/Bn9uhHLV/pn9u?=
 =?us-ascii?Q?V1C17Z2yc1VgpxguRCmG79jNRjyLPhrL86RmGjBKrv3dH1QqgZRshQADa31m?=
 =?us-ascii?Q?h7vpNE3YI8lHdF2HFGNVdI7HnzyvACK00SlAfjVViGiW3ZHFMvkNjXehY0mM?=
 =?us-ascii?Q?nUyHB8I65t1wKnFV2x+QWTFoMJ2X2IIbAvT/drCGz8QH3aZg6hLNr6XO065B?=
 =?us-ascii?Q?KZzXefSIKejIuCF+i8ZMMjYq8kuuzw79/DFAH4tXKzuCCOV1ZJbKmi+weWtL?=
 =?us-ascii?Q?bcrqlN4ePScfqt/8tTzGzfR6PqN26Cocdz+Dh8J87qPWgBbgivkNndlbp5+Z?=
 =?us-ascii?Q?5i4Vqpxi3liUEgRquvdAy1ExFnWO9X97drBqFv0buvPsziZQM14SLovUz8Xt?=
 =?us-ascii?Q?CjctTVm86mk9P3GkM6E88j9Sv3wgvqzj2Twm0Daxmf95a1hZNn/oQ22U7Lbk?=
 =?us-ascii?Q?3cLjv3mBq6nhGS40ntSmh0Tf7j+zqdRNiwlTGl3KhKtEN/+PfwCIv1Gv+xbm?=
 =?us-ascii?Q?OzOrBidXCAvTj/h3t96CBIeOS1Nh91PccvXXvUOYpEIoEiGmzOxC2c/mYrA+?=
 =?us-ascii?Q?SnBie9XyF9dWVNZZ+sMjNxqRtAjoDvzZEzZpBYh82Tz90BvNxY5JwH5Z9ir3?=
 =?us-ascii?Q?0sknJgHsPOgoFw+bcfnHQ87By8y1VFHC69Dw+gW3TI+C145jvv2PooIBJw4N?=
 =?us-ascii?Q?bbQH/KihFicOwyHFKKgvv/tQdVzu5vvAejMN/fo/1cPJfdk+G9OoTyZ4pJbp?=
 =?us-ascii?Q?bp7okDL+xtHhuzHjnBi5G7TYG69ANQ1SugJqYrpLUelHTolKNo1AJBR9Mqze?=
 =?us-ascii?Q?Xw5bzWHa5Y0Gvdu+BDKCW0vu3JLQXp9hhk/bGxyUDpbdZUlYIQqpONqNRqIm?=
 =?us-ascii?Q?39tw6UxY0CKvNDFVRpc8stE7zwIeuIRO55so/J6hMnbQ9zt8MB1O+P3boUbf?=
 =?us-ascii?Q?62gZM7OcXsE+F9QqZJjWxP22cuGKbwUn/BB9ptK6u5uVl3RTHVdJ7KZtbpQv?=
 =?us-ascii?Q?JY51CJ3SqJD6rAMuIndnTWsA+wzCcGKjbIujhKaa/oxrDdMfSuTlaF6IJPKM?=
 =?us-ascii?Q?PzUeiIsow/7Gw1cqppNOQ94GmbqhTwrbZoPtGschx0bxemHSP+gNt3lV6hTH?=
 =?us-ascii?Q?N7XS+CAge7ZqmXjdT+OyEsAB36BBNKdXmorITANC8QL6pcIB92KEmNNHfDwA?=
 =?us-ascii?Q?o6lzlEUBIvcY7yFUWMtcPmMfu0ditT0nVBtVdQQpqGu85+5w6pLkFQ3hda70?=
 =?us-ascii?Q?srA6YKq/bJxuDGtorLp0L+gx0gvVLVdCGQ74nL5nOn7KzLShYRn/y6V5uG3f?=
 =?us-ascii?Q?nz/8SM7FdgIR2hhk9+9c7RyqRFWqGP/+pbSrrAZnyLcIblSuPH5RRT1eNahH?=
 =?us-ascii?Q?no3EwUvaPtXY+wXfz3KcO0xyPGXL3NDXOuwVUQxT3WqTlSqng2Y6/mBdKcaS?=
 =?us-ascii?Q?LSqlYCkx0WLYPw2JbObNe8xuPut5qxIYHo+rVz7YG3fafv3Bn1pOV0YdV3Sh?=
 =?us-ascii?Q?rOu3gwTwZIokEG1z2ko1OayceH3vtz4HHNOqfJNHf3PKRsfHi+KLlT480Oih?=
 =?us-ascii?Q?IpNhHGG01ksFsI1Votxdi94itbE8iL8=3D?=
X-Exchange-RoutingPolicyChecked: UqqquqyrHjNWiagDKzP5At8dIChwi4C33Oj1SYOY5nz/MriSSzNWUp027qb2+CWlK27MEmZS5QBL0Pip6JCw/rJXnuw0Lw4Chy+OzqY4D4qR8ZaNoHe67OMTY0L3KS3dGcfNQgDOWyKFaAxNEaRANw9mk0fVO5VatbgSpmwVBBUI5f/IoCXS7caX1HrZRrBk0H0Gvy4LGJgdFV6DTnKjLgZJO+HBh6BDTKnxCnZZGYBgEPXIdm8qFdHauPUVQmnVpmcnwWobDsNE1UvEtGVVSpZpXBF0j4uM906qZLlxD5LMDkxX46aF2i8htUzHhEUep8BpOGM9XC35nlalfJ/q/Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9895b0e4-a057-4a85-5447-08df552aed5a
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:58:17.1832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xGhozTpgEmad2URj+BlCZk+pWsfDusCNo37zuQPZYvUo1WdhJThvzObyrl83NolRAhfp2AEuHkKELT796TJqmUDlFwi4/qD//GGKFCUTqLw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR02MB9706
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b17feea cx=c_pps
 a=pMGFFt+mz1AFwwggCsQ+3g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=p0WdMEafAAAA:8 a=64Cc0HZtAAAA:8 a=QFp4axRmTgqv5RRtWPcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXyS/IwJwJquCe
 xJnn72VDE13pp+zz+zR+KdotbcjWEKPHf0ZeciSaHWEzdXLUSxd+1/zTZsyth7od26O+IwthtDU
 7Vk7KN7eQBdIZDtDWlLslo35aUUEmE7agrPPlHw9lIurjLCloLqPpShcczP/zVWAMi0tVaL2iq3
 Ovn6Qko0q4tPIpV6EPrKGARLGLEFAU+RP5W5oz+qz95COs412XG2r5ya8umb0WUYBclFFxc/Jar
 baEG4dSJMp92ZVEo4Xpw68tiFUVPnonREMXXbt7RiMZeST3JfD9Kj4DUikgK907BKBlJV6hcgGP
 7Fj0K08yr7jOX2ZUEeVXCRSsfVudddKRz3OfERcz2xnTLxYQbQR5jVWeSc70/poA+GXGwuDLEjS
 MBHZUrFRsr1hBqhNA6NGx9kLpFbR3TMyirUeSD9glkz7ATTBjQFjZRBeMVkeghPQ8q1pBnnLqKM
 mk/nDQey9D2V3O2dBTQ==
X-Proofpoint-GUID: yhpkoFF9kvsFG07z1O41hVNA49GNN99J
X-Proofpoint-ORIG-GUID: yhpkoFF9kvsFG07z1O41hVNA49GNN99J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXwVNAS9vzEQIU
 eWgCU8S7tupbf0R8SmzaM0UpjZvJu7+mWHhCOnec7SkYvXmvKYsk3mu0SKXuZ1YpTXHfgcNKsY1
 BblNpDBNTnt6y+mLRm1UCAwz4c1J30s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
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
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a vfio-user-pci device is added to machine followed by a legacy vfio-pci device
then an assert() is triggered in vfio_container_connect(). This is because the
vfio-user-pci device is added to the same AddressSpace as the legacy vfio-pci
device causing the VFIO_IOMMU_LEGACY() QOM cast to fail when iterating over all
the containers in the AddressSpace.

Switch to using object_dynamic_cast() for each of the AddressSpace container
iterators in hw/vfio and ensure that the iterator loop only proceeds to use a
static QOM cast if the dynamic cast succeeds.

Fixes: 5947f69b6363 ("hw/vfio/container.c: use QOM casts where appropriate")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4851
Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/vfio/container-legacy.c | 11 ++++++++++-
 hw/vfio/iommufd.c          | 10 ++++++----
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/hw/vfio/container-legacy.c b/hw/vfio/container-legacy.c
index 50ca5a3a7e..586fa50ede 100644
--- a/hw/vfio/container-legacy.c
+++ b/hw/vfio/container-legacy.c
@@ -622,6 +622,11 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
 
     if (!cpr_is_incoming()) {
         QLIST_FOREACH(bcontainer, &space->containers, next) {
+            if (!object_dynamic_cast(OBJECT(bcontainer),
+                    TYPE_VFIO_IOMMU_LEGACY)) {
+                continue;
+            }
+
             container = VFIO_IOMMU_LEGACY(bcontainer);
             if (!ioctl(group->fd, VFIO_GROUP_SET_CONTAINER, &container->fd)) {
                 return vfio_container_group_add(container, group, errp);
@@ -640,8 +645,12 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
          * create the container struct and group list.
          */
         QLIST_FOREACH(bcontainer, &space->containers, next) {
-            container = VFIO_IOMMU_LEGACY(bcontainer);
+            if (!object_dynamic_cast(OBJECT(bcontainer),
+                    TYPE_VFIO_IOMMU_LEGACY)) {
+                continue;
+            }
 
+            container = VFIO_IOMMU_LEGACY(bcontainer);
             if (vfio_cpr_container_match(container, group, fd)) {
                 return vfio_container_group_add(container, group, errp);
             }
diff --git a/hw/vfio/iommufd.c b/hw/vfio/iommufd.c
index 97f6470643..4ac312668e 100644
--- a/hw/vfio/iommufd.c
+++ b/hw/vfio/iommufd.c
@@ -637,8 +637,6 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
     bool res;
     uint32_t ioas_id;
     Error *err = NULL;
-    const VFIOIOMMUClass *iommufd_vioc =
-        VFIO_IOMMU_CLASS(object_class_by_name(TYPE_VFIO_IOMMU_IOMMUFD));
 
     vfio_cpr_load_device(vbasedev);
 
@@ -660,9 +658,13 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
 
     /* try to attach to an existing container in this space */
     QLIST_FOREACH(bcontainer, &space->containers, next) {
+        if (!object_dynamic_cast(OBJECT(bcontainer),
+                TYPE_VFIO_IOMMU_IOMMUFD)) {
+            continue;
+        }
+
         container = VFIO_IOMMU_IOMMUFD(bcontainer);
-        if (VFIO_IOMMU_GET_CLASS(bcontainer) != iommufd_vioc ||
-            vbasedev->iommufd != container->be) {
+        if (vbasedev->iommufd != container->be) {
             continue;
         }
 
-- 
2.43.0


