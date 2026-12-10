Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18810606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=SS30nO9t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbX3x-00068D-Iw; Thu, 10 Dec 2026 00:51:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX3t-00066a-WD; Thu, 10 Dec 2026 00:51:27 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX3r-0002VQ-PQ; Thu, 10 Dec 2026 00:51:25 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kMrRdkcFPGl2Px5vdD3YEFMc4dOsIKdmeyxcAzZb6lL1mlr8+AifdGpbzWMYhmTSWf4QQg9fneibtn4zM+Xl40SHhJy8hg5D/aLZ9twSvuE+prIdlYDLCYt9yZOrpv4KTwcm+d0g0xssJhMwe7mJjOo/iH1zgoYmX4Ip4BqRnBKf9oSaWOhhz9/Q/R55FfiOfRZu0LbFZ/D5tLLaVJQ/gRsLxg16EguM41Uy3YL3bJGVHVg7JHPVHlY1ZjrT9nuZ+cjFylzky3Trp/BYAgt8RKluMbVwelP9kaeu/rbX7anleznP8Og6c8nImct94GsuJGSEdsF/IQujtsrnJXqKlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B9F6duv3/07vnFvu3U1Tgtd7Z/x1OR44JKJFMR4sVAc=;
 b=o3V4BneZLwJIWTtvP01zizc6R1c5e6y1lvIhGtjIskjWY0zWNwikZBkppferSaHk1Z6bG9x1W8KETZqaTgrl9Jo033wmKxfpBK8w8E+T2WFgbsPYFyT1NBQ1QrxmfQypxBIbr6OTPgp4PpOB2VDSn/o4XyGKliYl37MIl4O60AOEwOThXv1Ga5OZw6iphK6p/vea14rAVFPyfAlMSXed4Koos+D+c3xgAUNpmCd5C+xJeJ++7fpS2Z/6OTG+OJIsZxmGPfeslermEsdS5Sg5aq9SlpmsZ0nTECSSoxNZmaNdP2824T40xgLGaofPFM0WV1j8oMHHS0bvwSlX2jzP2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B9F6duv3/07vnFvu3U1Tgtd7Z/x1OR44JKJFMR4sVAc=;
 b=SS30nO9toKh4GaFekesAqwRT4d4baPLIPbm/LvoA/hg/0hqJtB1AuKIiCwpHPFL3dRLmyPHthxiZzq95/T1DU/cLKuKzpMAklFTcdOy1zOhkGToi2XiweF1yhOcfplziKMcD3abKyPMiZPIKP1w+a4YXkivtufXsnWrbZUVnRQsXaXOGUnV9ojtdIbSLgdU3UYQCaIw1QXWyUU3FhAALh2zMnytEvo0lBegf4pK6mC2M6E9m6vlLIPru8CaagWWlJ406DerZ6r4bMU3Qm0S71XFvnt1n0iWm0IJiWNOu28f9kI+RYeIxhSKOj/egW7KN15pq9qDiZrCSCX6WNFdJ6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KL1PR02MB7613.apcprd02.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 05:51:16 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:51:16 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH 02/12] target/riscv: do not write hstatus WPRI bits
Date: Thu, 10 Dec 2026 13:50:59 +0800
Message-ID: <20261210055100.69569-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210000118.1212-3-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR13CA0012.namprd13.prod.outlook.com
 (2603:10b6:510:174::18) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KL1PR02MB7613:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6be69523-886c-41e2-b73e-d6f76764b4cd
