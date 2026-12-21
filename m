Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DEE606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=dIQkO6cV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfY4X-0000oN-GC; Mon, 21 Dec 2026 02:44:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kchiu@axiado.com>)
 id 1xfY4W-0000o6-HH; Mon, 21 Dec 2026 02:44:40 -0500
Received: from mail-westus3azon11020140.outbound.protection.outlook.com
 ([52.101.201.140] helo=PH7PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kchiu@axiado.com>)
 id 1xfY4T-0001nt-Js; Mon, 21 Dec 2026 02:44:40 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OfY/b4j5ZZFtnrCTJrzbGb46pFAN8cZiB6dRmoqAYjrt3+8LI4wC/iKaLx3v2jJ5H/3RS9tO1/IDdJRaV4P5UEImuTAH9qsbWuqyS8pKx7AcLRrrNB1yyH8JnP5CCB2Efi3ADMPllXifltU5HrYgKpGdYUNM6N5x1yQUWT4S5D2mSEw6HeNnmBoY99CkCaiZIWuFsw44xseLQ65J8kGWnloYg8DpsfRBBrSFT4cZ+J8gq5RLoyV7uObL2fHo5xUDX0EeYyXj2Q/Pdz44e8g+46yndyALVWhCznvmNkC5JXQ46Nz8q6jgyGplXLPPzG3r4wdgRHHWIvimaj+3YhValw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yRldOO8JToR6qi2xAq4gSDixGVEYB3ObvbBZppXN9Og=;
 b=Hc7PhHcGW/kphGqdU7WMOT1C9Urw1fwWZd+d0JFn4E1Wm/nn2xglpkSqcwT4cuKKJVEsKWg8lCVhwp8Gl5yJunU7QbgigVvJGaIdrYxojWj+WDPLpW3ukTGZAebyOyf5RiYqTbW5c+5FwmmJHWWM17aK2UiG2Y+C/I4MG/xVojQKlfQ3C4iFYuT0oV3r7A+XrXipfZt3BcG/FA4MlvzBtxUdcBEV0gMRCsTsVMgShogRt6MQHFC/TwtHD4TWaahNTTZkAeeo9cQEGu/n8UB/6NFurVdWRFuNzFaB7x5XF13DZ3OsihSJ5zvSwhfw1rDeIYsYJc7/H9PgZtKYwiJM+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yRldOO8JToR6qi2xAq4gSDixGVEYB3ObvbBZppXN9Og=;
 b=dIQkO6cVxxJkLH0QLXjyA7Q4Zo53Kt259Oc8147S8pE3Z+19kueZ8eBiFTOJHbKBDlKdpCTRzZGtlXdjDGKuT+pxLlPEKrI3GJJ892h0Vk83nvHX0wgBe5huqPR/PdiqyMNzQEOp881l5KRAYcgsN7MzZgq29pxMT4CEBYWKqDiG4tOQdf7DIQG6eTuFv3GeNLe3cWkh2nruiYxH3r5G7XHTjYS5a8tlaedtNnXpbFzvD+w2jjGqISl644O8tW+OEAlk0I1TNaTMVhZwiFHtmwyJeo08gKCWQWdRg4WjtvkP2qgZ+DS5SMPxEbXSU81BFN4AJeomvYFJy6xl5/CQdA==
