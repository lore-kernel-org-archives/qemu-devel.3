Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B0606A339
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=E/dHn2H5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbrLo-0002oP-J4; Thu, 10 Dec 2026 22:31:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrLm-0002o8-RD; Thu, 10 Dec 2026 22:31:14 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrLk-0001Xv-J7; Thu, 10 Dec 2026 22:31:14 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z/3T+3ZtKU0pCxaVUk3n6knHMtPSjIO/nHlX1JvfoqQOA+1XUypy5mRIqtdyXo/XPNsoghzxmvccEq0/Fioj4Blx2deYJ1Bm2F9a5yq0R1dqz5eCzaBAAE0ZRzMnL/odhYE5v//heNnm+M5V5srXBDGr+ovC3HtP2+MonamOc78OVgYanDFpf0XlWekLQu0isbKHewKBHd6vtcHHvaU0yQF+tUGpQ1ovpfKZU/ZsD8QFJvEykONt0cpWqZo+U+vSaWyEfuxD4WcxMD8G9wezA/YhbFdSdHk2A8hU8XJIM4dFslR8lZ8MDY5VrQr5DFkTF7LZiZPJ4LNqwlYg4s2xOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7qy73fRlA48llcJiRetYjEgIgPBrLg86yGysKVpGTtM=;
 b=STYl5l1DG0SsnH4PpSiw+d33BLEYAhObwMTLo+NTPHG24eoQTSXPqGBFZg/ux6gAJ7LlljzbOE1P+QS6Eh0wGM9qGhCmPXjENoT3BqkOm/ajez40EQCHLH27m06BYp01pKLlO+D1f4RDIukucXI4xUdinuwaxqMpq6sJjLT5AaJzBELq2hLa1c9/QmrxRcI0g1OODxvhxeMwG0ofr27gjuNh2kxh5/GqRMJJDvla1Lt0hoOvFX56E5FUOy+QeR6XiqRXNanP3M56aDptqKaw/oyBVL8X+TAEn61pDiGK25zoM4cxBSxr0u/kSdFevGFYyT2KtX3h13B9S65pvdcwTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7qy73fRlA48llcJiRetYjEgIgPBrLg86yGysKVpGTtM=;
 b=E/dHn2H5ibNdxTDZkXhhtO8P6RBAOAzjY9vA4JpMbcGw2XX8Q60HKF33SkFnSmVCAc8hVkpoOo1SBxokU3POrABKNohxC/2ZbTCKPTgOr4AvuRo7g9YGW+iRlA8p1SWkKX6NqiQ4/kLxpsL26wgdWR8yPw1KRhzUwxctjLmmbR5Cn+lbBWsd6fgsUw5HMuMIg00V49Ne72iVkUp8OBzWZ8qwG7GM1X4ZWxndDQ61kOZlQ1HIxLesSyxGj9TWVBTuWOOuVFrjupIoG7n2vw8xkXJLOuPSrRBDwRL0tLAXOnH8EoXUOYqZF2ZbjD4n1HSHqjy5/l9IEJNKa/zH+Vw/0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KUZPR02MB9720.apcprd02.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 03:31:04 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:31:03 +0000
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
Date: Fri, 11 Dec 2026 11:30:42 +0800
Message-ID: <20261211033044.85609-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205-fix-rvtso-float-ldst-v1-1-732e67e99e9b@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR10CA0003.namprd10.prod.outlook.com
 (2603:10b6:510:23d::24) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KUZPR02MB9720:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5677d87f-4aa7-4686-ab8f-5a1fb0e1a09f
