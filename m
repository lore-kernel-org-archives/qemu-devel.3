Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0658606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=hNln/9og;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=KNLLIlai
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaydl-00070Z-WD; Tue, 08 Dec 2026 12:06:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybh-0006AE-Ew; Tue, 08 Dec 2026 12:04:01 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaybe-0005nv-DI; Tue, 08 Dec 2026 12:04:01 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvKF540495; Tue, 8 Dec 2026 09:03:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=GzQ/cqrGJwFQKznJ0+TKt4CY/9PVdvCIbNIw2mspm
 E4=; b=hNln/9ogFesjh0WDzZy1Y7mLlddhIR+n6nZztPPqVqjIYTyhaZDrxZ5PL
 h5EtWjTN5WJGmEL7KqxwYCb1qiVGu2m4Qbe08wWxlC4WleLCtCM8Av6jNGfAPRwK
 a8iv2r1YelUwMhYz5IxlJSVPvTE0JBYVBgHyMxPqVevB7Z1hdX7DJE1v3/mdELPd
 wqa2rukSiErny2ieUodfxRXLVd2EXnyIQ0XgiV8LtCEj8f+NvYyHWKBJyAsHx1pQ
 KIjWQS9zDNljqa17R2XWoQPtlzmyaUFVtZREaT8y4oHsDEOZE6A+Oi2QhM64oqGV
 j8PuF3dopIfYltaEEPTo8FrpZqOQw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023126.outbound.protection.outlook.com
 [40.107.201.126])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgu9g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=afBMNTdyvyHVfqJlcmqyd0fN5c+MnwwZb8a7jLofcybUjqIQQpiIHllyClPAEJz4O2sVmA0PclrI8KESqbmDWbNtnoIkun8S9EqHRD48FmMkbRKDgfamEuJ1duIF82m9A/rf/D2cDbn5ueynE+7090LjwRyO0DL7ApvaPiPGZcl+Vten/HPi88dsfG6jKkQrVzatdmzKTngxTutfL7KIGs2XO4YInXSZmqJp8DKyKoGiWJuOE6Al7QmJM/7uZ9OaxIqHhpzdKkVnob9I6HTXx06MyAOIAtyZFyBbQiN4pnxpn2X41bFdiiMNBYA+8+pChbU7Yxvifp6qf2l+7derUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GzQ/cqrGJwFQKznJ0+TKt4CY/9PVdvCIbNIw2mspmE4=;
 b=FdF6btBDVOJ1oCE1Yt+MrgGFsDiq3FdsVCMRG3aTIVaosWcamDBHLY+tWK0/S6OUGPy3ptGL8ef9qHiTCRQIs53blPdgGCclsp74rTv1FJ98x7VxvK80gM+Pr+Q/FZUKmZ73VaxhN4f606/z3dMcWYq1YdCnqxuV/L2ZLZKZO+nOsdkNYee18D+Zdj1TTJopgOvHPWmPC8IvUXwP24/nPcRFKSl+VRYY0MdJWibo8iGt5mNDNaqwDNRKvsK6z+kL/Pz9Ia3me0jijrjuO49DxYmDZeUfOANVaVbeiQbQN8/iIgB7k29fzxEJdUeFSHdMEWdYyee5s6VXeHVTG5MKtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GzQ/cqrGJwFQKznJ0+TKt4CY/9PVdvCIbNIw2mspmE4=;
 b=KNLLIlaiNM/772SSN6/8evEqekT8kGzTlHjxTk08IPvQKhhXQNalRlyjtEOL8y8t30+25a3q2tPZQ/4HO3/usItR8GeEV3/lULFCVluuc24EIIRnYwcW8CozUHJBIpiI/6WzPR7WtbCkx23+W9o5Xmx1LhKjoNlg/IwNz5dY7WUdWngDi3wegJBM/t8l00V8IqFjzggrOEdPWhPDnp8wpESJX49G6X89Gg4cAy/NC7Ra0cJIGoTaqYS/97qSZd1p3uehycv08sfIhY6hHfvFdPrAP5BCIqa/v/SZhJKaG4ECws/YivjM3ffUL1XT1FahRsqLw7meuojUBoLWAL4nlg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:36 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:36 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 03/27] hw/gpio/pca9552.c: rename QOM type from PCA955X to
 PCA95XX
