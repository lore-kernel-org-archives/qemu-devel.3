Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C76D606A6B0
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=KEzDyDoZ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=YB/ryAMe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIf-0002BO-F9; Tue, 08 Dec 2026 10:40:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIW-00026r-M9; Tue, 08 Dec 2026 10:40:08 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIT-0003X9-3n; Tue, 08 Dec 2026 10:40:08 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogF168056; Tue, 8 Dec 2026 07:40:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=lXJFbQG7jMxqF8/z9PCsd2S0J81QGxSbsQ1lwNC47
 5E=; b=KEzDyDoZhuBdeKmfY5vkt+U+jr6SXQMF7DE1Yno1WLfl2/magCXD7/MHf
 jpRBBUEqHdH1exCmWWy3kQLWg/FLKDwmtKjGXLO0xXyod1Xwxrr9fNyLbdi26cGd
 OBiGYAnMBfnMuXX7E4beJO9QlacCEiDcBpYlFjLb++nYXlQUG5YtdlqCtblMkBha
 U76J8UBkjwJeDXRbf/eY7rixpMljJtf00vlsCkTAvVhgREUf+VUaJSh5xN2aadKD
 Re4sfqimmfCo8+x0gln8h1rAyu2FgM5TdgWxvJXWamXs+R3cT3Y2GDIw5rFGlVJs
 cyFiCb2tHW7+w7NMdN9j6Ny5fQvMQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-9
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbXjUGnwL82Go6SYno8q18paD+GRoYzGIxJgg6BczPx3ggkyUq4XEs1gNViC7n4IhPFKGFX1kPHGzR0uKTuVc7HwyMItXt2ksReeGML8EMq8b60zEmEuAhwjM0Mpo8vn5rMqmEGrUYYDq10O8OgDrcRW969BtGgEgjy8PAuV2pctnkdJyMJXnAhG0DVD1dIFzu6S969FHcDzTCAxOt3FwEACZiNg5CBQD6igt9uDrO/BJyLOfGWn1HXMBZul84g5s7P6sJ0kPENQdEcYtOeakXDgMR1jIHebwlMA71CGmv3PMDdLa1FwdaDKrJd9KdeMHDHyUn70KwqisaPt2VYRpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lXJFbQG7jMxqF8/z9PCsd2S0J81QGxSbsQ1lwNC475E=;
 b=FoCS0s+Dy0ZWp+S3CtFRz5+0egIUu0C6+xwtY+zgCi291MxKchjaKEigXhi2oatIHuiNeCy7gd+XWmi3TEvmqt0MJGWM2LUXNyRaHx/WKzQG5FqwqBBiSMFfSbwOUWLaMofQQt1ACrSwL0z2pX32R0takscUkHfP8y4gbb/Tvq1aRqdfueZDdzzAq8jpiu58KOis38bxBgiYLIgTIiefGuwMNKbf+qodZz8q7FmmHe2kIiAWhcIZsYio3sisu8bikAyiywVabdNhHyVpg4dbuFu7ChtrxMAB+N3q66aWdyiCPXKAFuKYq2HoToe09QwBxW3OZxZYHq2nnlu9t0eM/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lXJFbQG7jMxqF8/z9PCsd2S0J81QGxSbsQ1lwNC475E=;
 b=YB/ryAMebnyM448x2b70B3rS+4Fsq1ilh1xvAmSPeicbb/61NIruB8SjNBzgiLdurWzv0wdj/bcEg/YlDU1wICqsYvry1Jn4boB4dDg7Lv1M6xAHfLByeZpTTNAyVO8WAX5soSbQpkLdipjPgr9tih2nh2vEPwiBHWaZEatACPfd2m38xtx7hFX/eBXWDl4kaFw74W8SZ6ldlqhsSjLFG7n7rCZVERIg4DDJlxoMIXWG4d4mhYftzCVnrK0v9BrLDqF9WJ2Jr+deaJrVRni/R0B6NUWj1Sp83fPh9gA3jfXsoDQeK5wmI4D+JkxhaRsmkvPeKMnJA91wrXpUM2IDFQ==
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
Subject: [RFC PATCH v5 08/21] target/arm: introduce named CPU model
 infrastructure
