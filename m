Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2518B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8/VLy6L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyhu-0002RH-Hg; Fri, 11 Dec 2026 06:22:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbyhs-0002QO-Ho
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:22:32 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbyhp-0001Ae-VI
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:22:32 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so88790266b.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 03:22:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988148; cv=none;
 d=google.com; s=arc-20260327;
 b=nyb3bqUSpBVItkvrJozzJkVyE0qjoFqUhQNgA/wMS2ENkbkkXcKRu9Dn/0sGyfAsdB
 OCR3hs6N2ExRS6jz8ZkpmQRPW2CKlXe61KEhDTtSpkPmj4FoMsFBg7IT1kxP6biOwevH
 V3JDFW01quR7xEdST/klUhq9ulnsLFKztCfAzZ5kpLifALI8aycf3nAcKn+SfTJZepWz
 N5p3abkRkdi26x0PFEFITUVGeU2+iBFxb88ztm11zteZAzTAwsFoPWSoY3+tsLbYn2ZJ
 oayrO69wU4E21IZLcvc8EZsiHiVyYF0BOS4fTSC/vhjQBEUlB6xnwIW4TZQSxrSexXtU
 qhSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1IxzaHbot5Tv3Q4GgvrEFC9yRHLI5XEw3kTO8BKufcU=;
 fh=YG7JxH9kpgpp08Hjbt7dTZKdMofVQ9KdGZnlcU+qqW0=;
 b=KAH7EpXNtaFD31Lw6fhxa0WtMDxiuXbqMxTUR2qHHTpcbZmH/Lm7rr4IYUr+V45Sm8
 pDzWasXhWsLLifq1IiCRfWGjpQfL2d7dKaBBXnBeXMjxYT6kAN/Rxr4o9qzpPJxze01S
 sIKmRioyFpts0YK4zxdpz/w8GrEesTGpqF653uyg5/Su13BqPe3vgfVQWP2Zr2u1jN/E
 fJACtUNoOhYD3Aq41Hmh6p/ptH5br38K1Cb5xPncv4H/YFY1uLL8xhj4WUXayhxQmC3G
 xKq5QCyvUDVqqa+urPzw3G96NPyGftbOC0C7LGhOKC1Zb6TOJRT4PaBlcLOaGelfBJdF
 hp+g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796988148; x=1797592948; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1IxzaHbot5Tv3Q4GgvrEFC9yRHLI5XEw3kTO8BKufcU=;
 b=u8/VLy6LroMmi/9g5JahulwKelG03fgyOtC9nMYlxlJSsprFYCcHAAezuLzsIRSDlk
 nM6QfLzArOB8HuxhX5k3LiI8bYmUYtHefXLOZgQAQ282jkYoEeLaGLRUxRmyjimTjFH5
 y+RAjKQfdOOMV0QRHMQOC9N0qJIR7e7V6AenqU2fwsXB9BV4p9xxFNH+Ls+EW9y4rFF+
 RezHCbBdf5atR6fRupXNB/GU1hQS+DArElCM23056AJAU/phkQ6RXtzSFYfoYCW0THw5
 DgZwZG5kK5YnCnl+rD0GYoNsvKedkS4ChYsajiw2F+0CxwqGT9mQ0ehx4ketlD2MdQYT
 +Isg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796988148; x=1797592948;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1IxzaHbot5Tv3Q4GgvrEFC9yRHLI5XEw3kTO8BKufcU=;
 b=XgJ29FwFynTckjLr+O0zxG/J4S35ZZITUFKt8JBFY7IZrIJtOnh2MbvitcCThPW8Dt
 4HT7x8qBJ5BHoUQE7zJS81fiUr/ohVjL+3iwrTyV6JRIrQfFnnUOghTPdeq+nMgcR0/F
 Tz++cUNNnMpDc2gtSX8YN3gdPZTqCMUxMoX0Q53OqHzgX4Dcxzs5piSK/Ny2ZorvCv5I
 nb6bwQsUaT+0G8wFDmmbcFZByke3aIoO+xRiL9F8JqTv4wHw2uyNtv//3+KAqwzyE5ZP
 v9kFNAyHxT+1ZpxBABWTsV9vvonsEJSr83pF4+r/5rgTeETmdopNWC9X9fZLhD6lZwSw
 v5Pg==
