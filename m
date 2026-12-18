Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E581606A6B2
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=l92HLFAe;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=N3qYZ5vM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYlU-0003CF-Kg; Fri, 18 Dec 2026 09:16:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYlS-00037K-TD; Fri, 18 Dec 2026 09:16:54 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYlQ-000715-Tj; Fri, 18 Dec 2026 09:16:54 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgMwZ2136576; Fri, 18 Dec 2026 06:16:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=/u1Us5tVO0WDKSvjngekG25Mtgsnertoi5yjR+SRr
 qU=; b=l92HLFAe5fqLbgScomr7XWZQpnjxYW+Typc9BwPmDgZb4TlSny286xtx6
 AG6DF1gmP9I0NOtpEl1H8fAje3F/8NpkrcQKWhpRRcrKqU1MhcX5qB8P+PDcc0p/
 Pt6Ire3VVdRKs4k2w8I4U0h/IypJJjxcPnb5QUKPRjemkd8BpKHphhntz0ATbT+w
 1NMShvjwhhq8mdhWGMC1yHu1AOX0r+tAzA6P3q1b7CfGGg3pXXTYXmKf+jzm2Fcp
 TkKu5RA9K68psb1FwDbRmQX5NWuxOBBannJ9p6AIUkwm3sDPYbcA8KcR+KgkMWJQ
 fI3Yv3ozTB8mThlDtMm8x8aAOB2uA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021104.outbound.protection.outlook.com
 [40.93.194.104])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcv0cj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:16:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOhOFeDxlMgjsmmOUy6L1Iv8mZ6YmIaAAi/wHUU44H2k5wxv8O6fyRW7WqpfWDVspr/NLctq+42ecSAtQtiHZnhkin7O4EY+8zaLLbF+oXZ0YXSOMtTeBILujMk30LZKafmNYn3yYpBQM4DtLXWBT+G9YY9BFv493NETgKt4iHZbMRBV5ousA/9RHOjSzk9NVXBVGiky6irgdmb6g0XZpTnx146tj8KTU9O31pNF25KvPlyTmuM4OpeyOSIe11YXOKhzGNFNHY8KYgSrUJHSKq+9dub15xTainr7XVkYLUG9eRqvfaec9AOd2SmpSD04IT9+d7glLl/UQ3OV1z94Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/u1Us5tVO0WDKSvjngekG25Mtgsnertoi5yjR+SRrqU=;
 b=eSfIwI7oJR7Dm66IZXJS/9EWCHWBc5CHlZa60hx0n9Ju8kMxaryhSQQHS95MxXkTfNPXtWvMoQO6prlwlCv4gIkFdKcUjBIO66u6EHSXUQqoxNW43SlPNs8f0Fdvv8EoqSr/siWkjmybTarqSHQkJ4aX4NmM+K+VwX2kr+ikwgkAvvjZ08lviVtgRhas0JmaWX7WKYL2cQyvCBBf8fbv6V9m7h/KZAMqMGSzzO52PP1aEcRopK42+pbMaVW0aVuEVjMHhR6NXgDCpNyCrM+Qg054oMvH9CzysWvKCGBnGQxCqKfbEd6bpdD9BOcHxmntnnXc+83XGRDVLoyD3Rrmhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/u1Us5tVO0WDKSvjngekG25Mtgsnertoi5yjR+SRrqU=;
 b=N3qYZ5vMPVIX3Z/RVrqW+e5++4iWD8fshnl9F+Ps9wqbqz/LVLnMUctyr35OVpFoYyHZkEolU6LXTIaN0xYj1bUwNGV9ChOR3zE3nbiaA07x2NXadUBFg2Rj19fw3lQvuy/9WCyZQjTrQiBbCZyfV8tvEXNVI2n5Q2a1Gy4kFrFrcUzh4w4jqReTmLZEPU1EAcZkijkXqy21nZrONVl8LuFiE2tqZVsyNHF0ZnMq3CJ8r/CoKzjBXGaajMvAHWzPJkEuO6G/WE/JOfW1RsHuAcfGMWAjYcYh1dczbfV0gqXLmQ5EPPeIZo95jAd6xYlBB53DJKkV1DJOEMfJKAP2iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:16:29 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:16:29 +0000
