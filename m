Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E350A606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zvxsUeF8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xa82C-00071n-Gi; Sun, 06 Dec 2026 03:55:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa824-00071R-UK
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:55:46 -0500
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa821-0004Iw-A8
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:55:43 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkQhCSv/eBYbzH6rMNtr05NmbZFqDyWij+rMeCsxSFmHJ+gW9bqeWwMfpKm5My/+Nkpu1O6kSqMMd+BV4sjuIS8kuChVH0Bf4J+oZNGNKDsK9RiKYm+aKU7P/qSt1MQQg1FzfkafDBzq48OKqmDjimmBul7g25VXMpHrhIJcwPlA8Bi+yeNurZRACt9vtpNWJ1ZV+ygHflN3QW3VpO7Qm6VZclQucd2PVGlsmOyVvMLje70FZGCGnJFOQOY/LvsoPJvw2mlzp+a3PkRrK0+D3G7sdwMfpIe4wNC4RTXyB/elgVs4jQsHzciP0YQ1NwMVvQRgG5PHiYBUMj6pJKUyaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vnmKkevOtGfJgsyN8Nisj1Q0SaBDt10UQxYww9eQoOQ=;
 b=gWuGhFWt61dqxCKfiQ5h0o6WvSwPYB+yFtTIwxehchL4F98MJqdz/JJ+jwElwixENehjBdEzZCm95Afc0kAubpnbVh1RO016fM+7aPV7Obe2AXDcPfn9LmbqffhFK6bEyMiIDrk0zVQh+HhCEObAsaaSrILwtohnZM6Z/lvYYeYuawprOZnUtNuVPt/H80zmDlli4iEIV4QKtfm2pY8NM4P2r7zwlfi3aPTqo4PHfZB+yDyUFdkosj+1j82eg+oHQUEEmH70xBZrFy5RT+nWvtiLDOL8QveXhuejrNVUAQ0KQhCQaFUwnQ13bdar1XGWmJYoI7O/Zp0L01fof8CjOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vnmKkevOtGfJgsyN8Nisj1Q0SaBDt10UQxYww9eQoOQ=;
 b=zvxsUeF8tVHXx+tTCTujo+oKBT6PKfrfi3asOdi/W6486yf/VVnK1Gz9OBHR0BMs6LdyhpJpme7sUNu9836tCTpojk2GSbRd/ChhB2MzA5YxmkAPtM35e/syPaO0QgtcP/REcR6PsDGJFGLEwTnJsDh4dWO1u+IS7zg0QOR3WaI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SA5PPFF3CB57EDE.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 08:55:33 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 08:55:33 +0000
Message-ID: <3b2cc6bf-2ecd-4d09-aa0f-259886e41575@amd.com>
Date: Sun, 6 Dec 2026 16:55:24 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v8 0/5] virtio-gpu: Add userptr support and ROCm
 capability
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: "odaki@rsg.ci.i.u-tokyo.ac.jp" <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 "dmitry.osipenko@collabora.com" <dmitry.osipenko@collabora.com>,
 "mst@redhat.com" <mst@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "Huang, Ray" <Ray.Huang@amd.com>, "Huang, Honglei1" <Honglei1.Huang@amd.com>
References: <20261203014352.1792475-1-honghuan@amd.com>
 <CY8PR12MB7170465930CEC36CC9E71056D94A2@CY8PR12MB7170.namprd12.prod.outlook.com>
 <87cxrhxl08.fsf@draig.linaro.org>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <87cxrhxl08.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0030.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::16) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|SA5PPFF3CB57EDE:EE_
