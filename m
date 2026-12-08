Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57531606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=fNPC8aZ8;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=gGgg/4TT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIX-00027u-Tl; Tue, 08 Dec 2026 10:40:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIT-00020U-CU; Tue, 08 Dec 2026 10:40:05 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIO-0003Ji-Fz; Tue, 08 Dec 2026 10:40:05 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ejog7168056; Tue, 8 Dec 2026 07:39:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=N/csSFcc43dsm
 zlaKUI7G1nbz2TKNrb6AANaLEEZfhE=; b=fNPC8aZ8duMY9lmB+WR+vp4BrmNxr
 NougSZabRoj3caBo0H7YLfB05mBRcv4+QtAM7IskAoDQ+rrP0Z5H0tIQdSJ0BMWF
 hiQm1lAX/5VjubG7y90fAdkbrJRkq4xQb/GpY2DH5Dlh/F0YMEFmDYAB3fVAc5Vy
 2UJOmRnl/N10RAMc8+kYNqj8/6O7r1LweI7armrPyniofpPx23p+8pSB+Obax4R0
 4OYu6wLnrMRBtQiBXR2Ye31+gNsoG0mCoioRC+d+R+wO/gDdhQgXE4sdp7RCLDbl
 Dnu9CGf/Sq+DmfMyToFeYK77m9ZrGQgampvXXsN2wuP0A+Pi8oC7kuCJA==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJikVHzvve6AZx7ms8kjmdxapn8U+FBW9r71X+ZrK/5Amcm1uPF0US5e2CPECKd2RGPSmT8ZOYzN7pbJ0xNpAIsQol6pu8d4qOap2SItZHIXSzkFfe85J1xyVpB9HkgwlRMkY8mc9mp41yhT7tz5ZjqeVuipBpjRY4aRZBkjuB9RWRHdARhZXACfQFaOCSM3Ru7/DeN5w9FHAQRZIZMzdoaoi9cMSWVeHtMGIzSIghjc2e+xTmCRUCFAUE6shnhkwI02C4RdPhb8nizVH83TdlqczgcyLsquioQfPCt+pNcvvkPpRXqhwpLBJvlind5pivvB/0hz6begDW/Zldqwqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/csSFcc43dsmzlaKUI7G1nbz2TKNrb6AANaLEEZfhE=;
 b=UPcN50gKfoX8kobUlvP7+5mx+wjzzDWb53KA1OoZqXZ8GpXGLnlZCRbLRT5w6wYK7nAeUlnFgWztxHAOzAKoaspeGSEmjK0BIvSgiT4CEWDg+Vyb9tS7RZaX5XVRAPZz9bhtFtBiMgb3XdAcHnBm+k4PWzD2Z+x7oeIJH/JYIPTZeocDKUaFk1qDP9afOnQgP4s+94H4nrEqR4eSH2jBN+VAG3H6ZwkLTb3aoAUDz29cbJSPZ706s4Obz6xn3UyCscxBaFpn4cxZCBOhhfD54HDEQeeqOpiD6vMmaTi9uzmCxMiAuZ60oy+SbjzpjUi8YN0/IG4MrbGA26eIBgxQQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/csSFcc43dsmzlaKUI7G1nbz2TKNrb6AANaLEEZfhE=;
 b=gGgg/4TTzC1DvkfOYabw12dTwgxU7swYUe7pzJ8xUr02XBKA/cdDDLklHqpo8v6MrZiLyYaTAqE9KjsWvxzjTKZwTJJsaNy9JSfzclwjXZx5zIo2Xb9oV9kZTlFqLA3z0WoYg66yfSPJ+YxISthADmM9Giy230gnrI4Jnw4YotTc+XTdpiiTiBn5TEEUoHXRcYRPuNpT+GUol/c9c8mnrsF44JVgnLz06wljq9TRVOy5usGiH487bEq9wLtGI2aFDywb6wL1AQm2EjC5sTX2aDc5xht3J+hVS+jQ3pzTplrLA3PWgtt+1kK4Pmn0ZBLzk9M2I3zN6wL9o31O8mQlJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:52 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:52 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
