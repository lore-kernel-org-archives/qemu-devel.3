Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2041606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=iW0V+BJD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbX2w-0005fD-Fa; Thu, 10 Dec 2026 00:50:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX2u-0005eg-JS; Thu, 10 Dec 2026 00:50:24 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX2s-0000XF-L6; Thu, 10 Dec 2026 00:50:24 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zS3OGJxIZGGHwjXHwW2lcFprMp6VW+uegUXwYLPypbauwwmpPRB3ERWy04MY72V8nX7CzpPagZd/JCLGTSKan9FQ0lSb6gk1DBujh1wLJQpRvC8ixc9gxij/fsMW/Wtos+zfV+RtDyl5EN/Gai0/T89a7FQ3hDz4uAtPC+sT6vHljuLxaUA9QT7Bacslw/TmgeGlnZ2fLsKWjEmDw6gf5v3Ek79GsOpUun9Tp5yCCsDbZ+pa+x3SOSusLEsSW2mcSZlpoy1eFrXRy8znpRBjUTLXEi0PAaucoJb9C8teqBdOa0oA7qr7RZPzvtuyURtGs438e18P+QAX+D6Dao+gBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Cec+QpOZgONlROOR5/zMDDGzOYXDysYiwnER99D/MY=;
 b=aMqvk7h0gqd2epjgeo7zvlsmcCI7pAbrKJ9jebViauNpU/gSKsp1T7Ga1YDKkzVc84LBUWPJKVIdH00+ED/NYJ980s+G2NUBkNEuBg++dSfyGYXrCt2tGhMMokYawh7VM7MiQ1iynGCJdyaICknstW0LLSdN6t1O4cZhPmxjwwcJC7gBGELuZlFAdF/0ZRlbm7SEZ2FFd3BlBqnd9YN1YQ8ZvgF0j1mcBuRQ7DG/MCTBLLPMKjp/R9ZK26ISinJu2K15Vv3+rw4CkXvB/y+REjqupsMfGKrKDvQyxxlpHKGfL28k93X/CD3zb0vTdy25qQE33WbSudX1BRaU7giwDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Cec+QpOZgONlROOR5/zMDDGzOYXDysYiwnER99D/MY=;
 b=iW0V+BJD7V3lCCE1uyMAvTfdN5Es6hQiZMKSF0/DPHLrZZTY68Org3AD+6KOjFT/xXj+pdvqtaH8UdygnthW/6Mgi8H3akkv1KzdQmdHGqmCU2m4uogAAa6esTq7a+JAM6yooBY0h2HNcDFMa80NC0Z2edrLuoSeriayrA1xx0gapkJVnjWjblnRN6ajgPXHlC9Tm2uws3Jpo2FmRnTzUPEBDHUEA/908z3PlrGa5bhBMYQjpoRN9j1+oIAIwWocULm0/4RqYqtgiSwxmdbVDvhEM0DbS81m1wohlZLiQouCVleEXyKwjuwKJ5YUIzHxnN72zTiZTkSubkPGk4qSyA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by TY0PR02MB6857.apcprd02.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 05:50:15 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:50:15 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH 01/12] target/riscv/csr.c: make htinst writable
Date: Thu, 10 Dec 2026 13:49:58 +0800
Message-ID: <20261210055000.68819-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210000118.1212-2-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH0PR13CA0014.namprd13.prod.outlook.com
 (2603:10b6:510:343::14) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|TY0PR02MB6857:EE_
