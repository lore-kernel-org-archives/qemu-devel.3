Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8FF606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=paNPeEUt;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=kIE6+qxV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xblFh-0007MY-TR; Thu, 10 Dec 2026 16:00:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xblFU-0007C9-RB
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:00:27 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xblFS-0000eu-Gn
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:00:20 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BADSbXU3117674; Thu, 10 Dec 2026 13:00:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=erN8vPRkCCRqUH373BXv7tacJH4yDXoxyFTi7KwpK
 Gk=; b=paNPeEUtOfCLLNbr1OVA2vAwXg07jh7LFV0UCLK0fau7YGQ8O0Y8B3Sbv
 I0SmfTM7YTvpYEuDuAFGeuvpiPJXMW8wk+9Et+uP3dxB/YbgZsq7GrWcqYLYvQRh
 vmdtLLPOhpaxJ2jr4CqcXEKh1cVUcUMXQX/NR8x9Dj+nmMNZ2WKNZE1d5OB2HzwC
 OTPEh8aEF3FxTL//zRgKkBzJRKxvltM8n766Crh0JtAYSGmEgxgPX5qjK/DuF+yR
 HW4pvYRSP/dM1kBbJclfejgrC3Qkb+jUjcZacnDnwYl6AnD9Eth8tdZR0H8MbzFP
 lEMxTF7cSvIVPEUCTj/saWlIGYkPA==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11021120.outbound.protection.outlook.com [52.101.52.120])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jfcbyuqt6-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 13:00:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SIhu7WIfmHf9DqeTFMB3h3DdXvsc0vZFHij6JSobOZdoPhSDzzkiPe8u+Av9PSLgXuQNsv1hYNC5Kssd2InjhS5ZPPAGAqBVYEPezG9Wm/FHIy++Ydv7j5swU2MHz2DPtX90mFboPk1WsEkX5rmXyqd+ZHqJfHYvE85XTKIEYQBRu8aUH1LLF/Q4vK7VrBY9BWCVzty8i8UbtRwNDOfVOnqpcixJ3rLfXbxl3dNBmGoWXDfMV/qGDV4sRdPDK+GqGGkpRS2EDMTWrRTejbL652AaVC+Sc6BwqCz2S2YNBdemOKqIamC1TRGhGhjWvq9VDKx1tyu8sDMcFnJLrnknaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=erN8vPRkCCRqUH373BXv7tacJH4yDXoxyFTi7KwpKGk=;
 b=uC0IHrTATsY/utIULaXMhdh9RWhuShhv1TGciiKglIi6/2MARXNQc74J7D9jLvfA3F2JEmv4GRfD/4NfQntUtFDldXSJOQrLz2o0gXCKuTiopvOmyqN+bDERbJoJWV53uGCgzWUxOnWJ0P9FDbXULkzTuGdB+xEYJJCOnbY7RPMJRMLvxzH4AdEIosUXlddg/BWtV+z3NSewUPCoJKDbw2Tk9vFYKMIRicubjJ7JqfWeN30exIsO7rPwfdwI+zNBKQSlER6MZmbVp089GTB52KYCAYLDS/k5YO2yCp88EXSWPd3OJ49ZlCjAwrKqQ/GMtfYzpiw4cQw5LMH939s2HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erN8vPRkCCRqUH373BXv7tacJH4yDXoxyFTi7KwpKGk=;
 b=kIE6+qxVDxz+6nKm7Z7kL0U1QUcBGT/BP9r+81SibH3NpdTcnZA65BhrSbeWaiKXimWwliMOwtt8lY+gW8iUDJOU2biiJYtXuHjjPy1CzS3MDhAd2HEabH1KnpzgycfkiiOvRzy2jMF8tx6NSNukPilTVSLuM/RWqxe3Zmx+uEWh+50RI7NShzNYkO4W9OeWPPX/2TOakscioBysmN66XDMoX98nztX/9G66b8GCHWakRyJLwC+gunusllmCSsZlD8AyE+xsR3NwKi2zsh8WZvb3B99oLx+Z2sX/TDHY+CRc8wv/ElMXLNx/Vvw9H9x4IQ+R54aI6ztJqxz/VjEehQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH4PPF1E41998A1.namprd02.prod.outlook.com (2603:10b6:518:1::646) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 21:00:10 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 21:00:10 +0000
