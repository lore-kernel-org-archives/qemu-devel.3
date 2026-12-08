Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6393F606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=EO6MfSs5;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=vHpfAXtE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayee-0007ch-Us; Tue, 08 Dec 2026 12:07:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybY-00069p-9F; Tue, 08 Dec 2026 12:03:55 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybV-0004tY-EJ; Tue, 08 Dec 2026 12:03:51 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjaAF1930078; Tue, 8 Dec 2026 09:03:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=jhNENgpB08ysQ
 YjC5bq728d358yY9+hNzrNOR3vIjns=; b=EO6MfSs5GGfI+EgQ14B3n1+zwDgV5
 mEU8Q/WTaVPS44aMIYUNagKm/ycYyhJ939tATaBpHAujBQGuO1xfTmKzAVuMCmpd
 4CZDSYoLrP6DhN0ESZgxXWWb8pe/wXsMQkuNuU33EKE0cmALL+0hHjf1ujNLoaL3
 Hodj1j2B7dUSzTa3DyHbFIr+08D6W/5ugrhrVktybCi9rZGw46KWWZxI2s25FBEt
 168UIYKjVuQJ9PtZ7xToO9gO1wmesc6/0o88Cm0b0h18B0p74WfVNJJUvcyqxqyD
 CKx4T08DAEofIxfurEVjFTPJudYRSCdu7zDAid3MP8bgmIrA2Tx8BylGw==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023141.outbound.protection.outlook.com
 [40.93.201.141])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jegjq8tfp-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnoeN2fbcc75WUHGQ9Na7cWFc56MB+KtkIThE7zNVwpeoQ/TGA87/IKGg21XSJ/AZlUblzL4Bf+k3U2cQcwm8LupnR68xOxyqoxpuu+Dm22rN0eywAjpsBYOPlAhVV/0i7PJrQcEEzh00O4GBYm1eXxtFaq8Wsf8ip+kUTqt/E5TyJ8jBE+W4yhp6Cu56DQP2Azbv91C3eWyaJJWNdBzZPc6xMcPGmLDFEu7n+nEdwrUC47chZRTaNffN0eSfpvsWLdl4fAX6tJhOnsQ6vlZPbtPW5rYGTKhzKATo6wrBoUVGc+IpuvCyNtOQ9zQJPU8X3wEqKSRPZ27GkWhH/fXuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jhNENgpB08ysQYjC5bq728d358yY9+hNzrNOR3vIjns=;
 b=fhJk9JAuCUwb59IljpcU3iyeas8V8vBehYFugdg1H0K2FmnDoqctq2JXFQhQOV7thJ/4t1kDojADmSWIrjGfiftepC+TUxeaCxlksPqnmXkr8tYe19GDDyvRd1gOZ5TOZfp1llIg2Hlis3ZG0/hc5lI0Gg6l0r0fRtLRuDiPdgQjn5cyFuzdyYLGEw8x/XXev7P4BMxheQTCuUtSWHdbcH2DkayF+uK3A6ZClOilrybhk728hTG0cotlfQqaWobKv0K4PNCgW8e5hZYRoOZ2uAeabKZEdkNAjokUUqmO/mjT6tClfrIEhfRLPX1r9ADS6y7M39wXZYRS2IzaLAnr/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jhNENgpB08ysQYjC5bq728d358yY9+hNzrNOR3vIjns=;
 b=vHpfAXtEBDkzHcJ5+TeSRIqRSWCbw0/pNthzYNrp3qCVp6yvj/y3QIj15UracHGAkHjR8GPhE0Iyi6k5CvtraIz/5WGYz98fWevRbNJb2H6glsrRO8O1n4NCfuY11TyaGtglEM2HBK2dFQQNXkU9zKAChd6722n+NAwu/JsJaPIsI1lS5/oBF8WVQhX265okX8TvKwFC8Avlu3n59mN0Kh5q/L6lXlVwN2gJIMD39ZLzANQ3lICCRU2s1smh49QX4MbxvWzoRKu4PQm/0ArytFZ7T32/T7Cf/Z59K88MjuZyljE0WF97PzbxcHycXJxwvwaChAlaZyl+NjV3WUbTVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:25 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:25 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
