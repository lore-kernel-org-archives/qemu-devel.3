Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52590606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SQKauPhX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY72b-0004aW-1Q; Mon, 30 Nov 2026 14:27:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <skolothumtho@nvidia.com>)
 id 1xY72M-0004X4-MD; Mon, 30 Nov 2026 14:27:43 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <skolothumtho@nvidia.com>)
 id 1xY72K-0005aM-Te; Mon, 30 Nov 2026 14:27:42 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sqf2Or2mh4Yj8+vaJ26CBUqc/LeCNe+NKCZIPAzp26WXl+8kCZ8yhEQFcrt+81FAdkFJTI2r7LXXb/N62oz1KnotBytYk2j7TXrY9ikjsxQqK7yq8FtfE9zNpHUESUiWl47gO4//szuok6aoWixQHPjjHWe8qG1aCEDUZt0nYgghwLisXOuHCa17NcPWJp6OrkIaO245uKw2WYkMtLCmw1sU1a3F5ELbEDYNhtxFGNM1CJuWYvbXtTAb1T2JePZ7ylZ6p23uyYxoK8Zc7byrrUUKhXamfFSYg4HgnS2eTydRSR4R6g2wizBma/u6lSZ4md5oj87C/uqdfffr0GYrzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=egigy2R8wtjUmV6n0ik75a/f0EasHyNL/IrZ9R7WKnY=;
 b=W+7QJZe7Y4anb2IVATP1fyn8j00y5VAQijRCU32Orv0hn36YhIgKA2aXr9CGX0bx99VneCXhNUmwJaqZ9Qkq1NZUJJiiw593Z+OLli1hbNNDS/qbvfHOVqqZaQcbCyy47QWNKM3IgNeR4xRTSC995SBzirh4bUGL1ZroFhr6kQnTgFX4/VRZaxor6I9Hfvq8KYRU40ay0g5F1yPNgEs9d/GdkQHANZSju78wodFC7HSK4ymgIPmrI068Rx1Dqesa7LdhI3C+Pz8ljwBW0HBzQ8yI+yGJ6OtKGPrb2TIy9HvQZEciRoC7Lfw0hlGzpnLm4TasQHaVBRshT7OXR/Ri7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=egigy2R8wtjUmV6n0ik75a/f0EasHyNL/IrZ9R7WKnY=;
 b=SQKauPhXzUIt9uub34xjTUk/7aWMpcKXSwiuROSuShDeNXe9XWF1mz7P3rXYFroW8vJd26d+in4liaVUzAPUvmdX6XQeQ+SEycSrVjtiGDT3GocQs2iiS6BqPjbm2O3VVcPu3Z3XuBn8kj99GRhKqKl+IiRGEZDG+CcDJOlCztRp2pcpUbTUkHQHk1VTY2FjyEUBbiXPDFbsUAkiOjC3FRe6HCFVQFJJpSKIacCYy672WxDLLtEQXyWEKTQY7H+0WwjcLb6nO94gHme2kBZCxzcQ2RxXw6F1AjC+Flv6Ti2hlADYR5k7Jj+WavXOep4zbvyEUwJ7F+8ssUiNZ0igSg==
