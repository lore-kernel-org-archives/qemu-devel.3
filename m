Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F58606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Yb2+CFG+;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=t7oOteDJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfb5u-0001nZ-Vu; Mon, 21 Dec 2026 05:58:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfb5n-0001mp-Kh; Mon, 21 Dec 2026 05:58:13 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xfb5k-0005Lm-Nw; Mon, 21 Dec 2026 05:58:11 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7r2cW2478785; Mon, 21 Dec 2026 02:58:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=bnGb7L/25JIxJpfTrrsu0J/psTrw+cZT3TbYwhPBV
 No=; b=Yb2+CFG+kIOxYzd/NwYlJ8/Z6MqDR9x1TLiBQer+jt6uCyWIkI9qGTIWN
 Rc7fX5EQZU4Qhw1GH7ddkr5qaHk89g1mw1tj2bO94vXDZjdw47+sX4Gt203iO+yr
 SvWXAYKuTr70JmUx5ZvBtXUyt+kvMJWWu1U9qMm+XBYe0oIwVVd42oSriuOqhgtH
 L5x2niuVmNnoJR4ZNpeHNeULEdmOgxPUly1yqVYOfHhva4QJrrj67umLQO9TdLri
 63Ra7xCx48ued/prW+7ZLhllWV8o1Nwi6Ld0rQTX6u1av1iHQAMw+N+oiTxAG0el
 g5Er1gqmZ0R5SPAe/7+LguySSK+ig==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020124.outbound.protection.outlook.com [52.101.201.124])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jnsvj2ugv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 02:58:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZW+wtSnI3FcJS4o4VWoDDpeEmXZwhmFQUEUP1K8JsJ/KPr6qml2Cyn6TBDZsI1rStZLAFzrMGKtJRInesJxPnpuMsAFHwXvxrE+mVRiRJjObq6ph+S3+qr5kkFCLkCEvXnjDL7oNAqbKOme1x/Fm+mwYO56Q7tBNBUuVLRZjo9mxYC7eJz5UoHy2+Ms/HTeKKTfSM7cDHMObjFkx7YVvHP9kctZAz6CLwcNc28fpBg82QodxwCnhF1Pw2tKvL+jj8PDqewVLqJjEprH8h2BnLB+AfGguxwc4ZqMRt5ILTboaYp/Lu4Ukar0PjuzslFLJfGko3AA3GRBo3njZKpk7iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bnGb7L/25JIxJpfTrrsu0J/psTrw+cZT3TbYwhPBVNo=;
 b=MhLBibHEhRUH45soBAGMvuvoDWITxdSz5DkIGMDnjR2NkRsm/13AFi59+4WCvQweMf8LF9JbnpZlFSOnsjJ2cuE775VzKRrldkF1RXWpMsMsxkN/VBRi+AwHu9YrhLWwBOg+Svu1DIZ/yt5n2iuwSZOYah7yFp3YYDOt1vXMwGFFEq0y+qO2iGHZtTrCvrRddSfje3DBejlX+WW/9+Y7gS9HgM6OV+i2C6tAE8pQ/e65ofpa2G+ks1QD9nXRo1sCT1skgO5Lk4hk4syMAZU07Dmglcbbv77uy35KsWLT1fZro+iofOiKG9zvPpqtIAwB4KU7kkHMQGNc9CFIOppahA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bnGb7L/25JIxJpfTrrsu0J/psTrw+cZT3TbYwhPBVNo=;
 b=t7oOteDJyE75rEz1fdZttWHHbgHFj7BikDyOd/g+y7W3TTFFXsXzAG+wjBzMjO1SfzrdyKUH6whdIQo5fuxaD+A9cn5A+E5QYxXnWqQvBS69KvsH6lQSepGPJYyLQdeBl/ijEW2aBtL47QxF94zauMqCaVFuRjAAwAH0cTPrmt+/I3Gfq5ybeZn08eH7LwnlAeifsskLNkQSYYUHwiOUEeQS7zJFOewetext6JiUJbm9NxTMK1/31Oi27eZSdHC2JSbGPhcxx2gofGpB7bcpEXHPmSp4AkgxYeFxoQOqrcrkiLB0KvSy4IFslclowLCGQFMetHxTXWIcNJhn0IVEkQ==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by IA0PR02MB9097.namprd02.prod.outlook.com (2603:10b6:208:443::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 10:58:01 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:58:01 +0000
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
Subject: Re: [PATCH v11 14/20] target/arm/kvm: Apply SYSREG props
Thread-Topic: [PATCH v11 14/20] target/arm/kvm: Apply SYSREG props
Thread-Index: AQHdg0ldj1ke+YFBSEmGj2swfJ2yuLdnbaoA
Date: Mon, 21 Dec 2026 10:58:01 +0000
Message-ID: <4066A43E-60F3-4BA0-A260-35DF6D02105D@nutanix.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-15-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-15-eric.auger@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|IA0PR02MB9097:EE_
x-ms-office365-filtering-correlation-id: d990d643-c538-4886-58b1-08df5f5147ff
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|366016|376014|23010399003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261022113327099003|261022075727099003|261022115727099003|261009223027099003|261021133027099003|261021135927099003|261021130227099003|261026135527099003|261026140227099003|261026121527099003|261102123227099003|261026130827099003|4143699003|38070700021|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: vKg8QZd6QOWBKVuLYHdEw3fLD/lUxHvksvqs/NFQWYCRPZZRIIuWJsZV9VbP2Bxb/vnRA+/FC9psFSNy6Grlaf50ZKG1r67npKimAjl4Io4iJFklvfugVHHIQPnKn2hKeUrDck4mXgodWJCKFVhrxR3jcvY0x9OeVU0kl/O0LYi+bhWALQ7OGk59npV5yejK+vUyVUTN8Hnb62eFlYHHWSslLgij2WGiLPznq6WdQ4vM0dZ6F2QYvS89pc0r51uixlbO0y+i13FA3PG/L3V1tXBtlo8DXq5+uiabUZf8oMkb8KzDwi+vg/Tzor0UyRMAl2ukkkaDLpcdx2hanYaSpEF3nibPc6chQTcAzmc6IcYVd6C+JHRkBHOtBo+lbNn9p1lljeq9xnUyvM8hUOffq7DVExus2HlIHcQAPUnkhrUcitVSkOlbINeioQTOUxlE8I2+xPCwQM1F7y9UZaWO/mvEtGSpmayVRy3QjvTM5tBdwn9iS72m13QSsbo92IveUwS9nN4ZEfY58FubV5xJ5H4ftImSh9dBKmTonxolMo2azXRpkhc+IRvyzClfB098iseYPYXnsEcF5lAkcHDCMd+GtX947Lb/ItsArwjJH1xiPTB7uqF8vbDRR1fJP9hPUQAeMyrr7NxJ77B865HtVExT6lvhfW5Osat5hkYAR7j6bBb6EsmPdyH13B60deU9aBRzEdt4X73NXFTEoD27D2L3B8aBz4vTEGkzhV+20+M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261026135527099003)(261026140227099003)(261026121527099003)(261102123227099003)(261026130827099003)(4143699003)(38070700021)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WTUvOUc0U2xuTytJNkZKc3Q4SGVJQjRqd3JQMXB5U3J6TXV5ZzRsYWZIdWYy?=
 =?utf-8?B?MzFSMDVXSy9PRW9FNXE2RjBuWFhjZ2VhNmp0SVk0WGJBeG5ycFI0RURsU3dq?=
 =?utf-8?B?RW1hY3FkemI3ZVUvd2Y1UzY2UkhRSEpOOXVkd045REF1MDhMNzdLWU05YWto?=
 =?utf-8?B?dHhrcDlPRG1Ud2VPT3IrcHJSaWUxZGRQendWR3hQY2JnOUZGNlFZOUxZcEF2?=
 =?utf-8?B?RE1KWVdRaUd5WHl5bUxMbk9jbFR1V3VRRlVNNWx0V1RsR3hqVDdvVHREdzBL?=
 =?utf-8?B?bXl6QStMdjBhRkNIVzIxa2pibDg3SWhkKzd6YzE1U1Z1R2dBVlVZTnQwSDJl?=
 =?utf-8?B?dFVhK3hwbnN1ZHY4bGR4dDhBWUpBYm9sSmlGOVBjenQrQ1lFYVd4eWN0cEJs?=
 =?utf-8?B?bTA0N2RVSHhJQzJZOXRuMGxmeXk4RkZiOUhTc1RvaldHR0VOSW5uSWtvSWZ6?=
 =?utf-8?B?OEtQbW91WHIvQU1ONXJVeWRtRllLTVNpb2dRMnVnclJ4ZzNDOUQxNFM3TkZy?=
 =?utf-8?B?NCtlRGZKWS9mSXJSdlg2WUI0QzJ3Y1VPNXlBT3RlYmxXRWNzQ0VSODFiRXdB?=
 =?utf-8?B?MHZvVFRaRUtWb3dGVDBKUkFHcU80Y2pKbkVHa0R5SDcraFBwNERmTU9MRGk2?=
 =?utf-8?B?dnZuZlIxV0EwKzRXTXpyMVhCdDZlcXBtYWluMjhVdGcyNHgra3pBZEM4Z3RT?=
 =?utf-8?B?QmJKSG12MitnY1YvenJJM3pZYkt4a0R1Q01GR0VTSnZrVktlckRFZXZlZFlx?=
 =?utf-8?B?ajJ0Zzd2cUdSMFNjWjNDVDJROXF4a3MxMDVVakk0TVkwQVVwUldHaGVkeG9P?=
 =?utf-8?B?RGdVOXJHNkdGL0hReVE1VmoxcG1BSGJMckpWTE92a0owbmhCQk1GUGxXK2N6?=
 =?utf-8?B?YnZFemVxUUpoTHNZSThqTVArSCtBRldxOEhVQlBqWVA1TENNVWpLZVJFQlFh?=
 =?utf-8?B?czhzcGlNMTVjRWlKNkE5N21qUFhaMUIvaXBOZ2tIZzlLTXB4WlY5d2twL3lu?=
 =?utf-8?B?QThKeUQrR0JZYkplbVV0OForK2M4akdFRjlXN0dSTWRpRVFtOUtqdFFwWlQv?=
 =?utf-8?B?Q2ZCNUxqYTFoQWZiZHdwRFZneW1QNDdaaUc4amdSSTh5b3E3dG9XdHhqbmhk?=
 =?utf-8?B?aHNCVDVYaitCcSs4S3J4NENpWDJaYSt3MER1QytYMU5oUGFHdHNlZlpuY05r?=
 =?utf-8?B?ZzVJQ2hES1JpRFJxUVJSZTdiMVphSWFBYnFiMlo4d0d1cVd0NHYvdkNuenYx?=
 =?utf-8?B?ajZtQ1lVMlVOcDZ3WXJsQzdsejJSbXIvNkthU2pmajdPc1NLZ2tmMmZxc1B5?=
 =?utf-8?B?L052a3dsbjdJaDI2QXQ5dDJuTUdlaURJcnpZSXlMZEFZN0ZqTDlDZE1tbkx4?=
 =?utf-8?B?RStETjg1VU1EQUN0bnNhblB0eGxMSXYvV1FkS3VMMEhEUWFNakxxZjQyK2FN?=
 =?utf-8?B?QVNRNXRVTitha3d1dldkWHJmT0RuRlRvQWsxRHZXUHcrZktxMzBMRCtvWlBS?=
 =?utf-8?B?QXVnckJhRkdCZXo2R3Flcnc0RXNUQmJLTmVYZWFGZlBESjVyZ0tFbnd2ME9N?=
 =?utf-8?B?dnJVV0lOMVYwci9pd0xtRmRVZHJrVDhPN3l4NzZtekNrejIvZUlON1dQTWpX?=
 =?utf-8?B?RzMzamhMblhZaHpBMUxkYW9vdjNHOVJsY1BVUkx0Y2szSkdLcUhHbkkrdVpl?=
 =?utf-8?B?aGs1bHErK1ZVenJTemE3ZmNOd1JFdmlJZzRyaHBGWFZHNCtNcjdYR0hiM0Vt?=
 =?utf-8?B?YWw4ak5Wb3BFK3NoU25KRVRkeCtRei9nWDVwQ2ViNjdZcllCbDBVTXJzaGd5?=
 =?utf-8?B?ekUxTFJWWXNXU1dqQlAzc2ZSUnFTZ1RlV2FuNlI4dnVoOHZKaDNOT2k2dE5l?=
 =?utf-8?B?ZnZROWF6V2Vid056bncrb0FIQW5WdVFHMEhhNEgvMWxwQWpVdW1YS09DbVcv?=
 =?utf-8?B?dzNtUGJLNjk1OCt2b1R4dnN3T0dzRmhzUUlMczY4dWYrVldXdnZ4RC8vbHNl?=
 =?utf-8?B?VXNHUWhiMXlUTVE3bUFCN1hmVVVObVB2ZGFMRE4wSkZRZmN1SFN1aXk5MkNw?=
 =?utf-8?B?RmtNZWxzcERzMWRhWGMxNi96MkpscC8zMUVpd3RLdVJneHRmVmkvS2NJRUt1?=
 =?utf-8?B?MXlRRkNjSG5ZdW9Vc0dIUG83NVMvd2tibmdHbG5TRFh1dkRjcGZ4QUhxMW0x?=
 =?utf-8?B?UFBGMkZPYWtTTzFDRXNqTHc1RWdHK1lxYkErNFQxRWpnMDlob21mK3NLaCtK?=
 =?utf-8?B?NmJtUEFmaGFJa2lnRk5yMW9LNDZBRnVtWi9FYTFaQ3RQbjVlc2I1NlNtS3BE?=
 =?utf-8?B?YlJrNVZGZkpnZ1FJYzNrTzdkVHc5cVQ4aWNSVjFPb0UzYzNKNTFhb0tQZHdE?=
 =?utf-8?Q?YyEft6aPGiXkBlxg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7BD550449D85C143A078E7B90241E548@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CYaE9NjqV6KyL83RxJQ8fEB5i+v4rbyMqel5pQI7EllxGAvseAGublie4cz2GYsR7gdzl9dRByCIXA4wvpQnCQUYkYjsowuikHcWutrRPVqRVi1aUzlje1bIgPWB4NAUxcbu7nF9kKdIYDSCWwxqVMV3qNus+GCGPTasNKCJyMuOv5QNVaRVwif13soKuetiB31Z1OA3RzW9HkoTXo1yfVfvNnoxkfwY1gmTw+1Ne0cpbNGv35S/IMmUOVxSCOoQlDzK41GZVtLSxKL9adOw4tDZSWJeDbvcU4BWHGoEB9M5F1X0nZ68mJSdLYCQM5+hmLJWl/IsV229Xiw+RqEYuA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d990d643-c538-4886-58b1-08df5f5147ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:58:01.4127 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: maAqgLDhyulCP8XDW1Q3WCLmli6nZhsOScYNaO/sxgowdNfQAdIUA0xwmzVWXY1+H6heFngZoeFuORC7Wnxm1uRuIqDF/VmPjnpVaH66urw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR02MB9097
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfX5LizH+iK0fUN
 cgVTJaJMKe0R9hNg82AzTk4V64t+Isuw49PahPINc0Zy29Vhzh3k+Q8z1IBeHmGRpdFCXvm6HYJ
 6Df7Ugs4uLc6hn1b0htn+Z2gB/EcLUcjHtZvASRFQin/VpArKymRwaqs3uudsIlBW7xBgCkjdJJ
 GLnFs0fPiNRlyU+p2b/z+TPgb8VLvtTVMIlJbJsKiCu0NiBRv7wdFhNObmDzLpYv6noUp+pVe9u
 6oCCmGdyErX1FdQtWG+vhjRK/PLGLfI/0eDmri18mv6p/mhb07tVdWgwh/8/opJz0nSvC0DTfHg
 3R2ZeLTM/CqKRBszs3YwEmZkdLNx6yvhXmWifsvL77dtmA2Lux9NdkSUTUtsdOg/lE701A0ebIu
 PzxmpItaVY0dL2A7wls7hEfca0ue/c1L7QGZHJJmrxJAblEnDyzKAd1yZrDBjWuiL1I1s98soe1
 5p98UeIymFiQM4WnNNA==
