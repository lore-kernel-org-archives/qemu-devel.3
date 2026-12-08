Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BD0606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=LvH7y9I7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=jfyNyzfn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaygS-00030o-Nn; Tue, 08 Dec 2026 12:08:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayco-0006Sv-T5; Tue, 08 Dec 2026 12:05:14 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycj-0001KD-MZ; Tue, 08 Dec 2026 12:05:10 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjoF2168057; Tue, 8 Dec 2026 09:04:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=PY6kKMkRHzwQmpvuj4OdqF7al0I2CGzT5MCzRGb9s
 rU=; b=LvH7y9I7MyekgSUKJWb9BMrf70iXdJclO6SdbTRJYX1ZQQ4eh7yLJ77aU
 SL+V3K/D2Nn9qe3HVAc8rnCjum6o4WHe3HIzdmlkMOc6He7/CVdyqLmBHjk+uL3A
 vH7e5JHoZde9Yb+LxzF5rZOMSQeLVVhqJ1aw7ep8tzWXyEbw8TQDbN8ZPiWSNwdu
 HmTKGQcDZBolhct9sn/Wp2y/u8cimqsLmFvfMTBR5Nu2+7POKqOmQaPn0uTGXdek
 TCKO/D6BrFdznwmjZsivHvKk9+4Z2hSleVS8p5dr2qr5tqyQrYBhR5P2Azh+BKtV
 a5nW1Rxqj3KNhGWMW0nc20JF4xagA==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020091.outbound.protection.outlook.com [52.101.201.91])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuq98-3
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XWX2+vruuRpXtl9v33zqdN9IWbojaUvSWJrrJ/l9Midna/D2OBKvq6HKXFutF8KARN71u8L1sN1/bZQ5iBypL2leEHg9rkXL7Z8jn8W2T45XEJyhMB/uvL/bb0Pw0UbqcmyEfPqN6Ne5qBAv9fBykqNsB3VKHITSThJBWdISy8lMgrD5U3ADStBtUr44JSVJ5UTnLfuXpdIkE8XIsu0gzpe4S7orqGnw8wgms9ozPt+hLzNPiQ2oKYKl0/V+ANAHIoty3unifM43QPx1Toi4MfKNtXj3VnvJZWSObcpXiFSTwIcTN7UlcwXNIzKl/4YRy9iXQOJs2Gar9tFjDzXulw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PY6kKMkRHzwQmpvuj4OdqF7al0I2CGzT5MCzRGb9srU=;
 b=v/Qqf94L+VpUbt/1mZJr1eQe+xE4cIhSEEC2KzYKnraeX3cmIcs/izrIvGwtL7IDQAaLDuHj3QrrfRLUiTDkjZRLepZDi6rKRRSNZ5TTexvaVNehapch8VPZDKBqtsBjpgz4YSCwYmkd/uaC3wwCTb2emIeR4aaGRKFg+hIHMLk8prHsLcN3GDIEeUH+MsfAXfSzUwMwkjublFf9gKw+lagQGu8cSmujdZbM4+p+yWxSwNNFp8zisp+NoQHhgvVXBIXinclu6gsYKDIOsuvYM9KIbRJz4MYcqWzamRpYu2FbhuBnGHZ5BmNhq0+GMNYDzH0uKIrFABsMOXtyxeNpdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PY6kKMkRHzwQmpvuj4OdqF7al0I2CGzT5MCzRGb9srU=;
 b=jfyNyzfnF4OTJaBU7ZJPS7FBrYhjoJMFf+ZKFs/+5y+FDyuOf3wg7jiAbk4DeKRdiytWVHbRkLMuzZbGw5Zwhc8Cd+JnuoeY49jdNfsCWV4TCkhmc1Yjk4PsYUEY/Wbnc85kKoVu2xmIDYT1tpKP9LqF2VgTGEfY/Djv9sqrrs12DKQZm9/HzZDWpgP9iTXLS9hP19uGbD5igKViyH4mW+Zs5gu1BQVDOsXhlhQuhatPnvfr2WC4T4Uf/FghYkBahTUf0/cAZj8HEbTQgBYtg8mXzcSj/GxCM7OHH4AAdwO5nOGWPym9y/FPnvTWf0jLgXYIGJ1d66YYPiQSBKfnCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:36 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:36 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 19/27] hw/gpio/pca9552.c: prepare pca95xx_{gpio,
 led}_update_pin_input() to accept lower pin counts
Date: Tue,  8 Dec 2026 17:00:16 +0000
Message-ID: <20261208170322.2021845-20-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0035.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::10) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 610bec39-f5bb-4f04-9aa0-08df554d564e
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: PetBQKwE5xsBxsEGq6XT14LU2PE1Yyvj9ILsPN03TwJKHF8mb0dLZJy6zv/FFmAln2Zhk7E6yPuBYsLabbWxqfNzlCQUle4ksmgnpUA8kdurV4bokS/PNaLSI9GxrwseTei1iHzrvAJnywGSwdtRLL/nW33bOEz84aiZI7AGMz7oPQsVUr6Zm0b7tPoj4XddEJQIFfWtBsQNF/iklT6rNnlLc5k92ILX/D3uTN7vD+Wna3yixT4IgZsFxx1qEoLrmEdZsuRSmj07TYwKow2fMZMXZmT/qoBYmZWK4bxRc3Eu2VG5702e07q+LTX7TRDyH2XiS6axhbaeRr/PfHq4g9wQrW2WkdfRqAsEbuf89oa3xU8vMPJuGJeZYZglHUg8LPTOZli4IQhIT9YGiX9MySCJDfBYTvNhYEYqktoQvobcFvZ4qRxEkZQRSQqXJmVZX3Kr+iSpP+lHqrEiXMAl2WVaqYEpZzIJxgHnbQMJ4SRZK/Qbu6htPLmox2ZKstbuJAaVnkvAFQu/UC4RH8/RFS52cy/dbOBHNTRy5h4HN1wLmVV5WrpWv8DplOcqNsI8m6vGrCRlkpLkF3cjZFZcmxjCSINx9eJuC/FJgpkHPpsfvYVFJ17PpihcK05qaEzoQNWVfKiZ5ivRMC5JezrtzsdQyOdxl876u/fgTg65wq+MtEj9USuUC+6WeyXVCglpzqWYpjKFyR0NQuCGbuInh65PHsCij7lC/aNiIOcyRI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nPSjquEeIjHzVKLbSLHOQht6BMab9sMTR4cuHJs1IZTsOnaHdeZn7g0Qx8tY?=
 =?us-ascii?Q?fnLqa1beNhMZBM7CTI+E14+YW9v3cbW89FOoy4oVfZ7gh/XQocrLCTTtnJnp?=
 =?us-ascii?Q?IM6FBLUW+rHzjMKmZhVV20JkOCh5LIln7rj+aWBDt5su3rdz90/J/S6FLkbS?=
 =?us-ascii?Q?5NgKXWPQz1NhXN0dKOP9nwC4xx4rXF9mzjN8ugkC4GSWYMmZMpTSdZOll6xR?=
 =?us-ascii?Q?DTEiT1qpkH2NOO1j5IOgoMNToxpjHcWogmZCp7wlHlAVT7TLMtGg1n8c1K01?=
 =?us-ascii?Q?DL45oZHdh1uuK/7vgjYk200rsxV9vlgejejkLOwNIYzk3Z89FTvI7l513B7a?=
 =?us-ascii?Q?oxCqlMUrthKKPf9wIhNyzB577o3iCDzigPuZKHciSXp/1MLlCXsrjRVAj6nM?=
 =?us-ascii?Q?/U34gL2b3hZ4TIPb/02MqYFb/UgGHnqfRc1s2mw2T6IRkPwo5RKiWAMGHMTv?=
 =?us-ascii?Q?/Pyd0vd8GSIWRjj+aIn3qAcj0vQW6qJOEdJIMWvBZhUVHFJwpnMQSNrNyPBq?=
 =?us-ascii?Q?Kom0LuSha/n5w8ip5dfpfe/036L6Gw8FJCtMTEozSgzfRtqEQFc37P7turuV?=
 =?us-ascii?Q?0YcKZOS5H6bjsv16pLulEQqiTpw+j8v59wC3l9vpnFa6ZIe9Y28M9cA7JJbi?=
 =?us-ascii?Q?U5MD6HmErfptrQezG6bFxd9VE+ClSkDMcI9egTbwQwEazRwQdVwJbp9AhQkg?=
 =?us-ascii?Q?XfKn90YIk887LZQ0tc9/itR1jJTyETYF6HhYc1UqO0ngeovW7nsAGtXW7D2J?=
 =?us-ascii?Q?gcWAJ7NfAUtvJJPI34jAhuaF3n6ItocmdOFg0cNtZLK7Q4k+as0xBTVKJktH?=
 =?us-ascii?Q?JQJqPD3Nbrg+jXHTiXw26YKvO0Om069r5XqScj4O4OR1k/AIpGaHmdBrnrK9?=
 =?us-ascii?Q?xkmTYxaC0M+l/u1B0VIraExJBG8ncRWWREGBxHGn3553dvwuaGVlIm3tbZwl?=
 =?us-ascii?Q?jWHK7wDUXhmG74kRiwmKywWnKO++2Mj7fgc5UestZSX6C/VcKuMYN0qsBT3H?=
 =?us-ascii?Q?SxF3l2ILvua4I9IQXZpU/6yy7UszESJeIq54ogOxqJnl57Y006NmWU9GSdLs?=
 =?us-ascii?Q?GxKYwuvtCtVEMWyVFmKTl2t/i+wssE27l5JuDHbdhRNsyi8hH+Kyu3N9t00J?=
 =?us-ascii?Q?QwEhbNSIzljomH1hpcr5XIoRHNivoawVFNPvwI1QlmVGj2Gbs91l2bxVM2k+?=
 =?us-ascii?Q?yOi3mgTfIrFE5Gae4VBIpGWKZ3jxuQNXXTA24tY3vmZU2scHE8WV44X+1KlU?=
 =?us-ascii?Q?NcJkfKgilTz1/OcG6bRhS/+D6xhTmnTyrEfr1vDzj1rZ5894xreADY6vHrNO?=
 =?us-ascii?Q?J/RgbzDo5Gu/tbwwGt8ZYwYPFz2llw5Ln8NSnt1OXjJUNg97QGmRJ7sCFlIE?=
 =?us-ascii?Q?WHal7bYp4Bv849+kSO2XGPbU6jFYWQ45BIkrLPXO8itWJNzozrNTMRC00Tv5?=
 =?us-ascii?Q?ohTaxqAc1l/aiKRYlXoHW7PjenC2jrTwCMzsFQiweX4OdIQ+I6SQK5S5IP50?=
 =?us-ascii?Q?vZU/FYyUhB/KHjk5rgl03x6+GsS67VJh1YQ33AOwWkBx8V/OHveTYMURmW0O?=
 =?us-ascii?Q?/hJrOSN1NscPEhRIXFHOBUS0sbFYe38J/Feh2u/FuGEPRQzPbCNee8RDI7aE?=
 =?us-ascii?Q?xHN7h8SkMityfFE5UjlGUpmK52Lht0Rqt6nhGCXbkH8GgOqzQ/bJKJe0Kn7U?=
 =?us-ascii?Q?dGjgBVf83Z7Ph5L3yR7nuYPKWkegWPOceJQtY10CuVmBPvjSXA3yTGX9n/hj?=
 =?us-ascii?Q?AsAwUTreErLjSTGWBbAe9PxrSLjCkfc=3D?=
