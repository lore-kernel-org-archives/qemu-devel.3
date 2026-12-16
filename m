Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666D1606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=j/Lgj7ea
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoEF-0006Lm-PB; Wed, 16 Dec 2026 07:35:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xdoED-0006Jh-JW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:35:29 -0500
Received: from smarthost2.eviden.com ([80.78.11.83])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xdoEB-0006xe-9a
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:35:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1797424527; x=1828960527;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=gIduHFDQdeqdGesr3bR4QvaFvTKAbJlQ6RS1aGphQes=;
 b=j/Lgj7ea78Uilxuzha5QCm18oUCXbB6LaDMcnQM14rboPIsu5vio84J/
 CCpe/5sOLHcaKAKOwpkI4nMIFEukYnd57DqZrKr8EuPI+NM4cEBjOKgyn
 crcVe4+kGyKqUo836lUYc2unAUc8egoc536tpvyQJWQs4OUphC9PwTapp
 dLDUQY8TssN9B/nlzBfNSrEDK/C4BOfZA8+M0lHyKKQEXQrOyKXhhxk8R
 1bKurYw/yRLSNiEJ1GthNlswi6SojEnHnjlopT34/cg3Uj31QydqTeYdL
 Wn1W2mem1FiATSQ2s36A7Y4JSDRul/gnNB5vK/Hv2Ns5VMU75q10q9Zlf w==;
X-CSE-ConnectionGUID: aHtSyKaTTJCHdkUWd8b3IA==
X-CSE-MsgGUID: zX5b2WNITTmYF67nfYv9nw==
IronPort-SDR: 6b228588_FZBD4XExwdWBlkRRkC1LgTN6kbaHKow+GdK9gKyjaanaA2w
 IhgJ5/25JmAk8zdJS6SKm0UMUZi3/WjTs9rUF5Q==
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; d="scan'208";a="49366207"
X-MGA-submission: =?us-ascii?q?MDHtZs8b0l3dAroQ7WTsGxWRNKsB5afljdK2bi?=
 =?us-ascii?q?hDVxQCutWGyu0kBh389GXd96c2zSW5gl9M3QRIfp8l4UJyLx1NRwIyUC?=
 =?us-ascii?q?g7AyAmtuiOjcwsZHpQmy29ENu/b0lYzQXJg2VrMKuLtlArD9IH2/0UK8?=
 =?us-ascii?q?Kg2DMf5iwKdxWNl+Fi1j1/wg=3D=3D?=
Received: from mail-francesouthazon11011030.outbound.protection.outlook.com
 (HELO MRWPR03CU001.outbound.protection.outlook.com) ([40.107.130.30])
 by smarthost2.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 16 Dec 2026 13:35:20 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qxe3JFoSEoBAEYZniawfmlArxAIVtemry/lDRuPRi9ZbJ4feJJPEAJ/3roKh4YbghlfqFVsHHXDMw47Q2VpJ3u4rQYiKU1Uy/ddVbCOhEDzQB+3PBJpRgtnT13zrRi2VwAOEkGIpMwrim/VhOWp5qgXZaJqLHt5XItsGhiS+Xu4EBqJ6+g5Okzf/XXXgr4Hi177djWlQR8yK0Zfyg0wftADYscdb5kuCiYKByRZOf7kJ9SWyHZvR9JOAA7UaWpFtu5bzzSD4tibb4ZspQ1fu1Rnofk0t7nQaXNCsUgtp1BWcMExky9EzFFt35+tMUTiCVr3QBbIVfjvcU4+zO6HSfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gIduHFDQdeqdGesr3bR4QvaFvTKAbJlQ6RS1aGphQes=;
 b=AEgW/jxiZBbHTumuZhSpoUSMD3a2DC22SIv6uG+kg6GwCPyZKzNkBYwrMu/+gWKK7hjgDb2N5prYygZgytjvhSIWAJHKcsLm7/8ACG2XRV/W5N4cjW89/uitXE4cGiDYymq9Vb3CqGL7fm3ECSMptj46bYEtRdT9J4LuTxOqfUS/knSaKa2x7C3z4FxLsmeRUFWFuPPBwLwFPdBxv218xC14f+MgHYwvutRkH820D97VpJz/R/5IbPcOVOjxWvPgOWsKLSFV55YXN9/e8AyMTIxl4/3IYxlRGGFRcZzEjb0e7wo81NuUCqKo9m8MeOcDu4pFo1SUhFIy6JiTAwqNFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com (2603:10a6:20b:24b::7)
 by GV4PR07MB11315.eurprd07.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 12:35:14 +0000
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf]) by AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:35:14 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Yi Liu <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "zhenzhong.duan@intel.com" <zhenzhong.duan@intel.com>
Subject: Re: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Topic: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as
 reserved if no FS1GP support