Message-ID: <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
Date: Thu, 10 Dec 2026 21:00:04 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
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
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR21CA0019.namprd21.prod.outlook.com
 (2603:10b6:a03:114::29) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH4PPF1E41998A1:EE_
X-MS-Office365-Filtering-Correlation-Id: fb4de876-f316-4fe4-e618-08df570093d4
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|6133799003|22082099003|18002099003|10067099003|261022115727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261026130827099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261022075727099003|261022113327099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: PnCDC3R9evpTrNXVckNr/lUXbS7PF3O6Hva4P1EMxgAZVfj8dr+5Car0ZBp0k/N3MvUjtMKQoafO0FYX0nUAOcYfKA3Q49ScoWvm/wKOwFhCyzDelCwaLx6qfSYWsI7o/vjzc2ijA4axHshfVp749tj5mPMFDpjwj/YSxFrN/MAjevC+YEyeOhmsXaHd+WqtW8rcvDvPtHkRIM4zpdUKaYP/1g5r6N6w5GZ5xY0XJwQrTKEVvjRUaFbZ4fBVbA3XZyfrsLB6VwUPdZcqdsQv4Uq3Cf39zkhcHtYaWmsZvq8alP7fLusiqXhipnYvpNO4xbJVXm+LBMU4Vu3rTl+46jSjSJSb4WIdsflszu0Y3TaH0RQPTy/zl/GLQEQxYsU7VzTDXJaxmjHb8rf7vtpYeJZpZqArx/++Qj+OfG2XBiamFavUD58fqFQH5INesaEDgzphNpRVcSyruzhmHfFmEDMSu8WK2ZCNSCu8wgoo0yF5S7+VH+jpGNbYwB7W1NoPehfZSLayHA5rAkskvl9Rb+NTPujdIGwFHIW1vUrvOysXZbFFlEWiazOfLihJkhypQBQsp8XH5rAIqIoZCOzHF9PuIlzd40+kT/qBM5v/IWvH2GYV+C7Lpth0h7O6atrtXEbyRYf+enTWC+xeVB+XuxpjP3luhGDsYJRC1Fjt03s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261022115727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026130827099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022113327099003)(261021130227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b1ZQVXc0TFN2VFRKTjVVa3UxK3ZjQlgyRENrSWpIcitCUHd4bG5hVDBwWmNu?=
 =?utf-8?B?WUVrdGZpdUF6MVlHRDVpdVRJL2hMeTU3TzNqaWhVT3pIbC9mOW9JM2ZoTE1x?=
 =?utf-8?B?QUczbU9oeXVobzNacEZ3aFhhS0FWMXY5Smo0aG52ai9NNCtaM2cxVXpuUEZu?=
 =?utf-8?B?b2FnM3dac0VmQUxlN21NMnhRSklkZklEOStoQ0hYUko1dDdyU2N0d3R5U1Mw?=
 =?utf-8?B?SGZpajVSZGhCYUZlUXNZU0dwYXc0RndwZXdRRmNYRHowSzNOL2RKV04rNDZ0?=
 =?utf-8?B?WldDTFBqTFZFSHlGSE10Y2huRldhKzV6RHZEeTB2RWR3WjJ6Vjd4OVNEN1gz?=
 =?utf-8?B?MnFqUnBYS0Nub3p0UTJKTlFJNzR3VlRNdlJrejBVSGlSZzkzS3BIbGg4SE5J?=
 =?utf-8?B?RkJWalcxd2xZVHRmcEtFeC9KYktlTGUvVjZBZFFvbW1KWUJwak04Y3NSWDdP?=
 =?utf-8?B?cEhHMFhySEpsM2RINjlXaDdNN29aMzFkaGNBSy9NY3VvbEpCd0dQbkppY0VW?=
 =?utf-8?B?czZNL3hyNWhDZjJlRUpXUHM1SUZNQTVid2xINGJKc0tPUmllYUM5eWZHM1Jm?=
 =?utf-8?B?UFhzSGtoeTJMVzB1c01IVDE1cGZsZ1V5MFN6c0ZhYzZ4dFFYNXR0bTVTc0lQ?=
 =?utf-8?B?dFUzNDlRVnB5NHEyclNhNGJiaDc3UTFEcHVERDRCNWxCSTFyNTY4dUF0Z0xL?=
 =?utf-8?B?K29MYXQ0M002QUFsUEx4NTNlSFYxUncyYzBJNXEzREFqTzJubXVFZFpzNEU3?=
 =?utf-8?B?blZVWmhVSXFIcnBkaVhaOXBBNTY4WlZGWWU5Y0JhdWc1eUJOaE41SCsvNWVQ?=
 =?utf-8?B?TUl3aVlaSk1aeFViWXdiNllSN3JTODNjUW5JTVJuUDFoRnhac1Z4bzJRWTZv?=
 =?utf-8?B?NDg5dWd6akFDSVQwYWQxNnFqeStpcWZybzFNQTJwZ25BNXAxa1o4MEJUWlBv?=
 =?utf-8?B?SWxKZFN4TmhKNXY1cXdCWjNCQk5WZXNiZnpHSVhXN1ozWWlMYVNHVEg2cFBL?=
 =?utf-8?B?dVN5b2lHaXg4QytvQmhLcWVoWkJUTGpwNDNJRk1LREtZQmlBTnJudGJVZXJz?=
 =?utf-8?B?Rmk0bGtwbTdQSDN2K1AxdjBRSXJaVUxCc0lEUGIwTW1ybEpXYUdYY0tXMG5O?=
 =?utf-8?B?OVhrL0lSbncrMmRPQ2tJMXpoUXRyb1hiZ2RxalNIM1NTL014R0hHUER5NVM0?=
 =?utf-8?B?a0JvWmdWVUR3aUJtTS9Ndk5Id0greG9zMjlManVBNmszdmlyZTk3MU9PK2tH?=
 =?utf-8?B?V0RjRUZXSm9mcHZubURLdEwwbUpBR3BQTlhEUnBhUTRDNTJhREZmclBrZnFH?=
 =?utf-8?B?RzczOThMdkw0OEVScHR3Nm94Qis1S3Yxai9aZnVjT2ZCVFV3U0puUmdONXhX?=
 =?utf-8?B?ZFNENjZjY1FVK0Q3eUxPQTFUYVlxUVVHMHJneWVLR1pTcDF4dVFuamt5c015?=
 =?utf-8?B?Mkw0OVp3TWVPTzRBdEpFYis1NHZHNzArWGt6MUo2SDkrMXN1NE81aXJKWmRy?=
 =?utf-8?B?NlZFTU50TmZVTDM3eGcyVUljRk1CMmdMS0xmQ1NWYnlWK25uQzR0VFoxUFhn?=
 =?utf-8?B?NjcyOXJzUThjVmdYOXUxNXhQT1B4dmcrMUY0a2hTL2JicUtUUE9BSGZMSkxD?=
 =?utf-8?B?R1lhZFNrTHhQWERNRXlHbDhKSDh4WnhUYjZFKzdYcWdGVjZ2R0N0N0lYWC9M?=
 =?utf-8?B?emVlWmM2V2l4KzVTZk5Bb1k5bnhaY0MyNW55a29BMjdwL3RzS0Z1czE1WG1v?=
 =?utf-8?B?eGhmZmg3bUovRlBFTTF0QlV0Vk41VytmQTJwMm5WT0psV1R3aUxpYWpTVGJY?=
 =?utf-8?B?WE5lSmJEWFZ6RU13WHVPV1N5QlBGQ2JlZnRRckk4NmEvOGQrRmFpcWJZWDFS?=
 =?utf-8?B?R1hMY1ZVelpxRGZWMGlRS0hwRUZSWEtCaDQyUHBYekhVdXlQclVrOUJiSVNC?=
 =?utf-8?B?QjRUdXFEdnRWZm53ZEhyZVUxSFJtL0F1Nm5xUGU4WnV4TldKc1ROMk9WV0Rz?=
 =?utf-8?B?MnpUTHdOZ2Z2OXMzUFNYWE9ycDNXalN3MGlLVGxrT1kyNjNuMXpEMEJyUjFm?=
 =?utf-8?B?bTY2VmFiSkthRlFpZC9ha0x0blNVdS9VSHFBMkxKdzk3blNFRVpvRm94RnYw?=
 =?utf-8?B?OEU1MWpjdTl2dE1neWwwaEN0T1haeDA2cVRvMExlSjd3L0xXRkdoNzQzZXd6?=
 =?utf-8?B?SjZGelErMCtFdTl4YmNma0dZbzJubmNNaFc0R1N1YkFubVo5VENwZk5LOWNs?=
 =?utf-8?B?Y0tEWk9ObnZvdEJPMWh6YlcwRW9tRis3Y1lrZVFITktaY2EybC9LZmVPVFYw?=
 =?utf-8?B?dG1OZEprc1ZVQmxYMDdMeVdqTUo5TlVCVks0dnljdk45TG80YzhQWTY5UFFj?=
 =?utf-8?Q?4DP2bLIiUEKczct4=3D?=
X-Exchange-RoutingPolicyChecked: jqOjEposN/t04xQi9m8W0qw51W4zOp6bn1KAJbvCqXtjBHiIYcZbYU1JwkDPxhMhlqi9nlPJnuFWIk+J9bVyQcgICG3UJTanGvfeXYvvikdBlhA+y+pBmKr3D4E4M0T4pnTAw7oMn9DOo/vu2+sv0hKl+b3bJznun8OApC7m6GsMGz4PFMGBRzkDGm3blcDMLPxFIXCBP5ofB5B7M20goaRJaZL0/JO5LQq9DnaIkSAJoZ0sdCcOGgCbL/83So3vv3n393kchV9h/1EPYtQi0PEoz6RnmRqxckvlkVZfGcFmxVo9aQjpwfIQdFd8xHB4ulaZaGg2pesXL9GiX1LfpA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb4de876-f316-4fe4-e618-08df570093d4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:00:10.3011 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+R14l5SgiRcd8dwuAAfXHzIwGkT3Uv4Ez8T24R+kz++0w/Luuu4o18hSXdF5jrNTvQb+po/1jhu+URl5/nP4w8HCPXUiyy4PR4pNJWRgKk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPF1E41998A1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4MyBTYWx0ZWRfXzPhOMz3Ozk5f
 5YVX5+DxieXZPOtCIqayt7B0zJEFXbIr1GNp7NIJyC7oddzG0RqwD/1cfSkJOuhYWuSXZ0AotG4
 /xXHSTC3LSkLFGjFiTEsTg705+3px6Y=
X-Authority-Analysis: v=2.4 cv=I6Lw19gg c=1 sm=1 tr=0 ts=6b1b12dd cx=c_pps
 a=zawiyoErqgptCln8LtCPNw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=rpfmVDBIjUpxN5lS9ncA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Wr1T44vUZuvNId-KxWLimc-Fe2U34oTH
X-Proofpoint-ORIG-GUID: Wr1T44vUZuvNId-KxWLimc-Fe2U34oTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4MyBTYWx0ZWRfXxzIjfz3Lup3f
 RtcokmOQkiyIVWZzJ4U4eSh8iKg0T76aj+kXCLUQye9OAYbMtPR/j1Fq7KKLu+kl55z5OMyF+hN
 cn+osFkvdJPp1oE/hw1gbgTJsZfvNZrCQY6kBLglBApDGoJuDAC0eBEwTtzBTk0d8m9tj2pfbFE
 ZaWY5Sm+eb/Nf4slM9z9Cy7jt0nL+OzPxdOu71s2vTQ5k/+iOEVpqxROENLPe0gPY9cX1wBYjry
 wSQG/YHjZmyooMprvcSbqGZsKXZXKwzCQtoKPTTYq19Ah3WUuaLQDJSBge0kiSwL7lb0gEOXwqj
 /uzUN3evCEsMUstGd7eu0fOU6k2uM3PBexWWG/RTHtVPT6ZUUIWgfeBbXK05k1t19wjeKNdU58+
 LtKzea4Sf6sh5DIbTXah/oTzxqY7xhnrBYyKP4utDx1TU/CHj4stelxvvsJ+VOOkWlp3eq61Yk9
 FgoJxDDaEIjdjXkjNRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 18:25, Peter Maydell wrote:

> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
> <mark.caveayland@nutanix.com> wrote:
>>
>> On 10/12/2026 10:26, Peter Maydell wrote:
>>> I think that where the bus we're modelling has a concept of "devices
>>> on this bus can issue memory transactions", we should typically handle
>>> that with bus-specific code. We already do that for PCI (usually device
>>> use pci_dma_write() and friends, which work by getting the AddressSpace
>>> for the PCI device using pci_get_address_space(); the AS is set up
>>> appropriately so the devices (ideally at least) see what they ought
>>> to see.)
>>
>> Yes: this was certainly one of the examples I was thinking of.
>>
>>> Where the device we're modelling is just something that can issue
>>> memory transactions and isn't on a particularly well-defined bus,
>>> the best way to model that is for it to have its own AddressSpace
>>> (initialized by passing it a MemoryRegion* that defines what it
>>> can see). This is likely to be the case for anything that today we
>>> model as a SysBus device. I think of this as the outgoing-transaction
>>> equivalent to the "expose some MemoryRegions" interface that these
>>> devices use for their incoming transactions. (The way an SoC or
>>> board model can wire the MRs up is very roughly modelling an
>>> "interconnect".)
>>
>> I'm just about in agreement here, although I'm wondering why does each
>> individual device require its own address space? In the PCI example you
>> mention above, there is a single AddressSpace which is stored in PCIBus
>> which is passed to all the devices.
> 
> If every device on a bus has the same view of the world, sure,
> we can do that. But where they don't, we can't. And "sysbus"
> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
> every sysbus device has the same view of the world, so they
> can't share an AddressSpace.
> 
>> Can we not use a similar approach and pass the AddressSpace into the
>> device? For a set of SysBus devices they should also effectively share
>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>> QOM-ify AddressSpace" series?).
> 
> This isn't how the design is intended to work. You pass in
> MemoryRegions, not AddressSpaces. This is because you don't
> know if the object you're passing the MR to is going to directly
> use it as its target for doing DMA, or if it's just using the MR
> and assembling more things into it and passing it on (like what an
> SoC does). It's only within a device which is an initiator of memory
> transactions that you create an AddressSpace. The AS is effectively
> the API for "I can do outbound memory transactions".

Thanks for explanation. I feel I must be missing something here as to 
how the SoCs are dispatching DMA memory accesses for MMIO devices, and 
how this is different to buses such as PCI and ISA. Can you point me 
towards an example device?

> (I vaguely thought we had some provision for "if two ASes are
> both working with the same root MemoryRegion then share some
> of the internals", but can't find it. Maybe it was just a proposal.)
> 
>> Another approach I've seen in the i8257 ISA DMA controller
>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses:
>> maybe this would be a better for more dynamic scenarios such as hotplug
>> and IOMMU?
> 
> i8257.c seems to do DMA by direct calls to physical_memory_read()
> and physical_memory_write(). This is the kind of "assume every
> device has the same view of the world" that we want to remove.
Oh I definitely wasn't suggesting we want to use this approach 
everywhere - the question was whether it makes sense to design a more 
formal QOM DMA interface for this purpose.


ATB,

Mark.