Date: Tue,  8 Dec 2026 17:00:00 +0000
Message-ID: <20261208170322.2021845-4-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR03CA0025.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::30) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: dada63e0-3456-4e6b-4dcd-08df554d32d7
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261022075727099003|261021123027099003|261009223027099003|261021121427099003|41080700001;
X-Microsoft-Antispam-Message-Info: P2xppCRE+0PZr3z0eKjM/FMw091vJzYBSJAMuqXDGK3hCCG3OBYnTgPahOUliBZeoWUy3XRRvTFqVohRFvCTxw243cfOVa/mJsJbE0iYjIgxEDS35k01q6KWtF41oBUy3e+H/PoJ/pohmbsrHf3Wqq9fGGMIyzAFHrTQunvG0xlfMe38Dj9OxiY3GE+8O0IT0dF1fQYBAMQ5oRcB4RfNqCTld7fWGvXmwydWPCU1Zak4yRK3aB56gBMACa093hrnH0VUoqIBBfVlnCI2KtnnDe/mNIrznBWLkU9fL14Qh16eXDRYBBW4DSqHMrzS566n1f+xnci6b51DC0YuIn8WWNxUXSBrVxJJSTnjtT7k/2TqRkUO9NVPVv/rf2O8aUPSMnJVuKkefrpDF/+JBnjsWvSyD/x9oN1d9rk8rQFCwuHD5iANs0Ce4Eh6cVGB/jSLQR8IRIEqfnJSXjs8/Oo+CmNMmlSxgKiSa8vSpae9Nzf6qSvj383CbYMzzHE0ScqDxcJKNj24JbkUofuB+0MR3pVau/aAM4k9gjIzn01FWjYtNXKUzx6k7KQIDcUTy/jncxhYSWmQuIL5EZCZK/AXcSXvzFi7cOF57vM2MtSsz+29nGqT/saAaas2X1F7HneyxC1eTp2XCGjT5YfLmhxSANs+g+RcPtkNd8AfOh6H2cNXG5BzkrVvWaeVSD959OkpCTfeHJ6GYxELeJoSHrud/J3OOUwbf78/CmkQ2e1KTfhrYbKmn3OT/rIbTDJdsYJ9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?stv802hbhXI7VU3A7ZAyfWpPdP1lV1qDA5p5BCxz6ShgSYjswjaZzwXh6Q+c?=
 =?us-ascii?Q?DNGrv0kqRD5W4ZOYCzV910uTdeZk140I8bq+vt0xdCE56Sy0sTo8s5pvH8iS?=
 =?us-ascii?Q?TdYcoFsQp1ExB68Ui0/RHFr2aHle0qSx61w24S91CrTD4/CZGKvZ1vxejHQs?=
 =?us-ascii?Q?X90QVJHycKgqCsmMBc4UEFUapVm3L+cjqCqKLoJDNGfz7TQRwXCiWd+l8G1A?=
 =?us-ascii?Q?yu3sm8YGx+avmJTa5CHG/MEM9jQ1ReX9gzlZtvzQc91/AcuFJoG4OeOpCbJm?=
 =?us-ascii?Q?YoJJaXygoQIYc1gzuJhv0kf0PWbCwf1zkoxhxHYpQy41h0rWyX2uYEb4n85E?=
 =?us-ascii?Q?yHkTZpmTiCickxhit/5c/nmNTOt22buSq3Grl+fkYa2ByyKTmc0neCrV2HAr?=
 =?us-ascii?Q?fNQEcgxul3fH5iUmB461erBCeUFB8vhBSJOtcnA5jNC47jy//nwBgSJuMAR9?=
 =?us-ascii?Q?UiFpV1HF0msj8uoN3cY92fWsi0dwuu4RpULVyhnFrYw6MofGeLXrfNvCC/vn?=
 =?us-ascii?Q?JkrXkwUEDgnvlWE3QvrvQM1zrXHK4OwILno1sLNfeLFeeFReRzEjaUNUj/FG?=
 =?us-ascii?Q?BmgozKyhetd+Adp2O6MvnnIdRhYKTJyQrsN1ZrrwhsqVN+JkvX1eztCYVuNG?=
 =?us-ascii?Q?HboeDAuUEOXWqAkd+rR+ZlUkZ2Nm1aDq0YhQe/kCRhycYc8Pl/ztWAslF4+/?=
 =?us-ascii?Q?+WYJIOrKo2YPvvJtWedQpLSxd9DbhwKLv0J7Pl7WEQumy/XJpEsaIT9UVcgu?=
 =?us-ascii?Q?L1UVGq+gZN22vNaEn+I2lLfANi9ex7v3yrcG8QiME+9rTFMZYhZr838YALTb?=
 =?us-ascii?Q?sRxEOlMY9GEIJVzb8fmXfMavZAMjMMlC7MOVR3WXcAxdtE3DLPQutBhmT0+C?=
 =?us-ascii?Q?9YW2Aji1iDDba3HuRLCcgAkDPpN76rzrgnGW3QSXsCbp2tXZ9yEyPRl+z8pc?=
 =?us-ascii?Q?0HDh9aeVYXYwZ1I/i5/CyLjzvdv5toQDmdi+JAu9IRlPvgdVi3rs2VUdc2pk?=
 =?us-ascii?Q?WXVOAfTnyWn+4FXvwTbyT77+YEfVNUKoadfcOqxzXxlRlo130w/pX6F7kRB/?=
 =?us-ascii?Q?lGNGQN/holwdHOsm7X+B62lsjsO15KlSrhfFnerjc3SwbKEMNGOaAJ73dR5d?=
 =?us-ascii?Q?g+7kV1aVWDUgETDJ5wOA889yTgRKNqj5+LP8L1/ruKLuQW7CSBfW76LhNXat?=
 =?us-ascii?Q?OmVPclIKWfotQ1Ow4w01AlK8313jSrN2tG2joaB2KGj9X7uuhTxXf3XxGD4l?=
 =?us-ascii?Q?uSNJGHIzHe80MhnD7fkBMnijYyWmTfhWuxN236snF2lOj+v032LPvNGSh78P?=
 =?us-ascii?Q?ad7EpmGCfQUWff2h8Kzbgc2SHEG6RGvLf3BW61KK0BlDEMGh6dOJ72EjOTIZ?=
 =?us-ascii?Q?Q7dkHVT0XjAGhO3DkBOsV9pteAS8Sga8wR1jl8pD8dCn67ajVufnVsD4eMDY?=
 =?us-ascii?Q?76bfz+vBA9nkJdXXirIY7noWXlEW7kFZ41LposMBq75KSUEw1MQyLmEHzyt3?=
 =?us-ascii?Q?oDV8NY1x7VHOvBd032l9pj4iO5f4hQmQyTGwBW9lm8Md6eQ2/pi48OG47JZb?=
 =?us-ascii?Q?ynrx99AIazSa6d7KJoeJHg7FU4oX27u75midtbiXyfPFAA4KPQo01wGi6uCY?=
 =?us-ascii?Q?uKIxydavLAEvJ9Wv8zUe8YHi2bJ2paS/pg5OcUx+TVe2UajIfCfcbnxsd75p?=
 =?us-ascii?Q?qvHfrRTObgQ+02zxR7kFgRnQSVHjO+NyPSUaiuw7oUPDLc/IbXMzUy1o0t5f?=
 =?us-ascii?Q?uqewFxMfsrtU7K93Us42jlDfkj8/HXI=3D?=
