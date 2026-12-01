Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9606606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=TVxquQV0;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o6B1tgnA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYCWg-0004SL-AZ; Mon, 30 Nov 2026 20:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYCVh-0003jF-BU; Mon, 30 Nov 2026 20:18:24 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYCVc-0001A8-V9; Mon, 30 Nov 2026 20:18:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796087897; x=1827623897;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=UsfmUpOh74XFtM0BE9JETlpNRTp9IvsyKZRhxK+kmgI=;
 b=TVxquQV0CJpj2bJUXB3p/O+9MTKtUWPoYHHqNjtLw050plCJuuVVskql
 yw6ciFm4zSNd6bm2uAYPh0v6Kk3iitYk9prANTD2yfyOB5bzox/a85ZTX
 D5VxielQZ/3nSkhac9GZ27+rHNoT0VGlyed3D+LBPy3tRQ/gLibVQMyLO
 JzdyvKeLwAGWhOqhmAZ2Dj25D8RJye97pCsqb6woDBaxILHkghI0/cq64
 7acKKLS4pBQGxbhgNmJcldwOLyVxHRxF5YskeJ4u5bzR43wI1pX63kyVX
 skS/o7D4NrY+qa9oWer5+w2vbBe0aBMNyYQUXziiyYfp+f7aNk26PFOPG g==;