Date: Tue,  8 Dec 2026 15:39:15 +0000
Message-ID: <20261208153936.1773531-1-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: 6089345b-6ab8-4bde-f9ce-08df55417ff5
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Bv9s/4YMOcGkLTh43opoLmICu5Mhkxrea1kaGA5GK0/FGWCiyiP05uI/Np6Wf7BWPO+j4VgOs+Ua8E3mLeOfcq97qiiTvL4xfoCVo8eLgC7DvfeOWic9Q05G0LdHDyOw9rHuA4XIjW62eSH0/KR62C9dgomPwYvpCG25oxVUw1DwACdyWgzM535uny7Lvjbq2pHIE39KPrt7k1+eSvJkxcu8HCkr0l7UENUFwur6zAn4q0BSdRqnRCxrGDC8rHkzPMsxp2EbtWOMd9Gp57V4vLd8ZlrxRq5iQY/K8ExJJnNtY6asF9jLmd8bF20LWxF60oshILRBJ9rkkZ+RdhWy9SkOIMg4Lk7XC+n0bMKPnu5/VefafvhWXe6TmyfcBglZjQmQ0NhBpxx5eG+sbj3SJkFUpDx0AJwywpfeurmdm+WGY1NHmTvZHNfD7oBIJN4Eunr3yv2mlnh3dLIYzlr8GfYpOw0xPe+9eDjWYFi261mwPZIteGLEr2whE7SibD2eAYwP0YPJY0im3CoUroWUQ9igiL1ASbfQKa0v+WQG8jxrILbKVb9D8rXkKt+oD64L02lpjEtF5G000VlR0XRqRPEe980J7bo74VCU67UBJEjBp+zJGNp4doo7CufDW7Ok
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bIYMAAaRjaeC0KV2AlUIseazQY5L0/o6MuiSgcsij10VNx/DKqnuPQDKH9WP?=
 =?us-ascii?Q?6LzUEq8ylLqSQGIwXHm6jmCPtSzbzQyu1AowcrnafCT2ioNdtY6XKjnd82Gv?=
 =?us-ascii?Q?qDG2o9K+b+g/Y67tl5b9+7u+yI6UN8Wjf5J+nadmsNmxUjn0mT80Wd81GsNr?=
 =?us-ascii?Q?TKAUT8vqdY/BxbECH2zWQgEPACX8NLhxMY/6Xs8oFo11FYJEOdc96wsYbSy7?=
 =?us-ascii?Q?HwYDIsOoiLX7XO7Xv0xu/gsaXbNIHg28AMpCJgOMKbRiDCZ+CWYGZ4mdr/GK?=
 =?us-ascii?Q?ZVr0OqhEI5jyWMK50oobPPdVfctPVCuysNKcPR8rHS0vVON3Z6Cnh6TgvXTW?=
 =?us-ascii?Q?dvV1kKT9+ka0o92/J/o4vyZxfUR/cWbE34mO3puwrr3cgD58+K9uJ70bMgAw?=
 =?us-ascii?Q?TrUejNe6pBLftWsasIX32WDPLVWQCgtoswVZnrNuni5I4mRpi0oCqCAhIl5t?=
 =?us-ascii?Q?DISWNjow/RoWWcKmmFbW8QcD3MqSyYK1LpKUPXvK08H6MB+rENbxjr+ZJx6r?=
 =?us-ascii?Q?hSXRHez/uYQQd/H6hleL9t9dzZ3jDd/Osh1UKos6RVMdSbCSnx4KAz918b+W?=
 =?us-ascii?Q?ffIDG6pSRtE4lN1ToPMH5mTKM/QbX+LedkG5KEqXe6o1mBv/5fJedb83BoE1?=
 =?us-ascii?Q?dtYTDACB+Whii77awVZYcJt/C7YzHi2vujyQye4s4JSeeqeXe/9i+Pdca1FG?=
 =?us-ascii?Q?qYSnwTXvkfkbEtF6ylkTtzOaI2+oEQ46EVKQgHokLqSu9FpkiBj/kI8PA1Ct?=
 =?us-ascii?Q?c4YMJStQw27m5BTUTYcBsHqRBUkxpwBIYTsjn3T1jmG4Qt1p5hO+ImK0rFOx?=
 =?us-ascii?Q?0w38MKwOrckGU1eTx4sUD0q2IjIezizgCxtIrjHlmIlocFYK/oypVXsGvgpB?=
 =?us-ascii?Q?ZNJtoY60PwoomfSt89XYj7qc9OE/e84uoXpQTUmkSBfcLA7dpMzfPhO8JoKg?=
 =?us-ascii?Q?n1zWpuURlCAkhlLgEWfv8qOaEhNJyQOJnKbHyWrHhyja+su63/ctCbIxzM/Z?=
 =?us-ascii?Q?OvN9iIAVbsVWItgdF3Jv5eeqXe7ZcP+4x5eZUQ9KyHdUnvSCHbaBvsEohwiP?=
 =?us-ascii?Q?/XtBiXerAv7KZzaYKLQVvwQ445hXW5mZoS0/7RuRphxU2xOtZuESywcB+rh2?=
 =?us-ascii?Q?x23HLh/xQ0ZuAY+vZgxThVHm5LcGRfDRL1mjnRZFMvK6D4qrHAMb2cspNocy?=
 =?us-ascii?Q?TiXUKyEeTaGzKgkmPf+tWyHUPur4JW41frJcRzQKDrJjAbRF1YO2OwYQNyKz?=
 =?us-ascii?Q?hZ/NhDWq09ywwMQ8VesVfaSWS8ArUGNeIBExxGDqUdMCZUvELbWZN0F9qxQE?=
 =?us-ascii?Q?6glBKq/iIDnDU2jnxeTvCv7BZKzfQTsidVhnjGq/sqa4LYObd/dv8CZtx/Ri?=
 =?us-ascii?Q?HSyse9eV0EcsVeXs6ym2eJ9E/fLmrVF6nFl+aTEKaJpmP6cOZhCFBFh4ylco?=
 =?us-ascii?Q?PXpBdpV8r0qn2XVcrfpVYrUuQ9yDk0r/k+enm1EZh3X13bBo/pOW3bjlByYh?=
 =?us-ascii?Q?ZgxNtKVT8WWHwkwXCStv+LVT80FuX3Euu6vz3t6ZkawmrRM8Z1MYwBXBTEWu?=
 =?us-ascii?Q?GU6wCPOEVNxyp9+LbbBUuhp02kvQ5ncAARyIkWY+6nfYa572hsn+YsWn767y?=
 =?us-ascii?Q?J+UL6RBdkJLnO47sSdciRlTTIdmM1YngictSMfW7p3MnnhpeGKPdrugCpYV7?=
 =?us-ascii?Q?OiNLjCEq0Ekgc0WukPE781PXJGT12+fvXFtL2KrVjknOGy9gjxpaSnuduPYY?=
 =?us-ascii?Q?Am5Px/1UEzhxx/ilJKzg5Kdaon6auNs=3D?=
