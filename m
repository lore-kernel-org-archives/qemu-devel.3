Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684E3606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=Qrt7x9k/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbX5H-0006pX-4F; Thu, 10 Dec 2026 00:52:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX5F-0006on-Kq; Thu, 10 Dec 2026 00:52:49 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX5D-0001uC-BR; Thu, 10 Dec 2026 00:52:49 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u8XXSyY8zTPdl8b47Iuhr+mndL1DfjtHWnqjZ66/hfa9+mxS+5vDl5Kkea439ahII5DDc5SuwtL/6OW6QbIDk616FZkr/1sinMIJCq2VdAzYr1/ZmgtnulUS5ROnwYDqEsvF8xMHz+EKTaPtTlYKQKtcUf5zV4fKIXPsm/3ZsQw44ZEisJTAYKdFLHn0U0d4xnfi3rRPv8Iu0iT9U7SuD5Au/5krCVRG7yzPYsx+GMLOvCbPQ719eXfHXta655+PgOmBdiH5ppVr5CAoBDAH/D8IjKiZx7tR8so4Yn408hctWzHzxXE+1pGQ3wnLKoWkq58o9wExLzv80BQ1ljIFvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sbXD9anbBNKtJ4YEmeeYeJ7A4gMTpG3KPTynI0iRVzU=;
 b=QkM57BBW7SbXr7FajrszRiMaXKarCeVH6sDTZlwHVSkQXa1soi9HaRiQq0Ur56EuZl4Csz1kDJB+7Iz9ujCc4bbyy01KV1tiZZDldOq+0sLt9YKYKnhjj7reZkXRGh00+8cWaea13EEcvrFN4/UXjz5CE99J4ETR4IGy1Plfa523AsLeF2UXbepOlRY6yFJh10cTgYyXDiPboM85CmtHTuIbfUGwu4ugpmM3BH3E6hs8Fzeltq8Cw21OcsXriQ/Mit/FjPu/J9BDQ+f5IV7WepZQixzL4ESHNzhcZdpUqWyi/L6k+yfuz7OmVTAc7HsjnOUAY/uUAHyteCtWYKwZ8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sbXD9anbBNKtJ4YEmeeYeJ7A4gMTpG3KPTynI0iRVzU=;
 b=Qrt7x9k/bd7wgF8ImGDDaGgbSrRsUYGgyNe4ihrGQT3asAdkproL65yr5s2fotekK//ArQ8bxjvaGzUd54WodP314cuMly50c4LAqs/VzXOw0P6trFW/0/eYYnvnRiHBjV4QMQ3XwNAMT5bk3HJkLa20kKtZteIHqsi6KtBsByZZ65+VYA79DcfAwdDTnZXiGGlg/tmG3X+sYtKWmYysdAHImKHxwbLYdNJW9V7G2z7g89WwifNqMZpmB2BOncYOnajoU3TRPQGz/OcL7GFtz+z5oztZztfFtuseYg/WmZ8AYmwnf8kd7SzVnJZWmBmdpAWIgvST/0tepbWg96V0ag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KUZPR02MB8785.apcprd02.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 05:52:40 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:52:40 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH 04/12] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Thu, 10 Dec 2026 13:52:24 +0800