X-MS-Office365-Filtering-Correlation-Id: d9709b1f-0ff9-4a9a-1fd6-08df5376afd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261009223027099003|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261022113327099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: JwABel+dEQFuvIVyNJc8BilS2CImzXofOusAraM3vxgg0IHQjcXzLi+y3BDQDx4V+lazu6SHm8/a5tTt7d+4ZuCXDwyR4MxbEPN6X3rZTAdr6DKdE/leGbmL2tp5l6HKFI4fY6h99Bp+tSwBopXKPAeEJLCelid/kfAMqV1kFhVhzRGdvUnMf6MWBQVyw9PdsrKCFDj+8zFgEf5FxDp/+iWvUVYiLx/dCU81BQljKbgw8yKdAsWTL5tQo3M0FSgWNTE3AsBzqW67EhchhiJ4kbSbu0YzbsVUgIIXtto4PLgteOrnjAYJukdVx5gtPfuBFL+aG6TAK7bodTvk4DFXymPfjX24OOkGzUl6Z3IFCnlLpA6+XSAi+h2U5NQ5OnqRAbOkxjoeq4cjKkmFrxwLk8ZYH+Aj6Nyo0/c5maMa58qP/tqN83PV03g9KTq2W+kvQxL37Tg+F5BBmPbe6V+doRj91F2tXOOhbrdu7P5uido+HmSkfW+mvTTG4vna6jrXk2r9yYrwE2kisJKHw69is33KJS8Q0Tu+aP6QtKWONPPp4rL9PFozkh14c1rWKhdspvdLgB95j1heOzQ4m4TK+MtE+szieFLSL12G9UozSYoViHkTcBEFT8s72DfWMhgA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TnpFZzRjOVpDc1YrUzJFNElGOUNqWk5tQW1zZ1picitGYUpZRGEyRXpvSHdj?=
 =?utf-8?B?OGdoaEpYUFpjcXJPbGNmcjBlVUNnNWdhbkVNZXk0a2JiclpzNkpuMnA2RjhR?=
 =?utf-8?B?Q00vVDB4VzYrOFpibm10d2VjODlGb3BhejhPdHQ2Zk9WMGJPR3Vpck15MU5V?=
 =?utf-8?B?ajNLU1BtWElJMlVWV2R3TGFMWWF1elYrb1Z1eno0R2dQdUxJQktKSXFabmFW?=
 =?utf-8?B?VDRvTU1HY014eGIzbFpDalJndHI2eVRnYlpSUTgxZVhOT05Hd1hEVGZwYmc2?=
 =?utf-8?B?bmFGei9CUERZVnhnVHdwVmlIZ0xkYUwwdFBPek9mSTRSWmZjRnVNN0o3OVc1?=
 =?utf-8?B?MDFWNXFKNVdZWWI0Y01jVDlXU2J4aUhlVHlzbDF3R0tPYUxqY1U4YXlueEtG?=
 =?utf-8?B?MWllcUpOQ0tRTndMY1lVTG5VTUJDWmJTNmxtSVQvNkFJT3lXb2dwQi9WZ3hw?=
 =?utf-8?B?ZWpoN1ZxSGRkMURDT1Z4a2dJaVVqaDJHdkFKUkgvOUVxZ1RnYUtFZUUydkJH?=
 =?utf-8?B?YkhpKzNKRG0xcUNvd2d3azYrOXA1TGpKcEJERlJ5eVBwdkFITEFFOHpXS3V3?=
 =?utf-8?B?NENDWVFOTUk4RkQya3BrUHdiVGJob2Q5bk9FQ21jR0M3dyt5MVhIczZ4T0Zi?=
 =?utf-8?B?ZUhoS3lwYzVtQlNqZElROE1RUVpRN1ZESDBNUnNZdmg3OUhvSWk3NzZnVzlJ?=
 =?utf-8?B?QU82NElhamdSY2p6dmhnTGtTaWFvVGp0WEpMcTFmWDRaUFMvUVJSdlZvUmFk?=
 =?utf-8?B?bXQ4NnMvalQ5WWhBZ01DUHc0RmJtZjBScVl0TkpFNmU2ZWo5a0o5dllWOERM?=
 =?utf-8?B?NktPQ09WU0g5QkNiQ28yTEFXQWZ0U0ZINEhqY1BsMHJPYXorVkpZUEhNZFRv?=
 =?utf-8?B?WktPcFhVQmNLelpaVzR4N2o2bG54Qng1dTEyUjRPMmlDYU56TU9xMk5OczZ4?=
 =?utf-8?B?VDV1R3R2NGRodVBka1l5RXdDQXdVWW43Y1VmM2lWdnFVTTluWGlBRGJHTURj?=
 =?utf-8?B?SlZIU1ViUWR4cHNRblBLQmtDcUVIUFlwYVovNjVMbW9pQnYxY0ZrMTcvNmJO?=
 =?utf-8?B?MTRCbzFleWRWMVFheFZmV0xyQjVYNmhZOVJkYzRZZEtLNDlPMnpCMGVUZjBn?=
 =?utf-8?B?MzBPYkJaVnlqVHZIaG5Cbjl3QU9zTVhFSzRLTjUzckJqeXRNdW91SnUxaCt1?=
 =?utf-8?B?bW5ranNPWWI0V0NxZTZCeXVOMVBtMHVxV2g4dXZkRVRFVG9EREIwUkxHcUMx?=
 =?utf-8?B?WGlqS1YzUmhHMkwyaWU3MXJNUnN3WTJLNGRiWGl0d3kzTGpqTFZQeFJxbmNF?=
 =?utf-8?B?ZjhyZXNnWnlyRVdKQy9Ub1FqLzdZTDhyeEhGNUZSTDJ2ZkhHOG1kNTZDVmFB?=
 =?utf-8?B?cnJaTGU4YWlwNlkrTWZMRzhNeVVManlTMjI1b1RxODRMcEFoS1JnQ1puYjJp?=
 =?utf-8?B?c2I3WXN2N3I5TWhCMTIwdk1QUUFxOFREZStCaEJERjRVcXV4M2dXeS9DaFlz?=
 =?utf-8?B?Q1dMSDRJakNnZ3hPU3hqeHJnTkdtZzdGSDRMZ3lhZmlJejlmS0F1M201Wk9I?=
 =?utf-8?B?MXVWYjdFcnQrUGZ3NlYwRVlvbnJhYk1jcVlaRGVnbkp3eFhFSGQ5L0Rwd0FJ?=
 =?utf-8?B?ZnBKQlpkVmVzbytEdVVDb3p1T3pQQWZReGdMVFJaaXl3VWNXRU15Y2VvaElT?=
 =?utf-8?B?ODNkNXgwOGtReXBVL3hVckNTT05lMTVVSDZMOGlSbDBkd3hvODN2b0UydzNJ?=
 =?utf-8?B?cTk1TTdpUUx0MUxVekpkbWhEcVlxK0VEWHIyVkdYeWJuVjZXd3dIOXdvWUFw?=
 =?utf-8?B?THFJS1o4OXF4SHE3dFVDMmNPOXAvQTh5OVN6azlyN0lPNmZPSU5QdGFNVGZH?=
 =?utf-8?B?dDBldGVzdDFxQmhuWHpGQzdJcGU1S2FFSW5VVjE0WkNLZG1PK2NpMGJvQTBO?=
 =?utf-8?B?YUNXclAzZ3kxaElkRFdweVd2S2ZLVTNBUWRKV0hCdUk4U0RqMlQ5OTdQSFd4?=
 =?utf-8?B?ZUp5ZEtSbVpQZm5oanBnTjRydDhYOWxPWWt6RzFIdG1oRUFocWtUcE14NzlL?=
 =?utf-8?B?RUZPOVkzVUJYcGZ5Qm9NSTlTYjVHSHFNNXNlcFNXenFmaTBlMlJhNnpFZVA5?=
 =?utf-8?B?ZE8vZXBjV3MrYjF2VVJuV0N5dG5ncUhYRjJvMFpPWXZ6ZGVtOFo4dzFFRXNh?=
 =?utf-8?B?dnlaOXJRSVNmclNDaG1WUHo5emRoT2lISGVqYjUvRlgrdlZxVHFhNVI1Tmtt?=
 =?utf-8?B?M2lBaUhadnZqUHRaVmxaUWRveERHRGxjSHAwdmJpUEhIRmE0ZDlxb3Z1aCta?=
 =?utf-8?Q?BXpN6mXiFAhlf4yd+2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9709b1f-0ff9-4a9a-1fd6-08df5376afd5
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:55:33.2121 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AWHLqOZmhL0l98ObtxF5vkECLaVKBVBcnGVHPl6ywfmkQMPYFWuxefEfuUk4nZ70bZATtG7ioFLC/njRwJDpSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFF3CB57EDE
Received-SPF: pass client-ip=2a01:111:f403:c110::1;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.14,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 8:56 PM, Alex Bennée wrote:
> "Huang, Honglei1" <Honglei1.Huang@amd.com> writes:
> 
>> AMD General
>>
>> Hi all,
>>
>> Please let me know if you have any review comments.
>> Welcome to any comments.
> 
> I'm trying to work out the best way to defend this with tests. I guess
> we need a fairly new virglrenderer? Is there any support for ROCm for
> the vhost-user-gpu backends?