Date: Tue,  8 Dec 2026 15:39:23 +0000
Message-ID: <20261208153936.1773531-9-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 271f5a17-d951-4745-98ff-08df554183a8
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261022113327099003|261026135527099003|261026140227099003|261026121527099003|261022105027099003|261026130827099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: NT29rMG80k8kDga1QiPXBWwNfrLQHHDP3lYXwgw9fduFD1pnzyG+H+iznD/CAh2/+np++CvLFk2VTd/VDwrnlsP6H/I08XyUN3DO7nUzFlBVto9oS9nzoCorvKzoEbSrDktOs7BPtyOHZh4tZrAy8DytMqKJG7z6zja19lUgPob3Xaxz4bYGABZOkTULtJXCbzGi77V9/TsBTrpl9cTk8DOrDjIokuI6U0hw6fAfid6oqAcHXqeqWWDDgGTtMcaoT55AEMLkXDxZPKO5Q6HInWP3F/XFf3RvDCT3kxQDKHezDe8Uzr8wU+aXJk2o4dZhX/1sKeGOWu0RxPJNmAJ2dxhzhGpWInTJh0IMDvqLWaqqVvuFqGKgxmosL1KoH3dWXAzGu9DtJm9eRSMgUojuh9Qk+rylc14Grzo9t/pQNqhV2CCVZAAXAu27KsJ6Vpiw2SZIyifjQrphYzUAQbUSpYrjak5JcDK8XmGP/L4TavkGU+OCSX5bA07kiVetAl+sS8aDgrsRWcwIkJYQqfW39tNnnNQ4SgH83nO0Ca4hYIQscvZzmmwWE2SlnfOG7jGOOEypOcjCl+3PRX348vPVLS19t3wFHQ0C31tPQ2iFML+r83RgCHL1q6LELNaGczu4oXC7kp5WDSEn8qeB+z7vys1KCDE/UWsI/+KSwVUcPrU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?m/hm+bmlinp8VBRKI9EzRz1d+JmB98k+plpH39mfullc3Wjx3iNehktAAv1z?=
 =?us-ascii?Q?vVKa5OPIcwhIPM9xXU8MstkgUUzYanecnmpf+wK9OGLkOo3D/OQNitT7fwJc?=
 =?us-ascii?Q?0VXVBqUb/F/kQLZEakppoM39vOllCA9Giqp2/suYdL2JPkr2TREf57YXDS7g?=
 =?us-ascii?Q?EAT5u4E2bKXIXhphvezirNcLKo3VLgxhoaTcxTymBIaB5rDJWAoinEZ6rjqw?=
 =?us-ascii?Q?2NEeCCRyR6ZvzcMyDGUgCIq8e1ZE14t6Ddt7wie9bKhBybi5PHvE3tosUZuw?=
 =?us-ascii?Q?37E6QtN6zdfe3KBCVtYdI4T2Dsx63cT7VeWN913G8d74eBMHOZcq9OL2oXxG?=
 =?us-ascii?Q?3Ptqtpbhs6vhOtROWdFFtw2bB8L4N5jsulCGlevKNRnC5JNEhu6A4pB3XvId?=
 =?us-ascii?Q?jbxw3oYBi2tcObggnX3FVnt3GBCYAtRoM++Xy1uH/jSXmBYltWlmg13VRcuV?=
 =?us-ascii?Q?olmrq5ucxKmF4T/Ft/LNoGsriMPiSlcomcM59ls7YInvvm1PdMK7lTcyilEK?=
 =?us-ascii?Q?yf3vuyJcN3QRfzdHprJiQHosUnN+MZZHjKfefwn0vZqs5wuOO+m7BcHtuOI0?=
 =?us-ascii?Q?YmbGDdmQ9wI6a+wsXeXl6iVQnZE47lz8pbNxxj8MUajjv/jGralS6Yz6Oc6Z?=
 =?us-ascii?Q?cVi+HpofuQLuWLsPw0GyV2Y1jNZFukvB6OKfGsaJkzHKr32mTsxjL14rCH6A?=
 =?us-ascii?Q?OkgCIJr7d2sG92+tn1yX64jaSbRtbCIAEMdzGpE8oplc683inKci9XDbdlRM?=
 =?us-ascii?Q?TCePFefdcTYgqekXaMbZ3Pa4FwpElTLI9Zg0UMRmrBhLu4WTczByk1hH8jml?=
 =?us-ascii?Q?a1O/M7x4HyTo8xJm8Q/FqCIHsqt6Ttur0XJaZ4RLRNSUrTvU6X9aBeKJYz3W?=
 =?us-ascii?Q?nZs1K5B1bp+2yfy0NxIpdu0GxaVjelHx2EVk/oh160O2h3nqjlefEyKgqDtd?=
 =?us-ascii?Q?cSVlQuUYZ5XfdcPPQM0dLcIuYMpgujcAjwiuW4u0+kmZ3QeKSTPp4bIxePP0?=
 =?us-ascii?Q?DAk13VLv0lORZTs/ypXEJpp6JBee6i7gqW+XtOyZ1GDw5CDUq+ITyUnaynFJ?=
 =?us-ascii?Q?JKfFDW7zoaRv2q+d87+Zbdu18QVh1PYbod/OUPfZCZJcVXsvaPiesAfSmYJu?=
 =?us-ascii?Q?4qgYFpIBbaofHrr/30A9z9/cXOFzRYZk8dRzt+yJpc03fSajHQmuwwdAnnJJ?=
 =?us-ascii?Q?xFaS3QpHa95fywzSEnpO/nKdxO5HeB9CnWzVfUInaPW7SQ9J3a2isG3TURZ3?=
 =?us-ascii?Q?UfrUZGRm30PwGBakdxD1zXU1GBcqXOAZ6Qse2GDiVkVuMywfSYRmt43URDvu?=
 =?us-ascii?Q?VXGbzP84snJEqktWsFPKbJRhRhnN93KFCIVQ9higCZxv8k5YExZ+Iy+YQLr3?=
 =?us-ascii?Q?zr4p9WHRXW1QEQqAIYgByqAlwSuq9T53ITT2T+DwMQVXBC9R3NsSN7XT/HAX?=
 =?us-ascii?Q?E4b5Usal7hCNQq+L9IRXB8mtzgnp5I8CNo89Q30Yb+XeCHkYKFT3uIPqLPT5?=
 =?us-ascii?Q?7ilTosUR167Vev78ETOZZgvCakPw1zAMizkzxuUNH7uDmuTVJAN5SFVdiNjZ?=
 =?us-ascii?Q?JNRxAcRtT8yStBf1aVp1eaEAjDI6CXyzCqUO0LJCK6ib2cq0fkU5WubtCRbl?=
 =?us-ascii?Q?FSc/S78g8+nxxq/S6kplcAVTt+dThCMqfyF5rAu9aOgsjmwIVyB5lJcEbuOf?=
 =?us-ascii?Q?NwXJzebmN4DilbXlbli7emkwlynjFxxwXPLGM9PMwyZ0xQqF525zLGOJ9TNG?=
 =?us-ascii?Q?Gu/exXZpr7tRD3yjBfC3BQAN6IU605U=3D?=
