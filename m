Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7EB606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=XVKkm2m4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbrX3-0006Sq-4E; Thu, 10 Dec 2026 22:42:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrX1-0006RJ-E4; Thu, 10 Dec 2026 22:42:51 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbrWz-0001mt-0y; Thu, 10 Dec 2026 22:42:50 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iWgt+wo9xw2LK2es8zKZYxCMauK+mi3dEpy3DtGE9QBSOSn96giQMhmZWgYVO8Vvzq6+trwAWEie+mrYOfvIu/ytWh8OWHwmjXXdPP7w2iRMRrjwOaMuCCGqXW2fXcPHpem5q856EVleEZ7QOiYikaVSfPHrd0as3ft9TKS9BwX9Pe2jqoSXiWRhZGB0Wu10xuIuCkqlJP3nSKlKwRSijL5cXAhqvGcn0kDu3cEr3WgzZqHjJxs4ibEr41Prl0m0b3dWrr7yY7oYz6KxWt0HtUvrjDnbr8X5QEDc92Lfe7s5xlDxRIIhtHbE4WzidVyKe7H5brCjCtv2PikhIdYbrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gnYS3R0lW/QtrpXeY0qGp2HBItAljggiE1mt5NJ0cPA=;
 b=FjUxKdqm6fciuyfHa9MRO161fq7yYBjehDV8o/dofJg1aNjRvjqBsTTKSM6+UV3X6YMjZYZKdIhOa4tHVnWBk/Hs+0DZ+7VeoVl2a/9mOWKrUt26WBgRL4zIfAK0PHll1Id5QjkqS4jO15FvUOxuBkKf1p5dxbwgWPicr7/qF262u8UnZDcu64o3xcUisym+YN4guvAHG/GQMdBwNHjNNJ/gzY2rMCIJpW+LLKaooljwuFtPdceeSp8sQ6XRi6uOPyJEwuHpqf5PhWh/ZsvIrzwQF3/2oVA4nmH7LgyENu4ORADktw8R95h2zJu3VxKXzHrDqoc3ktGh9PRtLH9EJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gnYS3R0lW/QtrpXeY0qGp2HBItAljggiE1mt5NJ0cPA=;
 b=XVKkm2m4/gGUUpQSuLNgnWyH1rv9CjY1FCGe7vj6C0vk0FXNDLM/q/96ZWsOa+mqADkoT/tnOoMkWKoZITManjJismsLHoTaJwreQAUwoRQJFP66P5A7G1z0M4BRLLhn5q7G9zV3YgGbJiHNGFKIRp/0eN8IYHZ0i8nM1W26qS6rn+1KKX10W4SarbV6tMxGZOxedCgDhsmuZJ4gbkZdjcOtUK/q5BDXgu9jspiPw1tc7DpSuMAGG8P45aV1z+B3sctWEBKt8R8ReZcfmhci7zASoAw8EMotaZFxzImy/kUK4y3R45F+jo5DayDUxARgx9lRWoNjZ2AMrRBeL+oPCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KUYPR02MB9500.apcprd02.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 03:42:42 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:42:41 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH v2] target/riscv: add RVTSO memory ordering for vector
 memory accesses
Date: Fri, 11 Dec 2026 11:42:25 +0800
Message-ID: <20261211034226.92784-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR17CA0063.namprd17.prod.outlook.com
 (2603:10b6:510:325::27) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KUYPR02MB9500:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4cef657a-35f1-40a8-8ec3-2d4f2a1d7181
