Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3494B606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yp1lop+4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyC3-0005Pb-B9; Mon, 30 Nov 2026 05:01:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXyBU-0005Li-PN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:00:34 -0500
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com
 ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXyBR-0001hX-TN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:00:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g8xAY7Kjw5kbFxUtpGc+Q5ndeYHPOLpckuDPi1KZ+fGrB0fCJejjrdLR/yKwO/NdxARHt9NHZ1OFj3sKP6BqkTbSb1IteK8GZbftSHPcI+r0yWA3x+BDP4aqetlmMXGt8J9zPSPKvHqrT5sC2m/n0GMehVQO0iJ4tGEtUAitnjL459TGn4P51juDngFPj4etjjdMc/PFJlJ843dSU5JxALNO5XJzlal7toKblCQyWg5ww81gcEFByEzdjFHQjXzSJIpoJ/XMqCT1YKDyxA1+MN/g808Qqr55NXbUY1ttknpf/Pg+XjAdwSwKceywaPLXQcxMwMwxONRrt0AGc25Ydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2P9Q1nV5jjjmmoNnxUtKd6S6JKo5vKR2Btq4oJPPKHk=;
 b=aFcx/4SLagOM3F5bFBXhrMVthbvCpAUCOlPNSB9MsyPHKp6q++7o3KEjtLcqtREhb+gBMLG9Ri6FOzD1tHmn+/5zOWbIef3+pUJ6/EDh2PNaZJRgR9M0qu/foN8cym8JTvnUSzCs5FmdzZ/bAv2vBQyV6zD7gpKV18mtACWO97eFz5fgvJ0huLM7c3RQtk5NURwfW8KTeggvLw2tU9M8ka09ilm34UEoLq/+wC3CM1/YsHq0U2oKXauDzX/KKmR8hODkndBljzUkvltenMXX3aXR+40jYp+4l6qSfLqKWa2CAmnV5kDabV3RZGx1nNneVykO3Cvtg1SH/WjI7/D2lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2P9Q1nV5jjjmmoNnxUtKd6S6JKo5vKR2Btq4oJPPKHk=;
 b=Yp1lop+4OCcrGjks7oC3UNPORg8kDZGf1oQHrA0YWfvIG3zEorHfVplXpwbc2l/lq39MZw9VDYsHzSObYj3/3hofTkPE+gxfKpcnJ98TP2NVhwH9Gq0NWM/mtKAiUeCa+aG20ee7hZ97CTsWETqQlRx+ZuNnyTMWxhXf3RCGEJg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SN7PR12MB7417.namprd12.prod.outlook.com (2603:10b6:806:2a4::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:00:25 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:00:25 +0000
Message-ID: <2f3ddb4c-4f9d-4f7a-92cf-ec6359bbb169@amd.com>
Date: Mon, 30 Nov 2026 18:00:19 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v7 1/5] virtio-gpu: Update Linux headers to add ROCm
 capability set
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: dmitry.osipenko@collabora.com, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com, mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org
References: <20261106082711.813336-1-honghuan@amd.com>
 <20261106082711.813336-2-honghuan@amd.com> <87fqwmtjtq.fsf@draig.linaro.org>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <87fqwmtjtq.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR06CA0242.apcprd06.prod.outlook.com
 (2603:1096:4:c8::11) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|SN7PR12MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: babcd096-308d-4214-018b-08df4ec8c13f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|18002099003|22082099003|14125299003|11063799006|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: /ltG0xqSTwkdQ3U2q/+BEmsLOV2q54OeTea1tKbFzE8U1/UZRuuV1p4M8XdoOxi0gnQMDXHLrmQq4hpSniP0szuOvTl24xu1hP9crqqhjkwiyDNkQ5DVicfTsHxw9KybzVb61m3G4eCCqL5gzpBkzlTvWoYtX0lg0uppmqqDJaMz17ickxfwsh5GYPD6JZZiHGXD3Ld76igzPRJvEZvEqs39zd32HgmPMS/G3uHC+7zdaXAf1KxZBHq9KxYB8/HgeBGgYJf2wp9oh9Jk116W9LcNN83Z+WPr2/QoSaE295IyLT7RvEtHuc/Rc0w2Wv7+tHCj23Mlg6kpadiLhk3Pmeyk8wpnEB8vwRazFeQz97Ib2T+4ViRXXSD18sdGM8pHYbjfDeYTy19yY+Uiyc2hhB/wIPIamRZTC9F/8BtRGpRPhiKS5oyNCj3zy5c7hpxs0BAVS5XqXBLR+shA2FbNB0Yn/xtVJXYjPBVyvRlSunS4WTD1ryQl60sFDirujH/GJ24abzrlqcR5mAQgAHDuQ+VNIXUWfB5wjmSYJrHjn2xGqj8ArKc8ehyKa1S/NumrkwU6kSEmb1qQenkdg54Ca+9fj7u6x4p9wUikj4dj+xIIM7lgoFIpJ1Qy6rCdwYco378cmZ+Iq1x3Y/ssoN9cOoN1CuOxuOUlxKL43D06Mp4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(18002099003)(22082099003)(14125299003)(11063799006)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d3lIWmJKdXJwTjd0ODcvUC9iTW9iQ1BtSnVHY2tWUXdZYlJqTzhWSzRjQzh6?=
 =?utf-8?B?SUp6MEZaRFdXSkRKMzBtUVk3aUg5K0lKTHROMTRJRWZkNE1CUDNvUThGTHVE?=
 =?utf-8?B?dHZlODNadTYzRVU1b3g3NkVPZitldFFDYmZJQWk4cTlIaHZkd0lPemJybHZD?=
 =?utf-8?B?WWQ4ZWhOZzlPU0ZYa0Rzdkg5d21NMzNTZGQ0M3RRWUJrVEV0L1FxUE5wSWg2?=
 =?utf-8?B?NzI0aUM4UGYwOGxuejU0L05EMUVpbGlLOW9VdkRKMUdydVg5RnhVYlA1dmtX?=
 =?utf-8?B?dlNYYnZndUtZS1J0bzgwRkMzNFFpNUNXNk1KbU1heThhRG4xTnUzeE1pSERD?=
 =?utf-8?B?Rk85K1pUSnRkSmh5cGJ3cFlTNHYycGVqR25YdUNXRys0U0Y5TmNoSHIyb1A0?=
 =?utf-8?B?b2VNcjN3ZUJzWVQyYUxaNWRjSk9GRzQrVDFSQTdaY0NkcU4zSzFPSkxFa3JY?=
 =?utf-8?B?T0hRRmRZTzV6bWE1MzgyQkZEQTU5TVZ4dTJSbVJvcm5peWlIbnRTNXh2ZU5w?=
 =?utf-8?B?M0VNMGMrM2pLSzdnV25YeFJQR3RseUxXdHVCOXNyZVp1YmRKL1RiekVaUGUy?=
 =?utf-8?B?RzZveGQ3dUEyR25jQmY5b3RQUEVZTVU0dGlWQzNwcE1odGlXcFJOdUlkWlBF?=
 =?utf-8?B?MlNPcW52MFlKaUs3K0lmbzBqbUJRMjdBMmttV0lBYnYwUjJ6dmtxSWpFekxB?=
 =?utf-8?B?YXZXaWIzUnlITGxWV05LOSt3Nmd2MUdYRU1qbTFBMmgxckNPVThkTmZwc09G?=
 =?utf-8?B?YmxvNjNPVmJ6d1R6dHRSUm9nV1FodUhOTXNVOWZpVlhLVHo0RGJlR24vVGxX?=
 =?utf-8?B?L2lHUStXWko5OHVKanNEeFNRTU9oUWNaQ1d5T0hqYzZUQWZNRDBGYWJ0Qkg3?=
 =?utf-8?B?eUdkZmRHc3A3TlBQQU1XTXRlcFN1dFAydDF5elJXT25XSlo5MzRrZFpnY3FP?=
 =?utf-8?B?aTBSL2lxUE1Nd2FIdEcwQ2pvRUljZFIyeXlLbGVXM2lpaXdPbmZTS0dsb3Vp?=
 =?utf-8?B?cjJtcFV5STJ2eHBrcloyc3dOK3YwVlJyaXUwQkZsNU9nY2JqTVlDMlFnL24r?=
 =?utf-8?B?VEdtbkttWHRVeVhGVGY0ZHBmWkFkRU56dGtoSnJlaTFXbVpZNHdTWXc5V25u?=
 =?utf-8?B?MjRpenhOUUtqYnlWcWlnWFpaLyt1OEl4d1ZrWGQrUFZ1RkU5L2FSeXZlUGJX?=
 =?utf-8?B?T3BwUmRoTmpyTmsreHlTOFMvaTRyc3ViQ1RBek1vQzQwQ1lhRU53RmhWRFJi?=
 =?utf-8?B?bjVDNWtPSEJZZ1U3bVBTYW1oRktkWHBjSVl3MC9sSHJlRFpaMU0vUzJlRENH?=
 =?utf-8?B?cThzMUxIV0dvNzY3TVl6MEttRTU3MUw1SElQMXVyaVJFY3hKODVqSUpkNjBh?=
 =?utf-8?B?M1QrdHJ2bS8zV2lsamh2VXlDeDNXOElzWHIyRVZ3OC9kTzU5QXhITFNVV2xM?=
 =?utf-8?B?b3dzVUkvZWZiMXBvUFIxVWU1ZkF1NVgzM1lybFlZTGpCZjUvTFZWYVRPTTlJ?=
 =?utf-8?B?WlBtK2VmTTRodTEyWDdBc3M0VDl6aVFXbmRMS2V4QzBrL2k3VThOYmNxM3gy?=
 =?utf-8?B?TkVqM1pBUStjSDNoeUJ6a25HVWlsRkZ5VGdyU0NHSHlHdktzQUx6L1AyNDVh?=
 =?utf-8?B?UlRnYVRkVk5IN3hKWDN1T0NlV0tWRmZXVWlCOGE5OEZGRGs3QkZOUFJ0d0ZN?=
 =?utf-8?B?ZHd6cFZBVU5rY0poS09kbUNYTTJ5bWRaaXFnQVRSSC9NQ25lamJJVkdwVzlr?=
 =?utf-8?B?RHFxSzlLdFE4Qi9GeU1jRHc0b09ZcTVuWkRaclZLMzJxdjJEbFpsak9PMEx3?=
 =?utf-8?B?RWlVZ25xTEZmdkdsNmZHWUhnbzZDRDVpdXQwTEYrNUZaVWY0M3UxWXlpQXRT?=
 =?utf-8?B?TnA0b3ZRZGdlbVBNNUdTWHE0eCtGV2xlQVdJUlpucDdHRVkweDlHdlYrWjVI?=
 =?utf-8?B?eVJBTnJLRGNQc2NQMTJSMk81WnFwZVNSaXNidmxSK3JXMTh2MlNwMFJoWDQ0?=
 =?utf-8?B?MUw1QTFhOTFoWDRZcDlxdkZZTnUrTjhGSVVrd1hpVjNQMWEySDA0Zk8wdHBm?=
 =?utf-8?B?L3BwSWprcEtTQzZkS2JJZUQ3Z25hMkJSZWhURzgrQzhZVGxoYXQ2OFFnUUxU?=
 =?utf-8?B?TFV3WjlwbVNpWkZBMElNMkhSc0piTzVxOUZmcE1vZVNkMWhPMUVSNUZ5bWlB?=
 =?utf-8?B?VDc1eU84Wk5WTmUzUnVtcExhc2FoVEhQcGJPM1FXYnFIb1VTM2NwanhDR1ls?=
 =?utf-8?B?Zm9VUkxUNTNaQzdWZXlnTVkwRFRHR0Z3L3FsWXROQ242ME5TOXF1VG1seWJQ?=
 =?utf-8?Q?y2eCA5/KFMEFr9FDUt?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: babcd096-308d-4214-018b-08df4ec8c13f
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:00:25.5519 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hFFr77buMkqSUltS53c0lNIx6K2mGepB26uTXDXoTI1hbbdGWScD8nxcFPiX0oUPctPGSCv6XXQxYMbHVeYrUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7417
Received-SPF: pass client-ip=2a01:111:f403:c101::7;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BL0PR03CU003.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 10:44 PM, Alex Bennée wrote:
> Honglei Huang <honghuan@amd.com> writes:
> 
>> Add VIRTIO_GPU_CAPSET_ROCM to the imported virtio_gpu.h so the device
>> can advertise the ROCm capability set to the guest.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   include/standard-headers/linux/virtio_gpu.h | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standard-headers/linux/virtio_gpu.h
>> index c67f50f56cd..976bd225875 100644
>> --- a/include/standard-headers/linux/virtio_gpu.h
>> +++ b/include/standard-headers/linux/virtio_gpu.h
>> @@ -321,6 +321,7 @@ struct virtio_gpu_cmd_submit {
>>   #define VIRTIO_GPU_CAPSET_VENUS 4
>>   #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
>>   #define VIRTIO_GPU_CAPSET_DRM 6
>> +#define VIRTIO_GPU_CAPSET_ROCM 10
> 
> Generally while patches are in flight you would include a reference to
> the kernel patches so we can track when they get merged into the kernel:
> 
>    linux-headers: Update to v7.3-rc1-amd-baz (!UPSTREAM)
> 
>    You can find the current proposed  kernel series at http://foo.bar/repo/branch.
> 
>    sob
> 
> And ideally use the update-headers script to import them to make sure
> they are properly sanitised.

Got it, will change the commit tittle, add kernel commit id, link, and 
use update-headers script to import them.

Regards,
Honglei

> 
>>   
>>   /* VIRTIO_GPU_CMD_GET_CAPSET_INFO */
>>   struct virtio_gpu_get_capset_info {
> 