X-Exchange-RoutingPolicyChecked: Bh2vvj5yZMV4g+Jo4mtqW4frouUjr5jfrljMhW9pJj4MiwoZgo3HiWEHRzIMlxz3zzEZ3HT/0c791Mdjk/cy2mI9tOsoii9fnaB2MmDCoy9NjabEAn0tsf9bUg18nq6B2KxsLh+Nh5yhTTygMtGtqG6pQqoXcvZTc8jmx+bKtSGizYtk6giK29NGfbz8yzO01W+u32t6FsAWcFpCsNQi1ir7eKAc6W83SwqRjHh8j6xi0SlhzHpeXSm/uLFqJBfsbd2YsUWcLsh2fACKISwxvKJMgTN5ZjQCZ1ZYqXZ/JbthvuHKvZ7y/lcx4qsiizXCVPc4lSMDZwhfA4jCOGU8bg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 610bec39-f5bb-4f04-9aa0-08df554d564e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:35.9684 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u2CFwcIC/qrRx7jnls0XokeAjtax8WsDxJX/BtZeODc6IsWz2DcViTfH9HEkUtRgDasAI5hlCYN+vGemPuCmYpq4pt7rSJhyDxr5r2JJayk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX3YtYwis1I9qc
 yKXk3u9oN/pf8S4ZZUSKMR14gr6vZ0ngwUfaHLUX6T9JP7mRUrsgaEhX77F7291rkAR7BMZYVqb
 0rTheAZhGlPMMHJ/6zJ9rFbgN+MNPqQ=
