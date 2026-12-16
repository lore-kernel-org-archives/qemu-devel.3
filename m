Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5107D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DI/YYspz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdhZj-00084S-SH; Wed, 16 Dec 2026 00:29:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xdhZi-00084I-Gl
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:29:14 -0500
Received: from mail-westus3azon11010051.outbound.protection.outlook.com
 ([52.101.201.51] helo=PH7PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xdhZf-0005VS-TV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:29:14 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ou+018ww1+Nxol4tAUcg302wq5C1bQw69mT20zs8G3IkfsaA89uzkZP/I97XzMbzMQ8oJlppJ0nhBVzrkbAz92Zp1O3JnnoRdzoF822/2YHI45iSjjq3/IQAu5KArBT7eWMxr/OmqhR+Sm7LVhh4ex3Y4cKGjhONEtqFp93U5la6VEMBQm8uANARt9WhXiODIk8NDJwh0RDgy3vB4TJcqw3mbz6A9q6JQ0Sp9yqov/fDuOVQvdnMuf4MHpDrQxhNBHHxaG2IyLg4OGVujNqa2iBRzECE70a8XPJQA5SyLWQTO7G1yAIfQk7ObEnwZ4Tbl0n1runNa8TQslE4jKkUhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mSavpr9yag1nKLdT90wHX131upGE84vgWf0BHavP/M=;
 b=jw5eiy10k7UIUH+O4r2eWJXC1ysYX3NOPhDD/7Rlek43+SKdo+fB/QKuC1CKslQjWCzd/XWn8NYKb9Xa/j2mhZBS6hhnpojf+BxSH8KF701P4xi0pEbeeqiI1ip7PzqXQFcIFJew1KobVCf+q4OoUTxPNO1JhuIez0JH6OqkD81fqXwMK4X2/FGXWm0xzwB4wU/D6WP0ahinW1NhSTxKZoPcMbWpvkRJLj9Bqr8mXYeWxfCCUV5N2BXOAsHFSxFSx9IKZvvEBh+dx8XblHemJY7AVIU+OnoTKW555m/oWSML32T658tZOlpZciz4M6WzNfYc5aHk5WNC+pE3STH9ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mSavpr9yag1nKLdT90wHX131upGE84vgWf0BHavP/M=;
 b=DI/YYspzIjnru07i9k0qtEsDBVgEBWTCVML3d+qen3FJvBcKOYYkg3DwityjYGZNXmrUUWrrS/zrlaqy/z+WVsnv8BkwxKj9zCfhWL0f4+WVvZ8VQScNB3Duf5w7yOMP7CM8Z0RC2cA96JnmvGfxBAbJ8gd0/wckH3a4FF7VhJE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SJ1PR12MB6028.namprd12.prod.outlook.com (2603:10b6:a03:489::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 05:24:06 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%7]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 05:24:05 +0000
Message-ID: <1313c8b7-d033-48d8-9a95-2d47c2e17a01@amd.com>
Date: Wed, 16 Dec 2026 13:23:58 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v9 0/5] virtio-gpu: Add userptr support and ROCm
 capability
