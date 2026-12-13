Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76301606A338
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=ZW7Lj81g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcn3r-0000gL-Uy; Sun, 13 Dec 2026 12:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xcn3q-0000gC-AK
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 12:08:34 -0500
Received: from smarthost2.eviden.com ([80.78.11.83])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xcn3n-0003tG-J8
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 12:08:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1797181711; x=1828717711;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=IDO2iemHzls2a/8TtHRdEP8BFKsmAJyyGAzifXOq6Jk=;
 b=ZW7Lj81g3JZlUuo43P9TWdOzpbP4k/8n/ZWEP3RBX4W+FDVaxpa7Xl9g
 AzzT+yaHVtqw5DfsIg/JcCzWwj0heJYTMoRL9jNg4CmRV3Xz4xpFJQo+R
 wRrZlrnCr39wLtXp2IVbx/HkVJWg/43av8hlYYcOzIOrHWF3rcdh6b0De
 nyWmhRl5KHWJ1/Eg0f+bRP2uwXhnHypkt3lr51PpJ9OUtzkIs2iS+gwtN
 NmpCBdZW3jWQWg/NcnspJQRZBI4cf6xuS0v/vyxw4t9qjsy/fU+o4NItK
 nh72+btdqi+ut0qiGAgcLoZjGnxFJl0dLuiUWPaZ1PhYUY9y1YdjhiREb g==;
X-CSE-ConnectionGUID: 8oOipnFNS0e1txdj+VJINg==
X-CSE-MsgGUID: V0GOv/moRfuQwUEjtwU3fA==
IronPort-SDR: 6b1ed10c_gNpx0lTK5v6yt8tcwMxpHt6LtcLJXc1bzCxOBKIapnxNn9D
 du+/0vB1YN5+ZtVTE/x/2o5jpaRb96at5EUnQSA==
X-IronPort-AV: E=Sophos;i="6.29,98,1794870000"; 
   d="scan'208";a="49344407"
X-MGA-submission: =?us-ascii?q?MDEamrucdlOgnEjSmKTYOOFCY2+PZ91aX0kofP?=
 =?us-ascii?q?FHlLGwPhjZWT+TLsuHe/gvhR35HKc2rMDJIiwkim/htiTY5x0c0HIivZ?=
 =?us-ascii?q?rVmFNkwZSHohb2b9U04wjWDHiDCJ51qhe43xlxKuKDNcOexZ1FDAbUNX?=
 =?us-ascii?q?7xtEaH9FpmNh0OjhSWNzq54w=3D=3D?=
Received: from mail-westeuropeazon11010000.outbound.protection.outlook.com
 (HELO AM0PR83CU005.outbound.protection.outlook.com) ([52.101.69.0])
 by smarthost2.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 13 Dec 2026 18:08:28 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p6viNH85fnXXbpGj7X9WDX4j8qugcMIEoRKxGvbpdIgdEO/EKI6RStuZ1TlvgcCkqynm0ZZwnz8mfiFRThPX2bjiVlup7z6cp/TvbAxD0MhufIIUcerJUvxUi55h6PZjPisIF6Eofq8az0yc+GThvXNQT6DFxNj4nNP8YA6N3Pp23PmwfySOKyAF18UaB3LQ/Tpn+sYaA7yDHuT06Fpnm7fIiZchkZWp25oFq6LXvo8eZfVu4aUdwnliti0ubCKLEdmIwBjw4R87W6TtmiJC2yzRXBjzReWsikHeftwIkvDnNiP5Kehe5yTfv2FpKumHoL63stxSYzO7BaNYxk+/+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IDO2iemHzls2a/8TtHRdEP8BFKsmAJyyGAzifXOq6Jk=;
 b=nXU1JPbAKaeUrRWvCnhFPl0i0lVMo71KtOSln/NdvbF+4/1sWEt5a7otoZi4JXfBT0kq1RLZ0epquRmp/TA+DrFIwJejM3VTzcfIbM47qI7oXkVLm1Fw0U3S+eFBPAp7kNFPvIvK+nq6sitorSDhcK25etuN6jvB+Q/FFFt/qobHYmYemqY+rhcv3Lj4YrdXHCp3rpxyFve94bsC97mjdgDPrZPXEf7RAXCixCUrKynbDhhIp1yDUmx3/zoVAbNqb5Ebg5kpJtVoZlS/R7Cxo+PP1QXS9V8TMnVx3HOntwh4/wYeCb1c5cd8+mffvz//YeROrSf2zaJU0TdXyqaPSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com (2603:10a6:20b:24b::7)
 by DBBPR07MB7450.eurprd07.prod.outlook.com with HTTP via P2P;
 Sun, 13 Dec 2026 17:08:25 +0000
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf]) by AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf%6]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 17:08:25 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Yi Liu <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "zhenzhong.duan@intel.com" <zhenzhong.duan@intel.com>
Subject: Re: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Topic: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Index: AQHdiw+ug21SbRA7pUOcrhvjtHYG2LdbMwGA
Date: Sun, 13 Dec 2026 17:08:25 +0000
Message-ID: <371834b8c79de2d3abe7d73213c68249d7d1c113.camel@bull.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
 <20261213143639.60795-2-yi.l.liu@intel.com>
