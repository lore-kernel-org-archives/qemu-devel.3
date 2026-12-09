Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D75606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=AbbD5u9B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbE7c-0005Gf-8e; Wed, 09 Dec 2026 04:38:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbE7V-0005GB-Q1; Wed, 09 Dec 2026 04:37:54 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbE7S-0006SY-R5; Wed, 09 Dec 2026 04:37:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S4tUNyk6UEwylhTl3ABPn8zcPzVjZ/P969tlKnyTPY1KGNVIuY8/UHk5/3PmwiusU3cVTHxC0/0mO0OnprDkR//q+uC1NOJ8j4uhkhzyekmSQFOenq/20n9HOKesWO/BVWn7/iJZnbpjQrhhvU0QhTYWVWHUBIkqjPJjhvuuzaUrC6tysLj2ieNP0uU4TNlai/kKo0EhH5wcBUG6RIaHsvYMXgEjXI3SIgnUTGXyWbDZ7zY7/szApnGwxtd7JWCcokMVOZMyNr5Io+yB367MG65wm5WHZXeXz8Fh/7sIhQmz64LYryQ2BYhKDk4t2Jt54lleiMOfOef7IDDuZor4hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lln3C0QnJvGw53dt2Ik5UyBJIysdBf4LTWx0IhC5tD4=;
 b=ecpgh0xlHjoQeoQMXCMjkXUc7vOJor37OvLOvnuUoDiSoDKKXV5+8s/DNvbL9kfy6JnogYVv6pQMbl9b19ghuUoI+Y3s6chCde3y0DDy9i52c952oKiMLr159ASmUMP1riUX9sCIjmxH/u0v1p/+n3Nwxlaf7lrUXW7yJspcXd3nxiLQqVYX+FiWl/pWrR8gIADDfnYfXakA2iX8YfZbVj9+CIjXZDxwa55zFStG6KajhV7CIAQ2DoN3oKjykL4odKSXl6DuLOlq2rZZcKCR2EL/lFBZovC/BKrgqX25hhAhY7R47FnQo6r+G4Lfi/fkuOwlkclD1RMudIlFwmd9Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lln3C0QnJvGw53dt2Ik5UyBJIysdBf4LTWx0IhC5tD4=;
 b=AbbD5u9BxTmQkgnUOpX1entVuoksdREUX1n7z77EQwq7M6VkG5O1AO9RkYTw9HLpePfIiQK4+7+tQXgzOUD9P8LyR1TGJk8xz3HggOYu0IpFeLesdntDM45J1UQ0lSr0gKSCIskouUFRXgCtMqReWsAVkm/UZFQhTsrPwI5TE7YzTl/Pive11o+JjhksIYO3YJZUA0Fy3fOTzOyqUteF7EW7Oc1ZOfa8FH9M8KReoVeKWxAuze61BvsG+2SV2RQwPC/kFFs7TSm5osiC5gXhozcW3LXnq2VhCMXJ9D2oqqhR0y+6pifWIe2JbEUFZUxPfL5qGyKfr+Bx/v4PNsLBRw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KU2PPFE04A6CE19.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 09:37:43 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:37:43 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH] target/riscv: add RVTSO memory ordering for
 floating-point memory accesses
Date: Wed,  9 Dec 2026 17:37:25 +0800
Message-ID: <20261209093727.50728-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205-fix-rvtso-float-ldst-v1-1-732e67e99e9b@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH0PR07CA0035.namprd07.prod.outlook.com
 (2603:10b6:510:e::10) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KU2PPFE04A6CE19:EE_
