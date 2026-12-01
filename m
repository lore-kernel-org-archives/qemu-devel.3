Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA36606A680
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bull.com header.i=@bull.com header.a=rsa-sha256 header.s=mail header.b=TdwS047f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYILp-0001EY-Va; Tue, 01 Dec 2026 02:32:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xYILn-0001EI-S2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:32:32 -0500
Received: from smarthost1.eviden.com ([80.78.11.82])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clement.mathieu--drif@bull.com>)
 id 1xYILl-0006ME-EP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:32:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=bull.com; i=@bull.com; q=dns/txt; s=mail;
 t=1796110349; x=1827646349;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=y4qMvHgLLZh1LfCVh4h2OYmAjuZOORn3UgbZacNbNec=;
 b=TdwS047fUDlfB2xhaSCaDtGFbL04HlXt+7Xdk/+wEnJ3tZidWOFvBJ/6
 cEYva5qzUwkeEExaPhf5kfv/JrshI2nsD0/JDOBzNPhkbYg4ZcY6NCGWO
 tt5UWgxcDbBPREn2sQT5anZd9hWZv6U9BsSaGDIMm3pT7radPzurwgKq5
 S2DdbnF3gjExUXcevU7pSy37zu3TMOw8d6aoioVttfZhbUZ6sNxxsY1pi
 anjdKs57/5rP6+S2cAxty14jKI+qjO6hGDYcltHE+rPcNPZFm9rZeu2n7
 FkpPvuTIBGVXgBvq/pBnyi+LkyINnoiUPqV0DK97L7z1AQDyrJMHlE1hW g==;
X-CSE-ConnectionGUID: JmyUStYkR6eu+4+7uthonQ==
X-CSE-MsgGUID: ThtbyvCQRbSkneWlpBL35Q==
IronPort-SDR: 6b0e7806_re3gNp1vtmTSUZ548DyMz1wxrZYKd8b6y9QFa0baUQUPBsG
 BscUiNdfteqNUgODjtYBzY0XMp4cLwrqeQcaT0w==
X-IronPort-AV: E=Sophos;i="6.27,244,1787004000"; d="scan'208";a="49271142"
X-MGA-submission: =?us-ascii?q?MDH46IPX5EiWChxrUke7asob8tzNih2glYm8kq?=
 =?us-ascii?q?TDHbhTiSbckGtI7alclMT1RWgpcPsxCkyzVmM5m5Utamrqj/0VvngzdU?=
 =?us-ascii?q?EcWaDK8eKZSmvQGDqlNVG1xF8BFz/RlMGI5iz1I9W4V29KWiTLceHh/b?=
 =?us-ascii?q?hXtKAhATHDl0UDYXJI6Qu5XQ=3D=3D?=
Received: from mail-westeuropeazon11013045.outbound.protection.outlook.com
 (HELO AM0PR02CU008.outbound.protection.outlook.com) ([52.101.72.45])
 by smarthost1.eviden.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 01 Dec 2026 08:32:22 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FqyTR4kUICtFSYNfjHm0u3qvHaNOLaK4El9hHzFyqpEQrQnQYYlEE9tZ3N+cbDGd1U8/Tnj+V/06y7gd0ESCQs8gM4ouvQ83cCiHOfAyhjJUHYzY9vwCoTyyfAd3MybIlVt2MlciC4q405mHzbaHv/oxdxzswbOsH4UrPsFzZiAtvf/dAYCoXBojxL0NoIMFRAse63ha5C6ky8dHJmsHCVk8H31N2AA/e1p0tqluDsYOoAF7OLPBemORyos2DhZKWN++XjMqemP5b1c247fYL/eA1wvc/pQ0HhW5l1BDDxH5LBsW5xklLG+sHDSlroHgs/15VfcnWW26eguCpo+GaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y4qMvHgLLZh1LfCVh4h2OYmAjuZOORn3UgbZacNbNec=;
 b=g1tnzmKNZWHtublV/b8JTjNzf6jZxnbozRJKUBloCBFIabonjuY1PJSLWUa4bfrBLjSw8jdjugRl9R6mNNyNYwYwVuzQ9Q4TVuXqsHmntxCu5sSuS5ivTFpSpVctTGW6TasCcmxLIl8XJzuGK2AUWx3Nyfep0mh9m3/UJXDymKzudiZ71mB5pV/fsYRA5aof8IujLmyNDVWOlNG3u3lqHcouo+lOtUZnowtjpjCA7dF3yKXpNqKrhAEumY2EvJoYj0mc029YFmKy8jRFDcsuGMLlYAlkEtV61wXPb/KDsmbG6q5Lg8AptuRWREoBa1nCt7pjVX62tdR7w8fOVyYgjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bull.com; dmarc=pass action=none header.from=bull.com;
 dkim=pass header.d=bull.com; arc=none
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com (2603:10a6:20b:24b::7)
 by VI1PR0701MB6925.eurprd07.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 07:32:15 +0000
