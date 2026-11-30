Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF27606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tio8VIe5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXy6Q-0004Ck-Ey; Mon, 30 Nov 2026 04:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy6M-0004CH-JH
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:55:14 -0500
Received: from mail-westusazon11012038.outbound.protection.outlook.com
 ([52.101.43.38] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy6K-0001Am-AI
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:55:14 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qS4TwOEAPCNqGCp2MRNNvPHaQ4s/6nSvi7dCZbRJt7TskIw0N7xNkDjoulf/Pd/o5FCNXv2cA3Fl3klBhfPKgxzXzgySV8na9In7RC4TbrjPPdyvAZPwn0/yiqSEADqJCLnvIQyH8eu5zaVggiYcPnCyNXuN0DtQyjLDPGwygGHwS34S6eh1iBQuZdrygEvGnCWs8sRXwglw6sYKsg0YcNQ077QDvrcMsjAdwdZ2xrBIrTyqK1anLSr2jPpIi1cUhft9EITXrZQgcWmWIH4n2T+YVDcW5RBM/MTcHACO3VSt4QyBhCJBI7ac/ymLiJKMUsltttkAry6PuR5huf7UFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=axWH6mfC26rS8PH4Aeje3ibGtAJB3wikzz/3gpqWO4E=;
 b=T7yZIJEs4Wb6RPrSyCqQGyM4HZc2Wf9p2QkNI9bFzVFuzwDKiuH/JPQPnNfl3EoLxQF344TpfmJW5RHzl8E87TqEuotW2tPJniBB9rKQeQ/HACu9a7yTMMEmTtiCUQFDpEnZvqakjOQVnnDYM5Eb2tqMbZsP2tX/VNAwt0F2WEUWWHRqE1H1ah50oq/Y8pfEkMwJV5Jdks1HbDhfw9xbZjuaWDoz3JLAy4GBgz+t0mxELb5QJ4CxYxfTGJszgWA8or9cZ9E01ltVafr3ogpU0wWCqu69SpCqUK+TLf//JHWrwAX49h2PphpQrq/7Plz7PjDdXqE17q07mc17yaYktw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=axWH6mfC26rS8PH4Aeje3ibGtAJB3wikzz/3gpqWO4E=;
 b=tio8VIe5G7XtnGcAFvHQFNuZXzlf4yvI2ECNCXtBk8fROR0mIggZqEkuuOwINeQF0GQhQOPO3g58Ad5PsCZsd6Ducf+LiTsf2xhvBmBipKUn12t+rtSoASX2f4AkrJMdc92SsxObc6QfjC7IUgoXGXzwVJZNs2YvWxdfCnNAkSM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN0PR12MB6175.namprd12.prod.outlook.com (2603:10b6:208:3c4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:50:04 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:50:04 +0000
Message-ID: <4785211b-88ee-40c2-8c61-a90666612d0f@amd.com>
Date: Mon, 30 Nov 2026 17:49:57 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v7 5/5] virtio-gpu: advertise readonly blobs for ROCm
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, alex.bennee@linaro.org, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com
References: <20261106082711.813336-1-honghuan@amd.com>
 <20261106082711.813336-6-honghuan@amd.com>
 <8aec6ee1-bde8-48a9-9332-89164b622133@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <8aec6ee1-bde8-48a9-9332-89164b622133@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0044.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::8) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN0PR12MB6175:EE_
