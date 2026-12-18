Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8E2606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ym6Fe+BG;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=SE6hBTDM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYvO-00077c-Cn; Fri, 18 Dec 2026 09:27:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYvL-000774-SI; Fri, 18 Dec 2026 09:27:07 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYvJ-0007p3-SP; Fri, 18 Dec 2026 09:27:07 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfQDP883959; Fri, 18 Dec 2026 06:26:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=3goBfYs3s0IqQF2Un5O1rRNlyKNLLEMz3v3TUQilt
 Q4=; b=ym6Fe+BG8JLu4r8cNM64el9y5w8gHjNEFjZXhyQMaFN35OVBS/nAtQibg
 oReWeeoLn6xUE2Jz1iS3S9oH1hRR+G8UZntZgL7P61tvsoN26xT7SDTG7rIXeFVc
 LBno6/lH+MqNyKi5K0KFRfJmfVUjS1XQMa3aUYpcmr8OoQaoYWBFBgkPTF5OWQVz
 2gaAQ3rsoGTGGkvGWjMCiUMKbmLbEHmafTaq/pi81TWulQTNCDr9A9/MTgqmlrQK
 BDFLf7kANyEd95ecChBengTBzMXhvvf09UFt5AWEBQLGZl0VgHV6NBxeYIaOnu08
 yLXm04VI+jjPg7KbmKKRINthRUpwQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021088.outbound.protection.outlook.com
 [40.93.194.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrm0m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:26:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ad0WIVLU7pWMKVWR3MDJvRHmaTybdk2HJccL1boXWMWfn6KeWxYgQZStaIyFxzmukzDa3gbFkkMoWIGMkc2K99rJJG4ACOBq0GzWu1CxD5hvXf5GhURu1QnCxIlQkI5wzwm0GSu5OKenb2STgPm79cUHb3Ms+FjuCGW+IcjRTl6Qlnp8Y9E0kLS6Mxady4eFQa0XhUO5yPm5qbKIN8jDtYrAcC7C93PDjTOvEUh2iK8C1E62G9PlYI0Mk+tCVozNNwhSixv/sE7qlza+jzuUbWmnpyXynkO1GAOkcdJhzCRngCYQGhZrU9KZiFN3TU+2b6vv1grOduqXgWls4WRsXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3goBfYs3s0IqQF2Un5O1rRNlyKNLLEMz3v3TUQiltQ4=;
 b=sAhIm9/TEyX3BeVZaoTwCzRJPfG5ioqKmt8jylCGvDOwajCWFdFjLuzO0n7x4Y9/69n5D5fkOY7fGldZWfIbKEEJN0qMvtT1RDL7uU3grJyB1xnbNg5IMrABhJob7OTXlwfyovx9HXQhuD8r44PaMRDmMaO8iwpgHRkm0lSORTuppk13uFZ75xh6GSZRuUqfZZu8k8A3aGTmWESwR8waCJQKYppXhtTvefLdxFw2UxzeZ1Pygg5qPV4RsVZJUhwnPCk9FOrlg/eGqMHzeeu8mSx2nUlcAbbUjZW/RDj/gbQllSAe99xz3vGAmh+Oo2PeyjR1D7z6FWk186+7Dj2pKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3goBfYs3s0IqQF2Un5O1rRNlyKNLLEMz3v3TUQiltQ4=;
 b=SE6hBTDMSjrJKxW9hvLEp8Fn1h4Qg3qyVcHl0JE66A5ItUlcigA8hnDmGfeO8a5r/SukCoQRuzbX1t0k0JP8eFLJYMg+F3AczMMs95Qc6OY2jxJbqxByt/T4C+ylBAuIWLda+YivjSqvFNROL1WyeiNfjTq8YWlIZsQ7/kl97A/kVDqiuGsJs8o/RubehHzGVkCYJGTNGrL20vh7/vyvUGCGznJ4qyoKjUvjgCznxkA42hAOYfw1fu9C/lH2zg49u/s7PLLE2cXADzG0okBCpjy1BQk/G/jBphO6Ty2hKgbsUAawaoxFycYVcFEp9r6HFBmb1tIzZwT9TahldYSZYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by MN2PR02MB6944.namprd02.prod.outlook.com (2603:10b6:208:209::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 18 Dec
 2026 14:26:45 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:26:45 +0000
Message-ID: <ed9415a0-1d93-494a-bb0c-113cfad4fc01@nutanix.com>
Date: Fri, 18 Dec 2026 14:26:40 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <reevu.1796840255.533636000.40792.15@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.533636000.40792.15@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0447.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:398::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|MN2PR02MB6944:EE_
X-MS-Office365-Filtering-Correlation-Id: 363d9a0c-5037-413b-5f95-08df5d12f1a1
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|1800799024|23010399003|376014|56012099006|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|261021123027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: Tmp/gHWgzKyp/dgYvyYM5HDdriMbh2AphYJGa9NjWWgpNnP46Qpm+pb6meMmxUDpuWHBWfvKwdJ+P0Yb9dS6X33Aiql8JLIs+9k7MQtD8ssAMRrbiPPcISediCvN1jY/VD5mJl8GXYRaNQG3AaVWtWnr0xWNTGmjTnpERQzaPYRfD2kNl0y0/6IDphaIR1StSMVE+X0Ru5JhPYs0m2/cHoLgd9eKJK7kGpl29g0DFT+2Zb7C9FE9gkgLOUbjNrUzslCjFyp4EUFqTsSZMl7yu5HN0xbkhZAMJQkhVm7MBouSGxnr1Eu4bFmRdUgjjNsGgXEBePdyY9i/keecIOI0BwqCL1A7OmBvlRwcwvPkqq1OSShfz+AQhAHaAQfxM9J0WiSa3A4JZV66FNhmUAKMMSnq3YCn9lvzLcoeN6Jcu/VnFoMmX83/u7lZZc0wHMk+HvMLiMMkvAhVaZfAYrDjh+/A7B+ABCqqCNryTF0OWyHlb7Qsf32kHhH3JJrJrbGU7AnU6lxqCLXGjeuNEcF//cIUJvbraOgcDiuDrF2YMr/rTOBmzfo7ODQzyTh9lCNbFJNBZ30PwumnnHd5LFuY97rq3RmqBEdSBV+MN7X8Q1MBw4kBoyQBIKU0HPOXMuWbPLTaf0tXCyH5YPiq2ef2igA+RCcXm026qVzfy1LLXTGzaKUTCSQGw+t+NxsWo0+VXf6N428qO3aomZAThhsET9YEECPJybMy0idr+LYzTS4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ekRpZ1poT3BFVXE2MkhxYmNqWGdZVkhxRGhNWVhqS0dXRGdQTndyUU54M00r?=
 =?utf-8?B?SzN2ODcrbGRERWcvU3JJNWdQbzVMS0NyRGVLRWp3MlJBSjJoR29sZXZlOTN2?=
 =?utf-8?B?N1hWVkxWSngyUjd2ZHBJYTZkdnBmazAxQ2gvOFFVSjZqUmpwQjJnYWNRdlIv?=
 =?utf-8?B?bU1NWTRORms0TkJKTFJzVFRMTndscFZsUC9WcGZQQ0xIb3lPMWs1UWZWUUgr?=
 =?utf-8?B?SitQdXZ0b1hMR1BEMUNWd0s3YWhYTkpZRmpidFE3TVFYOHJEaXlPUW5xNU5V?=
 =?utf-8?B?Ym93Z1gydW5wVkU0cGFlamozbCtMSXFYc2VBQ0NMKzhwR3g5RDJPV0tLSThM?=
 =?utf-8?B?eGRsdUU5Wm1MeDV2cGRKdTllL0tkUGRHREh2VGpDZnh5RW1VMExPZDZaUThj?=
 =?utf-8?B?K3BIR0FoSmV4REY4MHI1SVdhTmVzRVFTd1RjcDJleXZUVjVHVGtzUktNQ080?=
 =?utf-8?B?YW1OMXNVa1Q2RFFCWUQ0OFJDR2NQOXJOMUdVcTVndXpjZ0Y5RSs1enRyNGRN?=
 =?utf-8?B?dlpBZ3JEcTNrV0k4ZWtON09va2wvWm9xUE0zVFdZV1BYNXR6Y0c1czVBbnZX?=
 =?utf-8?B?Vk4wTHB3SjRHRWlVcGc0WGtlVUR2N2VMQ0hoNkd4ZXZNbWV6RHM0R0NIYk5h?=
 =?utf-8?B?SGkrdFhKWFIvNmJyellFSmY3M1Fkd2IyWnVYamdDVkk0NzNLU3JsdDdSdGZ1?=
 =?utf-8?B?YWxiRURVQURpYk82RzJZdU1GMDhxQ2MrdWMvQWhvUFBNaDlSWGlrTWYzVEov?=
 =?utf-8?B?UTFJdU1JaG05dy90ckE5QkxRcVBiVTJLSlUrMEE4YjY3aEhNNXZsNjJBeldI?=
 =?utf-8?B?Yjg5NlZIb0llU3FSRjZlQ3dNWUc5UjczTzZreUpFZ2pRblAyR21GT0NTR2Fr?=
 =?utf-8?B?WkFSS0lqVjdRU2lMTzNpcGJibHdyYzZmSEtrYnZEdWowSWlTZTNzcHBOQ0tP?=
 =?utf-8?B?eXlkVCtRcTdsVlhoOUJ6dkRMbW5HYUFlREoyNWpZYzRZdDFiRWs1RzM4ZXJo?=
 =?utf-8?B?azVRV0FFVnZaaHZ0Q3hHbTl3OXdGWjBkN1VySkhaQlV4SDRLOGpzTlp4cVFK?=
 =?utf-8?B?QkdNNlo4QUhIbFdxL2pLRmN6emtnVnlMVEE5TjAxRWxKZVhKNnh5bnZ6VDRK?=
 =?utf-8?B?UnQ2RVNscnFyTy9tV1l0Wk1EQXhNclNWbnlHYkdCSDRwMGV4ekdVRjhsUlhR?=
 =?utf-8?B?bFVqYjllOVhtbUgybkZSUVBiZm1SNzQ5VkY3clhoZklCM1VJYmhBZHA2cHNG?=
 =?utf-8?B?dUpxcTRsZjZyVUNuVTRrM3ltUDc4SHhiNVJOQzhHNUlNNzZsV3BMaHlmajBs?=
 =?utf-8?B?aloyMWlTOUNGUEhrUUpHVnNIRVlldUxYY3BmcEF0U3hSZ3NWZGNxUlhnYk4z?=
 =?utf-8?B?cTBxMExPWWNiZlRDMmFDYlZES3htWGJ4aDc1ZzBZQUc1VkJTUVNFQ1FneEZu?=
 =?utf-8?B?NWRtMUozaGVVc0R3dW1UMk44YmJQWXJPTEhTaWpadVAyS00zbUppb0ZySjJT?=
 =?utf-8?B?eVVydUNOTDZHUkkwbS92Z3dEQlJHU2RFNjVIb054dHBvalRPc0lSUWpsbFNF?=
 =?utf-8?B?RjBaeGxyOFJiZ2VpVUFYT1REL1FhckxwQWRBbktxejlBMHhiV1k0NEhrdnpM?=
 =?utf-8?B?YVowWmZtZGM3clZXTlFKSUxESlVVOFZ0TVhHSjdBOHRqeXNXWDhDb1ZTaVo0?=
 =?utf-8?B?SXpONzV0UkR4T096L3lFbm5YbXpNWHduSExpRUdqaVhYQW15UG1Jb3FiVmJJ?=
 =?utf-8?B?ZkZlTVdCVjYwNk1wNzlPTnFtY2Qzekw5dDZmcGxQZmtaalIwRHRBbTQvQUow?=
 =?utf-8?B?WHQ4L0pmeURJTGllTDRydzZSTnZFYWFETzNBOVc4QXBQdURWLy8vZU5UVFl2?=
 =?utf-8?B?SzlmUUN5b3EybE1OcTQrL2dOSHdnL2REVmNQL05USE8rQTQ0aCt5SW5oL0Ni?=
 =?utf-8?B?S0ZoMTlrd0NSM0Y3dkR1N2lzNE5aN3VtNE44T1pDY09McTUyZGdleFBhYmVL?=
 =?utf-8?B?NllZa1BnRmdWVEh5eEJZVEh0ZTc4UGhIbStQMGp6MFJpZzN5VnJKTElzNUNl?=
 =?utf-8?B?WnQxQlRjdmw5dUg5dk16RnExWGhQYlBFNUpxcVlFVFo4Wm1qOFREQUQ2ZkR0?=
 =?utf-8?B?ZkZPQWZ4RFNIYWZIUllrUDVuSmNzZjB0UVB3MmVwNjRTOEhPUkhkdHRwTXp2?=
 =?utf-8?B?MDdocFhOeVFHcVVXMHY1YmVId2tkT1h2dkNWNktBTDdINlByT0E1aTRYYlJW?=
 =?utf-8?B?ckRTbUVnT3lKV3hqTG1sbm5idzhXd2F4anFMRVJqSkJnVzh3VFYwN1Fhc0gy?=
 =?utf-8?B?VlIvL3Uwb2hlbU5GYkVzNTJYZEtnWlgvZHZoMjFGNGdpU0c4UU4xNUUwOFZ3?=
 =?utf-8?Q?iDO5iARs+lXoRqJ0=3D?=
X-Exchange-RoutingPolicyChecked: cyhl/xmKXbMtT1+JbMDjb1AI6j1xdoYV+l/PIsIM60I+KRcBKl+CzEmy9lxn1xXmDKpwM1FGmZ5f4cGmZP0JjJFaBsZeNHHNPHbxm74KSmqlD9ijUDTtZvH1Dw3w3KCl2lpwslfz5R+U561ga9c3gwwybTm4hEXQVihhPMWYLgKl5Vgzdy81wPsjpIvs/oUPPFkhIwZSeHkYBbdceK+98/BXPdcD3m1iJiOBHJ5tHYfR6YwD/DJ6Pq5a3tWXp2AL8tnMhRo1iSKEktqoN05TimjflSDQLUVodHzNzmZXmNj+5gZn5MtYisYKQEwkS55LgcvtWHtlaXCNrcIT0jOVgw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 363d9a0c-5037-413b-5f95-08df5d12f1a1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:26:45.7085 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bngg5hx391dACOMmS2d9i7t4eY7FnsHvfKLqyD8LlTKdj+4gQQ7ZNq0bxsd1dSUFqRzTBJa3VjGcxpNfSIT1JA73vPLuIMhkgyLTrC6BzCM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR02MB6944
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX5mamIR7PES+z
 q7fyKvWFkVvasmG6HcfL/eyIkdH1XuwTMOeHaCs0iN/mfoiq7fVDXUbH4RzI1PvgmrVYiU9i8d9
 MD/jFWOfcFT3BnujwQEczM73BA5TRSueyqGgScv+fKzklMszFJc9ZWRKT5WrtnMGTboQDKkwT3U
 Vk+UheJVCTfbidyu+3GGzeveQExi34UkQlFELtfYA61zxCLsmEnhuq6vWj7OsBvJ2y6kEYRxHzz
 Z5ptsl/o+DNO4WmTDPRoK7ciH3yAJec17ory1/Syp9eCCTpgHibYTReWyM7jXS/bhcFbcic3WpI
 jYhAr9Fow+iK/wjlQd9G66ZGVY+211wqLZMvPjJOVSNy7rAcB+WWIabTQKbm3LhEFCYh97i59Qt
 Owid5B2N9cQ+rgVYmMHuQKos8gomgGVOZdAZhxzNhrFlpqiqtW+tPp72hgKZnXy9c2QHdiUfoMy
 L6zY2cy9q+28R4dA7KA==
X-Proofpoint-GUID: vDZPCyMXesjuOxXN-1NBptLRVd5p3JBs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfXyAXUnpbfebMo
 Rb3NGjq6tmOoOiDBQv9/Eld+Gjfdj7sBu4HroNK7fTrwKlUpYdAEOeBU95sooPKxEP4HGh04CJ5
 qORGFBYHVDVcvyR5ES0DCXzrx8FUA6s=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b2542a7 cx=c_pps
 a=msPUCbsZKHGyBhhyaqynTw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=jbeefRY6C0TL_j4ESw0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: vDZPCyMXesjuOxXN-1NBptLRVd5p3JBs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 16:59:57 +0000, Mark Cave-Ayland wrote:
>> This series updates the implementation in hw/gpio/pca9552.c to allow support
>> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
> 
> I think there is an issue with VmState naming, where the generic version
> takes the name of PCA9552. Why not reusing the actual device name in
> VmState?

The VmState naming is part of the migration ABI so if this were to 
change then it would break incoming migration from older QEMUs. On a 
similar note the PCA9536 device inherits from the PCA9554 device with 
the same VmState, so the PCA9536 device state will appear in the 
migration file with a PCA9554 name.

>> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
>> are updated to use a pca95xx prefix indicating wider device support within
> 
> The pca95xx prefix also covers the PCA954x I2C muxes, which live
> elsewhere (hw/i2c/i2c_mux_pca954x.c). Worth a word in the cover letter
> or the file header saying the name only means the GPIO/LED expanders.

I'll mention this in the cover letter for v2.

>>      pca955x_autoinc()
>>    hw/gpio/pca9552.c: add autoinc function pointer to PCA95xxClass
>>    hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
>>      pca95xx_led_pin_get_config()
>>    hw/gpio/pca9552.c: add read_reg function pointer to PCA95xxClass
>>    hw/gpio/pca9552.c: add write_reg function pointer to PCA95xxClass
>>    hw/gpio/pca9552.c: add update_pin_input function pointer to
>>      PCA95xxClass
>>    hw/gpio/pca9552.c: remove dependence of pca955x_cmd_reg() on
>>      has_led_support
>>    hw/gpio/pca9552.c: split pca954x_initfn() into gpio and led
> 
> pca954x is the prefix used by the I2C mux model in
> hw/i2c/i2c_mux_pca954x.c

ATB,

Mark.