Date: Tue,  8 Dec 2026 16:59:57 +0000
Message-ID: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0080.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::25) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 6536edcb-1058-4d4b-4fb6-08df554d2c0b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|921020|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: 7x/9G05KPitVRbyWHTqsZej96ZcFPU3hcU3PtUX7nl7jBthC+uV/Kq1AQb2TH3wEZomthYiU8rAeVd/D48l4/Kaz8y/UOZZRwh7ESnzrUPFX3zAb9OFlQ8R/vBY4uc3jLoutEf/+hB/NZl9jNtMhjdfD6yC7YoLH8rTFQ0L7abEWdFWfDUIzB88foPII/ZMkLZf8JQF98Px0btfrIcdEJPvNoGalHRftDvnH9Qm3yLbwFdBi6YNYq+WN7ziU4Xl84yI+T8f8e6qGaZSD5VXWED3xh1ws8DGS9hdaTQRnFSYO0AcCvMf0oxLRCsg8ljpi0Oo4ReHULplpzmKU7rZQtIIEnwkPyxy+Z4qfNwKrScR/c6UbbEaIw2Fi9N4Azvg1hrsBil86VWoTkdFRArHnN+Orc4gO6cLnYp5okUOCZXCd+/qhUjefRf1K1LwSZMT5X2ojlmxI/qMmt9di6C0ulPoXEMPy4budgrb+EUQpwQV6KH7MaBKDHqvERz/D+KMgNTgWTxfIErJyfE7ZoZqYJzYHGMxWrhwLoXIp94o/uhyc54KyiZ3b7P+quDkXzB/EMoP1Bui/jjD6myRFFiExk/iZ1mwD/BfuqHbYOf57Eu6p72pkNDYSo2q83hJhxfd/qQXcqSDrIghZ55XA3YLxS8kkoVBs+O7UVppnS6QcP8whvtNMZe8B2rfUe6eqaLAX
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(921020)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F393AnH4MXHl/2lVBvml7LDJUfQ21ediNFOi6rCaY9hRnmZxnIL8VMBFvqNk?=
 =?us-ascii?Q?OEIwAu57QW9YSTgO+3JV3zIuwXfsIVW0VHI8OOD1yJaeYm41fHXWIphQ6heP?=
 =?us-ascii?Q?8zLMDeku4o4vPqCc3m8ICK9PWNK6F/EhScny/bFIzlFarwWjakEKL3gawQSu?=
 =?us-ascii?Q?t0jvgMjDEWRY7Jdu8lvk/+g2EqRTxulzTCQAvgvE7e6lk2OcD1fKZ+x2cEH4?=
 =?us-ascii?Q?Pl1mTZyWiT/WuUveQOvF3a8Y7hmu/uyKtxLdKr7wEed0Q1ZapaaccySKwsMz?=
 =?us-ascii?Q?YW4lPBBZrjmA3ppDhZ4ecBBHzzrJFZIt0wt0UiftNgz2rBwyyZ1bwYUTPG+R?=
 =?us-ascii?Q?YOmCYg3CpljVXRGiT69GUnY62ZdYJJU7PWcLpxCt2/BfC6ZVj6fx3v8KynFX?=
 =?us-ascii?Q?bko6MZ67/Ei/EgMl5ZT6AC83Eib8rKn7nHT6hRIfS/usGO8Z3lhWVLZg3jU0?=
 =?us-ascii?Q?Dx1XNTW9sK15mVE6SLJN2w6QYp1vr4RwNTdGnS2zjEmqzw/ZK67IEpkPtBWy?=
 =?us-ascii?Q?MXWCMhbTB+Xjw3lY8AxhAN5OIWwP6JeISVlB/og/a7ayKYeLPCEcW2QS+tf2?=
 =?us-ascii?Q?Q09awS4Qh93iIm8dTarymmbklQemItJo3+jDzEKykwp0E8ucgq0XTKbxmHzD?=
 =?us-ascii?Q?lsvLH0b+iZVMMoq91eHmNWx3unFZDlOj61YNvchqD5PIOOTLP57V08Hbaukc?=
 =?us-ascii?Q?DfG5P+Y3eebF5BWAloCvuHABwjt3b0rctXHHP77y05wdCkpSQkwR2ZpMr5l/?=
 =?us-ascii?Q?EuwF1pfiizQC0wQK0NBqOGXvmYRUuodfmgNx1LiBtDUWrQZO1Ce24Xx7+U0u?=
 =?us-ascii?Q?Y3ioO07aKh25gqpNt3cRaI4VS/xPnKYZEELw8wAWDW61kEUHGm5eczKSRo2H?=
 =?us-ascii?Q?fPmQwhF4UStrgWWOYYeFdKT28ZpJMhcOAFRNKz8uOroUWogK0Qi45itZrHC+?=
 =?us-ascii?Q?/I6TodToo6I3lSBqf5QMA9DZY8PUHpNyLimckoJrhXoycSehRI0YA4W6jwWn?=
 =?us-ascii?Q?F9TfOI7EL44xFAk9tgIz7np4BEFaOtCk2fI+oEnVhxbBzEpRM9tVJlm0jS4e?=
 =?us-ascii?Q?+Q+RINNoFm6lAkOJeEh7n9Q+A1Wm1oyujQhqEz6j0ePTgIoDmqsQNLWcAo+B?=
 =?us-ascii?Q?aR95Dpoc7RFA0STs+A67K66zLc+UPDTASyokH90ipP6WG8DxAQL5l9E8FdQ+?=
 =?us-ascii?Q?AcToYKVH7rQIRTyRH4BvLN4CfRYCBKMYYcm+SsgrHrnxyheyqzKhO1rOA2lq?=
 =?us-ascii?Q?q+sAQTzbI8UhSoEyF3b7JsBd+yodHUTP61JS32dCID+cNruByVR1wZORkc1w?=
 =?us-ascii?Q?llCR0Mnqz9WHP23uACMh8D09ICOmG1y1wzekDtpY2w6ME1GXenIkUH7mCxaw?=
 =?us-ascii?Q?4IY+2edmJC29SBLzC+MGTiYU1LsImOyykxihfSLXZfUDwjCL7Llqy2mfG/FS?=
 =?us-ascii?Q?DYewdGJ6oi9BMDhC4aHH8ePJccfZka61bJeUSGj6ywI6lGyVfIp2H54ckywB?=
 =?us-ascii?Q?G+EqodZy5+Z/awYWHeCqXwjAx0D2nsDfsMchLG8qETZ8v0dDf5awJPjMVR1h?=
 =?us-ascii?Q?I3EeSlO8JUAwfSNwHsa9XuFoVag8cofIsevOiChMlKCCEbCd5wAYxizvbRPd?=
 =?us-ascii?Q?Ht7GNeiNaOS4lhEGvwq/GAI5PURGLzF9RmI915ivnqLc5vPA3cfoYT2c+RJ4?=
 =?us-ascii?Q?/638CjdnuAP+vg3Rl46TfbAD4Y1tbNFaDOD4zPRKRaUeUBUBJnBZRG36/uqU?=
 =?us-ascii?Q?ozz/+VBJgRm3Qbx5aeqe4CkWLeXoz8M=3D?=
