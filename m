Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BC1606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Ou8mSaJy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeTX4-0005ye-0m; Fri, 18 Dec 2026 03:41:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xeTWm-0005x4-QS; Fri, 18 Dec 2026 03:41:29 -0500
Received: from mail-japanwestazolkn190120001.outbound.protection.outlook.com
 ([2a01:111:f403:d406::1] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xeTWk-00010T-0l; Fri, 18 Dec 2026 03:41:24 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPMMIQLJRJjLmUpKs85gOWQGQ7qo8dUYUH54bQ0nqqXWjuWfLfKW5CUxksK1bbZFfuFaaKLkZg4Cpu3oK/0F7VS/Hh12fMg42CqkavPpdrhbDwXP28DMPsBsoOdeknBASlcY79MrYKvEAXCD6DoNO+ZuoEUfPvzgtgxoCxPqQlbBsoEcFxkAvgMjY0VgUAdQ69g7dz+/SrdKAOnDu1R7kso2MUV2NgYULbhdIGKkkN/Jpzw2M28QlPc6Xq4xPYa35J4T5dfxWdqC6HHBl6EJLQ97OWWUnyN1F3pUrhkK1tfISmVK+4YrHEpQwUqxa1Uo0KzBKqzeOPhXNJW50obngA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4WV6+4jFn36+mREOv+39RZv+NIvgHiU9EwDYipFLGg=;
 b=ftV9BKH9xYY0udNp5t0jJqGtHjkhd92dbo1DoChjFbyyDaQuPYqIfz17AfKyeBMdwQHru2DmXX5ceWAvt9Hw33AqTrykqQ6vH19XwFzCwTflB+6CD7/z6xT5KoYokqs4iharwkYzfInWnRFSQZErvz2uBrmJG5VleQT4X1rtJAc9OVW0jbW55IYeJzBy/yAigIZdv5+wPip1K7l8YhuLfiuj90/B2yPXyp8Z5cgJfiNbB3i881AoarXiRUAnYgzWrFgW+80lKf0qTIYu9HBEt53OmLyIhiwT3qbM/z7Sq4BzlD0rKCLmMok1+QHrh8PRViPIyPTeNYIuOpAJLBq4eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4WV6+4jFn36+mREOv+39RZv+NIvgHiU9EwDYipFLGg=;
 b=Ou8mSaJyWk6Q0+yYY4HyU6AgRLtl71U2a1DpGR7FX6cejPOhSvrXaMqddxzkXrdIn92QK+yHgi3Wp+vXBrQVDMQBFcJUowOoIS+3nobg3N9eAR8BKQJNTP2ayPnOO9R79F+bGD2c44YjNie82voZohr2VKcrRvyF2hXpauaffFdaKSsEl1harV9iCtx71+Hwg+m/88lxCatDrGHaCF4HOY3rA8ByLHxOwxBIiwjBuHM29Zx/PKpmVwZ9IS/t5Vv4corZWWiRgnzKYy0het3QtqiM55crphXHmAgsfmQiD+d1ImF3H5gq1UBpKVubdw0nMuFFke6pbjLps2go2KjBVg==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by SETPR04MB9715.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 08:41:11 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:41:11 +0000
Message-ID: <TYZPR04MB749150B86CD737ABF07437B0F35C2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Fri, 18 Dec 2026 16:41:04 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/riscv/tcg: Add support for Zibi extension
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 hongzhibo@bytedance.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
 <20261217204855.14749-2-daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261217204855.14749-2-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0032.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::20) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <ccb06109-8be7-46f3-9a1b-b6de69a7ae99@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|SETPR04MB9715:EE_
