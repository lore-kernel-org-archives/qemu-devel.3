Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0012606A321
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=OQNCoD9Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe1zD-0004Jr-1G; Wed, 16 Dec 2026 22:16:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xe1z9-0004Ic-CX; Wed, 16 Dec 2026 22:16:52 -0500
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xe1z6-00018i-MA; Wed, 16 Dec 2026 22:16:50 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yASvkHa+f9i2mWDjToedAjpacHPF8HnLeoka9cNi4/StW3IM2uArDk+RcgL+TvNdRQ6zYsokLHOBBYAgEUC2MLevT/0bEmN4C7sIhoQ+uHLZdZv8QR3K/+A/iYzizjTWr/WabmWmdzu5lLFxLkriKa+jXA4iNes22jNgMn7pCV/JWHdVnNZw//5GPMa1uPOr/VkeOgdRzOSIK7koL6FZbzw8k2HG+Ld0kbERZTHHcrkTNDqyqBnnz2E+1Cgxyxbqdv96EQpYckJLeQjgCqKb1n0qbNmkmQyuYgUlQEOnsfJYy9qE3n58UM9ubvFF22Adi/1y41pjm9fDqIYWda9FpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aZlCBbRR2+/bXyO2rl5ITyRyUoim1Zg7vGa3IlV3x4Q=;
 b=WSX92/IflzFgWWjFwcKeDmKs5NIo877anCGccMsRVQ7uWABxzKZrSOqQtKcKCy7zRr44+W2rq9m/eg+P8eddHhgTk2oyp0I4TKlVb6SeiPTk856nqYR+J8mhSdoVmTjCqrl++4sZz/aXpZ7/P/e5IhscmS/IF5txmmKqqu0cauWNcbYb3PoL6C69EdsPduMtljZ9Xd5jVrxkFqcZFJQdg6wFgLuBllkGpmerbtbs3aroPRtiwltb0Igp9l1zW8ZFq7NIRINXLhH8vwDtj+naHDJXOa2RB0Lheu5OHcZjDS9vV9iJHwQtdiaizykhvlt5Je5qDzwlBOlYQ1DJiM2DJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aZlCBbRR2+/bXyO2rl5ITyRyUoim1Zg7vGa3IlV3x4Q=;
 b=OQNCoD9ZY/Kyu/a1H4vecngNxSfV7MMBP9J+4wVRaD/JKCeGGFZYy+FYhq7d1tw30Qn+zMgcZj10RlY+qthwTY4sIgQm9e3i13mN4LSsvDJbIF7wlUARcRHuZenCnsPa1OTywcgVWlzjw8mmeL2ShCFc1mgiTBqYKxhkH07ku18OlVN5BldkuN9TcovLisRi4dWNXYGXQJ9M7b6IXKfOLFrnioJQfROrxdvvSABFZwYQqvgOEQ8hEsumaI4VA9eZ8lWjsKfSc1YG4sM/iKuLflhoITpWS1Lfnm4yYzxgPYwBbclQAxIPSlfqfyt748etCW22HzBGwhmWTJdXtUHFmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by DUYPR08MB12016.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 03:16:42 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 03:16:42 +0000
Message-ID: <a6ca8a4c-2a1e-4199-bb1c-7ea8a3378125@virtuozzo.com>
Date: Thu, 17 Dec 2026 04:16:40 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] monitor: fix abort when a rate-limited event races with
 its timer
To: Markus Armbruster <armbru@pond.sub.org>
Cc: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org,
 "Dr. David Alan Gilbert" <dave@treblig.org>, qemu-stable@nongnu.org
References: <20261123212957.242482-1-den@openvz.org>
 <c5611d05-eaae-496d-8b5d-10b2c5f8ac2e@virtuozzo.com>
 <87qzfhwvnu.fsf@pond.sub.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <87qzfhwvnu.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR07CA0254.eurprd07.prod.outlook.com
 (2603:10a6:803:b4::21) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|DUYPR08MB12016:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6ce30dd-367a-4643-812e-d45352f004e6
