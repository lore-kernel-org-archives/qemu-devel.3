Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF2C606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=ifInbZrv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdRD3-0001ER-2J; Tue, 15 Dec 2026 07:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xdRCo-0001Cd-5P; Tue, 15 Dec 2026 07:00:30 -0500
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xdRCl-0001eK-7P; Tue, 15 Dec 2026 07:00:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KS64wir9uhF8vvmKrmWegap9cxCSnlvFqkYl8Hg4mxFhERIE9gwDv4PCMf2N3T/2LkOlhypekEpwDFiHDQrqxYFjypqW9mFmfSydUQop143qOkZi4eZSrALxm/zbJR6gmiwG0b/a4KslM44koBwU//5Xl+tqrSNktN2EzheUxkRbrj1Php4Xd35u2pNvauVSLgPGAk39UsAmVvt+JBNo04hqLiipCyfysHXXp5q8RK0k12eq13kakmu/HwviYcdC9Fz2mzAWzEzVtKDw31s4MtWki43ck8lXM5c2kwp90NAGxFYyulebGl70narLV8DLxg6WmxdUmRnzm7MiAAEWfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6dA4FwXRK/J76NRKrkN5/gPU/B23IMjdnuV6E4zohFQ=;
 b=keDfRFMYog1w1ituyd1liH+EMDiMg8OJp02W0lbs0kmSaxlcPvfMtMi7mt/IeG4pu8D5dzJCRYYhwbDN5MZVOK+UXgMPEBj6N+8QuAkyxzGyZCCyKOgGZFa5pT1eHlukQACB4dpJJpr4RZPzf56YH/7aw2AoP3uzkzJKnuUm1WyNbThhw2hXXkeIQJt4Zhc+r0H4F1Zzethy4eFNTIF8JYbaYUGh4xCg354VfMmJcaHjbm+nGArZkx90ZmwqLJxNsgbKhrapX0Hqx0LkTIcwBGjCIg5dWLsOS7JKmbg3DhbitrTCc2qJRxFsiwAN1bQwZtPLVnokVosDcCn76+Wsew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6dA4FwXRK/J76NRKrkN5/gPU/B23IMjdnuV6E4zohFQ=;
 b=ifInbZrvqifO/oWIa8Vt0nRcTaBnTUIqHSX3XvU9QxwHQtIm8r9jmhi0H3R59oS+T/SNYayNSWhuqysKwfupYGzd07UwGpYEWsKHe04HvS86WgYG/JOLUOrjxn8vCzPxTySsGwxBBhzOyB5mQy6cIvXDphIB0x3B1ClV6Ye/xBmSc223yBjrklqgaUueQ+sIhmlwVa3hMzif1PI7u9awOB4mrOyTbBx+vF4lsqNWLomkVHfcXyT4DEEwFo1fO+xxb/3O4DfdOSYU/NoKQ92SKRn+x4mmGUen/cn7LEo5Pmwa16x+czGQpGKU6/uskULR1jmBfwscvmzWJjDa+V7nUA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by VI0PR08MB10617.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 12:00:16 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:00:16 +0000
