Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F18E606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Tm5MDSkf;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=FZ4wyYaj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcFb-0003Mk-I8; Tue, 01 Dec 2026 23:47:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcFW-0003MO-BH; Tue, 01 Dec 2026 23:47:23 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcFT-0005x1-2I; Tue, 01 Dec 2026 23:47:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796186839; x=1827722839;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=IkgU8kxP/MkfPtLzo2TqoC7y/njHt7kbtAFTGgavk38=;
 b=Tm5MDSkfbXVEsT7T4tWPea0IzwksAJPoOsIKXRcDHOt/xRPEB9ppICjk
 iCeOj502J/OzguvkG7OCvBoyTgKKfo+5xp8+XPFddyRfkr5EYTXyxFS19
 KSRlvraRpeqN4uub/SODE5T+Lk1fw5nnzwxndt+qq06AGOgue5zSePpHm
 737JNi94KNGSdBIqdsb/8bJc6kKYH/5qsCQi9TexZYNoGYVBW6jUjoQXF
 GcieDtatSN9q1yMuZIPAVlHr7aUJBCi1tjzkDICE2DQLW+/iwzwh/QlBl
 WwM2fNB9Krsmbnx2WUl8biM8kNHl7iYw39Ncq4AdjW2RPi8vqr/lvCgYe w==;
X-CSE-ConnectionGUID: dhKcatW5RzSO2gscikoXjQ==
X-CSE-MsgGUID: 6ptbOcdhRBeQISC864l/fw==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="158028025"
Received: from mail-westus2azon11012028.outbound.protection.outlook.com (HELO
 MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.28])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 12:47:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FRjJfjPpUWdhgIbUsWkqEwXS4y6n21+O/XVOGVApxR5Ld5FoD8F38FkHs4Ii5WpbyL9oWs8Sh5i82FSxH0Kn0T/C5IR4XtHsZ4Po/ilQYg+GuHuQ9K9OK81J/6kWGLcGjMok6QwJgd21zI6PfpzZHOlzG7p1cHvKdRIPYtRDznc740zYtzQfql856/of7FHioXX5Wh+EzGKdyyy4vnp+VnLdoGALATQmFenvMZ4RF5RnzR0gKG/99M0hLlgeElCZ/OeJbduYbb6e0LRPTUR0mFjtKkaagA+0MdDP1FGTqNPDO0qjLgRVRNtGRN0sCC6daf4I7SwtWsbvBT/WMrEsqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IkgU8kxP/MkfPtLzo2TqoC7y/njHt7kbtAFTGgavk38=;
 b=fbDUm4aw0RBbpJeXlP1OpZpD3CWj6htktk1qS/AkkZIcT9V7+L3EwMW5nfdQtntLiUKqKT8QzKj+Mtr+2thNgApSQgIJpi++mWHFELbPZYOMfKKurJCBSbtUeY5S5AjDvI94mHw19EVlPRP9ToM0V4lSQkHKfJNBY35mjdPmCnefUfD49ACdNoL6nP/PwWRDgcpmfDRAimWZa/GcaALCTi+Tm2OOYQ9SYDJSn7Pza+edx72AArXUSepImcjYW52aulLcDNF3uq4a3D+t2iWOVpXAsQdihEibKCXijcWiD+ymbN4zQeSvk+dpba2fFi+lx9FnQ7+V0C7JYvjqi0ly7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IkgU8kxP/MkfPtLzo2TqoC7y/njHt7kbtAFTGgavk38=;
 b=FZ4wyYajG8F4hrFyJ3yQGQPW/SXCP0udUVbHCE5PWdabg93EtWP9M+j+/FMxNOLDuo+4XtFw7Clubnu7+CtHAlU69f+sHQpuu6qgoEAL1/Tj4sZTZoMhTiRBj+bEVw/kcBpgMK+fO6yioaz0CuJIPibLjo+GIkQpvI9+p8+s2g0=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by MW4PR04MB7379.namprd04.prod.outlook.com (2603:10b6:303:7f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:47:13 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 04:47:12 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 08/15] target/riscv: filter out reserved (m|h)envcfg.CBIE
 value
Thread-Topic: [PATCH 08/15] target/riscv: filter out reserved (m|h)envcfg.CBIE
 value