X-Exchange-RoutingPolicyChecked: ejNypDds7YyOuvY78OOFbE+0leme00tMir4y//gRnXni95ZlrSjYKicQUA+51zOa0AckoKHkJ1XKeQVD+teoy671JXGPSlpTvzAOryQkXaRygMkjmZe7ohuTJuNl0lc9CXpbnr7FwAlDyXLrrwVvf9s+Q4Ej12OjxgWjhPdQthi7gN1bXs+30UeKl1smgwTEW6ayPH1FmPZQ8MmV6fEuPvKh5rMyCr0Acbo1m57QJxRpmm7plxrrnJS4xgFmT6BOwnobYBZLagzqO1hwY2ZdBhoJoEYHLo8uQHQ0VSP1Zlw2j1ykceWKj1MIpbidP+DQm/GZws6CaBEdRhW7+Py/bA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dada63e0-3456-4e6b-4dcd-08df554d32d7
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:36.7278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dIHXDOTsJhYSaPGI4oijA3GVrfBTSvMBFOChPXtGdmSVVlraiACSJSfg/vSx604+4hggCPLwK5PWLH8LO95m5yGArDe1TJ3eHtTpOsVR5hQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX0TjCACWIuw0Q
 SaOJFgCZ0p5iyoeTyYymKt195WjSYEWIEaJJnQ1eHWqELE8WpvSY6TL3sjIMW79SSC12dmDDzry
 STdEXkmWKBinRlhOFKjaVUhyOpFmAEQ=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b18386a cx=c_pps
 a=F+uFsNuNoBNH7XrxSTh6Og==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=VKV5azL3L-aTe6b8SLEA:9