X-Exchange-RoutingPolicyChecked: VHmyFFw0pnVHbUqjG6O6kVhiF78GXnPMp/htObsjEfR6w8LTbC3C5NxH5lnTVmyQLbLQW7RrVlF69CSWE7iHfJP5bkUBKvIXZhHOudrNdB3SqO2uu/VJH334824zMNyP44ml9i3cmlbJ4LAEZPp5VIKiAxF7gN08HJSOGTJGyMEpnFdS1xO0+XcEM6+gbR1FQaOFOCGItj7xLs47ea3YFHpCXSx4MkjhGfHMRTaK62zbFgHNOPb/1BXf9ihM34m/Btx1hGZlDy7nGtF4nZuYne4EwO/EmdRzoha4Z8kX7uv/LVHKGZymTfl5HAtNoLjdoFNnfZdwC2VmPZUYMg9Xlw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 271f5a17-d951-4745-98ff-08df554183a8
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:58.1268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9mAHqMjPL+c04aeb0A4DHJ395BLL9poQ/IkcfpEjun83glPymWyN2SK6+PYzrZ5k6sfI/s5H19JdxfTD9y33LdELDgwI4cZ/vbhPEQybiXo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXx7urDjxQMIyA
 2E2m1FkSwGJ1jPXfgFkDlm0UhnzVC0Qs9mYQsXOcgSMCneEoNCtMibaAoNZhROHoSMlYAC1z0wQ
 36amUoOizsCm362VExV8AVrPQV1kvFA=