X-Exchange-RoutingPolicyChecked: NxU5ampmrWlJlYH9clpy25W7NUfLTrDs9/hf0vZgOaYUlyYUEHtQpeXH5+HTPnLVeBdh7Dq596KT7JRQOq6+WYdFULrKISsy1otVfTR1perwsEUDkjs2OGG+unUN8bklrPgtmOf64CueudVfecUJ5FIy6om7f01ptP8J+VIH5r+ME15Dguw5GesVg6ZlG2fsc24aeN3K8N8pyCBaGWFaChqX0hi5lf90j35N1530rUDOxxRu+vGHs03kwxHixNYh6Bme83DvcOj9uwoTeR2t8PvUmdufO2F/T9XNykAQKEdm4KXYLY69ySlBlCtsnVbbxG16ptbmAUmyGWbm3wjIQg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6536edcb-1058-4d4b-4fb6-08df554d2c0b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:25.3001 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jWlDtdc7NCVFvpVtnh6zVbwSR4dBLyClBHm2zoKGCVHO1Q53bSC1PzYez5yH4SEqOHush0qJAcWAstoy+A0cW5tYiojKs79kXgR2hnPoEhs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-GUID: APvTdWi4_ayOOPFmXVUxQlVngxCah7OZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX0W7F8USjo2rW
 xK7XIemkLbQRsFEcSwsXfiueKiqT4SOg7VcOZQSUg1tRg7Rb8xb4hzWGpl3PjGITFWqiy81TQOV
 tlz/4tGZEUURbcKmEW0GBxKYVfNpyxw=
