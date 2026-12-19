Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A158606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STypDdKK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeohG-0000fI-7G; Sat, 19 Dec 2026 02:17:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeogk-0000Wd-Pf
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 02:17:08 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeogi-0006q3-Mj
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 02:17:06 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso1290727a91.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 23:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797664622; x=1798269422; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hh7JpMnNy0k0/Sdc8x2/mAXVjEx7o45wAVczYwXEDdM=;
 b=STypDdKKGSOc6Br9+l0xr1s2B7EM9/hY1+uHrpQAVYMIRztm7omNzVuuY61tOZSI0P
 S/YJ7FuaEMRytUg7P/SjdBrJuNva2KG/sKN+L45x5vmwAGBcEPt0oZBkRPh78AXbIkrR
 NsvWS8LJbMlamYygVlXRyhEULHYblHKCuH1KEmxr2MV9udFqea1ZFELU+lhr2r7FMAVB
 +5c8p7wxA4QQPd7umGCLLghmP8S7cI0asalPHJ/Yg5l+FfZW03EE9kxOQQUPtGJSJiao
 uE6jxAlUdzCz22Mf46rj5/jLIy3g00T/xZhP6t5aBbVu8Wl1lkb8F0aR/Tbk4KoeoM4Y
 zJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797664622; x=1798269422;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hh7JpMnNy0k0/Sdc8x2/mAXVjEx7o45wAVczYwXEDdM=;
 b=HK9Jhn3p/4lGuxU9zESc0os2+WP7sSOgkYy6mfPfpOJiOSj5B9HJMQqG51WI65ShJw
 6XkhHNK+7jVYCQSdVNfZ8aaAwAeHl73nGQy8600PNLC4J8zzfHmqeY4rCaDz0zmWq2Fk
 GWohfAgsWknocwLKbdYO79RgFwJf13xvm8S1mfrNAF9JuYLdozUPP94tsAZdGnmczDsa
 26VLQgOUHDm+/GpejGDma0cxdvoqDUGFyvu/R6TV52ueXlG5ZMp/XTPqOCuN3yYFuoHr
 XtfGA4NrF8ArNAUy73jWH0D17y1IDrg2jPw/tx29bHupoYAxwc1nww7p0TsBhPFCFum7
 U51A==
X-Forwarded-Encrypted: i=1;
 AL+hErFOjDV6tFCyg06sIjthp7WgpA7oUX3FTHRCYDITUPGGeB8mcdy+cyWWfm/D0xARfwuZP204Cz2NCJw0@nongnu.org
X-Gm-Message-State: AB4q+uEetOh+80zEOlo8uikd8XTURdHLdJhX59RTZw8tWTVBNZ7J6UG1
 I9G/O5/nKQoPhGl9p72CCgTFzP3rQ50ZwbvMdOS3Oby1XpU2wn0Ln75t
X-Gm-Gg: AZFdTZermQu1NELoZIJ3lDJP/ikXlLRqnRNEFsfWMbETlxA3niMX2+VAOTdP+jcVnoS
 zdu0oh+ETKH2Q41BDPOT8bKAUxvJRqIueK79VNG4tLhNJUNUgA5iTv+s9r4GAgAduzy5skwPNyq
 W0WuO+c5k6DfQErek7b6VfZt2D3+x2IBhAEurpZ1ktMMBq6OHmzIikRn2P4n+PjugjnIMHt7k6r
 MKdY+M4rd/ts9TyBn4ox1+UmWcbGc8+DWw6a1oCoCTfIiLyoxHA1tgAhFknJFG8TUoj7px1vIzl
 6GTS3zx6iW4TrdfdXTdoSsHIIqjyad/sgTlZCmEjiluhYB3UqoS3Xw6cWB+PEfQ+Z/12P4QtarH
 FnD7/OYjN8AZLATUg/3GT4DGG76EVwf+JhPyITPDDsOQnjN2koNa6C7BXp0kPkS6IBxIptP3szx
 8kgRMEug/hd3m0Ei13xX+i164ck+2F3sYdnU2kOHZeJm1uxtW3LZTsjqmsPdqAmiadQWd7Pby8p
 OBqsRHGlH9zYsSsZuXU0qQajkWIpsqy4yjQJJdtFppT3LkuU2F0ozPwi3hpB08FBP282Re4pBrA
 cI5SZPtoiz9xyywVBo5fuhbRSEW0rFFxDesTgFK6B3BVU2HYgBdYW0I3u4qfbvB87dTetnkE2XV
 n/cZ+32K9W3WQ1TP7ckz4bSpkpnUKGb/ET1+qsQ==
X-Received: by 2002:a17:90b:3d82:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b9b3eb4287mr793616a91.66.1797664621725; 
 Fri, 18 Dec 2026 23:17:01 -0800 (PST)
Received: from [127.0.0.1]
 (ec2-18-138-241-32.ap-southeast-1.compute.amazonaws.com. [18.138.241.32])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b0932a87sm1631027a91.16.2026.12.18.23.16.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 23:17:01 -0800 (PST)
Message-ID: <dfdc8d91-186a-4e44-b4af-c087088a2604@gmail.com>
Date: Sat, 19 Dec 2026 15:16:49 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/riscv: apply pointer masking to flh/fsh
To: Rishab Pradeep <rishab@rispop.dev>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
References: <20261219044336.30784-1-rishab@rispop.dev>
 <20261219044336.30784-2-rishab@rispop.dev>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261219044336.30784-2-rishab@rispop.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=wxchen0913@gmail.com; helo=mail-pj1-x102d.google.com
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


On 12/19/26 12:43, Rishab Pradeep wrote:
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


Reviewed-by: WX Chen <wxchen0913@gmail.com>


Thanks,
Chen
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

