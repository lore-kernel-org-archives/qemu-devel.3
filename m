Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4799606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3n6Se6K/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaNts-0007nR-5L; Sun, 06 Dec 2026 20:52:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xaNtk-0007kA-FX
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 20:52:14 -0500
Received: from mail-northcentralusazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c105::1] helo=CH1PR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xaNth-0004Cl-1u
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 20:52:11 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mzNrXI9fAeXIYzSMkFlMy/FRLbouulalVvN5WBqD5hsGn3wvT5dKT6zw0F86WrJXoCNkReSJ7ju75LiKMt1oqtGI988DCQjeiajXLR6Qcws3MRIynnkvPanjAhiULL05f52OglwCscBuRFeKQX1x3F68cGXq8nGjpj+zll3OTU7SX0kOhV0WEmy9c74PcDrBIefp7i317gWwV9+djnIlhI+eAVj7PSNUDjYNqILZZvoWuqFOE9ARrYv6CI6BUQd90r8xaMyI+0x6RzhbjZKVril/LgzJIQnnGPvKggg+EQ3glPcTwQUL/JZGTlIxH1YkltEAy+2Um5bb2utytrusZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lg1MElXYO9ziCiAeg6rXMgaSPOHllZW66WCbV7Je5wc=;
 b=ABn2pczXx4TNzb4wGkuLsu5DmVU8c653Fw6SG9vZ2aP9LnCA8Kw3/n5zux+aWoF7y98xWyuIxpsmndSbzpPV4aSKYwr/1xvbEanhsSuXOxwGnRr9zYV6mGBEi1bS21RU5AAcmK7A9x+s6RR18lh8gQMUcR2erbtOMxw8ySNqDKe/es3uAl2OJQx37bGctt6kF1A6zPcfwqC53O5ZxbNHYC1FRl1xH16jaDS75HMz0iHOQo8H6xVtL9qdhZLI0YmIut5cAJRb3A8I7t6aVBxGG5tFJZa9cTAuT9HKSLB1uBvyFHRlvyQDEdkW6XdTaiw4hbEDwbfy8CJu7XJgYRuaOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lg1MElXYO9ziCiAeg6rXMgaSPOHllZW66WCbV7Je5wc=;
 b=3n6Se6K/HNAex5z3LZdL4oRVwUwP6YOHeSpIFyPiW8/n1hxaszSRZdKIuQAO14GVyKycduQdrB09aM+pfdtE4xbQJIFPWgZYw3coDKc/44i8CLBXTYEJOTGXSlW9mYf9hgV3UU33P5DVHO2EJCvahxviP86uZTUn8uhRjNS71Ho=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by BY5PR12MB4260.namprd12.prod.outlook.com (2603:10b6:a03:206::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:51:57 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:51:57 +0000
Message-ID: <8434de27-4058-4c2f-b84c-3e1ad7598444@amd.com>
Date: Mon, 7 Dec 2026 09:51:50 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v8 3/5] virtio-gpu: remove the artificial IOV mapping
 limit
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: dmitry.osipenko@collabora.com, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com, mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-4-honghuan@amd.com> <87o6b1xl8i.fsf@draig.linaro.org>
 <84c11e09-3926-4b93-9533-cb83439374d7@amd.com>
 <8733sar76a.fsf@draig.linaro.org>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <8733sar76a.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0052.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::14) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|BY5PR12MB4260:EE_