X-Gm-Message-State: AB4q+uGK4V5dUZMvgKO/Fbi2piIknholVbO3k6KqvYV9RnOPF/SCatwz
 EKcLdjWP4QTyQV2CkwsMkClCO3mavy/fvtGwNXNgii8o/821Xw5SpOp3DZvMqIEa8uXXWhYPn4f
 BgNi/ImPzOjEasS65oVVCh8FFQGCJ/YA=
X-Gm-Gg: AZFdTZfUamoL2EBxm9cNEeOCVJflb2yzxX/5vo/0YXE+t8W7t4gofF4YbAfZoB8OrYR
 41hnZ9pTi1OPzZpl1LV3WVJhCv5bFLiBkXeZS6e7V1a6ObjrtKhK8/v11fCIhA6s2TuAYHYSvug
 7AZ6RE1Fbe3mqGZmS8cT8orRUDLUjZZjAHWwn8P3m2anHNPlcb8OjnsncCg4OXnWXvMK8Nt05+h
 QCTVsCbCUvJjkSfYbJTzACDmitvT5iBpuajlKlMkQQLKcqSvMXIQF/jQYJ0ZKBe8FiG6LiALSlk
 NCbG52EUD2CyKog0iLlSfgX7u3+TNliyPRGemNqbhs0xhz2+peLi8AcKMbElfhYY/YCIKbdH+N6
 yW5BXf5QjrT6zqtLW+9LA5B080h/o4Kh9TCR+tamRdiooP8kAqbi/mchmjA0O9C5gcauMq6g7JC
 RaTIMer5GpywNKT2RZYIbybhuXbSE2n4WKc/ymGmvshFHuKLk9tZqUqg==
X-Received: by 2002:a17:907:961c:b0:c51:24eb:e5ed with SMTP id
 a640c23a62f3a-c55d14126c6mr141697966b.42.1796988148060; Fri, 11 Dec 2026
 03:22:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-7-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-7-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 05:22:14 -0600
X-Gm-Features: Aa3M54p8WbOCVcKq6SaEzZyvTSGKZO0Y_5tcP9EpYTcA6zKb-Sf3kDL6z565CuI
Message-ID: <CAHDi9topUoahKgDOk=PrFhR63C7=4m5XvQU8gu5xKZ7JtGd8+Q@mail.gmail.com>
Subject: Re: [PATCH 6/9] hw/watchdog: Add i.MX LP WDOG implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x632.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In imx_lpwdt_shadow_write() (lines 82-86), shadow_regs is declared as a
local static struct. Since the SoC instantiates multiple LPWDT
controllers, concurrent reconfiguration across instances will clobber
each other's pending shadow values. These fields should live in
IMXLpWdtState instead.

vmstate_imx_lpwdt serializes cs, cnt, toval, win, and timer, but omits
s->writable (as well as the shadow registers once moved into
IMXLpWdtState), losing configuration state across migration.

imx_lpwdt_interrupt() asserts qemu_set_irq(s->irq, 1), but neither
clearing IMX_LPWDT_CS_FLG nor resetting the device ever calls
qemu_set_irq(s->irq, 0), leaving the IRQ line stuck asserted.

And can switch from device_class_set_legacy_reset() to ResettableClass
(rc->phases.hold).