X-Proofpoint-ORIG-GUID: GGdTGl_jrFkg2rDmi7WJ5pilCJVXrTwu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX8bb/aP16TrtO
 SqCiV33dHKOzxpOn7HNij1zcIyYNXqOFQs4GtRft3uvAaxKFs82MJaGk7XZHdnKJrZi0IE8vkVe
 CA4DkQFLdegKDEJwO3qxVVnCyoYKgyIKUMjf2Rb82VgssCmcAXEtmb2nVSISy4pVc4e5ZUjwz48
 KFcTgeyUg49dLJAj/CX9MYjI7XP+XUAwJd79IBBK9+loj2n+fC2qydeyz9EqtrECm5jYGmRF8sO
 Wxa9fe3CKe0aNBj37AvHPmGpydEnIOfMAaBTogzjntsRwnsVYYW1+iEUQ20EtHgpayqDt70kBS2
 6whpDUn3Q43A/VO1AkpQbxmz3DYzz89X2ZIOQskdMbJFjeBxz3zNYqfpbIrrUBTqy6UZffkLcR6
 dbcKV2tF7jNwVb0UhhPeyXNZ75+EhNjgeKGtL31zceMyeO3rHhiMya3D8qo9CBMNHMozuy6N24R
 icyR4anDgv7peONkmvg==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824d1 cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=l0Nx8es9me52gTteSJgA:9
X-Proofpoint-GUID: GGdTGl_jrFkg2rDmi7WJ5pilCJVXrTwu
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

Add scaffolding for named CPU models on Arm64 on top of the property
layer. A model is a list of (property, value) overrides plus an
optional parent; a child inherits its parent's property values and may
override them.

Properties can either be of uint64_t type or bool type. bool properties
are required to set SVE Vector lengths for the models.

Instance init steps:
    - host feature discovery.
    - install SYSREG_ props
    - reset ID regs to consistent, mostly zeroed out view.
    - install sveNNNN properties
    - walk the parent chain root-first and apply each level's
      properties.

This assumes that each property is idempotent.

named CPU models and legacy properties:

`pauth` and `sve` is intentionally not installed because the model's ID
register view is authoritative and can be configured through SYSREG_
properties. sveNNNN (vector lengths) are installed for named CPU models
as there is not SYSREG_ alternative, same with aarch64 property.

The machine properties (mte, virtualization) are still installed, but
user must proved consistent SYSREG_ prop overrides when using those.

