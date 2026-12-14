Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107EE606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=YxZBpUru;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=a6x9rpRK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdAHC-0003Mf-Uu; Mon, 14 Dec 2026 12:55:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdAGw-0003M0-49
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:55:38 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdAGt-0003lk-3g
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:55:37 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBHLY4070253; Mon, 14 Dec 2026 09:55:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=bRqlHm0ifgbqw
 YckV1RGL+V6Ygo53dXBUUqApN/Nkns=; b=YxZBpUruuDNSZQLTodFDL4OZMhe3l
 DRt7xXmNK3ere5x+LrOwsm4lr0ZjPTW0YjiBehgIvXi4ctWfr2G3+kKZdhIUrZat
 RpLKc5sDpt9PIEET5XmcMNpIC/ylqwZwEvFF7JJ586fLnirVfqpniMK5OLFcLMqZ
 PZpB+HdQxdYG1NuochLQZatGDakqejUXnsRnfWon8t9YX/FMd1aL6d+GZFkXT00Y
 euu1ili9YHHovzR4/KFtpU0TG2ho3H4NU+lF7+M490bsEnP+lq9IjEsB5aMhRTtA
 mNQQTgv6j5KV/3Hvug4osaQ+ev83bUeZ2VNaP1Jwj2NkPMbwb8IjtPamg==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023092.outbound.protection.outlook.com
 [40.93.201.92])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6ffm0u2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 09:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VACBJ36jX3ib3dz0gAFSCL01HvFlYtXEWPvTK9i9O4oRWCqvSxx13ieTodn4gNFf+BdkI2s+rA9PmUh1drLC8Sg8JmMbSomS1L+9qB7CG7tXtEpCK782n0+e5N//5xPqb2qplspuaExuUzDwinyMOQibE6Muhe4U8dBIpA3LinXNVDQmy6QPh8+iF1eWWIWHVOzqV330U9t962Y0SXtltnZuMbi0WGoX1A24B9MqFTBhaYpbkl/D64wbUZfNuiySSRbBcygTYEgBT+wAqbWPSfL7JBdivzYCj1vN4KxtMkxrJLvZllw7lEniotEdOKhj0xPP6aOk5LP6IShSZ4qWbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bRqlHm0ifgbqwYckV1RGL+V6Ygo53dXBUUqApN/Nkns=;
 b=I+SPp/bY3QRvhKN7W/5HRWQGAeJJQKVjfr0HlfwJweLjx4mnSEtl1fz2AJ5x3pYgY13Uoq1wMXHW1HYKm2y1eCG2+u7X/kpDSMpwhZHyHqDmVjQ5zmP62MQMhtWeNkoSFM22U/jdZ4+Lek8Y2Uy3tlUrRZ0kYy3DuDNraKyodQdNSZpmdrZYmAl82vR6lQiY//I3Uv90dAaRDw1Mq2o/PdXqzgA/EV2lQh2wUhPv+CpZ7xJSWlkAEoUXOtHbt8Yq1xn7y/tKyCAAn3bAFgr1LeVrIJacfACj1S+0cdxoNqHCkt3gNnXQnyvFF082zrVG1+kgKTHUKrVwbGJhKWBXyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bRqlHm0ifgbqwYckV1RGL+V6Ygo53dXBUUqApN/Nkns=;
 b=a6x9rpRKU+GXXMdlI9EHQCW/i9S5eSKy/GrLtt8wgoVuD5UKqOMOhgnjm3XHV4R28v3c+SEqN4PeIAA/oZZE/TBQdMh9oLvROrN4csNOgOpwT9SU1BgelChHm3kPwqI4qmfgiB6oO2QrE4ZTzLqQrVBU4HdEZme6NH/yoXwcUHgpPxaF7bJohKr9Wbs/mopNfwVFDL9Mllo/71bV0vDZkyc1NrZPiBFW12SLJxkDQIEBE9r+CXxObd0aHTNK3D8kuqQ7xma6JY/2R2aw/OrWH5SPlaAvowxBtK/C7t8DBbzoYkCRVyogMxnwkzMy2xfYVgh+z70F1mMDkNN8cGImBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by PH0PR02MB7397.namprd02.prod.outlook.com (2603:10b6:510:1d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 17:55:30 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:55:28 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: john.levon@nutanix.com, thanos.makatos@nutanix.com, clg@redhat.com,
 qemu-devel@nongnu.org
Subject: [PATCH v2] vfio-user.rst: clarify handling of VFIO_USER_VERSION
 capabilities
Date: Mon, 14 Dec 2026 17:54:50 +0000
Message-ID: <20261214175525.80858-1-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0002.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::12) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|PH0PR02MB7397:EE_
X-MS-Office365-Filtering-Correlation-Id: 75608e09-e900-453b-f27c-08df5a0b7052
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: h4ZgymbBQM1Nke0hQKTMBi7a/Tbghna8Lo9C/bfdQoucetBaxrdeJu0wVIn/Sh2w5xanIe/9JeAp1UU3d6JdetvHL3yyBsRsjGWCz2agCiOkdVLljtQy9edbXkqyuPF8QfH72TVNCtRQzItcJ0uELyphyX5ijlfatBfcAp90AaydkRIyaX06ktB4o75gcNxH6VxwUcTzjyf366k62XkgpjLfe6OnFVUl5b1OyLGrv5akmkflY6isbE+KvTMwzoGShukgp5BJjr/WO1EztmJlo2ojMeTM/+p/jNCMTOtNGUODNuWFk7JazXuGE5WWwu9sdyUq92Lf50l5MSSdgMooaYRoqfLcUPPdjuc3bHVrMoVaK5Wk/Byv/d5V5tdhcfyk6tcDpxBNNs/argron2SUX7f5fHnYa9vNdUYvTB4NkeTAbi2bp9Xqar6ZLXk9l5IodZQfYFX9YUFaZeR/MGRhk3/bqtMPGyKvkFF1yHXLN9IbswyVL/cowtme3wW+MzJh4vlMkWsmShtgaAYVl3UiGt2lOaIqrwhtHoodjqKQ00FihAAT73yNyrq0rLcJ6iKE7U0WkCiHMnJ+bBGzzJGIMQPgGsWT7nuyWJS/cdB16vcmPccH50CAgnYrlAbPYcfiKmPGTFufGUZpKx5QPDi5YIra0JRm0l6xeBX85gYQITA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?T5YM/ugxp1tCK7e7VJ0bQ6FotBUG6uliZJh6Xx5Bxn/eeSvLg0T2eLJJcJ6/?=
 =?us-ascii?Q?Iyl7+lGFBpRy5v6++eQgl0TWxkrCOKVuDnXEhNSKgIZVEZ3V4AA3K0h+ovsk?=
 =?us-ascii?Q?0HdfXILv5XjCFruS8tS5dnBxJty23EMfhJEo6FQGVt8BuztptZsB/XC/bT3H?=
 =?us-ascii?Q?hZcwusMCCmksMsNJpr2P2lQVfDo+/ilC4uzKpLH0ZJW+6ys+5VZtwiUKYJkL?=
 =?us-ascii?Q?oV5mQ+peVaYZEab0gPAjVYbaaGyddW0z75B3Bk1cVX0+NcPW5lu654ApjmEr?=
 =?us-ascii?Q?VqD7C0kpFVxHp6hH5aN+o6CPkFPx9NVnUiDhs7V6Q+NWngQkB635UKes2qzE?=
 =?us-ascii?Q?XIH5zkEWlQHqkoS7H7t13bV65yrOYYxzc4A/RlJyx/r6mwSxCxUIrYeze26J?=
 =?us-ascii?Q?CibWJF+wb23ofv/dnfcwtomyzn4DWB1dE2XWgxMtGRv8Xv+H88SnfCsIm24x?=
 =?us-ascii?Q?Knug65FAXZLGlQYJ2Trw/OuWff2OuKDPDoU/4DowfIogxF6aWi0ZWbAyn8sC?=
 =?us-ascii?Q?cOs32g0IYI39uEdvC+exGlgQBkjzJkc2ZfYhm0rUOZOSgENru+ulSSj51e47?=
 =?us-ascii?Q?+mIkdySmZkbACZcw1l78x84S8qt53CLK8NiHEHyWUZqWogyKCne099gXolP/?=
 =?us-ascii?Q?zfdWtG05CXQ0Xp66vWyW4zQMEdduaoe5LrkxkMKSVkteLc9EXMy7h72+5whD?=
 =?us-ascii?Q?MICgczhg5u/OmhWYm694vvH8j4rovJkUjvzjjxYmQYnyWT48fHRU+LSGg5UF?=
 =?us-ascii?Q?aHUja0aok8vXJke9af1ioAcwMJyZWes6mUIkhdzTSHJVNv+NXDt3WSj46+ea?=
 =?us-ascii?Q?DFlv+EKgVe/vyf9iUUDKcoXNfVc5Bvtp9+0TWWi2roduzcwU4D5AXPtTVW8H?=
 =?us-ascii?Q?uqAidOxhyPC7xVjW4kkzj5Ug/AsD4F4HMLwE+6fg3dmBqsttZmdAfXCAHArt?=
 =?us-ascii?Q?LKt2qgLFF7jnPMTnD1pfHDMxqdz8xanbRDzUC6zjNPcV7+1PFAFobMnWC4QT?=
 =?us-ascii?Q?cgXfBPp6W9yv7XWF5mi79Y1mCRNwWyXUnuB+A4lITgb+FkLsaTDZpN0ij4hm?=
 =?us-ascii?Q?3SE5tP4NKx4MNFGUiN2C3HCS1WxHBwoM9VoG4BjGDUXI0SIO6MSKyctxs51p?=
 =?us-ascii?Q?B5ve3x4gwMYAieF3/XecZI2DTnyLK0nEOgKXAVLZYlDJMSoaQkTQS7irQJRX?=
 =?us-ascii?Q?hI+J1wO2D9AzUPbfvdHyJYmCZihd2Uqejpag3ihIJnM+NE/jQKNoweP2PU/z?=
 =?us-ascii?Q?qe1jAuxx0ZcpvcEIFrVh9UuyuM7A9B3GSuE4zk+LDHwhok2+bAkQxCdc7EH6?=
 =?us-ascii?Q?0KO9mHTd+LZKDqWNXvHg0ylR4S6KkkdT8NB45/Zmi6/mYL3li8JgkALwuoI6?=
 =?us-ascii?Q?khA5wGk9sosqymJ3iMBx9d3lVhVgLNUhzv/Sz9sDzLMDYBhzDGD7MhwTRpbB?=
 =?us-ascii?Q?8hh18ecQ1YVHO4YV8y1e//0Kp9E5qcJ/FXRnLeMtuLLnPb1NiTxBHpDolo5Z?=
 =?us-ascii?Q?QX084FIf65K8oGxulR8YWYZz/BKjGtZs0IQeqDL9FrOtbrVSJCxm8Arl54e8?=
 =?us-ascii?Q?t4kMSSFdOyvrpnR8pwTVIjMHwS6gIiDkqoIbdTdVPWg9x/E9O2b1SBtBvL/J?=
 =?us-ascii?Q?dtgnHJ0uiL/NNeGzR8/SqX43OT6nrDd3lZxg6asYX+/z7IZ/otHpIU4RUVik?=
 =?us-ascii?Q?W+0P2eRitLaUxP6fh7EAHnR3GU/S0CiH3qbnOTo50hFQSKWvr9jJCcHf5VAK?=
 =?us-ascii?Q?KQoBnunenS+JXdujtfj033XYfM5+Sik=3D?=
