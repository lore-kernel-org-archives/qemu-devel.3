Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680F6606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=gNsx1hP5;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=a6PH1WaW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJ3-0002PP-Qz; Tue, 08 Dec 2026 10:40:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIl-0002Dv-D3; Tue, 08 Dec 2026 10:40:23 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIe-0003Zq-19; Tue, 08 Dec 2026 10:40:19 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv7v540495; Tue, 8 Dec 2026 07:40:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=QbMf2uiotTSqOtQbZLyGErXsFzxgQXCxIrkwvBXYI
 cU=; b=gNsx1hP5wgNF0pUpTq6GgWQWVR8tiAuhnCS44sE6xenYErJztDdjgxPrq
 GpUEwsftEH9pgzAx00ISLK9blgzBfInHy8Ep9y/cFUyt2+Jx9Sbkunnk0JanJ6i5
 +/HzOwwAKwaEe0+ubD4XPbxsJMAglfR9asDq4KzcguO5VzFa4U7UXzh5oxKK4+Iz
 no3qCCAPjhWygJbey/l9U76rzjHtn8L1wIQUEWxPNA+4IpN2ODHXXeVJ4AXyaMm8
 M2WrU7rCPpdtCXe5iEMOGdgOlwqgA58xywzzHHEbmklwByy72W1nec6nft3xLNRu
 OWk/j6sQkyqgowPDX/XvhfBVzCEUQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-3
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thxr3KnZGu8ZD9D1RGOnZ1TUSPDfuqoTx2hOquLgq2tbgeErVZb6h0hbCdgph8Hr40oDk1h24It90KnFD/hYSqTHyjguDxJIl5Un9/pQOOiXKdeQvNFz6sxI7GTCdKyuXB1YJG8E3ci+kE5p1VZkDCljsf9fUQD1Bn286lCw2QF6pHz3KYViMkzyrFzySkk9ADxpP+HMbiapOiXV9qhe58V8cCzlXS3tg5LakULu/JrjLwr2vWgvVsWIQqW1x/ZHT3yAJ8CRx1G1HhPoyf1hNPFBm5Ug+JJHFJiPhlHm3YqEPJDDr6NnMbL3BYHMW4P0GW+aLWuoCDS5jiTibxpx9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QbMf2uiotTSqOtQbZLyGErXsFzxgQXCxIrkwvBXYIcU=;
 b=Jvnd3FOTVJtAeo0jOHSFfk+rLTwfdApTzZoGnwgTzGFI5e7hgu51UQg7JwJpMIIbE/gzlBhZNvUK6dMYVgD1FoFFWRlMEruW5Uo2MpzhfIr0DeTiQ9lflmUCi14bKMNX2iesfCSWp5MxaLZdzpZbeYscGmLHrfLCdF+MpGncOukscBmdclgh9N+cQyWbxoKQDHmANOttoaeEGoA0/l+6ljdVYIvt2cnhWwjKhBSSSa1JH/Sb2S8spwrXu1AEj8dogUcTavko1lbSY/M4DP1tkoihAy5Ra6Y5My/VqIV6Z1AJtRYEOFxr5whDt3cjdxUpivDBtivO3UJwch8sPcMSfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QbMf2uiotTSqOtQbZLyGErXsFzxgQXCxIrkwvBXYIcU=;
 b=a6PH1WaWJOeh98V8eAhxqpzOgdC8ojSvgmXfRMRw62VsFM6PiSCtXUoieXhpFsrLAZVOUkaZ6nWwfEeGhJaYk9P08i4OU/lpqiABWdV0FYfaw8RXOJmg0DjPZ6X5etFqq4lmrlz3sm40kFhGhOoEGAJSVEBSDFPisFpbTIFUSXzL2HBZ+fDQ9geeHms0QES9kR6Z1ifFvnuE+HCMKMWkRUC2Z9x+1fe/e8RcrXrB5FNBaJayoN88RMcKl3MJvruGtNe6rcMmk0dWGwNDcv61ElIHlE+jmg7Vg6O6Lf6Qgw07f4ssUtqAq33FqJ1FeDfjQta79PycxMH9Gbgh7BLDHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:06 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:06 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 16/21] target/arm/qmp: allow named CPU models on
 cpu-model-expansion
