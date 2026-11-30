Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BCF606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcH4ItUV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzPT-0004KM-BO; Mon, 30 Nov 2026 06:19:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzPR-0004Ja-4r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:19:01 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzPN-0001B7-Ts
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:19:00 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4e2fcc300so88780877b3.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:18:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037536; cv=none;
 d=google.com; s=arc-20260327;
 b=Uyej07gvHNlwsX/49ldMkq4Jg7sgr1XyjUHdtP+Ny51+AZKuKQLhVJT/N3eeUzNV4b
 Dn4nH2KSEls5YsX6X4YVror2VDod9tcJdPwsCc2Wgxws2Zuad36EkOaapnjgS5vnFp50
 xojZ6zNCr8h9o1qg/KkiGl/pWbH92bvnh1rL6dDOUn4POAZOSkjCUsALXSm3nZtQ/Zed
 94J5rDOJvpaQXfJszUeWiGdhAmez919lz/TQylPQZVBuFTF5kfl6Aa5OOqZDnPI/GLWv
 k1GmsqgDyDH8CG3gHE5Uysf9EUE/XN2zzLVtekrVMDVKWkDcSXpKLlL6hXbpPUa1ryGt
 skpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 fh=WdwIdZuL9wl2milo4zakGCbST8DaKDVEBH7P+5LLADs=;
 b=ePt63MuHH9tuskcmMLa9Vvc77DXu4VwXHYYUXSlJ2R5cUskbvdAE27WdWLTBxoMQmb
 KyR5ZH9fBhpIRy5gn43/CHXLfZTFKx8p3N1oCE1r8taEzlDZzr/+/Lmqc/GCKN0WULb+
 G1b06cHJZIuAVU2o3pqSSSs43PgnA1EO5AQYOC2M0RaI+uzoCu1ukE2Jn1nxdaVr8XeO
 ZVXqA3Udg/vZkdAZRMxvAlE9rZ0ZP+s3SIhlSMch2lnavdRUKCkJtdv7UoYNNOfoQ/nA
 u5U2oavNuuNzNVd+SPi6OJYu/ysLDRp6p+BtZLEB5ZHxu6Pri7Wp7nqGKmmyKBImakNP
 mhLw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037536; x=1796642336; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 b=gcH4ItUVWrWwfH+4zrgUNmA1ILi57IdyvyVGQSdesGiV23kRgrfRvpRC5im+n5AhtQ
 wu+EQyGPEYuRKdi9pKQyyn/nbvS8gNJCqRJfnmwLQblXgzWKpBCBmNy0IshuKcf1A59X
 zjjIpyPHua5BevFmv47ZrEOFOzbEBUD0kAOXIzYi1UwIvZ6Gt/eGY+ikiL+nsO8aH2Sm
 7TmumXvX+hzzEwgzX+2h2nLTDCeEc6JdrOJmIISGxM7142+DbdgNmkXeeTdQcUi7ABp2
 +hd0G6TNxoEaR7NshJE5qI/bD2p1ZEOqskrjXTzdBrq3y82ChU1iZfhFPt8voICaYHek
 6+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037536; x=1796642336;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 b=eUODdOYBezq2RbIhyPjTsKHQhgR+V+TH6bHMt5kC30jKEYjVnJQulLbm1hIHmFgrc8
 i81tZyQtg0v+hZOtnh+rYkDDh3O2d8ounA32E9hYtJdKJGR24DsooTWWThxGSyk1h6OA
 N5QTZJV6cBdBdOsZ3A/PqwcjZPKocctjo+vARuxSDBwETtrAmPL1pfI3/nt+atfNQ/ZU
 GG7JNNJ2xsq2vktzIhSh02kHq+XN5HvxlXdHDiGQT+KVlTpOLOImu4BSoiNVEloiHo+/
 a0rkz496pvV8dz1JjIFTfpRyIAhvuZ0uq91ukbPq0X7ghHf+PoUMW9PEbY7jQETJfBOB
 bVYw==
