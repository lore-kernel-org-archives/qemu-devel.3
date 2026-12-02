Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D21C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=J3Aw3eJ/;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=qnl6bmo2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcYs-0004nX-VG; Wed, 02 Dec 2026 00:07:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcYr-0004mI-JW; Wed, 02 Dec 2026 00:07:21 -0500
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYcYp-0003Xi-7x; Wed, 02 Dec 2026 00:07:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796188047; x=1827724047;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=J+Plbh7eHHPIIhj4gYtfaEXHj/meio+tgMU/Ini/SGY=;
 b=J3Aw3eJ/bEZ+6fNSw4OV2onZ5CX7Qe0XtkEGTquykBzvAP57PJg6blE8
 e9ZU1c49e/eJzWOrRVWVjgUUlxK+QX+0zA7ZDal4KmexaZdVWz6z3KvpE
 B4dOOUWclW+iGJEdo8f0VsHLeZ0iybe/nYiVyovVMnlc9qu50BAyJWpya
 s5YInTHQfxuL7gkMli704QhRoTzT3DmO6RSOu4cnqhz8mLizLmFO4z0lm
 6pcs9EZqLpWeZTLsnXQVxJeDAx9J/HZseRLkcKiQ4LfMrNbkZ9N/T1SHH
 NcaaSnqAfMI4kQ2mib2C4vM9o2FC+qx/oYvoZh3a2uCIE6gqu/X8Pde0F Q==;
X-CSE-ConnectionGUID: K11kLcXCSriB5u4mnQtuiA==
X-CSE-MsgGUID: i7H3/P/1T8q+Uz6NEU69gA==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="162270677"
Received: from mail-eastusazon11012046.outbound.protection.outlook.com (HELO
 BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.46])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 13:07:24 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Umh8LgUb4vp7YPZj7lTdMnhMsXLsOFoaXiHP9fpOheeff/pIkm/4h9G2oEk4cWigbTnfZ3kj+90Q4Up1y9uFva2BU5vHa2yWXbZTuDsxAKzgWpZNvnXDBTRkkCEFAv7Co5CPbgXKjaeSmP+MOObOMgyQe0bo2KlUlfgqyT1iegnwJOTvPJ+PqLN3AYHgPsY2qg5YeA+jueUVHMnUB+F2jgZB6Jhxuoje/bPjo1lJ7D/PvLxAfEzK39FayYXGWyk4k+J9JFlrU1e8XgAyY2vQ2/XyqoBiuP78+YBcAFXBIgz5PSmuyQHFjuGT6t/EdSx9rpFqvrTbBJKfaXwtiACjjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J+Plbh7eHHPIIhj4gYtfaEXHj/meio+tgMU/Ini/SGY=;
 b=JulMn+Lbu5x9j/eJcL+Pz1zhOMaKANNGqlCWtfnw+GVVlMtdKTU9e2EgBz1c/tC3G1ETl+Pga+8VzohkzIiDTgtCCBGJu81FiQF2ufPgxntAA5B6O9ECfBb0HwR4IaV0WOlI9Da1wFLoyPv9RTf0cZ54xxLLcYdtjFL4Y6J0rhUdlBnvO2B7zXRwObiujTyCjtuWm35Kv1EYmRfsPvS1SFiE7XUEFJcG4igxjgg8Sffe0DJwD/dOY16abwpgWagYKHw3xexG6EZ+LEugb1R2w2WuQwbgq/GaNdhO2VFvdcJzlx7S0GtIvdrCcCLehK/mqjCJI/8V1ADjlBbz7jJUsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J+Plbh7eHHPIIhj4gYtfaEXHj/meio+tgMU/Ini/SGY=;
 b=qnl6bmo2iVQzK+ZN1b7zGnqfoS5s2ysIL1HBDoo76t7xkj2ozoclTpE96pzdv0ccIYpYOxfL+TeY2l+AFgk0ephrUNrIFngG3AbJHf2YtcjqWeU5A6fhDtdHArF4wN3Yh8X388zMiDuTcmSnWsvvZKW79vzMD6EM7LbKZjH5pJk=