For ROCm feature it needs a new version virglrenderer includes ROCm 
backend, it is in virglrenderer pr [1].
For userptr feature, maybe we can write some tests in qemu it self,
cause userptr reuses the shmem, iovec, some existing virtio gpu guest 
blob resource feature. Maybe can reuse and extend tests about it.

But if we use virglrenderer to test new feature, it will be more 
convenient. We can reuse/extend the tests of virglrenderer.
And we also need a new virglrenderer with new tests.

For vhos-user-gpu, I didn't test or implement ROCm with it currently,
I can try if you want, but vhost separates the qemu process from the 
deivce process, it may need some special handle for blob resources.

> 
> What would be useful is some sort of functional test with a (small)
> workload so we can at least exercise the interface when the libraries
> align.

Can you please help to show some example then I can try to create some 
tests for ROCm.

> 
> We should also document the host and guest requirements in
> virtio-gpu.rst.

Got it, will add documents.

Really thanks for the review!

Regards,
Honglei


> 
>>
>> Regards,
>> Honglei
>>
>> -----Original Message-----
>> From: Huang, Honglei1 <Honglei1.Huang@amd.com>
>> Sent: Thursday, December 3, 2026 9:44 AM
>> To: alex.bennee@linaro.org; dmitry.osipenko@collabora.com; odaki@rsg.ci.i.u-tokyo.ac.jp; Huang, Ray <Ray.Huang@amd.com>
>> Cc: mst@redhat.com; cohuck@redhat.com; pbonzini@redhat.com; qemu-devel@nongnu.org; Huang, Honglei1 <Honglei1.Huang@amd.com>
>> Subject: [RFC PATCH v8 0/5] virtio-gpu: Add userptr support and ROCm capability
>>
>> This patch series introduces enhancements to virtio-gpu to improve memory management and GPU virtualization capabilities for ROCm (Radeon Open Compute) workloads.
>>
>> Usage example:
>>    -device virtio-gpu-gl,rocm=on
>>
>> The series includes:
>>
>> 1. Add ROCm capset ID 10 to the imported Linux headers.
>> 2. Enable ROCm native contexts through the "rocm=on" device property.
>> 3. Replace the qemu side 16384 entry limit with an overflow check.
>> 4. Add VIRTIO_GPU_F_BLOB_READONLY and VIRTIO_GPU_BLOB_FLAG_USE_READONLY
>>    to the imported Linux headers.
>> 5. Advertise readonly blob support whenever blobs are enabled.
>>
>> See overall detail in virglrenderer pr [1].
>> kernel header change patch: [2].
>> Virtio spec change request: [3].
>>
>> Changes in v8:
>> - Rebase onto current master.
>> - Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
>> - Patch 2: add Dmitry's Reviewed-by.
>> - Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
>> - Patch 5: advertise readonly blobs generically (Dmitry).
>>
>> Changes in v7:
>> - Replace the obsolete USE_USERPTR=0x8 / USERPTR_RDONLY=0x10 header
>>    definitions with negotiated BLOB_READONLY feature bit 6 and
>>    USE_READONLY=0x8.
>> - Use ROCm capset ID 10 rather than 8.
>> - Add readonly advertisement for the paired ROCm blob backend.
>>
>> Changes in v6:
>> - Changed to RFC status
>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
>> - Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1
>>
>> Changes in v5:
>> - Split userptr header updates into dedicated patch (patch 1/4)
>> - Extracted nr_entries limit removal into standalone commit (patch 2/4)
>> - Split ROCm header updates into dedicated patch (patch 3/4)
>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
>> - Keep ROCm capability support with "rocm=on" device property (patch 4/4)
>> - Change corresponding commit messages, change corresponding cover letter content
>> - Remove RFC label
>>
>> Changes in v4:
>> - Change this series to RFC
>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>    alignment with the ROCm ecosystem terminology
>> - Changed device property from "hsakmt=on" to "rocm=on"
>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>    VIRGL_RENDERER_USE_ROCM
>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>    another thread
>>
>> Changes in v3:
>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>    alignment with the ROCm ecosystem terminology
>> - Changed device property from "hsakmt=on" to "rocm=on"
>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>    VIRGL_RENDERER_USE_ROCM
>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>    another thread
>>
>> Changes in v2:
>> - Fixed error handling bug in virtio-gpu-virgl.c where the return
>>    value check was inverted (changed from "if (!ret)" to "if (ret != 0)")
>> - Added VIRGL_RENDER_USE_HSAKMT flag initialization in virtio_gpu_virgl_init()
>>    when HSAKMT support is enabled
>> - Simplified blob resource creation logic by removing complex conditional
>>    branching for userptr vs regular blob handling
>> - Updated commit messages to reflect bug fixes and improvements
>> - Added references to related patches in Linux kernel, virglrenderer, and
>>    ROCm Runtime components for complete feature implementation tracking
>>
>> [1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708
>> [2]: https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/
>> [3]: https://lore.kernel.org/virtio-comment/20261202095728.1127178-1-honghuan@amd.com/
>>
>> Honglei Huang (5):
>>    linux-headers: Update to v7.4-rc2-userptr-v11 for ROCm capset
>>      (!UPSTREAM)
>>    virtio-gpu: Add ROCm capability support
>>    virtio-gpu: remove the artificial IOV mapping limit
>>    linux-headers: Update to v7.4-rc2-userptr-v11 for readonly blob
>>      (!UPSTREAM)
>>    virtio-gpu: advertise readonly blobs
>>
>>   hw/display/virtio-gpu-base.c                |  1 +
>>   hw/display/virtio-gpu-gl.c                  |  2 ++
>>   hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
>>   hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
>>   hw/display/virtio-gpu.c                     | 19 ++++++++++------
>>   include/hw/virtio/virtio-gpu.h              |  3 +++
>>   include/standard-headers/linux/virtio_gpu.h |  6 ++++++
>>   7 files changed, 55 insertions(+), 7 deletions(-)
>>
>>
>> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> 