X-MS-Office365-Filtering-Correlation-Id: a844a5e6-4332-4946-bf41-08df4ec74ef9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 6BrG/sG+BrT/NkK3l1rFjq/OwLHUdgUAUoqk307UXqUq+zyTkHzoPu+P25JltrEXejBCm4SD4gaN94qoqs5uGhEPacmUV8uPz1V3DeTa4o1p/9c2XnghHU/cOUcbgSaiTum9Q/nomTSd4JOt53umUqpDXrhB2+6GTHN4TVQW89KJDDHHakn2sgQ1Z7Wi5EqSJ3sThZcx2SNNJvouBaTIxXwvGLXXi0a+oL4vX3dQEwnaeqd8eEByY4wQPcGW4J6JbX1BunLAIP3dQhvTmp5taiPP+z7vsJY4mw6asjklJbmZvYZZvhilYQaBoSZE3emA+8l8B9l3RtJb+IiipPIErDFUHqBrs+MofXsgW1HbggmHq1O6q1kUvpaXve+EEs96mdfoaTLKxLIz3bpBxT+13/yPciPVxF2vebkRYJBwKnufq3WBEAV3XERSXDe/wQK9ULgvTZ29hnYbVsm4vcUSs8ecYhAJEuiCEC6k+mARNq/k3kixh+garMbZl4vz8oDp0Piyvl1OXIPrL8Y6o2Hckp4Rl4UAMDntSSjhD85oxdqaGLeXu6ZRwVJytkd+i9YsvTSHRmToB5uIO5UKvfnpk4jrYJsd4YAY4RsaCNPrlx1pWIWcH/ccY0/S1Rehvpyd2RhAkjntYEDezuYzuBfOxLD+ZrRZbrHhtqxcoAOVSsE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TnJmYjFIU3dPR1Z4VTZCQTFXNU9VWGVPc2tYZ3pRODdKa0p6NVozRDBqOGpH?=
 =?utf-8?B?d3REeVNsbG4vSGpidG5iQXdBM1g2M05XalRiNFhST2lYSnRiUkR2TE5WMXp0?=
 =?utf-8?B?S0VFRkxWcTNrYTRDSG1yd0xOYWVGOG9Ia1ZYbjEzaWhoKzI1QlYyY251SWQ4?=
 =?utf-8?B?b3N1T1ZWM3NwbUJMYzVqR09CR2RLSE9KWnlVUzc1azVvTnNFb3NWSk5vdXZX?=
 =?utf-8?B?R1pTRzdMSTliL1dFR3RrdjVBdURKaE5JbjJFa21xT0Nqb0huQ2V4WVArZGlK?=
 =?utf-8?B?SDFIS0Zzc2U5TXhsWGxybUlyZTRhVG0xU091d3k0T0RUSU9uSzRYRFJmdGdW?=
 =?utf-8?B?NGp4cm5BVC94NjVWa0ovTGJMbXM0ZkhPaUVSUTA0d1ZaYk85M04vVEJUcjI2?=
 =?utf-8?B?R3F1Vk1nUGd0RkV5eHJpU2xkU1BJcjVWdlk4R3ZDUGJNRFhKRnROUk91d29Y?=
 =?utf-8?B?b0Jld2NTUTc4TlVWcUtTQjdwbkwwbkhydUVXdFlLclFsck84OWFvc2YybHI2?=
 =?utf-8?B?SWNPM1FiTnkxQ3JHNXNJbXdNaU9BTS8rTUdXOTNHdCtKeHh6RFc3SmhMWEFL?=
 =?utf-8?B?aHdRM3gxL1VTV0tVWVFGYW9vc2RMRnE0TG50NGl5RkZSVXFHZVA2RHNrUkp1?=
 =?utf-8?B?WDN0N0EyOGRORjJiMWRsRStDcWFwTlhkc1VVbCt6MmpKMGFuR1oydHZoT3lR?=
 =?utf-8?B?UkEwdDdCbzlLYXF2ak1pY2UxbTRVMzNRKzVublhsd1ZtZk5FbSt2TTM4NXkw?=
 =?utf-8?B?N0FqZGNTTmcrOW9JQWRzbStZekNlN2hKYitnR1VtNkpraWkxNERwQUlVTGNC?=
 =?utf-8?B?MERjSkpxaXZNQStPVlZtTjM4bzRNNVcvOUl4ZDRzN2MyemVZaWhUV0N1QlNa?=
 =?utf-8?B?VkR1QUFiYWdEMnNtSkJ3VDNLZ2ZLd1VKanYwUUJUUDIvZHgwS3R6TS9EUWtW?=
 =?utf-8?B?RGtjMjM1bFVjZFNTMWhNRnphdlBTY3RyN01pL1FNcFdVcTN4Z1gzZDhFN0lQ?=
 =?utf-8?B?TG5qLytWM1FzQUdzOE9iWGRMUkxGYjNsRVV5dFNQT1NCNjZuK2JKZEtxdExm?=
 =?utf-8?B?Z3E4MDNaUjVCTGFOazZKclZydXFXWEtIZnFrelRwam9FT3BiTHhxaU95SmRW?=
 =?utf-8?B?VGpCWGRtN1hxbUo3bGhpK2tJNnZKUU1YWlgrUXVmamIyNGZaMlc4a3d4V0ts?=
 =?utf-8?B?V1BFVkh5VExabkFZdHMraEFKK2lDUUV1TnRucXY0YTYwampZbzhpS2c5cnJU?=
 =?utf-8?B?L2JOU1JNdUlrU01xYWlEcmd1a01OTXN1K2c1dGJoZDhqa1RkYmNjMFdWUVFI?=
 =?utf-8?B?L0YxZzU1V3RLOHdzVnlmbjljMEdnM3FTVGdSNUV3L0w1NHFSaXBibk02TXdv?=
 =?utf-8?B?M3FqLytZMC9BK3hVV05CWmVROC8vMVZ2SHQ0NnBVYXdWLytSTlVMb1hSdTd6?=
 =?utf-8?B?bC9HMVhtZGtYVmNoUGU4V2hydjd6TUVDR093czdSNU90STJ5czBzaWhhS2x1?=
 =?utf-8?B?SWVOc3hOS3d0THNkR1k5blU2YVVGNklzT3AzRnU3VDNLUm1kK05hVTFmN0oy?=
 =?utf-8?B?Um9kR0cwU0Y0ZTZDc0FSTmlGVm1RN2ZqaDVIdU9laHJwYUxpdXBSbjMxVGlO?=
 =?utf-8?B?NFVDa1ZUeFRWcU5hdmlkUEhXeUllVlFTaEs0OTgvd0lDT1F2VmdEUVhDT2lk?=
 =?utf-8?B?dDI0eXhZWHhsT1pOcTJYNGZUb0o4MjRNVlJGbVdWS0VtVE5LQ1Y2QWdRT3NK?=
 =?utf-8?B?ekk3WW5TM0JKakgybWJaYkUwa01Ic3FQOWllb1JZYjd0SVJrRmNLak1lVE9N?=
 =?utf-8?B?NjZQdkF2dzE2LzlsSk9yZU1yaERmMmtmOFM1eVExQVdWWERFbDRQT1Y4aHdW?=
 =?utf-8?B?OWFOMkxBV0FHenBlZ0hkZkp6ZXE0RjVnMmhQb3Ftd1B6S2w0eFQ4VXhoaTdl?=
 =?utf-8?B?S0NVOGdWRjZBVFRPa0JUUzQ5ejVoQWk2R1RwUE94Z09PVWQrS3FTa1Jsc1U1?=
 =?utf-8?B?ekNlTVZBNWsxMUtzN3ZMSUNUbDVVRVIvUnYwTmRhRFFXYkttbis3Z1IrRzk0?=
 =?utf-8?B?b3Znc0gyZlFkaEVUTlUrcWVCbFBPRzR2S09CeE11Y092ZWIxMW1KZ1p2dEd6?=
 =?utf-8?B?Sk41dmp1ZjR4akVIcGFPaW1kTUF3RjREbXZGblltOUplNC9RdlFMN2c3UzZD?=
 =?utf-8?B?ZmM4U2M2N0x0M1oyTDNzakY0WWF5aGJKZThUUlFXMWtLdnYwR05CczY5ZXNo?=
 =?utf-8?B?RWE0U1hpYVh4cE40NDNMbml3ald2RUtKc2JvMjRHVDZRcXBVdXRON2E4U1Zj?=
 =?utf-8?Q?k+L3KK1Aqa/azLtozx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a844a5e6-4332-4946-bf41-08df4ec74ef9
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:50:04.3573 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yxQF1Ne9/8bHces81HAhQcg/1LnzI+QJZVHJjkjHD7iCLD8pRYghzDzZWc495pA2r4dwH81R/dG8b83uIMjo7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6175
Received-SPF: permerror client-ip=52.101.43.38;
 envelope-from=Honglei1.Huang@amd.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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



