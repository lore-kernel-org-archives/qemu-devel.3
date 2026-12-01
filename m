Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17675606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=S3LMWGj6;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Q+ZOYIBX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYG3t-00068p-Ao; Tue, 01 Dec 2026 00:05:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG3p-00068V-Ak; Tue, 01 Dec 2026 00:05:49 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=788fc5a3f=Alistair.Francis@wdc.com>)
 id 1xYG3m-0001fE-Ti; Tue, 01 Dec 2026 00:05:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796101546; x=1827637546;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=QR8ozVwR/uWPg/bf/Us7ezCI0M1HxG+Qlb/xjZqGzF4=;
 b=S3LMWGj6flqES6p7ROOkUQZtg+DIVR6AoG0BhpnunqZLIQxzi26t/aMW
 sPhnCLdW7pX2fN5KhFGaE4OmyCOp053EZCOoxUQk9Vu20ZgB8tFo1S4Ll
 iDXs3s0Gva5b/3IMEda0UKUxAcevRZ45qOgqb3mCujWT8Pezbn0xHBxHm
 ckGA2VuLhFgBqnuGIjmPHA9hUfyJ5qQMEQmjcHMbEsxj57Qe3M3AyAKan
 yVyHY6FojbocWOhTcZ6Yws7KdutfGFGc4BXDVPlo7zzqZ+JQ4NvmOjSP0
 YcCzi5r45ZWN3yPoy16Pe4P2RZMM+bj6SGsW58R/c3zbmI4fnMxid+jXg g==;
X-CSE-ConnectionGUID: bkq29UabQR+1elgp2gQUIw==
X-CSE-MsgGUID: HWMyyf3yQiGrX+RhvY7rdg==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; d="scan'208";a="157928316"
Received: from mail-southcentralusazon11013026.outbound.protection.outlook.com
 (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.26])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 01 Dec 2026 13:05:44 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tgRDFiozdYjd9mZI2q5SW3qHM+NR5fj6yln5bwWA3ZhYs5unUcCDTtX4so//Fv017uPRgH15iXy0wDDDv5Y8jzLnzfxJHMXvrLb4qS1+a66Xlk8W4k62LIcb0t+dRxXABJxoZyQDPxyhwHb6+5LE66hnEZGKd2evXsllNcWattvD/y4Jxc6+q/s06PSRgHz9llR45UWuce6T5y2q6FIDoVtmlfSSRWVLkn+CYXF8UhS+pply20XtUDj5tH0niUtM3SOCBG9vChtPldaC8aYyplnVj41+sIvun00MeMIKO9fSgKU90lMiPj7ICZBrSt+onp98GDmCO8ar4yT+TmX8Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QR8ozVwR/uWPg/bf/Us7ezCI0M1HxG+Qlb/xjZqGzF4=;
 b=q+YCJB/E1qsVdIbT0/JjglXJXHBChqbThDeRsDgw2hwNkTf0FLwFXAOj0LYpf2sZQBLNrHfV2WA8YzEGE8re1ogBfddfya2grgP4ygf9oG5Rl/KZulTZJo3UlCPVXG4HfnZNP7cP/RfYFeq5n8jrymwls+N8ziC4/gNYdH5xKiXxNu/WGGhTnWG8U3JrLEZCcs+UTPXkTyMBMepUpJSguZ3+NXGu62R3MDyoNDFw3OGbLq3mK6DkriU9uCpA+O8//yx2YpibvCcflG6hG2TGtDsvgW1pMVDe11X1fohzHqlPVCSzE7JcAK0V2+tmEVRICzS00egInxIJrwannhu8rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QR8ozVwR/uWPg/bf/Us7ezCI0M1HxG+Qlb/xjZqGzF4=;
 b=Q+ZOYIBXGqH8SUojPMxfSIhiuEtPP87Ozfiow2nJH1LaA9xUA871MWoJUxYvMz8i7IIPzKHLtLqkwvU0IsVaybukwcPFHs4CZiDjARRQmwcTOn2dUIV5GD4RcPLaRDf+Cx/NEKxiZkV6Jx4PGL//xwpj70L3xZBb6Wh9ORVER78=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by SA2PR04MB7561.namprd04.prod.outlook.com (2603:10b6:806:14e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 05:05:41 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:05:40 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 02/15] target/riscv: avoid amocas.* x0 clobbering