Thread-Index: AQHdfN/XBtTEYndVG06voX8cmNK4p7dJNqOA
Date: Wed, 2 Dec 2026 04:47:12 +0000
Message-ID: <4917562b20e3f2ee22e88b2da80cabd2f8a4e39a.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-9-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-9-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|MW4PR04MB7379:EE_
x-ms-office365-filtering-correlation-id: dee96a8b-b5ca-43a5-029e-08df502f54c6
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|4143699003|11063799006|18002099003|261009223027099003|3023799007|22082099003|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|261021123027099003|261102123227099003|261028144727099003|261021121427099003|261102124527099003|261022105027099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: JWy8a4gPEBX6o/dYE33gCFAKEsk4pUVuWaxCAdjIBwcABuiwBD5pfmda9UVGVzrwytynxJadLBWUKFdGlM1OAEmWDFzjrQVZEBMTcmdFMSx6FGlKbCJTN+bRTRTr/CNHMq8wd3O24SxQHs3uKglxgySxNEMvl1Bh1Dv0UDYassSPL55o5VFur0l31yyAVzgKFoyyWzQQScdh+R/TWoFFHyXb4qxoei0w1eIJTILCasBpIAZxFiPLl7D5HPVCX2XZHseKUl3l+KJeBIBFr+iyF35XtePuxYom+EDg37HtHNmPWapAwz5XqNPH0SMpcLtlE85hro8XNc30Xj6cOj//dpMnMjCx+LqsZ7u9r7M2LlalJhacjkfxhgo4cV3eJ5TrJ9aUOrNSIYfIfrt9jSI7+6uZj/VARR7DMTIoP80e1pTz7+aSvPf0hMTfEqE1+JJdj60q/a8/M9bxiK4DsnZWuZ9bQSmeKaQYMtYIKKXYoAnzxnVTk5w7+zAr271HkkceUPZR1uhusWwEGbMh8fsTDaO0anyXjoq4sNMAeWSaGeCzVpOzwqWxBb+zPW95pVZk81ErP7T2w4Mspr8aNKX0AveOgUDYuQS/IQ0hGQpZYKBxEItyo2kBa3hgdIgPcZ2jIKNpTLvt9f1j0h09/3aBRLlv09/OO0Bsc2hmfK1Ojc9HN1APlo+BLEsHGSKTyNtn
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(3023799007)(22082099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(261021123027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261102124527099003)(261022105027099003)(261022075727099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?djVpVE1wbXNrMkdrMTBtUDdPanZ0NnBydjR1Q0pTR1VXYytLM2pPclRIUmVE?=
 =?utf-8?B?REl3ZG82bnU5VHUwQTRIVzMzV1krbUdtZ2UyeGF0NGUrb3BYL1ZaalRxdElj?=
 =?utf-8?B?LzE0bTU5bTZqTUl6WXJpVGJLWDRjbHRhNWluU1FKajBDYTFackYyZkNSTDhY?=
 =?utf-8?B?eC9GcHQ1K0YyRVpHS1NEdUdlc3EyODZneFYyUFJBcWRjd3BXR3RGcGpqS0k2?=
 =?utf-8?B?NlZyamNPT0w0TkFGaG9XYjNwMElNbkJjbFhsUURtbjd3M2R5SENUSmp3Ym5t?=
 =?utf-8?B?cVFHazJCMTh2VzA3amtBYzFYM2NhUVR5TGRHMWM5eXpieGtFT1NCbG05eDN3?=
 =?utf-8?B?L01TWEZkZm02Sy80cVcrK3MxeDhaZ2VOVXdLbURJK0xXWW5XMEhCbVVxV0c0?=
 =?utf-8?B?SU93MGpCZUNNSFZ2b3Q0Y0hLZVRvbS9DUEEyMStUMG1IdU40enQ0czM2MEtR?=
 =?utf-8?B?Y2xRMUY2OHFIcHVCdUwxNHpNMDFQNys1Ly9UYnNrQXJicUNNQ1poL3lzN3dt?=
 =?utf-8?B?b2d3MjFzSG9TVEJxS2lpSG8xR2FaMnNRbEk1MmowUURDY3BIcjF2aUdWdFAv?=
 =?utf-8?B?Z0JYU0NvVUJiZVpxMGJrNGdxYllucGZoWEloSWcvUDRjUUFNN2tOMVlGQXM3?=
 =?utf-8?B?WjUzUmtCMWZMU2k1TzdyQ1F1NEhYSGpFWHpUayt6endRNzc2Z285NXlSWGxi?=
 =?utf-8?B?M2JSRk14dUFOWXFiMFRFanZValhlZkt5ZUw0YVNCeGdpSHRFOEN6Yi9Rc1JO?=
 =?utf-8?B?YTZsaWxSeHlzb0ZDK0pBQkpuUUdEYmVuQ2xKK3VrRjFqVEZZaVFpMUVzV1hG?=
 =?utf-8?B?OHlhaEV2Vmh1MFVwdnAxUlNzYmtjeXdEM3RnbjJxMkswdnRLUzVLQ2VmWUh4?=
 =?utf-8?B?S1RQTzVtWXlwQnhJczBqMG44U2hzVHV2WkVSNzFudzE0SHk4VCsycUJLbHlj?=
 =?utf-8?B?UHRqNUhaemxGVEtScHg1SFZiYXJxN056MWhnQllNMmxzZDEwcmFWQS9wb3hz?=
 =?utf-8?B?ZGpRZ0dVN0N1SjlvdVpIekxGV3Z0azZFU3d2QjdqY3VGSVg0SmlVT2I0N2Rn?=
 =?utf-8?B?dDdWUHFtUDg1aldXVG5TSi80bWd1TWlmK21WQlRTVUtwQVZia0VBemxoVy9p?=
 =?utf-8?B?aVJROHp4ZTVyOThMSzBPWXcxWElDSisxYkZOd2h4bVVvV0FLcUg3RUZyZ21T?=
 =?utf-8?B?dFpDYjVNYUo2WGNXbU93cWhtbFVFYytiOWdLZnMwekN0dGlPZUtpdklWVmlv?=
 =?utf-8?B?cXAvdS9tc0pncERCeXJFU2JzTElTK0Z1VENhY25DZ242UWNhc1hjcGR6eGdQ?=
 =?utf-8?B?ZWxGQ1U1WUhRRDNUTndudnFkRWw5REFnNHFvVzIyZFlDZHBRNjhiczc3cjlF?=
 =?utf-8?B?OG1Mc2UyQm95NjVrQVVjRjVEczZIYWhTZGsycVdxM0E2ci9Nc0ZZaE1kWFY2?=
 =?utf-8?B?MGxVaHpVNmZId2hadDJGbzBKSEVjek5yVjZ1RFZDTWRVblB5cHpDbVgvdXRF?=
 =?utf-8?B?Zi9PYjc1R2djMGtHVkd3bTdick1oenQvZDFiQnI3dmNBUUxmNGZrdXBNeXU0?=
 =?utf-8?B?TG9KVmV4Q0lQY3E5ak5jRHg3SUJSdlJMOGtSZHhDam1qdEcxdWJnV1puRlBm?=
 =?utf-8?B?UHA4c1VsOGZKMHpUSG44L2tYenNYZWJud2V2ZUN6ejBscE5YV1hoWFJCM1pk?=
 =?utf-8?B?ZFVYaFB5QkZOU2M1dHJCck5HYWdaRDBWZUloUk1kU2tCdkMxYldTa3RMUXBE?=
 =?utf-8?B?Tk5IS2c3Z0xqR0NWVGxUNTI1WFhiOWZtQlQ4OE94Yk9LMEIzVXdPL0wzK25o?=
 =?utf-8?B?aGRhYVVzQzc2YmYxVGlqc2VnNVJSMUE1azQzY013SHBsVFRPQkVHblZxRmNr?=
 =?utf-8?B?UUJCSm9QeU1kR0lHRzFyNjh2ZXRKZmljUjc2RWdBNUljQjZrZnJaVWZPYWVI?=
 =?utf-8?B?amFmSUpVNkpPd2RvanZCSDRUNlQwVmJZRGM5b2tQdElaUEoyTTFxZWRLdWIx?=
 =?utf-8?B?L0xWYmkwVUFRR0puckJJaEVsdUxPS0dWU2VHV1NYSS9DOThwcjA2MzNJZkQy?=
 =?utf-8?B?SCtTNFV5NHljVHc4MDhRMGpzMVBTbmtua09tRkRBdTd1QjBEcVhBaVpsaENp?=
 =?utf-8?B?Y1VsenRYVXpjTnpmd004cTNCeXdIbWZVUGlNTGdmcWFNWFRHYlRFdEtrMTVQ?=
 =?utf-8?B?eDRyQnhjTXpwZXZuL01DSWYyYVZxQWxvS2VSakVrZmJzUEp0d1dXbUtzOG96?=
 =?utf-8?B?bEd5WkJkS2RBcG14NTF6dVIyUENMZDlrOVhoL3pwMGhBYWVDbytHVUlUbDVW?=
 =?utf-8?B?cmVwRWpwbnVONWVMNDZnZkZYaGMyQ0txT2kvMWliQ0VtaEJ0VXVXNHlyWmxF?=
 =?utf-8?Q?IQBqIsMDafdobO00=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <832D732FC1899B4D9CBD7D9F265B37C3@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PJaV+Yt5LqhTaHOuhMnQtx1ne1EVpWKbkyrfCDi1OuuN3VMPNG/QZ84gAnehjryG5N0ipq2jRWP/vM1kSjKkkDJzauEpIxK4h9jjtul/4SgcLWrWA8T2F3e8v1rxYWjhpwHWDxYW2vKYNwD5W6+25CwGVbYBIff2G0Vr12XMHMqWnsIS5cukjXU9jwicm4A7B1a5bbF9AooXAiAYOsDa0BBtnmrKZm6LR2w4ZcigLGb5DROl+QhpiZLqk4tf9XGQKI9rmezF4gFRBGlEJgFG62Al64ZARqSvzYHNK4oRIt34BHtgMcCKEMvb4wlr4idMQ87fqwp6KhL1537tnDxQ5Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Sm/c05FUz/axKtMUKAKA1aktGfiJ2vZvKnGbYc2Iv1xUvuYfGGgbzHODoAstQ7zL6quMyrMzQ1T/QmdrvKMxe6rHs5p9gy4lgffyE2eUxZUYTUSexVCoSVIYa7wIp3J/odXbcfyBO85WAyjZL9tvy3MKr4ZnZX5oHemYB8aby0/Krl39nEt7QTYdPB4tyEZMtTb/3faDvUioVKF8UOkR2Hsrw6iRI+YyDvrU+ta/DtSVSkCiINIlY2KGOU2AdsPvjLUr6CBLaVQFuFXU3ElUAgkTChISFW2nV8K75/XXm0yuuOup+LGhx//BreyL1DEYXnSAOhxJ7liOFPREmQgtFYQrf+3c/FzEA3uvw/TTpTDgBmrWE8TjL1xClCptOEwjEbEVc4sSqPRSl5RVBnpsdJITvTaPLGjGXwGz6rgpUi/T48fls6wQRUqActbMSzPKrgA5Kl3oqxlNz1YWH0Ghze/hXo5uwPEyi+NOigtR0zU3nytVAINQgxaTX3pb2UY7Xj+uMgdMJebIa56WTeJgeq5JbDz9TNg6hmai67RNNsfrFfhCdY4MryCPHgJp/2GaIXvs5eI3+fJWi9ILhm2rzS+kn7MMK7cKlbxEhYUCYENEnr3cmJbd/rPXIX+No1qW
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dee96a8b-b5ca-43a5-029e-08df502f54c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:47:12.5498 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3++r8QP+an2gigvW95r2f7rd3hKEgC1NIUXSXon9u2r10MPv8ZmRYiHiGVECFSVQwiNfSlMIPk5BimdMrrwLcVJItl3V/TeXWiu/Hrrfbtg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR04MB7379
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa4.hgst.iphmx.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gV2UgY2FuJ3QgYWxsb3cgQ0JJRSA9IDEwYiB0byBiZSB3cml0dGVuIHNpbmNl
IGl0J3MgbWFya2VkIGFzDQo+IFJlc2VydmVkLg0KPiANCj4gRml4ZXM6IGU5NzlmNmExNTU1MiAo
InRhcmdldC9yaXNjdjogZ2F0ZSBlbnZjZmcgQ0JPIGZpZWxkcyBvbg0KPiBleHRlbnNpb25zIikN
Cj4gUmVzb2x2ZXM6IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtf
aXRlbXMvNDIxNg0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgSGVucmlxdWUgQmFyYm96YQ0KPiA8
ZGFuaWVsLmJhcmJvemFAb3NzLnF1YWxjb21tLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWly
IEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0N
Cj4gwqB0YXJnZXQvcmlzY3YvdGNnL2Nzci5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHwgMTQgKysrKy0NCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGTCoCB8
wqAgNSArKw0KPiDCoHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtbWVudmNmZy1jYmllLlMgfCA4Mg0K
PiArKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gwqAzIGZpbGVzIGNoYW5nZWQsIDk5IGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3Rz
L3RjZy9yaXNjdjY0L3Rlc3QtbWVudmNmZy1jYmllLlMNCj4gDQo+IGRpZmYgLS1naXQgYS90YXJn
ZXQvcmlzY3YvdGNnL2Nzci5jIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBpbmRleCBhNzE1
ZjQ4ZTAxLi44M2ViNDRhNTkwIDEwMDY0NA0KPiAtLS0gYS90YXJnZXQvcmlzY3YvdGNnL2Nzci5j
DQo+ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMNCj4gQEAgLTM0MzEsNyArMzQzMSwxMiBA
QCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24NCj4gd3JpdGVfbWVudmNmZyhDUFVSSVNDVlN0YXRlICpl
bnYsIGludCBjc3JubywNCj4gwqANCj4gwqDCoMKgwqAgLyogQ0JJRS9DQkNGRSBhcmUgcmVhZC1v
bmx5IHplcm8gd2hlbiBaaWNib20gaXMgbm90IGltcGxlbWVudGVkLg0KPiAqLw0KPiDCoMKgwqDC
oCBpZiAoY2ZnLT5leHRfemljYm9tKSB7DQo+IC3CoMKgwqDCoMKgwqDCoCBtYXNrIHw9IE1FTlZD
RkdfQ0JJRSB8IE1FTlZDRkdfQ0JDRkU7DQo+ICvCoMKgwqDCoMKgwqDCoCBtYXNrIHw9IE1FTlZD
RkdfQ0JDRkU7DQo+ICsNCj4gK8KgwqDCoMKgwqDCoMKgIC8qIENCSUUgPSAwYjEwIGlzIG1hcmtl
ZCBhcyBSZXNlcnZlZC7CoCAqLw0KPiArwqDCoMKgwqDCoMKgwqAgaWYgKGdldF9maWVsZCh2YWws
IE1FTlZDRkdfQ0JJRSkgIT0gMGIxMCkgew0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtYXNr
IHw9IE1FTlZDRkdfQ0JJRTsNCj4gK8KgwqDCoMKgwqDCoMKgIH0NCj4gwqDCoMKgwqAgfQ0KPiDC
oA0KPiDCoMKgwqDCoCAvKiBDQlpFIGlzIHJlYWQtb25seSB6ZXJvIHdoZW4gWmljYm96IGlzIG5v
dCBpbXBsZW1lbnRlZC4gKi8NCj4gQEAgLTM2MTMsNyArMzYxOCwxMiBAQCBzdGF0aWMgUklTQ1ZF
eGNlcHRpb24NCj4gd3JpdGVfaGVudmNmZyhDUFVSSVNDVlN0YXRlICplbnYsIGludCBjc3JubywN
Cj4gwqANCj4gwqDCoMKgwqAgLyogQ0JJRS9DQkNGRSBhcmUgcmVhZC1vbmx5IHplcm8gd2hlbiBa
aWNib20gaXMgbm90IGltcGxlbWVudGVkLg0KPiAqLw0KPiDCoMKgwqDCoCBpZiAoY2ZnLT5leHRf
emljYm9tKSB7DQo+IC3CoMKgwqDCoMKgwqDCoCBtYXNrIHw9IEhFTlZDRkdfQ0JJRSB8IEhFTlZD
RkdfQ0JDRkU7DQo+ICvCoMKgwqDCoMKgwqDCoCBtYXNrIHw9IEhFTlZDRkdfQ0JDRkU7DQo+ICsN
Cj4gK8KgwqDCoMKgwqDCoMKgIC8qIENCSUUgPSAwYjEwIGlzIG1hcmtlZCBhcyBSZXNlcnZlZC7C
oCAqLw0KPiArwqDCoMKgwqDCoMKgwqAgaWYgKGdldF9maWVsZCh2YWwsIEhFTlZDRkdfQ0JJRSkg
IT0gMGIxMCkgew0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtYXNrIHw9IEhFTlZDRkdfQ0JJ
RTsNCj4gK8KgwqDCoMKgwqDCoMKgIH0NCj4gwqDCoMKgwqAgfQ0KPiDCoA0KPiDCoMKgwqDCoCAv
KiBDQlpFIGlzIHJlYWQtb25seSB6ZXJvIHdoZW4gWmljYm96IGlzIG5vdCBpbXBsZW1lbnRlZC4g
Ki8NCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0K
PiBiL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBpbmRleCBmZDUyZDFl
NGVjLi5iZTlkODkyYTk1IDEwMDY0NA0KPiAtLS0gYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0v
bWVzb24uYnVpbGQNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21lc29uLmJ1aWxk
DQo+IEBAIC0xNTEsNiArMTUxLDExIEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgICdjZmxhZ3MnOiBj
ZmxhZ3MgKyBbJy1tYXJjaD1ydjY0Z2N2X3ppY2JvbV96aWNib3onXSwNCj4gwqDCoMKgwqAgJ3Fl
bXVfYXJncyc6IFsnLWNwdScsICdydjY0LHM9b2ZmLGg9b2ZmLHppY2JvbT1vbix6aWNib3o9b24n
LA0KPiBxZW11X2FyZ3NdLA0KPiDCoMKgIH0sDQo+ICsNCj4gK8KgICd0ZXN0LW1lbnZjZmctY2Jp
ZS5TJzogew0KPiArwqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MsDQo+ICvCoMKgwqAgJ3FlbXVfYXJn
cyc6IFsnLWNwdScsICdtYXgnLCBxZW11X2FyZ3NdLA0KPiArwqAgfSwNCj4gwqB9DQo+IMKgDQo+
IMKgaWYgJ3FlbXUtc3lzdGVtLXJpc2N2NjQnIGluIGVtdWxhdG9ycw0KPiBkaWZmIC0tZ2l0IGEv
dGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1tZW52Y2ZnLWNiaWUuUw0KPiBiL3Rlc3RzL3RjZy9yaXNj
djY0L3Rlc3QtbWVudmNmZy1jYmllLlMNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXgg
MDAwMDAwMDAwMC4uMzI0OTkzZDIxNA0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL3Rlc3RzL3Rj
Zy9yaXNjdjY0L3Rlc3QtbWVudmNmZy1jYmllLlMNCj4gQEAgLTAsMCArMSw4MiBAQA0KPiArLyoN
Cj4gKyAqIFRlc3QgaWYgbWVudmNmZy5DQklFL2hlbnZjZmcuQ0JJRSByZXNlcnZlZCB2YWx1ZSAx
MGIgaXNuJ3QNCj4gd3JpdHRlbi4NCj4gKyAqIFNlZSBHaXRsYWIgNDIxNiBmb3IgbW9yZSBpbmZv
Lg0KPiArICoNCj4gKyAqIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5vbG9naWVzLCBJbmMu
IGFuZC9vciBpdHMNCj4gc3Vic2lkaWFyaWVzLg0KPiArICogU1BEWC1MaWNlbnNlLUlkZW50aWZp
ZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiArDQo+ICsub3B0aW9uIG5vcnZjDQo+ICsJ
LnRleHQNCj4gKwkuZ2xvYmFsIF9zdGFydA0KPiArDQo+ICtfc3RhcnQ6DQo+ICsJbGxhCXQwLCB0
cmFwDQo+ICsJY3NydwltdHZlYywgdDANCj4gKw0KPiArCS8qIFNldCBtZW52Y2ZnLkNCSUUgWzU6
NF0gdG8gMGIwMC7CoCAqLw0KPiArCWxpCXQwLCAzDQo+ICsJc2xsaQl0MCwgdDAsIDQNCj4gKwlj
c3JjCW1lbnZjZmcsIHQwDQo+ICsNCj4gKwkvKiBOb3cgc2V0IGl0IHRvIDBiMTAuwqAgKi8NCj4g
KwlsaQl0MSwgMQ0KPiArCXNsbGkJdDEsIHQxLCA1DQo+ICsJY3NycwltZW52Y2ZnLCB0MQ0KPiAr
DQo+ICsJLyogUmVhZCBpdCBiYWNrLCByc2hpZnQgaXQsIGNoZWNrIGlmIGl0J3MgMDAuwqAgKi8N
Cj4gKwljc3JyCXMwLCBtZW52Y2ZnDQo+ICsJc3JsaQlzMCwgczAsIDQNCj4gKwlhbmRpCXMwLCBz
MCwgMw0KPiArCWJuZXoJczAsIF9mYWlsDQo+ICsNCj4gKwkvKg0KPiArCSAqIFRoZSBzYW1lIGNv
bnN0cmFpbnRzIGFwcGx5IHRvIGhlbnZjZmcuQ0JJRSwgdGh1cyB3ZSdyZQ0KPiArCSAqIHRlc3Rp
bmcgaXQgbGlrZSBhYm92ZTogc2V0IGl0IHRvIDAwYiwgdGhlbiAxMGIsIHRoZW4NCj4gKwkgKiBz
ZWUgaWYgaXQncyB6ZXJvLg0KPiArCSAqLw0KPiArCWxpCXQwLCAzDQo+ICsJc2xsaQl0MCwgdDAs
IDQNCj4gKwljc3JjCWhlbnZjZmcsIHQwDQo+ICsNCj4gKwkvKiBOb3cgc2V0IGl0IHRvIDBiMTAu
wqAgKi8NCj4gKwlsaQl0MSwgMQ0KPiArCXNsbGkJdDEsIHQxLCA1DQo+ICsJY3NycwloZW52Y2Zn
LCB0MQ0KPiArDQo+ICsJLyogUmVhZCBpdCBiYWNrLCByc2hpZnQgaXQsIGNoZWNrIGlmIGl0J3Mg
MDAuwqAgKi8NCj4gKwljc3JyCXMwLCBoZW52Y2ZnDQo+ICsJc3JsaQlzMCwgczAsIDQNCj4gKwlh
bmRpCXMwLCBzMCwgMw0KPiArCWJuZXoJczAsIF9mYWlsDQo+ICsNCj4gKwlsaQlhMCwgMA0KPiAr
CWoJX2V4aXQNCj4gKw0KPiArX2ZhaWw6DQo+ICsJbGkJYTAsIDENCj4gKwlqCV9leGl0DQo+ICsN
Cj4gK3RyYXA6DQo+ICsJIyBBbnkgdHJhcCBpcyBhIGZhaWwgY29kZSAxDQo+ICsJbGkJYTAsIDEN
Cj4gKw0KPiArIyBFeGl0IGNvZGUgaW4gYTANCj4gK19leGl0Og0KPiArCWxsYQlhMSwgc2VtaWFy
Z3MNCj4gKwlsaQl0MCwgMHgyMDAyNgkjIEFEUF9TdG9wcGVkX0FwcGxpY2F0aW9uRXhpdA0KPiAr
CXNkCXQwLCAwKGExKQ0KPiArCXNkCWEwLCA4KGExKQ0KPiArCWxpCWEwLCAweDIwCSMgVEFSR0VU
X1NZU19FWElUX0VYVEVOREVEDQo+ICsNCj4gKwkjIFNlbWlob3N0aW5nIGNhbGwgc2VxdWVuY2UN
Cj4gKy5iYWxpZ24JMTYNCj4gKwlzbGxpCXplcm8sIHplcm8sIDB4MWYNCj4gKwllYnJlYWsNCj4g
KwlzcmFpCXplcm8sIHplcm8sIDB4Nw0KPiArCWoJLg0KPiArDQo+ICsJLmRhdGENCj4gKwkuYmFs
aWduCTE2DQo+ICtzZW1pYXJnczoNCj4gKwkuc3BhY2UJMTYNCg==

