Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC98B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kPadBNd6;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=GW1dUSwC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYd1D-0002W9-QI; Wed, 02 Dec 2026 00:36:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYd1C-0002Tw-UR; Wed, 02 Dec 2026 00:36:38 -0500
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYd1A-0006Bp-V4; Wed, 02 Dec 2026 00:36:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796189805; x=1827725805;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=nttxYIk33JIKF1V8D90VfLlRxDarP11Ojgorwg6peJ4=;
 b=kPadBNd6EUX+/0/5yGavgGG9QQbcTGgtJhwuLt/NbXImrD1RsFZjCDXB
 qAhcm1kMCxWY4SVPzVb5z1f1Xj5rxTRpO4h9/5OPRPa+7lJMqOn8ZFaCz
 4EVLY9/qaTuoXU8eQjl+ugbwy6uY92sJD4GU2sFBNrlqQd7+/9aImlLnU
 ImsO8UHVJLsYJOMyWml9xP3bWA23fiF3yAnmcoPVbsWBsC9rCLsWWFGm3
 n2GOnSMcqr/oxK5+34to93mAfvz55TBmIiwSeasAzuUNsY5SsEtO8yBEZ
 t6ZI+l33xMHmj7WNLuf0f48YoB4jpNZcGY3Ck5R8CP5FAC1f1idC8Snap w==;
