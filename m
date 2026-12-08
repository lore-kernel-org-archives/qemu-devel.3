Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5348B606A68E
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=XVilvov7;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=bO6D7oWq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJB-0002cF-Dj; Tue, 08 Dec 2026 10:40:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxJ0-0002N5-65; Tue, 08 Dec 2026 10:40:40 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIo-0003Xd-Pm; Tue, 08 Dec 2026 10:40:32 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogH168056; Tue, 8 Dec 2026 07:40:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=smIHLmHpmoE+hab3sIToLaEP8gTfoCI3hvYvF33uF
 Aw=; b=XVilvov7n0Di2fizF8nIpXUqhssQ0rfUEF8d/EsIrHXBU7gaLMBEqmwqT
 o707c64FqSyuz5IxpTbYpIttpcJjQEOr1cO7jFYBLUjs+2vpjp2K97Rr067NVI7T
 gfJiaFivymp2Rryt7VkwGaheI6zdlht2QLKHPX9xK8VUICRKyLtwv9Ej/aTDV27H
 xeQhP4AwsNjA3IVcKQ39CcJM0p4ksm99+kYhSmVY0/Q2cbNiYTDPRTCtFgZBEXLt
 EEzTj2ti+6B8axmIQYirNsJQOicBql9kLua0H/5Exf6q6NWvUn+id96u8Bb4Romo
 hxEEPQONojvxJSE1qR9UBwa5pkd+w==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-11
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HFjR5LlkC/gTHYCDrLgUNWamv7D/oCZB3o4kBwSilQNfx3ggmimttFQTajkc28ZYvQo0HdeVQFh2HyHBQgfx6Vgam8MX5GdfP2N3fIIXyW4VmwL6AXjrFTXPnw6o0r45VK38aVRtKwwwqSBqGAbaATfFOPm4Uasij27tRZFPSkHutYLjoG1WSP4QSgRwzVJ9g2D9zZAd/rKD7WYGQBkSmRebLqwT+dSp002rTJpuSLitSdW8BhIQAq+0SEzCVUKJXIFCFrnDCB9RkyjIhvIrI/UL03PVzPRS6ysL/PDRxIAtXUhEnM2cjWKBIcoF6yz6kQyejtlaGZSP4gYIy5hCOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=smIHLmHpmoE+hab3sIToLaEP8gTfoCI3hvYvF33uFAw=;
 b=bvTyuFOmSiMtkctrv3w63ZFXvShKdJKvjKyiOqwk2/MacfaSErO+a7CeIa+p2s6Wj7KtTNQeKMOGd4GptCg2mWf+z4nLxlEQMgEtXVrmbdFkQlwkeo103rCjehKC3tMsBVEN8/5sdSpSFBFQVi40AFIh7pHUWi+/QEehhbX+6fXdC1wNU0w67Sfx8m52VzVJO4UHcwohht3xy/nx4NUrAAghB3p9XE3lJysYGHy1kMLIWEVx5o2TtXLU7bGnG8jH7S+/NIqD8qvOjulcVQdiltOaXIqpMJ83zrrGsNK6lOO9rSyT38S0DfXM8m9TDWqLBH++dLQVIIeVAxQi6xfYFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=smIHLmHpmoE+hab3sIToLaEP8gTfoCI3hvYvF33uFAw=;
 b=bO6D7oWqrq5vXI7jCmU38kBsmmxkU+odQmF3Y/SCWpNSELcYxwMRvuyIiQ62NsgF1bxe5IZc5NHgAWtQPDkTiIas7H6ueblW4udRb8pM36lXeUYSjAel4zFY42J8oS4VXoEvFNSVerG4RKdgSsprfkVWOjXK2km7DleB2e2jkfIoriEM00ae3NxU6YDfR3SGMNNap0VrvJWvLgpyOjgdIIda3tYm1RpZvLc6ogYd3yiPxW3Z86srmqmPwQPiNbdVcOkibnv70j0rD7WELghrlcWnyGvQBbIO/CI0kfNC/fK2uEht0t2NDH3BccTDoJXB5yIGp5/7F6oI0fypldP0KA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:59 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:59 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 10/21] target/arm: disable PMU support for named CPU
 models