X-MS-PublicTrafficType: Email
client-request-id: d24baff7-69d1-40bc-85e3-7d6952ff0252
request-id: 0c111b94-f027-433d-f1ef-08df5ce2aa5d
X-MS-Office365-Filtering-Correlation-Id: 0c111b94-f027-433d-f1ef-08df5ce2aa5d
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|22091999003|55001999006|24121999003|23021999003|19101099003|5072599009|6090799003|41001999006|4140399003|25010399006|8060799015|19110799012|440099028|3412199025|12091999003|52005399003|40105399003;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?MVlIVHJ3SlpFM3dmRGNRY2xnQ2NDWUFqa1dPNmVpOUpsSzNSYks3VExNYjgw?=
 =?utf-8?B?U2JSSUNiVFErWCs3QUFVSnc2eDFDVzAvSXpIcGJzeHJGU0RLV3RpNGJxUEcr?=
 =?utf-8?B?QS9EZ3JkSjdkRk9nNzU1SUNWYVR2elk5YVhoZWRTT0ViVHJ6S3VzTUhmS0d6?=
 =?utf-8?B?aXpqTjg3UVAwbElpcnhNUXV3eVRzLy9lMHJPK2lKYXpwZGZyM2p3bk9tWW1m?=
 =?utf-8?B?OGJWdnRNNE00bWw0Q1Y4VlRUL2wzaDJEa0ZzM0UzeDYvamFhN09OZ202MEhz?=
 =?utf-8?B?VE9ZU3FPc29DTkVETWNtenBHMWtITk9RUFNDWG9ZTGxmT3ZIbTBydGRXcUZv?=
 =?utf-8?B?QnJPaHRLMGFvT2dyVUFxV1pBaCtQS3dPeURxY3dIVE1YaWdGNkNUeDFiQm1l?=
 =?utf-8?B?eUI5bDIzSGhORGZSaU5Zc1dSSkFPNUpPWG9iTkVQcEFnTVExOEJLcXlGKzh5?=
 =?utf-8?B?c05yQWxzdkFKNU1TUlN3RDV5OXY5a2QyeDZiYlE2ZHdhK0tiVzdZejlUOHU5?=
 =?utf-8?B?eklxOEJkRGFZUHl1WmNHSUdFUFcvSmh3ZUVHMmJ5TjQ5ZVdsc3k3MWZmdjFj?=
 =?utf-8?B?aURJQUpqak1LUWV6THJMZWxmNDlyTitmUmhGN01iN3AzMUdOcVlmU0Nsa1F3?=
 =?utf-8?B?Vm9TZFkvQW8xVEd3Vlk5dmVZc1hXNzRLZlo4S080R2orbVBseWZqci9wbzJE?=
 =?utf-8?B?OTFQNTZ2ZGNQVkVjbGdLNWtibkI2cTk4TTQzZGpVdlJrWUxickpBY0ZTQklX?=
 =?utf-8?B?ckYzTkgxOXpFZWlNYWtUR0pWWnM2UDNLL3V0VTlFR3luNG5rM3JIU3pNdHhh?=
 =?utf-8?B?V1Jwam9hTVREUUNhYno4bWlWa3FxYng3cndTTjVidjFpUG10bkVyb1FQMkRN?=
 =?utf-8?B?bmNFMWJrVzh5NWltbmVPYkxtbHFWM3RlcUxjVUhCZVZIRGZtbEVlSVEvZEdN?=
 =?utf-8?B?L2lORXFjT0p4R1VGajRYWUZkajV4bDdOWnA4cG5tKzdFejVmdFNSOXJ4WGJK?=
 =?utf-8?B?VW5EWFRUOFRESkkyOWZtMkZyZ1o5SGVhazJ4VlJBYk9Ha0x2Tk1KSlBDbitw?=
 =?utf-8?B?NFNma0JLVjhZMlUwaHNpVVpITmNEMWN2R1pmTU1qbVQ0THdUKy9ZVmJVOEVY?=
 =?utf-8?B?STNleXF3RnBPVjdjTlVFa1NlL3FhOE1PaVFMOFZ4R3JRY25GTkdJaFpUL2lq?=
 =?utf-8?B?cTY5c0pUOFlmcXo2S1lwQjgrSFJneWxmaEwzWm1GajVCSEd0SmYxaXRRMVlp?=
 =?utf-8?B?RzdSdER6MFFqUFl1ZVhYMWN3WHdleWU1UjRKWWZEdUZ5Z0VrYXhpcXI3c3RR?=
 =?utf-8?B?WHFXNVl0aHpQSVM1WnZ4ZnQwMnNVQkF5djZpaGlwR1luVHIzT0M0RVJXMWl1?=
 =?utf-8?B?RHJLdnBFTE9WcjBQWlBDME12QmVKZHRGd2M4U1h1Uy9iK1FjK3JGL28zT1dE?=
 =?utf-8?B?VTUrekwva1hvR01GWWlIZk5uMDc1UGdtVzBnN1RFYmsyNjFJQzRCU28wVlpO?=
 =?utf-8?Q?WcR7dYZy5EhXN8rV3BsE7LMpRNH?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T1cvdWpIQkk2bjdJclhrcDNVZ2VhUVo1VGloS2lCbzA3SGlVcFNpdWdrSkd4?=
 =?utf-8?B?RURTL290K0w5Nyt2WWw3cUJ0MDdKclEva21QVzJqTjFlU1lLSGVuRWJ1NW9n?=
 =?utf-8?B?aGlrSzFNM1p4TWVrUTA1L0ZpVG9UeEJ0YjNNZHQ2NHBEaXFvU1EydWIzSXVY?=
 =?utf-8?B?clk2MkFVbEYyQkRTSTJwalFKS3hMLzhNTnlNeEFYOURwVmRNOVFtNTlDV1dD?=
 =?utf-8?B?VTZ5Z2JSblJKYjhhOHNXL1lYWUVkWkdzOTE0NlJiN1kvL056b1RDYXBWT2Qx?=
 =?utf-8?B?RXhVdWxCdDV1TGU3Sk9SRnl6cE5UTWJhVExQTkRJTndQNmZLMEZIeGZHVkg4?=
 =?utf-8?B?S0dKeWs1WU1YM0I3RXFjM3gwOHlOZ2Z3cXQ4azQ0a3JKK2RXY1pPVnhpMmlX?=
 =?utf-8?B?cmNEbzBKN2tvaklFNjlQWnF1TFd1b3lTbU1FeEJBb1U0bm92Zm9UTXo1Sjlu?=
 =?utf-8?B?dTE1ckVxSm1XOEJSdnQyaE5yT2V3NkM1Q3pMVUtnVmE4cnFNRHRlN3ltV1R2?=
 =?utf-8?B?blVQZXJkRlhCQmcvNUgrTWVwalpiTVpLYjFpck02VEVYU2ZCendGTFFZNTF4?=
 =?utf-8?B?aUpVbHhhblN2My9CdlJjdHpxUXNBQmJSRWxab0F1eTRGbUlnUXM5S0p3dkhX?=
 =?utf-8?B?Skt2ZFJLOXNpd3Rjc2M1UWNoOUduTk9kMGE4ZnBTN3pxT3VmTTgrbzBPbTBm?=
 =?utf-8?B?aDdxRkRtamo5TW1QL0hvOW8rREZUWXRlY2hvS09oVWVSVCszOG1UOVhoamIw?=
 =?utf-8?B?MVdWN2RmY1ZxOFk3VHhGU1AvNlIyVTVpTW5HUzhJYTdpKzNMdktZMTUzK1F6?=
 =?utf-8?B?WThWZDVrSXN6TmtiNGgrcVkrVU9vb0prQk1rcWdpVHpqWGlCeVhRYXJ4bmZO?=
 =?utf-8?B?aHE2SlhwOEU0R0hLdks5SkExNnQ0eXBDR3d0UlJoSnhDSFZaNWp2aFUxMXJD?=
 =?utf-8?B?d2FlT1d5YXp5eXZKS2xvelI5dTZUWUM5NDZ2R3ozVkk0UklBL3djSFdIeXR6?=
 =?utf-8?B?dmVpYTdDSS9ybHZtTVk3eTZaZ0laYjdGNTdpRzZQL0R0Q01WTE9iNVdPRGI5?=
 =?utf-8?B?Z3FtNXRuamdlcG9zekNFTSs3bkVVajhBV2U1ZHlzT0RLL0NsOFdzWXl2WE1a?=
 =?utf-8?B?MGRGTzU4ZGtPd2h0V2I2cXhqT08xK0V6OFJIK0VqRGZRbHMxc1VHMzlXa0xr?=
 =?utf-8?B?V0k4OHRlZk1HL0tZTThzL0Jwb1hNK1NkR0ZQL1dlUGFzeUMrd2oweW5aOStN?=
 =?utf-8?B?ekpCb3FhbGEvNm9vbTZyTS9ncE1WV2VMQy9rZ0l5WWhTZFpOY1FUOFNrZ0tm?=
 =?utf-8?B?cjFsamxDNmIvcVB4L2l5cHR5Tk5QMEV6V1YwbU1jbFNrMnZEdURmVlg3eDRS?=
 =?utf-8?B?WmFaeWRWN25LUTFMcnloa0pvK2FIdHBGVk9DWUdDL25QNUJhcnVoSE9iUVcw?=
 =?utf-8?B?c1FXLy92czJIWnhaUWw1RWhZdThXUHRuZ2prS1RjZU1FMVRQeFRiNlZSL3da?=
 =?utf-8?B?ZExxeEhuQ01xamUwN0p0MElvdUJyYzQ4S0Znc3g2ajdtb1lNdGxrbkhORFgz?=
 =?utf-8?B?MVJzTEY2ZzZaeUZYQkFSa2F4d0o1cC9kZnZmYXdQZ01JSWw1UmNzS0VDSnlz?=
 =?utf-8?B?enROYTBnRnpvQ1k3VkFHVHZYQXRjRXJQUW9sOFRmb2JBRGxTVVZublhHL3No?=
 =?utf-8?B?cGhwYUxKT1h1QWF0V3ZsekdPY2o3cFhUajlzZVh4NWRoSm5QQW4yU3ZjY1h1?=
 =?utf-8?B?dFhVUEJZVThYZjRXWGtVS1NzWUxHSGVKcVE3d1d0R0FJTHNPMEZIb3hWL1Yv?=
 =?utf-8?B?WEw1bXl0MHdiVFNvTkJRYW5hdTE4dWY4cGk0aCt5amIrWGNsZmZnU3VyTlRv?=
 =?utf-8?Q?Rrew8L0HE3n28?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c111b94-f027-433d-f1ef-08df5ce2aa5d
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:41:11.4958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SETPR04MB9715
Received-SPF: pass client-ip=2a01:111:f403:d406::1;
 envelope-from=nutty.liu@hotmail.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 4:48 AM, Daniel Henrique Barboza wrote:
