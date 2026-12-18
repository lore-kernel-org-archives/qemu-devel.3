Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBCA606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=aRE/FHgl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeTlm-0000vU-R4; Fri, 18 Dec 2026 03:56:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xeTlZ-0000uv-GO; Fri, 18 Dec 2026 03:56:41 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xeTlS-0000nv-Mz; Fri, 18 Dec 2026 03:56:37 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x8hQNTXt7NnQrY/hYxBxDYaMRoUPIARaiiq3pKSfD/1OId38GkuItIrv4kyguWLBIk+46c/1H91mOKj8UlQZdWcPo1Rumgv/h+igYdNM1ozP1Tyk/+X+Xo/2lTRtNr1MyTiOeBd+fTk4ulMHd1e8wQJLWcQeIzU5bD5/vea3tm9t/53aFeUawk01X34R8mSX9XucM2hoV8nv1m6IgYR2neGdIBoRPMYJxyfjLKi9zh5SutE8KLZ/E4YOHQCYvesIZ69Fx1eByAhIi0EAYhy9gLapXleRlvXBjZf94paj97IMTdOaEmfLYCV3AE7NLhJvSjWXSGi8NJbFULCPBvu1Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k81LqZUdOYDr1MJm/NZj2D760sAnnoxU+9z5qWKP8M8=;
 b=cYRbYmoyrnlthQHm6M1WCIk2fzFRBGLdtzW/K+74/I6afxg2uduojmxT4h35pSqn8MyZUhQmo9CYSQh+m618B1dmHJvFh+nnwM8HGhZJx2sGipR0ia5pMJoBEBpiOcsdmAPFWFesd8/793QJ2yZTZL/t4R42orp24wp4p3CxBLLsHes3FVJWUHKneqe77Yeyr+1jKY7nH9zLRnynXcFfU/aLOrengEgtPTT/TmdcQEyLoc+QR5TAvdQrX8+3SXS7APoHTjY3wQkgKTkexbQAIKneTcxSlBEGIpmXk6H7T3cOYjLQmjfg0/ANIe6Gi5QUrNepeJ9K0A1yExqLFPUTXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k81LqZUdOYDr1MJm/NZj2D760sAnnoxU+9z5qWKP8M8=;
 b=aRE/FHgltRzbl/VVgMXb5XH6hQ4qmcIXPWg8fesP+vLpX0dZHCuWy6BZMYhRqYxvDeJopprYVCmDcwZVqqT9WXu+f1AUUjhBpL/O9LlrrZdnbT4JGttYR3Xn7Y51LwNzmv4RWiBFpXg8jxbw3PYWLmabZnBXsejNeVeZxt0gy+OwjbWnNennej0QvF/2fnqoBYdgDe3sjTJvY2OtZmJl0H37EY6Afk14JbDWh2Mkgxx9l6LMqymiJeRtyWWBxK3MR2eF5DrIGdl7emlEFMC9fPaR+dWyDrnjpBRnOi+1etzFFohbecEC32IdBdUAqK/G0jjEVjhDtbinbo32XYKWLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEYPR02MB6827.apcprd02.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 08:56:25 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:56:25 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, hongzhibo@bytedance.com,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH v2 1/2] target/riscv/tcg: Add support for Zibi extension
Date: Fri, 18 Dec 2026 16:56:09 +0800
Message-ID: <20261218085610.13245-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204855.14749-2-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0018.namprd04.prod.outlook.com
 (2603:10b6:a03:217::23) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEYPR02MB6827:EE_
