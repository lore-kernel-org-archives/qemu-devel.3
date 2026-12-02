Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2E9606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=YrIb/yx1;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=a69aaOhT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcLg-0005Tq-Ii; Tue, 01 Dec 2026 23:53:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcLV-0005QI-AE; Tue, 01 Dec 2026 23:53:35 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcLT-0004oK-Jq; Tue, 01 Dec 2026 23:53:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796187211; x=1827723211;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=jJ7gn1lPSO5OqhqV322jFE0wzTMrk7wL4K8gEuWJVfY=;
 b=YrIb/yx10LoDzXD0axmTgJMqD2hcfgo4c6nZ664vjxMuyfc/ouUELFtV
 1wi4PicyM5lMbUJ295If1iMo42sHjRGlAeZM/ARtRcLo/6hhtPk8V79Ii
 yavaBB7UbE8tKSCj8mvpMLUMVIaJBSVdpvIAGzfzlLVwHuWmg5Fnq3DMD
 AhWNlo4R8QO9x3h4lknRpg9vEi4YWPXm4g1BZRZNWNRGJ9X22kQeJHYQ0
 Zs4NrBT/QTZzfmjPkCP7zDQt/kFoRRZfLAvklarOqKmiAJF8s+P60oYJ2
 /U1Hql6B5OAs8dUmaMON/N4C8LaMUEaHCaAV7m3aGUkLUTJVo9uyuWHzq g==;
X-CSE-ConnectionGUID: QJhHsRKeTBCribGhmK16sQ==
X-CSE-MsgGUID: ZD6LQ/12QHm04dfpSLk+Xw==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="162203049"
Received: from mail-eastusazon11012069.outbound.protection.outlook.com (HELO
 BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.69])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 12:53:28 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J2qKqr/CWe8/q17k3PmT3pxYgs87ArjIcD+i4QUKwgLwS0RUAgFC940pMS+sbhpmGZhev/OFNuDdZ8wcZPuxD631Zp+mhfT2QT9FwEvnuAp68fLpBqYdhFyEoJ3eyH1ncTikAZwl43MqCuhfAw7dpAgtVgL8m02LRa9y9yrVW/dGt+K4u/GWKyOltO69nC4WsRAyEKumdvF1D2lslh8W/0hGaIrra7IIqnxdDfzOyRpf8+iarzNahsKNc6KLkee7YdvJmnloVzWowt3W6mCOS/HL68Xe7JqrEAOGE3najNzlz6ceNPrcnxe7oc3kYDtgmBwzAix42gLZb4I7GRxYZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jJ7gn1lPSO5OqhqV322jFE0wzTMrk7wL4K8gEuWJVfY=;
 b=uvO987iDJ+haAUbWt81IGXYa/Z9q0GuzdsnM1SANQQ+t1CMO+rYyW3ru7m32FIt1OgkGdUVgv9vqEjVTUK70WKhVR0TkNsNFf7y+qDXlvhuIiECmwiC9cyXqJKxqnsHp7zEIwQ8Mgqcj/Kq7i8ualeC9RynRBfmQzChadJZcvAlCISHYKDXfYOTfHAKz7YldK6g/KRIvLr2eGKgLXWfakh8xou9thbuE5Ov+6PwwkWmvpu7hdjxlrRAEbYscw5itgIl24DRpufuz9AgSKBqUv4dgAXaYeLGsPfjXQ8NJ9lcso1LVO+gvlAacO5fAhylN9XOVesWag3+hjibznO/obA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jJ7gn1lPSO5OqhqV322jFE0wzTMrk7wL4K8gEuWJVfY=;
 b=a69aaOhTqosPxuif4Aulj6EAv5HKSm0H5xc5uWFhP7fzzPu1Up6sBvN9vugodDasQmYApBBhuRzLyxumUOVDhk5oKbX9nFHMnLWW5jI8J9shKXdGODsuGL7sWLRZ9NTTW/vPlxLaDQl5d7P57rBpIQIoxSlXQ7n+7d2mdjGAUiY=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by LV8PR04MB9268.namprd04.prod.outlook.com (2603:10b6:408:256::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 04:53:27 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:53:27 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 13/15] target/riscv/tcg/pmp.c: remove no-op in
 mseccfg_csr_write()