Date: Tue,  8 Dec 2026 15:39:25 +0000
Message-ID: <20261208153936.1773531-11-khushit.shah@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: 4afd55ae-1cb8-4d6b-e40d-08df55418490
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: k4e6ONDa8PbpPuiH1P7klP0Q8mTpLTWoKPcQFb4b/LBv7foIX/WdYmis1qRs7stBgLbOz77/zmO5OkD2UHKKv9KgO5bBlEzaurYa43Si1AndRMVFOUbogRbRQJum4Nvw1iwDE1jug8OJacPEHPCOdAA5KN1H8cgFBCRs11wFsRljR4Pok3cVy0CM0V6FlW1nTGyQlTYRwaW8F8einNcKY8ReiRCnwS1aZYw7/s1tzwiIp1qbxn6XEeTe0LgiEIRauK/SM7OI+bvrP+9bjBaWCxomeTb3O43EZuVc8KmCatQktfBgJezMVnjManeIlAUXlKFDTHTEUOLt8sQLAg/B2fiLgtIxZDMcth1VQ5j1+GGLr6JlyYqu4DXEu+yOcqABB0RoJ99SICwVv4bkgTnNCzr/a78T7QE4l/gyNEOjWxBzuDp/7uCQcpYRJiM02W7EKej3obhxBWMDm/IzqGGvK3ZpKaPgh0s+RYOIdgbxCtAPZXNGGQOsyZBPHndLaQPiTcA51TdTsFiFutTLBfMz5ZfpoPLOnDk1AYqhCS0vop5gxL4lOx1YohrAhabRsrgkDi272dm9MxLd7C5o/UlHXkDRL5hj+9Xwc4R8M2q24R1u3QkeZWXY0o+2eTAV3xUXQKDVj7njZo37SZFrQC6E+2LmgOkGKzi6MuO3/qeRPX4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q/bjaZolHKFcdYan6WBHvvc2V72h4WLxXigK3vdMJ5SSf89iuQRZddGQHflU?=
 =?us-ascii?Q?UDLDlWBYXbhsWy/g1pJzhwgaW0t3nQXrsOGniHihZeI7FUPojcLz6m9x1c5B?=
 =?us-ascii?Q?PGAAej8+9IRfLdny4UvIgCroNCCaWtNxZN+rRx8i0K3i9hOM3gt0BjorKE0w?=
 =?us-ascii?Q?S5COu/DezR5smASgBbyy58C0ssy+LtW7BE0tm8UuFgSli5iKEvDSkn8XEDr4?=
 =?us-ascii?Q?rtxtpTzhB2pWSX3dYEcaaGgAC/0y1FIZcofP82dfswM+Nh4+okKb4eEP4deN?=
 =?us-ascii?Q?8//vG82sgClxvZEbEC/a46y2XlZChBrVR8/fv+nEb21a4EywaFXmjbG4i0dT?=
 =?us-ascii?Q?WLC/ZqDzvbMtY5sYL+vE6NFZ23sqg5yG5zT/1zHUsqbAVozzPYk28gbe27PF?=
 =?us-ascii?Q?Ga98JoNEkCkYUhmAMViQ4QCnnoTD+2G4NQVyN0eUnFkbLirF38rJmlB8zN/u?=
 =?us-ascii?Q?DeO2YwY7nWRgv8QkNvN8BIGsY5Vv63yx+rbe+wNHAJlNd7mAsXlrg7cX5Yv2?=
 =?us-ascii?Q?/y4Cf+82TqHnFQr769P7HYbWcn56ADozXbZr4jL6js6T2QWWJEr4K1+XjSHq?=
 =?us-ascii?Q?bjtm0OtQ90xUCp1s8zEmmkMX0S87EOJMLA7EdHR1xqx3V5c0KcQp6BeuGJ+9?=
 =?us-ascii?Q?o1NA0ti979xTIxgJRyVDNkqY8DoOBkeRtC9g6h8K9iuO4PgQULb9IUlpR/Yw?=
 =?us-ascii?Q?gBhZq459YQuyc0B9+NpjWWuBZNoR93c7RqDm8Kwmaqzj3+pVSBIcHTrfV170?=
 =?us-ascii?Q?nZFTtO4Ojnj/f4cDMqp95UKT61/RjGkUl1VzVL9AfsT1JVNOjLXQmjlT4jCb?=
 =?us-ascii?Q?U6oUsXZfQQxZtLSeO8DUezak+PJOeX0n358MsSNLReb/ts7cfBkcZC0SnHMf?=
 =?us-ascii?Q?WynXOO5EkdfLErhJNRr0DutHh/d8eN3gtKxylkxMF2ol6z51ziu6G93ZclU4?=
 =?us-ascii?Q?Z8C7nyfkWkA7Ma1Y8cO1fhEKFyPzOz3ThZt7x2Ml+/Aj1ZcQTqOTiO5TXyoC?=
 =?us-ascii?Q?F38qX8qTE6eAMhef5nCDONX6G3tMyJz+epfz2YCcUHQqDibDsk+DiF0kWdhL?=
 =?us-ascii?Q?Q6Q0ch8sC1XiBDR9gpST/+KvmNY4T2owmCvZAYvReqXoI5hugiOo7KpytFJo?=
 =?us-ascii?Q?DQXPAuTJ28tmsTuat+2qwTAebpUjRFAq8P1HXtXayuBKvGO0U0e3ps7gT4HI?=
 =?us-ascii?Q?Q78ZY5RRk7638x1WE6uko/6ZVeF/c7ZrfnRZpotONoXmM/SEnEr/4F3bR0J9?=
 =?us-ascii?Q?lrH+f2eKcXyB+Cfp50jGlLzfGpRjgK+OYsvoERhkZG/IY9W6qyzaONV5xyUg?=
 =?us-ascii?Q?8NQ8XVRMPBaNZomw1ZOzqDrSLHICa/wJ9n17rsLsMN1FlJxXq5ryksPidOrK?=
 =?us-ascii?Q?4zRhubLcZQTMUGrXICo53a4Mis8vY0ukWHTl5YKkGYgxRbgmRdfnL6EVMPQf?=
 =?us-ascii?Q?Ge+LzY3b3xQPYtDLD9wNxfErqUi9KUHIJxhvsirNiw/sjLH7AYtQUsjXtfS9?=
 =?us-ascii?Q?RU20E2UOcTAdDgmQzkrItIDTj+DhDcTZeGzWgQ40N4kdAcrKxKg8yWCzx4PH?=
 =?us-ascii?Q?eUpGWF8RvJX2kZUscTJVDUl0DPYJGg3BhKRO8BgrnlNRzT1K98i/GW7SVhSj?=
 =?us-ascii?Q?0KTKiWrolh6URoCDIydhhdWfu1tMjO+BjZIAC6/v8aCGmthA7rZjGQV9CHr6?=
 =?us-ascii?Q?JI2pwwRMhgdxu4Wn7LpdKblNM6ijuj17EIIgWYm2SKegDmWmqKSfuS6Y5Cmp?=
 =?us-ascii?Q?1O/vhWnTS+cMqXo0IKchVZJPz49tUzI=3D?=