Received: from AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf]) by AM8PR07MB7602.eurprd07.prod.outlook.com
 ([fe80::4b08:9add:5e19:eaaf%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:32:15 +0000
From: =?utf-8?B?Q2zDqW1lbnQgTUFUSElFVS0tRFJJRg==?=
 <clement.mathieu--drif@bull.com>
To: Sairaj Kodilkar <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, Ani Sinha
 <anisinha@redhat.com>, Igor Mammedov <imammedo@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Marcelo Tosatti <mtosatti@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>, Yi
 Liu <yi.l.liu@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "Vasant.Hegde@amd.com" <Vasant.Hegde@amd.com>,
 "Suravee.Suthikulpanit@amd.com" <Suravee.Suthikulpanit@amd.com>
Subject: Re: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Thread-Topic: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Thread-Index: AQHdgLQeK2eae+TSjEapHPUUpDiTm7dHysIA
Date: Tue, 1 Dec 2026 07:32:15 +0000
Message-ID: <380c6454d556d234ca52f8df2bc481177b9e28a6.camel@bull.com>
References: <20261130101237.1416-1-sarunkod@amd.com>
 <20261130101237.1416-7-sarunkod@amd.com>
In-Reply-To: <20261130101237.1416-7-sarunkod@amd.com>
Accept-Language: en-GB, fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bull.com;
x-ms-traffictypediagnostic: AM8PR07MB7602:EE_|VI1PR0701MB6925:EE_
x-ms-publictraffictype: Email
client-request-id: 761adb2b-cf4e-4c57-9020-07280798d7f9
request-id: 52c48ace-1632-49d2-c6c1-08df4f7d38f9
x-ms-office365-filtering-correlation-id: 52c48ace-1632-49d2-c6c1-08df4f7d38f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|921020|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022113327099003|261022105027099003|261102123227099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info: hqSBLscDcMokkKUbqNRRrk6f1DgtJH2pkUQ3SwsTHnI0gif3BLgDz7Q+MDZ4SC4J/X2abjSednVQJBuTvWCEunksvfIG2T2NZ1fvd8E0dqUPEX9UTB22zZ5Ji77UuiT94h1ytPKXhoQ/UZRZgfQByNAzdY2iw2Wgd1ChqfbaWRzuaNdX3zZXr86k/sSqs63NRaQ9NWdZqa+Za8n5d3wtOWJWCkxWuw1Z7h2Xj0uVyLxlRoGJ5AfaTFGKtBLxByRzbEpmKeWxIdw/KxLO0bOAEcimsIeyyI08rTBTRD5ucDWSLoE9aZlvkwdkaUjxHpJ7uN4pSzT5+by9QZ/c7dUWH7R+Q9Uh1SgW9wZz6FVGeXRixf9V9Xr3s7jjU2LAM2XsUKRAqUhkB+jaFfIC62Ji6Nwt34znBVJc/DYai7ZdsvIrYg3ZxKoTSteavXSLfRcM/wE+10v7schdt16TK4TcgEo3ZSS84Lfr3TlSC0jvX6c77MFkp9Eo/5FpzF9qnO/8DM593rNQH5V+6DAirM3Yfc6nK0fI2wA4I1saIKD4cgH3Zt6xqB4Y2AUVc/bcXr+20ckWC0OYXywQNICETQI22aV9gXFSAU5XNFo0PZfoFnT6okOZrH7mtWUZxXemhpcPSde6kJbKMURv6cDOygx7S30oGJimdUJmiR0x5jvD0twue69se0VHZaZwY1bA7nGnOGBBGLW6rajCzjYDZnd9O/5FcYt9KuV475lpLnEsGHLfZbQ56gZk3vG2UVKbDPaG
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(921020)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022113327099003)(261022105027099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SnhzZ2psYjg1NnU3WVRzdmJ4L24yOWRVQ0dtSXh1LzlmL3NoNzhCa3NXZzhS?=
 =?utf-8?B?M005Rkw2OHBXZndFbkVLZ3pOZGFoQWZ6d1Q2cjViK0VaV0l3Nk9vNENpbGRz?=
 =?utf-8?B?Y1U4OTlIeWpuMlpLMTZSVjVUNEVCa2ZtUWh4ZDNTT1l3TW94M3JtNk51RFg0?=
 =?utf-8?B?TzVQSUhpcCtwM0NFOFFkUDg0bHJOMi9iTWVxd3dEMnRMNkZYcm9hQVNjOWNJ?=
 =?utf-8?B?U1Bvb3ppV0Q4Mld2bUYzL2tEMURLNXg5Q1FLQU5KaUkzMTJHRngvY1o2ejZo?=
 =?utf-8?B?T21tWGdvNFRBaG5BdzNVL1FydmxzRzE0ZzB1aGFLc3lYNkdYa3MvTnJDYi9h?=
 =?utf-8?B?SFVwNFhuTTVqQnVOY0RhRnNGTGQ1aTZBS1RWZFJBakkwbnRUL1JDWXFsd0o4?=
 =?utf-8?B?azVOSzBTbmFqdkFaQVVCaVNzUkYvNUQ2UmtNcFpoMytRV0tIT095cWNoSFMr?=
 =?utf-8?B?YzFaTGllODRQdEp5SkZpUWdEZ1lWbitFYkRDV1pBeXV1ajlaRStnTDN3Vjg1?=
 =?utf-8?B?RVVwcmEwTXV2ZkNlcERqbWlVTEpvQ3NEU2JtVFUxTGZPZjAxZTVzSFltUGFU?=
 =?utf-8?B?ZmFwdEgwMFJiY3BPZGxvSDBnUG9Xc2JUSnZaM0l6TWhVV0dFWHFnUXdsVDIy?=
 =?utf-8?B?cWQ1TEcyMTJ5Z2tubGN0anYwSEV6ZDNCbmRFVU1PcjZmc2VkZkVCcFc5dVE3?=
 =?utf-8?B?L2djWHlUZzhmUEc3b243eEd5REF5NTNEUTVwVVpRK0dRUnNBalllNDFrMUFi?=
 =?utf-8?B?VVBwaVRNWGQ0S1pJN2p3TDVwbTkwS00xdmVtSzhFYWFhM29QYm0rYWp3a1hm?=
 =?utf-8?B?Kzd3cmp2NDNHYjJVaXQ1MXFZWFhORFpxWUxVbFpCakljMmN2OURncUVFSXpW?=
 =?utf-8?B?R1ZHUW9BK2pMalJMSFF2OUNvRytCaFVSNlUyejBUU1RhOWdRRmkweTR6Rzhi?=
 =?utf-8?B?Znd3V1o1SDZrZlNSb2FzdkVGMEJPaHVGU2NUWE10NDJpWkdCOWgvZFpKeTBG?=
 =?utf-8?B?eXA0aStoVzBaMUVhRUx1MGc5QWYyTmN3M21EcTBzSHlVby9XU0d6QkhybkRm?=
 =?utf-8?B?RUc0TytLam9jMUM1WWdEZ2FWekhKODNUUFR0UzRwSktkWnQrKzZwRHFnWHpx?=
 =?utf-8?B?WkZ0THJYd281SVg0Z0RjRi9BSDNGckdQMWp3dzd2QlYrVVB3NCtSdmhBRTl3?=
 =?utf-8?B?dTI5dUp6TDd3RkFodlVhNStDOFczY2hCWFlHSTdaZXF3dkJPL2wyVklZQnZY?=
 =?utf-8?B?M1B2S2J2ZDVadTZ4MEpmS2NrdmRpeUtWYk5valVEWnVBcFZ4c3ZWWFhxaDA1?=
 =?utf-8?B?bklpaEZ4TTkwcytESXNtN05LTWxOc093ajRkR0diaDFNTDJtaXJGQVBuVUdD?=
 =?utf-8?B?YWdhdzJyME4xUjVLUmZpUklKWm0rekxwQ3AxNTJPNFhvMjUwckNMMUFMVzEx?=
 =?utf-8?B?K2NqZGdGdzVEQWlKYXVqbnh5OXNXemtHZW40L2JQeUo4U3dNdTFMaStBWDBz?=
 =?utf-8?B?eStmQk9wQzJvU3lPMnI0eUFFRnB2MnZTb09la3dxV28yc2lWT3dyMnIvWkw5?=
 =?utf-8?B?czdGU2hsN0tVQ2k3SGtodFRVTVRDTlBtSFNBdzkvM2pYUlV5UDEzZUd3MkhE?=
 =?utf-8?B?YnRScUVFYmpWN3JSTjhMYWtONDZBYnlpQWRXcmJTQVZWTXplVWo1RTRWV1pO?=
 =?utf-8?B?TWQ3cHBWM3JaQzQzS2FnVmtZSTdPdm5Fa3JqeDk1SThzTUpyWXFoS05Idjkx?=
 =?utf-8?B?K3J0KzY4MHcxaFBkUXNreWRaZVJUR0x0TmJCTmEzYlpSSjlVQjJXT214ZlBt?=
 =?utf-8?B?eXgzTzhURXhFdG0rcFROczR4UFkxa2JIYVJPMDZIZ0EyK2RnTnowRkJNR1Fm?=
 =?utf-8?B?b1ZMWFdBRFpYZ1J5QjQ5RTQ3TGtkeWt1VVJYSXBoOGVQV0puZFZRdlRLMG01?=
 =?utf-8?B?aGZDLzdQTlgwelIyTHZEVGpkdllRNkVSWEwrTnZMRTZodzdxUU00a3V2THc1?=
 =?utf-8?B?eWd3cDRtTloyamZYTFJkbVdwUE1YTXVTYjUxbzJXRzBpTFQweThvdDZ2eVFG?=
 =?utf-8?B?RWcrT1ltZDZXV0pTVXhVd0JPMGhGY2R6QzJUM3BjK2I1YVhrYTZQNkl3QUo2?=
 =?utf-8?B?MzdITGNBejZac2ZwdFJwU2pleDlKTGdMSmhpRWZWbjh5VzZKWDQyS2dic09w?=
 =?utf-8?B?SFAzN1F4Y01CRW8xY2JNbXQwQVN3VnhTbHRHbm83OEtSWnkxMHpIam52TDJ5?=
 =?utf-8?B?K0lwVzZzeVNZQ3pVSnhIc01Rczd3OXJHS1FZdVlrWlJVMGtYRFdZV0l5QWJw?=
 =?utf-8?B?dHBrZmxtSWxTYk1Ya3JubHFtREdUUFJ0NFFBaFVoWnVKWGhVeVY4RDlEWTJa?=
 =?utf-8?Q?tAErnGmy/ZN+ODdA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <260AEEAF02E9824D8365C76096DACF91@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ODy9ZQiCqUnSBLyWf9UdoFrIB97P8IxbSsp1pzTyul3g/uWwxiIEZKhMwrReWFZlGtm5FIFs+1/gtzKvqRVowd7hSqBOYvuRJibhb2YQ3DvtbmrqBrJ0EVrhNrVX3BFJZ8NWRzXQzZaBrGkLcb+5WNckUOBLETidYRr9TFic/SzOSmLZRNXybRmCpEIj8P76OmfdTraEm03q2Cc6bGvVhDW4zzA7cKTMIjyju23QNXe6P4bxAOr+jbYaufq6temGdMZBczhlOHkZSJuIpkmI/GEuz2kMYNC39JCd4Slct4rkellNuIEdpqQ5lxIKrIxGp2i59aEfeLDH1J2IRSr7lA==
X-OriginatorOrg: bull.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8PR07MB7602.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c48ace-1632-49d2-c6c1-08df4f7d38f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:32:15.5221 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7d1c7785-2d8a-437d-b842-1ed5d8fbe00a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PYz9nA/NuNFXjamwpTMjCrHoSpR7t3SykAy7PS3OqNtAvpKffAEf59JXBC803jZMGJI2GdZ+42HXVi7IcIgQ+xg1iOfj+v6pJhM79l6aXiU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0701MB6925
Received-SPF: pass client-ip=80.78.11.82;
 envelope-from=clement.mathieu--drif@bull.com; helo=smarthost1.eviden.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SSB0aGluayBJIHdvdWxkIGhhdmUgc3BsaXQgdGhlIGVycm9yIGRldGVjdGlvbiB0byBhdm9pZCBn
aXZpbmcgdHdvIGVycm9yIG1lc3NhZ2VzIGluIG9uY2UuICANCkkgZG9uJ3QgaGF2ZSBzdHJvbmcg
YXJndW1lbnQgZm9yIHRoaXMuICANCg0KSW4gYW55IGNhc2UgIA0KDQpSZXZpZXdlZC1ieTogQ2xl
bWVudCBNYXRoaWV1LS1EcmlmIDxjbGVtZW50Lm1hdGhpZXUtLWRyaWZAYnVsbC5jb20+DQoNCk9u
IE1vbiwgMjAyNi0xMS0zMCBhdCAxNTo0MiArMDUzMCwgU2FpcmFqIEtvZGlsa2FyIHdyb3RlOg0K
PiBDYXV0aW9uOiBFeHRlcm5hbCBlbWFpbC4gRG8gbm90IG9wZW4gYXR0YWNobWVudHMgb3IgY2xp
Y2sgbGlua3MsIHVubGVzcyB0aGlzIGVtYWlsIGNvbWVzIGZyb20gYSBrbm93biBzZW5kZXIgYW5k
IHlvdSBrbm93IHRoZSBjb250ZW50IGlzIHNhZmUuDQo+IA0KPiANCj4gcGNfaW9tbXVfcHJlX3Bs
dWcoKSB1c2VkIHRvIHJlamVjdCBhbnkgc2Vjb25kIHZJT01NVSB1bmNvbmRpdGlvbmFsbHkuICAN
Cj4gUmVsYXggdGhhdCBmb3IgVFlQRV9BTURfSU9NTVVfREVWSUNFIHNvIHNldmVyYWwgQU1EIElP
TU1VIGluc3RhbmNlcyBjYW4gIA0KPiBiZSBwbHVnZ2VkIGludG8gdGhlIG1hY2hpbmUuDQo+IA0K
PiBUaGUgY2hlY2sgbG9va3MgYXQgdGhlIGZpcnN0IHZJT01NVSBhcyB3ZWxsIGFzIHRoZSBuZXcg
b25lLCBzbyBhbiBBTUQgIA0KPiBJT01NVSBjYW5ub3QgYmUgY29tYmluZWQgd2l0aCBhbiBJbnRl
bCBvciB2aXJ0aW8gSU9NTVUgaW4gZWl0aGVyIG9yZGVyLiAgDQo+IEludGVsIGFuZCB2aXJ0aW8g
dklPTU1VcyBhcmUgc3RpbGwgbGltaXRlZCB0byBhIHNpbmdsZSBpbnN0YW5jZS4NCj4gDQo+IFNp
Z25lZC1vZmYtYnk6IFNhaXJhaiBLb2RpbGthciA8W3NhcnVua29kQGFtZC5jb21dKG1haWx0bzpz
YXJ1bmtvZEBhbWQuY29tKT4gIA0KPiAtLS0gIA0KPiDCoGh3L2kzODYvcGMuYyB8IDEwICsrKysr
KystLS0gIA0KPiDCoDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvaHcvaTM4Ni9wYy5jIGIvaHcvaTM4Ni9wYy5jICANCj4g
aW5kZXggMWIxMTAxYWYwYzc5Li4yMTEzNWY5ODRlOGMgMTAwNjQ0ICANCj4gLS0tIGEvaHcvaTM4
Ni9wYy5jICANCj4gKysrIGIvaHcvaTM4Ni9wYy5jICANCj4gQEAgLTU2LDYgKzU2LDcgQEAgIA0K
PiDCoCNpbmNsdWRlICJody9jeGwvY3hsX2hvc3QuaCIgIA0KPiDCoCNpbmNsdWRlICJody91c2Iv
dXNiLmgiICANCj4gwqAjaW5jbHVkZSAiaHcvaTM4Ni9pbnRlbF9pb21tdS5oIiAgDQo+ICsjaW5j
bHVkZSAiYW1kX2lvbW11LmgiICANCj4gwqAjaW5jbHVkZSAiaHcvbmV0L25lMjAwMC1pc2EuaCIg
IA0KPiDCoCNpbmNsdWRlICJody92aXJ0aW8vdmlydGlvLWlvbW11LmgiICANCj4gwqAjaW5jbHVk
ZSAiaHcvdmlydGlvL3ZpcnRpby1tZC1wY2kuaCIgIA0KPiBAQCAtMTMyMSwxMSArMTMyMiwxNCBA
QCBzdGF0aWMgdm9pZCBwY19zcF9tZW1fcGx1Zyhjb25zdCBIb3RwbHVnSGFuZGxlciAqaG90cGx1
Z19kZXYsICANCj4gwqBzdGF0aWMgdm9pZCBwY19pb21tdV9wcmVfcGx1ZyhQQ01hY2hpbmVTdGF0
ZSAqcGNtcywgRGV2aWNlU3RhdGUgKmRldiwgIA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgRXJyb3IgKiplcnJwKSAgDQo+IMKg
eyAgDQo+ICvCoMKgwqAgUENJT01NVUVudHJ5ICpmaXJzdCA9IFFUQUlMUV9GSVJTVCgmcGNtcy0+
aW9tbXVzKTsgIA0KPiDCoMKgwqDCoCBQQ0lPTU1VRW50cnkgKmVudHJ5Ow0KPiANCj4gLcKgwqDC
oCBpZiAoIVFUQUlMUV9FTVBUWSgmcGNtcy0+aW9tbXVzKSkgeyAgDQo+IC3CoMKgwqDCoMKgwqDC
oCBlcnJvcl9zZXRnKGVycnAsICJRRU1VIGRvZXMgbm90IHN1cHBvcnQgbXVsdGlwbGUgdklPTU1V
cyAiICANCj4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAiZm9yIHg4NiB5
ZXQuIik7ICANCj4gK8KgwqDCoCBpZiAoZmlyc3QgJiYgIA0KPiArwqDCoMKgwqDCoMKgwqAgIShv
YmplY3RfZHluYW1pY19jYXN0KE9CSkVDVChkZXYpLCBUWVBFX0FNRF9JT01NVV9ERVZJQ0UpICYm
ICANCj4gK8KgwqDCoMKgwqDCoMKgwqDCoCBvYmplY3RfZHluYW1pY19jYXN0KE9CSkVDVChmaXJz
dC0+ZGV2KSwgVFlQRV9BTURfSU9NTVVfREVWSUNFKSkpIHsgIA0KPiArwqDCoMKgwqDCoMKgwqAg
ZXJyb3Jfc2V0ZyhlcnJwLCAiUUVNVSBzdXBwb3J0cyBtdWx0aXBsZSB2SU9NTVVzIGZvciB4ODYg
b25seSB3aXRoICIgIA0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJB
TUQgSU9NTVUsIGFuZCB0aGV5IGNhbm5vdCBiZSBtaXhlZCB3aXRoIG90aGVyIHR5cGVzIik7ICAN
Cj4gwqDCoMKgwqDCoMKgwqDCoCByZXR1cm47ICANCj4gwqDCoMKgwqAgfQ0KPiANCj4gLS0gIA0K
PiAyLjM0LjENCj4g