X-Proofpoint-GUID: M0ceq5hgTGrVV2cmDdbEyHNuq3bLD2SB
X-Proofpoint-ORIG-GUID: M0ceq5hgTGrVV2cmDdbEyHNuq3bLD2SB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXx9cAMZGDWg1h
 V8jXGeoKRWfT9F0trX6v6UTRCFLlPf9Vo+SJEaBoZKHJU42sq4xkkt9VLi+bH8RSIZvffhdrbFs
 9NN8LEwsMuFo6kFvIFsVm5Ul+rkGDk+Z2axzqoYzXMRWy1j3MFUuPkXOcipEV7nIh2vsjAnt80t
 S35rAWJHJikUFnoxmdZNncyEu/cXMt1OQh++TjZ+YGKIUWEkO6MnDd13n/iys2RFIac/KJJklzi
 qinTOgZ5nv2ZUo15jfGaec6gC4ym2TFlyhpHFwjP0RvGI+rC0oAn8WC0oqk/0w6CvVt9wQ+9UZG
 TfaCTivAogs0cTh3MCp7JAAIdFs9ryuqXduVvKwB4WVgcwrk6AMw+kdHExnB1YJ1kq2Ek2tYNSb
 aUAo0yO4zbqfTmv8uWclOD8i5WDOL3TML8SLrQrkqGe/7quojmXPsGmDZj4/O0PNBLciXy8EjwB
 TcGUtJReXe5en8VD0HA==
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the same time rename the register constants PCA955X_NR_REGS and
PCA955X_PIN_COUNT_MAX to match.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 include/hw/gpio/pca9552.h |  2 +-
 hw/gpio/pca9552.c         | 95 +++++++++++++++++++--------------------
 2 files changed, 48 insertions(+), 49 deletions(-)

diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
index 5299c13829..618b79b367 100644
--- a/include/hw/gpio/pca9552.h
+++ b/include/hw/gpio/pca9552.h
@@ -10,7 +10,7 @@
 #ifndef HW_GPIO_PCA9552_H
 #define HW_GPIO_PCA9552_H
 
-#define TYPE_PCA955X "pca955x"
+#define TYPE_PCA95XX "pca955x"
 #define TYPE_PCA9552 "pca9552"
 #define TYPE_PCA9535 "pca9535"
 #define TYPE_PCA9555 "pca9555"
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 221091925a..bde9b80ec6 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -28,10 +28,10 @@
 #include "trace.h"
 #include "qom/object.h"
 
