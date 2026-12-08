Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DA1606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ha14RX9o;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=WHn4KJdu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayj6-0006vS-Cq; Tue, 08 Dec 2026 12:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaydZ-0006ns-MN; Tue, 08 Dec 2026 12:06:01 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaydM-0001j7-Ef; Tue, 08 Dec 2026 12:05:46 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvmG540484; Tue, 8 Dec 2026 09:05:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Y6SmVcV2AhsQhjdxJJBT3K/sSzww0kObsxeHibcIy
 +U=; b=ha14RX9oE4phd02KPq2Egj3C1kcuQd+ZDveZ8ALgIM3YW9YqCshGG6Yye
 7grFa8qNmXGBkk2lFJFb5gKlAzy+YFN0C9dbRweLzI/YmSstjBwQhQlX3YkFdLsJ
 6FtEIuQwshcDCsyLJrnAYRdDou4XUFVIcj76zCLoLj1rvvsDpPSvUN3diwPv7TB0
 yZXPhCLcLcBytopTQ+q3gITFyhWp2aWCq/KwVIip6gI3lzdG9X59iEPvTdToO89a
 Mq4OcHwuJjyOmrqze5rvNn1a7nrlnAVBmYsAXknZxo2ft+CKfmSz543yVr5KFhBG
 k6A8JMNjWehv94FbOPn1KJr4AlBoA==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021116.outbound.protection.outlook.com [52.101.57.116])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguey-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJntVdV/I+xEoYofK+O4GLerZYsTwsoXALfnZxgcXsSgTnYWM7B0GwZnmKhyk5en9Ee18cH6lHRdyi5OKopdtHKzcZXR0/SylQ08j58QeUwNm8Ql3vYY58I9axHim3gaX7iwaKEPmjloaZLBahrsVCroNt4b/5vsegVli1s0KKrWJzEixzfxwlJqDY7HDYWydW8WKJ+EuA/mSFQLOGRV5jLQpbt3/Ejj2yN/TL71B630iwChWkg5FuK3G1AY828FbT4Jlt7EIfe0szRe8BxMajO2JNl9IHIMSMv6NkB85YW6XG3JXI5547BzYWJpujwkq4jUI4anSIU0IzhWkn7jng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y6SmVcV2AhsQhjdxJJBT3K/sSzww0kObsxeHibcIy+U=;
 b=t3M7VDsMt8eVPT5/Bcd+sJ0QNnYIVNBXCUtyoDZjir5i3HlAA4ScdY8QLjwNLdlXSgxXE7u0tAnkZPpdIqJEaABGLXot40fqT6vKXQ+M71YCbiI0gpZeZtqse6dH91ekqfNi69/qLvHDrhRabZMSBwujiYwvI3w5pqBjihAzR/8L+sOR5YQ/2EEt96RC15R7lwXhcJY9VuV7iaaJbLJ8gn9kwggywGLjQ/HsRncIVUCNrNvZlBf4lYm+QSKN+wdX5lOiqMdGLQw8MIxkVF+UJamM7F0z8EbuCH9S2hOgCdbktAKhAwN0IWkwQQufeTHccPV7XD+qeauZnKZwzWBZxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y6SmVcV2AhsQhjdxJJBT3K/sSzww0kObsxeHibcIy+U=;
 b=WHn4KJduXJR3gqtYgu77yFNgg91ejjtbKVaUi/HC1IJzQcPo8mLaUKwcDKFvSpAf3LBcO8noA8umR37RMBVhj3seY5Ktye6sjFYHr7LPqCE9aNsxgwkjrB3UEThxL8NnloKRM1nK/BRfIegi/TFHpb0lFq9lWabtUqpAEjcsmEarwR4Xj7NsX3/t9ZgKlxpGgcpAGT7suh6+jHBq49XpEaB4BfWaW85IeTYCFIu/M3aq+EDGy8wwpVZavYfg5c5Z5iWtdOsPNXYzFUL9F+HWnpbl8Ji+LuDE/0+xlT51mIdLdeIWiNIV9pql+/W8lEPcGraL4zfmSE5CY+d+G68q+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:05:02 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:05:01 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 26/27] hw/gpio/pca9554.c: remove old device implementation and
 header files