Message-ID: <20261210055225.70918-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR07CA0028.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::23) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KUZPR02MB8785:EE_
X-MS-PublicTrafficType: Email
client-request-id: aad54abc-a4e9-453b-8d60-b563f83ad80f
request-id: 7c68541e-9e83-4aea-4cc0-08df5681cd45
X-MS-Office365-Filtering-Correlation-Id: 7c68541e-9e83-4aea-4cc0-08df5681cd45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|10067099003|260925021311599003|261102123227099003|260925022911599003|56012099006|260925021911599003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: U0XzR+XTCErW/MKiDeMTiGcwouj6EmFcxk0WKEGat9Dt7w01gNnM7iprqoRPRvP09a7zp3+6btemq7M+E4Kx7Ipv8hNu48d3uS227Y/oK7x5slOSctIAEF9qCU3h1/pyHZwpWPnSaMeyyd0RPIwk+k5pjCS3tHY3KuQu1HGzyBWZKw5SEgvCZhHIYt/7g7wdFd7mgFsgS9viI7pk2m0pNzMmFWf/nOcyXPOyn750jQAl84ExSHgAJDRHpe7UrRvt0ydP25zXoTyxZtxbW/GWxx0Mfrxf969IntiWf8PHWOJJSBjsGDJXoRd51SLv5eI8DFFSb+lz7vumQlWmvbZlxlKPDpKRIY3Mf2Xbf3zOKIGNB8hy3yMfearuAPmrRZ6Lpba3rewGojseRZgt2cGlC/KQTCruNUxLhXSGPH+Ka3DEydKnNzYe+zlT3ZZuAIkz3cE75V+o/jRjl20qTLI3wpSRn6ow8agKpeiN+eU1Dlmv/odaXmdAx1CV3HbTw2S52L5l0UT77oTjQzytlPadAB81440ud17+kUc6LRpmrxI4yqLbTwStN8QA2aLsu79XHwZpcXjdjAKMxN33W+OXf+ox2Z06JwrUk983nnXZ68EaYP9+OSo1nnKewAbfDFuJMQEtCyA+7Zj2VmG3TPPA3snjCJ6OtakY/+IDjMgk/Pk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10067099003)(260925021311599003)(261102123227099003)(260925022911599003)(56012099006)(260925021911599003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A924NkE/b+fwB65qH2qYft5U1LS/aApjCdHk1tKsB4jcJeWlrcalKVmGUH++?=
 =?us-ascii?Q?6PYgb6NAREVyvmDglQb6Xo7N8Xy4+M1Rbl3XpowdsSkswRgZgG2mS+og2zIS?=
 =?us-ascii?Q?RK125DZC1EHVGXRwqruys+jN0lTJcPgr0ujH6bBX3BbIS4qoslaIZ7AmHdpn?=
 =?us-ascii?Q?BaV6qyzpqADGS6FawWrabyZcZlwjbq0OZQ2yLWaCB1+snL0Fcn9ZAakWHRbQ?=
 =?us-ascii?Q?lcYIgbcz/JizJwjJNUYO5IStuO8o3FX5ke9nAaQ3zw6Er1q5b6FsRgT3exmy?=
 =?us-ascii?Q?YZV9V9FkCiZo50/CfmDPxFA5/uS4Czb4pReKWM0nphh0XAEARVRo37R7RQ+R?=
 =?us-ascii?Q?4py89egLGF5T4LmhV3nu+lII6iNE+IkNgtACIwawFduq6eMifVHcAIsm02lU?=
 =?us-ascii?Q?zjaQGFs2YVpjQckT94vI3f8qpD+gBMJ+Pfvt9zlc3UHb04hMJ37IO2yORxFW?=
 =?us-ascii?Q?ucsaIFRYZrvTPgKIYgpdUO7Xn0pkEFrLqt+ZC3Ui/2gDDP2zWioIcE+MDNLN?=
 =?us-ascii?Q?aTmvIb+2b0ISpOy1pUW7LcXQCPE2Pq5bfZQeuJBQ3HA5XUQ9otkGBG+7hFER?=
 =?us-ascii?Q?CNT0u3MMNSbktsnI/dEb2c1RjgYYA3flkODHZQPhG6XnaBnvM87pq498UhNA?=
 =?us-ascii?Q?OierFfnHVrAGx3f+QGQ0c2YB6gK0o93BT6IJJhRowRgP3tU2lssgw70HEqqM?=
 =?us-ascii?Q?wWjWGAh0LyTqm5YtbPGfYENYSZKJfS7wNdG8J0C7yRLNtd9CX8UF8XJtC7jZ?=
 =?us-ascii?Q?4fsQcSsaVfl0oMy37wdOQHerosShZJZT8sB8gX401Lfayun8IZr+75WE9UB4?=
 =?us-ascii?Q?PdphXjQ5fSeXx2tvElF4Ne0GWeq18ujwXf/7U6uQrw3GCUmE5I5TDAbWVJ20?=
 =?us-ascii?Q?sXfcBCjK7miRzp95RbixsshuWd4S5PXprpGnRcCCKDZpPqeR2rJZaaLfkRtV?=
 =?us-ascii?Q?v2qhCS2C3fiIHrxWbvRzbXjy+ZpnzjUdGkeVAjOuBKkhvZafo1t0H2ezYS0N?=
 =?us-ascii?Q?o8iLSqKiQCUmsiM0AtteoZSrGPpYnptv2jddLnjK/SZptGObzLP+B056fsdS?=
 =?us-ascii?Q?rsAsq9x0W9qL3MplnE/jxqBgE9u5PBBwtG1sMkMLbUK43buv6Crcf0gr6hI0?=
 =?us-ascii?Q?/zcyo4umOSAhd74PIs/BSBLjhuh2KeoRXnsHPyEOBNtayxntovRqr6Yp+7W4?=
 =?us-ascii?Q?BHvfTGwt4+zEYqPtdZ4fkYRN+JD1MHbVvF+25K29qvdG0gyjIUv1GqbZOq+3?=
 =?us-ascii?Q?aHs5I2s5Qbkp31ucCvhWiSbjCa5PEseN0u9JYN8s+5k04Zl8ZjNqa2bAy5ax?=
 =?us-ascii?Q?3QMgqfUeWela9oSSqflgkQ6XfJGKeVm+CrSme8dNuHhqDAIBQn87ZV0Lp/yo?=
 =?us-ascii?Q?E+NpRl/PEAjeCCk1oNpkLUl1k4/a5CqJpvL+K3tt6fj7Rdh3nn+zB5szTw2E?=
 =?us-ascii?Q?w1OP8LZJYA1B2fQfLB5A1bGOcB6tbV6iF561nOSKbKE3LSY/lqxgqwslRoAg?=
 =?us-ascii?Q?bF/DUddtsAl+Vyk5x8HhkAugNu93jWIl0hbHA2vLJ6eccbnG0RvfDj2NAels?=
 =?us-ascii?Q?lu6+BQFsCMWivdq9cBHRGWVHHHBva0UU64WT3aB5U9ppUXD+5IAall+Uu289?=
 =?us-ascii?Q?nFsNC9bRqWhhcnVLsEXMPH6kLPTsucEMNOoMg7pFM3e/QB9QBpWfPeG7mZIN?=
 =?us-ascii?Q?QLXF6kRutMSYc4KtrWtWxt2SpwkerWrIJvqTEvdgvjfNkVgVO1+c2FmhcEOE?=
 =?us-ascii?Q?IKsWfPZmUVTlapiSlpsK2EP/5LKRVBo=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c68541e-9e83-4aea-4cc0-08df5681cd45
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:52:40.5061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oH2s8HPua22EtS7AWz3RfcRKZrS/kPipM44KpMqGAeoVW5mwzo+NVSsooV9qqVLG/70XhCWKW2q/tKRrRtHwWN6T1ytljWQWSvBXZ+1ZkNg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR02MB8785
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=chao.liu@processmission.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 21:01:10 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

> We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
> Filter them out right at the start of the function to avoid using these
> bits in the address calculation algorithm later on.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
> Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/pmp.c                    | 18 +++++-
>  tests/tcg/riscv64/system/meson.build      |  5 ++
>  tests/tcg/riscv64/test-pmpaddr-reserved.S | 72 +++++++++++++++++++++++
>  3 files changed, 94 insertions(+), 1 deletion(-)
>  create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
> 
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index cdcdea64d8..b41ba9cc35 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -599,10 +599,26 @@ target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index)
>  void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
>                         target_ulong val)
>  {
> -    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
>      bool is_next_cfg_tor = false;
>      uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
>  
> +     /*
> +      * For RV64, bits 54-63 of the address registers
> +      * PMPAADDR(0-63) is a WARL zero field (priv spec,
> +      * section "Physical Memory Protection CSRs").
> +      *
> +      * Similar to what we're doing in pmpaddr_csr_read() we need to
> +      * check for TARGET_RISCV64 to avoid compiler warnings with
> +      * the target_ulong 'val' being a 32 bit variable.
> +      */
> +#ifdef TARGET_RISCV64
> +    if (riscv_cpu_mxl(env) == MXL_RV64) {
> +        val &= PMPADDR_RV64_RWMASK;
> +    }
> +#endif
> +
> +    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
> +
>      if (addr_index < pmp_regions) {
>          if (env->pmp_state.pmp[addr_index].addr_reg == val) {
>              /* no change */
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 44b6994281..3eec2cc6d0 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -186,6 +186,11 @@ tests += {
>      'cflags': cflags,
>      'qemu_args': ['-cpu', 'max', qemu_args],
>    },
> +
> +  'test-pmpaddr-reserved.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>  }
>  
>  if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> new file mode 100644
> index 0000000000..d71ec95f4d
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> @@ -0,0 +1,72 @@
> +/*
> + * Test if reserved pmpaddr bits are zero on read and write.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.option norvc
> +	.text
> +	.global _start
> +
> +_start:
> +	lla	t0, trap
> +	csrw	mtvec, t0
> +
> +	la	x8, dpage
> +
> +        /* A=TOR, RWX */
> +	li	t0, 0x0f
> +	csrw	pmpcfg0, t0
> +	srli	x9, x8, 2
> +
> +	/* Reserved bits [63:54].  */
> +	li	t0, 0xffc0000000000000
> +	or	x9, x9, t0
> +	csrw	pmpaddr0, x9
> +
> +	csrr	t1, pmpaddr0
> +	and	t1, t1, t0
> +	bnez	t1, _fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +_fail:
> +	li	a0, 1
> +	j	_exit
> +
> +trap:
> +	# Any trap is a fail code 1
> +	li	a0, 1
> +
> +# Exit code in a0
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
> +
> +	# Semihosting call sequence
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +
> +	.balign	64
> +cbo_step:
> +	.word 0
> +buffer:
> +	.fill 64, 1, 0xa5
> +
> +	.balign	16
> +semiargs:
> +	.space	16
> +
> +	.p2align 12
> +dpage:
> +	.fill 4096, 1, 0x5a
> -- 
> 2.43.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