To: alex.bennee@linaro.org, dmitry.osipenko@collabora.com,
 odaki@rsg.ci.i.u-tokyo.ac.jp
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, Ray.Huang@amd.com
References: <20261209021901.2040375-1-honghuan@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20261209021901.2040375-1-honghuan@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0022.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::18) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|SJ1PR12MB6028:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ff98b9f-637c-4f27-c7fd-08df5b34cd53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261022113327099003|261009223027099003|261026140227099003|261022075727099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: iztHtDK8QirxNLwb/+o3aUjyKRUaxk8FvfOZK20qbmCIx6RjizlK0SYI98s6M7nuXI6AUqC38HXJAad8F/B/xIZ+N3tbUpCd8tQs9glW6Ysw8ZCPTjDXXQAoBQ7WDoKLhseqNrpXw45q0zVKH24tQtyelhXGz4zKtSmnJchvOUh0d4XKqzQDKmFRhWNr6bFZISI3Ka+z79Xs7yXTmvKWuqQPnCUls43gEkzl/rqnimL2tW6DSdkRGS9n/FZ9vJ5Gnk0R5Qjpq0lN1lCIHKibx/qFfJAaX1JQSNzrv8J/XwmefK5DD0emjrW+hO/b5qU+Hhk0Y1212Alo35HK62zbLWYMCJFfk4QdgzRm3njR/dSvPUpM20XKFgFXXpbcjHgeTkAua09fzxwEncYacHmStXVrcbg+TLVLHwlRVLsFmnyy0FEQahA4FISu7Nv0m7U5mmiay7XgrdV2SStqZOnC9aDc+afNrRE6Q1n5IIINy/dYu9rzVkkblfj0zs+xS0pP7gWua5+JuXR4T5oZ8EDdnd7TR8SQ0jNdNZqgm9fMT6GFYN6M1/JdCDdgSYEBXfnRV3ox6xH13IWbjoN4Ab6j2yjDUn3EiMrJWrV1NXb1J/qg55LUDxRk3ZYyt78e89hb
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022113327099003)(261009223027099003)(261026140227099003)(261022075727099003)(261028144727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXhzeTE1bEZ4anV6aDltTFF6RVBLS243QmFFQ3VoNDR0VUlaUlhORm94WnE5?=
 =?utf-8?B?L2JaY3VwZ0IwYUFOUEFUa3Z1RG56ZUVJYXo5RVhtVzlnMHYxWHhHSzJBQk1M?=
 =?utf-8?B?V1ZqZTJUUS9zcEJNZmhYMk9wNjVVNGZJUkJ1Y29CV0MycWVzWUUySnZuejl5?=
 =?utf-8?B?SStKOW5xck5VTytqMjdIRGdDenQwRlJoU1JSNkM5WTljKzJ5UGpuTmoxMndM?=
 =?utf-8?B?WDM3eXAxb3FJUkhVUDlNNGVoa3R5dzZrQTgycnBpYWx3cWR2bFFiQlMxdG1w?=
 =?utf-8?B?Yk03SUtORVJDeFljL2FnRmwxTVZWTWZuS2tGQmFNOC8vK2grU3NydXZ5UEZp?=
 =?utf-8?B?VFlMTm5JMmo1WDF1WHNlbC9aU3FaZnZVNGt1MUJRcHBpMHd4djZQS0M5N2pp?=
 =?utf-8?B?VlF5dFA1R0hiOHZFS3FBQkZ5L09XbWNZSGtmb3podU9vOFBJaDNQMS9NdjB0?=
 =?utf-8?B?eitQbThzRHd1K2R0MTRJV0FCU3pUR1lZSEsyc29TcVM2OWJlVlpTZkszVkJB?=
 =?utf-8?B?cldZeGNYNlZGREl6U1lHU1pTNEVrUTF3SGhXUWRKRnNLTzNneXdVa3VZanpP?=
 =?utf-8?B?VnVMWjVxOHpqTVF4VTErc0hoREt2Z3Z2OVhEdGx5cWRBamhHTTlvSEcxNzgy?=
 =?utf-8?B?MUNDUlluWGtEMFFGa0V6RUUxTWpFR2pRamt4bFNJZzhteFFsWHpFSkc2VUo3?=
 =?utf-8?B?eWppYXNoL2tiemo5UUowZ1FTK3R0Vk5ZUHZjcGpsTEswc3I5QU5ZbzU4N2lK?=
 =?utf-8?B?Y05udUUvbU9vRi93amV6Wmx2OHlNa3AvRkNiRnBpV05JbUtELzZJdm5BUFh6?=
 =?utf-8?B?YWhTckNRQUVUd2xKWnpaemdwMU02TFhFdWwxS1gxUXJFdVRSVHlKT3RUb2Jv?=
 =?utf-8?B?TElqNDFMdVFlM1ZobG11TmJKTGsxWXR1aFZTcGl0VHBCa09FM3N3b0UyRDRY?=
 =?utf-8?B?TnFNRXBHTXpSdnBSRVd5ejNlVGdzRVJ0ejdJcitsemxnR2pSN09aRzdXUDcy?=
 =?utf-8?B?RGkyeFdPRy9TVUE0ek5rVDUrMWVoeWdTT0JxRlpRaTdNZW1TQzRlUGppZURT?=
 =?utf-8?B?VVhQWDRyU2pmeHlwN0xTVmNnQ2x1SU5XcVVTL2MyN284eHpuVFNMbGxlWDYr?=
 =?utf-8?B?b2J1RnZlZ2NCOUZzR1RtZlhPcElDcnRMQk1ocXpQWG5iWXdOa3paOEdacnp0?=
 =?utf-8?B?SHZ5QzNWVlhxdmswbEdmZlJ4SnNURUZ1R0xMbnIwamVlbDE5TjdJYkw0cW5y?=
 =?utf-8?B?ME9EUjNXYVhwMGR1QWtxWmdYU0hRUzhtckNWWWJLUU5qRzNYY3lWTWJTRU8r?=
 =?utf-8?B?N0I3OUp3cXZYUG5xdHVDa2hyd2Ftc1Uxdk93eEd3MC9sL1dTS1FTTWVlMC9C?=
 =?utf-8?B?OUZWaHIxbFg3Vk5ubEFucG1TbFFPNHRKTlZPSklYL1pha1BhTnc1Mmx4RzNu?=
 =?utf-8?B?bGJUS0FyemZTWFU3eGJaZWYwMkxQMFdjWENvS1FXZCs2dUl3enVyNmt5dDdS?=
 =?utf-8?B?eDArWjNXN1F1dEY3cXVkSi9QZnFtZkxPaGlMcldTMWplYVdIVnIxSEN2dVpl?=
 =?utf-8?B?L3h2VDFGV0x6VHMxWSt1RTJrV2pUbU42YUV5ZGw2ZkFWcGk2clpqKysvNENZ?=
 =?utf-8?B?YjV2eFQ1OUhmYW9lVFZTWkVnaUdiUTJEU0RnWmZZYUJ4QVlNd0ovdSswYTM4?=
 =?utf-8?B?Ti9hNHMzRmxNcUR1UjdpcDUwVW5lTUdRQ3NMOFN2SUdhMjQ2TWpBSjlENU5k?=
 =?utf-8?B?SmE4WSttWVlMNFNpZHNISVlHVjVUVlU4eFcvUXNYcU9wWG9RVWsrTWxEZUtq?=
 =?utf-8?B?eW5PbVNhd21HbnVHbWxtcDdiVFU2Y243SGZMSTRIV2wzNTBQeHRJWjdZeUwx?=
 =?utf-8?B?engrd3MvYVhFd3kyMFdzYmpmdldGcmt1RXhjOHRZRlJwTHQzK0VjbCtPQldT?=
 =?utf-8?B?UXNjL3RyUjFBY1pMQkw4c1d2cDdPbExaVHZyM2VYRzZpTUk2THc0WWVoTGFV?=
 =?utf-8?B?UDVpY3RXaXNpeUNrM1FoeXVyQi8xaFZPSFYwdTlsZDJ4aEhDRER0OHlIQUNU?=
 =?utf-8?B?ZUhaRFNVWFcwWGZ3NUFLcHpKYUR2RlFHT3dRWGR2eVpBWW1LbHlsa015QS83?=
 =?utf-8?B?SFBqRjhYYS9BUzBQWW9xTDJxY0RaMGJ1UTg5WmtlT3FhREp3VUVzYUc3S3lD?=
 =?utf-8?B?RUVrRUJqWmxsSUlMUE5NR1NiaktCcC92V3NlWkVZWEtMTnF1blFDT1ljTWRv?=
 =?utf-8?B?Z1Z2c3JXbW93TzJHeFpsSXd3SGxaek9PaUNtOFZJODlpb21sWS83c05sdXlV?=
 =?utf-8?Q?9NgPGK/tWfoUq6oyV5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ff98b9f-637c-4f27-c7fd-08df5b34cd53
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:24:05.7756 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n7YhqXog29cjzoPSyygfFZkkCVn7leuj6GpV3Tb8DJTrFhHJu2gS5/NH0P37BExVOJG597EwHwL+JhHiwgP7tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6028
Received-SPF: pass client-ip=52.101.201.51;
 envelope-from=Honglei1.Huang@amd.com;
 helo=PH7PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi all,

A soft remind, please let me know if you have any comments, I can
fix it then return to you after Christmas.

Regards,
Honglei

On 12/9/2026 10:18 AM, Honglei Huang wrote:
> This patch series introduces enhancements to virtio-gpu to improve
> memory management and GPU virtualization capabilities for ROCm (Radeon Open Compute)
> workloads.
> 
> Usage example:
>    -device virtio-gpu-gl,hostmem=32G,blob=on,rocm=on
> 
> The series includes:
> 
> 1. Add ROCm capset ID 10, VIRTIO_GPU_F_BLOB_READONLY and
>    VIRTIO_GPU_BLOB_FLAG_USE_READONLY to the imported Linux headers.
> 2. Enable ROCm native contexts through the "rocm=on" device property.
> 3. Replace the qemu side 16384 entry limit with an overflow check.
> 4. Advertise readonly blob support on virtio-gpu-gl when virglrenderer
>    supports it.
> 5. Document ROCm native context in virtio-gpu.rst.
> 
> See overall detail in virglrenderer pr [1].
> kernel header change patch: [2].
> Virtio spec change request: [3].
> 
> Changes in v9:
> - Patch 1: merge the two linux-headers updates of v8 (Alex).
> - Patch 3: use g_size_checked_mul() and PRIu32 (Alex).
> - Patch 4: each context type handles the readonly flag in virglrenderer;
>    offer VIRTIO_GPU_F_BLOB_READONLY only on virtio-gpu-gl with a
>    virglrenderer that supports the flag(Akihiko).
> - Patch 5: document ROCm native context in virtio-gpu.rst (Alex).
> 
> Changes in v8:
> - Rebase onto current master.
> - Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
> - Patch 2: add Dmitry's Reviewed-by.
> - Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
> - Patch 5: advertise readonly blobs generically (Dmitry).
> 
> Changes in v7:
> - Replace the obsolete USE_USERPTR=0x8 / USERPTR_RDONLY=0x10 header
>    definitions with negotiated BLOB_READONLY feature bit 6 and
>    USE_READONLY=0x8.
> - Use ROCm capset ID 10 rather than 8.
> - Add readonly advertisement for the paired ROCm blob backend.
> 
> Changes in v6:
> - Changed to RFC status
> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
> - Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1
> 
> Changes in v5:
> - Split userptr header updates into dedicated patch (patch 1/4)
> - Extracted nr_entries limit removal into standalone commit (patch 2/4)
> - Split ROCm header updates into dedicated patch (patch 3/4)
> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
> - Keep ROCm capability support with "rocm=on" device property (patch 4/4)
> - Change corresponding commit messages, change corresponding cover letter content
> - Remove RFC label
> 
> Changes in v4:
> - Change this series to RFC
> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>    alignment with the ROCm ecosystem terminology
> - Changed device property from "hsakmt=on" to "rocm=on"
> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>    VIRTIO_GPU_FLAG_ROCM_ENABLED
> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>    VIRGL_RENDERER_USE_ROCM
> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>    VIRTIO_GPU_CAPSET_HSAKMT (8)
> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>    another thread
> 
> Changes in v3:
> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>    alignment with the ROCm ecosystem terminology
> - Changed device property from "hsakmt=on" to "rocm=on"
> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>    VIRTIO_GPU_FLAG_ROCM_ENABLED
> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>    VIRGL_RENDERER_USE_ROCM
> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>    VIRTIO_GPU_CAPSET_HSAKMT (8)
> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>    another thread
> 
> Changes in v2:
> - Fixed error handling bug in virtio-gpu-virgl.c where the return
>    value check was inverted (changed from "if (!ret)" to "if (ret != 0)")
> - Added VIRGL_RENDER_USE_HSAKMT flag initialization in virtio_gpu_virgl_init()
>    when HSAKMT support is enabled
> - Simplified blob resource creation logic by removing complex conditional
>    branching for userptr vs regular blob handling
> - Updated commit messages to reflect bug fixes and improvements
> - Added references to related patches in Linux kernel, virglrenderer, and
>    ROCm Runtime components for complete feature implementation tracking
> 
> [1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708
> [2]: https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/
> [3]: https://lore.kernel.org/virtio-comment/20261209020535.1963721-1-honghuan@amd.com/
> 
> Honglei Huang (5):
>    linux-headers: Update to v7.4-rc2-userptr-v11 (!UPSTREAM)
>    virtio-gpu: Add ROCm capability support
>    virtio-gpu: remove the artificial IOV mapping limit
>    virtio-gpu: advertise readonly blobs
>    docs/system: document ROCm native context for virtio-gpu
> 
>   docs/system/devices/virtio/virtio-gpu.rst   | 18 ++++++++++++++++
>   hw/display/virtio-gpu-base.c                |  3 +++
>   hw/display/virtio-gpu-gl.c                  |  6 ++++++
>   hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
>   hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
>   hw/display/virtio-gpu.c                     | 18 ++++++++++------
>   include/hw/virtio/virtio-gpu.h              |  6 ++++++
>   include/standard-headers/linux/virtio_gpu.h |  6 ++++++
>   8 files changed, 82 insertions(+), 6 deletions(-)
> 
> 
> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab


