Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E01606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZIWfYie2;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=BmmvB8Gl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcV7b-0000th-4k; Sat, 12 Dec 2026 16:59:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xcV7Y-0000tH-Ny
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 16:59:12 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xcV7V-0007LY-P3
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 16:59:12 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCLrd3P1733320; Sat, 12 Dec 2026 21:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2026-11-19; bh=+mFdCzlfJJw4x1ndUWg/HHUs8aK2OiM8sz6USITE+cA=; b=
 ZIWfYie2CIvFxgwL7gST0TB23W1KrSpHBBMH8YKyk2DjO7grqUKqIgQEg66piHha
 qFG3xb6jdOYtvMQw78HwMte1c6R1uYwfgh+d/hxyQmTCOVhXIpCI23tQsOoawXCv
 hIqLXp5c+X5y1zSI4j5muNAnL2CcJmx5AgsTmt98sKrtSd0dm79IJz5Qs61R40Nj
 PfSod8u6mwJ/WDg+tSTtP5dSuJwdEoekcm744fK8rZQIo7Fs0+Kk2YFzf4lOlXxt
 Dy0Q87EmMsco05qAtN7d5cebfOKcTB3K7jRfpbRb9cpBRgHl/unU0YNXHKzQ0bIP
 5uI9ncrLYuiGF7CC88Hi4A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygb0bpy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
 Sat, 12 Dec 2026 21:59:05 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11)
 with ESMTP id 6BCJCWjO2757052; Sat, 12 Dec 2026 21:59:04 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012061.outbound.protection.outlook.com
 [40.93.195.61])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4jhc7nhyxg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
 Sat, 12 Dec 2026 21:59:04 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oqjOuk1W9tt0jdOYx0NebiE7FX7gwL6audUXiklnRvU4/BkGSahcCf7nnDyhiMq7FZjc3GzWlX7YlSr8GQEXFdlOduFc3eOMaxr7LlgpwTzmi8H8JRSgnL8nY9dENxQ+iUCmfstdVMJXszTrR9GcQ/MqQIBtDqQtzIaYYa1fx4v536JKhABJV9xGGk5gnO+SKXaNOsnZX0txgpsYchJYV7PmMW25tskarlyxxFNr++W4OKwO+7Koc0gXzhthfXFUDes9N6iOSSrgOcU53Ai6hvPprJXLjgNoS7TcfkPXo2+eDpIRLKINKOqmzPd8CitQs/lKAnP9H0xoBUQqakN5SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+mFdCzlfJJw4x1ndUWg/HHUs8aK2OiM8sz6USITE+cA=;
 b=a4Bahgjbbps9ZRxvCamUw6Fs+YAblnmYlzP5yaiHWe/fSDY7adeEjUMzaoSiDE7jYCHzmz/9c3FMEY+QMIS7B4awGZF3IVWO6SgPehIlgLedy6+UKH5PlLlP80tx+OF10t+zKB6xDHUR50XoTMj3aSycjv+hsDZSVdzY/yClYtpMy5CoeHjqLJE4DUpyVPfA0pwpPqDgWjJF2BUZdkvJ2NskcX9OOqRWUqQb1kkV423m+II+U1jZ9PON3XW/FNP5Cei9BXLtcXwiDqwG3o9JpEAXO+2/a2WbgLncoUoZr216vacKdFpw6rz+tHz8xeXOTR8uNQDAP6rGcvCRYxHd8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+mFdCzlfJJw4x1ndUWg/HHUs8aK2OiM8sz6USITE+cA=;
 b=BmmvB8Gl/Nm60JUvG7ZPlfuM3We0SE+s43vLFzPUWhUbnjIQy7rAmlJgp4wqn20UsHpfXGZ611+HIyzPLmTHBJPO7GPwGZLbzB7TrtQggfbGzrHGvs5et0jucBtoJCFzOc+0gJKqkelhRok5GjLhMZ54z3jGaD41yj+EFLv9JSk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CH3PR10MB7329.namprd10.prod.outlook.com (2603:10b6:610:12c::16)
 by CY5PR10MB5987.namprd10.prod.outlook.com (2603:10b6:930:29::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 21:59:02 +0000
Received: from CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71]) by CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71%4]) with mapi id 15.21.0688.015; Sat, 12 Dec 2026
 21:59:02 +0000