Message-ID: <c5611d05-eaae-496d-8b5d-10b2c5f8ac2e@virtuozzo.com>
Date: Tue, 15 Dec 2026 13:00:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] monitor: fix abort when a rate-limited event races with
 its timer
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 "Dr. David Alan Gilbert" <dave@treblig.org>, qemu-stable@nongnu.org
References: <20261123212957.242482-1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261123212957.242482-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0032.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::9) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|VI0PR08MB10617:EE_
X-MS-PublicTrafficType: Email
client-request-id: 79643cbb-b6a5-4059-bc21-072c79005dee
request-id: b81fa2d9-967c-4446-02f5-08df5aa2fbd0
X-MS-Office365-Filtering-Correlation-Id: b81fa2d9-967c-4446-02f5-08df5aa2fbd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|18002099003|22082099003|261021121427099003|10067099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: da/f42aJCZPZgBXeAJbhkoeoK4+j1u2j4MNlrryESbLA3cbqR+hWEBCpQiT7pZyVqf+CnVGO5bF7dsCS0eLZDJLZTbj1G/1GCkAPYkXzVrJVKasyqwU1O04oTpnfMNUSbzjHxixUHOLgn/vSsFiYk65EPIEojkOsKmdI+twAHiUFlUuBBuVcE3ShmNQ81rL6Acy4pr26nr2lhaoWblGin0aek6dOiOZTIkAMjpNyrSD4OTjyBRKuk3VMB2AgtnFnP3gYtuCo0wV3QwH/at2DLZ2Tbw7IzIgS8AeZZliQyA44x+cRWXwtu9iLdxLP9eRnYYckzOLsShlyu10WLIWG9FaBXv9tfsYMH9chdw7VGzbHQa+JmoK+C1nnWDrtO3clY8DJ63heQzzVWlV/8SOfNmiBHUGHqBqxzbejFTxhaBXusm4aEsx/jWPdHshacyfj76oWCMnZ55uhxNEgYMHNAHus2QOKHLuL/EYWew+QyYB3JXp2wobEbOQB9zsVHVx0+e3z0Qi6nrNflVrMlQemjfmGZXKUdkFFrgVyIgsUucouEPzyOlFKD1xEmZiJkff0ihZcfeY156Kaw+tVce9Y6Vqsj7jkHbk8335edrQyKuHb6gYuzrfba5yMONclRCCP3YZrA+3pr0+/Yhc5/3Wy9ckLQaHcOwBFMDwIvXerjRM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2FUUGZ6alJZUlBvSFlIQmtzS3p5ZlpLU0hRTXl2aEtOTmN0dm9aWW5kVDZQ?=
 =?utf-8?B?djZNUitMSnZObk83VkhDbWw3V09Dbi9hT3E4VEhLdkxVYXdmK0xlYUNaelNV?=
 =?utf-8?B?RGFvdnFTVTVSMkwyV05nSXV3Nmo1cDdwdVVCcEtCWE9Sd2pCV2FucHJkdC9V?=
 =?utf-8?B?OVptWnpKaDh1MDl0WEdaTTJwdzJRbVFubXRvZkdodnpNOFZtYjh0TDlwdnMw?=
 =?utf-8?B?N1liNms5bHBHelhERXBCdE5XZE9wN3dRb2FxQkxGaEplS3lyUjk2ZnYvMDlj?=
 =?utf-8?B?cW1kNVh5bTVpK3lLYUtkd3BzNzBRVmRheEdUNDFPSHRrektkUUdJNDZPOS9v?=
 =?utf-8?B?VmptOWZlM3JpVHlpd0NZRUFYbmlUVmVqa085T3hGeHJmOGp6VFZkVzZhMnZM?=
 =?utf-8?B?dnRhL1hhTGRxaHljRlBOdWMxdW9Fd0ExVC9abEtNNEJjb0VONU1MR2NBZHZ6?=
 =?utf-8?B?cXBlNUtQUkZ6OHpEZ0tiQkV4ZEdzS3g1N1ZKMkFCSFdXS3dMYlYyK3duVldj?=
 =?utf-8?B?MHBSMStHVTRSZm9xZWxURjBBS09zZk1FRjYvaTRCZm04bWJuT0pCdDVKRHov?=
 =?utf-8?B?UlFZYWl2REs1Tjc5QTlIcStOc2NRamNjbmVqendDMUQrK1dSN2s4cHRJM2tr?=
 =?utf-8?B?bnphY3J6eXNUNE9HNFp1aUl3eEhpVmdtWnEzUm95Z2p6MnpyaDFMMlVVMVhi?=
 =?utf-8?B?bFQ4UTJ0bk56K2t1UzQyQnRJOVA2b3dNTXpkKzJUVWI0THBmZGtaM3dKMzM1?=
 =?utf-8?B?eDFWNlllb1IxQm5VRzllM1MyOVpQZWV1NGRqc3VERk5QRlRUWDNqbzgvRW9E?=
 =?utf-8?B?eXNrTUk1TTFObUR0K1AzR1FYT0lQWHg0UVdkQnlrN1VvVld1ai9HWCsreWRC?=
 =?utf-8?B?NDc3QlRtWFVtMFVKbWdQdkJqWkxvOW9CUGVYQjVHOWRGUENjM0xybDRNU2Zq?=
 =?utf-8?B?by84N1JnQUZJQjhtN01HSmI1d01lZS9lbEczYlhJVFA0cTdaRm81aEpzUlc3?=
 =?utf-8?B?RmVFNDFwak1iRCtiaFBHNm9Yd1UyMUZtSmhCL0JtdVJMSXVLUlZXMmd2cXAr?=
 =?utf-8?B?Z01GNjNsTjBnTU5LMit2dkx3OU95bGdZSjdQSm9oZFk2R0g3LzBuaGhUWjQz?=
 =?utf-8?B?YkdzNXZKN1dWWFY2K0ZOOUpHcTNoTGg5WStodnozZ1U4bDNBR2pQZGY4NWJW?=
 =?utf-8?B?eVpnL2MrNkhROVFxZ1BNaTlLMEtIRThhejNUNTVOSEQ5QzZvc2s4UDBxM0o1?=
 =?utf-8?B?VGN2TkE3blpnT2pKa3Urd3BTVDZlbFFxSmZiZFc5QjI2T0l5blFkOFV5Q1FD?=
 =?utf-8?B?c25rQmJRVnYvY2ZCSWh2Q3c2VTh4TUR3RXVFaVlONmNMWDd0MTNBK3dEQmh2?=
 =?utf-8?B?ZUZFZkxIWmRQZUQ5OXE3NFM2Z1k5L09SVWJkajErVTZKUjlBTDk4cFd1S0N5?=
 =?utf-8?B?VG0vSjRWbjZYV085Ti9JMTRUMDhqdTlBR091Znl2MGYvQUYzbDJDb2p6dlAy?=
 =?utf-8?B?WWNEcnNmQk9qbGlsckpaYTVwUDJBTVk1c3hBYjY0cC82aW9ZNi9DR0k4OUEw?=
 =?utf-8?B?a1FBQWtHSkxWbk1OdTdiYit0L24yZzJnSVNGbGFrc1lrOEVURTJxVVJyR0JB?=
 =?utf-8?B?T3ozeTNlQjJpSGcyLzFGOTBOYUJmQWI1OXY2Ly9MdnJZUHRwWUh1YlY3Yldr?=
 =?utf-8?B?ckFqLzJ5VEFIQUNhbkxXRTlKcVBBZ2p4YS9UWU82WU9FUnd2ckFPMWFrNXB0?=
 =?utf-8?B?ZEtKOFBzemF5WHZKeVhReTdTbFp1SDg3WFlRVlRwekM4QkxidGtLaTF6Zi9Z?=
 =?utf-8?B?UzBJODJrMTl4TmVSdVZSRzFCNlpqVEY0djBPL2o2SHFETmRYMlFmRlZrbS9u?=
 =?utf-8?B?L2V6QnRROVA4S0VJRnVFYzNQQkJiUVdFZ01CajJidyswQnlPTDdBSzhacitJ?=
 =?utf-8?B?eEYzZTdxTlZFQ1RETVVWeTBTTVhpbklLcXJYcEFpQ3lESFJJMlN6WlF1ckVF?=
 =?utf-8?B?d2N0c0hEQjQxVFZnUGtyYnFKTGgvWFFRSE1ZQUJEQXNwR0RlQ3g2MzZlb05O?=
 =?utf-8?B?Q3h6czVSOXNIMUg2OVJ6TnFoYUt4ZWIyb2xpR3paREVZV1QwOHcya1FtUHZt?=
 =?utf-8?B?VHlBYXlQUTdNN2d1RUthdzZyZXoxcmZFYzF2YzFudzVDSEZydmNCajZUcFA0?=
 =?utf-8?B?dW9kTGtHaWNyb29OdWpjR1BEN2FkRDh0Q1NJODFNT2hLdHlPZFBtRFRsR0hN?=
 =?utf-8?B?d0tXeTBWT09oMmxZN0lxdmxqK2s3V08rdGprUTRyaVhpVkRad0FrRkNoaGYr?=
 =?utf-8?B?L1RSd1ZKU0VKNEJJMmEvK1FKTm8zTFJNQkRwblRzZmdITkk5OXZJS2YwUEtZ?=
 =?utf-8?Q?9XiozhXOXwc+3R1tjBpBYzXINe2eicPx+QOPryIh6Rc6k?=