X-Exchange-RoutingPolicyChecked: ko84l9zUXWhwG04t0lErFfzVOkyAfKpFp377aLoKpVZxBo+J+6GlrklRTF7SVLnA3BiCptSYkNESGcbl9PGcS/t7rGgO5+PFmkn2SaTiBsROnR1pGdSXfahzz71x+5tUAW1plLdrSzuUyHfH0tBDHr6+6qy1Wq1MLrI7XAwN0AGYnhR54Dp5K/OEATMit/whtOwxzAaTkzugYkRTfLZNJ7oPdwkiyTrng8KdHBF/stug9fEKsDQRIezEx9G/Z3SETus2A6QkxYp7P6aHZuww4e9JreSBqUMiZ0o+1ZhC2b+NUx8SwyPO9xRdCGKx/719fIoBFRM1tTsvKewTQj2stQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6089345b-6ab8-4bde-f9ce-08df55417ff5
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:52.0594 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: klprbeW8QmLG3jhtW0JAzrezf385xE9WLYfNeVkQWa7KGJrWFjiZW2tnlVCahfAiqTdtqd5F4qp2Pd96+/EM3+INCcmvQ8zjpWJWxYcokv0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXyn86LZ7lKcb4
 /GTl66yupBxzUvvceQpDrfAi0CHRS8NeH6ovwz1mw2/etYRuLllk3z3jqDkUIgKKkOX5RuccZTn
 fv2pjBnmOtffIcSw+c1vhZtqYE3S3fU=
