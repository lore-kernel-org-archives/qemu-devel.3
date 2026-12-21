Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED17606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=qLgWw0ZC;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=gpYP8IeK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVvh-0004jo-2C; Mon, 21 Dec 2026 00:27:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abhisek.panda1@nutanix.com>)
 id 1xfVvc-0004j2-LY; Mon, 21 Dec 2026 00:27:20 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abhisek.panda1@nutanix.com>)
 id 1xfVvZ-0004Cd-HG; Mon, 21 Dec 2026 00:27:20 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4Zuea3454713; Sun, 20 Dec 2026 21:27:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=kJ+vfTA8UuI+2L8ndD+Fg7xLfOpZn5KB73w8Hx9aN
 Wg=; b=qLgWw0ZCUbCBq0tnPuO8sAtME4AUgSuVbMIO7MuTHfgjIdavG6pKC5H4N
 a2G2tI3MwrPOBLqa50MjjSnHSqrZesTmOe13JH+9Tq4CjkDFHVNMfwwvrBnl4XWT
 tdf/g9ghtUv5cbYnuB2FDgrgDxuDNqHN8MzHMfxEY//XAWa1CFiDve3C4A0X8voX
 8TxK63MeWZtHlVMYft0B36ZX1WB6iErO/y5/0ZTJl+KskmZZcufrCmfSGxBVnywe
 vuaMW+zNH020yPmyB1C4gT/Qch2ghb95mG+q7Q2Ang2O84ik21bZc4TOtco5Om0Q
 WwOz/i89G+CBNf0FipVsA2wDEfCUA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023103.outbound.protection.outlook.com
 [40.107.201.103])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jnt4dj5w8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sun, 20 Dec 2026 21:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bXQzjfs6wad7SeFP73cU9Ir9NxclU2wnApnKnpYUR/JMECyNWAt2GRB+OkQnwAN1A2hrFzyeJotfErSRCB1e+UicYvjmjfFZTJ90iEyYPpQOm9nNR8vZhTDtpXkPLkZUPbzoO8yTYuOEeVc8CnoLQ0x0c4hIIK0BbfDuM1PZ745pSb99zfF2849a4w++sy08cOkGSdk2beWnDRGHTphI9D3XvBhpo5aX7IgfSznTSukE/g+OQTZxVNEaMJUa1/y+bzoys3rnQlsM0a+uVD22dgrPvBsG8OxodKVoPBbvGbDTqF7aD9SjpSpyaqUl0DqbBzSeW/EitXcxKGhMAjabuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kJ+vfTA8UuI+2L8ndD+Fg7xLfOpZn5KB73w8Hx9aNWg=;
 b=ZbhYF7FpER/HOQmIN6UV4fiPyWWt8v9i7fiYyjOuSbOsFQIzQMF94HuY70nCGLoJpw0t8y0VK8py1np4k2SUhgNwZjsavHNhadh/1yq5CoO00XiTrg7MH+exP2grdu15UgZG9IyjksEZ5roBEmUhMFqDDvltO93RrsoTr0bLclT2vak2DSp/7UNK5grUY1gM2hHqJ+HJlkPCa4k/9N3gsaZGMr/dyEnbSNspPrl8ymZ7gpf3oICBFspel73EA+mAZbNXLuRDk/ceBFAuwH6Upv6z68fghn+FEGV8UiKQR2rUySHIEDHWqkAdQWS6qscCSEmvjQGWFxlYQE1jVeiIng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kJ+vfTA8UuI+2L8ndD+Fg7xLfOpZn5KB73w8Hx9aNWg=;
 b=gpYP8IeKWH1+sPjtkELKkPjn2HOGX6E2Il+CrlKKkdVO16nRnoDhkiXjWAv89viRV2zaWa5WT+1z4L3aBvV4NhtZHCPVhjStiRSgFt8KWh2VTYleCGU/i0tezl1GOT+g/dDNAK01xrNT9CoJBmH8r56eNkuRAbBK0MUZ1Ylyem3lWPAyqpGOYvJhs1K9kT1zPG8HubLrUyZ31ZWqWGl2xtRlGZ0HQM2vqlQMd2p5WqakVflsp8T/CEGNQmqWZzlHKP1Dlzhm/2gg7VLuly62USCdm2t4L5vKq6qZE3LWRyvIK0+YrMcJ/UIKP/zS9p7NlxEzvhpg4cg8Vzbp315IEQ==