> From: Zhibo Hong <hongzhibo@bytedance.com>
>
> Zibi, "Branch with Immediate", has been ratified on December 2026.  Time
> to add TCG support for it.
>
> The translation code has been heavily inspired by the existing branch
> code, i.e. gen_branch(), to inherit all the existing support.  There's a
> chance to put everything into a single common helper to be shared
> between zibi and other branch insns.  Something for a future follow-up.
>
> Signed-off-by: Zhibo Hong <hongzhibo@bytedance.com>
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   disas/riscv-op.c.inc                          |  2 +
>   disas/riscv.c                                 | 13 +++
>   disas/riscv.h                                 |  2 +
>   target/riscv/cpu.c                            |  1 +
>   target/riscv/cpu_cfg_fields.h.inc             |  1 +
>   target/riscv/insn32.decode                    |  8 ++
>   .../riscv/tcg/insn_trans/trans_rvzibi.c.inc   | 86 +++++++++++++++++++
>   target/riscv/tcg/translate.c                  |  6 ++
>   8 files changed, 119 insertions(+)
>   create mode 100644 target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
>
> diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
> index 425473ee61..94eb3deecc 100644
> --- a/disas/riscv-op.c.inc
> +++ b/disas/riscv-op.c.inc
> @@ -73,6 +73,7 @@ OP(auipc, "auipc", rv_codec_u, rv_fmt_rd_uoffset)
>   OP(bclr, "bclr", rv_codec_r, rv_fmt_rd_rs1_rs2)
>   OP(bclri, "bclri", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
>   OP(beq, "beq", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_beq)
> +OP(beqi, "beqi", rv_codec_bi, rv_fmt_rs1_imm1_offset)
>   OP(beqz, "beqz", rv_codec_illegal, rv_fmt_rs1_offset)
>   OP(bext, "bext", rv_codec_r, rv_fmt_rd_rs1_rs2)
>   OP(bexti, "bexti", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
> @@ -87,6 +88,7 @@ OP(blt, "blt", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_blt)
>   OP(bltu, "bltu", rv_codec_sb, rv_fmt_rs1_rs2_offset)
>   OP(bltz, "bltz", rv_codec_illegal, rv_fmt_rs1_offset)
>   OP(bne, "bne", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_bne)
> +OP(bnei, "bnei", rv_codec_bi, rv_fmt_rs1_imm1_offset)
>   OP(bnez, "bnez", rv_codec_illegal, rv_fmt_rs1_offset)
>   OP(brev8, "brev8", rv_codec_r, rv_fmt_rd_rs1)
>   OP(bset, "bset", rv_codec_r, rv_fmt_rd_rs1_rs2)
> diff --git a/disas/riscv.c b/disas/riscv.c
> index ca0d6e90b3..39c10eb58f 100644
> --- a/disas/riscv.c
> +++ b/disas/riscv.c
> @@ -623,6 +623,12 @@ static uint32_t operand_imml(rv_inst inst)
>       return extract32(inst, 20, 6);
>   }
>   
> +static int32_t operand_bi(rv_inst inst)
> +{
> +    uint32_t cimm = extract32(inst, 20, 5);
> +    return cimm == 0 ? -1 : cimm;
> +}
> +
>   static uint32_t calculate_stack_adj(rv_isa isa, uint32_t rlist, uint32_t spimm)
>   {
>       int xlen_bytes_log2 = isa == rv64 ? 3 : 2;
> @@ -2502,6 +2508,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
>               switch ((inst >> 12) & 0b111) {
>               case 0: return &op_beq;
>               case 1: return &op_bne;
> +            case 2: return &op_beqi;
> +            case 3: return &op_bnei;
>               case 4: return &op_blt;
>               case 5: return &op_bge;
>               case 6: return &op_bltu;
> @@ -3105,6 +3113,11 @@ static void decode_inst_operands(rv_decode *dec, rv_isa isa,
>           dec->rs2 = operand_rs2(inst);
>           dec->imm = operand_mop_rr_imm(inst);
>           break;
> +    case rv_codec_bi:
> +        dec->rs1 = operand_rs1(inst);
> +        dec->imm = operand_sbimm12(inst);
> +        dec->imm1 = operand_bi(inst);
> +        break;
>       default:
>           g_assert_not_reached();
>       }
> diff --git a/disas/riscv.h b/disas/riscv.h
> index 4f1ffc4ae0..799d236f8e 100644
> --- a/disas/riscv.h
> +++ b/disas/riscv.h
> @@ -163,6 +163,7 @@ typedef enum {
>       rv_codec_cmop_ss,
>       rv_codec_mop_r,
>       rv_codec_mop_rr,
> +    rv_codec_bi,
>   } rv_codec;
>   
>   /* structures */
> @@ -291,5 +292,6 @@ typedef struct {
>   #define rv_fmt_cmop                   "O.i"
>   #define rv_fmt_mop_r                  "O.i\t0,1"
>   #define rv_fmt_mop_rr                 "O.i\t0,1,2"
> +#define rv_fmt_rs1_imm1_offset        "O\t1,j,o"
>   
>   #endif /* DISAS_RISCV_H */
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 68ccd67acd..a0fb3c23d8 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -163,6 +163,7 @@ static void riscv_cpu_cfg_merge(RISCVCPUConfig *dest, const RISCVCPUConfig *src)
>    * instead.
>    */
>   const RISCVIsaExtData isa_edata_arr[] = {
> +    ISA_EXT_DATA_ENTRY(zibi, PRIV_VERSION_1_13_0, ext_zibi),
>       ISA_INTERNAL_EXT_DATA_ENTRY(zic64b, PRIV_VERSION_1_12_0, ext_zic64b),
>       ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
>       ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
> diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
> index 85fc3ad8bb..12c5d33e00 100644
> --- a/target/riscv/cpu_cfg_fields.h.inc
> +++ b/target/riscv/cpu_cfg_fields.h.inc
> @@ -30,6 +30,7 @@ BOOL_FIELD(ext_zks)
>   BOOL_FIELD(ext_zksed)
>   BOOL_FIELD(ext_zksh)
>   BOOL_FIELD(ext_zkt)
> +BOOL_FIELD(ext_zibi)
>   BOOL_FIELD(ext_zifencei)
>   BOOL_FIELD(ext_zicntr)
>   BOOL_FIELD(ext_zicsr)
> diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
> index 795badc8a7..6805047e11 100644
> --- a/target/riscv/insn32.decode
> +++ b/target/riscv/insn32.decode
> @@ -40,6 +40,7 @@
>   %imm_z6   26:1 15:5
>   %imm_mop5 30:1 26:2 20:2
>   %imm_mop3 30:1 26:2
> +%imm_bi   20:5                   !function=ex_bi
>   
>   # Argument sets:
>   &empty
> @@ -60,6 +61,7 @@
>   &k_aes     shamt rs2 rs1 rd
>   &mop5 imm rd rs1
>   &mop3 imm rd rs1 rs2
> +&bi   imm imm2 rs1
>   
>   # Formats 32:
>   @r       .......   ..... ..... ... ..... ....... &r                %rs2 %rs1 %rd
> @@ -111,6 +113,8 @@
>   # Formats 128:
>   @sh6       ...... ...... ..... ... ..... ....... &shift shamt=%sh6 %rs1 %rd
>   
> +@bi      ....... ..... ... .. ... ..... ....... &bi imm=%imm_b imm2=%imm_bi rs1=%rs1
> +
>   # *** Privileged Instructions ***
>   ecall       000000000000     00000 000 00000 1110011
>   ebreak      000000000001     00000 000 00000 1110011
> @@ -1097,3 +1101,7 @@ vwabda_vv     111101 . ..... ..... 000 ..... 1010111 @r_vm
>   vwabda_vx     111101 . ..... ..... 100 ..... 1010111 @r_vm
>   vwabdau_vv    111110 . ..... ..... 000 ..... 1010111 @r_vm
>   vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
> +
> +# *** Zibi Extension ***
> +beqi       ....... ..... ..... 010 ..... 1100011 @bi
> +bnei       ....... ..... ..... 011 ..... 1100011 @bi
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc b/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
> new file mode 100644
> index 0000000000..7110599a21
> --- /dev/null
> +++ b/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
> @@ -0,0 +1,86 @@
> +/*
> + * RISC-V translation routines for the Zibi Extension.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define REQUIRE_ZIBI(ctx) do {                  \
> +    if (!ctx->cfg_ptr->ext_zibi) {              \
> +        return false;                           \
> +    }                                           \
> +} while (0)
> +
> +static bool gen_immediate_branch(DisasContext *ctx, arg_bi *a, TCGCond cond)
> +{
> +    TCGLabel *l = gen_new_label();
> +    TCGv src1 = get_gpr(ctx, a->rs1, EXT_SIGN);
> +    TCGv imm2 = tcg_constant_tl(a->imm2);
> +    target_ulong orig_pc_save = ctx->pc_save;
> +
> +    if (get_xl(ctx) == MXL_RV128) {
> +        TCGv src1h = get_gprh(ctx, a->rs1);
> +        TCGv imm2h = tcg_constant_tl(a->imm2 >= 0 ? 0 : -1);
> +        TCGv tmp = tcg_temp_new();
> +
> +        cond = gen_compare_i128(false, tmp, src1, src1h, imm2, imm2h, cond);
> +        tcg_gen_brcondi_tl(cond, tmp, 0, l);
> +    } else {
> +        tcg_gen_brcond_tl(cond, src1, imm2, l);
> +    }
> +
> +#ifndef CONFIG_USER_ONLY
> +    if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
> +        TCGv type = tcg_constant_tl(CTRDATA_TYPE_NONTAKEN_BRANCH);
> +        TCGv dest = tcg_temp_new();
> +        TCGv src = tcg_temp_new();
> +
> +        gen_pc_plus_diff(src, ctx, 0);
> +        gen_pc_plus_diff(dest, ctx, ctx->cur_insn_len);
> +        gen_helper_ctr_add_entry(tcg_env, src, dest, type);
> +    }
> +#endif
> +
> +    gen_goto_tb(ctx, 1, ctx->cur_insn_len);
> +    ctx->pc_save = orig_pc_save;
> +
> +    gen_set_label(l); /* branch taken */
> +
> +    if (!riscv_cpu_allow_16bit_insn(ctx->cfg_ptr,
> +                                    ctx->priv_ver,
> +                                    ctx->misa_ext) &&
> +        (a->imm & 0x3)) {
> +        /* misaligned */
> +        TCGv target_pc = tcg_temp_new();
> +        gen_pc_plus_diff(target_pc, ctx, a->imm);
> +        gen_exception_inst_addr_mis(ctx, target_pc);
> +    } else {
> +#ifndef CONFIG_USER_ONLY
> +        if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
> +            TCGv type = tcg_constant_tl(CTRDATA_TYPE_TAKEN_BRANCH);
> +            TCGv dest = tcg_temp_new();
> +            TCGv src = tcg_temp_new();
> +
> +            gen_pc_plus_diff(src, ctx, 0);
> +            gen_pc_plus_diff(dest, ctx, a->imm);
> +            gen_helper_ctr_add_entry(tcg_env, src, dest, type);
> +        }
> +#endif
> +        gen_goto_tb(ctx, 0, a->imm);
> +    }
> +    ctx->pc_save = -1;
> +    ctx->base.is_jmp = DISAS_NORETURN;
> +
> +    return true;
> +}
> +
> +static bool trans_beqi(DisasContext *ctx, arg_beqi *a)
> +{
> +    REQUIRE_ZIBI(ctx);
> +    return gen_immediate_branch(ctx, a, TCG_COND_EQ);
> +}
> +
> +static bool trans_bnei(DisasContext *ctx, arg_bnei *a)
> +{
> +    REQUIRE_ZIBI(ctx);
> +    return gen_immediate_branch(ctx, a, TCG_COND_NE);
> +}
> diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
> index fdf9c39bef..11ff0387ac 100644
> --- a/target/riscv/tcg/translate.c
> +++ b/target/riscv/tcg/translate.c
> @@ -870,6 +870,11 @@ static int ex_rvc_shiftri(DisasContext *ctx, int imm)
>       return imm;
>   }
>   
> +static int ex_bi(DisasContext *ctx, int imm)
> +{
> +    return imm == 0 ? -1 : imm;
> +}
> +
>   /* Include the auto-generated decoder for 32 bit insn */
>   #include "decode-insn32.c.inc"
>   
> @@ -1233,6 +1238,7 @@ static uint32_t opcode_at(DisasContextBase *dcbase, target_ulong pc)
>   #include "insn_trans/trans_xmips.c.inc"
>   #include "insn_trans/trans_xlrbr.c.inc"
>   #include "insn_trans/trans_xsf.c.inc"
> +#include "insn_trans/trans_rvzibi.c.inc"
>   
>   /* Include the auto-generated decoder for 16 bit insn */
>   #include "decode-insn16.c.inc"

