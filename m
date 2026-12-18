Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B4B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN+gfrIO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xedK6-0005pr-8a; Fri, 18 Dec 2026 14:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xedK4-0005pY-2a
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:08:56 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xedK2-0007cW-3d
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:08:55 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so955593b3a.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797620932; x=1798225732; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XoV0X5tUEw2h1zXm6jimKnyTt9ohPbxW3UWriLYEX5w=;
 b=AN+gfrIOJZJDXdE74Se9Azw789a1teURNLdQn/LLYd9fd7wRkSYMCj/awSI1E1GsEO
 nrRYplKn0SUOI2NUJ+lXvJ8+eH0OnKsyMCLyUhdmBGmciho2TBcBPi8y4lxJKXG7VBBZ
 Zd2UUCXsDEdA1oq6hDrit2rZUx7z/FDC+QOPhC0TY6GlsHBN9vFIUOdCTM6J8p3pDKkW
 CJyUhp+PXHbyE9IclcLXImf9mhtPfLOAJ+e5BnnpvDiJQqWxvhws2JfsGOGQTgtJyQJY
 vsIW+61PLd+HbVhK48YtBiRKlprTO9Y356tfrHWbVWvPesjWd+ew2qSDNUWqEEgQwRNq
 SITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620932; x=1798225732;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XoV0X5tUEw2h1zXm6jimKnyTt9ohPbxW3UWriLYEX5w=;
 b=tuh24GMSCs9GNY4/jVsWAL1Csi5OrC7jecuGP+WxWRcOhxzEtD04N1qm2eh22Xf/6D
 F+xnW1urnwsY+nBmfDJmmKMsgD37vmuX23JNGYPNb1RJ9MEAgkH35LocGOoEuQetLOWr
 XGZHTGIWBmDcnOVvQqeyWl05kIx1+vNtOWI3n9ey5hChZQx89hZJjYHX+LqkgW4cCM+G
 iQzW8ukO/6rRi20vH/Hds7PKTaCDPBuVrnsx4mzRr7a2/1OP1kJIbjlmGmdKPtaIKEwh
 dYJxibYKLABI82+Wann4YzShnPuKHNvZU7tOmySGkyOkVVqweE3h7KNaKy1g+FyMfJ0u
 9tAg==
X-Gm-Message-State: AB4q+uHqEbzk251J7cQAROFnaOyyqblr4BHqWLYKMAyRGANUPoqLhQqX
 wEjQZig4mnxdHamo9GVLzHATdL+eNs8vUCg8Zc8rgx1KS6nDazmieMN5
X-Gm-Gg: AZFdTZfQ8jHnklTFBTfQxyFeGTUO9wfwVmku1NLQGXqbWwGsaeZEmuPkbCj+eTH0ODg
 +pyrTV/NGMsdhgLKij9k7BupRll4ds3p8ZdwLZGyZ05PvSRdHz4/j6lJRzpfR3jHoiMyqkvo7U9
 4Ri1rmc306/hvVGWNGNU+BXCaZY69r/Cr7SMweblVwpcQEAFSt1xpNxqV04cNMyvWYJm4DeWX7e
 I3vMskY/KJ6PPnCksZBDASnVg7TT2gLJ1cF5+atUUg5P2eBSQy+u4O6ADaRJB0nUASZOp4XFMma
 SVsabFR7u+kRYcVWHVLelfktTjZp4iG1Vh+K7JcyaWmXwoHG4bhYcdlPXrxC/YpGA13xp0FLyk6
 zV351QcJoWuRo9tTJaxPJ+4dRn2vFdHfdvgP2BPqJpbfji10t/mzfqJjnAFNmbFJJ1Yqh3gKcX+
 l7IO0y0spgJth/59Cbpoo72rr1VdXVIq5J5BMdLRgB62VUtW0DiiGWLFdTF173f5cRTR8s5zi3v
 WVifza8dzD4Sa/7+FM26o/aDgdFg4u3VtkcV8WlSF8cACDrZsEVnxpRM/3pDsj+EewSz6Xwei62
 CobFLnlnPrdKtCJWsFYzoZZ2YQSOn0sL5aGaNSffByFMhybBnqCv36QH/+RlBaJ9rtLpM6KtrJL
 7nm0gWVs8ZQ==
X-Received: by 2002:a17:90b:55c4:b0:3b8:ade8:7e33 with SMTP id
 98e67ed59e1d1-3b9701752b2mr4859356a91.26.1797620932183; 
 Fri, 18 Dec 2026 11:08:52 -0800 (PST)