X-Exchange-RoutingPolicyChecked: ivhaw9kd/8ZiKH0R9OMAYRkH5n0gu//Fv0P9mEJAF/AHfSfIgvik1l1KL5QViNutsKYYGvlnavSOyOVX/jGgyjOlh5SzC/gdqNV0miOBVgVUvIvkex3YB43Gk3fn0Cz5qz2UhyzdVBGHKymSkemdGwi/VntSnQmu1fGgbqJKsQL7/K4Y6y6UCmIejToGryovCl0xQuV9PIvINtQaG+TlhnKIaWMzZxee82ZQuaQYgPKslg+ENguhgz5p0TgGZcoVuW9iIu+fCkGkjU//HjQcnzc6VgXdpwqAecIrLgEKAPNlUjLyfEeFb/gS+i2FJsbhfeMNIullcQJkW0pbI8EhhQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75608e09-e900-453b-f27c-08df5a0b7052
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:55:28.8735 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KS71nPFWAANTZmmxDqYGmfuz0aBRS5BGco/J6aKzDABHUSNj2Y9j988aH4mOThNFyGo7eMxW1cXpjX1fC4daHbOli9KUwjYsyDhZw/yyc50=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7397
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfXys0FaYQGJX0R
 wq3cAoBUfW/tzrbaWixleGKNMNJUN1vQGOUuU2yodYnv8c8ykBu1EsjEFOGwYpYXD2BjKf6TLmR
 dsxYyEBEPnYb1tUm5Gl1UVbL4cAPek0=
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b202d94 cx=c_pps
 a=Ta0D7379KrHwLEZKU6rhjg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=W03xWpA0ID_Q3x4J-jwA:9
