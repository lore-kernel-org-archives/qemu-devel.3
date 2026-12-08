Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3E1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=N8E5CA0n;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=w8IPezdb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJD-0002ek-RH; Tue, 08 Dec 2026 10:40:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIq-0002Fo-CF; Tue, 08 Dec 2026 10:40:30 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIf-0003a2-S6; Tue, 08 Dec 2026 10:40:22 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvSO3649541; Tue, 8 Dec 2026 07:40:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=bFkRwWUF7jI/XkF4qowL565/o2GcgbHz//M4BVL13
 Vo=; b=N8E5CA0nOxO0KD3jyYhc2CwcsOdYTwrnMzyT7cQGBUFsEqc9nfRyzBeys
 ePsWNof2jslDrexYuZe4/jsSymdaeh2Xo4MwuX+V3wpBemNreiNL7Hdbt3bLgykl
 aOTGDFp+8DVWpa+cFVB2/jqmm0hA9Ua905CPdo40xB4UQ3y9JrJJbx3teBTxUkC/
 H14f121FWrIN07R1WHn5bpKW0HlMfS8CBPY3wyFUZMkmZL1mFaCm3omyPLZRTfIA
 Um8gYn/HbOHDZLfxVDDs1dZt1146LUNVHzeRJP7kceb0y7KGcuL8L0sLa/N54CRV
 Fuj8atGgsZ5RGoAnRq4Moi8MXr2zw==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022123.outbound.protection.outlook.com [52.101.53.123])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuh3mr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dG/E7xcyE5ehwlX9izwfEc/UZHN+W5BCuNLtVL5DKGAYZGAahIXEgNl8Fd5B5lR3WNnaiLwNJLz0Jp1jhejbDAI9Fp63gWnrToqslpkapKFGXPa4r5qd5B/si39YQFtTHNLHiHZ2QvAWWfNFYzXeEJ7ZMi1iMyRFSdOq/i3f+6MqoNO/xrIuf4DiBqVwq978Wtr29PYV35HAlGKvy56Tv/XENsVBhZk0MH5b8T9b3C77O2Ny6teFHphSfEYeYbhRc2Fc9L6D8ZOu9yia3dgXwhwOvoJsrnpM7kvhbSIGszwroCYclkFXn/7sH+0FLZX9ZgoawsNr4/3UFrePHd3k2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bFkRwWUF7jI/XkF4qowL565/o2GcgbHz//M4BVL13Vo=;
 b=Sr0MiB/mVEaTsCIb/s4Y6qDQ3Gvwo6+SAvc3Emj6hKG+3YS0CXWZrxYST0Gw7fIw8V+suVcAfH5liDfyT9sSYQjsvgbqxoPTBL4QoS3hjX1lijEdPUZwrcdHRwTTc7tx0c66jW2IJQ/w9J2gu1CP3Vr/jjWrfwxGRPJnDtuhDY5iq/qlRht2aoRnnkfKHwNbVwVnb39TZisGp2BOQfmvY6MqjA6SnBiHgd7JzWkVBXiD+KOuUBO9RDS6yiBTs2DlYeV5u8n+fF6e/QxPl5TmtGGYDgDvFiweO9KGHy030gxktth9WfWKlugvpFtAvvOiV/BGHAU5B1EjpEzWM614zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bFkRwWUF7jI/XkF4qowL565/o2GcgbHz//M4BVL13Vo=;
 b=w8IPezdbx3pHr0waAkQKm8iaUj0CY2CQ/m8R2UhG9Rm0mPUFkHMhsoUXL2K4/oqQUM46BZrH+5/I/KLECjmq2fOHUzQBcBjcoXoeEKhdaeebE3ddaqFq+WiZqBL7mD7yezrvlVWOf+Zz1OYXXwtqA7dzPNHkoOrK/ovT4jAxdgC3U4Q1fBahXDsJJZdl5xL57PoyvGtEAsjA6s4LBgOIkuNT/tT9x9XDZTC4K0UnycnLa44VmsM/7G9POmezWCiNcRuLIJuPpuY8nX2E57RuvS5QpDCw0Q3QFBAVDdnQMU8W24/ClOHpMVyYtrCWD5tgifTmG++R0oObPhjvtptNYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:04 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:04 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 15/21] target/arm: fail named CPU models on unknown
 non-zero feature ID regs
