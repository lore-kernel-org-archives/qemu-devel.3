Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71443606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=MtRvC3HS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbrRk-0004Ih-LX; Thu, 10 Dec 2026 22:37:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrRj-0004IS-DF; Thu, 10 Dec 2026 22:37:23 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrRh-00025T-QZ; Thu, 10 Dec 2026 22:37:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkGKcjF6L7CiRS20O3EMEVGn1C1kLdRp7CUhN0GLl6gk/D1wRdcoHHw6DTtitGN+gU3OtX1CzAaf0oZ6NM1UA9qd99gLQCXIbrI4p4PH/iTRgaHMT1GZHlvXoz1RXzNt/kRc6OkEcm+JRzboyhcOvqWg7FJfD7x8epyhh+AtnZPi2DU4qtE9CXY5t8ixIZS+CLjpJfs/GnN2O8VkvzSs+isGucEtdhSXMyqT4ww82IWxCdmAPbBgg+gJNbnt3pKL8TVkxAc/YxuZuRLvUwEGx13kim7VnfBZaMBCfgAegRtMNiJyl6ds2UROZODhLsq252vzec4rpy9+BfkxwTLr/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TlEBURj4IF8iLGdOkotKHjLqbqawg2dVmbcCYd4LRPY=;
 b=OlLdcg53kOWNDUQ3EEyLMG2f9CZ2R2GMdISlHXi98vYGvYfPV6APuCjLnHSnVW+Wkdl3jVwWvPpvElbozMhQPhMx6m3Gw5vwQP+vhKwYLbDIqrur7csGFAUsfRk2ZmYCYX7ck8BtnnXU92Ag/gEKThs7NQogZ7m2yooNmYvb+n6VcOXLlti7MB13ZEp2a4sFgzBk8B3DtPCjESA+8uDLGxKNXOU/oF1O0cfow3uwOjkez86QDJ5GzRv+A8U++ghPR6zn5BlSF2oRns+lpszpBn1yc4gVeic4Anr/ktB48jgeRhksEYmJlMTGK66e4+EfTr8nlhg7WNp2f2J8K60YAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TlEBURj4IF8iLGdOkotKHjLqbqawg2dVmbcCYd4LRPY=;
 b=MtRvC3HS8BMuhrqcHI2RQU+Gf6dxGcF77hoGuUAQ2MKdKb+g7ab04K9+F9YX177qQdKUZGkjZ+qFKvUyJ7n+wGdgFe2zH2XPjYyUYgGJijG2KzvjEOJzREjmNq3/+o4MvLCQz3u502EYTSwIXz2/uWdvvyxVSaG2fEkEqrmflTc5/OvHH4oN9dmJ2Jiwlv6mhEsgqecsPM3tj6wVSG1IgNUAwpESVYbkIM5sfIn6tmDUAPS+lxhw4jWH/Af0hNNECzftXZ/ps+S1tOQQXNMqpTny4Ua/WCmwJXI5Re4MaPHGQg8NXf4cQScU4M9t74hfribHmveUACIXX9OcqL1AbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by JH0PR02MB7279.apcprd02.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 03:37:13 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:37:13 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
Date: Fri, 11 Dec 2026 11:36:55 +0800
Message-ID: <20261211033656.89088-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205-fix-zalasr-mo-v1-1-3b005187e35d@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR22CA0016.namprd22.prod.outlook.com
 (2603:10b6:510:2d1::9) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|JH0PR02MB7279:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d7e8f8d-08ea-4b74-ac82-c9e59ac5cea0
