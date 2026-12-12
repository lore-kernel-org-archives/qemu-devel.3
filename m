Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2080606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=u5OAhBlu;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=gFvruIvE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcV7a-0000tZ-PS; Sat, 12 Dec 2026 16:59:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xcV7Y-0000tI-Rt
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 16:59:12 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xcV7V-0007EX-Kb
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 16:59:12 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCLx4gr4141700; Sat, 12 Dec 2026 21:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=corp-2026-11-19; bh=yMjUxT1Vm18bmygV
 AqgBYTCMsg1zLmUAMl3RFg9ksa4=; b=u5OAhBlul3BT3PAzHBHZ5M5/q5VbZJnH
 z5lai+3m2aNb2k7QEeUZ6Jv8jqCqUDo+qNGJabT/lk/LpVQyGE2ea5nXeeFA1aa+
 QEuTvqWlUenqlwt3eR8ZnCHnoY9hhqKapCZgjC05fJAMcI+GM+ynyFvbFbA3gCOG
 BqxoQJJwqf+i76NjQ6+8DNfpSJ3SnJWKKiYkQ2jDS+TUCcZX5JvkJ2TxM8g/9aFg
 /bIIVABnx9trfTHRMCqomS8PifyCBUiHxys4l8EOQk93A/STaphRanO/xNUV6otI
 Grk48huigngNZKssWX3v0ndnKPnserdiis6CV03v/Kk4Bw64TimG0A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh50bmx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
 Sat, 12 Dec 2026 21:59:04 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11)
 with ESMTP id 6BCJg3x9843855; Sat, 12 Dec 2026 21:59:03 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012014.outbound.protection.outlook.com
 [40.93.195.14])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4jhcneskpd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
 Sat, 12 Dec 2026 21:59:03 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p19tMhekWYuDYGG21YYeS3I2LsLFkd+rZ41HIMEytZkCYg3V5gRRm948Ujkl5Ibh0QdvCyDyynGD7Bj0Uw2Wo5ktOgrPVLb32OcVw2Nik+oALmozt+V0yJ5WxzrkBOXMBh4Qq/0SVwpjq0RWWtzknVdzMYo0zzx/oU5G27l3FbDxlNHYju4rp2/VjUYGelZP1PWOGf5Ql9MSe5/6tgvP+JNaP6/ORPLIm+pERkRyxhKhuAiKs7YtV4SkpJZjhHsyI0jGKR02DIQRLTNdLbW9qQdA84RN7R1HtdTIwMloQtoj54y0wcrqtWl4YaPudXYV0c4741iCwr4mzH/LGcXbHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yMjUxT1Vm18bmygVAqgBYTCMsg1zLmUAMl3RFg9ksa4=;
 b=xOjvyZvTQucTyI8zVzD9JMljqlRddReVUfswm8sjM9dIkVzg96chNxfGI59iPBt5rMW8SbQM3Q90f4FNYs2zbq1CCzhg0OLceErYwqAcHF2Ps9+oUg0igm5d00QLEsMAlWZz0BuPdAC7cJk2fwAoCgcM+MszW+3nMwIMwOhP2u+574vwckAfO4oB5r2cpThncB4nygw8W2aknfVRVzaZAtTWb7QksmOx1+ApS/QuGMVg0HDw7A+wLtwuIzOfqF7hl1j9er7H4jyYJIySfY/f/JxmMPfZxgV00yCA5NwMhuXUijv9lTD8CaSl0juSXZk8YdPR4Nfc0XCQu5fTfWxnnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yMjUxT1Vm18bmygVAqgBYTCMsg1zLmUAMl3RFg9ksa4=;
 b=gFvruIvEnPD5MemNC1ZUH2FDiOD7C+KAkDckts3B1tTRlz/eeKd/QxmoMmFOzSjmC49gqzR6CUW1DCJpmeBGkhkyBvYKLUdU/N20y7qz/2I3zOeWoXHdABji/AUuHT9GSInZHBRkEN2kREtlD3lm6nxzLnDiggH6W1D68AFgIH8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CH3PR10MB7329.namprd10.prod.outlook.com (2603:10b6:610:12c::16)
 by CY5PR10MB5987.namprd10.prod.outlook.com (2603:10b6:930:29::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 21:59:00 +0000
Received: from CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71]) by CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71%4]) with mapi id 15.21.0688.015; Sat, 12 Dec 2026
 21:59:00 +0000
