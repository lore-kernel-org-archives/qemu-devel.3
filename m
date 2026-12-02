Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC36E606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andestech.com header.i=@andestech.com header.a=rsa-sha256 header.s=selector1 header.b=HpB/cigc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYb4u-0000xR-RF; Tue, 01 Dec 2026 22:32:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alvinga@andestech.com>)
 id 1xYb4q-0000wZ-3a; Tue, 01 Dec 2026 22:32:16 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alvinga@andestech.com>)
 id 1xYb4m-0002CE-2O; Tue, 01 Dec 2026 22:32:14 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U17iEYGeQU4aVN0rpXpMZik5f+kZQh1E1L+6QOGAH0vrdm3I7IsLnHmWqvAXyxr1OdO6zEo+b3CbUSX3IqpP5SndkbvjF93mG+rUoiOQfqCMeHhEHO8EAgfEX80L/L0YjAhTIjPUviRhlVS0Ms0EUWxCPi0UsxICcKxgITcRvF3G0yj+3p1I5H3llNBKjbOfsxLhVwG9LfjeYVSiHulYHB6YJEiwwL5X5715j8tghRFE1SFjnd25aUoPM0rxDRO5oPDyZy7ftJ6vyI0zbCA2J+cHrSL8cSC+8RGU8j1YMVyOImyOZpxhw27jilG4rR68WGgEZQ4emq/JnsS/UVVjtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9uEXgi+R+jmjySn75buPAfW4lUNUAhL/p96njxFsz24=;
 b=WW5MR3UVRUbF1xPOHPkk2OIrq8JocMmbYUj0VPkLcEO8CBlDK5w1gpxEbmP0RVV0dGAAQOoBYKZNQlakpKkpRdrbVdA8v3k4S3fFKmEy0K/nuRUPi3VMKfaiIeNLjtnbYKIP+H2ogN8b8rmEVSODbrcjblYrlZ2QhNYgGTpwk0FqpihMsrMO/0cHOIQWnbVLYKfmmsQx4OLi+nLBND+N5kmZrMcQ9Zkc6paIe+onhDmIsR84lM0LxKcghDP8tTjHObyM9G6Aqm60zjQc6gpOQVgXSrMHGrOJSebX/cEpTPGPIfu5eYR9/f9WM8AGhNWmxqC4+63ePDonlphAVUXbDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=andestech.com; dmarc=pass action=none
 header.from=andestech.com; dkim=pass header.d=andestech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=andestech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9uEXgi+R+jmjySn75buPAfW4lUNUAhL/p96njxFsz24=;
 b=HpB/cigcjnT/qfIOsq4Hn4g/VN1u1LbMkyNJBsUlg0wZSnN3N4h1Sbv/gyrW1JhSN4oYvVM6KzAQLf0+FFYfDb8AqhIjuwiYnfl0PL6+L23DIDWim5bctlU+rU/Dhtfxj5owV7JqQsniJ+oYbGIJUrBXiY2/00hHlBomzxAPvZVGfCu32L688SQChhPkj/PTJZOkinUwA7URBVXgvhh5UWClzphPgmbJra3lddwABAeYw3XdqKMCJyyC0hNegE+4v0E/ieqlxRSO1AkbT5+DXCYA7v+WVOKnycah7cLgfFQgB1IMFKHRq8S7RHHGtppcrP/pthzYKFU+vfUeaCpPrA==
Received: from SEYPR03MB6700.apcprd03.prod.outlook.com (2603:1096:101:69::14)
 by TYSPR03MB8505.apcprd03.prod.outlook.com with HTTP via P2P;
 Wed, 2 Dec 2026 03:31:56 +0000
