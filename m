Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A763A606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT/uA+Ns
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xby6r-0000T5-Ex; Fri, 11 Dec 2026 05:44:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xby6q-0000SU-3E
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:44:16 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xby6n-0006YQ-1h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:44:15 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so122421466b.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985851; cv=none;
 d=google.com; s=arc-20260327;
 b=Ai7krknpZXAAZ9BwLjWI8E1rN2/I7YExhareqPOqmoizPIinObqr4uw3G9gtEb8EEU
 2MqvCJKQJxkSFutinHc7r1aGP+DqyJ6b1GMXW6UEISkIiRt46FI5Qi+aqeb1YgqITvqe
 pS/gX7OUDTymzbmXDkPyVBEp0EnyCLTuDOl9rdUaY1b3jBsc2cEclt+xIlr8jMJGyrlW
 Clj9BwkBKuc5ADBY/EbRu3JB13goDNyoQQqU4FNNG4T2KJMMCSwLnk5qR7juOOtErtPk
 W4+lXzyixVW3oRHT73fOziSqNbweQEsMqBY9LNqhvuAP/xcF1BeZp9EM8csbGcal8SxK
 gZhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vBHZyPE86NSx3lHuI9IwtBNl600+O8nrwc24yiVxuy8=;
 fh=YG7JxH9kpgpp08Hjbt7dTZKdMofVQ9KdGZnlcU+qqW0=;
 b=WRRrCixhzhR0Tqqdt0LnEf23FvVyCOAem7zZ4Pbyypbsbm5EuMXRP8Sv2op0mgJakU
 NNY3Qz0yoZiAWp6xFuRgSvmqj379HTVCmyog2EDb5EwBAb2ygS3QzIK85IWS/+0FDo66
 87P4CCWXscF2c18fJwrCOoL03s7+7+vdKCzsx1tNvmwrI22xDFoIsITvNswaaNj6V72v
 67vSAIFpZKGAiaP3c63h/uckChSUlX0RKx2FKWEj6ZJVez+847X2DbTj514pyYno+NXO
 4tOghgpstiA1UHbQa3dq4paJHmz+NSKVOlYFH/SHJHuZIHMG1No8z33VjomYsG4ubS19
 XpRQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796985851; x=1797590651; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vBHZyPE86NSx3lHuI9IwtBNl600+O8nrwc24yiVxuy8=;
 b=AT/uA+Ns59ouTgMLyWgy8SepjNVRrMihm7ihjaP2vcyH2neNnNUxfDHYKHMXrpHNlg
 aLHx/725D5iRh9XelcsTYM0+mmbbFAsG+eDdgsUy37ZHUYaQrU2T7PhowTv9oWoh7HIh
 SDGLYY4ecY1/PG+hy1lmn/nF2y7vFgvnHsGfwXx0UhNth7R9U7gD39OrFsqpGA8jJ1O1
 JKMXlkhsaoZxsw8Q711tldH/9x2DCqbR8o4bsoRsTxDogAAlddiA/RXgmUq9j5g5RlG+
 oCK1LLfDy3ohZYZLtce6bGrxwYUjA1s4gu05DQnJ8oP3HU+sGeF8jF7Jn8sKHGr4Y2Ie
 d14g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985851; x=1797590651;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vBHZyPE86NSx3lHuI9IwtBNl600+O8nrwc24yiVxuy8=;
 b=ILOq9Lys39rBhA7unBhZNSlM/HgK+/PIaO5p0++0JoOZ2rsPzRQG+nTi0mLPnyHXtl
 B0oil1I7cyFKsb2vNVA09QyTcCfMrqdkt/05nt1YB29RrTWodX1EnM8YJ6OW7t/eLMGk
 zR62lq5hI5ltHDcS7havR2c8x4WkU0ZcLTtTvFL/OnrzgqgV9kzLFkBxSShzDFU7eO0s
 N6JDfCM43g0XZnHYPPcj/LWmx5ma3v+ZNxB/BC2ZF0L4UTJYS7zRok8P3mHC6IZIbhGl
 Jh7MG1dK8s5T6O7pAApiEAB0HNSMlabSwfBcHZrn2kdlwg/qi91Sb5mmnJSA7YY8iS+w
 z4ig==