X-Exchange-RoutingPolicyChecked: Ua5U3Reo/nHZUiMOucqvGOoWBrSsBdg42COpDPa+38VhPj7FB5dqYn2+tCsTXKW7si1Za9N1SbFqfr1XJERlCuLM+139eta5YZ28csH/9sG+8hKOQmrRmiP8G4ZEgfzImaCi8nB82N7t3hJUm+367Z7BlQkx3ZbOySe3JRLCeZutZPtGAwrrtnQ670O7oX58bO2Hq9Es3wn3oHUG+lM3fq65tAW4VyVXhhVUjDHMbqd7AUMf7+n5pe0QtUaNX2TiNHA04dhBtagVdPb4TyQAkoPm4VPElMb3i7+iPkD7qqr4q6PJNVbA8BMgIQ7y8SbheMaN1WnBP4yQFNITxiVzUg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4afd55ae-1cb8-4d6b-e40d-08df55418490
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:59.7113 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbpTUS2q2lEjv7zXC+UWbfIwSGh1uwSK+1qIBpFsVja7In/73MnQQ6d24ffkfm3zVwPIHhcIRxOGpZMibdzuYftf81JcDEluVSIGqrsqrtI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3ZyBoSAknU3b
 cGynV+bY9NrNThBJu0xZqE3seqETPnPzUvh6tgd8dlR6pFMltCcwotRQdlQNWc1ScPNOHO0T/5F
 5ikuwJ/AMQIT1QSQPEDJiKLahTLwHsY=
