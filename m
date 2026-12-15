Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791EA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=RsPegRKN;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=G264KOGl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQYs-0005xE-ED; Tue, 15 Dec 2026 06:19:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQYk-0005tv-S2; Tue, 15 Dec 2026 06:19:06 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xdQYg-0008So-NR; Tue, 15 Dec 2026 06:19:05 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3HTnP2976379; Tue, 15 Dec 2026 03:18:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RcnB153oTbje3Rqu5NSF5xfg2NYL5JlW6Jmm+NwRM
 O4=; b=RsPegRKNnY24wq2sz509EZsrLLAXLYu3WTFWluX3UdMFtHrd8M5EOqjtg
 POSSnfCYemhUAqq8ZQ5UYxMAQqwrs5sdlZYTlPscPMwBqwHNqZYl+ynGbpmhopYS
 gC8V6duWxVXOEycKsZOYpBU0MCa+tyYegZ9FTslRaFrZmG4R8SA7lu9KCCrrJDEL
 dGqzDXwrvDfWmG6mIqELPcA6rBFXM/YjwCO4u5K8yLOCohlo0ZGZ2hjSC+KQgCEu
 vJxQjqQW6DIReUWXWA8AirQ+WT5a9iO1EhuwKB1yj2KmnBRRpEJTHzUqTiDyC80b
 MoAR+jgxonenhUN11d/TyQetnfCzA==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021079.outbound.protection.outlook.com [52.101.57.79])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjceb3h32-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 03:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DS0d1gHAZlAEuTDaDj/Hqff9GwgovEMfJnbRDGnsU3XGdcMy/3oCzQmnXXOBWmQDxPi4+uqURdW244VCGmy/vJ85+Rbn/7mWAd6YGVF2JYs+1snC/KYxUsRG3BTzhq7xJgIJXiglSAwC9bN2iDG5Rewotaby2V8NichLQauUjNcQyyFK3LvQaS4NcAhyA0sNmLV3nTmw3yqK4K1vUL+QBzjOUTWI0qo5G2itlEY7IYx53v8BXfgKfMORjMwPT86zAsX9WBrCJS9SWuEeiYEHlzoV7lAfAKh0Txr/M5DXeXVLkw4yqZHVM83xHgVCBfQXJhtDbDX/YsUYuAcB8IvLfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RcnB153oTbje3Rqu5NSF5xfg2NYL5JlW6Jmm+NwRMO4=;
 b=RfMdcd9aa/JbTzjEkAAZL0PocQksJ03CqWrfpVBEcJmSMNEqg1FSLVmtCQsb1nNqRHMuBxZT/QBvyNsGFjC1XvxVckjXtQ4kCA8EASt/iRMd1mCDbwj5eGiOA+AjThvmwkcIb9toIH7pzmFz+WAz8Dl4Ah0ADW7xKYqKQTIknjOMGbJKBA4ufxUM+7siYv7qt8Zul+Ihhrg6LvVGN9EX8hU6+6vscP7dptb7VRLNglda6KVnd751XI5bioXHg3ALgJaoN0DqOrwuuWkPeWHMazkEWXGXyLm2NDxxfNyU3+qd05FUi9J5KuIrBL1ftRtgQ5bcTzns+11m0ZrfgbLM2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RcnB153oTbje3Rqu5NSF5xfg2NYL5JlW6Jmm+NwRMO4=;
 b=G264KOGlIqa5dKXTBkdCyfQQ2o7VNBps7ddbYDViCLYorv3NsA2QuUqyXZF+9uTRi+0oI+oae/xjKnc6A/vQLwYBAJW1RZmRyQdj9QNg34KMqq8rxBI/akOkH+hDVgduRK/4QvQHXLhxXXFl+IXwHPjU6OsBR8Vz4yWcKJsZEaWlT8HitdXzsBb5vQHld0Uam3qSUY/eaj0VEY2cNA/OAiGB0haFbcwVTIxEdZJyEUu3cYYahJvLYbgjOEev2vJFKWASIPQjgm9rP3nl2rPfEcLmG4udPdVYrTW+pN7L89Z2buD6zUjsTNNyrw2v5azoNLun9yY8J8EoajtWHTEyHg==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by CH0PR02MB8025.namprd02.prod.outlook.com (2603:10b6:610:106::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:18:52 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:18:52 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Eric Auger <eric.auger@redhat.com>
CC: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "mbawa@redhat.com" <mbawa@redhat.com>,
 "cohuck@redhat.com" <cohuck@redhat.com>
Subject: Re: [PATCH v11 09/20] arm/kvm: Sync isar.idregs[] with all writable
 host ID regs on vcpu init
Thread-Topic: [PATCH v11 09/20] arm/kvm: Sync isar.idregs[] with all writable
 host ID regs on vcpu init
Thread-Index: AQHdg0lYRqPEaPpAskib2BbVkKaodbdeBYGA
Date: Tue, 15 Dec 2026 11:18:52 +0000
Message-ID: <11A8ADE9-9471-460C-9887-FB33B29BECDE@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-10-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-10-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|CH0PR02MB8025:EE_
x-ms-office365-filtering-correlation-id: 237826e0-0f8a-48ce-9888-08df5a9d334b
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|7416014|1800799024|4143699003|6133799003|261022105027099003|261022113327099003|261021133027099003|261009223027099003|261021130227099003|261021121427099003|261022115727099003|261021123027099003|261021135927099003|3023799007|261022075727099003|38070700021|18002099003|22082099003|56012099006|261102123227099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: eZp5mN4MiSZCd3/2zleCboQ5OK2XyYeVWHNTMUhdLHIbWvvnN1o/5z+DsNDtHA9aJ76JNRCvqRQiboXOXPLA4yaKa0l/GjJQW7TwQAhoBm2kgO4MBXMCxZx92Cto1uvLehN0zSPCS4uyGInli53sojuDX8+bHOOpqoNa86yLXcOXIwpgp1dSvvu7AN+9IC2S/dig25uJgqiQQ2bSwYwfxpsMRfCjiVf1tFjWN61spaXYOMf7HgZObwYlAdDN77lFOtFBA4dLDa4K1FOtH0dEy9KW9WBzwTc209/SbLycDEnSm02dBO4U7iZK4rhdZ4ePnQ4EG0IyLAOI2AoE36AiuXEtQjbv77OWdNaEpr05PVWoiLuQ5K5SvT6kDWJR+fWpErPgLQfoOV0YCHad7RELgTas8SgowdEX7haN3JsVQNRlLm2PzLdaP5eqHoEupToBQieJFrQCWg8T1pTIxu6rBaiX96bhgzZraK+M1mUKi7P+Y/n0jFthl32hs4qA6md/VVcSZqCs3XQA+6MNO4L3HTSLY8Y9O0/lWRXXU/r6xcnT47kt6Gw6DYrr8AdGczImm2qZ/Kt28G1vKXeeIqeOK/AZy8bVjlfzmVsuUZAWTtYdwaadJVfANGhiu+m8frgs3zlmqwFbn963cStj8qeYU7v5qMiBOUh87wWWdh07SIKkA6t1z9noSsInUdPhIs6+D+5J1+aF+QI1CVDvYdarlpB1TTsqlZU9xr2qLoCGq+s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(4143699003)(6133799003)(261022105027099003)(261022113327099003)(261021133027099003)(261009223027099003)(261021130227099003)(261021121427099003)(261022115727099003)(261021123027099003)(261021135927099003)(3023799007)(261022075727099003)(38070700021)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eXUrRDlEZ3VlWUFzbVE5bGxLWHh6TDlwVTJWdFFWaFJGWTRJWEJLM1I2Szcv?=
 =?utf-8?B?ekZaSUhubmVSTjJMdXJrekZHSkQrMFlLczkwaWlvVnFuNzdNdUpEVFpMWll0?=
 =?utf-8?B?bjRPOVlSRnd1YlBXMkZobkV2TVRQQ0QzZ3Z4ZWUzVWFOb0l3ZEVMc3FCc2hz?=
 =?utf-8?B?a25QelZORWw3NEVtWXRIb0RTRzZoZzVzQUlNREZTTGtZNXkyWlBWeGpIMmJO?=
 =?utf-8?B?aWJ6TmVCTzArV0ZrQ0pCdmpLOEc4ZDZEYlRiMFdFVHh6V0JEWEh3dENYbElv?=
 =?utf-8?B?NUFMcjcwalQ1VjhtM0FQaHJlMmZYRFdtWTZtMkNobGNpT1E5OGRPZzZaSzhN?=
 =?utf-8?B?VlhoN0Y3NDVldWloSmo1aDNTVUk1QmppemdNeG1hMm1VSjJrUVcvaVNRNWNC?=
 =?utf-8?B?VDhGZTM0NG92WHFCaTZCVXdCUENieVQ2VVJkWDNJQ09OOW1QOE5EZ0dIbm9m?=
 =?utf-8?B?cTU4MUpnYjRZMWRtT0JabkVRYm5tR2hxK201L3RXSHlsdlZkQU5yNlZWT0xG?=
 =?utf-8?B?Wk02RU5jeTRONmZHczdnaWVSaHM0NEhOTGlteUZIWW12dlVIdHh3cW81cFVr?=
 =?utf-8?B?Rno4YzdrTjBqWVduam1hZFBULzlPYkMyeEJ6Y1NvSWlVLzJ1YTVFdHh0Z0Fa?=
 =?utf-8?B?T1F5SFVZbGpPODRXa3VvYkorWjR2TVNYUlYrbEt6cng3UkJMNG9LVVBHWE54?=
 =?utf-8?B?N2Q0RkFhcU5hNnFpUVFJRUpYYmlWOEVubWxtQUxuN2t0Y2l5MzdEb29pY0lr?=
 =?utf-8?B?d0ZxQnhiQ0EwZTlMNmN2cnZqbk9VN1RXUGpCYS9Uc3BySFhkaGlERUFoejl6?=
 =?utf-8?B?SEtDMFpGdHZDQnNEVEdGaWd6dFQ0Yi9yQXJsVHNrR2c2a3JtY25JU3hVcjdx?=
 =?utf-8?B?bkE3cFVjWkJwZk4rZ2toa2xCNXdmZUlFTGhrMktSc1NRVXZoZmxrUGorWEtC?=
 =?utf-8?B?M2tDOFA5dUpWSEpnOEQzUEREZUU1VC9BSUdmeStBYkZmSDEwNk1CM2RPQ0VI?=
 =?utf-8?B?Y28rcG1XcE5EaGVXV252ek02ZUxxUXlrbHhoWjUyV3ZmdDVqakVwYWx3Zys0?=
 =?utf-8?B?M0RYYzVvUzZRY0Q2aTB4VWoxU3QrbXBBWTZnWm1pdmlPN2RvQWdMcEsrSFFG?=
 =?utf-8?B?WFBMaHk0VXVvc01ackpaZjByRmpNZ2Z1MUlncVQ3WXdDVnJ0dmQ2SmNHNWJu?=
 =?utf-8?B?NVpuckl6T1ZBWFJVajFpTmFLVEhYVXg5aXZ0T1NOUmtHVFlJeGgveHRSTmsv?=
 =?utf-8?B?WVlxUGdMZnZCZmMrdEZGeVhhS0VRMi9xVExnYnVqTGU5ZHZjZFFpcGxka0N3?=
 =?utf-8?B?ZU1wNTBOcm1ueVZGZ0ZIb0dXZDA5WUZUNFRDaHR1YlA5K3UzNjB0THpuZmtD?=
 =?utf-8?B?SmdxdjgwMG80L1FNZmJ0TG9wdEhRQjMycERXenpHdWRMMDNUTElNM205Vm9S?=
 =?utf-8?B?MDRLTFNsTFpsUFFCbFRvN2pGR1ViRS83VGoxVHRyT3djeG1KWURDdWVWK0NP?=
 =?utf-8?B?MVp2Y1F6TmxmYy95N0ZGWFpQSnFqSjdoZWp6SzVPZzdzMjJQM0V6NU5YbnJ5?=
 =?utf-8?B?aFkyQ3kvRDEwS1ZpVlB6ZTY3bTZ4TWNqT0ZDUE1EMGlUSFB4SFcySnUvM0Ny?=
 =?utf-8?B?VnpKMTdaVXFick1mK1RuK0ZIbDdQTFNEWmJUYmVmRisxTENtSWdPdEYwZWRW?=
 =?utf-8?B?WmtYSzdMdjA1TDdHOTZ5aldJK2F0M05IUUVjWjcyVEJqSWhFS3djaUN3aDdT?=
 =?utf-8?B?MFRvYytyRFpacE02OVZLMjZIakhFenBDNWtDVkpmRHl6WTJjcVhnclpEbnpM?=
 =?utf-8?B?OVpaczI0TEdiallMZE1JUWZuTGZyL0RyaEM1WWdqRlEvRWhUWVVjMDFoZ3pX?=
 =?utf-8?B?U3FVblBSV1FPRmluSWRYUFZXSk9USzF6RjBBbDJ5dlkxY0ZMWWVhUFhRMjQ4?=
 =?utf-8?B?eVZUVkFtbmpXanB2dWVrU0NsMXdXd2lLdUhJMExIUXU3a0tSK0dCdzhxcTVF?=
 =?utf-8?B?N2tBcWFxUFNkZDYvWjNvZzViMFJTOW5MaWQ1SUMvZXN3U0MyUTk0OHBPSW5D?=
 =?utf-8?B?dzJzVGw4UGM1M2VNL0JHOWVtQjRKMDNLZm01NkRRL3lDbmVaeUhZa1BpNzE5?=
 =?utf-8?B?UVJLUXRjbXVsT3RCaHB3SzNNalVJYk1qVVlFNEh1ZlZodHZLTU54TGlyUVdP?=
 =?utf-8?B?TFo2Y1lvQ2tzREUxRyt2M0o0Ty9TTVBMMmZhM0VJTFIreUVZaFRCK0xUVWhE?=
 =?utf-8?B?MWJwOXE0TEczSnVKMkVwaVZidVZJaW1laVdzMlVLZFFmZEZpbzZpRjNack9F?=
 =?utf-8?B?LzBNVGdOb2FjczZIZVB2eVNrTitYWUZwLzR0WE8rV29WMzFFaG81WHF4cGl1?=
 =?utf-8?Q?O28WryiupXAN+Vy8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <56F7CBED32A06E45825B995407E2D7E5@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gaPF9nAQLZuOCjgID/9AX4d+hfwU/cOqdc8TFT1pZiLL3/rkd64iqiSz0hok1MSVdpdnDp6aemh0X8LiBa9RsmJ+4CQmw6lVp6ekIO/GZVjMngZQhCkFppLBPpNz0dWuR+NIrnOzbZVj5cJ3IbEanDW/HrmrmCUrNVfDv0slorCbH/gL7EXbmhzp9v3N8U5neCmvlImAZn5kqFHovs83U5AkaF9iF+GQw8b6DarMQCI1y77FtJe888II1Ja2DR4v9uGjMitmHlxYF9kPjAoKxagRYU3b82S6XBWK9CWvWlR8BoxHiSH0ZVriE1RF4GjwXnGF4/HFm1Acagz4pCV5DQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 237826e0-0f8a-48ce-9888-08df5a9d334b
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:18:52.6327 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: szjzb4kPNTm2nDp705L1WnEjsyGp2AKuGeHK8pcanTrlC5ENqTsspFMWoplCZrvyDrMpmBItOyhlKQovbo4cyL5wdzWp5iRvuFX8iVg21n0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR02MB8025
X-Authority-Analysis: v=2.4 cv=Mbz5KJ/f c=1 sm=1 tr=0 ts=6b212220 cx=c_pps
 a=5qYghnwh11e9fEKeXxcNZw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22 a=20KFwNOVAAAA:8
 a=kmZpDVVsjV0idnIFAQAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXyKCmc6SVIylI
 lSPMe5gjDsLzWoscowDr7SFWKpq+atWW6YeHXBDkct5078k6Mg8YDfqaEsQ0C+SDu8LRN/fBPXd
 qj/awMlxM02zW0d3kVcpky8sk8a0xr0=
X-Proofpoint-ORIG-GUID: 2dxCB3LHhl5T1wxG6RZ6lwCMzhRRBeG0
X-Proofpoint-GUID: 2dxCB3LHhl5T1wxG6RZ6lwCMzhRRBeG0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX7R/6OuE/k5Mx
 NAuCZGNbB5bgCcAyxNpfMSOrbEt7TvbdaWgfqOHJqKwzxS3AFpcwdqaNoq3mIwtGnbal5Y70sd1
 JEWtOjRgHSU8l+0MV+vr4FnOLkbTh7Uf90m7IlPeULZS3fzLIR+6bQeNgH7Z36Xdzrfv8mjTXvV
 53gB4ZsFoPIpgGwAH+wl6YM/31Quu+nxZAkGV39ZEHoAEuzvajj6erGasJW0qUkOk6U+TWGSHYH
 U5Yq45f7CZDhL5zgKFHG+izZzJXVnAcbxU+OTJe2psi0U2OW6QkQRre2BVE13xWwrTl/PeImy84
 NaSjbQS4q/gzk1LxuCWFvjmlSHyT6Wqbh65yP83M7ew56ttYy2/M9u5hk5mFC9IPMLtTBRUTaWp
 Qc7MFg/FzVPpAihNY/sKHyYxgxrd+fvjfn3IYDeCh4HTQyLg0xcKvbiIb5ztP9jFmLy57ybYGwb
 OFRT5Kihd8encMO+wjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MzjigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gSW50cm9kdWNlIGEgbmV3IGhl
bHBlciB0aGF0IHJlYWRzIHRoZSB2YWx1ZXMgb2YgYWxsIHdyaXRhYmxlIElEDQo+IHJlZ2lzdGVy
cyBmcm9tIGEgS1ZNIHZjcHUgYW5kIHdyaXRlIHRoZW0gaW4gdGhlaXIgY29ycmVzcG9uZGluZw0K
PiBjcHUtPmlzYXIuaWRyZWdzW10gc3RvcmFnZS4NCj4gDQo+IFRoZSBmdW5jdGlvbiBpcyBjYWxs
ZWQgb25jZSB0aGUgY3B1IGhhcyBiZWVuIGluaXRpYWxpemVkLiBUaGlzIHdpbGwNCj4gcGFydGlh
bGx5IG92ZXJ3cml0ZSB0aGUgdmFsdWVzIGNvbGxlY3RlZCBmb3IgYSBzdWJzZXQgb2YgdGhlbSBv
bg0KPiBrdm1fYXJtX2dldF9ob3N0X2NwdV9mZWF0dXJlcygpIG9uIHRoZSBzY3JhdGNoICJtYXgi
IHZjcHUuDQpIaSwNCkNhbiB5b3UgcGxlYXNlIGV4cGxhaW4gYSBsaXR0bGUgYml0IG1vcmU/IFRo
ZSBvdmVycmlkZXMgd2lsbCBiZSBiYXNlZA0Kb24gdGhlIGFjdHVhbCB2Q1BVIGNvbmZpZ3VyYXRp
b24sIHNvIEkgZG8gbm90IHNlZSBhIHByb2JsZW0gd2l0aCB0aGUNCm92ZXJyaWRlLiANCg0KSXQg
d291bGQgYmUgbmljZSBpZiB5b3UgY2FuIGluY2x1ZGUgdGhhdCB0aGUgb3ZlcnJpZGUgaXMg4oCc
ZmluZeKAnS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEVyaWMgQXVnZXIgPGVyaWMuYXVnZXJAcmVk
aGF0LmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogQ29ybmVsaWEgSHVjayA8Y29odWNrQHJlZGhhdC5j
b20+DQoNCj4gLS0tDQo+IA0KPiB2MTAgLT4gdjExOg0KPiAtIHJlbmFtZSB0aGUgZnVuY3Rpb24g
YW5kIGNhbGwgaXQgb24gdmNwdSBpbml0IGluc3RlYWQgb2Ygb24NCj4gIGt2bV9hcm1fZ2V0X2hv
c3RfY3B1X2ZlYXR1cmVzKCkNCj4gDQo+IHY5IC0+IHYxMDoNCj4gLSBnZXQgcmlkIG9mIHNwdXJp
b3VzIGt2bV9hcm1fd3JpdGFibGVfaWRyZWdzX3RvX2NwcmVnX2xpc3QgdHJhY2UgcG9pbnQNCj4g
LSBhZGQgYSB3cml0YWJsZSBwYXJhbWV0ZXIgdG8gZ2V0X2hvc3RfY3B1X2lkcmVncw0KPiAtIHNv
bWUgY29kZSBjbGVhbnVwDQo+IA0KPiB2OCAtPiB2OToNCj4gLSBpbXByb3ZlIHRoZSBjb21taXQg
bXNnLiBPbmx5IGluaXRpYWxpemUgaW4gdGhpcyBwYXRjaCBhbmQgbW92ZSB0aGUNCj4gIHdyaXRl
IGJhY2sgdG8gY3ByZWcgdmFsdWUgbGlzdCBpbiBhIGRpZmZlcmVudCBwYXRjaC4NCj4gLSBEbyBu
b3QgaGFjayBDTElEUiBoZXJlLiBUaGUgY29ycmVjdCB3YXkgdG8gZml4IHRoYXQgdGVtcG9yYXJp
bHkgaXMgdG8NCj4gIGRvIHRoYXQgaW4gdGhlIG1hY2hpbmUgaW5zdGVhZC4NCj4gDQo+IHY3IC0+
IHY4DQo+IC0gZml4IGluZGVudCBhbmQgYWRkZWQgS2h1c2hpdCdzIFItYg0KPiANCj4gdjYgLT4g
djcNCj4gLSByZW1vdmUgdmNwdSBmcm9tIHByb3RvdHlwZXMgKEtodXNoaXQpDQo+IA0KPiB2NSAt
PiB2Ng0KPiAtIGRvIG5vdCBjaGVjayB3cml0YWJsZV9tYXAgYW55bW9yZQ0KPiAtLS0NCj4gdGFy
Z2V0L2FybS9rdm0uYyAgICAgICAgfCA0MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKw0KPiB0YXJnZXQvYXJtL3RyYWNlLWV2ZW50cyB8ICAxICsNCj4gMiBmaWxlcyBj
aGFuZ2VkLCA0MyBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L2FybS9r
dm0uYyBiL3RhcmdldC9hcm0va3ZtLmMNCj4gaW5kZXggYWY4Yjk2ZjkxZC4uNzYyYzM4NGNjZSAx
MDA2NDQNCj4gLS0tIGEvdGFyZ2V0L2FybS9rdm0uYw0KPiArKysgYi90YXJnZXQvYXJtL2t2bS5j
DQo+IEBAIC00NCw2ICs0NCw3IEBADQo+ICNpbmNsdWRlICJody9hY3BpL2doZXMuaCINCj4gI2lu
Y2x1ZGUgInRhcmdldC9hcm0vZ3RpbWVyLmgiDQo+ICNpbmNsdWRlICJtaWdyYXRpb24vYmxvY2tl
ci5oIg0KPiArI2luY2x1ZGUgImNwdS1pZHJlZ3MuaCINCj4gDQo+IGNvbnN0IEtWTUNhcGFiaWxp
dHlJbmZvIGt2bV9hcmNoX3JlcXVpcmVkX2NhcGFiaWxpdGllc1tdID0gew0KPiAgICAgS1ZNX0NB
UF9JTkZPKERFVklDRV9DVFJMKSwNCj4gQEAgLTMzOCw2ICszMzksNDEgQEAgc3RhdGljIGludCBr
dm1fZmVhdHVyZV9pZHhfdG9faWRyZWdzX2lkeChpbnQga2lkeCkNCj4gICAgIHJldHVybiBnZXRf
c3lzcmVnX2lkeChzeXNyZWcpOw0KPiB9DQo+IA0KPiArLyoNCj4gKyAqIHN5bmNfdmNwdV9pZHJl
Z3NfZnJvbV9rdm06IFJlYWQgYWxsIHdyaXRhYmxlIElEIHJlZ2lzdGVyIHZhbHVlcw0KPiArICog
ZnJvbSBLVk0gdmNwdSBhbmQgcG9wdWxhdGUgQHZjcHUtPmlzYXIuaWRyZWdzW10gd2l0aCB0aG9z
ZSB2YWx1ZXMNCj4gKyAqDQo+ICsgKiBOZWVkIHRvIGJlIGNhbGxlZCBvbmNlIHRoZSB3cml0YWJs
ZSBtYXNrIGhhcyBiZWVuIHBvcHVsYXRlZA0KPiArICoNCj4gKyAqIEBjcHU6IHZjcHUNCj4gKyAq
Lw0KPiArc3RhdGljIGludCBzeW5jX3ZjcHVfaWRyZWdzX2Zyb21fa3ZtKEFSTUNQVSAqY3B1KQ0K
PiArew0KPiArICAgIGludCBmZCA9IENQVShjcHUpLT5rdm1fZmQ7DQo+ICsNCj4gKyAgICBmb3Ig
KGludCBpID0gMDsgaSA8IE5VTV9JRF9JRFg7IGkrKykgew0KPiArICAgICAgICBBUk02NFN5c1Jl
ZyAqc3lzcmVnZGVzYyA9ICZhcm02NF9pZF9yZWdzW2ldOw0KPiArICAgICAgICBBUk1TeXNSZWdz
IHN5c3JlZyA9IGlkX3JlZ2lzdGVyX3N5c3JlZ1tpXTsNCj4gKyAgICAgICAgdWludDY0X3QgKnJl
ZzsNCj4gKyAgICAgICAgaW50IHJldDsNCj4gKw0KPiArICAgICAgICBpZiAoIXN5c3JlZ2Rlc2Mt
PndyaXRhYmxlX21hc2spIHsNCj4gKyAgICAgICAgICAgIGNvbnRpbnVlOw0KPiArICAgICAgICB9
DQo+ICsNCj4gKyAgICAgICAgcmVnID0gJmNwdS0+aXNhci5pZHJlZ3NbaV07DQo+ICsgICAgICAg
IHJldCA9IHJlYWRfc3lzX3JlZzY0KGZkLCByZWcsIGlkcmVnc19zeXNyZWdfdG9fa3ZtX3JlZyhz
eXNyZWcpKTsNCj4gKyAgICAgICAgaWYgKHJldCkgew0KPiArICAgICAgICAgICAgZXJyb3JfcmVw
b3J0KCIlcyBlcnJvciByZWFkaW5nIHZhbHVlIG9mIGhvc3QgJXMgcmVnaXN0ZXIgKCVtKSIsDQo+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgX19mdW5jX18sIHN5c3JlZ2Rlc2MtPm5hbWUpOw0K
PiArDQo+ICsgICAgICAgICAgICByZXR1cm4gcmV0Ow0KPiArICAgICAgICB9DQo+ICsgICAgICAg
IHRyYWNlX2dldF9ob3N0X2NwdV9pZHJlZ3Moc3lzcmVnZGVzYy0+bmFtZSwgKnJlZyk7DQo+ICsg
ICAgfQ0KPiArICAgIHJldHVybiAwOw0KPiArfQ0KPiArDQo+IC8qKg0KPiAgKiBrdm1fYXJtX2dl
dF9ob3N0X2NwdV9mZWF0dXJlczoNCj4gICogQGFoY2Y6IGhvc3QgQ1BVIGZlYXR1cmUgc3RydWN0
IHRvIHBvcHVsYXRlDQo+IEBAIC0yMTk4LDYgKzIyMzQsMTIgQEAgaW50IGt2bV9hcmNoX2luaXRf
dmNwdShDUFVTdGF0ZSAqY3MsIEVycm9yICoqZXJycCkNCj4gICAgIFNFVF9JRFJFRygmY3B1LT5p
c2FyLCBNUElEUiwgbXBpZHIpOw0KPiAgICAgY3B1LT5tcF9hZmZpbml0eSA9IG1waWRyICYgQVJN
NjRfQUZGSU5JVFlfTUFTSzsNCj4gDQo+ICsgICAgcmV0ID0gc3luY192Y3B1X2lkcmVnc19mcm9t
X2t2bShjcHUpOw0KPiArICAgIGlmIChyZXQpIHsNCj4gKyAgICAgICAgZXJyb3Jfc2V0ZyhlcnJw
LCAiZmFpbGVkIHRvIHN5bmMgSUQgcmVnaXN0ZXJzIik7DQo+ICsgICAgICAgIHJldHVybiByZXQ7
DQo+ICsgICAgfQ0KPiArDQo+ICAgICByZXR1cm4ga3ZtX2FybV9pbml0X2NwcmVnX2xpc3QoY3B1
LCBlcnJwKTsNCj4gfQ0KPiANCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9hcm0vdHJhY2UtZXZlbnRz
IGIvdGFyZ2V0L2FybS90cmFjZS1ldmVudHMNCj4gaW5kZXggODUwMmZiMzI2NS4uOGM3ZmFmNTdj
NyAxMDA2NDQNCj4gLS0tIGEvdGFyZ2V0L2FybS90cmFjZS1ldmVudHMNCj4gKysrIGIvdGFyZ2V0
L2FybS90cmFjZS1ldmVudHMNCj4gQEAgLTEzLDYgKzEzLDcgQEAgYXJtX2d0X3VwZGF0ZV9pcnEo
aW50IHRpbWVyLCBpbnQgaXJxc3RhdGUpICJndF91cGRhdGVfaXJxOiB0aW1lciAlZCBpcnFzdGF0
ZSAlZCINCj4gDQo+ICMga3ZtLmMNCj4ga3ZtX2FybV9maXh1cF9tc2lfcm91dGUodWludDY0X3Qg
aW92YSwgdWludDY0X3QgZ3BhKSAiTVNJIGlvdmEgPSAweCUiUFJJeDY0IiBpcyB0cmFuc2xhdGVk
IGludG8gMHglIlBSSXg2NA0KPiArZ2V0X2hvc3RfY3B1X2lkcmVncyhjb25zdCBjaGFyICpuYW1l
LCB1aW50NjRfdCB2YWx1ZSkgInNjcmF0Y2ggdmNwdSBob3N0IHZhbHVlIGZvciAlcyBpcyAweCXi
gJ1QUkl4NjQNCk5pdDogcGxlYXNlIHVwZGF0ZSB0aGUgdGV4dC4NCg0KT3RoZXJ3aXNlIHRoZSBw
YXRjaCBMR1RNLg0KDQpUaGFua3MsDQpLaHVzaGl0DQo+ICMgY3B1LmMNCj4gYXJtX2NwdV9yZXNl
dCh1aW50NjRfdCBtcF9hZmYpICJjcHUgJSIgUFJJdTY0DQo+IC0tIA0KPiAyLjU2LjENCj4gDQoN
Cg==

