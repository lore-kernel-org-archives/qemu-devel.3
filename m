Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49BA606A335
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=MMwyM0pr;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=PtjiitsO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayg6-00021V-5N; Tue, 08 Dec 2026 12:08:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaych-0006IF-6R; Tue, 08 Dec 2026 12:05:04 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycb-0001Ju-Fe; Tue, 08 Dec 2026 12:05:01 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjoF1168057; Tue, 8 Dec 2026 09:04:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=fmmpFU5D00tMxd0ZwsMtwMbpxoFy0Gxow7ZDYgoW2
 zA=; b=MMwyM0prMFLYPoKWMVuXWaFhAi/F5BDFC4RgoS3jujQZ+oVzaLXavDv1u
 NIRjLFQsuNaLWOQJkhBwaBgWAJdvPPjmwf4tQfd/7jsyTiticZJTq6Z9pPmQ4xkR
 kNiJ4GkrfDd39AUuayjEW6iRh+bji8N6rOEmHDAzyp69B5GLvwdrIAsEIXMb3N60
 NE9pgmLlkpmzpNmoAWqidWj01bjC8xr16UbqEOaExZg6vQarM87VaUqvKFErau8N
 8Q7bC7wsgCQeXBI/qmCbltUqycZHFFoz2WeqodZPdCnydwMT/gl/2b6FCsXzabr/
 lmH+w1WbT10P0a2TKNnA5O0PjABxw==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020091.outbound.protection.outlook.com [52.101.201.91])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuq98-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSQ4S842sS+XjyP0SAACCKEoRuSVtA2ARzKQjQnJhkj2gLN4947AOFRgiVBWJaOvco4SMTmfDI//wHxmB6cgQ5bO/mV0SyBloRdNywakqS6lpSPdZXpKH+aIiw8IVSXAW/FxMhW+ANviO4YJUX7FCvtq4y48H7FKvykkp/bqUtzw+iKzo8D4BYZwzR8BOuwU228nHd9l4bNKG8+PX+jMuNktwxYfzn1DdRa98KYW60gpe4pHP3xH8Dy7WuzEolAtj7CmjV1jvrNuZZaZOLI47coSXwNz8ED89Qk0zYjC5OMb3RflcWgcyV7rt7bA+sINVLN+FjwxWn5TbY6E7+iNbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fmmpFU5D00tMxd0ZwsMtwMbpxoFy0Gxow7ZDYgoW2zA=;
 b=elVNMh2D938RnY5DdAs/cdfW2WXMxGHn2She9UxOmkl2YBJxxaCW3IvTANX8gTF5OPPAWG16SmFSNb05RFb4v5jQ2zfxhs+tQSFFgPrwupQBOi89Oe7wYALBO0F44Lys3Jwpg0AlIJd0UyVSaELLBEvc9No1kZsDyGwiic2N0NX6LX9eRbIl0wrWW/IWVMnS6JEGXS5eFzzuUC/YWbFygObHab6i1F+vwMFnLosVEwfC3pw5CjUu0FtygPeNDPcGhNClIrRB5dIDE+spAkeEMrdkne7mzFEvz5sXlhNmtr4bmCPhbEVOXlkR/79zneM4uXMdqa941JLuggB1UoXyNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fmmpFU5D00tMxd0ZwsMtwMbpxoFy0Gxow7ZDYgoW2zA=;
 b=PtjiitsOg4y0zon2B6MPpieNOvIFV5cNStaSLPxqyp31OVmSoV+N4L6f4Km9Ac87Od9wNQjV7JMHw20+pg5/fCS31iPVLmA5ffsCP2cwvWQcGZGqykOqMVABSJca/fv1wQqogCuXU6nVLHKgFiS/vKFz11+FzL8uLWgjrAAStWyOuHhGGDNbQsJxBpCYtAc1+95v+0jV748QMex4fDPzbFWuSTqUiXmlZsH0j5FQafe7pSoavJZbCLq15UzpqM6t0TF/uAorFf3IHBFDV/JKuPms9yRSTGk7eyCUIJSRlc7WKP9f2o/2iEzcGbr5DjGcXkSack/f/GYp2f95+GhDIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:33 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:33 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 18/27] hw/gpio/pca9552.c: prepare pca95xx_pins_get_status() to
 accept lower pin counts
