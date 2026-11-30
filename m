Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0857E606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kCPkuP0Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyjX-0000oY-P6; Mon, 30 Nov 2026 05:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXyjK-0000m7-9I
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:35:33 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXyjH-0001WF-ST
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:35:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ogjXQzuo1hw2D6ZvAqmiYlUMOypoB9bJoP0/tSZ8xbGVbWkcfkYsmc+HUB2h/+toMsiDJ2UpaobRT9xKDk3y1k+whiLOClVgmB3MZYDBLUGTDWLGJcBnP8pxnvUs4xcJswDlXzO6YQg0xDyhE5Ga9oRE6I6uQPw51yvvEDq4jUEXNQywAbb8cZV90NjJwgwLjjxlDW2xAYzBtuEiB8WISSarMsGoBQbQqxQGCyVq3behwT8+DMfarBowP73b4WCikqZ9LkhdH7vDyCD2G7tUV9ViEN2DwGnlv78DNkQFcNs33FClvNtxKrh/BikQf+ysUA0VQ9LpTKFz9uqN5XsFFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KRUl7oPm4mYMzPTzRuR/mIfAaIYvIyy7BYd0ead0Kws=;
 b=oqX+2N4aF1qMa4pz6I4f81l5rlwt9m0Sx+p4mZyqdS8wSjon7Icpn3vLFmEwn8U16IWjXHse6in7v/yF0YZTS2iuOochaZIrVAY7jcFGShsWf2e4DQ0POJmzkiU7chMkkPjdBTElid9qwTZdz+XnTUq7NUn1lnRq3ylyw2Fb9vEBMxGxkjbSEy9nryz5/hAsJW0baiZT0rx9Lxc/WDP+BCrvYaADVijcxU2f5LW2wcf6RKhu50Id4c5gydiA7+Qyj5O6gHzlSagMxSF8AB3FAWSb1XEuoeMNxymbT9V2F2/ikmBoJL/3CZAElMHq8aeATWOYvTBu1WOo7oqsNAtA+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KRUl7oPm4mYMzPTzRuR/mIfAaIYvIyy7BYd0ead0Kws=;
 b=kCPkuP0Y/RL5lief0LwjwWLere0beZoecSP18UTqbNJChT0aO+lxnW9T0Oq99ZB5TuEiNTJxaAqphEFu1tt8/vmo3yBbaVvm7cLQfreBUW9tW3mtcQ8/p+BnY7Oy/t+mu+gF62g26+MRQixtfImPPdSeLhC8iQqFwdL6qWE3SJs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by DS6PR12MB381293.namprd12.prod.outlook.com (2603:10b6:8:414::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:35:23 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:35:23 +0000
Message-ID: <dd8c0e85-7350-45b1-9cad-c45b8bd020f2@amd.com>
Date: Mon, 30 Nov 2026 18:35:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v7 3/5] virtio-gpu: remove the artificial IOV mapping
 limit
From: "Huang, Honglei" <honghuan@amd.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, alex.bennee@linaro.org, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com
References: <20261106082711.813336-1-honghuan@amd.com>
 <20261106082711.813336-4-honghuan@amd.com>
 <a91ca449-9ad0-43fd-a091-71c920c4ecdc@collabora.com>
 <72a8ceb1-a70d-4192-9d13-8156be979523@amd.com>
Content-Language: en-US
In-Reply-To: <72a8ceb1-a70d-4192-9d13-8156be979523@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0003.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::9)
 To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|DS6PR12MB381293:EE_