On 11/27/2026 10:07 PM, Dmitry Osipenko wrote:
> On 11/6/26 11:27, Honglei Huang wrote:
>> Mark readonly blobs available when the ROCm capset is present, and
>> advertise the feature only for ROCm devices with blob support enabled.
>> Treat readonly registration support as part of the paired ROCm backend.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   hw/display/virtio-gpu-base.c   | 4 ++++
>>   hw/display/virtio-gpu-virgl.c  | 3 +++
>>   include/hw/virtio/virtio-gpu.h | 3 +++
>>   3 files changed, 10 insertions(+)
>>
>> diff --git a/hw/display/virtio-gpu-base.c b/hw/display/virtio-gpu-base.c
>> index 270fbaae102..b6333e67c0f 100644
>> --- a/hw/display/virtio-gpu-base.c
>> +++ b/hw/display/virtio-gpu-base.c
>> @@ -269,6 +269,10 @@ virtio_gpu_base_get_features(VirtIODevice *vdev, 
>> uint64_t features,
>>       }
>>       if (virtio_gpu_blob_enabled(g->conf)) {
>>           features |= (1 << VIRTIO_GPU_F_RESOURCE_BLOB);
>> +        if (virtio_gpu_rocm_enabled(g->conf) &&
>> +            virtio_gpu_blob_readonly_enabled(g->conf)) {
>> +            features |= (1 << VIRTIO_GPU_F_BLOB_READONLY);
>> +        }
>>       }
>>       if (virtio_gpu_context_init_enabled(g->conf)) {
>>           features |= (1 << VIRTIO_GPU_F_CONTEXT_INIT);
>> diff --git a/hw/display/virtio-gpu-virgl.c b/hw/display/virtio-gpu- 
>> virgl.c
>> index f3512337d05..87ee7ac57c4 100644
>> --- a/hw/display/virtio-gpu-virgl.c
>> +++ b/hw/display/virtio-gpu-virgl.c
>> @@ -1593,6 +1593,7 @@ GArray *virtio_gpu_virgl_get_capsets(VirtIOGPU *g)
>>       uint32_t capset_max_ver, capset_max_size;
>>       GArray *capset_ids;
>> +    g->parent_obj.conf.flags &= ~(1 << 
>> VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED);
>>       capset_ids = g_array_new(false, false, sizeof(uint32_t));
>>       /* VIRGL is always supported. */
>> @@ -1629,6 +1630,8 @@ GArray *virtio_gpu_virgl_get_capsets(VirtIOGPU *g)
>>                                      &capset_max_size);
>>           if (capset_max_size) {
>>               virtio_gpu_virgl_add_capset(capset_ids, 
>> VIRTIO_GPU_CAPSET_ROCM);
>> +            g->parent_obj.conf.flags |=
>> +                1 << VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED;
>>           }
>>       }
>> diff --git a/include/hw/virtio/virtio-gpu.h b/include/hw/virtio/ 
>> virtio-gpu.h
>> index 3c5119ce0e4..dacf70b41a6 100644
>> --- a/include/hw/virtio/virtio-gpu.h
>> +++ b/include/hw/virtio/virtio-gpu.h
>> @@ -113,6 +113,7 @@ enum virtio_gpu_base_conf_flags {
>>       VIRTIO_GPU_FLAG_RESOURCE_UUID_ENABLED,
>>       VIRTIO_GPU_FLAG_DRM_ENABLED,
>>       VIRTIO_GPU_FLAG_ROCM_ENABLED,
>> +    VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED,
>>   };
>>   #define virtio_gpu_virgl_enabled(_cfg) \
>> @@ -139,6 +140,8 @@ enum virtio_gpu_base_conf_flags {
>>       (_cfg.flags & (1 << VIRTIO_GPU_FLAG_DRM_ENABLED))
>>   #define virtio_gpu_rocm_enabled(_cfg) \
>>       (_cfg.flags & (1 << VIRTIO_GPU_FLAG_ROCM_ENABLED))
>> +#define virtio_gpu_blob_readonly_enabled(_cfg) \
>> +    (_cfg.flags & (1 << VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED))
>>   struct virtio_gpu_base_conf {
>>       uint32_t max_outputs;
> 
> The RO flag is generic, it shouldn't be made specific to ROCm and should 
> always present. Should be up to a context type how to handle this flag, 
> AFAICT. Any reason it shouldn't be generic?

Got it will change it to generic, change it to always present.

Regards,
Honglei



> 