Thread-Index: AQHdjVaQaFmZ9AsnyEKeAoPtXfEYhLdfmR4A
Date: Wed, 16 Dec 2026 12:35:14 +0000
Message-ID: <47ee7709182639435079c243e1550e1c88fa6ee2.camel@bull.com>
References: <20261216120712.124423-1-yi.l.liu@intel.com>
 <20261216120712.124423-2-yi.l.liu@intel.com>
In-Reply-To: <20261216120712.124423-2-yi.l.liu@intel.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: AM8PR07MB7602:EE_|GV4PR07MB11315:EE_
x-ms-publictraffictype: Email
client-request-id: fa2d274d-cc53-4c14-b9ea-cfb0fef63556
request-id: 0834e34c-b21b-4aec-7cf8-08df5b7108c0
x-ms-office365-filtering-correlation-id: 0834e34c-b21b-4aec-7cf8-08df5b7108c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|56012099006|38070700021|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: bfOQTp0tO82gKo8YY10kN42BpHmKOld4kTQcmA8d4gSHDlU5ZRDCflXvEe/cI61shyjY7Czhp8rVJu4AoLpMKa8roxLI+1Fk31elGKQFPs4vN1Y0G9JtEzzEjYa38NOy1yCUjnkf9PbswbRE4nz2EwwHWlH6JqY7vFgKcxYMxY9/OvsdoVGAMJVJY5vmr+4lbhpf+psHg1968LJLVkfAVrginwhxJI9hSlTtpSxOZHlQeylzeieNwE8SlXv4K1BS7o13Wf+XyMlWT59/9dIvDLkepcPdRruVGNn1LB3MmxvacL2MHm70Dc1ztZDpZrbz5apXBgBVKpxarL3ieDh5yj4w9SHnnGRL0PVWaeIuYvdazm2A3HZ0IptAl6QWmdFmbDrtbEQywAaqrDzPMtjXntLX8MuQnuwbJyPyjsjLnNkjHFIDVzaQHXwkJBGMDbz7nMdOEXkAaM96lD6LrJGZeM+WsCtWy8RweTLITvhI3sCJxt7dx2Bif80Rm/ohZJ04wQV+jAVl5BaT+6gVdqbuHU38H9KIymoIDKHhw5xDivzlGP52utOTBQRisM2jmONZ0JVWyMNdydxbTjSjpcoTczNElK0h+dWVfQeWAI1jVjVqgm2zy6QNtCj9nh+3XGYoWbYLrt9Ht5qwpAuCs6tVTgJM3zmDWNBhH0cyjLjqaP9n1JcGKUZVtoktLjft96tnMUPU8tOXLOLSlZhmTEEUGA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TjFPemtKbG53cXp5dmduaThtamsxU2RXbFpsK1B0ZG1iWFJiUXpOR3BTaFRp?=
 =?utf-8?B?SUdpODR6Q1FZR1V0RzBLYXAzeXBCdkdhajFtclI5U25ybnVxb3E1dHp5dlpT?=
 =?utf-8?B?am0xOURnOVBhckhib0lDTEZLWkkrZXNIcWgvcXluQTQzT1cra2ZGc20zN0gv?=
 =?utf-8?B?bWY2aFZ0Tys0NWhOaUcrb0dXUmNydlU0cndDbmVCZVd0SXgwcEdpQnZ6Y0U1?=
 =?utf-8?B?ZDl5WmxrNXViRk01K0Y5TnQ3RjVwTk1rT1pnbjNGNWZ0eE9NR3hSdjFNeGNC?=
 =?utf-8?B?RGhLR2tyK1duRk1UeWlTUVUyWldDNGxvMzEwM2dzbmo2dUdyQUFCSWc2RDB0?=
 =?utf-8?B?bUcrTEJBTENBL3ZpdGJrTFAxdTdFdFdyLzgzRVh1c3p2cDcvMWJQSkNHUWpI?=
 =?utf-8?B?Q0NEYnhUVHlaQUYyek55TCs3ZWRCQTN5TFNYeW0vbTFGMzFXS2hmenVMR0hp?=
 =?utf-8?B?cCtQelJDSVhhMWxEU2ovYW1kM2ZVR1hrRzZkaGlZQjdmVGs2K20vNENGMWJH?=
 =?utf-8?B?T1dHV0phRys0bUJnMDVjRGRaQ2lDN3ZEejJEeXRXamxGZjErako2blQrVUlP?=
 =?utf-8?B?RTUzSWt4Tkh3ZUh3SmpBSUdnOFVlUjlKcGZNalMyS1dTRXVzUEVaVFBGTXMw?=
 =?utf-8?B?VE9vY3FtUDNOQlpraldZUkRKRmhTYVViU2tiUlJld1l2RWZGRTdxUW5YeUxp?=
 =?utf-8?B?aTBNWk5XVUhYRlJiUXQrYTVZUFJPZE5TVHpralhJN1JPcWdIWDBuU3lycGly?=
 =?utf-8?B?aHZJOHk3QkVRRGdVNjVzR0psU3JPVzlwWThIcmVkZW9ibU9ia29ZdzdFS1c1?=
 =?utf-8?B?MmJWRm5jbHBzUGtpbGZ4WjEwQkdGa3BSa3B1Q2M0aEJVQkZGbWFQNC9zSHJz?=
 =?utf-8?B?VFJDaDlIWHdoUUw4c1RzeVNvLzFhTnZSNnJTREZxdFM1SHNQMStkQ0h6NTh5?=
 =?utf-8?B?UjZlTzVPTkRJbEdBb2IwdDY2UEMzU0FES2o1cGtPcFFvQVJmSmtZV0pMaHVp?=
 =?utf-8?B?UHZsSUtvaThySUdqREJzSFlzUzVobzFBNlZ2eHgvOTJPS0lnVi80b3U2bW1m?=
 =?utf-8?B?NVdRKzJIS0JOQmtkdEVuaFhjTkY4WWpXdEdiNTA1emhseWJhd0diaVJaZkFj?=
 =?utf-8?B?TTkrZEFFZS9LTmQyajdhMDB1MVpVSnl0NXFCMXhYeFZNWEkyT2ZId2U0Q1Iw?=
 =?utf-8?B?c0RTa29Bem4vRTErVXV5Smh3UVFENjlXdlB3ejl0RU5hOC9WclNNUjZHeThQ?=
 =?utf-8?B?Ym9JaGtVRHdtNTdmeDlFdWhKWnlJSzMxVVlyeGE4YU9YeVpESXRTRm5LK3Vs?=
 =?utf-8?B?TGlCVXcwbzFKVzZoTjNPa0lFZU02RFVoamhGbFZBdzRtK1M5NmFJUHZOV0tR?=
 =?utf-8?B?VXkwNEVGU0lra1I5Q1l5bytoUDdpLzhmbWZRT1c2ejJRYm9NY3FXNjI4WWhu?=
 =?utf-8?B?R0NiNjhjNjVPd25RUmVPVXo0MFhudHJ6Wm1tOEhSUWNCRnF1M1AvVHhzc1lk?=
 =?utf-8?B?NEUyUDMvekh0UkZOclVwanE2cnlJUUNQankrRGtnbllsWDRXQ0gzNTBxRmhy?=
 =?utf-8?B?SlNVTExCelU3N1R6MzlvOGVmQWRtQ0ZPZmFxNzFQOTZzWnZmR0tPc09xUnhS?=
 =?utf-8?B?MmN3MG1FbEh0OFcvQk1WVzNITG5hWS9hbjVGRjVOZk1vWHpNbG5XcVdCcHpP?=
 =?utf-8?B?djlCeUNwWDRBVmoxRHNNMzFxaVU5RTRjeE16UUNMWUl3VGhGUHJycVliTWI0?=
 =?utf-8?B?RThHN2pDTUhZbXBQem9qWHdUSTVuWTNIWjE5eUdacVVzTk9oUVVNcEdIU3Bm?=
 =?utf-8?B?WVFyWUVaQnRqbUlOZitnSHh1cVpua0UwUERrdTYzZDJna3BwMUVQai8rbjNK?=
 =?utf-8?B?RTVkZ3NROGU3cnVneGoxWHkrc2tDUGJ0WjQ0K1JYcThSdjQvM0VDVHlWSzE1?=
 =?utf-8?B?YWYzU1BzQ21jVDVBWVRkOG15SUJ6YUtVOHVhQ1dLWjVrcVVha29aamxNZEhG?=
 =?utf-8?B?NW5YZGZPYmpOSWZuaUpWU2cxZ1RjTG51dWhNNHpNMDNEOGM5aXpmS2kxa2xO?=
 =?utf-8?B?cWVJVWpPeDNpMTJRQVEvVjVVRWU3MWYvR21JZFlCNHpab0tlaDU4TW5kVXhD?=
 =?utf-8?B?M2VLNWI2ZGVKR2JDekdKekpTZDlWZ2lkR3ErWkJPUTdJMzVPMDlOTkNhNFRM?=
 =?utf-8?B?K2hCY0szRHgzK3dhUXhhWUhqQmpnV3JCWm1HQ0phRkEzRjFLUGtBbktvbW5E?=
 =?utf-8?B?Ynd5bGJTckVlS3RnRnBIRzNGZVJGMlh5a25nWmYzSjhtbHdqeStpODBFcUY3?=
 =?utf-8?B?MlZUZlVZZmFCQlVXYVQ1czJ2T2VZQWJLNVlVQzVlTGhtSkFoa1dkVCtuclJ2?=
 =?utf-8?Q?K2tGB1yZ1i0/nSDc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A9149A046C5ACB4393AB0BBD7E90D325@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: e7i08wJrucUAtVqpXk4+dy6/dUvmK8Q7TLKlak1CF6baQEWDhOPKMyPNNFycLl36o7rEkZ/69pgQbnLelQP8wo0AeKAuHQvQZBioup6I8Wka3w4JskZxIq+3HTyIreMUQJ2kMdp/y++bDJBJQ238T1vSM0WGv8yZ+SgAiXrkxz/2esVPLTUs+vqxnxfMC+f1amaXf1B8src9cJwVKC258hOdbyu3xr13JbCOoqDEz2185PvxcmTwWGc29we2vMTOAIfisILR4La/+j0K3RCJK257fU0wbSDbkuukMYZ6X6ViRt6Byjdz8M3G0iiRwmER1lp1+QG4Hrq570l5y3e9JA==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8PR07MB7602.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0834e34c-b21b-4aec-7cf8-08df5b7108c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:35:14.5959 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Lc7el11TPCy7T+2QtdA3dJ5ziZwiqzg8BY9pauhJSh8hNG/Q2625ftbDVBPyBn3qbtlZxiNYLGhZyeSIVIT+zD/3D22N3M+SBrnhGse9L+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR07MB11315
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