Date: Tue,  8 Dec 2026 15:39:30 +0000
Message-ID: <20261208153936.1773531-16-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: ff9b0029-ed49-4b7f-760d-08df5541872c
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|56012099006|261021121427099003|261028144727099003|261022113327099003|261026130827099003|261026135527099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261022115727099003|261022075727099003|6133799003;
X-Microsoft-Antispam-Message-Info: 5NpyO6X6iqhfej4GIM+8lNofqV/NBuyhTUGuWdBlMHuXE4g4Z1rTkqtFPrSr/bxMLtDcHoD8OanAy9XS4ctDl9DKUxuUE6QYZTAG5cc6eQTjf+qQFnIyU+ggP2d03nKIYVwSf8H83E/EHLf1eHrr0tvQmt1aELet1xvGf33gM5Nw/jYZaIS7CL0vTuGTwkkrsDYQLQ7b3qtWvOIvi2i+XB5v3hWcGhKnO0jQ1j7fagyspNTBlmnaNwcb64gzbe1KRxeRKm7EDfHPFz3okurD0rS4dtsGdCZXAJTXkGhbExLmKKhHMHVagLRiP7StnIiHy3tdrz+2yUbTP32DcXykhxOG4QtqbOdl9G1VW2CIB0rGXgwjVdc0BhHXjQk1555GNKP2ef0mcB3NyMjpIbV8Yet61VRu7xojVrhJpfrGJOoYgy8v8LyFjc6cJDqO6LP5gt44Z4yqI6tLRtC6Js70rRUWzs825rHDGuvHqnCOqim+eJZM29gk/5VKDQMAXBUWIZsJbRR7fBCh9M6nc2HadKzDQtPBwgZywNsel64NFALruZ5C/QYEpAhkiUixIR142Lq4fMkg0x1WhPJBlZoPw5p6zMjw6F/jOjpBA2xggTXDPotWtgJGmNFhlJ+PO5FP1GwLnK1m7tFdidywzG00SY+XLrDyZqR6dVxB5sFuQEo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(56012099006)(261021121427099003)(261028144727099003)(261022113327099003)(261026130827099003)(261026135527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022115727099003)(261022075727099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s0VRF4j1EWzbeWx3fr7v+2jOJWzXRhYt6CbxLyWEhQHvKNr/FQ1KhgaeXuog?=
 =?us-ascii?Q?H9xbxTpuSywAhA5yEk9DbMt+BRDrgjoGDY1yrhXgyrFFFUzhxukCjRTPwjTl?=
 =?us-ascii?Q?vyw1qDs0wKeUMpH30LTjLZYAhdOgoUp2VBs3etpollT/Wz9SiS7U2GVO6nH/?=
 =?us-ascii?Q?ise+pn8sryAgu/E9SMWiQfUnM1NEUbxu1BS9hzFtLABo3CcEAIHE4gbKPV0+?=
 =?us-ascii?Q?A/zYqt6XZcqbA8epFWFxch9fFUA1Tr7tuapbWfyj4y5Ja1rWdwD9Y3BqcpqL?=
 =?us-ascii?Q?XV6xgq7qs0gR+wFsiRu76rnCKZrlNs5XYeps4xe9TLZgpzKKDuOZPYeZxvKq?=
 =?us-ascii?Q?NczgkLm3miYHnblz2mIw7dv2lZjhbF4wgyXYK7sz1klpN9JuUIPhRM7+G7u6?=
 =?us-ascii?Q?cedR2kS8vUMwj3nxMnXonFY1iVhu0DtpBAysnjqk7JoMhbFcJUvpuK9MyK/g?=
 =?us-ascii?Q?yXvT412aQLGxI9HXwFrn3Zghx6N3K8sfjgqdDtLH0p+WmUzeLgps7By2Ypoo?=
 =?us-ascii?Q?F29PYnvSP/gmiu5h7a/8Xik4/ijAqvRGSuOR1wEojZAZs6Kor1+WEAhm00px?=
 =?us-ascii?Q?NdZaXTF5Fzxa0h87i9XjrL4LHbC6FVaYJubqC5GwcyBpPetcGqnA+qwkPCTj?=
 =?us-ascii?Q?12dTh2yEoTZOJSFz3uU8iGyyGMBpS78TVOnqZBJf9XvObMLZMMJeCC7pFFZ0?=
 =?us-ascii?Q?4axrh1nett5UXtYTF5RMvtQXiESuAGEgTZ2m8ZjwoQBFBmxOtCjgiPoF41Co?=
 =?us-ascii?Q?zfT3yLWt5hlZyP/vP7r59+lkgQ4rnmJKbP/xgaWAnk+3kVOhwf+bIpKGcoi8?=
 =?us-ascii?Q?/4KxHapLIHKp8i3wDPzhUMESFEPMFi1HWHr3cj4mDyTtruofpJ9dGNhGRDh9?=
 =?us-ascii?Q?IgjuP8zirrons/tQE5AndCJC8/55+9xZwGo6o7/6WnZmd/kWcPU1qJ3ovwNz?=
 =?us-ascii?Q?9kvvHpI52DiPzyYlNq6Nbn9dWw935F8WH25+tGZyaqhpIddy/5IAZ+KTQgVi?=
 =?us-ascii?Q?12dFGHG8vpqT8485/UfKHV5cB+guR1CS3WmFwWed0SrY9va3qvHo3iy/nYLl?=
 =?us-ascii?Q?etv0Y4YFjJRw2FaEsmVprAU7/K2KZci33kaMKU5U+AmJOjQnFSnDfVBnS5kU?=
 =?us-ascii?Q?eLWa56tBjqmrR5BkWHy43Dr3Qz8v/Z1V4kPUEUTqtfnFcObLDrmcwWVoGbNP?=
 =?us-ascii?Q?CFctk2mhEjqzlOZokLRMbdISAOoRtRVGOOsJv8Y8kMJa9nYkLYq7XXQ2zVmz?=
 =?us-ascii?Q?Ja2gShlZ2rvvodlaJOXr/Swd1sWke5V6RgXOF1f45Kl0WIHihFEKWoxlZhl+?=
 =?us-ascii?Q?37AQytEC2b3gAlj1L6iP2V9oHBbspa2gm2x77kIJkeWCflw/VKcywkd6O/wD?=
 =?us-ascii?Q?WfV60ySMKL5gjM21EnfRxZnRLVVKLdYgbON/+dTR97PrCChzgAzxTlhXM50Y?=
 =?us-ascii?Q?R5UglQKYjQdeJGVG7qcg34mzpO9bzLq1NJ7QpQQKdHStGck+ucZg8M2FLQBj?=
 =?us-ascii?Q?VGwIV9SRdzIjhFFNXPHEPZvQTd4QZE4ENB5S5BhcPT5fz/7zUJL8A+/VcO8+?=
 =?us-ascii?Q?EsW/5pTp4LQHK1LgeCmsBlQSJPlv7HlcRRj7UuLnsQDBpjsRzwSXHNz5Mrs5?=
 =?us-ascii?Q?DS5acoFVBCC0DXq/cY8BN0IG3p3AMpz6vyg7KBanuWbyzL1P6cLwCLA74ce/?=
 =?us-ascii?Q?nNxjJBwnwMh1sj6xW+oD7+eWHiB+nA/YDuNlOTNFGFPElb5ipJ5/esO946/W?=
 =?us-ascii?Q?go2SRSwARCDjFSairdPatS8z6WHXHTI=3D?=
X-Exchange-RoutingPolicyChecked: dV+F0lnIHeDI9+QRdYk+MbVkLL4LAlK9DqK6n5LFMFl6EvkeOA+ccM4rEIUAU46mC7HoHHyDES4Y88IzvW38AN0CX1XBayUV+GWVD0Vdbd0L6C3Kgit9K1iIPAMx6tLrT41leJND/oG3Hdnz0TRsgbYECmXAlpaJm0A+ETrJkL5rE+dU4ULKgQh2MnSPdIl21iQm0bDYAYLfIqYKqvEyCmYvNyxoJOUKtW74SRtPZrui+R5Tw0VENsUorG3ghP1SDgZaKfudHvNpgR/hwnNacbX2L4CGixrlll0+tPl7cu69SP5WCqkd+B34sjt3X98rWd6k8o1IzDBLGE7XOuIIZQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff9b0029-ed49-4b7f-760d-08df5541872c
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:04.0516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XpkLxTcqHklYRq8X3Hw8wdgzqcn4l2aJtfH+3qWnGm4prG34s2RFqRphDThrDl0j3hBi4n7YJRwuJ1DzNkPAYLUwWIXRQLowD7Cp3RAFHig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXwaKG3KoZ7Mxd
 Gqh8tKY5IMrho5NnpkofwWNL16NHnMGgYCeeKUpSS/Jx9SVntoNSpfDJRyxrUo+yBJLywYoRau8
 GuY0XFQ3VstGFm4gynLAZgyUDLd+54c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX7wqHn6+lkT+2
 7KsgjxYDz9gG59CslgiIoP+RCOdXqVbao1/2tSh1dZjItVdGfi0WVhdcw1JCHbh+QZ7QPkZ0g8J
 9MqFfi0vXuPMA0TGia6MI1EioWQRYW1JuVxzg7Ga0pnWB7yDsXo1nkQbjXJp6pMBknCuA4VAF5d
 9pKm21c+NjS2s5DoFg/E9IfFJikiRdtJOU9mFLdvyHk6EUlKQge7CYRz3MZgu+KIHYRJgGqfFxd
 1Ykc0I39BtT38Aqc3hDs18M81yzjf2PuvCxH7jS8qUHU/SDCDLsWyUPAmsTLEPWSRa5wajnbSqc
 2TXy3xr8JxAnHdomcz0DDU2AIfsFC4xtNx7IucOdTRR69A5OTxUpdwR0Xct965p58uvkhFKR01W
 0Z+Ik5GyIcqPmMZxJJ3a3HG5BpX31Vdm+klNTGNKFgzJfiLT79evPsRLcEkCScpEsDJn8+rcawD
 8DkMeTAHNrnGOcr9hag==
X-Proofpoint-GUID: ZMRvzI-XvZPA8yzMvsZizX0T7aTHPGsd
X-Proofpoint-ORIG-GUID: ZMRvzI-XvZPA8yzMvsZizX0T7aTHPGsd
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b1824dc cx=c_pps
 a=8Uv1ePJK+YeJzHcGDdU98w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=AsD9uaUv9i3XqoyZV30A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

Named CPU models zero the ID registers QEMU knows about and then apply
SYSREG_ properties. However, the host and KVM might expose ID registers
that QEMU does not know about yet. In this scenario, named CPU models
might leak host features to the guest.

Part of the problem can be addressed because the Arm Architecture
Reference Manual specifies that unused encodings in the space (op1==0,
CRn==0, CRm=={2-7}) may be treated as RES0. This range includes all
ID_AA64* registers.

Error out if KVM returns a non-zero value for a register in the above
space which QEMU does not know about yet.

get_sysreg_idx() now returns -1 for encodings that are not known ID
registers, and kvm_arm_read_sys_reg64() exposes a KVM GET_ONE_REG
read for this probe.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
------------------------
If we keep these `UNKNOWN` ID registers in sysreg desc, we can zero them
out in these scenario as KVM's ABI must allow it.
---
 target/arm/cpu-models.c  | 71 ++++++++++++++++++++++++++++++++++++++++
 target/arm/cpu-sysregs.h |  2 +-
 target/arm/cpu64.c       |  3 +-
 target/arm/kvm-stub.c    |  7 ++++
 target/arm/kvm.c         | 10 ++++++
 target/arm/kvm_arm.h     | 12 +++++++
 6 files changed, 103 insertions(+), 2 deletions(-)

diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 7657d3b2c6..59b29cb8e1 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -389,6 +389,73 @@ static void reset_idregs_props(ARMCPU *cpu)
     }
 }
 