X-Proofpoint-ORIG-GUID: B6FgwVBK1xFN3zPMHCmMm6ozEYbSsz6f
X-Proofpoint-GUID: B6FgwVBK1xFN3zPMHCmMm6ozEYbSsz6f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfXxFbxULqGP4cB
 g07lJ2ecigALNE36YOu8OCJKMDk/ydoBNB5y5Nr1bSYHiQ5lZmaKIABOphQ/M4HOpUwdYgmii3v
 Jj+3q+0rldNRRf3QnQ34Hpd6yxKQMTUDDB1Nx5Vr2S22zhhzdxZ6c9DLM1oGcejYARwiLYFSWgn
 XUQpT7K5IQ0vHEM9CkCH3Lj479hscJZuhU7CTS0gn/M3nAEbH05bCfml+hnZjDoT649LgCh5shP
 29fszQkVUPdt3jaqhLKBlf1UtslpXnT+WsAJssyp2MbvnLAKxtoKMylUhBPemlT0G+mh4Yiy7E+
 Z/cBPJSmd+m3G9OPVbMaKBFwbj/1gN/yXeDSnVFqRmJ32YxaibH7bpjYClU1/iqwAGA3cgEPS8S
 UHfsI1aWHgrUzVM8f76G1vE+KOy85HtOUt4NBkWtFnwnS9ZJWCf1SIHdKq9G4+CRAiuECv7lsau
 H1gA2d4jzVgN742aSRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vfio-user protocol specification currently lists each individual capability
