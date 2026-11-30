Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8AC606A69A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OtS7/N1R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXy32-0002Fl-0c; Mon, 30 Nov 2026 04:51:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy2z-0002DJ-7W
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:51:45 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy2x-0002YA-3b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:51:44 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WWcZO655we/miama+bKH4gznycS0wiyvZUqy3KDjwuC8WYTSAJ4yEzvM17ANilKocCcWBl9YMUdMHHHvvUHb4wYLCJq8eA1B22+9cCY4q6PAKvYJMGTpkgnYAQuKvW8Fc9IXg5xfMmLkMdL6eS7FGH+n5a3fNOrr1wEAxPtuIOgtQf3i5beie1qac6M2T/XNvuwJrYtL2vf8PWIF63XzBPi/0HPRuMlPyQX4LtVxB5YPA/PPEwfOZe9i2MKuEobP/c0zdow1BaDzcuJUbgcnKp/z0WP9Sv9OLbxsWYegoIiv0LQH8DXdp0PAi4h+75d0HW0OjudUFJer3tCeSdTBww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jHpPHkDSMZ4YLBlIIFstDw3Vh1IHHtv/cXFU5/6edew=;
 b=x4mFbiYDsqoG+HS5NsPL3WLYAo1p9cKljo5qzvN790MHSJ1NIosf6UWJjZsVaPsmHynn2I8J9UqpgN74d7wrSjWmOR0HRhwqK1njOH0an+zGGO0U/zxFc4YoXdQfRRxw0UNk6T8qOcNWh8lrdb+h4CH5NZCEAk/RQflcvz3JQxkFQB4dNKzGhGitxQS4df3v5uVkTcdRp7WN9xKGGzvWt0C688gUstCaCSS8VqGj8cEAAaBC04fy08zY0p4SofPiT5o61pcSgo/EyKqi6baIurnap3Mrwg9WTG3mt0emaz5s/Qsl3V6UsSC6M2mvA9Bwf/Rzdk8M3TIHUEBVVvE0/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jHpPHkDSMZ4YLBlIIFstDw3Vh1IHHtv/cXFU5/6edew=;
 b=OtS7/N1Re9AOUwUn5ii/yY9NYyuv0j/t3PJTWtcxvuTb5P6ByVGubAlLFHZzDxXjCK+w0CbQR/ARHPH/5ErWtQF3ZOXEBRFZImP/SdY76KzLK+rPf/iStw8VkmtuoQczVe79u9ZTfWO3Vno1dh/UhDOpIgrsRGQgNJ0UIc8oyvU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SN7PR12MB7417.namprd12.prod.outlook.com (2603:10b6:806:2a4::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:51:37 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:51:37 +0000
Message-ID: <fd7e6d98-668e-451c-acff-cb7fee84e37e@amd.com>
Date: Mon, 30 Nov 2026 17:51:31 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v7 2/5] virtio-gpu: Add ROCm capability support
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, alex.bennee@linaro.org, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com
References: <20261106082711.813336-1-honghuan@amd.com>
 <20261106082711.813336-3-honghuan@amd.com>
 <ae203d4a-691f-4cdf-bbe0-da1b2a28f823@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <ae203d4a-691f-4cdf-bbe0-da1b2a28f823@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0010.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::12) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|SN7PR12MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: 15d752d6-fdc4-494e-1b35-08df4ec78691
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|6133799003|18002099003|22082099003|3023799007|11063799006|10067099003|5023799004|56012099006|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: HOCC7ndAkryPrtEkmRD+n0qrFdGoSqHsbMTr6Av6Brt5g3paAqSPouMIoTTLTFH5IPl2LP4snueZcG4kqenB5caqDw2eA8s2ZvK8Q3Wvm2zFyyhFjB73zBz0a1C/OIkXmVfL4+j5l0Kff80Fi7ivdCYbl8A9FMpoA081ZSENw+xTE/cECUMyzc7hdL2o1hmqzIJYYh0vWFnhZuj5gu7f4L3EUl8yNRSVywr+GAuZ3Wt66q8b8MgB8EEwV+XKy0eibI0ZePdMt9TpNOi4Kz/CQfyJ89IEhQ7kn4OnPjWRqw/RHNu+v9Ql4sNBrVcEs8sP6jHD8t417Y6AlApmCsD8SbkM2YvzSo54uMLI6Ye+11Ac9b8C6Hm348txig+uHdU09+TnxwoBQiJFS3Ee1blsxyccllFhvNo5t9jf/ZZINUKskGFpGNWs1PwumPrNEq20IDU4/5lU8qmLrvqNr4QDc9mL55kDHfqxWwVSC9ETYgrbzW0I4fWO9KwEA9691Lt9VQdshHmFkQb1yCp1G1XsdbgGpn2R/SgEPPZfdG0pipG2xgXxTfR88oTuuCjsF8Ozck8L5JrdtKDEKmepJPSTbGzcLH1AfdWEvxLjV1NhiMGDeOaiqKuhDpfSq4bW8e3x+lPdZGE4II8xRy/HRetIpSx+GvJry3HYkt2lewFjlsQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(11063799006)(10067099003)(5023799004)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VnRoNm1ZY2k2eVRqdGRhQ1Y1MThJRWMyS0hZWUdxUFZsNDR3QTFWZ2hwZ0lo?=
 =?utf-8?B?WEF2TXJlVE5aR3N0NytiOXlsWDNqa3BrWlppemVmTGIyU21zRTdDM1c2ZkpR?=
 =?utf-8?B?bXlYd2wxMm52UjRmckFJMjRJekJRcDlPRGEzWXV2L2tkcVM1R240c2xiS3B5?=
 =?utf-8?B?ZzZUeXJCN0NiKy80SDNNNkhQSmx1MUd2eFl6Tm5Wc2xscmdSc281d0NyYUNM?=
 =?utf-8?B?bS9haHF0bVBOUHRzdGtINStzNHUxQWo1cGFSazBXS2xkNytHaWZsL2p0SnA3?=
 =?utf-8?B?V3RHQ3pFWWZRa05uRElnQVV4Y2ErWEdlYmlmL0Y2QlN6VG01Z3U0Ui9DNC9w?=
 =?utf-8?B?dmFsUFRSSHh3WE92TXhGajdFNnJjcEFIV2FvQ0FzN3FBc0hNVFhReXFHSEZZ?=
 =?utf-8?B?TVZURG5GN2JPTjYrZUJHQkdzbWFNSURPbFppSzhWT3BIQi9pamNhdGptUjFr?=
 =?utf-8?B?N0tycXFrcVFRZU13RFdpVHNqTFU1OHA3a1ByV2M4ZEhnSHFHcDN6YlNYNS9L?=
 =?utf-8?B?QlhSZXVUTDE0K0c0V0RUMHdvVDgrdm5hQ1BCSVdnY1pVQTQzSnJaWmM5ZUZC?=
 =?utf-8?B?c3lzUnl5T09lRG5oSk5SRWRESkgrVW1SYWovUnJxQWRsdE5iSFVXYmplMDN6?=
 =?utf-8?B?ZDdXZWN3bVdHTWlMcmdLKzVxellJQjFJUHZLbmNHOTN1UGdleHJCR2FseFUr?=
 =?utf-8?B?aUxHdWxJM2dsU1JZSWRPVG5zRDRUNUxQeFRMc2RDWFBKbGFMU2RDMERCRUNV?=
 =?utf-8?B?bkNXRnBDMDdDd2sxN2ZHUkxLOUVSN3o3WkM2S1hWa1M5N1FqVE9jL1NXTFZB?=
 =?utf-8?B?UFVXbytXYlRRT2ZyMnR0eWVTOXpUaXpnVEFLOWxBV3p4VE9pMlJDSzA5MU4x?=
 =?utf-8?B?SUNoUXRKbUlmS3ZUN0VuNjZUVWFaNkZqdE5GVWYyMEM2ZU1uN3JqUERhb0li?=
 =?utf-8?B?MnNXZ2MzdmFmYVV6ZVhseitibThRRE1JL250UkEwWS85SWtYL1F2SExnVVEy?=
 =?utf-8?B?M3dDWEdSQ3k1MktWTkI1THhFYllKM0Yzbm1TbWtJWnoyNVJkOWErWkNHbFlW?=
 =?utf-8?B?VHJhbmJweG1YcHIrMVN0MGFyVnRhZEM0TWpad0pTNVZLb05qQkFFUkJYNGZx?=
 =?utf-8?B?RFBVVythTHQ1eVR2RGR4elh0UDJ6Y1QrdWhPbHhVU2UrdTh3VlVNWkxWRjhj?=
 =?utf-8?B?OUprMFhaU3YxUExMczIwd2VPdE9maTRVcHFMS2lHNWNwRzd3ZnQ2eFp1WDB5?=
 =?utf-8?B?cXRpcEdrRHQvaTRtNURLUmFwaWNNTFhBOXJIcS9BRDMvUGlGdXAvMnVsSnJi?=
 =?utf-8?B?MmtiQ2trekxmeHkzTWpVUzQwZnh5RkVLSW5PQnpnTzlaRWVkTFNCbFVuTWhZ?=
 =?utf-8?B?WG9PSHRDZ0Zpanozenh1a2R3NEMvYjZHV2I1RTRKRzlEbFM1b0twYzNDWitL?=
 =?utf-8?B?czkxM1JqdmoyWGFsNHVtWGV0V1QyYUtDWkoyTVBudlJRM0U2MVB6alRZY2E4?=
 =?utf-8?B?RXpVYUtqRzdpaGtycCttdzlTYjJmdjVza0UwYTY1TmIvMGlBN05zRHBKdm5q?=
 =?utf-8?B?OWtMVDRrajltKzRuaEdEdHZ0MjhzbTdKS3B1VFpST3B4eGRXUnBJeHJFN0Yz?=
 =?utf-8?B?NzhoUXN6YnpKVE1WaDdRVkRPSU8vWkUzc29MOEc5OWVIbVQyZTN6dE5EV2dI?=
 =?utf-8?B?dTdGRWl1NU5lQi9yUWJMT240cjRsSDJEMDZvdHpYY3F4cEFSaWc2OWFqTklq?=
 =?utf-8?B?SlN2RzhKRWpRR1BURDhhVFJXcHVkV1p0OWJUVzN1bkZQZnRWWVQ5NXAvc3la?=
 =?utf-8?B?bkUwZ0JhVFZMQk9nY3pVQVhKS2Zpb0NrdDNqNVlrSkluMzRnMitNWlNHTk9s?=
 =?utf-8?B?MEF2Y2QwcjdqV2dkcVZVMCtvTkZTSTkwZk05dm1SODE3SHN2RFE2eWFmeWhl?=
 =?utf-8?B?dWR1Z3daZG9hdytRbDNnSEd1MWkwenhIeFEvbDhldzRsQkk3eXd2V0JnVmpQ?=
 =?utf-8?B?OStScGVWZS95NmxvcEZDQ2w0M2VscXBTV3Z3TUFFN25TUWFZV1QrOHFSWGJy?=
 =?utf-8?B?NFFlMVFuaFBhMEdkOXU1cFM0ZElES1hDdmFNOVVBNGhiaHZwZWRUSWpia000?=
 =?utf-8?B?U043NHZKdlBodXFFTldHSXZGU3RuSksyekw3NG5ySmFIL0xRTmduTWhvbitQ?=
 =?utf-8?B?TXFiWXNyb1N6SmtSVUhLMW4rMzh2Zkhja0E0VDFkS09CanVyQ1dUVzJEc3B0?=
 =?utf-8?B?VXZua29yYlFBTUltK3FCZFBqTXRvVDhBd1ZJa05WcnVMTWdQdU0weGRORFhW?=
 =?utf-8?Q?leyG8nM5MzRHPIlZ0R?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15d752d6-fdc4-494e-1b35-08df4ec78691
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:51:37.6013 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ucc/O48KUuFGDPm0oKI8TynWxBKQ2Ed99fHtPmp2AzSMqQh3lngUNJ+6EX7g7/xl72GNKCedkXBgJy30GD8+Cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7417
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=Honglei1.Huang@amd.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 10:18 PM, Dmitry Osipenko wrote:
> On 11/6/26 11:27, Honglei Huang wrote:
>> Add support for ROCm (Radeon Open Compute) capability in virtio-gpu.
>> This enables GPU compute workloads using AMD's ROCm platform through the
>> virtio-gpu interface.
>>
>> Changes include:
>> - Add "rocm" property to virtio-gpu-gl device
>> - Define VIRTIO_GPU_FLAG_ROCM_ENABLED flag
>> - Enable VIRGL_RENDERER_USE_ROCM flag when ROCm is enabled
>> - Add virtio_gpu_rocm_enabled() helper macro
>>
>> This allows guests to detect and utilize ROCm capabilities through the
>> virtio-gpu device when the feature is enabled.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   hw/display/virtio-gpu-gl.c     |  2 ++
>>   hw/display/virtio-gpu-virgl.c  | 17 +++++++++++++++++
>>   include/hw/virtio/virtio-gpu.h |  3 +++
>>   3 files changed, 22 insertions(+)
>>
>> diff --git a/hw/display/virtio-gpu-gl.c b/hw/display/virtio-gpu-gl.c
>> index 2b7a41c4664..d1f11a5bb92 100644
>> --- a/hw/display/virtio-gpu-gl.c
>> +++ b/hw/display/virtio-gpu-gl.c
>> @@ -170,6 +170,8 @@ static const Property virtio_gpu_gl_properties[] = {
>>                       VIRTIO_GPU_FLAG_VENUS_ENABLED, false),
>>       DEFINE_PROP_BIT("drm_native_context", VirtIOGPU, 
>> parent_obj.conf.flags,
>>                       VIRTIO_GPU_FLAG_DRM_ENABLED, false),
>> +    DEFINE_PROP_BIT("rocm", VirtIOGPU, parent_obj.conf.flags,
>> +                    VIRTIO_GPU_FLAG_ROCM_ENABLED, false),
>>   };
>>   static void virtio_gpu_gl_device_unrealize(DeviceState *qdev)
>> diff --git a/hw/display/virtio-gpu-virgl.c b/hw/display/virtio-gpu- 
>> virgl.c
>> index f71f287d948..f3512337d05 100644
>> --- a/hw/display/virtio-gpu-virgl.c
>> +++ b/hw/display/virtio-gpu-virgl.c
>> @@ -1514,6 +1514,14 @@ static int virtio_gpu_virgl_init(VirtIOGPU *g)
>>               return -EINVAL;
>>           }
>>       }
>> +    if (virtio_gpu_rocm_enabled(g->parent_obj.conf)) {
>> +#ifdef VIRGL_RENDERER_USE_ROCM
>> +        flags |= VIRGL_RENDERER_USE_ROCM;
>> +#else
>> +        error_report("rocm requires a ROCm-enabled virglrenderer");
>> +        return -EINVAL;
>> +#endif
>> +    }
>>   #endif
>>       ret = virgl_renderer_init(g, flags, &virtio_gpu_3d_cbs);
>> @@ -1615,5 +1623,14 @@ GArray *virtio_gpu_virgl_get_capsets(VirtIOGPU *g)
>>           }
>>       }
>> +    if (virtio_gpu_rocm_enabled(g->parent_obj.conf)) {
>> +        virgl_renderer_get_cap_set(VIRTIO_GPU_CAPSET_ROCM,
>> +                                   &capset_max_ver,
>> +                                   &capset_max_size);
>> +        if (capset_max_size) {
>> +            virtio_gpu_virgl_add_capset(capset_ids, 
>> VIRTIO_GPU_CAPSET_ROCM);
>> +        }
>> +    }
>> +
>>       return capset_ids;
>>   }
>> diff --git a/include/hw/virtio/virtio-gpu.h b/include/hw/virtio/ 
>> virtio-gpu.h
>> index 631dfc63a4d..3c5119ce0e4 100644
>> --- a/include/hw/virtio/virtio-gpu.h
>> +++ b/include/hw/virtio/virtio-gpu.h
>> @@ -112,6 +112,7 @@ enum virtio_gpu_base_conf_flags {
>>       VIRTIO_GPU_FLAG_VENUS_ENABLED,
>>       VIRTIO_GPU_FLAG_RESOURCE_UUID_ENABLED,
>>       VIRTIO_GPU_FLAG_DRM_ENABLED,
>> +    VIRTIO_GPU_FLAG_ROCM_ENABLED,
>>   };
>>   #define virtio_gpu_virgl_enabled(_cfg) \
>> @@ -136,6 +137,8 @@ enum virtio_gpu_base_conf_flags {
>>       (_cfg.flags & (1 << VIRTIO_GPU_FLAG_VENUS_ENABLED))
>>   #define virtio_gpu_drm_enabled(_cfg) \
>>       (_cfg.flags & (1 << VIRTIO_GPU_FLAG_DRM_ENABLED))
>> +#define virtio_gpu_rocm_enabled(_cfg) \
>> +    (_cfg.flags & (1 << VIRTIO_GPU_FLAG_ROCM_ENABLED))
>>   struct virtio_gpu_base_conf {
>>       uint32_t max_outputs;
> 
> Reviewed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>

Really thanks for the review, will send the next version soon.

Regards,
Honglei


> 


