Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF14F606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=RbvAu+/I;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=eU+YDR2H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6qY-0006YS-7S; Mon, 14 Dec 2026 09:16:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd6qU-0006XX-B0; Mon, 14 Dec 2026 09:16:06 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xd6qR-0002xs-Cd; Mon, 14 Dec 2026 09:16:05 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDlBYu1986485; Mon, 14 Dec 2026 06:16:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=5lh9HRMMp+7TRYuYoBO71P8QiJksi29pHwjvx+TQr
 PI=; b=RbvAu+/IxVVGo3wbyZBzfMO6s0dKh2x9CSHoxm1B5tAwPBpOlnkWbm1YX
 NjjJuX1zA/jjMu88qJH7qAkO/bKYW04pP49soJBEPXdU3aox2d6JEZvk50MxQAWI
 GK/JRoVuV1ZFG0qKe2hola0R4R2aA2ejxrD65K/AVHqx1IpkZP4RHRXnAZN130aW
 X09MLHJWkAJSu6g6S6JRqHs+MJCYSkAHuzH4LHHxOyObn5J0ITn6m5xhsporaqdZ
 DaRykpb5EywRongVyUYhrIuUul9uCGModGbNSTUGKcTz+Sf5KInCcPv/UKxduord
 pjWJnbhbV7N+4u4QFnAaB6l3pg1Cg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11022079.outbound.protection.outlook.com
 [40.93.195.79])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6p03f1x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 06:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F/qHURiJOdcNthrhV+lwmIDVm+36L7vK4GxSYmvNUuaESXJDA4ypNSBDx5OA23OvDqAvQG+aIlvsSnrH+XSe59+g7BtHVfl0NGP/tD04SvKd6v3bELlnJgAc3tsJInJvCmX6F3wZPAdqORoVxGm71fgvIcqoezLVVYMqC7jmOLoYd57SMAPcsLlDVMdKCNEGGzRG8VWeI97Jd3MO7z14N/39xL2j0XLv8SM9JXgxTwzUU/UaZpQLVnVHujHlOBidSBU8k6xycYxBn6th+YgH1IJSfdWwm+JF52E8Ucv1hQaZ3iOmxOd0sGJFR6y7nfsmzybu5aUe8owIiQndbeqODw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lh9HRMMp+7TRYuYoBO71P8QiJksi29pHwjvx+TQrPI=;
 b=QC9nnV/Cd79mdy31NUUC7NdQl6h0DprLUcF4EcYYBFwLqk3ma4ezj/SkFs9V0NBv9TcUP+ENLaB/FOW/geFGDlOvyxlCnL5kG7O8zTCDTpU1xHBcw2mtjHBMdu5Wk2q5dP0xpdMKUQSV54ICzk3T29nCg+9lE2aSvPstTD1WzU4IDkQ3O0eUEZXEYvPhOF05CLX9qwNTf0hgHs9VvJdEoaCLTRokwfxkRX7YkR9bTLcoStzzOYr+soqDwH5UQPSXPqvbrb3tSNFdxtjc5vuI84CVgTtqE5KtIxcgNcKbxTohp4QC/cR2l9L7CWTnwwvJLHgZL7MAQ6zAQvgV5Ej7iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5lh9HRMMp+7TRYuYoBO71P8QiJksi29pHwjvx+TQrPI=;
 b=eU+YDR2HrqffgQgPiwT8wFqzNYQ2y8g6MjIC7JzvebfC3sUXvD1EaNuiNoA6iBBuGaj/NWFQDoBKsTXuFC+FE41cvKNAzJ1cfNpo/IzfhM8tulqBE9rJgyvUHHUPQk559Rbmv/yQgCr72CUM/4pZZCDNDKm/Q1r7NRevO8FUG0eqGoqIIcUeT5u9odZ846iDAPu3JHvHH8043Tr0qnhJKYcu3jtmcRATJ/shdLhUXMoeTCcIIhPP6ZTaeA/nFqIP5kVDn6oBfiLFkxyimi/JoeCLRgbmgnG1meJFNSMrjhQV2xg94rN5szSIxKzOLz/B3pzlfCe2lFUYbOZnMw94aw==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA2PR02MB7660.namprd02.prod.outlook.com (2603:10b6:806:14a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 14:15:57 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:15:57 +0000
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
Subject: Re: [PATCH v11 02/20] arm/cpu: Add infra to handle generated ID
 register definitions
Thread-Topic: [PATCH v11 02/20] arm/cpu: Add infra to handle generated ID
 register definitions
Thread-Index: AQHdg0lKawVY1dtDFEup+ioEYbsdXLdcpKeA
Date: Mon, 14 Dec 2026 14:15:57 +0000
Message-ID: <6C19D535-0CF5-4A38-918D-EB87CCAF29C9@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-3-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-3-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|SA2PR02MB7660:EE_
x-ms-office365-filtering-correlation-id: 7ad3d65a-9919-48f7-8a9e-08df59ecc5f6
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|38070700021|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003;
x-microsoft-antispam-message-info: /VrvoZTuin/AVamvREfV4/xPHI+pDYDjO6Ixnn/D8etI89z7jE5SX3Jvcy7w5BX1Gc8gtXC1TOwUfkK57N2uXBAPE4hsv5+GAjvIw+FmkgaSAsomew9KH9oi0ohZB/m1qI0IuUI8tvcz3B4chythtr0EnpcLsUH0xFy3+Iy8RCl5EXJR/mKyb1YHAkN2PoTRsPenYFSZzIEBa24scMhXyKSTGIz7n93JRjZBBV5IPm6pdjMEbOhspS7YJxxhzrw1wKsJ4M20fmMHJh1w235HI/zaRZu/SZt5ycx7gMGwWTSy+B3jybEibkjGdUAheYoimXHEcWfj5ZAMQIZuRd8746lXLUuJHxImkvvhDnu/kE5eMnhj9lGm72XU7m2pfDxxVkEl7kvuGES8pKdoxmzFRTu9Iu+Smc7INgegtc1oqCq0QLb+fsP/ufx8/JaKl5fRRsYdLoEPE3iPc3WLQgtT9PPZPUcieG15+NWBQcGJnnMxq4kTII0Bz30sPVqtbDxIqyLUM/535xrc5bXQTMqRG5AXFSQPeLRBSnh1dyyGbGTVAvrollAwUMbgJmcxnmnVcFQ7HLXn1RoCi4lFLMkjt/lEQOGc/Fsz3mUA+qP8+FTptzBkJKhbTyZeIOB/tjg5Q9gda8Fikam9NF8Z617/NdpT1+Z8LAghNXgCjVL2E0Yh1+dmp0fnezM6AQsJXNVeP/jHeQnmwJWVnh0Wikh6DqT7PQFe4X+5PW8lVY19VOs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dGpBdnBBK1lCN2J3RmZtQ0x4WUppVWVVWE1qaTRraTU2aGFLQnJSdDZLSEVE?=
 =?utf-8?B?Q2dZZm95UDFXWkc2bnJDT0Y2M2FpcGxyUlVRRUw0RHRVL3h3cFhuR1NxazF4?=
 =?utf-8?B?NkRab084eWRzbWpOckc0MEV3VmZDMGl3b04wQmZGQ2JLcUpNTnNUd2ZYdGxn?=
 =?utf-8?B?OCsybWRuRDJhVDYxZWZMMTh5eldubVdCNE8xUS9HeHM4SFBjTENKMnJHSG9s?=
 =?utf-8?B?RHJXMHBBUVlKQU54cnhRblNwL3RvU3VWeFJIenl0enJzd3FINi9OeGhtZ3Bi?=
 =?utf-8?B?bFprY0xwNE5lTUdPNEhDbnZmT0VJTUJMS2ExRUhVM3ZzZDJhTjc4NUptcWVq?=
 =?utf-8?B?MWVXeEszYkxPaElmTE1CdmNlTHI0NCs1VzhsdXBrcVNyN2FUZnNTRHpwcG9z?=
 =?utf-8?B?QjMvcW4rdzFsOWtuaG1WRmJXN1dvVG5tMjhDcGUxeVdVT2dHNWh0dkY4NkRz?=
 =?utf-8?B?K3dXM3pDK011bU1YN2NtM1VHQy9sT29EdW9VSGhXZVhRSnJpdG54SFlqWVRt?=
 =?utf-8?B?RVc0blVLaExtOUZxazVhUlM3L0VaK0c3a1NxWVd3VGxjZFRuM0ZFcHE3U3BI?=
 =?utf-8?B?MzhCSjBNVDZQVFdRT2wxVWRrTkw0NVNYWWYvcFc0T2RhRHdMeVlzQ3llaFha?=
 =?utf-8?B?OGY3Vjlqc2ozMjhxYTc0aEF4UUY0QnlUNkRpWWdNYWRlRmVGbVY3di82dCt0?=
 =?utf-8?B?dVZ6UWxtdGJ3SlNIT2o3cW1XNlF4SjJTalpKODV2UGZVK0U2SUR3MmZKRlBs?=
 =?utf-8?B?TGxPSTFRclNUVEJNK0JNVzBPeXBEZ3VvdFMwVHhVUVIxbW4yYUtQdjJ0ZGZr?=
 =?utf-8?B?bUVnNTBySzliU2k3dmVsalpqSFpFenRXbjdkZ1FMSWpSUDdOSVoxZzh4US8x?=
 =?utf-8?B?bXQ1YmVEOFNTL2kySkg4ZFlkeTZMWWc1bUhpWlVXWVo0OWRrUTc1MWYyS0gz?=
 =?utf-8?B?NmVGZms3aFZZSlM2b3JPWnRuK0w1Q0tjY3J2OC95dURlOS9EMndScTNvc05t?=
 =?utf-8?B?bWFHYUZzTU5nQUl2aS9odi9Gc2VlVm0vNXFGVXJVMFEzVHB4QzlxMkRDV0Y1?=
 =?utf-8?B?Wk5LQUV6ZVhzeWtsd1F3aUJ3Mlc3Zjd3VUJUWnFPc0dHeWZLR1dVcGNtN2RX?=
 =?utf-8?B?SVl6VlNpaW8zQkovRXBaNS9tL0VOYy9TSEV0TjkyTTdtQnJqcVhSYXZvNHo2?=
 =?utf-8?B?bXNkYTlSUkp3RmY4WHpHVndKZEVzNVZHZTFIemlQVGFOc2pGT0ZrU0kra1Ez?=
 =?utf-8?B?bW9SNXljdy9RdHQzNDlpMjlMaDlxUDlUMFdoMWgxT0FLS0o5MHRWM2swbEtW?=
 =?utf-8?B?S3lNTTRoTFNDcitqd2hwa0JMY1hVL2poeENBUTNEMnErNXQyQ1o3MUhLOGF6?=
 =?utf-8?B?cFJnZHUyYkpQSlNXaG44eDVqVzVEU3NBWStkRTFMVWhVOXAvOWQ2L0VQaFdi?=
 =?utf-8?B?ZzlGdytSWEF6M29HaFdFZ1ZjeC91Z2w5ODkyeWFMck1sMXdUUGNYNEpFRnZy?=
 =?utf-8?B?c1RIOG9ib1VCUDJvSTV3cTJEb1FzQ2NGbk1RM2VyWEo0R3NpNCtYWndjZ29Y?=
 =?utf-8?B?b2pVU0lBVlhQeFNwS2lwUEp5NG96Z3FBUmRpQlZPVHBnekgwKy9IejBkaXly?=
 =?utf-8?B?ODZxbUs2dU1mTFFUdVl0UExPaXZXQkdTQ3cvTUZ5NGxzZ3llc25NZlBod0pF?=
 =?utf-8?B?Wkh0a0RIdmpvU0Vkd2pGeXZtVnJOc3FSTlV3M2sxcDFkR2dOS1d2aDdkR3hC?=
 =?utf-8?B?WVNLdUpJYjRsbDdTRFB6QmFQMDRIQStVMStTaFZlT2l2SVFUZGNGdXVpSWtt?=
 =?utf-8?B?N3VFbnVZUTJ0ZHMrbnNlY1BjYkpraXVFUzJXWHR4dTNrWk5HQTArUnNZNEd2?=
 =?utf-8?B?K3VnMExtcDlLZ3NwZ2dpUlFoTVVYWWpZeVdhd2FTcHVLcXhzZE8rUnBsYmJs?=
 =?utf-8?B?dk8ycms3V3p3MnByZmFJZFpaVU1qUjN5OHlpTU1ZL0FwTmNYa0pVUGpPU1Zk?=
 =?utf-8?B?eEFNRmdIZWFzQkxkZ3RYQ2hMck1HakZ2cGxxWkVLUVZCejJaWGFtb0pJc3FM?=
 =?utf-8?B?WFhLMWlVYVJWcFFMRXFMS21QaFgvV29iVFQyWGtYR2g5dEJ6MG5XV1pNMUx5?=
 =?utf-8?B?UU1NY2Z3SXhlQjBEMEQvbnl5RzN1eExmbXZsOEIxemxIQ25PSWlna0p4TlFY?=
 =?utf-8?B?Z1UxZThLUUMzSEd1NDhNK1hHbHNKVDhPMjlaLzR4SGRBdTdEOWh3TGo0amJn?=
 =?utf-8?B?T2hnbDBYeUFuamtsVTd5NENtRUdHYzhEdXZTUSttckx3bUJSTDhHNndYN29I?=
 =?utf-8?B?M0xROFkybmIxeVQrY3ZxVm5INVlua0pmbW1uYUQ1MnU5ZzRWRHFtTWdSbS9N?=
 =?utf-8?Q?USQro209g++SghjA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0A9919F68129F64F910E1CF9F88C3830@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cW7fL14LPFSuZTqOHt7wecRdbe/wYkXIa/czR4wZDuERynTGbOzl2svzKZwV9YUAr0RT0AO+Rt1zFinSufpA1URQQnZ53DDRmhUK+rK4yW+lR+b9tISO4Gp2kJXqvbC4EyGJSTS8A4Ur9VLswEWNh/dQB8RlqFZ75lAeAVvzuV2dPPCh1RCWqpg4QV6W27cI+IO164tCJnlTO0h9DKF4WzEgetCdET4iDxi/H395mnaAd+ZSsQ8of8qTTr2eftnIVhP8lGxJHF/UIxaPcg7o5DM6l+zhCBQ24aTyY2alyE/CY0bLx2WCZBqnMFeKmDOLrZRqqI7gmZk4RaARCNns9Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ad3d65a-9919-48f7-8a9e-08df59ecc5f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:15:57.8114 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4Bzr3JVbeLhosz0VQoaAE0mQ+851jqQigybzhDNQixeV24ZUlpJoQ+jFtxttb6fgww8y3bgW/s2LaUmiWoioD0jLFmkVk6+QQSK8vtLHaM8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR02MB7660
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NiBTYWx0ZWRfX/YzRny/IH4pk
 pAvqrZ3rqlOf6jAQlBEVBlR3Olx7ZRfik1TB7nj4PwP1ckMeU1WEpu9btJ7lQXLSghPGDdrak7N
 EemIce4nE4BmATiMB14iePSyOZrmnPdZ5dA8Fa3Kl4Yq0SF19VX8R5JIUqVJJ1QxYnUP/DU+0en
 5m41peykapb22lkeaNPHpJDDB0dCZMwpierYu1ur4ZvAhuJbGBo2Vw9bu7nvouKqsyQcTuAvZWU
 eNGg1y6En4CppnYwEi7iSQN+mM4yxpJ4vlzcvfgU83cL+7WF9+DSyVPmER64cw7Bdx8gZi38i+0
 iVeLwF1RRCvFkI/LCZJP5C7YtNSgqVg1M4YFfizS71D/YPH2yXaDNyJ5p3Zt2LLJw9i4uSCZ0mO
 H/nfmxJxMvcpB9G58Bb/6W7uJQ3Oqvn/XqdICD8Ev01IV4h3nDf0/mrW8+v2QZG9l/pWB2W6dtn
 WTyXRBY+51KvkrjDKmw==
X-Authority-Analysis: v=2.4 cv=UPhIjyfy c=1 sm=1 tr=0 ts=6b1ffa1f cx=c_pps
 a=ON2AtRasCbt5Ww1V1qMYlA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=YxKJm4FQywMUmillnEIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: U9A54OfNyKKYUKmZtSBJMTBNHmwhKsJ3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NiBTYWx0ZWRfXyrToZZxGXP6+
 vkbtumQ6MtApCtU95KgqTlFfTweMRjtBLCEijRMBFfS4Ql2iasQgqEWkVUu8A2CGhLmRCKVGpJL
 y9OTggreWA58sIP3wF/MSHniJ5ZvXNU=
X-Proofpoint-GUID: U9A54OfNyKKYUKmZtSBJMTBNHmwhKsJ3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MzjigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gSW50cm9kdWNlIGFuIGluZnJh
c3RydWN0dXJlIHRvIHN0b3JlIHRoZSBkZWZpbml0aW9uIG9mIGFsbCBJRCByZWdzOg0KPiBUaGlz
IGluY2x1ZGUgdGhlaXIgbmFtZSwgaW5kZXggYXJyYXkgb2YgbmFtZWQgZmllbGRzIGFuZCBlbnVt
IHZhbHVlcw0KPiBpZiBhbnkuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBFcmljIEF1Z2VyIDxlcmlj
LmF1Z2VyQHJlZGhhdC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IENvcm5lbGlhIEh1Y2sgPGNvaHVj
a0ByZWRoYXQuY29tPg0KPiBDby1hdXRob3JlZC1ieTogS2h1c2hpdCBTaGFoIDxraHVzaGl0LnNo
YWhAbnV0YW5peC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IEtodXNoaXQgU2hhaCA8a2h1c2hpdC5z
aGFoQG51dGFuaXguY29tPg0KPiANCj4gLS0tDQo+IHY5IC0+IHYxMDoNCj4gLSBjb21taXQgZGVz
Y3JpcHRpb24gYW5kIGNvbW1lbnQgc2xpZ2h0IHJld29yZGluZw0KPiAtIHN0b3JlIFJhbmdlVmFs
dWVzIGluc3RlYWQgb2YgVmFsdWVzDQo+IA0KPiB2NyAtPiB2ODoNCj4gLSByZW1vdmUgdHlwZWRl
ZiBzdHJ1Y3QgQXJtSWRSZWdBcmNoVmFsDQo+IA0KPiB2NSAtPiB2NjoNCj4gLSBhZGQgQXJtSWRS
ZWdBcmNoVmFsDQo+IC0tLQ0KPiB0YXJnZXQvYXJtL2NwdS1pZHJlZ3MuaCB8IDQxICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+IDEgZmlsZSBjaGFuZ2VkLCA0MSBp
bnNlcnRpb25zKCspDQo+IGNyZWF0ZSBtb2RlIDEwMDY0NCB0YXJnZXQvYXJtL2NwdS1pZHJlZ3Mu
aA0KPiANCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9hcm0vY3B1LWlkcmVncy5oIGIvdGFyZ2V0L2Fy
bS9jcHUtaWRyZWdzLmgNCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gaW5kZXggMDAwMDAwMDAw
MC4uZTAzOTllMjUxYg0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL3RhcmdldC9hcm0vY3B1LWlk
cmVncy5oDQo+IEBAIC0wLDAgKzEsNDEgQEANCj4gKy8qDQo+ICsgKiBJRCByZWdpc3RlcnMgYW5k
IHRoZWlyIGZpZWxkIGRlZmluaXRpb24NCj4gKyAqDQo+ICsgKiBTUERYLUxpY2Vuc2UtSWRlbnRp
ZmllcjogR1BMLTIuMC1vci1sYXRlcg0KPiArICovDQo+ICsjaWZuZGVmIFRBUkdFVF9BUk1fQ1BV
X0lEUkVHU19IDQo+ICsjZGVmaW5lIFRBUkdFVF9BUk1fQ1BVX0lEUkVHU19IDQo+ICsNCj4gKyNp
bmNsdWRlICJxZW11L29zZGVwLmgiDQo+ICsjaW5jbHVkZSAicWVtdS9lcnJvci1yZXBvcnQuaCIN
CkhpLA0KDQpeXiBJIHRoaW5rIHdlIGRvbuKAmXQgcmVxdWlyZSB0aGUgYWJvdmUgaW1wb3J0DQo+
ICsjaW5jbHVkZSAiY3B1LmgiDQo+ICsjaW5jbHVkZSAiY3B1LXN5c3JlZ3MuaCINCj4gKw0KPiAr
dHlwZWRlZiBzdHJ1Y3QgQVJNNjRTeXNSZWdBcmNoVmFsdWVSYW5nZSB7DQo+ICsgICAgdWludDY0
X3QgbG87DQo+ICsgICAgdWludDY0X3QgaGk7DQo+ICt9IEFSTTY0U3lzUmVnQXJjaFZhbHVlUmFu
Z2U7DQo+ICsNCj4gK3R5cGVkZWYgc3RydWN0IEFSTTY0U3lzUmVnRmllbGQgew0KPiArICAgIGNv
bnN0IGNoYXIgKm5hbWU7IC8qIG5hbWUgb2YgdGhlIGZpZWxkLCBmb3IgaW5zdGFuY2UgQ1RSX0VM
MF9JREMgKi8NCj4gKyAgICBBUk1JRFJlZ2lzdGVySWR4IGluZGV4OyAvKiBwYXJlbnQgcmVnaXN0
ZXIsIGUuZy4gQ1RSX0VMMF9JRFggKi8NCj4gKyAgICBpbnQgc2hpZnQ7IC8qIGxzYiBvZiB0aGUg
ZmllbGQgaW4gdGhlIHJlZ2lzdGVyICovDQo+ICsgICAgaW50IGxlbmd0aDsgLyogaGlnaGVzdCBi
aXQgbnVtYmVyICovDQoNCl5eIGNvbW1lbnQgc2VlbXMgbWlzLWxlYWRpbmcuDQoNCg0KT3RoZXJ3
aXNlIHRoZSBwYXRjaCBMR1RNLg0KDQpUaGFua3MsDQpLaHVzaGl0DQo+ICsgICAgY29uc3QgQVJN
NjRTeXNSZWdBcmNoVmFsdWVSYW5nZSAqYXJjaF92YWx1ZV9yYW5nZXM7DQo+ICsgICAgdWludDMy
X3QgYXJjaF92YWx1ZV9yYW5nZXNfY291bnQ7DQo+ICt9IEFSTTY0U3lzUmVnRmllbGQ7DQo+ICsN
Cj4gK3R5cGVkZWYgc3RydWN0IEFSTTY0U3lzUmVnIHsNCj4gKyAgICBjb25zdCBjaGFyICpuYW1l
OyAgIC8qIG5hbWUgb2YgdGhlIHN5c3JlZywgZm9yIGluc3RhbmNlIENUUl9FTDAgKi8NCj4gKyAg
ICBBUk1JRFJlZ2lzdGVySWR4IGluZGV4OyAvKiByZWdpc3RlciBpbmRleCwgZS5nLiBDVFJfRUww
X0lEWCAqLw0KPiArICAgIHN0cnVjdCBBUk02NFN5c1JlZ0ZpZWxkICpmaWVsZHM7DQo+ICsgICAg
dWludDMyX3QgZmllbGRzX2NvdW50Ow0KPiArICAgIHVpbnQ2NF90IHdyaXRhYmxlX21hc2s7DQo+
ICt9IEFSTTY0U3lzUmVnOw0KPiArDQo+ICsvKg0KPiArICogTGlzdCBvZiBleHBvc2VkIElEIHJl
Z3MgKGF1dG9tYXRpY2FsbHkgcG9wdWxhdGVkIGZyb20gQUFSQ0hNUlMgUmVnaXN0ZXJzLmpzb24p
DQo+ICsgKi8NCj4gK2V4dGVybiBBUk02NFN5c1JlZyBhcm02NF9pZF9yZWdzW05VTV9JRF9JRFhd
Ow0KPiArDQo+ICsjZW5kaWYNCj4gLS0gDQo+IDIuNTYuMQ0KPiANCg0K

