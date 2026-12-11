Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E662606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNT7sMra
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyKu-0004qP-RE; Fri, 11 Dec 2026 05:58:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbyKq-0004pt-G5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:58:44 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbyKm-00062F-Os
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:58:44 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so123979566b.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:58:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986719; cv=none;
 d=google.com; s=arc-20260327;
 b=ihKT3YYqLhtDzJj+AGhz47UmoXZ6kP6R5rxezDWqXyTLH/J1cGE+iS/zuhzFJxdxV7
 JYk0h0dDLyf9HpxfW7tWH66qRgk1O7ZhSalZBjJ5kPhcNT80mdHa/OqQ4CPA4sQVPfls
 Y/RFajiIgG9FW44Krv/E7Zdrt6toF+Lr+QLQ/6GP5jz+JrKBKaQOQth1FqjIR8ethr+5
 aH6WtZWkgKQNzeNL+0cjCfqG4KL62PSWICUShtQbJUH6WdDQyuwCSd96nOk0cnC7lR7N
 d0X3puPVnqN23euz84L7guGFHmpyngi7KswEuKT0+lvvKeHc8PqHwWJ2+K66xS5lMwNA
 px0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mwZ9aTobHOsICC9EgXWikixW1xSMNws1g8ZiEZ4rp88=;
 fh=nSlCl9vmPoE/GqaZ80kFGJxs1+2hifZkCaNfWnkYMtg=;
 b=d+9S7d8P4YvQ0nFNxzyyB5orAiPa4XeOuuDevLRJSexy+PHCF/aZa5iSD7EUFxvjUs
 SVI6XvUImQ5UqU6wwAAeWHAS1IltoMmNv9nmA30TjdmeVPSZVvlUkjWUXmko9Qc2KN0w
 rJ3RmaJYyx104+IS/RKlifotPUnWHMB2YpttX74emiE37jgH7FevHal8xcPiH9pTngjR
 IUxe/0lR5/lvKWD4LODeDTEfBChQjTKcaLomY+Vtonsy7Vk0gdmf+cNKbyN0kfrRPGc6
 wGv9AN7+9Z3UP4aK3p4/+dczWahSXTXwavY5LoBPA1sY8fV99z7w2Ilh8VI90djUQ+4e
 i9JQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796986719; x=1797591519; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mwZ9aTobHOsICC9EgXWikixW1xSMNws1g8ZiEZ4rp88=;
 b=UNT7sMra/zcMu+QtmtZQo2dSlfmbgCHXYYcHlu0XG/oqJsTuiP0kbTKloS5yRJMOgG
 5ZRIUNYoCc/6lCa5yU34wfEGoGfogouhyZ/hwQTJFERH6YaJnI+o4BYSFjT1jJnqDMCm
 zfMoDvGEv5cxtfBQsie+r+q4CgazDX5n8femozoNaXjAD4UKgDmUK+JIyfaW8n/fWxKT
 mytr/Y+pZe2uBl1QYT+OkreY1mjwJvCPPv1UcaXSpr8W2zaB3xGVd/9F+axZj+wMMzo4
 OLCII5+h27HEyMN1aJr9QSiwslmb/uexqmygL5STVQi/Ru7Gom4Rj30CP5ujgzNdgXuz
 t8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986719; x=1797591519;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mwZ9aTobHOsICC9EgXWikixW1xSMNws1g8ZiEZ4rp88=;
 b=cwlQ78/K3wY/DDJaubtJPYS2ZbWQJD7J7TK6LN5bEd6WBGkg44goKWg0uCow8QvBFL
 DpLTDGlMx1DEhn4+Iv08oD7kMv9assttL8GH/0fFdsdEfA7D279J3TwEbcJMRkZuqRvx
 vLUhFasr2Jiny5bqSN+OaZ6sa0+cliaYoGd71iuSY4NKZo8DL/M40OlAPqY8yVIBr/Kn
 5xfYXrdhAcHSqiyL5ZAcFJBue66MMLdkW+OGrq8V47Q1Tytfx8FYtjHntSHv3DoWwaH/
 /ikAz4+JSKuJ+4846LAV4j/q7jxrpmvPiu/lB/zOd3c8NdD2tyT4fKGck+2n8KGpYz1b
 SmOA==
X-Gm-Message-State: APuU4Z9LCDz9PD2gOTgF00CJJQLmhYKHD0QJg3lCGyofqyOMYOo/pl/Z
 8cWMtW/hcYjyUZGiMde8nAt+co3YU0w0gmy15+Ul90h+PxbendO/YPPwiF6/38eRzgv7HpEHTWc
 nK3nEc/XsVKrOamuIfRQxmzQUniGZ5AU=
X-Gm-Gg: AZFdTZevo9wS28iu8IvQZp3aw+lrMbAIRdTYMRRN2VnxLDN2sujCu1w2F/1wsR8YlRC
 eKK2X77EME3SqqLKQedgHX8dFn4OIS8ud2GYjHX5Pt2cZH5iQgpmn/uDNDi+AKhL37Jg15V7j7k
 onuIP/1qhY5XshOIQ5xeMkPFAeD+Zb3GQoLMwvRtrQRLaHyMLTWi+Q27qCq7weYrnmZCNFACaHO
 nonTWN7kdaNRuISkgFDMDuEKv08ApT3QBp4Uw+wBeaBdcvJVEGDJTQiny6EK5jj6lRMJhZ4pD+i
 +JwNRf8kU9pfgEQ7wmUUTh+F7vHNBqwpo0VGYGlj7ITmcH+EOdHvtk1e4l6ereMuU3QkvfG9Xne
 PSeG4RBON2jR9/a2D3auNqPJJqNFG7S15HKtT3s1KFt8vHlPIk2R6h3hmDH1HABxB1ICB+ED9mS
 9IUycjkjg+MQml57ByggiYCkGKQbDvOr0=