Date: Tue,  8 Dec 2026 17:00:23 +0000
Message-ID: <20261208170322.2021845-27-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0039.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::7) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: c670eb3b-b0f1-4340-c756-08df554d651b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|921020|261028144727099003|261102123227099003|56012099006|260925021911599003|260925022911599003|260925021311599003|10067099003|22082099003|18002099003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: vmLYoJBEYcDBhYl6GSJd04u/nK1no/yyoq+eXEmxPOzyfsjaQ8eCWGVF15lAU89hhzO88oNatCPQZQFylboPDMTpooTVr1Mdd9toUloaMn9LNiS3z9XuG5IQAkXtI+nX7urJtzJqQb/vKJgWFfd6jpJQbGpfzxbZNtELJ+e46EcG/31Uks7JH+7PMv7fYegxCz1njbFEq3OWu8af9vxEoArX31YipnZieeNFMSTWEgEwQPNUxgT03n3GJSipbMYkacC5fS2JRv/XB2w+e/+MHxPj0H6LhPI80htrMJihBFvBNz1nufIsRTDF0oozYARW1gJuBW6rtHx+2AlXTY48wxLnjQornoS8ixLoaA86yplCNXCIl6jxCgKgLY7/h5ZVSqpsH0/HxKY+TUwWN+sp7dmUf0OhnOSars/BLeg+JmRU8zB75Folz+eJMDIac23/VS8LPupZFIWVosf+KEFB7SKzDIBXrAkiKkfVXLbi39GpHzv0K/zKiISv8E+WDgY+9Hocrs5VUyqbN9nqZXYd6lJCY3glIo61gESutl+EYR/W3qWVV+gBOUYoZjDytA5fhm2v6mBMJgk2F6Q9oxwLnLw4FVXlCyuwAWiyvqqfSwbYgfcuXS+3RWMvtOTcXAheUnMPCTVfXSVcIEtKYordCLZ3Ro5f0zbIDjSLnmrpfvbnMaQflLcL8/QVN3Vv2LlApYMLmjxrta9vWg8Y/j6FIoXBevk3gmR2p3cO+Sjzt5cp8mlvg9FP/5GHP2yoBsf7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(921020)(261028144727099003)(261102123227099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(22082099003)(18002099003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eFtN7Lyq9OzQG0ZxBTb+bFKi1Gyw5CGagoApaJRFt3fK8ENNPFwih8qVdFS5?=
 =?us-ascii?Q?ZumqwmHX6h0gmbawPEn9GsYFG5X1Mu5AngfNceI4iU5UXwAiEg+Lw1Jl1pDd?=
 =?us-ascii?Q?M/ct4S2+/+41uB3kLwtlQZYhT3g5RuXy7fc6xHmgnnnbLyNuLhGnFXXt1omE?=
 =?us-ascii?Q?TBh/OxC8y//WE/xArkBoL9pUuLlO/kjbb8eRyCaSSZ11tm8sdsa+WYPrZ4Jd?=
 =?us-ascii?Q?H25rWWLMgX/gneBGFeUesIFM2iDnfB49Rr/bcgqaB429xsHmpsSNMHiTWvIK?=
 =?us-ascii?Q?K3pfLIpd0Ut5bXNq/rkHfgVxU3m6VJKG5LNC+QQHuBIGf5rlJYDJzBaza50I?=
 =?us-ascii?Q?TE+fduyFB8bns/3ABKC5E5quq7t+jgG+ATUPkL5eJXQut+d75vVnw2VIvlmB?=
 =?us-ascii?Q?xKbQy5Lw3JACL24yPvnzuMiYSrICchL8j1Mk4N7ru2B/3zIkoHxyqiWCdxVY?=
 =?us-ascii?Q?Ejdzy6JUTzTOSrwtAu9Q1GHEDS8uEyVaRtqPw9uoWX+111bxBYKzZiRLloOf?=
 =?us-ascii?Q?7PymOzPsZ6d7e7O+NYxACHmakNU0ZRHh+1Ec+aAW5aj+Cp2GD3TDoBRZ3CWP?=
 =?us-ascii?Q?yihf5IK74AhSE5Jas1EKnD2JtyGe8lc78GH9ArwRvHqMLr6fYQsAQFMaOqvK?=
 =?us-ascii?Q?Q/QUnjVTvjx1kuXFxseeZ3Oz6StMwWChcah9ruH6+E6nwnBbjhRgZu9V/oSB?=
 =?us-ascii?Q?niVLieiou2L9gr2xxRwkZ4MBfjL+aQ17k46vh8t3cyEM7Ee51gu6d/HIECNg?=
 =?us-ascii?Q?lXiZx73mF+h79qF6CaqhyiH98E2FpvfpbvqYOq4UfBJXesBV95CTCQT8mj0s?=
 =?us-ascii?Q?1v/+4h2cwsAOHB77h2NU7QvnJJm6ienY0rjpylVLTpCOJeJLS4k6J6D67LoV?=
 =?us-ascii?Q?0anUaYlN/70y+kqqT0QmTLEUDUFu3Ura+dX0MLJ/I+tnnTbmJGwrlT4rupre?=
 =?us-ascii?Q?GL0AQC66IZK6RpLCqo0PfPeRPVrC3PStBm5TIXbM2nvR+z2ZjPv8rcsh9/K+?=
 =?us-ascii?Q?K+gO8pNw5GCOp2+2HPaDDCX12FBo1NJm3bX5VkNLfpP9q+zvQ/5hulN+5Pgd?=
 =?us-ascii?Q?svQL0FNInh7D8dvbw5wGCLo3NNkmy0inI8Be0pj8uJfQ9UZJF+XbFO3ra4IJ?=
 =?us-ascii?Q?Ql7LjvZAM/vGgYua4pOhFE9JHY7xUB8bPnhgvk9Kl8qdSJIz5W6OgWA5RKk5?=
 =?us-ascii?Q?qoUvCbS8RlN3OBKD/wzgo/ADbRlP+WnhYqNPt5xiy77R5WC75MHbUZpE2CRE?=
 =?us-ascii?Q?RCw/yIEMEDe50LBXPEC4CwG74pOB1NYck7WmirbmlVw/SoRWD7iGz6j2YsRU?=
 =?us-ascii?Q?7OBMAY50G8K89neLtS6I9Z3UZvujx4ujJ9UNp6uJllV53BbY0+4NtUDxl0dU?=
 =?us-ascii?Q?uNbzmbNmK95PCzRcNtwwdC8ihcjRCwhhGZr/r+QVlDx7UicgKd0MdD/BhBZ2?=
 =?us-ascii?Q?p5U2jMhLqnmm/ojmVqkQ/39GjQI336W8GV0X/JH2E/lPJRwk6oJrzzSWCvRU?=
 =?us-ascii?Q?C5RZBWFrIc97c+gQOjiM0jKj2cmWRvWDYuEImHr1vjQ0pUU7F6vWejiZZR09?=
 =?us-ascii?Q?CbDxK/X3p/UKcCJaUlEIM2alsuholiC7phZaZbHSQUATqzrXXObJ1RT768/k?=
 =?us-ascii?Q?Z1pBdp6YUN6P+opCyfDpatIa8mEyZ/ymhn2djbidpGaIZOEZMknzetZyLqyO?=
 =?us-ascii?Q?OQDHvv44sTAbQAH+jdpHU4sIn6sKXqQ393FKT9I6Vh+M2gbZ9dTxkjY35pAW?=
 =?us-ascii?Q?TjrAdSU/xpwMLNznCI9wuNM4arFSTFk=3D?=
X-Exchange-RoutingPolicyChecked: m6nql0fOxhVXBZL/HTQzBmuZvHni5w09Y+AyvD0KdzYsqvmE0IG0SUKzBrGtEsRStBybs4TcW/JpTSApiwL/S23PxehNbUSu+1tgSpkGcj+bXyc8+OOcL0Ze5DU/c06A5CSgJiDuafoGCUqL38NeIxOTc+t95I81Nia8QvBK4qJA+h1Yd0zgFYvnrNpoZh5Kml3YOMy1VkYlwCK9d7DCbIbFZBB6L+u67X0WjEo94U4NIttMwO/vUqSbGkC3yRnPWj+7AwhwW+KOw6bdCA8NlRiarnTuU/1pv8nW3NmvWslTQDAmj3tSJE5FAffHCS3vHecQylV9LWyJfEGFPLWI5A==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c670eb3b-b0f1-4340-c756-08df554d651b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:05:00.9965 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hKfsSeiSqbNQoM1jCzgavnfylMeoUjuk8WPuEuXBeS+nAvKkvHJP08XFy2qe5nr/TPO8yW4jSAj5WAxb29Btk5ekDixVbPRI5u13nEUc+E8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX3Ax5IiteQes0
 d3KwJUA+97lUExFjpE6LxLAT6ljAPto1MBu1OzpyX+iYizC57ImgRsD7LHGFjkqGAQX4cGHHEfg
 0L7ToPhi+1ekciH64GCp/nlq83iMmF0=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1838c0 cx=c_pps
 a=VPmHu6eXMPg+68oZcjUWEA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=eHD2BpAdMdAMUtAsYEIA:9
X-Proofpoint-GUID: SWITLB6dHPpFd2E662BNVNmC71r71Oa_
X-Proofpoint-ORIG-GUID: SWITLB6dHPpFd2E662BNVNmC71r71Oa_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+0HFOabvVJ5u
 GMR8O5CbXzbstK9oQsyRv/FW3Uo2LGhiVJ3KFfSglzOaBTIusiBbgFS9DyaLT4Z+4SUrjCpnhih
 6ldSjTOPKMEsUjJEznTCm2LZd9FgKSPi0ojdNNfzpDf/FcOuIu9e8vtNfe92omvG7w1lCO+vAD2
 nAsowb8v0vozRmDkJ3UjmBvEju3CdE3C///HUsbmvJ0nyG6Vbia96j/1p5OCnnR++4Yh1xGHTEn
 EMpT1c+Mof9Hs/WH0KawyAP4wmU9ypnrNZGUPP/J2IubrxDRbJOAxSPueWwrP13ozVSP0NebGkO
 oGCKo7bcYX/8l7kifQkGn7gXVH/WUEqhPLysBs1ABw4VGuqwS9keu3JenqOQjMeJON7VsgSxK3Z
 Y4NZk9l6VbsVDKs30cowZuZNKRT0FlBi7qX0lyoEUzu6dc3/qcHGuH7IVZ9lJK1M3xCbqOhl91a
 h9oNS0AYbVOsIG8FS4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are no longer needed now that everything is contained within pca9552.c.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 include/hw/gpio/pca9554.h      |  39 ----
 include/hw/gpio/pca9554_regs.h |  19 --
 hw/gpio/pca9554.c              | 359 ---------------------------------
 3 files changed, 417 deletions(-)
 delete mode 100644 include/hw/gpio/pca9554.h
 delete mode 100644 include/hw/gpio/pca9554_regs.h
 delete mode 100644 hw/gpio/pca9554.c

diff --git a/include/hw/gpio/pca9554.h b/include/hw/gpio/pca9554.h
deleted file mode 100644
index ac835371aa..0000000000
--- a/include/hw/gpio/pca9554.h
+++ /dev/null
@@ -1,39 +0,0 @@
-/*
- * PCA9554 I/O port
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-#ifndef PCA9554_H
-#define PCA9554_H
-
-#include "hw/i2c/i2c.h"
-#include "qom/object.h"
-
-#define TYPE_PCA9554 "pca9554"
-#define TYPE_PCA9536 "pca9536"
-typedef struct PCA9554State PCA9554State;
-DECLARE_INSTANCE_CHECKER(PCA9554State, PCA9554,
-                         TYPE_PCA9554)
-
-#define PCA9554_NR_REGS 4
-#define PCA9554_PIN_COUNT 8
-#define PCA9536_PIN_COUNT 4
-
-struct PCA9554State {
-    /*< private >*/
-    I2CSlave i2c;
-    /*< public >*/
-
-    uint8_t len;
-    uint8_t pointer;
-
-    uint8_t regs[PCA9554_NR_REGS];
-    qemu_irq gpio_out[PCA9554_PIN_COUNT];
-    uint8_t ext_state[PCA9554_PIN_COUNT];
-    char *description; /* For debugging purpose only */
-    bool hw_dir; /* Honor pin direction */
-};
-
-#endif
diff --git a/include/hw/gpio/pca9554_regs.h b/include/hw/gpio/pca9554_regs.h
deleted file mode 100644
index 602c4a90e0..0000000000
--- a/include/hw/gpio/pca9554_regs.h
+++ /dev/null
@@ -1,19 +0,0 @@
-/*
- * PCA9554 I/O port registers
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-#ifndef PCA9554_REGS_H
-#define PCA9554_REGS_H
-
-/*
- * Bits [0:1] are used to address a specific register.
- */
-#define PCA9554_INPUT       0 /* read only input register */
-#define PCA9554_OUTPUT      1 /* read/write pin output state */
-#define PCA9554_POLARITY    2 /* Set polarity of input register */
-#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */
-
-#endif
diff --git a/hw/gpio/pca9554.c b/hw/gpio/pca9554.c
deleted file mode 100644
index 07bb00babf..0000000000
--- a/hw/gpio/pca9554.c
+++ /dev/null
@@ -1,359 +0,0 @@
-/*
- * PCA9554 I/O port
- *
- * Copyright (c) 2023, IBM Corporation.
- *
- * SPDX-License-Identifier: GPL-2.0-or-later
- */
-
-#include "qemu/osdep.h"
-#include "qemu/log.h"
-#include "qemu/module.h"
-#include "qemu/bitops.h"
-#include "hw/core/qdev-properties.h"
-#include "hw/gpio/pca9554.h"
-#include "hw/gpio/pca9554_regs.h"
-#include "hw/core/irq.h"
-#include "migration/vmstate.h"
-#include "qapi/error.h"
-#include "qapi/qapi-builtin-type-infos.h"
-#include "qapi/visitor.h"
-#include "trace.h"
-#include "qom/object.h"
-
-struct PCA9554Class {
-    /*< private >*/
-    I2CSlaveClass parent_class;
-    /*< public >*/
-
-    uint8_t pin_count;
-};
-typedef struct PCA9554Class PCA9554Class;
-
-DECLARE_CLASS_CHECKERS(PCA9554Class, PCA9554,
-                       TYPE_PCA9554)
-
-#define PCA9554_PIN_LOW  0x0
-#define PCA9554_PIN_HIZ  0x1
-
-static const char *pin_state[] = {"low", "high"};
-
-static void pca9554_update_pin_input(PCA9554State *s)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    int i;
-    uint8_t config = s->regs[PCA9554_CONFIG];
-    uint8_t output = s->regs[PCA9554_OUTPUT];
-
-    for (i = 0; i < pc->pin_count; i++) {
-        uint8_t bit_mask = 1 << i;
-        uint8_t old_value = s->regs[PCA9554_INPUT] & bit_mask;
-        uint8_t new_value;
-
-        if (config & bit_mask) {
-            /*
-             * Input: the pin is Hi-Z with a pull-up, so it reads high
-             * unless an external device drives it low.
-             */
-            if (s->ext_state[i] == PCA9554_PIN_LOW) {
-                s->regs[PCA9554_INPUT] &= ~bit_mask;
-            } else {
-                s->regs[PCA9554_INPUT] |= bit_mask;
-            }
-        } else {
-            /* Output: the push-pull stage drives the output register level. */
-            s->regs[PCA9554_INPUT] = (s->regs[PCA9554_INPUT] & ~bit_mask) |
-                                     (output & bit_mask);
-        }
-
-        /* drive the per-pin GPIO output only if the pin level changed */
-        new_value = s->regs[PCA9554_INPUT] & bit_mask;
-        if (new_value != old_value) {
-            qemu_set_irq(s->gpio_out[i], !!new_value);
-        }
-    }
-}
-
-static uint8_t pca9554_read(PCA9554State *s, uint8_t reg)
-{
-    switch (reg) {
-    case PCA9554_INPUT:
-        return s->regs[PCA9554_INPUT] ^ s->regs[PCA9554_POLARITY];
-    case PCA9554_OUTPUT:
-    case PCA9554_POLARITY:
-    case PCA9554_CONFIG:
-        return s->regs[reg];
-    default:
-        qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected read to register %d\n",
-                      __func__, reg);
-        return 0xFF;
-    }
-}
-
-static void pca9554_write(PCA9554State *s, uint8_t reg, uint8_t data)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    uint8_t pin_mask = (1 << pc->pin_count) - 1;
-
-    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
-    data &= pin_mask;
-
-    switch (reg) {
-    case PCA9554_OUTPUT:
-    case PCA9554_CONFIG:
-        s->regs[reg] = data;
-        pca9554_update_pin_input(s);
-        break;
-    case PCA9554_POLARITY:
-        s->regs[reg] = data;
-        break;
-    case PCA9554_INPUT:
-    default:
-        qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected write to register %d\n",
-                      __func__, reg);
-    }
-}
-
-static uint8_t pca9554_recv(I2CSlave *i2c)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    return pca9554_read(s, s->pointer & 0x3);
-}
-
-static int pca9554_send(I2CSlave *i2c, uint8_t data)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    /* First byte sent by is the register address */
-    if (s->len == 0) {
-        s->pointer = data;
-        s->len++;
-    } else {
-        pca9554_write(s, s->pointer & 0x3, data);
-    }
-
-    return 0;
-}
-
-static int pca9554_event(I2CSlave *i2c, enum i2c_event event)
-{
-    PCA9554State *s = PCA9554(i2c);
-
-    s->len = 0;
-    return 0;
-}
-
-static void pca9554_set_ext_state(PCA9554State *s, int pin, int level)
-{
-    if (s->ext_state[pin] != level) {
-        s->ext_state[pin] = level;
-        pca9554_update_pin_input(s);
-    }
-}
-
-static void pca9554_get_pin(Object *obj, Visitor *v, const char *name,
-                            void *opaque, Error **errp)
-{
-    PCA9554State *s = PCA9554(obj);
-    int pin, rc;
-    uint8_t state;
-
-    rc = sscanf(name, "pin%2d", &pin);
-    if (rc != 1) {
-        error_setg(errp, "%s: error reading %s", __func__, name);
-        return;
-    }
-    if (pin < 0 || pin >= PCA9554_GET_CLASS(s)->pin_count) {
-        error_setg(errp, "%s invalid pin %s", __func__, name);
-        return;
-    }
-
-    /*
-     * Report the physical pin level. The input register is kept in sync by
-     * pca9554_update_pin_input(): output pins mirror the OUTPUT register and
-     * input pins reflect the externally driven (or pulled-up) level, so it
-     * holds the wire level regardless of the configured direction.
-     */
-    state = (s->regs[PCA9554_INPUT] >> pin) & 0x1;
-    visit_type_str(v, name, (char **)&pin_state[state], errp);
-}
-
-static void pca9554_set_pin(Object *obj, Visitor *v, const char *name,
-                            void *opaque, Error **errp)
-{
-    PCA9554State *s = PCA9554(obj);
-    int pin, rc, val;
-    uint8_t state, mask;
-    g_autofree char *state_str = NULL;
-
-    if (!visit_type_str(v, name, &state_str, errp)) {
-        return;
-    }
-    rc = sscanf(name, "pin%2d", &pin);
-    if (rc != 1) {
-        error_setg(errp, "%s: error reading %s", __func__, name);
-        return;
-    }
-    if (pin < 0 || pin >= PCA9554_GET_CLASS(s)->pin_count) {
-        error_setg(errp, "%s invalid pin %s", __func__, name);
-        return;
-    }
-
-    for (state = 0; state < ARRAY_SIZE(pin_state); state++) {
-        if (!strcmp(state_str, pin_state[state])) {
-            break;
-        }
-    }
-    if (state >= ARRAY_SIZE(pin_state)) {
-        error_setg(errp, "%s invalid pin state %s", __func__, state_str);
-        return;
-    }
-
-    if (s->hw_dir) {
-        /* Warn and ignore if the guest has configured this pin as output */
-        if (!((s->regs[PCA9554_CONFIG] >> pin) & 0x1)) {
-            qemu_log_mask(LOG_UNIMP,
-                          "%s: pin %d is configured as output, "
-                          "ignoring external set\n",
-                          s->description, pin);
-            return;
-        }
-        /* Drive the external input level */
-        pca9554_set_ext_state(s, pin, state != PCA9554_PIN_LOW);
-    } else {
-        /* Legacy behavior: force output mode and drive */
-        /* First, modify the output register bit */
-        val = pca9554_read(s, PCA9554_OUTPUT);
-        mask = 0x1 << pin;
-        if (state == PCA9554_PIN_LOW) {
-            val &= ~(mask);
-        } else {
-            val |= mask;
-        }
-        pca9554_write(s, PCA9554_OUTPUT, val);
-
-        /* Then, clear the config register bit for output mode */
-        val = pca9554_read(s, PCA9554_CONFIG);
-        val &= ~mask;
-        pca9554_write(s, PCA9554_CONFIG, val);
-    }
-}
-
-static const VMStateDescription pca9554_vmstate = {
-    .name = "PCA9554",
-    .version_id = 0,
-    .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
-        VMSTATE_UINT8(len, PCA9554State),
-        VMSTATE_UINT8(pointer, PCA9554State),
-        VMSTATE_UINT8_ARRAY(regs, PCA9554State, PCA9554_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA9554State, PCA9554_PIN_COUNT),
-        VMSTATE_I2C_SLAVE(i2c, PCA9554State),
-        VMSTATE_END_OF_LIST()
-    }
-};
-
-static void pca9554_reset(DeviceState *dev)
-{
-    PCA9554State *s = PCA9554(dev);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-    uint8_t pin_mask = (1 << pc->pin_count) - 1;
-
-    s->regs[PCA9554_INPUT] = pin_mask;
-    s->regs[PCA9554_OUTPUT] = pin_mask;
-    s->regs[PCA9554_POLARITY] = 0x0; /* No pins are inverted */
-    s->regs[PCA9554_CONFIG] = pin_mask; /* All pins are inputs */
-
-    memset(s->ext_state, PCA9554_PIN_HIZ, pc->pin_count);
-    pca9554_update_pin_input(s);
-
-    s->pointer = 0x0;
-    s->len = 0;
-}
-
-static void pca9554_initfn(Object *obj)
-{
-    PCA9554Class *pc = PCA9554_GET_CLASS(obj);
-    int pin;
-
-    for (pin = 0; pin < pc->pin_count; pin++) {
-        char *name;
-
-        name = g_strdup_printf("pin%d", pin);
-        object_property_add(obj, name, "str", &str_type_info,
-                            pca9554_get_pin, pca9554_set_pin,
-                            NULL, NULL);
-        g_free(name);
-    }
-}
-
-static void pca9554_gpio_in_handler(void *opaque, int pin, int level)
-{
-    PCA9554State *s = PCA9554(opaque);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-
-    assert((pin >= 0) && (pin < pc->pin_count));
-    pca9554_set_ext_state(s, pin, level);
-}
-
-static void pca9554_realize(DeviceState *dev, Error **errp)
-{
-    PCA9554State *s = PCA9554(dev);
-    PCA9554Class *pc = PCA9554_GET_CLASS(s);
-
-    if (!s->description) {
-        s->description = g_strdup(object_get_typename(OBJECT(dev)));
-    }
-
-    qdev_init_gpio_out(dev, s->gpio_out, pc->pin_count);
-    qdev_init_gpio_in(dev, pca9554_gpio_in_handler, pc->pin_count);
-}
-
-static const Property pca9554_properties[] = {
-    DEFINE_PROP_STRING("description", PCA9554State, description),
-    DEFINE_PROP_BOOL("hw-dir", PCA9554State, hw_dir, false),
-};
-
-static void pca9554_class_init(ObjectClass *klass, const void *data)
-{
-    DeviceClass *dc = DEVICE_CLASS(klass);
-    I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
-    PCA9554Class *pc = PCA9554_CLASS(klass);
-
-    k->event = pca9554_event;
-    k->recv = pca9554_recv;
-    k->send = pca9554_send;
-    dc->realize = pca9554_realize;
-    device_class_set_legacy_reset(dc, pca9554_reset);
-    dc->vmsd = &pca9554_vmstate;
-    device_class_set_props(dc, pca9554_properties);
-
-    pc->pin_count = PCA9554_PIN_COUNT;
-}
-
-static void pca9536_class_init(ObjectClass *klass, const void *data)
-{
-    PCA9554Class *pc = PCA9554_CLASS(klass);
-
-    pc->pin_count = PCA9536_PIN_COUNT;
-}
-
-static const TypeInfo pca9554_types[] = {
-    {
-        .name          = TYPE_PCA9554,
-        .parent        = TYPE_I2C_SLAVE,
-        .instance_init = pca9554_initfn,
-        .instance_size = sizeof(PCA9554State),
-        .class_init    = pca9554_class_init,
-        .class_size    = sizeof(PCA9554Class),
-        .abstract      = false,
-    },
-    {
-        .name          = TYPE_PCA9536,
-        .parent        = TYPE_PCA9554,
-        .class_init    = pca9536_class_init,
-    }
-};
-
-DEFINE_TYPES(pca9554_types);
-- 
2.43.0