X-Proofpoint-ORIG-GUID: yty_Z22b6tbnjN5GcEBQdF69oBREqPEl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX5W6Pe3RkR1me
 46KkHpKPCpra+9hO8mj4hYRNV8K2Dxeihf+TMFccKoUz45R0K8lbu+uvRDSRINGlCiSTJPnfb4L
 dvppQtYDNy4ijvfrHh1+r5TOTyRVyDoBTWYgMIRVFQUgJUFYs7ltpb0aaRemg1IoL/XmWEW/Mo4
 Mh/6VnqSrx8dokMRs0H0NbP/Nm+mZXciAGwvGpNA0zoATLigTRYHfvK8yfwcKmoUnMXIsO8liFV
 KKr8WNkVORO0XskRI23B2pRqLsxdHq13DZw1Dm9qPZ8Dp3DvxjKeVjl3qI3sfHzWIDrBjf4OgIN
 AxRUeNOD4ZeQkMEWEzKcdTOCcUSOlMWXLODSeTt+Pqc3GYyYPP7UJh1M9PGqA4pWFzf9mKH4QIe
 c8ngJE16nEjzTe/C5OaVCarL+i786BCBeXu6rLscf2fSyMbkETQZWbyxKBwyR4Bj9+o90++SL/K
 fTirJZgwQ9JxXxF50zQ==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1838a5 cx=c_pps
 a=XRAB2LWAunOdTDivPrw6VQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=BeB9h_1lf29nLVnxSooA:9
X-Proofpoint-GUID: yty_Z22b6tbnjN5GcEBQdF69oBREqPEl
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index f1dc7ac9a1..d6183d5f83 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -160,7 +160,8 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
-        uint8_t input_reg = PCA9552_INPUT0 + (i / 8);
+        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0)
+                            + (i / 8);
         uint8_t bit_mask = 1 << (i % 8);
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
@@ -206,14 +207,17 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
-        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
+        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+                            (i / 8);
         uint8_t bit_mask = 1 << (i % 8);
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
 
         /* PCA9535: Simple GPIO behavior */
-        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
-        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+        uint8_t config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0)
+                             + (i / 8);
+        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0)
+                             + (i / 8);
 
         /*
          * The input register holds the raw pin logic level; the
-- 
2.43.0