Received: from SJ0PR18MB4479.namprd18.prod.outlook.com (2603:10b6:a03:37f::19)
 by PH7PR18MB5749.namprd18.prod.outlook.com (2603:10b6:510:304::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:39:31 +0000
Received: from SJ0PR18MB4479.namprd18.prod.outlook.com
 ([fe80::eaf4:3aec:73e:d5ba]) by SJ0PR18MB4479.namprd18.prod.outlook.com
 ([fe80::eaf4:3aec:73e:d5ba%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:39:31 +0000
From: Kuan-Jui Chiu <kchiu@axiado.com>
To: "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "mark.caveayland@nutanix.com" <mark.caveayland@nutanix.com>,
 =?gb2312?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkqKY=?= <philmd@oss.qualcomm.com>,
 "163wangjack@gmail.com" <163wangjack@gmail.com>
CC: Kuan-Jui Chiu <kchiu@axiado.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>, Prasad
 Bolisetty <pbolisetty@axiado.com>, Ritzen Yang <ryang@axiado.com>
Subject: =?gb2312?B?u9i4sjogW1BBVENIIHY4IDAwLzEzXSBBZGQgQXhpYWRvIFNvQyBBWDMwMDUg?=
 =?gb2312?Q?and_EVB?=
Thread-Topic: [PATCH v8 00/13] Add Axiado SoC AX3005 and EVB
Thread-Index: AQHdd/WPJxgLllfegkuF7zOtt4CihbdnSZ9S
Date: Mon, 21 Dec 2026 07:39:31 +0000
Message-ID: <SJ0PR18MB44792CDFD84B514D8D636DB8D3592@SJ0PR18MB4479.namprd18.prod.outlook.com>
References: <20261119071355.3520249-1-kchiu@axiado.com>
In-Reply-To: <20261119071355.3520249-1-kchiu@axiado.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR18MB4479:EE_|PH7PR18MB5749:EE_
x-ms-office365-filtering-correlation-id: edcbf09a-c307-4a63-9307-08df5f358d15
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|8096899003|13003099007|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: a1zttTUP5EDNeRJe5/pfhK/PWZTcpOkTDKKQYJR87yCerPyRQ7t9J7LHwcQuG3rcMCpxeTRjIW7QpsXugyZh67rC3HyHYcktU0ZSV0R53OOQV4FZlQMi2KjSCXl6gJCThQJ/yHB68xCLi+beEp8Oj7XKSfjzXN/xVL1TSXg7INhI5IJTlr40nSGKX0FxIBMbkJrBoxmkeZtP2c55CvU5kcIaGx7RJqKzQv1r3kZXR2/Oyr+YYFR5Th32ElzW1r2z12BBtQE65rlO+vCoHBzCZj+YVXfw1s1ULBqAzRIMS4cQ8rWuvWxsK+BoynNRBxgN4EMGwERgS7OyuA9r+nK93aC0mSc5duEZA/onOcyd5puzPjlOWISXrLrwIxEmJhRUYjjWo0ecBkXvW90EskR8auOVTthWE7i7IHBIRdT/KdxQK4gny6P9hLjXuYurD0u1Q9cLuobHgjkxBR1BMwoaZxbTh/fog0RfioLHbXhHacJFn38e/L0oMpHERygPOwOfHx5e+OUwnsXdqAh9kvwIB+79lCFT2AApWAWXUIRPU4FbEhE/nhhc0wF0vzh+Gm67N8g3pJ38YogM1AV0X9uf0kIdqP+cOn/Ei4edJcXsHDz6avJtOLCz0p/HkhYLhKmSZ1DTgjlnoz0nKvHI6ZGop9pKDuxPYkipqEN2ZWy+4KslzR56XDvV4NDlnru+ZVJb
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:SJ0PR18MB4479.namprd18.prod.outlook.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(8096899003)(13003099007)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?UXA0Z0twVFpoMHVsUUdaMXBwaXI4RnBiVWxwMGFFdEplOXR5S0lTQ2lrN2Fv?=
 =?gb2312?B?V281bzM1enNNOTRSL0wvYnhCM3pTQ1dlVXRuL3dwZDY1OGVlZ1Q1UDQzcmZ2?=
 =?gb2312?B?UEVKQjRyeExJVGg3QlhrRWtFOVhwMnVhZExDT3VOOWRKUldwY2Z2TnhGekln?=
 =?gb2312?B?VzVlZ1MvNHFMRnZ2SkVMTmhKcmVOaGExNUhUNGJCdVRodUhnMzN4anRCRksy?=
 =?gb2312?B?L21qOUozU3M5TVllK3VlMzF0SlExNFhEYVFTeHRsRUpPTW9ydWpUckkrVDlx?=
 =?gb2312?B?YjJZZHc3RTg3RXZYcHkwcFM1a2lQUEo2QkFVeFNFVE95aHJLTGZqeTlhZUd2?=
 =?gb2312?B?V3JZcGxZU2lvdmJYWUZQbFd2YXFJYTBKZ2MzMGNhNjFkd1llSkFCOXh0Um1N?=
 =?gb2312?B?T2dCVllRSEdDeWlscjhtQzZDRnNKUzEwM2JoOXBsRm0yR09ibFZUeG1Dang5?=
 =?gb2312?B?dkhyNHl6SlNRaEhmeUlOUFR4QVB1djlOdjZmVmw1SEZGRWFnRmI3SjY3UDBD?=
 =?gb2312?B?TmI1bzd0SmF0K3A4eXZSWDNDUjFoazNHRi9selI4WEtiYTgyVjUxMFh4aWdh?=
 =?gb2312?B?MTEvVGlEOEFCc2xMaTA5Y05GN09iUEQxaEtnZGplSnJSWFhIdXUvaGZKMzlh?=
 =?gb2312?B?cGRENVJIbFhUTkhETjBRcWRPb0FLSnVLbHY1Zklpa3E1YVNLUWFhcWJzdllX?=
 =?gb2312?B?Q3Q4My9CVHdjVnFBZVNpeXBjd04wd2pUcXY4Zlg5Tjd4NDVBRWczNXhaOVBF?=
 =?gb2312?B?cHJlQSttVStTWmgyN1ZDRmRFS1FONFphU0VBQ3lyL3N4Ynp0QTc1YWJnMUtF?=
 =?gb2312?B?Vzl1MmdIcmJEQW9WWGRaYll1NG1DdWdqZkIvdzRwRTNlUXovc245YlRHcHhj?=
 =?gb2312?B?L3JRMytLU1pGRnlaS3ZNSURNNDRxeHBEeTJRVzJMY0RRZ3FxcjFnOHBscm9M?=
 =?gb2312?B?TzFFZWxQZ1hldkZKaytpUEh4WmZjV3FIb1N2ZXRyc3B0blBVNXdYUVZmMy8x?=
 =?gb2312?B?eHp6WHFOeForRy9Ca3NwTGl0MWovSjhNRmhmcUd1Rmk0Q1dOTTN1aHg4aVg0?=
 =?gb2312?B?M3dIZ3JvR0ZBQUdMSFR5QWRrZmd5UG9iL3NwVjhMU1hoR0xmb1pMZXhpSzA0?=
 =?gb2312?B?YjlqbmJ3blF5STRNRUNzcFNSVXpQcDhvMXRjUFhsU0luM1FtRWlIU3FRZXNV?=
 =?gb2312?B?QWVubktnSUJzcmkveWU2RDFQRk85dmJEM203dU1wanRUYnh5MkNYdmgxTlpJ?=
 =?gb2312?B?OUpJQkorM0ltWERQY1dzMFEycGxxdlA0dFdpejMybnFYaFBieVVIejgrdC9k?=
 =?gb2312?B?TUMwSWNaRkdpeVlyUVorWXZQTUUzYVBqc1dkY0VEWnI4dGdHUzFjenY1cW45?=
 =?gb2312?B?VHlVV2VIY3FpZ21hOGttMWNQczJhVUo5WXA5U2VoR0ptZjFEalZwazJub0NJ?=
 =?gb2312?B?NU94OVJOV0JMNDVMZ2hJWmxwVzE2WWh0aW1qVnBqamd3R0dZTFJadERWbitw?=
 =?gb2312?B?ZTlQZjA0bmQxcHdpai9TekhCdXR2OHJkR2RoVis1WXZXY2txV3gvdUVZRFVT?=
 =?gb2312?B?WUZqbURqeDRTSUt4OWVsZXIxSm5UUThIZk5TYXlUQ09jSlU0ejI0ZnM5d1hu?=
 =?gb2312?B?UFgvTlgrL205b1pWNGgyRjNCRElNRFAxWGIvUE5BSXdISEU3d2N3SThUOGxs?=
 =?gb2312?B?akh5MnBrZVZUU2NObFZhYnoySnpJSGcwQmNWTVg4dHZlOVNRVGg3N1ZEbkJ1?=
 =?gb2312?B?ZVZ0d0daL0JCd2VPSUhDcFRyV0dXZUpMU3RtWCsrYjhSbUF4K3ZtME1aWEs5?=
 =?gb2312?B?VHo1bmtySWJpdHhMNFcxeE0wOW1JRTcwOVYrVFJ3Z2pNTU5rd1Z4Qjh6eW44?=
 =?gb2312?B?cUlCVVhtaTg1QkZSeGh0c0M5UE83blc2ZEFOaG9SNTRPSU4yVmdIeUdFYkQx?=
 =?gb2312?B?aTRzUkh5aFVDVHJtZEJScmY5WDhYMDR3cERWd2NMdm1lLzZNN3NPamtmUEt5?=
 =?gb2312?B?eDhaRXN6ZHgrTDZpYngyMCt3cmxBSDZqak1YdjZ0N1N2N3Y3aTJ5ODdlckdi?=
 =?gb2312?B?czYvNlF3RndheXpYeXV3dTVQTC92VFp6b0RFS21pYitpOTJOTHBSODI0VDJK?=
 =?gb2312?B?TE1QQVlrTG1NNHdET1ExT1U1d0M1TDQ4SWlHZ29wSTUxTHhMYUFZbXU1Z0hU?=
 =?gb2312?B?NXJrYzBEQTFoSElsb3RMUnZGVllTek9hSlpnUXF4UEhsTGgvOFBkZ0t1Wk5G?=
 =?gb2312?B?NThuaHc5V3ZzRkJ2Ums5RUlBbDRwbTJuUE1zV3ovSEVvYU1jUEFUallveTB3?=
 =?gb2312?Q?HwUavPTmUGdzmKD4v2?=
Content-Type: multipart/alternative;
 boundary="_000_SJ0PR18MB44792CDFD84B514D8D636DB8D3592SJ0PR18MB4479namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR18MB4479.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edcbf09a-c307-4a63-9307-08df5f358d15
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 07:39:31.4721 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5/d/s3EPw3S73PD8ABABpJsjm+YTPeksIPDI3BcKenldvLKzju0qvDvuzDKZBs/gWeRXu3llHxImmUT2d3Lgrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR18MB5749
Received-SPF: pass client-ip=52.101.201.140; envelope-from=kchiu@axiado.com;
 helo=PH7PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: 35
X-Spam_score: 3.5
X-Spam_bar: +++
X-Spam_report: (3.5 / 5.0 requ) BAYES_00=-1.9, CHARSET_FARAWAY_HEADER=3.2,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, MIME_CHARSET_FARAWAY=2.45, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_SJ0PR18MB44792CDFD84B514D8D636DB8D3592SJ0PR18MB4479namp_
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64

SGkgUmV2aWV3ZXJzDQoNCllvdSBwcm9iYWJseSBhcmUgdG9vIGJ1c3kgdG8gcmV2aWV3IHRoaXMg
cGF0Y2ggc2V0DQoNClNpbmNlIHRoaXMgcGF0Y2ggc2V0IGlzIHRvbyBsYXJnZSBjb21wYXJlZCB0
byB0aGUgdjEgcGF0Y2ggc2V0DQpJIHdvdWxkIGxpa2UgdG8gc3BsaXQgdGhpcyBwYXRjaCBzZXQg
aW50byBpbmRpdmlkdWFsIHBhdGNoIHNldCB0byBlYXN5IHRoZSByZXZpZXcgcHJvY2VzcyB3aGlj
aCB3b3VsZCBiZQ0KDQogIDEuDQpDYWRlbmNlIFVBUlQgZml4IGZvciBNTUlPIGFuZCBCWFJTIHJl
Z2lzdGVyIHN1cHBvcnQNCiAgMi4NCkF4MzAwMCBTb0MgZml4DQogIDMuDQpBZGQgQXgzMDA1IFNv
Qy9FVkIsIGRvY3VtZW50IGFuZCBmdW5jdGlvbmFsIHRlc3QgZm9yIEF4aWFkbyBTb0MvRVZCDQoN
CklzIGl0IG9rYXk/DQoNCkIuUi4NCkhvd2FyZA0KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18NCrzEvP7V3zogS3Vhbi1KdWkgQ2hpdSA8a2NoaXVAYXhpYWRvLmNvbT4NCrzEvP7I1cba
OiAyMDI2xOoxMdTCMTnI1SDPws7nIDAzOjEzDQq4sbG+OiBLdWFuLUp1aSBDaGl1IDxrY2hpdUBh
eGlhZG8uY29tPjsgbWFyay5jYXZlYXlsYW5kQG51dGFuaXguY29tIDxtYXJrLmNhdmVheWxhbmRA
bnV0YW5peC5jb20+OyBwaGlsbWRAb3NzLnF1YWxjb21tLmNvbSA8cGhpbG1kQG9zcy5xdWFsY29t
bS5jb20+OyAxNjN3YW5namFja0BnbWFpbC5jb20gPDE2M3dhbmdqYWNrQGdtYWlsLmNvbT47IHBl
dGVyLm1heWRlbGxAbGluYXJvLm9yZyA8cGV0ZXIubWF5ZGVsbEBsaW5hcm8ub3JnPjsgcWVtdS1k
ZXZlbEBub25nbnUub3JnIDxxZW11LWRldmVsQG5vbmdudS5vcmc+OyBxZW11LWFybUBub25nbnUu
b3JnIDxxZW11LWFybUBub25nbnUub3JnPg0K1vfWvDogW1BBVENIIHY4IDAwLzEzXSBBZGQgQXhp
YWRvIFNvQyBBWDMwMDUgYW5kIEVWQg0KDQpUaGlzIHBhdGNoc2V0IGludHJvZHVjZXMgQXhpYWRv
IFNvQyBBWDMwMDUgYW5kIGV2YWx1YXRpb24gYm9hcmQgZm9yIGVtdWxhdGlvbg0KVGhlIG1vZGVs
IGZvciBBeGlhZG8gU29DIEFYMzAwNSBzdXBwb3J0cw0KICA0IENvcnRleC1BNTMgQ1BVcw0KICBB
cm0gR2VuZXJpYyBJbnRlcnJ1cHQgQ29udHJvbGxlciB2Mw0KICA5IENhZGVuY2UgVUFSVHMNCiAg
MSBTREhDSSBjb250cm9sbGVyIHdpdGggUEhZDQogIDggQ2FkZW5jZSBHUElPcw0KDQpSZWZlciBB
eGlhZG8gd2Vic2l0ZSBmb3IgbW9yZSBwcm9kdWN0IGluZm9ybWF0aW9uDQpodHRwczovL2F4aWFk
by5jb20vcHJvZHVjdHMvDQoNCmFuZCBtaW5vciBjaGFuZ2VzIGZvciB0aGUgY29tcGF0aWJpbGl0
eSB3aXRoIGV4aXN0aW5nIEFYMzAwMCBTb0MgbW9kZWwNCg0KVGVzdCBwbGFuOg0KMS4gVmVyaWZp
ZWQgdGhlIG1hY2hpbmUgImF4MzAwNS1ldmIiIHdpdGggZm9sbG93aW5nIGNvbW1hbmQNCg0KcWVt
dS1zeXN0ZW0tYWFyY2g2NCBcDQogICAgLW1hY2hpbmUgYXgzMDA1LWV2YiBcDQogICAgLWRldmlj
ZSBsb2FkZXIsZmlsZT1ibDMxLmJpbixhZGRyPTB4ODgzMDAwMDAgXA0KICAgIC1kZXZpY2UgbG9h
ZGVyLGZpbGU9dGVlLXJhdy5iaW4sYWRkcj0weDg4NDAwMDAwIFwNCiAgICAtZGV2aWNlIGxvYWRl
cixmaWxlPXUtYm9vdC5iaW4sYWRkcj0weDgwMDAwMDAwIFwNCiAgICAtZGV2aWNlIGxvYWRlcixm
aWxlPWZpdEltYWdlLGFkZHI9MHg4MDEwMDAwMCBcDQogICAgLWRldmljZSBsb2FkZXIsZmlsZT1v
Ym1jLXBob3NwaG9yLWltYWdlLWV2ay1heDMwMDUtcWVtdS5zcXVhc2hmcy14eixhZGRyPTB4ODBC
MDAwMDAgXA0KICAgIC1kZXZpY2UgbG9hZGVyLGNwdS1udW09MCxhZGRyPTB4ODgzMDAwMDAgXA0K
ICAgIC1kZXZpY2UgbG9hZGVyLGNwdS1udW09MSxhZGRyPTB4ODgzMDAwMDAgXA0KICAgIC1kZXZp
Y2UgbG9hZGVyLGNwdS1udW09MixhZGRyPTB4ODgzMDAwMDAgXA0KICAgIC1kZXZpY2UgbG9hZGVy
LGNwdS1udW09MyxhZGRyPTB4ODgzMDAwMDAgXA0KICAgIC1ub2dyYXBoaWMgXA0KICAgIC1zZXJp
YWwgbnVsbCBcDQogICAgLXNlcmlhbCBudWxsIFwNCiAgICAtc2VyaWFsIG51bGwgXA0KICAgIC1z
ZXJpYWwgbW9uOnN0ZGlvIFwNCiAgICAtZHJpdmUgaWY9c2QsZmlsZT1vYm1jLXBob3NwaG9yLWlt
YWdlLWV2ay1heDMwMDUtcWVtdS53aWMucWNvdzIsZm9ybWF0PXFjb3cyDQoNCjIuIFJ1biBRRU1V
IHRlc3Qgc3VpdGUNCm1ha2UgY2hlY2sNCk9rOiAgICAgICAgICAgICAgICAzNjkNCkZhaWw6ICAg
ICAgICAgICAgICAwDQpTa2lwcGVkOiAgICAgICAgICAgMjINCg0KbWFrZSBjaGVjay1mdW5jdGlv
bmFsDQpPazogICAgICAgICAgICAgICAgMzENCkZhaWw6ICAgICAgICAgICAgICAwDQpTa2lwcGVk
OiAgICAgICAgICAgNg0KDQpDaGFuZ2VzIGluIHY4Og0KICAxLiBGaXggQzAxMDMgaW52YWxpZC1u
YW1lIGVycm9yIGR1cmluZyBjaGVjay1mdW5jdGlvbmFsIHRlc3QNCiAgMi4gQ29ycmVjdCB0aGUg
ZmlsZSBwYXRoIG9mIGZ1bmN0aW9uYWwgdGVzdCBpbiBNQUlOVEFJTkVSUw0KDQpDaGFuZ2VzIGlu
IHY3Og0KICAxLiBBZGQgcGF0Y2ggKCJody9hcm0vYXgzMDAwLXNvYzogUmV2aXNlIHZhcmlhYmxl
cyBhY2NvZHJpbmcgdG8gUUVNVSBpZGlvbXMiKQ0KICAgICB0byByZXZpc2UgdGhlIG5hbWUgb2Yg
dGhlIGZpcnN0IG1lbWJlciBpbiBzdHJ1Y3QgYW5kIHJlbW92ZSByZWR1bmRhbnQNCiAgICAgdHlw
ZWRlZiBrZXl3b3JkDQogIDIuIEFkZCBQcmFzYWQgQm9saXNldHR5IGludG8gbWFpbnRhaW5lciBs
aXN0DQogIDMuIEZpeCB0eXBvDQoNCkNoYW5nZXMgaW4gdjY6DQogIDEuIERyb3AgcGF0Y2ggKCJo
dy9zZC9heGlhZG9fc2RoY2k6IEFkZCBoZWFkZXIgZ3VhcmQiKSBzaW5jZSBpdCBoYWQgYmVlbg0K
ICAgICBtZXJnZWQNCiAgMi4gUmVtb3ZlIHJlZHVuZGFudCBtYWNoaW5lcy1xb20uaA0KDQpDaGFu
Z2VzIGluIHY1Og0KICAxLiBBZGQgcGF0Y2ggKCJody9jaGFyL2NhZGVuY2VfdWFydDogQWRkIEJY
UlMgcmVnaXN0ZXIgZGVmaW5pdGlvbiIpIHRvIGFkZA0KICAgICBCWFJTIHJlZ2lzdGVyIGludG8g
Q0FERU5DRSBVQVJUIG1vZGVsIGFuZCBhZGQgbmV3IHByb3BlcnR5IHRvIGNvbnRyb2wgdGhpcw0K
ICAgICBmZWF0dXJlLg0KICAyLiBEcm9wIHBhdGNoICgiaHcvY2hhci9jYWRlbmNlX3VhcnQ6IFJl
c2VydmUgTU1JTyB3aXRoIGR5bmFtaWMgc2l6ZSIpDQogIDMuIEFkZCBwYXRjaCAoImh3L2FybS9h
eDMwMDAtc29jOiBFbmFibGUgQlhSUyBzdXBwb3J0IG9mIENBREVOQ0UgVUFSVCIpIHRvDQogICAg
IGVuYWJsZSBCWFJTIHN1cHBvcnQgaW4gQXgzMDAwIFNvQw0KICA0LiBBZGQgcGF0Y2ggKCJody9j
aGFyL2NhZGVuY2VfdWFydDogUmVkdWNlIHRoZSBzaXplIG9mIE1NSU8gdG8gMHg4MCIpIHRvDQog
ICAgIGNoYW5nZSB0aGUgTU1JTyBzaXplIHRvIDB4ODAgZnJvbSAweDEwMDAuDQogIDUuIEFkZCBw
YXRjaCBmb3IgQXgzMDAwIFNvQw0KICAgICAoImh3L2FybS9heDMwMDAtYm9hcmRzOiBBZGQgbW9k
aWZ5X2R0YiBmb3IgZGlzY29udGlndW91cyBtZW1vcnkiKSB0byBmaXgNCiAgICAgbWVtb3J5IGlz
c3VlIHdoaWxlIC1kdGIgb3B0aW9uIGlzIGFwcGxpZWQNCiAgNi4gQWRkIHBhdGNoIGZvciBBeDMw
MDAgU29DDQogICAgICgiaHcvYXJtL2F4MzAwMC1ib2FyZHM6IFJlbW92ZSByZWR1bmRhbnQgcG9p
bnRlciBmcm9tIHN0cnVjdCIpIHRvIGNyZWF0ZQ0KICAgICBTb0MgaW5zdGFuY2UgZHVyaW5nIGlu
aXQoKSBhbmQgcmVtb3ZlIHJlZHVuZGFudCBwb2ludGVyIGZyb20gc3RydWN0DQogIDcuIEFkZCBk
b2N1bWVudCBmb3IgQXhpYWRvIFNvQ3MgYW5kIEVWS3MNCiAgOC4gQWRkIGZ1bmN0aW9uYWwgdGVz
dCBmb3IgQXhpYWRvIFNvQ3MgYW5kIEVWS3MNCg0KQ2hhbmdlcyBpbiB2NDoNCiAgMS4gQWRkIHBh
dGNoICgiaHcvY2hhci9jYWRlbmNlX3VhcnQ6IFJlc2VydmUgTU1JTyB3aXRoIGR5bmFtaWMgc2l6
ZSIpIHdoaWNoDQogICAgIGFsbG93IG90aGVyIG1vZGVscyB0byByZXZpc2UgdGhlIE1NSU8gc2l6
ZSBvZiBDYWRlbmNlIFVBUlQNCiAgMi4gQ2hhbmdlIHRoZSBNTUlPIHNpemUgb2YgQ2FkZW5jZSBV
QVJUIHRvIDUxMiBLaUIgaW4gQXgzMDAwL0F4MzAwNSBTb0MgdG8NCiAgICAgcmVzb2x2ZSB0aGUg
b3ZlcmxhcHBpbmcgcmVnaW9uIGlzc3VlDQogIDMuIEFkZCBtZW1vcnkgZ3VhcmQgaW4gQXgzMDAw
L0F4MzAwNSBFVksgdG8gY2hlY2sgdGhlIG1lbW9yeSBzaXplIHNwZWNpZmllZCBieQ0KICAgICAt
bSBvcHRpb24gYW5kIHNldCB0aGUgZGVmYXVsdF9yYW1fc2l6ZSB0byB0aGUgUkFNIHNpemUgc3Vw
cG9ydGVkIGJ5IEF4aWFkbw0KICAgICBTb0MNCg0KQ2hhbmdlcyBpbiB2MzoNCiAgMS4gUmVtb3Zl
IHBhdGNoICgiaHcvYXJtL2F4MzAwMC1zb2M6IEFkZCBtaXNzaW5nIGNsYXNzX3NpemUgdG8gVHlw
ZUluZm8iKQ0KICAgICBiZWNhdXNlIGl0IHdhcyBmaXhlZCBieSBjb21taXQgNGY1MGQ2MzdlMg0K
ICAgICAoImh3L2FybS9heDMwMDAtc29jOiBmaXggaGVhcCBvdmVyZmxvdyBmcm9tIG1pc3Npbmcg
Y2xhc3Nfc2l6ZSIpDQoNCkNoYW5nZXMgaW4gdjI6DQogIDEuIEFkZCBwYXRjaCAiaHcvYXJtL2F4
MzAwMC1zb2M6IEFkZCBtaXNzaW5nIGNsYXNzX3NpemUgdG8gVHlwZUluZm8iDQogICAgIHRvIGZp
eCBpbmNvcnJlY3QgY2xhc3Mgc2l6ZQ0KICAyLiBBZGQgbWlzc2luZyBjbGFzc19zaXplICJBeDMw
MDVTb0NDbGFzcyIgdG8gYXgzMDA1X3NvY190eXBlcw0KDQpLdWFuLUp1aSBDaGl1ICgxMyk6DQog
IGh3L2NoYXIvY2FkZW5jZV91YXJ0OiBSZWR1Y2UgdGhlIHNpemUgb2YgTU1JTyB0byAweDgwDQog
IGh3L2NoYXIvY2FkZW5jZV91YXJ0OiBBZGQgQlhSUyByZWdpc3RlciBkZWZpbml0aW9uDQogIGh3
L2FybS9heDMwMDAtc29jOiBFbmFibGUgQlhSUyBzdXBwb3J0IG9mIENBREVOQ0UgVUFSVA0KICBo
dy9hcm06IFJlbmFtZSBheDMwMDAtYm9hcmRzIGFzIGF4aWFkby1ib2FyZHMNCiAgaHcvYXJtL2F4
MzAwMDogU3BlY2lmeSBTb0MgbmFtZSBpbiBoZWFkZXIgYW5kIHZhcmlhYmxlDQogIGh3L2FybS9h
eDMwMDAtYm9hcmRzOiBBZGQgbWVtb3J5IGd1YXJkDQogIGh3L2FybS9heDMwMDAtYm9hcmRzOiBB
ZGQgbW9kaWZ5X2R0YiBmb3IgZGlzY29udGlndW91cyBtZW1vcnkNCiAgaHcvYXJtL2F4MzAwMC1i
b2FyZHM6IFJlbW92ZSByZWR1bmRhbnQgcG9pbnRlciBmcm9tIHN0cnVjdA0KICBody9hcm0vYXgz
MDAwLXNvYzogUmV2aXNlIHZhcmlhYmxlcyBhY2NvZHJpbmcgdG8gUUVNVSBpZGlvbXMNCiAgaHcv
YXJtOiBBZGQgQXhpYWRvIFNvQyBBWDMwMDUNCiAgaHcvYXJtOiBBZGQgQXhpYWRvIEF4MzAwNSBF
VkINCiAgZG9jcy9zeXN0ZW0vYXJtOiBEb2N1bWVudCBBeGlhZG8gYm9hcmRzDQogIHRlc3RzL2Z1
bmN0aW9uYWwvYWFyY2g2NDogQWRkIGZ1bmN0aW9uYWwgdGVzdCBmb3IgQXhpYWRvIEVWS3MNCg0K
IE1BSU5UQUlORVJTICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNiArDQog
ZG9jcy9zeXN0ZW0vYXJtL2F4aWFkby5yc3QgICAgICAgICAgICAgICAgICAgIHwgMTI4ICsrKysr
KysrKysNCiBkb2NzL3N5c3RlbS90YXJnZXQtYXJtLnJzdCAgICAgICAgICAgICAgICAgICAgfCAg
IDEgKw0KIGh3L2FybS9heDMwMDAtYm9hcmRzLmMgICAgICAgICAgICAgICAgICAgICAgICB8ICA3
MSArKysrKy0NCiBody9hcm0vYXgzMDAwLWV2ay5jICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgIDQgKy0NCiBody9hcm0vYXgzMDAwLXNvYy5jICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgIDUgKy0NCiBody9hcm0vYXgzMDA1LWV2ay5jICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAxMTUgKysrKysrKysrDQogaHcvYXJtL2F4MzAwNS1zb2MuYyAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgMjI2ICsrKysrKysrKysrKysrKysrKw0KIGh3L2FybS9tZXNvbi5idWlsZCAgICAg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAgNiArLQ0KIGh3L2NoYXIvY2FkZW5jZV91YXJ0LmMg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAxNyArLQ0KIGluY2x1ZGUvaHcvYXJtL2F4MzAwMC1z
b2MuaCAgICAgICAgICAgICAgICAgICB8ICAxMyArLQ0KIGluY2x1ZGUvaHcvYXJtL2F4MzAwNS1z
b2MuaCAgICAgICAgICAgICAgICAgICB8IDEwMiArKysrKysrKw0KIC4uLi9hcm0ve2F4MzAwMC1i
b2FyZHMuaCA9PiBheGlhZG8tYm9hcmRzLmh9ICB8ICAxMCArLQ0KIGluY2x1ZGUvaHcvY2hhci9j
YWRlbmNlX3VhcnQuaCAgICAgICAgICAgICAgICB8ICAgNCArLQ0KIHRlc3RzL2Z1bmN0aW9uYWwv
YWFyY2g2NC9tZXNvbi5idWlsZCAgICAgICAgICB8ICAgNCArDQogdGVzdHMvZnVuY3Rpb25hbC9h
YXJjaDY0L3Rlc3RfYXgzMDA1X2V2Yi5weSAgIHwgMTQwICsrKysrKysrKysrDQogLi4uL2Z1bmN0
aW9uYWwvYWFyY2g2NC90ZXN0X2F4aWFkb19zY20zMDAzLnB5IHwgIDYyICsrKysrDQogMTcgZmls
ZXMgY2hhbmdlZCwgODg5IGluc2VydGlvbnMoKyksIDI1IGRlbGV0aW9ucygtKQ0KIGNyZWF0ZSBt
b2RlIDEwMDY0NCBkb2NzL3N5c3RlbS9hcm0vYXhpYWRvLnJzdA0KIGNyZWF0ZSBtb2RlIDEwMDY0
NCBody9hcm0vYXgzMDA1LWV2ay5jDQogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L2FybS9heDMwMDUt
c29jLmMNCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ody9hcm0vYXgzMDA1LXNvYy5oDQog
cmVuYW1lIGluY2x1ZGUvaHcvYXJtL3theDMwMDAtYm9hcmRzLmggPT4gYXhpYWRvLWJvYXJkcy5o
fSAoNzElKQ0KIGNyZWF0ZSBtb2RlIDEwMDc1NSB0ZXN0cy9mdW5jdGlvbmFsL2FhcmNoNjQvdGVz
dF9heDMwMDVfZXZiLnB5DQogY3JlYXRlIG1vZGUgMTAwNzU1IHRlc3RzL2Z1bmN0aW9uYWwvYWFy
Y2g2NC90ZXN0X2F4aWFkb19zY20zMDAzLnB5DQoNCi0tDQoyLjM0LjENCg0K

--_000_SJ0PR18MB44792CDFD84B514D8D636DB8D3592SJ0PR18MB4479namp_
Content-Type: text/html; charset="gb2312"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dgb2312">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi Reviewers</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
You probably are too busy to review this patch set</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Since this patch set is too large compared to the v1 patch set</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
I would like to split this patch set into individual patch set to easy the =
review process which would be</div>
<ol start=3D"1" data-editing-info=3D"{&quot;applyListStyleFromLevel&quot;:f=
alse,&quot;orderedStyleType&quot;:1}" style=3D"margin-top: 0px; margin-bott=
om: 0px; list-style-type: decimal;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); margin=
-top: 0px; margin-bottom: 0px;">
<div class=3D"elementToProof" role=3D"presentation">Cadence UART fix for MM=
IO and BXRS register support</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); m=
argin-top: 0px; margin-bottom: 0px;">
<div class=3D"elementToProof" role=3D"presentation">Ax3000 SoC fix</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); m=
argin-top: 0px; margin-bottom: 0px;">
<div class=3D"elementToProof" role=3D"presentation">Add Ax3005 SoC/EVB, doc=
ument and functional test&nbsp;for Axiado SoC/EVB</div>
</li></ol>
<div style=3D"margin-top: 0px; margin-bottom: 0px; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Is it okay?</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
B.R.</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Howard</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>=BC=C4=BC=FE=D5=DF:</b> Kuan-Ju=
i Chiu &lt;kchiu@axiado.com&gt;<br>
<b>=BC=C4=BC=FE=C8=D5=C6=DA:</b> 2026=C4=EA11=D4=C219=C8=D5 =CF=C2=CE=E7 03=
:13<br>
<b>=B8=B1=B1=BE:</b> Kuan-Jui Chiu &lt;kchiu@axiado.com&gt;; mark.caveaylan=
d@nutanix.com &lt;mark.caveayland@nutanix.com&gt;; philmd@oss.qualcomm.com =
&lt;philmd@oss.qualcomm.com&gt;; 163wangjack@gmail.com &lt;163wangjack@gmai=
l.com&gt;; peter.maydell@linaro.org &lt;peter.maydell@linaro.org&gt;; qemu-=
devel@nongnu.org
 &lt;qemu-devel@nongnu.org&gt;; qemu-arm@nongnu.org &lt;qemu-arm@nongnu.org=
