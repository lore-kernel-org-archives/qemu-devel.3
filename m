Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C53E606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=TdxfUT7h;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=LTRlCqdy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg2-0001BY-HC; Fri, 18 Dec 2026 12:23:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeo-0007F1-QG; Fri, 18 Dec 2026 12:22:16 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebek-0003rT-Sy; Fri, 18 Dec 2026 12:22:14 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvmPV2694364; Fri, 18 Dec 2026 09:21:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=voghQ5jGYJzqTDabIySgA2Y/uJjNI6C6wr6WAIhVu
 mQ=; b=TdxfUT7hJ8Xpb5O6FiPoJNeO1re32of3a6h0mYjDFyRwFcXODQ8nqIazW
 86k/UVW8GomLBD6rxFhNTdZmOsFNqdnZ9WexQ3IbDQgc+jhpiFU2j2B/m55oeM3B
 aRfWg0rPHBE7FE9KXNyAAhmzxArBK8nmAFmay5EkuEn3YnFp0w526dBE8LZ7jGgT
 hYZeviP3CFR9oytApVW0lPtM4HtU+9CWeoo/pzxo4hO8nL9GMjkIgpuP+eqeLtXG
 bzVRE+vK5/JgOfW2rJPyQK61A5HLw45D1+oHGgBCHLDkC5GGgxrSyDPTxlIYM1IG
 JbDNO+YqFhxSAojfdbqHvE04AoOug==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022084.outbound.protection.outlook.com [52.101.53.84])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcvbq4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M7qp8HwQo0TXbEknGzFSPujjbIltyoGdy3nRTodBGwhm3uPX5zmoIpnYJiaI6sxFFBI23gOVrgbjxAl5dZ4hEVX3pW4jQ9H2chx/gxvMSeoUzu2k4knlKfCZo7OvM+RVDPf1U9cd7z5+Xjw6cLDFrc8vCByjj4KBYNPNCqkDH/YRM9PJAUBWF+bignuldaeSJocysZ1aaDYDmd+KhrLks8zK+qkJhxfts9YlBRsL4mh9yAK6+cu5XJoFDbbrHvx8wOblc0edIIiuXcxB26Nri73NqLFrX/s9b3dPXv97hzIuxuiKjn16oGMS+Rsc87UbdAKMEuZ0dOP0VXqrCztgiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=voghQ5jGYJzqTDabIySgA2Y/uJjNI6C6wr6WAIhVumQ=;
 b=CfAMut3/SSseAL65O6V0YFU4JsNEZgtqkC0Q3dYMvafVQz8x8IZhB3wv9yloe882S9QPkzlzFYPlYpOzf/FcyZRXUex2E+hx+UUtyoHyTH2g5I/yZ8Lde0ErYgkMGHc4+PqqHnZoS/VfdZJJ0uUwOGleKlXQAr494I2VBRvcE8xWQzT4xGFJeTlYNQTT04J3p9Ny0BjP/brvR3nBAktbFrBh8vJoXLeaP1Yo8Au0mSSyec9RZfqhp/fLYV5jaN/iB/9Knme6nP+mVI/9QzhK2DOltOhg8Qw7Nda5/nBt4zirf7IXFIv/BNwRzgoht6YlTRdnF4bCypnmDSGHwNtGFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=voghQ5jGYJzqTDabIySgA2Y/uJjNI6C6wr6WAIhVumQ=;
 b=LTRlCqdyjM3QmfCHY5TlgVX3N3iAr20tNKXV95I9AUuzNB96LkDGLBvoETUUCbeBl9+FIqQ8Tsn1j5NVZOSExpQsP/sUwZdb33yECwUnQsS+/Vue0IYaQUsFX/7d46xZRjnkckdyLVArn0wsIBKSXWU1wAyoP1aR6E8Lx9hLwNTGwCf972epxuvz79xFngOMNMvzcMIXpNDINOwNIkASjsyQ+sz4cJhge5OTTtLbNv40a2QZ5yGXdf/zYvSSpdSEr8bQZbWBH+eRyTrFkFWi/myBGOJzc8S+StdoDciunwy0O5TnWY1O/fuuLWr+WSMYvKEmcZEfC5p06vnesQ3ACA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:21:49 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:49 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 21/29] hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,
 write}_reg() to accept lower pin counts