Date: Tue,  8 Dec 2026 15:39:31 +0000
Message-ID: <20261208153936.1773531-17-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 60f04e51-d6a0-4f92-b24f-08df554187a0
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: nGbp/4zj+gMKIJnVgh/avtXhk1s0aHaACrZrWK6x1Z7UY+Mp0CizfSq/+D+QEe7pkAiXJqeTvzDfwh7qSt5iX7WFvLe5IDIR4KLdUDa4+q/ci6AnfBKqj65kfULxFEyDU+n1rqrVLgIu3a1vQlXGU9BDroQE/7Hm3DcdCTWTVpXXQydX2j07dFWB2Y2bQ9d0g5clnge5IwsHVGOP5jxq3PtQlIzgN8Wn45o+b9MWYLYZrMbmZf64H1ZUu8nv3x+Q76+fWr4osqNinM/PdYx9L+2TfoTRiHqr7Fa4g9ectNPjrx1+qxAL1lqHslTndEDibseQivoTou8rs5JPLttXYrICf+PdwqEC0/Wp4ELU+zSi+HOrS2Y1mY5iz/LqZlUKDpti+rt38RlN0cAyO34dVTBKPHYiRXw6Jow/ZW5QnLBakyvvE21pw1DaSWz7+WPRh1akVQYUM2guqHWv0n1tei8nO0K9WXc4y+757v+QM6YUHmDAAvOi1dTU+lI4XWr8FarS0CyMBwNpQKoikJYFFgWXDYtUKjmVzI8K9NKTM/iB64uurQ+gizWD4EsR+LhNbTyr2fLAN0MbuNP3AhtOvrsQnGwMn/HAwL54sEEAVT2vzzrHVTNdy1wSOtkeUoTGoU8iDay/NXip4m/W1Zlz9vNdVWcscFewIopQf9ual4o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2EDKz9jbwqo0GHrDSEd30ZNG6Hiog4yTlz5XAT71xkYVC7in/37ww8DfZIaU?=
 =?us-ascii?Q?RkBSSuDBQ1z069VUlfKuh5L8F/QmhhO79UnDTPXr8vhlfzumxo/PFikuuUox?=
 =?us-ascii?Q?R0IaZNRXZkcH1cWVBDlpH8KYDtxWZaCG6sqP4s6SZWFArUR1e7Fv6jRpRHRi?=
 =?us-ascii?Q?d/tusiSI+X5SGun7QxdBQirqLwLo2xoRzjumNz5O7iIxMXvp0mWen/KWf8sH?=
 =?us-ascii?Q?k7N6/K5ya0nAT9tmQZ1S+vXkYfK7r0mz46IwnshizvCt4zzD5/nve8QEDJ9x?=
 =?us-ascii?Q?ImoIYDZxmpwJj3ltY3Tm0FYYhwNMgt0Dyj9d19EqOHYguSX5fyw9s2uI5m/A?=
 =?us-ascii?Q?hluZlC9Xeu0deRAirq0cc751hEwfiKlcmdGXrLbKcxVzIZORJfv5KbS3alcw?=
 =?us-ascii?Q?J/hNTjzlA3RWY46p2XtZUZRg1hlfCO1/4qUFn8srECz0qtItDcIZag97Fff3?=
 =?us-ascii?Q?Cp6/N4u5jesGnjEg8OFlyMbmmZGiwEko2GcD+YVU+kQBOlP362i//C8lEA1c?=
 =?us-ascii?Q?wLEGt9rDh2C+UKBAaPqaiO2F2pTXJrcqG3jVlV+UiBbCCs/wL4LCygxRfcl7?=
 =?us-ascii?Q?oWbSPiudNB0uDyCHP119GQgeAhZF1jtCf+CQ//4UIk7tsh1Gtl3TpZ3bWYF+?=
 =?us-ascii?Q?BIgN911BT1TsNailGusg0xZfxSqIlSSyXCIGSR7w5CM4lcF7blQZfuIUTO65?=
 =?us-ascii?Q?uA2i9NKGIzkM3Eh27H8XXLsd5cnmW6J0S7Gqh7Cn7U/DL9mKrGl9f0jHHfRP?=
 =?us-ascii?Q?ET6xNkcY9+FDF3VJXO/Fy5wn0hpltxOhpxYCsInmiegsKJU//Kc0e8LgYtr6?=
 =?us-ascii?Q?833Bz8gx6+CCetg98apFLnASV9nb2tDu5xAf4cJUad4knNQO9JAS2zCdamsR?=
 =?us-ascii?Q?7EPGKjrOTnFk0bTR+0hyUwy9pYVKN0dYMlHEJlBkGx2FRLG+sInbvcXQQNWr?=
 =?us-ascii?Q?zkObkrL8K15z96EEVntrO9BVcfCyE75tb4ZBwjI+zXhAiYY4qifYdA8+Tsnr?=
 =?us-ascii?Q?n8RE3VWDeRbA1F8P7Wd2OlEwlUjiTkkCbldM1PUDU9d0ajSRc2KZM8GeUW0u?=
 =?us-ascii?Q?GMxw2iDAK2lIJSouWRlM7DIDS5WG7g9PwbUrFWjrtUkySKpnITo41VTihZvi?=
 =?us-ascii?Q?nZvHqJf5Ob0tvZL1S7U0arHfl1vh06jaFQ/ZZ+Ihejehk6TgTIy/MOehL1VQ?=
 =?us-ascii?Q?tS02yqfZalGv9/vD7blaRBvsh6XtACzPjUUgB57lJpA680MnPviAd2TsOwTT?=
 =?us-ascii?Q?ueINH3VW1+FjQBD1QIg6k0wvSdd5luj7V5bZOBxEpkYFF8Jtci/ketMQ6aoy?=
 =?us-ascii?Q?k9YpM1zo3fDkD0tV3D5Z4biI0xKSszApoONYVKE9E7dbSASIj/Uhib9cXAIr?=
 =?us-ascii?Q?ASdFLBiVrswUT2zhCcJBxNaj7caWHyvJCsdmMBTrj7fA0uxk/+1UBWtcv3mF?=
 =?us-ascii?Q?Yjn9k7c6MCbNL6atlWOAdoFlmNMIkG4cqwNL3yv8RFiOQ2C7C4jtf9UdpkA8?=
 =?us-ascii?Q?jkqxlXRiIuu3J2RQfmxg8xT0SVCAgQtcXrOtcLEQveqBLsa6fy/wnzi0IgHU?=
 =?us-ascii?Q?ApVuSykSPIoEv8Mq8ZbNCahSUCZyLh9W/aPZbZzVaF3bDWXjLAj2ahQLsaCu?=
 =?us-ascii?Q?GyYnXCKhNqAqihZiH1q6rZJNhNAxFsZ5M8hm2BnxQDLNEodjdZ6+Ak7/twLy?=
 =?us-ascii?Q?3ULd3vguQJhnxln7fcC0uvlfjoZ03Mc1lHRpO/UkEm842EqE5TQ2vCQm10hc?=
 =?us-ascii?Q?fm7Mqd8KVfcjKNhyRhX/LW21TRt1tf0=3D?=
