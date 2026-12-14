Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A128A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cKloKJcK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd1vr-00086a-0g; Mon, 14 Dec 2026 04:01:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xd1vm-00086K-Ty
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:01:14 -0500
Received: from mgamail.intel.com ([192.198.163.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xd1vk-0007Ro-Rw
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:01:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797238873; x=1828774873;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lpryXYnYk50rYZoPsgCa/glqEYzMf0VbENcVzsTKUfQ=;
 b=cKloKJcKxBJd02OHby8PM4ESSfuIeAmsS0sizPD1zljZUZbAf1o8vAAq
 nZyR6k6TVIAc7USQIblMChhfIeg+gztLmGmMuyN7W3jJ9ieKkRuPRHt9n
 DS1nXYqHRmV5cEk7ClLJCzySfrPYTw2J0Q3LuECepB0Ry9bzLasG23yQT
 TcKOclg1Lvd1i/2UGel1NknD+HCTPvCQIOTNY/StvGK50cpgBs9fH4B5D
 cV3reEmfI+o5tvitR40JBsTOJkmxFJ9pmD81Jldw1wpjO3114c8hYcADY
 Eo12y3vGZeqXUoB8m9+DdhPrKEyuZbY9bN+mrmAvKBeQPKoQv12ShuUQJ g==;
X-CSE-ConnectionGUID: XtM0FgL7RDefdU+OvtI3DQ==
X-CSE-MsgGUID: kIlrDawqS0KdswxLZIxNlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6269864"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6269864"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:01:07 -0800
X-CSE-ConnectionGUID: wcfzcCl9TtyRcqUaLMMJkQ==
X-CSE-MsgGUID: nFuxvgYaReWD90l8QStElA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="8080509"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:01:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:01:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 01:01:06 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:01:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gD/L6ooqtuIhoz0OULD2HxwOdByReGG6A2odZazOlQXiAXrFZWJxFB2OsmEt/ng0TDLtc2ll4hxHGGykQlSLdRlzxfMkJjt/u+Pa/n3XDzYL8yjRTRyZiyBrrourT8WV5VLAuNzGsDAmpCOrn6R6MyMslciLn88N/q/+nUe8tBhSIjqnOh4K/8JzNwGiwPG8WOuO3467gzQCLbCpMkYrToO9jB/QOC5XnDU+WolZg+haSvmCgvKw64ViNXyQQrqWAgYaQkpqGRPgE16/NpqBU17JsMiWKc5vV2Q9Ed5yxsSPiPe/FgCFwoT8ZOuLFi34Am5RvbcHOT58kOwW1gqGpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lpryXYnYk50rYZoPsgCa/glqEYzMf0VbENcVzsTKUfQ=;
 b=F9B8S66nqhIvOVTfHnqAamebp18mpK85bZTAYg6ZKDAFktxu1RiZu7YUEdQYsMo7pBAwCbjc5gzG89L970dt+ks7J5XfW6S+o0UDzVICisWszJiVtn1JDBS8tXSSRm4diCMLjctZDXUmeU5kzmOq8zFtWJlk16NtEPAY3txdipZJJfTozbshnb7xP72KtUwsQXYrbkTZP78OSkq9O0v2Hxt07d6XNpGX1A0Q1DcR2E8tltL+K/y5sjslMrm+LoTQer44I3FV2t/f+vbQdZenCizBVDKe9yMIR2icKmrxhvAGfx1sIYvd69TVe0Va1a6pAFYolGIDszbOyWaVtWXB1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by PH4PPF1C7D9FB84.namprd11.prod.outlook.com (2603:10b6:518:1::e64) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 14 Dec
 2026 09:01:04 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%3]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 09:01:03 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Thread-Topic: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Thread-Index: AQHdiw+uDnakDp8LSk6EbKF6X4uDALdcO65w
Date: Mon, 14 Dec 2026 09:01:02 +0000
Message-ID: <DM6PR11MB4010EABF9A891DA5D6DC988C92502@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-3-yi.l.liu@intel.com>
In-Reply-To: <20261213143639.60795-3-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|PH4PPF1C7D9FB84:EE_
x-ms-office365-filtering-correlation-id: 8b0b14c9-2300-4832-3a23-08df59c0c7c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261022075727099003|261021135927099003|11063799006|4143699003;
x-microsoft-antispam-message-info: unJ07Kcbz7+Qf2zusik0jNXyzaWBDEwPIOozOl2kZyHxnLoEeu0JVRlwlO2KaaZUGSp0jpMmoWTnpD4Uw66b5i/q9/lnFCFj41B+IO08kZAMpoPj94zrhqfKzI8TZ7AzA3HBheTFX6t3b0FXF1uC3FrJ6XLVQdgFhSw07ct2SlI7efUMxr7G3Dtv8z+j41EdkFI4HPFrK16TqS+xamUw6olz/uyAsXOeTtpW9ZwtGEtuqixoJyThgYFalnfuUPnZKJ+0bofuoFp4fZzUGXhbrhPC7VIv5bo4EqnjU+GA5lUlZCv/g6qzZY8wNxfLXYjEllvPEyd6DXNLxhRkYDB/Eq1OcRFuZZALiRUQwo8rINLe9rTlLcVlIUtLjJcsPbjLHAHnRlbzDSs6yvTJ8aHZAFQJyq8p4LztH+1RS/ESZSjXaw3RiguPui1Za3CucvCd+JSzzSSfpN2nrEqiEHReHWph5/Yo6sMtODzN5uXQGHybkErt4KCd3phLxFIuK1WKkiRoWUOrU0y8gVUDiwmYqQqVYE0T84M3Nt97AR21B8hLs+4aC2qs5I+UJJPRjwTGWAPvu5OG1ygCO7VqhQAXbhor9xceQ2C20Ui6dfzW6F/5pKyHyU8Iz6Tlb7/lajb1JLw5I+NkWqFxmA6t/MMZf9VfvmIC9a+bhRZ/nCR9T8dW1fJtdBZ0rBd7HlbaArjK/6l6zF0mUyxP4tIxC4/c439Co2+ffK0wFRhJvLeQgR4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021135927099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ieRcQ9eEQhiueOe3K0AAaqMOyAubvYsoZPF/fz5En2wJz0WoghIMFRfFKftv?=
 =?us-ascii?Q?+AoU3NH6A7Z0NNYyrE5G+H3DPbdoroM/eToC27Vwh0UAkJpctYYmP9/+TlhE?=
 =?us-ascii?Q?ADUEmtgAMOamvMAN1oYZ8yvx5o0m9qoh5vz1Dufo23ghFk7ejkoWqM03CfZL?=
 =?us-ascii?Q?eB7yBExCFYz7p6USM4EKtbK1vMCEmVSEs6sZ56cj9hxorOiZgK8fOaZqKeZS?=
 =?us-ascii?Q?rgLvTxYH1q3BXeGNvwhiaV9JuijQYp0pDaPDQJ+pSBWMJPE6/0pmgido2Iv9?=
 =?us-ascii?Q?Y6MFiWoHmLTXhjDU9uxDEUhcGyUINReDYGbKpyb+kTK3mb/7/M16NPOle4FF?=
 =?us-ascii?Q?+9kIwIf3vNaMOOyMFkv85cv5RvN7lpuA9klaC87QcEbBWgdejw9+VE5AIO5v?=
 =?us-ascii?Q?Qkr2Aof5fqdRsfyK1tY4NFFnuwZ9/YW8ppFQ9oEmx5RL0NzwiG4m5q6nHzrl?=
 =?us-ascii?Q?hYbraFXFKl8NP7qWz/AJZqWWDXsI8eNsVzawkBAgHonxj93HYHjN1vEnexra?=
 =?us-ascii?Q?47HVht9taFLHasZGB/zsT0XoBJwgviZTZwySEPC5YagGq2RR+hg6DSYf8eyO?=
 =?us-ascii?Q?774CUQBp4W/XdfOBn7HnQajqR3p0WyBmFxVOQJwySDOOv4qOzMPDhZFC69NY?=
 =?us-ascii?Q?iaTyxqlSUQvQNJUDY9yPyIBcp9SsYD0sxqkm85M659M77zeNaOiVvi/lEbqV?=
 =?us-ascii?Q?Dg9uoqvDZjr8zYVOdlJZi3oSksb7TD1DmI7AYtEx3LfG3RZJSGlmJMC3UQnG?=
 =?us-ascii?Q?lgQNp58aHpAWgIxVOm7QU3WBhVAWUMhtbJzU+ZVq4nizsxYeakQAnovpEQuY?=
 =?us-ascii?Q?7lAH/+wflCUrIW3dtVdWYFKiQkRD7Bt+KS+xQVM9Bd5Vfb5AFza08Misy95k?=
 =?us-ascii?Q?ISR7FuG1hUYVXhh7zcTR6+jW7HyoWZa7zwKM+ZlmdYuL8azzuHqIajDHZ3w6?=
 =?us-ascii?Q?N6IHNW0PrhHKXCfjWRgwyDT1rbqmIT5+MEaR/RPz7XaF1U30BH632+QDPwX2?=
 =?us-ascii?Q?di3attmFErB6anM2meW9uCz/i4Kyh/F+JdueL9T8BNHX+wV/GpLs/YFZtvCI?=
 =?us-ascii?Q?tDiOvMcG5KDwzRYI2cfPGT9LpZvOdw9I56czPSiXZuYhckjM1Lfs5lYFMhR6?=
 =?us-ascii?Q?2vvw3+/TddSMYdrA0DgR9YR5L0/+gUwkhucsEnFNu1zw66X1zAEeppRnPRCR?=
 =?us-ascii?Q?AkbX/1buwOyvx8pVFqBoouduYqRqUr2Fkb6ETz/YKRyqWBhg+YKBXbCuXpMB?=
 =?us-ascii?Q?qVD1LP7OX8EIt5Qykgu9/Afk6pJsKuezvYDu8oTWF86NkTlP+pB+LJsJG9L6?=
 =?us-ascii?Q?yY/4lqDFBekzFiM5bY+5vH+fMfph5L78HKzCzDRZ3QYtbntei3XSFbSg8DME?=
 =?us-ascii?Q?NBIblgCmgNjODcSJuZg/60K5amCjzO/UoBLLfLrsEnnLPZ2sdWFEj0/afIYO?=
 =?us-ascii?Q?7vR2E8t2noRfeu4S9psmFXldT3aFWIEfkOmCfAbEE38z9gAtcT5ymshiUoud?=
 =?us-ascii?Q?Xbomb49Gw9qJVXc1bT9mD9PVlWJH3FLs2p8VLm6eQC5fDGwle7fi5dLMek5c?=
 =?us-ascii?Q?uRkq65xKerGy8UCgbBteGcm+21iVl+Xl/qjQ3uOw+O3ibrvuSCV2/7TxMpcA?=
 =?us-ascii?Q?jt7C6dIZxn93edvor9mW7t/I8fsn5nspvVaLH3ea2bCvxK+nZcTPLXKvmNp4?=
 =?us-ascii?Q?ofVcEOzLlr5WgZTNEjySDs0vE4vdaCtjipCsu3ySrU/0Rsfbg7oU+td4nCUo?=
 =?us-ascii?Q?s/OeonluGA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BTtcbi+oZDWoUqR2WNuJNs9ZJtZUrhmgLPwEzkGdWKZINpuh/avO433tDKVZjPTOK+q+TkxS1Br38c8VoJmUb103jSHOJ4L+bBfLXZrAvQXr5BzSvWWEJ2BLsvNj6rFyTxujrLHgddaxFb+g9noOzMEd3S5DYKINsIDlHtGovvuPiza68BCYAd+cH9S3Apo+wSIlidx1d+IRBLrcbrcZyS8TUjfkIrA72SDv+xlYGPx9Q3iwCG4jsWSbJcmPFP32A7NHiM855uUOwE0hyEvbOS2na+V5TBOcQPhjbHBeVYX23w6Wi3p1xnhy8JZQKssrnNWgw2b0JHTnn4KqtqcaGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b0b14c9-2300-4832-3a23-08df59c0c7c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:01:02.9757 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u/SXvUs6E7yxEqN3Nj3VztkYROCM9dHL5fczBhpiSFWD7jPykh89jqpXbz1vOORFRByRRctKrdZW94v3KHXnIMgsACmv0l3VeaM6DoelBP8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPF1C7D9FB84
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.17;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>-----Original Message-----
>From: Liu, Yi L <yi.l.liu@intel.com>
>Subject: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
>translation
>
>vtd_get_iova_agaw() is used by First-Stage translation, but it only handle=
s
>Second-Stage and legacy mode so far. Add the First-Stage case, where the
>effective address width is derived from FSPM (4-level vs.
>5-level paging) instead of the PASID entry's AW field.
>
>Fixes: 305e469b7188 ("intel_iommu: Check if the input address is
>canonical")
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>

Good catch!
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

