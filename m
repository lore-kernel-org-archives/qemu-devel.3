Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD81606A332
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 02:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NgQaycN/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYa6C-0003mc-1i; Tue, 01 Dec 2026 21:29:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYa6A-0003mM-PO; Tue, 01 Dec 2026 21:29:34 -0500
Received: from mgamail.intel.com ([198.175.65.10])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYa68-0001Mt-9F; Tue, 01 Dec 2026 21:29:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796178572; x=1827714572;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hLReDOeh7v2dBAr4ZN0GCEnv2V/FcLmOVNkiv223Wdg=;
 b=NgQaycN/8w3cmS8JWI2VKgRUDnb3jp63nLTc199VSaTcD4lEB90X08aW
 rO28K94toX5SXbvVNWP4ZyrLM126T0GVHYT1vLMBNRmLfMScVQ3Mr1dm1
 D02pgJK/vVx6GkXDOtBMRxSI8iU1a4P+2cuojYLRFXVHgDe93RN9Pv5HZ
 AarHmb+v4/S4Qf1h5iiTjRO06vT3jrEq+5h4Pu8ViLENyAr11ZajPqaWw
 +iWE9gVAne7sxS12eh5QLnXsLCVU5D0tgHCbO/5W48xULVTjlfNnAHh9r
 f6Z/33wAATaeb4G3ogJQ5fxPq5oXNiZRKxAam1Ix8Y6yx5X4EyM55Qbco g==;
X-CSE-ConnectionGUID: fYzFad45RSii8XkU/TWp2g==
X-CSE-MsgGUID: 2VgCQ6J/Sjybw6w6GRzEDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5023018"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5023018"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 18:29:28 -0800
X-CSE-ConnectionGUID: UZ50w+vdRvqz4g5mMj2U+Q==
X-CSE-MsgGUID: BoJpSj89RFiBfT+FPU3LQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13272959"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 18:29:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 18:29:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 18:29:27 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.50) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 18:29:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lmCC8AGdnXhOLRCGiscpNjev+IvzPHIoe2zdTLkDu1GmbhYJympwiL1fdP1ZN9Ig50wlnrWsA+1JvoTSv8msJKXg0rP9pLjcZw7mrCr7hCsEyxfX+A0oGMLI3kUAbNR0SUfOnOdHHk1kb9j6kw5L7qW1EZv/whMxkUR5UsfY6KKZBvS75KxQXXqS+lNkSf2O++HU2AMvajgK4mn7tVG3XiNyoI7xufIdhs8iTNCLlbPL6jbNNqrWwLWXShI1pIA4wgxR2FVMZTRyCDKeOkKk0pcQ8KmyYPKE6DHcG+nujRljemKkj/s7gG77sfmP/b0aFjrlfH/Us530ZY+kBszDzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hLReDOeh7v2dBAr4ZN0GCEnv2V/FcLmOVNkiv223Wdg=;
 b=DaqDFXYaku9tAAZZNsMmw6CWPpBQeds8BQpDRLsjna2GtDe9RlwFe7TT9s+nx8mzVlgJia6uMfueCvb/WIi+8EA9t7IicWNs4M4OIx6bC19DY0NTMo9SvKsroB+x9gvZn1Z9q9DWcACjhdM8OCS0n8lPNUkQ5FDJyWkjtJsgmr3Kkpa0JHyPuIoqikBTpeIBf93/mhg3pkRYOM/hx258m8gyzmnDRHDdVolPzhPmMH0Mo9SbN/lvg27QdIhaxFMWP+4ZbpKYPLOE6qPIe7GJb9mLCpztXbqHrBhYMzDlDwPMhtrxPsbtdkVSDsa7sDUb+zLc1Xx6nqZsj7nkOnTjMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB9136.namprd11.prod.outlook.com (2603:10b6:208:574::12)
 by LVXPR11MB9780.namprd11.prod.outlook.com (2603:10b6:408:387::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 02:29:24 +0000
Received: from IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b]) by IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 02:29:24 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: Eric Farman <farman@linux.ibm.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>, "Liu, Yi L" <yi.l.liu@intel.com>, Eric Auger
 <eric.auger@redhat.com>
CC: "qemu-s390x@nongnu.org" <qemu-s390x@nongnu.org>, Matthew Rosato
 <mjrosato@linux.ibm.com>, Omar Elghoul <oelghoul@linux.ibm.com>
Subject: RE: [PATCH for 11.2 v3] backends/iommufd: Delete FD during backend
 cleanup
Thread-Topic: [PATCH for 11.2 v3] backends/iommufd: Delete FD during backend
 cleanup