El vie, 11 dic 2026 a la(s) 1:48=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The lpwdt module is used in some i.MX platforms, such as the 91,
> 93 and 95. This implementation supports setting up the watchdog
> and the possibility of reconfiguration. Reconfiguration is done
> by unlocking it and writing all the needed registers. The watchdog
> automatically locks after reconfiguration. For now, the WINDOW
> option is not supported.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/watchdog/Kconfig              |   4 +
>  hw/watchdog/imx_lpwdog.c         | 292 +++++++++++++++++++++++++++++++
>  hw/watchdog/meson.build          |   1 +
>  hw/watchdog/trace-events         |   5 +
>  include/hw/watchdog/imx_lpwdog.h |  74 ++++++++
>  5 files changed, 376 insertions(+)
>  create mode 100644 hw/watchdog/imx_lpwdog.c
>  create mode 100644 include/hw/watchdog/imx_lpwdog.h
>
> diff --git a/hw/watchdog/Kconfig b/hw/watchdog/Kconfig
> index 55f77c5c84..30a17c4e6b 100644
> --- a/hw/watchdog/Kconfig
> +++ b/hw/watchdog/Kconfig
> @@ -22,6 +22,10 @@ config K230_WDT
>      bool
>      select PTIMER
>
> +config IMX_LPWDT
> +    bool
> +    select PTIMER
> +
>  config WDT_SBSA
>      bool
>
> diff --git a/hw/watchdog/imx_lpwdog.c b/hw/watchdog/imx_lpwdog.c
> new file mode 100644
> index 0000000000..7c9dbcc7c8
> --- /dev/null
> +++ b/hw/watchdog/imx_lpwdog.c
> @@ -0,0 +1,292 @@
> +/*
> + * i.MX LPWatchdog block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/watchdog/wdt_imx2.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/bitops.h"
> +#include "qemu/module.h"
> +#include "system/watchdog.h"
> +#include "system/reset.h"
> +#include "migration/vmstate.h"
> +#include "hw/core/qdev-properties.h"
> +
> +#include "hw/watchdog/imx_lpwdog.h"
> +#include "trace.h"
> +
> +static bool imx_lpwdt_is_configured(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (!(s->cs & IMX_LPWDT_CS_WIN)) {
> +        /* Clear WIN bit because WIN is not enabled anyway */
> +        s->writable &=3D ~BIT(3);
> +    }
> +
> +    return (s->writable =3D=3D IMX_LPWDT_CONFIGURED);
> +}
> +
> +static void imx_lpwdt_update_timer(IMXLpWdtState *s, bool start)
> +{
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_stop(s->timer);
> +
> +    if (start) {
> +        ptimer_set_limit(s->timer, s->toval, 1);
> +        ptimer_run(s->timer, 1);
> +    }
> +
> +    ptimer_transaction_commit(s->timer);
> +}
> +
> +static void imx_lpwdt_lock(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("LOCK");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cs &=3D ~IMX_LPWDT_CS_UL;
> +}
> +
> +static void imx_lpwdt_unlock(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("UNLOCK");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cs |=3D IMX_LPWDT_CS_UL;
> +    s->cs &=3D ~IMX_LPWDT_CS_RCS;
> +
> +    if (s->cs & IMX_LPWDT_CS_UPDATE) {
> +        s->writable =3D IMX_LPWDT_WRITABLE;
> +    }
> +}
> +
> +static void imx_lpwdt_refresh(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("REFRESH");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cnt =3D 0;
> +
> +    imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
> +}
> +
> +static void imx_lpwdt_shadow_write(void *opaque, hwaddr addr,
> +                                   uint32_t value)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    static struct {
> +        uint32_t cs;
> +        uint32_t toval;
> +        uint32_t win;
> +    } shadow_regs;
> +
> +    /* The WDOG is not writable */
> +    if (imx_lpwdt_is_configured(opaque)) {
> +        return;
> +    }
> +
> +    switch (addr) {
> +    case IMX_LPWDT_CS:
> +        shadow_regs.cs =3D value;
> +        break;
> +    case IMX_LPWDT_TOVAL:
> +        shadow_regs.toval =3D value;
> +        break;
> +    case IMX_LPWDT_WIN:
> +        shadow_regs.win =3D value;
> +        break;
> +    default:
> +        return;
> +    }
> +
> +    /* Clear bit corresponding to the written register */
> +    s->writable &=3D ~BIT(addr >> 2);
> +
> +    /* Write final configuration */
> +    if (imx_lpwdt_is_configured(opaque)) {
> +        s->cs =3D shadow_regs.cs;
> +        s->toval =3D shadow_regs.toval;
> +        s->win =3D (s->cs & IMX_LPWDT_CS_WIN) ? shadow_regs.win : s->win=
;
> +
> +        imx_lpwdt_lock(opaque);
> +
> +        /* Indicate that the watchdog reconfiguration was successful */
> +        s->cs |=3D IMX_LPWDT_CS_RCS;
> +
> +        trace_imx_lpwdt_msg("CONFIG SUCCESS");
> +
> +        imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
> +    }
> +}
> +
> +static void imx_lpwdt_legacy_reset(DeviceState *dev)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(dev);
> +    trace_imx_lpwdt_msg("RESET");
> +
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_stop(s->timer);
> +    ptimer_transaction_commit(s->timer);
> +
> +    s->writable =3D IMX_LPWDT_WRITABLE;
> +    s->cs =3D 0x00002900;
> +    s->cnt =3D 0;
> +    s->toval =3D BIT(10);
> +    s->win =3D 0;
> +}
> +
> +static void imx_lpwdt_interrupt(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (s->cs & IMX_LPWDT_CS_INT) {
> +        s->cs |=3D IMX_LPWDT_CS_FLG;
> +        trace_imx_lpwdt_msg("INTERRUPT");
> +        qemu_set_irq(s->irq, 1);
> +    }
> +}
> +
> +static void imx_lpwdt_expired(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (s->cs & IMX_LPWDT_CS_EN) {
> +        imx_lpwdt_interrupt(opaque);
> +    }
> +}
> +
> +static uint64_t imx_lpwdt_read(void *opaque, hwaddr addr, unsigned int s=
ize)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    uint32_t value =3D 0;
> +
> +    switch (addr) {
> +    case IMX_LPWDT_CS:
> +        value =3D s->cs;
> +        break;
> +    case IMX_LPWDT_CNT:
> +        value =3D s->cnt =3D ptimer_get_count(s->timer);
> +        break;
> +    case IMX_LPWDT_TOVAL:
> +        value =3D s->toval;
> +        break;
> +    case IMX_LPWDT_WIN:
> +        value =3D s->win;
> +        break;
> +    }
> +
> +    trace_imx_lpwdt_read(addr, value);
> +    return value;
> +}
> +
> +static void imx_lpwdt_write(void *opaque, hwaddr addr,
> +                            uint64_t value, unsigned int size)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    trace_imx_lpwdt_write(addr, value);
> +
> +    if (addr =3D=3D IMX_LPWDT_CNT) {
> +        s->cnt =3D value;
> +
> +        if (s->cnt =3D=3D IMX_LPWDT_REFRESH_KEY) {
> +            imx_lpwdt_refresh(opaque);
> +        }
> +
> +        if (s->cnt =3D=3D IMX_LPWDT_UNLOCK_KEY) {
> +            imx_lpwdt_unlock(opaque);
> +        }
> +
> +        return;
> +    }
> +
> +    if (!(s->cs & IMX_LPWDT_CS_UL)) {
> +        return;
> +    }
> +
> +    imx_lpwdt_shadow_write(opaque, addr, value);
> +}
> +
> +static const MemoryRegionOps imx_lpwdt_ops =3D {
> +    .read  =3D imx_lpwdt_read,
> +    .write =3D imx_lpwdt_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .impl =3D {
> +        /*
> +         * Our device would not work correctly if the guest was doing
> +         * unaligned access. This might not be a limitation on the
> +         * real device but in practice there is no reason for a guest
> +         * to access this device unaligned.
> +         */
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +        .unaligned =3D false,
> +    },
> +};
> +
> +static const VMStateDescription vmstate_imx_lpwdt =3D {
> +    .name =3D TYPE_IMX_LPWDT,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32(cs, IMXLpWdtState),
> +        VMSTATE_UINT32(cnt, IMXLpWdtState),
> +        VMSTATE_UINT32(toval, IMXLpWdtState),
> +        VMSTATE_UINT32(win, IMXLpWdtState),
> +
> +        VMSTATE_PTIMER(timer, IMXLpWdtState),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
> +static void imx_lpwdt_realize(DeviceState *dev, Error **errp)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(dev);
> +    SysBusDevice *sbd =3D SYS_BUS_DEVICE(dev);
> +
> +    memory_region_init_io(&s->mmio, OBJECT(dev),
> +                          &imx_lpwdt_ops, s,
> +                          TYPE_IMX_LPWDT,
> +                          IMX_LPWDT_MMIO_SIZE);
> +    sysbus_init_mmio(sbd, &s->mmio);
> +    sysbus_init_irq(sbd, &s->irq);
> +
> +    s->timer =3D ptimer_init(imx_lpwdt_expired, s,
> +                           PTIMER_POLICY_TRIGGER_ONLY_ON_DECREMENT |
> +                           PTIMER_POLICY_NO_COUNTER_ROUND_DOWN);
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_set_freq(s->timer,  s->freq_khz * 1000);
> +    ptimer_set_limit(s->timer, UINT16_MAX, 1);
> +    ptimer_transaction_commit(s->timer);
> +}
> +
> +static const Property imx_lpwdt_properties[] =3D {
> +    DEFINE_PROP_UINT8("freq-khz", IMXLpWdtState, freq_khz, 32),
> +};
> +
> +static void imx_lpwdt_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    dc->realize =3D imx_lpwdt_realize;
> +    device_class_set_legacy_reset(dc, imx_lpwdt_legacy_reset);
> +    device_class_set_props(dc, imx_lpwdt_properties);
> +    dc->vmsd =3D &vmstate_imx_lpwdt;
> +    dc->desc =3D "i.MX LP Watchdog timer";
> +    set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
> +}
> +
> +static const TypeInfo imx_lpwdt_info =3D {
> +    .name          =3D TYPE_IMX_LPWDT,
> +    .parent        =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size =3D sizeof(IMXLpWdtState),
> +    .class_init    =3D imx_lpwdt_class_init,
> +};
> +
> +static void imx_lpwdt_register_type(void)
> +{
> +    type_register_static(&imx_lpwdt_info);
> +}
> +type_init(imx_lpwdt_register_type)
> diff --git a/hw/watchdog/meson.build b/hw/watchdog/meson.build
> index 5edae65a36..a71dd4b455 100644
> --- a/hw/watchdog/meson.build
> +++ b/hw/watchdog/meson.build
> @@ -7,5 +7,6 @@ system_ss.add(when: 'CONFIG_WDT_DIAG288', if_true: files(=
'wdt_diag288.c'))
>  system_ss.add(when: 'CONFIG_ASPEED_SOC', if_true: files('wdt_aspeed.c'))
>  system_ss.add(when: 'CONFIG_WDT_IMX2', if_true: files('wdt_imx2.c'))
>  system_ss.add(when: 'CONFIG_K230_WDT', if_true: files('k230_wdt.c'))
> +system_ss.add(when: 'CONFIG_IMX_LPWDT', if_true: files('imx_lpwdog.c'))
>  system_ss.add(when: 'CONFIG_WDT_SBSA', if_true: files('sbsa_gwdt.c'))
>  specific_ss.add(when: 'CONFIG_PSERIES', if_true: files('spapr_watchdog.c=
'))
> diff --git a/hw/watchdog/trace-events b/hw/watchdog/trace-events
> index 5963943d5d..f6b332c921 100644
> --- a/hw/watchdog/trace-events
> +++ b/hw/watchdog/trace-events
> @@ -23,6 +23,11 @@ imx2_wdt_write(const char *qom_path, uint32_t addr, ui=
nt16_t data) "%s: [0x%" PR
>  imx2_wdt_interrupt(const char *qom_path) "%s"
>  imx2_wdt_expired(const char *qom_path) "%s"
>
> +# imx_lpwdog.c
> +imx_lpwdt_msg(const char *func)    "%s"
> +imx_lpwdt_read(uint64_t addr, uint32_t value) "addr 0x%"PRIx64" value 0x=
%"PRIx32
> +imx_lpwdt_write(uint64_t addr, uint64_t value) "addr 0x%"PRIx64" value 0=
x%"PRIx64
> +
>  # spapr_watchdog.c
>  spapr_watchdog_start(uint64_t flags, uint64_t num, uint64_t timeout) "Fl=
ags 0x%" PRIx64 " num=3D%" PRId64 " %" PRIu64 "ms"
>  spapr_watchdog_stop(uint64_t num, uint64_t ret) "num=3D%" PRIu64 " ret=
=3D%" PRId64
> diff --git a/include/hw/watchdog/imx_lpwdog.h b/include/hw/watchdog/imx_l=
pwdog.h
> new file mode 100644
> index 0000000000..5852f1b609
> --- /dev/null
> +++ b/include/hw/watchdog/imx_lpwdog.h
> @@ -0,0 +1,74 @@
> +/*
> + * i.MX LPWatchdog block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/watchdog/wdt_imx2.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX_LPWDT_H
> +#define IMX_LPWDT_H
> +
> +#include "qemu/bitops.h"
> +#include "hw/core/sysbus.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/ptimer.h"
> +#include "qom/object.h"
> +
> +#define TYPE_IMX_LPWDT "imx.lpwdt"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMXLpWdtState, IMX_LPWDT)
> +
> +enum IMXLpWdtRegisters {
> +    IMX_LPWDT_CS  =3D 0x0,   /* Control and Status */
> +    IMX_LPWDT_CNT  =3D 0x4,  /* Counter */
> +    IMX_LPWDT_TOVAL =3D 0x8, /* Timeout Value */
> +    IMX_LPWDT_WIN =3D 0xC,   /* Watchdog Window */
> +};
> +
> +#define IMX_LPWDT_MMIO_SIZE 0x10
> +
> +/* Control Register definitions */
> +#define IMX_LPWDT_CS_STOP        BIT(0)                 /* STOP Enable *=
/
> +#define IMX_LPWDT_CS_WAIT        BIT(1)                 /* WAIT Enable *=
/
> +#define IMX_LPWDT_CS_DEBUG       BIT(2)                 /* Debug Enable =
*/
> +#define IMX_LPWDT_CS_TEST        (BIT(3) | BIT(4))      /* Test */
> +#define IMX_LPWDT_CS_UPDATE      BIT(5)                 /* Updates Allow=
ed */
> +#define IMX_LPWDT_CS_INT         BIT(6)                 /* Interrupt */
> +#define IMX_LPWDT_CS_EN          BIT(7)                 /* WDOG Enable *=
/
> +#define IMX_LPWDT_CS_CLK         (BIT(8) | BIT(9))      /* Clock */
> +#define IMX_LPWDT_CS_RCS         BIT(10)                /* Reconfig Succ=
ess */
> +#define IMX_LPWDT_CS_UL          BIT(11)                /* Unlock Status=
 */
> +#define IMX_LPWDT_CS_PRES        BIT(12)                /* Prescaler */
> +#define IMX_LPWDT_CS_32EN        BIT(13)                /* 32-bit */
> +#define IMX_LPWDT_CS_FLG         BIT(14)                /* Interrupt occ=
urred */
> +#define IMX_LPWDT_CS_WIN         BIT(15)                /* Window mode e=
nable */
> +
> +#define IMX_LPWDT_REFRESH_KEY    (0xB480A602)
> +#define IMX_LPWDT_UNLOCK_KEY     (0xD928C520)
> +
> +#define IMX_LPWDT_WRITABLE      (BIT(0) | BIT(2) | BIT(3))
> +#define IMX_LPWDT_CONFIGURED    (0x0)
> +
> +struct IMXLpWdtState {
> +    /* <private> */
> +    SysBusDevice parent_obj;
> +
> +    /*< public >*/
> +    MemoryRegion mmio;
> +    qemu_irq irq;
> +
> +    struct ptimer_state *timer;
> +    uint8_t freq_khz;
> +
> +    uint8_t writable;
> +    uint32_t cs;
> +    uint32_t cnt;
> +    uint32_t toval;
> +    uint32_t win;
> +};
> +
> +#endif /* IMX_LPWDT_H */
> --
> 2.53.0
>
>

