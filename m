Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C59606A33E
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m68J7CGb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYxOB-0003Qc-RM; Wed, 02 Dec 2026 22:21:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYxO9-0003PQ-FD; Wed, 02 Dec 2026 22:21:41 -0500
Received: from mgamail.intel.com ([198.175.65.10])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYxO6-0007iw-P6; Wed, 02 Dec 2026 22:21:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268099; x=1827804099;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mCP7TkfzZGpEM8ZbGMbtf29pABImWUEKXA2a3xfKC0Y=;
 b=m68J7CGbR5iBU2cf0MpYWMExhANfqhXNfTnkp+8BZA3yY/AerHeoG/my
 EZ6nVwT+2dTxuRdaT7MxIW2LvAu+MdkNZC0a8lt/rkN5xROqichbsQK0+
 Vl22zKksXfXv983ejeYn3egkYZQn5p0ZvBVKZLq3U4toF4rWriOJW16CH
 ipA1vbiCe8ma/iR6BY2LwJfBoKiUlbNUTPys7NPrsw/XiXMHop6jEftij
 IllcERXxq1oAc17FDMausut5qiwHHboWShj9ykcTS82kjOJvZKz5JYBp6
 yUxDAZkKezHFEQze68ucRDLtys620S17YX+78oTijS+yZxq4d9NDJkBEw w==;
X-CSE-ConnectionGUID: IsmMSdxeQlmkmVyBO8m2IQ==
X-CSE-MsgGUID: qqlyo7SSTW2fhDeOPY6vfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150459"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5150459"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:21:33 -0800
X-CSE-ConnectionGUID: jZUCXmDDSU60nDhVzNqOmA==
X-CSE-MsgGUID: SK4LGU+WSNiDoZhelUDKuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13941491"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:21:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:21:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:21:32 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:21:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NOi3srZV1T6yz27B7bTpitziJECBGizxtKl8UVfIjpdKAqMYcEt5jwL+iao2WmGeynCP/iiAsEKh4m1hk40ZJVXryRKwpv5vhkMPQ0r+1mIC7zRkhpV2MVK4xzKupT3Z45K1jlV9BB3/8uLvwna7WRECzhamAAypFovvvoMAvjZByUZpso9oh5SZjYTWcN1DJlGqHef8ckd7kqcCSeE/xZ4RWxJ5RBZcv+gTnspseV0cscAsapKNH6Yt7RBhYUHaRWZE4wrN/9lr8ormHwvl/ySgfHnLO/kUMJ4LJTmTtjzwfh+t69h5m/wu30+o/StGdN4JqdBOc236iGkr9Rhthg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mCP7TkfzZGpEM8ZbGMbtf29pABImWUEKXA2a3xfKC0Y=;
 b=n0iImxu6364dZm9XUEUww8rQG/cevVkB+MwzrNruSTYu2BBKSWPxJjBVl2IdPPGXiUJJCsG6T6cs9k2FQFCYXA5YhvnkaHs/VvN986Oiip24U4955Dea+6KxRaXJqQvRqecAe0TjZo1wIF/72boPLPFcwTGfO3mb1kdp+taZjzyJzrk8lvPzN7XjUrhNAOwdWNSzRGdda2TBCGyKY61D826lNYuBw3Qog/ei/5Hm65YOrD28ePYAxp/l+HLD7y3eoLmDLnWXbcP8BMkC0AvSGh9nxpJA5l/XMLJo94+pATsXpNbP0rFVk5FyqNjVpMkr6vTGDOztvmmYaIBmFfZU5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB9136.namprd11.prod.outlook.com (2603:10b6:208:574::12)
 by CHAPR11MB9655.namprd11.prod.outlook.com (2603:10b6:610:302::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:21:30 +0000
Received: from IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b]) by IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:21:30 +0000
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
Thread-Index: AQHdgZpoNTaXsQdEEUaj7pv9c3DBf7dJBQtggADyEICAAK/vYA==
Date: Thu, 3 Dec 2026 03:21:29 +0000
Message-ID: <IA3PR11MB9136AABE1120487CCBAED501924B2@IA3PR11MB9136.namprd11.prod.outlook.com>
References: <20261201134622.2249501-1-farman@linux.ibm.com>
 <IA3PR11MB9136106FF88FF10068D8C7F5924C2@IA3PR11MB9136.namprd11.prod.outlook.com>
 <633f5823-d3b9-49b3-9482-01be40b648d3@linux.ibm.com>