request-id: 7708a6b9-d731-47da-3301-08df5bec2c08
X-MS-Office365-Filtering-Correlation-Id: 7708a6b9-d731-47da-3301-08df5bec2c08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|376014|22082099003|18002099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|5023799004|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: sqWtT9qXoruA5lNWFIEasTBquFXJsgB20N6U0pY8FONOJaOEEQC73FNEmKIozDR9IBJnPv7KfM8UEDJcTb/7EmX1pRakE9k9AcP/QHIdtV1iAdIIwZc74RGMXsULymxC8UnfpFmp/43TbrcDWYAvUUkaP6kFgb0RexWCzLjDyrUvp+K3qnpLBwRjW2Bas0oh3SnwB7SGhYFVKt4uYB6pXOSvfNHcG7l8Z7w7lE7EtToSVZO5qgVGKMQnEkl+veo7N7Pxrx2ghveN46prIBrHMoHZio7h5oHUs+4uQO7TAqY2DqV027N4AqTSdC7Q2/kZodMlBoj+ni/jgLJPEVFE2zgwhYdfcdPqN1okIst4sp8LKfi44wKx5HTTR+G7xT5vDDe5TI0k+DzsiUQUKSPaUH6btylmF10g4j2wQ140wAaAC2gwLfWMN6fOCtTx78Pp69KyEPfdw5TjZ2MNqkZB+juPywEXx4V9epR6YO2OEFqT7bMJys5VT+HUReuYmdlWmbhPICwWwfjOu5MRwHJ4ac0K7k/0w+G11ts9CPQNzqhaW2RRhHZqHczLR44JiOoSLSYCSSvOgKsui8h0LyEPAoF4hFpEAToGnbULIG+k9Vozm4TWklhrvlcet3BUFC4VhCxJ+ztL2/Gg29kpQ/jW8O95TP1VZJiQR/+sEW3k2IE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(5023799004)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aUx5dUt4dEpqQXVQSkhQMmhKUzRWQjdyMTFZWElINXRjODdOUWxKVDlOSjVx?=
 =?utf-8?B?WDVHTVVJdEdpcnQ5d3FPeDZLUE5EVm9GU0Y5M09zUS80ekpYZ0ZKK09XcTJT?=
 =?utf-8?B?OUFrU3ZUZ2VOZjZYdnE1Y3NUckk0RHFiZzAyTGhPR25TRlc5ZEJLVXFobzFU?=
 =?utf-8?B?dWxteDN6SFVmWWVRYzNFY0V3MDhKbmdMM244TWhyWjAyaGRVaDIxZ0RUMk1p?=
 =?utf-8?B?dmVoQU91WHdXb3NZak9Cdmh3ZmczbWNLVnZONmUrU1hRVmpCY0ZsMFNDQkZ6?=
 =?utf-8?B?YlpaU216cFcxZVJQZmRMRUhEMm05a3JVa0RtRFYyYWJ1Q2FmMS9xQWJyUVdS?=
 =?utf-8?B?dCtyVEs4QitsdEdMRUM5ajQvSTB0NlpWMS9uVkdpZmJKNVVXVHZ3MlBjOG51?=
 =?utf-8?B?UithbEtmUmFBNXhxNzV2MVpxL1BJdEh1Uyt5OHhmTUxDMVFVRU1JaVVRRDM0?=
 =?utf-8?B?WnA3M3FlVGM1UEZZaXgzNGxuMkFEUDRFY0FsRGxFZm1KcXh2Mlh3OVNXZkpM?=
 =?utf-8?B?RCtNMFYxODdqcHJMN0x5ZXRXRVQ1dThRYWV0ZHlNU2s2UXhyaFoyTmdMWXRY?=
 =?utf-8?B?M3NSeUhlblVhRkVaYTJFVUZQZFNoMm5OOVdCSlhDUklpSERGeXRjWWhQdG5G?=
 =?utf-8?B?U0ZpWHFacWd1bTR3b09tN1pTcU91ZmdaNzVBVjhFeXBiaEo0MHYvWkFUZEsz?=
 =?utf-8?B?QjJJUmYycFN0ZGMweEZSQStBN1J2REVsQ0V6RHZqdkNmcU1ENnZDQVMwSVR1?=
 =?utf-8?B?SS9QM1BGSlVoelF6STNGUXgyMzBETllUY2pHbmpOdkhaOHppMUcxK3BSSURH?=
 =?utf-8?B?aXQrdW1hN2sxS0hKT2hJaDJSbUVRUG5EeU55S3pYTkVGVlVIY3lEcHBJMllZ?=
 =?utf-8?B?OE1sL01tQTdkWnBXdXhZY0ZJN3NqZ2hycWwyMkhGTDM4dCsvTnowem13bTBa?=
 =?utf-8?B?L200REFNZzErVjFqUkdEdVU3RllKdjRuc01tL0hEYkZVSXg1UjVnSEN4azBK?=
 =?utf-8?B?TEc1MHhyQjhydVlxL1lxdXY0OHI3cnJpa2J4WGwvbTFoVzRvU0MwcitwSjYr?=
 =?utf-8?B?VlRJMUF0WTFtNGtPZWNmSFdRRHBZWjZtbno1aG91djZJQllUN0N6bFFxZ2wx?=
 =?utf-8?B?Q2FOTW1lN0FRU1NYUWhzMlZMM2dIdXRiRExUZ1JHRXpwMkJCNTFvaFlrZjVX?=
 =?utf-8?B?cXZPQ0FIN000MURNMVpHWTByeElYdkIvTDVRMVZFaUlxQ2ZUUjhZd0c5OHZj?=
 =?utf-8?B?L1I4bHFoYWMxMUF1ZXplR2M5ODN3elhBWUdoaGdTYXhxczRuRWpRZXlmdmpB?=
 =?utf-8?B?cUhxZmJzMFY5RTQ4VVFBQ1lQQjFReUdzazJCMGxUNnVlTGt1MmtTSllYK3NS?=
 =?utf-8?B?bVJoODRrcSsyK1pqbm5YL2hGemFKZlY2UUpEMU16b3pBdURLcWpjTXhEZGZm?=
 =?utf-8?B?SlJqVFFuUHRTNmRQY0I2VDJ2NVh4VzBQSTNSR245SXpzaEx2MVUxWUVOdWdq?=
 =?utf-8?B?NlBMOU5WejkwMko4cDNldkhjaVBSUnZEbGUzckxCd0xpOUdLK0R1T3Jjb2FN?=
 =?utf-8?B?TnV0WUJJZlRvN1k5bTZtSHpLaU51eEFURlk1WkpkRjdIdVNEYjlaNDVtRVcx?=
 =?utf-8?B?eGEyODU1b3U1ZmZLQTRDZ3Fhb2hiN3VsOFRLandxVTlHWi9vZDBlVGdiWlUy?=
 =?utf-8?B?YlBJQXB4OS91UUhpQ0l3WlRqU2dXREJ0aXVQaFJHdGhKdThVbDZkbU1sbzU2?=
 =?utf-8?B?M0NMakdTakd2anlncU1KaWh6Z0FadWFJUGFCYzEyQ1E4NXBCVm1FOHVRTjZt?=
 =?utf-8?B?cHRQTGhPSW51dHFLMWh3b1FCUjZybXJ1UVhGMWpKWGV1UmhqMVdLVzdhUENZ?=
 =?utf-8?B?OFRuK25NZ1d2Tmd4R1FMR1ZpSFRBV3A2ZWE5WnRoUDhJWmtIOGdZSWF6Zndt?=
 =?utf-8?B?OTFuT05rSnRvcXBHWlkzSURTeC81ZFF1TkgxQi91NlkzR1VmSGRkNjBJdnVM?=
 =?utf-8?B?OUhmK3Y3VWdJeDVNdEVQNnNBWFdNRHh1KzNaNE1BTUFlVFJnQkZkS0s4V0ht?=
 =?utf-8?B?RWZzVjl5NFV1WTJ2R21WbU5LaTlza2U4N2xabVdJUW9PcUZYb25wcElNMW5w?=
 =?utf-8?B?dFluZFlSTGkyaXNtcnFhVlRBNHphM244OTlONFl5TzFZaFZsTmNocmlkdmJ2?=
 =?utf-8?B?eXcrYm9xMlgzSy9jU01NMi9RZ2p5OU9xTGViUVlteUpyenVhek1NUkdxY3Zs?=
 =?utf-8?B?U2xVRUtGcXRoY0xBcmx2V1VVZlh4dWkzczl3a2hDcUpqNFpUNVpkQ3F3TnMv?=
 =?utf-8?B?Sm85UmpZalg0Uk9ld2hYN1o0aHBYV1FZZFN2a2xTU2RhUkxmaG5laFN2UFFO?=
 =?utf-8?Q?vF6TBTcLd3TGFlwZk4XmtetUYP88HUmxsu3KiNbLNi+sW?=