request-id: 619408d6-8a23-430a-868a-08df57380b35
X-MS-Office365-Filtering-Correlation-Id: 619408d6-8a23-430a-868a-08df57380b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|3023799007|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: hcasW/s6CMqs18iGBpco0cwd3erK2IydPPQE/rJ3nMFLRH7Rvm9Nw38foIXLLb5bvE6j0cSxFOLlHeBHWzBCtXS18QGyrLC5nbHjqNYc829VyBHw2DjhAcMrqe3fKE6POmWRLQnm/o1EabUlTDSa03AA653E9NG182U3HCizx4+R54dEvVXUhoXjivuBoXA7Kh0Q+2V42CbAImG1dKWpEU/q0xRepJPrH7Xx+C4eiCDnmke+Rn0DcGC67qwHMQQSIzf3821gkHLauNsf/ohxxJRKpTc1HGwaZkvrHkk6rLfTHrsnGKYq4WYLMFM1VXmvPMFHU1V9IBG9C5K1m2SqZOOh5i3DYXJVymuUKUQcRA2EOjepeWDAE6fDi4V03wSPvHl0n2HFEr59jVQ3/G7z/k1GYFk60nzN6/6ra/AcyFNhy1w/s56/c/8+nwnMl6QcoFV2DQtn9vm/B3cGd8sLzZJhc4mxXxW3r4xiLc7R1nQcoPzck4gj72MRqqlw3/5NL5c2pzCZ0IAk+LzfcGxlAScizey0z8uDwVkZ+3ymi5tEV+E8CUX5PVRsKvi6LefJVxqNegKYUlqwwazKrug7c4ak8OhCLVMVtd08cMc3ey2ZlfhaTM4WajBt/XBOYauXNiBKVZXs1Zf+Vn/HdSQGzlbEdj21ZJPTsbhNyqsiNJE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(3023799007)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BiS4ItC9QpxHL+jxyWcnG2Go0AFCgrXstW2fRLxynkBrgVfdqcrf2zRf6NXm?=
 =?us-ascii?Q?4puBl3pjEMO6nsLKvPYieofjg4JD9xYWulC+yce+O3n9BLArEGQEUH/nW3yB?=
 =?us-ascii?Q?rMPAYZjYpXs2TXqADoAQIxMz8MTjTdpAzib5Dy1zcf0QRGxBlCD06ZceZG3M?=
 =?us-ascii?Q?RE/H2tp5zTEqV2HUqoyKTgVohopH+D3o+uTcfgPAJ+Yzc62bwse+YpIJ1eDR?=
 =?us-ascii?Q?7cMKSSuBzLbNBGAvqYZfurTPwMbB/UONBJjuYlA7Fk+f7QQ76y7x0L36iH1G?=
 =?us-ascii?Q?WZy0NJAdziMQ4AVHLVH7S4uMBtOJxQJqZr8np80aPZcR+pA2PB2MqTlPi85u?=
 =?us-ascii?Q?IfS+TWTE3AhI9FSPWBUZ0Vkrlg31yfkhtJKz8vbsCqv3ytipleav8vRYv48W?=
 =?us-ascii?Q?KRaJxQR+gj/pDKNQIuRD2PekNDpRd/yVcY7ipOqFlkYg0tZporoTt2iUwJnn?=
 =?us-ascii?Q?74WKCsucgJpMOOCL096tRE75eZyIOQoNVsNnESS/DBMHzeiiGzkPV/67pxXn?=
 =?us-ascii?Q?j5QuO/jwsby5U4cfPPLk/TGRA+8vaOpwVK83eFItLvmBlXAnPoZJ92jjmDeP?=
 =?us-ascii?Q?O3pOm1cdTruqOPE4c3K+ClCI9sanwHYM8LRzkS0j1aZHWWzf7jfY613c/xBU?=
 =?us-ascii?Q?v3KqJ8AwOHh3M8LESjY6xyvNJtOKJkeBKKRac8bSRvPae/hFYZjwxLba9RT4?=
 =?us-ascii?Q?e7lWUHzHiq31uZzEZPV1AIItlepGqM2k9jbPWxi3RbMPSn7p5kVf4F4PM6cE?=
 =?us-ascii?Q?TkGPgOvWLH14LLZUn6k1MqR5Cs+yXVriHQjV2WDf4XpC5v28kvglXXTiDJd4?=
 =?us-ascii?Q?ilGNjA++6bjFPXgHi53AUkghs+0jfY+hjevBt5FFkUBML84Ieddw+lgjTUAz?=
 =?us-ascii?Q?ZVVx2ta1nqJcm2PAzB9j604IHcKY/5XCpc+sxZNXaK9Y8j8UTuHeyvajXyJw?=
 =?us-ascii?Q?JtJj3NaM4cR3NZwAl5EgBS/O5Vzn8AVsTARJEqwG0urnOxbn5ywCc88chqKx?=
 =?us-ascii?Q?/MFbNW9yibsF7qy0xh/qc+jK46IpyHPAeeije1R3wL4YS5aXRrnCJcCyIkJ0?=
 =?us-ascii?Q?/VO7lTH/kUoTEwI9sdMDZJPn67pGlPCwmsFUY/RJrB5KqjeOSHqNGNrWVj0O?=
 =?us-ascii?Q?YY8JB0w88xdEvLOmVLv/5S81rTlTIBr5MQCE8VA0/WrwE3i99wyN2ythCgyw?=
 =?us-ascii?Q?F0ZNUnEeBWnCKxaZQArznkmDzgTAM1lUORiws0lsakGzqldvjZrGZPtexDSX?=
 =?us-ascii?Q?syWX3b6Lb0igx/6izftbMAXZ33VrQsV74YxjLzpu+Rk6xhHntfhkMKYpPoms?=
 =?us-ascii?Q?5Cu1hi8QSYab9XsCnPs5zZHT8NWg4ArAKBhlFYa9DHMql06Om751PNRvnyWk?=
 =?us-ascii?Q?PlopY5k1uQ8i1YezWsgctkdzQy3cIhuS9O5R9j98HQT3ggJjaLNIC0ttPHZj?=
 =?us-ascii?Q?jwgAHH1P+aNWjISWCH+rIg7S6+qGs1S/a6Ips/fq//XvT1C6G+kR4mPRShNT?=
 =?us-ascii?Q?dKceozqJhDnqVia5bX0ucGwQPGU8mGjSFazTQ97grR3b5OBDIWZD/pAQ4zyQ?=
 =?us-ascii?Q?NPA07cKUPXumJZ0vzOm86CdvX1mmKdMtB/Z+NkgZSx6ak5ao8PBKnay6PRj4?=
 =?us-ascii?Q?nM3pkJXfdrnJzHxmQg/GpkBZ04RdQ/Dg1+1vNQjGUV+heKm5eh73TskCI9s9?=
 =?us-ascii?Q?txraKyRg1IXrFEqY1PIxv6rS6wIV3eh8SVZ76LJfTt6aJoq2qUw9IpnyTyou?=
 =?us-ascii?Q?TdXMLEleAZ+MLwVOLSJFc9birS6b/B8=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 619408d6-8a23-430a-868a-08df57380b35
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:37:12.9641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9L7WfT5Q54NXo/XCMo1PoXExGMcV52bj7+uUbKso42ufhPUmC7MTnU3xMF2kIT8qENtE0yWfhEMDB/yqHrWgdiHe1/rEgc0qr/aAHEb6lrE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB7279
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

