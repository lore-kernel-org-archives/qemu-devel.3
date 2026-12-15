Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EFE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=IlqJm3Ev
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQAQ-00061A-S8; Tue, 15 Dec 2026 05:53:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xdQAN-00060e-GU
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:53:55 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xdQAK-0001lY-RI
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:53:54 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b541ca85easo19612a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797332031; x=1797936831; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:reply-to:from
 :content-language:references:cc:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sWnEFZ4nPv9qmAs255neX6HpgoIeUBQKq3E+H84TGAc=;
 b=IlqJm3Ev9mtq0WZ09ZgOfj4kGkAUuOMsXfGGA4qJ4T9tVp/iFgh3GKVlQD+J/v3PrX
 aQCs1NNwbRBbPi/AQC/qDrJXmDP9iEo10d9tvHNr54HKpbG4oiLLiPHC3F2h0byAO60u
 nn2h+i2v6MNPjZMUSsssp7H2AXQAxMNVmjxEIYmbiSHFW6wKn3fXJMhbTZ1//uO0nk9S
 DAabMDHH+x3QV4ExAE0BVr2qKiYTQpm3J10NSA/eNTiu/Wi+FJmGLshsZsyUFgSlUKRc
 Shv3BQnjWLvJQ9XxSDixyUaww+0k6unSBKUNabSfBHlwht+T6dVvdDdUs9+V8fPp/7fk
 dhGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797332031; x=1797936831;
 h=content-transfer-encoding:content-type:in-reply-to:reply-to:from
 :content-language:references:cc:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sWnEFZ4nPv9qmAs255neX6HpgoIeUBQKq3E+H84TGAc=;
 b=TnQ1FDd2svPbKBnPBAYFvcSjlOeFFxB0W8ns/T7ejJnUoezOH+qQZiyh9nwUifEUz/
 zYqYctzWw+5gtn80gL/7ieahNr2p6pNOt/1dQpLFc84ZiDmQBRkeRBIt0ROq9+4kLSFS
 0MPnKQoAn258akJvLm/R4pefqMSq8JnELQO/Tg0NxzEHRnQFeR6+XD4h4pyaRZU+9CpM
 KBzhIMP4RaPeVcRegvbpfvkFbn0jwRZVkchaBftd9TpV5BRJ67iFVDnsxiOe76q36MVd
 3QuE91DS74Otfuu9bqgkjYU2NFf1Vo7LzMMeEnEaBZg1IbuAoA3wC74KptwAWWZFzbzl
 2MWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHQcIDyvj/kNxufCkUanCy5buR8IsWdQnfloOj6+6riUKfnSw+P9zFqGw385v47IaCp+ehvLOF5flDd@nongnu.org
X-Gm-Message-State: AB4q+uEF6fDuGwLhnGkvJ3cqZ9MbQHRr17t4djSRZLLo/EsL9Wb0jgB2
 T0uCmL2CxfcfQq+d9LFcbDTEZ14P6Vxjm9g8OQT50fCvR2zinsK1hr9Jym2HNITpjCo=
X-Gm-Gg: AZFdTZdsqWXNR6UhIjsAwgszRGeuqxQ+1cqtBoIv/ENbERCtpewyFLs2mq2+G5Asxmg
 jm0+hcOebEbfsxZAm5jUC1SBkWUY1VYjfJfjzmpdmTX60bBUvYhWglu2x6jSKcgpNczrTzhEWuD
 zFxPXOlkC4MX2fHpdyoe6OEg0iru9miT5aRBFuhM+om7iPB7gTCcLvuCMXhUHPO8IA0bHX/UfSn
 htnE6frPNG60kWWJSMktgdAlN8CIcCC/GyqT+yl8yGFLibTznOHtLxvLkkny7wHMMlwXA3/GQUU
 vKeckDxBYgcsYraIL2kvTw0+bNIJ5VNcgjajejPjCY/5Wy8tri5Kq1ulgihewbanDy5lzFqrO/+
 5yUBjCh+VwkeMMBNYotWC3ffoVxHJiOU3qovs6AkqhAoT69gLcoeaSE2kWbFIITGmml0hVYLznh
 yl7RRU19HaOSTV0/Fc8m+PaE6FJD1DOZIxlx4haOzJRmmij350zbzxww+BykAWgPYJLwC+v/37N
 OXWu7laHl6eruz7N9vTrThY73UVw+fcOwmE1eQiYaeDleItXPYfIQDrj1GyHtlwL246uPlT5xOn
 TGFbbmXUFGsVh6ufIOO2R1zvuEGvut3fX0J/yK15Sn8GEvZCCBKQF0LS3v9TLQzu