For example,
    -machine virtualization=on -cpu named-model,SYSREG_.._NV=1, (and
    other KVM's limit_nv_id_reg() overrides)

No models are defined yet.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
----------------
Changes from v4 -> v5:
- Accommodated Eric's reviews.
    - added kvm_arm_set_cpreg_mig_tolerances();
- Now, works on top of hashtable based SYSREG_ props.
- properly set error in host_cpu_probe_err to report named CPU models
  init errors.
---
 target/arm/cpu-models.c | 226 ++++++++++++++++++++++++++++++++++++++++
 target/arm/cpu-models.h |  36 +++++++
 target/arm/cpu64.c      |   4 +-
 target/arm/internals.h  |   2 +
 target/arm/meson.build  |   1 +
 5 files changed, 267 insertions(+), 2 deletions(-)
 create mode 100644 target/arm/cpu-models.c
 create mode 100644 target/arm/cpu-models.h

diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
new file mode 100644
index 0000000000..243efd079f
--- /dev/null
+++ b/target/arm/cpu-models.c
@@ -0,0 +1,226 @@
+/*
+ * ARM named CPU models.
+ *
+ * Each model is defined as an array of MODEL_PROP macros, listing only
+ * the properties that DIFFER from the parent model.
+ *
+ * Initialization starts with a zeroed idregs[] array.
+ *
+ * During initialization, the parent chain is walked root-first and every
+ * level's properties are applied via QOM, so the leaf's values naturally
+ * override its ancestors.
+ *
+ * Assumptions:
+ *     - All named CPU model properties are idempotent.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/error-report.h"
+#include "system/kvm.h"
+#include "cpu.h"
+#include "internals.h"
+#include "kvm_arm.h"
+#include "cpu-idregs.h"
+#include "cpu-models.h"
+
+#define MODEL_PROP_FIELD_STR  str
+#define MODEL_PROP_FIELD_BOOL b
+#define MODEL_PROP_FIELD_NUM  num
+
+#define MODEL_PROP(_name, _type, _value) \
+    { .name = (_name), .type = ARM_MODEL_PROP_##_type, \
+      .u.MODEL_PROP_FIELD_##_type = (_value) }
+
+#define MODEL_PROP_END  { .name = NULL }
+
+/* Maximum inheritance depth for named CPU models. */
+#define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
+
+static const ArmNamedCpuModel arm_cpu_models[] = {
+    {NULL, NULL, NULL}
+};
+
+const ArmNamedCpuModel *arm_find_model(const char *name)
+{
+    for (size_t i = 0; i < ARRAY_SIZE(arm_cpu_models); i++) {
+        if (!arm_cpu_models[i].name) {
+            break;
+        }
+
+        if (g_str_equal(arm_cpu_models[i].name, name)) {
+            return &arm_cpu_models[i];
+        }
+    }
+    return NULL;
+}
+
+void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
+                           Error **errp)
+{
+    const ArmModelPropValue *pv;
+    ERRP_GUARD();
+
+    for (pv = props; pv->name; pv++) {
+        switch (pv->type) {
+        case ARM_MODEL_PROP_BOOL:
+            object_property_set_bool(obj, pv->name, pv->u.b, errp);
+            break;
+        case ARM_MODEL_PROP_NUM:
+            object_property_set_uint(obj, pv->name, pv->u.num, errp);
+            break;
+        default:
+            g_assert_not_reached();
+        }
+
+        if (*errp) {
+            error_prepend(errp, "property '%s': ", pv->name);
+            return;
+        }
+    }
+}
+
+void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
+                             Error **errp)
+{
+    const ArmNamedCpuModel *cur, *parent;
+    /*
+     * Parent chain collected leaf-first:
+     *   chain[0]         = the child model being realized
+     *   chain[1..]       = parents it derives from (increasing ancestry)
+     *   chain[depth - 1] = root ancestor
+     *
+     * Properties are applied root-first below so leaf values override
+     * ancestors.
+     */
+    const ArmNamedCpuModel *chain[ARM_NAMED_CPU_MODEL_MAX_DEPTH];
+    size_t depth = 0;
+
+    for (cur = model; cur; ) {
+        if (depth >= ARRAY_SIZE(chain)) {
+            error_setg(errp, "model '%s': parent chain too deep", model->name);
+            return;
+        }
+        chain[depth++] = cur;
+
+        if (!cur->parent) {
+            break;
+        }
+        parent = arm_find_model(cur->parent);
+        g_assert(parent);
+        cur = parent;
+    }
+
+    while (depth--) {
+        arm_apply_model_props(obj, chain[depth]->props, errp);
+        if (*errp) {
+            return;
+        }
+    }
+}
+
+static void reset_idregs_props(ARMCPU *cpu)
+{
+    Object *obj = OBJECT(cpu);
+    ObjectProperty *prop;
+    ObjectPropertyIterator iter;
+
+    object_property_iter_init(&iter, obj);
+    while ((prop = object_property_iter_next(&iter))) {
+        const char *name = prop->name;
+        ARM64SysRegField *field = prop->opaque;
+        uint64_t reset_value = 0;
+
+        if (!g_str_has_prefix(name, "SYSREG_")) {
+            continue;
+        }
+
+        g_assert(field);
+
+        if (field->arch_value_ranges) {
+            /*
+             * Pick any architecturally valid value; the named CPU model
+             * will override every non-zero default.
+             */
+            reset_value = field->arch_value_ranges[0].lo;
+        }
+        object_property_set_uint(obj, name, reset_value, &error_abort);
+    }
+}
+
+
+static void arm_named_cpu_initfn(Object *obj)
+{
+    ARMCPU *cpu = ARM_CPU(obj);
+    Error *err = NULL;
+    ARMCPUClass *acc = ARM_CPU_GET_CLASS(obj);
+    const ArmNamedCpuModel *model = arm_find_model(acc->info->name);
+
+    if (!model) {
+        error_setg(&err, "'%s' CPU model entry not found",
+                   acc->info->name);
+        goto out;
+    }
+
+    if (!kvm_enabled()) {
+        error_setg(&err, "'%s' CPU model requires KVM (-accel kvm)",
+                   acc->info->name);
+        goto out;
+    }
+
+    kvm_arm_set_cpu_features_from_host(cpu);
+    if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
+        error_setg(&err, "'%s' CPU model requires AArch64 host",
+                   acc->info->name);
+        goto out;
+    }
+
+    kvm_arm_set_cpreg_mig_tolerances(cpu);
+
+    /* 1.a Add all ID reg properties */
+    aarch64_add_idreg_properties(obj);
+
+    /* 1.b Reset ID regs */
+    reset_idregs_props(cpu);
+
+    /* 2. Add sveNNNN properties */
+    aarch64_add_sve_properties(obj);
+    object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
+
+    /* 3. Realize the model chain. */
+    arm_realize_model_chain(obj, model, &err);
+
+out:
+    if (err) {
+        /* properly report error at realize time. */
+        error_propagate(&cpu->host_cpu_probe_err, err);
+    }
+
+    return;
+
+}
+
+void arm_register_named_cpu_models(void)
+{
+    static ARMCPUInfo *arm_named_cpu_infos;
+    size_t i, n = ARRAY_SIZE(arm_cpu_models);
+
+    if (!n) {
+        return;
+    }
+
+    arm_named_cpu_infos = g_new0(ARMCPUInfo, n);
+    for (i = 0; i < n; i++) {
+        if (!arm_cpu_models[i].name) {
+            break;
+        }
+
+        arm_named_cpu_infos[i].name = arm_cpu_models[i].name;
+        arm_named_cpu_infos[i].initfn = arm_named_cpu_initfn;
+        arm_cpu_register(&arm_named_cpu_infos[i]);
+    }
+}
+
+type_init(arm_register_named_cpu_models)
diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
new file mode 100644
index 0000000000..144778744e
--- /dev/null
+++ b/target/arm/cpu-models.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef ARM_CPU_MODELS_H
+#define ARM_CPU_MODELS_H
+
+#include "qapi/error.h"
+#include "qom/object.h"
+
+typedef enum ArmModelPropType {
+    ARM_MODEL_PROP_BOOL,
+    ARM_MODEL_PROP_NUM,
+} ArmModelPropType;
+
+typedef struct ArmModelPropValue {
+    const char *name;
+    ArmModelPropType type;
+    union {
+        bool b;
+        uint64_t num;
+    } u;
+} ArmModelPropValue;
+
+typedef struct ArmNamedCpuModel {
+    const char *name;
+    const char *parent;
+    const ArmModelPropValue *props;
+} ArmNamedCpuModel;
+
+void arm_register_named_cpu_models(void);
+
+const ArmNamedCpuModel *arm_find_model(const char *name);
+void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
+                           Error **errp);
+void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
+                             Error **errp);
+
+#endif /* ARM_CPU_MODELS_H */
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index b473b0fe9e..ee29d94dba 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -771,7 +771,7 @@ static void aarch64_a53_initfn(Object *obj)
 }
 
 #if defined(CONFIG_KVM)