X-Gm-Message-State: AB4q+uGjiXLvNZc8W+7BeAMW1YMVSqxjDOxvyrVnz/DJ395+uv93OHMq
 oGoz+XYhZ0yk1rI3kB0uoS3FJ8f90mjN7iORVBF+VnIKqXLz/agR7hzVmAa0MT5+M/Rw0Wum3Ba
 nAfdEfm/Z8t2Phs6/xWq2s2lZ7lxBlQc=
X-Gm-Gg: AZFdTZd1ImPYpM4Rz13B9tzYhpZkjT3BkevSxVJqC33lR4f3vXQ3bVzYNlw1CZBoTmn
 DbtXvBlhIeLgA7zy9CDfVJyp3tBd10lyjLkQjzneCFe7saXa+jGt7AoXd7qQiSbWmP7Tz4h1gyu
 +arUdYKsE8t2aVV6uabhPztnxXJ7iV34ojOgwezn7m5cjVBsdEq2ofak3El+2UYOPDsV8pwzNlT
 zXPx4qHs71jT6Ie2VZDt6OS1BJEtJJqOyDQQZrPkdB2m2BFlR/YRsJbSYroQAfJVn8DOciPuA3c
 F9bu//9/9yjNFirKR/b8A9pmfauEs9rJD6t2DD3/PqlkCLt0jCYOEUR/fhaH2I/ky1MQEhHqtZ5
 uOPalrhICd+83jT9rfnCbdBHk1B5qAv7dGNMpeX4i7iBLFq/tz18IedqJpEagAEAwXnYEHfV1Gy
 ZGPTGL18izxlL1UKV8srjaS1SWGKMJH18=
X-Received: by 2002:a17:907:8e95:b0:c55:8878:c563 with SMTP id
 a640c23a62f3a-c55d119989bmr138812866b.45.1796985851145; Fri, 11 Dec 2026
 02:44:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-5-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-5-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 04:43:57 -0600
X-Gm-Features: Aa3M54ryBVVVEAVn9fFY90ZxnIqxlcztuIL14iAlyVtVkJpbdMEGx9pFRWUCDKU
Message-ID: <CAHDi9tqCnxaJKa=KOskE+Us8nyb-JAux_3yQJD6xhxxFm3zxrg@mail.gmail.com>
Subject: Re: [PATCH 4/9] hw/misc: Add i.MX MU implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x635.google.com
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

A few issues in hw/misc/imx_mu.c:

Unaligned / out-of-bounds access in shmem MMIO handlers:
imx_mu_ops does not set .impl or .valid constraints, and
imx_mu_shmem_read()/write() directly dereference
*((uint32_t *)&s->byte_shmem[offset]) without checking alignment or
size. For example, reading an unaligned address via qtest (readq
0x427313fd) triggers UBSan:

../hw/misc/imx_mu.c:322:11: runtime error: load of misaligned address
0x7ba66a609d0d for type 'uint32_t', which requires 4 byte alignment

Similarly, a 4-byte access at offset 0x3ff (readl 0x427313ff) reads 3
bytes past the end of byte_shmem[0x400]. can add .impl/.valid
constraints to imx_mu_ops and use endian-safe helpers like
ldl_le_p()/stl_le_p().

Large stack allocation on every register access:
Both imx_mu_reg_read_common() and imx_mu_reg_write_common() allocate
imx95_mu_offset_map[] on the stack with MU_REG(0x8000, xBUF, side)
(0x8000 >> 2 =3D 8192), creating an 8193-pointer (64 KiB) array on the
stack on every single MMIO read/write, even though reg_mem is only
0x1000 bytes. Using a switch statement or a static offset table would
avoid this.

Calling sysbus_connect_irq() inside init():
imx_mu_init() calls sysbus_connect_irq(sbd, i, s->irq[i]) on itself;
wiring IRQs should be left to the SoC/board code.

An empty VMStateDescription:
vmstate_imx_mu has no fields, so s->regs and s->byte_shmem are not
preserved across migration.

And you can switch from device_class_set_legacy_reset() to
ResettableClass (rc->phases.hold).