&gt;<br>
<b>=D6=F7=D6=BC:</b> [PATCH v8 00/13] Add Axiado SoC AX3005 and EVB</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">This patchset introduces Axiado SoC AX3005 and eva=
luation board for emulation<br>
The model for Axiado SoC AX3005 supports<br>
&nbsp; 4 Cortex-A53 CPUs<br>
&nbsp; Arm Generic Interrupt Controller v3<br>
&nbsp; 9 Cadence UARTs<br>
&nbsp; 1 SDHCI controller with PHY<br>
&nbsp; 8 Cadence GPIOs<br>
<br>
Refer Axiado website for more product information<br>
<a href=3D"https://axiado.com/products/">https://axiado.com/products/</a><b=
r>
<br>
and minor changes for the compatibility with existing AX3000 SoC model<br>
<br>
Test plan:<br>
1. Verified the machine &quot;ax3005-evb&quot; with following command<br>
<br>
qemu-system-aarch64 \<br>
&nbsp;&nbsp;&nbsp; -machine ax3005-evb \<br>
&nbsp;&nbsp;&nbsp; -device loader,file=3Dbl31.bin,addr=3D0x88300000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,file=3Dtee-raw.bin,addr=3D0x88400000 \<br=
>
&nbsp;&nbsp;&nbsp; -device loader,file=3Du-boot.bin,addr=3D0x80000000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,file=3DfitImage,addr=3D0x80100000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,file=3Dobmc-phosphor-image-evk-ax3005-qem=
u.squashfs-xz,addr=3D0x80B00000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,cpu-num=3D0,addr=3D0x88300000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,cpu-num=3D1,addr=3D0x88300000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,cpu-num=3D2,addr=3D0x88300000 \<br>
&nbsp;&nbsp;&nbsp; -device loader,cpu-num=3D3,addr=3D0x88300000 \<br>
&nbsp;&nbsp;&nbsp; -nographic \<br>
&nbsp;&nbsp;&nbsp; -serial null \<br>
&nbsp;&nbsp;&nbsp; -serial null \<br>
&nbsp;&nbsp;&nbsp; -serial null \<br>
&nbsp;&nbsp;&nbsp; -serial mon:stdio \<br>
&nbsp;&nbsp;&nbsp; -drive if=3Dsd,file=3Dobmc-phosphor-image-evk-ax3005-qem=
u.wic.qcow2,format=3Dqcow2<br>
<br>
2. Run QEMU test suite<br>
make check<br>
Ok:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; 369<br>
Fail:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; 0<br>
Skipped:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 22<br>
<br>
make check-functional<br>
Ok:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; 31<br>
Fail:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; 0<br>
Skipped:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 6<br>
<br>
Changes in v8:<br>
&nbsp; 1. Fix C0103 invalid-name error during check-functional test<br>
&nbsp; 2. Correct the file path of functional test in MAINTAINERS<br>
<br>
Changes in v7:<br>
&nbsp; 1. Add patch (&quot;hw/arm/ax3000-soc: Revise variables accodring to=
 QEMU idioms&quot;)<br>