Thread-Topic: [PATCH 02/15] target/riscv: avoid amocas.* x0 clobbering
Thread-Index: AQHdfN/Nm0aejuEl90G1R5jHT8Ep17dHqXUA
Date: Tue, 1 Dec 2026 05:05:40 +0000
Message-ID: <c425807d35b731bfd68b8e9fb723f051cb6ea696.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-3-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-3-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|SA2PR04MB7561:EE_
x-ms-office365-filtering-correlation-id: caff7d48-ecb8-4c5a-ee49-08df4f68be85
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|260925021911599003|260925021311599003|56012099006|261028144727099003|11063799006|260925022911599003|261102123227099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: ADE3rqqkGR23YePxgyCJ5NdS6TsvdSHIEG0XLjy5zWxXE7CPj5qX6R97Fi7HOvrOIlDvS8k78QphDE6qc/LotHo/chVuJDr7a6MX4bHn3/ix3avuyb5rHVwaT0Zb/tjqvVcn26TuzJ2fBjOpCFEhTPTW8L/m+xHJJ3bHb3a1yZME6GFI9OO0jw73VIkRFEKMGG08KtvNaOZtXXyVwdyQkzkSuq5Bwg0TT3wjJMgQRsOCJPJCPzsXL/wJGN7bE3rg6zbGQXD3us/0ycOJmBDE/dVaOLZsiUhatFQYt4+ze8oUryh8m3YffDMxxnuoPy4U7Z009fKe47olYzlYhI9L26M3F+/oInBe2JTaDNU1lTB/BEGg629iWMQPwv6Ggdjqaf5l3N3m6qMxrPLIjnH5htU44228o/LSH2O7BFknLgNBNbyA3YPX+jPBYu3YbsidEtbQHGqP0heQOIuygOhsLyWJjIQ6HEIdj9rF3ODTgiS7WBLe5jNpdouv53zUwBEX/BXHgsAX8hDXa1PrvGXO//YI9v0+ypLMd5DmXwsDt/O/Fj43MFgFR8f8voULW5gYOlg1h8RtyemzZB1S9ygWCrf7cczEm30o8uJZzgD/iaqj+MNiBZQlGtkNfnJJVaNj6adFJuzBldTT9FbFkktbsnAvvuip/a1uj7cuww0RGcHAZqrcvq/wZwCKl5UN30lHz/3dDhn/aQP+8heeZGRjJ2iBkn9fGNsDuDhL8vr9opA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(11063799006)(260925022911599003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Rnl6aEcrTjZLeGcxRG4wUEtIOGYwWUtKc3hsbkZ0djlEWnQ4RXlIeDlTalNG?=
 =?utf-8?B?V2V4THluMWVtc2NoeFdzVEdBUHpielJjK3U2ZDgvZjdLWm9qV3RaRUJ3dzh5?=
 =?utf-8?B?Wi8xRkdNeXRwc2R6WThtbXFxdFBhU2QxR2FxdVA5WlZaY2NHZC9VdVp3QUl6?=
 =?utf-8?B?TDdNYnVJMjZlM01GS1hNeGd1ckxQdjNpdFJGWVdKQ2tmZytHLzJnY2EvUWdS?=
 =?utf-8?B?NCtJSVNoOTVZdG9mS0FCMTVETnZhSUFrSVZLeEM0OVBSZTV0blpNeS9FazlG?=
 =?utf-8?B?bmZIUVVKWTRSOGdMVVptS1V1L2xPckFKR2hleDVCOUJBYTBLK1lpdVRmQmo5?=
 =?utf-8?B?ZUFJOHdacmRrbzNQM1ZDMFYvZVBSVEJHbUxGdzRaZDE3MGFhU0NnWTcxMG9U?=
 =?utf-8?B?ckl1cm4rbDVKK1c2TkcySWNkaURNSDVYTlQ5QW5mSW1xVnlhbFpGZXYwVkdq?=
 =?utf-8?B?eTJXa0I4UU0rbWlSMFN4Y1RLV2Y2UkFhRkFzVEtEZFFnV2JWOHJSdWU5SmRU?=
 =?utf-8?B?VW96Rkp6ckZjSm53M1d3RS9KMWVPWUZtT3ZnY0FOZFN1SndjQ0VpMC8yZVBQ?=
 =?utf-8?B?ZGNXZUJXZExLME01cUxXQkZQaDRjcVg5UzlCL2MzWXVJS0w3TjZLOCsrV1U0?=
 =?utf-8?B?ZXVpOW90VlZQSUU5RjhlTlgrLzFyQjBuN3hoTnRlUEVUa2FCMmhtWmJ5b1Iz?=
 =?utf-8?B?bGNRZlhTekgzd2RqeWgyR1U2ZjZmTGpWZGtYaWwyYStGQ0g4UDgvT1BDZmF3?=
 =?utf-8?B?azVUTW9oQUw4R2ZiZXBsNkNHZE5ZeUlmbUxTYWFOUlJmZ0Mxd09GNXNMdzlQ?=
 =?utf-8?B?dUkrRGxJclhYQkZLQ0xhU3BJWVZCOG8zRExiNEp5NmQ3ZUtkRHNVRHM5SHR6?=
 =?utf-8?B?QlpRVDhLZUhiYlFQVC85K3JPWnZnb3NkMUNoNkdqa25OWDc3NDFCOWlKMXNp?=
 =?utf-8?B?cWZRY0Vvb1VsSkcwblhNbmh1MG1MK0F6cXFueEFWN2ZzRnFKOWw1a3dDb1ov?=
 =?utf-8?B?MEpHNk8xZGhGaWJreDgvZ0wyeGNJQVAvSDNPaW1TU1JldStCRi9OTi9tNEYv?=
 =?utf-8?B?ZGhrZVJTNkNWV3hienU2d2pqYU5tQitBK3RibkMzZE9qRE9ycUNMSGxtM1Jo?=
 =?utf-8?B?SnUyZ2dKMUlSZElwMmliV083anRHMENudEdRKzhSM3QwRjJ5QXBUdDNpTUw0?=
 =?utf-8?B?ZForSnNBNVp3R3VCeWVOTjhKbnVUZms4a1dlWmt4QmxMUDhIR0c4bS9mOE9W?=
 =?utf-8?B?TkNlTUJPVTdBcGR6eEZMdTNUSWZXbUhlMmltd2JmaEM5alM1ZGRvRkJCRFRO?=
 =?utf-8?B?ZW1DcjJRWXJvaXM5ektReG1yaW95TjZSN3hHOEFZK09LTzVlQWMzY2dJNG92?=
 =?utf-8?B?U25rZTBudEh2QStFTUs3cjAzOGRrTnQ3VlFwdmdONHgrQ2ZVdldrZnprWElr?=
 =?utf-8?B?Q3lsYm9yQkJKTnZvOCtOMGN1ZHVQUUZXME1ocERySU1VV2FDa0JaWDBQd0hN?=
 =?utf-8?B?Zm1Gd0UvOGVGbDg4V1FvYjJxU2dqWEdCNnIrM1BvR0dBSTMxWGcyNVJTTCtL?=
 =?utf-8?B?REJSNEtLVzRlUHRCR2V4ZEVVcFlYQmxhTUQvdDZtcmtMT2hIdUVrMEVsRFBY?=
 =?utf-8?B?K3BwNXByRlI5d3BXdWM0ZWtVV3p0a0JhVG9ZZmtxMFN0T2hOMjU2Y2tGdHhj?=
 =?utf-8?B?eTAvcVorTC9QRUlxL2pvb2paYzZCVEQzcVNMWVp0QkZZNGlvdlhaMSsyY2tC?=
 =?utf-8?B?K2ppd1duN0RWcWg4VUJnREx3Znc4NEZSdXplOWZBcytxYjFvVGZWaHJ2aldT?=
 =?utf-8?B?M2J6WGt6NFNIK1grYzFRVmQ4SFkvb1VkUDBrdHkzWmU1SHowSDlQS0ZFTEZr?=
 =?utf-8?B?RnpaTjg0WUdiR3JCRVl4MjF0dmhicTAvajZCZlNNSy9SaGo4cXhROUFBdUpx?=
 =?utf-8?B?OG92Ry9DczBpWWY5WGlFTTNGQi9BOExHazcxUllSeUIzUXU1QkZhY2pJR3l3?=
 =?utf-8?B?TCsyNHhUREVZUS9raWhOYmJGZG1HVE05bTJnVG44cW1xaHdRWm9zUlJsRXRU?=
 =?utf-8?B?Z0NJQUVGYVRya1YwRzVuN3dYWTllY2xVaVJWNlMwMzVvc1N5OUdTK2cvZmZm?=
 =?utf-8?B?SlJvL2RSc2dtVU9vd1RYMlg2eFFHTDEzcURWcE9KTC92a1loUEVYUHdqZzVG?=
 =?utf-8?B?dFZOWVJOTVhLSjFiNnR2eGNGUi8rdFkyamI4UWRzaW16NWFoODdaSDk3RG94?=
 =?utf-8?B?RUlGdFJNSGZBcDk1VlVWekE1R04rOEFRWWRWdU9XWVc2aFlON0RaRms1SjBq?=
 =?utf-8?B?ME8ySVJPM0IrNk5MUlRTMHBrMUlqSXdMajBmOVRlV1JTbGJScStDenRJUTFS?=
 =?utf-8?Q?QGFYZ0mgN6OGabzA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <335503103CFA224481E412654F8630AB@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Qz7aIPzJe4JRkzoIIW6oevSIF2EJuHQ9MOjgk5QTmklovze1ZsfqYobZEEUASw6Fia3IxNt95V3FF0nmHah/1w8NfFHtx7irel0BvviGgXMr/DseeNWtsGlRFqw0uRd5xtM2220N5ks0ROaImfbyuCyM25ABHpUfBLxb8IVoESugsD3nklL4RqZkBGGvUzzYfruL+VaGNI5pUmYCso+aH3hMTZFAoblnGb2pG2Ih0ZEO1BYG7QuA6Z9czVKC8gK31TjFtIBSwpJapAPjESjcXdAZapq36GvjdF38IhZVRvdlhJGVL6rFBxZEVtHClsesh/jDOSMZW9wdIDRq3hD7UA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uUXMWGOv7Skz4t8vbWvCkqN/o5rkEhfK4yEwES8gmEJ6xZCTykeSl+P8+0gKp6JjKEbr3xXWTWoyWWbKDJG8HWGerM4R4PyerGq1hAJ+7HyTuHHn3VpsUB1QgstwCqgjyi5kshtfEG/b909Ih1oJ5YK8jMkeRdsP/CkYykC6np0OLlNDJrSgjns26KCCefLCzBfF0Fxy3z3RWC22MPt/XWYcHich4YjOQMcNXrJFPHTMCwba2l9GuuSOKldf3GY38iXAcaKckvxMwmlEtJkAQsXv8BaCDDMrle0QL2n4ZylKCPcT+UdOH4jFZzLYOLOE3xykYDbUeQWp9X7HVdPcgkwts1Sub7+fPRAODZDKA6Q/BHtu0IzEGBvPhqc8LPearVmVi+1HnSpBc53e43UDFdx6GUdXwdnlQzjrufRlBL4fABHm6uC/Ku9Io1kPhK6KJuJKdY+YYbyF6qn3cj03YRK1BOnzndmKoE2WgFwMZSrVqlNghZum5MZjIqmrCfEokBykMQlKSQ51Iy5Xk8SzsgokgFhRhQGKwQ0G6g3MEd47jpiE4XyEexhktHoa1PT7l1SQUNHLTIVDURzIbNP/j+0IrObPaz7MLFkAb8d8uf50z+uhdN9+GNobcQJuUAaD
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caff7d48-ecb8-4c5a-ee49-08df4f68be85
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:05:40.1247 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xoA9lQLYkffHGkn4V6acCAhyF3fnbbwiyrUqhvLdgpyaBZ35Wy2QYZ7YBOEaE9PC42fmDXF32+aESt56eXFny05/fInNburIdMbUOp68X6M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR04MB7561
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gZ2VuX2NtcHhjaGcqIGFuZCB0cmFuc19hbW9jYXNfcSgpIGxvYWQgYW1vY2Fz
IHJlZ2lzdGVycyB1c2luZw0KPiBnZXRfZ3ByKCkuDQo+IFdoZW4gdGhlIHJlZ2lzdGVyIGlzIHgw
L3plcm8gZ2V0X2dwcigpIHJldHVybnMgY3R4LT56ZXJvLCB0aGUgc2hhcmVkDQo+IFRDRw0KPiBj
b25zdGFudCB0aGF0IGV2ZXJ5IHgwIHJlYWQgdXNlcy7CoCBBcyBpdCBpcyB0b2RheSwgdGhlIGFt
b2NhcyBoZWxwZXJzDQo+IHVzZXMgdGNnX2dlbl9hdG9taWNfY21weGNoZ18qIGhlbHBlcnMgdXNp
bmcgdGhlIGRlc3QgcmVnaXN0ZXINCj4gcmV0cmlldmVkDQo+IGJ5IGdldF9ncHIoKS4NCj4gDQo+
IFNvLCBpZiB3ZSBoYXZlIHNvbWV0aGluZyBsaWtlOg0KPiANCj4gYW1vY2FzLmTCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgemVybyxzMCwoYTApDQo+IA0KPiBnZW5fY21weGNoZygpIHVz
ZXMgY3R4LT56ZXJvIGFzICdkZXN0JyBmb3INCj4gdGNnX2dlbl9hdG9taWNfY21weGNoZ190bCgp
LA0KPiB3aGljaCB3aWxsIGVuZCB1cCBjbG9iYmVyaW5nIGl0IHdpdGggd2hhdGV2ZXIgaXMgaW4g
J3JzMScuwqAgY3R4LT56ZXJvDQo+IHdpbGwgYmUgcmVzZXQgYmFjayB0byBub3JtYWwgaW4gaW5p
dF9kaXNhc19jb250ZXh0KCksIGJ1dCBpZiB0aGVyZSdzDQo+IHNvbWV0aGluZyBlbHNlIHRoYXQg
ZW5kcyB1cCByZWFkaW5nIGl0IGluIHRoZSBzYW1lIFRCLCBlLmcuOg0KPiANCj4gYmVxesKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGEyLDI0DQo+IA0KPiBUaGlzIHdpbGwg
cmVhZCBhIGNsb2JiZXJlZCBjdHgtPnplcm8gYW5kIHRoZW4gYWxsIGJldHMgYXJlIG9mZi4NCj4g
DQo+IFRoZSBmaXggaXMgdG8gdXNlIGEgdGVtcCB2YXJpYWJsZSBhcyAnZGVzdCcgZm9yIGdlbl9h
dG9taWNfY21weGNoZ18qDQo+IGNhbGxzIGluc3RlYWQgb2YgdGhlIHJlc3VsdCBvZiBnZXRfZ3By
KCkuwqAgV2UgYXJlIGFscmVhZHkgZXhlY3V0aW5nDQo+IGdlbl9zZXRfZ3JwKCkgaW4gYWxsIGNh
c2VzIHVzaW5nICdkZXN0JywgbWFraW5nIHRoaXMgY2hhbmdlIGEgYml0DQo+IHNpbXBsZXIuDQo+
IA0KPiBGaXhlczogYjUyZDQ5ZTk3ZmM0ICgidGFyZ2V0L3Jpc2N2OiBBZGQgc3VwcG9ydCBmb3Ig
WmFjYXMgZXh0ZW5zaW9uIikNCj4gUmVzb2x2ZXM6IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXBy
b2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvMzUyNg0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgSGVu
cmlxdWUgQmFyYm96YQ0KPiA8ZGFuaWVsLmJhcmJvemFAb3NzLnF1YWxjb21tLmNvbT4NCg0KUmV2
aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFsaXN0YWlyLmZyYW5jaXNAd2RjLmNvbT4NCg0K
QWxpc3RhaXINCg0KPiAtLS0NCj4gwqAuLi4vcmlzY3YvdGNnL2luc25fdHJhbnMvdHJhbnNfcnZ6
YWNhcy5jLmluY8KgIHwgMTUgKysrKy0tDQo+IMKgdGFyZ2V0L3Jpc2N2L3RjZy90cmFuc2xhdGUu
Y8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDUgKy0NCj4gwqB0ZXN0cy90
Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGTCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDUgKysN
Cj4gwqB0ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWFtb2Nhcy14MC5TwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCB8IDQ5DQo+ICsrKysrKysrKysrKysrKysrKysNCj4gwqA0IGZpbGVzIGNoYW5nZWQsIDY3
IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRl
c3RzL3RjZy9yaXNjdjY0L3Rlc3QtYW1vY2FzLXgwLlMNCj4gDQo+IGRpZmYgLS1naXQgYS90YXJn
ZXQvcmlzY3YvdGNnL2luc25fdHJhbnMvdHJhbnNfcnZ6YWNhcy5jLmluYw0KPiBiL3RhcmdldC9y
aXNjdi90Y2cvaW5zbl90cmFucy90cmFuc19ydnphY2FzLmMuaW5jDQo+IGluZGV4IDc5YmNhMWU5
NTcuLmU5MDhlZDIzNzcgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi90Y2cvaW5zbl90cmFu
cy90cmFuc19ydnphY2FzLmMuaW5jDQo+ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cvaW5zbl90cmFu
cy90cmFuc19ydnphY2FzLmMuaW5jDQo+IEBAIC03MiwxMyArNzIsMTQgQEAgc3RhdGljIGJvb2wg
Z2VuX2NtcHhjaGc2NChEaXNhc0NvbnRleHQgKmN0eCwNCj4gYXJnX2F0b21pYyAqYSwgTWVtT3Ag
bW9wKQ0KPiDCoMKgwqDCoMKgwqDCoMKgIHJldHVybiBmYWxzZTsNCj4gwqDCoMKgwqAgfQ0KPiDC
oA0KPiAtwqDCoMKgIFRDR3ZfaTY0IGRlc3QgPSBnZXRfZ3ByX3BhaXIoY3R4LCBhLT5yZCk7DQo+
ICvCoMKgwqAgVENHdl9pNjQgY21wID0gZ2V0X2dwcl9wYWlyKGN0eCwgYS0+cmQpOw0KPiDCoMKg
wqDCoCBUQ0d2IHNyYzEgPSBnZXRfYWRkcmVzcyhjdHgsIGEtPnJzMSwgMCk7DQo+IMKgwqDCoMKg
IFRDR3ZfaTY0IHNyYzIgPSBnZXRfZ3ByX3BhaXIoY3R4LCBhLT5yczIpOw0KPiArwqDCoMKgIFRD
R3ZfaTY0IGRlc3QgPSB0Y2dfdGVtcF9uZXdfaTY0KCk7DQo+IMKgDQo+IMKgwqDCoMKgIG1vcCB8
PSBjdHgtPm1vX2VuZGlhbm5lc3M7DQo+IMKgwqDCoMKgIGRlY29kZV9zYXZlX29wYyhjdHgsIFJJ
U0NWX1VXMl9BTFdBWVNfU1RPUkVfQU1PKTsNCj4gLcKgwqDCoCB0Y2dfZ2VuX2F0b21pY19jbXB4
Y2hnX2k2NChkZXN0LCBzcmMxLCBkZXN0LCBzcmMyLCBjdHgtPm1lbV9pZHgsDQo+IG1vcCk7DQo+
ICvCoMKgwqAgdGNnX2dlbl9hdG9taWNfY21weGNoZ19pNjQoZGVzdCwgc3JjMSwgY21wLCBzcmMy
LCBjdHgtPm1lbV9pZHgsDQo+IG1vcCk7DQo+IMKgDQo+IMKgwqDCoMKgIGdlbl9zZXRfZ3ByX3Bh
aXIoY3R4LCBhLT5yZCwgZGVzdCk7DQo+IMKgwqDCoMKgIHJldHVybiB0cnVlOw0KPiBAQCAtMTE3
LDE1ICsxMTgsMTkgQEAgc3RhdGljIGJvb2wgdHJhbnNfYW1vY2FzX3EoRGlzYXNDb250ZXh0ICpj
dHgsDQo+IGFyZ19hbW9jYXNfcSAqYSkNCj4gwqDCoMKgwqAgVENHdl9pMTI4IHNyYzIgPSB0Y2df
dGVtcF9uZXdfaTEyOCgpOw0KPiDCoMKgwqDCoCBUQ0d2X2k2NCBzcmMybCA9IGdldF9ncHIoY3R4
LCBhLT5yczIsIEVYVF9OT05FKTsNCj4gwqDCoMKgwqAgVENHdl9pNjQgc3JjMmggPSBnZXRfZ3By
KGN0eCwgYS0+cnMyID09IDAgPyAwIDogYS0+cnMyICsgMSwNCj4gRVhUX05PTkUpOw0KPiAtwqDC
oMKgIFRDR3ZfaTY0IGRlc3RsID0gZ2V0X2dwcihjdHgsIGEtPnJkLCBFWFRfTk9ORSk7DQo+IC3C
oMKgwqAgVENHdl9pNjQgZGVzdGggPSBnZXRfZ3ByKGN0eCwgYS0+cmQgPT0gMCA/IDAgOiBhLT5y
ZCArIDEsDQo+IEVYVF9OT05FKTsNCj4gK8KgwqDCoCBUQ0d2X2k2NCBjbXBsID0gZ2V0X2dwcihj
dHgsIGEtPnJkLCBFWFRfTk9ORSk7DQo+ICvCoMKgwqAgVENHdl9pNjQgY21waCA9IGdldF9ncHIo
Y3R4LCBhLT5yZCA9PSAwID8gMCA6IGEtPnJkICsgMSwNCj4gRVhUX05PTkUpOw0KPiArwqDCoMKg
IFRDR3ZfaTY0IGRlc3RsID0gdGNnX3RlbXBfbmV3X2k2NCgpOw0KPiArwqDCoMKgIFRDR3ZfaTY0
IGRlc3RoID0gdGNnX3RlbXBfbmV3X2k2NCgpOw0KPiArwqDCoMKgIFRDR3ZfaTEyOCBjbXAgPSB0
Y2dfdGVtcF9uZXdfaTEyOCgpOw0KPiDCoMKgwqDCoCBNZW1PcCBtZW1vcCA9IE1PX0FMSUdOIHwg
TU9fVU87DQo+IMKgDQo+IMKgwqDCoMKgIG1lbW9wIHw9IGN0eC0+bW9fZW5kaWFubmVzczsNCj4g
K8KgwqDCoCB0Y2dfZ2VuX2NvbmNhdF9pNjRfaTEyOChjbXAsIGNtcGwsIGNtcGgpOw0KPiDCoMKg
wqDCoCB0Y2dfZ2VuX2NvbmNhdF9pNjRfaTEyOChzcmMyLCBzcmMybCwgc3JjMmgpOw0KPiDCoMKg
wqDCoCB0Y2dfZ2VuX2NvbmNhdF9pNjRfaTEyOChkZXN0LCBkZXN0bCwgZGVzdGgpOw0KPiDCoMKg
wqDCoCBkZWNvZGVfc2F2ZV9vcGMoY3R4LCBSSVNDVl9VVzJfQUxXQVlTX1NUT1JFX0FNTyk7DQo+
IC3CoMKgwqAgdGNnX2dlbl9hdG9taWNfY21weGNoZ19pMTI4KGRlc3QsIHNyYzEsIGRlc3QsIHNy
YzIsIGN0eC0NCj4gPm1lbV9pZHgsIG1lbW9wKTsNCj4gK8KgwqDCoCB0Y2dfZ2VuX2F0b21pY19j
bXB4Y2hnX2kxMjgoZGVzdCwgc3JjMSwgY21wLCBzcmMyLCBjdHgtPm1lbV9pZHgsDQo+IG1lbW9w
KTsNCj4gwqANCj4gwqDCoMKgwqAgdGNnX2dlbl9leHRyX2kxMjhfaTY0KGRlc3RsLCBkZXN0aCwg
ZGVzdCk7DQo+IMKgDQo+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvdGNnL3RyYW5zbGF0ZS5j
DQo+IGIvdGFyZ2V0L3Jpc2N2L3RjZy90cmFuc2xhdGUuYw0KPiBpbmRleCA3MmQzNjc2NGQ4Li5m
ZGY5YzM5YmVmIDEwMDY0NA0KPiAtLS0gYS90YXJnZXQvcmlzY3YvdGNnL3RyYW5zbGF0ZS5jDQo+
ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cvdHJhbnNsYXRlLmMNCj4gQEAgLTExNzYsMTMgKzExNzYs
MTQgQEAgc3RhdGljIGJvb2wgZ2VuX2FtbyhEaXNhc0NvbnRleHQgKmN0eCwNCj4gYXJnX2F0b21p
YyAqYSwNCj4gwqANCj4gwqBzdGF0aWMgYm9vbCBnZW5fY21weGNoZyhEaXNhc0NvbnRleHQgKmN0
eCwgYXJnX2F0b21pYyAqYSwgTWVtT3AgbW9wKQ0KPiDCoHsNCj4gLcKgwqDCoCBUQ0d2IGRlc3Qg
PSBnZXRfZ3ByKGN0eCwgYS0+cmQsIEVYVF9OT05FKTsNCj4gK8KgwqDCoCBUQ0d2IGNtcCA9IGdl
dF9ncHIoY3R4LCBhLT5yZCwgRVhUX05PTkUpOw0KPiDCoMKgwqDCoCBUQ0d2IHNyYzEgPSBnZXRf
YWRkcmVzcyhjdHgsIGEtPnJzMSwgMCk7DQo+IMKgwqDCoMKgIFRDR3Ygc3JjMiA9IGdldF9ncHIo
Y3R4LCBhLT5yczIsIEVYVF9OT05FKTsNCj4gK8KgwqDCoCBUQ0d2IGRlc3QgPSB0Y2dfdGVtcF9u
ZXcoKTsNCj4gwqANCj4gwqDCoMKgwqAgbW9wIHw9IGN0eC0+bW9fZW5kaWFubmVzczsNCj4gwqDC
oMKgwqAgZGVjb2RlX3NhdmVfb3BjKGN0eCwgUklTQ1ZfVVcyX0FMV0FZU19TVE9SRV9BTU8pOw0K
PiAtwqDCoMKgIHRjZ19nZW5fYXRvbWljX2NtcHhjaGdfdGwoZGVzdCwgc3JjMSwgZGVzdCwgc3Jj
MiwgY3R4LT5tZW1faWR4LA0KPiBtb3ApOw0KPiArwqDCoMKgIHRjZ19nZW5fYXRvbWljX2NtcHhj
aGdfdGwoZGVzdCwgc3JjMSwgY21wLCBzcmMyLCBjdHgtPm1lbV9pZHgsDQo+IG1vcCk7DQo+IMKg
DQo+IMKgwqDCoMKgIGdlbl9zZXRfZ3ByKGN0eCwgYS0+cmQsIGRlc3QpOw0KPiDCoMKgwqDCoCBy
ZXR1cm4gdHJ1ZTsNCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNv
bi5idWlsZA0KPiBiL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZA0KPiBpbmRl
eCBjOTQzNWJmMmIzLi42YzNkZTMyOTY1IDEwMDY0NA0KPiAtLS0gYS90ZXN0cy90Y2cvcmlzY3Y2
NC9zeXN0ZW0vbWVzb24uYnVpbGQNCj4gKysrIGIvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVtL21l
c29uLmJ1aWxkDQo+IEBAIC0xMjEsNiArMTIxLDExIEBAIHRlc3RzICs9IHsNCj4gwqDCoMKgwqAg
J2NmbGFncyc6IGNmbGFncywNCj4gwqDCoMKgwqAgJ3FlbXVfYXJncyc6IFsnLWNwdScsICdtYXgn
LCBxZW11X2FyZ3NdLA0KPiDCoMKgIH0sDQo+ICsNCj4gK8KgICd0ZXN0LWFtb2Nhcy14MC5TJzog
ew0KPiArwqDCoMKgICdjZmxhZ3MnOiBjZmxhZ3MgKyBbJy1tYXJjaD1ydjY0Z2MnXSwNCj4gK8Kg
wqDCoCAncWVtdV9hcmdzJzogWyctY3B1JywgJ21heCcsIHFlbXVfYXJnc10sDQo+ICvCoCB9LA0K
PiDCoH0NCj4gwqANCj4gwqBpZiAncWVtdS1zeXN0ZW0tcmlzY3Y2NCcgaW4gZW11bGF0b3JzDQo+
IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3Y2NC90ZXN0LWFtb2Nhcy14MC5TDQo+IGIvdGVz
dHMvdGNnL3Jpc2N2NjQvdGVzdC1hbW9jYXMteDAuUw0KPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0K
PiBpbmRleCAwMDAwMDAwMDAwLi5hN2JiZDA1OWYwDQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIv
dGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC1hbW9jYXMteDAuUw0KPiBAQCAtMCwwICsxLDQ5IEBADQo+
ICsvKg0KPiArICogVGVzdCBpZiBhbW9jYXMuZCB3aWxsIGNsb2JiZXIgeDAuwqAgQmFzZWQgb24g
R2l0bGFiIDM1MjYuDQo+ICsgKg0KPiArICogQ29weXJpZ2h0IChjKSBRdWFsY29tbSBUZWNobm9s
b2dpZXMsIEluYy4gYW5kL29yIGl0cw0KPiBzdWJzaWRpYXJpZXMuDQo+ICsgKiBTUERYLUxpY2Vu
c2UtSWRlbnRpZmllcjogR1BMLTIuMC1vci1sYXRlcg0KPiArICovDQo+ICsNCj4gKwkub3B0aW9u
IG5vcnZjDQo+ICsJLnRleHQNCj4gKw0KPiArCS5nbG9iYWwgX3N0YXJ0DQo+ICsNCj4gK19zdGFy
dDoNCj4gKwlsacKgwqDCoMKgIHQwLCA1DQo+ICsJbGxhwqDCoMKgIHQxLCBhbW9fdGFyZ2V0DQo+
ICsJbGnCoMKgwqDCoCB0MiwgMA0KPiArDQo+ICsJLyogYW1vY2FzLmQgemVybywgdDAsICh0MSkg
Ki8NCj4gKwkud29yZMKgIDB4Mjg1MzMwMmYNCj4gKw0KPiArCS8qIElmIHgwIGlzIGNsb2JiZXJl
ZCB0aGlzIGJuZXogd2lsbCBmYWlsLsKgICovDQo+ICsJYm5lesKgwqAgdDIsIF9mYWlsDQo+ICsN
Cj4gKwlsacKgwqDCoMKgIGEwLCAwDQo+ICsJasKgwqDCoMKgwqAgX2V4aXQNCj4gKw0KPiArX2Zh
aWw6DQo+ICsJbGnCoMKgwqAgYTAsIDENCj4gKw0KPiArLyogRXhpdCB0aHJvdWdoIHRoZSBzZW1p
aG9zdGluZyBTWVNfRVhJVF9FWFRFTkRFRCBjYWxsIHdpdGggYTAgYXMNCj4gdGhlIGNvZGUuICov
DQo+ICtfZXhpdDoNCj4gKwlsbGEJYTEsIHNlbWlhcmdzDQo+ICsJbGkJdDAsIDB4MjAwMjYJLyog
QURQX1N0b3BwZWRfQXBwbGljYXRpb25FeGl0ICovDQo+ICsJc2QJdDAsIDAoYTEpDQo+ICsJc2QJ
YTAsIDgoYTEpDQo+ICsJbGkJYTAsIDB4MjAJLyogVEFSR0VUX1NZU19FWElUX0VYVEVOREVEICov
DQo+ICsJLmJhbGlnbgkxNg0KPiArCXNsbGkJemVybywgemVybywgMHgxZg0KPiArCWVicmVhaw0K
PiArCXNyYWkJemVybywgemVybywgMHg3DQo+ICsJagkuDQo+ICsNCj4gKwkuZGF0YQ0KPiArCS5i
YWxpZ24JOA0KPiArc2VtaWFyZ3M6DQo+ICsJLnNwYWNlCTE2DQo+ICsvKiBBbiBhbW8gdGFyZ2V0
IG11c3QgYmUgYSB2YWxpZCwgOC1ieXRlIGFsaWduZWQgYWRkcmVzcy7CoCAqLw0KPiArYW1vX3Rh
cmdldDoNCj4gKwkuZHdvcmQJMHgxMjM0DQo=

