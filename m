Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CA2606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=bLjfVz4D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeU7H-0006kV-4F; Fri, 18 Dec 2026 04:19:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xeU7D-0006jo-P3; Fri, 18 Dec 2026 04:19:05 -0500
Received: from mail-japaneastazolkn190130003.outbound.protection.outlook.com
 ([2a01:111:f403:d405::3] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xeU7B-0004IF-Nj; Fri, 18 Dec 2026 04:19:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nbJoLCbqKGZaZaN01mZW3du2Qwa7Wy/cqCN/PIKRRrMgKhUVaNV4to8IqJIC/w3utFFPx9P9STSrg1zAjSiscVCLcD+XDvLjRQLiXd6L2TSU7/Nn025yr5EphRsm3iV26xP0U8z9Nw9sMjItHiVSxmJhu+Afx6r8JHgflrwjoMtAggOf1UH7+wnyWjnpw7kTXc9SKblf0RPFSV6DFQpiniYgDZvD4mSJ7xW65qY8llJIiZVpGEpTdTV9dD3k4+CnAFUWp/4PKHUN9W6+QVSCcS1wckviMA5+E3VUMNHD1dmbbYP+8gZ1Kskoh3nxdwK4FYrcIdw/kiJBarxKFRhegQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cu+KL1X57h/edYnHcjQofImSfdCbVn/hfNqNDpGLN6Y=;
 b=JsdNB62fCEoWchSffmzQ3rLecBMgY4OQkoIObymlCMyETz9El/v2blh6ByA0fmCDRz1Q02Dx/8bwk/x4O8CPMnA3NsvyEGYHX/LROUULtL0606Q7QbzP9IQPyZ71Nvw7j/rO/2HvxqFmtqxWVXM2nfoPG7rOOAeRxfK1sdmgiDgW2CH6vLejtzyKvBXmKXTEqoAF1RfW08M3BY95q71rxOzozAE0OHBB0vJU1UUYs2Azaf3GLN221Hq+TKRe6g/G70QOntm8gUvR1WnmFHdqEm4VdBedaXZ+ubfOccPr+obPFe08qZrrQs5Z+j2WGSmLOobr9qUAuWEYYUCjcKCO0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cu+KL1X57h/edYnHcjQofImSfdCbVn/hfNqNDpGLN6Y=;
 b=bLjfVz4D9criMhOA4PNHhoaiA1vhRML1ueMnQWe5TDxzuBrJZ0oECCfiMFLX1D7iPoXD2b2JGB1mlsj1IpDofPNh5kHtm9FT8zV9mlcKtXsSnNHXeUbJVBKxbfM7efhJIFtoNe2e3O1CgMPC+171nZH255tLH6pM1/RjdoUyqoiQBSoKmBvxzRwTDlu9V5iCqWPCKAtG3fYj4az9xU9Y3yxsQW/L6vt7T1YkOuUS5MrltHo9I7owoQbR7dbpn/1FTvLQgXhhMG0H1WMqrqaTF+OsHo3G4s9pKKpletgx1IUlv+bFWiNcemJaho+CxpvM+z9MKEt+jFo+sQRpNty4XQ==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by TY2PPF73CE2D68A.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 09:18:54 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 09:18:54 +0000
Message-ID: <TYZPR04MB74917DC77BB15F217F949408F35C2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Fri, 18 Dec 2026 17:18:47 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] tests/tcg/riscv64: add zibi extension tests
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 hongzhibo@bytedance.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
 <20261217204855.14749-3-daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261217204855.14749-3-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SGAP274CA0006.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::18)
 To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <569b0b2a-7e63-42e1-8266-d11242d33994@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|TY2PPF73CE2D68A:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6a922e7a-fbca-4a13-b836-ae7a690f098c