X-Gm-Message-State: APuU4Z/5Ba8FbolPQPyJcIDVArjdim4EQcNpcqsRAVh2WHx+Z28us14s
 r629RoYqRtS1Xq73JCV5QppWhoy0ypxdTtN/kh+rJ8zUpzcyM40c++ss1j8AmD622+bLzPV49Qx
 LBRCaGBNFCEOFYFpst+Z5RJsCjKy/nOQ=
X-Gm-Gg: AZFdTZdTsCUdL+sM54D1sqygzPRsLIm9Rhfy5/9c4Lhwctj2gMH3eRLA8lzMvDiJjfN
 vmt+1ruWfM/c8EMaON+6FDYD5d7lY2/4XMXoy+lXLNRGEifPv1ZV0lGJToUXU5/wmui7kdYkreJ
 BJwhgaxrO6YcTfGhYf/LkzxtNLryk5mYXhaFbPH0rM9zlBv0HrCoQhWn3mbYpAncocadzjKkzVr
 jKgNRYO67IAaQhkxt8oi5Tt61isd7L7jbapnhgXyTQnQbbeISwrS1k3G2Mdpy7W8OKnKX9vIOHF
 6fCFAu4vrF5FQCy8MI7nLdW9Ok02Tq+ix2Wx3ZW8N8DA5OvDbv9PG3TqywvYPuDVdlOOg7RWVp5
 V8gilGPBDvMhc4dUdoW3zvFqz9xt+fGdN4RpldpQg5LPDxZ3XXfeyOYTIM04RQs40u0g=
X-Received: by 2002:a05:690c:370a:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b52032cae7mr111479037b3.1.1796037536318; Mon, 30 Nov 2026
 03:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:18:45 +0800
X-Gm-Features: Aa3M54pU-JzQMRZWqJnaB-3T8QgG8m3jqibEdYowcdJQZsGUmTUxdxhHJpQBIMo
Message-ID: <CAEUhbmWfearOFhrBp5EG6bkccmx-tqXoTgjZ5GLJGB7opw_nUA@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] hw/char/dw8250: implement the UART status
 register
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.

Worth mentioning the reason why moving some macros from serial.c to serial.=
h

>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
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
>  static uint64_t dw8250_ext_read(void *opaque, hwaddr addr, unsigned int =
size)
>  {
>      DW8250State *s =3D opaque;
> +    SerialState *serial =3D &s->serial_mm.serial;
>
>      switch (addr >> s->regshift) {
> +    case DW_UART_USR: {
> +        bool fifo_enabled =3D serial->fcr & UART_FCR_FE;
> +        bool thr_empty =3D serial->lsr & UART_LSR_THRE;
> +        bool tx_idle =3D serial->lsr & UART_LSR_TEMT;
> +        bool rx_ready =3D serial->lsr & UART_LSR_DR;
> +        bool tx_empty;
> +        bool tx_full;
> +        bool rx_full;
> +
> +        if (fifo_enabled) {
> +            tx_empty =3D fifo8_is_empty(&serial->xmit_fifo);
> +            tx_full =3D fifo8_is_full(&serial->xmit_fifo);
> +            rx_full =3D fifo8_is_full(&serial->recv_fifo);
> +        } else {
> +            tx_empty =3D thr_empty;
> +            tx_full =3D !thr_empty;
> +            rx_full =3D rx_ready;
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
> -#define UART_LSR_INT_ANY    0x1E    /* Any of the lsr-interrupt-triggeri=
ng status bits */
> -
> -/* Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs the byte-count for each ITL is higher. */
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
> index ea82ffac47..6bb6dad980 100644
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
> + * Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs
> + * the byte-count for each ITL is higher.
> + */
> +
> +#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> +#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> +#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> +#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */

nits: please make the /* */ block indentation aligned with other 2 blocks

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

With above fixed,
Reviewed-by: Bin Meng <bin.meng@processmission.com>