X-MS-PublicTrafficType: Email
client-request-id: a5309df8-36d3-406e-9239-fb7d0901183c
request-id: 635e9621-7f0d-468c-fa22-08df55d812f6
X-MS-Office365-Filtering-Correlation-Id: 635e9621-7f0d-468c-fa22-08df55d812f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261021121427099003|261022105027099003|261028144727099003|10067099003|261009223027099003|261102123227099003|261026140227099003|22082099003|18002099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: FnWQUEI3keiFFcHOFKCBVrlUKx9oXmwg74A55PvsuQ6ugFhohrL7YrkPX6Xx3N8xLRG1vj+rGMp5+IVl1IbMhsw+uQ0vhtj9RhQUs4zA8IVSLGDPMAhAbW3S3CYALrWCa0n5tsA3D+Z6S6v2qNMPqJJ03DnMsxC++1XRYiGeTU8hHiwHlhZ1DKUKEtvGayiQdp3gVdUEBKxXErSwUpiAVNBg9/K10AOMoXGmz/poYr1ED1scA8aEkjtjw20d5a9CcD8T1O0/xsvc9gmuKU39jriHvCbQHmSxlUoq8HdxABnEua+Z8ZO6NiFYjshepLJ9IUqkisE1f1Xd+H+wgQoRlm470Xq/UIbqEnYlCwtVvRJ+Nq0mUB5JKEeW/Yb83OhX+Vo5G7B5yb0mbog2gO4q1Mly2iZTfB8fJB5lKEzxx6vR5kiZdhhoPvHxig8f1odLy9H0iOfqdbjh2RSus62Tffp++nYM4sor8yU7CCFx1hYdZwDw4CuPVcQlupTLBYjyF7+N0T0wfeIyZ2fikkQGYFCLeApYGwXaQZOcWMD5CPUsZyE7nPGKbwnko//PNsvbcMocn8t14Mftod78TR9X1pO7K311l+moKagMOYxAoKBrmyLWW4dCzK8kkgHlQMYE5nMI7shuphghCmnJnlN/J4mXdbMeXtnedBHKOoWQzd0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261021121427099003)(261022105027099003)(261028144727099003)(10067099003)(261009223027099003)(261102123227099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZoJQj1tCpsvRg13W+ERoORks9lg6nBsQK7yoGE7zXRhSCiH+XdtYCLgH35D8?=
 =?us-ascii?Q?Go9924toA9AhKSFRCngaOlpE4SraM0ftXa8sKedU+1FuOdkp4sRp8JatuGUp?=
 =?us-ascii?Q?DoGEMNE3R2nhZuoQpMs7pPYiajo3NfTnoVeSWyQX2nqc95HLPYy5iJ2tojWW?=
 =?us-ascii?Q?+hxQg9c5RoONSNAzOwrm5NgCcQV0K5XxVjbl4YXNlFFBeyQ0ROzx1NjyHY+G?=
 =?us-ascii?Q?OhQHfWn8kr8lmw3pOhq7knMScuio8igUAt4JVMEZObv4o5L2F+39BZg1CxhY?=
 =?us-ascii?Q?jVqE6TAnlvVJ7pMLHWfbOxmtO7SowlvnLQFPAawkWo3qLAaNbai+UYs+AAHL?=
 =?us-ascii?Q?Qbr6V4tv+mk0KGgbHyAi+13AHwTm2YKDfEQZnRzqkYykS/+utgSl+dRDWEW9?=
 =?us-ascii?Q?0f5nCgEtshq9z30vJdDIVjOA3WvUvMJE6jBQouNZ1KXDRj1kKLGhCp6fIEpB?=
 =?us-ascii?Q?ddQFFHkMZd9JkIiSuh/ByHAFnZ8VY201NgREYd92n2dWEDoy2B0GVHsnFPQM?=
 =?us-ascii?Q?EWMZ+DHey7fkQXJGWcdynTTds/Acy7eWQJJArpODOJ3nuaPSzu2oftrxdiu7?=
 =?us-ascii?Q?vrzQlrQ5gFMgN2w2KIWZeiJDi2F+MZfJ/cK1/AbkywopjH1KH4yA8rJtvCgU?=
 =?us-ascii?Q?7qlgEL3ygH3yJvsVPuHQwXy9Xc130RSdd0dWvB9zb3/Gt5NHBVpLQ1dgOt4l?=
 =?us-ascii?Q?H2vEt/Lvt2AC93xS2DXZrdluzXM6DCR1frI2aOOH2+O3G2FDn5q601zAE5Hr?=
 =?us-ascii?Q?h/nsMEzlEc+Hu8SCewR8vuVcPVUdS6xz8QnLf1U+o0zuivXjke7Ocv2SS+eJ?=
 =?us-ascii?Q?kL7vb4bSWJYUvhFbjWKWQEjh/cMYFGJs2/IteLK5SCGh6F09nQP+qEgMqLBH?=
 =?us-ascii?Q?si+AEEdryTmnKXVE2jtnXdfVkJkxO7uPw1fY03J8RfmoNLzEB8lRi0RHJiCY?=
 =?us-ascii?Q?IZDm4k1XN97Ljsxy4i9pD0plnqrIiy87GT/zp9Rvnjfx/tjRjuOjAiBtcaMP?=
 =?us-ascii?Q?m7cIssX4uy/6ySlSWkA4z+FI1f1tWmNq/tXCJt5dzXTcLMP/fP7JTASc7+Mg?=
 =?us-ascii?Q?vXy5lKVjGyTB0N56sQv6BATul7/okkf+8Bw6cDWKTc/HcTeD2ldq5+3lfNeE?=
 =?us-ascii?Q?wJpID1aehvNILHj8OSkizaLQ1Nwj+yZQOUe+STvQ4YIin7aWzb0MoH1cRILS?=
 =?us-ascii?Q?iFkSO2Ql7W0xUTiRsyPgRGiO0vDhPekZjro2hKzUHWXfcwqRXK/v4U2fBJQ/?=
 =?us-ascii?Q?Ge+Sn3ygZ5Z9P5K6qqhTX4ACcrnf4iTHhOz6cBnyJLPSiDEU2nzVTXOd9P6o?=
 =?us-ascii?Q?b6YahuEMGFd2khzALbuW3VfYpD0n0WowLb25NqB+ovO/FjPYFj5Nvmt2A2FD?=
 =?us-ascii?Q?ZxPNnzb+kHoND1GZiG+29HkfQdhRgFvm1T1M1nWczdwjj0A3D41SS556cKmC?=
 =?us-ascii?Q?ug0eVlXsEtpaGOpMXk84NB0RAqcJ4jDsDcTm4xixCJUvvYwKp0To0zArXWKd?=
 =?us-ascii?Q?8bjm96exQNzbyFvEu7iANI9quK5qozDPPopB4qBTnhIRMxKvs3kLkkzBoeyh?=
 =?us-ascii?Q?QEu8I1nUcgNLqiEMPYwWxkZEkveoXPqRjZQIZifomnW5yv3jhd4vCfx8WuIs?=
 =?us-ascii?Q?xGO26R7VnlSfBAGATUatyspDOTj+fKUz202IcH1LR7HHFzWlumMpJCQEq/t1?=
 =?us-ascii?Q?V41Z9TqFPuGdBRx0AUvmzY7Wqu+kMpM7AJHdMILCYSko7teqebIh36BfViEV?=
 =?us-ascii?Q?xJhPxLarNB5LMcuu7pMIrGMMwgiBfNI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 635e9621-7f0d-468c-fa22-08df55d812f6
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:37:43.1039 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2AUaYNnOpeIV4za0dvQKwLnhshATKv19JnPeXahyn+RL2ZNRPVOfjjljnJEq8kGoAyrvLy20WN5s+ZXlpXJAOyCfZ0+T0Bxg6Vlk4Hd6HpI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPFE04A6CE19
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

