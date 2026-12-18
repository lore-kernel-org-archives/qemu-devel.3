Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F336C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=qtEiT7P9;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=VhDK+/57
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdn-0006DP-E4; Fri, 18 Dec 2026 12:21:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdg-000688-Af; Fri, 18 Dec 2026 12:21:04 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebde-0006dX-9q; Fri, 18 Dec 2026 12:21:04 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu3nA1440677; Fri, 18 Dec 2026 09:20:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Ms3eID1eMnmqrm3VnTthsq9bsRXwFLmNXjfQnQvWi
 iM=; b=qtEiT7P9quh+9gMYf5vtMnc0YOOMSgVew0tTf4cQn8UCLh7bIOuBQzViV
 xiDv3Tm9H8G+GTtXdTRKx6+1oqz+iIoj71+dMuVZrO/UR5S4xw63h4WVEtc0x3Co
 dREAW9wzh7DsKe1JC+jB7kOvHgbEp7TL0Z9ntFmitcVNici2fSKmgNg2nqc+qRci
 +Tj/+C4LvaBi/8vJtt8a7x+x24tmS/Yb6dG/9L+lJIlZTJVfoMMETPDRhIr+8YQA
 31H8LQoexlNPPHf1zwngD+JhD8aVJ2mACX/TFHB37UxGtpTM902BWaHnPqYILdxf
 3+2AMrRCzGY8KFbci48FclNnlfrmA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11022078.outbound.protection.outlook.com
 [40.93.195.78])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrxt0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tQEx9xAQX7yDZH92cJbsER1Cy2RJsJ0luIIUcZofh3TQhYUZ10cPQ30zMGS38SNfLnhqMSemjK2EqIPp2qj+7bbEQpkEmfIDEUbLHyDGHi9iApEctc5pctu6nR9vcfABkcZssQyGvBK+UkzLG6/FS60cuyq6tCVwdxjDVnXN5k4TA69KoE9O0rgg78NrQL4ImsXjMl45oMsTFijQzAwrkdEh1Uy9MfjD+vao6HxdD85RvETosIODeErLjpufu/HYxlQnHNs+rhb7VXeZBI6OthBPkP03q5zmKiy+zVPf3aWyewO3uzWeQqgLRmkUX5in2PZX3vP6m2oVYVfm4KO33g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ms3eID1eMnmqrm3VnTthsq9bsRXwFLmNXjfQnQvWiiM=;
 b=d1CvN/Qi2EhMlg38myo6QIsvZO5FCU1YKy4I42cDfkcMwaw7nW9CUQVo9xdeo+Sd5A+tNUEkfL6xI9Yriqf+xoFR0/DUEsLfrd0MGx/NrvPkmjBeWh1PU7wgWxDhnjJmmC9DgYt8NFxMlR7CI80xhyddIjYdUJSaN0KUdnp/X/YT32YVZUYLyxblaQwWeiAcPNHgPNDQGfKApvvwGXR3BNy+Nkq0BFGfVIm+qvgcXxuhYu/II8OYPG7kCimHgi8r45kVuBjprNY5iSoEJ36EJQkgQucvYaYn3lBp9UbOXbeahklLqFbcHKC5ReFvuPrOlEXfLl2o3RWtKEWiThpj/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ms3eID1eMnmqrm3VnTthsq9bsRXwFLmNXjfQnQvWiiM=;
 b=VhDK+/57Io6xd2/gEAR6kELiJiWyVBLY5M3qbU8tV+t2xwra6+bTZ5IcYEyrpP/X4C2Jy3ms9exCI+qLDmgDaT2zSpJtt6TiAc3ucy4mSB+U+hT+Y3nnJzEktlqY3ScPTgSRo5awZgqHVf5pES2DW24AJOJy7mInPgj9D8yQPC6NWbhMeYKmRwKqr6oWhbELChF4h8G3i4/1PRqVkwmtVQZgmnh8Dx/WGOuuSss3mAOwJYbrPb4P8qRbgyluVgwiDO1I9lJIqxhXWIHv3kwdUpm3e/cpMvwQA/hg4anGJVMmEX8DZzNM5iYDz+nDgNcIRv1b1iBH2yKG9pP9O0ruUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:51 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:51 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 06/29] hw/gpio/pca9552.c: add read_reg function pointer to
 PCA95xxClass