Message-ID: <75ca3d61-682e-4de0-ba33-038787eb5206@nutanix.com>
Date: Fri, 18 Dec 2026 14:16:24 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/27] hw/gpio/pca9552.c: add update_pin_input function
 pointer to PCA95xxClass
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-10-mark.caveayland@nutanix.com>
 <reevu.1796840255.534339000.40792.19@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.534339000.40792.19@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR1P264CA0162.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:347::16) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: d6be5fa3-cfb0-40b8-3814-08df5d118258
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|3023799007|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: oxb3thXg4P73CanG8jtYbWCk2cCRtnzgYV1+otZn33o/jQ+9uJ9CE3PrwQOzx6d2nBoCR/4NYfK26MsstC+oUzLCtMMWmfKt52A9Asl4TWdrXkCLulgmz1R5CTqsnBohmFe8k7YFvfMVseAgewP3wPXbkwuTldRm/jrqKM3mlNUvSr7A691yObXFWFELlEvxFQedvGL2I6Q0orv8y5Ddtg8npPFi9jXZxVLRQe1vWOSV+CWB2UhmQKLREY6dHvjrj+9Fv9FPtgOX4BnVXZ/LuiQczfV92eFYke3Gd7nXyWwma1Jzfazi/PTO7xdWUpJkETGV2I/dnP+7y8CXTAmZmvmaM+X5D9NUsCdbuXMiFe8U5ac3DvJx9I697nEbWwjPEMR/IW0BvnprGXNutOqt+hoX8g4x8OJejMulLC7d4wA0pwRRaqXMIGTA3tN9ZCZj5OeTe0PGYrDwvkJJGGqxYVrzCinvuco925YBJ3ZcwJBe4BKhF2w0I1inY4qsEdbDHfnJ8fuVZpXKUzvFM5QkaD57q2WCL0HhedqL3AH+nkCd8qmIQsznNZoHTKQ+EAvd0RS6TRod5Pz780J4R1eQrCPT6lrK2cjZpp7CZwV3PPu0PkLH8HpNe81cK0B+NzM7ohZPcTJlfDWCtMChBJeC8qc5wh/LLJIqCrPJuu4cvEc7z0D48sgR7MvgqhOUGd12aDMtfwqy6QR6haOkUEsKxtVYJH4OCSH8WxOM3xeQLqc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1RoaFJnb3lNODA0djB0dTdLZWN0WGw2ZXp2RERwMENXcVZSNGRwTkxGQ29w?=
 =?utf-8?B?MFRRbnpTTFBUaXdnN2duQkwyNS9LaVFBOUJLTGtzTjJ6ZWVWSEhLZE5HNmNU?=
 =?utf-8?B?bllJd3J5REh1N0VXT29URUxyMGpwMWQyTndQb09LMDlUcG0xaUl3NHJtdHNj?=
 =?utf-8?B?SW9oYWZXOFdCb1hvaFFpK1VxaS9iODNSSHcySXVWSnJOek82TWJ6cjZnRmYy?=
 =?utf-8?B?bzg2cWZZYURwZWpkNjJlL04vNm1KL3ZTbndpWjUxL3Z6eUNTQUpDUk9YNGpv?=
 =?utf-8?B?Mm0vaE8zdEFJMFYrUjJvZnhyN3BBaXVUYjNSMkpIMFFDNE1uUE9HTUpXemN5?=
 =?utf-8?B?SjhrMDhod1FRYUl0Mm1lSDkxYjNTMXVLclBBNkJaTmt6UnFtOC84cjUydXJX?=
 =?utf-8?B?THdObWxVT29lZm9yVEE1ckhjYUZGZWJEaTRrQlNFb1pPZGdjOXdtMkEzdnJR?=
 =?utf-8?B?K2JUMVcyOU5ncVZzZE1keVY4M0tsaS9scE1JMzkvN1lJOUc1VG9xVExsQyt4?=
 =?utf-8?B?amwrdG9tR3Nsdnd2aTF6UGY2ekdEdVVSeDBhMS9VdWgwR0gwazlUUjE0Mzl3?=
 =?utf-8?B?Nk5YMEZ2cnZneHhYQnpXSDI3NG1MSjRTWFd2RVFwcG1mWUJGNnVZcnF4QWF6?=
 =?utf-8?B?UVd4TFdFWjYvK28wVVc1VXdCOHhSMVZSRVF0RGh2MVZ3NUhnY0FlN0prMUJI?=
 =?utf-8?B?RlFoNW9OSDhNRkpaZGNYYTBHWUhWWWppV0dNZ0tudVEzcHBMRjc1UmhXdkxm?=
 =?utf-8?B?TjFPdy9odUFKSWQ1b3JCdTdkcENIZWc4aXpDdEZPY0NBQ2ZwY1FDdEVDdkQv?=
 =?utf-8?B?bnZEK1N5eHFHNC9NUStYdkVZSWdtMzU5TXorQ0VpR0tqUHNySVUvYkg2bW14?=
 =?utf-8?B?TVVBeXlJR0Y1UVRvcVFCU0EreGxuWCtpWEtlcTFhWnVPaXM5RFBkM0ZoV0VM?=
 =?utf-8?B?STNYajY3ZkRTYlZkcVZGYnRYNUQrVEhRTHllZEdwUUNtU29sMXYyek5BbjVv?=
 =?utf-8?B?ZTRTc3g0MTN5VnFIc1pxYkV4eU5XcDNMZmk3Z05sU3hyL0d2YmNEak5hOUZa?=
 =?utf-8?B?anFqRnVrWDZoUlNOZy9ZQm95Sk9jU2V0NjJGbEh4RkhsWEJRMWpjUHpVUHpK?=
 =?utf-8?B?M2U0ZnMvWHRxZTdWeVoycjZqaUg4di9naUd3TDBEazEzV1M0dWh2YkxjVkRn?=
 =?utf-8?B?TU9tNkpkOUlvbzdKcmQ0dkFkR2NFK3Y2ZWVZWVNQK3Y3bGJpbVlwZXY1OU9a?=
 =?utf-8?B?RldEMGQrcUU4dW5la010bVp3YjRCZjVMeDM4dy9YRjZpV3lQc21nZnA2TE9L?=
 =?utf-8?B?NVVQQllhbXcrSW91WU1SUFFVZkdEQWFCeXI0dkZrNXVORHlBMnZBVmRHdkhq?=
 =?utf-8?B?S2RPZVBNTWR0N3NzUTRyNHFicDdPcTJCZS92OEh2SE8xQTVTNGsxRjA5NXRh?=
 =?utf-8?B?U3IwMlRabHllOEZXUDdSVVZ1T1ZWdkhrcGVyeFpEaWY2a3UwOHZRZU1JSm5V?=
 =?utf-8?B?UDFLR3JBWUdiMDZidFpVY3JQZkxmUCswTVgySGY4Vm5CaXRVbk9POUV1b2VN?=
 =?utf-8?B?ZzlUQVVBTnZRTUVoSUFTUkx4c3ExWWdOKzNCSjV4NkhPeUhlZEtPbjhsTXMz?=
 =?utf-8?B?bUsvMytXcGVLcGdWZmFheXJnK1M5RHg5dHlTRUMzY29qVnRQSkRITVhQbVNl?=
 =?utf-8?B?ald4Ny9OMXBLdHdmSzl5bjA1dEtVYzJmYWEvbFNacUV6Qnd1QmhKR1BpNWRE?=
 =?utf-8?B?RGkrTjJ0cFdwaG0wZm9hRTBRWDVJME15TzJFQzRBU0duL25ORk8zNGFBYjds?=
 =?utf-8?B?WlVRNVppYnRrVDdydG9Zdlo3LzNUN1pRVDJuNkx2cHllMzdTT2tzN1NJWlpH?=
 =?utf-8?B?Q2h4dXJxYWpzMWV3b3AraGtMSGN2bk1BKzJMWkxobXBlN1M1Zmx6UHU0dnFW?=
 =?utf-8?B?dWxZTFEyNDB1empqR2VIbkxOYkJnbUJPZUowOENQNEtJdklKeE56SWJPS0xu?=
 =?utf-8?B?TStSZXV2Ynp6ZUllb1dJa0tROW9oNytMMnpWNWcydXRXMEQxazZkeHU0SjFR?=
 =?utf-8?B?cmErdjE0KzRuWnhEbHVpOFBmcDFjWjQ3MkcwQmhFZWJ6aUxzcDFSQ0xUSDVU?=
 =?utf-8?B?MFFuNjZ3NHJUS0FadmNtT0p0SnIvT1pjY1B1VzRXT3pUTThvZjRia01uOG1u?=
 =?utf-8?B?RzNZUCtnNTFoUEpyNmFkOUNmTm5lVUlGeFJFM3NvUG9GcGJDRFQyTWR6SFRQ?=
 =?utf-8?B?dU1hakE5MHl2eHRVRGM5U29XNjVRbkp3RFJlYy9GWllFUE13Q2dNOWY5b3dY?=
 =?utf-8?B?MVFsS2pkUzdrTnZjU0YyU0graGoxeHRaZU4wdUJZOTBmTFVoWFdrUnRrOGlL?=
 =?utf-8?Q?unTY95kX0Z5ZbJJ4=3D?=