Date: Tue,  8 Dec 2026 17:00:15 +0000
Message-ID: <20261208170322.2021845-19-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0052.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::27) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 76cf194a-c544-4955-075c-08df554d53f0
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261022075727099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: 5XooZ4654vP7KTsV/1BI80uJZEJUbCEbxgGwdNFpZR0c6WHbf1aaqkLzsezYHdm0jiM8Euij6R/5gP4ak9lWCyy0h71pgEfALN3zIuBAhrsGF3KjerR5R87+RKzK0bw/8P+sWB0ijWcjqexjEv9t7sDTxr/sBHpRhR4ODw7FNT1E4jr7KDPXwOnWzow4NgnCuwCy91PLYZP0kVSKWuVTw5i0QEJfuh1r6RbeWaQXNjEghjZX0yFjXESA6xisot0UnL6UBJqA7a2EWFORn6dedhEgWOUHzRRWeo2tqYXwyk/wEsdbzPXf716pgtP6nRKNGgCpNzWOkkoN0d+kR4ds06BdIa5qm5++rkktl7rKFSSXMJWj1tqqYW5Dkzw4Yj2cQFTMUv94WRmrlnQzsBUJCjWu7kmhgj6Lr8TzQJheppsqVW1FPVLASQ7dMBU0ecIGrfNTWZytEhXu5SRDSJVPtrHSBsqCdJck6tvE7A+zf/1HLUaFHL6bavrpptp/LZ65pbJygzWAr6AibIbnEbXLGHwV4P5K1lbNF6gNO5MWHIys3ZTZ2asKAZ90dhZIbtjMij5y+sK1LUlsiDn1EsdavTUPyYWa3p6N/SnZ6UNWL2rfVJvEtNPWg9cP/pd1gaQzg/Ji8+Yp2l6alELvRkkjt7xXG62EoeE94m1Ipe6xvDNChKYN+nOiR8O0iIu8Xgg4TnFApcAxR1b6hOeZrUnTCy4KqsX2T9IeCczt5iiRbVU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GdInmYDr9JJcWnoHZBPXSLnHlbX0laRAr+S0NEfFfPoTyTYZPh0+3VXpVZjE?=
 =?us-ascii?Q?eguYMrkBNaIhhrq2pOYNc5tLN6yM7xonbfUfDXcD+Aq2yswyp46RmDLTRbPm?=
 =?us-ascii?Q?YCl4NysjfqmiCMthAyXIibiLB36XBM7FBsYzDjrRMl596EMYLtPAJvW1k4Ul?=
 =?us-ascii?Q?ggkvtxpBo5RMRBQe1+kYCNnRxblZt/ncrPICBxkA2InN2MdMbdwYrCg/JVrl?=
 =?us-ascii?Q?lS1RJYrMpijU7d7sOG89AS/7yt+OXqcHGa//D6kttZ5dSbxRNGFjMv49Mqzl?=
 =?us-ascii?Q?HVJ5iyK2DCNgEtrccQJgw5nvkiYPPfpVVpeS7dU3slJRPI3yG9rgG10eoMsn?=
 =?us-ascii?Q?nLxNbyoBMVdyalepmeWjDCHLYBy37ymJ/0tPM2X/3Ov7BnC7s8aWkMHnivaR?=
 =?us-ascii?Q?YL093nx1L2j8textxj0nnt+0BcxrbHXu12Ykm7j3O43luBUBcJtig0jJ/o3N?=
 =?us-ascii?Q?R49qO+fWOlntMDFjCjlhqdPQN1y/OzhxmSzmPI0cbjtQoYufIp9WygAAgGRB?=
 =?us-ascii?Q?k24wiE6Rb/VsUSl6N8A4aOpne1ksn8rWR6KJ+Mh6cDHCCXqP1SEaNVDtkgq9?=
 =?us-ascii?Q?tjzaVFQIhBJqpFOki9yQ1bqdcJIrFvCU+d5+uqruWZL79EKSiJI0ltXxoVuv?=
 =?us-ascii?Q?y3UWa/mGPA0vk+bBLUK4gig+CyTvr0cwAqlRF0uBKO5JtH4u9d5HaPsTy2Vn?=
 =?us-ascii?Q?NhWd5YNHu+FIhKT3AGSoN2Lvl8U+3qKZNqRShoqe5xSyEoqxzQWYP7pqLa89?=
 =?us-ascii?Q?Ey5B7Q97buVaMMTFPmq/XZfNCNOgg4JLXqFpZg4wB1jchshYA1DYcYZ40bh+?=
 =?us-ascii?Q?tWGNdNhTwc7/FB4R1P25nKefPSH5t332A3+LkoYXKhdMCN9kHyN2iJN72wNh?=
 =?us-ascii?Q?S5D7jDHJbhb+ASaZoW8oJ8isTKMEIyenYmw5nqn2jJTVXoNARLgIhTxko69U?=
 =?us-ascii?Q?zqS3h0elvfZ94U2c4LO/dB1tobPsUo2JQtOPt8HeorpeiLsSp+HAh5JTVEPp?=
 =?us-ascii?Q?p9gf2DrOiy0hSFzXGflEUQlSHBDOYLwGw/y/RS5xkEUl0cCjQbGxQw8i5F9t?=
 =?us-ascii?Q?bvXAROVwECqVgtPlPXPi3nTisuRODlcl0HtM2xkgHGvupEtZtBTko5HTzUaK?=
 =?us-ascii?Q?vgNfr7/mHnKku7OBoKGtu+6h5nG33HamCbocPw3LJRjtAY5Lsf3kDSTnCv7G?=
 =?us-ascii?Q?scxzC4V7XQK9U60SnE5sCQwXEhrg3h4Ev30ENGgip8GViXUlV+nqE7sZ5sf0?=
 =?us-ascii?Q?S9epB7T40jyPnPRjMGErXGvTtuYXD3rWw0MB+Xn0TDL69wI6xphdHRM6rHQA?=
 =?us-ascii?Q?R3If2nxo5DST7ZHjjr+l0jTDDoRt8AGmXjOO3ghnIWvbKKPf/4mRLzlokahD?=
 =?us-ascii?Q?ezyAITsQu56X+78AmULpgslqgqmg3dRUZ4q1rIZepomTGyrYMv4DrNoQecy7?=
 =?us-ascii?Q?dcKOeEytAtBl1/nL7HktkuW+vzjTtFy+wF42fOTSYGwwX+TC95Nc7/omO20U?=
 =?us-ascii?Q?NCEXfsw7ryvJJjtmH1j/oZVeLX+ilM7Az2ihvNvfawbRhSrhMOyykSWUWYvq?=
 =?us-ascii?Q?7UsrsVyP+nbsewtWjEHovi1mr0oc8MCN+azq2nh5qWuj82Iuji+xvy9zduqO?=
 =?us-ascii?Q?0kz75dzF1JWJYH/3uLocV5TUczf+TzoYVqNcrjSxeZXxplPmVcUdCfiH/ylh?=
 =?us-ascii?Q?eTQaO63GC4Io6cAEEBitKJBdkh6htVD80Xyws5EPMM1NQOEhPkxGzRFFRI2f?=
 =?us-ascii?Q?STUi37cx3k1TxDZnEjgAXfrXRti/aSo=3D?=