X-Proofpoint-ORIG-GUID: APvTdWi4_ayOOPFmXVUxQlVngxCah7OZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXyQT6PzIAyZ4u
 yD4HZGe/4Ofj5SVRcymvhWjpzUxXhK1UPRctDMDAdMAoCuXuOLLQF+QilgBunE+e1Tx1GL7AM/N
 8MbsIEiFp96smcxSuszyBDGJmC2f2jz5F7Aguq7Y/gsADB9fgfCw1B+zuPv5GD8FZbXyDWVQDLx
 NMr87pfFvH6t5nnkfEpn7CPSq7gme0ng1NkE0FP8Q/foLx9AkzYVWj0DNapC/KUntjrBwt6nC68
 YYNUFcxHgQCuEei9sJBjN/nq/niLodsgrQ02YiuUyr1Y6RulvT8d1EsWnGZWbOkOGj5DYB6nd15
 2VIVt/te5pPNHjHtrwP3eKRnfuDGmaN5bChfy3DB5Eb7KyZg9TpA8V6HlHy+kE+tH6Fd0i/Qt1g
 KltazivTbzQbFufzQpy204eumhDaDbVXgyveNDcg0oPqQCRWy61BTWigwfwJZmh2FtJpjjJztNt
 WvSYFkN3HBzYLrinRhQ==
X-Authority-Analysis: v=2.4 cv=Aq17T+9P c=1 sm=1 tr=0 ts=6b18385e cx=c_pps
 a=CCbTjXOBCEiPRml7Y9u42A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=GaQpPoNlAAAA:8 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=izQ2hpJgODkd7_bajW0A:9
 a=xF5q_uoM5gZT5J3czcBi:22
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

As part of the recent QAPI schema work, Markus proposed a series at
https://patchew.org/QEMU/20261106110440.3552588-1-armbru@redhat.com/
which requires the introduction of a separate base class for the
PCA9554/PCA9536 devices.

Taking a closer look, it seems that in fact these devices can use the same
common PCA955xClass and PCA955xState in hw/gpio/pca9552.c since these
devices are all members of the same family.

This series updates the implementation in hw/gpio/pca9552.c to allow support
for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
are updated to use a pca95xx prefix indicating wider device support within
the file.

The series passes "make check" along with a Gitlab CI run which was helped
by previous authors adding a comprehensive set of qtests to cover the various
bits of PCA95XX device functionality.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