+/*
+ * From ARM ARM:
+ *
+ *     For unused encodings in the part of the space that has op1==0 and
+ *     CRm=={2-7}, direct reads that are not trapped behave as Reserved,
+ *     RES0 to ensure correct behavior if the encodings are used for ID
+ *     registers in the future.
+ *
+ * It includes every ID_AA64* register.
+ *
+ * For named CPU models, we can check if any of the unknown ID registers
+ * that fall into this space is non-zero on the host. If so, fail the named
+ * model initialization as we cannot hide it yet.
+ *
+ * We cannot do the same for the remaining Feature ID space (op1==0 and
+ * CRm==0, or op1=={1,3}). Unused encodings there are UNDEFINED. The
+ * implemented registers in that space (MIDR_EL1, CTR_EL0, DCZID_EL0,
+ * CCSIDR_EL1, ...) are identification or cache geometry.
+ */
+static void arm_named_cpu_zero_unknown_feature_ids(ARMCPU *cpu, Error **errp)
+{
+    struct kvm_vcpu_init init = { .target = -1 };
+    static bool checked;
+    int fdarray[3];
+    int crm, op2;
+    int fd;
+
+    if (checked) {
+        return;
+    }
+
+    if (!kvm_arm_create_scratch_host_vcpu(fdarray, &init, errp)) {
+        return;
+    }
+
+    fd = fdarray[2];
+    for (crm = 2; crm <= 7; crm++) {
+        for (op2 = 0; op2 <= 7; op2++) {
+            uint64_t val = 0;
+            int ret;
+
+            if (get_sysreg_idx(ENCODE_ID_REG(3, 0, 0, crm, op2)) != -1) {
+                continue;
+            }
+
+            ret = kvm_arm_read_sys_reg64(fd, &val, 3, 0, 0, crm, op2);
+            if (ret) {
+                continue;
+            }
+
+            /* TODO: Write 0 as that should be allowed. */
+            if (val) {
+                error_setg(errp,
+                           "unknown Feature ID register "
+                           "(op0=3, op1=0, CRn=0, CRm=%d, op2=%d) "
+                           "reads as 0x%" PRIx64 " on the host; named CPU "
+                           "models cannot hide it",
+                           crm, op2, val);
+                kvm_arm_destroy_scratch_host_vcpu(fdarray);
+                return;
+            }
+        }
+    }
+
+    kvm_arm_destroy_scratch_host_vcpu(fdarray);
+    checked = true;
+}
 
 static void arm_named_cpu_initfn(Object *obj)
 {
@@ -434,7 +501,11 @@ static void arm_named_cpu_initfn(Object *obj)
 
     /* 3. Realize the model chain. */
     arm_realize_model_chain(obj, model, &err);
+    if (err) {
+        goto out;
+    }
 
+    arm_named_cpu_zero_unknown_feature_ids(cpu, &err);
 out:
     if (err) {
         /* properly report error at realize time. */
diff --git a/target/arm/cpu-sysregs.h b/target/arm/cpu-sysregs.h
index a4b9621a7e..d5d9a5afc8 100644
--- a/target/arm/cpu-sysregs.h
+++ b/target/arm/cpu-sysregs.h
@@ -46,6 +46,6 @@ typedef enum ARMSysRegs {
 
 extern const uint32_t id_register_sysreg[NUM_ID_IDX];
 
-int get_sysreg_idx(ARMSysRegs sysreg);
+int get_sysreg_idx(ARMSysRegs sysreg); /* -1 if @sysreg is not a known ID register */
 
 #endif /* ARM_CPU_SYSREGS_H */
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index 56f2ba3c45..8ebf70a2d6 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -65,8 +65,9 @@ int get_sysreg_idx(ARMSysRegs sysreg)
 {
     switch (sysreg) {
 #include "cpu-sysregs.h.inc"
+    default:
+        return -1;
     }
-    g_assert_not_reached();
 }
 
 #undef DEF
diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
index 1eb962b09f..4c5b68d608 100644
--- a/target/arm/kvm-stub.c
+++ b/target/arm/kvm-stub.c
@@ -50,6 +50,13 @@ void kvm_arm_set_cpu_features_from_host(ARMCPU *cpu)
     g_assert_not_reached();
 }
 
+int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
+                           uint8_t op0, uint8_t op1,
+                           uint8_t crn, uint8_t crm, uint8_t op2)
+{
+    g_assert_not_reached();
+}
+
 void kvm_arm_add_vcpu_properties(ARMCPU *cpu)
 {
     g_assert_not_reached();
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index d908a14967..ccf444ffe2 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -227,6 +227,13 @@ static int read_sys_reg64(int fd, uint64_t *pret, uint64_t id)
     return ioctl(fd, KVM_GET_ONE_REG, &idreg);
 }
 
+int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
+                           uint8_t op0, uint8_t op1,
+                           uint8_t crn, uint8_t crm, uint8_t op2)
+{
+    return read_sys_reg64(fd, val, ARM64_SYS_REG(op0, op1, crn, crm, op2));
+}
+
 static bool kvm_arm_pauth_supported(void)
 {
     return (kvm_check_extension(kvm_state, KVM_CAP_ARM_PTRAUTH_ADDRESS) &&
@@ -662,6 +669,9 @@ void kvm_arm_set_cpu_features_from_host(ARMCPU *cpu)
             if (mask) {
                 int idx = kvm_feature_idx_to_idregs_idx(i);
 
+                if (idx < 0) {
+                    continue;
+                }
                 arm64_id_regs[idx].writable_mask = mask;
             }
         }
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index 6ea5d14449..7b9cf8a733 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -152,6 +152,18 @@ void kvm_arm_destroy_scratch_host_vcpu(int *fdarray);
  */
 void kvm_arm_set_cpu_features_from_host(ARMCPU *cpu);
 
+/**
+ * kvm_arm_read_sys_reg64:
+ * @fd: vCPU fd
+ * @val: filled with the register value on success
+ * @op0/@op1/@crn/@crm/@op2: System ID register encoding
+ *
+ * Returns: 0 on success, -1 on failure.
+ */
+int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
+                           uint8_t op0, uint8_t op1,
+                           uint8_t crn, uint8_t crm, uint8_t op2);
+
 /**
  * kvm_arm_add_vcpu_properties:
  * @cpu: The CPU object to add the properties to
-- 
2.50.1 (Apple Git-155)