On Sat, 05 Dec 2026 11:22:08 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> The RCsc order of RVWMO Rule 7 was fixed in gen_store_release.
> But in gen_load_acquire, a release ordering of RVWMO Rule 6
> is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
> Current implementation doesn't provide any memory barrier before the
> .aqrl load instruction.
> 
> Add a memory barrier before the load instruction to satisfy the required
> release ordering.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---
> For example, for a two-threads program(x = y = 0 at first time):
>     Thread 1                Thread 2
>     x = 1                   y = 1
>     lw.aqrl y               lw.aqrl x
> For Zalasr, we can't observe invalid x == y == 0 case. But for the
> current baseline implementation, it can be observed several times.
Please add a tcg case for the bug fix.

Regards,
Chao
> 
> I made a test on my x86-64 host(without w->r guarantee). For baseline
> qemu binary, about 120000 out of 2000000 times observe the invalid case.
> For the patched one, no invalid case is observed.
> 
> The test program is available in:
> https://github.com/zhenbaii/qemu-litmus
> ---
>  target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..2dbc88278732f9bb32d4a8c165646d16a3122828 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> @@ -32,6 +32,11 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>      memop |= MO_ALIGN | ctx->mo_endianness;
>      memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
>  
> +    /* .aqrl requires release order. */
> +    if (a->rl) {
> +        tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL);
> +    }
> +
>      tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
>      gen_set_gpr(ctx, a->rd, dest);
>  
> 
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261205-fix-zalasr-mo-1cd73f0f2d0a
> 
> Best regards,
> -- 
> WX Chen <wxchen0913@gmail.com>
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

