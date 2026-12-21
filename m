Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C196C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=jpi7Dobj;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Wn+pCexF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfaiZ-0004Z3-Ic; Mon, 21 Dec 2026 05:34:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfaiO-0004Xq-Az; Mon, 21 Dec 2026 05:34:01 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfaiJ-0001fh-RA; Mon, 21 Dec 2026 05:33:59 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7p8Zd2104654; Mon, 21 Dec 2026 02:33:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Xe0hciEnGANFPiIJZraQze+//UhwGCHzUpyCmVEFd
 UI=; b=jpi7DobjuZk0oirfQaKjZbLEkzZSJ2FvbCBGqHKjrGl15z4EIuCdejkzi
 GBcQOSmwx0xMGkcMhXwLlTz1m1awsi4M2inUiercbct4jiZMzxaG4flMlaBm+j+j
 sN9HRkndSNmef9dKoz+EJYwJZpg1ekf5j5K+v38irH7NBMAndtbkU71YytcNHnPg
 Rx01dreNMOdqZY5nvQjGDG234hK6tPy5oCbyXt9i0HTI8Wf4cjh156/AjqsZJKmJ
 u/4YNTzFJX3RCvyO4KxR8yzhXDukCWRITm306ZRTLEHIRboZ78v1Jm/Ke4IUspHR
 8sM7TTjY01Qmw2Yymkq1vKd9WV52g==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023137.outbound.protection.outlook.com
 [40.93.201.137])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jntb3as31-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 02:33:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gDbztJ91OZdzOCR3qutrNo7f/42KPwHReZ6pUlDQG0Io1FGx1MY3CoSj3XMzp+/mNFcOCaia9Yi0sDq5OcfgJVALF2IrKLtDf8dMeN9/6Ugrxb5C0aiX0PosZNoRRFmhBbj9ZOdwHh0ViZX6fW4j9MZJgaPNgzowKGZMU1jtQbhQZuqgxq767tKMH/hLqpJ47PTZZxg9hQReiPB8v5C/9VLl8qiaL9l9uY2457H3gbeWrcBpciFvZP5+Wvkhv1F9U3jJoWrYxJyixEFbAO95PYoQMfcrbb1iCT4xQSuvr8Rvhhti/0PgjLHH4Vi/vTd45FTlT6rKylwBTKTMTMoKGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xe0hciEnGANFPiIJZraQze+//UhwGCHzUpyCmVEFdUI=;
 b=d2gqKlLI3GHjxlkiIbghT9urs0robMQt7gjntSxRW39YEo5T+UD8GRqmVXPMw+AoKJ983cSwa0Ca2/lS5gVr7vNXEOIA+hIRi2TDTASxtA9sJySBXHfiVThzwO1CaeLBM5iRVGouGOEzzv3en8QHl2vFWFuxc1Ix/c1k5hVm+Z31QfK6cX2/OiJ3qYKDrvzwN00DFwGEr+/WYP3dsbj2G10CkC9y8UdddYSIFrS02giU2ocuFHrfWj52bj2fMNlyvIoOfm5nWK48txgR524cdbiV9eL1cLCh3HI/Mj/TPWzSjeZWkoI4z7Yy0VG/ZbZawv8krv7TbHkK0M0cYglHcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xe0hciEnGANFPiIJZraQze+//UhwGCHzUpyCmVEFdUI=;
 b=Wn+pCexFrxKACkh/PS/gA0bYwjnic6RlpVDp+U4cq2WPoWIlJmzwBSvUdkPnEPNcxQov0o0m4it2RQhfZ6qiLgyLjHd3NW3p7H65K6Ew2EruDGd8zkvOjldE/s+0zmq+DIAUSlO39Ahyl7ZrW7AEbVED8qK25zBhQABHVFSt48LOM6/1GNPOkGUaQzem0mzolr8NnYvX0I6tmGHCPh2agvb09jYVp0tgzAOa3AevLur+bvSZxD4e3OIISxmQzetDF6iuu/pxzKzsFFrEOHMcX9NtHZvKHmzOuyACQs9j6xWBJesjikhgs1XooIeZyeZAcGl+r94j1fyS5E4LJN/K9Q==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by PH0PR02MB7637.namprd02.prod.outlook.com (2603:10b6:510:55::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:33:48 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:33:48 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Eric Auger <eauger@redhat.com>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "eric.auger@redhat.com" <eric.auger@redhat.com>, "eric.auger.pro@gmail.com"
 <eric.auger.pro@gmail.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "eblake@redhat.com" <eblake@redhat.com>,
 "zhao1.liu@intel.com" <zhao1.liu@intel.com>, "cohuck@redhat.com"
 <cohuck@redhat.com>, "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "mbawa@redhat.com" <mbawa@redhat.com>, Shaju Abraham
 <shaju.abraham@nutanix.com>, "jsnow@redhat.com" <jsnow@redhat.com>,
 "crosa@redhat.com" <crosa@redhat.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 04/21] target/arm: expose all ID register fields as
 properties