SGkgWWksDQoNClJldmlld2VkLWJ5OiBDbGVtZW50IE1hdGhpZXUtLURyaWYgPGNsZW1lbnQubWF0
aGlldS0tZHJpZkBidWxsLmNvbT4NCg0KVGhhbmtzIGZvciB0aGUgdXBkYXRlISAgDQpjbWQNCg0K
T24gV2VkLCAyMDI2LTEyLTE2IGF0IDA1OjA3IC0wNzAwLCBZaSBMaXUgd3JvdGU6DQo+IENhdXRp
b246IEV4dGVybmFsIGVtYWlsLiBEbyBub3Qgb3BlbiBhdHRhY2htZW50cyBvciBjbGljayBsaW5r
cywgdW5sZXNzIHRoaXMgZW1haWwgY29tZXMgZnJvbSBhIGtub3duIHNlbmRlciBhbmQgeW91IGtu
b3cgdGhlIGNvbnRlbnQgaXMgc2FmZS4NCj4gDQo+IA0KPiBQZXIgdGhlIFZULWQgc3BlYywgdGhl
IFBTIGJpdCBvZiBhIFBEUC1sZXZlbCBGaXJzdC1TdGFnZSAoRlMpIHBhZ2luZyAgDQo+IGVudHJ5
IGlzIFJlc2VydmVkIChtdXN0IGJlIDApIHdoZW4gdGhlIGltcGxlbWVudGF0aW9uIGRvZXMgbm90
IHN1cHBvcnQgIA0KPiBGaXJzdC1TdGFnZSAxLUdCeXRlIHBhZ2VzIChGUzFHUCkuDQo+IA0KPiBz
LT5mczFncCBhbHJlYWR5IGNvbnRyb2xzIHdoZXRoZXIgVlREX0NBUF9GUzFHUCBpcyBhZHZlcnRp
c2VkIGluIHRoZSAgDQo+IGNhcGFiaWxpdHkgcmVnaXN0ZXIsIGJ1dCB2dGRfZnNwdGVfbm9uemVy
b19yc3ZkKCkgbmV2ZXIgY2hlY2tlZCBpdDogYSAgDQo+IGd1ZXN0IGNvdWxkIHNldCB0aGUgUFMg
Yml0IGF0IHRoZSBQRFAgbGV2ZWwgYW5kIHVzZSBhIDEtR0J5dGUgcGFnZSAgDQo+IGV2ZW4gd2l0
aCBmczFncD1vZmYuIFRyZWF0IHRoaXMgYXMgYSByZXNlcnZlZC1iaXQgdmlvbGF0aW9uLiBNYWtl
ICANCj4gdGhlIFZURF9GUFRFX0xQQUdFX0wzX1JTVkRfTUFTSyBhY2NlcHQgdGhlIHMtPmZzMWdw
IHBhcmFtZXRlciB0byBvcHQgIA0KPiBpbiB0aGUgUFMgYml0IGluIHRoZSByZXNlcnZlZCBiaXQg
bWFzayBmb3IgUERQRS4NCj4gDQo+IEZpeGVzOiBkOWQzMjQ3OGVkNDUgKCJpbnRlbF9pb21tdTog
SW50cm9kdWNlIGEgcHJvcGVydHkgdG8gY29udHJvbCBGUzFHUCBjYXAgYml0IHNldHRpbmciKSAg
DQo+IFN1Z2dlc3RlZC1ieTogQ2xlbWVudCBNYXRoaWV1LS1EcmlmIDxbY2xlbWVudC5tYXRoaWV1
LS1kcmlmQGJ1bGwuY29tXShtYWlsdG86Y2xlbWVudC5tYXRoaWV1LS1kcmlmQGJ1bGwuY29tKT4g
IA0KPiBTdWdnZXN0ZWQtYnk6IFpoZW56aG9uZyBEdWFuIDxbemhlbnpob25nLmR1YW5AaW50ZWwu
Y29tXShtYWlsdG86emhlbnpob25nLmR1YW5AaW50ZWwuY29tKT4gIA0KPiBTaWduZWQtb2ZmLWJ5
OiBZaSBMaXUgPFt5aS5sLmxpdUBpbnRlbC5jb21dKG1haWx0bzp5aS5sLmxpdUBpbnRlbC5jb20p
PiAgDQo+IC0tLSAgDQo+IMKgaHcvaTM4Ni9pbnRlbF9pb21tdS5jwqDCoMKgwqDCoMKgwqDCoMKg
IHwgMiArLSAgDQo+IMKgaHcvaTM4Ni9pbnRlbF9pb21tdV9pbnRlcm5hbC5oIHwgNSArKystLSAg
DQo+IMKgMiBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvaHcvaTM4Ni9pbnRlbF9pb21tdS5jIGIvaHcvaTM4Ni9pbnRlbF9p
b21tdS5jICANCj4gaW5kZXggMDFiZWZhZDlhNS4uZDRiNmE0ZGUwZiAxMDA2NDQgIA0KPiAtLS0g
YS9ody9pMzg2L2ludGVsX2lvbW11LmMgIA0KPiArKysgYi9ody9pMzg2L2ludGVsX2lvbW11LmMg
IA0KPiBAQCAtNTEyMiw3ICs1MTIyLDcgQEAgc3RhdGljIHZvaWQgdnRkX2luaXQoSW50ZWxJT01N
VVN0YXRlICpzKSAgDQo+IMKgwqDCoMKgIHZ0ZF9mcHRlX3JzdmRbNF0gPSBWVERfRlBURV9QQUdF
X0w0X1JTVkRfTUFTSyhzLT5hd19iaXRzKTsNCj4gDQo+IMKgwqDCoMKgIHZ0ZF9mcHRlX3JzdmRf
bGFyZ2VbMl0gPSBWVERfRlBURV9MUEFHRV9MMl9SU1ZEX01BU0socy0+YXdfYml0cyk7ICANCj4g
LcKgwqDCoCB2dGRfZnB0ZV9yc3ZkX2xhcmdlWzNdID0gVlREX0ZQVEVfTFBBR0VfTDNfUlNWRF9N
QVNLKHMtPmF3X2JpdHMpOyAgDQo+ICvCoMKgwqAgdnRkX2ZwdGVfcnN2ZF9sYXJnZVszXSA9IFZU
RF9GUFRFX0xQQUdFX0wzX1JTVkRfTUFTSyhzLT5hd19iaXRzLCBzLT5mczFncCk7DQo+IA0KPiDC
oMKgwqDCoCBpZiAocy0+c2NhbGFibGVfbW9kZSB8fCBzLT5zbm9vcF9jb250cm9sKSB7ICANCj4g
wqDCoMKgwqDCoMKgwqDCoCB2dGRfc3B0ZV9yc3ZkWzFdICY9IH5WVERfU1BURV9TTlA7ICANCj4g
ZGlmZiAtLWdpdCBhL2h3L2kzODYvaW50ZWxfaW9tbXVfaW50ZXJuYWwuaCBiL2h3L2kzODYvaW50
ZWxfaW9tbXVfaW50ZXJuYWwuaCAgDQo+IGluZGV4IDQ3OTIwMzU2NjguLmZlNjE1YjRkODAgMTAw
NjQ0ICANCj4gLS0tIGEvaHcvaTM4Ni9pbnRlbF9pb21tdV9pbnRlcm5hbC5oICANCj4gKysrIGIv
aHcvaTM4Ni9pbnRlbF9pb21tdV9pbnRlcm5hbC5oICANCj4gQEAgLTUxMiw4ICs1MTIsOSBAQCB0
eXBlZGVmIHVuaW9uIFZURFBSRGVzYyBWVERQUkRlc2M7DQo+IA0KPiDCoCNkZWZpbmUgVlREX0ZQ
VEVfTFBBR0VfTDJfUlNWRF9NQVNLKGF3KSBcICANCj4gwqDCoMKgwqDCoMKgwqDCoCAoMHgxZmUw
MDBVTEwgfCB+KFZURF9IQVdfTUFTSyhhdykgfCBWVERfRlNfVVBQRVJfSUdOT1JFRCkpICANCj4g
LSNkZWZpbmUgVlREX0ZQVEVfTFBBR0VfTDNfUlNWRF9NQVNLKGF3KSBcICANCj4gLcKgwqDCoMKg
wqDCoMKgICgweDNmZmZlMDAwVUxMIHwgfihWVERfSEFXX01BU0soYXcpIHwgVlREX0ZTX1VQUEVS
X0lHTk9SRUQpKSAgDQo+ICsjZGVmaW5lIFZURF9GUFRFX0xQQUdFX0wzX1JTVkRfTUFTSyhhdywg
ZnMxZ3ApIFwgIA0KPiArwqDCoMKgwqDCoMKgwqAgKDB4M2ZmZmUwMDBVTEwgfCB+KFZURF9IQVdf
TUFTSyhhdykgfCBWVERfRlNfVVBQRVJfSUdOT1JFRCkgfCBcICANCj4gK8KgwqDCoMKgwqDCoMKg
wqAgKCEoZnMxZ3ApID8gVlREX1BUX1BBR0VfU0laRV9NQVNLIDogMCkpDQo+IA0KPiDCoC8qIE1h
c2tzIGZvciBQSU9UTEIgSW52YWxpZGF0ZSBEZXNjcmlwdG9yICovICANCj4gwqAjZGVmaW5lIFZU
RF9JTlZfREVTQ19QSU9UTEJfR8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAoM1VMTCA8PCA0KSAg
DQo+IC0tICANCj4gMi40My4wDQo+IA==

