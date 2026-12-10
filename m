Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E195606A695
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G7yOgJNM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbb7K-0003Mv-7x; Thu, 10 Dec 2026 05:11:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <skolothumtho@nvidia.com>)
 id 1xbb7I-0003Mc-Jy; Thu, 10 Dec 2026 05:11:12 -0500
Received: from mail-westus3azlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c107::3] helo=PH0PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <skolothumtho@nvidia.com>)
 id 1xbb7G-00010B-Oj; Thu, 10 Dec 2026 05:11:12 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tnhd7v4PJT6Eshj9eFnICT0sTt67wqT3gD9u8/to1dzddgR7BTUTFJXhwHF1Hv3KdN//2j+8/+ciQNAcQ1tTexF8XGJTjsSNth/VDj24oP5G1yXEtwIRyjZIEKRCh4VCEsmC3RjYydFpBBlU7EzWEsKt1l+icieSJ4KfEvH9jj44RDh+dgbpLRQ2JOolhIs999nMrakogrijE/LNgzjJMxDHK7toOVNu5Iv4tDPsPcmjp5lqzlSHRgy7J4HPs32J88gkkUWElNp0r1edF6qB62Wzxiw144pWPdlaGtVdsTLUzo8mb0hp/ruxL7vLsYJ+u3eN/kjIRyOjwRqpKcyaMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ABR6Xxv1Mtt34Y1lRqQp4CuvHPGqov/5k8BTm3HV2s4=;
 b=daANfY+TBXzjtNHuhQ4Fiv89BS8wzeFUPH41iKY4cckAZqd5Bi/EoFsRxZLHobG5j50Vovmaix8dqEhFqc9kudrjCRuT/e0I4ul5+A38iWfgyivTQZFgQZSDEPYUoVDqomtB8p9FVb7Xa1Qiw+Pjve2tGtffDodhkQUE9NSwpYYX6TCZiTQb9uC3ufp2RrezWLHX4WSZjFOAQTRuNKRgUixzD2sl0iGtbUOQoAho5wE6G18dnYq4SKkQBgo1zepS+CiIb/4W4Rm5iM8yphNLanF/9kIrJUQkOZuJ09P36lZEqvcSrYJuSC4d21sjp4Xq8UzFieWgggNwSQwd5uGt9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABR6Xxv1Mtt34Y1lRqQp4CuvHPGqov/5k8BTm3HV2s4=;
 b=G7yOgJNM/Yrs7gl4Z4tCktHrGU2vi4TNjnT7fUwuPDeo2gKskCzB6GhIhWgaYZBBcFQvZMhH02BHcOcSXUsfx1UI2yMYqREeGq6AffQn346zlsdGxX+0/x12UOkTfuoQbjxmr+i3m2CQn1W+hSKCeSGoosjQWCWdmCObLdSVpKzSSHRqlVgEweGmd2wcKJUPEgqirLqTHTR0/1cT32kZxYbHtc3a0lfFOpgyyRFYU8ppi+cuZHWXr8R2+0I3BVxPgzGg8w/GY6CJruY/wjb1latUHomnOVLUjwxomNQmiGGoAB+S7ed60gLofBbeXFAndgfQyftNM7H/W4RaR5AaPA==
