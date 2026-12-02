Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5670606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rTbMCz6R;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XCWEJ5Pm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcJ5-0004hV-E2; Tue, 01 Dec 2026 23:51:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcJ3-0004hF-30; Tue, 01 Dec 2026 23:51:01 -0500
Received: from esa6.hgst.iphmx.com ([216.71.154.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcJ0-0003PO-Ux; Tue, 01 Dec 2026 23:51:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796187058; x=1827723058;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=4I8EZyqNSlYHqeGzlv47T3b9smz8CS+9X91XrWQwzHA=;
 b=rTbMCz6RWaSY1hVDOjLoOmED06Y1MoZACozOhuwQsd2mXjPPsAnNyR0k
 K6bws7MDSmHwEroiVYVMzRfoWk8VAzTiMpZevTwnC+TmcMdKAhX4h4qG/
 vTeILhmOUC9ayI2rL1jb9lqapmgaWN0dxQazVtBnzWLv2dqmVvPGZw7LE
 u5jonvj0QuZqd+k93CigzbJZ1mq6AWgWIOGSiQqEvD/ecern1Q6+cGMt3
 JGynOJ+J+ipmIKGOoAbpBxLCcwULLmoU1h9zqFdt4DiENse+lZq6b/Z40
 vufLgt1g74j5dEpUcHoKFefC3PnePNxD/HiausU557xw/CgjbMhTgKPyb A==;
X-CSE-ConnectionGUID: cIuEoUkCRsCyNKH+kvDkoQ==
X-CSE-MsgGUID: hfkQBbSOR4W0bp2QWdoWoQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="160648704"
Received: from mail-southcentralusazon11011034.outbound.protection.outlook.com
 (HELO SN4PR0501CU005.outbound.protection.outlook.com) ([40.93.194.34])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 12:50:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vIGucVXgesYuj1DCprJAl9aVUrqyOIjEnYBoMnmxs1Zm6aLf/5YD/mQ/d0anbsnU0nJuaenalCmHxwOq52zlqs68FgZPeBHfIvlgureNVqxgeO4jzQ20t68A2qxwODSMaY4U5geTyQLpRgEWo0KQJdC+8SX9DTs4VkL9Yugau7enNT7O0k0MZEB2Q/DfeKGrSaIuqA9R1QiGMKIxeU4wettiz1FSS+T+62xWqG2kaL7oNEuLzh+BDorZWj7+Aef2CvFnQAk9wMFMNsJjdjZE3ptmF9HtFMikmBHKYYBIGZeUz7g1PKUAZtRwQN3F75abCTspqF8Us8RGBfQt8e6MeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4I8EZyqNSlYHqeGzlv47T3b9smz8CS+9X91XrWQwzHA=;
 b=G/+n6fBGWr7BLgwxJfr4MpvM/SBmVa3sTzdpzWJY6o0bMZ7NLIROhqNYwGSAnjs+7HSk1s1u7ZASO/ggoVZ6IBPI5qpnJy6WK3BeTJup642KLcAyi7om3QEFXiH69jcayxfR09ojLmJ7R99RjYT53n2Ea8P0Ujnf4ro2DmbwDdq90M9HQKHD0iROdGRxuF8fbtIPMe2ubcf9TG/69MKnVqNP4i7jQe9QgER0Rbj7Xgykr0fBeTWOimzRddPAbbbCpqAL066Ic9FosSDNnRqTgrg9rlrjNvuT13Ioi+vZ/k58C7lAAPAOIiecgQboYOGXYgd/yFMP2JLorXFkGdpHQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4I8EZyqNSlYHqeGzlv47T3b9smz8CS+9X91XrWQwzHA=;
 b=XCWEJ5PmBakAq/z3mCd8z+kYCoMRYmuntOTBmq+52A0XTnZ2vBOFVjFU61mGfRYt+R/B+VoLNv9mlnfgWgd4h+7aj+dKKBgPK4rif0SbC2ylrV7WRSXxyoNjmdPQaFqXTG0pwVeOvM5uc7EyYztRsNAaaOSgE9WBMb32mGNPwwk=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by MW4PR04MB7379.namprd04.prod.outlook.com (2603:10b6:303:7f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:50:54 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 04:50:53 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 11/15] target/riscv: do not clear mstatush after mstatus
 write
Thread-Topic: [PATCH 11/15] target/riscv: do not clear mstatush after mstatus
 write
Thread-Index: AQHdfN/bzsOBFrLRS0+VCNxJSKQHardJN6oA
Date: Wed, 2 Dec 2026 04:50:53 +0000
Message-ID: <57842731896653b999cf7f38794e588ff9933fa5.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-12-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-12-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|MW4PR04MB7379:EE_
x-ms-office365-filtering-correlation-id: dc8a42f6-3a11-4c63-b332-08df502fd8aa
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|4143699003|11063799006|18002099003|261009223027099003|22082099003|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: mfQlUcoSMrVGGsTlHwV2/Egmkvf8M1l7Ln/bnpHabPMrhSjCo+mApLc7PlM/brw3HqMKlVWek1df5QhwJHBfMJGXR7T641MaOoBQO9RWRyqYTFDZD6koREbWTSXzoNoF/i0j+PhGOnPmTJHNEw45svW9rnV78EP5TMR/HDqR/7moC1VV84n6gqUTOIUfnEi6MXMuNGInYmoUqWZv56BSXGYZeKzjUuh3xnJeAgQVJ9T1aL/2Gh4v9fJ3YIFLak3fz1vqfr5O6miOa7PdJ6IY+SU1XSD9yS4k4S6k67/0xWCAww1GbxjVFzyszZtCcar3qVJHqqJ80FPGIp760kDrz3h6w9S6V1j+AbUteQiV6IXXI+Bt+t1DKtCDRXdf3YjWayEXxJn0nBINfiqqV7Z4cUf525+7dpcpHkvcK4DTUQ2sMG3Ll3iiXTy5yT548dlEpqBban4W3Q4NIw81GKUYt54LGAVIFyEPs2mzP2bIOhUJdTWJCe22XahdJPUMfcga7fTtHUHGzlz0Uc50iT8GH3xU+V0mgWe5adMh6UPfeUNvtW8je///pnNXCMZnIO2UlQm+bMeBkqcifqbiogPDBejgNtFCvBtY6oFOlti83nKre+RO5Skzy7OUrmcPe+Ad16TpPsG+6tGPEiZ0vhqmGC4zxWIcpdu9CNxcogaHitINANsaseVBEmSunKUgyuDDiUR24WDWUzatZVNBpHvN3wnqk20BN6HajifGVFvHTwo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VW1tK0RVaHdlZFd0a0ROREVPZm1HTm5mQjhDSzJPdW14QThLQ2kxZjBEa0V5?=
 =?utf-8?B?MFhLYjUxdTR6VEh2OU9QbTBHMVhVc1I5dnh3clhDMEljUUZMbjU3M3g1WFRj?=
 =?utf-8?B?TlNSU3JITGl0ZENkRzNYZzA4QUFUYjMvSkFkNTFMMEliWVl3bjZWdmpTVlFl?=
 =?utf-8?B?Z2tDdTVXcDNBbk15anlzTklwSEpUVlNuM2x5ZGZCZ0ZVeGNSajROeTgzamVW?=
 =?utf-8?B?bWQzclNCZi9YTkFMN3JhL0RLMDUrZHl5eGpua2hDTlhSRm1EYTZiajkva1FK?=
 =?utf-8?B?VEoxcXZDM2ZMTjRHWDdIZGFFOWVYVmZGbWd2SjZjbzlMUzlxblMrYkgva1g2?=
 =?utf-8?B?MmRLSnlTbGFmbExCVkR3VGVlSjRha09yUlN1STZieWhyb2VMYjRReHJnVTZq?=
 =?utf-8?B?TjJEZnJ0YXZDelg1RWRuQ0xWMncwMU1ha3N4NlR5UmtXK1JZczRHTmhpN25i?=
 =?utf-8?B?ZTQ0b1JIQnIvQTA1aVp3Y2p6RWFmR09lMTJrQXoxUDdUbjRRSDVSbk9uYkI1?=
 =?utf-8?B?VXExMEFLSkJjYkNQTEx6bkR3TWNaUmF5Nk1jTU1XakRUT01HM2JFemJ1ZnVv?=
 =?utf-8?B?WkV2eTRXc3ZMQWpvaGtlN3VYMUd3UUdKcnhCbDlZZjFGSHlTbjYybklQTldO?=
 =?utf-8?B?VUx0Wmw0TjAxMDl5cWNSRnd6eDkwTDFsOFJ0WHJmeFJCMWY0WVRKMnY3Q2tD?=
 =?utf-8?B?NlhBS1YxZVlJNHFvREZQOUx0bkU0WlhGdExVV3lmNFpCbkpTajdVNXFYOGxz?=
 =?utf-8?B?QloxYkVGWGlNLzZXMW4rQi8wNHBzVTdyZlRjTzZvN2diK3dLT0w3YWRUYTh0?=
 =?utf-8?B?WEdCUDlxcnp6MTZqaHBCUHgrY3JaZlNFWkEzSnpQRms1M1Bic1Z4ZVpOc3BV?=
 =?utf-8?B?Z3hiZSsvVGtDRnA3ZjU2N3pOOVhLOFV0aFhKcGpMbmNpTG9wb2Jxdm12NnNy?=
 =?utf-8?B?bGp0QU9jeS8xc290dWlDU0VvajBoOW1IN0tXQjJvZTdIN1VwQ0U4emVwQkpC?=
 =?utf-8?B?eW84c2hING5JV0FjVUdUYVd1d2lrRTRIZWpxQi90WXc2TmFkSTFIbmdQNTdq?=
 =?utf-8?B?QjlvV0hCMkMrUCtiZHhoamtsZjNZTFg2TFBmSUJLUUYyZ3VXNis1bitKUmFV?=
 =?utf-8?B?eE1vNi85VjJuancvZTBjNTEvRmk3OGU0ZG12S2tEdDJ4NmJ3aHZvN1NudW5Y?=
 =?utf-8?B?YjlKSWZ5b2F1eVJXRHdrSTZHQVhHdVVZamtLL1A2V0ZBRnNLZFkySlNPb3ly?=
 =?utf-8?B?dk5YamlDSjRQNEJVdi9PZElPdTVTa0JIaEpzOFRFS3lqZXNrcG45NVFON0J3?=
 =?utf-8?B?eGJadDZ4QlNGdWNYQzZ1a1lZZ1J6Vkw4T082SU53NnpyTDNoWDl4Mk94SG4v?=
 =?utf-8?B?cU5HMmM4T1lKam4yb2VUYnZpMVgwdUdscVIrSTZ1alhsMklVbTNXaDdZT3I2?=
 =?utf-8?B?ZS80U3M3cmZrb0hBR2wvZEJXSWlsSElkRGkvOWlvaDhDS2RIYXY2WE02TVN1?=
 =?utf-8?B?REJkcER3YUZkNnA0VUFxVWJCQWNGb3BkWXlYcUs0MldaOCtEdTRyYTlyVFRa?=
 =?utf-8?B?QktabW5qOUlRTjYySlJHU3VxQllSVnFnVUE0VVBNak8vTmppMXlIVWxjV0lS?=
 =?utf-8?B?MFhjZG5QUHE3TkY5WUNTYmpGMS9zWDlINnVvNUxWSVRteitxdkxQbjhBSkVB?=
 =?utf-8?B?d2k2eDZpWVVNdzcxZHBhR1dDc2RLRWl6aVJrNkFRalZuZzJzajBBK0xwWjJa?=
 =?utf-8?B?L2dvUElPeFpTaUxVeTZoZWdFS3EzSFhwOFc2dWZEUVhOOWNMWG1kaG9xMjlW?=
 =?utf-8?B?VFBqQWdYWXVmMmtUMlppY1BMbmR5M2ZUem5oWmJ3d2JHRU9rOGF3N2N0U3VF?=
 =?utf-8?B?d1pxWCt3K29HbGk2YmFmejRTdk5zL1Y5aWhQVTh3L1NWaCtzK3Q4SHJMeVVH?=
 =?utf-8?B?NVRVMVRwVUU4bjdkMStwbDUvZExpUlpldXdDeFpZa3JqWGF1azlyLzVqZVc0?=
 =?utf-8?B?OGRaNkU3VUxUbzNwakl0dDhxdFN3OWFWN3l2d1NaL1QrSmo0bnBTYTdFQW9v?=
 =?utf-8?B?RDdEdGJybVhYRDQ4S3UyM0xScEI4eEhrd2ZCV0wxZG1lM1J0SjNRcTdQQlQ0?=
 =?utf-8?B?NXZybng0eVQwdXAvVTFKYm8xKzJjKzFUUDBGK0RRUUQxa3FPSzZPMlZGbUs4?=
 =?utf-8?B?a3RtVDhwUjkzYnJvdHd5VWM3QWRyblhHR3hTcm5OeGJxM2tNWE1zNW1wM3Rz?=
 =?utf-8?B?Q2krNHYwb2VPcEdGYVIvUlduR0NqVXhYOGZHS3pKNnpXQWM0SU90ZlowS3BS?=
 =?utf-8?B?ZGo0L3NFdGp3aGJSTzltRVVsNFk4cXhVekE3NUZCVGtEd3Z1SkJseXViT3ps?=
 =?utf-8?Q?gdTuhJK/mVZNH+oc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8A65778EA84207459E8B9C9002C0DF2F@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RDIXTpW1QwxwQehgf1x2GSDUDAClVahMIGIr1vKOIxq1WSUsNTAwkfp4pa/cdLwLuKByuVbQNr4jmTm78o+Ux5KLyWrRaD9xepNW4x+aenVMQ4i+XqFvr9hUUc9BrO+yC7aguWwqrWI6F+M0zqDzPc1WQYejswQ+9JXJqMAlyAGWnSnwo2Sk84E9N3iK+iWVGZ4inXOPDKuhL/FKkXvC+AT8PYpDqDGEazAbih7ZhvzzZyMjLCOUcjj8jUekC3ie/9UD4cKlLpBwQjQ5hKRwqrSvh4hlpNTrjUYjqHgiXEhOww4GKSvzJL/+d/Q+Ec/NUvoTGyQ6323blgCBpQQeqg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DDckdtq36TmqZUwR3yCn1euyZkEIln/bagtAuc6NsgdsO8PHdfuiZKzo+YlUumfskzF+HL1SNrxxWuSt5ci0tjGbiaaJs8uDW9wDLg1ECQfw42OX1NuzvfOz0tyngcWTKMJ5GRlw12FjXac0HBYf4uwX9N8ZSasDXehRXSq+eQCDVnLK76kik9BZj4eFgSgYuSi6Z+CxgkhnM+FelJxkz0dKRpAWu8WhAIYmuhb4m3dSacoSkFkeCv5ZA37JY2GOh1M/16SsfH7WrN5hHdg9ORSwBKysQ3OessfAmWnF0ggRu4WYdtAbP12PTMLX7nZYJOVATxd52aNXHwPSndOOz367uVo5+jH3f63XegPwRa+/LTNHBJROjkEcDSyP/YvU8g/FEeOmA8fe6sDQmpeUs53UjHSdODYzxBfNw7hzUhvJ2yI+eK6bQGTt/ISqtTD7N3LdkvCSLz/Z8V2EFYtfFLnQRFp9z9NcNLDwwH/pqa3xu9+6j2zyW0VXAMZzVKxMzJ3bLpmkE5kH7lXH1CMTkBmDZgrNEuQaQ5QMsAYw11zD/2jqnwPwEC/MYehfybDjWBZhhnrC9lCOZAsz6uPEBoFeTUn2IBCgFizALnQqM6ly/T4ikPRxpDfeW3SCO6it
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc8a42f6-3a11-4c63-b332-08df502fd8aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:50:53.8243 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: flH90YNpXPQR/fL6+/2qKTY6AuHvqGD1LiTEmOKBKaWV2nxMSpDwt8f7gQwNJEfPn9mKE5UFtMWlmUQ+csFqsNEd21b9qM03zye2eNtwlgw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR04MB7379
Received-SPF: pass client-ip=216.71.154.45;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa6.hgst.iphmx.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gRm9yIFJWMzIgd2UgaGF2ZSBtc3RhdHVzIGFuZCBtc3RhdHVzaCwgYm90aCAz
MiBiaXQgQ1NScywgdGhhdCBzaGFyZXMNCj4gdGhlDQo+IHNhbWUgNjQgYml0IGNvbnRhaW5lciBp
biBlbnYtPm1zdGF0dXMuwqAgbXN0YXR1cyB3aWxsIHJlYWQvd3JpdGUgdGhlDQo+IGxvd2VyIDMy
IGJpdHMgb2YgZW52LT5tc3RhdHVzLCBtc3RhdHVzaCB3aWxsIHJlYWQvd3JpdGUgdGhlIGhpZ2hl
ciAzMg0KPiBiaXRzIG9mIGVudi0+bXN0YXR1cy4NCj4gDQo+IFdlIGZvcmdvdCBhYm91dCB0aGF0
IGluIHdyaXRlX21zdGF0dXMoKSBhbmQsIHdoZW4gcnVubmluZyBpbiAzMiBiaXRzLA0KPiB3ZSdy
ZSBoYXBwaWx5IHNldHRpbmcgdGhlIHdyaXRlIG1hc2sgd2l0aCBiaXRzIHRoYXQgYmVsb25ncyB0
byBoaWdoZXINCj4gaGFsZiBvZiBlbnYtPm1zdGF0dXMuwqAgVGhlIHJlc3VsdCBpcyB0aGF0IHdo
YXRldmVyIHdhcyB3cml0dGVuIHRoZXJlDQo+IHZpYQ0KPiBtc3RhdHVzaCBpcyBiZWluZyBjbGVh
cmVkLg0KPiANCj4gVGhlIHNvbHV0aW9uIGlzIHRvIGNsZWFyIHRoZSBoaWdoZXIgaGFsZiBvZiB0
aGUgbWFzayBpZiB3ZSdyZSBydW5uaW5nDQo+IDMyDQo+IGJpdHMuDQo+IA0KPiBGaXhlczogMjg0
ZDY5N2M3NGVmICgidGFyZ2V0L3Jpc2N2OiBNZXJnZSBtL3Zzc3RhdHVzIGFuZCBtL3Zzc3RhdHVz
aA0KPiBpbnRvIG9uZSB1aW50NjRfdCB1bml0IikNCj4gUmVzb2x2ZXM6IGh0dHBzOi8vZ2l0bGFi
LmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDQ4OA0KPiBTaWduZWQtb2ZmLWJ5
OiBEYW5pZWwgSGVucmlxdWUgQmFyYm96YQ0KPiA8ZGFuaWVsLmJhcmJvemFAb3NzLnF1YWxjb21t
LmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNA
d2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqB0YXJnZXQvcmlzY3YvdGNnL2Nzci5j
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgOSArKysrDQo+IMKgdGVzdHMv
dGNnL3Jpc2N2MzIvc3lzdGVtL21lc29uLmJ1aWxkwqDCoMKgIHzCoCA1ICsrKw0KPiDCoHRlc3Rz
L3RjZy9yaXNjdjMyL3Rlc3QtbXN0YXR1c2gtY2xlYXIuUyB8IDU3DQo+ICsrKysrKysrKysrKysr
KysrKysrKysrKysNCj4gwqAzIGZpbGVzIGNoYW5nZWQsIDcxIGluc2VydGlvbnMoKykNCj4gwqBj
cmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc3RhdHVzaC1jbGVhci5T
DQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYyBiL3RhcmdldC9yaXNj
di90Y2cvY3NyLmMNCj4gaW5kZXggOTI5ZWUwYTI3OS4uOTQxNGY3NDFkNSAxMDA2NDQNCj4gLS0t
IGEvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYw0KPiArKysgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5j
DQo+IEBAIC0yMTYxLDYgKzIxNjEsMTUgQEAgc3RhdGljIFJJU0NWRXhjZXB0aW9uDQo+IHdyaXRl
X21zdGF0dXMoQ1BVUklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8sDQo+IMKgwqDCoMKgwqDCoMKg
wqAgfQ0KPiDCoMKgwqDCoCB9DQo+IMKgDQo+ICvCoMKgwqAgLyoNCj4gK8KgwqDCoMKgICogRm9y
IDMyIGJpdCBhY2Nlc3NlcyB3ZSdyZSB3cml0aW5nIGp1c3QgdGhlIGxvd2VyIDMyIGJpdHMgb2YN
Cj4gK8KgwqDCoMKgICogdGhlIGVudi0+bXN0YXR1cyBjb250YWluZXIuwqAgVGhlIGhpZ2hlciBi
aXRzIGFyZSB3cml0dGVuIHZpYQ0KPiArwqDCoMKgwqAgKiB3cml0ZV9tc3RhdHVzaCgpLg0KPiAr
wqDCoMKgwqAgKi8NCj4gK8KgwqDCoCBpZiAoeGwgPT0gTVhMX1JWMzIpIHsNCj4gK8KgwqDCoMKg
wqDCoMKgIG1hc2sgJj0gTUFLRV82NEJJVF9NQVNLKDAsIDMyKTsNCj4gK8KgwqDCoCB9DQo+ICsN
Cj4gwqDCoMKgwqAgbXN0YXR1cyA9IChtc3RhdHVzICYgfm1hc2spIHwgKHZhbCAmIG1hc2spOw0K
PiDCoA0KPiDCoMKgwqDCoCBlbnYtPm1zdGF0dXMgPSBtc3RhdHVzOw0KPiBkaWZmIC0tZ2l0IGEv
dGVzdHMvdGNnL3Jpc2N2MzIvc3lzdGVtL21lc29uLmJ1aWxkDQo+IGIvdGVzdHMvdGNnL3Jpc2N2
MzIvc3lzdGVtL21lc29uLmJ1aWxkDQo+IGluZGV4IDQxNWExYzIxMmQuLjMyMTdjNTE5NTEgMTAw
NjQ0DQo+IC0tLSBhL3Rlc3RzL3RjZy9yaXNjdjMyL3N5c3RlbS9tZXNvbi5idWlsZA0KPiArKysg
Yi90ZXN0cy90Y2cvcmlzY3YzMi9zeXN0ZW0vbWVzb24uYnVpbGQNCj4gQEAgLTI3LDYgKzI3LDEx
IEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgwqAgJ2NmbGFncyc6IGNmbGFncywNCj4gwqDCoMKgwqAg
J3FlbXVfYXJncyc6IFsnLWNwdScsICdtYXgnLCBxZW11X2FyZ3NdLA0KPiDCoMKgIH0sDQo+ICsN
Cj4gK8KgICd0ZXN0LW1zdGF0dXNoLWNsZWFyLlMnOiB7DQo+ICvCoMKgwqAgJ2NmbGFncyc6IGNm
bGFncywNCj4gK8KgwqDCoCAncWVtdV9hcmdzJzogWyctY3B1JywgJ21heCxzbWRibHRycD1vbics
IHFlbXVfYXJnc10sDQo+ICvCoCB9LA0KPiDCoH0NCj4gwqANCj4gwqBpZiAncWVtdS1zeXN0ZW0t
cmlzY3YzMicgaW4gZW11bGF0b3JzDQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3YzMi90
ZXN0LW1zdGF0dXNoLWNsZWFyLlMNCj4gYi90ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zdGF0dXNo
LWNsZWFyLlMNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAwMDAwMC4uNTA1
MzgzMjcwMA0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL3Rlc3RzL3RjZy9yaXNjdjMyL3Rlc3Qt
bXN0YXR1c2gtY2xlYXIuUw0KPiBAQCAtMCwwICsxLDU3IEBADQo+ICsvKg0KPiArICogVmVyaWZ5
IHRoYXQgbXN0YXR1c2ggaXMgbm90IGJlaW5nIGNsZWFyZWQgYWZ0ZXIgd3JpdGluZyBtc3RhdHVz
DQo+ICsgKiAoR2l0bGFiIDQ0ODgpLg0KPiArICoNCj4gKyAqIENvcHlyaWdodCAoYykgUXVhbGNv
bW0gVGVjaG5vbG9naWVzLCBJbmMuIGFuZC9vciBpdHMNCj4gc3Vic2lkaWFyaWVzLg0KPiArICog
U1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXINCj4gKyAqLw0KPiArDQo+
ICsjZGVmaW5lIE1TVEFUVVNIX01EVCAweDQwMA0KPiArDQo+ICsub3B0aW9uIG5vcnZjDQo+ICsJ
LnRleHQNCj4gKwkuZ2xvYmFsIF9zdGFydA0KPiArDQo+ICtfc3RhcnQ6DQo+ICsJbGxhCXQwLCB0
cmFwDQo+ICsJY3NydwltdHZlYywgdDANCj4gKw0KPiArCS8qIFdyaXRlIG1zdGF0dXNoLk1EVC7C
oCAqLw0KPiArCWNzcnIJczAsIG1zdGF0dXNoDQo+ICsJbGkJdDAsIE1TVEFUVVNIX01EVA0KPiAr
CW9yCXQxLCBzMCwgdDANCj4gKwljc3J3CW1zdGF0dXNoLCB0MQ0KPiArDQo+ICsJLyogQ2hlY2sg
aWYgbXN0YXR1c2guTURUIGlzIGluZGVlZCB3cml0dGVuLsKgICovDQo+ICsJY3NycglzMCwgbXN0
YXR1c2gNCj4gKwlhbmQJdDEsIHMwLCB0MA0KPiArCWJuZQl0MCwgdDEsIF9mYWlsDQo+ICsNCj4g
KwkvKiBSZWFkIG1zdGF0dXMsIHdyaXRlIHRoZSBzYW1lIHN0dWZmIGJhY2sgdG8gaXQuwqAgKi8N
Cj4gKwljc3JyCXQxLCBtc3RhdHVzDQo+ICsJY3Nydwltc3RhdHVzLCB0MQ0KPiArDQo+ICsJLyoN
Cj4gKwkgKiBNYWtlIHN1cmUgdGhhdCB3ZSBkaWRuJ3QgY2xlYXIgbXN0YXR1c2guTURUIGFmdGVy
DQo+ICsJICogd3JpdGluZyBtc3RhdHVzLg0KPiArCSAqLw0KPiArCWNzcnIJczAsIG1zdGF0dXNo
DQo+ICsJYW5kCXQxLCBzMCwgdDANCj4gKwlibmUJdDAsIHQxLCBfZmFpbA0KPiArDQo+ICsJaglf
cGFzcw0KPiArDQo+ICt0cmFwOg0KPiArCWoJX2ZhaWwNCj4gKw0KPiArX3Bhc3M6DQo+ICsJbGkJ
dDAsIDB4MTAwMDAwDQo+ICsJbGkJdDEsIDB4NTU1NQkvKiBGSU5JU0hFUl9QQVNTICovDQo+ICsJ
c3cJdDEsIDAodDApDQo+ICsJagkuDQo+ICsNCj4gK19mYWlsOg0KPiArCWxpCXQwLCAweDEwMDAw
MA0KPiArCWxpCXQxLCAweDEzMzMzCS8qIHN0YXR1cyA9IEZJTklTSEVSX0ZBSUwsIGNvZGUgPSAx
DQo+ICovDQo+ICsJc3cJdDEsIDAodDApDQo+ICsJagkuDQo=