&nbsp;&nbsp;&nbsp;&nbsp; to revise the name of the first member in struct a=
nd remove redundant<br>
&nbsp;&nbsp;&nbsp;&nbsp; typedef keyword<br>
&nbsp; 2. Add Prasad Bolisetty into maintainer list<br>
&nbsp; 3. Fix typo<br>
<br>
Changes in v6:<br>
&nbsp; 1. Drop patch (&quot;hw/sd/axiado_sdhci: Add header guard&quot;) sin=
ce it had been<br>
&nbsp;&nbsp;&nbsp;&nbsp; merged<br>
&nbsp; 2. Remove redundant machines-qom.h<br>
<br>
Changes in v5:<br>
&nbsp; 1. Add patch (&quot;hw/char/cadence_uart: Add BXRS register definiti=
on&quot;) to add<br>
&nbsp;&nbsp;&nbsp;&nbsp; BXRS register into CADENCE UART model and add new =
property to control this<br>
&nbsp;&nbsp;&nbsp;&nbsp; feature.<br>
&nbsp; 2. Drop patch (&quot;hw/char/cadence_uart: Reserve MMIO with dynamic=
 size&quot;)<br>
&nbsp; 3. Add patch (&quot;hw/arm/ax3000-soc: Enable BXRS support of CADENC=
E UART&quot;) to<br>
&nbsp;&nbsp;&nbsp;&nbsp; enable BXRS support in Ax3000 SoC<br>
&nbsp; 4. Add patch (&quot;hw/char/cadence_uart: Reduce the size of MMIO to=
 0x80&quot;) to<br>