Date: Fri, 18 Dec 2026 17:18:46 +0000
Message-ID: <20261218172024.793692-22-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0265.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:375::20) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: a3959edc-4f43-4fb5-636c-08df5d2b6687
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261026121527099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|6133799003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: 0rmLnqXTCHenpPimyx+EOpzut0gnLMdaigzAhs5U4LXYcdK1EAxMVDzTss9QKztSVDwaMivaVUz6v7+TZUKT8jtNrFnnjt2zYFHFcvdERKFFVaw2Tgt2y0oUD//QLP08X8RVB4OPM0i0ysMppe7SjexKfy1x0B4JSPGTyRbj/D4nhcReqKOYILlP00EoYssdxJIRo26PK2vQAyql8bv6x4+NspF9VEpuzUDOtm9j7gQSI0qDWqgVJ5hqpe5W/5ZKUP4KLZuDpHdjw1oFSaV52476Fn6KZrvpfmDd2/foCRAIjaceYs6+x74PMa+8927iG7hMbLMpkUUWUCEPjfboTBSwxNsqYe8n5M8MbbG7zJP/4xHeWYuolxV2bN20HiAYDbI+QodRMIPxsXF1wxTbihdkn45Rt4Vq6qTyLKuPKlfq+a7Rb1iYqxu/qH5qF+RCqkmmF5R46JyGy98KpgpLdehaOvABpv/RI/yQ9jEvASVk7F3OlXh0d5yGKJt6dWhGWZUvORsw/Ee7+Lxu5tCCu7mzbKxrG+/GN/GLDp0OGOnj7ibKBwseypKWtCYEm3QavOHYqHeHHV5qyNOAI9dvq5ZkQIZoiLoR1QGOUbZEWU0siy7UWCWH3JRvcIhnhANnhGpo9jPydNGMi9VD9Nx55NMjruU+zmxUD3p/Iu41gAEBLrRFNgMZQFAN82dMdaYe3CqzOW9nv9L/wXnwZyEqoDQRpDY6iy0ShGqco3tvjE8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261026121527099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?05N696KZooTuHVh1zR9sHa8UddepT8w7UP63kq3mJ76UgXmQJTG1Fq4m/ZXI?=
 =?us-ascii?Q?2fG8soDf9x6Tm1d8NYOQN1n7i3MSzIbHN/Uem2sJ9pPs3FXEI3U2I7JBlK+S?=
 =?us-ascii?Q?QFyvnw0DFFSrRnXVY6fSLGuz2moJmgR4d3uPiFiaVeHM/OIOu1DJqL47uP7G?=
 =?us-ascii?Q?UqcrSKMi3MFg1IS4b/1WcNRKJyZAF5gp0AMh5Fbki3qsExPghOKFrKQBgtdL?=
 =?us-ascii?Q?C3dPtJ7Hy7o5enNbCEUwuTZ24hvsIpf9BcvQv3mo+IyMtX59g5RU6e4IFJ16?=
 =?us-ascii?Q?R0PYdOLzVZVQRDPtGPubUfgwrkmyYzuZ8gfdtpnA5MxskUQA8fCuM6/Hgkfd?=
 =?us-ascii?Q?ARKpvuXN7/VTydnzptwRmckCDco5Y2enlB9bgM5sir9HSzhI3bkAXyBqJvSS?=
 =?us-ascii?Q?Mstjaj5VHvOwWMvvUVdHhryvOCH6rUuj9y2jvc4lLhKfXQJzAHqsJ8xz3ye6?=
 =?us-ascii?Q?5KNyHMOemypjzsUfsyfcERVVZqGiYutBZBxP0br55rq8S5hcDU2kXCZ/Fs05?=
 =?us-ascii?Q?XTOYhim9k9lBnzSHc4GDnOx1G1RjH0IaGpv4bIQpc79td0B7N49hhjqR7g52?=
 =?us-ascii?Q?5hwqPqBRpSPmkyGjRd4RayeTpgZAwUwz7CEUNs7zYseku0hpVlhnCsdsqzWI?=
 =?us-ascii?Q?/E1qVytEdvmpyIt0QIaSFecijB02TIvzIgShkFpcCGsUeMFAnjfapE9qAt1k?=
 =?us-ascii?Q?LovpdBkIw4sqFhsJsn5EX0M7FV6VyRqmYi/Q+CBY+Cq4+N6kEWy+RPvfP1Nf?=
 =?us-ascii?Q?dWYePlIWfk197R+5+8d7vj+oRI+Bf6VKXRQkLMiVdncGs5mm14BClS/G4kjQ?=
 =?us-ascii?Q?MHiusjcsOZacGCGkmBWjWzQ64Uo3g9II4OYVssXbx4O6dY162fnGV1eaQ25B?=
 =?us-ascii?Q?iDK/0hovYNhiPRjJryAn5tIUvgpNqVSQhtHNPZnbkEGTKHSxED72PyDjeQhx?=
 =?us-ascii?Q?FRkEXhTGoquNRLrB5xoOaXa0io42yCBFjqwAhswOPUM0JxgEZqxtiVkNNj4u?=
 =?us-ascii?Q?36IJH/RD1Tf6wHMxLx7JxlzsgxArxhsoIRqcUjyaUAQZn1kAi6daQEYeYyHc?=
 =?us-ascii?Q?MKCqKYEvpgMuJHwAECQIQxEw4ylx1COI9qWcEkblKVrIg4JUT9f2WlDQc5y6?=
 =?us-ascii?Q?4Ak2z+73SkkWkTjGyVM7t55WFV7VZs01fZ+l7UA/kG2oC8HRrOVzEyZpnqKt?=
 =?us-ascii?Q?G6h+3B92ED+uy9XSg7cYiq377MA4kGTca8R44FTqQdXea6XALfjSfaoGgotq?=
 =?us-ascii?Q?1apj3Tj1xJ5TzfXbJxoCL1AMAGFVHrDjyNPdKuSk5BOFascsNrwpWudSMAo5?=
 =?us-ascii?Q?RSNUH8vqhggL9Mu+JuCDW41FlftAKEEodLaIl4SbQ4HLMFUw2avkcF3TpHfd?=
 =?us-ascii?Q?q1QiDWmyZu4WPVCNQ+eJ0CcJOd/FQOEBKglDk6sTyxjNzuoPKf22j1tQz/U6?=
 =?us-ascii?Q?Ml2vxOXrgAxiUVpw6Xu8jQTk0IN06eOZMh5WSaUqBx0qP9jTW3vG33u58qr8?=
 =?us-ascii?Q?hIW4SE3Zx1++GcxSAgFQH0PX+zGwYUDqnBy2vJwIuwMblDONpFbXOAcS06y0?=
 =?us-ascii?Q?m5LDL0m0D/Jpo1lPES9S5WNfF7F20SiacINsBZO0TGD9UI5lXxsXyNGyEfHu?=
 =?us-ascii?Q?fLtcAqCcKkcD80CM5MRJBZhZXgoBVM5xJGVhvEEBuxKOODNjNGGonuRzhzMo?=
 =?us-ascii?Q?5tV1Ln/GpJBOUbLHT57n4ml+t/Axs5BAVdm1DpjJEn7g4A/ix8xTCiVBS2w9?=
 =?us-ascii?Q?TqyeEdmeWUrlgIqL+aeSo3o3xCDlPns=3D?=