X-Received: by 2002:a17:90a:e70e:b0:3b5:a3:4435 with SMTP id
 98e67ed59e1d1-3b9314f1992mr3300989a91.6.1797332030956; 
 Tue, 15 Dec 2026 02:53:50 -0800 (PST)
Received: from [172.16.1.178] ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm3293775a91.6.2026.12.15.02.53.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 02:53:50 -0800 (PST)
Message-ID: <44b26681-1e34-4869-be6d-5b994ad4ee18@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 20:53:46 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] hw/i2c/designware: Implement Rx FIFO Not-Empty
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org,
 Corey Minyard <cminyard@mvista.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
References: <20261209021026.11731-1-joel@jms.id.au>
 <20261209021026.11731-3-joel@jms.id.au>
Content-Language: en-US
From: Portia Stephens <portias@oss.tenstorrent.com>
In-Reply-To: <20261209021026.11731-3-joel@jms.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=portias@tenstorrent.com; helo=mail-pj1-x1029.google.com
X-Spam_score_int: 11
X-Spam_score: 1.1
X-Spam_bar: +
X-Spam_report: (1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_EF=-0.1, FREEMAIL_FORGED_REPLYTO=2.095, MISSING_HEADERS=1.021,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: Joel Stanley <joel@jms.id.au>, Chris Rauer <crauer@google.com>,
 Alano Song <alanosong@163.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:10 PM, Joel Stanley wrote:
> The IC_STATUS register has a RFNE bit that was not implemented.
> 
> U-Boot's driver for this hardware polls the bit to know when a byte has
> been received. Without it the driver fails to read the incoming byte
> from the FIFO and times out.
> 
> The bit is cleared if the FIFO is empty after popping, and set after a
> byte is pushed. Both of these only happen once in the driver.
> 
> Fixes: 8dd2e138bec7 ("hw/i2c: Add DesignWare I2C Controller")
> Signed-off-by: Joel Stanley <joel@jms.id.au>
> ---
>   hw/i2c/designware_i2c.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)


Reviewed-by: Portia Stephens <portias@oss.tenstorrent.com>

> 
> diff --git a/hw/i2c/designware_i2c.c b/hw/i2c/designware_i2c.c
> index 4aa4e01d32..efca0bf59f 100644
> --- a/hw/i2c/designware_i2c.c
> +++ b/hw/i2c/designware_i2c.c
> @@ -192,7 +192,12 @@ static uint64_t dw_ic_data_cmd_reg_post_read(RegisterInfo *reg, uint64_t value)
>           dw_i2c_update_irq(s);
>       }
>   
> -    return fifo8_pop(&s->rx_fifo);
> +    value = fifo8_pop(&s->rx_fifo);
> +    if (fifo8_is_empty(&s->rx_fifo)) {
> +        s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
> +    }
> +
> +    return value;
>   }
>   
>   static uint64_t dw_ic_clr_intr_reg_post_read(RegisterInfo *reg, uint64_t value)
> @@ -299,6 +304,7 @@ static void dw_i2c_reset_to_idle(DesignWareI2CState *s)
>       s->regs[R_DW_IC_RAW_INTR_STAT] &= ~DW_IC_INTR_RX_OVER_MASK;
>       s->regs[R_DW_IC_RXFLR] = 0;
>       fifo8_reset(&s->rx_fifo);
> +    s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
>       s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_ACTIVITY_MASK;
>       s->status = DW_I2C_STATUS_IDLE;
>       dw_i2c_update_irq(s);
> @@ -383,6 +389,7 @@ static void dw_ic_data_cmd_reg_post_write(RegisterInfo *reg, uint64_t value)
>           if (!fifo8_is_full(&s->rx_fifo)) {
>               fifo8_push(&s->rx_fifo, i2c_recv(s->bus));
>               s->regs[R_DW_IC_RXFLR]++;
> +            s->regs[R_DW_IC_STATUS] |= R_DW_IC_STATUS_RFNE_MASK;
>           } else {
>               s->regs[R_DW_IC_RAW_INTR_STAT] |= DW_IC_INTR_RX_OVER_MASK;
>               dw_i2c_update_irq(s);


