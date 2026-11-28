Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7941E606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 13:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou11SPBR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXIJE-0002I1-BN; Sat, 28 Nov 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xXIJD-0002Gx-4j
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 08:17:43 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xXIJA-0006JY-KT
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 08:17:42 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so5807883a91.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 05:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795871859; x=1796476659; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S0GFwwrmJhga3R7OxlWrI+x6aHk28V7QKxhtZCFO+7g=;
 b=Ou11SPBR8ohi8mKhpMlR2OYjiCtDvv45NMOqLrW8yFdeSTWdKt9pQ7Xw0G92mgBTtE
 R27BJhb+5h99wuGQxpd6AzvdcipY+4DceRc97S98weLap3fXOTuSdgMNSSEFE4wbQM2F
 e8bgF7b0kAx4xALut8hcS/+WbrY0qh6UV87VUu2cYOQYP2QTvR6iwrWKWvfvBavTArGj
 na3yT0OnSPsK3H3ZhZRMRydKXBtX6GHHCRtK4yOMC7moIoJpqjp4nCc7QPXbXW780fe3
 7bxIcHLYPIbjXYejYfeFD1CgYk2r3YNQd9FDoOq/bieAVlwVSIKmubE19DRvcjzTQyi4
 AmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795871859; x=1796476659;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S0GFwwrmJhga3R7OxlWrI+x6aHk28V7QKxhtZCFO+7g=;
 b=2nRnmX+Vo8VU1s711LCIGUUWeB/NBUJ5frAyXN2xHKDI0xYhtCI5pKTQ/7fTCB1Bvz
 WqnQk/5FfAkXrvFascBydUhQFzz0sPMRufYlGCjM+Qx/ivgGMIz6K44o/IHWM5fpZIp9
 8ZhtypqlOmJ8GhOPmZs9DXMnjdioRCa+VTEbb6XW+SdaXZUMOjF3LRV0+Pnwvbzh8uLs
 fVhXjRa0ycMoWMyXur74NshjcPU92SCowypvM01P7StprJJaxnitwGTRE4dCQb/T/uq/
 Lv73+qNkj13ZyKmoS+61bKC4heqpfAEyzV3ikM6l19ssvu9QyOZLfopqksgT/RqprxMA
 y9vw==
X-Gm-Message-State: APuU4Z+rTN19w8xQie9cDoriFwGcEZgVUvpPlyoLvjT3W7lod83YvvV5
 3wxllAgdBZPOdQjrkcx4Ws0dVNqzBnZnMLlGodVP9e0urIDtNwLSQwXE
X-Gm-Gg: AZFdTZfoGGYHsU1H2dSPFtxyWjEUGxqHVo0jrKBdUjGJB0GGkLvrXg5x0rB6CkmL3fo
 N4kjt79kBc4esw5X6cVr+2B3UgGdIswUFVgQZGTseyozQDJin71ZeNE9ye2qYYQ5h1SUsmwV3dy
 QVBpEYqGu/NXqx8H4yMqoXgYDtfs6nIp2FZ92zfH220jODrlSUsxlq8xzf8wSvfhcQtn3J648fx
 tYc6XRwNJzYPH5C5HX9HWSQYyMAR/8iyxurl+nDf4V/r2AFT1fouQfkHCyDmSjQ6KzNv5S+zeyb
 +sdT6uRRWlhUfx7C7MjiqnG3pTmBxp008/zN9mtF6Wal2GQKS20mnuIHqsQxpDJXvE9w/Y7xRim
 n+BMHQNhFX3RB8BmoEHmaG9hu8AdQNfJ3X5J2iTn1S6n6fkvXLusod2EDNMquoGrUIN5ecIHETN
 pHfuwT4oLyLhGJXtnaUSXyr3TtQknz6gF8E/gq7uAXDr8alRMxnIFTIRvndntcxgMfLei5HTrSi
 f0tV0K13NyVF7xZIQxrSPNJDTMlzFa3F2W42WPzV8Nb5bhmwojUegvzTeQ6tm8y457E8trh6zza
 h28g3BjHt65S1ukkpiq9vfySzS338g==
X-Received: by 2002:a17:90b:560f:b0:3b4:60aa:9b74 with SMTP id
 98e67ed59e1d1-3b460aaa7efmr21512719a91.65.1795871858755; 
 Sat, 28 Nov 2026 05:17:38 -0800 (PST)
