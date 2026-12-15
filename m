Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC91E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=xwGz25/+;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=qMwh3ACn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVWv-00062H-5o; Tue, 15 Dec 2026 11:37:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdVWn-00061v-Kn
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:37:25 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xdVWk-0000Yz-78
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:37:25 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1G3D4130624; Tue, 15 Dec 2026 08:37:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=BwjiO7uTgrctSPyvZeRJnSYpDDqkE8CrgYBzdRZOn
 yE=; b=xwGz25/+1wNKP+N1mYhlKnkAIAgj6pC7r8nI3nFwvLpsGQHDrqzjzEGzj
 wNPW1nSq2GOvsuEubDssLycEhKW2PgvX6kR8irx74n0vAbwaP/hsrFuTdhT8A1Jj
 vZ2sq0vKFzWPmdfif0FCbrXt/5ONjd2YklCFjk1bOPUYwxJkILEIdrp0QrbHjHpv
 pXGU/MzTE2jhhMWKxyrPSwFub6GrcsLEFcReowFSU943qiAlPWQDodkEsMPclWXC
 b9JuGkzZkehnfEKMN/IhixGzDc6j9xFXlEASjHRCvqPlgTRMfeeS7ykNGTeJpPNs
 lSeppJqxh05WbkUmYya2rGTCa4+gA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023113.outbound.protection.outlook.com
 [40.107.201.113])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjaqmves3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 08:37:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L0wgDLFhP1ijHFBCLbwuK48jUpKgd2PauifQWThpNPb1I0sTkytj45WTx4vMBGkeFQhu6ChzwDJ63hQL97Hgc8ML9bA1yVK2kQUbEBEv3Wfm6c3tQf3t+1GsGB/DX+IDOBpT81hQGDLafitPWLi+HuRq5FHfChqPgopIkbJI6CHCqMevrPac8/+AdIf0gAIF0DbeFZXLVnM9c2oBvgEyK2v9NVde0eooRTO+lQEcR7OAdRC/AlZFbI7E2MH6+i1ml1yVd/M3EYgCtpeuKpxx8H82gdtMbkcTT5j9TwfL/FRBk1n3aEUGErI5tDkd2KtDKxsNQVVWPBz2yLmEkZk1cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BwjiO7uTgrctSPyvZeRJnSYpDDqkE8CrgYBzdRZOnyE=;
 b=vausRtOwXxJWUyxP4WoqWXCzmV92wwNnam1JGK0JVkcU1CbU1albfEOIU9Ibeivhp9eei6tpxDgDaCBHjMApjeQA3CyxeNbhiRKJ9svW4Ps7vnLmpOed9ZOLyCbQSx18nlREu5xIlr7dGD8LgRP9fTlxpDq6TPBJ1PKQvoxRyCelT1xfzZxkeQa+0g50Zmqh7r4ybkTyoPvrT4jgwTXAFVjW0iwgdblJJTOef5PFuv1D27yENKY2HBUcKBMkVPBlZI+9SezSZ3aCZFi9spB0ptmgcxdjCS79qLc3iI3tAm30qtuGorMY4t/JeHRLPPExKtaoSyV4FGlliVsTmCriGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BwjiO7uTgrctSPyvZeRJnSYpDDqkE8CrgYBzdRZOnyE=;
 b=qMwh3ACnDCTk1O8DgDWITnJ+HDs+OofWX6vSbbMjuUyLcRwF3Gkd111a9ClobzwwzwQ0+u6iLpQ5MGNqvzHhG8zkZMkbAjIA9Ka+Dxc6rO45SIARhU6J2+Tlbq2S+Htc7eWVwvqi8E+ohpzM0LxfHG+FycC1iPq11fOY7ihvZRjyR6JaKbE4yBap0aDrCwaXQkIkZ/eEHNYuphp8O3rQx0+9YpByeCiVoOoFItMZasUKAgyUn0Vafdg2XnEXKv9+FYwiKdoZIjUc4ncXArh6dW8jXejZhQ7zNAIMp0Lfdh4BK7XQEVZE0zvKD78mxW33btNg6eWF59uLI5p3AG/DgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SA1PR02MB8494.namprd02.prod.outlook.com (2603:10b6:806:1f9::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 16:37:13 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:37:12 +0000
Message-ID: <029dfa49-d5d8-4d65-8dbb-e8b3559a928a@nutanix.com>
Date: Tue, 15 Dec 2026 16:37:07 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
 <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
 <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
 <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
 <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
 <1ab6f6aa-51ea-4521-af89-60604b3c4714@oss.qualcomm.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <1ab6f6aa-51ea-4521-af89-60604b3c4714@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0275.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37a::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SA1PR02MB8494:EE_
X-MS-Office365-Filtering-Correlation-Id: 850b6334-1d76-4dac-7324-08df5ac9ab9b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|261026130827099003|6133799003|261021135927099003|261021123027099003|261021121427099003|261022113327099003|261022115727099003|261021130227099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: PXwPdB7WqyeQdgRFW+TIKeIThQKMsmkQiwaYroYfRx12pyWc1fUpPK3QF30VPgPBacjCz2soZ3JoI+VWMomJ/BRCgcvQVt37TAMV4/mN+iJ7uJZHZlZmyDwhvOLVGi0JBvZM6ylYaXi4Kz/nStzPzqBKOIhXXePTIPBdlungBvSUOh6ow6t2T99PusG2luJ2bsJEtUPZbZBJqNOAEiRdPTklpN9A/NsL5g1jHu+QYif8mZdI8C1boueFvxPpua5aTcpfD2EZDhPCCU5jG29482eh3kVdWmrsmAHOAoVy8IVYQjENkJQ0g33kw/1Gaj9L5VJbZHyxeLpS6bgi4Z15uPCU+GbAt8R3gg23qXkDQLbtcL3VZjekk+255LZ5F010kckN4jsQdcoC5DUZ8VOmMPMqn0D7rAdn9w58C6ihT8ngIFRoJc9uZMoxBnJUqzxZo+m0OyQQgV2ZC54gtUzadXGoEwhG6tfwLP4NUstYTt6Ng4F7N38vmprWlReaUX0axlzvS2U28VrluQQ9Ezj7TjcP97aqTUiZhbFh1l1w1JBe5rOh4h/YGe0gjUTrknFxQQEeGlJWMGpEsU6gSC9+rLKFa0ZAmd1YeHvhxM/lOg0/MrkbCrDq3m1xEgtrfgzW
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(261026130827099003)(6133799003)(261021135927099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022115727099003)(261021130227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MW9HakY4NDhHNmZZU1ZHUWFjTTRmVFFjNkxSVWp0Nm9KcGJySi9pZXVQMjB2?=
 =?utf-8?B?Ujd4ZUdDZHN6eUZHRjY2WW9jNURFMW1nTVRoVlI4R2g5UXRkMEtlNUlMTjBB?=
 =?utf-8?B?RTRwRXdqSm9Ob3NtMHdxZ2RuWDdRcXV2MEJ6bzFnYjQwMkF4UHJXRUR5UjVY?=
 =?utf-8?B?MU5OVUhha1JiWmtmQVdwcTRKVEFYdkx3Zkw3UWtYcm1KUUtMNS9nY1ZmNGEw?=
 =?utf-8?B?UXN2YmdzVllaWm0zRk40TzloTUNrUlZraVRBTm9hNGwwVGFLcy8xOWdRTTY1?=
 =?utf-8?B?ZTdoK0Y0S1ZBcEo1QmVkTnQzWFRscDhmS2dDV3dIQitkbUF5ZmxzckZEM0ps?=
 =?utf-8?B?YUZtOTBSb21teVhMRzFRSFZURVJmK1JKQTdMMUU0RDg0NmdhdDl6NlNXWVBi?=
 =?utf-8?B?bkg3SWlXNTltSHk2NDY0S3JOUlpISWFCdGJHbjFORERobCtHb1h4eE5YOHFF?=
 =?utf-8?B?UTIrd2FmM083R0g5N0R1Ky9tM1hmUndCVzFXc2RYV1lGLzl3aE51NXhkNFhZ?=
 =?utf-8?B?N3NSRThvOTVkb2VOTzhXakJ6Q1crSUhJZXp6ZldKMWFPZGUyaW5XNmRaYWhM?=
 =?utf-8?B?b3p5dWNHbUxCTmNXTGlEUm8yaWZXc1NTYVJiNWlDSkI0UExvYnZwOFhsdE9S?=
 =?utf-8?B?Y3QrckpLZ0htVnJIdWl6L1V5TDQ5YmZqTXFkaTJ5RXB1bTErSUVmQURIOC84?=
 =?utf-8?B?cnRPc0p2MlhQTEZsWURycDhILzVUWWVlemdvQWk3ME1sbVlFZVBMSTFpaHVz?=
 =?utf-8?B?bEhpcGtudnNyd1VFcVBXbEpGbGRObVZjN3BLTmxXSU8vL3hrek9Fd0o0dlhm?=
 =?utf-8?B?QnBEY1llNUhhaXBxQXkxeGZXaG0vam1va1JHUWJCUzlRU0k4K0pvWjFJQXB6?=
 =?utf-8?B?bEVvNkZmTWZ1L29icUtTdjBscFp3cXpjbVFmZ082enJlcDBHdGdyUnRTMFVl?=
 =?utf-8?B?VmF4alVyVGx6dTRROUJKUTF1TVArQlBvelozSWR4TlNoNFdUQis1ZHZaMTcw?=
 =?utf-8?B?RG5wcDhUbGxkMEJRQ3RicGtBVDNZMFE1dVZxUTJFd2JoQ3ZiV0FXZUVqSnNX?=
 =?utf-8?B?YWQ5WWdQUDM0ZDV0RWRJYjFQVDdhNGp3cG5Zbm1BM1NwVmlBL0l0QXp1SSt3?=
 =?utf-8?B?TE9ZVktuZTJjSHMwY2JpeW5kZjNWTWo3YkZpZjZVbUEzbkxGb29qa1pqMGNx?=
 =?utf-8?B?MlBGOGoyblI4cE5aLzRJdDJzYWdSR3VTcTFSR3IrcXNFdkNrL2NORUN0Qnpy?=
 =?utf-8?B?MncvR1N0enk0RkUwRGFCZ0NMdllCVGJKSGdxZFJxaFFRN01ta0x6cUdpeG9t?=
 =?utf-8?B?UkVxUG40ek1KK0EyQVh3U29vWXl6M1g0dDh6Nm9Da2w1WFZMM3IraXkyeXBs?=
 =?utf-8?B?TGtML3hJSnM3SXF0cnlQc1l6cFErR1lXMHlSQnpuQkNEV3g0WitIMFB0ZDVZ?=
 =?utf-8?B?VTVWN1hnaklmQkh4dU5NU0VRTk5rUDhSeVNMT1NRTjlWT2Z6aXpsR1gxZy9T?=
 =?utf-8?B?Q2RWc1k4N0dOMFVLallSckRqb0JaMHZDRVVjTnI1ODR5WHhPd24wY21uKzVX?=
 =?utf-8?B?cVM2dldJYXo0UFNnRjRkMS85VTFOMkhQQnAzS21lejJFRGJkNllDaHNmWW9X?=
 =?utf-8?B?UHkxZHE0TWQrbi9rNlkyeXorLy80K1QybmZuWGg4NU0xc3VEWGl0WnRPODlM?=
 =?utf-8?B?d1AvWmNNTktNWEhOK3ZGUFczdERObkt4ZjBGTkM1NzYrVC8xdnoxVDI4bFBP?=
 =?utf-8?B?U1RGZ1J0R0RBQmRYVTltTVBiVDc2Z01BZEF0QnFVeGZWTFdESUUxb05IbXVK?=
 =?utf-8?B?dENpbUdVVmhvV1pYdjdKVFYvL0pwUWNJRFRGWHhoUUwxcVJhQXcyZUpsOXRx?=
 =?utf-8?B?S2RXQmNYam8vZ25wNnJoNi85SkMva0hKNXJTZVJNSHJrcVQ5SHpaeGQyTGxH?=
 =?utf-8?B?YU5Faldkb0ZTUGRRdWVKc2p3eTllNWc1U01OMDdYcTQvOGJrUTBoVGxhdVFv?=
 =?utf-8?B?c2RsUkYrZ1U3Rmp0c0Rpa3F5azVFVkJMZ0FuZHU5Ky9JSG5mbjFrMzBOMU9O?=
 =?utf-8?B?R0VlYVYzZHJzaEkwaW9pbG5sRWlzZnpQZURmbjVRQWhhcmFqRkZ5OHlWTHUy?=
 =?utf-8?B?MFBiVGZkV3VGOTVSbjMxQ25xRjIzWjlkZ2EzZkVjWnRZQmdRYm42Y2JjSWtT?=
 =?utf-8?B?SGF6L09zM2xPWWR3Sks2NHhFYmc2UHRGcXhYK0pYNTVqdHEwMTBVWDEyNkM4?=
 =?utf-8?B?eEVwZXVPNXFXU2JpbmE5ZUcwOUVlY0RFclBKazJieS9CWSsrdThzNHpVZUtP?=
 =?utf-8?B?TnlJMzZaSjdCUDhVWm5GeHZuSkN6OGVmR2hPb0YxMk1UdWw3Z0hlV2tmQ0lY?=
 =?utf-8?Q?pzLUYB6ZPB7gSn/A=3D?=
X-Exchange-RoutingPolicyChecked: RoEmPY9XsCulGi46rDR+9HW/DffXeXrndTDN+w3BzG5nhNAOzXDIkf+XTstKhu79OHwr43nifgOt2mkEyWu6G93j063b7n6wCjw5vzd8bviVF6zXxZ59DvGPSevjXOZ4Q975pi2hteu+5FoqFCB6j1N8obgpxpgtQ+GwfM9AKF3+EVQWWfQqOjLyyL6ajFcb/JxFRGSrbtu++aYsXc7bTr4h3RyXKCT3IZ0hBIyBAPOoJtq1lbdZDiaJG3GL+VA9BBRY6Ij8YmH2wh1uVFB7Kld6OZeXh9Cef/L9o+3jAbxi8te49jKIRTCE7l1CwWjpnuySWTICFR0RdKCRgPincA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 850b6334-1d76-4dac-7324-08df5ac9ab9b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:37:12.5787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JaraDUqQotv682/vUwCtxo4IDOnFM9EKYWacg85m0VO/UiJwyt6tatuoJa5cEDV4G32vVOLut2VpoThFVMaNQt7DEz1vUD5A8jI02XJXKUA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR02MB8494
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NiBTYWx0ZWRfXwKN3Jp7wFaq1
 2HY7yyFXfsLNqtK+G0OO8bmGGV+scga9CbbImt7OCZl1rvnyYhukAF9UPQviH0AYwxr1KIQ7cb4
 4v6vNz7PGD2MAemwfDkGKmM/Vv13BG8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NiBTYWx0ZWRfX+Ant8ApQGfIA
 d/nVzC2KOUKW/+VVPEGYS3JVYFHhFdJbLFdjEwz7rt4aOCRLMiyMCtc5tnNu9E8qJT0YPH4gS2O
 +tcIFUJwRsTb7iMrsX3mC+Ut9amiQxr4T5B+LOjaPTkpuXH9iZYCiYK8kr36w0DeQUJTXzAxhfA
 4ZujYck6ipKP1BbubTGALQ+IJtWpZHCTNpi8/E89rbe8esB9fMWp8oVfKHGfO17XfBBDsvaJPx3
 KzukXULqQU1KwpP6ocQura/iA2+dMyKdYnDcLxnIdS8FO/Z5jzFdEO2NdPrCMLigRV/CCgo0Qz8
 Slg/zzYolXJ9X2fAHSvTVGLDIJsnpjWDRpHFPbjJyMtqBUVH93A5LtsGY7Y4BJS3ZH6mVbuKSb7
 WO7ytJJmnp5lUOU/zyJN+WOtLW6mZvP+F88528lfOQSmpsynhJp8v/GwZIR9/JnuKMGWoqbvKja
 4iQLFVo6trlkjNSBRlg==
X-Authority-Analysis: v=2.4 cv=esZKXYpX c=1 sm=1 tr=0 ts=6b216cbc cx=c_pps
 a=vL0jU3dZPGfqiLyGZ87aZA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=GaQpPoNlAAAA:8 a=64Cc0HZtAAAA:8 a=Elw5naGM7V0tD2S_vX8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-ORIG-GUID: OKrXQ1Hut1DXNJxINnXDcCFH_nejJBs_
X-Proofpoint-GUID: OKrXQ1Hut1DXNJxINnXDcCFH_nejJBs_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:29, Pierrick Bouvier wrote:

> On 12/10/2026 1:59 PM, Mark Cave-Ayland wrote:
>> On 10/12/2026 21:32, Pierrick Bouvier wrote:
>>
>> Hi Pierrick,
>>
>>> On 12/10/2026 1:00 PM, Mark Cave-Ayland wrote:
>>>> On 10/12/2026 18:25, Peter Maydell wrote:
>>>>
>>>>> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
>>>>> <mark.caveayland@nutanix.com> wrote:
>>>>>>
>>>>>> On 10/12/2026 10:26, Peter Maydell wrote:
>>>>>>> I think that where the bus we're modelling has a concept of "devices
>>>>>>> on this bus can issue memory transactions", we should typically
>>>>>>> handle
>>>>>>> that with bus-specific code. We already do that for PCI (usually
>>>>>>> device
>>>>>>> use pci_dma_write() and friends, which work by getting the
>>>>>>> AddressSpace
>>>>>>> for the PCI device using pci_get_address_space(); the AS is set up
>>>>>>> appropriately so the devices (ideally at least) see what they ought
>>>>>>> to see.)
>>>>>>
>>>>>> Yes: this was certainly one of the examples I was thinking of.
>>>>>>
>>>>>>> Where the device we're modelling is just something that can issue
>>>>>>> memory transactions and isn't on a particularly well-defined bus,
>>>>>>> the best way to model that is for it to have its own AddressSpace
>>>>>>> (initialized by passing it a MemoryRegion* that defines what it
>>>>>>> can see). This is likely to be the case for anything that today we
>>>>>>> model as a SysBus device. I think of this as the outgoing-transaction
>>>>>>> equivalent to the "expose some MemoryRegions" interface that these
>>>>>>> devices use for their incoming transactions. (The way an SoC or
>>>>>>> board model can wire the MRs up is very roughly modelling an
>>>>>>> "interconnect".)
>>>>>>
>>>>>> I'm just about in agreement here, although I'm wondering why does each
>>>>>> individual device require its own address space? In the PCI example
>>>>>> you
>>>>>> mention above, there is a single AddressSpace which is stored in
>>>>>> PCIBus
>>>>>> which is passed to all the devices.
>>>>>
>>>>> If every device on a bus has the same view of the world, sure,
>>>>> we can do that. But where they don't, we can't. And "sysbus"
>>>>> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
>>>>> every sysbus device has the same view of the world, so they
>>>>> can't share an AddressSpace.
>>>>>
>>>>>> Can we not use a similar approach and pass the AddressSpace into the
>>>>>> device? For a set of SysBus devices they should also effectively share
>>>>>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>>>>>> QOM-ify AddressSpace" series?).
>>>>>
>>>>> This isn't how the design is intended to work. You pass in
>>>>> MemoryRegions, not AddressSpaces. This is because you don't
>>>>> know if the object you're passing the MR to is going to directly
>>>>> use it as its target for doing DMA, or if it's just using the MR
>>>>> and assembling more things into it and passing it on (like what an
>>>>> SoC does). It's only within a device which is an initiator of memory
>>>>> transactions that you create an AddressSpace. The AS is effectively
>>>>> the API for "I can do outbound memory transactions".
>>>>
>>>> Thanks for explanation. I feel I must be missing something here as to
>>>> how the SoCs are dispatching DMA memory accesses for MMIO devices, and
>>>> how this is different to buses such as PCI and ISA. Can you point me
>>>> towards an example device?
>>>>
>>>
>>> All the devices that currently use address_space_memory or
>>> physical_memory_{read,write}.
>>>
>>> For instance, the dma controllers:
>>>
>>> k230_gsdma, pl330, xlnx_dpdma, xlnx-zynq-devcfg, i8257, sifive_pdma,
>>> rc4030, omap soc_dma, next-cube, ppc440_uc.
>>>
>>> In addition, some other devices do direct access too:
>>> - network: ftgmac100, npcm7xx_emc, npcm_gmac, imx_fec, ...
>>> - usb: ehci-sysbus, ohci-sysbus, xhci-sysbus, ...
>>> - storage;: ahci-sysbus, macio IDE, mac_dbdma/macio, sdhci, ...
>>>
>>> and many others I didn't list here.
>>>
>>> As Peter said, some devices have a direct access without going through a
>>> bus, and the existing API is basically a mix of:
>>> - physical_memory_read/write
>>> - address_space_*
>>> - dma_memory_*
>>>
>>> The two last are good and can stay as they are, we just need to get rid
>>> of the global address_space_memory. Also, we need to replace
>>> physical_memory_read/write, with address_space_*.
>>>   From what I understand dma_memory_read/write simply add a memory barrier
>>> over address_space_read/write.
>>
>> I do understand the aim of this series is to completely remove
>> address_space_memory and physical_memory_{read,write}, and I also agree
>> this is a good thing. The part I was querying above was this part in
>> Peter's reply:
>>
>>>>> This is because you don't
>>>>> know if the object you're passing the MR to is going to directly
>>>>> use it as its target for doing DMA, or if it's just using the MR
>>>>> and assembling more things into it and passing it on (like what an
>>>>> SoC does).
>>
>> Specifically the question is what are these SoCs doing which means it
>> isn't possible to pass in a (mostly shared) AddressSpace and simply
>> dispatch the access via address_space_write() and address_space_read()?
>>
>> The suggestion above is that each MMIO-mapped device requires a unique
>> AddressSpace due to some dynamic memory region mappings that are being
>> implemented somewhere in a SoC. A device on a PCI bus can already manage
>> this using various QEMU IOMMU APIs on the shared PCI AddressSpace, so
>> I'm curious to understand why the SoC world is different here.
>>
> 
> 1. Address space is not a QOM model, so it can't be passed as a
>    property. You have to inherit from a class providing it or get it via
>    a function.

That's true: as an aside there was Akihiko Odaki's series at 
https://patchew.org/QEMU/20250917-qom-v1-0-7262db7b0a84@rsg.ci.i.u-tokyo.ac.jp/ 
which did the conversion. It looks like it was reviewed, but never 
applied...

> 2. It holds very specific state:
>     - bounce buffer state: for writing to non ram region
>       I don't know this very well at the moment.
>     - client_list: who to notify once this write is done
> 3. creating the as is cheap. Underlying flatview is shared between
>     address spaces, so you don't gain anything by sharing as.
> 
> MemoryRegion represent the mapping, AddressSpace the access, and that's
> why the first is shared, but the second should not.

Hmmm that's true, each AddressSpace has its own bounce buffer which 
means it is restricted in terms of the simultaneous mappings. I'd 
forgotten about that.

> Looking more closely (thanks for pushing me to do it), PCI do *not*
> share their address space. You'll find that each pci device has a
> distinct bus_master_as (shared in class code, but not for instances).
> It's initialized from bus_master_container_region, which is the shared
> region. This region is an alias from dma_as->root, which comes from
>    AddressSpace *dma_as = pci_device_iommu_address_space(pci_dev);
> This returns the memory region given by each iommu through
> .get_address_space callback.
> I agree that's a bit confusing that we get the shared region through an
> address space, but in the end, no address space is shared among PCI devices.

Ah yes, you're right - whilst the AddressSpace is returned from 
pci_device_iommu_address_space(), each PCIDevice creates an alias 
MemoryRegion onto dma_as->root, and then uses that alias as the root of 
its own AddressSpace. Apologies for the misunderstanding.

> So in the end, each PCI device has its own address space, with
> underlying region matching what their iommu wants them to see.
> 
>  From this, this comforts me that sharing address space is not the right
> pattern, no matter which bus you're sitting on. Thus, passing memory
> regions as properties and creating private as seems like the way to go.

Agreed, sharing the AddressSpace doesn't sound correct in this case. I 
do wonder what the best way to set this property is in the case of 
user-createable devices, but it seems Peter has a plan for that.

>>>    >> (I vaguely thought we had some provision for "if two ASes are
>>>>> both working with the same root MemoryRegion then share some
>>>>> of the internals", but can't find it. Maybe it was just a proposal.)
>>>>>
>>>>>> Another approach I've seen in the i8257 ISA DMA controller
>>>>>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA
>>>>>> accesses:
>>>>>> maybe this would be a better for more dynamic scenarios such as
>>>>>> hotplug
>>>>>> and IOMMU?
>>>>>
>>>>> i8257.c seems to do DMA by direct calls to physical_memory_read()
>>>>> and physical_memory_write(). This is the kind of "assume every
>>>>> device has the same view of the world" that we want to remove.
>>>> Oh I definitely wasn't suggesting we want to use this approach
>>>> everywhere - the question was whether it makes sense to design a more
>>>> formal QOM DMA interface for this purpose.
>>>>
>>>
>>> It could maybe help to follow the code, but I don't see how we could
>>> ensure the right thing is used in the right place. All the API we have
>>> that are supposed to be "clearer" without cleaning the old ones end up
>>> being used wrongly.
>>>
>>> I didn't audit all the uses of dma_memory_read/write, but I'm pretty
>>> sure at least one of them does not really require the barrier it's
>>> supposed to add.
>>>
>>> Also, the logic that a device owns its personal link to physical memory
>>> (address space) is a good design IMHO. Moving that out makes things
>>> harder to follow.

ATB,

Mark.