On Sat, 05 Dec 2026 13:27:43 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> The RISC-V Ztso extension provides default memory ordering of:
>     R -> R,  R -> W,  W -> W,  without W -> R,
> but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
> currently lack the ordering listed above. This may not satisfy the guest
> requirements on hosts with weak memory ordering.
> This patch adds the above ordering in these functions.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/insn_trans/trans_rvd.c.inc   |  9 +++++++++
>  target/riscv/tcg/insn_trans/trans_rvf.c.inc   | 10 ++++++++++
>  target/riscv/tcg/insn_trans/trans_rvzfh.c.inc |  8 ++++++++
>  3 files changed, 27 insertions(+)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvd.c.inc b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
> index 1be2bee9465d9d0cdc5195bf0ca37d7c542d09ed..462169002d29e4f3614772f479c6500ec0b78748 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvd.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
> @@ -69,6 +69,10 @@ static bool trans_fld(DisasContext *ctx, arg_fld *a)
>      addr = get_address(ctx, a->rs1, a->imm);
>      tcg_gen_qemu_ld_i64(cpu_fpr[a->rd], addr, ctx->mem_idx, memop);
>  
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      mark_fs_dirty(ctx);
>      return true;
>  }
> @@ -95,6 +99,11 @@ static bool trans_fsd(DisasContext *ctx, arg_fsd *a)
>  
>      decode_save_opc(ctx, 0);
>      addr = get_address(ctx, a->rs1, a->imm);
> +
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
>      return true;
>  }
> diff --git a/target/riscv/tcg/insn_trans/trans_rvf.c.inc b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
> index 636dec1664dea9a80d88d9c1c78f55339c517eb8..45563c624b4a14308687207947596f96233e7738 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvf.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
> @@ -60,6 +60,11 @@ static bool trans_flw(DisasContext *ctx, arg_flw *a)
>      addr = get_address(ctx, a->rs1, a->imm);
>      dest = cpu_fpr[a->rd];
>      tcg_gen_qemu_ld_i64(dest, addr, ctx->mem_idx, memop);
> +
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      gen_nanbox_s(dest, dest);
>  
>      mark_fs_dirty(ctx);
> @@ -84,6 +89,11 @@ static bool trans_fsw(DisasContext *ctx, arg_fsw *a)
>  
>      decode_save_opc(ctx, 0);
>      addr = get_address(ctx, a->rs1, a->imm);
> +
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
>      return true;
>  }
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> index 4af717ce54caefa1c0fe4e148d781f2990b74d85..88a94d74c970c898dab910c7edc4e21bdad09564 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> @@ -65,6 +65,10 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
>      tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
>      gen_nanbox_h(dest, dest);
>  
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      mark_fs_dirty(ctx);
>      return true;
>  }
> @@ -89,6 +93,10 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
>          t0 = temp;
>      }
>  
> +    if (ctx->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
>  
>      return true;
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261205-fix-rvtso-float-ldst-d898328469e9
> 
> Best regards,
> -- 
> WX Chen <wxchen0913@gmail.com>
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