Date: Fri, 18 Dec 2026 17:18:31 +0000
Message-ID: <20261218172024.793692-7-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0270.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:375::8) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 54cecc47-2816-4a9a-6d50-08df5d2b43a8
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|921020|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: ZpqPVW1wpHuOY+zNXZP26txyVCy7hjrPgoKKhAuUjbrXR2FV6TT+UBhlbIwt2t1zdGOasAeDvnVNsrFwpnfUOkCcTQxlASvO363EM7U08cyjHiiz4GxTWCQ+OzbyMnt60/bqyCgqMehpHvI9fwtVCpiU73tIFDUXLMt3LZ9gnNBEq1NtN5KTRLLv9cMJALy16s3biV8ILOP/wh4roCPTqJTyaxNug+wB+c3I4tk0Dq/c98Q3eVECOFrUEWQaOSlUt4TpIJrgcKGoNnpkJA29hQ1gqhMIwnwyBPMIBml/VyRhDYYdP2lKoVtgryHmkL7g4AZCdtspTuBshA696evjFSQK/ivoFsXhrSFJAn8UpYbNTCNoKG3OM6gkGONgVn4ZZFzfGQXikfcABtBpUREWFWaVHxBLcB5Jmzq+aszec8OILQK3zZi8grFQeZXImE+g85vxgqviGrbrL6n/UGjUkGFGdidxiDHkY2k4kMEdZ6nxnpKmS3AE2ymmHiy6zO5/6iFkofPSNEKW4eGUlweZ1FX823T+C+glC6f3sEK+MPGhLj+zhsyVvXusgqyAJnNvCVxXGw3MfIIwt86UmZ5bV9Iz+yd11KGVtgppugY6GW5r1TD28MxLm8aR80SQPBiQaVoDGOJN1Vts3QTMiCtG8RRYKtsqlroW4zhsIVGqJoptKYCXl4m70fGjVIIK0jX4gQQb8iOm+8DArHMtnVpOyALW1P6GMZqHw2POp4XcEbQ1VEJSRvPKmSO40Xwqt+UL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CeC0kuBoQRVNKhykrdkaAXdpWM41CXbmWOpEUeqPbqtE+NLuyJ3c9bFgCYtk?=
 =?us-ascii?Q?L/nmdNF5TUjJh1sy1g1mxB6zsQTkHEK/uQfYF7Lwd0FcjFreBJxrAm2XH/20?=
 =?us-ascii?Q?W8BTPDMl770h5O+H36+yWWP2F+FNpucInuaqxKT9XlMb32fYLKaGodzubR7M?=
 =?us-ascii?Q?MQCnGYUIG5hWRcUynXRbrf/hsVNxM3JTfn5PpVv7MofJa7Yr1HwoxWWYRLlU?=
 =?us-ascii?Q?ZOas0QADzcXDMXoK2NjbQERlV7q+CWNK9R60N3UCaLzLcRkHEabcaFzgEZVV?=
 =?us-ascii?Q?pYmCa2dCmjWXrmid5cjE2BNGzlRBuw+oxoEGBNxzlrEfrtIxhmKxNk5dMxne?=
 =?us-ascii?Q?N9nfmRJFS/5tq0Jdp1Hz9wng/13qM5K9gZJTysUXzf1Bs0pzp4MdInJon4r/?=
 =?us-ascii?Q?7tWt0ya4NprMo74XkpEumk40mRJk7hpag1otPOnrEURkAUjU4FsERjx5H79e?=
 =?us-ascii?Q?1n7+NGTl4UOq0bHPRlUyDKDaKjig2Hd3nlmR28DvpD9O+boGKyDXGQ2w2VTN?=
 =?us-ascii?Q?x2q1Dvkq99q2WB8SboQzGmmaxwf4Gd4fu381eUsIqcoZcG6s+iGof4OJmkla?=
 =?us-ascii?Q?IjjaiCRVBlDtDZ5qivFtyi0nSDu7ttAdT8U+iVDIggt4Vsv8ero1dSgJ61wc?=
 =?us-ascii?Q?+tlf5mBrKlk/owB4D6VPMTu4h1GQnQwx4rEUUDOlOmYBzxrX0CAzSoW4FLVe?=
 =?us-ascii?Q?3XRKY6MBATmYYZSggosUoojxMJZp3yfHeXkCwGsL7Bsh/DY0twYOHEskfcFL?=
 =?us-ascii?Q?V7kEU1LLAq90DDQjEHY750IpQ9Y89vYv8ccvRQcBQs/fmbR7Mmry7O6UzH/g?=
 =?us-ascii?Q?t1dGWCFcCcpEzwUAPDrJCJUzTB5eTb3cNXJwBI9sGUzgfFhR1ryXJk4g8iLg?=
 =?us-ascii?Q?4RlE5LYBe/Y1q34WqoPnNmPcXBbiLI4Kxc0BcIZnG2ZqBRI1vZfQ0y/lDkXI?=
 =?us-ascii?Q?3ctabv4VHi53p6xFjDy7t8HcpUEMMuf4+6BWukY3jZp7h8APvpSxKdvOi6Hi?=
 =?us-ascii?Q?gm4fLtTXMtcB5pFls8eKfRDF/uYTnr8ll8fUcRmKhG+yuzuIJ+cbOIc0TBVP?=
 =?us-ascii?Q?hwXl1tb/v4syWg2q16chB/Wp/abGY2V9wMViaUcd0jRZlYhc30kD4rMsCPbM?=
 =?us-ascii?Q?c8X8GIcTcggjo+iVvgMQBvbrYtFaJZ7dB706DHKv1n/gQtAckuEuiGw7UY7C?=
 =?us-ascii?Q?vFLb1s5dBW5ACExJyrt4cQjikOt/S7hc6dw4yhWRNuCDuJajWrwUPr8ZB+iw?=
 =?us-ascii?Q?dlxF1jgvWJfbFFsCSZX4inKqI9//GK24AHKVhWVxBU4q323r3XEzel+PTfoj?=
 =?us-ascii?Q?lvdM+2acykEWDdZmWEEKiq2NGtWXtnP5ocxNuAI07kAQ3RLL+F1r1d+WBmlX?=
 =?us-ascii?Q?SkMMytoA5QDc+8cuh55G7xgHLiya7r9NRdi4KH8vAqBTb8gOEozHPpNIQZrc?=
 =?us-ascii?Q?HUBwFaJPwMoN/OfBkzF4wlsNBvA+85sAAJY7625oNIqA31fJdDv4gETCG+tu?=
 =?us-ascii?Q?5eLWOlKB46gcInBVvT9+ObnteiwFiuYOV9tP6nB+jdkIi98uauZPwn7Iq0h6?=
 =?us-ascii?Q?62z/DjSEy0SyR3SbyjZOPQSbUlLGoJaX9zlk2J5pdXLwcmwQKQeO77MGqpHJ?=
 =?us-ascii?Q?RoPFtQeYyL6DLWh9IdAbtHxxUfx4QxJPK+p1pZ2X13P4MDH3Lf0ux1CoFaPW?=
 =?us-ascii?Q?23YMAu0EZN7wOBF7GT54fNarxA0xUGtP5iUBu5vv3p6S/2kwTjLOUie+dUHe?=
 =?us-ascii?Q?QoBxMkWPxrwK0wMAD5m0TeGToTj7Z+o=3D?=