-#define PCA955X_NR_REGS 10
-#define PCA955X_PIN_COUNT_MAX 16
+#define PCA95XX_NR_REGS 10
+#define PCA95XX_PIN_COUNT_MAX 16
 
-OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA955X)
+OBJECT_DECLARE_TYPE(PCA95xxState, PCA95xxClass, PCA95XX)
 
 struct PCA95xxState {
     /*< private >*/
@@ -41,9 +41,9 @@ struct PCA95xxState {
     uint8_t len;
     uint8_t pointer;
 
-    uint8_t regs[PCA955X_NR_REGS];
-    qemu_irq gpio_out[PCA955X_PIN_COUNT_MAX];
-    uint8_t ext_state[PCA955X_PIN_COUNT_MAX];
+    uint8_t regs[PCA95XX_NR_REGS];
+    qemu_irq gpio_out[PCA95XX_PIN_COUNT_MAX];
+    uint8_t ext_state[PCA95XX_PIN_COUNT_MAX];
     char *description; /* For debugging purpose only */
 };
 
@@ -88,7 +88,7 @@ static uint16_t pca955x_pins_get_status(PCA95xxState *s)
 static void pca955x_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status, pins_changed;
     int i;
 
@@ -98,7 +98,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
         return;
     }
     if (trace_event_get_state_backends(TRACE_PCA955X_GPIO_STATUS)) {
-        char buf[PCA955X_PIN_COUNT_MAX + 1];
+        char buf[PCA95XX_PIN_COUNT_MAX + 1];
 
         for (i = 0; i < k->pin_count; i++) {
             if (extract32(pins_status, i, 1)) {
@@ -129,7 +129,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
 
 static void pca955x_update_pin_input(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
@@ -199,7 +199,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
 
 static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     if (reg > k->max_reg) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected read to register %d\n",
@@ -224,7 +224,7 @@ static uint8_t pca955x_read(PCA95xxState *s, uint8_t reg)
 
 static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status;
 
     if (reg > k->max_reg) {
@@ -274,7 +274,7 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
  */
 static void pca955x_autoinc(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     if (!k->has_led_support) {
         s->pointer ^= 0x1;
@@ -296,15 +296,15 @@ static void pca955x_autoinc(PCA95xxState *s)
  */
 static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     return s->pointer & (k->has_led_support ? 0xf : 0x7);
 }
 
 static uint8_t pca955x_recv(I2CSlave *i2c)
 {
-    PCA95xxState *s = PCA955X(i2c);
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxState *s = PCA95XX(i2c);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint8_t ret;
 
     ret = pca955x_read(s, pca955x_cmd_reg(s));
@@ -332,7 +332,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
 
 static int pca955x_send(I2CSlave *i2c, uint8_t data)
 {
-    PCA95xxState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA95XX(i2c);
 
     /* First byte sent by is the register address */
     if (s->len == 0) {
@@ -349,7 +349,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
 
 static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 {
-    PCA95xxState *s = PCA955X(i2c);
+    PCA95xxState *s = PCA95XX(i2c);
 
     s->len = 0;
     return 0;
@@ -358,8 +358,8 @@ static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int led, rc, reg;
     uint8_t state;
 
@@ -395,8 +395,8 @@ static inline uint8_t pca955x_ledsel(uint8_t oldval, int led_num, int state)
 static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int led, rc, reg, val;
     uint8_t state;
     g_autofree char *state_str = NULL;
@@ -435,8 +435,8 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int pin, rc;
     uint8_t input_reg, state;
 
@@ -462,8 +462,8 @@ static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
 static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
     int pin, rc;
     uint8_t state, config_reg;
     g_autofree char *state_str = NULL;
@@ -510,8 +510,8 @@ static const VMStateDescription pca9552_vmstate = {
     .fields = (const VMStateField[]) {
         VMSTATE_UINT8(len, PCA95xxState),
         VMSTATE_UINT8(pointer, PCA95xxState),
-        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA955X_NR_REGS),
-        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA955X_PIN_COUNT_MAX),
+        VMSTATE_UINT8_ARRAY(regs, PCA95xxState, PCA95XX_NR_REGS),
+        VMSTATE_UINT8_ARRAY(ext_state, PCA95xxState, PCA95XX_PIN_COUNT_MAX),
         VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
         VMSTATE_END_OF_LIST()
     }
@@ -519,7 +519,7 @@ static const VMStateDescription pca9552_vmstate = {
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
     s->regs[PCA9552_PWM0] = 0x80;
@@ -530,7 +530,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS2] = 0x55;
     s->regs[PCA9552_LS3] = 0x55;
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA955X_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     pca955x_update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -539,7 +539,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
-    PCA95xxState *s = PCA955X(obj);
+    PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
     s->regs[PCA9535_INPUT1] = 0xFF;   /* All inputs high (pull-ups) */
@@ -550,7 +550,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG0] = 0xFF;  /* All pins as inputs */
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA955X_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     pca955x_update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -559,9 +559,9 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
 
 static void pca955x_initfn(Object *obj)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(obj);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
 
-    assert(k->pin_count <= PCA955X_PIN_COUNT_MAX);
+    assert(k->pin_count <= PCA95XX_PIN_COUNT_MAX);
     for (int ix = 0; ix < k->pin_count; ix++) {
         char *name;
 
@@ -592,9 +592,8 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 
 static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 {
-
-    PCA95xxState *s = PCA955X(opaque);
-    PCA95xxClass *k = PCA955X_GET_CLASS(s);
+    PCA95xxState *s = PCA95XX(opaque);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
     pca955x_set_ext_state(s, pin, level);
@@ -602,8 +601,8 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
 
 static void pca955x_realize(DeviceState *dev, Error **errp)
 {
-    PCA95xxClass *k = PCA955X_GET_CLASS(dev);
-    PCA95xxState *s = PCA955X(dev);
+    PCA95xxClass *k = PCA95XX_GET_CLASS(dev);
+    PCA95xxState *s = PCA95XX(dev);
 
     if (!s->description) {
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
@@ -613,7 +612,7 @@ static void pca955x_realize(DeviceState *dev, Error **errp)
     qdev_init_gpio_in(dev, pca955x_gpio_in_handler, k->pin_count);
 }
 
-static const Property pca955x_properties[] = {
+static const Property pca95xx_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
@@ -626,14 +625,14 @@ static void pca955x_class_init(ObjectClass *klass, const void *data)
     k->recv = pca955x_recv;
     k->send = pca955x_send;
     dc->realize = pca955x_realize;
-    device_class_set_props(dc, pca955x_properties);
+    device_class_set_props(dc, pca95xx_properties);
 }
 
 static void pca9552_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA95xxClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
 
     rc->phases.hold = pca9552_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -646,7 +645,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
-    PCA95xxClass *pc = PCA955X_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
 
     rc->phases.hold = pca9535_reset_hold;
     dc->vmsd = &pca9552_vmstate;
@@ -655,9 +654,9 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->has_led_support = false;
 }
 
-static const TypeInfo pca955x_types[] = {
+static const TypeInfo pca95xx_types[] = {
     {
-        .name          = TYPE_PCA955X,
+        .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
         .instance_init = pca955x_initfn,
         .instance_size = sizeof(PCA95xxState),
@@ -667,19 +666,19 @@ static const TypeInfo pca955x_types[] = {
     },
     {
         .name          = TYPE_PCA9552,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca9552_class_init,
     },
     {
         .name          = TYPE_PCA9535,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca95x5_class_init,
     },
     {
         .name          = TYPE_PCA9555,
-        .parent        = TYPE_PCA955X,
+        .parent        = TYPE_PCA95XX,
         .class_init    = pca95x5_class_init,
     }
 };
 
-DEFINE_TYPES(pca955x_types)
+DEFINE_TYPES(pca95xx_types)
-- 
2.43.0


