Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23F1606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=XWSweQ5D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8Xf-0002le-5g; Mon, 14 Dec 2026 11:04:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleksa.paunovic@htecgroup.com>)
 id 1xd7jo-0001ND-JW
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:13:16 -0500
Received: from mail-francesouthazon11021113.outbound.protection.outlook.com
 ([40.107.130.113] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleksa.paunovic@htecgroup.com>)
 id 1xd7jm-0006fJ-Mb
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:13:16 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PaZzbgPrFa42Ay36PSFcgQzcf/YHfSQF00b4I4E9nprC/uDUod9EopdU7z02MuOVJ+wAi1XAOaDF7Ao4awmkULVVXc26BzI4jeYJHClpjGA1sFUwwYOIzBbzoZ9sOe1FVo1yZAOJLf3tjwYmUQEfC3Ih5jLbxRVIpG3isDx7FUWtOZKDAFS/WaxtPOcT/pyZsi+KnrKtcLFuPQ4c0XfMskP7FWVGKKDFtQnQXAihhOJXjLzHcOqXXDbIUItqbrQFmYbWbEP9QSyk/6Fb6gA6OcSKwrNOxt3xBkQqdm/rtjuzJHjbaptBhwUP5GxkjNap90WFvQ0hRmJKlN1XaqZ2Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMA67ciDA3Oj8ikAUnb6LhQYqkx+J8wP2zMwIzPqRGM=;
 b=hheHQDZuvzXRZgvA5JZEgkhHQwgPmXFDpCqhXZ0mPlZ1yFNKajTNpXMV7H/V/rJYrUmurH3kPiuiJ6xIwh2Cfa4pFOMaoD+Btku+UcAo9y6VFecege4Bw4AcV1uv7Cz1uLzQAcIp1s4xOkWjh6ejIE2peghKvOni1RDpBo0RptMeequ8dVXshfn5/FedDAAjkyBWn87QUDsNFzGIVyN0y0U9e02uiP2sWUW9OY3jxVOeCxHnkHzh6MPV4aNymyroQeQ2/9JJVu9GQ2UHp387Qtne8lCaFpFkZ/7YjaFsPuCMuog3F+bEBx+efckvrPZz+AKgRNL4EO4Kt7OjOawwpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=htecgroup.com; dmarc=pass action=none
 header.from=htecgroup.com; dkim=pass header.d=htecgroup.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=htecgroup.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMA67ciDA3Oj8ikAUnb6LhQYqkx+J8wP2zMwIzPqRGM=;
 b=XWSweQ5DiT/eQjgOJu4+abqHyApNUthyTifVicd3Sxjt9G9mjq/1i7LlOj71hM8v0TEihieUaroqkvQ+EijC5moSAkv9g+7epvqEpbhWgaseWLD+tD0VeZ+5MQdRdQPYo4s6jwYNZCVBHi3I2K42mdq/hZ0GGOcxzP1M02pzbgSO0gPYJO/x0Vy3zbiYnhipE1JpxxCIH12CPAB+UTjlPM3Zx+LALIVyDl6KmIjDJZcb986e8aXE3ykkl7vNIfq5Plm+6otgnj7q0PjvR2TE07O13jSKuJ88dZJBoCrTMX4E1JkKh7WZx55nNdfJXf4FdYo71BjUX7lxmNOBT0S17w==
Received: from MMZPR09MB547520.eurprd09.prod.outlook.com
 (2603:10a6:190:56::10) by AM8PR09MB5290.eurprd09.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 15:08:07 +0000