X-Proofpoint-ORIG-GUID: Cz6W5mnIGh-RME6PGGvxlAnqO198umgV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX2xtc13Um+N8k
 okTFLkg6gjtWwTy0rH5JF+5y7C1lBFta8KNzXDdaLrbXGZYre4WP+nqaQVHzk8sBneno4G4HQKQ
 M7tyuBp4Mv9ATCrlhLg9NRgLRO5m5aS80qNg4WgMlZR0NGLCwKHDFWsss56gdlKT7GJW8AumCGS
 RvfpeJI9xg1oKlERnoDNnDFG5KeC8ODDbv8sXA6tJ8osGPqOrfbiKfjVaDl8aA1ksC7+VoGrJkK
 lKuN4bVXyhn72Lyl4ufxwC4NwgTrML9+a/HVO2qbNP8HLNd9nQ4oj6NK1qmMOIxpv1bWurkaI02
 gxHvx27QfoJurhgddCE7cyUeuWZvN0Xe917b2WD3bG1nY98KQvG5W9AUW77FnXST9H+XO4S3VwQ
 Uy4fuXdHfbXfQA5h7/d246YFEv3m+ddFZaAwsL5SjnIUUN8jyZu+Kr5HH4GCK/DocfIoxbGpJ1g
 z9UKeEDmxuBasvROUtg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824ca cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=NEAV23lmAAAA:8
 a=LQzQL7TSO3plNsp6QIIA:9
X-Proofpoint-GUID: Cz6W5mnIGh-RME6PGGvxlAnqO198umgV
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

Here is v5 of the RFC for named CPU models on Arm64/KVM.

Based on Eric Auger's customizable host-model series:
v11: https://lore.kernel.org/qemu-devel/20261203171020.2594683-1-eric.auger@redhat.com/

Previous v4: https://lore.kernel.org/qemu-devel/20260921123249.1708067-1-khushit.shah@nutanix.com/

branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5

Background:
=============================================================
Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
live migration of VMs between hosts that differ in CPU features.

This RFC proposes hierarchical named models for Arm64 under KVM. A named
model is a strict contract of the CPU features exposed to the guest, so
the same model resolves to the same guest-visible ID registers on any
capable host. Models can be customized further by overriding individual
ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=0).

On top of the models, this series adds the QMP introspection support on
Arm that the management layer already depends on for x86:
`query-cpu-definitions` lists the models a host can run and reports
blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
model to its full set of properties, and the new `query-cpu-props-info`
reports the values the host supports for each property. The aim is feature
parity with x86 so existing tooling can consume Arm named models with
little change.

TL;DR examples:
=============================================================
  # Boot a named model
  qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=kvm ...

  # Named model with ID-register field override
  qemu-system-aarch64 -cpu grace-v1,SYSREG_ID_AA64ISAR0_EL1_SHA1=0 ...

  # -cpu host with ID-register field override
  qemu-system-aarch64 -cpu host,SYSREG_ID_AA64ISAR0_EL1_AES=1 ...

  # query-cpu-model-expansion
        "model": {
            "name": "graviton4-v1",
            "props": {
                "SYSREG_ID_AA64ISAR0_EL1_AES": 2,
                "SYSREG_ID_AA64ISAR0_EL1_SHA1": 1,
                "SYSREG_ID_AA64ISAR0_EL1_SHA2": 2,
                "SYSREG_ID_AA64ISAR1_EL1_APA": 3,
                "SYSREG_ID_AA64PFR0_EL1_SVE": 1,
                "sve": true,
                "sve128": true,
                ...
            }
        }

  # query-cpu-definitions: blockers reporting
        {
            "name": "graviton4-v1",
            "typename": "graviton4-v1-arm-cpu",
            "unavailable-features": [
                "SYSREG_ID_AA64ISAR0_EL1_SM3",
                "SYSREG_ID_AA64ISAR0_EL1_SM4"
            ],
            "static": false,
            "deprecated": false
        }

  # new query-cpu-props-info: supported values per property
        {
            "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
            "supported-values": [
                { "min": 2, "max": 2 },
                { "min": 1, "max": 1 },
                { "min": 0, "max": 0 }
            ],
            "type": "number"
        },
        {
            "name": "sve",
            "supported-values": [ true, false ],
            "type": "boolean"
        }

