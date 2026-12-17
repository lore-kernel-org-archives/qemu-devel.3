Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC78606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J9kAsDyO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8Hz-0001Da-DG; Thu, 17 Dec 2026 05:00:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xe8Hv-0001DM-IG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:00:39 -0500
Received: from mgamail.intel.com ([192.198.163.8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xe8Hr-00040j-R6
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797501636; x=1829037636;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XdKuBKLuzfv2reZ8vm8bQw1cpPgayJUc5oXM99d6cw0=;
 b=J9kAsDyOcBbcoSWxUwEYlSsViIcqW5LriZC6lUQDtGZY5JcSXzQo76KP
 oN632/Gk1b54mQBNQUhiXack92uvUjUXsIMoiDXwFdlpEkec6KUUw4P4e
 j6RuxDapGqFRJFVKWiCcIcItzMTQDLbgcvG8ZF6dXKY3cg6vo7PmeBHv5
 Acze1XOllazFQ4wIriLkoTHal2WDdkf+7tYUp/yK4ljXGwb23Ji/xsFTp
 zsORzmPadlJ+cEZgktkLvJqWqrqrC+5Kh3NMTQFserLRPYa3K/rB8ZkIG
 ce+tCUpKxQOQgEGxs32HI/8KqA856x1Xmt40PNsoKDf6oEbGKJfphe7tH w==;
X-CSE-ConnectionGUID: FDMNujVmRS+0FutZgiAFTA==
X-CSE-MsgGUID: B6nATz/URGissP47FIXFGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6495879"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6495879"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:00:29 -0800
X-CSE-ConnectionGUID: fmqQEcYGQFuZaF63nRGqWw==
X-CSE-MsgGUID: NXSoUueiTMCNdeLPkdzo3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17880185"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:00:30 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:00:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 02:00:28 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.48) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:00:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F4DZPFUTHKFWvFPkbm+/QPGTifWOswwPUbPAetpWTBlvgcbafEYhOsu7h04SWyPzWx0WhEoCQqILMr4S/Dq9PGNfUvNBEc2aR3L+ZAM2X/r4zhKtgXO0fxaEiTDEovgzCaE2TXodPurHfla5ZO9hdatSWCVZR8BsMvDGjW6/q7zIymPMH+dv0ay+m8ZF/96cmXhSySWPctHz96qYyMjEhOkvQK0pZXpJkL7lKotVtIUQnUmP/Sx65ScTQQLwqYuyksqYPty7dsCfafjnvayD433DjOQhjhzCYvPohg7AvMxOnrzDCv5qMBNEoeEwWCDp1iV0ls8fM8XipCcU+R6gIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XdKuBKLuzfv2reZ8vm8bQw1cpPgayJUc5oXM99d6cw0=;
 b=SMzULAy20cFszZ5H8Vk9b5Uf/w+5LLoHb+aadzyCk5rNZfj28uU0onqMaOrgZGUrSd7Ktcf8H/ptbrsl1cp6FiuDFCjVo5DWlES56PQI4xx5SWph5/w1vYQttDJFLfnrWie4lVMtB8whG07vcd6JqKCp3pJE+9TsBydym5vCE5j/rgJDdK49osaBBe3xbwMkqlvU77bbjNDTgm9Tx0Lx1/86yjjcdZH5HqDsyXul0jHXyS1HGSLVqOyfsM3FACbcX4VnZiv6P/b+b5xMNfaIYD6YSzY9IvWDBBNuP6y1Bs0S0Xc15Nwfrn2uzZk6MEkWfrAynK/IWKNRcprkxgU+Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by CH4PR11MB419598.namprd11.prod.outlook.com (2603:10b6:610:51d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:00:11 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%3]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 10:00:11 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Topic: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Index: AQHdjVZJAbSVSMND3Ea8Msi4s9mjkrdg/5ig
Date: Thu, 17 Dec 2026 10:00:10 +0000
Message-ID: <DM6PR11MB40107D711D91FEAE107AFAA7925D2@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216120712.124423-1-yi.l.liu@intel.com>
 <20261216120712.124423-2-yi.l.liu@intel.com>
In-Reply-To: <20261216120712.124423-2-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|CH4PR11MB419598:EE_
x-ms-office365-filtering-correlation-id: 9e0e8026-7409-49d4-70fe-08df5c2489c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261022075727099003|261009223027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: xFUZzDRAqxyjmyp2sPUEAKEo6iwyZHyIlbDHfuQhAttuwNFKMCbQrLg/wi19o3s/vOx8lBW3OSnYYdTc1xMwxTk9D3Bo/tBs9blmMqPTVp6tqFXH7bjXZ5aJcywT2TcJ9zWtm8WJCyPxvelbufLzpw4xEcw6FjAn6jXBcKfFpwPOi2jBq7UkNrBGIYHBbrjG3iC+Skf6uthjdd2c04PUqY212TM7ypGFkVvqTRXP25mJ7qvUnPSodj13//THIInKNpAR78oQYzTZ0gnaKvG/OTUgs166AtGwwNh7x2Rglc98eu3TQ/5Sh/oHEHUsLv37qVZ+1NBaypbNWe+SYe6/yds5+0hQ+TxNDUpFOwtPtf5apHOeaV2UrTWnlYQ0QJZ7p/Bz4ZyiHGbYnfzLDw2ak4cGxlRSjZQFFim+qaQWSkwe0S2rAHnrFt803ptGNsyxCxXa3nYgSAPYeKQlvcn1MT3Op2lIPnhMDH3eLqJI8CSjai04CbLMXTTzwOWk+87siXYwGIqdr/BosC6B+cRvU8zkuAYpLNgH3M5js9b3JmcZCxSXPu0PysXzPibRaycQkyrxOoHk30cB1uOUHieZNVSBgWt8RgV/TlkaE385/6rrXTykJUEbpB7zht/berQ0mAV2QOU8GsM0qveJEi8O0SBuPFf3dzmmv/IYz3tKRIcCdJUGcTbEYI6mEX+jLteWxN/ZgG2FE2qDSWJzxvBCk/Z0CT80kjOhw1/qsXP2C4Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261022075727099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?E8BOvl4i4hZ+MVEvXXLSihHgOOxOzDG1Z66qlfq17cjgq3c6jnuK0Ho9dZv0?=
 =?us-ascii?Q?RUe1bgtYhOnlajQYkqxeenEz4IIabl9q3UlvJEnzuWhByexp7ahC8gwpgvEH?=
 =?us-ascii?Q?xy+x8B+Vuaa3ufRvAOLsTZyADe1V0rMhGjbHq8C4WAlRF35CuiNnLLyQTtli?=
 =?us-ascii?Q?7meI1q1dYaPfTScKGjbC1beh0QSUeVd0qelag0/aKkSVsPOyB0vw6Ik6rxtn?=
 =?us-ascii?Q?DvUSVSYcoaIs+XzxJYbF0XwQoOUfLxXwTqSmQo5LuFD3WqrUv1EuCw/MLf2p?=
 =?us-ascii?Q?BVSOmtHFhyxp8KZ0XlyLiFIyjNBtlkinXxr8UzojMlEmHX/qa/2dtdWo1R7a?=
 =?us-ascii?Q?i8fblMwbF7Wn5ulzS0znq2EHZrU7DU1gzhwl9yHuLLCXCEHCHmSjikk0f3MX?=
 =?us-ascii?Q?hGf01dSMNMp/GV6mK+pKwyUOuAPViQ2pBpd7qHGWQR+C6S+4U2UGFQWnFHF3?=
 =?us-ascii?Q?kxZUQXHe8Gy7VbeF+5tY/ZQ6eiERYL/PYatWo6Bj9Tqej2+/3dwN+vDF5FzE?=
 =?us-ascii?Q?1dS5WUilUQTDZ4yqGKiFmwpC+cyRP7mwwot8cI8Jrnqu6bbfx8I3iT04yL4C?=
 =?us-ascii?Q?VOpPUiAMG8i3BvHYauLIT5AafPE61VA26KROcKI+hIrrcVJGg9q0O9BzHZ9Y?=
 =?us-ascii?Q?4qfx+VmMEfxLO4b9bBhd6bk/ykFr2hZRACet73+40kV1hPea16gZP6nECz3p?=
 =?us-ascii?Q?WqhNSmpD5D6t595ADogKqe9n5E7YZmv0RWlxTeBlDuoXQKH4Sx6J1Os68fRp?=
 =?us-ascii?Q?rm5+vnntMoDfcWasldIsFtR7+3S3T5GQgdIFGteECrFxoZkLsuJAZ2GkPsQC?=
 =?us-ascii?Q?jB68lZ1w0y7z6zWENkcAys5HLlaWMvjPTbXK+Ag+e9fPhhJtEGApY8U+LR0O?=
 =?us-ascii?Q?4nJzQZk+xYWtI8I79hEhXdcPTsScZNXT3WQLRWSILZ5B420yQ5kcVlq12Pyz?=
 =?us-ascii?Q?SxZ+7Pwnvt8CEOlDMOEkRbyYVj4Q7YVttxXu1Y99o4pUtVXFe60Bwhq3rE0l?=
 =?us-ascii?Q?BlIAavyUK6tChVscV6CdMLMOPEH7gWnvWiPJTSIpWLhMowQip2VCeCUssFOU?=
 =?us-ascii?Q?ya1XLgh38I9GjtEfeTiXNQ5yhc/Dt9qFL1bCrNGArPfc5irSUgGPXcKtiq9x?=
 =?us-ascii?Q?H+smdn3+Yrz7edvjUmEGnv7Z16nvwL9feOIZr3TTm3n4KCfo8vT3KFoYVOOk?=
 =?us-ascii?Q?WiE40eOz0xyZdUUh+KQFZHkxbo5KsBfGNmNSq5f+ij4+41q0uUlqOPZWoddO?=
 =?us-ascii?Q?JLf4+OiopqkRZSIlaNcQHYo+bzv/coKhRuZhH/+Nv2MximaNxqZhPGq5bhKA?=
 =?us-ascii?Q?s+xQK+yoCUKgNCyIkNZSLPrK4wpuIl07MPMVAzJGHnnI4ddnpFNzHZN7/r6+?=
 =?us-ascii?Q?EpPbbEQApsyk2V2Ox5dYHJVU+j5U6VO2oPBNQhM7Rv7lWSi3VlWZ/EiSoAo7?=
 =?us-ascii?Q?ZABMyvxUmLwojtDcgyoZtNLufItGYzunZp/3JunItP/VXHDeFDKP8OburXId?=
 =?us-ascii?Q?oFaFXB2TdIK285Bru6GNlXM++ExlN0k5Ayy34MU3rGfuItzg3PTAo3EemWjc?=
 =?us-ascii?Q?6bhPRjK8s40YNIT8n3WFFLH//3Oj75JRln++CjAaUPRO1/6XiFd8OQwaHtp8?=
 =?us-ascii?Q?Vduu0pL13HN7vWPHjNTtlHdLsrU5clebZRwbahcl/ZC3R24CCVwHB75TIWtk?=
 =?us-ascii?Q?bqpHUSCYBviUIod4s/yn3N0F02OjbvdfMuyJ0teLLspMc0nj//qqLyWS+G84?=
 =?us-ascii?Q?kjubrhRCJQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n3adRe4O8LtL/P83PWoo71sTw3sT2OAHJy82BdyPtJiBAO5DMkfAc0OEZKhmi8QVnooDESYJNmH+37OKsQc4QBu7c0j3ksEirRffMvJKaix2HpgeC5pbScUkEYS1/XhMCQvxeNuIQloaXqNLZ0Zu/i71AtFomPWWEEUdsLuT+GOrpeXuf/0bd50OWZUc+u4kfN1MS6fw/wIcefRM3tdncDUYXZtoQOA1XZKunORhvBnL6H6bqZvJRtwT3zFv8tT84DkdcuFdnP0euSxNHmZdSCGucTZOzImesx90o9xPSViPr5u4tFKwM+MKNNrRW837lBt3DTC6eeibThG1WmMfvw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e0e8026-7409-49d4-70fe-08df5c2489c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 10:00:10.9914 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cTFM73pWR3OikutWIxkS/dJ7zqA/4UF3u5bbi7Mrx83KKt4upzrbi4DMSJWLG6xll006uKy6ivzsRDjqQIqDFQgquozvQwAPt9cUUWbp9rY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB419598
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.8;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
>Subject: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as
>reserved if no FS1GP support
>
>Per the VT-d spec, the PS bit of a PDP-level First-Stage (FS) paging entry
>is Reserved (must be 0) when the implementation does not support First-
>Stage 1-GByte pages (FS1GP).
>
>s->fs1gp already controls whether VTD_CAP_FS1GP is advertised in the
>capability register, but vtd_fspte_nonzero_rsvd() never checked it: a gues=
t
>could set the PS bit at the PDP level and use a 1-GByte page even with
>fs1gp=3Doff. Treat this as a reserved-bit violation. Make the
>VTD_FPTE_LPAGE_L3_RSVD_MASK accept the s->fs1gp parameter to opt in the PS
>bit in the reserved bit mask for PDPE.
>
>Fixes: d9d32478ed45 ("intel_iommu: Introduce a property to control FS1GP
>cap bit setting")
>Suggested-by: Clement Mathieu--Drif <clement.mathieu--drif@bull.com>
>Suggested-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>

Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

Thanks
Zhenzhong