X-Exchange-RoutingPolicyChecked: S0A9sqvQBvM+dQQQvmLfN0JFUjfeDiLvI5VhOvRPGatIEbXR0sLkWVijM3S5D36NM02Fst6DT56fFBCKlwup4g9YD8z9bH0uLouuzpW9hREyzcaH2cy8qRK5hmb/DFzy297aWgYZeo1KDZLgoA0AutO2IDguyg0MowPYxw/4Xh8eHXX0k6SwzRG/mbL1Cp3jXMlTY92XV5K+UFsmn63rJOUtx9A+jxYVz6ZWBdU3PsIoUoudw2GRD8jMovy2WtTUfqeyrVXCzV9cS4VbBOumJTLqIgekiu1xfYtUP0ZxA8tf+XMWM8XkfvRSBaMJ0yFfzxa/yY9QaIjOnZStxwyDkA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6be5fa3-cfb0-40b8-3814-08df5d118258
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:16:29.4290 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +w8T8p+zr7knYhgQfosqkYNaSZ5pm58XwtZz8biJvOm6eq8xN8ofeaLePBbPi8C4uAa6x28ZzzoV7PAbAVfeqdI3HJNLXSHUe7FUaB3JjIE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyFEamrerNYOY
 C9BSsUe96BcbxR+vQFbIyBqQizDe17bjpUu1wrTdTZ4uSWyvyiw1WzlEGGAV7m/A72QnwwWmw7N
 YYP+FBUf728OIRl7hgppY/ri3Hcv3eA2R8s4O2aX95lcYS97Ud3PIxpKeqnFxIDqeEGXBkLYajB
 u9T68doGnaiE+OBiB3Oxa+L98B6LdMQisxobyu6bppUnCTWzlut5O4K2lxs7ytNXtxYh14l0WT4
 MdpLB40uvrnrcL5ksTT2p5UwBpMr/6v9VhmkD1g+/J+GoiJKW4cAJ/00JwVY9GRXldPoV26EIJl
 hBnbbPwC5+EVLhAEo/jXXspECaEEaEEqBwRHbv91N2fkXfUGRHfFrMKr3jRVRN9BKZkRSf6rxx4
 YUs7ovUV/9WRgnEZf0++P6SiOLApBtp/bj/X1T09PVwcDBrM6BERg10qxmWlBDMnM5K4LpqPbcR
 xtyq0oaCIP5yqkvlhMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX66zm9J8XT9nh
 Lj8J5NptMdx/5UezW7MoxyaVm8mJxgYQd8PsdiLF5Ce732oNZXkaP+1YxpiaefZsq5kAASgmxDF
 /eMsfaoVOEgFSvdC9hXuYmC9xrYbuyY=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b25403f cx=c_pps
 a=zDPZN7IXkwPire9PJGhe3A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=MeKsSVRYqGzU2zOTU1oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: QvqQtzHbMyqLxSYsbfkcGTk_eE5YEe7b
X-Proofpoint-ORIG-GUID: QvqQtzHbMyqLxSYsbfkcGTk_eE5YEe7b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:06 +0000, Mark Cave-Ayland wrote:
>> Split the existing update pin input logic into a gpio variant
>> pca95xx_gpio_update_pin_input() and a led variant pca95xx_led_update_pin_input()
>> and use it from its relevant call sites.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 4fa4da2624..6852cf2826 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -141,55 +142,72 @@ static void pca955x_update_pin_input(PCA95xxState *s)
>> [...]
>> +}
>> +
>> +static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
>> +{
>> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>> +    int i;
>> +
>> +    for (i = 0; i < k->pin_count; i++) {
>> +        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
>> +        uint8_t bit_mask = 1 << (i % 8);
>> +        uint8_t old_value = s->regs[input_reg] & bit_mask;
>> +        uint8_t new_value;
>> +
>> +        /* PCA9535: Simple GPIO behavior */
>> +        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
>> +        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
>> +
>> +        /*
>> +         * The input register holds the raw pin logic level; the
>> +         * polarity inversion register is only applied when the input
>> +         * port is read (see pca955x_read()).
> 
> pca95xx_gpio_read_reg()?
Fixed in v2.


ATB,

Mark.