request-id: 02b576ce-ee5d-4ee9-82f0-08df56819aea
X-MS-Office365-Filtering-Correlation-Id: 02b576ce-ee5d-4ee9-82f0-08df56819aea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102124527099003|261102123227099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: o8AklnIRCCRPiw6gfEC7yETop2Z1zPNAZcIIgrhNU2t1b4+CpXP4sYNGMLxDzln2LsQmTlf0WXXc9HYa02hc+8nDL7VGp9NS2GBaWjnlyeoY8ilOudJG26QcUDQhsM7F8KDiOwSJeVFXrjQAYUKZoCyMU1oZwXN585Y1gFLd6slZX8HXji/qdCx6mpWMRQsS8B7Y9zq/x5Wge/r3S5/Kj0w9y73D65g/0DPCAfDN7Cgo0DtCUYUA+BKT/IJVdnw3nLJVy+EIFcAAVBOP4BegsOqcVXM97BiOXqMJSTGUl7+HiX9tCQXmXooiTgSUwpLBeLir3cUmICMF+/9LJK/uFVyhWzwq7ExFFs6+266LXwDFfAKgolATgSM+LJhDVhAZLhP6+bFhZpPYfal/ZLaL145lCsY/jXlTkLA6lXpTgQSSUn0nEOCw6bR4s8Wk8HfzwA5fwJrQWeggDArYBhZtZCcVb+lZI6tBhr8jTca2QOMXwfd9M359tTbHxeh3VRb4CUAdI3F7txcYaMiKzA71WK3FVQ8tVO+5D/4ljHVr4OXh7ffvN8vbdxZA6zVz95zylPRkjPyKOiNLUKzQ5WvkoTs531Vqlat8w6qYpgyha7/tmAtaxQP7YSOkmE9RGAfK1EeY0zf041P1Y/Nbo8fbp3AcreGb5jFyQPFXynWTmWE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102124527099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7uAH8e4pmClgCFsHwx74YXBOpGwOvvdQfTHQ971dJiez+1EhkGYLbxE+o8fE?=
 =?us-ascii?Q?zSQaUK23uPpmCRSRCLUVFRlb+Xsk5lUfH2wVuUUO1IOrE3atnz4QMj7atGQk?=
 =?us-ascii?Q?2tsT4p+q27BhuBoXrAvfruWuuYQRQ8r4V+ZB8Cqw46a+QFkNB4B1NH/KdBHU?=
 =?us-ascii?Q?CeXNEA63gucf2eNaW5NpOhwrHyyzdeq2wowb1JjUCCD0l2PIKX7gQ9eaCW9O?=
 =?us-ascii?Q?wYzmYvpbaPyDAbnlv7czXIzjt/gJhHcc0737KF8VW4mjdEzmNgE0ja/uBLFm?=
 =?us-ascii?Q?ZzbwhYzCpp2Hjhwu8bGHlp6n2eJOBSG2mSI4eBqyel5wP+a6tBWfrfo+grR8?=
 =?us-ascii?Q?rpsdWFiIfGsy4d+WsTXJ6Akci6AUNQXABUhUf+Knh84VyMEyTLlSsiu2Gxvt?=
 =?us-ascii?Q?xDKj2dAlepVkqO2FOPD4+/V2UZDdDE8xHOhC2fruwXwUjeG11HTCPPFRW9tm?=
 =?us-ascii?Q?JgyuSDba/abj3uORuAXqvCZSVWeOqCuzGeuHnIGvZb+BDcA1J/W+rr6YsHF1?=
 =?us-ascii?Q?Uy6Ntc4ewNAzu+ELNIPH99qHTyDUiFhKqs9xUtw8lfzAaX2Ei3vverVlHiGU?=
 =?us-ascii?Q?0UMUJlnoTS+pd2YW/4Z6tYgnhHdAN7VeQTiDQkxWidANrs0IwrJ0mIuG3DZ5?=
 =?us-ascii?Q?Uw3dQHpi6uXT4ymnIjnv0m3HhgjBAcgrv9fyCiYTIPhq8BEuMu6wKX9jzFqr?=
 =?us-ascii?Q?0yUO6DB9rFbrUKgTFMDK18paika3v+kO2OWNu8bA/yYr/E8Tkgttojqq97Sg?=
 =?us-ascii?Q?k0MRlClD45eqVxO8rP3pBpnkjAl2G9XKWWXbWRoupMFaLS+JrfSw2d0D3Upo?=
 =?us-ascii?Q?l8E+9kfyP1zu6JiqXGYObraqc/PrB5H7/zlAEDkQDre0Iq7eLlxq2XaE01B4?=
 =?us-ascii?Q?p2KHAALRySYuQRZ4Qfr7BiKDhOg7V4W/dE9whm8cacN+RdEAFByoEbND7PgG?=
 =?us-ascii?Q?uYZZdcuBmRfBcjMf3hQlhKJmmsT6LroQxEIIUdEDzIcoymQSRCcwlgOOeVyy?=
 =?us-ascii?Q?R935DqYxsUAne1ga1CrgJBn0jdbT1u7m+xmGYC5l4mdW0C38ueo+5RjLaLZF?=
 =?us-ascii?Q?4B6gVXohJPU8H5pJyRaRfoJIcWUE6GKpGU1WRIp18JZbIaI/toyA+HOHMoKG?=
 =?us-ascii?Q?0wJ/s8s16ZDGnWs1SEWEv6wnVdQNQAfhtJRA0Ykt4ue+E97P9eZWnIaEo319?=
 =?us-ascii?Q?mGVRE7N0G+GxPAS6p4jcbZiGbO5mOfIkdVGt3qs0ZdMbOgnM0r9wEAAw0s9l?=
 =?us-ascii?Q?QUWwgcq3WeZ/S6Eyf+saJ0ANSe97xtaGq4ESre0n5z2SJep6KfqHGAwPuGHb?=
 =?us-ascii?Q?vjEopyEGm+lHEdToKGwQ4Uud1MqkaSD6dzYzH0Tu8MbDTFeVwws4NMOjhQPW?=
 =?us-ascii?Q?D6M5ZoRrQMpNm5lJ0u0yNmwtqWwX7mI1Qk0Lu+l1h5BhdMjwmWaYV3DybREM?=
 =?us-ascii?Q?cHuFPI3wR4WT+gkHw7V7r+XYEwz9sz2Y5qYiLm77CjflxE0tgAGWRj0q6Hv4?=
 =?us-ascii?Q?3JPlbd2uL8+qDuN7YuxxXM/bWMIEt4SXp8WTDxqzD4OwP4a17rlELBx2tEjt?=
 =?us-ascii?Q?Hg/e2nyl8S0BBYBhuyUQT2pBVB+vjF654i1zbSSWd7/eYwQHagkUUNxSJ910?=
 =?us-ascii?Q?94H86ZBXalS326sWFpYXpb63Obezb8pn/qpYmZlPpUxUtxla+Zw4eVguhA+S?=
 =?us-ascii?Q?OGgMKbx2sND5eFGKhcyPEhdyJ9GT64Toj992viVKjI3+QXOpL87B2yH8p+RG?=
 =?us-ascii?Q?OrMBltEcPIsDEZuED8hmujMnPhSGfwU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02b576ce-ee5d-4ee9-82f0-08df56819aea
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:51:16.1327 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pP2xfD/DAI/wijAQneA1BDiOiE76Zry/xv1PPo2piTdHiStxf0MlF7smtdjQnyfdjAaZf4FcTe42FVUcJDbzINdKzbCCq+YdJR1VNdQZRA8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR02MB7613
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=chao.liu@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 21:01:08 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

