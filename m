Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EA0606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=w4QcT1wU;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=lgtuz0sM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYw1-0007vI-AW; Fri, 18 Dec 2026 09:27:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYvx-0007dA-SY; Fri, 18 Dec 2026 09:27:45 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYvv-0002aQ-LP; Fri, 18 Dec 2026 09:27:45 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfQUU3555823; Fri, 18 Dec 2026 06:27:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=RW1NOEhFwrOFfjskDdqvcGdwU4hkMxlJFwg+VA/Td
 us=; b=w4QcT1wUqmOFJvM1iHdGCVyJwMm0guGbFnSGtgnf+Kg2+te06ZZ3h/51G
 F+EKgQ8mlrpOSQeUIA85Walqg20UG8LCoUoTYl0bUoOqvGGOTn4SJi/QdWO2zZvz
 EFfp3iQe4qwi4hrGHw1wAaixYPhLLq/zPGug/eDM8+wnfDDNkk4RYelCWaHTdPRd
 yRVy98o+aGw2SypkDak2w6wP8c1N09WDF8DOZsA2+wmumEMQTD0XF5Sln99yTscj
 uXrEg2BMBb+dj/qc4bHQ5w5CHbU//elu19qXqsysA8IqslVN0jH0TVIx9ooA3ciK
 bDHWYMELQ93v18BrmLXJAewLIE0LQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021074.outbound.protection.outlook.com
 [40.93.194.74])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkhxs-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:27:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EeT1YYYZy3xtDcNX5ZUwWAPUAy+opZ8cjr71r8E/65uBDHIPFUOaok9EsST38RkUHHX8zaZ8JZrekym21NwWh+GPztl3j/vgSDJpSLp+hsCO4TBVs0ifh9tPha9FmxIupbq55Ka3J55KqysTtOyyuMDNVfwp5N9IPfjcJPJbQ/Dd+fcgaeWIdsIqyVAwHcBwlf91DS0LoFKpTqyMlwF3DJTFFkoPWHAGAHr5nMVJW5uhhjzQ9/tG6M3cZCl3NqQhm5ydI/YIN+jZ1rioef4cme9iCHPJMmOoH/5iMt+UNM0Q5TqoxD1VUTJwLYhJQ+M57onlvdFMTy6aVgClaf4Zdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RW1NOEhFwrOFfjskDdqvcGdwU4hkMxlJFwg+VA/Tdus=;
 b=J1lMQIey8bj8Ldi6GECC6EYokco8G8ndrJxGosZ/n7y9s03Jj0/gU78P9CcHYJjjS9ZJxKMMe+UjyH1RFKi71fmggXdOBF8O3EHCFYZiQtF34ofr/fhndrZYVMni4I6f60WNd5W3VdRP+Ua8IS5VB8ynamKFgdvgWla9PoGZYnc8En9O+DxF4/cQ0RyLY50yDYcOSaJ2cQlsvMFVIc3I9bjhjP/EFS90nJDwtyX1BbmgkH/VDCx/I5CyJa165NgGmr3I4T9XzWalkEmxDjuUDjVssCGbLnmhaJb5XrBgwFRc/IqCbt82BDvdv23ePA2lVIbInssPj85JPGFTUvrgTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RW1NOEhFwrOFfjskDdqvcGdwU4hkMxlJFwg+VA/Tdus=;
 b=lgtuz0sM36jW6SjUh2WDMeo6wDoH6I7ghm5i1JhHgJqANDurT0N/d8LRJ4u727iAvK+l2q2J5o5G26oiW56OPCkZ3uSndcxAQt6ISmAV216PTaCtw07yPwgLl/RNbN9DXvaJ+JFh1ttQTOC6GNS7UU1qYkXWR2ICnslzpN6n4Dt+kaZTvq8sS/TFMXPxTTDbsR2yhJt0aIuIqV8WWoWsxE5ZeN76Y73MSh0pzneHGqZWfSQWiL8FziuM+U3C8y823CySymUzSK/Hx19kuOmAaZieS3c6+xhUM6P0HTnwWgyl1If7jaJ3nxdjzcxfL9HdinPOcrazrjhRbobc560kkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by MN2PR02MB6944.namprd02.prod.outlook.com (2603:10b6:208:209::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 18 Dec
 2026 14:27:24 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:27:23 +0000
Message-ID: <a18514aa-9973-45ef-97f7-5a0df5c8efc3@nutanix.com>
Date: Fri, 18 Dec 2026 14:27:16 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
To: Markus Armbruster <armbru@pond.sub.org>
Cc: emmanuel.blot@free.fr, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <8733s5isdz.fsf@pond.sub.org>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <8733s5isdz.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0223.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:374::12) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|MN2PR02MB6944:EE_
X-MS-Office365-Filtering-Correlation-Id: 427aa45e-44de-458f-d1c4-08df5d130828
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|1800799024|23010399003|376014|56012099006|4143699003|3023799007|4133799003|261009223027099003|18002099003|22082099003|261022075727099003|261021135927099003|261028144727099003|261021121427099003|261026130827099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003|261021133027099003|261022115727099003|261026121527099003|261021130227099003|261026135527099003|261022113327099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: jRma+QyTzkNAkLb/OqdhO6Y2HcQT9UwNiVdmjZIebS1+WgHFfZcUnK9GHGVMRTCZ8XIfVV4gJ1x+goaJzfN1T7GyDCXzvUrGZYPwUcuutB1tN4q4+V8yUr6zRvla1oC3SxRGIUug8BrEqzbyXM8JNqNc/+sFSozleaokSUTGLg3Q0Bgm4rBJhA2tFFd+c5Ub5TiCEqRqL5P/8GhHyc7RYJIHiTkmM1R633gOjML2iLfibZJ8jgKa4vdIkQxEFvj+cT/L7Mso1QPYCCqtEDy+giZJMKi+iJwp2O8rM0JLwATiOPT9Dez7zvBnNiSVRvOwXQ56oNVLLxNXIYyat1SqlJLq32uZUgSrVRBrp+68oCz6S7U7qY980Tia6jt3kKk+Q6r20Eh4QBZtlq3is7HM2/KbloJkAugieh0hGrmiZlfHZvcg4ERbHh1xz5c0EHy12uHvcZbfzkO5Nm0RPLCMBNieIQHNVw8QgGG9je+5Xy+MjfwPPal7J/0JSMnT5aA/5O4dj6eUys2lWROWJxpeGNZNZkLWQ208LbuKfWJtVkP00524fjatIsj881F1E34UDPamkw5yIbPi0LqO79meL8dgZZNtXPVGnSO+FnlBzwCPgwg9Bfg0gyUTGUxW/3F5G+Bu3TfKN22ykqEC994cqXugk7ss44bvB0SWmg/vzfw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(3023799007)(4133799003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261021135927099003)(261028144727099003)(261021121427099003)(261026130827099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021133027099003)(261022115727099003)(261026121527099003)(261021130227099003)(261026135527099003)(261022113327099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WW5pWmU0WWY5Q3drcFF2RHdvQ003TGNZUWo3M2V6U090QjJab1R5eFNCbVZP?=
 =?utf-8?B?ZzU4d1BJdzFDdThYR0p4NGthaEc2d1FVb2ZYMUs1cWpSOXlaVXJLbmJldVk5?=
 =?utf-8?B?eGhKRFc3a1dubndGSkQ2NFdMb3g4YSt5eEpyZUVEZ3lWL280Z3pyZXFnV3BV?=
 =?utf-8?B?YXBBSjR0U3hJV3JscVZ1cjN0YnpIRUw3N1FTeGNQbWt3SFc3SW1DS0NzWG1D?=
 =?utf-8?B?MUhVaUQrNVJJTDRBT2VRbGVteHNzRHNjcWZodTNSb3NTOUtVbDlQNU81SU9h?=
 =?utf-8?B?S0NySjNnWFp1QTN4eVVNQTVtalA0NVYyQ2ZhVU9RcUpKV3VUV1FUc1pPSnpu?=
 =?utf-8?B?OGZ2MGdWU1lJYnhFcmh4d3BpdDRyZEdYZ3F3VlgwNkVvc3ZwMndpMGdhWnpV?=
 =?utf-8?B?WWR4Vk1MQ0drNklTM0dibkJHbmtpRk5aeDlxUFZGU2JCeGdJWFM0NmRRc0hC?=
 =?utf-8?B?MFl0Y0xlcXB0cmtBTkhmU1NyNEljbUpaMnZzWk1GamdKQ0o0cDZlR0d3N1Ez?=
 =?utf-8?B?eHN0MDBiMHkyTkYwMkVmdjhKQ2gvZGFOYytBTVcydkZrTTRobU1hS0JKbjJh?=
 =?utf-8?B?L29QN0xVa0ZDYnNFc095ejJCYk1yUTdLdXBxcU1EeGNOdkJoNUFIQ2Y2RWlU?=
 =?utf-8?B?T1ZBWExaUlB6SGdRc1pRenFHOUJTVFlucUUwdnlYZk9xZVlYWWc5VDdteDhw?=
 =?utf-8?B?ZjdxY1FXRGVtVnYzOG1EOElPWWJxNDdYV1pneVZYWnRya05NN1Rjb2s2dURa?=
 =?utf-8?B?c2hMd0ZhM1pXMlhuamFvUHJ5dlozZm5Kczdva21SNFEvSExNd1RpWkUybFZE?=
 =?utf-8?B?WXFsNm9obFVJT29PSm1kcGJCVlFBUFJ0NkdLSXVjckRlWHRVdHhTSG5QZi9j?=
 =?utf-8?B?dEpQQ1JmN3JVdjh2cmNmZEhNMFNhSi9RbXgzaVlwQkxOZnZ1Q0dJS0ZlcU5t?=
 =?utf-8?B?aEo0ZkdBWXBYcnJmaXpHaWtlajdoc2dOMmsxVGlFdjkwU1Qzb2hGNzhRQ0tm?=
 =?utf-8?B?ZzdFSzJUdCtEWk9mTFI5RmpBK1ovc0VqNGhQc1NUWXphcU9ENGJ0MWF0ZklJ?=
 =?utf-8?B?UFlnZnBBY2hucFZ5Tlprc2FPU2RpWmlTcHFDc3UrV1VYOVdEdXJRYnNVZzRh?=
 =?utf-8?B?U2VFZ2lXUTBGRDE0N1hWRm5KSUhrbjNUOEZLcEJ5ZjhTOVJFb1NhdG0rMVJD?=
 =?utf-8?B?TEszTkZ1empmTjhkOE03a0kvMk10WHEwWVYxS0s3dWN6TXNKRGVrNTZhWnJY?=
 =?utf-8?B?WjBLSDZVU09vMkVBK25SSnN2WkhJSFVHUjNRNnlxMkxWUnBFcjdmOG5ZdmRX?=
 =?utf-8?B?QUVpSXF6eE5jaU1ybEhJU0lUOHgzZ1prRUVqYmhqZG52RHA5Qk9BbnBlRkpn?=
 =?utf-8?B?elA4dUhpWHdhdy92VXdPR3N5MkJnWHFZS1BMR0Z0NEl5ekxuRnI0VzdpN3hq?=
 =?utf-8?B?L0NuT2NQeFdqNHE4ajBoYlpSc0E3Y2poVUoxQVZoSVVrTjhoMDg0c2JsYjFG?=
 =?utf-8?B?SWRwdUNNMEtWV3dBMThWUWhmcmh1djc1dnY0K0tQVmI1TWJZeEliUVc2dHFi?=
 =?utf-8?B?Uk5xNVpZemFXZzBVMkZBZnpTTng2TGp0NnpybjlQSHNNSzM4bXA0eTlnVStF?=
 =?utf-8?B?OWE3dmFUYkNSV1hlSmxLbDJBNjNLNGRqWmpDM0QwSnlUL3hKOHdETGtCcGxo?=
 =?utf-8?B?U2xyQ1YyY2RQTVNIUUs0N2dzMFV3KzRVVzBGRkVEcUhOL2ducTRaQUZLeXd6?=
 =?utf-8?B?dU9wOUVUcVA5U3JTNDVIUEc2b0lRVnRLb2lmbEM5c0RMS2QzUWkycVB3b2x5?=
 =?utf-8?B?ajJMN3I0bDlsNGZldXJTNlhITWRxYVNla2JKNmxtSUVlMkh6Y2tEaGE4QllI?=
 =?utf-8?B?NE03NzBwaC9acjAvaThndGxJUGZrTDFORmhBRVBWNjBaWWZ2NE85Z0wzMTFo?=
 =?utf-8?B?eHQzNVJzd2VlaXc5ZGsvZmlPWVh2N1RSbWs0WmtnUDl4aTAwL1BhRG9UQmhj?=
 =?utf-8?B?U1U5d0M0WXJzb0NkR1laeHB5WEZmRlF3MFkxMHF3eGcxTzlTN0F3ek1pWU0z?=
 =?utf-8?B?cEVSWlY2NDZFaVBWQndaSE03cTg0ZnRaa0M2cHhGN0lVR29FSzhkUEY4anl6?=
 =?utf-8?B?Qi9uUFlZOXJPY0w3WDVnY2ZCMkk5ZC9QWjhaZVdUaGVaU0hVRUJ1UmpaekY0?=
 =?utf-8?B?WlVqQUE3VitjKzFGeWxpOWlsTWJMRXBJM0R5bzYxOHlVTXBCS0twS3lURHN5?=
 =?utf-8?B?QUkrdWQ3RkNPUDh2Wi81ZUlRQzlFUk9QWWIyeDhxOTJRSFJLd2s4ZE5yVjd6?=
 =?utf-8?B?Y1VrdVlXMzgyOVZ1RHphdFRzeDh3Vm5WYUh2N3lZZk1Dc2tFd3laOUgvQVN4?=
 =?utf-8?Q?mXrzd9f+iUng5VoQ=3D?=
X-Exchange-RoutingPolicyChecked: lPUb5DiFI0sPq9DzicmVsL70w3eesbNMaBLQV5w7v/4S1WnlukgLHaS3SaX8CMcdCvKTNC7W58xJB/dUTI7MizHTmAEjVYheaJ5ZggCTuNaF3PhzjQhP4+MDTbJ7bFp9EhVwZoLrSjQC/T/nCyUFEylO5Ou/79vNiqrNQdBLoqVlBHFmcWQmzPnoSvQ9rIfw0xoVLJxTaCigagptu6uvx1fIj8S7n4lETclF/2VWy4siYsTUc1p/3kSnWH1E5MBeJowmlXB1MtQC4g5Jd8kpjMDSxxf05VpOq7UTkgQejFjFc/pFMie2YlAAnRW0hUl6Q/IaSjC8D8EhqHrLlzxT5g==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 427aa45e-44de-458f-d1c4-08df5d130828
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:27:23.4804 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bRVCrc4t7QSPbmrr1KpIk3nzev93wM6DAMWc0zKutFXFDokoFzdYDrgEkq7sPUqlH7nvq5kgMu71pnE/7z/F6PrylDrYXwfghlF9gZLaA5w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR02MB6944
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX69avLZwO1gs8
 qZN1kuDqE2+XSsK/6472fye53tQXAkdNRk0qobYVNeevRBi2KM14ztiDv5IexQ+qmHGxM0FvnyT
 BDu1G8tKogvlP9ZVYLw3PKFUP9vBi9Y=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b2542cd cx=c_pps
 a=pHX0GuESvmlUVbyXmFftrw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=GaQpPoNlAAAA:8 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=OyJEXCwnzGUupi74v6QA:9
 a=QEXdDO2ut3YA:10 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-ORIG-GUID: AdxuVjLoLZLIyuZ4PaPZIB9Kt17Urt-A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NyBTYWx0ZWRfX7G2opvDdspN4
 cNA8S3FYp/qdPdYb3oE563l/t9xQ6PmrWuJqDSUNK8bY5PZ08Rqh2JX3ySd7+6tXUMUbkyPpHtE
 5HV/ns3mslH9t7xPg9hXezITIEUv4jA/YL3ayEx12hscC0cDRTkijAPy1PF4h65FSYqSu6le8Nq
 NFhcw2rCGtBtR6K52Yhs2LCybe9VdMzL0lvgbalxHA8xV9lol62vZxHmUwq4R0FZEe2pf0HBKzA
 BCbEHwd9CKhOWTIzYPPuJrgYTag34vcYDt+TGV8RBOJ7mWRZMYMCV7T57TAuEVeAJXxbmfxU65G
 4X7Hn/JqAjvAy8AoLfXEtYDkKyRgHm0h9oOUdeNZC0/TOblu9n+IgO3hxuM3dK4BJ5hj6UNEPd+
 Y9XRSkn5lQLKhpLnKfj6wN+Ph4mfKweZf5nSivQo4GUU70qddebUKD9F1Yua/NIEoU5JClZuUUo
 lRjXk2iYD0ZvpbxNGWg==
X-Proofpoint-GUID: AdxuVjLoLZLIyuZ4PaPZIB9Kt17Urt-A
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 06:03, Markus Armbruster wrote:

> Mark Cave-Ayland <mark.caveayland@nutanix.com> writes:
> 
>> As part of the recent QAPI schema work, Markus proposed a series at
>> https://urldefense.proofpoint.com/v2/url?u=https-3A__patchew.org_QEMU_20261106110440.3552588-2D1-2Darmbru-40redhat.com_&d=DwIBAg&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=jnPLqZsbodHpuKRYikS2lMFC4Pz1QKNz507HRokSzWHyyi99C-JGBt_m_rH7kp7z&s=LIqQdDIwGBIQ21rWGatwQ5Bd-ROyHnIjpHnrw5Jlwps&e=
>> which requires the introduction of a separate base class for the
>> PCA9554/PCA9536 devices.
>>
>> Taking a closer look, it seems that in fact these devices can use the same
>> common PCA955xClass and PCA955xState in hw/gpio/pca9552.c since these
>> devices are all members of the same family.
>>
>> This series updates the implementation in hw/gpio/pca9552.c to allow support
>> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
>> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
>> are updated to use a pca95xx prefix indicating wider device support within
>> the file.
>>
>> The series passes "make check" along with a Gitlab CI run which was helped
>> by previous authors adding a comprehensive set of qtests to cover the various
>> bits of PCA95XX device functionality.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> The general direction looks good to me.  Since you're already getting
> competent review from Emmanuel, I leave it at
> 
> Acked-by: Markus Armbruster <armbru@redhat.com>
> 
> If your series is accepted, I'll look into rebasing mine on top.
> 
> Thank you!

Thanks! I'll add your A-B tag onto v2.


ATB,

Mark.