X-MS-PublicTrafficType: Email
client-request-id: 35a29aa5-af8b-4ec6-8188-e52abfdaf45f
request-id: e910fe28-9757-425c-1a32-08df56817695
X-MS-Office365-Filtering-Correlation-Id: e910fe28-9757-425c-1a32-08df56817695
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|260925021911599003|260925021311599003|260925022911599003|261021121427099003|261026140227099003|10067099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006;
X-Microsoft-Antispam-Message-Info: wddUF2Y1ZGlXMjW4AO6gq5/MwclcGBTtge6nrnyR9F92jQr0pegtUBr3o4uufXxC+GJ78wPXS53Hm3oOPsJf4YdxAA6Km/k0WaOzJDRX5IoSaVr2HtA92n8IA7rEighiSj7fGePw4Lh7Ax+xvGLgBxuKXz6E4HmgR7yfwiCZoh54QJRFl+YA5kv8I57F2wfVjjOffmb+JTuxwUSfqOu+IjofqX/4U7aOPNhWA2vANCo7jLIESG+5qf74+FLMSY5f2o3+TjyWvLrX63hrHKv4VLUdsjX8B18MB83WCAzyic2rMiXLKWss/cdIZlFykRmU1aM9sIA23xUV9Jb1mcvPKXmGTB5sNNuH1xRbddAAG+o0vZNate5JJfssU0SXdWr4+zcZSE12qzzCNKcjzDrsk5JndKU5DXDNQGJGOY1QWoR252l4tKfgNn8AI6yF9ScuheEGCn/JAN1pZ9gvz7Dkbyx5BHT/RftShm/x6TEy8BWFZI6hEA5BZ69ql0NDyp+r8WaecQlUNcTjJhgM636BoexOuYQvF25H6svnd4Gv9yW/k1J7bNLu+OqmdP4r9MkqErr9eO4Uwefrp+aVUbzNTA1Y1bIegPh3PiuuADDV5zGgEn5+nkK1vpU2pFfuBubXwEjL5FXgIm9h7a7W+zrTateSX1G2JJtwgDqh9P1ytho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021121427099003)(261026140227099003)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4oGLbl87xhxXVAfiSLGt5b2Q9c4cxDXsDr3KxPV97yfdw3AicDmt42lMLG//?=
 =?us-ascii?Q?I18OTHdg04h/jXNBJd0o7ZPIIb0hl0LQTXStdOXY4d6k//YPpZL3JyCme3US?=
 =?us-ascii?Q?5lV4FEvEqYMVDcgA3rgxp70HzR7Dg84a6fneUnLPS0GFzLPeEWVJjKe7zBnh?=
 =?us-ascii?Q?B2SHADSbSngtn77N2Pw2jkTdYnkmDV63J3L1b9HdLwRmCfK9yGoZfVjwwtR5?=
 =?us-ascii?Q?EkOYAZYLT/hbZXstgirMSpWdohSR/Tq89GpQXUQRpdBbPfyGhH8vcq3dCqW3?=
 =?us-ascii?Q?BpdhsLHT7dA42tvzpbzoWCl1cNl46ukEyvsvUwCjM84zrqFbzjVNKniUFfms?=
 =?us-ascii?Q?UhknyNPggnAD/0xb5jC8hKry+Umqxhi7K5xv7WbsoSsgDVbzmetUeHezSOyn?=
 =?us-ascii?Q?5iK6bNJ3zb6Zyf9LqBbVjwa2TjS+YKh5jg/ZGaHbUzLoIa8mVjxVayPzhGkQ?=
 =?us-ascii?Q?4rfTaFX0JZ9Qb/Ulco3tAtFI2k8s/mF5uOU2fR5m9G2ghJ3FDC+9klv+qqQe?=
 =?us-ascii?Q?57sxoZb4zR+9I5bI+ViOa14Dmh3C/SecSUznKgcG0n7vAeevj6NgarWEXrG8?=
 =?us-ascii?Q?pg6Go9kGRWZtwRY6Pg5gibJnyvfptjJg1RZ01j7TCH/oZh7Z6hLYNV89HcAa?=
 =?us-ascii?Q?VDaivzha39fmroFmHriBzKbcg+i9VAO25Cebk3bClRqDABRjq7WqTBB5qZnD?=
 =?us-ascii?Q?dG7iRd2pJ3PDKyajRP/UnyOWGZJqhZx38CsV+QxBX0wHtkrGUQVbjqWvIRlP?=
 =?us-ascii?Q?nHo7ZeTrCZVbyKpSY/2mskhHUyGoaBwxJhoT9w1BJYV2AcphCtveRGsvre3B?=
 =?us-ascii?Q?cLU7s0f6jPkiP2ddottEa0RyjvwAyyysOl/sEynwQiNqfV26EBy+1NVbuGVE?=
 =?us-ascii?Q?8KHDi/3+6VbCksZCJFWx3vbB+kTtg2EyHjJaG/KNuv91fFtH28JSOO4AUMr1?=
 =?us-ascii?Q?3MIM9XSbc9pvmFZiu2f1cT+IiWxZMo5G2UctyyZEpHMDWymP2qIFYB1M6EiO?=
 =?us-ascii?Q?MZUChC12p72qK0G1JxOjbVaH8yiiq0SzH7/vAiPVaFuSwdnOoVQBSsoRyffL?=
 =?us-ascii?Q?BhT4cU89GAUQ2tGER3cPLb19qUEQHapB5tOwhkXUDg3ofMKw7ifK4XPUCEnG?=
 =?us-ascii?Q?vQ/6IYvznNsqDB2jYclovmzKqgsPp4RRF9K4THX+YHTHw0Ht0tuLUvrmNecY?=
 =?us-ascii?Q?9IA28q+28Cjln+f9JO2OXChwprUV/IBIH0lxz01GISfOQeuqFkx48qO9uDX9?=
 =?us-ascii?Q?/g/sEzOxbFnaoGn2mXC7uqmQWneJWSVHA21cw9qAm2lIBcDNp6CICMcmreq0?=
 =?us-ascii?Q?TQmYRhLwVZEvfeuPgfo002JptoRN0FlFfzQLn+AbEYfcEIHH+orB0b5+8pSu?=
 =?us-ascii?Q?lblWslNJOMpSNMofIXm+6L4ONiqbdOmhbUPg5Zr1TDAn0NZKN/jP01LZfdcc?=
 =?us-ascii?Q?kyWrydxpUt20pj/s9a+u1icnwdLyqgR9BIUY2soayRVZMlE4OFgW0WzMW3Uo?=
 =?us-ascii?Q?/mk3vcvV2OBmRnTGMMQKar6aPWbuuPmPeAh2bVQ+OnfykUPFxStt+mCRcWjd?=
 =?us-ascii?Q?hDg60kyKRihoD3fzskFEO+YOLwVTSnaGayXb1sZoojCNg5TgXe+4A1XDO/2b?=
 =?us-ascii?Q?F0v0VUYwB/KfZ85ET28ZZCezaAxvMonALy3rWK7ZVZgXBmTNheI/zVgqcSmD?=
 =?us-ascii?Q?Rb5JZPdwAkoBdcfopcnm/Z6oFPvpL+DMqO7iBTt9Q0xMRcLDd5kLAQH8J3Gp?=
 =?us-ascii?Q?Gwbjm93C3TKplC0+xnKF3/Hnqn86E2A=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e910fe28-9757-425c-1a32-08df56817695
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:50:15.1773 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZXygrenrffhYgZGZJdYAMcFtlS76hk3lM497oUmu/Ta+EZtuF/jfevFqmT9bIpsZXos23e3VSeX+8PocMJOOkj9Pf+cKY73qP9tqERg/qKg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR02MB6857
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