-static void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
+void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
 {
     /*
      * Registers that may be in the incoming stream and not exposed
@@ -1201,7 +1201,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
  *
  * @cpu: cpu the properties are attached to
  */
-static void aarch64_add_idreg_properties(Object *obj)
+void aarch64_add_idreg_properties(Object *obj)
 {
     for (int i = 0; i < NUM_ID_IDX; i++) {
         ARM64SysReg *sysregdesc = &arm64_id_regs[i];
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 6551e5b6d7..6bc2e5c35b 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
 int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
 int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
 int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
+void aarch64_add_idreg_properties(Object *obj);
 void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
@@ -1822,6 +1823,7 @@ void aarch64_add_pauth_properties(Object *obj);
 void aarch64_add_sve_properties(Object *obj);
 void aarch64_add_sme_properties(Object *obj);
 void aarch64_aa32_a57_init(ARMCPU *cpu, bool aa64_enabled);
+void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu);
 void aarch64_host_initfn(Object *obj);
 
 /* Return true if the gdbstub is presenting an AArch64 CPU */
diff --git a/target/arm/meson.build b/target/arm/meson.build
index 384d90c530..dd28146c52 100644
--- a/target/arm/meson.build
+++ b/target/arm/meson.build
@@ -32,6 +32,7 @@ arm_common_system_ss.add(files(
   'arm-qmp-cmds.c',
   'cpu-idregs.c',
 ))
+arm_system_ss.add(when: 'TARGET_AARCH64', if_true: files('cpu-models.c'))
 arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
 arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
 
-- 
2.50.1 (Apple Git-155)