X-MS-Exchange-AntiSpam-MessageData-1: Kyk5sWxHF8LAhQ==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b81fa2d9-967c-4446-02f5-08df5aa2fbd0
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:00:16.7374 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nnIKIVvxQsaDCGDsqm2F6FS2RatbfGUEhTcIaRVdlPPoIqr3/3yNESyU/Jt7Guxuckv0HVHhLi5sFZxUnugUGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB10617
Received-SPF: pass client-ip=2a01:111:f403:c20f::7;
 envelope-from=den@virtuozzo.com;
 helo=OSPPR02CU001.outbound.protection.outlook.com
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

On 11/23/26 22:29, Denis V. Lunev wrote:
> This email originated from an IP that might not be authorized by the domain it was sent from.
> Do not click links or open attachments unless it is an email you expected to receive.
> From: Denis V. Lunev <den@openvz.org>
>
> Rate-limited events can be raised from iothreads, outside the BQL.
> QUORUM_REPORT_BAD always could be. Since 2155d2dd7f73 BLOCK_IO_ERROR is
> rate limited too, and any disk on an iothread raises it.
>
> The rate-limit timer runs in the main loop. timerlist_run_timers()
> takes it off the active list before it calls the handler, and only then
> does the handler take monitor_lock. An iothread raising the same event
> for the same device in between finds the rate-limit entry with a timer
> that is no longer pending, and QEMU aborts with:
>
>   Assertion `!evstate || timer_pending(evstate->timer)' failed.
>
> This hits virtio-blk on an iothread with an error policy other than
> stop when the storage goes away and every guest request fails.
>
> The state is fine, the assert is wrong. Once the timer has fired, the
> handler is committed to run: it takes the lock as soon as the iothread
> drops it, sends the stored event and re-arms the timer, exactly as for
> an event stored while the timer was pending. The event goes out at the
> same moment it would have had the iothread come in after the handler.
> The entry is only created, re-armed and freed under monitor_lock, so it
> cannot go away under the iothread. Drop the assert.
>
> Fixes: a24712af5425 ("monitor: Turn monitor_qapi_event_state[] into a hash table")
> Fixes: 2155d2dd7f73 ("block-backend: per-device throttling of BLOCK_IO_ERROR reports")
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Markus Armbruster <armbru@redhat.com>
> Cc: Dr. David Alan Gilbert <dave@treblig.org>
> Cc: qemu-stable@nongnu.org
> ---
>  monitor/monitor.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/monitor/monitor.c b/monitor/monitor.c
> index 2654b81890..22c00b6195 100644
> --- a/monitor/monitor.c
> +++ b/monitor/monitor.c
> @@ -360,13 +360,14 @@ monitor_qapi_event_queue_no_reenter(QAPIEvent event, QDict *qdict)
>          MonitorQAPIEventState key = { .event = event, .data = data };
>  
>          evstate = g_hash_table_lookup(monitor_qapi_event_state, &key);
> -        assert(!evstate || timer_pending(evstate->timer));
>  
>          if (evstate) {
>              /*
>               * Timer is pending for (at least) evconf->rate ns after
> -             * last send.  Store event for sending when timer fires,
> -             * replacing a prior stored event if any.
> +             * last send, or it has expired and its handler has not
> +             * taken monitor_lock yet. Either way the handler will
> +             * send what is stored here. Store event for sending
> +             * then, replacing a prior stored event if any.
>               */
>              qobject_unref(evstate->qdict);
>              evstate->qdict = qobject_ref(qdict);
>
> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
hmmm, this seems not landed.

I do not see in thread that I need to change something
or I am missing thing.

Can you pls take a look?

Den

