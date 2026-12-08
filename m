Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72207606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PP9Evltm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb0pb-0004GN-AY; Tue, 08 Dec 2026 14:26:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xb0pX-0004F6-Bv; Tue, 08 Dec 2026 14:26:28 -0500
Received: from mgamail.intel.com ([198.175.65.10])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xb0pT-0006N6-SV; Tue, 08 Dec 2026 14:26:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796757984; x=1828293984;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KrJYqcfn5yyFkTpiw9ndyWcRMlJGkmgZknzbf7D8uJw=;
 b=PP9EvltmmE9j4kNePTbxmK4GyRImAdoMYK6hrxxCVtIn0ehzh9sbOt1v
 dQqc6zDojAjX3N8cjl3jDxZnbsiv6nrsFBL/NdnFohuzqTsQxYfPUujn6
 /ud8COM1OQtPpaAM+0pPITYll7JA/uigK2F03emHj02Vp3nRIU/AgHrqz
 qgoz3y/ewsPc25+cF94mp/z2OId8fq5K1Sjbwf6a7ygG7WUdZzZYNqPcs
 ZNbLb+o6G7FzEWlzvauGJrXoZm2dj2RJBu+6Kzw9HfyE1wq4jiDgIQdMZ
 qeUYXAJpXH8tMm5r6xo39Td34MfRkMz/xPeMgJ49qKFdHbsZUzzV4FYlD A==;
X-CSE-ConnectionGUID: B+DJJtNPRtWkA257ntnV3g==
X-CSE-MsgGUID: Zd/wQYhLRJe6ipA8iIrXcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5655227"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655227"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:26:18 -0800
X-CSE-ConnectionGUID: J+hUAS39TLW5DwTIDilrbg==
X-CSE-MsgGUID: bsP6wBFvTbar5dbgUtSDDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15269787"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:26:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:26:17 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 11:26:17 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:26:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XN6gGPIRlehZnjSuyXvREdXWxl160SQjkRAJXcnMr/X7LTa8wzXdgXbqkQ2kzNPzoIQMvZhkWNfGfCkDLqbt/CFiG2ISHpWidehqM0YdzXlj0DHBUwDR5KsAtKke8tUfE9wIsLGgog+N9lbOlKtMIUfuvVkMq6LxTzrd9r/3wqn/SPrQP/S2EJPR6ihilnXTMVbd1PsT23dxSaSWZkUCbQj2nK7daB6EaIS3EJnTgmmSNIh4BEpqBELRcm2zOPPHykoJ8liC0ptU3QLY5Zc8/R6OEEzZZ2RgtMdVl6MSwONP2UyB9iRHLXkIxWla7wtFiQTIZgRzlxTcgEXfh6JlxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KrJYqcfn5yyFkTpiw9ndyWcRMlJGkmgZknzbf7D8uJw=;
 b=NimbwJ+JsfOEs9Ean6v3uOYpdu20Y88LisIek8eSIk5oWQ4984uqqP0Fr22TokmSTPYsg1PevIDyRykc1FAFgdu4flIhana3FyCo2HCJa15Em5oh+chJiWNZTsoVSEM1/I0FTeW9it/N9B1/85wHnec3v8oewJJ1nq+ykrD0KIYzG3n/eGH+zaJ0UwxwVEd++BShV6Mv6HkiU3eZsqB7kLVvdAPFKV05UOKxyS/Snh9PBrXv4HmGShD/xZ1kHUURz7uCNB5FgP7918UEF90Z/u3vKFXezwH4oxTjzZ/GQ3qY0Kpdwi49V+g1rSj9K0uRFbxS2bPIjdWWCabykGZIlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com (2603:10b6:a03:44f::9)
 by DS0PR11MB6350.namprd11.prod.outlook.com (2603:10b6:8:cd::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 19:26:07 +0000
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4]) by SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 19:26:07 +0000
From: "Kim, Dongwon" <dongwon.kim@intel.com>
To: =?utf-8?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "junjie.cao@linux.dev" <junjie.cao@linux.dev>, "qemu-stable@nongnu.org"
 <qemu-stable@nongnu.org>
