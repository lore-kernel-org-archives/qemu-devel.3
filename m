Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2018606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fSxfUPUi;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zYiVK9nS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcKr-000597-4S; Tue, 01 Dec 2026 23:52:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcKo-00058a-OK; Tue, 01 Dec 2026 23:52:50 -0500
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcKm-0003XQ-HQ; Tue, 01 Dec 2026 23:52:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796187168; x=1827723168;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=zl2Qop3Ss1GtLAVi7Ux/oqjkxtN5Eqy+FqDiefXW044=;
 b=fSxfUPUiPfeLMUMymOqVRk57g2P9ODkUiDrVc2B3TFT8oJ/w4iUjYSw+
 sjTnacTIQ/E8S8b8XtTs4DOQ8I1DXTSpyKpOB4oeg97S5I0pifr7nPVtd
 5byIWZArahL7AXrxfESQB/1ChvHF4yNwODZQpotfz/5o2rHcgAK4Ajmce
 nU9zZbPnmw7qcApPViBHpQfQ64vt6zCZ15snqLklD2p4dEttXvgRJZH1V
 0CFE8m7dQcEvm/wh9a4zHYOSvEAwlcsOedq742l+CqoFYbnLQ5ezdHHzx
 FeJ3nxeqGwD2QzT1UHYlRyGgltvRR1q5b6d3pk4X5LKrLhaKQ62aMg4C7 g==;
X-CSE-ConnectionGUID: 5igRJCOXRhOqX7bcdoT4Iw==
X-CSE-MsgGUID: y+67kKcfQjSmuRJITP8F8A==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="161294180"
Received: from mail-eastus2azon11011020.outbound.protection.outlook.com (HELO
 BN8PR05CU002.outbound.protection.outlook.com) ([52.101.57.20])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 12:52:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUsMDLKgY9NeALiS6OpkM2EvCf59h5AHeU/JKmfYn3rOaWDXgG4Wz2u5A8hhtNuu8gn5e4vylVpLWhA8ckrP8E9PP2/Wsw6I879TrBsqfbnG49nZ3xZgJysYi+nfwdXq+tvw3KiD16F2qYo4BjdHmFTRVXeHjHExxjY8PsNyU+3mSjuZvuasHw9KBxpEEvskxUlZhlHCF/e6ERKap6/QtqT53T2rlouSBkf8HsbLVjnXgnLBfK3o3inP3P9i9s+E/2Qd5vZf+wfjlGeiNd+J0XWT6TgKJG2EMlBBhWaqWKNHrM6EnoVyYJC5S174T1uhzmYvGbSW5npUMootdHadGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zl2Qop3Ss1GtLAVi7Ux/oqjkxtN5Eqy+FqDiefXW044=;
 b=h44BZilaHanieZd6Ss+SaV9Hj5iAWCE4MbT8U5+yf4pe7uvC5pbxcd2bh5wGr6R1ww32K2jR4htjFSlb+5cxA6UHbrMicdgqB/xGm5Fsm+gbG+agFHbpuk3JR9XrFz/ITfAP6teSEZ84LzFXGzCq3j0rQmxGmGtR25HiBOwj5+6cLZ0iRDTIpQdIoPcu472prkqM58euorZbXSODXV+kTlpvosutNxxZxhnJjrhURzeVHd5X/sgz7gux6nC+hfjM2RWq0WyrPaiNgYdmtaTGiHnNX2Klh4pg2O2SXVhNPiAv+qyLgxLC6cqXkm2pRDheevIE8KGh/G5DW3JjoFZmWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zl2Qop3Ss1GtLAVi7Ux/oqjkxtN5Eqy+FqDiefXW044=;
 b=zYiVK9nS/EMbYO32sTz6q9FX9TlTVIl6ui/galnG+V5yiANx7rP6OeefQFVncn3yNFGgKCECUhxOqqlpAjv/V5ayaGd2AwV3d6FK/9vk231aPRhrXbkD07lyM/Koj47XnY/n6yaJpzeVeD7A4FBYk4D17cQOAcKRBQNqetqsWwY=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by LV8PR04MB9268.namprd04.prod.outlook.com (2603:10b6:408:256::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 04:52:43 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:52:43 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 12/15] target/riscv: clear mstatus.MIE if mstatush.MDT is
 set