Received: from LV2PR12MB541025.namprd12.prod.outlook.com
 (2603:10b6:408:3a5::15) by DS0PR12MB7510.namprd12.prod.outlook.com
 (2603:10b6:8:132::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:11:01 +0000
Received: from LV2PR12MB541025.namprd12.prod.outlook.com
 ([fe80::d43c:d088:bd97:43ff]) by LV2PR12MB541025.namprd12.prod.outlook.com
 ([fe80::d43c:d088:bd97:43ff%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:11:01 +0000
From: Shameer Kolothum Thodi <skolothumtho@nvidia.com>
To: Eric Auger <eauger@redhat.com>, Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>, 
 =?utf-8?B?UGhpbGlwcGUgTWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>,
 "Michael S . Tsirkin" <mst@redhat.com>
CC: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>, Mostafa Saleh <smostafa@google.com>, Chao Liu
 <chao.liu@processmission.com>, Chen Baozi <chenbaozi@phytium.com.cn>, Jim
 MacArthur <jim.macarthur@linaro.org>
Subject: RE: [PATCH v6 31/35] hw/arm/smmuv3: Select sec-sid from PCI property
 and validate SECURE_IMPL
Thread-Topic: [PATCH v6 31/35] hw/arm/smmuv3: Select sec-sid from PCI property
 and validate SECURE_IMPL
Thread-Index: AQHddFJyAdHxjJkVj0SSxoymBufVvrdVF6gAgAEa9VA=
Date: Thu, 10 Dec 2026 10:11:01 +0000
Message-ID: <LV2PR12MB5410252E8A65C54076056C51CCAB542@LV2PR12MB541025.namprd12.prod.outlook.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160722.3629356-1-tangtao1634@phytium.com.cn>
 <78c4a37d-f7c9-46c2-8406-bd7b1b0f33bf@redhat.com>
In-Reply-To: <78c4a37d-f7c9-46c2-8406-bd7b1b0f33bf@redhat.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB541025:EE_|DS0PR12MB7510:EE_
x-ms-office365-filtering-correlation-id: 9a0aed0f-b0ea-4864-f00a-08df56a5e491
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|38070700021|10067099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|18002099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: SlVW1B8/T6EihpPINqRFAdtE/aZf/WS5qdWnGRPHwfpOEBk2AKjsb5JKcW1wEyRDOBnDVx6bypnUJY+eIv4jr2C+2I8HYId4DOpuNHrIXFpe+G61zL9BlpMTvBbOXW+UtBZe2G5bpzCUyaQT1oNGNZDkVqg3ruAvnKDzS3pxjLgkuQsKVP9mQp6O2DkyQ2V8+mqJ7klNxhv67Vk7qBSOapy87bkoqlatxNrq8MYtWiwr62jrJ/8e/n6VtDJEYlt6bUpi6eGSDs+E0fEDiB0gIkLnY1MhaOQquKJFw7w6DrIIEGrDdBNai1l4Wif1dG5bcrCykB4JcLTEOvpnnvySU4AHKgtEQTBIrDV7k/TupHRsdcgAmv+z16fq7hqqsSU4PSLprQJgPHccirAaF2vIkyCRzOoCLIOsGkrrd9jG7IQU7dyo69MHGhp6m0d4TGxuesDAN4m5uYR3eKAal0bOsIgEDgzw1sBIm93WxqdCLjteE9jK3pQfxUgiT/+GHq6QYTNaznU7oQteevrGFhbSgMfoOlYyjFS3Tl1qbUdowjwkhDo9v/BHRyyfcLwKWJSekpGxtppy6X50ewKI3ijLJDsi8sw7MsdBa3riZ97TYlTl6/uuhqDrW4E6ss/4bEEpEuCyK7hvEdXyW6MxXGVPWd/BbVZberkUicVKeC3Pfqa6po03KVywJBIlGQvTkN9JTwk8sBO8B4/zwRVcWE1320GclarqkdIVSLGjupRwCBg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB541025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(38070700021)(10067099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N1FIenBUNEJ6VGg0N3NRUDdhTmMwVE5hT2dsZjNqbXZzSzJGUXRiNmlKZG5M?=
 =?utf-8?B?STVMdGkyWXpMdkdlbkRKWkNNak1ONllieUY2cGc4cTh4RnpYV1VIbEVSeDB5?=
 =?utf-8?B?bUtGUWovdzkwZUxuMnJzL1VqTGtySlhMOTE4MWlxUjFxckN1SjJmMWNIS3Jw?=
 =?utf-8?B?SFcvL1FGVmdoc05scGJPWDZwQWdGd09VeXNpdmlWd2k4Z056b2tMeS9nSEYy?=
 =?utf-8?B?YVo2R3cyNnZZYVhBa09RN3o1eC9Jakk5eXBXNDVLVk9tVkdZSXdMV216QjhE?=
 =?utf-8?B?OUtkajBaOHZCbWpyRzE5MFpVRlFuT09KbWJ6dUFKMmJsaVBGTmcvUUFQcTgr?=
 =?utf-8?B?NXBhWHNMaWY4UVozMWJqbWd6TXh6YThnWWZFNHd1alNGcnhkTFQ2NCs2Snp6?=
 =?utf-8?B?aDdQekFCT1lkS21CY29DYUJwaUlMZ1huWHAreDFLV1pCYTBWSCtFME0xSE5Z?=
 =?utf-8?B?NitjcmtIMlVwN3lYZ0JKbFBhUXhDNVI4WEJsRk1Mc0tXN2FtMU56ekJZak5Q?=
 =?utf-8?B?UjB2c1o1MEJaTDA3bkVxT3dadCtvdThpMDhlNkErRjZ6QU5BeXN4SEFNWmVp?=
 =?utf-8?B?bE9FdiszSjhaV0ZLejJSc2wyUjJxTVNwM0VwS1Mza1hibzFrb0ljWm96TEJZ?=
 =?utf-8?B?UWVCRHB5dnNGUHlOSUhHY1luMklOT1haUjFMYU9FbWR5ZmlkN0FHanBwZEcv?=
 =?utf-8?B?S3VYMmpkd0tVNGZYS3VESm5RTTd1b25MT1cybWo0QTFJbjdJWGFOYmxEY0ZG?=
 =?utf-8?B?dTZyVWpnQWVEUWpyUGlBOTJjK3k1aGdqNmM0eEtoZ1VMZjIvTTBRRjh5R2hX?=
 =?utf-8?B?UlczZ3ZaRlJET2gzSzJjUWZDUXpCRE5Ua0g2TzN5QUpTb1VaQmRGK0duRHNC?=
 =?utf-8?B?M3VRQ3dHTHhGSmlSZXMrYUVDMEIrdG8wR1pGL1BnZWJDK2VSdHRxcEszK1F5?=
 =?utf-8?B?b21iUG5wQ1pJeHlFd0FuTExHbjNFTmF1OG03K2F1QloxU2hHY2VHaWE3UXpw?=
 =?utf-8?B?TUN1UktmdlNub1RHMzhBZGhaS0hVajk2ajZVL2IxcXVoVitGaGk3cTBFTms2?=
 =?utf-8?B?ekduS29zY292V3V6dFhmeCs0d1BRa3o4M2Y2UERLMkRjNUZ1dkV3NkNpRjVi?=
 =?utf-8?B?NW1nMTZHak1xSkM4eXA0dDdXRmltK2FHb1RBakdkbUhQd0dYTEdXT2c1MDBw?=
 =?utf-8?B?aHJ3MjhwWi83UzhZcFlJdGlIOFRaMXp2OEhNMXNLZXNRYjdaYk1xVU9pTzVa?=
 =?utf-8?B?bEh4b3Exb21HSnBMZkpXVUhHeEVuZmc3Sm9SMkppMGVLbUlIY3ZyRUxhQjlh?=
 =?utf-8?B?a0JxbitYYkNkOUtuZGtBT0dldjVWMElIZE1sbVVSMDlaYXh6R0VpcjZ3UnQv?=
 =?utf-8?B?M1dGMk14dmpKbUhwOWFscytIbGQ0R2FTRE1YY1FpY2NuZnNyLzJsUFFVM1Rs?=
 =?utf-8?B?SlFOemxPa0V0SE9mVUllcGFJNm5nQWxpZjg1cEx4Z25NTmIrSFlZZjRRRkZk?=
 =?utf-8?B?M0JFZkU5U0V4V2JkYlpja0tJMENmZ1pTNlRPUndyWksvREp3K2N5Y0pnc0tm?=
 =?utf-8?B?MndKSWgwRmZhQS8xamE0WlU2OElHdzVQOXhmcDFCbjBIcnlyV3ZRYXRJeEpn?=
 =?utf-8?B?VStzOHBtUS94RzJzRFFNVXJYemlnVVNHZzdMLytDQkY1dGgvT1dPRmhYcjY2?=
 =?utf-8?B?bTNza29GM3VheWIrQ0p0elBXRmJVUzdaVVc2dWRheHNKRGJEWkRHVDBIbC9r?=
 =?utf-8?B?SmRiQ1dwV1VpUUxBMTZrMXFJakxlMzRhYkRUL2huU0Y5dG9BYVZpRjVNZ1hI?=
 =?utf-8?B?Y3ZmdlBSZVdicDcvRmpZZndyTHJHZ2JLM1VJaWs1UGUvaGhmU2dGY0VyTEhY?=
 =?utf-8?B?ckxTcUozREcreEVxUHlqSnRVVU1SS0dJeGRBcFhvcGNrSmZYeWhLTWxtcEQ4?=
 =?utf-8?B?TS9PZElnN1ZScTF4SEFNUFJ1S0Erc21JNTJoM2tRN2lsN01HSzRMNFluK0pv?=
 =?utf-8?B?QkRaYndjTTR4Q2VSN0gzSlNLdHNQaHkza0lQaGIvc2tMcEVLbGQvL0Z0K3VE?=
 =?utf-8?B?Q1FDdk5qbWxyaFJDVTZlK3lPVkQzOXpqbkYrVGJoNlBUMDJLYmFlQWRkRmJB?=
 =?utf-8?B?WG1xNXZHMGdPbWRTdmlNaFNpUFhhb2ZmTTNLWW9nQnlsZlFNaUY5UHpIZDlu?=
 =?utf-8?B?MGlLMEZiZXZjSjQ3QmhnVzA3U0ZKcGI3YVFzSkEzVGhyS0dVQzk1K1dkYW96?=
 =?utf-8?B?Ny9uUGhrWVp1MFRDMW9XbVF1aHA2a2ZONTBoUVdBMXBuNEpYOUZEVjVwSjJ2?=
 =?utf-8?B?NC9jWkZxMGhhNXIzczBvTFZPbCtXaTExNXhTekFGV2FtcUhFTDM1dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB541025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a0aed0f-b0ea-4864-f00a-08df56a5e491
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:11:01.4113 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pLHuq1OgzVDntR0qR20dPC7Bv3j6tuk2pWljnTosleyEFG2JxA6jFk4VnwsJgq7mgkmJj5VVoqS249EU+581xA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7510
Received-SPF: pass client-ip=2a01:111:f403:c107::3;
 envelope-from=skolothumtho@nvidia.com;
 helo=PH0PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRXJpYyBBdWdlciA8ZWF1
Z2VyQHJlZGhhdC5jb20+DQo+IFNlbnQ6IDA5IERlY2VtYmVyIDIwMjYgMTc6MTANCj4gVG86IFRh
byBUYW5nIDx0YW5ndGFvMTYzNEBwaHl0aXVtLmNvbS5jbj47IFBldGVyIE1heWRlbGwNCj4gPHBl
dGVyLm1heWRlbGxAbGluYXJvLm9yZz47IEVyaWMgQXVnZXIgPGVyaWMuYXVnZXJAcmVkaGF0LmNv
bT47IFBoaWxpcHBlDQo+IE1hdGhpZXUtRGF1ZMOpIDxwaGlsbWRAb3NzLnF1YWxjb21tLmNvbT47
IE1pY2hhZWwgUyAuIFRzaXJraW4NCj4gPG1zdEByZWRoYXQuY29tPjsgU2hhbWVlciBLb2xvdGh1
bSBUaG9kaSA8c2tvbG90aHVtdGhvQG52aWRpYS5jb20+DQo+IENjOiBQaWVycmljayBCb3V2aWVy
IDxwaWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+OyBxZW11LQ0KPiBkZXZlbEBub25n
bnUub3JnOyBxZW11LWFybUBub25nbnUub3JnOyBNb3N0YWZhIFNhbGVoDQo+IDxzbW9zdGFmYUBn
b29nbGUuY29tPjsgQ2hhbyBMaXUgPGNoYW8ubGl1QHByb2Nlc3NtaXNzaW9uLmNvbT47IENoZW4N
Cj4gQmFvemkgPGNoZW5iYW96aUBwaHl0aXVtLmNvbS5jbj47IEppbSBNYWNBcnRodXINCj4gPGpp
bS5tYWNhcnRodXJAbGluYXJvLm9yZz4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NiAzMS8zNV0g
aHcvYXJtL3NtbXV2MzogU2VsZWN0IHNlYy1zaWQgZnJvbSBQQ0kNCj4gcHJvcGVydHkgYW5kIHZh
bGlkYXRlIFNFQ1VSRV9JTVBMDQo+IA0KPiBFeHRlcm5hbCBlbWFpbDogVXNlIGNhdXRpb24gb3Bl
bmluZyBsaW5rcyBvciBhdHRhY2htZW50cw0KDQpbLi4uXQ0KDQo+ID4gKw0KPiA+ICsgICAgc2Rl
di0+c2VjX3NpZCA9IHNtbXVfcGFyc2VfcGNpX3NlY19zaWQocGRldik7DQo+ID4gKyAgICAvKiBB
bHNvIGNoZWNrIGRldmljZXMgcmVhbGl6ZWQgYmVmb3JlIHRoZSBTTU1VIHdhcyBhdHRhY2hlZC4g
Ki8NCj4gDQo+IElmIEkgdW5kZXJzdGFuZCBjb3JyZWN0bHkgdGhpcyBjaGVjayBpcyBpbiBjYXNl
IGRldmljZXMgYXJlIHJlZ2lzdGVyZWQgQkVGT1JFDQo+IHRoZSBzbW11IGlzIGF0dGFjaGVkLCB3
aGljaCBjYW4gaGFwcGVuIHdpdGggdXNlciBjcmVhdGFibGUgc21tdXYzLWRldmljZS4NCj4gc291
bmRzIHRvIG1lIHRoYXQgdGhlIHBjaSBzdWJzeXN0ZW0gc2hvdWxkIHJhdGhlciBjYWxsDQo+IHN1
cHBvcnRzX2FkZHJlc3Nfc3BhY2UoKSBpbiB0aGF0IHNpdHVhdGlvbiB0b28gaW5zdGVhZCBvZiBo
YWNraW5nIHRoZSBjaGVjayBpbg0KPiB0aGUgU01NVSBkaXJlY3RpbHkuDQo+IEFkZGluZyBTaGFt
ZWVyIGluIFRPLg0KDQpZZXMsIHRoYXQgbG9va3MgbGlrZSBhIHBvc3NpYmlsaXR5LiBBIFBDSSBk
ZXZpY2UgY2FuIHJlZ2lzdGVyIGJlZm9yZSBhIHVzZXINCmNyZWF0ZWQgU01NVXYzIGlzIGF0dGFj
aGVkIHRvIGl0cyBidXMsIHNvIFBDSSBza2lwcyBzdXBwb3J0c19hZGRyZXNzX3NwYWNlKCkNCmZv
ciB0aGF0IGRldmljZS4NCg0KRnJvbSBhIHF1aWNrIGxvb2ssIHBjaV9zZXR1cF9pb21tdV9wZXJf
YnVzKCkgbWlnaHQgYmUgYSBnb29kIHBsYWNlIHRvDQpoYW5kbGUgdGhpcy4gT25jZSB0aGUgSU9N
TVUgb3BzIGFyZSBpbnN0YWxsZWQsIFBDSSBjb3VsZCB3YWxrIHRoZSBidXMNCmFuZCBpdHMgY2hp
bGRyZW4sIGNhbGwgc3VwcG9ydHNfYWRkcmVzc19zcGFjZSgpIGZvciBkZXZpY2VzIHJvdXRlZA0K
dGhyb3VnaCB0aGF0IElPTU1VLCBhbmQgZmFpbCB0aGUgYXR0YWNoIGlmIGFueSBhcmUgaW5jb21w
YXRpYmxlLg0KDQpUaGFua3MsDQpTaGFtZWVyDQo=