X-Received: by 2002:a17:906:d54e:b0:c55:8e5d:8d98 with SMTP id
 a640c23a62f3a-c55d10b144dmr152737766b.8.1796986718866; Fri, 11 Dec 2026
 02:58:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-6-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-6-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 04:58:25 -0600
X-Gm-Features: Aa3M54riKB74lVE5JofOgvQKb-uT1nAj1e80eHYuosQ5wBAApmsyPoPLkLodC5M
Message-ID: <CAHDi9tq2mjhLUZFU18z7noSQ95n0Xb1kJoYskQDc7y6-GGUX1Q@mail.gmail.com>
Subject: Re: [PATCH 5/9] hw/char: Add i.MX LPUART implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62f.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In hw/char/imx_lpuart.c, the MMIO region is registered with a size of
0x10000 bytes without .impl or .valid constraints, while MAX_LPUART_REGS
only covers 0x800 bytes (512 uint32_t registers).
Neither imx_lpuart_read() nor imx_lpuart_write() checks offset <
MAX_LPUART_REGS after shifting (offset >>=3D 2), so any guest access at
offset >=3D 0x800 goes out of bounds on s->regs[offset] (e.g readl
0x42570800 via qtest triggers UBSan, and a write causes a
heap-buffer-overflow):

../hw/char/imx_lpuart.c:348:36: runtime error: index 512 out of bounds
for type 'uint32_t'

I think we could add a bounds check for offset >=3D MAX_LPUART_REGS (and
log LOG_GUEST_ERROR), as well as .impl/.valid access size constraints on
imx_lpuart_ops

And can switch from device_class_set_legacy_reset() to
ResettableClass (rc->phases.hold).