El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The Messaging Unit enables communication between cores on
> i.MX platforms, usually to serve the SCMI protocol. It has
> 2 sides, each exposed to a different core (for example, an M33
> and an A55 core). The communication itself is done via 1K of
> shared memory, receiver/transmitter registers and optional
> triggering of interrupts.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/misc/Kconfig          |   3 +
>  hw/misc/imx_mu.c         | 404 +++++++++++++++++++++++++++++++++++++++
>  hw/misc/meson.build      |   1 +
>  hw/misc/trace-events     |   8 +
>  include/hw/misc/imx_mu.h |  99 ++++++++++
>  5 files changed, 515 insertions(+)
>  create mode 100644 hw/misc/imx_mu.c
>  create mode 100644 include/hw/misc/imx_mu.h
>
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index 9fed7c6ba4..7f89529260 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -95,6 +95,9 @@ config IMX_CCM
>  config IMX_RNG
>      bool
>
> +config IMX_MU
> +    bool
> +
>  config FSL_IMX25_CCM
>      bool
>      select IMX_CCM
> diff --git a/hw/misc/imx_mu.c b/hw/misc/imx_mu.c
> new file mode 100644
> index 0000000000..e7630dfdcd
> --- /dev/null
> +++ b/hw/misc/imx_mu.c
> @@ -0,0 +1,404 @@
> +/*
> + * i.MX Messaging Unit (Mailbox)
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/misc/imx_mu.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/core/qdev-properties-system.h"
> +#include "target/arm/arm-powerctl.h"
> +#include "migration/vmstate.h"
> +#include "qemu/log.h"
> +#include "qemu/module.h"
> +#include "qemu/fifo32.h"
> +#include "trace.h"
> +
> +#define MU_REG_N_BYTES (4)
> +#define MU_REG(addr, reg_name, side) \
> +        [addr / MU_REG_N_BYTES] =3D &s->regs[side].reg_name
> +
> +#define GET_OTHER_SIDE(curr_side) (IMX_MU_N_SIDES - curr_side - 1)
> +
> +struct scmi_shared_mem {
> +    uint32_t reserved;
> +#define CHAN_FREE BIT(0)
> +#define CHAN_BUSY (0)
> +    uint32_t channel_status;
> +    uint32_t reserved_2[2];
> +    uint32_t flags;
> +    uint32_t length;
> +    uint32_t msg_header;
> +    uint32_t msg_payload[SHMEM_PAYLOAD_BYTES / 4];
> +};
> +
> +static const VMStateDescription vmstate_imx_mu =3D {
> +    .name =3D TYPE_IMX_MU,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static void generate_irq(IMXMUState *s, enum imx_mu_side side)
> +{
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +
> +    /* Keep only the enabled irqs for this side */
> +    s->regs[other_side].xCR[IMX_MU_GCR] &=3D s->regs[side].xCR[IMX_MU_GI=
ER];
> +    s->regs[side].xSR[IMX_MU_RSR] &=3D s->regs[side].xCR[IMX_MU_RCR];
> +    s->regs[side].xSR[IMX_MU_TSR] &=3D s->regs[side].xCR[IMX_MU_TCR];
> +
> +    /* Mark the pending interrupts */
> +    s->regs[side].xSR[IMX_MU_GSR] =3D s->regs[other_side].xCR[IMX_MU_GCR=
];
> +
> +    /* No irqs pending */
> +    if (!s->regs[side].xSR[IMX_MU_GSR] &&
> +        !(s->regs[side].xSR[IMX_MU_RSR] & IMX_MU_RSR_RFn) &&
> +        !(s->regs[side].xSR[IMX_MU_TSR] & IMX_MU_TSR_TEn) &&
> +        !(s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
> +        return;
> +    }
> +
> +    trace_imx_mu_irq_raise(side ? "B" : "A");
> +    qemu_set_irq(s->irq[side], 1);
> +}
> +
> +static void lower_irq(IMXMUState *s, enum imx_mu_side side)
> +{
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +
> +    /* Clear interrupt request from the other side */
> +    s->regs[other_side].xCR[IMX_MU_GCR] &=3D ~(s->regs[side].xSR[IMX_MU_=
GSR]);
> +
> +    /* GSR mirrors the other side's GCR */
> +    s->regs[side].xSR[IMX_MU_GSR] =3D s->regs[other_side].xCR[IMX_MU_GCR=
];
> +
> +    /* There are still irqs pending on this side */
> +    if (s->regs[side].xSR[IMX_MU_GSR] ||
> +        s->regs[side].xSR[IMX_MU_RSR] ||
> +        s->regs[side].xSR[IMX_MU_TSR] ||
> +        (s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
> +        return;
> +    }
> +
> +    trace_imx_mu_irq_lower(side ? "B" : "A");
> +    qemu_set_irq(s->irq[side], 0);
> +}
> +
> +static void imx_mu_regs_reset_side(IMXMUState *s, enum imx_mu_side side)
> +{
> +    int i;
> +
> +    s->regs[side].VER =3D 0x0309000F;
> +    s->regs[side].PAR =3D 0x03040404;
> +
> +    for (i =3D 0; i < IMX_MU_xTR_MAX; i++) {
> +        s->regs[side].xTR[i] =3D 0x0;
> +    }
> +
> +    for (i =3D 0; i < IMX_MU_xRR_MAX; i++) {
> +        s->regs[side].xRR[i] =3D 0x0;
> +    }
> +
> +    s->regs[side].xSR[IMX_MU_SR] =3D 0x0;
> +    s->regs[side].CCR0 =3D 0x14;
> +    s->regs[side].CIER0 =3D 0x0;
> +    s->regs[side].CSSR0 =3D 0x0;
> +    s->regs[side].CSR0 =3D 0x0;
> +    s->regs[side].xSR[IMX_MU_GSR] =3D 0x0;
> +    s->regs[side].xSR[IMX_MU_TSR] =3D 0xF;
> +    s->regs[side].xSR[IMX_MU_RSR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_CR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_GIER] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_GCR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_TCR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_RCR] =3D 0x0;
> +}
> +
> +static void imx_mu_regs_reset(IMXMUState *s)
> +{
> +    int i;
> +
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        imx_mu_regs_reset_side(s, i);
> +    }
> +
> +    memset(s->byte_shmem, 0x0, sizeof(s->byte_shmem));
> +}
> +
> +static void imx_mu_reset(IMXMUState *s)
> +{
> +    imx_mu_regs_reset(s);
> +
> +    ((struct scmi_shared_mem *)s->byte_shmem)->channel_status =3D CHAN_F=
REE;
> +}
> +
> +static void imx_mu_reset_at_boot(DeviceState *dev)
> +{
> +    IMXMUState *s =3D IMX_MU(dev);
> +
> +    imx_mu_reset(s);
> +}
> +
> +static uint64_t imx_mu_reg_read_common(void *opaque, hwaddr offset,
> +                                       unsigned size, enum imx_mu_side s=
ide)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +    uint64_t value =3D 0;
> +    const uint32_t *ptr;
> +
> +    const uint32_t * const imx95_mu_offset_map[] =3D {
> +        MU_REG(0x0,    VER, side),
> +        MU_REG(0x4,    PAR, side),
> +        MU_REG(0x8,    xCR[IMX_MU_CR], side),
> +        MU_REG(0xC,    xSR[IMX_MU_SR], side),
> +        MU_REG(0x10,   CCR0,  side),
> +        MU_REG(0x14,   CIER0, side),
> +        MU_REG(0x18,   CSSR0, side),
> +        MU_REG(0x1C,   CSR0,  side),
> +        MU_REG(0x100,  FCR,   side),
> +        MU_REG(0x104,  FSR,   side),
> +        MU_REG(0x110,  xCR[IMX_MU_GIER], side),
> +        MU_REG(0x114,  xCR[IMX_MU_GCR],  side),
> +        MU_REG(0x118,  xSR[IMX_MU_GSR],  side),
> +        MU_REG(0x120,  xCR[IMX_MU_TCR],  side),
> +        MU_REG(0x124,  xSR[IMX_MU_TSR],  side),
> +        MU_REG(0x128,  xCR[IMX_MU_RCR],  side),
> +        MU_REG(0x12C,  xSR[IMX_MU_RSR],  side),
> +        MU_REG(0x200,  xTR[0], side),
> +        MU_REG(0x204,  xTR[1], side),
> +        MU_REG(0x208,  xTR[2], side),
> +        MU_REG(0x20C,  xTR[3], side),
> +        MU_REG(0x280,  xRR[0], side),
> +        MU_REG(0x284,  xRR[1], side),
> +        MU_REG(0x288,  xRR[2], side),
> +        MU_REG(0x28C,  xRR[3], side),
> +        MU_REG(0x8000, xBUF,   side),
> +    };
> +
> +    ptr =3D imx95_mu_offset_map[offset >> 2];
> +
> +    if (ptr) {
> +        value =3D *ptr;
> +    }
> +
> +    /* RRn registers */
> +    if ((offset & 0xfff0) =3D=3D 0x280) {
> +        uint8_t idx =3D (offset & 0xf) >> 2;
> +
> +        s->regs[other_side].xSR[IMX_MU_TSR] |=3D BIT(idx);
> +        s->regs[side].xSR[IMX_MU_RSR] &=3D ~BIT(idx);
> +        generate_irq(s, other_side);
> +    }
> +
> +    trace_imx_mu_reg_read(side ? "B" : "A", offset, value);
> +
> +    return value;
> +}
> +
> +static void imx_mu_reg_write_common(void *opaque, hwaddr offset,
> +                                    uint64_t value, unsigned size,
> +                                    enum imx_mu_side side)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +
> +    uint32_t *ptr;
> +    uint32_t * const imx95_mu_offset_map[] =3D {
> +        MU_REG(0x8,    xCR[IMX_MU_CR], side),
> +        MU_REG(0xC,    xSR[IMX_MU_SR], side),
> +        MU_REG(0x10,   CCR0,  side),
> +        MU_REG(0x14,   CIER0, side),
> +        MU_REG(0x18,   CSSR0, side),
> +        MU_REG(0x100,  FCR,   side),
> +        MU_REG(0x110,  xCR[IMX_MU_GIER], side),
> +        MU_REG(0x114,  xCR[IMX_MU_GCR],  side),
> +        MU_REG(0x118,  xSR[IMX_MU_GSR],  side),
> +        MU_REG(0x120,  xCR[IMX_MU_TCR],  side),
> +        MU_REG(0x128,  xCR[IMX_MU_RCR],  side),
> +        MU_REG(0x200,  xTR[0], side),
> +        MU_REG(0x204,  xTR[1], side),
> +        MU_REG(0x208,  xTR[2], side),
> +        MU_REG(0x20C,  xTR[3], side),
> +        MU_REG(0x8000, xBUF,   side),
> +    };
> +
> +    trace_imx_mu_reg_write(side ? "B" : "A", offset, value);
> +
> +    ptr =3D imx95_mu_offset_map[offset >> 2];
> +
> +    if (!ptr) {
> +        return;
> +    }
> +
> +    *ptr =3D value & UINT32_MAX;
> +
> +    s->regs[other_side].FSR =3D s->regs[side].FCR;
> +
> +    /* Check for reset */
> +    if (s->regs[side].xCR[IMX_MU_CR] & IMX_MU_CR_MUR) {
> +        imx_mu_reset(s);
> +        return;
> +    }
> +
> +    /* TRn registers */
> +    if ((offset & 0xff00) =3D=3D 0x200) {
> +        uint8_t idx =3D (offset & 0xf) >> 2;
> +        s->regs[other_side].xRR[idx] =3D s->regs[side].xTR[idx];
> +
> +        s->regs[side].xSR[IMX_MU_TSR] &=3D ~BIT(idx);
> +        s->regs[other_side].xSR[IMX_MU_RSR] |=3D BIT(idx);
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +
> +    /* Setting GIPn clears the interrupt */
> +    if (s->regs[side].xSR[IMX_MU_GSR] & IMX_MU_GSR_GIRn) {
> +        lower_irq(s, side);
> +        return;
> +    }
> +
> +    /* Raise interrupt */
> +    if (s->regs[side].xCR[IMX_MU_GCR] & IMX_MU_GCR_GIRn) {
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +
> +    /* Clear NMI on current side */
> +    if (s->regs[side].CSSR0 & IMX_MU_CSSR0_NMIC) {
> +        s->regs[other_side].CCR0 &=3D ~IMX_MU_CCR0_NMI;
> +        s->regs[side].CSSR0 &=3D ~IMX_MU_CSSR0_NMIC;
> +        lower_irq(s, side);
> +        return;
> +    }
> +
> +    /* Issue NMI to other side */
> +    if (s->regs[side].CCR0 & IMX_MU_CCR0_NMI) {
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +}
> +
> +
> +static uint64_t imx_mu_a_reg_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_A);
> +}
> +
> +static uint64_t imx_mu_b_reg_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_B);
> +}
> +
> +static void imx_mu_a_reg_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_A);
> +}
> +
> +static void imx_mu_b_reg_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_B);
> +}
> +
> +static uint64_t imx_mu_shmem_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    uint32_t value =3D 0;
> +
> +    value =3D *((uint32_t *)&s->byte_shmem[offset]);
> +
> +    trace_imx_mu_shmem_read(offset, value);
> +
> +    return value;
> +}
> +
> +static void imx_mu_shmem_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    trace_imx_mu_shmem_write(offset, value);
> +
> +    *((uint32_t *)&s->byte_shmem[offset]) =3D value & UINT32_MAX;
> +}
> +
> +static const struct MemoryRegionOps imx_mu_ops[] =3D {
> +    {
> +        .read =3D imx_mu_a_reg_read,
> +        .write =3D imx_mu_a_reg_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    },
> +    {
> +        .read =3D imx_mu_b_reg_read,
> +        .write =3D imx_mu_b_reg_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    },
> +    {
> +        .read =3D imx_mu_shmem_read,
> +        .write =3D imx_mu_shmem_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    },
> +};
> +
> +static void imx_mu_init(Object *obj)
> +{
> +    SysBusDevice *sbd =3D SYS_BUS_DEVICE(obj);
> +    IMXMUState *s =3D IMX_MU(obj);
> +    int i;
> +
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        memory_region_init(&s->iomem[i], obj, TYPE_IMX_MU, 0x1400);
> +        memory_region_init_io(&s->reg_mem[i], obj, &imx_mu_ops[i], s,
> +                              TYPE_IMX_MU, 0x1000);
> +        memory_region_init_io(&s->shmem[i], obj, &imx_mu_ops[2], s,
> +                              TYPE_IMX_MU, 0x400);
> +
> +        memory_region_add_subregion(&s->iomem[i], 0x0, &s->reg_mem[i]);
> +        memory_region_add_subregion(&s->iomem[i], 0x1000, &s->shmem[i]);
> +        sysbus_init_mmio(sbd, &s->iomem[i]);
> +    }
> +
> +    /* Setup irqs for both MU sides */
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        sysbus_init_irq(sbd, &s->irq[i]);
> +        sysbus_connect_irq(sbd, i, s->irq[i]);
> +    }
> +}
> +
> +static void imx_mu_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    dc->vmsd =3D &vmstate_imx_mu;
> +    device_class_set_legacy_reset(dc, imx_mu_reset_at_boot);
> +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> +    dc->desc =3D "i.MX series Messaging Unit";
> +}
> +
> +static const TypeInfo imx_mu_info =3D {
> +    .name           =3D TYPE_IMX_MU,
> +    .parent         =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size  =3D sizeof(IMXMUState),
> +    .instance_init  =3D imx_mu_init,
> +    .class_init     =3D imx_mu_class_init,
> +};
> +
> +static void imx_mu_register_types(void)
> +{
> +    type_register_static(&imx_mu_info);
> +}
> +
> +type_init(imx_mu_register_types)
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index f2dd6e8f4a..6e4061ff9b 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -77,6 +77,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true:=
 files('imx95_analog.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'=
))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_SRC', if_true: files('imx95_src.c'=
))
>  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
> +system_ss.add(when: 'CONFIG_IMX_MU', if_true: files('imx_mu.c'))
>  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
>  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.=
c'))
>  system_ss.add(when: 'CONFIG_MAX78000_GCR', if_true: files('max78000_gcr.=
c'))
> diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> index b95e119d81..1d843d143f 100644
> --- a/hw/misc/trace-events
> +++ b/hw/misc/trace-events
> @@ -320,6 +320,14 @@ imx95_src_mem_write(int mem, uint64_t offset, uint32=
_t value) "mem %d reg 0x%"PR
>  imx95_src_pwr_dom(int pd, const char *pwr) "Power Domain %d, %s"
>  imx95_src_pwr_cpu(int cpu, const char *pwr, uint64_t addr) "CPU %d, %s (=
addr 0x%"PRIx64")"
>
> +# imx_mu.c
> +imx_mu_reg_read(const char *side, uint64_t offset, uint32_t value) "side=
 %s offset: 0x%"PRIx64" value 0x%"PRIx32
> +imx_mu_reg_write(const char *side, uint64_t offset, uint64_t value) "sid=
e %s offset: 0x%"PRIx64" value 0x%"PRIx64
> +imx_mu_shmem_read(uint64_t offset, uint32_t value) "offset: 0x%"PRIx64" =
value 0x%"PRIx32
> +imx_mu_shmem_write(uint64_t offset, uint64_t value) "offset: 0x%"PRIx64"=
 value 0x%"PRIx64
> +imx_mu_irq_raise(const char *side) "Raising irq on side %s"
> +imx_mu_irq_lower(const char *side) "Lowering irq on side %s"
> +
>  # iotkit-sysinfo.c
>  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTK=
it SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
>  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoT=
Kit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> diff --git a/include/hw/misc/imx_mu.h b/include/hw/misc/imx_mu.h
> new file mode 100644
> index 0000000000..0286e3b925
> --- /dev/null
> +++ b/include/hw/misc/imx_mu.h
> @@ -0,0 +1,99 @@
> +/*
> + * i.MX Messaging Unit (Mailbox)
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX_MU_H
> +#define IMX_MU_H
> +
> +#include "hw/core/sysbus.h"
> +#include "chardev/char-fe.h"
> +#include "qom/object.h"
> +#include "qemu/fifo32.h"
> +
> +#define TYPE_IMX_MU "imx.mu"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMXMUState, IMX_MU)
> +
> +#define SHMEM_BYTES            (0x400)
> +#define SHMEM_PAYLOAD_BYTES    (0x400 - 7 * 4)
> +#define IMX_MU_xTR_MAX (4)
> +#define IMX_MU_xRR_MAX (4)
> +
> +#define IMX_MU_CCR0_NMI BIT(0)
> +#define IMX_MU_CSSR0_NMIC BIT(0)
> +
> +#define IMX_MU_CR_MUR   BIT(0)
> +#define IMX_MU_CR_MURIE BIT(1)
> +
> +#define IMX_MU_SR_MURS  BIT(0)
> +
> +#define IMX_MU_GCR_GIRn (0xf)
> +#define IMX_MU_GSR_GIRn (0xf)
> +
> +#define IMX_MU_TSR_TEn  (0xf)
> +#define IMX_MU_RSR_RFn  (0xf)
> +
> +enum imx_mu_xcr {
> +    IMX_MU_CR,
> +    IMX_MU_GIER,
> +    IMX_MU_GCR,
> +    IMX_MU_TCR,
> +    IMX_MU_RCR,
> +    IMX_MU_xCR_MAX
> +};
> +
> +enum imx_mu_xsr {
> +    IMX_MU_SR,
> +    IMX_MU_GSR,
> +    IMX_MU_TSR,
> +    IMX_MU_RSR,
> +    IMX_MU_xSR_MAX
> +};
> +
> +enum imx_mu_side {
> +    IMX_MU_SIDE_A,
> +    IMX_MU_SIDE_B,
> +    IMX_MU_N_SIDES
> +};
> +
> +struct IMXMUState {
> +    /*< private >*/
> +    SysBusDevice parent_obj;
> +
> +    /*< public >*/
> +
> +    /* Container memory */
> +    MemoryRegion iomem[IMX_MU_N_SIDES];
> +
> +    MemoryRegion reg_mem[IMX_MU_N_SIDES];
> +
> +    /* 0x1000 shared between MUA and MUB */
> +    MemoryRegion shmem[IMX_MU_N_SIDES];
> +
> +    struct mu_regs {
> +        uint32_t VER;
> +        uint32_t PAR;
> +        uint32_t CCR0;
> +        uint32_t CIER0;
> +        uint32_t CSSR0;
> +        uint32_t CSR0;
> +        uint32_t FCR;
> +        uint32_t FSR;
> +        uint32_t xTR[IMX_MU_xTR_MAX];
> +        uint32_t xRR[IMX_MU_xRR_MAX];
> +        uint32_t xSR[IMX_MU_xSR_MAX];
> +        uint32_t xCR[IMX_MU_xCR_MAX];
> +        uint32_t xBUF;
> +    } regs[IMX_MU_N_SIDES];
> +
> +    uint8_t byte_shmem[SHMEM_BYTES];
> +
> +    qemu_irq irq[IMX_MU_N_SIDES];
> +};
> +
> +#endif
> --
> 2.53.0
>
>