Received: from google.com ([118.150.148.19]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fe711sm19306724a91.1.2026.11.28.05.17.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 05:17:37 -0800 (PST)
Date: Sat, 28 Nov 2026 21:17:33 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org,
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Alistair Francis <alistair@alistair23.me>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>
Subject: Re: [RFC PATCH 01/20] hw/char/dw8250: implement the UART status
 register
Message-ID: <awrUbRVDRJWkfjD1@google.com>
References: <cover.1794555588.git.w-yf22@mails.tsinghua.edu.cn>
 <b5f1bddaaa4e4d16aaba94267475140c8e6be74b.1794555589.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b5f1bddaaa4e4d16aaba94267475140c8e6be74b.1794555589.git.w-yf22@mails.tsinghua.edu.cn>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=visitorckw@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 05:47:35PM +0800, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
> 
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.
> 
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c | 43 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 43 insertions(+)
> 
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 50baeae62c..4f9a8ea989 100644
> --- a/hw/char/dw8250.c
> +++ b/hw/char/dw8250.c
> @@ -6,6 +6,7 @@
>   */
>  
>  #include "qemu/osdep.h"
> +#include "qemu/bitops.h"
>  #include "qemu/log.h"
>  #include "qapi/error.h"
>  #include "hw/char/dw8250.h"
> @@ -14,20 +15,62 @@
>  
>  #define DW_UART_REGION_SIZE 0x100
>  
> +#define DW_UART_USR   (0x7C >> 2) /* UART Status Register */
>  #define DW_UART_RE_EN (0xB4 >> 2) /* Receiver Output Enable Register */
>  #define DW_UART_DLF   (0xC0 >> 2) /* Divisor Latch Fraction Register */
>  #define DW_UART_CPR   (0xF4 >> 2) /* Component Parameter Register */
>  #define DW_UART_UCV   (0xF8 >> 2) /* UART Component Version */
>  #define DW_UART_CTR   (0xFC >> 2) /* Component Type Register */
>  
> +/* UART Status Register bits */
> +#define DW_UART_USR_BUSY BIT(0) /* UART busy */
> +#define DW_UART_USR_TFNF BIT(1) /* Transmit FIFO not full */
> +#define DW_UART_USR_TFE  BIT(2) /* Transmit FIFO empty */
> +#define DW_UART_USR_RFNE BIT(3) /* Receive FIFO not empty */
> +#define DW_UART_USR_RFF  BIT(4) /* Receive FIFO full */
> +
> +/* FIFO Control Register bits */
> +#define DW_UART_FCR_FIFO_EN BIT(0) /* FIFO enable */
> +
> +/* Line Status Register bits */
> +#define DW_UART_LSR_DR   BIT(0) /* Receiver data ready */
> +#define DW_UART_LSR_THRE BIT(5) /* Transmitter holding register empty */
> +#define DW_UART_LSR_TEMT BIT(6) /* Transmitter empty */

Aren't these standard 16550A register bits already defined in
hw/char/serial.c?

Regards,
Kuan-Wei

> +
>  #define DW_UART_UCV_VALUE 0x3332332A /* "323*" -> v3.23a */
>  #define DW_UART_CTR_VALUE 0x44570110 /* "DW" */
>  
>  static uint64_t dw8250_ext_read(void *opaque, hwaddr addr, unsigned int size)
>  {
>      DW8250State *s = opaque;
> +    SerialState *serial = &s->serial_mm.serial;
>  
>      switch (addr >> s->regshift) {
> +    case DW_UART_USR: {
> +        bool fifo_enabled = serial->fcr & DW_UART_FCR_FIFO_EN;
> +        bool thr_empty = serial->lsr & DW_UART_LSR_THRE;
> +        bool tx_idle = serial->lsr & DW_UART_LSR_TEMT;
> +        bool rx_ready = serial->lsr & DW_UART_LSR_DR;
> +        bool tx_empty;
> +        bool tx_full;
> +        bool rx_full;
> +
> +        if (fifo_enabled) {
> +            tx_empty = fifo8_is_empty(&serial->xmit_fifo);
> +            tx_full = fifo8_is_full(&serial->xmit_fifo);
> +            rx_full = fifo8_is_full(&serial->recv_fifo);
> +        } else {
> +            tx_empty = thr_empty;
> +            tx_full = !thr_empty;
> +            rx_full = rx_ready;
> +        }
> +
> +        return (!tx_idle ? DW_UART_USR_BUSY : 0) |
> +               (!tx_full ? DW_UART_USR_TFNF : 0) |
> +               (tx_empty ? DW_UART_USR_TFE : 0) |
> +               (rx_ready ? DW_UART_USR_RFNE : 0) |
> +               (rx_full ? DW_UART_USR_RFF : 0);
> +    }
>      case DW_UART_UCV:
>          return DW_UART_UCV_VALUE;
>      case DW_UART_CPR:
> -- 
> 2.53.0
> 