Thread-Topic: [RFC PATCH v5 04/21] target/arm: expose all ID register fields
 as properties
Thread-Index: AQHdhypf/VDeFHqhbU2sGEOQwIL6Srdf5y+AgAd39gA=
Date: Mon, 21 Dec 2026 10:33:48 +0000
Message-ID: <BC3097F8-43D6-4CB3-B84D-C90622B60D71@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-5-khushit.shah@nutanix.com>
 <90f76815-2a63-471e-9844-9e26d797b065@redhat.com>
In-Reply-To: <90f76815-2a63-471e-9844-9e26d797b065@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|PH0PR02MB7637:EE_
x-ms-office365-filtering-correlation-id: fc99564a-ec88-43af-2859-08df5f4de606
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|38070700021|6133799003|22082099003|18002099003|10067099003|3023799007|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261026121527099003|5023799004|56012099006|4143699003;
x-microsoft-antispam-message-info: /8TYFCFCj75ioXmKzGrelhEDv/7QukO1gw/+d3csEUK9BBc0aWlqqA1Lz8QZDpRFU7Z9UJd9Dr1w+YyqHuzg+lVW9gZuvLcIbsdfKLDYDHUGTywe0yHBZl/qYqxL5Q7SdgeihgymCHNR9I9UHgdAvdvNDlRkVbwc1EnkXx0DL2l4KOxG8EhkZjVf6ye13Q8eiYx5AHJvistPmzf6SbY/d5TKBdBEnAtXaptRARuIshxS8t1IkxFvo6lXvyK3ZU5xLeIZsyhxxmXYoin/8/V8WPrWN15s1H1bCmIn88Y7lHKHoYiJ02rtqPBMwDuMGf2AO6HljFvFmtK953jR0yrTzAlwMvnA76MVzxSh2lfJUzYflc5Ju397uhzn+LkOjsUi06j62Nqj4HkjeDtaO9HCme/Dm3mu6ntJBLDkweweWg2F2xcf9Q5d4rTca3n/O0nPLZmy2UvGij3TpgIPBGwFgdfE2ALhR5FK+r6TmWccPVyrkOepXcm3XlqVWLlwqHtP0O9+BXh5oMORLOxXMVr22sjADewCQ355N5ZWkqZ/TmtErfGq4OypH5XjumeOJu7ZNcdX/Fg0mpWH4tmnxukiLapgeUocXYRfgZPOthELXaXbmQofVoeOMSzXB2jzUy0v/KePHYQ6xb2FO0hw3qpgte+M0Q3n+yNdUmUNj5d8+C2iOmc1/zHJ6pdk3YqvoAI5GoThV1McWsIYjNbpoPiTBj/SDmXgjzSfJAcsW3q+KnM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(38070700021)(6133799003)(22082099003)(18002099003)(10067099003)(3023799007)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026121527099003)(5023799004)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZWx0aVNTTVgrT3dsUjdsOWdEam1qaERna1gwNHVrbWI5VFpFdGw4WVhzY3NZ?=
 =?utf-8?B?UUVsOElJM0t4bEVlVWVOVnViaFBWVTZaaUw1MmNmSlpRRlpVM2JBaUZITXl3?=
 =?utf-8?B?ZFlHb1N6NWZNRnE2Z2xJaXFmUllIUjBXQ3BmVk5SUDdXNURDTUg5YkNIcXJ4?=
 =?utf-8?B?cXBqT0VaR3c1bDRkNkpYQiswTWtScEVnN1owOTFMR3JiUktPN0F2a1pYeEtw?=
 =?utf-8?B?N0sxT080SkpYQWNNMzhCaXJTb09ObVBpaE14T2c4R0p6UDB5aTdtNFZFMWlo?=
 =?utf-8?B?Nk5KSnQ3N2JkMEJsSDhtSmg0QUFtUkpDT3QwWUFpVHlWUWdQUVNTcWtKUXIz?=
 =?utf-8?B?MUpicVpDN0ltb0ZzYWIvNkFWQThCU0pBWXZ4Qkd4eS9GUGxhNnNKVkRRZ3N0?=
 =?utf-8?B?ZlhnRE5TWVpqSHZ6NWdyWjZEZThmdGJVQldsQ042WTBBbXJYNTN0c3pRaE1U?=
 =?utf-8?B?bTZBK0dJYTc0Z3lNUk1WcHl3WEdRT0V3a3dQaFlYZU13QmhNWFQ3NUNMNGVM?=
 =?utf-8?B?dkxJblpGeE96N3pTbElpOTJSS2FoMm1XZmwyaHQyOTJWejJuQ0pvcHR5a0R2?=
 =?utf-8?B?cWdsNlUrblVXeVJNSGpaUzN3VUNpU21XQ2g1eFpPNThOUGVSNS9mdnpwYzNQ?=
 =?utf-8?B?U2VqVGUwTEZwSGc0THIyeGZzazJLSzJsZEJVaHczVlYrV2dWY04xZXR5aWtG?=
 =?utf-8?B?dHd5NXdLMk01NHZnWkZLdC9hZlIwVWx5SVBMaE1ZZTNveU1IZXBlKy9lRU15?=
 =?utf-8?B?UjdKOGtBMU1XRWk4azRyUVgrcXpWY2JnZnZETWNmYW1JejlNREYwc3VOOTlF?=
 =?utf-8?B?NTV3Z2FuOVJtTDlaQ3pPdkZlTHFPUVpic2YxbmZ1MzN0K0VJcGQxNzU1Vjlm?=
 =?utf-8?B?Z0FlSElvWmVrRE94ajRDYUpxRVU2ejdQclRheDNXNWtHNEt0a0tDSGhTTDRS?=
 =?utf-8?B?eXdMVERNUTErTWhuMm41M2tKVzR0T1JuOWJKZExDNXBtZVZoQ1NYK1FGcHJ4?=
 =?utf-8?B?bDdMNnFCV0RQbTNSTHJZZ3RuakVMa1ZNSDdOYUpiZDJFem93Tk5yb1ZES215?=
 =?utf-8?B?SFB5T281cGovZS9kd1BWYnplbkw1dE9vSHVZMHJXNWFpRXdOMFd0cUdGYzA5?=
 =?utf-8?B?eC9zUk9ZN0g5bnBaTUJMZjhVLzFLZE5HUklDaWxzZU9GZXF0QzB0cENPV0Jp?=
 =?utf-8?B?Q1FTWkx4dEdRVTNrZlBkMUYwRFhmRjJ6T05wbE5mbFdORnFzLzZEU0d4Vlpl?=
 =?utf-8?B?ZXhrMzFWc0QwSzV3TkxKeFpnaDltUUQrY1E0YzJObkVVQlZlazlkMkxPekk2?=
 =?utf-8?B?MGV6eGdqaXdEQWgzdVdjMUV3Mno2UkxxUnNhMXZocVh4OENPU0VvUUxTYU1i?=
 =?utf-8?B?WTI1QWhHWXp6STZZVDFNSmZ3L1d3ZGhpeXhNclVYNnRUb0EwY2Fuc29ZOGJx?=
 =?utf-8?B?QlRwdkxtZWZWVGxoalprMnRod2RQTTdoK0o0SUc2RDJmZG5uRFZVaVI3OVpv?=
 =?utf-8?B?a2xUN2cwUkNva1N0ditPTXhJWDl6WXRhdHZsZVJkTjE4YmQ0SmgxaWZpQ3N0?=
 =?utf-8?B?eVdlekhvWEljZFlJc3gxUHlBVDZZMmI2SXovVW5VM0w5UkxGeUhWTURYanRo?=
 =?utf-8?B?Ymcra1ZUVjR6L0FhS1dFNERlSlF3Mll3OXN1SmpBWFRPNW8vNlJvSGJZcSto?=
 =?utf-8?B?b29ITW9EbkNyaFZhcTFpRTI5bFcyRlNKV254Wmp3VFNOaTIzNDd0c0ZPV24v?=
 =?utf-8?B?dFBaYkU2SkhzZWVyeTNOc0Z5OEptTkJ3SUdtY0dsTk96cTQzU3BlTVRKd3Zn?=
 =?utf-8?B?MGJVeTBSOWxqTnRrOUdNdklEQlZBVVl4QmNNVGZHM0ZJYTU0UFVRMTJiZ096?=
 =?utf-8?B?VkpXVUtYbm5RRk9iWm41VHZ4VjlIMWFVT3FVNDE1eHJIcFFKVEM5VGZGUjFJ?=
 =?utf-8?B?YzNZSG5md3JpT2NjSUFrSEwrOTNrVytZZUdXK2N2TEdFd0szOW5LalJiTWNV?=
 =?utf-8?B?VmlDREFUcjExRnVOWjlKVVlBZld0Mks4aDBjTFZ1UzZaMXFGR3MwVXZuOFBD?=
 =?utf-8?B?enVkYTk0U1NOOE41RVlTMjFNSXVZQUpPeFgrUjVIMlBISENMbDFVVnUwRG81?=
 =?utf-8?B?bU42YkpXR0UyNEpLOEdYRnpyNmtteU9JZlRxVFR5UmY4TGpadHBEWmxleHAy?=
 =?utf-8?B?ajZTVVpNU3Z3ZDJjVVNpL1VaaEpmWjQ3Mno5K1dTWThVSjlrZC9NcVB1Z1dq?=
 =?utf-8?B?czlUVGNKK2JsZVpTS3RLRGFacDVTcFJVbGFIN285Q1FveFNHUE5EYitqMmhR?=
 =?utf-8?B?MEJxNkxlME9TRUJrVUVZVDhZTDh3VmVPd2FDQUR5MEkrV1A2dk5maXh5VjZx?=
 =?utf-8?Q?FrMSWE7hDhfCpmxw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <691B9120EB669448AF07CEA62946DF13@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SO1iKb2wUM4Z6AZHOwjnCxa9tS9BDDDJWeNUXpvJ8c/MrQryVd3HnUigTd5wLOPVzwR8bEObzbrHheV9W+M5y5ETUP7kgLxcu9Q/yqNUqWX3gyPuWpNM/DkPM+cLuJ43V6OVcy3fSv5Tt6DjKn8BMOHFBMunJ27et/VBxzHQrAmq1tRw3Mukxd88YvlyrAc4OmXPeKnY8f7AwXrhXByCL8SuIBpeQ1dA+ihUMF3OU/vcmABVm+K2HgWA6pps7IuSNprAhqy7VxPhBpEA3jyCj0wZ0u+H3Eu6epiumwbRZFRmidzfDN1E+9qCWyOPEoHWfTb/9lSGrq1dsnODHL4tfg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc99564a-ec88-43af-2859-08df5f4de606
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:33:48.5592 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RkaYeAyg7dk1OkEU/0c+IcmHLbyhuMH8rmKv+2hrw0Th1AQncfP8iPy/DBV/tDwrGHoT/cYBJIF4BNG6PpidCkjaJp43XxZnrolC0y03JrE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7637
X-Authority-Analysis: v=2.4 cv=KcZHIgYD c=1 sm=1 tr=0 ts=6b29008e cx=c_pps
 a=lhMG70nIYFfcSaqvxYvWRA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=WqSwATXsFL3VgZeUTIQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: nVfLBfWM4FYhMHyeC2V5UTyXSiamhVe0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX+1+S4r36mxR1
 0YllW3TDPqUHrd86AfI2ZHv0dwVaARkTss2LxFVkYHmtOAWAnAr6fOa5HL3kDkkgE13K3A221K2
 PDEJI6rG2J2i7ZXkop3QnJHvxD8ZenBdoE4cEOJH7Tss4hztFOTGOIDZ/FjjDU6cZpabTRQLNJN
 5GYysIkghFVBFC0zHbKjGLpYrV6H2XUMZ8u0Amqo9UTM+m1fEpGQDaW5sAUdngCE8nLgabGoLos
 oSFE49XeNCtqsMOdMDWXkBhugWirn42fhtrx5I7T06yypwRU3h0qWD9ySmL2PCrCLcMr+Zj+ABa
 VJMWeY54rtPbO7tQS2rR+8+EhSDPLAXZETWvltm40uRUY9Zp2Pd5TPlJtrMml5xcyEaIDLWXXhU
 JD8N080A9QjRMktk3UZYVf3ZqLUFTnFkehXgsHp/dFQEuPccTKAVULj8UeXAvjbjpgknhBPHDfJ
 388OqX/GL5g1ns5L/SA==