Mark Cave-Ayland (27):
  hw/gpio/pca9552.c: rename PCA955xClass to PCA95xxClass
  hw/gpio/pca9552.c: rename PCA955xState to PCA95xxState
  hw/gpio/pca9552.c: rename QOM type from PCA955X to PCA95XX
  hw/gpio/pca9552.c: move LED chip autoincrement warning to
    pca955x_autoinc()
  hw/gpio/pca9552.c: add autoinc function pointer to PCA95xxClass
  hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
    pca95xx_led_pin_get_config()
  hw/gpio/pca9552.c: add read_reg function pointer to PCA95xxClass
  hw/gpio/pca9552.c: add write_reg function pointer to PCA95xxClass
  hw/gpio/pca9552.c: add update_pin_input function pointer to
    PCA95xxClass
  hw/gpio/pca9552.c: remove dependence of pca955x_cmd_reg() on
    has_led_support
  hw/gpio/pca9552.c: split pca954x_initfn() into gpio and led
    implementations
  hw/gpio/pca9552.c: remove has_led_support from PCA95xxClass
  hw/gpio/pca9552.c: rename pca955x_class_init() to pca95xx_class_init()
  hw/gpio/pca9552.c: change pca955x_ prefix functions to use pca95xx_
    prefix
  hw/gpio/pca9552.c: move led class initialisers into
    pca95xx_led_class_init()
  hw/gpio/pca9552.c: move gpio class initialisers into
    pca95xx_gpio_class_init()
  hw/gpio/pca9552.c: use oc for ObjectClass parameter to
    pca95xx_class_init()
  hw/gpio/pca9552.c: prepare pca95xx_pins_get_status() to accept lower
    pin counts
  hw/gpio/pca9552.c: prepare pca95xx_{gpio,led}_update_pin_input() to
    accept lower pin counts
  hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,write}_reg() to accept
    lower pin counts
  hw/gpio/pca9552.c: prepare pca95xx_{get,set}_pin() to accept lower pin
    counts
  hw/gpio/pca9552.c: rename PCA9552_LED_ prefix constants to
    PCA95XX_LED_
  hw/gpio/pca9552.c: rename PCA9552_PIN_ prefix constants to
    PCA95XX_PIN_
  hw/gpio/pca9552.c: merge hw_dir legacy functionality into
    pca95xx_set_pin()
  hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO devices
  hw/gpio/pca9554.c: remove old device implementation and header files
  hw/gpio/pca9552.c: rename to pca95xx.c

 MAINTAINERS                                   |   6 +-
 include/hw/gpio/pca9554.h                     |  39 -
 include/hw/gpio/pca9554_regs.h                |  19 -
 include/hw/gpio/{pca9552.h => pca95xx.h}      |   4 +-
 .../gpio/{pca9552_regs.h => pca95xx_regs.h}   |  15 +
 hw/arm/aspeed.c                               |   3 +-
 hw/arm/aspeed_ast2500_witherspoon.c           |   2 +-
 hw/arm/aspeed_ast2600_anacapa.c               |   2 +-
 hw/arm/aspeed_ast2600_bletchley.c             |   2 +-
 hw/arm/aspeed_ast2600_catalina.c              |   3 +-
 hw/arm/aspeed_ast2600_sanmiguel.c             |   3 +-
 hw/gpio/pca9552.c                             | 685 -------------
 hw/gpio/pca9554.c                             | 359 -------
 hw/gpio/pca95xx.c                             | 911 ++++++++++++++++++
 tests/qtest/pca9552-test.c                    |   2 +-
 tests/qtest/pca9554-test.c                    |   2 +-
 tests/qtest/pca9555-test.c                    |   2 +-
 tests/qtest/pnv-host-i2c-test.c               |   3 +-
 hw/arm/Kconfig                                |   3 +-
 hw/gpio/Kconfig                               |   6 +-
 hw/gpio/meson.build                           |   3 +-
 hw/ppc/Kconfig                                |   3 +-
 22 files changed, 946 insertions(+), 1131 deletions(-)
 delete mode 100644 include/hw/gpio/pca9554.h
 delete mode 100644 include/hw/gpio/pca9554_regs.h
 rename include/hw/gpio/{pca9552.h => pca95xx.h} (80%)
 rename include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} (79%)
 delete mode 100644 hw/gpio/pca9552.c
 delete mode 100644 hw/gpio/pca9554.c
 create mode 100644 hw/gpio/pca95xx.c

-- 
2.43.0