Thread-Topic: [PATCH 13/15] target/riscv/tcg/pmp.c: remove no-op in
 mseccfg_csr_write()
Thread-Index: AQHdfN/gv4qZSvAiK0W6Otb7e8bXeLdJOGIA
Date: Wed, 2 Dec 2026 04:53:27 +0000
Message-ID: <6164e48b5f33c864168e84e759b836b7650e4389.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-14-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-14-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|LV8PR04MB9268:EE_
x-ms-office365-filtering-correlation-id: d1bb5a33-bad3-4ca1-c195-08df50303418
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|1800799024|376014|38070700021|56012099006|261026140227099003|261102123227099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|22082099003|18002099003|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: ZsPQ1WeabuuHha7dLv3Tw51ZkIX+5K6wBy0d+0z4E2TYiVc0CW2IcGZ60fojrJZ5+6vQUSYcSWg+jl9ok85bj175y+a/Q6C71s7DJL90svY7zHHThkRx6Hyb/cMVRC8PuUCXRHS/IKkWbRB6t/wSJKEq0bYcXPSzhFqmRLctROv+RJjCi4JKnFRyRc1nV+NRmkKuqmNnFrQr5aKfNg5Jk+hnO5KXQLGwaHk0Qpsw6nNlsQV4eO07esJe1urLJtdYaiDVaEWh9TPl08jnhYnPn2fbwJML+H7T0Vgtz2ZPUD7EWGR2KuYZFkU9kWfexBEpm73wHK08DqT2qNfPWp7LYesQzKNqeNvgcH+2EQL1F0Ve+kiFtTeQzHenVS8dsCgITHlCEu2mEM1N3JPj6TPTsIhhZYQAzuEFsPxwjgqbQJ+LEMx7vESRdgZbGJRUkbZrFN6XpAUx1mrHAFxMShJsIQ7UCoKeaDtjiJ2B1kDl9mhcmSsi2zBZYRYvNPehMiUfcHtR10rRLe36AkBwY4Oa72gsiDAuyn/Uu1p3dk1zB5vC8dJvmtKXNjjC2cD3A041uOxV5BzSK4RXzSGf9ElEM4YE6ELwi/yWlpd1MvxSzU6ZkK4aOxk4IkQ+h5AdHKCnKY4sYHV1QVB3zuFAgRaeJl2W2lQBBmHeglBLq7wTMdlIDKoHkZyvEpFUloaFMFgvoUSFxnX+vEEk1ov48htfNKeQnVHJckMMi3CB7mrSLjM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(38070700021)(56012099006)(261026140227099003)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QVYrQmZBbENDSHRMNlBqNWx0bm5zLy9mU2FMWTgrQllmR1IrMWIzUm1KalJT?=
 =?utf-8?B?QzJ4c2FMbUlmaFRGQml3bE5nVU5jamNyQnR1SUxEN1F5Q3kwUmZYY3RBWVVu?=
 =?utf-8?B?WTBxWi9maTN0TWRsSnVWd3BzTUZpcFhVdmR1UE9ORlI1dzJVNWpXRnI3c2dI?=
 =?utf-8?B?a2puNVdCSng5N2hNcjAwc1hnN2QxYStjUG5ORm1tSnBQeXRRT3lMb1MvdkJG?=
 =?utf-8?B?clNlWEoxMFcrRHFXRm53S2lxZnhZby9SMjZMRzNqVk1uRnVMa1VmcXhJNmRu?=
 =?utf-8?B?Q1lpay91bU90UDNVWWd3SEYwRVZrbHdFQmh4dHNkcTFobkVzQkwzTW1wSVN2?=
 =?utf-8?B?K25GbTZtVUQ2MFFDeTdGcS9Tc29USU1zTy9UdE8yWmdvY2ZQbnBOOUlkdVJL?=
 =?utf-8?B?cCtrNGMyZkhoeGVEWERMM0xUbjhKVnRjdnAyZjhNS2grbHA5Z25pZ3U1blRQ?=
 =?utf-8?B?WUtiNUh0NG5LMzh2ZktMREJURjRUd1hrTWVwcWg4V2IwN3E2dTFob0ZGVVV5?=
 =?utf-8?B?SFNkeEZKRHUvTzd4Zk9Ndit4RWh2NzQyUW9KQnRSNUYvazAyNmdEK1llbENl?=
 =?utf-8?B?U3Q4THQwa2ZvYnJGOUMwdkJTdTVEWDgydDRiNFdTMTROcFdmZVF4N2dpUGhJ?=
 =?utf-8?B?Zi9vWld6MWdtZGlEaVBoNHk5a1NvRi9lWFRFSytMeDhqbHN3RGh5RnlQYTJj?=
 =?utf-8?B?UnhBN1o5NDE0bzdNVTlJLzhWcFFubTc4dzNTYWYrNGt5cG4vYk9GN0p6bWFi?=
 =?utf-8?B?bjRCclJDODdrTUUrVng3SWdJcUtiNm1ZL0J3WEJ0SlVCZTFuam10RVFnQlRN?=
 =?utf-8?B?THBYZmxHb1ZkcjB6RVpIVEY3MnVWWldxak9XOTgyQjJIMHlrVE5KaUZ0eVZ1?=
 =?utf-8?B?L3IyQ3dDMG53OFdrZWRXNEdnNFp5QytZOW9OWWdrNEZWOXlEL2MzRGlJY3J3?=
 =?utf-8?B?bWV1L2UwVHpjSmh6T01tTTNsS1NPQjZKMjZZYS85QmtTdjQrbXhmT0Ric1c3?=
 =?utf-8?B?aXA1anBuaHhOUlg4bFFtSEFWdDlSTjkvSGRDVmxTSks3dGMraWE1NWVPOGYv?=
 =?utf-8?B?VVRNOG54L3NMQkpTVTJhNnlmTTBlajlGMkVjZUlBa3N3NlFUVkMrcXJteUEr?=
 =?utf-8?B?S0NhWndIcHhkY2dYeFgvQ0VubmtNL0tDaTB2THp4VDVkaHp5OERLaXVCY1pj?=
 =?utf-8?B?bXhuYjBUL3FYMUppNVdwck5wa2V6Y3B2Ym5xMXRCVHFpTWRVY2ZBL1NXSkV3?=
 =?utf-8?B?T01KRUFnNGNsNGZyZ3B1YlRoNnpoVzRnUm1tZDdhODR3a05ROWptM2g1czV1?=
 =?utf-8?B?ZWo4OUpXcG13Z3FCUlVjNGVSdFNoNmZsYzNnVnRsdm1pUitYZ010OXBleUZh?=
 =?utf-8?B?VCtnck82ME1ma0FOUDdIcHdRdnFBREFWcTJxbjNYaHc2UWNGYVpsQWxscVcw?=
 =?utf-8?B?ODBHNHdVNTArMDFqbmF1azFiSEZrMFZtYVpnd2VDYVV1QkpNMmVBZHBxcCtn?=
 =?utf-8?B?clNKNmZpZE80bktGV3dYOHZiWFg5emk1bndmclpEd1ovRUJ5cmZZeWhjRis2?=
 =?utf-8?B?d3dEUVVOWTRjMzd0YU02VnR0NUQvZ1FwbEM3UmR2dzVuREpQUGEzZ0V2YUZC?=
 =?utf-8?B?OXhzYVBZZFRZWktDbHVsRWYrNjBmTnBVYW9vWXFOWGx2dU1WTk1CMm8zeGhC?=
 =?utf-8?B?ODNST1pKQ2hwaEEvWHIvRkJNVWRnc0IwR0ZpTDhyQ3V2cmovT0RzZldyNjkz?=
 =?utf-8?B?N3pvSHhhS254RFpWeFEyNVA5Tkh5aXlxSXhUeWo4cHJQQjduTFNvYlVUc0s1?=
 =?utf-8?B?T00xQ2hEd203MFZ2VWNWNnM3RnFKS3lBaGR3UXZkVEcwYzJYcmhoWkVXM3pt?=
 =?utf-8?B?SlZ0RnI4SHg5eU9ueUQ3eVYybDVCYk9EVWYyUXlENHFNaWlNb0gzUmY4dG8x?=
 =?utf-8?B?RFgwWmZDUjYwWlhRcG9FQkhvdUNkWmpPNzhTNmRVWExiekpyTU8zT0Y1K2Y4?=
 =?utf-8?B?SnpBd3Y2OFhTcW91T0o0T0J5TDNyRmhjRVp3NXZScDl6NlBxbXg3L0ppUnVY?=
 =?utf-8?B?SE5PVzZ2TjhialZNNGtPYm5Nay9jYTlxWGI0MzQwbFp6VEFPMnZ4NlBndU12?=
 =?utf-8?B?SS9tWFB5a3lkSG5mSzFOUGRRck93STNwNXNrZzNtMEw0djFveHIzVm9sUkVl?=
 =?utf-8?B?NkJXU3FCVFBERHZ6WHFFVmw4SG9lMGJkK2NYeG9URUp5OEMwcFZ0WGJ2NEp6?=
 =?utf-8?B?a3kzVTNhcFRIZEo0Q2JHUDMvQUsrc3RqN2NoYjdUNnlYcUtSRDRvdWJ6bkJz?=
 =?utf-8?B?SEJmMm5JZlBTVFpJOWFudTlJWW9JaEdNdW1XaEJtQVViT1VDc1ZEaFhoODln?=
 =?utf-8?Q?KOQs2LPpmIoi5K/A=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DFFFE5B80086E9448BB2CF068269EE53@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GSJx0wkfnzt7uvLUsdBRhpfzpMZewZSm4IM44G/uLf+jr/3zz1Y0N3cXb8EbjGHSaMV/GM93LDud473TIdAlBNJj42Mgd5kCP2j/e4KAOvJectk+VK83P9GJVvpaYMJuv3g7BcACloAt601fT6Z2YT/+eSD1Bl68cDiLVRH7M/8bjgbgNpjMKGZFHxSbMOIYIGDeDTcvnVOKAM8dSJhHFCyriTyw0jnPVe42GUTsKvlJ7LFLe1NXRo5yerpy3+E+JYzmPrAiMEgaZSEKlsNw0qvCYWd3aB0Cr8Ni5dchOpmukCOxi84aYupdVw2B+7xoxktAO83YDpGDtm/3/xbpTw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Vpnbenp8JMeDEzLHQ0g9+rog4VbWKkxgTNVKYEGe7gqdyBU4SQOefEsco3ZUWOP55PDezp61E8VuVkaMs37qrxqrLH/HbwVS+JYCFP26l3Ed6+o4NRQm4wJ4QpPuw0Xu47Sr2oa+ZalBsD3qOZ80qDYbuH+kAsEWDaoIeXKQ5yGSDLQCb7hBiP0shUoHmFCooAP1iDSdES8e4FKLgU1zsL+7h65QAuPSI0PRLG8CM1DpCOokIdneVShY7p2BjzVa5JNQO11uaULRcU04Ncq4lYt0yTZYIXK1bLavEdbWN/D1KC5nuV9C5KC//XKoW4mI2acP5RMcv+ghuOPOnXNwbKK1dXMc+kJbeKhF+DwGj/4XpjStLAEs6xIxDlG4x12ApPOWXBixpmR1VSjer733Lg41ukST0eyYZdYk40iy6SWFaPietY4uBVcqZds1Eff2fRxVIb6dpaiJ6xp7P/y7FdWQ6xBo5XQgZbHlZ4lh19g5iwTdTofjem4m39Gvdb22Ltch9VLgW7NbTlMschQIBgKAPnaHkZQKFvp5xBXnp217PObjFw/v5O4P7ur6jPaw1Bsh3ezOL3HisIA74hSFRU9vmFj3rtxJkSKLZ44aJHBUxfjGox4VACYYPYHL5m/Q
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1bb5a33-bad3-4ca1-c195-08df50303418
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:53:27.1947 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: btc2p4ILbB+d0FcBdJWgUAbbFqHVn6sSZ5a+NoYffW+WDb/XJgbovx0YsK/54LigVW1obyWbWnPNpqHXBvS1NpErr4pWI9eksqXty9jEyGE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR04MB9268
Received-SPF: pass client-ip=68.232.141.245;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa1.hgst.iphmx.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gVGhpcyBpcyBhIG5vLW9wOg0KPiANCj4gwqAgdmFsIHw9ICh2YWwgJiBNU0VD
Q0ZHX01MUEUpOw0KPiANCj4gRG9pbmcgYW4gSU9SIHdpdGggJ3ZhbCcgYW5kIGEgYml0IGZyb20g
J3ZhbCcgYW5kIHN0b3JpbmcgaXQgaW4gJ3ZhbCcNCj4gZG9lcyBub3RoaW5nLiAndmFsJyBpcyB1
bmNoYW5nZWQuDQo+IA0KPiBJZiB3ZSBhbmFseXplIHRoZSBjb21taXQgdGhhdCBpbnRyb2R1Y2Vk
IGl0IHdlIG1pZ2h0IGhhdmUgYSBoaW50IG9uDQo+IHdoYXQNCj4gd2FzIHRoZSBvcmlnaW5hbCBp
bnRlbnQgb2YgdGhpcyBsaW5lIChhIGJpdCBjbGVhciAuLi4gbWF5YmUpLsKgIFdlJ3JlDQo+IGdv
aW5nIHRvIHJld29yayBtc2VjY2ZnX2Nzcl93cml0ZSgpIGluIHRoZSBuZXh0IHBhdGNoIHRob3Vn
aCwgc28NCj4gaW5zdGVhZA0KPiBvZiB0cnlpbmcgdG8gZmlndXJlIGl0IG91dCB3ZSdsbCBqdXN0
IHJlbW92ZSBpdC4NCj4gDQo+IEZpeGVzOiA0OTIzZjY3MmUzZDcgKCJ0YXJnZXQvcmlzY3Y6IElu
dHJvZHVjZSBlbHAgc3RhdGUgYW5kIGVuYWJsaW5nDQo+IGNvbnRyb2xzIGZvciB6aWNmaWxwIikN
Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEhlbnJpcXVlIEJhcmJvemENCj4gPGRhbmllbC5iYXJi
b3phQG9zcy5xdWFsY29tbS5jb20+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxh
bGlzdGFpci5mcmFuY2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+IMKgdGFyZ2V0
L3Jpc2N2L3RjZy9wbXAuYyB8IDUgLS0tLS0NCj4gwqAxIGZpbGUgY2hhbmdlZCwgNSBkZWxldGlv
bnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvdGNnL3BtcC5jIGIvdGFyZ2V0
L3Jpc2N2L3RjZy9wbXAuYw0KPiBpbmRleCAwMjFlYzk3OGI1Li4xN2VjODFmMDI4IDEwMDY0NA0K
PiAtLS0gYS90YXJnZXQvcmlzY3YvdGNnL3BtcC5jDQo+ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cv
cG1wLmMNCj4gQEAgLTcyMCwxMSArNzIwLDYgQEAgdm9pZCBtc2VjY2ZnX2Nzcl93cml0ZShDUFVS
SVNDVlN0YXRlICplbnYsDQo+IHVpbnQ2NF90IHZhbCkNCj4gwqDCoMKgwqDCoMKgwqDCoCB2YWwg
Jj0gfihtYXNrKTsNCj4gwqDCoMKgwqAgfQ0KPiDCoA0KPiAtwqDCoMKgIC8qIE0tbW9kZSBmb3J3
YXJkIGNmaSB0byBiZSBlbmFibGVkIGlmIGNmaSBleHRlbnNpb24gaXMNCj4gaW1wbGVtZW50ZWQg
Ki8NCj4gLcKgwqDCoCBpZiAoZW52X2FyY2hjcHUoZW52KS0+Y2ZnLmV4dF96aWNmaWxwKSB7DQo+
IC3CoMKgwqDCoMKgwqDCoCB2YWwgfD0gKHZhbCAmIE1TRUNDRkdfTUxQRSk7DQo+IC3CoMKgwqAg
fQ0KPiAtDQo+IMKgwqDCoMKgIGVudi0+bXNlY2NmZyA9IHZhbDsNCj4gwqB9DQo+IMKgDQo=