Thread-Index: AQHdgZpoNTaXsQdEEUaj7pv9c3DBf7dJBQtg
Date: Wed, 2 Dec 2026 02:29:24 +0000
Message-ID: <IA3PR11MB9136106FF88FF10068D8C7F5924C2@IA3PR11MB9136.namprd11.prod.outlook.com>
References: <20261201134622.2249501-1-farman@linux.ibm.com>
In-Reply-To: <20261201134622.2249501-1-farman@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB9136:EE_|LVXPR11MB9780:EE_
x-ms-office365-filtering-correlation-id: f1cdafe7-9675-4cad-d447-08df501c14b6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|18002099003|10067099003|260925021311599003|56012099006|260925021911599003|260925022911599003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: vsy75W81U16yyesWgXc5dTUqmo9LzrGt089AS7jPp+PR7YgHWeYlML6WclUA5Wg6nuSRU4apVt7cebLIdjolAJEdI1V2UcqO/89pCOT+jw5NdR9OdLrYNebH90FVqWyhXa6BirNAALtJvm9+fqtvF4CP9ShYH5lDS06FcuXJPzoO2bARAciQmm6+7CWCNwt9rPFl1lZu3ugvVJ0pUT8zp9ihCqBBMIXb+2J12Wtmi6ZOsG84j8Twr8m1iE5ChKdVHweca+BDddawkWRx19w/PHRNV+aqFrzOf3vltHv6ysKcgxvQiBGSswlT8lgGvQMy9mGqmI7+hHbDTPT1zH3OlpHUnunI1O5ziJNpezCfeIYeN4LArKKpCPad5nE7F7I0o1PsZdVErcz9ESEfBAYHs74zSM/UdzfGDRReZVOJNe6Hayr06sOrFsiqzKfgDT5O5eBSSbMUSsRnNOmkB9Az92uMTUpAtvKHQmNgHrtuFOOqpaQ57JMYMAVFarADnPGLqb+mMX9mMrhyIxIYMo4432akYjw0oPrdg9HQJfd2KX8RRyOFxxdar56OXK+KV3fo/KMx4JogsTFxhEObcrbbl7Wg5/+MUsU1H6WYzlSgUXgkvSjhiC5jL7sk0yAfPtxH3Mu+gaOLvTGV7xxeFOBKQbPtv8839xPS1bd+sJno/99Kg8IGuIKXWmAWusbg4Yo6
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9136.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?C9noIikmOoVL5qXkJC/io3uyWjobohnediYgWJZ03ZCci8DfUJcj6n6x7JrW?=
 =?us-ascii?Q?JUrEGw5bzx1jr+//G5RsKhNikqhqXaEBOXhZlc3kI1Ok5zEixg9lNee5fcFt?=
 =?us-ascii?Q?gMcsb9OLRtc3AmiMmZRYEukZAW+2UB2l99maLULdNAlE0raPaFJbyb9CNFQC?=
 =?us-ascii?Q?hKjAOYRTSNTwJimN1zwiBD6lfNg/7WCXXpkVIMBMZ0zEQgzsakUARWrGlBJG?=
 =?us-ascii?Q?Ib08y6ADlk1ZhgT/0E5jbCxeFCsmF1UKJa2kDtoTLT2tlvtFIJHtNMmdwhFD?=
 =?us-ascii?Q?+JESbFa4AMH2B3ZauQSIsf4bwWySQOO/kYsrxs9OG2RjlSGhOCE6DN/CGdzx?=
 =?us-ascii?Q?BvEUoXniPtU1XctWU2wfJvY5ttPxNEwTVu6KdmJjnRtfPIFrtJ3CY4QQQy4u?=
 =?us-ascii?Q?RnmK/aCgy+jLvi3JRXHT8GSaIPKzAYaWNZHaU9FlBJcr7p7szef0gkg8wc6G?=
 =?us-ascii?Q?V19JItr8l8W3FCkr+3A4MTb4mNUfpDHr+bLsxh78imeQ/6XIQPZafUy2IPBC?=
 =?us-ascii?Q?8hRp6pEGGBY3DpWXajs7W6f+/qc7OIh0bxr/uSk1KoVEqicDYRnz9lIX7ItP?=
 =?us-ascii?Q?0NRSgU7ppmo5p6IaGikCrb1UyKwqEZ3YEgI9bHZsT/0C5X50dvrc8J5ifSz3?=
 =?us-ascii?Q?Ea1kbFRRnXdU6pt3iKz6nEf5v5vTzF/mzY/wDwh6voFzD7L8S36ycE6Jbmj9?=
 =?us-ascii?Q?mA2Qn8lQKrcfxfbG75rD+6AjjL1o6zxsRP3m4IxBGSeSZeaZzQmkwYX6lBLl?=
 =?us-ascii?Q?ueAu4G/i5H8JtlbZno0haZDej3py1oboKEkDUvvZGpULRtkIa4ykrgHpTW/C?=
 =?us-ascii?Q?FoZAKQszM4n5Rh61bHzQUsBHBiBUPpZQPV7b9gs4Z1ozF+KgwzPmXwB1UfAd?=
 =?us-ascii?Q?YW0z/4D6ZquIZkeRyKIopS8OzuvDp3ieSzPzyEOfRc8IRFcP1mVpdSmn/J9e?=
 =?us-ascii?Q?a//+seEnfj2W8iRIqWYqui77y4awz0oo4MM4hTBTg+w/E5NYHY3knpV4SPDv?=
 =?us-ascii?Q?qgLR0CrX3pVRqqZkRZUi0QXz45Ljg50KSLJCDegenw1WzkdpNwoRE/dfWPwT?=
 =?us-ascii?Q?mVTVT7vHYgjJceQYPH9Kv0vqcTK4W5WMagNBBI3Art5W3rJlpbirriGJHAWO?=
 =?us-ascii?Q?r9C2DOOU8vPGvYlDW7Oy4tgPpR7s1BFQ/75pKkcPx7QScbJRsmPPLcXwsCbb?=
 =?us-ascii?Q?hW6615Ro4740bf85fmzU2BUoQVzbd79/uNFFLboRGO6ttkTu49Vay5YXSOxb?=
 =?us-ascii?Q?pq91/f1KQjKkxFY5b86ZvdWoIJZ0cc/GG0ggtqa9fOBVy3oq1ktFSmHk7mQi?=
 =?us-ascii?Q?GvL4PD0Vh6whwCUXDhTaQHF4Ew9bM8QDositKc6JIclmFuRD4sdIm6P0OXSg?=
 =?us-ascii?Q?w3dovQCITiphbpGyGnSX02CBlkTmq213Ls0cZ2cu/Or6hKp5DqhF76Z3BuYW?=
 =?us-ascii?Q?lD+jGnnGbNci0EUMPPeVOLsp6Q+UsmcJw5vylM92JtE/K4MwD298ZVduIyb/?=
 =?us-ascii?Q?qiLQhXJrz30Vy5fLqgM5bcdv6zy3jhfA/yoQxqH06cJlm45qsR0vCzakSHYf?=
 =?us-ascii?Q?YOOSBRDBEp8aJkl6p5ZWRPWx5T887+ncZnmfmK0JHZnoAsuPKzVxlnroqFta?=
 =?us-ascii?Q?AvZ+eNSOy7qWOi2RN9KsFkzgP9pRyzaLyrbPKNzTEHyEOvHa5LVPR0DchL1x?=
 =?us-ascii?Q?3wTTKNWRoNjfAwpi5DQp/7fU+dXKhhSkOEAD2zcA9Tb4W0Akm8LG7JfThgiF?=
 =?us-ascii?Q?zbIMycnEog=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CxnS23f7TKjc8nDormaLiCB0TpmRvas6SD2nS0MUdEzb5o/4KH0e/eAsoIZ3kbDy8khuV6WrvyYlm3Y1yVFCzFgAQ64os/wF4Ls/W9SQBcy2L7qq5hQuAZDw9mSUHvlxKI20se8K5lT0qXSi57qDSiPgbRQ1HnEWpYrOXT0MDxP9cVJIeglc5T1+jBYHMoUYTtygZcDTes3R0aZsTpYxgU6tkhdYzmYMxfoVP71eyhJ0kUvrGH3svuio8yeo+SmFpdFk9kaBu/iAnPsoCQBNdXJacKIJ3plrK7Xxeo1yF9jOuwcjtMf33YV9u2BWjY7CdeRw+Yj+tDcpejX48cGz2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9136.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1cdafe7-9675-4cad-d447-08df501c14b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 02:29:24.6274 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VYCJXA5dOGsTketCxUXXYXUaWKb+wZpCzOVJRyayw1evzhrNqoEcQsN4wYwuEIx29DGgLEXg3D4nmpHm+rxbdQ/CZj/+g0UXpgCZlBGmhYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9780
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.10;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Eric Farman <farman@linux.ibm.com>
>Subject: [PATCH for 11.2 v3] backends/iommufd: Delete FD during backend
>cleanup
>
>Commit de8002534892 ("migration/cpr: forbid saving duplicate CprFds into
>hash table") added enforcement that the hash of file descriptors be stored
>under a unique key, and will reject duplicates in the table.
>When using a device with an iommufd backend, performing an unplug and
>replug presents the following messages and subsequent hang as reported by
>the host kernel:
>
>  virtqemud[1172]: internal error: unable to execute QEMU command
>    'object- add': cpr fd 'iommufd0' id 0 is already registered
>  virtqemud[1172]: internal error: unable to execute QEMU command
>    'closefd': File descriptor named 'iommufd' not found
>  kernel: mlx5_vfio_pci 0004:00:00.0: No device request channel
>    registered, blocked until released by user
>
>What is missing is the cleanup of the iommufd fd upon the unplug, such tha=
t
>a re-plug is able to create a new connection with a new fd.
>Add this to the iommufd_backend_prepare_delete() routine once the user
>count drops to zero, to allow subsequent (re)plugs to succeed.
>
>Fixes: 2a3f0a59bd64 ("vfio/iommufd: preserve descriptors")
>Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-
>4b3e32ed3e17@linux.ibm.com/
>Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
>Signed-off-by: Eric Farman <farman@linux.ibm.com>

LGTM.
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

Thanks
Zhenzhong