X-CSE-ConnectionGUID: hxMQ6fDRTI65Z4rGkZNCRw==
X-CSE-MsgGUID: HaM02EX9RjWCDS8IVCayYQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="161296785"
Received: from mail-southcentralusazon11012028.outbound.protection.outlook.com
 (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.28])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 13:36:42 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gl5BvQD+ejFQu0jmoR6dPm9dBHyZTvb46BlP6CHBpzfglpLB7mOTe+pgaHI67DwC+PYGaAFn+ZGRfy/npoee4MRYgmdFYQFDuz8t3lLaSIxgxTvZRnyGWGYi7mLefTbFUo11OlDo+YduYcjtaiwVuqrutLhO4SRA5MiuEXOKRvQLgeS/wsBuHi6avpDI/3Uk03SA+6PNv7CUYa8wYhP+YgfFIxY9eqFgwghik2xLp4whuQjjKlKl9bbGuey00Cf1I11632JRovIcE0jQqWr7B8QVq1gH8FJfMXvvYehxYlEjB9fPJxwQKtlZ6GqND8ltaIsvVrFjVT2yieKdRdgb+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nttxYIk33JIKF1V8D90VfLlRxDarP11Ojgorwg6peJ4=;
 b=bA6IYVQx+CHi/o4kRtb2ocEX8ezJporxAQ9oNjBzuhMZmY7T0FJiNv9wTglegdhBUI5t9tYf3tOoCm1I0Elj14e2DlEED3HGgjvpmIor+glZfRnnF1N/ITwb3RaiyFLzGp5FxMk+ubv5jQNHFoypUNqkHKBL5MP14aBnckwQgAwuI+8ICSc3rjIdl+VqCjlH4pmQDe3jL8MO0QSG1dJE9hPArXdrdT2+R9rQGK6bpNjb5TnxDeMuOctB+QMzpTgaRNTnFU5N4v9duq1rvXbNWzI05frMUD5RH39qSUtCFtVQhpeMQfiBnC3hEPcvlCtZY73MfZ0rfBcjgmi65jdUjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nttxYIk33JIKF1V8D90VfLlRxDarP11Ojgorwg6peJ4=;
 b=GW1dUSwCU4HYWlYVn71BZkyIey+O9ZUGIIrd+x9/1zEqQ2E3IyXGI2huANtPNYSNO/G8QHI/zcDf1767ZlymN2/6zWhPt+/zrsCk29IoeSHN67+jCzGrW4LUzAXn9QpEwGbiDE0GZOU9GXrxVxTBGbUUG52gKXVeNnVd7jmw7Lw=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by CY5PR04MB994402.namprd04.prod.outlook.com (2603:10b6:930:125::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 05:36:32 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:36:32 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "portias@oss.tenstorrent.com" <portias@oss.tenstorrent.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "joel@jms.id.au" <joel@jms.id.au>, "zhiwei_liu@linux.alibaba.com"
 <zhiwei_liu@linux.alibaba.com>, "daniel.barboza@oss.qualcomm.com"
 <daniel.barboza@oss.qualcomm.com>, "qemu-riscv@nongnu.org"
 <qemu-riscv@nongnu.org>, "asrinivasan@oss.tenstorrent.com"
 <asrinivasan@oss.tenstorrent.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "mpe@kernel.org" <mpe@kernel.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>, "npiggin@gmail.com" <npiggin@gmail.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "pierrick.bouvier@oss.qualcomm.com" <pierrick.bouvier@oss.qualcomm.com>,
 "zhao1.liu@intel.com" <zhao1.liu@intel.com>, "alex.bennee@linaro.org"
 <alex.bennee@linaro.org>, "philmd@oss.qualcomm.com"
 <philmd@oss.qualcomm.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>
Subject: Re: [PATCH v4 7/8] tests/functional/riscv64: Add RCPU to tt-atlantis
 tests
Thread-Topic: [PATCH v4 7/8] tests/functional/riscv64: Add RCPU to tt-atlantis
 tests
Thread-Index: AQHdgTcWtSP1DYgtb0K0trzdy4vEj7dJO72A
Date: Wed, 2 Dec 2026 05:36:32 +0000
Message-ID: <9b9d899211e67d86f2f4ae1e70f46766d0972363.camel@wdc.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
 <20261201015436.3443-8-portias@oss.tenstorrent.com>
In-Reply-To: <20261201015436.3443-8-portias@oss.tenstorrent.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|CY5PR04MB994402:EE_
x-ms-office365-filtering-correlation-id: 1301a1ea-1024-4615-5c87-08df503638f7
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261022115727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: GExOPO0EPdHxS9De0L3SvizPMupuCw5EMTax5iZL6WkrjylpmzBeNFr445I2UwlCLnPNgwU8NoHnDaGdSxzCk351svoshiEiNdkncK9MPIW/o6izgi2rWzQIJTBleRpTOyPhSRWrQLWplpPpL3G1xhT78xqP09yevHfbN91o7Il4kQXTxtRlpujht600412JK8M2y2f739ks807Fwe5KgWvnLA2n1VtWLRP+12YIrIEExpwqtTzfSqZROwIthNIveFXZmOShz6dXWVqry7e36XSCpA+HaqpHmbOBQ7jjLcjJH3JB1wwWR3BMGg+eK1q50KuofVW/hjAhw++NtCMdBU97A5alE1LrVrypq4tgy/qjtrJeskKya5r6i22O0T/IqNAtX9ElPsAov0QJ3NcifPtvjD55X1j7phAcHBHdthZV+BTARHV8GoQ8mtHtmoMLw2tsABizPnLGfxR3/0bIFc3CsNz0WgiEncKWt6KE/LJREZmdat7Ju6bMD8ebHqchp9Q6YJvfBBE7NodBMeh+w+Q50PAO217oqA8Dj7iV2N7KaA4g2CPAsZvbP6M0wwped3fYe68PwxxZmlFoMNhkaI7/qxesjPP5yMPEn40wu4rzXaQnCG3tQ0cELyMfTCVuOEjBw8qP5l+oYqn1VR0uKZApj5mnjbs+cma1Zuo4iCNCol3A/AUU1cOi9b6xzRpXANrzPCwaB+1eUSqc6Vshnr8MQtj6FBtRe09MpIGaeIM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022115727099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFoxNHZQVE9qTWtJRUpEbEZBS3BrWkNySWU0RFVkMFZMRmorT3pLYmtqRGdn?=
 =?utf-8?B?M25FKzU4ZmUySG02dUtGT0VQYU5oK1cvZ2YvRTk4cldXeGptYzAwN2p6ZWVu?=
 =?utf-8?B?Y1JHdExDSklXZm1QMUxlM0U0SDdIbG9lc1RZZW1OMld3YnRmWWlRKzc4eUZv?=
 =?utf-8?B?OVRSRE5ZUm5abFQvNGNpc2lzWE0yVzRyWjJYTzMvWDZBeEIxb0dac1JWSjNU?=
 =?utf-8?B?WVFaYnk3eGlMaDJ2UlRoVEZWUmtqeVNrOXd0M1RYMlcycWlTV0loVHBTTjlI?=
 =?utf-8?B?RnZndkliTWV6WW9CYjRYVEZPRGhsTUVGU1lNSm5oL3k4dmx6Zm1mWXZWdjlU?=
 =?utf-8?B?cWc5aE1kMG9qdkNFRTRVc29qMi93ZWxSQXdLSHh5N3VDcldUR3orT2t1QVFS?=
 =?utf-8?B?cFlCYTRVMFZLcGEvMDRzWUJkWFMxMlU1cExvbXVhbjZtQVZsTTcwTjRLM0dR?=
 =?utf-8?B?R0drdXNKNkN3QlExRWZFanJPZVAzbkcxeE9PV21lSUZlZHFTcHdYZGN3QkxH?=
 =?utf-8?B?ZUF3b3pweHltVXJIMnBDcHJKTndFNHJnMUpzSE51MDNCcVV5K1BCTUxWRXBw?=
 =?utf-8?B?UnhMN3ZXYmVKcVF0TWxyTENGcmFWVjRqZ1VFWk9JUFdHZVg3R21Gcnd3M2ln?=
 =?utf-8?B?OEdlQk1XdVozNzRONjFNeVN4bllWOXRYd00wV3JUL2pWMWpvcWFudUNYWGZ3?=
 =?utf-8?B?Zi9xaklib2tOdldKTHN6T3VveW5kNFJoT3FkdGJNNjdKMjI0K3c3T1lKZFdS?=
 =?utf-8?B?WVkycG9Yem5ZM0taTjM3MFBQWjl1Z1dXeDZUMHg3NUNPR2NPRmN4ZmFwOERQ?=
 =?utf-8?B?YVdaOFNod0xja3dHTVQxbjkwRW5iZjltRGZDWjlScVlFMlN6bHpwczFTOHNs?=
 =?utf-8?B?anlFQ1BqZFZMd0tmL0dISGpPbS9vc1BKclB5Wi9jUWZuVVFnUWJuNEF1Rldh?=
 =?utf-8?B?MmxoU0dWMXRSN3FMQ0FhdnIxbnRhcDVvTWFRS0F0VEZwQXdCSDd0aU4yQXRZ?=
 =?utf-8?B?UU9ZaVdYWDQyMDI0aFQ5SEgyemhPckNjeGJKZmFkVURMMm83K1FUbHp1MXZy?=
 =?utf-8?B?M0RaM05WaTgyQWRMbXlZZW8zMktEZk9nZEdnb001ODdVYTJYcHFod3FySzk0?=
 =?utf-8?B?bzhVaE96TlZqb091NzE2WEdPbE9mbC93dVYxM3o5THV4OVVMSXVrdmE3Z0NL?=
 =?utf-8?B?anUxQmg1cFFvQnozU2RHeGtlclUvQVVjV0dRRyszRUtUaFBuR0ZuOHQ1Mmp6?=
 =?utf-8?B?WkowVjErWEwyWm5YaThoSlZWdnhzdDhkVzRxWGdEQWFhK3pjZG9qMm9KY1Bh?=
 =?utf-8?B?UmxRL3lFVlRXaFNFZW84UWNMQytUWDBINEVjMWtBakppUWlrYjA0TzAzNFhP?=
 =?utf-8?B?WHlHK2h2NGR5akwwNVl2SmJWQlpQSFFOOTdMR0R6RXhWTGpqTENLV0NJd29l?=
 =?utf-8?B?U1dMT3hZd1dWcDI3ZGtTUGlUYURJSDhLemVnU3ZXR21hSDcxZmpETldZVEZ2?=
 =?utf-8?B?NGFGbjBaN1hiWVI3QWgrVEM4M1VKVTVEd3lIbTJGWVp0VjJRQWpYd1lheTU5?=
 =?utf-8?B?UjlZRjFVSDZjUXRvSUpFL3Z1bkhPQjRKOUF1S1c3SVRjSCtrTWRicjZRRUZV?=
 =?utf-8?B?RGNuek4yVWsrb0ZWOGpXN1lsbjFnVVh2ZFAvWDJ6bXY2WDd3cXpOMm1EcjdJ?=
 =?utf-8?B?TXpwckdXbGNUZDIvL3BHRWRMR3FoSEFwWVFsNHgxYkt4TWZlbThOWjdTTUFo?=
 =?utf-8?B?YnBha0RualpMRndUTEZpNlFnTFdTUks2aEVpbDlFNjQybkdZSmNTSGhiSWk4?=
 =?utf-8?B?aDcxMFN5Y2l1a09rT25qV0gvNHFoNGdZaVAyNkNLeVUyOEpOYURIZUZBRXpC?=
 =?utf-8?B?QS9zSmlUSTN2OVhDRU9LTFkzdkpseVVRdk9OREVTZzF6TFlDMmxDMy9CU0N6?=
 =?utf-8?B?Q243dG5GOUlSMkhpTGJBL09PNnVmazB5NXZjVU14S2FPQTByRkJEVHppbjV0?=
 =?utf-8?B?QXkyb1Nkc2xBbVFFNEMraXNnZXUxVnNCQmVlQzJJTndhbnBsaExCcHNnWUd0?=
 =?utf-8?B?dDdzbHpjb2RtK0NlelF0dzh6RkJQNk1hSXAwaVRZNWRmUUJXQ0R1K0svTnpO?=
 =?utf-8?B?ejUvQVpFZE5lVDNiQ1FkVW4ySk9QR2h5WTEvb3NQMXZZMWRydk1ubkQrQ1V0?=
 =?utf-8?B?UnZBT0N4cHErSWZqZWpHZy9QVkpOMXRsTU12TEt5TmNhb1RwcTZqa004a0Zs?=
 =?utf-8?B?Y0JoVWdKK2VzODRuTG5qbXRad3l2ekg4SnV3elZtQUxoR1JFMFQyRGxwZVlx?=
 =?utf-8?B?dk9oRkc4b0lDMjVJMWxzWkhmN1ZndG80SHY5NWNsbElFcTdBMnpSTFZ5VWtC?=
 =?utf-8?Q?CvQRaNXXacwVihNM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <93F6A281372A3A45863E70F081EB4973@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jMAoUjboXvJOC5dDqM+DlPJj98n3Y1TgqOdEJyTW3Gm96TBr4H5lT06GOjgLHg35DvmJGBAdqoj5aNyI3uNfJQ8YIIEPT1FOhbIyJrlxy3oYel5YGDQ8Fxa7NPplaYcvXPVGkFwLk/dTLYcFy4wvsVUqa4rS2juzY6or+jTeiI8E6rJZAfLve0wMheS7A9kZUeLd1v6JM524zTgPXKDso3VfSKtnG6ZofDgaLjt6z1DAHQ+hujIMTCEzcog2bIlOlxvJY6J2Xr6yW2kQaI2nHllBEJQXmI1JwrSJ9hRR2PtMnfd7IMHRhAptwZDDPywwtyMM72YgTND9IZeAOv4CVA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: zzCRj+QjNAZVFk4ZaEJjX6RoA1XRrH5cvuMXtmZpGLwUi+0lHlVvKlRQQ4DcwgBf6dBAjgP1g5HmmSDjMWjSisUN1XsddRl99u+4kQItxpmSoi2xUAzwLTOM2Hi78NdvXMjgSqM/OU9kdNMtSJfQRjBJRvrG3gUktVFtJm2oWybz0RAtDD0/BTqSgW+A/vzSzwiID/AOizYimzXXOJ+6jh5Eewk3yDltsUto3wF95hQm9rwBX73EpWB00gvLYBasIU3Dhe3nUG3wm1UBPnw9Cuut8s8wuMmqWQP6FygeEx1M9NLe9sYxB2eVdueslbETGMEM15ixjL4ewnK/Rxtzy8GiFd5u2JhtvRW0HznL0l8qushRF7LOQJ9dvKdD2rD9e7N08vuHlK5t5+oQpCr/uBrzPkzm39VN+59pLCgl679hzDzT7+nf5e5kiNV5zLtUywJfVFzykrwyrvLB44An3EllojlszYfGhR7Won0Ss+PeqPAhJ9ryquuFmMKWl8x4c2vR0a0VputEk1+YyKVVofX9d9iQF2MzfaZbvomQFDA+QkJlIcQpcEZ+gQvvTL6TqVH6AOOkPkrydiMKqQ4FdZeVzdI/05+4ZxqO/OWx+8MDIQdx+lE4dyRCbX4afcZz
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1301a1ea-1024-4615-5c87-08df503638f7
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:36:32.3878 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Op4fyTCONc+9PtoffU7NN07iLRl7UTcBBWXD6k02xPLN24OScFMldDRPifGICTVw3Z8YwwsW5SdSXN4yobNlVBXH/Li8pxDZy1aE9zKm+W0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994402
Received-SPF: pass client-ip=216.71.153.144;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa5.hgst.iphmx.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDExOjU0ICsxMDAwLCBQb3J0aWEgU3RlcGhlbnMgd3JvdGU6
DQo+IFRoaXMgdXBkYXRlcyB0aGUgdHRfYXRsYW50aXMgdGVzdHMgdG8gdGVzdCBBc2NhbG9uIGJv
b3Qgd2l0aCB0aGUgUkNQVQ0KPiBlbmFibGVkIGFuZCBkaXNhYmxlZCwgdG8gZW5zdXJlIHRoZSBS
Q1BVIG1vZGVsaW5nIG9yIGZpcm13YXJlIGRvZXMNCj4gbm90DQo+IGJyZWFrIEFzY2Fsb24uIEl0
IGFsc28gYWRkcyBhIHRlc3QgdGhhdCB0aGUgUkNQVSBib290cyB0aGUgYm9vdHJvbQ0KPiBpbWFn
ZS4NCj4gQm90aCB0ZXN0cyBwdWxsIGluIHRoZSBib290cm9tIGltYWdlIGJ1aWx0IGZyb20gSElM
VFsxXSwgdGhlIGZpcm13YXJlDQo+IHByb2plY3QgZm9yIHRoZSBSQ1BVIG9uIEF0bGFudGlzLg0K
PiANCj4gWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS90ZW5zdG9ycmVudC1yaXNjdi1zb2Z0d2FyZS9o
aWx0DQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBQb3J0aWEgU3RlcGhlbnMgPHBvcnRpYXNAb3NzLnRl
bnN0b3JyZW50LmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWly
LmZyYW5jaXNAd2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqB0ZXN0cy9mdW5jdGlv
bmFsL3Jpc2N2NjQvdGVzdF90dF9hdGxhbnRpcy5weSB8IDM2DQo+ICsrKysrKysrKysrKysrKysr
Ky0tDQo+IMKgMSBmaWxlIGNoYW5nZWQsIDM0IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
DQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvZnVuY3Rpb25hbC9yaXNjdjY0L3Rlc3RfdHRfYXRs
YW50aXMucHkNCj4gYi90ZXN0cy9mdW5jdGlvbmFsL3Jpc2N2NjQvdGVzdF90dF9hdGxhbnRpcy5w
eQ0KPiBpbmRleCA0OGFiZDVjZDI3Li45ZTMyOTY3YjZkIDEwMDc1NQ0KPiAtLS0gYS90ZXN0cy9m
dW5jdGlvbmFsL3Jpc2N2NjQvdGVzdF90dF9hdGxhbnRpcy5weQ0KPiArKysgYi90ZXN0cy9mdW5j
dGlvbmFsL3Jpc2N2NjQvdGVzdF90dF9hdGxhbnRpcy5weQ0KPiBAQCAtMjEsOSArMjEsMzMgQEAg
Y2xhc3MgVFRBdGxhbnRpcyhMaW51eEtlcm5lbFRlc3QpOg0KPiDCoMKgwqDCoMKgwqDCoMKgwqAg
Jzk4MTlkYTE5ZTZlZWYyOTE2ODZmZGQ3YjAyOWVhMDBlNzY0ZGM2MmYvcm9vdGZzL3Jpc2N2NjQv
Jw0KPiDCoMKgwqDCoMKgwqDCoMKgwqAgJ3Jvb3Rmcy5leHQyLmd6JyksDQo+IMKgwqDCoMKgwqDC
oMKgwqANCj4gJ2I2ZWQ5NTYxMDMxMGI3OTU2ZjliZjIwYzRjOWMwYzA1ZmVhNjQ3OTAwZGY0NDFk
YTlkZmU3NjdkMjRlOGIyOGInKQ0KPiArwqDCoMKgIEFTU0VUX0hJTFQgPSBBc3NldCgNCj4gK8Kg
wqDCoMKgwqDCoMKgDQo+ICgnaHR0cHM6Ly9naXRodWIuY29tL3RlbnN0b3JyZW50LXJpc2N2LXNv
ZnR3YXJlL2hpbHQvcmVsZWFzZXMvJw0KPiArwqDCoMKgwqDCoMKgwqDCoCAnZG93bmxvYWQvdjAu
MC4xLWFscGhhL2hpbHQtcm9tLmVsZicpLA0KPiArwqDCoMKgwqDCoMKgwqANCj4gJ2U1ZDY0NWI3
MDY4MTk5M2YyM2ZhZTRlZjhiZGI4OWI1OTUwMWQzMTA5MzRhZGY3ODFlOTA4Nzc4NzRiYjA5NGIn
KQ0KPiDCoA0KPiAtwqDCoMKgIGRlZiBkb190ZXN0X3Jpc2N2NjRfdHRfYXRsYW50aXMoc2VsZiwg
Y29ubmVjdF9kaXNrKToNCj4gK8KgwqDCoCBkZWYgZG9fdGVzdF9yaXNjdjY0X3R0X3JjcHUoc2Vs
Zik6DQo+IMKgwqDCoMKgwqDCoMKgwqAgc2VsZi5zZXRfbWFjaGluZSgndHQtYXRsYW50aXMnKQ0K
PiArDQo+ICvCoMKgwqDCoMKgwqDCoCBoaWx0X3BhdGggPSBzZWxmLkFTU0VUX0hJTFQuZmV0Y2go
KQ0KPiArwqDCoMKgwqDCoMKgwqAgc2VsZi5tYWNoaW5lICs9ICcseC1yY3B1PW9uJw0KPiArwqDC
oMKgwqDCoMKgwqAgc2VsZi52bS5hZGRfYXJncygnLXNtcCcsICc5JykNCj4gK8KgwqDCoMKgwqDC
oMKgIHNlbGYudm0uYWRkX2FyZ3MoJy1kZXZpY2UnLCBmJ2xvYWRlcixmaWxlPXtoaWx0X3BhdGh9
LGNwdS0NCj4gbnVtPTgnKQ0KPiArDQo+ICvCoMKgwqDCoMKgwqDCoCBzZWxmLnZtLnNldF9jb25z
b2xlKGNvbnNvbGVfaW5kZXg9MSkNCj4gK8KgwqDCoMKgwqDCoMKgIHBhdHRlcm4gPSAnSElMVCBi
b290cm9tJw0KPiArDQo+ICvCoMKgwqDCoMKgwqDCoCBzZWxmLnZtLmxhdW5jaCgpDQo+ICvCoMKg
wqDCoMKgwqDCoCBzZWxmLndhaXRfZm9yX2NvbnNvbGVfcGF0dGVybihwYXR0ZXJuKQ0KPiArDQo+
ICvCoMKgwqAgZGVmIGRvX3Rlc3RfcmlzY3Y2NF90dF9hdGxhbnRpcyhzZWxmLCBjb25uZWN0X2Rp
c2ssIHJjcHUpOg0KPiArwqDCoMKgwqDCoMKgwqAgc2VsZi5zZXRfbWFjaGluZSgndHQtYXRsYW50
aXMnKQ0KPiArwqDCoMKgwqDCoMKgwqAgaWYgcmNwdToNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgaGlsdF9wYXRoID0gc2VsZi5BU1NFVF9ISUxULmZldGNoKCkNCj4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgc2VsZi5tYWNoaW5lICs9ICcseC1yY3B1PW9uJw0KPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCBzZWxmLnZtLmFkZF9hcmdzKCctc21wJywgJzknKQ0KPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCBzZWxmLnZtLmFkZF9hcmdzKCctZGV2aWNlJywNCj4gZidsb2FkZXIsZmlsZT17aGls
dF9wYXRofSxjcHUtbnVtPTgnKQ0KPiArDQo+IMKgwqDCoMKgwqDCoMKgwqAga2VybmVsX3BhdGgg
PSBzZWxmLkFTU0VUX0tFUk5FTC5mZXRjaCgpDQo+IMKgwqDCoMKgwqDCoMKgwqAgcm9vdGZzX3Bh
dGggPSBzZWxmLnVuY29tcHJlc3Moc2VsZi5BU1NFVF9ST09URlMpDQo+IMKgDQo+IEBAIC00OCw5
ICs3MiwxNyBAQCBkZWYgZG9fdGVzdF9yaXNjdjY0X3R0X2F0bGFudGlzKHNlbGYsDQo+IGNvbm5l
Y3RfZGlzayk6DQo+IMKgwqDCoMKgwqDCoMKgwqAgc2VsZi52bS5sYXVuY2goKQ0KPiDCoMKgwqDC
oMKgwqDCoMKgIHNlbGYud2FpdF9mb3JfY29uc29sZV9wYXR0ZXJuKHBhdHRlcm4pDQo+IMKgDQo+
ICvCoMKgwqAgZGVmIHRlc3RfcmlzY3Y2NF90dF9hdGxhbnRpc19yY3B1KHNlbGYpOg0KPiArwqDC
oMKgwqDCoMKgwqAgIyB0ZXN0IEFzY2Fsb24gd2l0aCB0aGUgcmNwdSBlbmFibGVkDQo+ICvCoMKg
wqDCoMKgwqDCoCBzZWxmLmRvX3Rlc3RfcmlzY3Y2NF90dF9hdGxhbnRpcyhGYWxzZSwgVHJ1ZSkN
Cj4gKw0KPiDCoMKgwqDCoCBkZWYgdGVzdF9yaXNjdjY0X3R0X2F0bGFudGlzKHNlbGYpOg0KPiDC
oMKgwqDCoMKgwqDCoMKgICMgdHQtYXRsYW50aXMgbWFjaGluZSBoYXMgbm8gUENJIGhvc3QgeWV0
LCBzbyBubyBkaXNrDQo+IC3CoMKgwqDCoMKgwqDCoCBzZWxmLmRvX3Rlc3RfcmlzY3Y2NF90dF9h
dGxhbnRpcyhGYWxzZSkNCj4gK8KgwqDCoMKgwqDCoMKgIHNlbGYuZG9fdGVzdF9yaXNjdjY0X3R0
X2F0bGFudGlzKEZhbHNlLCBGYWxzZSkNCj4gKw0KPiArwqDCoMKgIGRlZiB0ZXN0X3Jpc2N2NjRf
dHRfcmNwdShzZWxmKToNCj4gK8KgwqDCoMKgwqDCoMKgICMgVGVzdCB0aGUgUkNQVSBjb25zb2xl
DQo+ICvCoMKgwqDCoMKgwqDCoCBzZWxmLmRvX3Rlc3RfcmlzY3Y2NF90dF9yY3B1KCkNCj4gwqAN
Cj4gwqANCj4gwqBpZiBfX25hbWVfXyA9PSAnX19tYWluX18nOg0K