On Wed,  9 Dec 2026 21:01:07 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

> HTINST is a WARL CSR and we can't just ignore writes to it.  We can
> either zero it or accept the written val at face value.
> 
> htval and others accept the written val as is, thus we're doing the
> same.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
> Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/csr.c               |  1 +
>  tests/tcg/riscv64/system/meson.build |  5 +++
>  tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
>  3 files changed, 60 insertions(+)
>  create mode 100644 tests/tcg/riscv64/test-htinst-w.S
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index b4288b5576..ea093606a6 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5403,6 +5403,7 @@ static RISCVException read_htinst(CPURISCVState *env, int csrno,
>  static RISCVException write_htinst(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>  {
> +    env->htinst = val;
>      return RISCV_EXCP_NONE;
>  }
>  
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a..ad12c770f9 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests += {
>      'cflags': cflags,
>      'qemu_args': ['-cpu', 'max', qemu_args],
>    },
> +
> +  'test-htinst-w.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>  }
>  
>  if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-htinst-w.S b/tests/tcg/riscv64/test-htinst-w.S
> new file mode 100644
> index 0000000000..c7eb64d0dc
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-htinst-w.S
> @@ -0,0 +1,54 @@
> +/*
> + * Test if htinst is writable.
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
> +	li	t0, 0x8000
> +	csrw	htinst, t0
> +	csrr	t1, htinst
> +	bne	t0, t1, _fail
> +
> +	csrw	htinst, x0
> +	csrr	t1, htinst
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