X-MS-Office365-Filtering-Correlation-Id: 933b57f8-c856-4b76-78ac-08df5404ad24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info: nXRgbrKIXt5CKu6cc+NctdRkV0GBPlLLGDMDpC2b3O00GKX+6027toWkRHLze3e/u8nLX5BWmOa7O1A6PzXrwv0mpS/hSO+YP1xC3iU6H5ZJtNkzJCAZANpn4wsjJDMNdltJmR33lUuwVBoB4usf6eLQh3bsiAQkpmMSANbgnaPC16NjVQNOy8dl0Rp96GKsFZeTDe7OZrDOk0mAb33VUe8vf50yk3L3hvD+C8YPI4YiQejy78trszVGyRuCmxJJ/8WGreJ5hDh9jcJXtmnSAB9G4TSFrHaBz6K0a6yEvmrzti29V9GgNPv0MidfOXzM8QUCMSas/2QdYiAsXSOKy1tpsComRYWpUnAdUj4m8ZzSGOUX7eospkR9ohNoIg+WbUlSFz69U+HLxBhHgbalvSth1r7kbqu/JsD3MUArRqvJ3ZWewdKznLlttkG8c++AlPfZBsam/S428UZxruynfMp6eLcKWhrhJAXZcKQ5Vy8nZr75GLGmC6O5gS6y8xgGFI1Ua0dib3lhZm8eok7KacClNUJiQUL0uKsYQ1e2zhu7vEkYWYYpqfgiS7lv37lnSgYWaUr9zy9X1P2IjcUem0+0hgTxOP+j4iHnArhSKlsTNfnF27HeoFaYpUizKXYy
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDNHYmVsTjJpTVdoWmoxdC9WTzZFeUxNRmZWMXZMQlVGRFVRMTR5OEZHdExh?=
 =?utf-8?B?SlA3YStWbXBIRW1QRUY2TUZMTm5GUmg5TkFYNDk1RFhyUmhUQmVFTUVYamV3?=
 =?utf-8?B?bmViTzhnOTdmTkVBUkgwN3lFRXdzQjNadW51dXAwK0E4N0R0NzRrMmUvOExD?=
 =?utf-8?B?NGp5emZNV0wwQzNyRm1SODl3ZWt5RGhiODBGdGQ1eE9XNEhqMks3NDRaV1hV?=
 =?utf-8?B?R0ZCTVYzR0xlWloyOXlpOWRKQjRaUTFkQW91VXM5SzgydEpsN016MXFBcEJp?=
 =?utf-8?B?Y2tLZjhpSjZBMDVRL1g4RGdTZDZaZjdqODBydE9GNjYvaGJ0ZlN6THo2SHM4?=
 =?utf-8?B?UTJKV0lGd1JNQ3B2KzVHakF5Zzd3ZXNOaGg1b3dyTWJXZFIvWnR0Nlg2Nkt6?=
 =?utf-8?B?amdwemwyMFFsWlRaUnNWNFd5bjBVNnU3MjUxNWtQajh4M0dtUzh1V2pXQzFt?=
 =?utf-8?B?OUx6S0pVQ2ZFd08zV29aKzNyNEs3KzlvU2hySEJNRmhoRGMxRFhUdzB4SlVy?=
 =?utf-8?B?R296ajVJM3luUTEySWtoSWpzR2hBWUdEdWJFM3ZXakk0c25oNFBzNUZMWXpy?=
 =?utf-8?B?ZHZmb1pzTXhuWXpQVDJRWDV0TDJMKzRpdmQyNk9pL3NqdnQwczdlNUJxM1JJ?=
 =?utf-8?B?SnFFZFVvbmdmUTJmUVZtdmMrdGRQSXNKdE04YWNLT0cxWXJ5ekVMNWQycG1O?=
 =?utf-8?B?Z2d4clZxU1FFWVo2b1lBbWxFcG5yRHVHOFFKQ1ZYdC9icENIMFAvcGhtdjJw?=
 =?utf-8?B?U1ZiN01NRFRGb2FEeDZ0QlVBK2dpdDYzZDFHd0N5YS9JUjlzWGhkT0dXc0Vk?=
 =?utf-8?B?UFhMYUJldFU4SFhjMHhMMjZtdFU0a2x3b0lUbUw5Und0czlGYmFRbmhvOEY3?=
 =?utf-8?B?RmRsMzBiMmNoVUFCR1hZaTdhcmthL3VoRlJWaWFGVmpqd250YzNYclNmYXRP?=
 =?utf-8?B?dXoyQnZXL0RyWS9uWUJrTGtyOGwyNFBXaE1UUzVkYjN0blNrNW5DMzBkUzEr?=
 =?utf-8?B?elBvRG9sMkFRY2pta3pFcmEvK3E3WTRkdStkQTBNd2tqSDJqQ2hrWVNrbEVP?=
 =?utf-8?B?WFNkR1FGNmg1ckZPZlRkYU1zc2NDblNJV3d2eUZ2eUdVUndxdG9CQWFMeTNt?=
 =?utf-8?B?dzlXcnF4cm5oMS9ETG1RVEJGNFd4ZWFySnBtdzZ3MEFIcUlkcmtVdXBUY1lX?=
 =?utf-8?B?VzZ4VkJzN3dnVjhrU2xVWllWY1N0QWRhcCswZWpkaWZ0MHBXWWFLR0pSOTht?=
 =?utf-8?B?bFlmYWNjMzlVUGNrSlhGUCtMaTdJNDNOdmtGMVBXdDRmY3BxVHpLdG4zYmhz?=
 =?utf-8?B?c2pWbmNzYzNtNCtpdHVDa25LZ3hIbVBOWmNPQTAyT2V2OGUya1BKTzFDR2ZF?=
 =?utf-8?B?c05tR2FVSHlacW5MVGxWaGwrdlRQb3hmTFdKRmtSejRvZFhvNktHRUtHU1pW?=
 =?utf-8?B?b0FqWlcxWEFqUlp6bVJ6UXVZTFFhT01PV3JrS20vRGRZRjlHVTZ1R0FvY3Qx?=
 =?utf-8?B?NmlzTVNvT295NldCaTk2MDlIdmxZRHErZjIrM2xzVTVISndmaUxoYmxucDMw?=
 =?utf-8?B?MWQ4a2J1TkxJNUVQUElDV3FRWEhick9XOVhNcytOOCsvZ1pYL2RranZIUHNa?=
 =?utf-8?B?cHpxcUJjcVhFWFFXd25hU25zUkMrNVg4dit4UkFNbXZnRjE2U3FLM1psc2sr?=
 =?utf-8?B?TzFGRURGTTJGWUVWaTU0dVY4VXMxMXk2ajVWd00vRFhFYTdyYWdDLzZKWXhL?=
 =?utf-8?B?eENodmVoUFNCVEhlci9Ya2ZocUI0Y2E0V3Y4TGtVQlJhVXVLRTEzVXZaclhV?=
 =?utf-8?B?R2huSWNwSG1va3k5OHNWTXNYSXhiRzFCSW12bkNISmVBaTc2MC9mMXZHQWhZ?=
 =?utf-8?B?eFI3MXExbEpaZGE2Vjl0MjVyRnYra1RKNmppOHRraHY4WE9vU3hGdUNvSzhH?=
 =?utf-8?B?eTBEQUlGVXZsRGhxNXg2V1ByaVJmTVM5YnhuUWxNejBjYkNFdGNJT3BKMmJO?=
 =?utf-8?B?Y0dSR3l2YUZhcWJlRUxvZXBjZXZRd3VORG1DK2pnMFM0QmoxbW43NHd1Umdo?=
 =?utf-8?B?d1VuTlFrcnV6N0UxV1ZvMmVLQy96aXlab2d5YVdKdFR3UnVFblR1aUlGeFQ0?=
 =?utf-8?B?TGtYMmRqY1JFaXBtQ0ovODZFNEpKUWVWNWtOZ3FjRVpNK0swc2ttMG9iZkM1?=
 =?utf-8?B?TUZId3M4SHdnb2Q1b2s4OTQrTVFPUExYZml4SHdNeTVpWElkcjlPeHBTN2c4?=
 =?utf-8?B?THZ0eU50ZElIS1NLc0xlcDJoZDZmOG9RYVRHdDBXUGZIQmlyOERrUk9Oc3FH?=
 =?utf-8?B?RGVjY2ZxZnJLU1R2cjR4NSsvUXVVWVBMSklZMEFGdnZVeFFIZE9sUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 933b57f8-c856-4b76-78ac-08df5404ad24
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:51:57.4001 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q55GZ8Pqzsb0i3mQxSmtCW59yKl4RlPouRPB4XKv8pM0m4gdDdrnoizk6ZgLu4Ew7FaDQvu1kP6Mvzq1zURe1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4260
Received-SPF: pass client-ip=2a01:111:f403:c105::1;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CH1PR05CU001.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/2026 7:15 PM, Alex Bennée wrote:
> "Huang, Honglei" <honghuan@amd.com> writes:
> 
>> On 12/4/2026 8:51 PM, Alex Bennée wrote:
>>> Honglei Huang <honghuan@amd.com> writes:
>>>
>>>> Userptr-backed blobs can require a very large number of
>>>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>>>> guest virtio-gpu frontend forwards that entry count and does not impose
>>>> the 16384-entry cap previously enforced by
>>>> virtio_gpu_create_mapping_iov().
>>>>
>>>> Replace that QEMU-only limit with a check that the entry array size
>>>> does not overflow size_t, which can happen on 32-bit hosts. Make the
>>>> entry loop counter unsigned like nr_entries so it cannot overflow
>>>> either. Keep the existing allocation, copy-size, and DMA mapping checks.
>>>>
>>>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>>>> ---
>>>>    hw/display/virtio-gpu.c | 12 +++++-------
>>>>    1 file changed, 5 insertions(+), 7 deletions(-)
>>>>
>>>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>>>> index d248e50abcb..79968dcf12f 100644
>>>> --- a/hw/display/virtio-gpu.c
>>>> +++ b/hw/display/virtio-gpu.c
>>>> @@ -988,16 +988,14 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>>    {
>>>>        struct virtio_gpu_mem_entry *ents;
>>>>        size_t esize, s;
>>>> -    int e, v;
>>>> +    uint32_t e;
>>>> +    int v;
>>>>    -    if (nr_entries > 16384) {
>>>> -        qemu_log_mask(LOG_GUEST_ERROR,
>>>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>>>> +    if (__builtin_mul_overflow(sizeof(*ents), nr_entries, &esize)) {
>>>> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: entry count is too large (%u)\n",
>>>>                          __func__, nr_entries);
>>> I guess we don't have a size_t equivalent of the
>>> [su]mul[32|64]_overflow
>>> in host_utils?
>>> I wonder if it's worth adding? The only other place that uses the
>>> __builtin directly is the pixman code but usually __builtin use is
>>> hidden in compiler.h to deal with potential differences amongst the
>>> compilers we support.
>>
>> Got it, can we use g_size_checked_mul instead?
> 
> I think so, its used by nvme, although I note:
> 
>    https://gitlab.gnome.org/GNOME/glib/-/work_items/2493
> 
> so I wonder if we need a separate fix to osdep or compiler.h to assert
> gsize and size_t are always equivalent. It seems like less of a problem
> now we don't support 32 bit hosts.

OK got it, so I will use g_size_checked_mul in next version.
I will help to fix the osdep or compiler.h to assert
gsize and size_t are always equivalent in other thread.

Regards,
Honglei

> 
>>
>>
>>>
>>>>            return -1;
>>>>        }
>>>> -
>>>> -    esize = sizeof(*ents) * nr_entries;
>>>>        ents = g_try_malloc(esize);
>>>>        if (!ents && esize) {
>>>>            return -1;
>>>> @@ -1030,7 +1028,7 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>>                                     MEMTXATTRS_UNSPECIFIED);
>>>>                if (!map) {
>>>>                    qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to map MMIO memory for"
>>>> -                              " element %d\n", __func__, e);
>>>> +                              " element %u\n", __func__, e);
>>> If e is uint32_t we should use "%"PRIu32"\n" instead for cleanliness
>>> even though we don't have to deal with 32 bit hosts anymore.
>>
>> Got it, will change to "%"PRIu32"\n" in next version.
>>
>> Regards,
>> Honglei
>>
>>>
>>>>                    goto err;
>>>>                }
>>>
> 