X-MS-Exchange-AntiSpam-MessageData-1: OpmD/ZPIT5Uzwg==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7708a6b9-d731-47da-3301-08df5bec2c08
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:16:42.0473 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 387ywhZx89RaPqL87NzVhV6rNuz5deZccrkSTD4t/P7qRsKlJetfwKJU6Y6iPlPv7ol3pJoWuJXs49vTlzvcxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUYPR08MB12016
Received-SPF: pass client-ip=2a01:111:f403:c200::1;
 envelope-from=den@virtuozzo.com;
 helo=DB3PR0202CU003.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 08:07, Markus Armbruster wrote:
> "Denis V. Lunev" <den@virtuozzo.com> writes:
>
>> On 11/23/26 22:29, Denis V. Lunev wrote:
>>> This email originated from an IP that might not be authorized by the domain it was sent from.
>>> Do not click links or open attachments unless it is an email you expected to receive.
>>> From: Denis V. Lunev <den@openvz.org>
>>>
>>> Rate-limited events can be raised from iothreads, outside the BQL.
>>> QUORUM_REPORT_BAD always could be. Since 2155d2dd7f73 BLOCK_IO_ERROR is
>>> rate limited too, and any disk on an iothread raises it.
>>>
>>> The rate-limit timer runs in the main loop. timerlist_run_timers()
>>> takes it off the active list before it calls the handler, and only then
>>> does the handler take monitor_lock. An iothread raising the same event
>>> for the same device in between finds the rate-limit entry with a timer
>>> that is no longer pending, and QEMU aborts with:
>>>
>>>   Assertion `!evstate || timer_pending(evstate->timer)' failed.
>>>
>>> This hits virtio-blk on an iothread with an error policy other than
>>> stop when the storage goes away and every guest request fails.
>>>
>>> The state is fine, the assert is wrong. Once the timer has fired, the
>>> handler is committed to run: it takes the lock as soon as the iothread
>>> drops it, sends the stored event and re-arms the timer, exactly as for
>>> an event stored while the timer was pending. The event goes out at the
>>> same moment it would have had the iothread come in after the handler.
>>> The entry is only created, re-armed and freed under monitor_lock, so it
>>> cannot go away under the iothread. Drop the assert.
>>>
>>> Fixes: a24712af5425 ("monitor: Turn monitor_qapi_event_state[] into a hash table")
>>> Fixes: 2155d2dd7f73 ("block-backend: per-device throttling of BLOCK_IO_ERROR reports")
>>> Signed-off-by: Denis V. Lunev <den@openvz.org>
>>> Cc: Markus Armbruster <armbru@redhat.com>
>>> Cc: Dr. David Alan Gilbert <dave@treblig.org>
>>> Cc: qemu-stable@nongnu.org
>>> ---
>>>  monitor/monitor.c | 7 ++++---
>>>  1 file changed, 4 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/monitor/monitor.c b/monitor/monitor.c
>>> index 2654b81890..22c00b6195 100644
>>> --- a/monitor/monitor.c
>>> +++ b/monitor/monitor.c
>>> @@ -360,13 +360,14 @@ monitor_qapi_event_queue_no_reenter(QAPIEvent event, QDict *qdict)
>>>          MonitorQAPIEventState key = { .event = event, .data = data };
>>>  
>>>          evstate = g_hash_table_lookup(monitor_qapi_event_state, &key);
>>> -        assert(!evstate || timer_pending(evstate->timer));
>>>  
>>>          if (evstate) {
>>>              /*
>>>               * Timer is pending for (at least) evconf->rate ns after
>>> -             * last send.  Store event for sending when timer fires,
>>> -             * replacing a prior stored event if any.
>>> +             * last send, or it has expired and its handler has not
>>> +             * taken monitor_lock yet. Either way the handler will
>>> +             * send what is stored here. Store event for sending
>>> +             * then, replacing a prior stored event if any.
>>>               */
>>>              qobject_unref(evstate->qdict);
>>>              evstate->qdict = qobject_ref(qdict);
>>>
>>> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
>> hmmm, this seems not landed.
>>
>> I do not see in thread that I need to change something
>> or I am missing thing.
>>
>> Can you pls take a look?
> Looks like it fell through the cracks.  I am sorry.
>
> I can get merged in the next cycle.  The Cc: qemu-stable should then get
> it into 11.2.1.  Would that be okay for you?
Absolutely. No problem at all.

This is not really frequent case.

Thanks a lot!

Den