Received: from google.com (61-230-28-125.dynamic-ip.hinet.net. [61.230.28.125])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6aaacebsm693571a91.15.2026.12.18.11.08.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:08:51 -0800 (PST)
Date: Sat, 19 Dec 2026 03:08:48 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, bin.meng@processmission.com,
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH v3 01/22] hw/char/dw8250: implement the UART status
 register
Message-ID: <ayWEwKaXonC3dLkI@google.com>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
 <4a84668dfeec50f4ba503b42ed9d83aa0db2fad3.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4a84668dfeec50f4ba503b42ed9d83aa0db2fad3.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=visitorckw@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FSL_HELO_FAKE=3.296, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:35PM +0800, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
> 
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.
> 
> Move the UART LSR and FCR definitions to serial.h so DW8250 can reuse
> them.
> 
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> Reviewed-by: Bin Meng <bin.meng@processmission.com>

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
>  hw/char/dw8250.c         | 35 +++++++++++++++++++++++++++++++++++
>  hw/char/serial.c         | 21 ---------------------
>  include/hw/char/serial.h | 25 +++++++++++++++++++++++++
>  3 files changed, 60 insertions(+), 21 deletions(-)
> 
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 50baeae62c..80ace7f7a7 100644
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
> @@ -14,20 +15,54 @@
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
> +        bool fifo_enabled = serial->fcr & UART_FCR_FE;
> +        bool thr_empty = serial->lsr & UART_LSR_THRE;
> +        bool tx_idle = serial->lsr & UART_LSR_TEMT;
> +        bool rx_ready = serial->lsr & UART_LSR_DR;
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
> diff --git a/hw/char/serial.c b/hw/char/serial.c
> index fefd2cf9fc..0a9821945c 100644
> --- a/hw/char/serial.c
> +++ b/hw/char/serial.c
> @@ -84,27 +84,6 @@
>  #define UART_MSR_DCTS       0x01    /* Delta CTS */
>  #define UART_MSR_ANY_DELTA  0x0F    /* Any of the delta bits! */
>  
> -#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> -#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> -#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> -#define UART_LSR_FE         0x08    /* Frame error indicator */
> -#define UART_LSR_PE         0x04    /* Parity error indicator */
> -#define UART_LSR_OE         0x02    /* Overrun error indicator */
> -#define UART_LSR_DR         0x01    /* Receiver data ready */
> -#define UART_LSR_INT_ANY    0x1E    /* Any of the lsr-interrupt-triggering status bits */
> -
> -/* Interrupt trigger levels. The byte-counts are for 16550A - in newer UARTs the byte-count for each ITL is higher. */
> -
> -#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> -#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> -#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> -#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */
> -
> -#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> -#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> -#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> -#define UART_FCR_FE         0x01    /* FIFO Enable */
> -
>  #define MAX_XMIT_RETRY      4
>  
>  static void serial_receive1(void *opaque, const uint8_t *buf, int size);
> diff --git a/include/hw/char/serial.h b/include/hw/char/serial.h
> index ea82ffac47..4bf9080078 100644
> --- a/include/hw/char/serial.h
> +++ b/include/hw/char/serial.h
> @@ -34,6 +34,31 @@
>  
>  #define UART_FIFO_LENGTH    16      /* 16550A Fifo Length */
>  
> +#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> +#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> +#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> +#define UART_LSR_FE         0x08    /* Frame error indicator */
> +#define UART_LSR_PE         0x04    /* Parity error indicator */
> +#define UART_LSR_OE         0x02    /* Overrun error indicator */
> +#define UART_LSR_DR         0x01    /* Receiver data ready */
> +/* Any of the lsr-interrupt-triggering status bits */
> +#define UART_LSR_INT_ANY    0x1E
> +
> +/*
> + * Interrupt trigger levels. The byte-counts are for 16550A - in newer UARTs
> + * the byte-count for each ITL is higher.
> + */
> +
> +#define UART_FCR_ITL_1      0x00    /* 1 byte ITL */
> +#define UART_FCR_ITL_2      0x40    /* 4 bytes ITL */
> +#define UART_FCR_ITL_3      0x80    /* 8 bytes ITL */
> +#define UART_FCR_ITL_4      0xC0    /* 14 bytes ITL */
> +
> +#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> +#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> +#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> +#define UART_FCR_FE         0x01    /* FIFO Enable */
> +
>  struct SerialState {
>      DeviceState parent;
>  
> -- 
> 2.53.0
> 