> write_hstatus() is using a write mask that is initialized with 1s, i.e.
> all bits are supposed writable, and we're supposed to clear the
> non-writable bits.
> 
> This means that WPRI bits need to be cleared from it explicitly.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
> Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/cpu_bits.h               |  9 ++++-
>  target/riscv/tcg/csr.c                | 12 ++++++
>  tests/tcg/riscv64/system/meson.build  |  5 +++
>  tests/tcg/riscv64/test-hstatus-wpri.S | 53 +++++++++++++++++++++++++++
>  4 files changed, 77 insertions(+), 2 deletions(-)
>  create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
> 
> diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
> index dcd3f239fe..cdb6ebe032 100644
> --- a/target/riscv/cpu_bits.h
> +++ b/target/riscv/cpu_bits.h
> @@ -717,8 +717,13 @@ typedef enum {
>  #define HSTATUS_VSXL         0x300000000
>  #define HSTATUS_HUPMM        0x3000000000000
>  
> -#define HSTATUS32_WPRI       0xFF8FF87E
> -#define HSTATUS64_WPRI       0xFFFFFFFFFF8FF87EULL
> +#define HSTATUS32_WPRI       (MAKE_64BIT_MASK(0, 5) \
> +                              | MAKE_64BIT_MASK(10, 2) \
> +                              | MAKE_64BIT_MASK(18, 2) \
> +                              | MAKE_64BIT_MASK(23, 9))
> +#define HSTATUS64_WPRI       (HSTATUS32_WPRI \
> +                              | MAKE_64BIT_MASK(34, 14) \
> +                              | MAKE_64BIT_MASK(50, 14))
>  
>  #define COUNTEREN_CY         (1 << 0)
>  #define COUNTEREN_TM         (1 << 1)
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index ea093606a6..20eab5dc33 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -4987,6 +4987,18 @@ static RISCVException write_hstatus(CPURISCVState *env, int csrno,
>                                      target_ulong val, uintptr_t ra)
>  {
>      uint64_t mask = (target_ulong)-1;
> +
> +    /*
> +     * 'mask' is being initialized with 1s instead of 0 like
> +     * other places.  This is fine, as long as we exclude the
> +     * WPRI bits.
> +     */
> +    if (riscv_cpu_mxl(env) == MXL_RV32) {
> +        mask &= ~HSTATUS32_WPRI;
> +    } else {
> +        mask &= ~HSTATUS64_WPRI;
> +    }
> +
>      if (!env_archcpu(env)->cfg.ext_svukte) {
>          mask &= ~HSTATUS_HUKTE;
>      }
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index ad12c770f9..44b6994281 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -181,6 +181,11 @@ tests += {
>      'cflags': cflags,
>      'qemu_args': ['-cpu', 'max', qemu_args],
>    },
> +
> +  'test-hstatus-wpri.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>  }
>  
>  if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-hstatus-wpri.S b/tests/tcg/riscv64/test-hstatus-wpri.S
> new file mode 100644
> index 0000000000..3cad84c8eb
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-hstatus-wpri.S
> @@ -0,0 +1,53 @@
> +/*
> + * Test hstatus WPRI bits.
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
> +	/* hstatus WPRI bits.  */
> +	li	t0, 0xFFFCFFFCFF8C0C1F
> +
> +	csrs	hstatus, t0
> +	csrr	t1, hstatus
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
> +.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	16
> +semiargs:
> +	.space	16
> -- 
> 2.43.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

