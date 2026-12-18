Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AF6606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=KHhPYgg+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWsr-0006ZS-BR; Fri, 18 Dec 2026 07:16:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xeWsl-0006Ti-BH; Fri, 18 Dec 2026 07:16:20 -0500
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xeWsj-0002ci-H7; Fri, 18 Dec 2026 07:16:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FXJfca5VZy/KIXMlbfw7Qb0eyh6s/NUCYJjHUqXl7FvjrEpCfOkrwgCrpOOt86ZOftBUuE7Hr1gd7Zi2jiXIlewW37TrFJFJI1GepufN5vYoGyf08ySrDGnAYBekuuOYMlov8DkPX/DZRjzlfxUJNs9xEYC1QKpcGRt8zVqYLCCJb+y9+pSPKTaA3f8kkNBM4pQ3vFPb+oPod4v6em1fFAduBhLO+QFn2YyX9S3AyIH3yXohkod9RymtSQrBnMShQVWxoo0IE4FgVNRlag7h4Ufi3thc50JYgw+fTProbxzRalzeCjG/KekG5CK1Aoq33sT5EqYllQiUisZqXUSoEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cZpKSh3UmkVRpYdHK4c5TG2jwU6YIRCdz0oOZPrDnrI=;
 b=adh07bKHiVkM18l770/Lkwemu8T5Ur4IkPC6OIAGxzll0FHWdt4/CiCPq0INoEBbdZWcRsp6cTUXBTrjitQcS6gQfKYzGNK9p9NYL9PoT02n6jn2T2vEoUxiRUCV9szA9iyOXV2J/knjwvrzm/ybOIxIihgl6NCQu3MFpYSl7BfyrO/6sNS0zPXIYSn69uXZ3bJq/Gzv8nWe1cOvUT5OV8DT2mzEb+x9OlRWc2gx1VPes2E4QwaP58LM1PvBMaiewIByzHnm2OiFVlYdXJoZ7dwfw2A05V0wafnNY51qZ6ZGMW9yAnQEWggGXgHcp+dQIhLYNY8d87Xz+mT2H8h89Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cZpKSh3UmkVRpYdHK4c5TG2jwU6YIRCdz0oOZPrDnrI=;
 b=KHhPYgg+XIfFzveeuh/RtCwYSTTfIuq1AtYhs7ecys2YVCeht49lf2RofB28pidkEl4290/qgEAiGY/EtadLF0dheDfoCUwTdlzIcBSm6mB8No9dw36ZkmHaD32SLxvaX16ID/AaJncnhkVCpvAz+k8jc9qNZeU/gmUquq2PEtnXY3NndcnI1AdyS/kyAkdXMSsi6ZF2xN2PholqQgaHTYbBN6Fe8BXnO5tUNugmqzIl04OdhB43MAhrm1ZHzO3IlwWDPsNee+tGDAat8GbwMoh0FsWcGirp3j1oI4UDLdOX4NZPq9q3tzoZm2XVecJ7NFOXWaMgab4++Gec1Y+HxQ==