Received: from AT6PR02MB541127.namprd02.prod.outlook.com
 (2603:10b6:170:10f::24) by SN4PR02MB11788.namprd02.prod.outlook.com
 (2603:10b6:806:210::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 05:27:11 +0000
Received: from AT6PR02MB541127.namprd02.prod.outlook.com
 ([fe80::2d3e:3092:f4e1:d3bb]) by AT6PR02MB541127.namprd02.prod.outlook.com
 ([fe80::2d3e:3092:f4e1:d3bb%5]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 05:27:10 +0000
From: Abhisek Panda <abhisek.panda1@nutanix.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-block@nongnu.org"
 <qemu-block@nongnu.org>, "den@openvz.org" <den@openvz.org>,
 "jsnow@redhat.com" <jsnow@redhat.com>, Mark Cave-Ayland
 <mark.caveayland@nutanix.com>
CC: andychiu <andychiu@synology.com>, "Michael S . Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
Thread-Topic: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
Thread-Index: AQHda1T9Z2X+5pkzXkKh8Czd5JOwKLdnQSQA
Date: Mon, 21 Dec 2026 05:27:10 +0000
Message-ID: <736CBD4E-62BD-42E5-866F-9BC93CF7BB4F@nutanix.com>
References: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
In-Reply-To: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR02MB541127:EE_|SN4PR02MB11788:EE_
x-ms-office365-filtering-correlation-id: 9f092f80-d1fb-49d8-ff51-08df5f23101a
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: HTL8V5vRXI3zfYTa+bt7QawUpkdloI81f+B9+CA1V1KRQM98ac8vRlVmbBYrRdmyXfR/Qpipcl6e/29sHYTjlT7mKNt7OdG3FgjgVKuqv52Zxlbq4YbF4hgLmemHfyzWgch6XE+ql67tWP/kpYmX+BxEy4dk3KJJ2QRveu6P9AFLoAMOkzw77g2rXglC2N0lNp3Ltvg97NHLyBwIxzUx1HVXPQGNAtRSpFEO87WCDvqfbgF1TMdB+G5eJr6Cg3txEe3TpulsmWeh733c3lTPufVEauBoF+g09ND4RgIKID9HBBi/pvW/RfUNWiKrSOw1kf54Acj/sNgzLDmoRf4V+f9J33ttu215X9oz7Yag3EkmJGiusOdXO8CVUDobFGdfNrVZn1n0+sEEcmjC97cwe4s4l4182MlfSKoID3Ysw0jQHL8Vo/nwu11Aj3LO+Ouw8nfCWVBL8vXfr9BLaeQ4TgJHx/io1GQzzizdF2nW4iy41JYP5WuFdBWziJzLJAiHoXu5sMNmAKf6KeFovBz+9qmZLkCuB7BxFvFOhbb8b1R+v6/2H9h/ddlu7+xKaLpdh1hiyp87vGnKfszwSkmyhfKjW1s4yErpOCpvlEG367bKSxhzN0yleAj4STL1p7zOgSKU9VqMF56pM4iRKr80yax+G5P93ldfOUuDbTYAjlc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR02MB541127.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261026140227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RXpheVduZzVXNVJiU2dTaW5LdjhZdmZhbUNPbEVWemYySzdxeWwzM0ExaW05?=
 =?utf-8?B?eWxyYUc4T056Y3FBOTA4Zk5XS0o1NEdocU4zc2VLZ0hhd2JNcXlXZGR0bFla?=
 =?utf-8?B?ZDd6NkVaOWhPY2p3SHJRNk42aHZpZTN3Nnp0T2pGSkNoMWFZbGR4N1A0azZL?=
 =?utf-8?B?cG83SnNYQVIvVVgyN1liZ3R2VGpJM0NDOXdQUVNuR2FEeWx1SVl1VjRtS1p2?=
 =?utf-8?B?VXJscHNUOTB0UXo5M3luRnh3bmdKVGlNb0trTFpua2NoL3B1ZHNKVHhWdWVo?=
 =?utf-8?B?SlllSEZzMXJEa3h3VWpNcEY4SmdHbzZBV3NQQ1AxUXk0QzhRc0tTSU1LQ1FB?=
 =?utf-8?B?dGNuRzV5YzRwTmtUN2gvb3U3dWlZZHhQTldvTEhYQ0JKbHdyMDhKWitTUXpx?=
 =?utf-8?B?VUF0anFLN1pvZVNSYkdmV3ZYY3JycHpOMmJpU0tYZ01XOXFaQUdEWDdEZHJJ?=
 =?utf-8?B?QXl2R21XMjFQSGMzMTVxN1M4aW9kUmRoZDAwajlMR2hZQWhMWEt2WGM5RjJL?=
 =?utf-8?B?T2NUY1RFY1NtWHIySWlZR3I0YTZFc0JkcUFFY29rVXpyUzV5eDBnSTVuTEk5?=
 =?utf-8?B?MGRCN0t3ZXZNOXhoNElYL3ppMmtZU3NPRjA3c3F2cW1XUHBlRGE4djJzbFRS?=
 =?utf-8?B?MS9zU1VNV0hydlBmNUx2U3k4RVJJZE50SlBhWFZrRmhQYzZmRU8waGNCQVAy?=
 =?utf-8?B?b2ZLOWhMMG1ZQklBVXhZME1zVXJhN1FLUjZnSDVHUkRXRnlJOHNXSitzTkF1?=
 =?utf-8?B?bVk1ZDQxUWZRRkVRakRyVW53Y0E0UVFIOEgvZFhEUDZWSk1Yd1IwYWlEUmIz?=
 =?utf-8?B?OEo2aWhZSzdiekJQNU9DWmFWdmZhQmE3NmowamtCd29GaFNLbERBa3hKZDBk?=
 =?utf-8?B?VU1NZUcyN0dpMDJNQnE3L2E5SkNrd1RmamRIVHQ0KzNZWFg3NE5Pbmc5YnNN?=
 =?utf-8?B?TnNzWCtFeUYwU1h3MVhuSjcxZ1haZlFVVXp5YXB2UEV3SUxGOGw2SjBWdkEy?=
 =?utf-8?B?ZTNaV215NW5xSndsbnVMSjBjbkVQb1NuR0dlaklVUG93NW5RaURtQVBjc2wz?=
 =?utf-8?B?T2pqZFBIbUFZQ0FWTXhXNEZNLzVscVV1bXM1NzB1ZDRpZlJlZEp5WXovajRa?=
 =?utf-8?B?NS9yU1k3TGVOT1NuaVY4MHVJU0U4QXNxTzlIb1M2ZGErRjgyS3JwMVBlSHNM?=
 =?utf-8?B?T2dmVmRkRkkxbWlHREREZ0FNZnhSL3dmRHN1YncxQ0w1SkE1VktTdU9TUFNv?=
 =?utf-8?B?MnlzU3BFellsLzRPUjdhQW04M0dSRjVBQi96RElwOVR1eFBNRjVCUFlGTGZ2?=
 =?utf-8?B?djQwTm9pTzFhOUoybUNlbjJjUHZrRWNhNHZtYTFhQmtnRTIvd2dwdkJKSC9L?=
 =?utf-8?B?MzJ2dUgzR2wydHpCSmhveXR0c29kNmd2K01QUkgvaVYraXhROEdiVU5Cenh0?=
 =?utf-8?B?RlFwUnc0MDdEbG55d3AzdmZGMjF6K1hOTTFwOGt4cFR3VVU1eGdkVzUzNGFN?=
 =?utf-8?B?OHBFY3djYmZFK091QVZHSmdOZ2RjZzRPTkFob2pGZm9LQTJ5NE9JMzcwU29k?=
 =?utf-8?B?a1pIaE1LdnpvMU9JNFM1ODZGRS9CdThFdVE2ZTk1NitQbXR1UEswRTQwN3ZT?=
 =?utf-8?B?QVhUek5lSXVjMVlmakc5ZUtaNTBYRE5JbXo3UWZaVlc0Sm1NVWgvMUtuNm9x?=
 =?utf-8?B?OUhnTXJ4SHZueW03VE8zMXFxL0hVMC9FY0toalhPV29PeFlpOXk2bjY4ZDFW?=
 =?utf-8?B?WGg0VkcvOFpjT1BPNmpRM2ppcTltRFVEdW1YdWNRZ0pyVHU2c1J3NG5QRVpG?=
 =?utf-8?B?TFEzV0VocE5rWkdza05icUxjUmgyRGNTYURrejZodyt1OE54alQwRjFjL1RF?=
 =?utf-8?B?ckdQcE9INU94TDRWUnh6S0cxNzZkemppR1ZtQnB1UmZlaGFVZVlmUHpWNitP?=
 =?utf-8?B?VVEvTFdBbHdnMEdlZzZyR2twamZQQXlTTXlNSGl5MHc3UVpQdHh0MVNhcENi?=
 =?utf-8?B?eTVwb3oxc2dqWUNBT0l1cm5oaDNPZlRBTUdvMk1VeWZvZ0V0VDZkTHBiZU05?=
 =?utf-8?B?cW5BRUo0NEp6eWtjdG02V0NXQWVLc3JvMjltNFdxajJVZit4emVsQ2pnRkwr?=
 =?utf-8?B?em5DN1JTWW5tNW1NcVBBMFc5clk5ZUsySjZDdHZaTUhUanArMGpuc21JaFM4?=
 =?utf-8?B?RFptWUxhL1pEZGs5Wm9MY3NIMUNCakp3UzkvSFpTbWo3bEFkVkZIR2xpYnpt?=
 =?utf-8?B?VmtEMzk2OEw2WkRlOUk2L0czZzdVR2tuaWlUdk9HWFJhNjRheEhnSlpaSVhS?=
 =?utf-8?B?SzVYUk1XU3gxK01aMGp0eXMveHpLSTZjUHJKb3NyVmNSVzJGd29HYUFaWXVx?=
 =?utf-8?Q?dmf9DvVt2bfynBDg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <41DF2C3D8CA9F34EACD58F03823A6BFA@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ocN+s4GfJM4DJFfjDse5LYEWqSsI2y2LlJ0Xkd5hpPlGejaaoGZH9HiJltYAtXbLMs1OUe2j+aX2CQeXluVLniRuoXyCUeHDgc6563MEzi15ZInvkylfIGmgXnYhBLgVAx+b2QcShUiCpdAw2LsyF0Vvu0JesVd1/N/C6af3UxUnvXtf8kIwCP2XSZC6VKiqN7DNe50T+YB6Ybub7auTHQUeZF1GWrfRKYrXFwPLMSiIWboFTslQllLEsm3kvP2DR2xT9S9xXYRb10JSRzpUqX7RGLflNYZJruLLtLMq94iK0izxWtVN1rQSOXWv+ZzUOcg7pkSq497CMj0d5aL65w==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR02MB541127.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f092f80-d1fb-49d8-ff51-08df5f23101a
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 05:27:10.8546 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cm1TShY2O0ZWmwNtpDq24Hn4yqda2xSo/k9vj+rSov1dqHStF9lar8izlUfvYA7t+9yoi7+qrBKJXQkJRolq3iW/Gu/HRL7E+9hSFOux7EE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR02MB11788
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX6Kf19KIzu8RN
 wOjRrNLVUUd5TfQgVpSVBO8Geo8rQJAiawYrp1RylNisF8F1I0QPw6IIW0rYRBI5WcqIErcMeeg
 P4l2pVvsLbC99EfoawB/mQF/gB+vRpM=
X-Proofpoint-GUID: M8GOWoQjihg7mmJj8ObW2jGijjlUasIv
X-Proofpoint-ORIG-GUID: M8GOWoQjihg7mmJj8ObW2jGijjlUasIv
X-Authority-Analysis: v=2.4 cv=Vcxir1p9 c=1 sm=1 tr=0 ts=6b28b8b1 cx=c_pps
 a=eQHPyw/ew0TrMIARq4pImA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22 a=mDV3o1hIAAAA:8
 a=64Cc0HZtAAAA:8 a=LM7KSAFEAAAA:8 a=20KFwNOVAAAA:8 a=6rqHouBjAAAA:8
 a=4DtSZnbbe-7fo3FszpcA:9 a=QEXdDO2ut3YA:10 a=Hx1yvPaMooE3kwe23bt7:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX945/I40+hNwR
 57sOYLUNWOgxVp0AqoKdtSDRgwAWlQjfSQ9nkKWEVlduMIiT27wfhXYE5xXWrvSz7T/nfkYqRCG
 fx5RHL5ECvrNliRYWj7xtjmNJjNPaCEqSc63o+9mXJmnc7IX05WGfKfSOm0FBOQOg2SKQ5qV2HL
 A8/+3pdbwpzHlkeI2wvaRMRhKs8zM3zu+F4hHW0yYIIZ/OsETBVH/gpreAr2Lk9cpRFsLzRgZm4
 22HfVZ9+ahIsQe+NtcMQPpx1lv6kZFaTHXAkZgL/Hf/6KOz5hac23QP1WJdM/KMM5eWl/9ZGP7o
 51fk7mIVSx/ktyPEKz3CnMvv7N+NM6raZK4Okt9m/inT6HrXBV8GmO6owQE+h63ocP3QBOq5fDD
 kY7gp9x/nbX54tR0oQYG1tKjv25gEH7SIamIMD1TElGMdP7tEYULRcGgtmaWFfmLdph/cip8iTM
 TOUknGbNW668eqzGTnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=abhisek.panda1@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+IE9uIDMgTm92IDIwMjYsIGF0IDExOjA04oCvQU0sIEFiaGlzZWsgUGFuZGEgPGFiaGlzZWsu
cGFuZGExQG51dGFuaXguY29tPiB3cm90ZToNCj4gDQo+IFdoZW4gYSBXaW5kb3dzIGd1ZXN0IHB1
dHMgYW4gaWRsZSBTQVRBIGRyaXZlIGludG8gc3RhbmRieSwgaXQgZGlzYWJsZXMNCj4gUENJIGJ1
cyBtYXN0ZXJpbmcgb24gdGhlIEFIQ0kgY29udHJvbGxlciBidXQgZmFpbHMgdG8gY2xlYXIgdGhl
IHBvcnQNCj4gZW5naW5lIGJpdHMgaW4gdGhlIHBvcnQgY29tbWFuZCByZWdpc3Rlci4gRHVyaW5n
IHBvc3QtbWlncmF0aW9uDQo+IGhhbmRsaW5nLCBRRU1VJ3MgYWhjaV9zdGF0ZV9wb3N0X2xvYWQg
ZnVuY3Rpb24gY2hlY2tzIG9ubHkgdGhlc2UgcG9ydA0KPiBlbmdpbmUgYml0cyB0byBkZXRlcm1p
bmUgd2hldGhlciB0byBzdGFydCB0aGUgZW5naW5lcyBhbmQgbWFwIHRoZSBGSVMNCj4gcmVjZWl2
ZSBidWZmZXIgYW5kIENvbW1hbmQgTGlzdCBidWZmZXIuDQo+IA0KPiBCZWNhdXNlIFBDSSBidXMg
bWFzdGVyaW5nIGlzIGRpc2FibGVkLCBETUEgYWNjZXNzIHRvIGd1ZXN0IG1lbW9yeSBpcw0KPiBi
bG9ja2VkLiBUaGUgY29uc2VxdWVuY2VzIG9mIHRoaXMgYWxsb2NhdGlvbiBkZXBlbmQgb24gdGhl
IGJvdW5jZQ0KPiBidWZmZXIgYnVkZ2V0IGludHJvZHVjZWQgaW4gY29tbWl0IDYzN2IwYWExMzkg
KCJzb2Z0bW11OiBTdXBwb3J0DQo+IGNvbmN1cnJlbnQgYm91bmNlIGJ1ZmZlcnMiKSwgd2hlcmUg
ZWFjaCBQQ0kgZGV2aWNlIHJlY2VpdmVzIGEgNCBLaUINCj4gYm91bmNlIGJ1ZmZlciBsaW1pdDoN
Cj4gDQo+IDEuIFNpbGVudCBHdWVzdCBNZW1vcnkgQ29ycnVwdGlvbiAoQnVkZ2V0IE5vdCBFeGNl
ZWRlZCk6DQo+ICAgVG8gc3RhcnQgdGhlIGVuZ2luZSwgUUVNVSBhbGxvY2F0ZXMgMTAyNCBieXRl
cyBmb3IgdGhlIGNvbW1hbmQgbGlzdA0KPiAgIGFuZCAyNTYgYnl0ZXMgZm9yIHRoZSBGSVMgcmVj
ZWl2ZSBidWZmZXIgKDEyODAgYnl0ZXMgdG90YWwpLiBXaXRoDQo+ICAgb25lIG9yIHR3byBhY3Rp
dmUgZHJpdmVzLCBtYXBwaW5nIHJlcXVlc3RzIHN1Y2NlZWQgYnkgYWxsb2NhdGluZw0KPiAgIHBy
aXZhdGUsIHplcm8tZmlsbGVkIGJvdW5jZSBidWZmZXJzLCBhbGxvd2luZyBtaWdyYXRpb24gdG8N
Cj4gICBjb21wbGV0ZSBjbGVhbmx5LiBIb3dldmVyLCB3aGVuIHRoZSBndWVzdCBsYXRlciByZXN1
bWVzIHRoZSBkcml2ZQ0KPiAgIGFuZCBzdG9wcyB0aGUgcG9ydCBlbmdpbmVzLCB1bm1hcHBpbmcg
d3JpdGVzIHRob3NlIGJ1ZmZlcnMNCj4gICBiYWNrIHRvIHRoZSBndWVzdCBtZW1vcnkgcmVnaW9u
cyByZWZlcmVuY2VkIGJ5IFB4Q0xCIGFuZCBQeEZCDQo+ICAgd2l0aCB6ZXJvZXMuIFRoaXMgbGVh
ZHMgdG8gc2lsZW50IGd1ZXN0IG1lbW9yeSBjb3JydXB0aW9uLg0KPiANCj4gMi4gTWlncmF0aW9u
IEZhaWx1cmUgKEJ1ZGdldCBFeGNlZWRlZCk6DQo+ICAgV2hlbiBlbm91Z2ggcG9ydHMgYXJlIGFj
dGl2ZSB0aGUgNCBLaUIgYm91bmNlIGJ1ZmZlciBidWRnZXQgaXMNCj4gICBleGNlZWRlZC4gVGhl
IG1hcHBpbmcgY2FsbCBmYWlscyAoZS5nLiwgImJhZCBGSVMgcmVjZWl2ZQ0KPiAgIGJ1ZmZlciBh
ZGRyZXNzIikgYW5kIHRoZSBkZXN0aW5hdGlvbiBRRU1VIGFib3J0cyBtaWdyYXRpb24uDQo+IA0K
PiBUbyByZXNvbHZlIHRoaXMgaXNzdWUsIHNraXAgcG9ydCBlbmdpbmUgc3RhcnR1cCBpbg0KPiBh
aGNpX3N0YXRlX3Bvc3RfbG9hZCgpIGlmIFBDSSBidXMgbWFzdGVyaW5nIGlzIGRpc2FibGVkLiBX
aGVuIFdpbmRvd3MNCj4gMTAgcmUtZW5hYmxlcyBidXMgbWFzdGVyaW5nIHRvIGFjY2VzcyB0aGUg
aWRsZSBkcml2ZSwgdHJhY2VzDQo+IHNob3cgdGhhdCBpdCBleHBsaWNpdGx5IHJlc3RvcmVzIHRo
ZSBzdGF0ZTogaXQgc2V0cyB0aGUgQnVzIE1hc3RlciBiaXQsDQo+IHJld3JpdGVzIFB4Q0xCIGFu
ZCBQeEZCLCB0b2dnbGVzIFB4Q01EIHRvIHJlc3RhcnQgdGhlIGVuZ2luZSwgYW5kIGlzc3Vlcw0K
PiBhIENPTVJFU0VULiBXaW5kb3dzIDcgZG9lcyBub3QgaGl0IHRoaXMgcGF0aCBiZWNhdXNlIGl0
IGRvZXMgbm90IGRpc2FibGUNCj4gYnVzIG1hc3RlcmluZyBkdXJpbmcgc3RhbmRieS4NCj4gDQo+
IFJlcG9ydGVkLWJ5OiBhbmR5Y2hpdSA8YW5keWNoaXVAc3lub2xvZ3kuY29tPg0KPiBTdWdnZXN0
ZWQtYnk6IE1pY2hhZWwgUy4gVHNpcmtpbiA8bXN0QHJlZGhhdC5jb20+DQo+IFN1Z2dlc3RlZC1i
eTogSm9obiBTbm93IDxqc25vd0ByZWRoYXQuY29tPg0KPiBMaW5rOiBodHRwczovL2xpc3RzLmdu
dS5vcmcvYXJjaGl2ZS9odG1sL3FlbXUtZGV2ZWwvMjAxOS0wOS9tc2cwMTU0NC5odG1sDQo+IFNp
Z25lZC1vZmYtYnk6IEFiaGlzZWsgUGFuZGEgPGFiaGlzZWsucGFuZGExQG51dGFuaXguY29tPg0K
PiBUZXN0ZWQtYnk6IERlbmlzIFYuIEx1bmV2IDxkZW5Ab3BlbnZ6Lm9yZz4NCj4gUmV2aWV3ZWQt
Ynk6IERlbmlzIFYuIEx1bmV2IDxkZW5Ab3BlbnZ6Lm9yZz4NCj4gLS0tDQo+IGh3L2lkZS9haGNp
LmMgICAgICAgICB8IDE3ICsrKysrKysrKysrKysrLS0tDQo+IGh3L2lkZS9pY2guYyAgICAgICAg
ICB8ICA4ICsrKysrKysrDQo+IGluY2x1ZGUvaHcvaWRlL2FoY2kuaCB8ICAxICsNCj4gMyBmaWxl
cyBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAt
LWdpdCBhL2h3L2lkZS9haGNpLmMgYi9ody9pZGUvYWhjaS5jDQo+IGluZGV4IDg2ZjYyOTdkYzku
LjVmODQyZWZmMTMgMTAwNjQ0DQo+IC0tLSBhL2h3L2lkZS9haGNpLmMNCj4gKysrIGIvaHcvaWRl
L2FoY2kuYw0KPiBAQCAtMTcyLDYgKzE3MiwxMSBAQCBzdGF0aWMgdWludDMyX3QgYWhjaV9wb3J0
X3JlYWQoQUhDSVN0YXRlICpzLCBpbnQgcG9ydCwgaW50IG9mZnNldCkNCj4gICAgIHJldHVybiB2
YWw7DQo+IH0NCj4gDQo+ICtzdGF0aWMgaW5saW5lIGludCBhaGNpX2J1c19tYXN0ZXJfZW5hYmxl
ZChBSENJU3RhdGUgKnMpDQo+ICt7DQo+ICsgICAgcmV0dXJuICFzLT5idXNfbWFzdGVyX2VuYWJs
ZWQgfHwgcy0+YnVzX21hc3Rlcl9lbmFibGVkKHMpOw0KPiArfQ0KPiArDQo+IHN0YXRpYyB2b2lk
IGFoY2lfY2hlY2tfaXJxKEFIQ0lTdGF0ZSAqcykNCj4gew0KPiAgICAgaW50IGk7DQo+IEBAIC0x
NjI1LDYgKzE2MzAsOCBAQCBzdGF0aWMgY29uc3QgSURFRE1BT3BzIGFoY2lfZG1hX29wcyA9IHsN
Cj4gDQo+IHZvaWQgYWhjaV9pbml0KEFIQ0lTdGF0ZSAqcywgRGV2aWNlU3RhdGUgKnFkZXYpDQo+
IHsNCj4gKyAgICBzLT5idXNfbWFzdGVyX2VuYWJsZWQgPSBOVUxMOw0KPiArDQo+ICAgICAvKiBY
WFggQkFSIHNpemUgc2hvdWxkIGJlIDFrLCBidXQgdGhhdCBicmVha3MsIHNvIGJ1bXAgaXQgdG8g
NGsgZm9yIG5vdyAqLw0KPiAgICAgbWVtb3J5X3JlZ2lvbl9pbml0X2lvKCZzLT5tZW0sIE9CSkVD
VChxZGV2KSwgJmFoY2lfbWVtX29wcywgcywNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAi
YWhjaSIsIEFIQ0lfTUVNX0JBUl9TSVpFKTsNCj4gQEAgLTE3OTIsMTAgKzE3OTksMTQgQEAgc3Rh
dGljIGludCBhaGNpX3N0YXRlX3Bvc3RfbG9hZCh2b2lkICpvcGFxdWUsIGludCB2ZXJzaW9uX2lk
KQ0KPiAgICAgICAgICAgICByZXR1cm4gLTE7DQo+ICAgICAgICAgfQ0KPiANCj4gLSAgICAgICAg
LyogQWZ0ZXIgYSBtaWdyYXRlLCB0aGUgRE1BL0ZJUyBlbmdpbmVzIGFyZSAib2ZmIiBhbmQNCj4g
LSAgICAgICAgICogbmVlZCB0byBiZSBjb25kaXRpb25hbGx5IHJlc3RhcnRlZCAqLw0KPiArICAg
ICAgICAvKg0KPiArICAgICAgICAgKiBBZnRlciBhIG1pZ3JhdGUsIHRoZSBETUEvRklTIGVuZ2lu
ZXMgYXJlICJvZmYiIGFuZCBuZWVkIHRvIGJlDQo+ICsgICAgICAgICAqIGNvbmRpdGlvbmFsbHkg
cmVzdGFydGVkLiBJZiBQQ0kgYnVzIG1hc3RlcmluZyBpcyBkaXNhYmxlZCwgbGVhdmUNCj4gKyAg
ICAgICAgICogdGhlIGVuZ2luZXMgc3RvcHBlZCBiZWNhdXNlIERNQSBpcyBpbmFjdGl2ZS4NCj4g
KyAgICAgICAgICovDQo+ICAgICAgICAgcHItPmNtZCAmPSB+KFBPUlRfQ01EX0xJU1RfT04gfCBQ
T1JUX0NNRF9GSVNfT04pOw0KPiAtICAgICAgICBpZiAoYWhjaV9jb25kX3N0YXJ0X2VuZ2luZXMo
YWQpICE9IDApIHsNCj4gKyAgICAgICAgaWYgKGFoY2lfYnVzX21hc3Rlcl9lbmFibGVkKHMpICYm
DQo+ICsgICAgICAgICAgICBhaGNpX2NvbmRfc3RhcnRfZW5naW5lcyhhZCkgIT0gMCkgew0KPiAg
ICAgICAgICAgICByZXR1cm4gLTE7DQo+ICAgICAgICAgfQ0KPiANCj4gZGlmZiAtLWdpdCBhL2h3
L2lkZS9pY2guYyBiL2h3L2lkZS9pY2guYw0KPiBpbmRleCBiMDA5ODdmMDhkLi40NGZkODRkMDRj
IDEwMDY0NA0KPiAtLS0gYS9ody9pZGUvaWNoLmMNCj4gKysrIGIvaHcvaWRlL2ljaC5jDQo+IEBA
IC0xMTAsNiArMTEwLDEzIEBAIHN0YXRpYyB2b2lkIHBjaV9pY2g5X3Jlc2V0KERldmljZVN0YXRl
ICpkZXYpDQo+ICAgICBhaGNpX3Jlc2V0KCZkLT5haGNpKTsNCj4gfQ0KPiANCj4gK3N0YXRpYyBi
b29sIHBjaV9pY2g5X2FoY2lfYnVzX21hc3Rlcl9lbmFibGVkKEFIQ0lTdGF0ZSAqcykNCj4gK3sN
Cj4gKyAgICBBSENJUENJU3RhdGUgKmQgPSBjb250YWluZXJfb2YocywgQUhDSVBDSVN0YXRlLCBh
aGNpKTsNCj4gKw0KPiArICAgIHJldHVybiBQQ0lfREVWSUNFKGQpLT5pc19tYXN0ZXI7DQo+ICt9
DQo+ICsNCj4gc3RhdGljIHZvaWQgcGNpX2ljaDlfYWhjaV9pbml0KE9iamVjdCAqb2JqKQ0KPiB7
DQo+ICAgICBBSENJUENJU3RhdGUgKmQgPSBJQ0g5X0FIQ0kob2JqKTsNCj4gQEAgLTExNyw2ICsx
MjQsNyBAQCBzdGF0aWMgdm9pZCBwY2lfaWNoOV9haGNpX2luaXQoT2JqZWN0ICpvYmopDQo+ICAg
ICBxZW11X2luaXRfaXJxX2NoaWxkKG9iaiwgInVwZGF0ZS1pcnEiLCAmZC0+aXJxLA0KPiAgICAg
ICAgICAgICAgICAgICAgICAgICBwY2lfaWNoOV9haGNpX3VwZGF0ZV9pcnEsIGQsIDApOw0KPiAg
ICAgYWhjaV9pbml0KCZkLT5haGNpLCBERVZJQ0Uob2JqKSk7DQo+ICsgICAgZC0+YWhjaS5idXNf
bWFzdGVyX2VuYWJsZWQgPSBwY2lfaWNoOV9haGNpX2J1c19tYXN0ZXJfZW5hYmxlZDsNCj4gICAg
IGQtPmFoY2kuaXJxID0gJmQtPmlycTsNCj4gfQ0KPiANCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUv
aHcvaWRlL2FoY2kuaCBiL2luY2x1ZGUvaHcvaWRlL2FoY2kuaA0KPiBpbmRleCBjZDA3Yjg3ODEx
Li40MzRhNjQ1N2I1IDEwMDY0NA0KPiAtLS0gYS9pbmNsdWRlL2h3L2lkZS9haGNpLmgNCj4gKysr
IGIvaW5jbHVkZS9ody9pZGUvYWhjaS5oDQo+IEBAIC00Niw2ICs0Niw3IEBAIHR5cGVkZWYgc3Ry
dWN0IEFIQ0lTdGF0ZSB7DQo+ICAgICB1aW50MzJfdCBwb3J0czsNCj4gICAgIHFlbXVfaXJxIGly
cTsNCj4gICAgIEFkZHJlc3NTcGFjZSAqYXM7DQo+ICsgICAgYm9vbCAoKmJ1c19tYXN0ZXJfZW5h
YmxlZCkoc3RydWN0IEFIQ0lTdGF0ZSAqcyk7DQo+IH0gQUhDSVN0YXRlOw0KPiANCj4gDQo+IC0t
IA0KPiAyLjQzLjcNCj4gDQoNCkhpLA0KDQpKdXN0IGEgZ2VudGxlIHBpbmcgb24gdGhpcyB2MyBw
YXRjaC4gU2luY2UgaXQgaGFzIHJlY2VpdmVkDQpSZXZpZXdlZC1ieSBhbmQgVGVzdGVkLWJ5IHRh
Z3MsIHBsZWFzZSBsZXQgbWUga25vdyBpZg0KdGhlcmUgaXMgYW55dGhpbmcgZWxzZSBuZWVkZWQg
ZnJvbSBteSBzaWRlIHRvIGdldCBpdA0KcXVldWVkIGZvciBhIHB1bGwgcmVxdWVzdC4NCg0KVGhh
bmtzIGFuZCB3YXJtIHJlZ2FyZHMNCkFiaGlzZWsgUGFuZGENCg0K

