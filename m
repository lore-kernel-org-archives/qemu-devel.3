Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FE9606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QJDTY4uh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xa7mH-00048Z-0g; Sun, 06 Dec 2026 03:39:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa7mD-00048N-GA
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:39:21 -0500
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com
 ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa7mB-0003a2-HB
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:39:21 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BuL5CBZFbhPi94KNXAOME6pDdS5Nh8XrX0DgzB/7lxDfAGOjOfwNSPe9mf+PXKCLunqDE9SEYdiCFtVfTga5MK0mJ25xmnes+G5oX0GKp3BCdIbWuD7af79zOpBFmhoRKWk0E6bJVro746DjFFnQ1bgjeP9ofBpVQ1okyN3Hc6a8tZcOASdCHbu72/AzR6ee2aE9njsHkqMpecN2JTSXYlXk8RAmwnKDqhfazA9toKnD8NEQwgTXJlDk5JZO2D3FfNKQt3g69V1IuPR+FvhMXdFikdAmsPde6ll/RQEwxtfsxTX8rOb7NNA7B7/qL4pNhuuWxtJBZhaN8gasYGODoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TbOsQ3j9TqMlPvrlDTQv949kzEN2f3XT4SHhxvmIx9k=;
 b=LhwvndDPojCktVcLHUMb+Sa37i+AKNBBJ73EaombF1LjGFvZj8cq9ScYxJcEXADQeyLTRNut9ZJhJcRNMBkF1KEXIyAV9UkC858cv8Xsn3lWkEPgswvc1AvEf//+NpkJBiKltFQH0MmFEjR16FGdBl1+T7/1x65hCrqwaMOwlWoOrf2hwxaughZajAEkUQytdR2uxNrpDQWsNeCmGs4yTCMaazmYIBbEbA44+m2Dm2wiRRjkyFSv1Vo5GVloCa51rDsvfbWOOSPA9+OxbignUmavXIGLeJhrDz7CDCwY8Sg66JOwfPrTziKQBpaa3B5KuIJwK5IGL8bveDgAG8dt4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbOsQ3j9TqMlPvrlDTQv949kzEN2f3XT4SHhxvmIx9k=;
 b=QJDTY4uhtvShHR3dS9DLB0+9Iqd/S4MyBW94Gpv4Zw7NMZy1qtmLHY4lugGewnrdrhuVyiq81ArXK9J9WX7kKdKxGv0eJRgIkZrBT/aBR+GWtSfdXbk7HcaRTE3PPJBx66Cqsu2X087C+rhCM1ZZaxBY6YOsDicchiZl1jYTMZo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by CH3PR12MB7690.namprd12.prod.outlook.com (2603:10b6:610:14e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:38:41 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 08:38:41 +0000
Message-ID: <d1fd3e6e-8050-46d2-8b0c-c14e41136367@amd.com>
Date: Sun, 6 Dec 2026 16:38:33 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v8 4/5] linux-headers: Update to v7.4-rc2-userptr-v11
 for readonly blob (!UPSTREAM)
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: dmitry.osipenko@collabora.com, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com, mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-5-honghuan@amd.com> <87ik19xl7f.fsf@draig.linaro.org>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <87ik19xl7f.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0036.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::22) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|CH3PR12MB7690:EE_
X-MS-Office365-Filtering-Correlation-Id: 862d6d9e-1eae-427d-be23-08df53745483
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009221227099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZqsSyZm9YHhJYQ00PRGWkLQorRTULEkzj+BY+S+Vu2lzWmNn6N+BmGn5nTj2EGNzxITUjUFcQ12twYqsFNH6R/gDQ7SSFW8/Ov8T46kz0iLxwxR8JDTiwBTFevHhFtUYtAx8yCshcSLF68d78QipwARUCqg630J8gLUYyy8DrjnJ0GQD11gVfBsUXvbkjx8wvRrGC4uAPGSAZ9Kx9x461wc5z0xCMWCpDZzmV2SB/OFLCr3AZ20FsWgFCDaS8CH7jypC9bok3tQDvWUroYJsSy2MwXd3U49Milmdodn2lPOe0DU9vWXkxcJQDAwWBTT3HQi7w6o1ngY4cRayEBMN9iKQbTQZIiMjzLfiR5c20bvFTen3ZVBcu/tGmXRSmDRFSX2IVMBc+gLN778iy5cRBrBDi8Elh7rSN2tE0bUuafwcXHDRBU9GeB+mQUlkGKGExR7jiC8/1pA88m+71D8sMlxsFZktmxM280o7I8x76vxaIE6kkVym1Q4CpNkks/TtFlM7wmBYT576sWW6L7JpIV7mg/r9h9Bkk/GTqXim/Vc4YTn/EY2RYdHEVq3J/mFrC5bqVC9gu5hsSZyMT4FkbsSivj06g3KQfLj40eNZnUDXTnvgXQoN366v5AhX7yKL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2hoZWFIM2xleWZaMVBLMXpvYTlNeHNhU1Jjc2h2ZEh1QVZ0MGdmWlRpeWpU?=
 =?utf-8?B?NUlyamZXeDJBS3dzUWx3MXIvZGJ6NFFKSmpmSFV2ZFl3d0lpaFc4TGJUeDUx?=
 =?utf-8?B?ditoQUxaMTdwQjJwVVl4MTRXVmljQzRJbmxzeWtzZHRuWWFRRTk5TURQckFV?=
 =?utf-8?B?NC9EeEE1RGQrQU15dGhsTmdVcEwrYlRFdkRFaXRMV1AvR2x2dDg2WmkvaFli?=
 =?utf-8?B?VEc3VDJ2YW1kNHFLTVdOVjFVbnUxSWhPWWp0SHhnV3cvYUFtQVRlRnhIUmhv?=
 =?utf-8?B?L1dMbjZucHcxQ1RPUDBqOStvYjQzd255N0Zad2FWcGxkTUNqUVR3UmFPSE50?=
 =?utf-8?B?ZnR5bFJ2V1JCR1lQTzNGb1ZLVmNCY0U4VVAwSks3OHJYUWcxdXF0NmZRM3l4?=
 =?utf-8?B?Z29rbGVxQm9aREJoU29hS0RBMzdLMTUxUko2Y05YR2NxdmFjZHIxUWthekxI?=
 =?utf-8?B?RU1ZQVpWcmV0TW1SWjVEelV1VlMyd2hMTTVYeFNxM21razBYb1Bld2U0YllV?=
 =?utf-8?B?dVpvU3RYNENiSzlsUDJIMDBFZGpPY2RUMEM2YldqTW9TUlcwTFB3a2NEcUNX?=
 =?utf-8?B?ZVlLNkltZjFNd05ydUxYakoxY0NVOTFlaUZlWU9nbWZhUkZGZDAzdW5qdVJr?=
 =?utf-8?B?alhNc01JV3JrTHNNSXJnVTZkV1JtWlRSZitGanZrb1VJV2VyUWJpdWRTUkF4?=
 =?utf-8?B?RVBWR3NzSExaR1J4M00wcGxHMXpGYWZiaU94bTFzd2I5ZXF1YmpBbmtNT0Vm?=
 =?utf-8?B?b0hobXI3UUxLN0o2azlDV1ppanhKcGh5dmVQelJFc1pETjZHdmRwVWJBZ3RN?=
 =?utf-8?B?SDRrR0N0aDg5RGJ1MXVQNldWR2NGd1FqOXQ5cnRFY2NTcmxjNFlraDBIckxa?=
 =?utf-8?B?cW81Q0xSKzVkbmtVUm8xa1ZyTXRFTTRiUFkvT1pFRWJqMUJnSXhNWEdUcVIv?=
 =?utf-8?B?NjJQNFU1U2JCV3ZZNUVDNFBhSDZvWW0rc2U5aUlkcWs1R3cvdmxzK08xQ0Qy?=
 =?utf-8?B?d1BLNSs0NEZabVV2THZWeEs5cU1xa0wvTEl4VnJKczhVZjZ6NWxBUUNNZ1NB?=
 =?utf-8?B?RHl2K01tcXV6ZTluWkVaUnhza3pCTHUydlFnaGpqY0JQeVFjalZycFlnMW5y?=
 =?utf-8?B?WGhXNTY0MXVvaS85b3RlTHFZQ3pDM2xJYXhtdEUxZXpBWWJYSGdna3d3Tndx?=
 =?utf-8?B?U2F6bEZDcXdSM05VSU9RQ3E1MTV4MFE0b1ljZlVoN0paVUcrS1d6SThHalZD?=
 =?utf-8?B?TENBa0Z0ZkM4N3RpQUs1aHl4UTRDZGZ0YUZxb2syb3dWNnB6VVpzT1NTTXk2?=
 =?utf-8?B?bHRFR1BwaGpwLytsb0NvdllzSWpNN0YzK3diUU9rdnpwcWhrU0I1WWtmL0J2?=
 =?utf-8?B?ZWFRakYyTWtUcktnTmJkMURFN1YvSVhjYXZhN21tZXkrWjhrTk9ZdGpDb3BF?=
 =?utf-8?B?MkRzRG5WNGcyendZbnZVVlRnQ3NIWTFJQTRhN3ZCRGhudWtZMGhMeXJzM3Uy?=
 =?utf-8?B?MGhxVWFYamlvcU5tMmVRT2ZsYlczdlUyclovYncrTDJkWk1Qb0p0ZjJVTkFx?=
 =?utf-8?B?dUQvUnZGNUhZeEJKVE1tUlZ4d2xKWm1kSHZHNzFKU2tJbnFEVnpIVHlvNjZD?=
 =?utf-8?B?clNtWHBGRjlBeUhUeDV0WWdpSWdJRTA3blVQbHFYNjBaWEpWNXdnbGh0R3pL?=
 =?utf-8?B?WkRUODRUWjIxS3BraTA2Y0EwU1FIMkFMVk8xMGIyOE9lRzdXNDY0WHBwbTBU?=
 =?utf-8?B?OThtMkJubk1XMFExSlZXaGlSZTBCa0RBYTZiU1FORlNhRGkyYjJHaDZqUnZS?=
 =?utf-8?B?NFF2dEg3Kzk1WkJBVWs2SDNjbk0yS1hiK3BmRkJScnB2VEhLbURVbVFGcEtH?=
 =?utf-8?B?SHFCR3hCeXJFMXFuenNPZSt6eUx6NG95d1VsVkRscDdHT1kvWm9ZQUphMHov?=
 =?utf-8?B?Yk5QR0RhT3dvTjhkamJNUHo1U2I0bkxwSFNYNGpjTi9CZUd1UkMwWnk1WmtD?=
 =?utf-8?B?ei9TVnZ4aUtVVkp5T2JFYWRYQ2pCYkF4Zm1WaXN5SlJlS3JBQlhoaFRBVUsy?=
 =?utf-8?B?RWJSRkI5UUtUWEhrQ2FreEdtZkRwbExFSW13VWpIRjBGWnZlejlrWkJKMHFv?=
 =?utf-8?B?TURFWXdKSnJIRXpXMzJTVEswSmlXdU9xVk5XSjF1TmhLYjJJMHlGd01IRHFo?=
 =?utf-8?B?dGVwdTlEZXd4dUdnZEQrWGNwbXNESHprYWc2UjdmZjBjWEUwSWk1ZUkzR2Jm?=
 =?utf-8?B?a2JKWE5PMjJxckpNTERzaE1ZWnB0ZW1tVlJvWVUxd3U2MjdmR2RFbm9jVVVy?=
 =?utf-8?Q?+oAgdbEmpGwvmW9xW+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 862d6d9e-1eae-427d-be23-08df53745483
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:38:41.2183 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NbELO7AnYqb9YzSdpxcmRROPmuOvUZhtyiRk96b60Yqb8u9YVlvGmTyT/3fWxn0ZtvGHQPU7WGP9WgzqG4BMDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7690
Received-SPF: pass client-ip=2a01:111:f403:c100::f;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BL2PR02CU003.outbound.protection.outlook.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.14,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 8:51 PM, Alex Bennée wrote:
> Honglei Huang <honghuan@amd.com> writes:
> 
>> Add VIRTIO_GPU_F_BLOB_READONLY and VIRTIO_GPU_BLOB_FLAG_USE_READONLY
>> to the imported virtio-gpu header.
>>
>> The kernel series adding them is not merged yet:
>> https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/
> 
> This should be merged with 1/5 I think.

Got it will merge this with 1/5.

Regards,
Honglei

> 
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   include/standard-headers/linux/virtio_gpu.h | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standard-headers/linux/virtio_gpu.h
>> index 976bd225875..95819d4a24c 100644
>> --- a/include/standard-headers/linux/virtio_gpu.h
>> +++ b/include/standard-headers/linux/virtio_gpu.h
>> @@ -72,6 +72,10 @@
>>    * must be aligned to that value.
>>    */
>>   #define VIRTIO_GPU_F_BLOB_ALIGNMENT      5
>> +/*
>> + * VIRTIO_GPU_BLOB_FLAG_USE_READONLY
>> + */
>> +#define VIRTIO_GPU_F_BLOB_READONLY       6
>>   
>>   enum virtio_gpu_ctrl_type {
>>   	VIRTIO_GPU_UNDEFINED = 0,
>> @@ -415,6 +419,7 @@ struct virtio_gpu_resource_create_blob {
>>   #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
>>   #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
>>   #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
>> +#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
>>   	/* zero is invalid blob mem */
>>   	uint32_t blob_mem;
>>   	uint32_t blob_flags;
> 