Thread-Topic: [PATCH 12/15] target/riscv: clear mstatus.MIE if mstatush.MDT is
 set
Thread-Index: AQHdfN/dzL4LUqKqyUeBBPV6HkXrnLdJOCyA
Date: Wed, 2 Dec 2026 04:52:43 +0000
Message-ID: <7e3a6e1a0b58118cae67c7241980d2d8234030f2.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-13-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-13-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|LV8PR04MB9268:EE_
x-ms-office365-filtering-correlation-id: 5690da1d-d3c3-445f-e41b-08df503019d4
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|1800799024|376014|38070700021|56012099006|260925021911599003|260925022911599003|260925021311599003|261026140227099003|261102123227099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info: X9qufDhTC9+wW8MKr3S41pjNeOQalQesGtCiibfUoQmTyv2+yeWDi727ME/gN/kZNv7DdCvysVXM/T/5y/Eb+XrOwkqoxpJIGNAxTkCbys4/AObxE2LdGco9gd8AErHGf/QWtm5mCYEXuIkpebQaLV3s2pnT7KHsLSbAMr51KqjXmk7JVHzO15Wz9g29Q77kQlle1hLmvP3/rWnef6ESKn9Wnuba9nvoxd8eOFnzZ6iYSbwkbQOldeKqygOWOrgxJBnAusW+6q1K49YDb0eOM5qAhIqROQJ5P1mkOLDw2zYKqH6m17oTOYdY6S+l0Wvd7T5O09DaxINAOzllyVde8eeIVH1Q244yYqF1HBg+ULE0Z0nB1LjSJ1b50kx46gNxbPftwhYlb/dn2Ala3uZPnRzMwXmU4jsdEwMpo4QNYrB/AQfhRsEM+hba3y/+Qgy0TsbDKsL1T3ZTcAIxrP3YK3cbcKtM15nJbnAA7IiGXga3HoTkuucj4Weuz7BYJNUNpdOL6ml1h9KhjZ+ZQbZlYA6/hZw2iP/G+yO3NjD+wtsPK7EBFPDRqmyhoHjTZ9YGo+AA/qJQO37dQbuSFEa9/vAnHO+GLdVpYlpKyQ55Ou8qyzUWyj11X7ZI+44KAK5njwroUjaewC0xAzqv9A3PQxUcm2lKOb8mgA90wkqz1pdC126Qjdn8FknafTgxCC6c1+nF4aLFWd0p6mM6UHyEEOEuhW7Ad1JM+WO1qvchFFk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(38070700021)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261026140227099003)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z0JXeEJUcisvU0F1cjJEdExmTVgzUi9HRjN6Um5uSzk5L1VqY3FhWldHS0I4?=
 =?utf-8?B?TVRrWXFreE9PQmQyajJVVURvT2dUNEVaSG5RZXZpOEQ3d2tROWZ6TkVkbnVm?=
 =?utf-8?B?VVVsQ1plUXMwQnhHRXV3dVNrRFI5YUMxbXMrTWRFK0VoeWhFZkpFMFFOVFpr?=
 =?utf-8?B?eWF4TW9PZUc3alc3bEhqc1I2cENNTm9KL01CNVZqMDVxU1BFRlRNMEhvK2hS?=
 =?utf-8?B?cmEvYlgrdUJaanhrNHVEMjhtTDFodnJYNDNWeXp0OW1aSEkyOWNldXNtTk1Y?=
 =?utf-8?B?SnBTRDRBV1I3czFnYzlUaVJLLzBsT1VabzdoVUdMczNnaEkvSnZXT1NOZlo5?=
 =?utf-8?B?bklYVzMzb3hWVEF3ZHVYc2pEa3BqdDhxZytURDBXUy91Rk9Va1RMSi8ycVFL?=
 =?utf-8?B?Y0JzV3YzcXlReksrRU5jSldJaEQ2UVJZcnlnbVU4bFczdXNRdkFTWStZZUhO?=
 =?utf-8?B?N0syTlkxeWZkOHZnSGZFcU1JYVhrelBYVHdKTTBuZUpTQ3NrVVZFOHFNZnUw?=
 =?utf-8?B?amV5MFZ0V1FWUmFaZjcxeDZGRExjQ1lDWEJqODhla3JPbHVoL0J1VlZzOHNG?=
 =?utf-8?B?dWlXbUF3VFpKN3ljRjJjbmNWZkdVZEd0anEyVlJQQUtERjBnVmZTMytXQzd6?=
 =?utf-8?B?WVNZQm1NcEQzeHpGeUpoeWZCR1dkckN0QXFOenpvbjEvQ3BNS1BMeFFMTk8y?=
 =?utf-8?B?bDJMNisvRThtKzRjRCs4cTRsVXg5Wk1pQ1BGanRJYllKVm1kclJwU3pUUk9D?=
 =?utf-8?B?M1pObnp1Qnc1VFdLdUp2UTJZSGErb09aY1YwOURVS2s2aC82M0EvbWlDY2py?=
 =?utf-8?B?MCtDblptaXJ6UUlZQUhKQnZnZ25vbkw2VlBrOVZtR3hvOGNkQzYzaXFQQU9l?=
 =?utf-8?B?TlFXbUdyY0trYUNuT2ZnTDVaOUpjcjlteVV4WGFmMTQ5SmJKVVBvVkNRbExo?=
 =?utf-8?B?aElZZGk1bzZuV29GTFNLemd2UUtla3FTSmtTcGI2Nk9SOFphcmFUZ3lwZklO?=
 =?utf-8?B?cS9NbkZDdy9ia2JJOHNBKzZrSS9HMTEyTi9oRTRieUY3UGNIMnV0b21SNG92?=
 =?utf-8?B?Q1BuQ29IcE14RU5DVjRheCtkQjk2eFN2enRCR0RPcTZEWHhUelhIQUJ0R09n?=
 =?utf-8?B?RjlVbEh0dzFwakpLUUZaM0R5b05EN25NSi9NMVhqRytNUjRONWNaMmxnWmhE?=
 =?utf-8?B?L3U3YmU1NGE4Y3U5d1MvbzlDYTVpK2hqbUJsTnBxdC94RGRhWUZIREpHazAx?=
 =?utf-8?B?M2ZKNVdmMHhWMGhFMFFJbGt4SFZYbk9ZcE4zM0ZVQUdoY3pYR1djR1NHZGZm?=
 =?utf-8?B?MlpUU1hibHFBbEJvbm4yRHcrRVdZaTlDK1ZmSUdkTjl1bE5vT2JBWWpxc1lX?=
 =?utf-8?B?MGZkdUQvQkNxUHVXWGt5OXVKS3U0NmNwM0NZcHRSL1kvODNhN0ZFUTVRbVpm?=
 =?utf-8?B?RThtUGhGeVlpNS9seGpKV0ptMjFaVVROSm5YY2tMNGJHbkdXQlJHRkhuMjNP?=
 =?utf-8?B?ci90ckV3bERsOWVTRjV4U2YrUUxvTzZycDVsQ0pnMnVGN2c2bkhDbG45aURv?=
 =?utf-8?B?Ym02dDVGUzFpVGlSSDJOQ3FoQ0ZyYnJBZ25Jc2ZueVJrdUY2L29BVHBlNVlq?=
 =?utf-8?B?eXpacVYydmlvakFieXgrOWJkcXgxcnY2c3R0Nnk1ZENvNTBrUy9tbEVDMTRt?=
 =?utf-8?B?Y01pUkxiQVF3cGthc1M1MzQzTm5NYjJTNURjeXVTd1ViTDdJcFpWdVNHNVZh?=
 =?utf-8?B?cjBLN0pRTTFXTkhQVnJwQU9ESFVGVjkyMWJGRlB0eWI5Q0xhZlpmUUYyQUR5?=
 =?utf-8?B?d2xrS3FjS2J2WEVvOC95SU5TVlRKYllndEpvZUtIc2lKTUYzdHdPdTFrbDRj?=
 =?utf-8?B?VTBzdTU5YTlENndQYXBYSEh3dFJXQ3h2WG1CaDRCZ051SVl0TFRiaERONEZy?=
 =?utf-8?B?TDhzZlhIb09XT2dkOFJrMnUveHFLU25QMzdnODlEQXpscW9teXNUNk05SjN3?=
 =?utf-8?B?VUtLTG9jZWpGUGY2TjhlaFgvRE5nalpva0xWd00wbUUrK0ZaUWJHcjJkYlhD?=
 =?utf-8?B?S1ZPdFZ2U1AyMWhDN3hWUFUvMEtNaytreVJWVlVYTWZSc1UzN0hFYXg4RS84?=
 =?utf-8?B?cUFsN0t3TjM2aEorbFc0dXp1SlJzS3JDeGp6Rk5MNWduWFdlTzZpRmY1MzV3?=
 =?utf-8?B?bEVqejNXbHVaV2ZWM2w2c2wweVF1QnB3NHF2cnpzQjhwVURrbFUxMSsraW1S?=
 =?utf-8?B?bjdRbEZQRTNHUnhscFJKZ0hkOFlER2t1bU9SaDZqOURickdLK1l0U3F1bTNa?=
 =?utf-8?B?eTR5REhxalB5NXNYSFBzQVNzbWg3eGo1bkJnNlhXL2k2bk1JSm5yNms0ZWR6?=
 =?utf-8?Q?XPq41uIqyAxbO+N0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7A7F0094D8F805419E5AC50C8E45903A@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DXNwrizKecC9mEnNqD8ZEfllacmAxYNEbW41FdJHDoVFzQN4ySoO4Gz4WPj1pUsaRn+v8e4INb6VxeDeTnu86QP57rtiu7iyR6uYEcyH2l/YWs16wCAJxn1qZYblWqnweifTr9uAgY12TTi8zjd1IGwY2+0AMIGa84SOB2EIkh5HlI663eajs/PxfuWwZLtHyMWHAVU6HEM7OotbSLV4gPbXRl2UlULR+BgaYXCrkWi9Js88CAxhhkcz4AT+S+uuVsG5JjTRQWFJH+0ul3EbyVTXSggONcD2HTJw3+IUdDnz3ZgGFWfx1MP/kV4ItqT571RlZvHIg/RzFScrhPd+FA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Y3x2R/zI0UP1AHSfaRmjvV4RuDJ0sLbERPldVMn3nQbLouTCuMFkswuzcwOfEPMupTLwOIWbb6ET0XOeD45yuTLsJZbxq3PQtHef5W2NHq1qpjUhfEBL+b2yftejZcvKzgfMrciHD7TYOYsmmeQ7VuzIHUJUkUoYE3t/wOAOC7saKngiQHBW4zqf1w0+7r7dqg+vF3rQioG6MVMa9NLhFH+/nTFGMm8CiDGYo4yuyRTepxjevAEAzaC0Zp3Jq2/9Zu0gaOeael/qNu77oYULQhuSmvwgtulNtyLrSXHOZ+/UKntqC/e5737nk1xVmp+xSmOCB5zFxUY2l65WbwRlsUi2g/FEZVEwHS9AXhHPQjuro1hTClqDcVRFEvjoM36d8+7ZEZ4J4VC6UMr+/5luvlV5XjQodziKQQp26H5ubXEpmqH2Jo//IIyoSUbvXZoAaEto+aCfF1glTUe53q/LUpW+qTpMWf6B0fWeYwJB3Dougg4XT4iBDNC1Kw+f4O2KVfVlV1QDlFfSKYABYWzVUH1CumXYI8nxbvVjEaw8ZgR6qQ61yYyQG/AtG1NNi/xqQ4r0XflPxn47p1kUkYQol+eQzn7PFYBacQ4FEISB+7Sy3FHFNEiLXakDv7nlEMcO
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5690da1d-d3c3-445f-e41b-08df503019d4
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:52:43.1757 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: obgMsAJ7xs+1KEwQ7yi5AyBLn/qmyk5LeBehav5zdecw4AMZzMXjjuqVlNgMARbYqnwUN7xyqPuhC8QxZw4Xdgd+B2CHRTZX4j5cfciyA78=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR04MB9268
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gVGhpcyBpcyB0aGUgc2FtZSBsb2dpYyB1c2VkIGJ5IHJ2NjQgd2l0aCB0aGUg
ZGlmZmVyZW5jZSB0aGF0LCBmb3INCj4gcnYzMiwNCj4gTURUIGlzIGxvY2F0ZWQgaW4gbXN0YXR1
c2ggYW5kIE1JRSBpcyBzdGlsbCBvbiBtc3RhdHVzOg0KPiANCj4gLSB3cml0ZV9tc3RhdHVzaCgp
OiBjbGVhciBtc3RhdHVzLk1JRSBpZiBtc3RhdHVzaC5NRFQgaXMgZ29pbmcgdG8gYmUNCj4gwqAg
c2V0Ow0KPiAtIHdyaXRlX21zdGF0dXMoKTogZm9yIHJ2MzIsIGlmIG1zdGF0dXNoLk1EVCBpcyBh
bHJlYWR5IHNldCwgY2xlYXINCj4gwqAgbXN0YXR1cy5NSUUgZnJvbSAndmFsJy4NCj4gDQo+IFRo
ZSBsb2dpYyBmb3IgcnY2NCBpcyB1bmNoYW5nZWQuDQo+IA0KPiBGaXhlczogZDJlOTJmMWM2ZDQ0
ICgidGFyZ2V0L3Jpc2N2OiBBZGQgU21kYmx0cnAgQ1NScyBoYW5kbGluZyIpDQo+IFJlc29sdmVz
OiBodHRwczovL2dpdGxhYi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQ4MjcN
Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEhlbnJpcXVlIEJhcmJvemENCj4gPGRhbmllbC5iYXJi
b3phQG9zcy5xdWFsY29tbS5jb20+DQoNClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxh
bGlzdGFpci5mcmFuY2lzQHdkYy5jb20+DQoNCkFsaXN0YWlyDQoNCj4gLS0tDQo+IMKgdGFyZ2V0
L3Jpc2N2L3RjZy9jc3IuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHwg
MjIgKysrKysrKystDQo+IMKgdGVzdHMvdGNnL3Jpc2N2MzIvc3lzdGVtL21lc29uLmJ1aWxkwqDC
oMKgwqDCoCB8wqAgNSArKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zdGF0dXNoLW1k
dC1taWUuUyB8IDU1DQo+ICsrKysrKysrKysrKysrKysrKysrKysrDQo+IMKgMyBmaWxlcyBjaGFu
Z2VkLCA4MCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiDCoGNyZWF0ZSBtb2RlIDEw
MDY0NCB0ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zdGF0dXNoLW1kdC1taWUuUw0KPiANCj4gZGlm
ZiAtLWdpdCBhL3RhcmdldC9yaXNjdi90Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5j
DQo+IGluZGV4IDk0MTRmNzQxZDUuLjQyOWQ3MDkzYTkgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9y
aXNjdi90Y2cvY3NyLmMNCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiBAQCAtMjA5
MSw2ICsyMDkxLDcgQEAgc3RhdGljIFJJU0NWRXhjZXB0aW9uDQo+IHdyaXRlX21zdGF0dXMoQ1BV
UklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8sDQo+IMKgwqDCoMKgIHVpbnQ2NF90IG1zdGF0dXMg
PSBlbnYtPm1zdGF0dXM7DQo+IMKgwqDCoMKgIHVpbnQ2NF90IG1hc2sgPSAwOw0KPiDCoMKgwqDC
oCBSSVNDVk1YTCB4bCA9IHJpc2N2X2NwdV9teGwoZW52KTsNCj4gK8KgwqDCoCBib29sIGlzX3J2
MzIgPSB4bCA9PSBNWExfUlYzMjsNCj4gwqANCj4gwqDCoMKgwqAgLyoNCj4gwqDCoMKgwqDCoCAq
IE1QUCBmaWVsZCBoYXZlIGJlZW4gbWFkZSBXQVJMIHNpbmNlIHByaXYgdmVyc2lvbiAxLjExLg0K
PiBIb3dldmVyLA0KPiBAQCAtMjEzMCw3ICsyMTMxLDE5IEBAIHN0YXRpYyBSSVNDVkV4Y2VwdGlv
bg0KPiB3cml0ZV9tc3RhdHVzKENQVVJJU0NWU3RhdGUgKmVudiwgaW50IGNzcm5vLA0KPiDCoA0K
PiDCoMKgwqDCoCBpZiAocmlzY3ZfY3B1X2NmZyhlbnYpLT5leHRfc21kYmx0cnApIHsNCj4gwqDC
oMKgwqDCoMKgwqDCoCBtYXNrIHw9IE1TVEFUVVNfTURUOw0KPiAtwqDCoMKgwqDCoMKgwqAgaWYg
KCh2YWwgJiBNU1RBVFVTX01EVCkgIT0gMCkgew0KPiArDQo+ICvCoMKgwqDCoMKgwqDCoCAvKg0K
PiArwqDCoMKgwqDCoMKgwqDCoCAqIEZvciBSVjY0LCB3ZSdsbCBoYXZlIGJvdGggTURUIGFuZCBN
SUUgaW4gdGhlIHNhbWUNCj4gK8KgwqDCoMKgwqDCoMKgwqAgKiByZWdpc3RlciBzbyB0aGUgTURU
IHN0YXRlIHRoYXQgbWF0dGVycyBpcyB0aGUgb25lIGJlaW5nDQo+ICvCoMKgwqDCoMKgwqDCoMKg
ICogd3JpdHRlbiBpbiAndmFsJy4NCj4gK8KgwqDCoMKgwqDCoMKgwqAgKg0KPiArwqDCoMKgwqDC
oMKgwqDCoCAqIEZvciBSVjMyIE1EVCBpcyBsb2NhdGVkIGluIG1zdGF0dXNoLCB0aHVzIHdlJ2xs
IGhhdmUgdG8NCj4gK8KgwqDCoMKgwqDCoMKgwqAgKiBjaGVjayBlbnYtPm1zdGF0dXMgdG8gc2Vl
IGl0cyBjdXJyZW50IHN0YXRlLg0KPiArwqDCoMKgwqDCoMKgwqDCoCAqDQo+ICvCoMKgwqDCoMKg
wqDCoMKgICogRm9yIGJvdGggY2FzZXMsIGlmIE1EVCA9IDEsIE1JRSBtdXN0IGJlIHplcm8uDQo+
ICvCoMKgwqDCoMKgwqDCoMKgICovDQo+ICvCoMKgwqDCoMKgwqDCoCBpZiAoKCFpc19ydjMyICYm
ICh2YWwgJiBNU1RBVFVTX01EVCkpDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHx8IChpc19y
djMyICYmIChlbnYtPm1zdGF0dXMgJiBNU1RBVFVTX01EVCkpKSB7DQo+IMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCB2YWwgJj0gfk1TVEFUVVNfTUlFOw0KPiDCoMKgwqDCoMKgwqDCoMKgIH0NCj4g
wqDCoMKgwqAgfQ0KPiBAQCAtMjIwNiw3ICsyMjE5LDEyIEBAIHN0YXRpYyBSSVNDVkV4Y2VwdGlv
bg0KPiB3cml0ZV9tc3RhdHVzaChDUFVSSVNDVlN0YXRlICplbnYsIGludCBjc3JubywNCj4gwqDC
oMKgwqAgaWYgKHJpc2N2X2NwdV9jZmcoZW52KS0+ZXh0X3NtZGJsdHJwKSB7DQo+IMKgwqDCoMKg
wqDCoMKgwqAgbWFzayB8PSBNU1RBVFVTX01EVDsNCj4gwqDCoMKgwqDCoMKgwqDCoCBpZiAoKHZh
bGggJiBNU1RBVFVTX01EVCkgIT0gMCkgew0KPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtYXNr
IHw9IE1TVEFUVVNfTUlFOw0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAvKg0KPiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgICogUHJpdiBzcGVjOiBXaGVuIHRoZSBNRFQgYml0IGlzIHNldCB0
byAxIGJ5IGFuDQo+IGV4cGxpY2l0DQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBDU1Ig
d3JpdGUsIHRoZSBNSUUgKE1hY2hpbmUgSW50ZXJydXB0IEVuYWJsZSkgYml0IGlzDQo+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBjbGVhcmVkIHRvIDAuDQo+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgKi8NCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZW52LT5tc3RhdHVzICY9IH5N
U1RBVFVTX01JRTsNCj4gwqDCoMKgwqDCoMKgwqDCoCB9DQo+IMKgwqDCoMKgIH0NCj4gwqDCoMKg
wqAgZW52LT5tc3RhdHVzID0gKGVudi0+bXN0YXR1cyAmIH5tYXNrKSB8ICh2YWxoICYgbWFzayk7
DQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3YzMi9zeXN0ZW0vbWVzb24uYnVpbGQNCj4g
Yi90ZXN0cy90Y2cvcmlzY3YzMi9zeXN0ZW0vbWVzb24uYnVpbGQNCj4gaW5kZXggMzIxN2M1MTk1
MS4uNzlhZDdiODlhYyAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvdGNnL3Jpc2N2MzIvc3lzdGVtL21l
c29uLmJ1aWxkDQo+ICsrKyBiL3Rlc3RzL3RjZy9yaXNjdjMyL3N5c3RlbS9tZXNvbi5idWlsZA0K
PiBAQCAtMzIsNiArMzIsMTEgQEAgdGVzdHMgKz0gew0KPiDCoMKgwqDCoCAnY2ZsYWdzJzogY2Zs
YWdzLA0KPiDCoMKgwqDCoCAncWVtdV9hcmdzJzogWyctY3B1JywgJ21heCxzbWRibHRycD1vbics
IHFlbXVfYXJnc10sDQo+IMKgwqAgfSwNCj4gKw0KPiArwqAgJ3Rlc3QtbXN0YXR1c2gtbWR0LW1p
ZS5TJzogew0KPiArwqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MsDQo+ICvCoMKgwqAgJ3FlbXVfYXJn
cyc6IFsnLWNwdScsICdtYXgsc21kYmx0cnA9b24nLCBxZW11X2FyZ3NdLA0KPiArwqAgfSwNCj4g
wqB9DQo+IMKgDQo+IMKgaWYgJ3FlbXUtc3lzdGVtLXJpc2N2MzInIGluIGVtdWxhdG9ycw0KPiBk
aWZmIC0tZ2l0IGEvdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc3RhdHVzaC1tZHQtbWllLlMNCj4g
Yi90ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zdGF0dXNoLW1kdC1taWUuUw0KPiBuZXcgZmlsZSBt
b2RlIDEwMDY0NA0KPiBpbmRleCAwMDAwMDAwMDAwLi44NzYzYmM4NzY4DQo+IC0tLSAvZGV2L251
bGwNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc3RhdHVzaC1tZHQtbWllLlMNCj4g
QEAgLTAsMCArMSw1NSBAQA0KPiArLyoNCj4gKyAqIFZlcmlmeSB0aGF0IHdoZW4gbXN0YXR1c2gu
TURUID0gMSBNSUUgaXMgcmVhZCBvbmx5IHplcm8gKEdpdGxhYg0KPiA0ODI3KS4NCj4gKyAqDQo+
ICsgKiBDb3B5cmlnaHQgKGMpIFF1YWxjb21tIFRlY2hub2xvZ2llcywgSW5jLiBhbmQvb3IgaXRz
DQo+IHN1YnNpZGlhcmllcy4NCj4gKyAqIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4w
LW9yLWxhdGVyDQo+ICsgKi8NCj4gKw0KPiArI2RlZmluZSBNU1RBVFVTX01JRSAweDgNCj4gKyNk
ZWZpbmUgTVNUQVRVU0hfTURUIDB4NDAwDQo+ICsNCj4gKy5vcHRpb24gbm9ydmMNCj4gKwkudGV4
dA0KPiArCS5nbG9iYWwgX3N0YXJ0DQo+ICsNCj4gK19zdGFydDoNCj4gKwlsbGEJdDAsIHRyYXAN
Cj4gKwljc3J3CW10dmVjLCB0MA0KPiArDQo+ICsJLyogV3JpdGUgbXN0YXR1c2guTURULsKgICov
DQo+ICsJY3NycglzMCwgbXN0YXR1c2gNCj4gKwlsaQl0MCwgTVNUQVRVU0hfTURUDQo+ICsJb3IJ
dDEsIHMwLCB0MA0KPiArCWNzcncJbXN0YXR1c2gsIHQxDQo+ICsNCj4gKwkvKiBDaGVjayBpZiBt
c3RhdHVzaC5NRFQgaXMgaW5kZWVkIHdyaXR0ZW4uwqAgKi8NCj4gKwljc3JyCXMwLCBtc3RhdHVz
aA0KPiArCWFuZAl0MSwgczAsIHQwDQo+ICsJYm5lCXQwLCB0MSwgX2ZhaWwNCj4gKw0KPiArCS8q
IFJlYWQgbXN0YXR1cywgc2V0IE1JRSwgd3JpdGUgaXQgYmFjay7CoCAqLw0KPiArCWNzcnIJdDEs
IG1zdGF0dXMNCj4gKwlvcmnCoMKgwqDCoCB0MSwgdDEsIE1TVEFUVVNfTUlFDQo+ICsJY3Nydwlt
c3RhdHVzLCB0MQ0KPiArDQo+ICsJLyogTWFrZSBzdXJlIHRoYXQgTUlFIGlzIG5vdCBzZXQuwqAg
Ki8NCj4gKwljc3JyCXQxLCBtc3RhdHVzDQo+ICsJYW5kaQl0MSwgdDEsIE1TVEFUVVNfTUlFDQo+
ICsJYm5legl0MSwgX2ZhaWwNCj4gKw0KPiArCWoJX3Bhc3MNCj4gKw0KPiArdHJhcDoNCj4gKwlq
CV9mYWlsDQo+ICsNCj4gK19wYXNzOg0KPiArCWxpCXQwLCAweDEwMDAwMA0KPiArCWxpCXQxLCAw
eDU1NTUJLyogRklOSVNIRVJfUEFTUyAqLw0KPiArCXN3CXQxLCAwKHQwKQ0KPiArCWoJLg0KPiAr
DQo+ICtfZmFpbDoNCj4gKwlsaQl0MCwgMHgxMDAwMDANCj4gKwlsaQl0MSwgMHgxMzMzMwkvKiBz
dGF0dXMgPSBGSU5JU0hFUl9GQUlMLCBjb2RlID0gMQ0KPiAqLw0KPiArCXN3CXQxLCAwKHQwKQ0K
PiArCWoJLg0K

