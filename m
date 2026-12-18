Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AAA606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=sdJs4ICM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeTmr-0001hi-Et; Fri, 18 Dec 2026 03:58:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xeTmj-0001dX-Sc; Fri, 18 Dec 2026 03:57:55 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xeTmg-0005k9-V3; Fri, 18 Dec 2026 03:57:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Je+k3fWfhPHAScPyOBfWj/sQffAPiKWXwpgBHqLBv6m0T2r86yDEudIbExyUGgohodeoliKCGH78FdcQDoB2ap7WPx1rG4lsYH+DwxcPOPnUwdw2HNEGLOzsJCwoKC0Bvdl3bUOSqvKGNdxKULvJEs82wVL6KSP6H5HfadPmPCV5TV+lGTyJlwY3VBlNqQDW4T9h4vApFhyjAEUvVtDRe2Dat2wI9Tco25D3po4BIswQrR6w/tqLi5Lj/SOXed/s+qu2jUQGBA9dtjC3BwkCHybFwAMfe6wCQXZpKPOai7J4ysLp4jlmCu7w9MmtykFXJYSO044f13Wryxw7COOdNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=upSiMQYNXB9N+1P+xRDIPLBZGq5ES0ANo5YvHeyixdk=;
 b=yl8vbvlV1NCjrwE6+BqVLau6Ezu6BdP5QNZAkeZAKPIG0iZ16sz/QXQPrpsyjNPpGEsAnO+M3KP7qzWonuAJJjNxZkuj36Sxy6WuRIHWff+AOVYc8gJcLj3JbgSXY6ARao9u94pWb7koW4zjxgU+KbuULcIURQjTamUVWPKGTO3UL/Gx2pfGRFmgVPOjawz2HSrILhv5gWGyT1R69CEfAK6sm6G5ZoQYwjNYeIk2llh8FEMlZYBXJlCFzyvhcc+VAs/GcR/+0O19UfNUUpKTlBEUljAO1oOTs5Wm757aDBi0+h0ojgRAFcJif5y+uxgCbCR7Xh3VwVwQIVB9v6H9iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=upSiMQYNXB9N+1P+xRDIPLBZGq5ES0ANo5YvHeyixdk=;
 b=sdJs4ICMmFsTFpHnGz2h+SrRi9FXEhxpyj9rMoRHEV0HCVn5RJh3XD7b6+i4uSQ8aUMNxU/R/j+btJQFfhapVXnbkroHwZJRkecbMvE5QVVYXyGKbON9iBHu3kkeD6kfhQPTLHbYhdPSnDoUb1OgN6AWRgKOz8Ve/+B5CZYUarRwC9XNAkiy6fT5qx2B3hHKC++a6IzmMdLIJ9fPveusqx0Wx97F+aWI6lPBmwVGRVId0YIkK+O+nzNLiNSIsAoYdLodqH9bbEjicMhOBN9ahTDAE5OsxMiP3s5vu0wc7F5HKGSw+jL+jJdPhGvN6/vH4os9PFuZMjTowtHcnjGidw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by TYNPR02MB9398.apcprd02.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 08:57:44 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:57:43 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, hongzhibo@bytedance.com,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH v2 2/2] tests/tcg/riscv64: add zibi extension tests