X-MS-Office365-Filtering-Correlation-Id: 485b7618-77c1-45ec-393f-08df4ecda38e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: HLZI7GXKeyO7VGQGXIUoyEqP4jxhmvfY0ro7g6j2v4Ajc5dq3KW91h8TJxb2B/YozkPp3yNCiBlypGCzpt92Ti2D2cIbJuqGlHelEjwqogaRZKylckuktIUxxl0YtvGOdySQlMizKK8WL/0Eit1c16Uf5JYoyZNrcs7F/VbG0enpoHsg0lqA/uiQtkTin63yw0piV4AeGDGwNdolhOQUVP/L5IC86ZtITY5CZ7PlJOwL2bQZiatiuQ4GymaV+GVk5RUmXSH7qH4dhbQ7KxmSifftdykI1PU9dkesvjQM6tQUHYp49DVjkoHeYDG+LsyzGlC0sGdiQNsH9cgAhaiTQXhZ+upqu0D4TUKrBkXSMXYCfTcNV/Qo40JkXHRKvpO+yTshyQ8+2Hl0HuOS/pU3Izn+TLFCAg0oH0vMGhIlZFEv/0VJSEk7Un29T9wLlf7a4bm9GtD72fYjRxROG2obJBfGWvOz7MWPalE44lXC9pQxjptEBoAe823jPyMY9HowsH2ygv/R821X3PNuD3E8gqdF4o5+PjyZRx+616DSlSZGBYRjiGWOQHHPHVvaRSOXosmHQkgWDxMeh7xHi/95R7tVYfQGqfiedbtexUUS5kfCfxHOF62lymjDuiotYb6iYldd029IM4TiyUiTrTvx5GCweHny4tRghX46nJl/oYM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wk96YWZFaHVrc3BjdDlBSmNyc2ZLU25ha3F3enhvSVBJUWNWRmR1NWQvbVFY?=
 =?utf-8?B?TzdXaWdnWnFrZXBXUFJqQXVuZ3ZpUjNoOVA0ZGlOQ0M2NEJjVi9HZXRkeGRv?=
 =?utf-8?B?WTAzNWJydVkvNzhVbjZXWjFzWkp1cm10YXJDNC96ekdTbjdzWkp1Y0Z2dFF5?=
 =?utf-8?B?UjRuU0daUEx0bDIvbC9GR21HN25JZHgreTRIWXFJSk9nckZvZGI1Q3M4TE5v?=
 =?utf-8?B?Ykc4U0lEYXIxTUplTUQ0ekpJTzc2QkFXWm85bUZoNHAwa1dmeUROaExBUy9i?=
 =?utf-8?B?NGdCdFFjOCtkZm5EMWhEYzZvYkhmSlk2eHBJTXFIbEFZTjZjSWcrM2h4MUI0?=
 =?utf-8?B?RFkwYXQ3Zkgvc01ySWtQSUxiTWhkZXlNSTJzV3FNZ3N2OUFCdWpqVTZ1S3FV?=
 =?utf-8?B?eERFeFFnYmt4VmUrY3I4SVFOTWh0MVdZcnBISFQyRWpBQi9nV1kxUkloZ0x6?=
 =?utf-8?B?MVVSVUUyd0U2NXliKzhsZWlHOERKS3FCdHowWlB1aU5TNWVIazRqN01qcCt1?=
 =?utf-8?B?ckgxMHhyNHBmMzRTaHF2ZGFoNmgwc1lUdnlUYm5lZUpxWjhGOUdkT3ZtZVR5?=
 =?utf-8?B?V0VXcm5NSlZzZDNEcXByTStOSTkyVlNGSFAzYXdHMFovc3pWL3JDMmVKWDdY?=
 =?utf-8?B?VHkwWkl0ODI2V0FSazRDcFpsdmwyTXZGLysrWEUrb3ZpRWEwNzBBdVZ0SFV2?=
 =?utf-8?B?T1hCQUNrWjJSNFpsYWtJWUhFZVVIYktoQUQyQlJYcWt6Uk9pNFV1b2FTZVRI?=
 =?utf-8?B?MEJRYWdQZSs5M0lYNmIvWndDUHdBeUpJVllwQmZtdXRKWHZpeXpjNnl2N0o2?=
 =?utf-8?B?blkwd25vQVBWOHlCbklVY3NBRkNpaXpkTmpkZ1VEdlRVNGVQSjR3eEVBV2ZS?=
 =?utf-8?B?aVNGM3RaVHNHTWYzRm11ZkhLbHF5dnZxRjdsSFhmZkdTYlY4alFZSjhpZEIw?=
 =?utf-8?B?aTlyNE9KcG9kYUY5OTFJbkVnbmVPTFZSUzhESUpEVndMRlgvMkk0aFJma2lT?=
 =?utf-8?B?OTIrOGdkczNoam9ibVlYQWQrdVVpb2ZobDhCcGwxb0h3NVdmVmxyUGl2Skhn?=
 =?utf-8?B?ODRWcUVSOC9QRmpoTG1WVGYyUmZ4ckVrTXF4UWVTV2NWcDdrdDRaODBreXFz?=
 =?utf-8?B?QWJHYjI0WkFVNEpNU3NSRTV0TXZMSWo0V2Z0OVJOekdCRjFWUndiMEs3MzVF?=
 =?utf-8?B?bVFKUjFyeEgxdGVyNmdMdHBBMGhNTkRQd0VUc2NOdTJic1E4bWxTNnVLUitW?=
 =?utf-8?B?K0JSWERoQ1FJaEJFWUhVMUpMTEhwZzJNUXROdzdZanFlNXdXZmRvU3h2RUZC?=
 =?utf-8?B?NTM5TWk3VmNQT3BLV2Nka2lQSFNwOXhvV3E0WEZFNXZpTC93U2pQVXZORk5M?=
 =?utf-8?B?NE5leDJaY1d6Sk8vOFpIeS9QanN5Qm1JSVFCNlQ4MCtpdTNHM2FkVzl5S28v?=
 =?utf-8?B?VEM2QXRuME40dkE0K0Vwbi9hR1FPeU5VdmhYaGppbFRVVHYrQjRPRHFKQ1Ur?=
 =?utf-8?B?Q1JGckdIQzEwNHpONDl2THNmRzViWGx3ZlRnNW9NYTBCT2lPK2d3RU83YkhE?=
 =?utf-8?B?NXVlY1lneGZYRm1pTjNZTFpTbEFtSU04cy9Ba3hXa1Zac3dsSmlDSlhCZE44?=
 =?utf-8?B?WmprdzByZ2p5UjRPcnk3Ym1GZDFyNnlTTU9SWmZORlZqUEJSMFdubkt1Witi?=
 =?utf-8?B?M2xuVjN4VVErZ0crUEt1RHd1d3VDNVk3ajZ2NjlLSW9PeTZjTGNCbGhicVdp?=
 =?utf-8?B?SWR6VDZhMG56bjFJZE5uSWNBQkRnRUNNbnd0dmYzUXlaZ0tOUCtCV1FkR3ZC?=
 =?utf-8?B?ZDdZTHN1VzYzUjZjelJzbXRXazhlSGZOd3FtMVU1bmRIai9oTGxjaUU3NFRB?=
 =?utf-8?B?YmNpVjB6YmRaNSsyckVYVHVNaUI3UmM0SDNPcmRrVCtTTFlHa0dVK1lkbVR4?=
 =?utf-8?B?M1ZJa1hGQUZHdmlGc0l3Z3BmVWovMXg0M05kWGpEMGJ1b3VlM1h5dzl3M0Nl?=
 =?utf-8?B?a1hLS0tKRGp0UHc0bEVTRG9nbFY0RHlsQTRzQjZWYjUyVWFsM1NoT3FPZE96?=
 =?utf-8?B?N2lydElDVXViU29CTy9ENVl4RnkrMnpoT2tOdXUwRXpMZm9aQ2VtenNYTElx?=
 =?utf-8?B?RE1YeFl3OEVTVXNlN3RMM01vWWNGcGY5Y1dXcDBTZXZvdGlBTnR4emRzTEpR?=
 =?utf-8?B?RHlKck9sZkJrOTBSWnIrWTFkczdWTURhQlVHVGlxak9jYVJYM3RLZkQ2a1Iy?=
 =?utf-8?B?bjArLy9hTlF1QlRhMHRHU1d2WjNiTDdkd0xweVlyaVFrcTRSZi85R1VDc0pI?=
 =?utf-8?Q?/reS9fRcMY1TGZCYVZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 485b7618-77c1-45ec-393f-08df4ecda38e
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:35:23.1550 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GvX8501VkD5b+50qCzdkm6UxlCa9SOvrhs4Vhn2GQMjbwgxe9ekFQIkRW85hy+VFCKsQbkpdhasJU9Bjds1xDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB381293
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=Honglei1.Huang@amd.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/2026 5:50 PM, Huang, Honglei wrote:
> 
> 
> On 11/27/2026 10:15 PM, Dmitry Osipenko wrote:
>> On 11/6/26 11:27, Honglei Huang wrote:
>>> Userptr-backed blobs can require a very large number of
>>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>>> guest virtio-gpu frontend forwards that entry count and does not impose
>>> the 16384-entry cap previously enforced by
>>> virtio_gpu_create_mapping_iov().
>>>
>>> Drop that QEMU-only limit so these larger userptr iovecs can be mapped.
>>> Keep the existing allocation, copy-size, and DMA mapping checks.
>>>
>>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>>> ---
>>>   hw/display/virtio-gpu.c | 7 -------
>>>   1 file changed, 7 deletions(-)
>>>
>>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>>> index 5d43ffb9918..3df7e3507f4 100644
>>> --- a/hw/display/virtio-gpu.c
>>> +++ b/hw/display/virtio-gpu.c
>>> @@ -990,13 +990,6 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>       size_t esize, s;
>>>       int e, v;
>>> -    if (nr_entries > 16384) {
>>> -        qemu_log_mask(LOG_GUEST_ERROR,
>>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>>> -                      __func__, nr_entries);
>>> -        return -1;
>>> -    }
>>> -
>>>       esize = sizeof(*ents) * nr_entries;
>>>       ents = g_try_malloc(esize);
>>>       if (!ents && esize) {
>>
>> The nr_entries needs to be validates, that it won't result in int 
>> overflows on 32bit arches.
> 
> Got it will keep the nr_entries check, so this patch will be removed.
> 

Can I change the limitation to INT_MAX? or INT_32?

Cause the virtio-gpu kernel doesn't have the 16384 limitation check,

to prevent the overflow we can use the INT_MAX or INT_32,

and the userptr BO maybe bigger than 16384 but smaller than INT_32

Regards,
Honglei


> Regards,
> Honglei
> 
>>
> 


