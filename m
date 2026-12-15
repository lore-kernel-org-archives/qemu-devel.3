Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDEE606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=bhz2vf0K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdR8X-0008U1-PA; Tue, 15 Dec 2026 06:56:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>) id 1xdR8W-0008Td-8J
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:56:04 -0500
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>) id 1xdR8T-0004nm-06
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:56:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DwlvzyoR/71tdc4LptLEnfdNB7zhGemywfiB//1Z3vwBSYV5EPVX+02ro/yFrI01Zq4tRUOOvcqgEqICC3SRHLyyfqR69kJFa7HIs3GBro4tNdepW+YPW+DK0Jpdc03BuAiQ+xhLH13EfCxZ0nBxV1v2YXnPH7pd4yjoIXaWZ64qpxsLcTqCEphzD7ve0q/m98iO4tqRHQoRce4QnuQd0uuI3EQSTMQ94lw5rRzHpFI9aix34fgko0ugT85OjA31MXTXWY9FtBsesWIFv/N+sIbdLM+/SjJzdlUszOMMLHmDS7ZfaIeNquATd5tWMcMn06TDwWLEjkLhem9uhCPKKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KBuvXNNoWwErXtTi25F1FzZaHbfYte5/fI7nNjIpWGQ=;
 b=NaszDl2PXIO1FvfrEPRalYMShqHFxo2zaH9LCZ0DNUNrRAxiReo1yt6cii153o0+J0er0n/FB1J/NThQC8n8bYbkW2y68Amu94/AHUk7VpgDERdDE2PnKm7m8BjwzXJo5MQswnpEOHvQpb2Krn6pCDIoNW2XxHUvnApekTpV4KlR8kop6z6cYJGWw5PelRndC3Xudj7lfsjhfJRtU5FqSOSEPcqFntOrcPwP4n4RchMR/5ceYbgEkdvsNzJJeyOKoy0Y43+mYcL+lN+AF5Xpdhb1RNdxVs1lgGUid7yn93JvwjU7mvXm8fBgzXhrck8xXVfj+vErfUlPKUTKyKHuSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KBuvXNNoWwErXtTi25F1FzZaHbfYte5/fI7nNjIpWGQ=;
 b=bhz2vf0KT6OByMXHjgER6pAjACbfJXFasy1qPeTJ/PNk/keBXCR8Op+kJiA4lRbbC39t1Jf75fv7oRRgoKRdc39RA0cP0+NeGrVhgIJAMebmFI4k8KnGj/w6hWoo1QgZNDApp6Kn+BLuU3HbNCuu6v/6kpNCsHOjrqyFCpR6SJlSFadHmMQ7caoVerWpNWWHDUQITG9XtehLWuzebpH7ede03fNcSPb6gzw7y+YA8QPlMz03oPI5DMrRiYuZZ+WenXS0QxO2W6/e4NVOI36xN7l+DTPY6bj7ZzorI8j9CKbIHAV8l+3GU0JKussWS9WPXPbh1xaFnxIY/k7z5/0zzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by VI3PR08MB877902.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 11:55:57 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:55:57 +0000
Message-ID: <5846bec4-a54f-4da7-b498-4995031cabfb@virtuozzo.com>
Date: Tue, 15 Dec 2026 12:55:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/6] migration: cut destination-side downtime on a big
 guest
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Philippe Mathieu-Daude <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261105172244.2804598-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR03CA0064.eurprd03.prod.outlook.com
 (2603:10a6:803:50::35) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|VI3PR08MB877902:EE_