request-id: ca783b69-7ac1-4593-87e8-08df5738cf2a
X-MS-Office365-Filtering-Correlation-Id: ca783b69-7ac1-4593-87e8-08df5738cf2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261021123027099003|261022113327099003|261009223027099003|261021121427099003|261022075727099003|261102123227099003|10067099003|261026140227099003|261028144727099003|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 53IX7CvYFiN5BnIrXRZ5hcuKqPGowvKz+tk+bXFJkwbKpcQOyQQufZLoZKiPt/kEZDKjpWUbOiI7Ek0x33YOww01Z8kIO4EOMW4mEuI6stmpEbmQSRMTQaPu00GzMsNMpfHeq4DOjulRGUoj28031FiT5tGVHnKTAW7P++Di+Ugu77OwvDyf3ZSLsmObOiq5g1UPFcxQegdz7raA6Udb4MLpd/i1qT3/8RRW+E5JJXDxEt3yH61uhX4XhvpJNxpIcA/je+r9+f4LJbq10iugwRKtwUVIOAHPQXVAhS1NeXoDnwsByuGaKVx8Z3JlzIbf3jKaX3dtfvATjw/CN/sUW3TdblgJsUMvPuIPpGCr7EvhikjvGFGGWDzxcv3G/OvDs7ZCkZlytnSIo+r7o0M3i7RdvKw1sO4MNCTA/tr1FTlsgvG1exHQj+lAeEOdigQ3u1vpvD9AbAzg/Vc+z0CJxVuyhc5YCpfwR+wDXjv+dp0pxekGODNOjrcftCmpJvgu6PBSrclorI6jN9qujJl0cFhPPh+TouGJ/phN46NCXdUknOPD1mVnHucKX0l4ad21ZvGXCBIZGzRpzau8cFirm7Y59GFxvcWcNNyNXDkAxxxQ+KyM3BY+nag8gS2A2/Ve
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261022113327099003)(261009223027099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8PoCP8+ngeWCle7S9NB3XLtYynuxPTnR+GHxbBLI0aDV4F7VZFlW2U4riTP5?=
 =?us-ascii?Q?H5LDvAOpPLqSTqWV/W87FIMYlaYxBz9ddYi5Pw/l9LaFAMLdatTBxcGCpU/T?=
 =?us-ascii?Q?L1akxTzYrxxcAZ4g1510pPt4MIMkD75LkZY9QLPLh/5yyJ6Y1rRR4Y7CGSUi?=
 =?us-ascii?Q?GXeLzNvCJTQG71HwohEgWVHFuUa6udwtIfkWAATzGZyC2GCDACPKG7ub1v3o?=
 =?us-ascii?Q?iJJre7qZpMiWALn92qr6eICMosEG0peRwGFTd3l1qQk/3oAcV/535LYrBvwC?=
 =?us-ascii?Q?MuAr7mt9aYVSPla5+MRsSeiKqACZMzYOGIt/NOIkl7UhEXVV12EMpkosCKdZ?=
 =?us-ascii?Q?ttvGcQ8kxI89g7d6D5PZzZJ2oWBR9QUEGO/k6C3tbnLyVZLl2ZdPThiLg8uO?=
 =?us-ascii?Q?YHREb5d5YyKs07KdisB/WlEX0YCoXFmUFJO+6Wv7NVM8keZLKl66QP1xvYs0?=
 =?us-ascii?Q?atT1Z0KUsE/x3/mjB4o5qx0MMVeYxDugSrhMblTyGRTMcoDCCUsC816WCiM6?=
 =?us-ascii?Q?Nu6yRu6GSv7PuZpNtUoBZEU5T3lpllCxUAEVWQsGlTFmFdbsX1sJUeM4+B2I?=
 =?us-ascii?Q?BQ8D3k7z9t7HJUsKtUyG6Oz1ggmOgx/10CvcUqxLXAV1Z7YQ+KAD5n/0dsqX?=
 =?us-ascii?Q?ZgK6icIu7yRErXbcr7AIoJI9O0QT2QA066frmjQw5R1FOJ7/uV1COkreSqRN?=
 =?us-ascii?Q?dnw9qo1rFzPB9l7Pn1eFSIBPFTZt/vVU6q5eFpPmUijd7DlsCEbVtKVlRDaq?=
 =?us-ascii?Q?3eAZy69hHdoLenpYWisQu5CrOdyPZVZA7y8kXAC06VJAHHlE+xlnaJlMy/Kx?=
 =?us-ascii?Q?93+7xDkkL5SrCQ+Lu8UL48/RTtSMpW5bc7vq9Wo0ofiMfa6gL9fC2bSE5IPE?=
 =?us-ascii?Q?t3ccx6Ce+Meb5YooBmAAyJix+OdaPVvGqgS1N3FKUZNE0cMaAYHfgL+OC40r?=
 =?us-ascii?Q?zY845ew9Z9neSUek0R8V5RVfEHlityxHPGhP+msika5sWpRLN0KIrf1dnP82?=
 =?us-ascii?Q?zNI+t7l3kTH7EdRUoxiaB2lteW6Yokn/odSixFARmX0pGfyPJHYQQMxxjAF1?=
 =?us-ascii?Q?uThRNk+i6d6MBcJYwzfivvYrQtU2gq8b/gDPITjGnHcKNocgK7l68vxtDsOg?=
 =?us-ascii?Q?qmEyp/SoPIXp1o01sL3w3AxckFO49oJ6MxoKBi6sDhJwqVNKO1Ue/1cLvmit?=
 =?us-ascii?Q?AX8L8nw0tZsLEQpc0q8299AJTk8vl3N5eIVdkDsEf9xf09dxaqMklZjU8yYv?=
 =?us-ascii?Q?WGp+6KX/qZFU/WNnSNb9ealf3Fk1wFm5ehow2cQyPcxEwikhTF32blCubL+6?=
 =?us-ascii?Q?8bY26L7ZhL+VB49v9763kpNcU3M6ZFMqITO+XQ0OUQGij/m1DcJ07YEKx6WO?=
 =?us-ascii?Q?kKFQsWs4VtXjvbTR++tVJgfFbbBDo9PG/j8LudR2j9a35eGdhStRjQIj9kaE?=
 =?us-ascii?Q?sWDtA2n2E1zNboyTGqHN6mk6ODKIzzIR4fLCxcNjqI6CK+0Qzz0l3IEp8xim?=
 =?us-ascii?Q?NBp2ek4yhBqqGnPAcE6kiwPmUmQbjSehvBAxAqm2QKe11krQHH5JKvwL1PTc?=
 =?us-ascii?Q?7eHl1YO8IWyF+GikcycvmOUUOoJuqqlGmcI/Iz2nrXLToiO3CJPzG4JFmw4r?=
 =?us-ascii?Q?SUvvZKsfYRAtTd1sXWrjiOL7tGivbCbYFhZvlBHbNjhuWlikM/gSsiJMJqIW?=
 =?us-ascii?Q?wPdamuIdpeNodwSro8/YXd77zYw0elmIdxFKQ09jsrMCgo6z2QfA1IZYbUDA?=
 =?us-ascii?Q?i7PUFigdWQ2U6IZt7v4pm9wYDx7rip8=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca783b69-7ac1-4593-87e8-08df5738cf2a
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:42:41.7090 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g3ZcmQ0FDDxPr3vbPuF2GoRqCPwjbbNCkl65BwrGjCoq211Nbucz+9MFAtYXh5f8m7ijnCIOq/h5xWNRggNkrwgwSdNAbbTXxVaoagMBDx4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR02MB9500
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=chao.liu@processmission.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

On Wed, 25 Nov 2026 16:11:05 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> The RISC-V Ztso extension provides default memory ordering of:
>     R -> R,  R -> W,  W -> W,  without W -> R,
> but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
> currently lack the ordering listed above. This may not satisfy the guest
> requirements on hosts with weak memory ordering.
> This patch adds the above ordering in these functions.
I noticed that we have some standalone patches fixing RISC-V TCG
instruction issues. I suggest grouping them into a patch series and adding
related TCG tests.


Best regards,
Chao
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---
> Changes in v2:
> - Handle ldst_index_trans, ldff_trans, ldst_whole_trans.
> - Add references to the Ztso comment in ldst_us_trans.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261121-fix-rvtso-vector-stride-v1-1-1c451042b0b5@gmail.com
> ---
>  target/riscv/tcg/insn_trans/trans_rvv.c.inc | 56 +++++++++++++++++++++++++----
>  1 file changed, 50 insertions(+), 6 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..0949884b426b7d0995c76d11c1fde9445a9dcac9 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -880,7 +880,7 @@ typedef void gen_helper_ldst_stride(TCGv_ptr, TCGv_ptr, TCGv,
>  
>  static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>                                uint32_t data, gen_helper_ldst_stride *fn,
> -                              DisasContext *s)
> +                              DisasContext *s, bool is_store)
>  {
>      TCGv_ptr dest, mask;
>      TCGv base, stride;
> @@ -896,10 +896,22 @@ static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>      tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, vd));
>      tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>  
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      mark_vs_dirty(s);
>  
>      fn(dest, mask, base, stride, tcg_env, desc);
>  
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      finalize_rvv_inst(s);
>      return true;
>  }
> @@ -924,7 +936,7 @@ static bool ld_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>      data = FIELD_DP32(data, VDATA, NF, a->nf);
>      data = FIELD_DP32(data, VDATA, VTA, s->vta);
>      data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>  }
>  
>  static bool ld_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -958,7 +970,7 @@ static bool st_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>          return false;
>      }
>  
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>  }
>  
>  static bool st_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -981,7 +993,7 @@ typedef void gen_helper_ldst_index(TCGv_ptr, TCGv_ptr, TCGv,
>  
>  static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>                               uint32_t data, gen_helper_ldst_index *fn,
> -                             DisasContext *s)
> +                             DisasContext *s, bool is_store)
>  {
>      TCGv_ptr dest, mask, index;
>      TCGv base;
> @@ -998,10 +1010,22 @@ static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>      tcg_gen_addi_ptr(index, tcg_env, vreg_ofs(s, vs2));
>      tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>  
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      mark_vs_dirty(s);
>  
>      fn(dest, mask, base, index, tcg_env, desc);
>  
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      finalize_rvv_inst(s);
>      return true;
>  }
> @@ -1045,7 +1069,7 @@ static bool ld_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>      data = FIELD_DP32(data, VDATA, NF, a->nf);
>      data = FIELD_DP32(data, VDATA, VTA, s->vta);
>      data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>  }
>  
>  static bool ld_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1098,7 +1122,7 @@ static bool st_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>      data = FIELD_DP32(data, VDATA, VM, a->vm);
>      data = FIELD_DP32(data, VDATA, LMUL, emul);
>      data = FIELD_DP32(data, VDATA, NF, a->nf);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>  }
>  
>  static bool st_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1135,6 +1159,14 @@ static bool ldff_trans(uint32_t vd, uint32_t rs1, uint32_t data,
>  
>      fn(dest, mask, base, tcg_env, desc);
>  
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      finalize_rvv_inst(s);
>  
>      /* vector unit-stride fault-only-first load may modify vl CSR */
> @@ -1193,6 +1225,14 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>       */
>      bool use_helper_fn = !s->vstart_eq_zero;
>  
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (!is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>      if (!use_helper_fn) {
>          uint32_t size = s->cfg_ptr->vlenb * nf;
>          TCGv_i64 t8 = tcg_temp_new_i64();
> @@ -1244,6 +1284,10 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>          fn(dest, base, tcg_env, desc);
>      }
>  
> +    if (is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>      finalize_rvv_inst(s);
>      return true;
>  }
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261121-fix-rvtso-vector-stride-39fd6f035f17
> 
> Best regards,
> -- 
> WX Chen <wxchen0913@gmail.com>
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