X-Exchange-RoutingPolicyChecked: iwb6nQlXj/90d8nHsUpCrR9j95JYcebIykRYtvwT74oetIZWj63BtBdbQF+Dwf4q9H1/Z0aWqXMZhHObgTwLI6VwJLJQphAS7U1aupK/2fE7I1GrPxUEEI/OYFJmVztYJTelhABoLlM2TA6LQQdS96o2/MPt6kgIcDA6+VOZhemgTNSCpA7hPSfzvahAVAMBXCcd0BzKilLA1o+T0PBuay2I65AkqnF5t/eI9QvnqtxZOK4wq13hWamtcD61hzMwhTihAQAkPSVlbDbaq/+dUSBjzsTF/g0WRYIE7oztAPzD27zGvH3wrq6uo6SFBJpq/xlr3zcxAOvUhwjj3Gobvw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54cecc47-2816-4a9a-6d50-08df5d2b43a8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:51.2209 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zb7AZdJWOXjeVJ5ODcHJYqEi9qDf7lS/zX7MQf7Cx79L6PtxWNeqZTXubIGnGOBACjZwsDqSFAj4BHZVsry0bb6HolsUvEU22YnYpfl9Fy8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX1MZuDxAzjtXS
 1P4+jeH7BXJPIesxr0hwONP7pTRgdMH6Rc6Jjp+qF1fHMx3T1xRIN9BqHNzSTxhJfCDJfQjNYX8
 k6t69KIZirvTYI/nB+zVNAvD84UWT6MH4jKuFMSJ+/DnDAcgYkTs+O4IPWDLa8JOPvfuL/W8Tdh
 0FzHWg+gKPCs5sqbxgvEtGDZTlsJeC3gLN5Z/Y8XOYJJY3HADf/ezDbW77Psa28fW+NwRd/SMLo
 iD8sd0LWaimwaeWHCxJi/M7QB+KcUg3EtNQY/6lQFypxXFr5xCN0dMOmlw7VvL4nY5B+hXi4dtu
 xrqbuUgHhXNJawkGLPMFss1I5xPSlIi+xkUiFGQGwr5UthPJEb1/BdvdgE52oY0lcNR/vnyVLkK
 kE2KBdUcNinRk11fmiOnHqJd+nsS046ig/l7FEkchMg7NJuSVrjQXh4znCT81uLCcSBMyT42+J/
 wakVqijmL0WVHxdlhug==
X-Proofpoint-GUID: rBBKTDuU06z83J7GBo3nfPdvFOWvxU4P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5fAMmdDn6xK3
 ob885qd8YGz/I1Ug0YhubI7xI3hEfm7HtDqD7HURdaamff89v2n1/1DeEob5yrhNpaK03xGuDMp
 trzHQyugpdv4NwrbRGQEwrBurAwGfs4=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b256b74 cx=c_pps
 a=yg3rYln4nUvKBXPnFt2I5w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=Of6cKnf-ruDr4fDqu_AA:9