Received: from LV2PR12MB541025.namprd12.prod.outlook.com
 (2603:10b6:408:3a5::15) by BN5PR12MB9509.namprd12.prod.outlook.com
 (2603:10b6:408:2a8::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:27:21 +0000
Received: from LV2PR12MB541025.namprd12.prod.outlook.com
 ([fe80::d43c:d088:bd97:43ff]) by LV2PR12MB541025.namprd12.prod.outlook.com
 ([fe80::d43c:d088:bd97:43ff%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 19:27:21 +0000
From: Shameer Kolothum Thodi <skolothumtho@nvidia.com>
To: =?utf-8?B?Q8OpZHJpYyBMZSBHb2F0ZXI=?= <clg@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>, Alex Williamson
 <alex@shazbot.org>, Nicolin Chen <nicolinc@nvidia.com>, Eric Auger
 <eric.auger@redhat.com>
Subject: RE: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-buf is
 unavailable
Thread-Topic: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-buf is
 unavailable
Thread-Index: AQHdbf5gMn0Ov+3ktkuShz4KiFYVEbdHHDMAgAAFX1A=
Date: Mon, 30 Nov 2026 19:27:21 +0000
Message-ID: <LV2PR12MB5410252DFFAED76FE8DE32D61EAB4E2@LV2PR12MB541025.namprd12.prod.outlook.com>
References: <20261106145144.1352917-1-clg@redhat.com>
 <8e68a94d-a559-41ae-835d-98c699e583ab@redhat.com>
In-Reply-To: <8e68a94d-a559-41ae-835d-98c699e583ab@redhat.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB541025:EE_|BN5PR12MB9509:EE_
x-ms-office365-filtering-correlation-id: cb62363c-78e0-4f11-7574-08df4f17f47d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261021135927099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|22082099003|18002099003|4143699003|11063799006|261009223027099003;
x-microsoft-antispam-message-info: krsLggBbZRWD23BK1Lxu50GBiC6pQsGztEurxV1T+zJh4zdVIxC2pziYQIUkvgTnyNgVwilTh0djpRtqBUkIfUp0JF94cqNr2RzTcgr8Rhu1tk3hRf9dULAgwGI96NvUlMsfUBJOxT6raO6Tw7S3AO+8vLTNAihBEMhSLOLFrKz/9qBYpHrQzqG2f2RVXliHWY/PKr1xVrkrMe/mALKTcBfZo17XnN+5gijbNlyR8768DFH2HvSzYhWzq8Efzn6ilyZBOB0fntzyW7cNNuxFpBr4AFah0PRnTzrlpqbRpzebbCCx7h9+cp2PKnAqeylzo0kEYl+3lBb0efE03jbIoeguSIzUfBLLr4xjST0vUxd4wm/wmg1nI+8lWQCpsPLNmF10iZRDx9HONbxZ+VDvFKtvp1qSk3TlZgCPBnW9lpA/CXTSt0/QJqLCfyFbJf8VO8Yi8DMI0qJi6KvV05hE1zHY1il5vgTuB5KH2/omvTKZ24Wftk7O0YeQhetzOtHybBJSnV8YTNjY3F8sKHSAWgfRhSHYOb49Mhhk47ps0N+ZvQXI6rsV1p8o8DHUSMogAnhQ1zaM9CAKoVq1ahP2c4UHqF59Yq7mgFUVI5wPMKw34/eMKVvW4Q7MWGof64gnzkL3jCKSsOZpI9dDY+OicHGUT02lGZu2VaswUKMShKyVru3I3eIc6AafAbgb613yddzUlW4tpJq/1z7tEC1MKQMgaV8bQtt4nkunFwpESbU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB541025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(22082099003)(18002099003)(4143699003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M21mMTZVRzRNYTQyWURleE9YOHpwZm9lbXJRVEdqRytNYmxxSlVHTWIzSkF4?=
 =?utf-8?B?ZVFRVWlRalE1SHVEN3BIaTZmVjBNTHlxb2pJOWIxTGduTyt4Q3pTN2pQZ2tQ?=
 =?utf-8?B?ajhHYmxYRG9xL3hxNzJ3bEZTVkgrNFpmY1Q2VnVyVXR5bzhwM1BNMXdxT3Vi?=
 =?utf-8?B?RWVJRzhQVm5xcnNSYTA3cVpUb2xjb0cvVThVMUVXQWtDWFpJUStVRkEyRyta?=
 =?utf-8?B?MHdleTQ3VStoUGNmaEd3czZCeGw5cTNmc1IvSU04M1VESlo5WmFOODNDcU0x?=
 =?utf-8?B?YkpVMjRkRXJXeFcwMTN4b0tzRWFRaEhZV2N5bnhWWGZiakdpNm5tdW5kaVRl?=
 =?utf-8?B?UUlVNmlqVzdJbVVNakFNY2tTTkwza3o5QVhubytYc01hUjZhaGpTbGdrNDUy?=
 =?utf-8?B?MUgycnZzZnM1NTJaekJGVEVnRzZDOElJR3NzZnczS1AxNWRiMTZ6SFBFVm5k?=
 =?utf-8?B?ZlI2VldQRDFDL242VHMxN21Ba2ZoMitaN3NaTy9qWnpEWXlUVnpkamZsQmNh?=
 =?utf-8?B?MFZMVzM3UE5nVnRoK2RiT2E2ZS9SUGZqdTZKVEp1ZFR3V1hFYkVjd0M3Mm9Y?=
 =?utf-8?B?amdBbDd2ZjNWV2ZIV3RjU2NTSUI5SnpOMlJ0ckZmZGlsaTVaU0pkSXoxT3Ja?=
 =?utf-8?B?QnlqTVd6WEdDQlA2L0FvdE9DcjBlWDFPSVBDYWxWOXgzWXRjVHdtTml0R00w?=
 =?utf-8?B?UzFlMXQzMDR2LzJsVEVBMmt3dTk0enpwRGk2cmM2NXhsN25FN0QrTDFLL0dG?=
 =?utf-8?B?SHFLbzFVR2NGMDNvVmdWNEZyQ091ZFNmZHo0NnVWSE00TFBSNU12dHR0eWEr?=
 =?utf-8?B?UEtwenBaN1NqMzV5bVU1WnVWb250aFpxeE9ZVWo1NHVyNHpyMldIRXdhVDFK?=
 =?utf-8?B?MUEvOEdrTXo5NWUzUUpwODZWcExjK1cwdTUzcGZ1dEFjZFdhMlF6eTZGTzR2?=
 =?utf-8?B?TU8zNjNlWTlxUTUzencyVGpPMG5TcUFYd29qclV0UDRyUFBncnlVOTYvVEVs?=
 =?utf-8?B?NS8vMlJOT1VWV1BucE11V2tnVTN5K0d0WUk1NWFyNnh2NGdsUHJwMWcrcDIz?=
 =?utf-8?B?NFRWallIaVArc0M4QTE5WEs2VmtTRjEzSXNiZk5xbHc2cndUUzE0WFI5eGpV?=
 =?utf-8?B?SHlqenpCQU5Qdm1DSE9sS09HSWtxRVVzMU1DUWJodVlaOXpBcG9RL3RXNTY0?=
 =?utf-8?B?OU83Z3VwdjROaE5XcEhJSnZOWngza0VzYWczTy9PNSs3cmRVRDV6clQvaUxT?=
 =?utf-8?B?Mnhsc0xhRVk2dG5RL1FIQklnMlRwOWdIaDZVaEhiZUcrS2VRQnMvNVAwM1FY?=
 =?utf-8?B?NHlsUlhjVXR4YlVCZVp1d0I2aUplWE9tdXAvajd1eklPVUI2MVZuREFPSnMx?=
 =?utf-8?B?clVSRjF4aXk2OTNodmw4L25ZbkVkNEszZjdaRklmVGlTNGludlA0UnY3UVJQ?=
 =?utf-8?B?QjREOW9FaXVLaTBoazJnSlVycGxqaFlyd2Nvc3kxdHc2S1hsV0J2Nmw2dVhx?=
 =?utf-8?B?WlBGb01aTDZSVFJPM2thanFNTVhXK2lDMkFYVjQ1TG1jaEU3R3JPcmhlZ0g1?=
 =?utf-8?B?UlZmU3JzZWU5YkVOa3Y0em9LZXFLVHJPbFhSZFVyWi9IWWxsUzNscWVyRThQ?=
 =?utf-8?B?WEprRDBKK2o0RXVqOWRWVkh5WC9RNE44YUluQjJhZlNCbmNQKytKNGd1ZnBM?=
 =?utf-8?B?ZStiQ3RxbWJLRlg0czEvM21pY3dwT2xjeU9lR0ErVFNXSWhPVnNrYXA4N2hQ?=
 =?utf-8?B?M1pUYjRDS3dYSHUrYTV5RjlLOTBHQ1FOclNEY1F4VjcxWmpaN0pTeDVsY3JB?=
 =?utf-8?B?WU0wb3h1eWlTSUFxYnJ3Qk9ab2JjMGtRaWMzLzBsM3hwVnFxRGpjRTBmZHZ6?=
 =?utf-8?B?VVJ2UGlvcGtyWUd1SnAzV2JiUHpoMy9BajkwUTZiUlRGNXkyM1hDK2IraTRX?=
 =?utf-8?B?VUtQdEVKWmRScUtJazNSTFZoUkRVZk1TUElsNGZUbjQ3NzJGSFMyU0hsSXlj?=
 =?utf-8?B?ZExYOTlZZUQ3OGorV3dRaTRtdWxhcnFTVTRzUUtmMDk3dCtjUllkcDF0Wm5G?=
 =?utf-8?B?V0x1ZUNPZ3V0Wmc5MmlTRW1PcXgrK3lRWUdNTDgxVUlNMjRlalJtL2ZxS3c2?=
 =?utf-8?B?cFZjY1pJOXpHUWtvdjFlQ2lXcVQvaUtIdm5sY21lczJ5cWt1UGJzZUNmeHd0?=
 =?utf-8?B?MDM1MDhiL0FOSkhCMVVWb2t0NkMvSmhjU295SUNiNHhnQWRkcTNvcXhlcjBL?=
 =?utf-8?B?T1B6SFp4M0JJN3dLRFA2d1J0aFlONEt6eUtyTEF2eXJWV1lORTBNY00wTTF5?=
 =?utf-8?B?UjlvVklraEJXT0tHNjJuVUQ3NEZUc2JFam0wZXBMSmxEU0dPeExWZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB541025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb62363c-78e0-4f11-7574-08df4f17f47d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 19:27:21.3992 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HKoi6JBn10t5TDGj6E+NZsLeZIaob9V0EJXTAhgeIqUoAbmeo01oH8bFyOQzhDtDwESnZWZknaW6BWchSpfpgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9509
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=skolothumtho@nvidia.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQ8OpZHJpYyBMZSBHb2F0
ZXIgPGNsZ0ByZWRoYXQuY29tPg0KPiBTZW50OiAzMCBOb3ZlbWJlciAyMDI2IDE4OjU0DQo+IFRv
OiBxZW11LWRldmVsQG5vbmdudS5vcmcNCj4gQ2M6IHFlbXUtYXJtQG5vbmdudS5vcmc7IEFsZXgg
V2lsbGlhbXNvbiA8YWxleEBzaGF6Ym90Lm9yZz47IFNoYW1lZXINCj4gS29sb3RodW0gVGhvZGkg
PHNrb2xvdGh1bXRob0BudmlkaWEuY29tPjsgTmljb2xpbiBDaGVuDQo+IDxuaWNvbGluY0Budmlk
aWEuY29tPjsgRXJpYyBBdWdlciA8ZXJpYy5hdWdlckByZWRoYXQuY29tPg0KPiBTdWJqZWN0OiBS
ZTogW1BBVENIXSB2ZmlvL3JlZ2lvbjogU2tpcCBJT01NVSBtYXBwaW5nIGZvciBCQVJzIHdoZW4g
ZG1hLQ0KPiBidWYgaXMgdW5hdmFpbGFibGUNCj4gDQo+IEV4dGVybmFsIGVtYWlsOiBVc2UgY2F1
dGlvbiBvcGVuaW5nIGxpbmtzIG9yIGF0dGFjaG1lbnRzDQo+IA0KPiANCj4gT24gMTEvNi8yNiAx
NTo1MSwgQ8OpZHJpYyBMZSBHb2F0ZXIgd3JvdGU6DQo+ID4gV2hlbiB0aGUga2VybmVsIGRvZXMg
bm90IHN1cHBvcnQgdGhlIFZGSU9fREVWSUNFX0ZFQVRVUkVfRE1BX0JVRg0KPiA+IGZlYXR1cmUg
KGUuZy4gb2xkIGtlcm5lbCBvciBvdXQtb2YtdHJlZSB2R1BVIGRyaXZlciksDQo+ID4gdmZpb19y
ZWdpb25fY3JlYXRlX2RtYV9idWYoKSByZXR1cm5zIHdpdGggYSB3YXJuaW5nIGFuZCBubyBmZCBp
cw0KPiA+IGFzc2lnbmVkIHRvIHRoZSBCQVIgUkFNQmxvY2tzLiBMYXRlciwgd2hlbiB0aGUgVkZJ
TyBsaXN0ZW5lciB0cmllcw0KPiA+IHRvIERNQS1tYXAgdGhlc2UgQkFSIHJlZ2lvbnMsIHRoZSBp
b21tdWZkIGJhY2tlbmQgZmFsbHMgYmFjayB0bw0KPiA+IElPTU1VX0lPQVNfTUFQIHdpdGggYSB2
YWRkciBwb2ludGluZyBhdCBkZXZpY2UgTU1JTy4gVGhlIGtlcm5lbA0KPiBjYW5ub3QNCj4gPiBw
aW4gZGV2aWNlIG1lbW9yeSBhbmQgZmFpbHMgd2l0aCBFRkFVTFQgb24gYWFyY2g2NCwgcHJvZHVj
aW5nIHRoZXNlDQo+ID4gd2FybmluZ3M6DQo+ID4NCj4gPiAgICBxZW11LWt2bTogd2FybmluZzog
VkZJTyBkbWEtYnVmIG5vdCBzdXBwb3J0ZWQgaW4ga2VybmVsLCB1c2luZyBtbWFwDQo+IGZhbGxi
YWNrLCBQMlAgRE1BIHdpbGwgbm90IHdvcmsNCj4gPiAgICBxZW11LWt2bTogd2FybmluZzogSU9N
TVVfSU9BU19NQVAgZmFpbGVkOiBCYWQgYWRkcmVzcywgUENJIEJBUj8NCj4gPiAgICBxZW11LWt2
bTogd2FybmluZzogdmZpb19jb250YWluZXJfZG1hX21hcCgweGFhYWJiOTYyMWE5MCwNCj4gMHg4
ODQwMDAwMDAwMCwgMHgxMDAwMCwgMHhmZmZlNTAxMDAwMDApID0gLTE0IChCYWQgYWRkcmVzcykN
Cj4gPiAgICBob3N0ZGV2MDogUENJIHBlZXItdG8tcGVlciB0cmFuc2FjdGlvbnMgb24gQkFScyBh
cmUgbm90IHN1cHBvcnRlZC4NCj4gPg0KPiA+IG1lbW9yeV9yZWdpb25fc2V0X3NraXBfaW9tbXVf
bWFwKCkgd2FzIHJlY2VudGx5IGludHJvZHVjZWQgYnkgY29tbWl0DQo+ID4gMTFiOTc5OGM3YjUy
ICgibWVtb3J5OiBBbGxvdyBSQU0gZGV2aWNlIHJlZ2lvbnMgdG8gc2tpcCBJT01NVQ0KPiA+IG1h
cHBpbmciKSBmb3IgdGhlIFRlZ3JhIENNRFFWIGNhc2UuIFVzZSBpdCB0byBtYXJrIEJBUiBtbWFw
IHJlZ2lvbnMNCj4gPiB3aGVuIGRtYS1idWYgaXMgdW5hdmFpbGFibGUgc28gdGhlIFZGSU8gbGlz
dGVuZXIgc2tpcHMgdGhlbS4gVGhpcw0KPiA+IGRyb3BzIHRoZSBsYXN0IHRocmVlIG1lc3NhZ2Vz
IGFuZCBjb3ZlcnMgYm90aCB0aGUgaW9tbXVmZCBhbmQgbGVnYWN5DQo+ID4gVHlwZTEgSU9NTVUg
YmFja2VuZHMuDQo+ID4NCj4gPiBDYzogU2hhbWVlciBLb2xvdGh1bSA8c2tvbG90aHVtdGhvQG52
aWRpYS5jb20+DQo+ID4gQ2M6IE5pY29saW4gQ2hlbiA8bmljb2xpbmNAbnZpZGlhLmNvbT4NCj4g
PiBDYzogRXJpYyBBdWdlciA8ZXJpYy5hdWdlckByZWRoYXQuY29tPg0KPiA+IEZpeGVzOiA4Y2Zh
ZjIyNjY4YzcgKCJody92ZmlvL3JlZ2lvbjogQ3JlYXRlIGRtYWJ1ZiBmb3IgUENJIEJBUiBwZXIN
Cj4gcmVnaW9uIikNCg0KQnV0IHRoZSBsYXN0IHRocmVlIHdhcm4gbWVzc2FnZXMgcHJlZGF0ZSA4
Y2ZhZjIyNjY4YzcsIHJpZ2h0Pw0KDQpBbHNvLCAxMWI5Nzk4YzdiNTIgKCJtZW1vcnk6IEFsbG93
IFJBTSBkZXZpY2UgcmVnaW9ucyB0byBza2lwIElPTU1VDQptYXBwaW5nIikgaXMgYSBwcmVyZXF1
aXNpdGUgd2hpY2ggbGFuZGVkIGxhdGVyLg0KDQo+ID4gU2lnbmVkLW9mZi1ieTogQ8OpZHJpYyBM
ZSBHb2F0ZXIgPGNsZ0ByZWRoYXQuY29tPg0KPiA+IC0tLQ0KPiA+ICAgaHcvdmZpby9yZWdpb24u
YyB8IDMgKysrDQo+ID4gICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspDQo+ID4NCj4g
PiBkaWZmIC0tZ2l0IGEvaHcvdmZpby9yZWdpb24uYyBiL2h3L3ZmaW8vcmVnaW9uLmMNCj4gPiBp
bmRleA0KPiA5OTZiYzUyM2VkZmUxMGJkMjU2ZjViMDlkZWM0NWNiNWM5ZjU0M2YwLi40MTQ4ZDBl
YThlMzU0OTZlNGM1YTINCj4gYmY5N2QxZWY2OTc0ZGY3Y2NiYiAxMDA2NDQNCj4gPiAtLS0gYS9o
dy92ZmlvL3JlZ2lvbi5jDQo+ID4gKysrIGIvaHcvdmZpby9yZWdpb24uYw0KPiA+IEBAIC0zNjIs
NiArMzYyLDkgQEAgc3RhdGljIGJvb2wNCj4gdmZpb19yZWdpb25fY3JlYXRlX2RtYV9idWYoVkZJ
T1JlZ2lvbiAqcmVnaW9uLCBFcnJvciAqKmVycnApDQo+ID4gICAgICAgICAgIGlmIChyZXQgPT0g
LUVOT1RUWSkgew0KPiA+ICAgICAgICAgICAgICAgd2Fybl9yZXBvcnRfb25jZSgiVkZJTyBkbWEt
YnVmIG5vdCBzdXBwb3J0ZWQgaW4ga2VybmVsLCAiDQo+ID4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICJ1c2luZyBtbWFwIGZhbGxiYWNrLCBQMlAgRE1BIHdpbGwgbm90IHdvcmsiKTsN
Cj4gPiArICAgICAgICAgICAgZm9yIChpID0gMDsgaSA8IHJlZ2lvbi0+bnJfbW1hcHM7IGkrKykg
ew0KPiA+ICsgICAgICAgICAgICAgICAgbWVtb3J5X3JlZ2lvbl9zZXRfc2tpcF9pb21tdV9tYXAo
JnJlZ2lvbi0+bW1hcHNbaV0ubWVtLA0KPiB0cnVlKTsNCg0KVGhpcyB3aWxsIGFmZmVjdCB0aGUg
bGVnYWN5IFZGSU8gcGF0aCBhcyB3ZWxsIG5vdy4gSSBjYW4ndCByZWNvbGxlY3Qgd2hldGhlcg0K
dGhhdCBoYWQgc3VwcG9ydCBmb3IgbWFwcGluZyB0aGVzZSByZWdpb25zIG9yIG5vdC4gUGxlYXNl
IGNoZWNrLg0KDQpUaGFua3MsDQpTaGFtZWVyDQo=