X-Exchange-RoutingPolicyChecked: dzIKT5a7VBrtrh/bOchVMUvfRr+vI4puiR7raKC1+hhFxZkFVuVzEtV7TT8VfbRSxuF7LW2a9xEG64c5xzrzsmwpS6ZX5oc07ydHnoHdde9raI7LubSyIhJhjqYgNsGVeD7WKwbjSinaDIHE6xylexrHktGOdG+XIm4txbKhVYnr8sGYt44XD4ilBhIJxLy/GhrXNvC90YC4/7u9d0P+wlzeKkcTL4tpNqDNBsLE/VPEdon0NILJ9Rb6nP7KLHZcAr5Yc+osU1wY/Nwff+OIPCYN3PO339lNxWglz8q02I6S6wJGtnWRfVw99OKej0Q38pOkHa7olO0XtcSk4mocNg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3959edc-4f43-4fb5-636c-08df5d2b6687
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:49.6017 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EUFhDoYVrLjRas/Z5S5iqAcDSe9iSGo71TRPFU3M9p/68ZCuFLTjiswOcsNbWTE7frJRucLtqqv47tnI8p30u4QA7ADybxqbPAWr5iQA+8k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX9LeQBVnHebN+
 cS9v9J2FPio0o3/D6VFrqL+ZFT1cHzC4iiyyTmLkqK1GwIIIR4506+JeZbn/dIWu9eFN6de7+wQ
 /IUFU4a+2nyLRTqfXTJ+eoGJ3ZkxtK6BG9G97ODAorJpaseARPYVQH+reFcQuqZBbNRoSkK6FGU
 0KrilbmR8UOTTUIYqqRKH6PyIIE0IhG5K7/0Gmsq4EVThp0hOe6/zrGIsI3qbMoNoxUAu27y8LO
 wtsGDMQzcFRAmBnrnv+0oVSTVebc4UnON2uUuLCoDA5XYpBv7bzeYtHFosbuLqyMUSlbZKG4mtz
 Ti78VH+gROWu6S/b9h7l+KyRGz0lcnB5X/382epn2sqOELn/FMxvfg1C8Kuw4FMu5u9hU4Ufhrk
 Tf3aaywcMhILaHeTD/a2Gqwf+sjwOzsg0TupoGn9yiTnA0GB5LduCD7OKzHqvAtAtb27BF2uQ5w
 HZbVMD947qg7f3nIEHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX+PSanIjudOb0
 8mrjnQWcQIy6SxLZN0v0TOuxWCwVq9a+olznmPJc8sCCDTFqhvD8BxD/kYybpqszuvPkjU3B6H6
 A9ndXsmz+WYT6FhRtyOilWySOQfCqgo=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b256bb0 cx=c_pps
 a=BojASg16tjKL+eL2GW4eig==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=Eq30Ok7B6yhu-rv_ZhgA:9