Received: from BY3PR18MB4610.namprd18.prod.outlook.com (2603:10b6:a03:3c1::12)
 by SA3PR18MB5601.namprd18.prod.outlook.com (2603:10b6:806:3a1::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:16:11 +0000
Received: from BY3PR18MB4610.namprd18.prod.outlook.com
 ([fe80::3a16:7cd7:36bf:fc1c]) by BY3PR18MB4610.namprd18.prod.outlook.com
 ([fe80::3a16:7cd7:36bf:fc1c%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:16:11 +0000
From: Ratan Lal Dondi <rdondi@axiado.com>
To: "jasowangio@gmail.com" <jasowangio@gmail.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, Kuan-Jui Chiu
 <kchiu@axiado.com>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "clg@redhat.com"
 <clg@redhat.com>, "philmd@linaro.org" <philmd@linaro.org>
Subject: RE: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
Thread-Topic: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
Thread-Index: AQHdd2TPo+h50obnq0SYTgVF+HHpMLdd3K7ggATzuQCAAA4YIA==
Date: Fri, 18 Dec 2026 12:16:11 +0000
Message-ID: <BY3PR18MB46102395EE33D9C44CADFBAAB55C2@BY3PR18MB4610.namprd18.prod.outlook.com>
References: <20261118135631.3563037-1-rdondi@axiado.com>
 <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
 <CAFEAcA9Y4Eo7tajoOaC=1XEf3uP3MOiXoKUW54XKbT5Z5uQS1w@mail.gmail.com>
In-Reply-To: <CAFEAcA9Y4Eo7tajoOaC=1XEf3uP3MOiXoKUW54XKbT5Z5uQS1w@mail.gmail.com>
Accept-Language: en-IN, en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR18MB4610:EE_|SA3PR18MB5601:EE_
x-ms-office365-filtering-correlation-id: 62108ba4-4d4d-4057-c53e-08df5d00b450
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|4143699003|56012099006;
x-microsoft-antispam-message-info: 2xbz5IuR73m5lzTTrWd/bpQDP/bnQwfbmCCBLPeQf9muuYtBGeeUHQdwD/Lms2ArMxeK2IvHc8Ux2qFep0amHLLvSjNDPn7o7slICUZkWRF0PRR8IqPJbc870+zrPfb0ZN3LQc5N7JLXjDGbilgwzaY22k3qJmfyVrEi/eD/dTy4bw6d6kKpKZhvLeh/wwd4pGCS8DMwUpmJAexn0Lf10S8tH3kWjvrtU5tf2viW1NTpYKfDV9n9yxY4Fmd9v3sFIaALPmjFeFE0velTAViO2uAdO/k3fKyws6DWTcOK7Dqs4etJyRLPq/fDCp/yAgMh2ghrnrHvCjMyXiG7UrCDn/3yjABC2fcR013RDsFCOk1fnZxR6dX9vb1i3VKWfIfhk4nt0lSRHOdMW/G9mEcT/x5b1d9byYTIlxO8nBvh9HKV3Hz0kP0jQrYm8wOR/OXV4IpgbIC5EadK2v8tU545FPvDVohSLadE/W1Vgj8gYQQs/KmPfuFx/uvP+LNu30d3sg6boAiUWwwD9KxSxlsaLq5+EosQY2B4vgGeWEJMI+pSkw9RshMIK6sSWnmpBZYx2pSeOroPDckDtjkm8mVpNw2nAjxGqE4bXWaLv/lRvW1qMbZLoyctgKNFQil8lP/pLrpnGKKRbltBtOyo2uKXxngUvPpvHkKk84fgJCX/uE6SJBRGO2WmjzyEwQAnVDy/BUvPf1tzlrPmohH87IcH86hElpV2KxBqPwGbdnY1QM4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY3PR18MB4610.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aFBDbzJBTy8zQ3FvZ1c5aXNlMHZleUJGTml4blZyVnNIOFdsM2VsNm8rbFJr?=
 =?utf-8?B?Q1pBb1hIQ1R5MWlBQnIyTHFIdzZNeFpiWDh6Z1lKQ1FRS3lHRjZ4eTgrN21P?=
 =?utf-8?B?aUhwd0JBTXlMSTFSMUJTK1ZucGllQXRyTVlocnJWYzZJeGdoRzl4blA4eWxv?=
 =?utf-8?B?MUVkODBveHR2WHFIV1dzYUVoOVp0K1VGV3lWQ0syNllSVkl6Q09tNUUyd045?=
 =?utf-8?B?Mk5vdnAzYVA2WFY5RWJMNWcyaFEwLzIvN3J3Wm9tUjhNUVNVdXBCM3ZEQU5G?=
 =?utf-8?B?T3BKU2VuM0ZJZzlHaVFGR1I0SVRpYTQvOVgzMnhJTm50akp0TXhiWlhzTXBl?=
 =?utf-8?B?bW03T1pJQkZUdFBaSDcwRWtLU0hjdDVFMkwwZ3Y1YkRtMHlMczMvZ0h2MHhR?=
 =?utf-8?B?NWVUeThyMWphaEMyM29IcmZBSWxhSHB1M0dKcm9qR25zRXcvWmI1S0JjbjBk?=
 =?utf-8?B?TFlsQzB0Tms1UkIxTGZTc0JhQWovRE5kRTZYL3liMjkrME42UDJleWs3NHd0?=
 =?utf-8?B?QU9nTy9idTFzdS9pU2RoK3VISFFzT0JSb1VPT281SU9iOTJRSlRVQ3hoZFlT?=
 =?utf-8?B?R2c5K01VRFhZUTdoYkdtdnQ1dmdDWlo4b1N6NW9oQXBvTEpvYUF6SVVzQnhU?=
 =?utf-8?B?MGp5SEptZE9ZbmJQWXVORStKNGRnOWZHWmV3eGxjWUU5eXlNR1BPZXl1cFFI?=
 =?utf-8?B?SURtNGFpaTJXKzRzbERpN0NLcTNtUWtrZTFjSGg5LzNDVXFtOFNacHVBY2hR?=
 =?utf-8?B?dWxjTDVicDBISnI1S0JadFI0eEV4amFmdUYydFhoY1d3alhnQldaT2d3cFpB?=
 =?utf-8?B?M1BXK0UwaXI2bGgvZHlnZnBuMzBuSGYvTERxV3hBZkxCMURnSzZ6TGlOYzg3?=
 =?utf-8?B?aTN5T3hwQkRIODNseUg3YzdQRlpuYlNTVnRic3RtckpLUi9NRk9yUFZycjZH?=
 =?utf-8?B?am1zZFFSNDF3S0xhb1ZXY05lRkRjTEZ2emZDUVBlanZzVDB3U3dFc05HUXl0?=
 =?utf-8?B?Zzl1ZnBJMks3ZHVDZWp2d3cwQXIxLzZ0T01ONWJtbjl4em5nMHFCUWRpeG9h?=
 =?utf-8?B?RVZ3dDcyL2pqblJVS1grbExnb2RpTmUxZFJpWkNwZ1JsSGh1L3NrcVJoQzdJ?=
 =?utf-8?B?ckR0eGlOdk0rTC9vVHJUUFBtOVErczRac2FMNlU3ZHlydXB4YUw3YkE3b2J2?=
 =?utf-8?B?VGp2ZHh0dzlFOXZJZ2JsbVhpdlRQM00rRlBLWE52OGFITS9tb1lRQW1WeHJL?=
 =?utf-8?B?VFlzZDdKMGM1UDd0dHJEeVB3WjhveDdlTG8yVU5DRlErTHhpN1pSWDZ5aXN0?=
 =?utf-8?B?b3hhbEh4d2NzcGNmMUY4MlEvNVhHY3pkdTVka1R0MXVjbmFTUUlUa21UU0tl?=
 =?utf-8?B?MTBlWERVbk1EeCtEeTBmdUV3aWFVQnlwWlVKWjVoUllKNFloMnFEVUdsS3pY?=
 =?utf-8?B?S1llenJJTWNCQU5BVXBVMXZvNDZFTG9OU0gxY1E4b2hvbnhNUG1GSm9FMXRP?=
 =?utf-8?B?ak02cVhFc0E0T3FMUmdRNk8vV2Z1NlV3dzFRcTIrcmtGaEdMODIzZnR5WS9S?=
 =?utf-8?B?OHpGVEU3dTdHZDFPT2ZFOTVJTE1XZHNMRU40Wlh5eXB2c1lOWFA1aUExUS93?=
 =?utf-8?B?VWhvMDhYWG43MTU0Nit6NjBxLzhNbUQ3MEphNlNRRHAvb1NKU2dsM1ArUFpL?=
 =?utf-8?B?Q2x2UUVIa1p1UE1DUFk2NUFkUTRDY3BhM3h3TEJJcm5PaXZLN3E5dlY0dCtT?=
 =?utf-8?B?M0hRd0daRmZVRlpFWE51c3hIOWM2K0ZZTStYQkxvdDJnR1FOZVBQYXgvemRz?=
 =?utf-8?B?Z0lYVnJQL0hoVlF4VU05MkJDbVVtTjRQU05xOUFpZFZRRDNTVEJpVncvK3dS?=
 =?utf-8?B?SzFWdXFtcUI5TzFrQ0NPSHVtVThSbG95aTNiMzV0ZjVZdlpJQnpmU2xLclEv?=
 =?utf-8?B?SU44endsN3BhczRCZGJhWjhNU2ZIcjgyZjdHV2hMaEV2N2x3MGY5czZMdlh5?=
 =?utf-8?B?NHpwK2krNFhvai9SL3BHQlhDUnFZN0orbi9Id05ZSEVhcC85YlIrM3BCNFAx?=
 =?utf-8?B?TkdPQTB2ejNkSUhqTXN2dE5wOTJaVzd6WWxDSlBIRXNrRk9vK3QxeEx5U2VI?=
 =?utf-8?B?eUtBZmRQQ0ZTYVlvMFBTQThER2Q3ZG5xUHNYNkRSc1BUMStGblpSaUtYTEk4?=
 =?utf-8?B?VlJLWGk0bDY1ZjJWS3Zjb2REY2ZGVmdsOG5lUFdTVTlwTFFyR0E2T05oVzc5?=
 =?utf-8?B?NVRaTHc2UWMxTWJFZXZFb24yV0VKOWo2MWFFMStBNnI2alhCamMrMGFyMzdX?=
 =?utf-8?B?MFExUTFGd2JWV2o1MU1qVjNvZlZiN2crZWt2K1RkVEVnTUVNTSt6SU5CdmZu?=
 =?utf-8?Q?/aumyQzEdxOSu/peYCdONki0avgxOTfUgj7Ik?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR18MB4610.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62108ba4-4d4d-4057-c53e-08df5d00b450
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:16:11.6245 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QFzNYv9249aiXrvxDEskOmtvmp0GEES2uXCsqRkZAajYIuRknJGkGsFeCU6MVKrUTWYra9hVe36c4wDZ6ndRaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR18MB5601
Received-SPF: pass client-ip=2a01:111:f403:c005::5;
 envelope-from=rdondi@axiado.com;
 helo=CO1PR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGV0ZXIsDQpUaGFuayB5b3UgZm9yIGxldHRpbmcgdXMga25vdy4NCg0KSGkgSmFzb24sIEPD
qWRyaWMsIFBoaWxpcHBlLA0KQ291bGQgeW91IHBsZWFzZSBsb29rIGF0IHRoaXMgdjIgc2VyaWVz
IHdoZW4geW91IGhhdmUgYSB0aW1lPw0KDQrigKIgUGF0Y2ggMSBhZGRzIHRoZSBBeGlhZG8gSENQ
IG5ldHdvcmsgZGV2aWNlIG1vZGVsIChody9uZXQpLg0K4oCiIFBhdGNoIDIgd2lyZXMgdGhlIEhD
UCBibG9jayBpbnRvIHRoZSBBWDMwMDAgU29DIChody9hcm0pLg0KDQpPbmNlIHJldmlld2VkLCBQ
ZXRlciBjYW4gY2hlY2sgYW5kIG1lcmdlIHRoZSBzZXJpZXMgdmlhIHRhcmdldC1hcm0uDQoNClRo
YW5rcywNClJhdGFuIExhbA0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZyb206IFBldGVy
IE1heWRlbGwgPHBldGVyLm1heWRlbGxAbGluYXJvLm9yZz4gDQpTZW50OiAxOCBEZWNlbWJlciAy
MDI2IDE2OjM1DQpUbzogUmF0YW4gTGFsIERvbmRpIDxyZG9uZGlAYXhpYWRvLmNvbT4NCkNjOiBq
YXNvd2FuZ2lvQGdtYWlsLmNvbTsgcGJvbnppbmlAcmVkaGF0LmNvbTsgS3Vhbi1KdWkgQ2hpdSA8
a2NoaXVAYXhpYWRvLmNvbT47IHFlbXUtYXJtQG5vbmdudS5vcmc7IHFlbXUtZGV2ZWxAbm9uZ251
Lm9yZw0KU3ViamVjdDogUmU6IFtQQVRDSCB2MiAwLzJdIGh3L25ldDogQWRkIEF4aWFkbyBIQ1Ag
bmV0d29yayBtb2RlbCBmb3IgU09DDQoNCkNBVVRJT046IFRoaXMgZW1haWwgb3JpZ2luYXRlZCBm
cm9tIG91dHNpZGUgb2YgdGhlIG9yZ2FuaXphdGlvbi4gRG8gbm90IGNsaWNrIGxpbmtzIG9yIG9w
ZW4gYXR0YWNobWVudHMgdW5sZXNzIHlvdSByZWNvZ25pemUgdGhlIHNlbmRlciBhbmQga25vdyB0
aGUgY29udGVudCBpcyBzYWZlLg0KDQoNCk9uIFR1ZSwgMTUgRGVjIDIwMjYgYXQgMDc6MzAsIFJh
dGFuIExhbCBEb25kaSA8cmRvbmRpQGF4aWFkby5jb20+IHdyb3RlOg0KPg0KPiBIaSBKYXNvbiwg
UGV0ZXIsDQo+IEdlbnRsZSBwaW5nIG9uIHRoaXMgdjIgc2VyaWVzLg0KPiBDb3VsZCB5b3UgcGxl
YXNlIHRha2UgYSBsb29rIHdoZW4geW91IGhhdmUgYSB0aW1lPw0KPg0KDQpJIGRvIG5vdCBhdCB0
aGlzIHRpbWUgaGF2ZSBlbm91Z2ggYmFuZHdpZHRoIHRvIHJldmlldyBhbnkgcGF0Y2hlcyBpbiB0
aGUgImFkZCBuZXcgQXJtIGJvYXJkIG9yIG5ldyBkZXZpY2UgdG8gYW4gQXJtIGJvYXJkIiBjYXRl
Z29yeS4gV2hlcmUgcGF0Y2hlcyBhcmUgcmV2aWV3ZWQgYnkgc29tZSBvdGhlciBlc3RhYmxpc2hl
ZCBRRU1VIGRldmVsb3BlciBJIGNhbiBtZXJnZSB0aGVtIHZpYSB0YXJnZXQtYXJtLg0KDQotLSBQ
TU0NCg==

