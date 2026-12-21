Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE2F606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=W2F+EHAo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZkg-0006bG-18; Mon, 21 Dec 2026 04:32:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xfZkR-0006aI-RP; Mon, 21 Dec 2026 04:32:06 -0500
Received: from mail-koreacentralazolkn190130003.outbound.protection.outlook.com
 ([2a01:111:f403:d40f::3] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xfZkO-0005fS-90; Mon, 21 Dec 2026 04:32:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W3EtLjNGspMjXvQIEsShJsuXKYz6nm5CNvPhaX2Z+gZTGXQZHlOuILjR3/7nbHGCKX8tcfmXWkW78q4IBXIgso0yjr6sa+bHrxuK99kjU/gzJWHMR5GBBV7daSYyR+/pnBIuc6uemHnvbugJqoPl7y91RSmpqNxoaR5t+cD5jH8QzC2TACgyweY20R8LJrUgPK83GNaiVGM4gIm/KX16/H3unjfQ2WFwUc5a/ZynzJxQP2TQ4K8azH78SsHmiTaad4ZZZnp/TTtnJiAg+YejoiDUpEOydo7qo96SKI6uVd4HPplf7WYgsY0Q9PpEPEzWXs6vNLXQ1QZbmyJbmt441g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a4fiL3uB/zorIUat5ynEx1T3xrIxIT4oLimwWPmSTtw=;
 b=yS3MmWYHfxSTBX8clCV7HJ5fcSItQA31NzAl8sYjk0oA5LysFpqf+idhlAQZF4dQL2n7+FbSiRlka7rcq+7h9WpgQGH7eXyloE2vNJ8iE6a/VXfxPWdNMZu6zXv00HX4zElqPriYH6PmKQKbWD/VhKlwz5Df8T82IF4gb2nNj7ul/OfXZY04GhTyalYWFDl8BFVsza1hZvZIhWFWAH4mgL6mohWOkIoYibZRKA+ZhxibXpBM0yOOzkd+VtwDnPFJQjizJLb0VZolqKAHF2nLmL5vtGHAHePU2Tztjnw1tEVdvXeGn8gpzUUfWdoKd5MlmtvloJBDmYFmtOPoOz4XAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a4fiL3uB/zorIUat5ynEx1T3xrIxIT4oLimwWPmSTtw=;
 b=W2F+EHAopp3CnsgG+V2n5z+QW+MSG5zwjL0teUs/Y7ej/bTv8W8VHEi+eEtHtbNW/NCpLaKjn562kN4ANo1p+sbyORc91pyiRQerTcSmuyAn3re/tkisUY6HPJXfSF7yzCyV7GdnsAUMV/8yA/Estg/tuevcj6lwWHUlMC8MO3UpWdpEZPauC7P8vY6p0teBEque3ylze7DhYT5KWo32EjXPAlsTjajf28ah1M6TcEqf4kUkj0ezWMDs8cTBRZmGr53pXEfHrLF3+YcQfKyRa0OBqSeXtz4fxBqhWtATV240w/Km2TZDjGDjQqYmZJ8QL411VGEFH2A2SXupcJ8tsQ==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by PUZPR04MB6246.apcprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 09:31:51 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:31:51 +0000
Message-ID: <TYZPR04MB74910ACA0BCE06508BA8FDC3F3592@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Mon, 21 Dec 2026 17:31:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] hw/riscv/iommu: Fix MSI translation for debug
 requests
To: Zephyr Li <fritchleybohrer@gmail.com>, Palmer Dabbelt
 <palmer@dabbelt.com>, Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org
References: <20261221034616.383731-1-fritchleybohrer@gmail.com>
 <20261221034616.383731-3-fritchleybohrer@gmail.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261221034616.383731-3-fritchleybohrer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0021.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::12) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <f79b4812-0df4-421f-be95-4d8a8b4815da@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|PUZPR04MB6246:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc238693-26e4-4770-a760-85d12554bad3