X-Proofpoint-ORIG-GUID: hhvMpV0G6lJBgR0ZFJJjpuU57fgJZ-t7
X-Authority-Analysis: v=2.4 cv=MdL5KJ/f c=1 sm=1 tr=0 ts=6b29063c cx=c_pps
 a=vXaAVha9trvDieRJfPSLuA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22 a=20KFwNOVAAAA:8
 a=64Cc0HZtAAAA:8 a=EIhF9nXGNgUtiRsoWUMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: hhvMpV0G6lJBgR0ZFJJjpuU57fgJZ-t7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfX3Y14mXtpCiTC
 NUluqS5bHLvLR5s17oM/1rWShgjedeXoXhFkpC4lS7wVQuDyv+yeb4F09q23vHG5t0+c2KUuhLv
 rAfTu/G4GPSJDRAv56q7koKJfpEdOdQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

DQoNCj4gT24gMyBEZWMgMjAyNiwgYXQgMTA6MznigK9QTSwgRXJpYyBBdWdlciA8ZXJpYy5hdWdl
ckByZWRoYXQuY29tPiB3cm90ZToNCj4gDQo+ICEtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiAgQ0FVVElPTjogRXh0
ZXJuYWwgRW1haWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gTm93IHRoZSBpbmZyYXN0cnVj
dHVyZSBpcyBpbiBwbGFjZSBsZXQncyB0cmlnZ2VyIHRoZQ0KPiBTWVNSRUcgcHJvcCB1cGRhdGUg
aW4gdGhlIEtWTSBjb2RlLiBUaGlzIGlzIGRvbmUgaW4gYm90aA0KPiBrdm1fYXJjaF9pbml0X3Zj
cHUoKSBhbmQga3ZtX2FybV9yZXNldF92Y3B1KCkgYWZ0ZXIgdGhlIGZpbmFsDQo+IHZjcHUgaGFz
IGJlZW4gaW5pdGlhbGl6ZWQgd2l0aCB0aGUgcHJvcGVyIGt2bSBpbml0IHNldHRpbmdzIGFuZA0K
PiBiZWZvcmUga3Ztc3RhdGUgaXMgc3luY2VkIGJhY2sgdG8gdGhlIGNwcmVnIGxpc3QuDQo+IA0K
PiBTaWduZWQtb2ZmLWJ5OiBFcmljIEF1Z2VyIDxlcmljLmF1Z2VyQHJlZGhhdC5jb20+DQpSZXZp
ZXdlZC1ieTogS2h1c2hpdCBTaGFoIDxraHVzaGl0LnNoYWhAbnV0YW5peC5jb20+DQoNClRoYW5r
cywNCktodXNoaXQNCj4gLS0tDQo+IA0KPiB2MTAgLT4gdjExOg0KPiAtIGdldCByaWQgb2Yga3Zt
X2FybV9hcHBseV9zeXNyZWdfcHJvcHMoKSBhbmQgdXNlIGRpcmVjdGx5DQo+ICBrdm1fYXJtX3Nl
dF9pZHJlZ19maWVsZA0KPiANCj4gdjkgLT4gdjEwDQo+IC0gdXNlIFZhbHVlUmFuZ2UNCj4gLS0t
DQo+IHRhcmdldC9hcm0va3ZtLmMgfCAxMiArKysrKysrKysrLS0NCj4gMSBmaWxlIGNoYW5nZWQs
IDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGFy
Z2V0L2FybS9rdm0uYyBiL3RhcmdldC9hcm0va3ZtLmMNCj4gaW5kZXggYzg0YjMwNGUwMy4uYTdm
OGYwYzQ2YiAxMDA2NDQNCj4gLS0tIGEvdGFyZ2V0L2FybS9rdm0uYw0KPiArKysgYi90YXJnZXQv
YXJtL2t2bS5jDQo+IEBAIC0xMjU5LDcgKzEyNTksNyBAQCBib29sIGt2bV9hcm1fY3B1X3Bvc3Rf
bG9hZChBUk1DUFUgKmNwdSkNCj4gICAgIHJldHVybiB0cnVlOw0KPiB9DQo+IA0KPiAtc3RhdGlj
IGludCBHX0dOVUNfVU5VU0VEDQo+ICtzdGF0aWMgaW50DQo+IGt2bV9hcm1fc2V0X2lkcmVnX2Zp
ZWxkKEFSTUNQVSAqY3B1LCBBUk02NFN5c1JlZ0ZpZWxkICpmaWVsZCwNCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgdWludDY0X3QgbmV3ZnYsIHVpbnQ2NF90ICphcHBsaWVkZnYsIEVycm9yICoq
ZXJycCkNCj4gew0KPiBAQCAtMTMyNSw2ICsxMzI1LDkgQEAgdm9pZCBrdm1fYXJtX3Jlc2V0X3Zj
cHUoQVJNQ1BVICpjcHUpDQo+ICAgICAgICAgZnByaW50ZihzdGRlcnIsICJrdm1fYXJtX3ZjcHVf
aW5pdCBmYWlsZWQ6ICVzXG4iLCBzdHJlcnJvcigtcmV0KSk7DQo+ICAgICAgICAgYWJvcnQoKTsN
Cj4gICAgIH0NCj4gKw0KPiArICAgIGFybV9jcHVfYXBwbHlfc3lzcmVnX3Byb3BzKGNwdSwga3Zt
X2FybV9zZXRfaWRyZWdfZmllbGQsICZlcnJvcl9hYm9ydCk7DQo+ICsNCj4gICAgIGlmICghd3Jp
dGVfa3Ztc3RhdGVfdG9fbGlzdChjcHUpKSB7DQo+ICAgICAgICAgZnByaW50ZihzdGRlcnIsICJ3
cml0ZV9rdm1zdGF0ZV90b19saXN0IGZhaWxlZFxuIik7DQo+ICAgICAgICAgYWJvcnQoKTsNCj4g
QEAgLTIyODYsNyArMjI4OSwxMiBAQCBpbnQga3ZtX2FyY2hfaW5pdF92Y3B1KENQVVN0YXRlICpj
cywgRXJyb3IgKiplcnJwKQ0KPiAgICAgICAgIHJldHVybiByZXQ7DQo+ICAgICB9DQo+ICAgICBT
RVRfSURSRUcoJmNwdS0+aXNhciwgTVBJRFIsIG1waWRyKTsNCj4gLSAgICBjcHUtPm1wX2FmZmlu
aXR5ID0gbXBpZHIgJiBBUk02NF9BRkZJTklUWV9NQVNLOw0KPiArDQo+ICsgICAgcmV0ID0gYXJt
X2NwdV9hcHBseV9zeXNyZWdfcHJvcHMoY3B1LCBrdm1fYXJtX3NldF9pZHJlZ19maWVsZCwgZXJy
cCk7DQo+ICsgICAgaWYgKHJldCkgew0KPiArICAgICAgICByZXR1cm4gcmV0Ow0KPiArICAgIH0N
Cj4gKyAgICBjcHUtPm1wX2FmZmluaXR5ID0gR0VUX0lEUkVHKCZjcHUtPmlzYXIsIE1QSURSKSAm
IEFSTTY0X0FGRklOSVRZX01BU0s7DQo+IA0KPiAgICAgcmV0ID0gc3luY192Y3B1X2lkcmVnc19m
cm9tX2t2bShjcHUpOw0KPiAgICAgaWYgKHJldCkgew0KPiAtLSANCj4gMi41Ni4xDQo+IA0KDQo=