Date: Fri, 18 Dec 2026 16:57:26 +0800
Message-ID: <20261218085727.14696-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204855.14749-3-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0P220CA0017.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::27) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|TYNPR02MB9398:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc60b418-4c87-4452-ab3d-5dd0de84f5e3
request-id: 1aff6995-ea6f-41ab-8aff-08df5ce4faa6
X-MS-Office365-Filtering-Correlation-Id: 1aff6995-ea6f-41ab-8aff-08df5ce4faa6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|6133799003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: HcPeKNyR7GQRoeV73qFYde8BmmyNFjCuTFqWotN29vul8YYp3X51P0I3UtUgqgCSt3ze7crSq/flxUkMona0WjMepo8M/o2uHl/2m9uh+HXULmu+jFcnjEppAQ6t+pYkVSQZwuBTac/5lcZ1yZIvlHw8OQuZBzKHt5RdPvsmvInZpBfiv1LS32phEzxxFgSmHDSF2OrKok3xiVpCBIfHn2dOmWIR6yT2aV+pPTQrII/lcx+IglJ8k5qOf77h4nwxlqeVD01Wj81tr0XWziQacs4LH47yFihksm/SfYDgE/BPb6dF5GDl7E201MMIzzUwUEYKxt1BOYX8DYoIHe6y78FfzDVXubL1y8s4Cvpfv4gPZ0OpRmc8Gqy431bJYQ3nMyzTTWP/q/UKfxU5yzRjZgbgYo4DUGwOPbKewgAEZLg1CxHDeXu2+QMh2ZL7DYtuxXXNopCDlG8zRcVshQqGxttdmPHFkFzwbfGCwvkK1x3Aq9tdU11DOkAlC3dkzJKUIFx2uKl0KlSvjDY8AS5CbL7iClEWLwZKZDlxVrEP6UGMsIUMUwdX6zOL93r4n1rX95u72jgN/5JMoP7CiZ+R0GOnJtNJ9Jcb+UY+px1N7Wd+40xxiI4fuZo1DFuDIlhdXmF5zpFeAbBkLB0Gk3FuGYWFU4NhA+3szvLCQHpC91I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TCdOjlQd64DKbwotkvwOFtavF8SQLXV2FSEqbIxAAD5ORJ7MPvbBsstC4w1M?=
 =?us-ascii?Q?X4ZC+4kJPMsDuXLqggkTVYq5EhOVT4ydb+YdFGvgc61aHO7gWLDY59vdkRTC?=
 =?us-ascii?Q?InTJD5ZKIwtWNlrkb+bLTOR+lRZYhn4ZGb0IcREPQeqv8+kDR61X5RGo23++?=
 =?us-ascii?Q?IlNWypof45f/C9bu12VwZ2TjJBq1pykT+7hUt0hGKNPqKSYStLZAho9v3r0h?=
 =?us-ascii?Q?KZVDhBW5JqQIuG0uS31varJ7VgJT5L+ayPd2gethn15e3tJbMg/DE7ajvRZe?=
 =?us-ascii?Q?J1+iyb9k3i/7g7PbVAd6tMwtqpg8spwIFSVzHG+mbLm3kp+37xnRTqApMaXA?=
 =?us-ascii?Q?5UlnD13hWcRVAd7GIGYoCzyehJumJt9AK+zDy1kSBQM+1ESCoMLV3myvDOgB?=
 =?us-ascii?Q?1fogRfy5OxOSg9wneR9QX16sOP9p0lKx6eqALgb1gXymxAQYOFG5C+1ZCtlB?=
 =?us-ascii?Q?sadlGkbFhn7Ubc/sSdn5ixXL4mr58MviTFJG0nCCsmP7O/SFZW7672va+BVg?=
 =?us-ascii?Q?paK4sXtT/OriGMAUboYiX0xm/yGFHR/Xuh9wPT3exKIb3YCG0aA3F0VHIQF0?=
 =?us-ascii?Q?0DOOdKelDQMdfdMwTyjai08ASmBDEBoOFHlPnP/WIIGx5W6CLKucSg3gcJd6?=
 =?us-ascii?Q?tI4GtEYyfPO2H231qRew3OrnWPoczeXs21Sc/GIiIzfPMik9R4bUsqyV479t?=
 =?us-ascii?Q?B36+yQIpi1KKC1P72W5zmmFhk2SKWu60fjo8IMNw2j/bWDKZ/ObS/4TO/Vrk?=
 =?us-ascii?Q?wkZoRzWATZT+AMohUcoe6yZn1rOrJNeEKPkeKrL5IsbRsg7hHsSEVM1pWZid?=
 =?us-ascii?Q?Scnfpx5XJk0lx1GymqHbkLadwxsMmLPlekbqxoXFBhWRvmvmudHNeuegAgIM?=
 =?us-ascii?Q?e3FftsioRVYNJKhAkf2QbHPeVh4pRPWWZaRuqrOs0TyLUCa9PQG1PX13NSId?=
 =?us-ascii?Q?rgRrNkB//Er2vO7035KTiGjfxVi+5qFaVEof2AmoBzTtO1DJm0DR+7hMDVbG?=
 =?us-ascii?Q?F83/Q8wRQ5OEGwvDoi/njFbb2n0MqPhTfNadNAvui0ejxPFyqRQ97HrcEPJb?=
 =?us-ascii?Q?Kd19Qy51FMLor5i7tbgG2kK7X8NvBaSiMq9uJKf+r/3qInou7TtfjOKXB/j7?=
 =?us-ascii?Q?LCNyhN/rKmagvtrWSKgEJttWNJVS1HhdRcbzIzwXqa3NsYH+sfnOHf3STddh?=
 =?us-ascii?Q?nCsgqin+xpPCs+/4FVh8ALoY6/27+vfAy4MG2uIkXt2RVczypF2q9xPbkZ8D?=
 =?us-ascii?Q?R1T/mstrtr+qYb3e+rEfnQL3b6/sFhIKvrU0yenUkUSYA6Znl1XpITmQ4/C1?=
 =?us-ascii?Q?82fvWz0AmJLUW2njqplyFFDq+WsqVuTlVQTb1xc2Rm29ueB0bQuZlM5C2/CQ?=
 =?us-ascii?Q?mvw/LzrWMhJIwwTjP9SZ1Dhii894enMqU+Q1M2lWNjzlmU18w1jwdXI+58RL?=
 =?us-ascii?Q?2df73BE5EPmNa8Kyt7GmJ+2TZmkNJ5YntTTrTDk1f3/6q9OrFGoug0zRtw4e?=
 =?us-ascii?Q?/3ogOG1eZOMVamtjQjSxtCHybxpT2SZ8hpB7Mk1Pv7dXAaFATKSY/uGWqzXM?=
 =?us-ascii?Q?GD7EhUbrLv3hoZ+zLY6EeCTCPXZTlALk/yu29TSDHv2FT4WEvJu6HPbURc+X?=
 =?us-ascii?Q?xxOvwHl/Pbo7M9A6XsBuYVlIB8Qsw9uEHEkbHQPY+LUQYvzqKtUtLjEU0Ph0?=
 =?us-ascii?Q?ciAO8AT/MSmZnKD5TbkuyjRPfx1SalpzK51Lvjw1n7IMdZ6fMiPBxCdTHfjJ?=
 =?us-ascii?Q?tuqqE0BLsBjYXr/ihrw/7LImqhQ+Avk=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aff6995-ea6f-41ab-8aff-08df5ce4faa6
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:57:43.9180 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tJmN9sBSuQfv52kVlKa2xKCn8mExUYcQ+3zNW1m5IaTQWSqERp+vs3qsVh71R69y0pLTrYruRkN6qCW0cuJWjmdzqcOjRvXph1mxQrsd0Vs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR02MB9398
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:48:54 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

> Add a simple riscv64 test for 'beqi' and 'bnei', both added in the zibi
> extension.
> 
> Note that we're having to emit them via .word directives since toolchain
> support for it isn't available in distros yet.
> 
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  tests/tcg/riscv64/system/meson.build |  5 +++
>  tests/tcg/riscv64/test-zibi.S        | 61 ++++++++++++++++++++++++++++
>  2 files changed, 66 insertions(+)
>  create mode 100644 tests/tcg/riscv64/test-zibi.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a..5c4d4fe8d1 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests += {
>      'cflags': cflags,
>      'qemu_args': ['-cpu', 'max', qemu_args],
>    },
> +
> +  'test-zibi.S': {
> +    'cflags': cflags + ['-march=rv64gcv'],
> +    'qemu_args': ['-cpu', 'rv64,zibi=on', qemu_args],
> +  },
>  }
>  
>  if 'qemu-system-riscv64' in emulators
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
> -- 
> 2.43.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