request-id: c246331a-b53f-4d0b-3c7b-08df5f453d97
X-MS-Office365-Filtering-Correlation-Id: c246331a-b53f-4d0b-3c7b-08df5f453d97
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|23021999003|25010399006|4140399003|19101099003|15080799012|55001999006|5072599009|12121999013|6090799003|24121999003|22091999003|41001999006|12091999003|40105399003|52005399003|10035399007|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?eVZPaHoxek1PelpUZmIwUUREcXhxbXRpQUZLdk1zM0NlbDdWdE9NQkswY3Vj?=
 =?utf-8?B?c3hRTmRBaUJuU3NDTFNwanczTDZwVnFHSWV2akN1Ykl2S1I2b3pYcnFVZ0JS?=
 =?utf-8?B?c0k1Q2l1QUxCSmpucmZGRm9kWGFuYndDVkNraFdNVEJLaVdHdXR5aFVuWkpv?=
 =?utf-8?B?SEVGN0NPU2lCU3Z6ZzBnOUovSVAvbmc0VWVaMVduZ3hQdHBhNnRjMnZONERj?=
 =?utf-8?B?ZFhGWjBra0gvUTl3WHNCZjZ1SEtPc0tsRDJlZ1d1L0VGUy9NS1JIbjVqTjhq?=
 =?utf-8?B?ZUJHSzdIRFlsQkw4NUppNkozQ3F6TStNVHovWDlNY0R5S1dPbWdQaUhnRnZ3?=
 =?utf-8?B?L08wWjlPb3E2dDZSNjZhRUxNK3hwSkdDNmVleTV0Y3g2MklSWGpxeFpxaUVE?=
 =?utf-8?B?R1gxMmNqdW9TNmhZOVZBREJhRkNzSmZHbHV0bmtQdzFjVFRqdVN2UUFXZDBC?=
 =?utf-8?B?UTN6cmRXb2F0cCtzRGxFaUpaZmdybHA3cm5SQzFHOVhWMlArWGhJVVBLYUsz?=
 =?utf-8?B?V00vQUQ1NFh6bVBYOUxLeEVYVDI3dnhGT1J6TDdCU3VRK3VpelAzelhlbDhC?=
 =?utf-8?B?NTlWdHdSVFZZRkgva3NTaVR4MWJiM0VjR1BQazlSc2ExSm9POW9IWDZNcitK?=
 =?utf-8?B?UVJDVWhBbVBsRTBtUW5qc1VQRGFTWVo5WnI5dHJQSzEzOGpSREFiSVZOMlNU?=
 =?utf-8?B?OG1sWFlPSzRYc2Z4Qnkzb1B4d05iaUh0YThORVlkWGkycTgwbHlQZm16SGlM?=
 =?utf-8?B?S0ZZb0VDbkZNRllBODAxeFBILzNOaEkwaFQ2ZHdIeWZnYytyNVIrMjJUTGFZ?=
 =?utf-8?B?TWMvWlU3ZHhGNlFVbGFIVWF4VXBYVmx5MytycU5sZW5ycGxNaU9lOElIT2lH?=
 =?utf-8?B?d0Y0RDVvR0FvMjVFcDltcTd4QkRidkZta2FlUlJSbjlrTDgzaVFqMTVGT3pM?=
 =?utf-8?B?cGdtQ0hPUkhJS1RxY2IzQmIwVk95MVZsd1hpMytHeXpGcHY3WjBEWHdqellY?=
 =?utf-8?B?SXdxbmhjSFNaSWdtTWRZZFY1SWNEMnhvcFo3VFFIYy9YMWMrUEg0ZHIvUTNG?=
 =?utf-8?B?NHB2TmpaVC9vMUIzdHc5TmdMUHhIMWRHMGZrVXBid1NsN3czdGJPYlMxcHYx?=
 =?utf-8?B?Y1lwc2FwRVFsSCtDMjlYSVpQRnFGZzdkVjdpZC9kemtlQzdzUG05dSs4VUVY?=
 =?utf-8?B?ejFCUG1ramxmWExCYVl1eVVtV1AreXhGSDI4eDk2SlJhOElxaEdDOGdrOWFE?=
 =?utf-8?B?RHZrV2hwMXd2eFRwMzErUUVjbFFxZWZ3M1VTRVFYRCtDcGcyWkh4K1daaEhB?=
 =?utf-8?B?c2VsRWx6MlBYWGU4Rkp6TXNQTTBlS0JtdXBselFLWUNpalcxbG14Q2sxalpI?=
 =?utf-8?B?a3Vtd1d3Q09CclJOdm0yV29kcC9pNWkwZzAzRW44ekQ2QXhqOG1MeHBpREhY?=
 =?utf-8?B?MURNQlFXOWRZVHpTTURXMVNqK3ZJMWR0cE4vKzZtQUM1L1h2bERxNkpCWGhS?=
 =?utf-8?B?MS9FRU1JR3pBdFVvYXF3VEJLYmliK0dTNkFXcS93MDd6RndEcGk4YXJYTURE?=
 =?utf-8?B?c3ZTdz09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vk5lcW5PZUMrZDlXV1pNa3YwOEliR0lDOEhvaVlsK3NmaitLQ0pGUnZrNGt6?=
 =?utf-8?B?MlM2ZUVpdXNqYXZkdENaU2EwWEZnY2NQblVya3UvZklOQTZWVFVab3A3ZWpk?=
 =?utf-8?B?TjQwdWpLSFA4SlpRL2V0aFlrVUtMMG1SMkNadEdDSk5YNzRDY29hNVMyUk1z?=
 =?utf-8?B?cERnMGRNYlltcFFxQnpDdGxOMThudDBGYTdEZnI3YnVTd3kzb3RSNFZLZFNV?=
 =?utf-8?B?ZW9pd0Voam9hN2VYY1dkYWRURkQva0xrbkFDRXlxYnB1dEJkZis5U3VWaXNu?=
 =?utf-8?B?eUNUREtxQ3htUzZGWGZTdnlzc2dBVDFQeitiQnRaQU5hQXk0UElraWlCQWFM?=
 =?utf-8?B?dnJQUTI4clN4RDU3WjhQNWxyVHNEbnpFQmZBVmN2SWNvRGJFL3pMWXlDay9E?=
 =?utf-8?B?QTNJd2tHcm83WVZPMkFkVTJjTEpvVS9rNEZBdzhPZVlNVEFSb3M5aVR5N1RT?=
 =?utf-8?B?ZkMrVFF1Vm1aV05ZM2k0Q2czWGdSSkp5eGNodXdtL00xanBLSUhXOVlYUjlO?=
 =?utf-8?B?Rk9pZllWMEhRK3pxVUptRURGTlY5RXdzaWZuc1AyV1NvUGtvVm1hcFFqL0I2?=
 =?utf-8?B?M0lxL1JSVjFla2Ivd2F2ZzM4bzlGQTVRVWJ4aFpGT0UrZS9DMW9vNUZ6eGZs?=
 =?utf-8?B?SXpHWk53ZUlvWnIvVGU4QUgxZFk3c2VMQnlxRVNrVWdQeEtuMEFmYUQ5NEFR?=
 =?utf-8?B?ZXBZVWtacG5ncVNYM1FYNUlVcTFLeDBrc25kTnlIT2w4M2VnMDdLdDQ2TXAv?=
 =?utf-8?B?Q3FkZ2JaaGx6SEh2aU85MXlDYWFFNWlOdTVLUmRhekZwYjRpM3dBdVJ1UUhy?=
 =?utf-8?B?WjhjWHFQcnh1Z0p5VTloZXRGZjJwWDB4dXY4WkF4VTRRUnZObEl3Vk1sQjZj?=
 =?utf-8?B?ZFpNd2RiNGMvSGJ2QmY1MjYwT3p5b3dUbEtJOUJEZnVsODFkNVU2WVlOZVda?=
 =?utf-8?B?Y2lxSitUQ2lJTDVtVE9hd3g0VDM0Y1hWL1B1Wmd4c0lqbmwrZjIxb00yYmFp?=
 =?utf-8?B?YlRlcy9HeloxS2JKWkhyQUxHcVdnVVVMUUhJSHFjWFdBNS9lRkpCUDVMU2Zm?=
 =?utf-8?B?R25KT2FJeTd3SmtaTXVrMjNZQzJpWnNmR2srM1JJNHZUWlhCWVhhVHNYMy94?=
 =?utf-8?B?dEVmeHJKNkx0amw5eEhGMkVObG1mRWpWOU9mY0pGWGdDVjFlLzhIb1grTmVD?=
 =?utf-8?B?ZU91bHFGYlNMRjg2VnpMekp3SU9pbmg0N3BMQ21XVExrc0pTRGoyYkpFelI0?=
 =?utf-8?B?VTVIL1krMTdGeWxVZkpsUDkwOUp6Njk0aUc1VHFVbGNtbFo0QjNaaHRyNHNl?=
 =?utf-8?B?dzlpMUpxYnlnb3FzL08yaXlZOHB3YitXaTN6RnJsWVMxKzBKZ0w3SVZ2MGJj?=
 =?utf-8?B?Ylh6dEZTMHZVejZscjNMSHNwZFh6K3htMktld3Nhekl4dnYxa0hDVE5DUTBZ?=
 =?utf-8?B?eE5kTU4ySXVRaUtaTmptVFRpelV4a1M0MGs1Y1FtdGtlak9ZWTlSMDlqMFBm?=
 =?utf-8?B?Q0hpUTJtKyttdWNnazVINTBrc1Y2b1I1ZiswS1RHQUZ4d0g5NllXZWZNVjEr?=
 =?utf-8?B?a2pINmU2M1hET3FnTnpUU3ZPKzUxMXdtOGhPeDFwTE5QNTlCVkcwZDJHcUpr?=
 =?utf-8?B?bXl2RW41enFuZmRlbEVBM0FHYzlqREV1a0ViWnpZeGZjemV0VGJaRzlKZ3ds?=
 =?utf-8?B?MW1Cem1wUE0yZFVxTzA4Qi9oeVhjRzB2N2NwcHFpNzRKS1JvQmc2amVSRkJK?=
 =?utf-8?B?QTlIRjAzc2MxNVhYTXB3T3ZQdkdNaHVVV2daNkp2UFMvRmhNVHhkTVZONVJB?=
 =?utf-8?B?SWlOdWp6R1k4cERrRmRDQ3g0VWFlRElwUzdFNG9Xam5qcnRjVGxNTXRUekxO?=
 =?utf-8?Q?FzzATtuKrKv7a?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c246331a-b53f-4d0b-3c7b-08df5f453d97
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:51.5278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR04MB6246
Received-SPF: pass client-ip=2a01:111:f403:d40f::3;
 envelope-from=nutty.liu@hotmail.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/2026 11:46 AM, Zephyr Li wrote:
> Register-based debug translation requests do not correctly handle
> addresses matching virtual interrupt files.
>
> According to the RISC-V IOMMU specification, debug translation must
> return the translated physical page number for valid Basic MSI PTEs
> and report transaction type disallowed (cause 260) for valid MRIF MSI
> PTEs.
>
> Reuse the MSI PTE fetching helper to resolve debug translations
> without delivering an interrupt. Bypass the IOTLB lookup for debug
> requests when MSI address translation is enabled, as cached DMA
> translations lack the GPA needed for MSI address matching.
>
> Add qtest coverage for G-stage-only and nested translation modes, both
> NW settings, and debug requests following DMA reads that populate the
> IOTLB. Verify that debug translation does not modify the MRIF or
> deliver an MSI.
>
> Fixes: a7aa525b93c3 ("hw/riscv/riscv-iommu: add DBG support")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3571
> Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
> ---
>   hw/riscv/riscv-iommu.c         |  79 +++++++----
>   tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++---
>   2 files changed, 269 insertions(+), 43 deletions(-)
>
> diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> index 7577041..e2cf890 100644
> --- a/hw/riscv/riscv-iommu.c
> +++ b/hw/riscv/riscv-iommu.c
> @@ -276,10 +276,11 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr ppn, hwaddr addr, hwaddr *out)
>    * @s        : IOMMU Device State
>    * @ctx      : Translation context for device id and process address space id.
>    * @iotlb    : translation data: physical address and access mode.
> + * @debug    : register-based debug translation request.
>    * @return   : success or fault cause code.
>    */
>   static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
> -    IOMMUTLBEntry *iotlb)
> +    IOMMUTLBEntry *iotlb, bool debug)
>   {
>       IOMMUAccessFlags trans_perm = IOMMU_NONE;
>       dma_addr_t addr, base;
> @@ -314,17 +315,10 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>       en_g = gatp != RISCV_IOMMU_DC_IOHGATP_MODE_BARE;
>   
>       /*
> -     * Early check for MSI address match when IOVA == GPA.
> -     * Note that the (!en_s) condition means that the MSI
> -     * page table may only be used when guest pages are
> -     * mapped using the g-stage page table, whether single-
> -     * or two-stage paging is enabled. It's unavoidable though,
> -     * because the spec mandates that we do a first-stage
> -     * translation before we check the MSI page table, which
> -     * means we can't do an early MSI check unless we have
> -     * strictly !en_s.
> +     * When first-stage translation is Bare, the IOVA is already the GPA.
> +     * Otherwise check for an MSI match after the first-stage walk.
>        */
> -    if (!en_s && (req_perm & IOMMU_WO) &&
> +    if (!en_s && (debug || (req_perm & IOMMU_WO)) &&
>           riscv_iommu_msi_check(s, ctx, iotlb->iova)) {
>           iotlb->target_as = &s->trap_as;
>           iotlb->translated_addr = iotlb->iova;
> @@ -553,9 +547,9 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>               iotlb->translated_addr = base;
>   
>               /* Check MSI GPA address match */
> -            if (pass == S_STAGE && (req_perm & IOMMU_WO) &&
> +            if (pass == S_STAGE && (debug || (req_perm & IOMMU_WO)) &&
Nit:
`debug || (req_perm & IOMMU_WO)` is duplicated.
Would it be better to add a local variable like below ?
+        bool allow_msi = debug || (req_perm & IOMMU_WO);

And reuse the above variable in both places.

Otherwise,
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
>                   riscv_iommu_msi_check(s, ctx, base)) {
> -                /* Trap MSI writes and return GPA address. */
> +                /* Return the GPA for MSI writes and debug requests. */
>                   iotlb->target_as = &s->trap_as;
>                   iotlb->addr_mask = ~TARGET_PAGE_MASK;
>                   return 0;
> @@ -720,6 +714,30 @@ static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
>       return MEMTX_OK;
>   }
>   
> +/* Resolve a virtual interrupt file for a register-based debug request. */
> +static int riscv_iommu_msi_debug(RISCVIOMMUState *s,
> +                                 RISCVIOMMUContext *ctx, IOMMUTLBEntry *iotlb)
> +{
> +    uint64_t gpa = iotlb->translated_addr;
> +    uint64_t pte[2];
> +    int cause;
> +
> +    if (riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause) != MEMTX_OK) {
> +        return cause;
> +    }
> +
> +    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
> +        RISCV_IOMMU_MSI_PTE_M_MRIF) {
> +        return RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED;
> +    }
> +
> +    iotlb->target_as = s->target_as;
> +    iotlb->translated_addr =
> +        PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN)) |
> +        (gpa & ~TARGET_PAGE_MASK);
> +    return 0;
> +}
> +
>   /* Redirect MSI write for given GPA. */
>   static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>       RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> @@ -1746,11 +1764,12 @@ static RISCVIOMMUTransTag riscv_iommu_get_transtag(RISCVIOMMUContext *ctx)
>   }
>   
>   static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
> -    IOMMUTLBEntry *iotlb, bool enable_cache)
> +    IOMMUTLBEntry *iotlb, bool debug)
>   {
>       RISCVIOMMUTransTag transtag = riscv_iommu_get_transtag(ctx);
>       RISCVIOMMUEntry *iot;
>       IOMMUAccessFlags perm = IOMMU_NONE;
> +    bool enable_cache = !debug && s->iot_limit > 0;
>       bool enable_pid;
>       bool enable_pri;
>       hwaddr phys = 0;
> @@ -1773,13 +1792,20 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>           }
>       }
>   
> -    qemu_mutex_lock(&s->iot_lock);
> -    iot = riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova, transtag);
> -    if (iot) {
> -        perm = iot->perm;
> -        phys = iot->phys;
> +    /*
> +     * Cached DMA translations lack the GPA needed to identify a virtual
> +     * interrupt file. Walk again for debug requests with MSI translation.
> +     */
> +    if (!debug || get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_MODE) !=
> +                  RISCV_IOMMU_DC_MSIPTP_MODE_FLAT) {
> +        qemu_mutex_lock(&s->iot_lock);
> +        iot = riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova, transtag);
> +        if (iot) {
> +            perm = iot->perm;
> +            phys = iot->phys;
> +        }
> +        qemu_mutex_unlock(&s->iot_lock);
>       }
> -    qemu_mutex_unlock(&s->iot_lock);
>       if (perm != IOMMU_NONE) {
>           iotlb->translated_addr = PPN_PHYS(phys);
>           iotlb->addr_mask = ~TARGET_PAGE_MASK;
> @@ -1791,10 +1817,14 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>       riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_TLB_MISS);
>   
>       /* Translate using device directory / page table information. */
> -    fault = riscv_iommu_spa_fetch(s, ctx, iotlb);
> +    fault = riscv_iommu_spa_fetch(s, ctx, iotlb, debug);
>   
>       if (!fault && iotlb->target_as == &s->trap_as) {
> -        /* Do not cache trapped MSI translations */
> +        /* Keep trapped MSI translations out of the IOTLB. */
> +        if (debug) {
> +            /* Resolve the MSI PTE without delivering an MSI. */
> +            fault = riscv_iommu_msi_debug(s, ctx, iotlb);
> +        }
>           goto done;
>       }
>   
> @@ -2285,7 +2315,7 @@ static void riscv_iommu_process_dbg(RISCVIOMMUState *s)
>               .addr_mask = ~0,
>               .target_as = NULL,
>           };
> -        int fault = riscv_iommu_translate(s, ctx, &iotlb, false);
> +        int fault = riscv_iommu_translate(s, ctx, &iotlb, true);
>           if (fault) {
>               iova = RISCV_IOMMU_TR_RESPONSE_FAULT | (((uint64_t) fault) << 10);
>           } else {
> @@ -2957,8 +2987,7 @@ static IOMMUTLBEntry riscv_iommu_memory_region_translate(
>           /* Translation disabled or invalid. */
>           iotlb.addr_mask = 0;
>           iotlb.perm = IOMMU_NONE;
> -    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb,
> -                                     as->iommu->iot_limit > 0)) {
> +    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb, false)) {
>           /* Translation disabled or fault reported. */
>           iotlb.addr_mask = 0;
>           iotlb.perm = IOMMU_NONE;
> diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-test.c
> index 0c05b3b..9989f44 100644
> --- a/tests/qtest/iommu-riscv-test.c
> +++ b/tests/qtest/iommu-riscv-test.c
> @@ -1,8 +1,8 @@
>   /*
> - * QTest testcase for RISC-V IOMMU with iommu-testdev
> + * QTest cases for the RISC-V IOMMU
>    *
> - * This QTest file is used to test the RISC-V IOMMU with iommu-testdev so that
> - * we can test RISC-V IOMMU without any guest kernel or firmware.
> + * Use iommu-testdev and EDU to test translation without guest firmware or a
> + * guest kernel.
>    *
>    * Copyright (c) 2026 Chao Liu <chao.liu.zevorn@gmail.com>
>    *
> @@ -10,6 +10,7 @@
>    */
>   
>   #include "qemu/osdep.h"
> +#include "qemu/timer.h"
>   #include "libqos/generic-pcihost.h"
>   #include "hw/pci/pci_regs.h"
>   #include "hw/misc/iommu-testdev.h"
> @@ -25,6 +26,16 @@
>   #define DBG_TRANSLATED_PA       0x90000000ull
>   #define DBG_NESTED_GPA          0x200000ull
>   
> +/* EDU PCI identification and DMA registers. */
> +#define EDU_VENDOR_ID          0x1234
> +#define EDU_DEVICE_ID          0x11e8
> +#define EDU_DMA_SRC            0x80
> +#define EDU_DMA_DST            0x88
> +#define EDU_DMA_COUNT          0x90
> +#define EDU_DMA_CMD            0x98
> +#define EDU_DMA_START          1
> +#define EDU_DMA_BUFFER         0x40000
> +
>   #define RISCV_IOMMU_SYS_MSI_TARGET0  (QRIOMMU_SPACE_OFFS + 0x03000000ull)
>   #define RISCV_IOMMU_SYS_MSI_TARGET1  (RISCV_IOMMU_SYS_MSI_TARGET0 + 4)
>   #define RISCV_IOMMU_SYS_CQ_BASE      \
> @@ -179,15 +190,15 @@ static QPCIDevice *find_riscv_iommu_pci(QGenericPCIBus *gbus,
>       return iommu_dev;
>   }
>   
> -static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *bar)
> +static QPCIDevice *find_test_device(QGenericPCIBus *gbus, QPCIBar *bar,
> +                                   uint16_t vendor, uint16_t device)
>   {
>       QPCIDevice *dev = NULL;
>   
> -    g_test_message("Searching for iommu-testdev (vendor=0x%04x, device=0x%04x)",
> -                   IOMMU_TESTDEV_VENDOR_ID, IOMMU_TESTDEV_DEVICE_ID);
> +    g_test_message("Searching for PCI device (vendor=0x%04x, device=0x%04x)",
> +                   vendor, device);
>   
> -    qpci_device_foreach(&gbus->bus, IOMMU_TESTDEV_VENDOR_ID,
> -                        IOMMU_TESTDEV_DEVICE_ID, save_fn, &dev);
> +    qpci_device_foreach(&gbus->bus, vendor, device, save_fn, &dev);
>       g_assert(dev);
>   
>       qpci_device_enable(dev);
> @@ -197,17 +208,18 @@ static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *bar)
>       return dev;
>   }
>   
> -static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
> +static bool riscv_iommu_test_setup_device(RiscvIommuTestState *state,
> +                                        const char *device,
> +                                        uint16_t vendor, uint16_t devid)
>   {
>       if (!qtest_has_machine("virt")) {
>           g_test_skip("virt machine not available");
>           return false;
>       }
>   
> -    state->qts = qtest_init("-machine virt,acpi=off "
> -                            "-cpu max -smp 1 -m 512 -net none "
> -                            "-device riscv-iommu-pci "
> -                            "-device iommu-testdev");
> +    state->qts = qtest_initf("-machine virt,acpi=off "
> +                             "-cpu max -smp 1 -m 512 -net none "
> +                             "-device riscv-iommu-pci -device %s", device);
>   
>       qpci_init_generic(&state->gbus, state->qts, NULL, false);
>       riscv_config_qpci_bus(&state->gbus);
> @@ -215,12 +227,20 @@ static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
>       state->iommu_dev = find_riscv_iommu_pci(&state->gbus, &state->iommu_base);
>       g_assert(state->iommu_dev);
>   
> -    state->testdev = find_iommu_testdev(&state->gbus, &state->testdev_bar);
> +    state->testdev = find_test_device(&state->gbus, &state->testdev_bar,
> +                                     vendor, devid);
>       g_assert(state->testdev);
>   
>       return true;
>   }
>   
> +static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
> +{
> +    return riscv_iommu_test_setup_device(state, "iommu-testdev",
> +                                        IOMMU_TESTDEV_VENDOR_ID,
> +                                        IOMMU_TESTDEV_DEVICE_ID);
> +}
> +
>   static void riscv_iommu_test_teardown(RiscvIommuTestState *state)
>   {
>       g_free(state->iommu_dev);
> @@ -379,7 +399,7 @@ static void riscv_iommu_dbg_map_leaf(QTestState *qts, uint64_t l1_pa,
>   }
>   
>   static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestState *state,
> -                                         uint64_t iova)
> +                                         uint64_t iova, bool nw)
>   {
>       uint64_t request;
>   
> @@ -387,6 +407,9 @@ static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestState *state,
>                    state->iommu_base + RISCV_IOMMU_REG_TR_REQ_IOVA, iova);
>       request = ((uint64_t)state->testdev->devfn << 40) |
>                 RISCV_IOMMU_TR_REQ_CTL_GO_BUSY;
> +    if (nw) {
> +        request |= RISCV_IOMMU_TR_REQ_CTL_NW;
> +    }
>       qtest_writeq(state->qts,
>                    state->iommu_base + RISCV_IOMMU_REG_TR_REQ_CTL, request);
>   
> @@ -457,22 +480,188 @@ static void test_riscv_iommu_dbg(gconstpointer data)
>        * choice to report the effective range returned by an uncached walk.
>        * No DMA precedes these requests, and debug requests do not fill the IOTLB.
>        */
> -    response = riscv_iommu_dbg_translate(&state, iova);
> +    response = riscv_iommu_dbg_translate(&state, iova, false);
>       g_assert_cmphex(response, ==, cfg->expected_response);
>   
>       if (page_size > DBG_PAGE_SIZE) {
>           /* Check both ends as well as the interior of the reported range. */
>           iova &= ~(page_size - 1);
> -        response = riscv_iommu_dbg_translate(&state, iova);
> +        response = riscv_iommu_dbg_translate(&state, iova, false);
>           g_assert_cmphex(response, ==, cfg->expected_response);
>           response = riscv_iommu_dbg_translate(&state,
> -                                            iova + page_size - DBG_PAGE_SIZE);
> +                                            iova + page_size - DBG_PAGE_SIZE,
> +                                            false);
>           g_assert_cmphex(response, ==, cfg->expected_response);
>       }
>   
>       riscv_iommu_test_teardown(&state);
>   }
>   
> +static void riscv_iommu_warm_iotlb(RiscvIommuTestState *state, uint64_t iova)
> +{
> +    QPCIDevice *edu = state->testdev;
> +    QPCIBar bar = state->testdev_bar;
> +    QTestState *qts = state->qts;
> +    uint64_t base = state->iommu_base;
> +    uint64_t urq_counter = base + RISCV_IOMMU_REG_IOHPMCTR(0);
> +    uint64_t miss_counter = base + RISCV_IOMMU_REG_IOHPMCTR(1);
> +
> +    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(0),
> +                 RISCV_IOMMU_HPMEVENT_URQ);
> +    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(1),
> +                 RISCV_IOMMU_HPMEVENT_TLB_MISS);
> +    g_assert_cmpuint(qtest_readq(qts, urq_counter), ==, 0);
> +    g_assert_cmpuint(qtest_readq(qts, miss_counter), ==, 0);
> +    qpci_io_writeq(edu, bar, EDU_DMA_SRC, iova);
> +    qpci_io_writeq(edu, bar, EDU_DMA_DST, EDU_DMA_BUFFER);
> +    qpci_io_writeq(edu, bar, EDU_DMA_COUNT, DMA_LEN);
> +
> +    /* Both reads reach the IOMMU, and only the first misses the IOTLB. */
> +    for (unsigned i = 0; i < 2; i++) {
> +        qpci_io_writeq(edu, bar, EDU_DMA_CMD, EDU_DMA_START);
> +        qtest_clock_step(qts, 100 * SCALE_MS);
> +        g_assert_cmphex(qpci_io_readq(edu, bar, EDU_DMA_CMD), ==, 0);
> +        g_assert_cmpuint(qtest_readq(qts, urq_counter), ==, i + 1);
> +        g_assert_cmpuint(qtest_readq(qts, miss_counter), ==, 1);
> +    }
> +}
> +
> +static void riscv_iommu_dbg_msi_map(QTestState *qts, QRIOMMUTransMode mode,
> +                                    uint64_t iova, uint64_t gpa)
> +{
> +    uint64_t g_root = QRIOMMU_SPACE_OFFS + QRIOMMU_G_IOHGATP;
> +    uint64_t g_l1 = g_root + 4 * DBG_PAGE_SIZE;
> +    uint64_t dma_spa = DBG_TRANSLATED_PA + DBG_SUPERPAGE_SIZE;
> +
> +    /* Keep the next-level table outside the 16 KiB Sv39x4 root. */
> +    qtest_memset(qts, g_root, 0, 4 * DBG_PAGE_SIZE);
> +    qtest_memset(qts, g_l1, 0, DBG_PAGE_SIZE);
> +    qtest_writeq(qts, g_root, ((g_l1 >> 12) << 10) | BIT_ULL(0));
> +
> +    /* Ordinary DMA reads can populate the IOTLB through the G-stage leaf. */
> +    riscv_iommu_dbg_map_leaf(qts, g_l1, 0, gpa, dma_spa, DBG_SUPERPAGE_SIZE);
> +
> +    if (mode == QRIOMMU_TM_NESTED) {
> +        uint64_t s_root = QRIOMMU_SPACE_OFFS + QRIOMMU_IOHGATP;
> +        uint64_t s_l1 = QRIOMMU_SPACE_OFFS + QRIOMMU_L0_PTE_VAL;
> +        uint64_t s_pte = s_root + (((iova >> 30) & 0x1ff) * sizeof(uint64_t));
> +
> +        /* Let the IOMMU fetch the S-stage tables through the G-stage. */
> +        riscv_iommu_dbg_map_leaf(qts, g_l1, 0, 0, QRIOMMU_SPACE_OFFS,
> +                                 DBG_SUPERPAGE_SIZE);
> +        qtest_memset(qts, s_root, 0, DBG_PAGE_SIZE);
> +        qtest_memset(qts, s_l1, 0, DBG_PAGE_SIZE);
> +        qtest_writeq(qts, s_pte, ((QRIOMMU_L0_PTE_VAL >> 12) << 10) |
> +                     BIT_ULL(0));
> +        riscv_iommu_dbg_map_leaf(qts, s_l1, 0, iova, gpa,
> +                                 DBG_SUPERPAGE_SIZE);
> +    }
> +}
> +
> +static void run_riscv_iommu_dbg_msi(QRIOMMUTransMode mode, bool warm_iotlb)
> +{
> +    RiscvIommuTestState state = { 0 };
> +    const uint64_t msi_pt = DBG_TRANSLATED_PA + DBG_PAGE_SIZE;
> +    const uint64_t mrif = msi_pt + DBG_PAGE_SIZE;
> +    const uint64_t notice = mrif + DBG_PAGE_SIZE;
> +    const uint64_t fq = QRIOMMU_SPACE_OFFS + QRIOMMU_FQ_BASE_ADDR;
> +    const uint64_t gpa = DBG_NESTED_GPA;
> +    const uint32_t basic_sentinel = 0x12345678;
> +    uint64_t iova = mode == QRIOMMU_TM_G_STAGE_ONLY ?
> +                    gpa : QRIOMMU_IOVA & ~(DBG_SUPERPAGE_SIZE - 1);
> +    uint64_t dc, cap, msiptp, pte, fqt;
> +    uint8_t mrif_before[512] = { 0 };
> +    uint8_t mrif_after[sizeof(mrif_before)];
> +    QTestState *qts;
> +
> +    if (warm_iotlb) {
> +        if (!qtest_has_device("edu")) {
> +            g_test_skip("EDU device not available");
> +            return;
> +        }
> +        if (!riscv_iommu_test_setup_device(&state,
> +                                          "edu,dma_mask=0xffffffffffffffff",
> +                                          EDU_VENDOR_ID, EDU_DEVICE_ID)) {
> +            return;
> +        }
> +    } else if (!riscv_iommu_test_setup(&state)) {
> +        return;
> +    }
> +
> +    qts = state.qts;
> +    fqt = state.iommu_base + RISCV_IOMMU_REG_FQT;
> +    cap = riscv_iommu_check(qts, state.iommu_base, mode);
> +    g_assert(cap & RISCV_IOMMU_CAP_MSI_MRIF);
> +    qriommu_build_translation(qts, mode, state.testdev->devfn);
> +    riscv_iommu_dbg_msi_map(qts, mode, iova, gpa);
> +
> +    /* GPA bit 12 selects either a Basic or an MRIF interrupt file. */
> +    dc = QRIOMMU_SPACE_OFFS + QRIOMMU_DC_BASE +
> +         state.testdev->devfn * sizeof(struct riscv_iommu_dc);
> +    msiptp = ((uint64_t)RISCV_IOMMU_DC_MSIPTP_MODE_FLAT << 60) |
> +             (msi_pt >> 12);
> +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msiptp), msiptp);
> +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msi_addr_mask), 1);
> +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msi_addr_pattern),
> +                 gpa >> 12);
> +
> +    pte = ((DBG_TRANSLATED_PA >> 12) << 10) |
> +          (RISCV_IOMMU_MSI_PTE_M_BASIC << 1) | RISCV_IOMMU_MSI_PTE_V;
> +    qtest_writeq(qts, msi_pt, pte);
> +    pte = ((mrif >> 9) << 7) |
> +          (RISCV_IOMMU_MSI_PTE_M_MRIF << 1) | RISCV_IOMMU_MSI_PTE_V;
> +    qtest_writeq(qts, msi_pt + 16, pte);
> +    qtest_writeq(qts, msi_pt + 24, ((notice >> 12) << 10) | 1);
> +    qtest_memwrite(qts, mrif, mrif_before, sizeof(mrif_before));
> +    qtest_writel(qts, DBG_TRANSLATED_PA, basic_sentinel);
> +    qtest_writel(qts, notice, 0);
> +    qriommu_program_regs(qts, state.iommu_base);
> +
> +    if (warm_iotlb) {
> +        g_assert(cap & RISCV_IOMMU_CAP_HPM);
> +        riscv_iommu_warm_iotlb(&state, iova + DBG_PAGE_SIZE);
> +        g_assert_cmpuint(qtest_readl(qts, fqt), ==, 0);
> +    }
> +
> +    for (unsigned nw = 0; nw < 2; nw++) {
> +        struct riscv_iommu_fq_record record;
> +        uint64_t rec = fq + nw * QRIOMMU_FQ_ENTRY_SIZE;
> +        uint64_t response;
> +
> +        response = riscv_iommu_dbg_translate(&state, iova + DBG_PAGE_SIZE, nw);
> +        g_assert(response & RISCV_IOMMU_TR_RESPONSE_FAULT);
> +        /* The PPN is unspecified on failure. Read CAUSE from the queue. */
> +        g_assert_cmpuint(qtest_readl(qts, fqt), ==, nw + 1);
> +        /* The model currently writes fault records in host byte order. */
> +        qtest_memread(qts, rec, &record, sizeof(record));
> +        g_assert_cmpuint(record.hdr & RISCV_IOMMU_FQ_HDR_CAUSE, ==,
> +                         RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED);
> +        g_assert_cmphex(record.hdr & RISCV_IOMMU_FQ_HDR_DID, ==,
> +                         (uint64_t)state.testdev->devfn << 40);
> +        g_assert_cmphex(record.iotval, ==, iova + DBG_PAGE_SIZE);
> +
> +        response = riscv_iommu_dbg_translate(&state, iova, nw);
> +        g_assert_cmphex(response, ==, (DBG_TRANSLATED_PA >> 12) << 10);
> +        g_assert_cmpuint(qtest_readl(qts, fqt), ==, nw + 1);
> +    }
> +    qtest_memread(qts, mrif, mrif_after, sizeof(mrif_after));
> +    g_assert_cmpmem(mrif_after, sizeof(mrif_after),
> +                    mrif_before, sizeof(mrif_before));
> +    g_assert_cmphex(qtest_readl(qts, DBG_TRANSLATED_PA), ==, basic_sentinel);
> +    g_assert_cmphex(qtest_readl(qts, notice), ==, 0);
> +    riscv_iommu_test_teardown(&state);
> +}
> +
> +static void test_riscv_iommu_dbg_msi(gconstpointer data)
> +{
> +    run_riscv_iommu_dbg_msi(GPOINTER_TO_UINT(data), false);
> +}
> +
> +static void test_riscv_iommu_dbg_msi_cached(void)
> +{
> +    run_riscv_iommu_dbg_msi(QRIOMMU_TM_NESTED, true);
> +}
> +
>   static void riscv_iommu_sys_set_wsi(QTestState *qts, bool wsi)
>   {
>       uint64_t base = VIRT_RISCV_IOMMU_BASE;
> @@ -910,6 +1099,14 @@ int main(int argc, char **argv)
>                      test_riscv_iommu_g_stage_only);
>       qtest_add_func("/iommu-testdev/translation/ns-nested",
>                      test_riscv_iommu_nested);
> +    qtest_add_data_func("/iommu-testdev/debug/msi-g-stage",
> +                        GUINT_TO_POINTER(QRIOMMU_TM_G_STAGE_ONLY),
> +                        test_riscv_iommu_dbg_msi);
> +    qtest_add_data_func("/iommu-testdev/debug/msi-nested",
> +                        GUINT_TO_POINTER(QRIOMMU_TM_NESTED),
> +                        test_riscv_iommu_dbg_msi);
> +    qtest_add_func("/edu/debug/msi-nested-cached",
> +                   test_riscv_iommu_dbg_msi_cached);
>       for (unsigned i = 0; i < G_N_ELEMENTS(debug_tests); i++) {
>           g_autofree char *path = g_strdup_printf("/iommu-testdev/debug/%s",
>                                                  debug_tests[i].name);