X-CSE-ConnectionGUID: wY5f3swlQQGXfsphTx+AdA==
X-CSE-MsgGUID: hZSaLY9ARfmFxM4zLur0BQ==
X-IronPort-AV: E=Sophos;i="6.27,243,1786982400"; d="scan'208";a="157910265"
Received: from mail-centralusazon11010070.outbound.protection.outlook.com
 (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.70])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 09:18:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EhvuDtGtya+sXTxJEqfjBN6yl/zCf+1m095KEjDXPPFebsfThE5cR3xI61hxGKLIXXgmFgpbdRD1ntDCiBtrOI51Qm8xVI2cP1OggTyuMbl37eJcftD8pKjPAWw/7bbOCXa5ZXqYFXQU0HH85X54z+iNxZFmGdKphacwyp23W4TZH20RY1vo3NGIoXYXSxCS3L4dn5zdDelShEYElbm8LpVzRMLIGutO3q3lNkOIv+JIxnRx8NflBAAioA9xE/os3bhZnxPVpfH9PyPBvqjckcCF2M8AbOwqXa28XIuLhNvS2TqDvHKBUQTyUHPd9s8IDZkM9iDDz9gCpqCwv0LX2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UsfmUpOh74XFtM0BE9JETlpNRTp9IvsyKZRhxK+kmgI=;
 b=NgHRx2/0T6KHVQ/VrAvpGLsrCkB5C54ksLV28l6eJ+Dz+Q3ZXkk9Nf7loaq974jqkbkg2xO7heTPUs1BB5CVzY7xWYv8xAhd3UsdCiCr1pfFqwTrYYkriBwb4QhVXx+YAJeVRoeZ01HGJ/auMdwku5ZpyPV+zUFzu3p+0Qs/CI1gfsJmo3AjxePsyFP01Tr81tkuAFdq6lyQwO562S9M20hP+QHf3+hmOFYMwXwNyms6dhLAyovOrpGBWhPWeFvV4zj4xXd+wSr23CWZd3AsCvH+VsqIBkRKgTsVwXv4oTHndQv44cxAcBG6HDg5jAAH8UoCvfiwIEPFlOjwoZVKKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UsfmUpOh74XFtM0BE9JETlpNRTp9IvsyKZRhxK+kmgI=;
 b=o6B1tgnAMpXTvKzXrOTAk7ZAfyR8GJfFqxizcG4AWswF9ph7ZrjKWvMU3J6xlRCHNrSYFolgH6DmP7QqZxPCZqumSMbskglbOfUYu0rPqeGI60vPZyt57W0VntVeFFwGOzVihaWrkfp1fpkToQ4CRNuuMJy7Z9s7+Yo6tB/8Ku8=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by BL1PR04MB558963.namprd04.prod.outlook.com (2603:10b6:208:244::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 01:18:11 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:18:10 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "chao.liu@processmission.com" <chao.liu@processmission.com>, "anjo@rev.ng"
 <anjo@rev.ng>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "zhiwei_liu@linux.alibaba.com"
 <zhiwei_liu@linux.alibaba.com>, "qemu-ppc@nongnu.org" <qemu-ppc@nongnu.org>,
 "qemu-s390x@nongnu.org" <qemu-s390x@nongnu.org>,
 "pierrick.bouvier@oss.qualcomm.com" <pierrick.bouvier@oss.qualcomm.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>, "daniel.barboza@oss.qualcomm.com"
 <daniel.barboza@oss.qualcomm.com>
Subject: Re: [PATCH 17/24] target/riscv: Partially revert use of tb->cs_base
Thread-Topic: [PATCH 17/24] target/riscv: Partially revert use of tb->cs_base
Thread-Index: AQHdff89NWMpInm2MkagpCGq/EnOFLdHZ6iA
Date: Tue, 1 Dec 2026 01:18:10 +0000
Message-ID: <3cc0227ed2533a5640bbdf33aad91cd013172b22.camel@wdc.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-18-philmd@oss.qualcomm.com>
In-Reply-To: <20261126233604.67722-18-philmd@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|BL1PR04MB558963:EE_
x-ms-office365-filtering-correlation-id: b2be3b04-ddbc-4b19-a691-08df4f48f6e2
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|19092799006|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|38070700021|22082099003;
x-microsoft-antispam-message-info: tGfW81I/cCQ/lbVUD/eRH+hm9EyAAQJhJi8IVl2ISy0CmOQc75tvaAUoCFs0Tka4HsckHz5kDb/bolL67FzHK5Ale1yLvkiIjKlcjQYt0u4ZPXcQmd4C5q1jQwOS0FkvgmH0NZHkpKIxr+2cRAoT4iUenmBvjxmcIm1uLh8AnRvaLJOetDtcU/ThmNvKzVAlP5PkK3q2uYHrSuvhkqylwzqsHAa9knOc4pGex/2P4qIW7KvZNPWHjIad9qs9ZsQ38XlFGUxU3C0UT1Uke99E2ZXNpDpSy2nmwJFCSzCEC/L8K2JIiuiYWRA9vTOpFxzO+Sg+q+R39pIuQ4XwVljVt+tLLbEU9Lvr/44gmo9YDUAyYpa5QxZcmr/0ymiq98lW4hPkpFtD2iLjZxgzg4T4dYw39bDHfXF/lIRC1d7sU+NS7nAbcEJX8YOFLyMXCZyQvSY4Yz9RjSVDcoDlQ7kRgXZnWa6xECyj86EaKbZOkGis92gp5B49BVNZCdG23vw2Sl81t2uLlw6mJuFAg59Z+HOt6OT3WdCGjBosItwuQEUCVRoFT5m6KyQZ5/3CjvE1fET0HDmZ61SMSLjM9BPZ9w3LfvaB8XSjAQ58gp144Aq/UoToy79ArITfscRmjhNNQFYSyCZK+MZz1BPQPnxedc6Zf8rf7Ecdgt5RP6Z2uabDMQt80SX+E1EIzD57C0pg+lh1IZzzGvVJMMdlcZ9b5hwnLEm1j+mxXawQRPlyUf4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(38070700021)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YWFTcEFRVXAzSlY5S09PSmRWc2szQ25mck12TE1mZjgxMUdEdGJWWmUrbDhq?=
 =?utf-8?B?RWZOZ0RMcGZrV3V1UXRUNFBlZlF3WElpWDdualRuVUpCaUV3dDlGYkppdHNw?=
 =?utf-8?B?bUwrU1FUUEtVbTZsMGIweDd1TXpOemVkdWZ6VWp6Q3hVSThhY0ttdCt6VUVr?=
 =?utf-8?B?c0tTV0plQTdWQjFkNzkxd2VmbnNFWXY5ZTVxM0I3UnN3SGloOHJ5SVZkaWRw?=
 =?utf-8?B?QmdGUjRhOHJRbmMxYkxQbm03YVBRZTNkVjlXUnBWN21YRjUzU2ovZUZGNnY0?=
 =?utf-8?B?Z3gwMktSQmw3SmZOamZLN2l4dHJKdlRrOE5aVHNydTNqYnJxNUw1RXZRMFk3?=
 =?utf-8?B?bG5uWGRhaXRGQ1ZGcGFhRlVFalBiUjJBWWZOa2tqaFBmSjMvQVZiUW52T0Zh?=
 =?utf-8?B?bWZzaTZnK2pldjBXRVFxdVV0YlJtT0dEQjBYZ1lSTGlZMktPQmZUbU1uOWJJ?=
 =?utf-8?B?bVRzNDJaNjJZUmt5YkxOc3Iwa0tvazRUdWV4cTRQTThqVW1OdE81UlkwL0NF?=
 =?utf-8?B?TS9QYVcxbUJlYTRrRUp6ZUN4T0pKcE1LTTl0UDJLdXhlbktQaytvQWhsTkJm?=
 =?utf-8?B?Mk5RVmdaS2puN0pISGxJc1F2akFtcXNGc1FVaVU0QXdtdVpzZmNsVkdZZWFZ?=
 =?utf-8?B?bG9za0kyU3ZzK2FjY1NQQnR1K3IyMmFJdHltckpYZzNEYWI2VUNocDE4cit4?=
 =?utf-8?B?YW55Z3lqMkkxZFI4c0tTYVc0ZnBFOGxYK2pRVlJqUEdYWUt0WTVDbTErVEUz?=
 =?utf-8?B?KzVTZWRuOEpjYkd1MGVVR3NRNzJ6Q1crc2UrMDNqWW8vbk5kUzNUeTNiaVVM?=
 =?utf-8?B?L3lRMUk4V2hVcDFlREhMTTdSd3BQUnh4Y2ZQb1ZLWm1jUlRjVTFDb3hjSHFM?=
 =?utf-8?B?ZjlzQkFoWWtvUktQb0JuQjJjVldVdXJ2WkxvRzBETm5XZzFlRStYUTZpN2xG?=
 =?utf-8?B?cklNVGhoTmN1RmorOU9aVzZPbWtId0NBTUdERDArVWVQV2tyRUp4SVd5Qjds?=
 =?utf-8?B?WFg1MW9ERUF2Qmdab3F2WXVDV3NaVHNDTDJTeWhwVC83eUFjY0ZqSzVjbjFK?=
 =?utf-8?B?ZTkyNGFDek5VVWxFSk1DWjB5eEswS3hZNzdQcHBYbHUrZjltTmdoWDdXOUg1?=
 =?utf-8?B?R256eFlPb3dacFBWVW1vcEV2Q2dxUHo2OENqRklMd3p2NWgrYldVelQ3enYx?=
 =?utf-8?B?VnhaZVRBZTJaNi9sRnZ0eVNPMkVZbkNVbTdZbEJ0a2R6emh6SVhJeURvcmp3?=
 =?utf-8?B?bityWHZCMGZSOVhIL2ZaUW5TRGNwWk54VEhqSE8rRzBBRkc2UFM2L21nL0RU?=
 =?utf-8?B?WUdPN1ByNFFITjJRdnM2OTBPVG44VjVocTk3SVRDOHA3b3gxN1NDUGhMU29i?=
 =?utf-8?B?R0Ywdmg0UDY4WC9CT2x6cmNkd0JpY2RmRXd3ek5tSUlGcFVGNjVQVDNPQ09j?=
 =?utf-8?B?K21kTEJoMGVrK09sSWxhMEo2VlVNSThveEhMa1JxSnRhYmo2SEhOZjlkSmRZ?=
 =?utf-8?B?T0lFeFhnQnBSQ1N3K05pRlAyRGs3NEZNcThPMWF5UjFxZENiVExMckF3d1Ba?=
 =?utf-8?B?MGpHUGdXbFk1ZFdrSitQRXpYTkRPV3QrTFZLYjRaTFZOQ2dXcnpqSk1rd2FL?=
 =?utf-8?B?YjVpWGpFU1VRWVpqVmVhVS81blpoc1lYVy9vK2FWV243VmlrVEh0dGtRc2xK?=
 =?utf-8?B?M1RaSFg1d2prbjhnWnZlNHN1WElHaFhzNUxDY3RCRDZubW13dHZKRHVUWStm?=
 =?utf-8?B?elhDSi9PSHJoV2x2emNURlNYUVMvYmE4enRyVVk0ckRkOEk3S0VIcWZBeHpN?=
 =?utf-8?B?RVhsZWd5b1d0MXo2eGRja3JndUZZMjhjaXZRL1VVK2VMK09FY1JJRi9Icld2?=
 =?utf-8?B?QndvZGNFU3VGTWFVeEZYRXo0M2U3RG9uOU40WmdYdFlQcURyTzNGazVKZG9Y?=
 =?utf-8?B?aWx6WkRnb2pmR3FEaG1saDdNQ1h0NUZyWXdWY05uZzh6MUJSUTN5WGFKMUYw?=
 =?utf-8?B?NmdmRjhoalVxWjZkZEh5OGhqTEdSTFQrTDd5ek1IZWg1c3A1RnJDa0RNaVl3?=
 =?utf-8?B?NUFkTnV2ZnNCbEFvWkZ2U2d1NEhuNGpLajZHT0cvVVRDRG9ub0RBbWlwbVdY?=
 =?utf-8?B?eWpRZ1pjcWcxako3QjV2TGZVQUovbEZ3WEZaRkUrT3RDQTIvRVI3cWpCTW1j?=
 =?utf-8?B?NDhIcFFPWkZ3RXNqM2Zvenc4dmhDU01icDcrWUJMUDVDTk9VTWEvYjZlTTF2?=
 =?utf-8?B?TktMc2xlendrTUxCelBscDRSbGdzV0dOZ2RRdEVaKytyU3hUYksxNGZhdS9m?=
 =?utf-8?B?aXBUZSs4Y0dDa2U0Q0dCdHFWbStqeDVqaHpGZjh2OHVnZ01TdFVOUmtJMXpW?=
 =?utf-8?Q?zCcGh6SW8MMVfk4c=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F8784EB244D7A447A45DF56299B3B61A@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FNZiJniJR7kuVxbrnBGs60VeVi8eGJc+FR5+0D8qYyU3MUDX7MN9hz1nZx0hmuGCuDb8LiRAcNQv1F5pwDqSCwhYgozJjJaCbMGeYO9wLGhXsOJUG4zJvRcjBGjWWEkvB2sefQ2pEGAWeS70e5XXQtP3LN7txeyVhMzYnuv2yQWjvhdgzGAIUKZ0IghoLZJn8HGMLPWCa5e0djDd/GuJPepgRuGgSk3cIR97NTfAG8nf06A0v5D+NFpK7jVWtOaCqEdwJC7MErdx7qhhTAElFZ4laq/0VmcnocmcOLpZSkZO4QhJh48GDq6kFmJg6LomjLkSYbNLD7wVDU7ExT+DRQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: krLPYkRuQRvLwapgbi+qVtD672uwiqP+uquz4UaF9nATOdvbLECgWcYHkkh0XUYbRK/VMo3M7ApccfUIi7egHZq4bwXMulYhTUkr0FNAUV0OIoZP1IBOQ2vnmsQS6TY+lZ0+zjzcp6jWsnNS8EZIDzrrLpkUDy/UNrza+Xv+Eo8Z1j/cIt0HPqzpSoaYyw5KLynSIjH92b5IZyp8JYqQdpVW/RS2za+oG0/rEZIsP1GzIRS8tlHYbTA+aLDAzQmQdxyzHtAZgSiRKWbPfP7/axVOSkkiHw7jmsHge8EpwVhd/9oNXjMP+h8aXXoMIqS7KSF9vTmy6sYnlR93P3LoanLkq0xhI8j15x+GIdtHI3B08OQusM1mXyGU1c615PYg5R6Q0Cj3moHgIRqczNWKD9SNis13QHd0ZF4usOQHcdgJNaB8cBcLXIx5V7r75IhdJZgPKvUq0sYax8qsciW7WQmvl2Zs/lcG9KFKzoupV2H4uzR+pZWiDIASqmLiqYoH+IBpQQya6LDTF0Mjrjp1p/YgZhZKSILdwhL0uXUIkm9klpvauuOZJXTTAQ2tkfXmARfHmsF8JBMI5v1wsYmlincBV2bBwPXVzrw7EH3UPUa3wxgVztK5nDZF0T2WaboX
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2be3b04-ddbc-4b19-a691-08df4f48f6e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:18:10.6998 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b39gKw+6MFhB+S+r+69RWQJGEjpV3FQ7ktj0UWCO7GT5vTGGRUMJ8lIXrZQxDUfO3Rwcz1sPRdg2sGjVzd/fnOugXn7X7YlBxHdoEwFMnzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR04MB558963
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=788fc5a3f=Alistair.Francis@wdc.com;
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTExLTI3IGF0IDAwOjM1ICswMTAwLCBQaGlsaXBwZSBNYXRoaWV1LURhdWTD
qSB3cm90ZToNCj4gUGFydGlhbGx5IHJldmVydCBjb21taXQgMWM4OGFiOWU3N2JkICgidGFyZ2V0
L3Jpc2N2OiBVc2UgdGhlDQo+IHRiLT5jc19iYXNlIGFzIHRoZSBleHRlbmQgdGIgZmxhZ3MiKTog
bm93IHRoYXQNCj4gVHJhbnNsYXRpb25CbG9jazo6ZmxhZ3MNCj4gaXMgNjQtYml0LCBrZWVwIG9u
bHkgbWlzYV9leHQgaW4gdGItPmNzX2Jhc2UgKGFzIGluIDU1YjQ5MGI1OGZiZikgYW5kDQo+IG1v
dmUgdGhlIG90aGVyIGV4dGVuZGVkIGZsYWdzIChBTFRGTVQsIEJJR19FTkRJQU4sIFNERVhUX1NU
RVApIGludG8NCj4gVEJfRkxBR1MgYXQgYml0cyAzMisuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBQ
aGlsaXBwZSBNYXRoaWV1LURhdWTDqSA8cGhpbG1kQG9zcy5xdWFsY29tbS5jb20+DQoNClJldmll
d2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+DQoNCkFs
aXN0YWlyDQoNCj4gLS0tDQo+IMKgaW5jbHVkZS9leGVjL3RyYW5zbGF0aW9uLWJsb2NrLmggfMKg
IDIgKy0NCj4gwqB0YXJnZXQvcmlzY3YvY3B1LmjCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHzCoCA4ICsrKy0tLS0tDQo+IMKgdGFyZ2V0L3Jpc2N2L3RjZy90Y2ctY3B1LmPCoMKgwqDCoMKg
wqAgfCAxMiArKysrKy0tLS0tLS0NCj4gwqB0YXJnZXQvcmlzY3YvdGNnL3RyYW5zbGF0ZS5jwqDC
oMKgwqAgfMKgIDcgKysrLS0tLQ0KPiDCoDQgZmlsZXMgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygr
KSwgMTcgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9leGVjL3RyYW5z
bGF0aW9uLWJsb2NrLmgNCj4gYi9pbmNsdWRlL2V4ZWMvdHJhbnNsYXRpb24tYmxvY2suaA0KPiBp
bmRleCBmOWY0ODc2ZTZkZDMuLjQ5MWRlMjRkNzFiOSAxMDA2NDQNCj4gLS0tIGEvaW5jbHVkZS9l
eGVjL3RyYW5zbGF0aW9uLWJsb2NrLmgNCj4gKysrIGIvaW5jbHVkZS9leGVjL3RyYW5zbGF0aW9u
LWJsb2NrLmgNCj4gQEAgLTY1LDcgKzY1LDcgQEAgc3RydWN0IFRyYW5zbGF0aW9uQmxvY2sgew0K
PiDCoMKgwqDCoMKgICogYXJtOiBhbiBleHRlbnNpb24gb2YgdGItPmZsYWdzLA0KPiDCoMKgwqDC
oMKgICogczM5MHg6IGluc3RydWN0aW9uIGRhdGEgZm9yIEVYRUNVVEUsDQo+IMKgwqDCoMKgwqAg
KiBzcGFyYzogdGhlIG5leHQgcGMgb2YgdGhlIGluc3RydWN0aW9uIHF1ZXVlIChmb3IgZGVsYXkN
Cj4gc2xvdHMpLA0KPiAtwqDCoMKgwqAgKiByaXNjdjogYW4gZXh0ZW5zaW9uIG9mIHRiLT5mbGFn
cy4NCj4gK8KgwqDCoMKgICogcmlzY3Y6IG1pc2FfZXh0Lg0KPiDCoMKgwqDCoMKgICovDQo+IMKg
wqDCoMKgIHVpbnQ2NF90IGNzX2Jhc2U7DQo+IMKgDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlz
Y3YvY3B1LmggYi90YXJnZXQvcmlzY3YvY3B1LmgNCj4gaW5kZXggNDlhMTE4NmJkYmIyLi5iZTVk
NTIwZTIwMGIgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi9jcHUuaA0KPiArKysgYi90YXJn
ZXQvcmlzY3YvY3B1LmgNCj4gQEAgLTc3NywxMiArNzc3LDEwIEBAIEZJRUxEKFRCX0ZMQUdTLCBC
Q0ZJX0VOQUJMRUQsIDI4LCAxKQ0KPiDCoC8qIElmIHBvaW50ZXIgbWFza2luZyBzaG91bGQgYmUg
YXBwbGllZCBhbmQgYWRkcmVzcyBzaWduIGV4dGVuZGVkICovDQo+IMKgRklFTEQoVEJfRkxBR1Ms
IFBNX1BNTSwgMjksIDIpDQo+IMKgRklFTEQoVEJfRkxBR1MsIFBNX1NJR05FWFRFTkQsIDMxLCAx
KQ0KPiAtDQo+IC1GSUVMRChFWFRfVEJfRkxBR1MsIE1JU0FfRVhULCAwLCAzMikNCj4gLUZJRUxE
KEVYVF9UQl9GTEFHUywgQUxURk1ULCAzMiwgMSkNCj4gLUZJRUxEKEVYVF9UQl9GTEFHUywgQklH
X0VORElBTiwgMzMsIDEpDQo+ICtGSUVMRChUQl9GTEFHUywgQUxURk1ULCAzMiwgMSkNCj4gK0ZJ
RUxEKFRCX0ZMQUdTLCBCSUdfRU5ESUFOLCAzMywgMSkNCj4gwqAvKiBzZGV4dCBzaW5nbGUtc3Rl
cCBuZWVkcyBhIFRCIGZsYWcgdG8gYnVpbGQgMS1pbnNuIFRCcyAqLw0KPiAtRklFTEQoRVhUX1RC
X0ZMQUdTLCBTREVYVF9TVEVQLCAzNCwgMSkNCj4gK0ZJRUxEKFRCX0ZMQUdTLCBTREVYVF9TVEVQ
LCAzNCwgMSkNCj4gwqANCj4gwqAjaWZkZWYgVEFSR0VUX1JJU0NWMzINCj4gwqAjZGVmaW5lIHJp
c2N2X2NwdV9teGwoZW52KcKgICgodm9pZCkoZW52KSwgTVhMX1JWMzIpDQo+IGRpZmYgLS1naXQg
YS90YXJnZXQvcmlzY3YvdGNnL3RjZy1jcHUuYyBiL3RhcmdldC9yaXNjdi90Y2cvdGNnLWNwdS5j
DQo+IGluZGV4IDM2MjQ3MWQ3YzhlNC4uN2EwNjk3OWY5YmVlIDEwMDY0NA0KPiAtLS0gYS90YXJn
ZXQvcmlzY3YvdGNnL3RjZy1jcHUuYw0KPiArKysgYi90YXJnZXQvcmlzY3YvdGNnL3RjZy1jcHUu
Yw0KPiBAQCAtMTA1LDcgKzEwNSw2IEBAIHN0YXRpYyBUQ0dUQkNQVVN0YXRlDQo+IHJpc2N2X2dl
dF90Yl9jcHVfc3RhdGUoQ1BVU3RhdGUgKmNzKQ0KPiDCoMKgwqDCoCBSSVNDVkNQVSAqY3B1ID0g
ZW52X2FyY2hjcHUoZW52KTsNCj4gwqDCoMKgwqAgUklTQ1ZFeHRTdGF0dXMgZnMsIHZzOw0KPiDC
oMKgwqDCoCB1aW50NjRfdCBmbGFncyA9IDA7DQo+IC3CoMKgwqAgdWludDY0X3QgZXh0X2ZsYWdz
ID0gMDsNCj4gwqDCoMKgwqAgYm9vbCBwbV9zaWduZXh0ID0gcmlzY3ZfY3B1X3ZpcnRfbWVtX2Vu
YWJsZWQoZW52LCBmYWxzZSk7DQo+IMKgDQo+IMKgwqDCoMKgIGlmIChjcHUtPmNmZy5leHRfenZl
MzJ4KSB7DQo+IEBAIC0xMzYsNyArMTM1LDcgQEAgc3RhdGljIFRDR1RCQ1BVU3RhdGUNCj4gcmlz
Y3ZfZ2V0X3RiX2NwdV9zdGF0ZShDUFVTdGF0ZSAqY3MpDQo+IMKgwqDCoMKgwqDCoMKgwqAgZmxh
Z3MgPSBGSUVMRF9EUDY0KGZsYWdzLCBUQl9GTEFHUywgVk1BLA0KPiDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgRklFTERfRVg2NChlbnYtPnZ0
eXBlLCBWVFlQRSwgVk1BKSk7DQo+IMKgwqDCoMKgwqDCoMKgwqAgZmxhZ3MgPSBGSUVMRF9EUDY0
KGZsYWdzLCBUQl9GTEFHUywgVlNUQVJUX0VRX1pFUk8sIGVudi0NCj4gPnZzdGFydCA9PSAwKTsN
Cj4gLcKgwqDCoMKgwqDCoMKgIGV4dF9mbGFncyA9IEZJRUxEX0RQNjQoZXh0X2ZsYWdzLCBFWFRf
VEJfRkxBR1MsIEFMVEZNVCwNCj4gYWx0Zm10KTsNCj4gK8KgwqDCoMKgwqDCoMKgIGZsYWdzID0g
RklFTERfRFA2NChmbGFncywgVEJfRkxBR1MsIEFMVEZNVCwgYWx0Zm10KTsNCj4gwqDCoMKgwqAg
fSBlbHNlIHsNCj4gwqDCoMKgwqDCoMKgwqDCoCBmbGFncyA9IEZJRUxEX0RQNjQoZmxhZ3MsIFRC
X0ZMQUdTLCBWSUxMLCAxKTsNCj4gwqDCoMKgwqAgfQ0KPiBAQCAtMTk0LDE5ICsxOTMsMTggQEAg
c3RhdGljIFRDR1RCQ1BVU3RhdGUNCj4gcmlzY3ZfZ2V0X3RiX2NwdV9zdGF0ZShDUFVTdGF0ZSAq
Y3MpDQo+IMKgwqDCoMKgIGZsYWdzID0gRklFTERfRFA2NChmbGFncywgVEJfRkxBR1MsIFBNX1BN
TSwNCj4gcmlzY3ZfcG1fZ2V0X3BtbShlbnYpKTsNCj4gwqDCoMKgwqAgZmxhZ3MgPSBGSUVMRF9E
UDY0KGZsYWdzLCBUQl9GTEFHUywgUE1fU0lHTkVYVEVORCwgcG1fc2lnbmV4dCk7DQo+IMKgDQo+
IC3CoMKgwqAgZXh0X2ZsYWdzID0gRklFTERfRFA2NChleHRfZmxhZ3MsIEVYVF9UQl9GTEFHUywg
TUlTQV9FWFQsIGVudi0NCj4gPm1pc2FfZXh0KTsNCj4gLcKgwqDCoCBleHRfZmxhZ3MgPSBGSUVM
RF9EUDY0KGV4dF9mbGFncywgRVhUX1RCX0ZMQUdTLCBCSUdfRU5ESUFOLA0KPiAtwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtb19lbmRpYW5fZW52
KGVudikgPT0gTU9fQkUpOw0KPiArwqDCoMKgIGZsYWdzID0gRklFTERfRFA2NChmbGFncywgVEJf
RkxBR1MsIEJJR19FTkRJQU4sDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBtb19lbmRpYW5fZW52KGVudikgPT0gTU9fQkUpOw0KPiDCoCNpZm5kZWYgQ09O
RklHX1VTRVJfT05MWQ0KPiDCoMKgwqDCoCBpZiAoY3B1LT5jZmcuZXh0X3NkZXh0ICYmICFlbnYt
PmRlYnVnX21vZGUgJiYgKGVudi0+ZGNzciAmDQo+IERDU1JfU1RFUCkpIHsNCj4gLcKgwqDCoMKg
wqDCoMKgIGV4dF9mbGFncyA9IEZJRUxEX0RQNjQoZXh0X2ZsYWdzLCBFWFRfVEJfRkxBR1MsIFNE
RVhUX1NURVAsDQo+IDEpOw0KPiArwqDCoMKgwqDCoMKgwqAgZmxhZ3MgPSBGSUVMRF9EUDY0KGZs
YWdzLCBUQl9GTEFHUywgU0RFWFRfU1RFUCwgMSk7DQo+IMKgwqDCoMKgIH0NCj4gwqAjZW5kaWYN
Cj4gwqANCj4gwqDCoMKgwqAgcmV0dXJuIChUQ0dUQkNQVVN0YXRlKXsNCj4gwqDCoMKgwqDCoMKg
wqDCoCAucGMgPSBlbnYtPnhsID09IE1YTF9SVjMyID8gZW52LT5wYyAmIFVJTlQzMl9NQVggOiBl
bnYtPnBjLA0KPiDCoMKgwqDCoMKgwqDCoMKgIC5mbGFncyA9IGZsYWdzLA0KPiAtwqDCoMKgwqDC
oMKgwqAgLmNzX2Jhc2UgPSBleHRfZmxhZ3MsDQo+ICvCoMKgwqDCoMKgwqDCoCAuY3NfYmFzZSA9
IGVudi0+bWlzYV9leHQsDQo+IMKgwqDCoMKgIH07DQo+IMKgfQ0KPiDCoA0KPiBkaWZmIC0tZ2l0
IGEvdGFyZ2V0L3Jpc2N2L3RjZy90cmFuc2xhdGUuYw0KPiBiL3RhcmdldC9yaXNjdi90Y2cvdHJh
bnNsYXRlLmMNCj4gaW5kZXggMjU1NDMzNTkzZGQ5Li5iODEwYjkxZGMyNmEgMTAwNjQ0DQo+IC0t
LSBhL3RhcmdldC9yaXNjdi90Y2cvdHJhbnNsYXRlLmMNCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3Rj
Zy90cmFuc2xhdGUuYw0KPiBAQCAtMTMyNCw3ICsxMzI0LDYgQEAgc3RhdGljIHZvaWQNCj4gcmlz
Y3ZfdHJfaW5pdF9kaXNhc19jb250ZXh0KERpc2FzQ29udGV4dEJhc2UgKmRjYmFzZSwgQ1BVU3Rh
dGUgKmNzKQ0KPiDCoMKgwqDCoCBSSVNDVkNQVUNsYXNzICptY2MgPSBSSVNDVl9DUFVfR0VUX0NM
QVNTKGNzKTsNCj4gwqDCoMKgwqAgUklTQ1ZDUFUgKmNwdSA9IFJJU0NWX0NQVShjcyk7DQo+IMKg
wqDCoMKgIHVpbnQ2NF90IHRiX2ZsYWdzID0gY3R4LT5iYXNlLnRiLT5mbGFnczsNCj4gLcKgwqDC
oCB1aW50NjRfdCBleHRfdGJfZmxhZ3MgPSBjdHgtPmJhc2UudGItPmNzX2Jhc2U7DQo+IMKgDQo+
IMKgwqDCoMKgIGN0eC0+cGNfc2F2ZSA9IGN0eC0+YmFzZS5wY19maXJzdDsNCj4gwqDCoMKgwqAg
Y3R4LT5wcml2ID0gRklFTERfRVg2NCh0Yl9mbGFncywgVEJfRkxBR1MsIFBSSVYpOw0KPiBAQCAt
MTM0NCw3ICsxMzQzLDcgQEAgc3RhdGljIHZvaWQNCj4gcmlzY3ZfdHJfaW5pdF9kaXNhc19jb250
ZXh0KERpc2FzQ29udGV4dEJhc2UgKmRjYmFzZSwgQ1BVU3RhdGUgKmNzKQ0KPiDCoMKgwqDCoCBj
dHgtPmNmZ192dGFfYWxsXzFzID0gY3B1LT5jZmcucnZ2X3RhX2FsbF8xczsNCj4gwqDCoMKgwqAg
Y3R4LT52c3RhcnRfZXFfemVybyA9IEZJRUxEX0VYNjQodGJfZmxhZ3MsIFRCX0ZMQUdTLA0KPiBW
U1RBUlRfRVFfWkVSTyk7DQo+IMKgwqDCoMKgIGN0eC0+dmxfZXFfdmxtYXggPSBGSUVMRF9FWDY0
KHRiX2ZsYWdzLCBUQl9GTEFHUywgVkxfRVFfVkxNQVgpOw0KPiAtwqDCoMKgIGN0eC0+YWx0Zm10
ID0gRklFTERfRVg2NChleHRfdGJfZmxhZ3MsIEVYVF9UQl9GTEFHUywgQUxURk1UKTsNCj4gK8Kg
wqDCoCBjdHgtPmFsdGZtdCA9IEZJRUxEX0VYNjQodGJfZmxhZ3MsIFRCX0ZMQUdTLCBBTFRGTVQp
Ow0KPiDCoMKgwqDCoCBjdHgtPm1pc2FfbXhsX21heCA9IG1jYy0+ZGVmLT5taXNhX214bF9tYXg7
DQo+IMKgwqDCoMKgIGN0eC0+eGwgPSBGSUVMRF9FWDY0KHRiX2ZsYWdzLCBUQl9GTEFHUywgWEwp
Ow0KPiDCoMKgwqDCoCBjdHgtPmFkZHJlc3NfeGwgPSBGSUVMRF9FWDY0KHRiX2ZsYWdzLCBUQl9G
TEFHUywgQVhMKTsNCj4gQEAgLTEzNjIsMTEgKzEzNjEsMTEgQEAgc3RhdGljIHZvaWQNCj4gcmlz
Y3ZfdHJfaW5pdF9kaXNhc19jb250ZXh0KERpc2FzQ29udGV4dEJhc2UgKmRjYmFzZSwgQ1BVU3Rh
dGUgKmNzKQ0KPiDCoMKgwqDCoCBjdHgtPmJjZmlfZW5hYmxlZCA9IEZJRUxEX0VYNjQodGJfZmxh
Z3MsIFRCX0ZMQUdTLA0KPiBCQ0ZJX0VOQUJMRUQpOw0KPiDCoMKgwqDCoCBjdHgtPmZjZmlfbHBf
ZXhwZWN0ZWQgPSBGSUVMRF9FWDY0KHRiX2ZsYWdzLCBUQl9GTEFHUywNCj4gRkNGSV9MUF9FWFBF
Q1RFRCk7DQo+IMKgwqDCoMKgIGN0eC0+ZmNmaV9lbmFibGVkID0gRklFTERfRVg2NCh0Yl9mbGFn
cywgVEJfRkxBR1MsDQo+IEZDRklfRU5BQkxFRCk7DQo+IC3CoMKgwqAgY3R4LT5zZGV4dF9zdGVw
ID0gRklFTERfRVg2NChleHRfdGJfZmxhZ3MsIEVYVF9UQl9GTEFHUywNCj4gU0RFWFRfU1RFUCk7
DQo+ICvCoMKgwqAgY3R4LT5zZGV4dF9zdGVwID0gRklFTERfRVg2NCh0Yl9mbGFncywgVEJfRkxB
R1MsIFNERVhUX1NURVApOw0KPiDCoMKgwqDCoCBjdHgtPnplcm8gPSB0Y2dfY29uc3RhbnRfdGwo
MCk7DQo+IMKgwqDCoMKgIGN0eC0+dmlydF9pbnN0X2V4Y3AgPSBmYWxzZTsNCj4gwqDCoMKgwqAg
Y3R4LT5kZWNvZGVycyA9IGNwdS0+ZGVjb2RlcnM7DQo+IC3CoMKgwqAgY3R4LT5tb19lbmRpYW5u
ZXNzID0gRklFTERfRVg2NChleHRfdGJfZmxhZ3MsIEVYVF9UQl9GTEFHUywNCj4gQklHX0VORElB
TikNCj4gK8KgwqDCoCBjdHgtPm1vX2VuZGlhbm5lc3MgPSBGSUVMRF9FWDY0KHRiX2ZsYWdzLCBU
Ql9GTEFHUywgQklHX0VORElBTikNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgPyBNT19CRSA6IE1PX0xFOw0KPiDCoH0NCj4gwqANCg==