Changes from v4 -> v5:
    - Rebased on top of Eric's v11 (hashtable based SYSREG_ props)
    - Added support for SYSREG_ props to drive vCPU init flags.
    - Incorporated feedback of v10 review.
    - Removed neoverse-v2-v2 model.
    - QMP commands now respects machine options.

TODOs:
    - Documentation and qtests.

Thanks,
Khushit

Khushit Shah (21):
  target/arm: expose SYSREG_ props for REVIDR_EL1 and AIDR_EL1
  target/arm/kvm: enable writable implementation ID registers
  target/arm/kvm: read all ID registers from KVM
  target/arm: expose all ID register fields as properties
  target/arm: let SYSREG_ props drive KVM vCPU init features
  target/arm: skip creating SYSREG_ properties for few ID registers
  target/arm/kvm: handle writeback to DCZID_EL0
  target/arm: introduce named CPU model infrastructure
  target/arm: fix SVE finalize for named CPU models
  target/arm: disable PMU support for named CPU models
  target/arm: add arm-v9.0-a-v1 named CPU model
  target/arm: add neoverse-v2-v1 named CPU model
  target/arm: add graviton4-v1 named CPU model
  target/arm: add grace-v1 named CPU model
  target/arm: fail named CPU models on unknown non-zero feature ID regs
  target/arm/qmp: allow named CPU models on cpu-model-expansion
  target/arm/kvm: compute host-supported values for ID register fields
  target/arm: report 0 as supported for ID fields gated by vCPU init
    flags
  qmp: add query-cpu-props-info command
  target/arm/qmp: implement query-cpu-props-info for KVM
  target/arm/qmp: hook blockers in query-cpu-definitions

 hw/arm/virt.c                                 |   6 +
 qapi/machine.json                             |  86 +++
 .../update-aarch64-cpu-sysreg-properties.py   |   9 +
 stubs/meson.build                             |   1 +
 stubs/qmp-cpu-props-info.c                    |  12 +
 target/arm/arm-qmp-cmds.c                     | 185 +++++-
 target/arm/cpu-idregs.h.inc                   |   2 +
 target/arm/cpu-models-stubs.c                 |  19 +
 target/arm/cpu-models.c                       | 604 ++++++++++++++++++
 target/arm/cpu-models.h                       |  40 ++
 target/arm/cpu-sysregs.h                      |   2 +-
 target/arm/cpu.c                              |  16 +
 target/arm/cpu32-stubs.c                      |  10 +
 target/arm/cpu64.c                            | 258 ++++++--
 target/arm/internals.h                        |   4 +
 target/arm/kvm-stub.c                         |  13 +
 target/arm/kvm.c                              | 242 ++++++-
 target/arm/kvm_arm.h                          |  41 ++
 target/arm/meson.build                        |   2 +
 tests/qtest/qmp-cmd-test.c                    |   1 +
 20 files changed, 1473 insertions(+), 80 deletions(-)
 create mode 100644 stubs/qmp-cpu-props-info.c
 create mode 100644 target/arm/cpu-models-stubs.c
 create mode 100644 target/arm/cpu-models.c
 create mode 100644 target/arm/cpu-models.h

-- 
2.50.1 (Apple Git-155)


