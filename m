Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA382606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ri96K5Er
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelb2-0007Cj-25; Fri, 18 Dec 2026 22:59:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelaz-0007CG-E5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:58:57 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelax-0005ZN-LR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:58:57 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33fb4680717so4387936eec.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797652734; x=1798257534; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fe8TXtWryJd7C7dfMawlMjt2LS9D0G7EoJF/fJbXs+E=;
 b=Ri96K5Erdnba8RFlkkqp/uQVEPOC/0NfRBlxhQ0IGqNQ/cZcTsk7qgMfd5z7FnDSHb
 NwKoxDZ9107MVprr5m8D1NB0Mbb6i+qzc43signcwJSwfsmeg6cTt2KbWTw5c60rUDaD
 9Fp8n4xddWIWzZQAR+zJytZIgmwpO25VBqE63HYatCVGJ5wjAFythGzAvMwaW1DZ5WC6
 ak2e/rQM77K2VQo6+MW9q32axQXXAcBm1aC9/TRhHtHEreSOd9c/vnWIHP3xYZXLLrUC
 5RRIBC7l4qkXoxc+7XD/VzWrMcQlHj524gtXNudBgtpc1TMEw/YRylmNkcpueelD1NNj
 m3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797652734; x=1798257534;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fe8TXtWryJd7C7dfMawlMjt2LS9D0G7EoJF/fJbXs+E=;
 b=vWYxI5dvSLV6qfMbIhMoiE8Fd8D4kxj+nQxMfj4/T/2Yo/x/Qm1Z98MPvJOXA1ZxBL
 v1TgpqKm2KfEvMDClqA3tHR3/LLRVKVAESK+0wb5hEoshO7v/eIrDj6ptWvqVFy9+RoS
 hb04BqI7ZCCRxUmFFhoSu+rKkPCp3xLDdCz2bBncq9eQ7BhcHaXaKNQdbUV2npx9awI+
 Qm8o+9uWzbMWrgKVkBn5pYr78bVG27R1gKUJUIH/HqV2wEadxVcUz8jo4k//040IffHO
 Svm7hEw105LF5XHzZmBSZWtTiz8Z8w1RSdjQ8F4r3HoxeTzBwwfCT/ChHRFY6618Hxo5
 h12A==
X-Forwarded-Encrypted: i=1;
 AL+hErFGJQmCPBhdEAhksbxZH8l5bCjOOqkOhNL4XOeJgA/GXJmYX6cwQGVwzjREfWr3nOjqmXSfrgTtAPfO@nongnu.org
X-Gm-Message-State: AB4q+uFyZyDsLjrKbxFatuK0IMOnzuQb40za8dhz9HtvoDIwfJIDQ3gi
 30KspXtfoY3KkkkkPKE9Mbhb9AozgZpC6Ukj7Xpl9DZoQva31VXe3raU
X-Gm-Gg: AZFdTZfbAz0OVWo+aODhGcUFSr0V2t2UsYXyreto4HJbmNp+BXSUCFP9sQDfYHyTHhK
 jkawmqOy/57L3KmKDA4g4WaBVNn39OzWdVJJRGD9K2LTHcubnxUtxOHs097iwaHqImhq7TY4/R4
 ATJQNZvcjW5K/lQerGTW9b0f42ejKL6RTsai//nTqhfUtTAXVgTOuPS/jeEolUlc+T2GyX/m6DX
 SM1aqD3SGeb2sc/WVF7hW4LSnJfueYTgifDOPfpLNB+/4DREmDs4gnfLhFmg9QZn5Qmk+48bjbB
 M8GG7LBApMAzYTPHS0RBW4nq5UVSZwoH6JiN0vsTCckg9ZZcRhe0JnbQR0dw/utBfz83MbgqiYA
 QsUKCeNxJgcAJxwPULccfMxYZIIlQxQRuhMGySBmeislRNMqFW/dnFAVoY/2rIOtZrncKCyxGV2
 e+RErdIvDn4sdmVmEuOb/0AVRjUEiORjDlrJwowPVNG6fjGDoCySQOHR3gKBt5munMNJrmzqMst
 hjMhrZJ5yY2/0KX4idOME8v/RA2lJhHCFqzSXq6Gt+utE/aj+oLfRvHZsVL5N85fxSERNwzf+/v
 PNlpEQLvKhSw9/p1NHWdirjfmvcOXSqacg2RFKrQ5zXm2euhxYvJ127FEDZErfPnZL/ngH1gAQ/
 6kRiwTTzmgS0C0h3DADTEf+X4jUfcnL4=
X-Received: by 2002:a05:7301:1f06:b0:386:ebc5:4747 with SMTP id
 5a478bee46e88-38a9a33ef70mr980006eec.11.1797652733854; 
 Fri, 18 Dec 2026 19:58:53 -0800 (PST)
Received: from [127.0.0.1]
 (ec2-3-0-181-108.ap-southeast-1.compute.amazonaws.com. [3.0.181.108])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea477sm1828707eec.1.2026.12.18.19.58.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 19:58:53 -0800 (PST)
Message-ID: <4837e60b-d544-4cea-86c3-af0965eeb2e8@gmail.com>
Date: Sat, 19 Dec 2026 11:58:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] target/riscv: apply pointer masking to Zcmp push/pop
To: Rishab Pradeep <rishab@rispop.dev>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
References: <20261204201732.254081-1-rishab@rispop.dev>
 <20261204201732.254081-3-rishab@rispop.dev>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261204201732.254081-3-rishab@rispop.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=wxchen0913@gmail.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
> gen_pop() and trans_cm_push() used the sp-derived address directly
> for each stack access, so with pointer masking enabled a tagged sp
> raised an access fault. This affects cm.push, cm.pop, cm.popret and
> cm.popretz.
>
> Apply gen_pm_adjust_addr() to each access address. sp itself keeps
> its tag, and the cm.popret jump target is unchanged, as it is an
> instruction fetch rather than an explicit memory access.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967
> Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Co-developed-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
The code itself is good. One small suggestion :
> +    TCGv maddr = tcg_temp_new();
>       int i;
>   
>       tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
> @@ -189,7 +190,8 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>       for (i = X_Sn + 11; i >= 0; i--) {
>           if (reg_bitmap & (1 << i)) {
>               TCGv dest = dest_gpr(ctx, i);
> -            tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
> +            gen_pm_adjust_addr(ctx, maddr, addr);
> +            tcg_gen_qemu_ld_tl(dest, maddr, ctx->mem_idx, memop);

Could we adjust addr in place and avoid allocating an extra temporary,

as get_address() already does?

Thanks,
Chen