Received: from SA6PR04MB9375.namprd04.prod.outlook.com (2603:10b6:806:442::7)
 by DS2PR04MB993703.namprd04.prod.outlook.com (2603:10b6:8:33a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:07:14 +0000
Received: from SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b]) by SA6PR04MB9375.namprd04.prod.outlook.com
 ([fe80::701f:f350:2a05:fd2b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:07:13 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "chao.liu@processmission.com" <chao.liu@processmission.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>, "zhiwei_liu@linux.alibaba.com"
 <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 00/15] target/riscv: gitlab fixes super pack
Thread-Topic: [PATCH 00/15] target/riscv: gitlab fixes super pack
Thread-Index: AQHdfN/Hny24w1R690WXbpxatFy1zrdJPDoA
Date: Wed, 2 Dec 2026 05:07:13 +0000
Message-ID: <ccc23540127b63ad7d35c9d53a9c10595244892a.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR04MB9375:EE_|DS2PR04MB993703:EE_
x-ms-office365-filtering-correlation-id: f3b0a5c6-d351-4bbc-2f37-08df503220d5
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|19092799006|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|38070700021|22082099003;
x-microsoft-antispam-message-info: 1l3JVaBGfvGsLveFZLSt1td9cV7ox5BEOfeFHtORf6QDjK28fx4bAlC8glzYUHiH9QDHFLzLJve87SPdNmLbgAX+N+ckUMpbMt9En+kNtHmhv+KGU8ow5f7fuqxU9o2G9gXnI0E35ArS2Gts7PpL1NFEIFQ1w1JySj1NfMs2EeuvuiFOFakVHx25avuSwqvbT5YtMZMUKPz2i3jvNJC8WRcKZ3K38SsXVbykRAXvpWkzuaMmiR+aDXuCa4sAQCOpIIOXDO/Sh2l6k/fmn1mQAb7/rWqgc8ep7kwHQVdB6gFevMe9qLJcKIrlcxc6t4/C6/we/mvQuXyygFIYJFkR/2Kkcna9yIYERoMamVPlY3O4UcujSFPOpTw/8clT39he8jSP7qSF1HNVMdf3PVTqvLJWh3vrBmYb6LVDZ8LAVvT1VJqYJ0/aERBou2fOb7fTEu+lnFqwspzWEjiCkhf90A8e02smICOFMVNbruV/BVYcPCrArAr82lhlSY9E93J3Ik/e4gRsRZRTs4j79b4cx7DGoh4SMkJRLBfRNBr4IoPs0h0HjH6jiImczLCxvojpQpTUskPkK9SYldjSmLvZ+KvLPjThGZCHQPDnK2KYMmIwltiTcxG+tWwij1Eq0CODcFptfDrGr9/+/vFmn+3h0mhbkgmfo/2LXwGYaNILyCJAZNo/nWiV3de9XyCQ5pcHVF/GePFypPdTC7/MPMwRa4IWhVLYoMPahz0rEBnGm2I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR04MB9375.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UEZramhuWmpaOVE3Z3N1SlhYNVV2UGc5MkRJOHlxMmxsZFArTkw5cXpYUlRM?=
 =?utf-8?B?WWUrSjc2TkZocHh0ZGJYckdjeGEyM2pWUDAxRzZLYWgxemNsSnh3cEVMVkZn?=
 =?utf-8?B?cDJHbE16K1NYNGxnalRmSXo2VGtsOHBUTjN0MXFSOFlGL0RFY09iRWVVOFhk?=
 =?utf-8?B?Y3BnNnlSOTVCQnp2M2RiZUV1eWg1cFhEK1IzeEtDRUlMdjcwTWMvQXQ5azV6?=
 =?utf-8?B?Q0tpQ2N0d0lxUTN5M3ZKTHNweEJXbCswS09WZ09JMmlLckdja3hCcXNlbFRW?=
 =?utf-8?B?OWlGVEsyWmwyVjAxRzhFOFl2bTc2a081Ni9QdnJsdzZhUkoyMlljOUtmNjFZ?=
 =?utf-8?B?L1gxK24vUzZRczlMWFRXSnZ2cVRjTkg2NUhFd3BuYkFBbUFIVDRKb29meW1V?=
 =?utf-8?B?eFEvOWpvcmpvWHY1ZmkycnZvUzlUVElIdFlPTytkQ2VWdzhiOU5JUlhWT2s4?=
 =?utf-8?B?RUhBVjcxL0hQaHNya2RCRzE3REI5SGhCMlErMWpEOGtkejJrdWlVWTd6QXZn?=
 =?utf-8?B?amJVb2VjZnBLMTJ4dm1OcFJGNDBlbkZVdnhNYzFmSXNPcUtYMXJiTFMvVjBG?=
 =?utf-8?B?OEJuaGgxTGxnZGhRTFFsOW43d0o1SlducmpKaTgwa1NOc00yNzdGd1psSU9N?=
 =?utf-8?B?dzRvcVhObXhxOFh4bThSZ2NpTmxaYjNIaVZhTWZVRjdmUXZaMUIrUjBKanBl?=
 =?utf-8?B?c0ZtWHhQcGw5MlhaRTVLQVBFYldYOXRlSER4T1M2TlhDb3hKSGZ1QkpNTWlW?=
 =?utf-8?B?TXBieFBJSU9JeDBuSHh3YWg0dzhmY1lTK21hSnFqWUVEUnZ3Rlkxa2d4bTdI?=
 =?utf-8?B?MmJuaksyM3hqVDBwT2VreE83UmhObUlyYTJkWFo1S0x4OWtLTmVMeEd1N2pz?=
 =?utf-8?B?ZFkrZ2FVY1Z4bXR4M2tEcENiUG5RU1dvd2twQzVlVGR1QkloRjNBbXorWk1x?=
 =?utf-8?B?MmdJeUFZNWF4YkJwd2RiK0dvajlOVE9NcVJEUnBScEhnd1E3QVlHWnZWYVor?=
 =?utf-8?B?SGpRcDFkNStSdE1IUTFzSTZ1RXNvYWFJOXpiVGl5L0JaVFVpa1d3amNFdmwr?=
 =?utf-8?B?RFdiTEpwRkpkZzVjNlBnclhMK013eUhPZnIxKzdKTHJxZkhqTzg1Y29STWxI?=
 =?utf-8?B?OHIvVUNGNUtCdW8zTWQ5RlVQQjFDQjR1b096Q1ppNjdSaCtOaW5IcjE1d2RH?=
 =?utf-8?B?a2lZTFhYWDBKM21McG00TlNXTG1RYUpWN3JyWFluSGtKSCt1YlJUdVBNSnor?=
 =?utf-8?B?TTl5aEY4VXNBblUyOVFlNk5tMDAyYTlEUWpENmlZS0Nad25Ubnk5dzNHMkdm?=
 =?utf-8?B?WFJNRmpNUGxBUDFNUzNlcE5TZWM5Q3ExZ0N6T1V4Z3F4NGFLYm8zSEh5RHg2?=
 =?utf-8?B?bzY3OVVGMzRQU09aY29lWnRncHlDenpCVTVZdWYyOS9FeUtwOU11eFFEc1ZD?=
 =?utf-8?B?NEp2RmdUR0QwWlFNdkFJbmlqb0hvMmRybVdLM0VkWEVpMEZYcDIwQ054cXVy?=
 =?utf-8?B?VzVPbEpIUGR0MUxtUFZRamx1ekwxNnJoMVNlQWsycTY4NVJZOUYwQm16dDdo?=
 =?utf-8?B?aVIwN3JhK2xKZmwvcHJnTXBKY3FjM0tkMGN2MXE3eDJJdC90Z2xJc1VxNG9l?=
 =?utf-8?B?b21WOWdVNVBHbHFNODFYNWs4dUVySU93SlZHaWtHczJ3NjByRE1EVXVsRDlt?=
 =?utf-8?B?ejBtLzdwMkNTcEdnWHdRTXdydWFISzN0U3pDN2RjZ1VQb3BvalQ2TTlUWWNK?=
 =?utf-8?B?eG5nblZsazlVZFJYaWhFZ1B2bkhvRkMyN09ZS29XVUJ3SGdYT2lhYlliQ2hI?=
 =?utf-8?B?UnBxRnJNcmlPYWovNGg4UjBFVS9iaXBWVEIyWWN2STFOVDdxS3RTRG9NTkth?=
 =?utf-8?B?cHZ4dmk0K3RWZnJ5Q3BBc1FYZUtJUUZPZjY3dlpRczl3YkIwMytzMTM2MStm?=
 =?utf-8?B?bGlKbk1OcDRwaTZPK1A4ZFk1Zko1VU81WFNDQUFFOXd4MG1YNXcvV0oybWZQ?=
 =?utf-8?B?VFRuYWJyT1c1TXhaaUpRUElWNzNuSFFpWldLMit4SVp6eUh5c1pzdWVsT2F5?=
 =?utf-8?B?WUs4Z0ZZN1lOMGExUTVHVERiRW5pcGdBU1I0MXBuak42bVczMmtVMGNHRFhJ?=
 =?utf-8?B?N1lBSTJIeXJMK1MxZ2dlbC9CZmtLM2V4N0tQNU1Sa2JJWWgrM3Y2OE1pV3RE?=
 =?utf-8?B?dS9GUG10enFsbzNnVTVCMWNTWjltUytuajZVMUVrWFRSNmowVlRYYndibGsz?=
 =?utf-8?B?WFMxd3JDUVlpenRlSUZDQldkc09Hc2s1bHVsR3U4Wk9NTUczNGVjc3FpbXVX?=
 =?utf-8?B?K1p3djV5cXNPdzVJNU5sZEk3SlE5cVdDZGdRSmc0bzdXYkVETXFLWEw3R3d1?=
 =?utf-8?Q?3ff1o3odwGEqP6/E=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7C8B7300237E1843BD34B691624B3823@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MyP1vUIE3Jylu+1On5BwAAyzX2JBYqISKqtMHcDYPx8mdOk4cjmr1cMhnRcVWSdxhteQMlALXi6WpRBTpyQmDezZbJR+mp/pVp/8XkhyIqbD+8VgVMmKUJWzVvS56Oz7NE3l8dh/s8WfwwE+KIRqnuoCOr0Hf02naEv8o4UUTdNdQiN6XsA0vxYGawbEOYcfXG7WRLe5wEH3DdGeNLeA+QOqqjcePpLfAn4Xsg2/IqvY7c0Ts6pUnOIQNiUt0LP6zm6XE0NxdqIV0FCZorkzVhXMyxXfAkTK4ITdWldmS5g03SRjxxvILRPgfOpghKtL6QwCbKbC/ZAP5+FWrEdUpQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: u3Xcu2OoiR1iaFW4t7fq53JmPO1zcHdHsl8GczjeNcPUQ6KwNEgnztlwzJcMy7hFLemixg3FJ6HZoLgZgjHJH05GL3gHlhlziyoe1qCMJck/1fS3Nt6XU0GIgbJpkBoFkUImTCDjqyCuMA7pMLnZftO1M31/9knfVy/PXTGOsBqp6JuEpHwRmDYD3FikhDuLgYGEbPWblh5YS6S4kPnc2io+igzb3p3ZTyBRGcUBYU3UboN6c2rj2UoLxjexxXgmGH+qPju0CPMIYf0n5z8YQg4ghGsC9/E1wqxwWm1om3MmsQRZf6Ci9vyH2MS0yNHd81uDJUtHSoaX399gzXL4OIgzveY+AVLqGU/jwE0jaIKTu+LkxuO8Wx8uL9uGqo1AKR9+8dda+ea7luO0oqs9MpCgXAZTtuK9ERnoanj6lJCV1jEQvIykrc9Ml/E/jejCssPF+elnxa0LW6lHHw+aHnQsmhCFZqBLre41ORNpmHaJx48Kzg7axBMY/8jusQIxHzULoR8duUGYNg949run2vqUEBIUKfwViFMttIG6uD9EYITvtmwzHwMwopigw04Zgj1I5Snp4vTIhtfY4S4A/XQSJYHtmZsAXMgFBuA4xWBz9LwWa1gptvxlwvXWgrjq
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9375.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3b0a5c6-d351-4bbc-2f37-08df503220d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:07:13.8697 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +ithy63LGD4xFUk2MAH+7m4YAu5J//9H1bPXf1ACh4RWXopVk70Q3kuVitU6/druPxqaPG7aRdEds2W5snbG6ecJ7BFIBysrmRHM+LNuCE8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR04MB993703
Received-SPF: pass client-ip=216.71.153.141;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa3.hgst.iphmx.com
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjE5IC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gR3JlZXRpbmdzLA0KPiANCj4gVGhpcyBpcyBhIGNvbGxlY3Rpb24gb2YgZ2l0
bGFiIGZpeGVzIEkndmUgc2VudCBpbiB0aGUgbGFzdCAyIHdlZWtzIG9yDQo+IHNvLsKgIFRoZXkn
cmUgc2NhdHRlcmVkIGFyb3VuZCB0aGUgbWFpbGluZyBhbmQsIHRvIG15IHN1cnByaXNlLCB0aGV5
DQo+IGNhbid0IGJlIGFwcGxpZWQgaW5kZXBlbmRlbnRseSBvbiB0b3Agb2YgYWxpc3RhaXIvcmlz
Y3YtdG8tYXBwbHkubmV4dA0KPiB3aXRob3V0IGdlbmVyYXRpbmcgY29uZmxpY3RzIHdpdGggb25l
IGFub3RoZXIsIHdoaWNoIGlzIHF1aXRlDQo+IHVucGxlYXNhbnQNCj4gdG8gZGVhbCB3aXRoLg0K
PiANCj4gSSBkZWNpZGVkIHRoZW4gdG8gY3JlYXRlIGEgc3VwZXIgcGFjayBhbmQgc2VuZCB0aGVt
IHRvZ2V0aGVyLA0KPiBob3BlZnVsbHkNCj4gY3JlYXRpbmcgYSBiZXR0ZXIgdXBzdHJlYW1pbmcg
ZXhwZXJpZW5jZSBmb3IgYWxsIG9mIHVzLg0KPiANCj4gVGhlIGZvbGxvd2luZyBHaXRsYWIgaXNz
dWVzIGFyZSBmaXhlZCBieSB0aGlzIHNlcmllczoNCj4gDQo+IGh0dHBzOi8vZ2l0bGFiLmNvbS9x
ZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDgyMQ0KPiBodHRwczovL2dpdGxhYi5jb20v
cWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzM1MjYNCj4gaHR0cHM6Ly9naXRsYWIuY29t
L3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy8zMTMzDQo+IGh0dHBzOi8vZ2l0bGFiLmNv
bS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDU5Mg0KPiBodHRwczovL2dpdGxhYi5j
b20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQ1OTENCj4gaHR0cHM6Ly9naXRsYWIu
Y29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy80NTkzDQo+IGh0dHBzOi8vZ2l0bGFi
LmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDU5Ng0KPiBodHRwczovL2dpdGxh
Yi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQyMTYNCj4gaHR0cHM6Ly9naXRs
YWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy80ODI2DQo+IGh0dHBzOi8vZ2l0
bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDgxMQ0KPiBodHRwczovL2dp
dGxhYi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQ0ODgNCj4gaHR0cHM6Ly9n
aXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vd29ya19pdGVtcy80ODI3DQo+IGh0dHBzOi8v
Z2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDgxOA0KPiBodHRwczov
L2dpdGxhYi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS93b3JrX2l0ZW1zLzQ2ODANCj4gDQo+IEFj
a3MgZ2l2ZW4gZm9yIGVhY2ggaW5kaXZpZHVhbCBmaXggd2VyZSBjYXJyaWVkIG92ZXIuwqAgT25s
eSB0aGUNCj4gbGF0ZXN0DQo+IHZlcnNpb24gb2YgZWFjaCBwYXRjaGVzIHdhcyBpbmNsdWRlZC4N
Cj4gDQo+IFBhdGNoZXMgYmFzZWQgb24gYWxpc3RhaXIvcmlzY3YtdG8tYXBwbHkubmV4dC4NCj4g
DQo+IERhbmllbCBIZW5yaXF1ZSBCYXJib3phICgxNSk6DQo+IMKgIHRhcmdldC9yaXNjdjogZG8g
bm90IHdyaXRlIFNYTCA8IFVYTA0KPiDCoCB0YXJnZXQvcmlzY3Y6IGF2b2lkIGFtb2Nhcy4qIHgw
IGNsb2JiZXJpbmcNCj4gwqAgdGFyZ2V0L3Jpc2N2L3RjZy9jc3I6IGZpbHRlciBiaXRzIHdoZW4g
ci93IEhWSVAoSCkNCj4gwqAgdGFyZ2V0L3Jpc2N2OiBmaXggaGVkZWxlZyB3cml0YWJsZSBtYXNr
DQo+IMKgIHRhcmdldC9yaXNjdjogY2xlYXIgaGdhdHAgYml0cyBmcm9tIHdyaXRlIG1hc2sNCj4g
wqAgdGFyZ2V0L3Jpc2N2OiBhbGxvdyBodmlwLlZTVElQIHdyaXRlcyB3aGVuIChtfGgpZW52Y2Zn
LlNUQ0UgaXMgc2V0DQo+IMKgIHRhcmdldC9yaXNjdjogYWxsb3cgemljYm8gaW5zbnMgdG8gcnVu
IHdpdGhvdXQgUlZTDQo+IMKgIHRhcmdldC9yaXNjdjogZmlsdGVyIG91dCByZXNlcnZlZCAobXxo
KWVudmNmZy5DQklFIHZhbHVlDQo+IMKgIHRhcmdldC9yaXNjdjogc2FuaXRpemUgbW5zdGF0dXMu
TU5QUCBmaWVsZA0KPiDCoCB0YXJnZXQvcmlzY3Y6IGRvIG5vdCB3cml0ZSBSVkcgaW4gbWlzYSBD
U1INCj4gwqAgdGFyZ2V0L3Jpc2N2OiBkbyBub3QgY2xlYXIgbXN0YXR1c2ggYWZ0ZXIgbXN0YXR1
cyB3cml0ZQ0KPiDCoCB0YXJnZXQvcmlzY3Y6IGNsZWFyIG1zdGF0dXMuTUlFIGlmIG1zdGF0dXNo
Lk1EVCBpcyBzZXQNCj4gwqAgdGFyZ2V0L3Jpc2N2L3RjZy9wbXAuYzogcmVtb3ZlIG5vLW9wIGlu
IG1zZWNjZmdfY3NyX3dyaXRlKCkNCj4gwqAgdGFyZ2V0L3Jpc2N2L3RjZzogcmVmYWN0b3IgbXNl
Y2NmZ19jc3Jfd3JpdGUoKQ0KPiDCoCB0YXJnZXQvcmlzY3YvdGNnL2Nzci5jOiBhZGQgbXNlY2Nm
Z2ggQ1NSDQoNClRoYW5rcyENCg0KQXBwbGllZCB0byByaXNjdi10by1hcHBseS5uZXh0DQoNCkFs
aXN0YWlyDQoNCj4gDQo+IMKgdGFyZ2V0L3Jpc2N2L2NwdV9iaXRzLmjCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqDCoCA5ICsNCj4gwqB0YXJnZXQvcmlzY3Yv
dGNnL2Nzci5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8
IDE4Nw0KPiArKysrKysrKysrKysrKysrLS0NCj4gwqAuLi4vcmlzY3YvdGNnL2luc25fdHJhbnMv
dHJhbnNfcnZ6YWNhcy5jLmluY8KgIHzCoCAxNSArLQ0KPiDCoHRhcmdldC9yaXNjdi90Y2cvb3Bf
aGVscGVyLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoMKgIDUgKy0NCj4g
wqB0YXJnZXQvcmlzY3YvdGNnL3BtcC5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCB8wqAgNjIgKysrLS0tDQo+IMKgdGFyZ2V0L3Jpc2N2L3RjZy90cmFuc2xh
dGUuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgNSArLQ0KPiDCoHRl
c3RzL3RjZy9yaXNjdjMyL3N5c3RlbS9tZXNvbi5idWlsZMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAg
MzAgKysrDQo+IMKgdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc2VjY2ZnLWJpdHMtMS5TwqDCoMKg
wqDCoMKgIHzCoCA2OSArKysrKysrDQo+IMKgdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc2VjY2Zn
LWJpdHMtMi5TwqDCoMKgwqDCoMKgIHzCoCA1NiArKysrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Yz
Mi90ZXN0LW1zZWNjZmctYml0cy0zLlPCoMKgwqDCoMKgwqAgfMKgIDU2ICsrKysrKw0KPiDCoHRl
c3RzL3RjZy9yaXNjdjMyL3Rlc3QtbXNlY2NmZy1iaXRzLTQuU8KgwqDCoMKgwqDCoCB8wqAgNTUg
KysrKysrDQo+IMKgdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc3RhdHVzaC1jbGVhci5TwqDCoMKg
wqDCoMKgIHzCoCA1NyArKysrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zdGF0dXNo
LW1kdC1taWUuU8KgwqDCoMKgIHzCoCA1NSArKysrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC9z
eXN0ZW0vbWVzb24uYnVpbGTCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDYyICsrKysrKw0KPiDCoHRl
c3RzL3RjZy9yaXNjdjY0L3Rlc3QtYW1vY2FzLXgwLlPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzC
oCA0OSArKysrKw0KPiDCoHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGVkZWxlZy13cml0ZS5TwqDC
oMKgwqDCoMKgwqAgfMKgIDU3ICsrKysrKw0KPiDCoHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtaGdh
dHAtcncuU8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNjEgKysrKysrDQo+IMKgdGVzdHMv
dGNnL3Jpc2N2NjQvdGVzdC1odmlwLXJlYWQuU8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDQx
ICsrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWh2aXAtdnN0aXAuU8KgwqDCoMKgwqDC
oMKgwqDCoMKgIHzCoCA2NSArKysrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LW1lbnZj
ZmctY2JpZS5TwqDCoMKgwqDCoMKgwqDCoCB8wqAgODIgKysrKysrKysNCj4gwqB0ZXN0cy90Y2cv
cmlzY3Y2NC90ZXN0LW1pc2EtRy5TwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNTEg
KysrKysNCj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LW1zZWNjZmctcG1tLWNsZWFyLlPCoMKg
wqAgfMKgIDYzICsrKysrKw0KPiDCoHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtbXNlY2NmZy1wbW0t
cmVzZXJ2ZWQuUyB8wqAgNjMgKysrKysrDQo+IMKgdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1tc3Rh
dHVzLW1uc3RhdHVzLW1wcC5TIHzCoCA3NSArKysrKysrDQo+IMKgdGVzdHMvdGNnL3Jpc2N2NjQv
dGVzdC11eGwtc3hsLlPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNTkgKysrKysrDQo+
IMKgdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC16aWNiby11bW9kZS5TwqDCoMKgwqDCoMKgwqDCoMKg
IHzCoCA5OCArKysrKysrKysNCj4gwqAyNiBmaWxlcyBjaGFuZ2VkLCAxNDM3IGluc2VydGlvbnMo
KyksIDUwIGRlbGV0aW9ucygtKQ0KPiDCoGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy90Y2cvcmlz
Y3YzMi90ZXN0LW1zZWNjZmctYml0cy0xLlMNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMv
dGNnL3Jpc2N2MzIvdGVzdC1tc2VjY2ZnLWJpdHMtMi5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0
IHRlc3RzL3RjZy9yaXNjdjMyL3Rlc3QtbXNlY2NmZy1iaXRzLTMuUw0KPiDCoGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy90Y2cvcmlzY3YzMi90ZXN0LW1zZWNjZmctYml0cy00LlMNCj4gwqBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2MzIvdGVzdC1tc3RhdHVzaC1jbGVhci5TDQo+
IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjMyL3Rlc3QtbXN0YXR1c2gtbWR0
LW1pZS5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtYW1v
Y2FzLXgwLlMNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1o
ZWRlbGVnLXdyaXRlLlMNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2NjQv
dGVzdC1oZ2F0cC1ydy5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0
L3Rlc3QtaHZpcC1yZWFkLlMNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2
NjQvdGVzdC1odmlwLXZzdGlwLlMNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jp
c2N2NjQvdGVzdC1tZW52Y2ZnLWNiaWUuUw0KPiDCoGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy90
Y2cvcmlzY3Y2NC90ZXN0LW1pc2EtRy5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3Rj
Zy9yaXNjdjY0L3Rlc3QtbXNlY2NmZy1wbW0tY2xlYXIuUw0KPiDCoGNyZWF0ZSBtb2RlIDEwMDY0
NCB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LW1zZWNjZmctcG1tLXJlc2VydmVkLlMNCj4gwqBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1tc3RhdHVzLW1uc3RhdHVzLW1w
cC5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtdXhsLXN4
bC5TDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtemljYm8t
dW1vZGUuUw0K