X-Proofpoint-GUID: bk2Bv2PlpkhCHyt31C2PLyoFLwBlHCf3
X-Proofpoint-ORIG-GUID: bk2Bv2PlpkhCHyt31C2PLyoFLwBlHCf3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future. In particular we need to apply a pin
mask to the data written to the INPUT, CONFIG and POLARITY registers (as
currently done for the PCA9554/PCA9536 devices) so that any unused bits remain
unset as per real hardware.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 96f310ec75..afda817a56 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -470,8 +470,12 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
      * levels XORed with the polarity inversion register, as specified by
      * the datasheet.
      */
-    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
-        uint8_t polarity_reg = PCA9535_POLARITY0 + (reg - PCA9535_INPUT0);
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&
+            reg < pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+            s->regs_stride) {
+        uint8_t offset = reg - pca95xx_get_regs_offset(s, PCA95XX_INPUT0);
+        uint8_t polarity_reg = pca95xx_get_regs_offset(s, PCA95XX_POLARITY0) +
+                               offset;
 
         return s->regs[reg] ^ s->regs[polarity_reg];
     }
@@ -481,20 +485,30 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
 
 static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+    uint8_t pin_mask;
+
     /* Handle read-only registers */
-    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&
+            reg < pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+            s->regs_stride) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "%s: unexpected write to read-only register %d\n",
                       __func__, reg);
         return;
     }
 
+    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
+    pin_mask = (1 << k->pin_count) - 1;
+    data &= pin_mask;
+
     s->regs[reg] = data;
 
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
-    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
+    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) &&
+            reg < pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +
+            s->regs_stride) {
         uint16_t pins_status = pca95xx_pins_get_status(s);
-        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
         pca95xx_display_pins_status(s, pins_status);
-- 
2.43.0