X-Exchange-RoutingPolicyChecked: CY3u3mfgfQTS8753+op5Yh08pOklSiCTYIgT+V0UN2dcegNYqdNeZeJzg92LFUZZZJbE5UEwngd60oXV3HdP3btL6PGhaNBLu1Dyw3d7w+P+x9XlfNKn2fOXYAR0z+9d2uCweHXjI7DRd5YVhfOgI84UJNfRjP3dO6lKR7iaxC4OkUxwPDWpgHBxA5XBhz59kc1d/1NHE90WBDMRdvurryFyiob8v1X4tz+sk5oEmk4fpkYQf+TYU5kHtOx5pWgQKGakunDPF/ovZNVUXYpHSZ/QQhrrHi9cNJR9tVhGvbjmEK1tH6EDvyIBkhTm6ufV/4UMW88CjALmYc2+iNZXMw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76cf194a-c544-4955-075c-08df554d53f0
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:32.1337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rKKXAcmHQOWlRyREpU6nKMVIWms6Hp1yjpWH5bsY/uNs5nEgsIE1ShBhZZnCdoytJz4zOogQ3+fg9ZrHD+ozAd/G5Z5IweMGoubjWZC/+70=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4au+Grq6cF4X
 xQS20byKPGDc6oi+0B9golocxaWbmA6BF5VvabMUeBGgYAuo0DEE2YsjQeAT26xsO4g45yS6VID
 zhgjADV2mKiA4tGmpnRhJ1WRiWVboiw=