X-Exchange-RoutingPolicyChecked: Rnjgn1rUloY+HWcZS9lkbfU4/dfkGGlEj6OOxgpVQu1AZddCeztv53VH23XOIdtzwVuA0JeLjhHzO6aLnIu1mWCVylNPmPkqotYjbnqTZpTawcDSr4WxHdE9nC6rf4JUT0EH7EEzpRsYwazZJtln/iYMT7z0Ea6hDdEb3YgSqUke68yusLn1p7UezBlvVUKNG98AYQhX68By996LMD6qId2dFIAiAGG49tP0YsiIEdLymRKqZeMoFS3hF9jQm2tcBLnGBwcXpFPB7QIYa9AOpJTmjc5nF0BMHAHF+lhb/2xvtsJ/QDpU9mybkxW2S0s2XaOH/zo96KoigJxJdm1ing==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60f04e51-d6a0-4f92-b24f-08df554187a0
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:04.8047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lArvQPGSNqt1dwT02kkF9ySR2gfyPaTFYsXuRQYYO7Of2anHECR5mRyRjbr3Tsr8DK7crjmLQODJk00CHlE/1JP1wylHPsTwvgVq0Q9pqas=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX+dosMunGuzJD
 33gK0EEC6i9vFNN70XidZ4g1D6sEFeAwMMbLR2D9pzGVIkHq/sODqdAybHyYMG8WDZNDHj2r/ns
 c6gtNMSXNRmC4iXj9UIWOMFRdS781bI=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824dc cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=r_Fqgtqli0WgsByMkrEA:9