From: =?UTF-8?q?=E2=80=9CWilliam=20Roche?= <william.roche@oracle.com>
To: pbonzini@redhat.com, richard.henderson@linaro.org, philmd@oss.qualcomm.com,
 kvm@vger.kernel.org, qemu-devel@nongnu.org
Cc: david@redhat.com, peterx@redhat.com, william.roche@oracle.com
Subject: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
Date: Sat, 12 Dec 2026 21:58:57 +0000
Message-ID: <20261212215858.608765-1-william.roche@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CY5PR17CA0016.namprd17.prod.outlook.com
 (2603:10b6:930:17::15) To CH3PR10MB7329.namprd10.prod.outlook.com
 (2603:10b6:610:12c::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR10MB7329:EE_|CY5PR10MB5987:EE_
X-MS-Office365-Filtering-Correlation-Id: 8338fa62-0cea-481c-d6fa-08df589b209e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261022115727099003|261026140227099003|261022105027099003|261028144727099003|10067099003|6133799003;
X-Microsoft-Antispam-Message-Info: tY49JNs9IxIWXTcwkGABL7V/VnXOwTKaY/zYPbfxCC7Ns5jsPslG6y06/tSstT6yHXe7Bev30SyAPlzpgPB3dCeempqht5DiNBfyP4iBOgAQotywowtMBR0swuEI72QKazqYDtvMxRedesT8RFqRCD9hsPfQK/U3aZwL6e6A/urkAYSLRKou1mYT3rHWXXxkaCu1iCtXvcwqL5LwmIH9vTzQ6ITzhI2b3wLZ9mlWKrbMnUkLBQKy34/sQpaFThML4nZA12yrBfvP3bUcBo+3l3BkIaODOO+WAFSl1BNbvWxDCVxCnzVlxceKEuwyvahKgm9vgtAKKGbBCbhfVNW9Rv6ZdGhJuhETiUIKFAXAIrlK04jE1uZf4qoOj8YZ313l7hXRRRBdr11a+LFggdMSncnXSlfuyUmVje3zIi6HQ8TH86orPlad/jiUG4dZqAujBAA5OV2snvT20/+BVzURTz39h+83qGMujuyKgYRJPxiH0Ng2fTXDmExLElJmdMdq2a3GpH7gg8w2vmzQburokZqOniwRYrKYh7UKiWFDtRRJH6My0qSc9FXRiheJOmWTe8/aqo7VfbqZ5Fb+K0/qV8vJFeNOihlTVhp+lk+Fny3jnLL6Pp6fHWi57n8gv+BsDLhLbQVtzjuwPwHRJSWAXna0pWRto19jXixRtU7aKs0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB7329.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261022115727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VjFOJKwBokXx2l7Wpe/wvqpU+MKSzl6o04NQcL/9PeLRxrvIQ+7BT/Gs7jeh?=
 =?us-ascii?Q?gvsE0j2eQsN37PmUqa7PvLKoudtWEKtCAvPAL+Ty6tKcWEZZQcsty9o1DcrM?=
 =?us-ascii?Q?qPDtn6u4q/Bkvkoo7+db0AzjnFQx14SjHNMK9sJP1upLSu47fKzvdzfMq8ip?=
 =?us-ascii?Q?fT5kM0bDwpS5MQ7OtzMzro0Tt07QkRMwujiGNkyRPyNV2ZxU4/iFwbaeVLIE?=
 =?us-ascii?Q?DKQK/PqOT5w79KaJughHqVFW9mpLFeTaFJz9y5VBsHrdfoXd2I0+KlPRs0xs?=
 =?us-ascii?Q?QzJ9VcrYQ1NzhQmhw3DuVZ8+Lc3rzTE9RplN3cg+x/Dgcuvj39M3yHvprqPi?=
 =?us-ascii?Q?5uJ1e/k/DtLp8ExGVdXBt3tbKqqSOdWvS1XNDFae4mScqDl7Cruxibs0aiBH?=
 =?us-ascii?Q?TUHXBSDeP6k1NdbD7jag948CZfG2G4E3aHQUbs1T7TkL64JlDq7Y/ofXRDic?=
 =?us-ascii?Q?oflYBkGXI66EnXpEgyv9Kv6FRPH/2PHpBAUjcH4Kc5CYHCqGXPtf2Aybg/c+?=
 =?us-ascii?Q?+av7gOGeO12sm0ua2UALBpXcKPnEe7A0dBEe9+eNOBdpHfe9zVIEvo4g3xY6?=
 =?us-ascii?Q?W0IL8TOYq+BdmVn2508vymlUDM09Vchrw5SfneiDMAn9G6uCgwAD7EzRCU7G?=
 =?us-ascii?Q?5WL4mY9IceadPJQfUte+Y+IZIa32AIs1a75lhLwqkxz6cCgTRdllnc6hDJl3?=
 =?us-ascii?Q?erWGS+M5ebbjPEpxzdCmyuawsjIp/vBRrTP8s3jud0iWsrfG/p+vrY/DD1h0?=
 =?us-ascii?Q?c4sboC8bO8o+/U5U4BG4kc637tcpl6W9fxUhfkxVaXHy9IKMWObLRP5ZCliW?=
 =?us-ascii?Q?zTPUPVHNSd0AgiWtyrUUtYi7JkPPa1O29Scb3Qv9NX9JnzeLKEWNHTB3YEJ7?=
 =?us-ascii?Q?RtjnB63ZMjrIqAUDboAIdxTqVmX74KFtp/PUpSUVYY4GFzJtpyWQa6ZfByaq?=
 =?us-ascii?Q?Bvua88E9E3r9AV2+/HiSmkp45pTJBfuF41I3ZzgjCAeMqmrnTIwK51KKmMpH?=
 =?us-ascii?Q?9agluCgc3AzcGBu5stdtTxc3nH4nL0aSZHbqR8eTwuXsML0NNS0doRiqzynZ?=
 =?us-ascii?Q?EiI/yzZl0hWJEnRGS3mFUrc5lTzJaDDp/+OOWXadz6zdlVtgr/fAlJQhQk0D?=
 =?us-ascii?Q?ghUJ3zybUBO/yhxoiXVLXtqbxobgKNH4GvVz35Vvn9rPV9UPnL7DqPRQc7tU?=
 =?us-ascii?Q?12yS3cEE1RkR4CelbqH2KKro8/b4jBfI11VGKl0Ysj75ArynOM+wN8WcH/4b?=
 =?us-ascii?Q?PO0us45QCtsXSURz6K1f+NEmLyt8YHOEv9/vtXq7pUddnXfUwhFZCJofIaFd?=
 =?us-ascii?Q?vWoIj4V6Mb0ABIQg2UkiZSZc0VENfSP+tMdqFHOO3QPOF+fQDql7T+c0aRu4?=
 =?us-ascii?Q?IKEI2CZlTi6Km3j+Xxv3WWAffdYSEcKPBYf/i1BrlucwOI8j3MoOemLahXl9?=
 =?us-ascii?Q?9g5muePTAWmStyyjsEwWMMiHIb+8tF9eC483I1y+umlmZIIQeKEXR0+0Yi2T?=
 =?us-ascii?Q?s/P+6vq9XEVRhJrFUg5Cn9ha6gsG0+p8AtikU2NIHUJrJI0PrNJOEUkfsRZc?=
 =?us-ascii?Q?ebkUcqvcvNhXQK9Z0CSd/s7HOjUSgkxImcjq2AD6X/BIld3dxMTtFGElwYgn?=
 =?us-ascii?Q?fZEzjuo/C5657evjbM5KpD4/ttU/QUDydCq7Fj6IkDP+ZOBi0bOBNRXcavfh?=
 =?us-ascii?Q?lPwj0A5QgRty5kLFGVxzqaOFoA7EsbjIICaSSyBIz852csUxGmqgnXhW3w6i?=
 =?us-ascii?Q?zlyNepzFFQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: WhiEqs3NnluE6K3/H9lA4dsrdzeY5liFg5DUm3RVpQNTJIjJvMi4HKB+FxIo1pifATQrs/7AgXH+A/cml3dsNbvHd/4ehPITOPCk2Lm9c4GvLC9n9ADUWLlQ0btc3cwCEYeL6YMnIiB4W/TxUh66IWfdnIO93bXouy6ooNzbSsJLsnDIcinxGLSiih23e/l4BKKrEiQ9dL0HwatE0Z+6dljbBb+IH8A2poupF/F5WX9I7BnRmYKdfprncOrf8ekY25CtZjbaS0WgH1hhh4sikNikXsGZwO4YOTDG8AYgKWm/fglRQTvoPrTqBU3nSgOR08iNy4Z64Aw5+iScSIbtww==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: aLYxdpjnxvsBgkGjddIplKMPh4D7mRmwkZjAPliOl2yW1AKZOUqgzFMv7kdhOoCovcQLxxM7H/gy+xpEsup8sFWX3nTuZTAvfbbbWC3rr/oMrzazrV6y5q5F/RKf04Kpo8jdCpGJVYNvQoAlynB+UZwlZWm53BrZqtktOqnkbfk79uPMTyzMaC/vMqQul3LEPTdGf78oydGRTPGppFjyPTsrepGMOSyu76PasMQSWStj7GOZ26BBNkDvSPQrMZoKBWeUThsEOZovoDkPXPbDq9Lhb/r0QoHKi3h9DDyifJBuH+72NLS2tTNW5KavmvXvw7fQXVHyBJgryQGu0eQjNAS6rnD4//o/OjYI25FVyd4n/GghcOlNkBeu0KoJhHzpgpYzJeD5ZvuRAK87vtOojj2PKC6IMlGWW7JQ33ZWuMHYpoqGDTxYGeuFlAvGuLqZDmB+Vfq32Ptrq6CPNW7EibVIT3SJWsmMQVudLSPcUngt9jC5TSC7xlMqAgkjlU3VOZpisTj3ReMs7Yrbp+S1pFAA5dh0lomMWn6xJjmVpRhPM8jCldAAq5qRUfmsTCsOPULLSs7h5Cr8rRg0bUdo9IXBbjtYYaJhcJzjCx2Rips=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8338fa62-0cea-481c-d6fa-08df589b209e
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB7329.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 21:59:00.2024 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hWEZriAzZa32Tuhw4/IQ2bsgeB3tiFJiLljnf7hs8oQC0JIUR5kafNMa15GXo36zCVnV6BgfvCX3cR32/U/yNdNNVNda/UAVbVGluvqhBz8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB5987
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 bulkscore=0
 spamscore=0 adultscore=0 mlxlogscore=860 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612120087
X-Proofpoint-GUID: xBRsRgmus8ZiCmfC6fnDaQIRHmlbn6TW
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b1dc3a8 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8
 a=9aqncnzEvuuMkLmRsicA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092
X-Proofpoint-ORIG-GUID: xBRsRgmus8ZiCmfC6fnDaQIRHmlbn6TW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX+OOL4zx+0GlN
 J+QXzqqyNmE9D9fgpgy+Us3ioP4hLX4l7+mb1hx9xDboIWO7gObc6S+J4bPC7cBYWHOPhobPSOm
 RKVKtwchgXO6bAm5hGKQBM/jhwdyye3FiFF8BJg7OyD6v5jqrVA+
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX4IQJZ38KPr/S
 uxooQqlq3hxCD2FaHhTsqJuMtnlVGOL1AKeLMPa1BnSy2OtB+0Dnr22ERXH2nZzrtpWC9ds9ymc
 IigFzhPh4wp1rQl4kDrHzB3r//n3bizx3viWPB/QzGeBwcLm2OAb0dIW8NhUp4Wk4zjrOFm6qof
 FvHIddBSEi+OVbYZjClgWYSWiLua0FHgArG7NHEBI465w5KovmTEsT3ndSn9leNe5158c8kbaj7
 NqhiDqoW8Vbxl5SVBkWZ2VhR/PogHKZjisL8Bn2h/zzJz0r+fC+GToeG12ExPZuUOfSoDHkMhKD
 7XSKd+bcICLVdqiEcc479GLXcaWiPn0UkFHvl/YImu12ri24OFJWQNVMHhJqvxxQ5b+ljkg0+y4
 auwncyXcEtd5yY9Tef4Tu/1W0a4ZLJusjhDpWDRHcHVFN2bb0gUk5umpiQvgpkYqJILKN/cG2KJ
 tKruJml6ukmQYhYIzrBOTnDBYx6DxAbrb5HsPW80=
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: William Roche <william.roche@oracle.com>

Hello,

I think I have identified a possible corruption bug on the VM reset
phase when the VM has a poisoned memory page, and I would like to
have your feedback about it:

When the VM memory is impacted by a hardware memory error, Qemu tracks
the poison locations, and is able to replace them with a clean memory
page on "VM reset". In other words, if the VM is rebooted, the
poisoned locations are replaced with new pages, calling
kvm_unpoison_all(), so that the VM can run with its full capacity
after the reboot.

The sequence is currently:
 main_loop_should_exit()
    pause_all_vcpus()
    qemu_system_reset(reason)
        pc_machine_reset()
            qemu_devices_reset(reason)
                kvm_unpoison_all()
                    qemu_ram_remap() for each poison entry
				[Discards/replaces the affected memory]
                resettable_cold_reset_fn(sysbus)
                    device-tree reset traversal
                        virtio_pci_reset()
                            virtio_bus_reset()
                                virtio_reset()
                                    virtio_set_status(vdev, 0)
					[backend stop]
 
For vhost-scsi, that backend stop path is:
  vhost_scsi_set_status()
        vhost_scsi_stop()
            vhost_scsi_clear_endpoint()
                VHOST_SCSI_CLEAR_ENDPOINT ioctl
			[Kernel disconnects the endpoint
			 and drains outstanding I/O]
            vhost_scsi_common_stop()
                vhost_dev_stop()
 
For kernel vhost-net backed by TAP, it is:
  virtio_net_set_status()
        virtio_net_vhost_status()
            vhost_net_stop()
                vhost_net_stop_one() for each queue pair
                    vhost_net_set_backend(fd = -1) for each queue
                        VHOST_NET_SET_BACKEND ioctl
				[Kernel detaches and synchronizes
				 backend I/O]
                    vhost_dev_stop()

As we can see, Qemu starts to pause all vcpus, so that the system is
"suspended" while we replace the memory.
But Some IO subsystems can continue to perform IOs even when the vCPUs
are suspended.
This would be the case for example with vhost_scsi and vhost_net or
VFIO.

But we can notice an ordering issue: the devices reset callback is
executed ater the kvm_unpoison_all() call.

A pending IO operation, referencing a memory area could still be
performed after the poisoned memory is fixed/replaced/remapped.
So imagine the case where this pending IO would take data from the
poisoned page location:
	- Before the remapping, this IO would fail (the failure
	  condition depends on the hardware/software stack used),
	- but after the remapping, the IO could be reading data from the
	  clean page replacing the poisoned one.
	  Getting its data from a valid blank page,
	  and leading to an IO corruption !

Note that I haven't been able to create a test case showing a corruption
with this possible race condition.


The reset callback of a device stops, drains and reinitializes the
device.

So I'm suggesting to force a drain and flush of the block I/Os before
the page remapping only in the case where a poisoned page needs to be
replaced. And the reinitialization, loader and ROM restoration continue
to be performed after the memory replacement.

The attached Patch forces a vm_stop before the memory remap, takes note
of it, and calls vm_prepare_start(false) to trigger the VM state-change
and prepare the VM to resume with resume_all_vcpus() (only if vm_stop
was used).

Could you please let me know what you think about this possible tiny
race condition and more importanly if my fixing approach is correct ?

If not, would you suggest another way to protect I/Os from poisoned
memory reset on reboot ?

Thanks in advance for your feedback.
William.


William Roche (1):
  system/physmem: protect I/O from poisoned memory reset on reboot

 accel/kvm/kvm-all.c       | 28 ++++++++++++++++++++++++++++
 include/accel/accel-ops.h |  1 +
 include/system/kvm_int.h  |  1 +
 system/runstate.c         | 13 +++++++++++++
 4 files changed, 43 insertions(+)

-- 
2.52.0