El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> This LPUART module is used on some i.MX platforms, including
> 91, 93 and 95. It works with or without interrupts enabled.
>
> Writing to the DATA register enqueues the next chr into the TX fifo,
> which is shown on the screen according to the baud rate. Reading the
> DATA/DATARO registers pops the RX fifo. Writing to the console
> enqueues the characters into the RX fifo.
>
> Irqs are dispatched on TC, TDRE and RDRF (if enabled). The irq on RDRF
> signals to the kernel that it should read the DATA register.  Without
> interrupts, the DATA register is polled.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/char/Kconfig              |   3 +
>  hw/char/imx_lpuart.c         | 540 +++++++++++++++++++++++++++++++++++
>  hw/char/meson.build          |   1 +
>  hw/char/trace-events         |   7 +
>  include/hw/char/imx_lpuart.h | 174 +++++++++++
>  5 files changed, 725 insertions(+)
>  create mode 100644 hw/char/imx_lpuart.c
>  create mode 100644 include/hw/char/imx_lpuart.h
>
> diff --git a/hw/char/Kconfig b/hw/char/Kconfig
> index d77f851668..b3ba2321ec 100644
> --- a/hw/char/Kconfig
> +++ b/hw/char/Kconfig
> @@ -51,6 +51,9 @@ config VIRTIO_SERIAL
>  config IMX_SERIAL
>      bool
>
> +config IMX_LPUART
> +    bool
> +
>  config MAX78000_UART
>      bool
>
> diff --git a/hw/char/imx_lpuart.c b/hw/char/imx_lpuart.c
> new file mode 100644
> index 0000000000..15e93f0435
> --- /dev/null
> +++ b/hw/char/imx_lpuart.c
> @@ -0,0 +1,540 @@
> +/*
> + * i.MX LPUART
> + *
> + * Copyright 2025-2026 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/char/imx_lpuart.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/core/qdev-properties-system.h"
> +#include "migration/vmstate.h"
> +#include "qemu/log.h"
> +#include "qemu/module.h"
> +#include "qemu/fifo32.h"
> +#include "trace.h"
> +
> +#define MHz     (1000000ULL)
> +#define MAX_CTRL_CHAR   (31)
> +
> +static const VMStateDescription vmstate_imx_lpuart =3D {
> +    .name =3D TYPE_IMX_LPUART,
> +    .version_id =3D 3,
> +    .minimum_version_id =3D 3,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_FIFO32(rx_fifo, IMXLpuartState),
> +        VMSTATE_FIFO32(tx_fifo, IMXLpuartState),
> +        VMSTATE_TIMER(timer, IMXLpuartState),
> +        VMSTATE_UINT32_ARRAY(regs, IMXLpuartState, MAX_LPUART_REGS),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static void imx_lpuart_send_brk(IMXLpuartState *s)
> +{
> +    int brk =3D 1;
> +
> +    qemu_chr_fe_ioctl(&s->chr, CHR_IOCTL_SERIAL_SET_BREAK, &brk);
> +    timer_del(&s->timer);
> +}
> +
> +static uint64_t imx_lpuart_compute_baudrate(IMXLpuartState *s)
> +{
> +    uint32_t sbr =3D s->regs[LPUART_BAUD] & LPUART_BAUD_SBR;
> +    uint32_t osr =3D (s->regs[LPUART_BAUD] & LPUART_BAUD_OSR) >> 24;
> +
> +    osr =3D osr ? osr + 1 : 16;
> +
> +    if (!sbr) {
> +        return 0;
> +    }
> +
> +    return clock_get_hz(s->clk) / (osr * sbr);
> +}
> +
> +static void imx_lpuart_update_params(IMXLpuartState *s)
> +{
> +    s->ssp.stop_bits =3D s->regs[LPUART_BAUD] & LPUART_BAUD_SBNS ? 2 : 1=
;
> +    s->ssp.data_bits =3D s->regs[LPUART_CTRL] & LPUART_CTRL_M7 ? 7 : 8;
> +    s->ssp.speed =3D imx_lpuart_compute_baudrate(s);
> +    s->ssp.parity =3D 'N';
> +
> +    s->frame_size =3D s->ssp.data_bits + s->ssp.stop_bits + 1;
> +
> +    if (s->regs[LPUART_CTRL] & LPUART_CTRL_PE) {
> +        s->frame_size++;
> +        s->ssp.parity =3D s->regs[LPUART_CTRL] & LPUART_CTRL_PT ? 'O' : =
'E';
> +    }
> +
> +    if (s->ssp.speed) {
> +        qemu_chr_fe_ioctl(&s->chr, CHR_IOCTL_SERIAL_SET_PARAMS, &s->ssp)=
;
> +    }
> +}
> +
> +static void imx_lpuart_irq(IMXLpuartState *s, int level, uint8_t mask)
> +{
> +    if (level) {
> +        s->irq_mask |=3D mask;
> +    } else {
> +        s->irq_mask &=3D ~mask;
> +    }
> +
> +    qemu_set_irq(s->irq, s->irq_mask ? 1 : 0);
> +}
> +
> +static void imx_lpuart_tx_fifo_timer_restart(void *opaque)
> +{
> +    /*
> +     * Timer starts ticking when
> +     * TX LPUART_FIFO is non empty and below trigger level.
> +     * Timer is reset if new character is received or
> +     * a LPUART_FIFO read occurs.
> +     * Timer triggers an interrupt when duration of
> +     * 8 characters has passed.
> +     */
> +    IMXLpuartState *s =3D (IMXLpuartState *) opaque;
> +
> +    if (s->ssp.speed &&
> +        !(s->regs[LPUART_FIFO] & LPUART_FIFO_TXOF) &&
> +        !(s->regs[LPUART_FIFO] & LPUART_FIFO_TXEMPT)) {
> +        timer_mod_ns(&s->timer,
> +                     qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +
> +                     AGE_DURATION_NS(s->frame_size, s->ssp.speed));
> +    } else {
> +        timer_del(&s->timer);
> +    }
> +}
> +
> +static void imx_lpuart_rx_fifo_push(IMXLpuartState *s, uint32_t value)
> +{
> +    uint8_t rx_water =3D GET_LPUART_RXWATER(s->regs[LPUART_WATER]);
> +    uint8_t rx_count =3D GET_LPUART_RXCOUNT(s->regs[LPUART_WATER]);
> +    s->regs[LPUART_FIFO] &=3D ~LPUART_FIFO_RXEMPT;
> +
> +    if (fifo32_is_full(&s->rx_fifo)) {
> +        return;
> +    }
> +
> +    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], ++rx_count);
> +    fifo32_push(&s->rx_fifo, value);
> +
> +    /**
> +     * Poke receiver:
> +     * - on any ctrl character, such as an Enter
> +     * - on any character if FIFO is not enabled
> +     * - if FIFO is enabled and rx_count > rx_water
> +     */
> +    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXFE) ||
> +        (rx_count > rx_water) || value <=3D MAX_CTRL_CHAR) {
> +        s->regs[LPUART_STAT] |=3D LPUART_STAT_RDRF;
> +
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_RIE) {
> +            imx_lpuart_irq(s, 1, LPUART_RDRF_IRQ);
> +        }
> +    }
> +}
> +
> +static void imx_lpuart_tx_fifo_push(IMXLpuartState *s, uint32_t value)
> +{
> +    uint8_t tx_water =3D GET_LPUART_TXWATER(s->regs[LPUART_WATER]);
> +    uint8_t tx_count =3D GET_LPUART_TXCOUNT(s->regs[LPUART_WATER]);
> +    bool fifo_empty =3D fifo32_is_empty(&s->tx_fifo);
> +
> +    if (fifo32_is_full(&s->tx_fifo)) {
> +        s->regs[LPUART_FIFO] |=3D LPUART_FIFO_TXOF;
> +        return;
> +    }
> +
> +    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], ++tx_count);
> +    fifo32_push(&s->tx_fifo, value);
> +
> +    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_TXFE) ||
> +        (tx_count > tx_water)) {
> +        s->regs[LPUART_STAT] &=3D ~LPUART_STAT_TDRE;
> +    }
> +
> +    if (fifo_empty) {
> +        s->regs[LPUART_FIFO] &=3D ~LPUART_FIFO_TXEMPT;
> +        s->regs[LPUART_STAT] &=3D ~LPUART_STAT_TC;
> +
> +        imx_lpuart_tx_fifo_timer_restart(s);
> +    }
> +}
> +
> +static uint32_t imx_lpuart_rx_fifo_pop(IMXLpuartState *s)
> +{
> +    uint8_t rx_water =3D GET_LPUART_RXWATER(s->regs[LPUART_WATER]);
> +    uint8_t rx_count =3D GET_LPUART_RXCOUNT(s->regs[LPUART_WATER]);
> +    uint32_t ch =3D 0;
> +
> +    if (fifo32_is_empty(&s->rx_fifo)) {
> +        return 0;
> +    }
> +
> +    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], --rx_count);
> +
> +    ch =3D fifo32_pop(&s->rx_fifo);
> +    s->regs[LPUART_DATA] |=3D (ch & LPUART_DATA_MASK);
> +
> +    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXFE) ||
> +        (rx_count <=3D rx_water) || ch <=3D MAX_CTRL_CHAR) {
> +        s->regs[LPUART_STAT] &=3D ~LPUART_STAT_RDRF;
> +
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_RIE) {
> +            imx_lpuart_irq(s, 0, LPUART_RDRF_IRQ);
> +        }
> +    }
> +
> +    if (!rx_count) {
> +        s->regs[LPUART_FIFO] |=3D LPUART_FIFO_RXEMPT;
> +    }
> +
> +    return ch;
> +}
> +
> +static uint32_t imx_lpuart_tx_fifo_pop(IMXLpuartState *s)
> +{
> +    uint8_t tx_water =3D GET_LPUART_TXWATER(s->regs[LPUART_WATER]);
> +    uint8_t tx_count =3D GET_LPUART_TXCOUNT(s->regs[LPUART_WATER]);
> +    uint32_t ch =3D 0;
> +
> +    if (fifo32_is_empty(&s->tx_fifo)) {
> +        return 0;
> +    }
> +
> +    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], --tx_count);
> +
> +    ch =3D fifo32_pop(&s->tx_fifo);
> +    s->regs[LPUART_DATA] |=3D (ch & LPUART_DATA_MASK);
> +
> +    if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_TXFE) ||
> +        (tx_count <=3D tx_water)) {
> +        s->regs[LPUART_STAT] |=3D LPUART_STAT_TDRE;
> +
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TIE) {
> +            imx_lpuart_irq(s, 1, LPUART_TDRE_IRQ);
> +        }
> +    }
> +
> +    if (!tx_count) {
> +        s->regs[LPUART_FIFO] |=3D LPUART_FIFO_TXEMPT;
> +        s->regs[LPUART_STAT] |=3D LPUART_STAT_TC;
> +
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TCIE) {
> +            imx_lpuart_irq(s, 1, LPUART_TC_IRQ);
> +        }
> +    }
> +
> +    return ch;
> +}
> +
> +static gboolean imx_lpuart_tx_fifo_update(void *do_not_use, GIOCondition=
 cond,
> +                                          void *opaque)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *) opaque;
> +    uint8_t ch;
> +
> +    /* instant drain the fifo when there's no back-end */
> +    if (!qemu_chr_fe_backend_connected(&s->chr)) {
> +        fifo32_reset(&s->tx_fifo);
> +        return G_SOURCE_REMOVE;
> +    }
> +
> +    if (fifo32_is_empty(&s->tx_fifo)) {
> +        return G_SOURCE_REMOVE;
> +    }
> +
> +    ch =3D imx_lpuart_tx_fifo_pop(s) & UINT8_MAX;
> +    if (!qemu_chr_fe_write(&s->chr, &ch, 1)) {
> +        return G_SOURCE_REMOVE;
> +    }
> +
> +    if (!fifo32_is_empty(&s->tx_fifo)) {
> +        /* Continue consuming characters from the TX fifo */
> +        imx_lpuart_tx_fifo_timer_restart(s);
> +    } else {
> +        timer_del(&s->timer);
> +    }
> +
> +    return G_SOURCE_CONTINUE;
> +}
> +
> +static void imx_lpuart_rx_fifo_flush(IMXLpuartState *s)
> +{
> +    fifo32_reset(&s->rx_fifo);
> +    s->regs[LPUART_FIFO] |=3D LPUART_FIFO_RXEMPT;
> +    s->regs[LPUART_STAT] &=3D ~LPUART_STAT_RDRF;
> +    SET_LPUART_RXCOUNT(s->regs[LPUART_WATER], 0);
> +}
> +
> +static void imx_lpuart_tx_fifo_flush(IMXLpuartState *s)
> +{
> +    fifo32_reset(&s->tx_fifo);
> +    s->regs[LPUART_FIFO] |=3D LPUART_FIFO_TXEMPT;
> +    s->regs[LPUART_STAT] |=3D LPUART_STAT_TDRE | LPUART_STAT_TC;
> +    SET_LPUART_TXCOUNT(s->regs[LPUART_WATER], 0);
> +}
> +
> +static void imx_lpuart_fifo_timer_int(void *opaque)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *) opaque;
> +
> +    imx_lpuart_tx_fifo_update(NULL, G_IO_OUT, s);
> +}
> +
> +static void imx_lpuart_reset(IMXLpuartState *s)
> +{
> +    memset(s->regs, 0, sizeof(s->regs));
> +
> +    s->regs[LPUART_VERID] =3D 0x04040007;
> +    s->regs[LPUART_PARAM] =3D 0x00000404;
> +    s->regs[LPUART_BAUD] =3D 0x0F000004;
> +    s->regs[LPUART_STAT] =3D 0x00C00000;
> +    s->regs[LPUART_DATA] =3D 0x00001000;
> +    s->regs[LPUART_FIFO] =3D 0x00C00033;
> +    s->regs[LPUART_DATARO] =3D s->regs[LPUART_DATA];
> +    s->regs[LPUART_TOSR] =3D 0x0000000F;
> +
> +    s->irq_mask =3D 0;
> +    fifo32_reset(&s->rx_fifo);
> +    fifo32_reset(&s->tx_fifo);
> +    timer_del(&s->timer);
> +
> +    if (s->clk) {
> +        imx_lpuart_update_params(s);
> +    }
> +}
> +
> +static void imx_lpuart_reset_at_boot(DeviceState *dev)
> +{
> +    IMXLpuartState *s =3D IMX_LPUART(dev);
> +
> +    imx_lpuart_reset(s);
> +}
> +
> +static uint64_t imx_lpuart_read(void *opaque, hwaddr offset,
> +                                unsigned size)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *)opaque;
> +    Chardev *chr =3D qemu_chr_fe_get_driver(&s->chr);
> +    uint64_t value =3D 0;
> +    offset >>=3D 2;
> +
> +    switch (offset) {
> +    case LPUART_DATA:
> +    case LPUART_DATARO:
> +        if (!(s->regs[LPUART_FIFO] & LPUART_FIFO_RXEMPT)) {
> +            value =3D imx_lpuart_rx_fifo_pop(s) & LPUART_DATA_MASK;
> +
> +            if (!value) {
> +                s->regs[LPUART_FIFO] |=3D LPUART_FIFO_RXUF;
> +            }
> +
> +            /* Clear flags */
> +            s->regs[LPUART_STAT] &=3D ~(LPUART_STAT_CLR_FLAGS);
> +        } else {
> +            s->regs[LPUART_FIFO] |=3D LPUART_FIFO_RXUF;
> +        }
> +        break;
> +    default:
> +        break;
> +    }
> +
> +    value =3D value ? value : s->regs[offset];
> +
> +    trace_imx_lpuart_read(chr ? chr->label : "NODEV", offset << 2, value=
);
> +
> +    return value;
> +}
> +
> +static void imx_lpuart_write(void *opaque, hwaddr offset,
> +                             uint64_t value, unsigned size)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *)opaque;
> +    Chardev *chr =3D qemu_chr_fe_get_driver(&s->chr);
> +    uint32_t clr_bits =3D 0;
> +    offset >>=3D 2;
> +    value &=3D UINT32_MAX;
> +
> +    trace_imx_lpuart_write(chr ? chr->label : "NODEV", offset << 2, valu=
e);
> +
> +    switch (offset) {
> +    case LPUART_VERID ... LPUART_PARAM: /* Read-only */
> +    case LPUART_DATARO:
> +        return;
> +    case LPUART_GLOBAL:
> +        if (value & LPUART_GLOBAL_RST) {
> +            imx_lpuart_reset(s);
> +        }
> +        break;
> +    case LPUART_STAT:
> +        clr_bits =3D value & LPUART_STAT_CLR_BITS;
> +
> +        /* Clear these bits */
> +        value =3D s->regs[LPUART_STAT] & (~clr_bits);
> +        break;
> +    case LPUART_CTRL:
> +        if (value & LPUART_CTRL_RE & ~(s->regs[LPUART_CTRL])) {
> +            /* Enabled Receiver -> can accept input */
> +            qemu_chr_fe_accept_input(&s->chr);
> +        }
> +
> +        if ((~(value & LPUART_CTRL_TIE)) & s->regs[LPUART_CTRL]) {
> +            /* Clearing the bit clears the irq */
> +            imx_lpuart_irq(s, 0, LPUART_TDRE_IRQ);
> +        }
> +
> +        if ((~(value & LPUART_CTRL_TCIE)) & s->regs[LPUART_CTRL]) {
> +            /* Clearing the bit clears the irq */
> +            imx_lpuart_irq(s, 0, LPUART_TC_IRQ);
> +        }
> +
> +        if (value & LPUART_CTRL_SBK) {
> +            imx_lpuart_send_brk(s);
> +        }
> +
> +        break;
> +    case LPUART_DATA:
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TE) {
> +            /* This will write to the screen according to the BAUD rate =
*/
> +            imx_lpuart_tx_fifo_push(s, value & LPUART_DATA_MASK);
> +        }
> +        break;
> +    case LPUART_WATER:
> +        if (s->regs[LPUART_CTRL] & LPUART_CTRL_TE) {
> +            return;
> +        }
> +
> +        value &=3D LPUART_WATER_WRITABLE;
> +        break;
> +    case LPUART_FIFO:
> +        value &=3D (LPUART_FIFO_WRITABLE & (~LPUART_FIFO_CLR_BITS));
> +        value |=3D (s->regs[LPUART_FIFO] & (~LPUART_FIFO_WRITABLE));
> +
> +        if (value & LPUART_FIFO_RXFLUSH) {
> +            imx_lpuart_rx_fifo_flush(s);
> +        }
> +
> +        if (value & LPUART_FIFO_TXFLUSH) {
> +            imx_lpuart_tx_fifo_flush(s);
> +        }
> +        break;
> +    default:
> +        break;
> +    }
> +
> +    s->regs[offset] =3D value;
> +
> +    if (offset =3D=3D LPUART_CTRL || offset =3D=3D LPUART_BAUD) {
> +        imx_lpuart_update_params(s);
> +    }
> +}
> +
> +static int imx_lpuart_can_receive(void *opaque)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *)opaque;
> +
> +    /* Is Receiver enabled? */
> +    if (!(s->regs[LPUART_CTRL] & LPUART_CTRL_RE)) {
> +        return 0;
> +    }
> +
> +    return fifo32_num_free(&s->rx_fifo) ? 1 : 0;
> +}
> +
> +static void imx_put_data(void *opaque, uint32_t value)
> +{
> +    IMXLpuartState *s =3D (IMXLpuartState *)opaque;
> +    Chardev *chr =3D qemu_chr_fe_get_driver(&s->chr);
> +
> +    trace_imx_lpuart_put_data(chr ? chr->label : "NODEV", value);
> +
> +    imx_lpuart_rx_fifo_push(s, value);
> +}
> +
> +static void imx_lpuart_receive(void *opaque, const uint8_t *buf, int siz=
e)
> +{
> +    for (int i =3D 0; i < size; i++) {
> +        imx_put_data(opaque, buf[i]);
> +    }
> +}
> +
> +static void imx_lpuart_event(void *opaque, QEMUChrEvent event)
> +{
> +    if (event =3D=3D CHR_EVENT_BREAK) {
> +        imx_put_data(opaque, LPUART_DATA_LINBRK);
> +    }
> +}
> +
> +static const struct MemoryRegionOps imx_lpuart_ops =3D {
> +    .read =3D imx_lpuart_read,
> +    .write =3D imx_lpuart_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +};
> +
> +static void imx_lpuart_realize(DeviceState *dev, Error **errp)
> +{
> +    IMXLpuartState *s =3D IMX_LPUART(dev);
> +
> +    s->clk =3D qdev_init_clock_in(dev, "clk", NULL, NULL, 0);
> +    clock_set_hz(s->clk, 24 * MHz);
> +
> +    fifo32_create(&s->rx_fifo, LPUART_FIFO_SIZE);
> +    fifo32_create(&s->tx_fifo, LPUART_FIFO_SIZE);
> +    timer_init_ns(&s->timer, QEMU_CLOCK_VIRTUAL,
> +                  imx_lpuart_fifo_timer_int, s);
> +
> +    qemu_chr_fe_set_handlers(&s->chr, imx_lpuart_can_receive,
> +                             imx_lpuart_receive, imx_lpuart_event,
> +                             NULL, s, NULL, true);
> +}
> +
> +static void imx_lpuart_init(Object *obj)
> +{
> +    SysBusDevice *sbd =3D SYS_BUS_DEVICE(obj);
> +    IMXLpuartState *s =3D IMX_LPUART(obj);
> +
> +    imx_lpuart_reset(s);
> +
> +    memory_region_init_io(&s->iomem, obj, &imx_lpuart_ops, s,
> +                          TYPE_IMX_LPUART, 0x10000);
> +
> +    sysbus_init_mmio(sbd, &s->iomem);
> +    sysbus_init_irq(sbd, &s->irq);
> +}
> +
> +static const Property imx_lpuart_properties[] =3D {
> +    DEFINE_PROP_CHR("chardev", IMXLpuartState, chr),
> +};
> +
> +static void imx_lpuart_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    dc->realize =3D imx_lpuart_realize;
> +    dc->vmsd =3D &vmstate_imx_lpuart;
> +    device_class_set_legacy_reset(dc, imx_lpuart_reset_at_boot);
> +    set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
> +    dc->desc =3D "i.MX series LPUART";
> +    device_class_set_props(dc, imx_lpuart_properties);
> +}
> +
> +static const TypeInfo imx_lpuart_info =3D {
> +    .name           =3D TYPE_IMX_LPUART,
> +    .parent         =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size  =3D sizeof(IMXLpuartState),
> +    .instance_init  =3D imx_lpuart_init,
> +    .class_init     =3D imx_lpuart_class_init,
> +};
> +
> +static void imx_lpuart_register_types(void)
> +{
> +    type_register_static(&imx_lpuart_info);
> +}
> +
> +type_init(imx_lpuart_register_types)
> diff --git a/hw/char/meson.build b/hw/char/meson.build
> index 111bc1da64..ff3482945f 100644
> --- a/hw/char/meson.build
> +++ b/hw/char/meson.build
> @@ -4,6 +4,7 @@ system_ss.add(when: 'CONFIG_ESCC', if_true: files('escc.c=
'))
>  system_ss.add(when: 'CONFIG_GRLIB', if_true: files('grlib_apbuart.c'))
>  system_ss.add(when: 'CONFIG_IBEX', if_true: files('ibex_uart.c'))
>  system_ss.add(when: 'CONFIG_IMX_SERIAL', if_true: files('imx_serial.c'))
> +system_ss.add(when: 'CONFIG_IMX_LPUART', if_true: files('imx_lpuart.c'))
>  system_ss.add(when: 'CONFIG_IP_OCTAL_232', if_true: files('ipoctal232.c'=
))
>  system_ss.add(when: 'CONFIG_ISA_BUS', if_true: files('parallel-isa.c'))
>  system_ss.add(when: 'CONFIG_ISA_DEBUG', if_true: files('debugcon.c'))
> diff --git a/hw/char/trace-events b/hw/char/trace-events
> index e387c8853f..9df19bd244 100644
> --- a/hw/char/trace-events
> +++ b/hw/char/trace-events
> @@ -58,6 +58,13 @@ imx_serial_read(const char *chrname, uint64_t addr, ui=
nt64_t value) "%s:[0x%03"
>  imx_serial_write(const char *chrname, uint64_t addr, uint64_t value) "%s=
:[0x%03" PRIu64 "] <- 0x%08" PRIx64
>  imx_serial_put_data(const char *chrname, uint32_t value) "%s: 0x%" PRIx3=
2
>
> +# imx_lpuart.c
> +imx_lpuart_read(const char *chrname, uint64_t addr, uint64_t value) "%s:=
[0x%03" PRIx64 "] -> 0x%08" PRIx64
> +imx_lpuart_write(const char *chrname, uint64_t addr, uint64_t value) "%s=
:[0x%03" PRIx64 "] <- 0x%08" PRIx64
> +imx_lpuart_put_data(const char *chrname, uint32_t value) "%s: 0x%" PRIx3=
2
> +
> +
> +
>  # pl011.c
>  pl011_irq_state(bool level) "irq state %d"
>  pl011_read(uint64_t addr, uint32_t value, const char *regname) "addr 0x%=
03" PRIx64 " value 0x%08x reg %s"
> diff --git a/include/hw/char/imx_lpuart.h b/include/hw/char/imx_lpuart.h
> new file mode 100644
> index 0000000000..fa0c1d335f
> --- /dev/null
> +++ b/include/hw/char/imx_lpuart.h
> @@ -0,0 +1,174 @@
> +/*
> + * i.MX LPUART
> + *
> + * Copyright 2025-2026 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX_LPUART_H
> +#define IMX_LPUART_H
> +
> +#include "hw/core/sysbus.h"
> +#include "chardev/char-fe.h"
> +#include "chardev/char-serial.h"
> +#include "hw/core/qdev-clock.h"
> +#include "qom/object.h"
> +#include "qemu/fifo32.h"
> +
> +#define TYPE_IMX_LPUART "imx.lpuart"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMXLpuartState, IMX_LPUART)
> +
> +#define LPUART_FIFO_SIZE      (16) /* Max FIFO size */
> +
> +/* Bit time in nanoseconds for the given baud rate */
> +#define BIT_TIME_NS(baud_rate)     (INT64_C(1000000000) / (baud_rate))
> +
> +#define AGE_DURATION_NS(num_bits, baud_rate) \
> +    ((num_bits) * BIT_TIME_NS(baud_rate))
> +
> +enum IMXLpuartRegs {
> +   LPUART_VERID,
> +   LPUART_PARAM,
> +   LPUART_GLOBAL,
> +   LPUART_PINCFG,
> +   LPUART_BAUD,
> +   LPUART_STAT,
> +   LPUART_CTRL,
> +   LPUART_DATA,
> +   LPUART_MATCH,
> +   LPUART_MODIR,
> +   LPUART_FIFO,
> +   LPUART_WATER,
> +   LPUART_DATARO =3D 0x30 / 4,
> +   LPUART_MCR =3D 0x40 / 4,
> +   LPUART_MSR,
> +   LPUART_REIR,
> +   LPUART_TEIR,
> +   LPUART_HDCR,
> +   LPUART_TOCR,
> +   LPUART_TOSR,
> +   LPUART_TIMEOUT_0 =3D 0x60 / 4,
> +   LPUART_TIMEOUT_3 =3D LPUART_TIMEOUT_0 + 3,
> +   LPUART_TCBR_0 =3D 0x200 / 4,
> +   LPUART_TCBR_128 =3D LPUART_TCBR_0 + 127,
> +   LPUART_TDBR_0 =3D 0x400 / 4,
> +   LPUART_TDBR_255 =3D LPUART_TDBR_0 + 255,
> +   MAX_LPUART_REGS
> +};
> +
> +/* Register fields */
> +#define LPUART_GLOBAL_RST      BIT(1)
> +
> +#define LPUART_BAUD_SBR        (0x1FFF)
> +#define LPUART_BAUD_LBKDIE     BIT(15)
> +#define LPUART_BAUD_SBNS       BIT(13)
> +#define LPUART_BAUD_OSR        (0x1FU << 24)
> +
> +#define LPUART_STAT_LBKDIF     BIT(31)
> +#define LPUART_STAT_TDRE       BIT(23)
> +#define LPUART_STAT_TC         BIT(22)
> +#define LPUART_STAT_RDRF       BIT(21)
> +#define LPUART_STAT_PF         BIT(16)
> +#define LPUART_STAT_FE         BIT(17)
> +#define LPUART_STAT_NF         BIT(18)
> +#define LPUART_STAT_OR         BIT(19)
> +
> +#define LPUART_STAT_CLR_FLAGS  (LPUART_STAT_FE | LPUART_STAT_OR | \
> +                                LPUART_STAT_NF | LPUART_STAT_PF)
> +
> +#define LPUART_CTRL_PT         BIT(0)
> +#define LPUART_CTRL_PE         BIT(1)
> +#define LPUART_CTRL_ILT        BIT(2)
> +#define LPUART_CTRL_WAKE       BIT(3)
> +#define LPUART_CTRL_M          BIT(4)
> +#define LPUART_CTRL_RSRC       BIT(5)
> +#define LPUART_CTRL_DOZEEN     BIT(6)
> +#define LPUART_CTRL_LOOPS      BIT(7)
> +#define LPUART_CTRL_IDLECFG    (BIT(8) | BIT(9) | BIT(10))
> +#define LPUART_CTRL_M7         BIT(11)
> +#define LPUART_CTRL_MA2IE      BIT(14)
> +#define LPUART_CTRL_MA1IE      BIT(15)
> +#define LPUART_CTRL_SBK        BIT(16)
> +#define LPUART_CTRL_RWU        BIT(17)
> +#define LPUART_CTRL_RE         BIT(18)
> +#define LPUART_CTRL_TE         BIT(19)
> +#define LPUART_CTRL_ILIE       BIT(20)
> +#define LPUART_CTRL_RIE        BIT(21)
> +#define LPUART_CTRL_TCIE       BIT(22)
> +#define LPUART_CTRL_TIE        BIT(23)
> +#define LPUART_CTRL_PEIE       BIT(24)
> +#define LPUART_CTRL_FEIE       BIT(25)
> +#define LPUART_CTRL_NEIE       BIT(26)
> +#define LPUART_CTRL_ORIE       BIT(27)
> +#define LPUART_CTRL_TXINV      BIT(28)
> +#define LPUART_CTRL_TXDIR      BIT(29)
> +#define LPUART_CTRL_R9T8       BIT(30)
> +#define LPUART_CTRL_R8T9       BIT(31)
> +
> +#define LPUART_FIFO_RXFIFOSIZE (BIT(0) | BIT(1) | BIT(2))
> +#define LPUART_FIFO_RXFE       BIT(3)
> +#define LPUART_FIFO_TXFIFOSIZE (BIT(4) | BIT(5) | BIT(6))
> +#define LPUART_FIFO_TXFE       BIT(7)
> +#define LPUART_FIFO_RXUFE      BIT(8)
> +#define LPUART_FIFO_TXOFE      BIT(9)
> +#define LPUART_FIFO_RXFLUSH    BIT(14)
> +#define LPUART_FIFO_TXFLUSH    BIT(15)
> +#define LPUART_FIFO_RXUF       BIT(16)
> +#define LPUART_FIFO_TXOF       BIT(17)
> +#define LPUART_FIFO_RXEMPT     BIT(22)
> +#define LPUART_FIFO_TXEMPT     BIT(23)
> +#define LPUART_FIFO_CLR_BITS   (LPUART_FIFO_TXOF | LPUART_FIFO_RXUF)
> +#define LPUART_FIFO_WRITABLE   (LPUART_FIFO_TXFLUSH | LPUART_FIFO_RXFLUS=
H | \
> +                                LPUART_FIFO_TXOFE | LPUART_FIFO_RXUFE | =
\
> +                                LPUART_FIFO_TXFE | LPUART_FIFO_RXFE)
> +
> +#define LPUART_DATA_LINBRK     BIT(10)
> +#define LPUART_DATA_MASK       (0x3ff)
> +
> +#define LPUART_WATER_TXWATER    (0xF)
> +#define LPUART_WATER_RXWATER    (0xF << 16)
> +#define LPUART_WATER_WRITABLE   (LPUART_WATER_TXWATER | LPUART_WATER_RXW=
ATER)
> +
> +#define LPUART_RXCOUNT_MASK     (0x1F << 24)
> +#define LPUART_TXCOUNT_MASK     (0x1F << 8)
> +#define GET_LPUART_RXWATER(value) ((value >> 16) & 0xF)
> +#define GET_LPUART_TXWATER(value) (value & 0xF)
> +#define GET_LPUART_RXCOUNT(value) ((value >> 24) & 0x1F)
> +#define GET_LPUART_TXCOUNT(value) ((value >> 8) & 0x1F)
> +#define SET_LPUART_RXCOUNT(reg, value) \
> +        (reg =3D (reg & ~LPUART_RXCOUNT_MASK) | ((value & 0x1F) << 24))
> +#define SET_LPUART_TXCOUNT(reg, value) \
> +        (reg =3D (reg & ~LPUART_TXCOUNT_MASK) | ((value & 0x1F) << 8))
> +
> +/* Bits that when written actually clear the associated flags */
> +#define LPUART_STAT_CLR_BITS    (BIT(31) | BIT(30) | BIT(20) | BIT(19) |=
 \
> +                                 BIT(18) | BIT(17) | BIT(16) | BIT(15) |=
 \
> +                                 BIT(14))
> +
> +struct IMXLpuartState {
> +    /*< private >*/
> +    SysBusDevice parent_obj;
> +
> +    /*< public >*/
> +    MemoryRegion iomem;
> +    QEMUTimer timer;
> +    QEMUSerialSetParams ssp;
> +    Fifo32 rx_fifo;
> +    Fifo32 tx_fifo;
> +    Clock *clk;
> +    uint8_t frame_size;
> +
> +    uint32_t regs[MAX_LPUART_REGS];
> +
> +#define LPUART_RDRF_IRQ BIT(0)
> +#define LPUART_TDRE_IRQ BIT(1)
> +#define LPUART_TC_IRQ   BIT(2)
> +    uint8_t irq_mask;
> +    qemu_irq irq;
> +    CharFrontend chr;
> +};
> +
> +#endif
> --
> 2.53.0
>
>