X-Proofpoint-ORIG-GUID: gnM2BArqUmtsTeJRfxCwBAXSbTmqyJil
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX2KfmvRjAWQKV
 K5t4QPY75o8cXFj2D4vlTiyCjj6CU/Sx7EKJfm2aQjPG3oxIWcM5/oNzrgN6ty52hG7MdXqBbn5
 hFOMiXOJakyYbfqKKblS+Gad7Z1kXV2TXgUT/FE3haPBsvvhisT/9yDj9TyakrCy56F5Zj504eD
 wmyVr+ZhR9jxkbAFmsin3GYR7Wi3Q4oYd4LZPiEz0WPiDqQR20PYIwbUAUO3McNzv1HNOxZLfQQ
 X0r+oDRPcAfQhgUGZtI9pRz4y+3NQFOE5OwizMs+KhRJ+q/8hldCEB/fVA6HadI2wNueiukQRVR
 QmasqCSKP3oES3rtAr4eK9J89BmBv0RSvXavbMNpZyraPUbWpiPKL9iDwm+kNdS18gUKQ0A+zbK
 bqkIaHo/eZbyyvRa4SPJ9MJ1wWn4Jwy8xLBZxhbpr306bjYP++GPJbEq0zhtXEU5YSKxCfgPZqg
 wT8fXJlkIMsPMsUT2Lg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824d2 cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=KI42EjfWzaySJnw_MsIA:9
X-Proofpoint-GUID: gnM2BArqUmtsTeJRfxCwBAXSbTmqyJil
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

Under KVM, the guest PMU is backed by the host PMU (event set, PMCR.N,
and PMCEID), which may not be portable across heterogeneous hosts.

Disable PMU support for named CPU models by clearing ARM_FEATURE_PMU in
the named-model init path so arm_cpu_post_init() does not create the
"pmu" property.

Note that users can still enabled PMU by setting
SYSREG_ID_AA64DFR0_EL1_PMUVer to a non-zero value with a named CPU
model.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/cpu-models.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 243efd079f..fcc7a06c36 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -185,10 +185,14 @@ static void arm_named_cpu_initfn(Object *obj)
     /* 1.b Reset ID regs */
     reset_idregs_props(cpu);
 
-    /* 2. Add sveNNNN properties */
+    /* 2. Add sveNNNN and SYSREG_ properties */
     aarch64_add_sve_properties(obj);
     object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
 
+    /* Disable PMU for named CPU models. */
+    unset_feature(&cpu->env, ARM_FEATURE_PMU);
+    cpu->has_pmu = false;
+
     /* 3. Realize the model chain. */
     arm_realize_model_chain(obj, model, &err);
 
-- 
2.50.1 (Apple Git-155)