From: =?UTF-8?q?=E2=80=9CWilliam=20Roche?= <william.roche@oracle.com>
To: pbonzini@redhat.com, richard.henderson@linaro.org, philmd@oss.qualcomm.com,
 kvm@vger.kernel.org, qemu-devel@nongnu.org
Cc: david@redhat.com, peterx@redhat.com, william.roche@oracle.com
Subject: [RFC 1/1] system/physmem: protect I/O from poisoned memory reset on
 reboot
Date: Sat, 12 Dec 2026 21:58:58 +0000
Message-ID: <20261212215858.608765-2-william.roche@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261212215858.608765-1-william.roche@oracle.com>
References: <20261212215858.608765-1-william.roche@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CY5PR16CA0005.namprd16.prod.outlook.com
 (2603:10b6:930:10::8) To CH3PR10MB7329.namprd10.prod.outlook.com
 (2603:10b6:610:12c::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR10MB7329:EE_|CY5PR10MB5987:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fe9281a-7fd5-4225-22d6-08df589b21ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: CI2+MrOv6JabIts8TJrKE9VG2IPFb2LuFxbNyTIIgbL61BoqZPtAIT3PgZ1nysoXfyFO9sapvMNfZVlncoTTX6kXY2bXPO+Qpft8Br7lsyHVKrYpD77dW8CTy0ZtXVCd+J9MZtS6+JVqX8EwIXYCMX5naZ2FE8+88XCCiVm2vLXKROOFRDhx/TFKA3s02oLOSAw7Kdz92FHl6/GHrbcW9LhoHF3vWBn2FKb+Ney+29zsZyQB2AbocFy0UX6ofSdNYw2pP6ZE67gLxEN0LuzdoUB/uQVgg0SAnApAVKWgj+BAoy7QSeHEM6zBuyIYiKTYmOEE8tUNFFCXjHlwwBLs3xVaXToUsPMbdYxifeULyYFcciUSbRfxWG0R69BB8EqTRY8X9iiRwLRBfnkr6y74B16UQgPdfiaVZvufEM0+UVyr3Nsat3f3GI2Vc+xShxRI0nH7sY5uwrUrX8qTMcfEmtnKqABeKgLtViv3ZmNkRXzB8H0Bi8tmJVlPFa/261uq74hxWSGQVKlHLklciY8lGhlE+QBpDfmhIpDHX+6Mvx3giJ1sWwJd7M5tTHZlnNEKOAEmGJdwoRFG6IUaewHA2QDk8pZpdNfGbYexEbHN4uCn8/vbJ3B+asMb7NBHdemRe7m03iI9PgyxUEalahc4NMSV2WFD2UZPbHrOXGFAseg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB7329.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ggmFQntbB9zh6whcK726ZQx/vF12tZBGgUrrgCVPkamXB/q4wrkxxgDjIMTc?=
 =?us-ascii?Q?cVdRr7+R4JDTmERsJrhbzKIXIwXsKOGppESh53mm2Ay3XiXQy3lALmPnBiTl?=
 =?us-ascii?Q?j/gp0uK5Ji0He4jMhw8hoh+jBekzT0Ek+HEuZmF/ZU2Of7GLctBBEEhN3lic?=
 =?us-ascii?Q?xHozi2bDAOsYph+wF9xpe4tQoaHLAErgtU0cXNvyIBKsLWKOrjiRGzkUsRCs?=
 =?us-ascii?Q?EhwVwSzF+ERiuWtTH+njvgfcdzi3LKEIv/kI9pT6I2//vMnNkRsc3KnySmBb?=
 =?us-ascii?Q?sxRuYALD7HDGqWZ/NNI0ESdZS0oRNl09fFAi3FRwgdl2JB5XL6OPcUcB9NpW?=
 =?us-ascii?Q?H7+9XxGGhbD3nrAzN9v5UgYP95l9r386XpsqN99dSPpB2ecHpsFnD7QlM/OA?=
 =?us-ascii?Q?ZJ3OYoEKoA3/qq4pApri+JgedTIQsHvuJznSRNMY11p4OfE+vAjc71aL7nup?=
 =?us-ascii?Q?NEDHAG+x6+pzcIO7+tS0OU5bPI+7/A6OPizLCtOn3MG6uElPPo4np36iaH/R?=
 =?us-ascii?Q?ljmUn08YMceKKaQd5/i41EAbi1xTsr1BE2R3C8G9BdfIxAyqpJu4AtDS6kpw?=
 =?us-ascii?Q?K8zrjhmwG8iAKxD3g7ZuO0v30HN0LsocQUgpG4Z1Yy4rdTn2acZya5oS1frk?=
 =?us-ascii?Q?NLWBVWNTh6rUkBV5RQyvY9O6DjUqvXZtDHObRS0bBqpBqw+pWam6YsYaH48T?=
 =?us-ascii?Q?B9+EAapCUzkk28Nkd63OOrsdU6W+SOFQsbmQ4vaV44V3logHtFU+lIxgycV3?=
 =?us-ascii?Q?9yZvUYv35TqjbcQ5uvyllYqWyd+WwxKkS/7xIc2UTAXvFQyYOn6w2+trbi3v?=
 =?us-ascii?Q?s88ObdybmLDy/DQ171lsfzElXOCYuxnVgPqwTbv8bN5ih0RAJitBRAtGHo46?=
 =?us-ascii?Q?uhwQdLkoKHh0rvhgyzyAivHsokPf7yjpNKT9MtWSJDPRvIKw9MezmXUnLlcQ?=
 =?us-ascii?Q?Kypz/KECdFOTn66YTlaHw0nz7x+/J8cGvrB1eYuxNMRGRH44ZC13ooSxadOS?=
 =?us-ascii?Q?+YrioYb7Ob5dFiOLrhGSYEwQvMr/G/btthXvHXEaW/U0hySN3odXVbrbxOc5?=
 =?us-ascii?Q?qb98pl4bfbFmU91Fng3WioSGESSUSXuX28uDKavmmrf2nv8xZtxc/GQRbezJ?=
 =?us-ascii?Q?snBD77i/Sz9Tx2/ZJ9cBmbcitzB+fhnewAHdwCyQ15JYOnwqNC3S9Sx3ej89?=
 =?us-ascii?Q?WrchnjMNxFQH7ifNYcKKb47W47+WONQHu9ct1VMw2ZL094BsVz8nPaccDKuV?=
 =?us-ascii?Q?TnCoThybjkvdJ2FKoebaZU5GsmVz2brHA9n0wUiZAy5QkF0JDCNAWP7RsKB8?=
 =?us-ascii?Q?befALDBlTUPWZFHA5dnuz1bIfSn7LRQZoSmeHx+AIhVtqIMGlXoHrhotHzVA?=
 =?us-ascii?Q?SzIXFcq2L8N730z+RDMoJmpM24PMmb3YH6CuX9TNN10xzU4gVZ7mv1vedBDC?=
 =?us-ascii?Q?VKwspRdVWx3pa3u+K9gTkUCxZNYFOmKMM0+162MgfCI99VK8GWJm7NbK9ZEg?=
 =?us-ascii?Q?TMGybk5CxCHGXx6Rh99Z5iLNT3o4Z3R4ZZGl7mIyS14HquWUFY4G0CcLOkDA?=
 =?us-ascii?Q?87OmoK1H2JvQggvuu7WQ1PYOjf5AU88AAnWYO0VlskuAZR36kcx5jF08gXHg?=
 =?us-ascii?Q?4Xh819gd/ftJxlrQfSMhb7L6vyq4xpc1rDFkAQpin8HxNzYZSP7e/9qWuEwh?=
 =?us-ascii?Q?xpKOHm1xZIlUhmxGYdRIFXncI94zJgQzdkGWiU1+iK9Z6kkcol4C2shmxdjF?=
 =?us-ascii?Q?h2kbCLbUgQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: g8yB54O+mSxgubOwnTz01XGn7dKWyHUTbMoNjrPA5B3pMsWxLshyiBBi2SZDSj07+6TuduuFuNfsMZottQwvXsdNjARMq9j0DGLwNlzPEiuJyzlPgbLmBLI+nAdbd0NvXuBAJTemJlpJeF2QTW5M9RQDMTx08wS60swtMvtS8XVuzSK8YRdjq41zlSA6HWLfOhyBHcnv1DoGEUYzjS9EDjVAh/fnxYgUFp2rmdJ7nrFCe6kcgQJol3vcGS5Xc/0iCsAwcVWeNVPbg2j8FG3LdhNLT0/qAOSE1WfeMRmmcB60OIiwDD58GcPDCTp7sHXathDiskDXCNbcaddI/MVjBw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: RBZA9T/5B4dKHuf3XOOgaOQ5KNqWOgo8MLAbOZT4/FF1zvVM2cw47mrm8HHmczJMEUr2pBFKbxh0MLJkumaN5xyWBZN+OOknNRZgSwHMhRhKWEdCGJHP11mPb0S8YTfSdd3iV5BNvGTGzNi9Z6pb7lQf2wWSfEdqLtjBsjqY+c8k/grLmE9v/TtXgXSXSUGplBklEvtX8B0YMNTMx2TY4Opvc4och8RCh4DBQzkwoGFhPDT3o4agbF3XPUMhtKxhf+sOIR/wpN2SyOh57zym15fKicv5FzyWX47IoP6Zcmze2T3+BmRD65Xx4kdHRBB9wRyEBkOmbS8uy6DdaZ3dFPHy9/iZYUdex5Hc1pXkSlec6Eko59G26Vh8Zy2ZAw4z9Ky0/q1aqQ0RHttn1rlnHRNSa9yGbv8MBsxOi6JK86I1uNJXqcDLs4+GZVJnaiJ5AEPfXlS1c3M39LE68pYx1rwGZynK6WWtZaU8ayQ/9rJV3+Q1JPvyJnJCcUkOGe+FrSUEWeAjH0l+FvjjDtt/7xUjya43QM3n0yLYMCPHmMiljUrRqgKG4EIFXlQm0Y52A0AKr/s50A4+w2CG5RnHppKNWLrwc/YSeFlzeXIbSWw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fe9281a-7fd5-4225-22d6-08df589b21ba
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB7329.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 21:59:02.0364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: usnEcw7NQ93jawE20y13bUi0qdstsYrLPx3LR6Vic2Pfx3k0uKLfba8LnZeJmtwmzo4oh8U4ytMin5t0JKpI2UBN5u3aFxugEJqjC81xX80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB5987
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0 spamscore=0 adultscore=0 mlxlogscore=999
 lowpriorityscore=0
 bulkscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612120087
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX+LO8dwZrtfnK
 z4NFQFUNUuU1hc8/m0WDlBxPoXvTMgTXCW07LE4zAsYW52/PkDvWsOBFMs8X4+eF4qDngjx+tYh
 gdy4o94ut8C2naVE+lu0EGW69HS3XtE7+1w8fiIABjGrUbhBDDwIIag4NCLA6Xzf/kC+W7mmO7F
 frHMNkI7xtJ+AY4A5yS+8mDiFpD9P6HJAYAWbRdSuO5a1PvR8IEGkW4vyMcxnjIrh7ukpO2gKxu
 2opr5Ro/Pcug87ZgrrIZ/BJ39DJnnZxsiqs4y7JivInG7FvjusDpj8oFzUC5yhz0OCU51j5kTTE
 0hkg9Uxa5JXC4K63CmGqzb+X1Xbp2W7Ba0x0Yo/Xi3jsVnIL2glqNkCY7z7CgjxPjbEDhYtrIUx
 zX1v8+ONj2DTR3fY7a/DJvX5cBjkDbdzYM/6kS6d3ye12ukaiyCU3vITcT8kVajak/gKG/NOnX/
 Sv9GJLs4H1TBUSZCLqg==
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b1dc3a9 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8
 a=Zmka8Blr4BUslsHJdDMA:9
X-Proofpoint-GUID: 9b_X9P1o6St_bOjO9v4v44LMNMYcymOj
X-Proofpoint-ORIG-GUID: 9b_X9P1o6St_bOjO9v4v44LMNMYcymOj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX1lpubDSH8rfz
 VQRrMB0mQE3vp0pYuvhEHgiYjvyY3jSVt128gAkr5IXw6Wfow/uS3cv7UloP+AJSMRmyTwTLHOZ
 kG8xiK/0dnNUoXz/zPE891TWEwbqs5sUv5w0fBiEyyBJ6VCVWGtm
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=william.roche@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: William Roche <william.roche@oracle.com>

When poisoned pages are present on VM reset, make sure a pending I/O
doesn't take its data from a replaced poisoned memory page.
As pausing vCPUs on VM reset does not stop independent backend I/O,
we call vm_stop(RUN_STATE_PAUSED) before replacing poisoned backing
memory. It changes runstate, sends device-stop notifications, drains
blocked I/O, and flushes storage.

To undo the additional VM stop, we keep track of it with a new kvm_state
flag and restore the running-state notifications with a call to
vm_prepare_start(), before the existing resume_all_vcpus().

This new mechanism only takes place when a memory error was recorded
on the VM. Keeping unpoisoning step before loader and ROM restoration.

Signed-off-by: William Roche <william.roche@oracle.com>
---
 accel/kvm/kvm-all.c       | 28 ++++++++++++++++++++++++++++
 include/accel/accel-ops.h |  1 +
 include/system/kvm_int.h  |  1 +
 system/runstate.c         | 13 +++++++++++++
 4 files changed, 43 insertions(+)

diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
index 411f28dde2..1c47e1eec7 100644
--- a/accel/kvm/kvm-all.c
+++ b/accel/kvm/kvm-all.c
@@ -1478,13 +1478,40 @@ static QLIST_HEAD(, HWPoisonPage) hwpoison_page_list =
 
 static void kvm_unpoison_all(void *param)
 {
+    KVMState *s = kvm_state;
     HWPoisonPage *page, *next_page;
+    bool was_running;
+
+    s->restart_after_unpoison = false;
+
+    if (QLIST_EMPTY(&hwpoison_page_list)) {
+        return;
+    }
+
+    was_running = runstate_is_running();
+
+    if (vm_stop(RUN_STATE_PAUSED) < 0) {
+        error_report("Failed to stop VM before unpoisoning RAM");
+        return;
+    }
 
     QLIST_FOREACH_SAFE(page, &hwpoison_page_list, list, next_page) {
         QLIST_REMOVE(page, list);
         qemu_ram_remap(page->ram_addr);
         g_free(page);
     }
+
+    s->restart_after_unpoison = was_running;
+}
+
+/* Return and clear a restart request from accelerator reset handling. */
+static bool kvm_take_reset_restart_request(AccelState *as)
+{
+    KVMState *s = KVM_STATE(as);
+    bool restart = s->restart_after_unpoison;
+
+    s->restart_after_unpoison = false;
+    return restart;
 }
 
 void kvm_hwpoison_page_add(ram_addr_t ram_addr)
@@ -4295,6 +4322,7 @@ static void kvm_accel_class_init(ObjectClass *oc, const void *data)
     ac->rebuild_guest = kvm_reset_vmfd;
     ac->has_memory = kvm_accel_has_memory;
     ac->allowed = &kvm_allowed;
+    ac->take_reset_restart_request = kvm_take_reset_restart_request;
 
     object_class_property_add_enum(oc, "kernel-irqchip", "on|off|split",
                                    &OnOffSplit_type_info, NULL,
diff --git a/include/accel/accel-ops.h b/include/accel/accel-ops.h
index 9f3f329c44..2a1d84251c 100644
--- a/include/accel/accel-ops.h
+++ b/include/accel/accel-ops.h
@@ -34,6 +34,7 @@ struct AccelClass {
 
     /* system related hooks */
     void (*setup_post)(AccelState *as);
+    bool (*take_reset_restart_request)(AccelState *as);
     void (*pre_resume_vm)(AccelState *as, bool step_pending);
     bool (*has_memory)(AccelState *accel, AddressSpace *as,
                        hwaddr start_addr, hwaddr size);
diff --git a/include/system/kvm_int.h b/include/system/kvm_int.h
index 0876aac938..ee80ae4bda 100644
--- a/include/system/kvm_int.h
+++ b/include/system/kvm_int.h
@@ -168,6 +168,7 @@ struct KVMState
     uint16_t xen_evtchn_max_pirq;
     char *device;
     OnOffAuto honor_guest_pat;
+    bool restart_after_unpoison;
 };
 
 void kvm_memory_listener_register(KVMState *s, KVMMemoryListener *kml,
diff --git a/system/runstate.c b/system/runstate.c
index 56bfc5b07d..e1a816cab2 100644
--- a/system/runstate.c
+++ b/system/runstate.c
@@ -1044,9 +1044,22 @@ static bool main_loop_should_exit(int *status)
     }
     request = qemu_reset_requested();
     if (request) {
+        AccelState *as = current_accel();
+        AccelClass *ac = ACCEL_GET_CLASS(as);
+        bool restart = false;
+
         pause_all_vcpus();
         qemu_system_reset(request);
+
+        if (ac->take_reset_restart_request) {
+            restart = ac->take_reset_restart_request(as);
+        }
+        if (restart && runstate_check(RUN_STATE_PAUSED)) {
+            vm_prepare_start(false);
+        }
+
         resume_all_vcpus();
+
         /*
          * runstate can change in pause_all_vcpus()
          * as iothread mutex is unlocked
-- 
2.52.0