X-Proofpoint-GUID: swYcbx36N7ymgcpZCw4ppmHNLLHSF_KX
X-Proofpoint-ORIG-GUID: swYcbx36N7ymgcpZCw4ppmHNLLHSF_KX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3X3L8SoeUF2Y
 eLmh4lXuEjkLbStVEgjYa01DyL8V1J/2HsF6N2hlZSYYkkOfxB8EInQs2IoX9YUTKM14ZmfYbO5
 jVKxJCdjKyz2VFRet2cF+5Vl7t1RKzo8Ab++GC3ABquPEtg1s69fpog+YJrZxirOcwNV++JGjqo
 97rIbaHyzFsFrnwg3+ForaLoO8S+JL+hmKhSh0++baG+pSBBZ62gHKh8kNA3d6q5kdGrhui7QiT
 bbYBPzp3QwEbTp4hSmq2ei0Z+pTJAT1AyIMrpJOf+utu7iTOeEVEQGYqGrer205IhREWvfqf9uo
 +HTTKHM128Nk29HpW8haFrZYCajwpSN4RNvYeA10uGShmU9Q2X2QKilcSK6Bmaq+O9Ltboli5Lc
 2bysBZ2LI+xPTvAAtVA9V7ItNoqq1YHtlsVWa+XviC3LZFNR854wPiVwPnO/to694tX+rvHuCBl
 TLy7UvwkctfpczOeNGQ==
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow expansion of the new KVM-only named CPU models through the
cpu-model-expansion QMP query.

Reviewed-by: Eric Auger <eric.auger@redhat.com>
Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/arm-qmp-cmds.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index d5b7e9b9f2..9b24bde450 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -35,6 +35,7 @@
 #include "qobject/qnum.h"
 #include "qom/qom-qobject.h"
 #include "cpu.h"
+#include "cpu-models.h"
 
 static GICCapability *gic_cap_new(int version)
 {
@@ -133,6 +134,7 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
     const char *name;
     int fdarray[3];
     int fd = -1;
+    bool named_model = (arm_find_model(model->name) != NULL);
     int i;
 
     if (type != CPU_MODEL_EXPANSION_TYPE_FULL) {
@@ -145,6 +147,11 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
         return NULL;
     }
 
+    if (!kvm_enabled() && named_model) {
+        error_setg(errp, "The CPU type '%s' requires KVM", model->name);
+        return NULL;
+    }
+
     oc = cpu_class_by_name(TYPE_ARM_CPU, model->name);
     if (!oc) {
         error_setg(errp, "The CPU type '%s' is not a recognized ARM CPU type",
@@ -158,6 +165,8 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
         if (!strcmp(model->name, "host") || !strcmp(model->name, "max")) {
             /* These are kvmarm's recommended cpu types */
             supported = true;
+        } else if (named_model) {
+            supported = true;
         } else if (current_machine->cpu_type) {
             const char *cpu_type = current_machine->cpu_type;
             int len = strlen(cpu_type) - strlen(ARM_CPU_TYPE_SUFFIX);
-- 
2.50.1 (Apple Git-155)