In-Reply-To: <20261213143639.60795-2-yi.l.liu@intel.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: AM8PR07MB7602:EE_|DBBPR07MB7450:EE_
x-ms-publictraffictype: Email
client-request-id: a6410c3f-d570-46d6-beb2-4a249e6f5337
request-id: 457d8358-0ca0-4c7d-5a13-08df593bb32d
x-ms-office365-filtering-correlation-id: 457d8358-0ca0-4c7d-5a13-08df593bb32d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|11063799006|4143699003|56012099006|38070700021|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: OCD6wq3eU/RdunzDZ0c/CALj7fF9HPsLGw15thXKi541+uUtBztwf234cH7003cSbdABDjRiYnaYbsIT2TyA9r04eGIcM+tQNgS/JpoEBDJBClo1x2++16npFzlVg/ZoutdZ39H9GxBeJgEPTBCllQmL0l2FSaBVSQhzXFhxoceMhsT2TmU3FiWVEXOTpTv/RuFVoNWeCwI0r8ycCE6NlQr6HBr3sw2bIB9c834+dPAuKN5Up9jH/0wFOS2Ipewss+DguA94iVBiySshBO3XxNxRyWYN7XOVJ5G8r2ZDTQisjzc/ibfOv8g2q8dEG54SEayLV5CWmsbVibtX7PfQJZcm4TJX0ZKyE0oQUssHGg7gudfvUJXk8GaQUwqW+Y/52hFJkAZhOhtqRUbdMhU6KbccxiUnlFV+3TGqnue+4x0zuAlote9LeCcADsMUlK3XeMJqfK27+ljOKkKRmKCMKAGT8VtrP6AInd+tyzqX+x4iEJsWIKcFxwYars4c2S44TXW8n4Zh6I1vPGvM6ts3ZsCS3xooD2M2PxGxIK1pec4vitB9Jazu2CozMlHWMOZNXmSG5VoLZzCdUpLaHShsnDqvQp5OyxSJYNW/xXgLZZefdL+xoGnJ+0B5h/PlPstXq56SGt7lnAQ1oiWuiDqL9UOWmuL3KqZCXJ+QHwzdNUk+CKV3nfW4ttdsMQATYbYqblpxZt7cagDzC5lN33cAeg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bGl2by9JUkJCenFYcmJRWS9vOUxlelROT3JmR1VMK3JMQmFNUXF3amFlT1Rl?=
 =?utf-8?B?NkpoVmI5VXlHdzJERkxGYlFSS29wSC9kaDVJQVhxRjgydFIxbFJNcWVFc1Y3?=
 =?utf-8?B?UVFLbFIrelVha0UwUkJMeWd3dGVDbDlEd0EwMTRsZnMyVDhkT1dDZTJEdmNU?=
 =?utf-8?B?cldUQ3dPSDN2cFp6RTlLeXFMeDM0K01teVpNWWs0dGY4U2U0TlpFc3ViTllw?=
 =?utf-8?B?VlAyVm1zbDc4VVd1QWNFa3lqYXM5bkMxRDZQQURiSnRoK1kybFQ2ZWhKVFUx?=
 =?utf-8?B?OXZwb3VoSHdaSUUvZ2Z3eGpLVnBKS3JhT0c1OURTZ0VlN0JFa2ROQjNhSXFO?=
 =?utf-8?B?NHVtOWd2cmJvY2tYODhlWFRkRW5nME1RSGR2c0ZyLzhvd21VRlFQb01zRjNQ?=
 =?utf-8?B?ck1QbmROcW1IQmZSNEgvMW9qM2d3M1lBRnRENkRlU3g2Nm1IdENlZVYzRTk2?=
 =?utf-8?B?cDM0UWlidXROSzZDVC9KVkdpcmJ1S3hYeXRkaGVmNFdrb240bFNFQk15aDhW?=
 =?utf-8?B?OGE3K3J6SHZDdzlJWlRtdlcxY2NZdHlUM09IYVpHZk1jK0dXVGlGZ09xWS9x?=
 =?utf-8?B?VG1aUWpHWmVpWm9YZWdLVU12R080b2VkeVlhV21ELzFJcThHdXJLcTd4Qm9K?=
 =?utf-8?B?eEpzTWJFUkZrL0JPYnh1MEtkbk5tVWVyTW11NzRJdmJwdmx6eTRQeDBiNTZD?=
 =?utf-8?B?ZGkra3BpMHphL2pxd0N2UDJxWlQ2eXNTeC9oYlZmSnFXMHI4Z084Z1F6bVVD?=
 =?utf-8?B?N202QjgzVzk2TWM4bm5nblhUZDluZmdLNjZDWnZ2MHAzVDhOekdWTkNhNnhX?=
 =?utf-8?B?UTg1WFZTT0ZIYzN4OTBndFFJaG9Fam90bkJmOUtzbG1wR3A3WkkyRmh6ZHAv?=
 =?utf-8?B?d0VpQzhnUXA3MUh4ejdGdXhjWE9SNERRdlRLUDEzdUNuMEdtWjA3RlBBQUVx?=
 =?utf-8?B?a3BkK0tkZzd0TmhQWWdOSUlYQ3B5cVZVcVpHYVk0djJacnpQN0RtQlAvd0Q1?=
 =?utf-8?B?aGcwZDhoaUZMRzN2ZnI3Sk8ybWdpUWsvUFN2ZFlqNWFSVE12M0RZNCtYRTlX?=
 =?utf-8?B?MTEreUk2dTdSVHhzQWQxbjVKb1pvS2lnUTBmK1RvL2Z4NHo4WFBtY3lOeUpF?=
 =?utf-8?B?MVQvUUFoOW5vTmdnbGZDUUJhbjZNT3J6MWp1UmpyczVTK1lJYURVcU4zUGhh?=
 =?utf-8?B?S2U1VVBLNzJJRDFjVklVTzR5RVNPN3dnZ3hOem5PY2FaRzFQZE5BekpITVE4?=
 =?utf-8?B?Y2wrZUx0a3hsK0xaYThpd3JRcEtZeXBCNjVBdnBzTkxHME93RVVnVXloaXBZ?=
 =?utf-8?B?NlgvU1FhbnVRNDA4RGkvZEQ5dVRwcFBHWndzZ2I1dE82Q2t5cjdNMnhhaVgz?=
 =?utf-8?B?NDZuR2FaSEExUGlpZHVEVk1PNVRZWklHUFhPUU9wSldtdzFMVDhIbUZCL3gw?=
 =?utf-8?B?OUFRNGFKSVFGNnJSY2EvOWVtWlNGL0dYRjB2T09HZ2gwS1RXMGhnTHJoQ0hW?=
 =?utf-8?B?djd3a2NqcVpPRVdDTVJMbGRjMjg4YzNFejduUERFZVpoUmsyNG1zQzFFUkNE?=
 =?utf-8?B?RVZJbndZVXJLc0REVko4NFAxbTZaU1dYY2hNTDBBaGRhYnNjUDJoV1ZTWlJj?=
 =?utf-8?B?aTZYaEdTMTJzWTBKZGd5eWZZWnltV1FyUTZ5NHVuUkE4TWtvWGxrK1pPamds?=
 =?utf-8?B?TVNLaXh1V0ptVTZQdDYvZHlDVGFUZWFmdHlSMFppckpaWEx4WHdUbHM1MTRI?=
 =?utf-8?B?S0tDdElncTZpaTFZL2NqWm5XRDNJY2M1Mm1HWDZoRkRnd285c2hSekF2c3FO?=
 =?utf-8?B?aE5NMmR4ck9iSHZ0aExOL05OMjlPaTNERDRrbzNNSk92cGkxcXozbkVUejIr?=
 =?utf-8?B?K0NTNkNGT1RMeXpBMVY4YW5nN3FOV2lzZDczZTZINGI2eUNrcmtFWHNVaU56?=
 =?utf-8?B?KzRvMU10YzV0dVQrNXpNWklVck9DMSs2UlVlbERXdEw2WEQ4N2ZVQ2lwWEIv?=
 =?utf-8?B?dUsvT0FBaS81RnBoZzhJR0hUNElzbjJ2aHBoSXk2ODdyeFg0STNQNWRyZ2Ro?=
 =?utf-8?B?ck91WUx1dzNWQmhlcGtiQWN1MjF2cVRmbnNNN1M0Rzg5OWl5Q1YrdDZkbHlC?=
 =?utf-8?B?RU5kQmRRaTF6R0NiZncyOTkzSzV3MC9zbFhUSktYb0xOY25OdFF4MHZPdmI1?=
 =?utf-8?B?OS9xemtJY1RPY3owSFA5TDVUclUrZDladWFRU1dDYVZXWnNPblIrZWEzK1NN?=
 =?utf-8?B?QUhlMVdMUWNadkRXc1B5YStHd2RIMmx5cU1QZm5TQTRhMFc5K0kxOWNsZGl4?=
 =?utf-8?B?aGxNQnp5Rk1MN2FyZ1FiY0xVS1VXYmY5cmtTbUhGZ2xESUFpdDBMZTFOVDJ2?=
 =?utf-8?Q?fKivbdABGX7DiAFU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E3E5F12E0ACDA74B8A73AAE1860C1D74@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: T3gOzredHkv8RZNMSzfgeAqcq/u8zTRnOuJso0dHUgdHJCD8K4tXSGwMiMuLA9Mj+XdwtXfiH7j0h8o0aaJBkHYdTg7UBowDOS4EYsba53c84FOGPj8mVWStG3PIlsx32qpA78Q1e7MuC+Q6JSIl6NUozTRhUjgGjTQIBKQ5bCA7gnXwLAgqHMpwEq6YAbC8zPqdJiFs5h7tQxTMSV7isA0bg+xc4Ia5o46kMqIyHf0GZy1JoO8SJYl6yzFNYhnczHDjlKiAL56Frt3qgtfxdkE1HYdrHg02FazldtWt31YOJ/1G/CAe5oIcKIFSjiOx5Fsj5MuAwPRuAPD3a1BLyw==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8PR07MB7602.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 457d8358-0ca0-4c7d-5a13-08df593bb32d
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:08:25.3675 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tDsqeuM8stZX2CWTbRVsj8CTywPiQYElgl3IeEGvTKytjvvXvc9FgQVx3y9lt5ddVNnh+tUYwdXK86QHbET6Py8hqfy2vRmNIh+y0vp+Rpc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR07MB7450
Received-SPF: pass client-ip=80.78.11.83;
 envelope-from=clement.mathieu--drif@bull.com; helo=smarthost2.eviden.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWksDQoNCldoeSBkb24ndCB3ZSBzZXQgdGhlIGJpdCBpbiB2dGRfZnB0ZV9yc3ZkX2xhcmdl