X-MS-PublicTrafficType: Email
client-request-id: a97d1d0a-9846-4e2b-b5f2-179cf9b2f528
request-id: 501f1a7a-c685-494b-d104-08df5ce4cbfc
X-MS-Office365-Filtering-Correlation-Id: 501f1a7a-c685-494b-d104-08df5ce4cbfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261021121427099003|261009223027099003|3023799007|18002099003|22082099003|56012099006|260925022911599003|260925021911599003|261102123227099003|260925021311599003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Wf4erq2XWrDn4R5X2hFoJWHyp1fufHNplDmZWKs4QBRHdYXkyzd3k74LIspY01vGrFh7rTteLIv9fZaOsju+yQbpUypSAuZVXUIWH8kGrP5G2z+jkTqXsDKWCyFrl1NaVR16ZVq0nvifNMCC1El+tDUvaBhxtlxMViOhG7vLhB6NKxuGwzaeGA9M/b8qga8eOP02HnDk09IYeMmp2RSX9LCVD4ALLtYiTnlDkoA06VlrmrREi+92NcQxZ0w5+JxqpBSXvV47lZzk1CEYcYfzUP7h7pn05q6ha4M4TYRyLAGtynHRGIkOnPz1JE6T5uJPCpFuVWgDkt/yAXbMgL0UV5c1TSsiDpwxrGu6UBqUSRbTlmpiDD+T281E3G6HqQ1S4Y+rqsHFvP3/x/hw/WhuB2rnP/+stDP4u+CCoANRMBfzLgRWO+tCuk0rtfKDinSzyVP5XZmoyhsa5YJh41If4T4jDrcptRvdT185/5/mjMzywv7c66DJA/RNKJ6eUBcw/zmPYpCu5lqDJ6vhsYuCYJP7B29yvLuM9ERYfyTTAlRCHFQYD0quKxeglhc4VZkLIV4qCjogIdZxgVvQmgnBlQcn6ZCtwcI7ZCeee1XIYEwWdbmccHs5i/r/ckjLJ2l845olZKV3LaX4zLhFs+0kbR13zW+6asMFAmdU+gv0Q7k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261021121427099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(260925022911599003)(260925021911599003)(261102123227099003)(260925021311599003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nHbu9mN+Ic7ITnt5BltylOTaMczmXtBR7k+8Rq/ZBQD3KGW6Ohyfi9LJaAfW?=
 =?us-ascii?Q?PEmHlG8BDaR2jpMAHZ10FJIBddMcZJpwmZ/GwSxOAcfgIj3MJAGxXrkRpVDn?=
 =?us-ascii?Q?PnagZ4kV05Lsr3/xjbtY2ZIoqPfpTWKTni80SeZb9TGfAB8yH7TPv42+Zw/R?=
 =?us-ascii?Q?ALaPtoy2Wss+NTHVguVa8SShizN2X/jfRaWGuj8SLAPtiHIW6zmpgRhZBN9O?=
 =?us-ascii?Q?FdCE+loezfOmTdDPqynhmQEAfVkvFvTIYsdsXiks/21tV3p2ITDTMBXS/Ic1?=
 =?us-ascii?Q?xb8m5xrKJc/1TUsLotFZY6B5d/Xi52JtIgAEXXGQLyruOF1KYXheddcKhJtS?=
 =?us-ascii?Q?Cfj15nLx7YVjDR/cs64R+8HFun1eDQz7InPoqXm/fOKx10XFShw0Y4Z6JMOJ?=
 =?us-ascii?Q?2a9bBHHJmSxTxMqHEV5h15sRoxYBAGe8a1VxsKzwdTizFJQOl38/6YxbttDE?=
 =?us-ascii?Q?LX34kb6Bi1/403R6JqQUHhvaacLMJpzTfkeFn0Y8gkfEaw0sBdLqfE5/Z3jh?=
 =?us-ascii?Q?E0VyKDHJy1XawpanaevbR6441DK/F1NjrfUXaaAxXaVs9PoGBKN/9R0EAkc+?=
 =?us-ascii?Q?O8EUcNi4p40/QPRoZp7DvyASUD+aU0saG/4HI2f39PHIiRco+RX14Qw1jipL?=
 =?us-ascii?Q?GE4lpQ+NStqpS+epJiAV2WOw3/lh+QKxgCIOoo4z/c81T3Dn8Gm7PsOibTG/?=
 =?us-ascii?Q?4FDU1rnv4LNpzX7tnvNbriUBI4Ekpt3koZkQZyipOowP5fSSRLoCaldsvi4r?=
 =?us-ascii?Q?sa0dBI10qmajkFeE8vkYuuaC5LR9LI9dkaZyzFmm221IsIAvq2tbCk21J2uW?=
 =?us-ascii?Q?+M+t4QApKWcnP7LTgQ492Ec5z+cvgDqYINUu8cg0HenYidEZYlaXLm80QqPH?=
 =?us-ascii?Q?7AHdx5ycabhvWMS/saiv/7AB6v1m9vroxn1iftSX1x0PDeJgImNJZJRHmp9Y?=
 =?us-ascii?Q?sQqq3HTvtnRbwId8UM4aY3PF9CLvnwEybq6R/v2jF/n2E9cNb3kQcUuR04I2?=
 =?us-ascii?Q?LkSi4bwK6EfDTFOSI5Uj6gxPbeT3Rca5fqDJ+lq0HjIvVyKIzsFzjH42cPqu?=
 =?us-ascii?Q?lY7UmHSZYXdyqFumbe2IPgXx5l3Pb6hz+C7Tn6Jj5uh+dvPs3iBfJJs5Wr+o?=
 =?us-ascii?Q?ZW2Atd3EcuZV/f4pC0EPRH86VgAHz9gvsu2u8RJ5OC3isUjnB08N6GrWRw0Q?=
 =?us-ascii?Q?dSAO2v0FATUdB12Yj33iLVS1bJArSTrxmXLPFqVG8B7m5IUUIX8oXRt4+Sty?=
 =?us-ascii?Q?pLm57ub4s8NHRai+QKND/mwy70v7oS38Zh/o+rSpr0EX4uWh8ZYdxN/783LC?=
 =?us-ascii?Q?erJ70Xzc3OGPA0sWi481+yUM4oUgmgm14vurI6hIoKRy7551p6u5Q9JN68no?=
 =?us-ascii?Q?Qh9o0+8yJRHRBdiJDJM2NGHi/La1/7xV1yHYTCe1ybGO5YxIsnuVKXy3yYx9?=
 =?us-ascii?Q?hokIxpivYUKvwiLUW5iAgyOWc6VUNBFanamNWwt9cibnd6DuDynxkOIStlcN?=
 =?us-ascii?Q?q8pZmj2AVIMt+L4hnODDkWGjvXGyE4/PgGojHLtjGhKVjWdUgYvnqCyOKCd8?=
 =?us-ascii?Q?fbuXO8VXxK+bntCuXC+4wn9NjOf6/zTg5fPo363Nk2tMcdymgfaTL+rOCfvJ?=
 =?us-ascii?Q?kcHJNNT7p0vz92il7Yz7upkcKmSKUBIp0xHu7cGpCJPPJT6o/C/t3DAC6TAk?=
 =?us-ascii?Q?dzs4xqs7g+hLKtTlVPKUYu31ujwBGMNrGZyuaiWFy1oa3iVLg5HKxYX84vOq?=
 =?us-ascii?Q?tUr1XdjegviU1strcDxbtaBtJ1WO9V0=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 501f1a7a-c685-494b-d104-08df5ce4cbfc
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:56:25.6438 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DWM6pMpCgxFRXKbuI/2YCMCIbw79ltj8niHqaEQfsrYEZKiiFZxLw/255gIR0cEuekXp/r6xgmnxO3Tw8c4vVCayv3ArRpR0zAS1/dHgqQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB6827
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

On Thu, 17 Dec 2026 17:48:53 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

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
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  disas/riscv-op.c.inc                          |  2 +
>  disas/riscv.c                                 | 13 +++
>  disas/riscv.h                                 |  2 +
>  target/riscv/cpu.c                            |  1 +
>  target/riscv/cpu_cfg_fields.h.inc             |  1 +
>  target/riscv/insn32.decode                    |  8 ++
>  .../riscv/tcg/insn_trans/trans_rvzibi.c.inc   | 86 +++++++++++++++++++
>  target/riscv/tcg/translate.c                  |  6 ++
>  8 files changed, 119 insertions(+)
>  create mode 100644 target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
> 
> diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
> index 425473ee61..94eb3deecc 100644
> --- a/disas/riscv-op.c.inc
> +++ b/disas/riscv-op.c.inc
> @@ -73,6 +73,7 @@ OP(auipc, "auipc", rv_codec_u, rv_fmt_rd_uoffset)
>  OP(bclr, "bclr", rv_codec_r, rv_fmt_rd_rs1_rs2)
>  OP(bclri, "bclri", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
>  OP(beq, "beq", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_beq)
> +OP(beqi, "beqi", rv_codec_bi, rv_fmt_rs1_imm1_offset)
>  OP(beqz, "beqz", rv_codec_illegal, rv_fmt_rs1_offset)
>  OP(bext, "bext", rv_codec_r, rv_fmt_rd_rs1_rs2)
>  OP(bexti, "bexti", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
> @@ -87,6 +88,7 @@ OP(blt, "blt", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_blt)
>  OP(bltu, "bltu", rv_codec_sb, rv_fmt_rs1_rs2_offset)
>  OP(bltz, "bltz", rv_codec_illegal, rv_fmt_rs1_offset)
>  OP(bne, "bne", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_bne)
> +OP(bnei, "bnei", rv_codec_bi, rv_fmt_rs1_imm1_offset)
>  OP(bnez, "bnez", rv_codec_illegal, rv_fmt_rs1_offset)
>  OP(brev8, "brev8", rv_codec_r, rv_fmt_rd_rs1)
>  OP(bset, "bset", rv_codec_r, rv_fmt_rd_rs1_rs2)
> diff --git a/disas/riscv.c b/disas/riscv.c
> index ca0d6e90b3..39c10eb58f 100644
> --- a/disas/riscv.c
> +++ b/disas/riscv.c
> @@ -623,6 +623,12 @@ static uint32_t operand_imml(rv_inst inst)
>      return extract32(inst, 20, 6);
>  }
>  
> +static int32_t operand_bi(rv_inst inst)
> +{
> +    uint32_t cimm = extract32(inst, 20, 5);
> +    return cimm == 0 ? -1 : cimm;
> +}
> +
>  static uint32_t calculate_stack_adj(rv_isa isa, uint32_t rlist, uint32_t spimm)
>  {
>      int xlen_bytes_log2 = isa == rv64 ? 3 : 2;
> @@ -2502,6 +2508,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
>              switch ((inst >> 12) & 0b111) {
>              case 0: return &op_beq;
>              case 1: return &op_bne;
> +            case 2: return &op_beqi;
> +            case 3: return &op_bnei;
>              case 4: return &op_blt;
>              case 5: return &op_bge;
>              case 6: return &op_bltu;
> @@ -3105,6 +3113,11 @@ static void decode_inst_operands(rv_decode *dec, rv_isa isa,
>          dec->rs2 = operand_rs2(inst);
>          dec->imm = operand_mop_rr_imm(inst);
>          break;
> +    case rv_codec_bi:
> +        dec->rs1 = operand_rs1(inst);
> +        dec->imm = operand_sbimm12(inst);
> +        dec->imm1 = operand_bi(inst);
> +        break;
>      default:
>          g_assert_not_reached();
>      }
> diff --git a/disas/riscv.h b/disas/riscv.h
> index 4f1ffc4ae0..799d236f8e 100644
> --- a/disas/riscv.h
> +++ b/disas/riscv.h
> @@ -163,6 +163,7 @@ typedef enum {
>      rv_codec_cmop_ss,
>      rv_codec_mop_r,
>      rv_codec_mop_rr,
> +    rv_codec_bi,
>  } rv_codec;
>  
>  /* structures */
> @@ -291,5 +292,6 @@ typedef struct {
>  #define rv_fmt_cmop                   "O.i"
>  #define rv_fmt_mop_r                  "O.i\t0,1"
>  #define rv_fmt_mop_rr                 "O.i\t0,1,2"
> +#define rv_fmt_rs1_imm1_offset        "O\t1,j,o"
>  
>  #endif /* DISAS_RISCV_H */
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 68ccd67acd..a0fb3c23d8 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -163,6 +163,7 @@ static void riscv_cpu_cfg_merge(RISCVCPUConfig *dest, const RISCVCPUConfig *src)
>   * instead.
>   */
>  const RISCVIsaExtData isa_edata_arr[] = {
> +    ISA_EXT_DATA_ENTRY(zibi, PRIV_VERSION_1_13_0, ext_zibi),
>      ISA_INTERNAL_EXT_DATA_ENTRY(zic64b, PRIV_VERSION_1_12_0, ext_zic64b),
>      ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
>      ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
> diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
> index 85fc3ad8bb..12c5d33e00 100644
> --- a/target/riscv/cpu_cfg_fields.h.inc
> +++ b/target/riscv/cpu_cfg_fields.h.inc
> @@ -30,6 +30,7 @@ BOOL_FIELD(ext_zks)
>  BOOL_FIELD(ext_zksed)
>  BOOL_FIELD(ext_zksh)
>  BOOL_FIELD(ext_zkt)
> +BOOL_FIELD(ext_zibi)
>  BOOL_FIELD(ext_zifencei)
>  BOOL_FIELD(ext_zicntr)
>  BOOL_FIELD(ext_zicsr)
> diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
> index 795badc8a7..6805047e11 100644
> --- a/target/riscv/insn32.decode
> +++ b/target/riscv/insn32.decode
> @@ -40,6 +40,7 @@
>  %imm_z6   26:1 15:5
>  %imm_mop5 30:1 26:2 20:2
>  %imm_mop3 30:1 26:2
> +%imm_bi   20:5                   !function=ex_bi
>  
>  # Argument sets:
>  &empty
> @@ -60,6 +61,7 @@
>  &k_aes     shamt rs2 rs1 rd
>  &mop5 imm rd rs1
>  &mop3 imm rd rs1 rs2
> +&bi   imm imm2 rs1
>  
>  # Formats 32:
>  @r       .......   ..... ..... ... ..... ....... &r                %rs2 %rs1 %rd
> @@ -111,6 +113,8 @@
>  # Formats 128:
>  @sh6       ...... ...... ..... ... ..... ....... &shift shamt=%sh6 %rs1 %rd
>  
> +@bi      ....... ..... ... .. ... ..... ....... &bi imm=%imm_b imm2=%imm_bi rs1=%rs1
> +
>  # *** Privileged Instructions ***
>  ecall       000000000000     00000 000 00000 1110011
>  ebreak      000000000001     00000 000 00000 1110011
> @@ -1097,3 +1101,7 @@ vwabda_vv     111101 . ..... ..... 000 ..... 1010111 @r_vm
>  vwabda_vx     111101 . ..... ..... 100 ..... 1010111 @r_vm
>  vwabdau_vv    111110 . ..... ..... 000 ..... 1010111 @r_vm
>  vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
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
>      return imm;
>  }
>  
> +static int ex_bi(DisasContext *ctx, int imm)
> +{
> +    return imm == 0 ? -1 : imm;
> +}
> +
>  /* Include the auto-generated decoder for 32 bit insn */
>  #include "decode-insn32.c.inc"
>  
> @@ -1233,6 +1238,7 @@ static uint32_t opcode_at(DisasContextBase *dcbase, target_ulong pc)
>  #include "insn_trans/trans_xmips.c.inc"
>  #include "insn_trans/trans_xlrbr.c.inc"
>  #include "insn_trans/trans_xsf.c.inc"
> +#include "insn_trans/trans_rvzibi.c.inc"
>  
>  /* Include the auto-generated decoder for 16 bit insn */
>  #include "decode-insn16.c.inc"
> -- 
> 2.43.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