&nbsp;&nbsp;&nbsp;&nbsp; change the MMIO size to 0x80 from 0x1000.<br>
&nbsp; 5. Add patch for Ax3000 SoC<br>
&nbsp;&nbsp;&nbsp;&nbsp; (&quot;hw/arm/ax3000-boards: Add modify_dtb for di=
scontiguous memory&quot;) to fix<br>
&nbsp;&nbsp;&nbsp;&nbsp; memory issue while -dtb option is applied<br>
&nbsp; 6. Add patch for Ax3000 SoC<br>
&nbsp;&nbsp;&nbsp;&nbsp; (&quot;hw/arm/ax3000-boards: Remove redundant poin=
ter from struct&quot;) to create<br>
&nbsp;&nbsp;&nbsp;&nbsp; SoC instance during init() and remove redundant po=
inter from struct<br>
&nbsp; 7. Add document for Axiado SoCs and EVKs<br>
&nbsp; 8. Add functional test for Axiado SoCs and EVKs<br>
<br>
Changes in v4:<br>
&nbsp; 1. Add patch (&quot;hw/char/cadence_uart: Reserve MMIO with dynamic =
size&quot;) which<br>
&nbsp;&nbsp;&nbsp;&nbsp; allow other models to revise the MMIO size of Cade=
nce UART<br>
&nbsp; 2. Change the MMIO size of Cadence UART to 512 KiB in Ax3000/Ax3005 =
SoC to<br>
&nbsp;&nbsp;&nbsp;&nbsp; resolve the overlapping region issue<br>
&nbsp; 3. Add memory guard in Ax3000/Ax3005 EVK to check the memory size sp=
ecified by<br>
&nbsp;&nbsp;&nbsp;&nbsp; -m option and set the default_ram_size to the RAM =
size supported by Axiado<br>
&nbsp;&nbsp;&nbsp;&nbsp; SoC<br>
<br>
Changes in v3:<br>
&nbsp; 1. Remove patch (&quot;hw/arm/ax3000-soc: Add missing class_size to =
TypeInfo&quot;)<br>
&nbsp;&nbsp;&nbsp;&nbsp; because it was fixed by commit 4f50d637e2<br>
&nbsp;&nbsp;&nbsp;&nbsp; (&quot;hw/arm/ax3000-soc: fix heap overflow from m=
issing class_size&quot;)<br>
<br>
Changes in v2:<br>
&nbsp; 1. Add patch &quot;hw/arm/ax3000-soc: Add missing class_size to Type=
Info&quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp; to fix incorrect class size<br>
&nbsp; 2. Add missing class_size &quot;Ax3005SoCClass&quot; to ax3005_soc_t=
ypes<br>
<br>
Kuan-Jui Chiu (13):<br>
&nbsp; hw/char/cadence_uart: Reduce the size of MMIO to 0x80<br>
&nbsp; hw/char/cadence_uart: Add BXRS register definition<br>
&nbsp; hw/arm/ax3000-soc: Enable BXRS support of CADENCE UART<br>
&nbsp; hw/arm: Rename ax3000-boards as axiado-boards<br>
&nbsp; hw/arm/ax3000: Specify SoC name in header and variable<br>
&nbsp; hw/arm/ax3000-boards: Add memory guard<br>
&nbsp; hw/arm/ax3000-boards: Add modify_dtb for discontiguous memory<br>
&nbsp; hw/arm/ax3000-boards: Remove redundant pointer from struct<br>
&nbsp; hw/arm/ax3000-soc: Revise variables accodring to QEMU idioms<br>
&nbsp; hw/arm: Add Axiado SoC AX3005<br>
&nbsp; hw/arm: Add Axiado Ax3005 EVB<br>
&nbsp; docs/system/arm: Document Axiado boards<br>
&nbsp; tests/functional/aarch64: Add functional test for Axiado EVKs<br>
<br>
&nbsp;MAINTAINERS&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&n=
bsp;&nbsp; 6 +<br>
&nbsp;docs/system/arm/axiado.rst&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 1=
28 ++++++++++<br>
&nbsp;docs/system/target-arm.rst&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&n=
bsp;&nbsp; 1 +<br>
&nbsp;hw/arm/ax3000-boards.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; |&nbsp; 71 +++++-<br>
&nbsp;hw/arm/ax3000-evk.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 4 +-<br>
&nbsp;hw/arm/ax3000-soc.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 5 +-<br>
&nbsp;hw/arm/ax3005-evk.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 115 +++++++++<br>
&nbsp;hw/arm/ax3005-soc.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 226 ++++++++++++++++++<br>
&nbsp;hw/arm/meson.build&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 6 +-<br>
&nbsp;hw/char/cadence_uart.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; |&nbsp; 17 +-<br>
&nbsp;include/hw/arm/ax3000-soc.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp; =
13 +-<br>
&nbsp;include/hw/arm/ax3005-soc.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 102 ++=
++++++<br>
&nbsp;.../arm/{ax3000-boards.h =3D&gt; axiado-boards.h}&nbsp; |&nbsp; 10 +-=
<br>
&nbsp;include/hw/char/cadence_uart.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 4 +-<br>
&nbsp;tests/functional/aarch64/meson.build&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 4 +<br>
&nbsp;tests/functional/aarch64/test_ax3005_evb.py&nbsp;&nbsp; | 140 +++++++=
++++<br>
&nbsp;.../functional/aarch64/test_axiado_scm3003.py |&nbsp; 62 +++++<br>
&nbsp;17 files changed, 889 insertions(+), 25 deletions(-)<br>
&nbsp;create mode 100644 docs/system/arm/axiado.rst<br>
&nbsp;create mode 100644 hw/arm/ax3005-evk.c<br>
&nbsp;create mode 100644 hw/arm/ax3005-soc.c<br>
&nbsp;create mode 100644 include/hw/arm/ax3005-soc.h<br>
&nbsp;rename include/hw/arm/{ax3000-boards.h =3D&gt; axiado-boards.h} (71%)=
<br>
&nbsp;create mode 100755 tests/functional/aarch64/test_ax3005_evb.py<br>
&nbsp;create mode 100755 tests/functional/aarch64/test_axiado_scm3003.py<br=
>
<br>
-- <br>
2.34.1<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_SJ0PR18MB44792CDFD84B514D8D636DB8D3592SJ0PR18MB4479namp_--