In-Reply-To: <633f5823-d3b9-49b3-9482-01be40b648d3@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB9136:EE_|CHAPR11MB9655:EE_
x-ms-office365-filtering-correlation-id: 8c38122f-7481-4a01-fec2-08df50ec85f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|10067099003|56012099006|260925021911599003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: 6R54AC/HBOSjF6wD10H8PvQvEf6T6RT9ZFfk9jcjpk3a/dgQl7WC6Rr5jVhLRva+QCb4L1DwvtJRZbKKck0haIYMP0a8n6JNwXRh+qiEPMPMn+cJ2udqbP5N3KDv8Va4yqQ7goMGMOCsxudYI+5Ywrg32kuG35L3BOmrIt/hCljx9q+lusZUOPAzzFz/UMj3DK0w0Wdtcv4faEOt9j0EY7yQG4mFzB0m/Yrud/0dxEPjd2IaiYwuTeE1T01FHlmVXy3hGT/iPg/6vdw7CLGlPjljOC5nm1lL7Djg8F81IpoYI6+8Z2aeOwG/tgz6/OcWe0CcfM/tvxlFI0zOtyeq6tX3SIu5RsdCRseA6mcshqPMQLw8CvTlMr5SMA+0QXX2u2z2ylF4eNH5mg820KEyH18iolsfOKVTtDGHoeseBPTNElUcMg5t+P+AwWvANyLGndRE/E/uuqOmonjETw2QRXse4F6uwjzrkZXCltgmAoAlQnNv4wbyFNXS2Ka3L1HDii0egvVtXP3umzKlkER5PJdb2f1QyCQQ7vNMc3buhMLWGubQJyOUISWP/u5TILoSU8Nb2XG7EbXGoqjbj2UxhvH561E6RcWkwK02nOIMyF3cLlg++2MZmKd/lzW/1mIouj8rdwonyfOLqYbtCf3J0H1zReiw2LdtPowjj76PLLc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9136.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(260925021911599003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VzIyRGRGOEkvMExTT3IyTWJQNTUvU29FU0wrL0hpeExhWWlhZThiUHBUM2lX?=
 =?utf-8?B?L0czVnZGdzUwSUViMjJ6Wmh6ck9KelcxVjlpTDdGelNGTWRSbVd4akRicWFJ?=
 =?utf-8?B?RWJSaGJQZDVVTzNDejJiNHZpY0s2VkY0NC9ocTJJRkV5bkVkTXdqUklpVTVU?=
 =?utf-8?B?N1RLUjhzZkJhNFNLcHV2OFN1SFoxdmJ0dnN0K29PL2Z3L3JXWWQ3S1FuSG9F?=
 =?utf-8?B?Nk1RazZzS0ZEdWUrZmpreTl6czUrNHVtenBnTDZvb0xzbW5nbERVTjMxUVor?=
 =?utf-8?B?ME5BdEF4YzVDMVAvNnNSam4zYnFDMjBYZ3F6NXBqb0p0U21LUkM1blRsNExW?=
 =?utf-8?B?Y01CL3kwdUtPSVR5UElDbXlYNnFWc2hFQm9wZnZNMUpCa21JSk5GblZ0RXB0?=
 =?utf-8?B?UWIvTno5NDFrM1AvRElaUEpWdFhrdUE1Z0Yzd2RuR0U4dEliN20rUEcrcllt?=
 =?utf-8?B?S1JTTXRad1BqdG1LVGYzWnlKcng0VU80Q010bjExcWxRUG5oUE5jV3FiQ05J?=
 =?utf-8?B?THorVThoMnB4dTVlQVJnZ0RJVTZHaUJzNkl0S3ZjeThMODFOMkIzNXFBSFhm?=
 =?utf-8?B?VG5rbkRpTFo1OFdIcG9ycGp6Rkk4U3ZJNVpiU20wYkVoK0dObHVqeGIxcXZ3?=
 =?utf-8?B?eG44MzRpNHNUZGI5UWtienQ5bU01b2FrYkxjSENTNmxFK3hTeVJFaC9oZmhK?=
 =?utf-8?B?UEY4UnpNZzh2eFZubDg1NldxQ0VxR2p5MlBGdk9CYmlEMk5sNHYxTHJpRnBo?=
 =?utf-8?B?NWNYQXluellQbDhkWDFQZVZKTVFaMGk5VVBUcmpLd05mbnBaT0pMSzkrcmov?=
 =?utf-8?B?cDhNbUg0QStMRUFKZWlrdWFBZmRVNDBYdFZDNVNzc3NuQUVmcUtBTitiSCtG?=
 =?utf-8?B?OExyT09Lak1qaDhhMmtLTjAxTHc3REFySXNPN3ZpQVlKL2ZXWHdJYzdUcyto?=
 =?utf-8?B?ZVhOVmxyM25pYlF6MWZDSFVMaW83V3dBWFZqeGlsWGhxSXdGTEg5cFZyZktj?=
 =?utf-8?B?UkpLMDcrT29IQWkzcFRIaDlMaVBzMmgwMmwvWUsyVjQzVGk2Mk1MKzAvdXl5?=
 =?utf-8?B?QmdKZiswRDl4U0FtZnlqVjhJRzVYMlU1UUlrenIyczltdVVaWkt3bXAyODhM?=
 =?utf-8?B?bjNKYjdHdm9EOEJkeTl4Z2hmZUYvYWZFSFRsZFprdm9PU2EwMG1ucWhJZ0I3?=
 =?utf-8?B?QVZUOHhDaUVzZGJ1MDdUdUVtL0RodUd3NGt3ZFoyQk9aVisvaWdYT3UwRVFI?=
 =?utf-8?B?WjVEeWxVUHpPc2xaMU8rdk9aQXlZekhxb3lNNW53TW5ueFJZVkZoRE83V3BY?=
 =?utf-8?B?NW41TEtjUDlQRjhCbnRjdHdjdWJvbVUva2tZbTNULzk3cHNydWpwd2lBZWov?=
 =?utf-8?B?QlZjTlNuZlZKNnduMktBQUJZSk0yTVQ5TW1LS3JYSk42ZTB2V3VaY1dqUmg2?=
 =?utf-8?B?RS9xWGVheVZEZGtTVGlyc0djbExNRXRuRHJDYTBad3k1bklKWTU3TXBDWHFX?=
 =?utf-8?B?N1k3T1VJUEV3SDlrSnBmOWNWVWoxZm11ZXd2ajlCMHdCNzExbFIyWmNzZUVX?=
 =?utf-8?B?WEtEQjNiS29XWStOT0dPMUR6SG1na29hMVUwb25NRVAwdmUzcVRRb29FUWxJ?=
 =?utf-8?B?MFhDTXRRVXoxeW9BSzRqMHJrbG9KY0JFTkFERWk1K0VOWDdlQm5vQUo3UHV2?=
 =?utf-8?B?ZnBsYWpaQmpobjBKUXFsSVZnTWpuQ0toVDFlWU41NXc4SUhDV2hoOGErZlVO?=
 =?utf-8?B?NVlKOGNBN3RXSk4ycW1taGFENjQyRWNGa0Juby9FN0F3NWlvWm1ab1hhbDhS?=
 =?utf-8?B?Qk9XYllRMWlWR29sTThUOWJEY3hYVk1oSEZHNnRiYStwWTNybm0wNFEzNWVE?=
 =?utf-8?B?cDlxZnZ2ZFN1SzRNS1FGSDRUdXI5WVcyc2g2L1ozNklQS2tIeldrb00xVXJz?=
 =?utf-8?B?QmJ1VlJtWmVRVnhsSVd2VllReUpSMXdPQ1hQSWVhSlJMOGUzOEVYUmNjdXg5?=
 =?utf-8?B?cWhiRThzOVMybkFOaSsrYUN2blNzbldGaE5MVmh6V1dsblpGSEhXcXRhenpN?=
 =?utf-8?B?OTI2M1hSWTNlVmoxdVNYbnMwVDc0bmxTcWo2b0pkWGhKajdOcXZQME9wRlFi?=
 =?utf-8?B?ZGxXclZRdjhDZjkrZnhOWjlvU3ZyMXFjRGNSRUFGdGZSY2FFd0x6SlBqU0wy?=
 =?utf-8?B?cU1ETC9nSzVobEFQY1l2UW5iZWxuRmRxMXYrZ0dQUDFaQjd4L0I3SmtTaCtY?=
 =?utf-8?B?ZG9kQ202OUVjN0JWMUVWQVlEd21vMjZacGNWQXd0cGU2WlZTWFVYMGg4TFJW?=
 =?utf-8?B?Z21ocjZUckNmYWVOV0x2eG4yUUZiSlhIc2VOcDdFd05pQzhLcWlqZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RCTL+O3OtM0qjvV9pZv6gUHWMfjVbmy2eN3fp5BWfsOulwMCsyMKMyVESgMtLztIx7SVstF6SKzyiKlPwCfJhyt9FvNZ8DsiWrNYCuR2z8Qm3mfkhXF3QJrv2DVkWoQQzbv+sHaNLV1vvNAtM3cFcCCYunj8GsaIelwvRmzAYZkrn2vGtameQjXgghG8mdqOVqEyCIQTpqXCiPaG0ih42dOOK/lETo6SU+e2Y4mDVzcl3M8JQFg+5b5FyffsOGau6hKTFU8yI3fK5pSyMkVQXFHISM3o2wQHVS2HyTfmPNoU0Ttxh7BajK+h5P7WaKD34CfE08ZP5YdrIHLbSiGnsw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9136.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c38122f-7481-4a01-fec2-08df50ec85f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 03:21:29.9521 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +OL7OK5+zRf2An48vTO4BVe9/0ZKqARdx1N6hgUTPNbsgVCXZ8hAOsfh2tv4q66yQ6I/hXvdnjUzSphT9djiWDpuuLesP16ILLd/NArR+7s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9655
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

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IEVyaWMgRmFybWFuIDxmYXJt
YW5AbGludXguaWJtLmNvbT4NCj5TdWJqZWN0OiBSZTogW1BBVENIIGZvciAxMS4yIHYzXSBiYWNr
ZW5kcy9pb21tdWZkOiBEZWxldGUgRkQgZHVyaW5nIGJhY2tlbmQNCj5jbGVhbnVwDQo+DQo+DQo+
DQo+T24gMTIvMS8yNiA5OjI5IFBNLCBEdWFuLCBaaGVuemhvbmcgd3JvdGU6DQo+Pg0KPj4NCj4+
PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPj4+IEZyb206IEVyaWMgRmFybWFuIDxmYXJt
YW5AbGludXguaWJtLmNvbT4NCj4+PiBTdWJqZWN0OiBbUEFUQ0ggZm9yIDExLjIgdjNdIGJhY2tl
bmRzL2lvbW11ZmQ6IERlbGV0ZSBGRCBkdXJpbmcNCj4+PiBiYWNrZW5kIGNsZWFudXANCj4+Pg0K
Pj4+IENvbW1pdCBkZTgwMDI1MzQ4OTIgKCJtaWdyYXRpb24vY3ByOiBmb3JiaWQgc2F2aW5nIGR1
cGxpY2F0ZSBDcHJGZHMNCj4+PiBpbnRvIGhhc2ggdGFibGUiKSBhZGRlZCBlbmZvcmNlbWVudCB0
aGF0IHRoZSBoYXNoIG9mIGZpbGUgZGVzY3JpcHRvcnMNCj4+PiBiZSBzdG9yZWQgdW5kZXIgYSB1
bmlxdWUga2V5LCBhbmQgd2lsbCByZWplY3QgZHVwbGljYXRlcyBpbiB0aGUgdGFibGUuDQo+Pj4g
V2hlbiB1c2luZyBhIGRldmljZSB3aXRoIGFuIGlvbW11ZmQgYmFja2VuZCwgcGVyZm9ybWluZyBh
biB1bnBsdWcgYW5kDQo+Pj4gcmVwbHVnIHByZXNlbnRzIHRoZSBmb2xsb3dpbmcgbWVzc2FnZXMg
YW5kIHN1YnNlcXVlbnQgaGFuZyBhcw0KPj4+IHJlcG9ydGVkIGJ5IHRoZSBob3N0IGtlcm5lbDoN
Cj4+Pg0KPj4+ICAgdmlydHFlbXVkWzExNzJdOiBpbnRlcm5hbCBlcnJvcjogdW5hYmxlIHRvIGV4
ZWN1dGUgUUVNVSBjb21tYW5kDQo+Pj4gICAgICdvYmplY3QtIGFkZCc6IGNwciBmZCAnaW9tbXVm
ZDAnIGlkIDAgaXMgYWxyZWFkeSByZWdpc3RlcmVkDQo+Pj4gICB2aXJ0cWVtdWRbMTE3Ml06IGlu
dGVybmFsIGVycm9yOiB1bmFibGUgdG8gZXhlY3V0ZSBRRU1VIGNvbW1hbmQNCj4+PiAgICAgJ2Ns
b3NlZmQnOiBGaWxlIGRlc2NyaXB0b3IgbmFtZWQgJ2lvbW11ZmQnIG5vdCBmb3VuZA0KPj4+ICAg
a2VybmVsOiBtbHg1X3ZmaW9fcGNpIDAwMDQ6MDA6MDAuMDogTm8gZGV2aWNlIHJlcXVlc3QgY2hh
bm5lbA0KPj4+ICAgICByZWdpc3RlcmVkLCBibG9ja2VkIHVudGlsIHJlbGVhc2VkIGJ5IHVzZXIN
Cj4+Pg0KPj4+IFdoYXQgaXMgbWlzc2luZyBpcyB0aGUgY2xlYW51cCBvZiB0aGUgaW9tbXVmZCBm
ZCB1cG9uIHRoZSB1bnBsdWcsDQo+Pj4gc3VjaCB0aGF0IGEgcmUtcGx1ZyBpcyBhYmxlIHRvIGNy
ZWF0ZSBhIG5ldyBjb25uZWN0aW9uIHdpdGggYSBuZXcgZmQuDQo+Pj4gQWRkIHRoaXMgdG8gdGhl
IGlvbW11ZmRfYmFja2VuZF9wcmVwYXJlX2RlbGV0ZSgpIHJvdXRpbmUgb25jZSB0aGUNCj4+PiB1
c2VyIGNvdW50IGRyb3BzIHRvIHplcm8sIHRvIGFsbG93IHN1YnNlcXVlbnQgKHJlKXBsdWdzIHRv
IHN1Y2NlZWQuDQo+Pj4NCj4+PiBGaXhlczogMmEzZjBhNTliZDY0ICgidmZpby9pb21tdWZkOiBw
cmVzZXJ2ZSBkZXNjcmlwdG9ycyIpDQo+Pj4gTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
cWVtdS1kZXZlbC8xMzNjY2EzNS03ZmYxLTQwMTAtOWFkOS0NCj4+PiA0YjNlMzJlZDNlMTdAbGlu
dXguaWJtLmNvbS8NCj4+PiBSZXZpZXdlZC1ieTogWmhlbnpob25nIER1YW4gPHpoZW56aG9uZy5k
dWFuQGludGVsLmNvbT4NCj4+PiBTaWduZWQtb2ZmLWJ5OiBFcmljIEZhcm1hbiA8ZmFybWFuQGxp
bnV4LmlibS5jb20+DQo+Pg0KPj4gTEdUTS4NCj4+IFJldmlld2VkLWJ5OiBaaGVuemhvbmcgRHVh
biA8emhlbnpob25nLmR1YW5AaW50ZWwuY29tPg0KPlRoYW5rcywgWmhlbnpob25nISBJIHRvb2sg
dGhlIGxpYmVydHkgb2Ygc2VuZGluZyBhIFBSIGZvciB0aGlzIHZpYSBvdXINCj5maXhlcyB0cmVl
IHRvIGdldCB0aGlzIHJlcGFpcmVkIGJlZm9yZSB0aGUgZW5kIG9mIHRoZSByZWxlYXNlOg0KPg0K
Pmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjEyMDIxNTQ0NDguMTU5MDk2
OC0xLQ0KPmZhcm1hbkBsaW51eC5pYm0uY29tLw0KDQpHcmVhdCEgVGhhbmsgeW91IHNvIG11Y2gg
Zm9yIHB1c2hpbmcgdGhpcyBmb3J3YXJkLCBFcmljLg0KDQpSZWdhcmRzLA0KWmhlbnpob25nDQo=