Received: from SEYPR03MB6700.apcprd03.prod.outlook.com
 ([fe80::48e1:2fdf:275b:9b4b]) by SEYPR03MB6700.apcprd03.prod.outlook.com
 ([fe80::48e1:2fdf:275b:9b4b%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:31:55 +0000
From: =?utf-8?B?QWx2aW4gQ2hlLUNoaWEgQ2hhbmco5by15ZOy5ZiJKQ==?=
 <alvinga@andestech.com>
To: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "alistair.francis@wdc.com" <alistair.francis@wdc.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>, "zhiwei_liu@linux.alibaba.com"
 <zhiwei_liu@linux.alibaba.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>
Subject: RE: [PATCH v1 1/2] target/riscv: Write zero into mtinst/htinst for
 SSAMOSWAP faults
Thread-Topic: [PATCH v1 1/2] target/riscv: Write zero into mtinst/htinst for
 SSAMOSWAP faults
Thread-Index: AQHddpdOu6GdJyK8ZkK+jhOjnlvMvrc760sAgA1BdSA=
Date: Wed, 2 Dec 2026 03:31:55 +0000
Message-ID: <SEYPR03MB67004C961696BA26D77175E6A84C2@SEYPR03MB6700.apcprd03.prod.outlook.com>
References: <20261117132638.1452474-1-alvinga@andestech.com>
 <20261117132638.1452474-2-alvinga@andestech.com>
 <177600b6-c65b-4dba-ae3b-44e7e32cea96@oss.qualcomm.com>
In-Reply-To: <177600b6-c65b-4dba-ae3b-44e7e32cea96@oss.qualcomm.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: SEYPR03MB6700:EE_|TYSPR03MB8505:EE_
x-ms-publictraffictype: Email
client-request-id: 2fe00289-2d20-4c18-b141-8ce7d58164b4
request-id: 55a31aa2-cec4-496a-9f9c-08df5024d093
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|10067099003|56012099006|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261022113327099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info: ohKj4u5haxQSDGbsZhEeoA+qmV5KFRBMIhxpRQCPA/U4+T+TObhzIUWSJC0x3IjSST5gMYy2JnoxKewx13GoOWIFmo4eobalHztus3Y//APrwEkxTPXAR34te+sl42GC6YXaJmj/UhRcNZ9GU1unMCPuSOBJT0Xm+xCViFzqSA8duVmURz/XP2vsXSvS8p96EqpOHyTyM0w4Uj1PgLQxacgkOvV4bXMhl2SaN6dspafqiP+w6yv7k+zk2xhQBOzMCpg/PTzpHGh70kp68CcfDT2TZx3c+0dtIW1MSiYijijJu+oYbuxlCv8BrZujsWKf59yplbPsaRNoqgE4B4ACLOC+ELLqmjw/v0yP+DWkz2m1TodE9VnlzOij2jeXZyEdg8ydLoO1cHOQmC36USOxwN/8fEbrb86RSEUP7mrqfNkqjYtZG4JROLIFv5n9nG0vl9Aw8gKb/tqyuRlh0EcuW6xtXB14Ultxk6mTs4HNtKnvUHEceNLYCpX+6PUh2cR6akwUEbtB+8W+hdVeKKBSennNh27pIpZYB9WW60I65aEIAo9wz/Syi4zo7aRxsVUz3hu9k/WAuskrbADKXvcU10K8sC5fBDVQ7Jl8rFDdhlNlqz/rTcg1CglvtntLO7AvuKfkCrc9sS2bhDqeqXIjuBuZJjLPU7MTe6Zigfpyhv0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-tw; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022113327099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NEUveEdBR0R3Qy9Sc1U0bFljQlAzZFhIaXJGL3JKNGx5d2ovdGU0aHNxT1Zm?=
 =?utf-8?B?a3hVNnVndEV4NDBBR3RRNys2K2hHN1lORW92OTUvL3J0SlEyZndJSGRjKzV0?=
 =?utf-8?B?a1lnMTV1ZVZDWUpqaHNVOTVwTnRlYjBoV1BsU095RjdCY1NRZmRxam50U1Ar?=
 =?utf-8?B?Sis1U2pyUGRLUlE2VVA5RExlbDQzRjlBZy9rU1M2dWRrcFQvbVFNdi8rWUNF?=
 =?utf-8?B?ODhZYmVtMFJoTytGM2xWb3JiNzV5YUhMdTd2YnJDRnJuQUIzRFJkbG56OUFZ?=
 =?utf-8?B?Q2dYQU1YcWpWUXJXZ2RjNVdTS21UMG5ubU5tN1E1cFE1NnRrSXBRTHNEV1Nl?=
 =?utf-8?B?UFFmTTVDV3ZReWxGWVdBOGFtMXpLcVp5M3pvejM4OXIveGpleWxXTjV4eVVW?=
 =?utf-8?B?aS9zQXVCNEN2RG1lRHRLM3UwRnFaMmtsNTZTbXdmMlNYd2wyQ3F3dWhXK0VB?=
 =?utf-8?B?UG9UZk9NSTFkcHRDeDNON2pYU0VMck9OczlVa0hSdTQxb0ZLZUc5azR2dVEr?=
 =?utf-8?B?QkJybmU5b1hXaENVWnVMellOTDkrL1ZIK3Y1U1R4N2hXdWJXOERQNHZ6MUJy?=
 =?utf-8?B?OXQxSVFsTWtYc0JMNjUyaGpPYVVGY3BlSWNRc1hReGtEOWpzSUdMZGtFZGtD?=
 =?utf-8?B?cFNObVd2QjhPdGM4L3VhWEpXaDJma1JQeThESWhhUmtadG45dTNxUldiaWZt?=
 =?utf-8?B?N2JvSUo0RzZ6bDhGeDdWdjk5Rys5ejBtQ2w3WVg5WGR6RVhQYXZpOGRyU3lV?=
 =?utf-8?B?a1dLNHVjalVXZ2xqbmZ1NUpyS21uemphZXdWelpYQUJxTGgzZWhnL3VqZHlX?=
 =?utf-8?B?SjRudEFaa2hSTUpRME1WV2JRTk8wQXZnMkxFNm1ZakFGY2RxTEhlU2crUDFO?=
 =?utf-8?B?VWV0amU4MVNFTjBXNExZRzVHdGNlRk1EWFNucjZMUVhBY2h1RGtQQVFkTm1v?=
 =?utf-8?B?em05R3BpNzJoQTQ3ajhKMTBSOU1sMmk3a2dWLzVXbmh4ZHc0K211UW5MeldU?=
 =?utf-8?B?OHlQYUY4OXMyY2psR3QxbXhuWDdwYkFHcHc5d0RQR1RyMUpjdVFrZUJ1VURi?=
 =?utf-8?B?dWtmeDJ0STdKZmFTazJrbW00Qm9rbEVyZGJhVGx1MStua1JPb1F4SDU4Nmkr?=
 =?utf-8?B?WFkxTEFQTWdJNWMwK0hhMXBXVkdVellQbUo3WDlndm5URm83L3hLOGF1RHZ2?=
 =?utf-8?B?K3pFSzF4enBlSW5MbnovcThwcHFSMHZjd2RnUmpTNWdGVmw0bWIwc0hTL3hE?=
 =?utf-8?B?RmtQSnorREVKandDR3JhZ1lsRUtpRWl1RTRLbFRoTDExdGU5OGNQSTZtL0V3?=
 =?utf-8?B?VnlDZHp6S3oyWS8vNWxMUFQ4Q3I1Q1NJMUJGVWQ2MzZTMTQrVG44a3REMy9X?=
 =?utf-8?B?ZHIxQU5taWRibFZjMHhhTktHZzVCWURoOXZZb0VVb1dFL0NwRmU1QmNON1lw?=
 =?utf-8?B?MWV6VmN3TEVBWEx6WDgvMkh1bkFqN1VacnJpbXlsb1Q4dVNWV2FFMlZuNkZq?=
 =?utf-8?B?ZzVvQ0luTEg3UWhjNUYweXRwWnhYMHNJeGhlbTJrZis2eWdzQi9SNWxvbVNn?=
 =?utf-8?B?aEpLcm9XcUZMVDkwT3pFSkcvZFBBZ21IMHYvNjJ2QTJxMEZHbFBKVldEaGtT?=
 =?utf-8?B?ZGpxUWNxeDlrWXBtNXlERFhtVkJHaUdOems4YVlpaStWV3pRanI1WlA0a0Nw?=
 =?utf-8?B?aGo5NzZ4ZFZHL3BxcHZlTHY4Mzh6ZXFHZXMyZXJRYmI2T01PUCtMNDJUcnhy?=
 =?utf-8?B?bUJLeW5nMWhneXJoeDN2RkVaaWwvdlZyYWRzUm1WK2lqcTVXeFNjKy9FdDJI?=
 =?utf-8?B?RDYxVGJRSG9selNNVDBKck05bjRwVHV4anBlOWRSc2JQOHhHckRMT3RSWm1v?=
 =?utf-8?B?TWpkdjJ4TzF2T2J2Zjl1ODVGNFI3Ukl3Z1BTNElNR3RMUTBodGwyaGRtb3Yr?=
 =?utf-8?B?dFpkaDBJdnpVdnlTZG0zY2dsRXNzSmIrK0RaaTFJbFFVOGl1dllXVHUxUTIw?=
 =?utf-8?B?QVBMRnd0NEwzYTZtM3hydmkxWU5RbW4wWHR0cDZ3NjBycTlGQVROZ1d6U1Ru?=
 =?utf-8?B?WXlxSHM1WHZiREU1NzY5K3VsRGUwVm1rTEUyYU9oTVd3NzdTanlsaDZnOUtw?=
 =?utf-8?B?RE93TG51dFJLeGhrSkowS25Oa0J4VEJSNWo1SytrdEVidlRxak9kTTVZRHZD?=
 =?utf-8?B?ZkliMTQyM0tlMXQzNjYzazNjbGcyWWYvam05dysxVWMvRHJpK2VJZkc1MnlI?=
 =?utf-8?B?RmlyYTJzeFpVa3FOVlBnZU9ubXU1K3AyZ1VzWVBoNk1BeWxUd0tUU05nZjQ2?=
 =?utf-8?B?RDR6c2VROTIzZXM3WElDQ2trMzFLVnYyOUpKT0gvVzVKQ1VnRTR6UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: andestech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR03MB6700.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55a31aa2-cec4-496a-9f9c-08df5024d093
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:31:55.7642 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e3ec21b7-ec6c-4041-9add-61aea8171458
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MuacL01A+M6pyj6+iSyERRqtCsY/Wqm68FVccDp1BJcki9dCT/IjnTGtZdSy+SGGFsvrCglhc2KXFezhb3M6lA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR03MB8505
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=alvinga@andestech.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_CSS=0.1 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCkkgZm91bmQgaHR0cHM6Ly9naXRodWIuY29tL3Jpc2N2L3Jpc2N2LWlzYS1tYW51YWwv
cHVsbC8zNjAxIHdoaWNoIGluZGljYXRlcyBTU0FNT1NXQVAgaGFzIGEgdHJhbnNmb3JtYXRpb24u
DQpJZiB0aGF0J3MgdHJ1ZSwgd2Ugc2hvdWxkIGRyb3AgdGhpcyBjb21taXQ6IFtQQVRDSCB2MSAx
LzJdIHRhcmdldC9yaXNjdjogV3JpdGUgemVybyBpbnRvIG10aW5zdC9odGluc3QgZm9yIFNTQU1P
U1dBUCBmYXVsdHMNCg0KDQpSZWdhcmRzLA0KQWx2aW4NCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3Nh
Z2UtLS0tLQ0KPiBGcm9tOiBEYW5pZWwgSGVucmlxdWUgQmFyYm96YSA8ZGFuaWVsLmJhcmJvemFA
b3NzLnF1YWxjb21tLmNvbT4NCj4gU2VudDogVHVlc2RheSwgTm92ZW1iZXIgMjQsIDIwMjYgMTow
MSBBTQ0KPiBUbzogQWx2aW4gQ2hlLUNoaWEgQ2hhbmco5by15ZOy5ZiJKSA8YWx2aW5nYUBhbmRl
c3RlY2guY29tPjsNCj4gcWVtdS1yaXNjdkBub25nbnUub3JnOyBxZW11LWRldmVsQG5vbmdudS5v
cmcNCj4gQ2M6IGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNvbTsgbGl3ZWkxNTE4QGdtYWlsLmNvbTsN
Cj4gemhpd2VpX2xpdUBsaW51eC5hbGliYWJhLmNvbTsgY2hhby5saXVAcHJvY2Vzc21pc3Npb24u
Y29tDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjEgMS8yXSB0YXJnZXQvcmlzY3Y6IFdyaXRlIHpl
cm8gaW50byBtdGluc3QvaHRpbnN0IGZvcg0KPiBTU0FNT1NXQVAgZmF1bHRzDQo+DQo+IFtFWFRF
Uk5BTCBNQUlMXQ0KPg0KPiBPbiAxMS8xNy8yMDI2IDEwOjI2IEFNLCBBbHZpbiBDaGFuZyB3cm90
ZToNCj4gPiBUaGUgcHJpdmlsZWdlZCBzcGVjIGRlZmluZXMgdHJhbnNmb3JtZWQgaW5zdHJ1Y3Rp
b25zIGZvciBzdGFuZGFyZCBBTU8NCj4gPiBpbnN0cnVjdGlvbnMgd2hpY2ggZG8gbm90IGluY2x1
ZGUgU1NBTU9TV0FQLiBUaGUgc3BlYyBhbHNvIHNheXM6ICJJZiBhDQo+ID4gc3luY2hyb25vdXMg
dHJhcCBvY2N1cnMgZm9yIGEgc3RhbmRhcmQgaW5zdHJ1Y3Rpb24gZm9yIHdoaWNoIG5vDQo+ID4g
dHJhbnNmb3JtYXRpb24gaGFzIGJlZW4gZGVmaW5lZCwgdGhlIHRyYXAgaW5zdHJ1Y3Rpb24gcmVn
aXN0ZXIgc2hhbGwNCj4gPiBiZSB3cml0dGVuIHdpdGggemVybyIuDQo+ID4NCj4gPiBTbyBtdGlu
c3QgYW5kIGh0aW5zdCBzaG91bGQgYmUgemVybyBmb3IgU1NBTU9TV0FQIGZhdWx0cy4gVGhlIHBy
ZXZpb3VzDQo+ID4gaW1wbGVtZW50YXRpb24gb25seSBjb21wYXJlcyBvcGNvZGUgd2hpY2ggaXMg
bm90IGVub3VnaCB0byBkaXN0aW5ndWlzaA0KPiA+IFNTQU1PU1dBUCBmcm9tIHN0YW5kYXJkIEFN
TyBpbnN0cnVjdGlvbnMuIFRoaXMgY29tbWl0IGZ1cnRoZXINCj4gY29tcGFyZXMNCj4gPiBpdCB3
aXRoIGZ1bmN0NS4NCj4gPg0KPiA+IFJlc29sdmVzOiBodHRwczovL2dpdGxhYi5jb20vcWVtdS1w
cm9qZWN0L3FlbXUvLS9pc3N1ZXMvNDcyMQ0KPiA+IEZpeGVzOiBmMDZiZmUzZGMzOGMgKCJ0YXJn
ZXQvcmlzY3Y6IGltcGxlbWVudCB6aWNmaXNzIGluc3RydWN0aW9ucyIpDQo+ID4gU2lnbmVkLW9m
Zi1ieTogQWx2aW4gQ2hhbmcgPGFsdmluZ2FAYW5kZXN0ZWNoLmNvbT4NCj4gPiAtLS0NCj4NCj4N
Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBIZW5yaXF1ZSBCYXJib3phIDxkYW5pZWwuYmFyYm96YUBv
c3MucXVhbGNvbW0uY29tPg0KPg0KPiA+ICAgdGFyZ2V0L3Jpc2N2L2luc3RtYXAuaCAgICAgICAg
fCAyICsrDQo+ID4gICB0YXJnZXQvcmlzY3YvdGNnL2NwdV9oZWxwZXIuYyB8IDkgKysrKysrLS0t
DQo+ID4gICAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkN
Cj4gPg0KPiA+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvaW5zdG1hcC5oIGIvdGFyZ2V0L3Jp
c2N2L2luc3RtYXAuaCBpbmRleA0KPiA+IGY4Nzc1MzA1NzYuLmJkZGNmMzEzZGYgMTAwNjQ0DQo+
ID4gLS0tIGEvdGFyZ2V0L3Jpc2N2L2luc3RtYXAuaA0KPiA+ICsrKyBiL3RhcmdldC9yaXNjdi9p
bnN0bWFwLmgNCj4gPiBAQCAtMTY1LDYgKzE2NSw4IEBAIGVudW0gew0KPiA+ICAgICAgIE9QQ19S
SVNDX0FNT01BWCAgICAgID0gT1BDX1JJU0NfQVRPTUlDIHwgKDB4MTQgPDwgMjcpLA0KPiA+ICAg
ICAgIE9QQ19SSVNDX0FNT01JTlUgICAgID0gT1BDX1JJU0NfQVRPTUlDIHwgKDB4MTggPDwgMjcp
LA0KPiA+ICAgICAgIE9QQ19SSVNDX0FNT01BWFUgICAgID0gT1BDX1JJU0NfQVRPTUlDIHwgKDB4
MUMgPDwgMjcpLA0KPiA+ICsNCj4gPiArICAgIE9QQ19SSVNDX1NTQU1PU1dBUCAgID0gT1BDX1JJ
U0NfQVRPTUlDIHwgKDB4MDkgPDwgMjcpLA0KPiA+ICAgfTsNCj4gPg0KPiA+ICAgI2RlZmluZSBN
QVNLX09QX1NZU1RFTShvcCkgICAoTUFTS19PUF9NQUpPUihvcCkgfCAob3AgJiAoMHg3DQo+IDw8
IDEyKSkpDQo+ID4gZGlmZiAtLWdpdCBhL3RhcmdldC9yaXNjdi90Y2cvY3B1X2hlbHBlci5jDQo+
ID4gYi90YXJnZXQvcmlzY3YvdGNnL2NwdV9oZWxwZXIuYyBpbmRleCA1OGU5OGU5NzVjLi45NGUz
ODUyNjFiIDEwMDY0NA0KPiA+IC0tLSBhL3RhcmdldC9yaXNjdi90Y2cvY3B1X2hlbHBlci5jDQo+
ID4gKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9jcHVfaGVscGVyLmMNCj4gPiBAQCAtMjA3OCw5ICsy
MDc4LDEyIEBAIHN0YXRpYyB0YXJnZXRfdWxvbmcNCj4gcmlzY3ZfdHJhbnNmb3JtZWRfaW5zbihD
UFVSSVNDVlN0YXRlICplbnYsDQo+ID4gICAgICAgICAgIC8qIFRyYW5zZm9ybSAzMmJpdCAob3Ig
d2lkZXIpIGluc3RydWN0aW9ucyAqLw0KPiA+ICAgICAgICAgICBzd2l0Y2ggKE1BU0tfT1BfTUFK
T1IoaW5zbikpIHsNCj4gPiAgICAgICAgICAgY2FzZSBPUENfUklTQ19BVE9NSUM6DQo+ID4gLSAg
ICAgICAgICAgIHhpbnNuID0gaW5zbjsNCj4gPiAtICAgICAgICAgICAgYWNjZXNzX3JzMSA9IEdF
VF9SUzEoaW5zbik7DQo+ID4gLSAgICAgICAgICAgIGFjY2Vzc19zaXplID0gMSA8PCBHRVRfRlVO
Q1QzKGluc24pOw0KPiA+ICsgICAgICAgICAgICAvKiBFeGNsdWRlIFNTQU1PU1dBUC5XIGFuZCBT
U0FNT1NXQVAuRCAqLw0KPiA+ICsgICAgICAgICAgICBpZiAoTUFTS19PUF9BVE9NSUNfTk9fQVFf
UkxfU1ooaW5zbikgIT0NCj4gT1BDX1JJU0NfU1NBTU9TV0FQKSB7DQo+ID4gKyAgICAgICAgICAg
ICAgICB4aW5zbiA9IGluc247DQo+ID4gKyAgICAgICAgICAgICAgICBhY2Nlc3NfcnMxID0gR0VU
X1JTMShpbnNuKTsNCj4gPiArICAgICAgICAgICAgICAgIGFjY2Vzc19zaXplID0gMSA8PCBHRVRf
RlVOQ1QzKGluc24pOw0KPiA+ICsgICAgICAgICAgICB9DQo+ID4gICAgICAgICAgICAgICBicmVh
azsNCj4gPiAgICAgICAgICAgY2FzZSBPUENfUklTQ19MT0FEOg0KPiA+ICAgICAgICAgICBjYXNl
IE9QQ19SSVNDX0ZQX0xPQUQ6DQoNCkNPTkZJREVOVElBTElUWSBOT1RJQ0U6DQoNClRoaXMgZS1t
YWlsIChhbmQgaXRzIGF0dGFjaG1lbnRzKSBtYXkgY29udGFpbiBjb25maWRlbnRpYWwgYW5kIGxl
Z2FsbHkgcHJpdmlsZWdlZCBpbmZvcm1hdGlvbiBvciBpbmZvcm1hdGlvbiBwcm90ZWN0ZWQgZnJv
bSBkaXNjbG9zdXJlLiBJZiB5b3UgYXJlIG5vdCB0aGUgaW50ZW5kZWQgcmVjaXBpZW50LCB5b3Ug
YXJlIGhlcmVieSBub3RpZmllZCB0aGF0IGFueSBkaXNjbG9zdXJlLCBjb3B5aW5nLCBkaXN0cmli
dXRpb24sIG9yIHVzZSBvZiB0aGUgaW5mb3JtYXRpb24gY29udGFpbmVkIGhlcmVpbiBpcyBzdHJp
Y3RseSBwcm9oaWJpdGVkLiBJbiB0aGlzIGNhc2UsIHBsZWFzZSBpbW1lZGlhdGVseSBub3RpZnkg
dGhlIHNlbmRlciBieSByZXR1cm4gZS1tYWlsLCBkZWxldGUgdGhlIG1lc3NhZ2UgKGFuZCBhbnkg
YWNjb21wYW55aW5nIGRvY3VtZW50cykgYW5kIGRlc3Ryb3kgYWxsIHByaW50ZWQgaGFyZCBjb3Bp
ZXMuIFRoYW5rIHlvdSBmb3IgeW91ciBjb29wZXJhdGlvbi4NCg0KQ29weXJpZ2h0IEFOREVTIFRF
Q0hOT0xPR1kgQ09SUE9SQVRJT04gLSBBbGwgUmlnaHRzIFJlc2VydmVkLg0K