as being optional and provides an indication of the default value within the
description text.

Clarify that all VFIO_USER_VERSION capabilities are optional (including if no
capabilities are provided in "version data") and move the default values to
their own separate column within the capabilities table to make them more
visible.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 docs/interop/vfio-user.rst | 72 ++++++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 31 deletions(-)

v2:
- Fix issues reported by Phil, improve the table format by adding links to the
  relevant parts of the specification.


diff --git a/docs/interop/vfio-user.rst b/docs/interop/vfio-user.rst
index bdd73f41f4..248daa1d0d 100644
--- a/docs/interop/vfio-user.rst
+++ b/docs/interop/vfio-user.rst
@@ -515,37 +515,41 @@ format:
 
 Capabilities:
 
-+--------------------+---------+-----------------------------------------------+
-| Name               | Type    | Description                                   |
-+====================+=========+===============================================+
-| max_msg_fds        | number  | Maximum number of file descriptors that can   |
-|                    |         | be received by the sender in one message.     |
-|                    |         | Optional. If not specified then the receiver  |
-|                    |         | must assume a value of ``1``.                 |
-+--------------------+---------+-----------------------------------------------+
-| max_data_xfer_size | number  | Maximum ``count`` for data transfer messages; |
-|                    |         | see `Read and Write Operations`_. Optional,   |
-|                    |         | with a default value of 1048576 bytes.        |
-+--------------------+---------+-----------------------------------------------+
-| max_dma_maps       | number  | Maximum number DMA map windows that can be    |
-|                    |         | valid simultaneously.  Optional, with a       |
-|                    |         | value of 65535 (64k-1).                       |
-+--------------------+---------+-----------------------------------------------+
-| pgsizes            | number  | Page sizes supported in DMA map operations    |
-|                    |         | or'ed together. Optional, with a default      |
-|                    |         | value of supporting only 4k pages.            |
-+--------------------+---------+-----------------------------------------------+
-| twin_socket        | object  | Parameters for twin-socket mode, which        |
-|                    |         | handles server-to-client commands and their   |
-|                    |         | replies on a separate socket. Optional.       |
-+--------------------+---------+-----------------------------------------------+
-| write_multiple     | boolean | ``VFIO_USER_REGION_WRITE_MULTI`` messages     |
-|                    |         | are supported if the value is ``true``.       |
-+--------------------+---------+-----------------------------------------------+
-| sparse_mmap_fds    | boolean | ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``      |
-|                    |         | capability is supported if the value is       |
-|                    |         | ``true``.                                     |
-+--------------------+---------+-----------------------------------------------+
+All capabilities are optional. If a capability is not included in the request
+sent by the client, the server should assume the default values specified in
+the table below:
+
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| Name               | Type    | Default (if unspecified)    | Description                                                           |
++====================+=========+=============================+=======================================================================+
+| max_msg_fds        | number  | ``1``                       | Maximum number of file descriptors that can                           |
+|                    |         |                             | be received by the sender in one message.                             |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| max_data_xfer_size | number  | ``1048576``                 | Maximum ``count`` in bytes for data transfer                          |
+|                    |         |                             | messages; see `Read and Write Operations`_.                           |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| max_dma_maps       | number  | ``65535`` (64 KiB - 1)      | Maximum number of :ref:`DMA map <VFIO_USER_DMA_MAP>` windows that can |
+|                    |         |                             | be valid simultaneously.                                              |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| pgsizes            | number  | ``4096`` (4 KiB pages only) | Page sizes supported in :ref:`DMA map <VFIO_USER_DMA_MAP>` operations |
+|                    |         |                             | or'ed together.                                                       |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| twin_socket        | object  | (empty)                     | Parameters for :ref:`twin-socket mode <twin_socket_mode>`, which      |
+|                    |         |                             | handles server-to-client commands and their replies on a separate     |
+|                    |         |                             | socket.                                                               |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| write_multiple     | boolean | ``false``                   | |lit_VFIO_USER_REGION_WRITE_MULTI|_ commands are supported if the     |
+|                    |         |                             | value is ``true``.                                                    |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| sparse_mmap_fds    | boolean | ``false``                   | |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS|_ capability is supported   |
+|                    |         |                             | if the value is ``true``.                                             |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+
+.. |lit_VFIO_USER_REGION_WRITE_MULTI| replace:: ``VFIO_USER_REGION_WRITE_MULTI``
+.. _lit_VFIO_USER_REGION_WRITE_MULTI: VFIO_USER_REGION_WRITE_MULTI_
+
+.. |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS| replace:: ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``
+.. _lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS: `VFIO sparse mmap fds cap header`_
 
 The ``twin_socket`` capability object holds these name/value pairs:
 
@@ -568,6 +572,8 @@ Reply
 The same message format is used in the server's reply with the semantics
 described above.
 
+.. _twin_socket_mode:
+
 If and only if the client has indicated support for twin-socket mode by setting
 ``twin_socket.supported`` to true in its capabilities, the server may optionally
 set up a separate command channel for server-to-client commands and their
@@ -600,6 +606,8 @@ The twin-socket feature is optional, so some servers may not support it.
 However, for server implementations that do send server-to-client commands it is
 strongly recommended to implement twin-socket support.
 
+.. _VFIO_USER_DMA_MAP:
+
 ``VFIO_USER_DMA_MAP``
 ---------------------
 
@@ -1579,6 +1587,8 @@ is a client-side choice; servers should be prepared to handle both cases.
 This command message is sent from the client to the server to reset the device.
 Neither the request or reply have a payload.
 
+.. _VFIO_USER_REGION_WRITE_MULTI:
+
 ``VFIO_USER_REGION_WRITE_MULTI``
 --------------------------------
 
-- 
2.43.0