X-MS-PublicTrafficType: Email
client-request-id: 062ddfe6-b1dd-43e1-a886-c2c1b2b4a0a8
request-id: ef145111-6b37-4563-06e2-08df5aa26124
X-MS-Office365-Filtering-Correlation-Id: ef145111-6b37-4563-06e2-08df5aa26124
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|4143699003|5023799004|56012099006|22082099003|18002099003|261026135527099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261026140227099003|261021135927099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: loH8d7swEbMwfuvGIW2qTBwQhlhri9XuaDxEYTAhoy4YHRIUE5NGW2clfVNMYtR7noMpfTcmOe/2cWpRqhRu/bKYzDfxnYg0dLnAgS04wS0seYKdo36X0yM+mr9gAgx/k6qB1bOVSn/m9HaBvrWum/ldldlRq/6C7fh1qHFjEbc/O6Z53R2szxGqeW1SEZKA73YHRDyljHBEsIf0tH691+E9Eq0LzOVYdcMC+nIlQ0qsztF8KJCm8mDas8SHUruxDmjnDqNT9dQR5zX3V4nROZ5SxJ2ocX7sfSIzIdorvzXCayHvnnTTLbe1LXO5o0AnzooPTmK5jjsmkhxb2qNxIYvKnk4yHmBbAxrk8NuxpfnegKKqYvooPBq3KpKxkk0SNI9qEdkrF9xpKUXqL516/y+KrblTMpSpBHYP12oftxgX4spYqfCysvBcWDOy6VLIew7vwahM7bi9LoiI1L/DMfgO/ZAnDsmDmCfGbGAH2B7PRjbboErzdQSrpmMK8v+Pmk9hX4WiZHiq9OwkY78WZNTzfOVRNq4RgSbQJQCsBhXV3BtYn2PxGJrFQsg/eX1+ZN0GJ7f3P1yrGucH8pI+GAvZ/2u2y6wWgsTBkhTqvog8vGzRwvvUZGs+Uulsb82H
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(4143699003)(5023799004)(56012099006)(22082099003)(18002099003)(261026135527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261021135927099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3dWVU9HS0owR2ltK0d0aTdTZHcrNVkzMEYyUW43VkMwdnFoNG13a0M3OFpH?=
 =?utf-8?B?dWJlYjBsNmE1cmVRTW8xSGtRSzVteXM5QWJvU05NcUNMeVY5MXRYL3ZFaGly?=
 =?utf-8?B?KzZHZFpEL2l5ZWNiY2NIajFTYmJhb1JON1RvMVE2SWtJREQvek1WemlFQWZN?=
 =?utf-8?B?amZjOExpOXVrei9rdHQ1K3hxNVdxdUhSdE1Fbmk4QWFNN0hoanY1WGJ6VDFL?=
 =?utf-8?B?UldNTE5qTVVDUWNRRExwcVY4blZJTXJkcWo4dURNSUY5RzlIeWZ3V3BFSDhK?=
 =?utf-8?B?Y24yNTdwZEFrNGJaR1dKL2xJTXhDbnZmeGVCTTJrV0hFMW1rRUFSMC9SK1lh?=
 =?utf-8?B?T2tLYlVFTk5vUzl4RERna0RXcmpRVmF3aTc1blhCS0xBZTB0MEFtckdndnNx?=
 =?utf-8?B?cnQrWTZPeWphQUtGSjh6UTNzZXQ2c3d0bkZZbjZ3MTJLNmxkbUZ6em1ld0du?=
 =?utf-8?B?YUNMQ3FHdHZBOHZxZ054Yml6QWRBRnpTamVKU1hZb2hkVzR2bDVpWi8wOE9V?=
 =?utf-8?B?QjBESnR6Zk5MTzFwUE96a0dJMy9naUUydWZ3WGQ3OHRkdUVVbUpob3M5NEhS?=
 =?utf-8?B?OU9rVU9uKzJneFk0YzRDVTZaUnJOTUZsb21mNXNZVWFhWWd6UVhiemNINTcz?=
 =?utf-8?B?VjJlYmRQc1EyNGREeDlSOFNFYnRpM0p3TGtPVUdUZFpXRjVvaStFd3ZlRGo1?=
 =?utf-8?B?aHp2SnhacGVZenNtTzBoSmJKalZwTThNMWhGbzJ1b1hRSFIzZXFwVU0rQXJ1?=
 =?utf-8?B?NCtpOEc1Q3J2Q3FqQk40TXVmMUZQSEtmRTBzOGhhWUlDY1o5anRwWlpremI2?=
 =?utf-8?B?Y3VlZ25uRFFJR1krR0NIb3BUai9jbkVzZzZpeFlyeTFDSkk5R212NDRvYTh1?=
 =?utf-8?B?ejdLWWtLVWdlbmx1SGZDK3FVNVFGT1gyR2VsdVVEQklkWHBmLzNqaHpuSXps?=
 =?utf-8?B?MlM1OUpVSHh2ZlZONkNuemRKMllxQ3ROOUJWR245bngxclhMRDJZdjlhU2JL?=
 =?utf-8?B?OXFiMDVUTXd6b3FCUURvU1pDbTlKRDRwTlFTWDA5NnRhUjN3QWVoY1FHN3FI?=
 =?utf-8?B?NzdwdWVGL3IwZEgwVXpEei9XanpRTlNtMENCeFY2ZlJZQ0FqN0NjbEwxTW5W?=
 =?utf-8?B?NzcrZGVOSUFGbld4MzJscnVwOEhOQkpsTDJjVW1sWTRCZnNRc0pEL21jV01R?=
 =?utf-8?B?Q1FUMndpT3VwVm4vRWd2YjcyaTkrMzZrSThab1hXKzlBOVpZbTZIb2RtTDE4?=
 =?utf-8?B?cWVibURKdG1WUWYzS3ZuWG5hQTkxWjhmU3phMi9Xek52Si9OeURmRVVKRkV3?=
 =?utf-8?B?WWJVNmw1U3pWV2M3cllEVVNBME45OElEcWthZjB5blVwYnEvWmllZVBWWDN3?=
 =?utf-8?B?NzhzS0hEQnczUE95dHZ1SXlPM1p1K1pVOWl5Sm5aVEgvVTdSa1RBYTEyQTFn?=
 =?utf-8?B?a0NmVXRhL3p2aVBuaEhzemhrY1ZvNUplRm5jbHJWWmdGc2JkSktWaFpnbWp2?=
 =?utf-8?B?d1lrQ3duZjBYNFNtL2wzSHZqT24rbFBOcGZSTkFoRWlkcUdBNm93aFZ4ZWJi?=
 =?utf-8?B?WlhJOXRyb1FBRmZTUVl4WWJlUHUxemloTVdUdGVQTEYyK0pwT0k1Nk9kbVFY?=
 =?utf-8?B?S3BjSjdPV1pnZFUxbHp5OWN3emcxQnk3a0t6VW9Kd3Z0cm9NQ3ZSTlBpejcx?=
 =?utf-8?B?YmJTOHZEbFpRMWNYQ2cyeU93U01MeHE3amhCZEdEdS9PMllCOGxpUWR6aUJo?=
 =?utf-8?B?TUJrQW15VDNXRWFnY2hjak1lWHIzN2c1YnpoMVh0ZTR5R3d5M09CQkNrVFJl?=
 =?utf-8?B?L2YveDZxM2FXZDNYL0JLYno3VHV2bnJUSGhaVDdnNzE1dXRKT3hOUVdtZ0cz?=
 =?utf-8?B?dmZJblFwa2lWcTF1Z3JHQ0hKZnhyem9kQUZGaERMMGVBb3p6VTZEVUZhazVJ?=
 =?utf-8?B?TjlENWlKZUppWkNKbHp1TmkzVlRiSWdhYmZXZVdaWGJQU01xY2dIM2tQNWtK?=
 =?utf-8?B?WWhUay9FOEdZdzV6eHRUVDJqUzd1aW5MWXVXZHNVSjUxVlphYXQ4K1ltMS9N?=
 =?utf-8?B?NDl6cEtzRjJ6RmJiQ0E4YXlRcG45akJwSFp0SWFYUCtHb0IzbWVRZGtYWVc5?=
 =?utf-8?B?aXNaRVU3MlRXK2tGaXlvK25IbVFtVGNZYWNZeHA5RU1pNDZOSVRCckZhRmd0?=
 =?utf-8?B?M2FpZzVKV0hEdlJHOEpha01PVFAvTDJqNnJBREgydzhOR25PQUlPQ3p3cjl3?=
 =?utf-8?B?a01XWUtMdGFYRkJWelB4b1FxWkYyeEs0dkNvQTNGZ3NSeWJHZm9hOVd4aTdh?=
 =?utf-8?B?cm8rNWFweW9zSWEzbjkyZkJucmVGSmJiUGY0RGtFUEJOV3dIM2h2amUvUXps?=
 =?utf-8?Q?ISAih478AGuxqcf68EizmRdqCRAhJJclwI6rV6aHovbfy?=
X-MS-Exchange-AntiSpam-MessageData-1: 5mKp/0aLNS2XDw==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef145111-6b37-4563-06e2-08df5aa26124
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:55:57.2211 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EzjFmv/m+5Uuq84haY61Z2cnwJh58+Zg9tfj3WkgZ0wMYVnUGGwY5/20STZYBvE2Czx0LeySVT/w38IeouJA5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB877902
Received-SPF: pass client-ip=2a01:111:f403:c200::3;
 envelope-from=den@virtuozzo.com;
 helo=DU2PR03CU002.outbound.protection.outlook.com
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

On 11/5/26 18:22, Denis V. Lunev wrote:
> v1 deferred the Hyper-V SynIC post_load so that it stopped forcing a
> flatview rebuild per vCPU. Measuring it showed the rebuild itself was
> the larger target: most of it is building the dispatch tree, which
> nothing translates through until a vCPU runs. Patches 1 to 3 stop
> building trees until the machine is about to run, for machine creation
> and an incoming stream alike. Patches 4 to 6 are v1 reworked after
> Peter's review: a device gets a separate post_load_mr_update callback
> which only maps or unmaps its regions, and a load batches those calls
> into one memory transaction after the device state has been read and
> before the guest can start.
>
> The split is a correctness fix, not only an API change. v1 deferred the
> whole SynIC post_load, including the control bit VMBus reads in its own
> post_load to decide whether a SINT route gets a GSI. With a vmbus-bridge
> the destination would create the route without one, and the guest would
> get no further VMBus interrupts. Patch 5 separates state from mapping,
> patch 6 batches only the mapping.
>
> The batch spans the whole load rather than one device, the alternative
> Chuang's series and the ToDo item point towards: a remap which repeats
> per vCPU sits in a per-vCPU section, so per-device batching would still
> rebuild once per vCPU. Unlike that series, the stream is not loaded
> inside the transaction: only callbacks which by contract resolve nothing
> share it, so no loader sees a stale view.
>
> Measured on a 24-core EPYC 7443P restoring a captured stream of a
> Windows Server 2022 guest, median of three interleaved rounds. The
> metric is the sum of vmstate_downtime_load over the non-iterable
> sections plus everything deferred past the last section, so work moved
> to the end is not mistaken for work removed:
>
>                         64 vCPU, 65 ports    4 vCPU, 16 ports
>   upstream                    175 ms              25 ms
>   after patch 3                50 ms              10 ms
>   after patch 6                29 ms               9 ms
>
> Patch 3 helps every guest; its saving tracks device count. Patch 6
> scales with vCPUs: 21 ms on the large guest, 1 ms on the small one.
> Both guests map only the SynIC message page; one which also maps the
> event page saves about twice as much.
>
> Patches 1 to 3 rest on no vCPU having run, so only the thread creating
> the machine or loading the stream, under the BQL, can reach a view
> without a tree; building one asserts the BQL. Postcopy starts the guest
> through vm_prepare_start() like any other start.
>
> Tested on x86_64 with make check-unit, check-qtest-x86_64 and
> migration-test --full under KVM and forced onto TCG, where the subpage
> path runs; both include the postcopy cases. A guest which programs the
> SynIC from its boot sector comes back from save and restore with both
> pages mapped where they were.
>
> v1: https://lore.kernel.org/qemu-devel/20260911142345.3999518-1-den@openvz.org/
> Chuang Xu: https://lore.kernel.org/r/20230317081904.24389-1-xuchuangxclwt@bytedance.com
> ToDo: https://wiki.qemu.org/ToDo/LiveMigration#Optimize_memory_updates_for_non-iterative_vmstates
>
> Changes in v2:
>  - added patches 1 to 3, the dispatch-tree work; the batch runs inside
>    the window patch 3 opens
>  - post_load_deferrable replaced by post_load_mr_update, a callback for
>    region updates only (Peter)
>  - SynIC post_load split, patch 5, so VMBus still sees the SynIC state
>  - postcopy covered: the batch is made in the POSTCOPY_RUN handler
>    before the bottom half which starts the guest is scheduled (Peter);
>    the listen thread is not batched
>  - snapshot and xen loads batched the same way, COLO checkpoints not
>    (Peter)
>  - the callback cannot fail; the abort on a failing hook is gone (Peter)
>  - documentation says the batch is one transaction and a lookup during
>    it sees the old topology (Peter)
>  - APIC example dropped; the new callback cannot carry cross-thread work
>
> CC: Peter Xu <peterx@redhat.com>
> CC: Fabiano Rosas <farosas@suse.de>
> CC: Paolo Bonzini <pbonzini@redhat.com>
> CC: Philippe Mathieu-Daude <philmd@oss.qualcomm.com>
> CC: Zhao Liu <zhao1.liu@intel.com>
> CC: Marcelo Tosatti <mtosatti@redhat.com>
> CC: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>
> Signed-off-by: Denis V. Lunev <den@virtuozzo.com>
>
> Denis V. Lunev (6):
>   memory: publish a dispatch tree only once it is complete
>   physmem: pass the FlatView to address_space_translate_internal
>   memory: stop building dispatch trees before the machine runs
>   migration: add post_load_mr_update to batch region remaps on load
>   hw/hyperv: split the SynIC page mapping from its state update
>   target/i386: batch the Hyper-V SynIC page remaps on load
>
>  hw/hyperv/hyperv.c            |  70 ++++++++++++++------
>  include/hw/hyperv/hyperv.h    |   3 +
>  include/migration/vmstate.h   |  30 +++++++++
>  include/system/memory.h       |  19 ++++++
>  migration/savevm.c            |  22 +++++++
>  migration/vmstate.c           |  50 ++++++++++++++
>  system/memory-internal.h      |  17 ++---
>  system/memory.c               | 119 +++++++++++++++++++++++++++++++---
>  system/physmem.c              |  78 +++++++++++++++-------
>  system/runstate.c             |   3 +
>  system/trace-events           |   1 +
>  target/i386/kvm/hyperv-stub.c |   8 +++
>  target/i386/kvm/hyperv.c      |  16 ++++-
>  target/i386/kvm/hyperv.h      |   2 +
>  target/i386/machine.c         |   8 ++-
>  tests/unit/test-vmstate.c     | 109 +++++++++++++++++++++++++++++++
>  16 files changed, 489 insertions(+), 66 deletions(-)
>
ping