X-Proofpoint-ORIG-GUID: Mn3oEzo_zf8PmKiGDtzwXupQZF3Q5OLS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX2Tt/d9OtfyJg
 2dxabADMaqSMLqzMIpAhReWjOCCSCDsV2KZGTwQUXjEP1cKrt7bHQk/v7APcYTed2MxYf0QGwvw
 /nzMjCcPhw3sNlAVqNuleCF6l8CPPwCLox7Mo+gz4Zhebe30BiqIKUkSdtCGLqI1EsGCHlLV5Ho
 BFb7JEJV0vTY7/HDDV1rKp7fNQLCXuozZb1B0PTMvH7IIJdWig9lKGTbY2i8+fZDlfmo9p0Jt2Z
 k8UPvWtDdpPR4DMr2jc1EGNfAWbr7XSXkTpg/42nw7tQ9ftOgVOcDTRutueb4zmjEdxSO16xZL/
 LpXkwQEsQ2rlbypcxanjor45Qwft4KtrieeGe3CfGIvhOlMNVEcTVGSU4iNa64U7MojCR5QxWcW
 Pyvs2Wo5/vnX5hqGgIeLoWvbyzIcZyPIg6ryYkEOFrMYgH4u2imHxyC0TUg69TSDKINnzBo8sQ9
 4hV7NarhfGj+F42s0yg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1838a4 cx=c_pps
 a=XRAB2LWAunOdTDivPrw6VQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=vytZfO2Lbwsjy051iWoA:9
X-Proofpoint-GUID: Mn3oEzo_zf8PmKiGDtzwXupQZF3Q5OLS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The function is currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future. Introduce the supporting functions
pca95xx_get_regs_stride() and pca95xx_get_regs_offset() for use here and soon
in other places.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 include/hw/gpio/pca9552_regs.h |  7 +++++++
 hw/gpio/pca9552.c              | 26 +++++++++++++++++++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
index 5a6bb03396..01636937ab 100644
--- a/include/hw/gpio/pca9552_regs.h
+++ b/include/hw/gpio/pca9552_regs.h
@@ -9,6 +9,13 @@
 #ifndef PCA9552_REGS_H
 #define PCA9552_REGS_H
 
+typedef enum {
+    PCA95XX_INPUT0 = 0,
+    PCA95XX_OUTPUT0 = 1,
+    PCA95XX_POLARITY0 = 2,
+    PCA95XX_CONFIG0 = 3,
+} PCA95XXReg;
+
 /*
  * Bits [0:3] are used to address a specific register.
  */
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 1d8fa73b9e..f1dc7ac9a1 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -82,10 +82,34 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
     return extract32(s->regs[reg], shift, 2);
 }
 
+/* Return the stride in bytes for each register */
+static uint8_t pca95xx_get_regs_stride(PCA95xxState *s)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+    return (k->pin_count + 7) / 8;
+}
+
+/* Return the offset of PCA95XXReg in regs */
+static uint8_t pca95xx_get_regs_offset(PCA95xxState *s, PCA95XXReg reg)
+{
+    return reg << (pca95xx_get_regs_stride(s) - 1);
+}
+
 /* Return INPUT status (bit #N belongs to GPIO #N) */
 static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
 {
-    return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+    uint16_t val = 0;
+    int i;
+
+    for (i = 0; i <= (k->pin_count - 1) / 8; i++) {
+        uint8_t reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + i;
+        val <<= 8;
+        val |= s->regs[reg];
+    }
+
+    return val;
 }
 
 static void pca95xx_display_pins_status(PCA95xxState *s,
-- 
2.43.0