Received: from MMZPR09MB547520.eurprd09.prod.outlook.com
 ([fe80::5b5:f191:1ccc:f9ee]) by MMZPR09MB547520.eurprd09.prod.outlook.com
 ([fe80::5b5:f191:1ccc:f9ee%7]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:08:07 +0000
From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
To: =?utf-8?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Djordje Todorovic
 <Djordje.Todorovic@htecgroup.com>
CC: "alistair23@gmail.com" <alistair23@gmail.com>, Chao-ying Fu
 <cfu@mips.com>, Alistair Francis <alistair.francis@wdc.com>, Daniel Henrique
 Barboza <daniel.barboza@oss.qualcomm.com>
Subject: Re: [PULL 32/34] hw/riscv: Add support for MIPS Boston-aia board mode
Thread-Topic: [PULL 32/34] hw/riscv: Add support for MIPS Boston-aia board mode
Thread-Index: AQHdi9zpJJL8RX7jJEGKbG0LVsPPAg==
Date: Mon, 14 Dec 2026 15:08:07 +0000
Message-ID: <44db91f6-f779-4f5f-99db-b9a9612aceb7@htecgroup.com>
References: <20260109065459.19987-1-alistair.francis@wdc.com>
 <20260109065459.19987-33-alistair.francis@wdc.com>
 <69eacf85-86d2-41fb-9ac6-3785ee1666ba@oss.qualcomm.com>
In-Reply-To: <69eacf85-86d2-41fb-9ac6-3785ee1666ba@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=htecgroup.com;
x-ms-traffictypediagnostic: MMZPR09MB547520:EE_|AM8PR09MB5290:EE_
x-ms-publictraffictype: Email
client-request-id: fec3b0eb-f2e4-48e9-9688-65075baae58b
request-id: 2e3fff03-332c-4f4b-a28d-08df59f40f30
x-ms-office365-filtering-correlation-id: 2e3fff03-332c-4f4b-a28d-08df59f40f30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022075727099003|261102123227099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: AEmm7Ky82igs9oOA8YYsIOxAFN1AObgg5vUDHN/+pbHGkuMAl0KevwYPkGgIe+mpMTqrMd+/JD7ZCdGJMJRMzXHjGldMcdUa0AYzNzaoOiB5ytpPtcbiqOivC8j8qQYw9yBX7lYlf0hIcy465OpFCvqQQJbYI1F5RI0lcvMmHE69+1RIz9lXRcJhCPSI3+P6DFnnvyR+yEvDj0c/qsWTo7ww5u9qcedfIvupEEbeTFny0PNn33cLPlDhj5hPs/LWCgsExiKRC1lXs1ED5tUNdcDxXJPcenjVityNhtvpt35ydmQxF0r/18DomoHpuXNyXfcViBrkcLaaJV9bxdAra2E0x5WUVt60dx2zS6//1vz1uQdpSulDlUck5nofz9kDBNTLu6EWPMMDbsna/W0I+L6IQ2Y49GPbVzR7z1RN7XQgqC4sh4yOpIDGGZWWCAeVUDqi3wZa2RsgVrhGviBXoG7X9MIQtAg6e6Q/BblnjVvLKES9jEhkzIOij9rfAqBOCjI4s91iBguheSQNyc/TSbT5NQ+ihOyReBIgG3zUoWLhMWXxwMCUKYXQ6HXG7BgENAoTlKGF+w+9+nAb0WLob7X0BXeelIftpEiI+8daST8UKJrBB5Bz8xMxKKfwkvjXzcFLSxwHWqh5vrcDLrliS7gbaAnI7VxiwxgGGLfaSbRwDMzGDYUwaUlZPUC27bqO6FwwWsxBwtCWZLeo8lVP4Q==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Uk13bUs2bDVEaWtvamZMVkJUVi90NWFYcFZ1a2pjekFMRUt0MWFUaWZFYlBx?=
 =?utf-8?B?T25iMVZnclZ4Rm9nSHdkS3IrOVRFMzFMTHNVaDlPQlQwTHFDRkpvLytyTTNl?=
 =?utf-8?B?UGlXSjZnOFdUL0xPNWE4cDA3bG1QSkl0ZVJPSzllRlB6WC81ckZEMUJ4TjJz?=
 =?utf-8?B?R2ZPK0hkajZKajRaWlNnbE1VSDdSRHBSd09kZGJsWnRjZzlKc0JqN2t1c3Z4?=
 =?utf-8?B?MHprSzZJeU1tbkJIek9iTThyS2UzN3MxUmJGNlIvUSt3V3lhcStQSCtmcm5u?=
 =?utf-8?B?ZVV1cW1DcmtCdFoxTGZWSk1TeWxVK0o1RFVXYXFwMm1yYXNsUnpVVUI2QWVS?=
 =?utf-8?B?RDYxQ0RrVjM5YlJ5ODMvVEFzcWVwUVZKeVdseVhlKzhnMzljWkJBa2NFM1dL?=
 =?utf-8?B?Y3FLSzJMb2pKUVVsankwR0MvQy9GR0d6dXVTVlNkZi9Vck5EaDdtZHYwUVBq?=
 =?utf-8?B?Smgva2hUUFdMMmY1K3NTMHRGRDcxSWYreEt5dWlST0NlVjU4WnFCSEZIcE0w?=
 =?utf-8?B?cWEzNXdFRmJhMEp2QlZTT2dJdUtNODFYU09tcEZkR1hGUWljNWVwRURXdzY3?=
 =?utf-8?B?TWllZ2JVVGlHcTcvSHJMMWJXR2wzRFRZa2hkQ1lENVNGTzZ6U1FnTXl6anpJ?=
 =?utf-8?B?ZjYzTDc5Kyt0YmFkU0pPV2l4VE1OV2JkRzZZZk5adkowbVkyUnMvY0hUOG5Q?=
 =?utf-8?B?WGQ4NStpcWdRYlA5cUNudnV4RzF2Q3pmeFdESGtBSmR3dDkyYm80aXg2UUtU?=
 =?utf-8?B?b3R0ZjU0c3g5amtnQ2cyTDh4RmI0UHVCMHRCSGlrTmtyTUdsdjgvejdRU1pS?=
 =?utf-8?B?M2Q3akNVNGVBWFZMTW5aYk5jamtOY0F2aTlWYkFzSUpoNUwrcElzSlNyeGgy?=
 =?utf-8?B?UU5IUjMzUjNTQU1Rc2dtb0RHN0FzK3Njb2dkaFZYN01QUmxBWFh0cjRJQnZE?=
 =?utf-8?B?amRKbFVzYlVQMDlIK3pHMC9lMGJIUU5IQ1FUdGNNUnk0NUVCWnlRZzN4Y2Nv?=
 =?utf-8?B?eG9sZm83MkhITS9lV2d1dmhOSTFWaVhRZW5lYnJuL28zR0phbmI1U1pRNTFv?=
 =?utf-8?B?MU81eFVUMG5oMTJpeUdzOFZLZ2F0ck9SVXlwa3o2TFFnbHh0dzVwSVlNcjlj?=
 =?utf-8?B?SU9kSkZVZm1vYWMyMmdFMi9NVVgySG9SZ3g5bkxURGE3NU9hKzRVK0hBa293?=
 =?utf-8?B?dk9GdGxSQVMxRmxPSnpsV2dyWVpydWNYbTc2RDl6cyt5MllteTNMalAybHZJ?=
 =?utf-8?B?S2t3ak9xNlJhQ1UzcXZteGRqWWR2VCtpRTBxcVArbXpHeUk5aTR0MnlkU2JR?=
 =?utf-8?B?MlQ2ckIvZWpmMHh6ZUJ3SU9Oejd3cjlSTll5TVBtQWpTMVJwZHdyOGU4cHpE?=
 =?utf-8?B?cTFGdk14OGRsUGRmUlk1L2RDeXhHZ01XOWc4M3ozMHNyNmNQSzN6dEwwd0pL?=
 =?utf-8?B?SVpGM3VlNGt1RmVZTWl3ekZuRWs1ZDJvVjZLRWlYOSs2VDI4bUVRMmZTcWNN?=
 =?utf-8?B?NWJGUmlsZVhzT3ExWExrblVIN2xFSk1XbE1yVzZ2N1dmZXJwWlZDaloyUStC?=
 =?utf-8?B?Vzl3clJ6dnFscTdYem5xVEdtL2dEd0tZSUR3R1BUeWdwc3VJSklLOTUxOUhv?=
 =?utf-8?B?a1lpNTlJTDdLMDNmclEwYkRMalQwSGVKaHJ3K3NLbXI0NU1PcnFRdjZBck9u?=
 =?utf-8?B?dEtIMS9kQXpCTjdrUTcwR0JIL1VTdFRjeUxVNG1VZEVQOGM4TGdYb0tQWDNG?=
 =?utf-8?B?YzlrTFBvSTQ5ZEpZYTdzdEZCRHlvWEU4N0hLRWliOC9pcVltTCthZzJQSjFO?=
 =?utf-8?B?WklySzJ2MGhPL0R5ai9za2U3T2ROZWRnMDJtUzF4dWlvVmZjYkt1UHlMUFpN?=
 =?utf-8?B?Y1ZvK280bTZSVlJRUmtyWkVrckRvQkVzT2w0RWlDcVp4MGs1Yk90L1RDaG5S?=
 =?utf-8?B?RVdkVjFhenZZeGw4d0U0OFA2Q1lLSS9YTTc1bEpWRXo1enNSbm9jSkZJb0ly?=
 =?utf-8?B?ZWpVTnYxclh2cXRhR2ZwMHlCOXBjNFJwK0xHNU1XS2FmOUNIaVp2NVFhcUdk?=
 =?utf-8?B?WEdKejZmc2Nrcy83R0hWOExyYlRac1dtRnR6Mk1QU0d2eWRvM2FpaCtRTzdB?=
 =?utf-8?B?ejlvd0tZbzZZUUpwODl6SXNFcm5WckhrL1ZhRUw1VHlpSHRHUEp2VmdJZHo5?=
 =?utf-8?B?a2xZeStRWGVaSGwzRTJ1SzRWQVdzSEljNHNpNWVZTlRPLzdWbU9MREFMcTZV?=
 =?utf-8?B?bjJrS0JMOHFCL2tDbk1RbEh6T1ZJSEJwZ2VuVFU3amZQMUdlMDFaTjQ3UWVE?=
 =?utf-8?B?dVJHS28rYXNsQkNiZ2d4WjZxVU5WcVoxMmx0ZXhZTnJoV2lZU1Zybk9TQUVX?=
 =?utf-8?Q?iY9MURmfLb/c0y4M=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CF434A7F0D864A459295CF16D403BE2D@eurprd09.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: htecgroup.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MMZPR09MB547520.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e3fff03-332c-4f4b-a28d-08df59f40f30
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:08:07.1087 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9f85665b-7efd-4776-9dfe-b6bfda2565ee
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rp0NbVMO7Ay6JWicXgzaqF1dKNMcoC9lPdu46v0LXDYyljejHt4FnXeNtlokCDUTZdpqE6Tx85Fioj3yjVaM1tnJFY9dS2WsBleIX63Mhhs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR09MB5290
Received-SPF: pass client-ip=40.107.130.113;
 envelope-from=aleksa.paunovic@htecgroup.com;
 helo=MRWPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 11:04:44 -0500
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGhpbGlwcGUsDQoNCk9uIDEyLzE0LzI2IDA3OjI5LCBQaGlsaXBwZSBNYXRoaWV1LURhdWTD
qSB3cm90ZToNCj4+ICtzdGF0aWMgY29uc3QgTWVtb3J5UmVnaW9uT3BzIGJvc3Rvbl9wbGF0cmVn
X29wcyA9IHsNCj4+ICvCoMKgwqAgLnJlYWQgPSBib3N0b25fcGxhdHJlZ19yZWFkLA0KPj4gK8Kg
wqDCoCAud3JpdGUgPSBib3N0b25fcGxhdHJlZ193cml0ZSwNCj4+ICvCoMKgwqAgLmVuZGlhbm5l
c3MgPSBERVZJQ0VfTElUVExFX0VORElBTiwNCj4+ICvCoMKgwqAgLmltcGwgPSB7DQo+PiArwqDC
oMKgwqDCoMKgwqAgLm1pbl9hY2Nlc3Nfc2l6ZSA9IDQsDQo+PiArwqDCoMKgwqDCoMKgwqAgLm1h
eF9hY2Nlc3Nfc2l6ZSA9IDQsDQo+PiArwqDCoMKgIH0sDQo+PiArfTsNCj4NCj4gSSBub3RlIHRo
aXMgY29kZSBpcyBkdXBsaWNhdGlvbiBvZiBody9taXBzL2Jvc3Rvbi5jLg0KDQpOb3RlZCwgdGhh
bmtzLiBXZSdsbCBzZW5kIGEgZml4IG1lcmdpbmcgdGhlIGNvZGUgdXNlZCBieSBib3RoIGJvYXJk
cy7CoA0KDQpUaGFua3MsDQpBbGVrc2E=

