Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A3F606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+AQvGxw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelUZ-000568-DO; Fri, 18 Dec 2026 22:52:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelUU-00055h-St
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:52:15 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelUT-0000K0-64
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:52:14 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f1a4443407so13469735ad.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797652331; x=1798257131; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HECRDhuWPKYeNCvKt3a50lESN1zgSOphPzy68+B50qw=;
 b=K+AQvGxww0A+S56CpxQuv9a4fYFZkHmwd/EaH8KBVXoAjVBKYw3D36nzh7aIk1Uz9M
 MqxR1yfTPXjbbwhd2WaOi/CC/Vj6A2nWfroq6i57vuinJL3qtPbnbckzo18+vst0ebDJ
 zIL4jrl21kW8iU48H9ZVpBMX8M+bg99oKyPUYbnkqoKMPOK2yOhMp9KMxKI5C0V5s8S5
 Lrv0JSGzW2YeoXpkdgzZfAhdWXzfI/MVvttfjr6wJfqp971drxQWOVO1UJzxmw5nIGXV
 TZreNb52kZ7kDuqBAWhXCvp+hw7hBYCzG0vmYpZB/ZFUW851FMx+5wGX9a17eeKgz6/X
 BQQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797652331; x=1798257131;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HECRDhuWPKYeNCvKt3a50lESN1zgSOphPzy68+B50qw=;
 b=eempibl8xpSPdw0innaidHuq+o1PsKr1fILmb7lxFyAWnUXFZNAPiPAurKzk4NKtai
 +Zy3rzFu62Etwyajh8WAFEjCmO7IA+fIk0AFWZO+TvvZ+Ac+KL0RNLTOwqmm/Pmk9aiy
 smdRE9iQfNwAsTnU6fjOc1n98zcEoFjYYQ4iYCqy9KvtLv+XMhLnE0TGJS+oV6HjLI0m
 qyJuypYWgICZjpPJnSZuA+fYEXeQuQNdzqrDtvlKkXdQz1Lqujs3I1cxqrBsAx9KXkao
 tpQvAwa9zX/zFSNP6BYxV7zKAzn+i5QseNzX4jaNoJbGAV97glSp5SmF3PTOZxDaG4Nh
 v1xA==
X-Forwarded-Encrypted: i=1;
 AL+hErEzNGI7yxH3jZVn3q1ze3kzYXwIA07ChLrEyhplebyX2U0G+teUnLckI/PoazjZhoyQRfJxLhCuoINc@nongnu.org
X-Gm-Message-State: AB4q+uGTfoN8/RGG6DR+tX480PBMjUn4ojCqj3uLSTN2DJ/YML906uDL
 uivhmyTCjEuPG+rDGopuQU3pGsVdCeurTaTPgzlpQjqlfU3EaKLAmOan
X-Gm-Gg: AZFdTZf49MO1NLZ+Oi06agWrWArv1amNm8dCU1utD0M2rLKlokRqw+BY4htB0VjRMZe
 uK99cbbFcWidKd6EnXMNFs9o+y9icd+DTQHObuJKWUv6CMHE+2NJd1B3b9cbYA40BnXjhKtJSmY
 yOOfdkNADfq/Xcvj2zo1Pg/1P2XGCSoAGKZQ/vfE5gGl9J5pcSNfI+ZjIP6TYF0wxGCxhgalNK5
 J92Cdl2t4Yazwxw3SBF8Uw6nfeC5+1HN5izhWGkhfjCjvQq1/v+krR6pQdB6jvkorK69mRLtkEp
 Ld1ARa2eanqki6cUQz0+3lsVqNpm5zxZzy8x62QY/BhUNeEeTF04Bk77joGI46vDvSI8uA51xxw
 /SmUdonvh2csqBOD6EfeIfvbCdhyQ9TN38lEvZy4TGF9k8YLipiHAzPgKC+PvwMcR3Ad8GS8m3W
 n5Yaax3fUaYe5W0e0Y/8WxgfZI52v3TX1ALZog+eiSUqlQBkE4zcdQj9U7EkikijmU9f5NQBCtQ
 WwyQtno2bnCoIoTsp8Y/jVtGjWoSJXzpJOK7Qlz60F2rRhZdWdlC3dXXEbihas63rYqOhZf3ndC
 K3Fhh/Qt5YYLC67754Bs8lkr65rE3UtByQ7o9mCPt8P5AYxyehB+6TFshqn1zjUBODdbqakivvb
 XMkHkSNw2GPqO6tUOJfj7xeuVISFReqj6ZYvXTEpua+qmEoqSwEk=
X-Received: by 2002:a17:902:ce8e:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f590d7957cmr3656345ad.26.1797652331492; 
 Fri, 18 Dec 2026 19:52:11 -0800 (PST)
Received: from [127.0.0.1]
 (ec2-3-0-181-108.ap-southeast-1.compute.amazonaws.com. [3.0.181.108])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a21241csm3008935ad.20.2026.12.18.19.52.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 19:52:11 -0800 (PST)
Message-ID: <b902a0e1-b184-4ed8-bdf0-bdc707dd8f22@gmail.com>
Date: Sat, 19 Dec 2026 11:52:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: apply pointer masking to flh/fsh
To: Rishab Pradeep <rishab@rispop.dev>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
References: <20261204201732.254081-1-rishab@rispop.dev>
 <20261204201732.254081-2-rishab@rispop.dev>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261204201732.254081-2-rishab@rispop.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/5/26 04:17, Rishab Pradeep wrote:
> trans_flh() and trans_fsh() used the base register directly as the
> effective address, without get_address(), so with pointer masking
> enabled a tagged pointer was used unmasked and raised an access
> fault.
>
> Use get_address(), as flw/fsw and fld/fsd do, so the mask is applied
> to every explicit memory access.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967
> Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Co-developed-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
> ---
>   target/riscv/tcg/insn_trans/trans_rvzfh.c.inc | 14 ++------------
>   1 file changed, 2 insertions(+), 12 deletions(-)
>
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> index 4af717ce54..229299ad2b 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
> @@ -54,12 +54,7 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
>           memop |= MO_ALIGN;
>       }
>       decode_save_opc(ctx, 0);
> -    t0 = get_gpr(ctx, a->rs1, EXT_NONE);
> -    if (a->imm) {
> -        TCGv temp = tcg_temp_new();
> -        tcg_gen_addi_tl(temp, t0, a->imm);
> -        t0 = temp;
> -    }
> +    t0 = get_address(ctx, a->rs1, a->imm);
>   
>       dest = cpu_fpr[a->rd];
>       tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
> @@ -82,12 +77,7 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
>           memop |= MO_ALIGN;
>       }
>       decode_save_opc(ctx, 0);
> -    t0 = get_gpr(ctx, a->rs1, EXT_NONE);
> -    if (a->imm) {
> -        TCGv temp = tcg_temp_new();
> -        tcg_gen_addi_tl(temp, t0, a->imm);
> -        t0 = temp;
> -    }
> +    t0 = get_address(ctx, a->rs1, a->imm);
>   
>       tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
>   
>
LGTM.

Thanks,
Chen