request-id: d79ced7a-6021-4dc0-dce7-08df5ce7ef41
X-MS-Office365-Filtering-Correlation-Id: d79ced7a-6021-4dc0-dce7-08df5ce7ef41
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|55001999006|19101099003|25010399006|4140399003|41001999006|51005399006|23021999003|19110799012|24121999003|22091999003|8060799015|15080799012|6090799003|5072599009|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?N2d2OUNmRndnR3d4NDdrbkU2RDdVdlhoeStkRDJlUWZ6U3hJV085WkNTWU5M?=
 =?utf-8?B?MWlqUHdPT1FML3ZVcDdGaEoxSXhYdmdvR1RDYXB1dEhRd3U1MERuTXNRaEFi?=
 =?utf-8?B?L2gwUjYyOWQ0aTU1R0hwOWg0a3Z3RStRUGoxK3Z5aU1mMnQwQ0xNaExLNDdx?=
 =?utf-8?B?UlJEYXJsdTJYVTVNSFhFcjc3UWZFMjV6T0gyd2U3YUxwV0ZEakVmY3RLK0tv?=
 =?utf-8?B?MEFNdGpuVkE4YXVJd0FYNmZUeUIwU2RkSEsvYVlqRDdiZ25uWUg0R1oyY2dj?=
 =?utf-8?B?WmRHSkN3NVFBSFNKemNDbEk3ckpLV2xJZExMb2hkeDNDc3BBR0lGT3VhVlhC?=
 =?utf-8?B?Rlo4ank3K0NROXo5MC9Jc0dnS2Eva3BISk1lVFQreS9HVCs0TlhFeVdDbzZN?=
 =?utf-8?B?K2dvMmhaWWwwZng1Yzh3VDFiNnRwY05DUStjRUNGaVRiNS9SSWFUOXlFTnNa?=
 =?utf-8?B?SFByQW1yWmorMjhiUE4wRERTT1FWUWNmRXB0cGQzZ3g5VW5BdVpWbkEyMmJs?=
 =?utf-8?B?WmUxU0hRaG14YTNScXJIeVJIQ0JmZ0IrbTI2Nm5lMnFmNTBBWXFkdDE5Mjcv?=
 =?utf-8?B?anBQY09qc2thWXN4L0t3RkxCQ2ZPZDk4ZlVKWVI0d2RtcGlkTzNRd2prOURZ?=
 =?utf-8?B?bVBPWjBrbVFEN1JTSW1yVjJTQStPZ1pXQkpNUitJekNMRGh4S2VxamtTb0RZ?=
 =?utf-8?B?b29JdVZyWHVUWHpRSzVZdmN2NEkrK2R0NDd6YllySFBiVnp4TkwydFNlRlRs?=
 =?utf-8?B?R1pTREhCN0U1L1dmTHlLR1VpVXNiRjBDYXIwbW1qZklnQmhrMDhFRVFHQnFC?=
 =?utf-8?B?bXRtajdmSFdpQ2hKZnhqaFlHVDhTbkdkcjJFa3BlUWtVRExYWXFHZnlqaGNN?=
 =?utf-8?B?Vi9CdWQxdGwrL2VXcktzVk9VdU93WldSZElGb00rbUtQVlJoZWZndnM1QzI3?=
 =?utf-8?B?a2FQUWNwZi95SXVPYXFOZmRpMnlNVGw2eUtqT2gxbTlCVkU2OTNoL2trekwz?=
 =?utf-8?B?ZnFWK2hqUjB2MzFYUFFLb3BHTUJHMTA3eElUejBoT1dGSW1yamNHSkdjYnNz?=
 =?utf-8?B?WEFJUDUxcjJjV0lBTDErMFFkRGc2ZDVmaUdNUzBwU1NWRWtKd09NOTh6dU5C?=
 =?utf-8?B?NEJqanI1MnlVOGN5Tjd6M3pFVm4xUVE5YUZCWExVQlNCODQramZkYUE5d04y?=
 =?utf-8?B?bU8vZWtNejVNM1NDcEc5N09VYXNzZHNLbDFtRC9qTW9JMHdyQm03ZGJGamxL?=
 =?utf-8?B?bXI5Y1dZSGdJNWdXR1NOYVhaSU45MjVGdjFFTHBOM0NyQy9MTVMyWlRaMDF2?=
 =?utf-8?B?RHJSYng3bXBWS3RmTjJmS1hldlFlOW9uSHRnMUZPK1FTRG9HbVUzVDdSVklW?=
 =?utf-8?B?WTY1YnZORnY1SFZYbGVwQkJDZXU5aHYweFQ2V1hTaDNaNFR2OWpUSkVXd0pN?=
 =?utf-8?B?S0dNZGE5bkFITC80aFJqSHdCZWthcmloWndGS2ZnPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vk9jL0tXVElHeHVZZXF0OTdOUGF1MWQ5VkVOMVM3Q2laTEh0NzB4b2FBN3hQ?=
 =?utf-8?B?dkdXb2Z4VXViM2pqLzJsZmgwcW1VRHFKY2dLT0V1T3J4ZVlDRCtWL3hGUE9J?=
 =?utf-8?B?TmhWd0U5UW44OUtUYm1oeFVqNWFlaUY2ZXI3MFkzZzJxSEdHZ1FyWWtzNGFE?=
 =?utf-8?B?MVhIWkg3V0hCK1hNbGhZalRSckZHTVlCZG0rQjgrRTdqMHUxQnlHbTI5cklv?=
 =?utf-8?B?VFVCNWdOWE9iYTR6NElvb3pxQXNCREFSdXl3VHRUS3ZkRlhGZVZwUEV6K3Vh?=
 =?utf-8?B?OWlodzIvZnM4eitCdnFhSTU5RGJISmV6RkxFRDhFaWV4V0RpM2pxdUZMSzZU?=
 =?utf-8?B?QSs0Z1Z2YVBBQmt2RFd5bGhYL25BaGszM292c2hUZmIvb0IvZG9icHRRazQv?=
 =?utf-8?B?Mk45Z1RDYlRwbFBjM3lGTXloUmJBeTZQRUZrVDQwL1lMbC84bVk1Q05QNUZt?=
 =?utf-8?B?UVJKQmp6c0lsanVWR0U5Z2dEVm4waTc0UU1jVFpSWDNUNzFnSElQVUMydnA5?=
 =?utf-8?B?dXB3THBqK3BVbVdOcml5azJWY21XMWl6YitDN2x5NmpVSENoYlUzT3FtSThT?=
 =?utf-8?B?RFFxV3JaWXlhN2tieFVERkVzd2dvNG9heXVlUWx6cjJybUN4RG55bDh1dlVW?=
 =?utf-8?B?V3h6Nyt2amRtU1UyVno1OU5kUG0yMDQ1d2k3YTRmbHFRYTM3ZWlTNUtXdzZY?=
 =?utf-8?B?MUhLY2NWcmloNVNkcS9EZ1lsNGdzV2FadXY2R3pHeldQcHBtNWI2UE5kQXRX?=
 =?utf-8?B?eFhUaE5HZmJWQk5XYkIvTlZXOHp2OHZybkZMVDBoNjhzOU1nWTBUU1ZsTDk0?=
 =?utf-8?B?aG5UdHZCeTdCY2syMFREWkhhU3F6K1huell1L0FjZWRDS2VrZlRtWE1uNnhy?=
 =?utf-8?B?c1ZYbFRENnpvQUtIczRPblo4cndtdmVpdWZBb0lzWEk3aGt3WnFIbU5vUzI2?=
 =?utf-8?B?VUJiLzZpZzJuTnFkb1BYTWNaSTRkVXg0bE9YZ01rOGM4dkNUU0d4Zm91RlEy?=
 =?utf-8?B?ZklwVWk3K2dyR0luNWdBVlFSR1UzeUIyMkJCWVBRL204Z3RtNGZuN2JSeXJH?=
 =?utf-8?B?TGxrUjRPeEg4OWVzVmdRSm5wNWNHTERLb2hGdDN0RXR0MithdVVmajNLaEts?=
 =?utf-8?B?MG10K29qK2JHQkV5S2NpQ0YrQUx5aHFtRmNWZ1psZlF3WHROTVg5WFdQRlZm?=
 =?utf-8?B?VHQ1ZHphcXA1OSt4Ui9zclZ1WmhFUGpIV1pUbDdHZ1ZhNjROMUJZNjVlZWFT?=
 =?utf-8?B?bmtSMVdEMDRiWlplYzRpOUx1aUJYN081bnA5ZDRnV1lzb1c4SDZzUHRmRGxT?=
 =?utf-8?B?M2tscWVPVmNVN0J6WHdmdW5taDBXam5PVVVNR3dabDBLSEdEcmsvbXdBZDh6?=
 =?utf-8?B?bThUTXhEVHNXNTM1V1RITmcrT1FwZzFBY0tQTHhzaXZVa0xiNnFLc0FsZ3Fp?=
 =?utf-8?B?K0wrNkRhMzFKYXF4R016SitVQ0l0ZHdPRERNeDBndXpYMHl4S2FYVWZmTE1V?=
 =?utf-8?B?ZTR4YlVoSTl3QjlmTUYrUmNCdXlTNHRQTjJBOGFXQzNoL3hEZWpTdzRJdGpM?=
 =?utf-8?B?ZGtEMDI5Qm9UVHZJam1FUFdZTEdNQVNmakE3bWNoYVBVY3Q2UDZubERxd0Uy?=
 =?utf-8?B?TmI1aE9GTVQ1STRab1NycEc3TXlXYlpXOTF6SzNFZUhhbjl2aGR2UFdkbnpp?=
 =?utf-8?B?WVpuVHZGUW1SVEN6enRKbU9Yck1YVCsxSG1SSkJBWkZ2RFU1V2thQXc2VjlV?=
 =?utf-8?B?eUdPUXh6OXVBZlNHTVVTZmZidloyTkpnSm0rTDY1RDZXRThsbkM1dTFPaS9j?=
 =?utf-8?B?N2V4bDZlM2ttbDJhV3oxRDJIY3I0REFTS0E1L1VocnYyRWI4NEZaV1hiV2RD?=
 =?utf-8?Q?2fWrhU4uwlymE?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d79ced7a-6021-4dc0-dce7-08df5ce7ef41
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:18:54.4267 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF73CE2D68A
Received-SPF: pass client-ip=2a01:111:f403:d405::3;
 envelope-from=nutty.liu@hotmail.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 4:48 AM, Daniel Henrique Barboza wrote:
> Add a simple riscv64 test for 'beqi' and 'bnei', both added in the zibi
> extension.
>
> Note that we're having to emit them via .word directives since toolchain
> support for it isn't available in distros yet.
>
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   tests/tcg/riscv64/system/meson.build |  5 +++
>   tests/tcg/riscv64/test-zibi.S        | 61 ++++++++++++++++++++++++++++
>   2 files changed, 66 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-zibi.S
>
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a..5c4d4fe8d1 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests += {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
>     },
> +
> +  'test-zibi.S': {
> +    'cflags': cflags + ['-march=rv64gcv'],
> +    'qemu_args': ['-cpu', 'rv64,zibi=on', qemu_args],
> +  },
>   }
>   
>   if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-zibi.S b/tests/tcg/riscv64/test-zibi.S
> new file mode 100644
> index 0000000000..13f7908312
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zibi.S
> @@ -0,0 +1,61 @@
> +/*
> + * RISC-V zibi extension tests.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +	.option norvc
> +	.text
> +
> +	.global _start
> +
> +_start:
> +	lla	t0, trap
> +	csrw	mtvec, t0
> +
> +	li	s0, 7
> +
> +	/*
> +	 * This is "beqi s0, 7, 12".  "12" is a 3 insn offset,
> +	 * i.e. the "_continue" label (we need to count the
> +	 * current insn too).
> +	 */
> +	.word 0x00742663
> +	li	a0, 1
> +	j	_exit
> +
> +_continue:
> +	/*
> +	 * This is "bnei s0, 5, 12".  Likewise, "12" is a 3
> +	 * insn offset, i.e. the "_pass" label.
> +	 */
> +	.word 0x00543663
> +	li	a0, 1
> +	j	_exit
> +
> +_pass:
> +	li	a0, 0
> +	j	_exit
> +
> +trap:
> +	# Any trap is a fail code 1
> +	li	a0, 1
> +
> +/* Exit through the semihosting SYS_EXIT_EXTENDED call with a0 as the code. */
> +_exit:
> +	la	a1, semiargs
> +	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	8
> +semiargs:
> +	.space	16