WzNdPyAgDQpJcyB0aGVyZSBhIHJlYXNvbiBJIG1pc3NlZD8NCg0KY21kDQoNCk9uIFN1biwgMjAy
Ni0xMi0xMyBhdCAwNzozNiAtMDcwMCwgWWkgTGl1IHdyb3RlOg0KPiBDYXV0aW9uOiBFeHRlcm5h
bCBlbWFpbC4gRG8gbm90IG9wZW4gYXR0YWNobWVudHMgb3IgY2xpY2sgbGlua3MsIHVubGVzcyB0
aGlzIGVtYWlsIGNvbWVzIGZyb20gYSBrbm93biBzZW5kZXIgYW5kIHlvdSBrbm93IHRoZSBjb250
ZW50IGlzIHNhZmUuDQo+IA0KPiANCj4gUGVyIHRoZSBWVC1kIHNwZWMsIHRoZSBQUyBiaXQgb2Yg
YSBQRFAtbGV2ZWwgRmlyc3QtU3RhZ2UgKEZTKSBwYWdpbmcgIA0KPiBlbnRyeSBpcyBSZXNlcnZl
ZCAobXVzdCBiZSAwKSB3aGVuIHRoZSBpbXBsZW1lbnRhdGlvbiBkb2VzIG5vdCBzdXBwb3J0ICAN
Cj4gRmlyc3QtU3RhZ2UgMS1HQnl0ZSBwYWdlcyAoRlMxR1ApLg0KPiANCj4gcy0+ZnMxZ3AgYWxy
ZWFkeSBjb250cm9scyB3aGV0aGVyIFZURF9DQVBfRlMxR1AgaXMgYWR2ZXJ0aXNlZCBpbiB0aGUg
IA0KPiBjYXBhYmlsaXR5IHJlZ2lzdGVyLCBidXQgdnRkX2ZzcHRlX25vbnplcm9fcnN2ZCgpIG5l
dmVyIGNoZWNrZWQgaXQ6IGEgIA0KPiBndWVzdCBjb3VsZCBzZXQgdGhlIFBTIGJpdCBhdCB0aGUg
UERQIGxldmVsIGFuZCB1c2UgYSAxLUdCeXRlIHBhZ2UgIA0KPiBldmVuIHdpdGggZnMxZ3A9b2Zm
LiBUcmVhdCB0aGlzIGFzIGEgcmVzZXJ2ZWQtYml0IHZpb2xhdGlvbi4NCj4gDQo+IEZpeGVzOiBk
OWQzMjQ3OGVkNDUgKCJpbnRlbF9pb21tdTogSW50cm9kdWNlIGEgcHJvcGVydHkgdG8gY29udHJv
bCBGUzFHUCBjYXAgYml0IHNldHRpbmciKSAgDQo+IFNpZ25lZC1vZmYtYnk6IFlpIExpdSA8W3lp
LmwubGl1QGludGVsLmNvbV0obWFpbHRvOnlpLmwubGl1QGludGVsLmNvbSk+ICANCj4gLS0tICAN
Cj4gwqBody9pMzg2L2ludGVsX2lvbW11LmMgfCA5ICsrKysrKystLSAgDQo+IMKgMSBmaWxlIGNo
YW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQg
YS9ody9pMzg2L2ludGVsX2lvbW11LmMgYi9ody9pMzg2L2ludGVsX2lvbW11LmMgIA0KPiBpbmRl
eCAwMWJlZmFkOWE1Li5kZjJmZDZmZjBkIDEwMDY0NCAgDQo+IC0tLSBhL2h3L2kzODYvaW50ZWxf
aW9tbXUuYyAgDQo+ICsrKyBiL2h3L2kzODYvaW50ZWxfaW9tbXUuYyAgDQo+IEBAIC0xOTMzLDcg
KzE5MzMsOCBAQCBzdGF0aWMgYm9vbCB2dGRfdHJ5X2VuYWJsZV9wdF9mYXN0X3BhdGgoSW50ZWxJ
T01NVVN0YXRlICpzLCAgDQo+IMKgc3RhdGljIHVpbnQ2NF90IHZ0ZF9mcHRlX3JzdmRbVlREX0ZQ
VEVfUlNWRF9MRU5dOyAgDQo+IMKgc3RhdGljIHVpbnQ2NF90IHZ0ZF9mcHRlX3JzdmRfbGFyZ2Vb
VlREX0ZQVEVfUlNWRF9MRU5dOw0KPiANCj4gLXN0YXRpYyBib29sIHZ0ZF9mc3B0ZV9ub256ZXJv
X3JzdmQodWludDY0X3QgZnNwdGUsIHVpbnQzMl90IGxldmVsKSAgDQo+ICtzdGF0aWMgYm9vbCB2
dGRfZnNwdGVfbm9uemVyb19yc3ZkKEludGVsSU9NTVVTdGF0ZSAqcywgdWludDY0X3QgZnNwdGUs
ICANCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIHVpbnQzMl90IGxldmVsKSAgDQo+IMKgeyAgDQo+IMKgwqDCoMKg
IHVpbnQ2NF90IHJzdmRfbWFzazsNCj4gDQo+IEBAIC0xOTUwLDYgKzE5NTEsMTAgQEAgc3RhdGlj
IGJvb2wgdnRkX2ZzcHRlX25vbnplcm9fcnN2ZCh1aW50NjRfdCBmc3B0ZSwgdWludDMyX3QgbGV2
ZWwpDQo+IA0KPiDCoMKgwqDCoCBpZiAoKGxldmVsID09IFZURF9QRF9MRVZFTCB8fCBsZXZlbCA9
PSBWVERfUERQX0xFVkVMKSAmJiAgDQo+IMKgwqDCoMKgwqDCoMKgwqAgKGZzcHRlICYgVlREX1BU
X1BBR0VfU0laRV9NQVNLKSkgeyAgDQo+ICvCoMKgwqDCoMKgwqDCoCBpZiAobGV2ZWwgPT0gVlRE
X1BEUF9MRVZFTCAmJiAhcy0+ZnMxZ3ApIHsgIA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBy
ZXR1cm4gdHJ1ZTsgIA0KPiArwqDCoMKgwqDCoMKgwqAgfSAgDQo+ICsgIA0KPiDCoMKgwqDCoMKg
wqDCoMKgIC8qIGxhcmdlIHBhZ2UgKi8gIA0KPiDCoMKgwqDCoMKgwqDCoMKgIHJzdmRfbWFzayA9
IHZ0ZF9mcHRlX3JzdmRfbGFyZ2VbbGV2ZWxdOyAgDQo+IMKgwqDCoMKgIH0gZWxzZSB7ICANCj4g
QEAgLTIwNDcsNyArMjA1Miw3IEBAIHN0YXRpYyBpbnQgdnRkX2lvdmFfdG9fZnNwdGUoSW50ZWxJ
T01NVVN0YXRlICpzLCBWVERDb250ZXh0RW50cnkgKmNlLCAgDQo+IMKgwqDCoMKgwqDCoMKgwqAg
aWYgKGlzX3dyaXRlICYmICEoZnNwdGUgJiBWVERfRlNfUlcpICYmIGlvbW11X2lkeCAhPSBWVERf
SURYX0FUUykgeyAgDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gLVZURF9GUl9T
TV9XUklURTsgIA0KPiDCoMKgwqDCoMKgwqDCoMKgIH0gIA0KPiAtwqDCoMKgwqDCoMKgwqAgaWYg
KHZ0ZF9mc3B0ZV9ub256ZXJvX3JzdmQoZnNwdGUsICpmc3B0ZV9sZXZlbCkpIHsgIA0KPiArwqDC
oMKgwqDCoMKgwqAgaWYgKHZ0ZF9mc3B0ZV9ub256ZXJvX3JzdmQocywgZnNwdGUsICpmc3B0ZV9s
ZXZlbCkpIHsgIA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZXJyb3JfcmVwb3J0X29uY2Uo
IiVzOiBkZXRlY3RlZCBmc3B0ZSByZXNlcnZlZCBub24temVybyAiICANCj4gwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJpb3ZhPTB4
JSIgUFJJeDY0ICIsIGxldmVsPTB4JSIgUFJJeDMyICANCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJmc3B0ZT0weCUiIFBSSXg2
NCAiLCBwYXNpZD0weCUiIFBSSVgzMiAiKSIsICANCj4gLS0gIA0KPiAyLjQzLjANCj4g