request-id: 446494d7-eddb-478c-01a8-08df57372ee9
X-MS-Office365-Filtering-Correlation-Id: 446494d7-eddb-478c-01a8-08df57372ee9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|22082099003|261022105027099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|18002099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: L72R9N+Y0HHvtH9VljFFwWN2al7WxmFw138pEcWfrTXtWsaeMycsN6ldDIY3NjYiF3peqvdSJHLm+4rzAFpZXG3Dmtppg3Sb+COk19sjfddcnVl1zwknp7/HOIEjFog8ObNxUjBBS3D+Ir0d8zJ4BT35qLVMSmrR/W0xXDwynFgj6vBkknwyZFx3WJkcjBENPtAC1f0IpmHcKf3dQVRv/9ANOcIiK5MpwxNXqeE1zzQX7PkuSjdy7FXslzjHWKCFdpZmmJpgp6dZSZqW/DfswmBkvyF+Io6JLLm/VKdHrOQnRk0bIBBKE2QFSSMLD7aRzrAL81ZAR4qN/YIeEK0Qw4xwWsQuPh9ryuc72HrA+zspPOQ/L2Bf3WRPba9+ZExpUAnCZrICz4dOziMkDP4mS32YY41SJdC6Peq7cSDYd79CngRJauI/f4cACn1gnt2WEp7wNe3eBOJOWFk5VGdy3lA/05n20naXU3vBy5b2Z7SmludBvMTybUGZbnjm6b8oz3jkNawxp8H6Gf2zyb2XWihdMGIgmmUkmOXhdKfbRfoxrb5ImakO3jmamv+9PP1Qvi/rHuzU3BF3w9o5U3Wo3i6EB48ODCP7rI0NG8TOKenAS7yijaktHH+I3YmBMB7L+ZxoEzvaLti0bp9eyZg+KIoHn59qNTS7wmgJkOpsU9g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(261022105027099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(18002099003)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XEnp7epM/eBvR4q9i1S6o4V6eLcmqhA71zPsLB3RYw94h/p4wddyNzESxQ+x?=
 =?us-ascii?Q?YDMyh16B0gqlNYop2KlKChX3LgR8ES6sSW8YvxebGsLKxwHvirJGxks6ReVs?=
 =?us-ascii?Q?9Tyz37M3l5gn0lVwDsJTLMv9vrCqwjpLsjQaTRXYzsOJF6M4tt28eBXtUKgM?=
 =?us-ascii?Q?pTjbzfZT/qqTAjAPGiXwOD9tE/ttfLHpXuDadUyJOfxNATUP18X4YyS5PHIX?=
 =?us-ascii?Q?+Q0+4czQjWGd/KLxpR7axb93ulpTVNx9ypPzyEkD3P1qNwlFi810wkQ+f4P6?=
 =?us-ascii?Q?UTacj03OXSRyWbJVZJhewGBsXPW5g7USojnMMC4636CNExvhJttmw8ENqGwj?=
 =?us-ascii?Q?qUNH94JQ0fwyvokON1kP/sIxF59CofDJoHr5XlC5VxFsd4cA4vijBWPeyfg/?=
 =?us-ascii?Q?1ijmEuEW7gAaS20mT04jLpop1gw4iZ3nofw1+a7O6EjxcKTZYcqWgeG3nPZm?=
 =?us-ascii?Q?tvdR1eWW+pbId6ufjzES1xBc4Ov6Ep/Mo1dthC0zHznYXl/zC4OLIlaGouUI?=
 =?us-ascii?Q?BQ3hR5HKkEc5BSXcEQD6Qjusp15fk+vrEX+MRWq7CFsO2zNz+fXJiwDwRSxg?=
 =?us-ascii?Q?Wqh/DFINSDdHtUQdVC2TmSD9kB79FowaorrMtDetaST2NZahSzeIoHXwE4E2?=
 =?us-ascii?Q?UpakWmlkQq1agd5ybU6rLkVb8zqrBxZl8wkGgORrROgsTT9hCFGyPoQ3J8Do?=
 =?us-ascii?Q?SR4ZmrQ+61APEXDJK7f9q0RNLnycfYJSAsYC3kTNuA5DOqTW5mRrzRtuUW1F?=
 =?us-ascii?Q?B9VRX9JKBsXinQAxNrEOgu7BNevdjuCOafRpgqDAvN7wd63Q/Av/eWRqr542?=
 =?us-ascii?Q?0U83Wl4LdwcJNHBaXtyoKOs3c9TJ1ZgnTkE7nBUNwMLyhrRy4wsXKlVY5Ba5?=
 =?us-ascii?Q?kS/S+Uxz2M6raf8xsJ4GDRX6KBYydwSxveeQs5QzgQfMFrAzhfzqFS+6hDGf?=
 =?us-ascii?Q?j9t1D9CwJ04sH1fxCjqDqa36NVTI0bH15OuPLaR5GkWmtXYNjriVDPGMDRIr?=
 =?us-ascii?Q?YJcDlJH2pINUIYHq2oNCbzeEgkOA8T9m1kymKLpo/aP7ThiZ3Oqrpe/3NZQQ?=
 =?us-ascii?Q?40MY/qBtF/HsaXQIVAFH3iITfBNFVvXwhQ63V1HwejHqs7q2OYfaoQjoCkjS?=
 =?us-ascii?Q?s9e7eXM8Bx5EMWvvbnV9HGh6haeBhzoCfeSdsHQnX5fxV8G2eznUCrGwKHsN?=
 =?us-ascii?Q?DsotjUCFTDB/t2jCaFBGdU/Qp1+3VfsMsNszVuI9I8IKDbg8zSJw9rCmWLOk?=
 =?us-ascii?Q?JiO/7mL34+EoVAqX7rYPbsFa54dcnMK0O7etHH4kTO8uh6gN3RJMMiOfgBTO?=
 =?us-ascii?Q?Gwwun6txs0FqOTwt2ARgF2nK0lKzGQWnk1tcnZA2rRo405wRrHB8/JvIH4pF?=
 =?us-ascii?Q?qyvEi8KEoeJ6JSYF0hIXsKO3+KEr8plZBla0J74W0jp20N9y/WCO7p56dlQ8?=
 =?us-ascii?Q?yk55zuAZRNIQb6SotWJXgxXXru8W5yAqXnXA7wzIazrmIzT+DI30D0IUONAs?=
 =?us-ascii?Q?jK2vFIedS3/shKYfc5t9uz9UCXUvbtfqSIrE7i8tIpezB0Vv9/U95VSm1UNl?=
 =?us-ascii?Q?+xdIGZNRTAIduXq42kg8FkDVqHg/87U50jLgdquCG5XAopdddL9EKwrC189f?=
 =?us-ascii?Q?R+bsqKE/84N3qeO8SA1mo0MTHsHOkJVKQmhO2WIAHvaTaNVMKd6Tw3/+Y+nX?=
 =?us-ascii?Q?gq61NqQnfSC1Wqx2UJDeuoHm0C652pdarTukyrRj72fuHtSMZpQ+3eIHTvV8?=
 =?us-ascii?Q?hwWPk9RfwaU6Kar5kQGePpGkLN5TTD8=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 446494d7-eddb-478c-01a8-08df57372ee9
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:31:03.3664 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: goq+T1AI5V35aeD4Stw3hT5BA6uplNUrHuM+dabu+nimp9Cthx+Ou9b89frbbEjyeh9K3l97TvIkDAZIiMbb1vvA31fvBed+eCb478+D5I0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR02MB9720
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=chao.liu@processmission.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

Hi WX!
> The RISC-V Ztso extension provides default memory ordering of:
>     R -> R,  R -> W,  W -> W,  without W -> R,
> but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
> currently lack the ordering listed above. This may not satisfy the guest
> requirements on hosts with weak memory ordering.
> This patch adds the above ordering in these functions.
Could you add a tcg case for this bugfix?

Regards,
Chao
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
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