X-Proofpoint-ORIG-GUID: rBBKTDuU06z83J7GBo3nfPdvFOWvxU4P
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

Split the existing register read logic into a gpio variant pca95xx_gpio_read_reg()
and a led variant pca95xx_led_read_reg() and use it from pca95xx_read() which
has been renamed from pca955x_read().

Since pca95xx_led_read_reg() is now a separate function, move the logic which
detects an invalid read sequence with autoinc for led devices into it.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 81 +++++++++++++++++++++++++++--------------------
 1 file changed, 46 insertions(+), 35 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index e1c7a9047d..af8e9c97b6 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -52,6 +52,7 @@ struct PCA95xxClass {
     I2CSlaveClass parent_class;
     /*< public >*/
     void (*autoinc)(PCA95xxState *s);
+    uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -174,7 +175,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
             /*
              * The input register holds the raw pin logic level; the
              * polarity inversion register is only applied when the input
-             * port is read (see pca955x_read()).
+             * port is read (see pca95xx_gpio_read_reg()).
              */
             if (s->regs[config_reg] & bit_mask) {
                 /* Input mode - reflect external state */
@@ -198,7 +199,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
     }
 }
 
-static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
+static uint8_t pca95xx_read(PCA95xxState *s, uint8_t reg)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
@@ -208,19 +209,7 @@ static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
         return 0xFF;
     }
 
-    /*
-     * On the GPIO variants, reading an input port returns the raw pin
-     * levels XORed with the polarity inversion register, as specified by
-     * the datasheet.
-     */
-    if (!k->has_led_support &&
-        (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1)) {
-        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
-
-        return s->regs[reg] ^ s->regs[polarity_reg];
-    }
-
-    return s->regs[reg];
+    return k->read_reg(s, reg);
 }
 
 static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
@@ -306,24 +295,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint8_t ret;
 
-    ret = pca955x_read(s, pca955x_cmd_reg(s));
-
-    /*
-     * From the Specs:
-     *
-     *     Important Note: When a Read sequence is initiated and the
-     *     AI bit is set to Logic Level 1, the Read Sequence MUST
-     *     start by a register different from 0.
-     *
-     * I don't know what should be done in this case, so throw an
-     * error.
-     */
-    if (k->has_led_support && s->pointer == PCA9552_AUTOINC) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-                      "%s: Autoincrement read starting with register 0\n",
-                      __func__);
-    }
-
+    ret = pca95xx_read(s, pca955x_cmd_reg(s));
     if (k->autoinc) {
         k->autoinc(s);
     }
@@ -358,6 +330,27 @@ static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
     return 0;
 }
 
+static uint8_t pca95xx_led_read_reg(PCA95xxState *s, uint8_t reg)
+{
+    /*
+     * From the Specs:
+     *
+     *     Important Note: When a Read sequence is initiated and the
+     *     AI bit is set to Logic Level 1, the Read Sequence MUST
+     *     start by a register different from 0.
+     *
+     * I don't know what should be done in this case, so throw an
+     * error.
+     */
+    if (s->pointer == PCA9552_AUTOINC) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: Autoincrement read starting with register 0\n",
+                      __func__);
+    }
+
+    return s->regs[reg];
+}
+
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -381,7 +374,7 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
      * reading the INPUTx reg
      */
     reg = PCA9552_LS0 + led / 4;
-    state = (pca955x_read(s, reg) >> ((led % 4) * 2)) & 0x3;
+    state = (pca95xx_read(s, reg) >> ((led % 4) * 2)) & 0x3;
     visit_type_str(v, name, (char **)&led_state[state], errp);
 }
 
@@ -428,13 +421,29 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     }
 
     reg = PCA9552_LS0 + led / 4;
-    val = pca955x_read(s, reg);
+    val = pca95xx_read(s, reg);
     val = pca955x_ledsel(val, led % 4, state);
     pca955x_write(s, reg, val);
 }
 
 static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 
+static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
+{
+    /*
+     * On the GPIO variants, reading an input port returns the raw pin
+     * levels XORed with the polarity inversion register, as specified by
+     * the datasheet.
+     */
+    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
+
+        return s->regs[reg] ^ s->regs[polarity_reg];
+    }
+
+    return s->regs[reg];
+}
+
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -641,6 +650,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     dc->vmsd = &pca9552_vmstate;
     pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
+    pc->read_reg = pca95xx_led_read_reg;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -655,6 +665,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     dc->vmsd = &pca9552_vmstate;
     pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
+    pc->read_reg = pca95xx_gpio_read_reg;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