X-Proofpoint-GUID: nVfLBfWM4FYhMHyeC2V5UTyXSiamhVe0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX1eIeFA1J4xiq
 ug248rEnEm5Xq4jNYDICAp5DQLlqNyRdWAeYHt+Z5vSmANR+C6V24F10YFAuPTmjFXBUsk517zl
 O5fxPB4g6remFUzhEvwZOmG9F/Vgayw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMTYgRGVjIDIwMjYsIGF0IDEwOjAw4oCvUE0sIEVyaWMgQXVnZXIgPGVhdWdlckBy
ZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0ZXJu
YWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gSGkgS2h1c2hpdCwNCj4gT24gMTIv
OC8yNiA0OjM5IFBNLCBLaHVzaGl0IFNoYWggd3JvdGU6DQo+PiBVcGNvbWluZyBuYW1lZCBDUFUg
bW9kZWwgaW5mcmEgd2lsbCByZXF1aXJlIGV4cG9zaW5nIGFsbCB0aGUgZmllbGQNCj4+IHByb3Bl
cnRpZXMuDQo+PiANCj4+IEZ1cnRoZXJtb3JlLCB0aGlzIGV4cG9zZXMgdGhlIGhvc3QgdmFsdWVz
IG9mIGFsbCB0aGUgSUQgcmVnaXN0ZXIgZmllbGRzDQo+PiB0byB0aGUgbWFuYWdlbWVudCBzdGFj
aywgd2hpY2ggY2FuIHVzZSB0aGVtIHRvIGluZmVyIG1pZ3JhdGlvbg0KPj4gY29tcGF0aWJpbGl0
eSBjb25zdHJhaW50cyBiZXR3ZWVuIGRpZmZlcmVudCBob3N0cy4NCj4+IA0KPj4gQWxsIG5vbi13
cml0YWJsZSBmaWVsZHMgcHJvcGVydGllcyB2YWx1ZXMgY2Fubm90IGN1cnJlbnRseSBjaGFuZ2Ug
ZnJvbQ0KPj4gdGhlIGhvc3QgdmFsdWVzIGFzIG90aGVyd2lzZSB0aGUgS1ZNIHdyaXRlYmFjayB3
aWxsIGZhaWwuDQo+PiANCj4+IEhhbmRsaW5nIG9mIGZpZWxkcyB3aGljaCBoZWxwIGluIGNvbnN0
cnVjdGluZyB2Q1BVIGluaXQgZmxhZ3MgZm9sbG93cw0KPj4gdGhpcyBjb21taXQuDQo+PiANCj4+
IFNpZ25lZC1vZmYtYnk6IEtodXNoaXQgU2hhaCA8a2h1c2hpdC5zaGFoQG51dGFuaXguY29tPg0K
Pj4gLS0tDQo+PiB0YXJnZXQvYXJtL2NwdTY0LmMgfCAyNSArKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tDQo+PiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyMyBkZWxldGlvbnMoLSkN
Cj4+IA0KPj4gZGlmZiAtLWdpdCBhL3RhcmdldC9hcm0vY3B1NjQuYyBiL3RhcmdldC9hcm0vY3B1
NjQuYw0KPj4gaW5kZXggYmE2MTZmZTY1NC4uMjQ1YTMxM2UxOCAxMDA2NDQNCj4+IC0tLSBhL3Rh
cmdldC9hcm0vY3B1NjQuYw0KPj4gKysrIGIvdGFyZ2V0L2FybS9jcHU2NC5jDQo+PiBAQCAtMTA1
MiwxMCArMTA1Miw2IEBAIHN0YXRpYyB2b2lkIGdldF9zeXNyZWdfcHJvcChPYmplY3QgKm9iaiwg
VmlzaXRvciAqdiwNCj4+ICAqDQo+PiAgKiBAb2JqOiBDUFUgb2JqZWN0DQo+PiAgKiBAcmVnOiBE
ZXNjcmlwdGlvbiBvZiB0aGUgc3lzcmVnDQo+PiAtICoNCj4+IC0gKiBBbHdheXMgY2hlY2sgdGhl
IGNvbnNpc3RlbmN5IGJldHdlZW4gd3JpdGFibGVfbWFzayBhbmQgcmVnaXN0ZXINCj4+IC0gKiBm
aWVsZHMgZGVzY3JpcHRpb246IGlmIGEgZmllbGQgaXMgd3JpdGFibGUgbWFrZSBzdXJlIGFsbCBp
dHMgYml0cw0KPj4gLSAqIGFyZSB3cml0YWJsZS4gQWxzbyBtYWtlIHN1cmUgb25seSBuYW1lZCBm
aWVsZHMgYXJlIHdyaXRhYmxlLg0KPj4gICovDQo+PiBzdGF0aWMgaW50DQo+PiBhYXJjaDY0X2Fk
ZF9vbmVfaWRyZWdfcHJvcGVydGllcyhPYmplY3QgKm9iaiwgQVJNNjRTeXNSZWcgKnJlZykNCj4+
IEBAIC0xMDgwLDE4ICsxMDc2LDYgQEAgYWFyY2g2NF9hZGRfb25lX2lkcmVnX3Byb3BlcnRpZXMo
T2JqZWN0ICpvYmosIEFSTTY0U3lzUmVnICpyZWcpDQo+PiAgICAgICAgICAgICBjb250aW51ZTsN
Cj4+ICAgICAgICAgfQ0KPj4gDQo+PiAtICAgICAgICBpZiAoZmllbGRfd3JpdGFibGVfbWFzayAm
Jg0KPj4gLSAgICAgICAgICAgIGZpZWxkX3dyaXRhYmxlX21hc2sgIT0gTUFLRV82NEJJVF9NQVNL
KDAsIGxlbmd0aCkpIHsNCj4+IC0gICAgICAgICAgICAvKiBvbmx5IGEgcGFydCBvZiB0aGUgZmll
bGQgaXMgd3JpdGFibGUsIHRoaXMgc2hvdWxkIG5ldmVyIGhhcHBlbiAqLw0KPj4gLSAgICAgICAg
ICAgIGVycm9yX3JlcG9ydCgiZmllbGQgJXMgaXMgbm90IGZ1bGx5IHdyaXRhYmxlISAoMHglIlBS
SXg2NCIpIiwNCj4+IC0gICAgICAgICAgICAgICAgICAgICAgICAgZmllbGQtPm5hbWUsIGZpZWxk
X3dyaXRhYmxlX21hc2spOw0KPj4gLSAgICAgICAgfQ0KPj4gLSAgICAgICAgbWFwID0gbWFwICYg
fmZpZWxkX21hc2s7DQo+PiAtDQo+PiAtICAgICAgICBpZiAoIWZpZWxkX3dyaXRhYmxlX21hc2sp
IHsNCj4+IC0gICAgICAgICAgICBjb250aW51ZTsNCj4+IC0gICAgICAgIH0NCj4+IC0NCj4+ICAg
ICAgICAgaWYgKGZpZWxkLT5pbmRleCA9PSBSRVZJRFJfRUwxX0lEWCB8fCBmaWVsZC0+aW5kZXgg
PT0gQUlEUl9FTDFfSURYKSB7DQo+PiAgICAgICAgICAgICBnX2Fzc2VydChmaWVsZC0+bGVuZ3Ro
ID09IDY0KTsNCj4+ICAgICAgICAgICAgIHByb3BfbmFtZSA9IGdfc3RyZHVwX3ByaW50ZigiU1lT
UkVHXyVzIiwgcmVnLT5uYW1lKTsNCj4+IEBAIC0xMTA1LDEwICsxMDg5LDcgQEAgYWFyY2g2NF9h
ZGRfb25lX2lkcmVnX3Byb3BlcnRpZXMoT2JqZWN0ICpvYmosIEFSTTY0U3lzUmVnICpyZWcpDQo+
PiAgICAgICAgIGdfZnJlZShwcm9wX25hbWUpOw0KPj4gICAgICAgICBuYl9zeXNyZWdfcHJvcHMr
KzsNCj4+ICAgICB9DQo+PiAtICAgIGlmIChtYXApIHsNCj4+IC0gICAgICAgIGVycm9yX3JlcG9y
dCgiJXMgaGFzIHdyaXRhYmxlIGJpdHMgd2hpY2ggZG8gbm90IG1hdGNoICINCj4+IC0gICAgICAg
ICAgICAgICAgICAgICAiYW55IG5hbWVkIGZpZWxkISAoMHglIiBQUkl4NjQiKSIsIHJlZy0+bmFt
ZSwgbWFwKTsNCj4+IC0gICAgfQ0KPj4gKw0KPj4gICAgIHRyYWNlX25iX3N5c3JlZ19wcm9wcyhy
ZWctPm5hbWUsIG5iX3N5c3JlZ19wcm9wcyk7DQo+PiAgICAgcmV0dXJuIDA7DQo+PiB9DQo+PiBA
QCAtMTEyNiw5ICsxMTA3LDcgQEAgc3RhdGljIHZvaWQgYWFyY2g2NF9hZGRfaWRyZWdfcHJvcGVy
dGllcyhPYmplY3QgKm9iaikNCj4+ICAgICBmb3IgKGludCBpID0gMDsgaSA8IE5VTV9JRF9JRFg7
IGkrKykgew0KPj4gICAgICAgICBBUk02NFN5c1JlZyAqc3lzcmVnZGVzYyA9ICZhcm02NF9pZF9y
ZWdzW2ldOw0KPj4gDQo+PiAtICAgICAgICBpZiAoc3lzcmVnZGVzYy0+d3JpdGFibGVfbWFzaykg
ew0KPj4gLSAgICAgICAgICAgIGFhcmNoNjRfYWRkX29uZV9pZHJlZ19wcm9wZXJ0aWVzKG9iaiwg
c3lzcmVnZGVzYyk7DQo+PiAtICAgICAgICB9DQo+PiArICAgICAgICBhYXJjaDY0X2FkZF9vbmVf
aWRyZWdfcHJvcGVydGllcyhvYmosIHN5c3JlZ2Rlc2MpOw0KPiBJIGFscmVhZHkgY29tbWVudGVk
IG9uIHRoYXQuICBOb3RoaW5nIHByZXZlbnRzIHlvdSBmcm9tIGhhdmluZyBuYW1lZCB2Y3B1IG1v
ZGVscyBleHBvc2luZyBhbGwgaWQgcmVnIGZpZWxkcyB3aGlsZSBob3N0IG1vZGVsIG9ubHkgZXhw
b3NlcyB3cml0YWJsZSBvbmVzIChhZHZlcnRpc2VkIGJ5IHRoZSB3cml0YWJsZSBiaXRtYXNsKS4g
SWYgbXkgdW5kZXJzdGFuZGluZyBpcyBjb3JyZWN0IGhlcmUgeW91IGFsc28gbW9kaWZ5IHRoZSBi
ZWhhdmlvciBvZiBob3N0IG1vZGVsIHdoaWNoIGlzIHVuZXhwZWN0ZWQgaW4gdGhpcyBzZXJpZXMu
IFBsZWFzZSBjb21tZW50IG9uIHRoZSBwcmVyZXEgc2VyaWVzIHRvIHJhaXNlIHRoZSBkaXNjdXNz
aW9uIHRoZXJlLiBJdCBkb2VzIG5vdCBiZWxvbmcgdG8gdGhpcyBzZXJpZXMuDQo+IA0KSGksDQoN
Ckkgd2lsbCBjb21tZW50IG9uIHlvdXIgc2VyaWVzLg0KDQpUaGFua3MsDQpLaHVzaGl0DQo+IFRo
YW5rcw0KPiANCj4gRXJpYz4gICAgICB9DQo+PiB9DQo+PiAjZW5kaWYNCj4gDQo+IA0KDQo=

