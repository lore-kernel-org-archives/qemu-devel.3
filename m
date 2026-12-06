Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8809B606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U9ilMmFa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xa7qH-0004hg-9M; Sun, 06 Dec 2026 03:43:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa7qB-0004hH-UB
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:43:30 -0500
Received: from mail-eastusazon11011030.outbound.protection.outlook.com
 ([52.101.52.30] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xa7q9-0007Zm-4v
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 03:43:26 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5lXUDkN4XRS7yQPzQyhu/fqT+ZaYBfW8OuMGDWFmnQNMmkv3soe4n+uT6L7sQMRQRvor141rzxSfSJ+nfVN+H98X1r6WNQH89Sm/F+XPas60/oQUx9F8D+sEHA63TrnMslIJ1S1HKpAZ+FmMLwd7/5NFGFzLAdgLEpEuTPjTNdpYzFn9NpjzUc0Yn3txkEC2TO8NBFFC0BCGokx7WQtqVl7sEz9JKulWTA7JOeN8IgbhFIC3jqou13L9EMmDkaN60nMJ7lsIZNFkwS4XTywxAzTO68p4F4nrNtcWLIw03a7h1IIBtftHLknF6FacLFu32QKJskLuF90Wr4GHLl8ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KdzoWKTGR4m0qJV4q3CzmTXI9bDKs28B+CQUAdAErPc=;
 b=RpZXKaUEW0xauWXD19vRGK956zKZKt3vzHgo8PqQlveYhbeku8DcTXzJ44KTx9h5wVM5xE77iClqHkZQMmuHFP65EjlhcLsQnB5YUpyImmCFsYKY4XfpDMjFjPFWfsqNl6H0ODJE7oXXvlv3AywJWswspy3Jrz9WHnEBJf7r3pfmGJZeoHnrU4RRrw1qsD+MLYxDbpRAyEvFDDbJLATnw1G46hNSKo9LTC4dtLpBptB0RtJla8R8wFSrZm2qBWaH0qu+39x/sBpktNwPQBHHWNc96LA5L9JjFgPVOeMo4zpveqLI4tkIeJkhnjzfa8YABEOP+ixQBSYG0QhxswrRkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KdzoWKTGR4m0qJV4q3CzmTXI9bDKs28B+CQUAdAErPc=;
 b=U9ilMmFariPimn0BN+btURAL7gEypTVSdUzPKmA+RQmv391aW2J+bWZ6KiHujILXxZiSXSkvozjmOeNmHvrCTU5l3S9HF3ivAgLILKmMJWHMtl3oQL9/jWzAVNvcimR681aWyoi/FVEqdK3vpXa9bukmZYTnrWh7mA81AhnzFTk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by CH3PR12MB7690.namprd12.prod.outlook.com (2603:10b6:610:14e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:38:16 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 08:38:09 +0000
Message-ID: <84c11e09-3926-4b93-9533-cb83439374d7@amd.com>
Date: Sun, 6 Dec 2026 16:38:00 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v8 3/5] virtio-gpu: remove the artificial IOV mapping
 limit
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: dmitry.osipenko@collabora.com, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com, mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-4-honghuan@amd.com> <87o6b1xl8i.fsf@draig.linaro.org>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <87o6b1xl8i.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0036.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::22) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|CH3PR12MB7690:EE_
X-MS-Office365-Filtering-Correlation-Id: b663cab1-29cf-445f-d805-08df5374416c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: oqummzTJo/7HxdIIC/VPrwb/qAb4bFjtXrcFW+2S+u/PzavK11Z80t4FtjZKS4S6GlDirIdUuMn0pVQ5bAaPorX9hAAwqevJ8lLFf175Ilj0nZIxUmlyov8hDGVUxpSmCjvkvR/9ezAiZ7BbVJG9GgYyoqGUG+YvwfLRgx8BLyUhN4i2TQuxCOwfKvfPTwGZId9F1f+KaDJwQJYUAoXfttXgxSNPEfI4op8Do6IxIUgKCWNamK9greR5Gy7lBtHy8S1o8r7vE+LyV6n75gjka02A7FhwlYqMaunbJq0OFXXgiZbJIxyMIfoKj7HZ2bZx7IsB3c1OLKuP3XUWqLVR6YQKRv3Te4jlDN8YLYRVnBxokG8/FdtorMTWwTW2G1s/rZCwNz91hWjRv9GEh7zBVUzoMo3SodcIlQ2J9l5Fr7HM3btCe5olNoEWTxRHx4V3qQiXOlC3/+LpmCGJ9YXAld1QQ3GoNHV/DeOslY734ver22I7OYX7/qrv3VaqheJusWJy2AF46cgfeqK9y5OzT0XG6Cq/NW/9W783hXOy1WijmycoAr6f3oO+kpnSuKFwfEeKkZGbiXLHoFYAK2mxqtKl2KVV0rWXiIguz9PFFNMVqyWjuotjDBqRd2O7B7QOLCVATdxXRHrfsj2N/NPHQTEMZb0xLr5vBMZjA5bkOR0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dTRySzRFOFNOVFloajc3ck4vWXdiZUNzQjkvcWtQUmRxTkdUay9BalI1VjBH?=
 =?utf-8?B?UlpiaHNBY2tuS1NOUTNUdERqaVk5NGt4cHNsaEo1MWZ4ZXFHeWlHTC8zNndp?=
 =?utf-8?B?NlZpVnlCNHR1eG84RzYxRm03ZS9jMzNQUG9WWGZwWkxRS0lpUFRrbDR6R0RD?=
 =?utf-8?B?VlVGeXc5Wk1zY1lYNWsyNnVJV294UTFzMUdoZFhKZjBvSW5OdkpOYjlQYTRS?=
 =?utf-8?B?Y0tVd0VZSmRtczFISkpxTWFtZHhzL1F5SGxNZXBBUUJsNS93MHgzdTErejhl?=
 =?utf-8?B?VmNoblJFS2JONVUyS1RlaHpFRHA2NjloeVN3dTR5N1Q5Qm9tcVEwd1Q4WlpZ?=
 =?utf-8?B?dE92ODUrdkNKSUxtdXNzTTAxUWozTlBubnVJdnM1RHVHdUFzSHVxbWJiZVZa?=
 =?utf-8?B?SGtzdVEzU0lId3JWVXhlTzJQNEZiQUlndXI1TW1qVERZdHN2SEVEVnlwbjNr?=
 =?utf-8?B?dFNNK3c0eWpHMDY2dDE0STJEbkUwS0s3VlU5Lzl4TUYvVzZIZVV0UXk3SnZS?=
 =?utf-8?B?eGJJSzlOQ0JSQUJZRUhxTllmUTBPbVRMem9wMXJwM1h1NUJHcXVTN1ZKaVk0?=
 =?utf-8?B?UCt1cE5Ec3I1akVzTkRGRGU3Qi9YS0UrK0k1dGZXU3drczlnVnlWVUtRbnNm?=
 =?utf-8?B?c3p5TTJXOVl2UVVoQ00vUTZHQ3VoS0ZRTVFRd3JaVW11bzNDbDhiVVRjd1NQ?=
 =?utf-8?B?M2NLa3dZWXVPeTV5NWd6SmVzREoyMndEZHo1SUtaakF3ZlN1VDI1ekVuTWFx?=
 =?utf-8?B?WkNxV1ovMitGWW9SRG1qWFhRclhaNTFueEQ4RE9NdmdBaG5GVXQxTm5oVXVi?=
 =?utf-8?B?SXYyNG1PUTNWUmRBYXlOZlY5eHBzdzhZcmp4YUVxT3NIUjIxbHllblBhb1Vm?=
 =?utf-8?B?aG14UWlOaGVZVkkwdEFuc1N4bkhqb0x6cUs2cm9vUE9pcFZPeDJtQnQvUk44?=
 =?utf-8?B?eTVFSXdZd1lUTUQrajRsMDY5V0MwOXVnTk1HbXR6SzNRQ2tBYVR3Mldqay8r?=
 =?utf-8?B?MHIwOXpNUFNhQ1JpNXcrTWlCclAwNndqdnBkQ0x1QmZrK2dWTzhMTlhkTGtX?=
 =?utf-8?B?aDJVMHZ5eWN5b2pOZlFLSTFKSmtnSXFXUzkyTEVNSVZISlU0d0FlTEV5NVoz?=
 =?utf-8?B?eHFEcHcybEc0REM1WVdLUzRlMWl2YVRUK3BFeEE3b2lrdXFqbUlkNnNQWDJZ?=
 =?utf-8?B?MTZ6c3RuazdYdUdTaERsRzZENUNxWE1xQ2NlT2JnN0tGcU1kdGhxRmwyN1Fo?=
 =?utf-8?B?eXZ1ek9VVmo5Q0ZxNStic01IZDl0T1J6Z0R0UWJaVnJTcDRaVjFRWU1wODJw?=
 =?utf-8?B?RUZFRGFkeEwzaDBMSmt5TW5qRFZZbGNvVWV0TUZzVVd1dmlWZWV2TWx4dVlS?=
 =?utf-8?B?ZlphTVp5MVNMdXlZMlFxd0M3dUJZUDBiUWlXTEpKekVoUXU4S0JRNnZjakF6?=
 =?utf-8?B?eXJaV0huRiswMUdRMldNUkNJakthOHpXVXZvaXRFeGJCQzl6NUNQRG9FNjR0?=
 =?utf-8?B?emhZWEhVWGpjSUZienlmNy9zTmQybjJQV09VUlppbFZzZkRYNTNZcUZvSmZk?=
 =?utf-8?B?amxhbGdxcC9tL1B1ZzBzaC9tRUlaZkV5Nk93Yzd1cTA0NnNlUHhDd2pya1FO?=
 =?utf-8?B?dE9tMUR2N01ieHk3WFFXczRHZVVOUHFiT2xHMEYzeENPSjN5U0hvZ0tKZWZN?=
 =?utf-8?B?TWVPdTdsRVhUWmhLWmNTWml0VmVCRTBWSUxPZmVUbGx3Z1VBMWkwdEVrNlA5?=
 =?utf-8?B?S1JMNCtsL2taOUpPL0xpYjNXTGlNZjFvT0pBbFMyTWtMTWpyRHh2SEVrVjJo?=
 =?utf-8?B?MzhZSXpLOVZVeEZTbFd6djdRc1pJeTB1QzRVUGZUd2lvUzU3akdKZUthaDl3?=
 =?utf-8?B?SERTa1ViUWNsTzlyWVJmL1F1ODkwMDdzRWp2YXNzZ3RsT29Bbk9xZHJTY3Nr?=
 =?utf-8?B?T1RNTXRteCtESXA4eFdhdFVlUFpySDVRR1pWcktOeEdTSEZTMlJlYkJrODBO?=
 =?utf-8?B?bHVUUzJyQTYwSHBIUDNUL2FNeWxEUWtOL2htc1U2cDhUbndCcWZyZmRjMEtk?=
 =?utf-8?B?NU9rb3hYMHFNVWdCVnB6MDMwVmNDQkx0M0pLSUlObDcwbmVXZXlwR0I5bDJ6?=
 =?utf-8?B?L0g3NWhLTklzNGc2T3Ardy8xdHFuQ2J6TWVRb202MVFZdUN6d2x3OStvVGJJ?=
 =?utf-8?B?RU94SmtBUFhLd2l1dmRVV21WeS9EN3YzanRIRWRIOGJSQXQzVDVUWDQxRGlv?=
 =?utf-8?B?cTlRY3g5T0RETUdvamJESEtDcWhuQjY0RmNQS01KUStNa3VFekVMTmpWVFFW?=
 =?utf-8?Q?sAMaFcNPR+7UuaaKuL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b663cab1-29cf-445f-d805-08df5374416c
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:38:09.3560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vtXrhGywrYwQV7DXir3a9PtbapD66Qa5Ntw2vYTBaY7M9xg7USKA4fcj6+Q1ZzXAYIa4wBEk6klpJcTSsJzqAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7690
Received-SPF: permerror client-ip=52.101.52.30;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BL2PR02CU003.outbound.protection.outlook.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.14,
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
>> Userptr-backed blobs can require a very large number of
>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>> guest virtio-gpu frontend forwards that entry count and does not impose
>> the 16384-entry cap previously enforced by
>> virtio_gpu_create_mapping_iov().
>>
>> Replace that QEMU-only limit with a check that the entry array size
>> does not overflow size_t, which can happen on 32-bit hosts. Make the
>> entry loop counter unsigned like nr_entries so it cannot overflow
>> either. Keep the existing allocation, copy-size, and DMA mapping checks.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   hw/display/virtio-gpu.c | 12 +++++-------
>>   1 file changed, 5 insertions(+), 7 deletions(-)
>>
>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>> index d248e50abcb..79968dcf12f 100644
>> --- a/hw/display/virtio-gpu.c
>> +++ b/hw/display/virtio-gpu.c
>> @@ -988,16 +988,14 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>   {
>>       struct virtio_gpu_mem_entry *ents;
>>       size_t esize, s;
>> -    int e, v;
>> +    uint32_t e;
>> +    int v;
>>   
>> -    if (nr_entries > 16384) {
>> -        qemu_log_mask(LOG_GUEST_ERROR,
>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>> +    if (__builtin_mul_overflow(sizeof(*ents), nr_entries, &esize)) {
>> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: entry count is too large (%u)\n",
>>                         __func__, nr_entries);
> 
> I guess we don't have a size_t equivalent of the [su]mul[32|64]_overflow
> in host_utils?
> 
> I wonder if it's worth adding? The only other place that uses the
> __builtin directly is the pixman code but usually __builtin use is
> hidden in compiler.h to deal with potential differences amongst the
> compilers we support.

Got it, can we use g_size_checked_mul instead?


> 
>>           return -1;
>>       }
>> -
>> -    esize = sizeof(*ents) * nr_entries;
>>       ents = g_try_malloc(esize);
>>       if (!ents && esize) {
>>           return -1;
>> @@ -1030,7 +1028,7 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>                                    MEMTXATTRS_UNSPECIFIED);
>>               if (!map) {
>>                   qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to map MMIO memory for"
>> -                              " element %d\n", __func__, e);
>> +                              " element %u\n", __func__, e);
> 
> If e is uint32_t we should use "%"PRIu32"\n" instead for cleanliness
> even though we don't have to deal with 32 bit hosts anymore.

Got it, will change to "%"PRIu32"\n" in next version.

Regards,
Honglei

> 
>>                   goto err;
>>               }
> 