Subject: RE: [PATCH] usb-host: reset device state before updating endpoints
Thread-Topic: [PATCH] usb-host: reset device state before updating endpoints
Thread-Index: AQHdhoUasRhSZi71l0OZTH+ZJws/t7dSu7qAgADKEtA=
Date: Tue, 8 Dec 2026 19:26:06 +0000
Message-ID: <SJ0PR11MB6717255F7AC949CFE312E7A8FA562@SJ0PR11MB6717.namprd11.prod.outlook.com>
References: <20261207192319.624602-1-dongwon.kim@intel.com>
 <0023996c-2427-47e0-aa76-5687e97fb1e0@oss.qualcomm.com>
In-Reply-To: <0023996c-2427-47e0-aa76-5687e97fb1e0@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6717:EE_|DS0PR11MB6350:EE_
x-ms-office365-filtering-correlation-id: 0f254887-d3c5-4f82-7f86-08df55611b66
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|38070700021|10067099003|56012099006|261026140227099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261026121527099003|18002099003|22082099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: Zc5uJdkRfN+y/kqCBWPpD+IAFG6psXGEQKERUeRJcRjx6KMikKFgsNfzyuto1pXA29lqGeKvsEjIO0t7TuEQkSM6tKKmbN9COLxZ5wgyKWYgV+4wzpoI7DSN2xBRuw1B4xgSHAhd5Ylb7SZ8zvhK8OJeTDQLXVJ9oeuXql+BYvmuaFKEw/CBLG9Gh7+EbSxtnKnImDLH/LO8WRx9luxnr7F7b54rUQTMmePF+jyMm2bwPc6yn1yDxF7pAH9ls8rz0dboDNchCCwG8woJlFtT7HY7Pw/7nq2PqZnH3On0DTTb0eB+QDBWF0jsyQRRjhllQo2ufhvHUWN2mD7NmJeP9NwQo0S4oAPXX1i0Wn+WuzEDpJc/I5Ek5iTlLghdreYtuj85XB9qQ4FI3SHrbjc0yYpD3XGz1J8xDAqGwc/60lPWW6cgSPsgiRGrwH9OjfK3Jw20TRXaMXeBDPXjbqjW1Jaar2go+hrkNngx1ZmT0QIvdZFkLj6R/We3Jtw2LBPwXXeYtkohiabiTm+nOBeIhw8li75GL1lN7lAt0Way0Tlivq3Lv20nunfO9HF1Ex0E9Jz/0SIeyd7hEx3Lh+1mcOnjvyei1MDMVd3z4SHXQAqeUqDtlKEOlwSNOllIfvw3OwvSpCzKjNIxBBm2EJu9CXWjfmN96myea3tthUn1c/lOPBfSilcKwXX/CLbfJ7EUIiQAMdzNPzDpNhcLJU1O7CB3jm4OC9Vd6OmdP23khhk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB6717.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U2UwSnV1NmhwY2hSaStBWnBaZ0dSSzllZnQxWGFPdmpPdDJ4eUlUQWVFbE5E?=
 =?utf-8?B?cDZYbVZnY1A5bDNsdHN4ZXhQTG05cGZteWFFM081U01XdzhJWUtPdkk2T25R?=
 =?utf-8?B?dFgwYU5XR0NKQXlnYXgyOFVRWnB3QWtpb1BQR3VZNCtaaTRIMEc4WjRub1Yv?=
 =?utf-8?B?V2RpZ0hKNHBZVFJ0R0R2enczL2E2TGIwVFZuSzJkS2c4N0Frd29JMmZUT0t5?=
 =?utf-8?B?OUxFZnFMWWlCN2xscWFRZmpOVDcyNjlWYXpmZUhodnB3NTlpQVdvbEkwZXZB?=
 =?utf-8?B?azRaTldJNXIyMUNXWlQ2M1dBNFUyQXRYVkVjSDBlbGJjSXYvc3p6bkxlZnVQ?=
 =?utf-8?B?Wm93Vm9BdzR3aTErN3Fza3M5dDg1NGFqdm9iV002bW1VVUY1b1Zmd1NONUNh?=
 =?utf-8?B?UStaRkRDWWczeGp1eHkxdGcwYTBwUzVNc3djemcyRVBkVU5iNERqU0ErTWxo?=
 =?utf-8?B?UmphVkpBU005Wmg2Wm5uODc4QTRLZzEyQitoYU9XR21JV25BNUlxc3JmOVIy?=
 =?utf-8?B?d1JwbFliWUNnVHYrSzlwRlpHVDN2VHU1MHJ1Ujg3UDRiUWNibHdMRmZDOHVx?=
 =?utf-8?B?cEhTZGNVQThkZWhxOEtQcFdDTGRhRlE3RWR1akVtNGhPcWZ1aXN3aFB4QVE1?=
 =?utf-8?B?Y0NUeGQwdlhiZkNjemI5ZlgwTm5OQ0NUeXN6VkJzMDlKZlRaZTV1Mk9jekZY?=
 =?utf-8?B?REFvZVB2ZG8yR1V2QWRDSHNQSExzZ0psT0p2QlBjRFJrTHlwTlJxcVRPV3FL?=
 =?utf-8?B?RVVab1l1NVZrQTIyVGVLVFFVY0F2VUhNekVkMll0QUxSWEd2aTVtdXNXN0Fu?=
 =?utf-8?B?T3oyODB6U010UDVsai90SDB4VWpyaUhKTFE5MjcwNGNkVG1aUjZFaFNZTjJl?=
 =?utf-8?B?eEl4TmRaWTJYNzBDSmJqQnRXNXFmYlJZQnloOTUvWndHSW85VEFQNXh3cExB?=
 =?utf-8?B?WTFFWHlHTFhhakpUSTUwSVlmdnIrQnVsaDQ3MnhyUjZ3dHZSaHkzUVNwQVpp?=
 =?utf-8?B?TGJzMEk1NElYL3BrTWxVV0xJNzFmN3RCNXQ1VlZhUUpQR0N6Mjh2ZzRhVGh3?=
 =?utf-8?B?Y01GRy9PdTl1dU96NnEydnBLRDFmRUFYN0dHN1h5c1RCeGxrZ1R6YVdWRldD?=
 =?utf-8?B?QllvS2ozdG5nNURwQ1piN3g2ZzhuZ3BxK3BJUEVEYmdHd3ZldHpTdFBlcEpY?=
 =?utf-8?B?bEcvdmd4cUtER2pHVElTVHRCUnRxSUN6bGJXdVdITWpTTnpFRkxBUVhITEky?=
 =?utf-8?B?dHF6MFRpTjlEcTZLN2NHNlY3ODB4Z2tIVW9YdzlnZnM1MnBmUWFGSTNWTkp3?=
 =?utf-8?B?QWtHOUtIVkdPSm1sb1VlcGxteDN2RHNUVVZGWXdIVmxuSDYva3hJRkE4dXQx?=
 =?utf-8?B?ZVAzRXl4bVU5MHczTFZFeXRHYWROZGZEQVJOcEIwVk5NMG5aZ205b1owWXM2?=
 =?utf-8?B?WGc1VE95UXMzLzU5UnJocHdJaG8xc3lmeklNcU5rYWE1N0RFU21tUGNpdEFU?=
 =?utf-8?B?aENuY2ZBS2Z1VG5adUVncTFIQWpzUTF5L0h3ak9WTXRtY2dQa3VoaXl6dVhZ?=
 =?utf-8?B?aEdPQ3llYTRJTmRNYjlZVHNMZ1FlWWdkNkhYOWZjbldHdmhtMWZpSkxlaU15?=
 =?utf-8?B?alF5SzN1ZVBSV1NHQ1BsZzNxZnRLTC9VZ0ExeTgycGRyODFVcUZ2RFMxeWRl?=
 =?utf-8?B?YnMyQWc3aXZOcUpmall1eFlBQlFJbFZpU1BocmFBWTAwUysxQmdhQVZBTW1w?=
 =?utf-8?B?Mkc3Ujc5SGxDMG1YQVQzYlVReDR5SFd2ZklUWVR3Y0VZeEh2YXMwZENmVWFz?=
 =?utf-8?B?Q2NoSlJoS0swMFJiTjZyUVVzQmIrcHR5TTJiekVjcUN6TTVxRHZVWGpQdWJ4?=
 =?utf-8?B?V25mRytqM0hTS0RaUnk3WHgzaDM3LzNBSGRSRmhIVG5UYjZRMXZsWTBDTkNS?=
 =?utf-8?B?bi9Ba0pUakxKVitvZ3ZwMmxCMFE3RVVWTWhqaVFKWjJjMEk4OWsyMklDTnYx?=
 =?utf-8?B?Vzh4WUF2MzN6ckJjRk50UWR4QnhyRUZHMjBJT1kzblVCVVY1UVVSQ3lOSXVZ?=
 =?utf-8?B?SGR3ZVhtSHB4WDRZMlFzNlVvaktGYzVMdGk5Kzh0MGkwY3NPNEVqK0plY3di?=
 =?utf-8?B?ZTJzUUZ0ZnpnQm9VRnZpaURZMEhQZmNGSHhQNlZXTEpFdE05K3doNFpkRStp?=
 =?utf-8?B?N20vdWs0bjkwZG5zSTRMYW5wbk9jNVZSWnU5K2dFZjhiclBVYkh4K2pEK0hn?=
 =?utf-8?B?ejhFRkZyVmxoZjEvVVpYYUZHZjRVVGRrSzgrWnZtSGJ1RTlmS28zeUEyNmlQ?=
 =?utf-8?B?VmJBaG90Z3RHYmlXaWQ4TndJWUxqUno3YkJtYXFzaEpjbC9WRmpsZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gXClGtrg1glEkchmOo8564cw95l4FjrX5qRVY8J7pSltkEdOWZ1W8jTZRDcHH3q+eICnt+jXGnxIc8uHEsmmxV7YK4Yy2J3E6OHuGlj4uNJClGo1Nz9Lpl1WcPlL6/WFv4/SJ5wena6r1V2k1E+diGNztLzlS8CsOtwLD5Hdh4v9dX/3xKiOiNih1C5hgLIs71Q0/pXr5nDCY2YYuszmfsnVIlLXb2peoV7ovOAElllfqeu/2vpo2ewbM3NzLL/Z5/sSXNk5LDq6c+eAbrqKyiN1GdoVKrqwV+VM/BPZKYic+XRXvtrExYW99TFkSUFiG0FqTUobgsHkKeBHMq7nBQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6717.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f254887-d3c5-4f82-7f86-08df55611b66
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 19:26:06.9492 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EMZypadw39orsf3RBEeU2N1+8W1N8cy3rP0+7WN5mcHWEhFXtpojjMY5b/Cet6BhGvK6U2vvjVAgkxsqNrzt3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6350
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.10; envelope-from=dongwon.kim@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCj4gU3ViamVjdDogUmU6IFtQQVRDSF0gdXNiLWhvc3Q6IHJlc2V0IGRldmljZSBzdGF0
ZSBiZWZvcmUgdXBkYXRpbmcgZW5kcG9pbnRzDQo+IA0KPiBPbiA3LzEyLzI2IDIwOjIzLCBkb25n
d29uLmtpbUBpbnRlbC5jb20gd3JvdGU6DQo+ID4gRnJvbTogRG9uZ3dvbiBLaW0gPGRvbmd3b24u
a2ltQGludGVsLmNvbT4NCj4gPg0KPiA+IEEgdXNiLWhvc3QgZGV2aWNlIGNhbiByZXRhaW4gaXRz
IGFsdGVybmF0ZS1zZXR0aW5nIHN0YXRlIGFmdGVyIGENCj4gPiBkZXZpY2UgaXMgdW5wbHVnZ2Vk
LiBXaGVuIGFub3RoZXIgZGV2aWNlIGlzIG9wZW5lZCBvbiB0aGUgc2FtZQ0KPiA+IHVzYi1ob3N0
IGluc3RhbmNlLCBlbmRwb2ludCBwYXJzaW5nIG1heSB0aGVuIHVzZSB0aGUgc3RhbGUgc2V0dGlu
Zw0KPiA+IGFnYWluc3QgdGhlIG5ldyBkZXZpY2UncyBkZXNjcmlwdG9ycy4NCj4gPg0KPiA+IFJl
c2V0IHRoZSBkZXZpY2Ugc3RhdGUgYmVmb3JlIHVwZGF0aW5nIGVuZHBvaW50cyBvbiBvcGVuLg0K
PiANCj4gTWF5YmUgYnJpZWZseSBleHBsYWluIHdoeSB3ZSBjaG9vc2UgdG8gcmVzZXQgb24gb3Bl
biBpbnN0ZWFkIG9mIGRldGFjaD8NCg0KSSB0aGluayByZXNldCBjb3VsZCBiZSBkb25lIGluIGRl
dGFjaCBhcyB3ZWxsLiBBbmQgaXQgd29uJ3QgY2F1c2UgYW55IGZ1bmN0aW9uYWwNCmRpZmZlcmVu
Y2UuIEhvd2V2ZXIsIGhhdmluZyBpdCBpbiBvcGVuIG1ha2VzIG1vcmUgc2Vuc2UgYmVjYXVzZSBp
dCBndWFyYW50ZWVzDQpjbGVhbiBzdGF0ZSBmcm9tIHRoZSBiZWdpbm5pbmcuIERvIHlvdSBzZWUg
YW55IG90aGVyIHJlYXNvbiB0aGF0IEkgYW0gbWlzc2luZw0KaGVyZSB0aGF0IHNob3VsZCBiZSBj
YXB0dXJlZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2U/DQoNCj4gDQo+ID4gU2hhcmUgdGhlDQo+ID4g
cmVzZXQgaGVscGVyIHdpdGggaW50ZXJmYWNlIGNsYWltaW5nIHNvIGJvdGggcGF0aHMgY2xlYXIg
dGhlIHNhbWUNCj4gPiBzdGF0ZS4NCj4gPg0KPiA+IENjOiBxZW11LXN0YWJsZUBub25nbnUub3Jn
DQo+IA0KPiBGaXhlczogMmIyMzI1ZmY2NDkxICgidXNlIGxpYnVzYiBmb3IgdXNiLWhvc3QiKQ0K
PiANCj4gPiBSZXNvbHZlczogaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0v
aXNzdWVzLzMxODkNCj4gPiBTdWdnZXN0ZWQtYnk6IEp1bmppZSBDYW8gPGp1bmppZS5jYW9AbGlu
dXguZGV2Pg0KPiA+IFNpZ25lZC1vZmYtYnk6IERvbmd3b24gS2ltIDxkb25nd29uLmtpbUBpbnRl
bC5jb20+DQo+ID4gLS0tDQo+ID4gICBody91c2IvaG9zdC1saWJ1c2IuYyB8IDE4ICsrKysrKysr
KysrKystLS0tLQ0KPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pDQo+IA0KPiBSZXZpZXdlZC1ieTogUGhpbGlwcGUgTWF0aGlldS1EYXVkw6kgPHBo
aWxtZEBvc3MucXVhbGNvbW0uY29tPg0KDQpSZWdhcmRzLA0KRFcNCg==

