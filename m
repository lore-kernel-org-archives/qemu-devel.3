Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2E0606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTo5/Oqv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeR7S-0007Bw-Th; Fri, 18 Dec 2026 01:07:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeR7M-0007BR-Bd
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 01:07:01 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeR7D-0007Ej-R1
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 01:06:53 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c559930c761so223954266b.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 22:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797574009; cv=none;
 d=google.com; s=arc-20260327;
 b=QTReBqsjj5ekr+nyb9/rx518PM/q1YLYroV64C7VdzxMQYZn+R9QxJLgenpVYtEvMJ
 /LsDse4nDg0p2vUnCkGEH28VoL/ESc9cwFJ0YpGcdgMODxivw1Mt17R2p8fiyAcOWLbb
 Xsw3Ca+KkS7jxegXTAzudvmSeGMDXzMQEc3R5VRQXU08PJjpoGxpkQH+xd5xAmIg7U+n
 LUNZGLRHLDfJkJSeZbiTdLUlS8LAX75jw4skHbcpATkNKjoiVKGwkyOJXlKOzjXruYL9
 4BikJ48v1hU/GSe8cd1p3D3bwazoKiO39q/h1uiiZVsUyUUq+SS6JtqILybqDh7xjYiQ
 kV2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=upfJAlsMSai1ESXdBy6FKcWhPiP3wUgoGg4Lq1H2J1U=;
 fh=D7Hlhh1d0u3xf6pSHuOk9Q+FzSjIoQFFGTrWGJOVVc0=;
 b=ZYzVF6UBwGOMhFsJnzulE9JS3VsO2XX3c7urfTH1Idodbnt4MQTE2NTjaJvn1Gu6LS
 YzQivrdpbV8xNukRqIbd9S1dVhdnXkjgQ3SiWTiF0h8IRcMCWbdwNPQ79dfZE5YoR5ho
 h1LjH8HjAF0l2dC490C6XX7IonEqRfw3QLaFfPbrpwWlnykoJw6W5wxfdEZlR6316md2
 F+VN17bPwXLitmXuEK6S9RKnT7b9+Lph+skBnwk4U9bAcDl/DNEjqcQgHeCChVmCQ5KV
 7xfYNuBQ8oMZ5bln6efncagfmKCodCmivd0quh5X96LJvTQ8foX5X0iPfBV2p3wJ8dWM
 lm3g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797574009; x=1798178809; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=upfJAlsMSai1ESXdBy6FKcWhPiP3wUgoGg4Lq1H2J1U=;
 b=VTo5/OqvWbLyv4iaaFbddg+ub/GBH8DO3q9pot8PtvmyAO5ajnuJxywkCimBO3kKO/
 UPe2j8LcFsJxFhpNtGtCCb2IpMGhLbOqWIKkEicOEPwejn6XNcJSDKjdSOy5yrTmPVzk
 ra6Ipf8cRNUXFtpu8pT78TdgbYGCjmFSHe/8550G7QFhf045UKmgqcFN6rHlVkszYd90
 IkT4D6EnEp7rKH43Fsq0Z6zpjrMES6g7onZaeY2HxVYE69OP/7x+tbs4ERUYOXhJzl7m
 tON3Q2YzP9DzQrkJ19+3tFPq0wLezs+mgdA52wVxuKqMmuGhJY0LMYmpK4xc7qfAl6W0
 UYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797574009; x=1798178809;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=upfJAlsMSai1ESXdBy6FKcWhPiP3wUgoGg4Lq1H2J1U=;
 b=t6TYH2bDIRnbaDyo568toT7Q38ieXuwmQwDxB3jc1PHFtxscpFfoL26NOuXopqDvwN
 BSGQBL79dNJyR87rA45l8/9N3F8aN7ymOjYZy4W2FfYY4W7dtEDk3SEmF7dEuPGnPvsP
 edZf88vfXRwdDwg+PnUiT1JsylmKS5Bt6Fx50kEiXxf+lC5D/HnM//Lh+HpWX5vTFVne
 3LV8QdenX9Y9ygo03mEHg9hsU4J2390uak0HvqZIlwIla1WayI286ziyZHP2CZWZMXwq
 styxliEWwcsuEioTDg7laHTaRhQd5ImufYvzoMOFBg70VouTO9sfpcm+rIm2/aoC9jiy
 SBlQ==
X-Gm-Message-State: AB4q+uFtdt3BkG1/+ykU5Ps+gj712HtLVjXqdg0KMJTXlZ/s2+gtRNUe
 eUayndR1dEtYm3TRRddKtkVCPGVHu7RSZx8RyrZ6DVPZOjxR49/ChyGPfmfYiwusXQODeWass5O
 zgKdntcJwZHsNpOL/q1qnAHrwILj/HXE=
X-Gm-Gg: AZFdTZcXORkvMHW8BdNhIMqn5OhmhoWICDc9e6v2GA7FAq5I2797URG/rc+qmsWvc/O
 xi2a5k7FP4V9kClVgpX21nMuZguMM9WNlVeDbTz3DNH5MxN82GyaM77TpgbVN810eAVhlA9X6TD
 2Z2LnmlOySO1xobo8yVJ6iV/ooJkqjmwfHws812CAhpbEh/O9A6qMPQWvofou9Qig/GesQf1qCf
 FyqFnwOQ8U1wx7EVSIxjDchqsNEVrYDfOQVJ6IDk5N/ZQ60GxMY5PNSxlHSM5JKEJiXMszpbebZ
 EjNCva4ChOwtKp7AlUQzX0+QThNRmdhGJewaJu5Sp91rLcrarLtKGM30FI72FN/0IslTpVZhR9h
 2wUhWWPtqqyhQC6iNQ9Qm1nuNyCSAeRxwuS2XlB6gVUE0ggGAoEOMMYDD1dFNDKTCOhuLVIFuLm
 e5guZJY4Ogp3OtJWPW93DlVK0cDzTSR1o=
X-Received: by 2002:a17:907:7291:b0:c56:91bb:ddfd with SMTP id
 a640c23a62f3a-c56a3581d28mr248183066b.11.1797574008675; Thu, 17 Dec 2026
 22:06:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
In-Reply-To: <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 00:06:33 -0600
X-Gm-Features: Aa3M54puHdSJH-wIUzMIUAzE5Sdtz7g5ARlTPRPuYfRUcV5oERT8ZZ0GY9rytP4
Message-ID: <CAHDi9tobR0avf8413gnffHxTr5YDmy2vi+k61Ve4oswBEhB7kw@mail.gmail.com>
Subject: Re: [PATCH 01/12] hw/misc: add the QUP wrapper device
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 philmd@oss.qualcomm.com, Laurent Vivier <lvivier@redhat.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

qup_wrapper_ops sets .valid =3D { .min_access_size =3D 1, .max_access_size =
=3D 4 }
with .impl =3D { .min_access_size =3D 4, .max_access_size =3D 4 }, while
qup_wrapper_read() switches directly on offset and only matches
REG_QUPV3_HW_VER (0x4).
Sub word reads inside 0x4..0x7 still reach qup_wrapper_read() with the
unaligned offset, so they fall through to default and return 0 instead
of the corresponding slice of hw_version:
$ printf 'readl 0x1000a004\nreadb 0x1000a007\nreadw 0x1000a006\n' |
./qemu-system-hexagon -machine virt -display none -d unimp -qtest stdio
[I 0.000000] OPENED
[R +0.068100] readl 0x1000a004
[S +0.068182] OK 0x0000000030100000
OK 0x0000000030100000
[R +0.068225] readb 0x1000a007
qup-wrapper: read from unknown offset 0x7
[S +0.068290] OK 0x0000000000000000
OK 0x0000000000000000
[R +0.068326] readw 0x1000a006
qup-wrapper: read from unknown offset 0x6
[S +0.068371] OK 0x0000000000000000
OK 0x0000000000000000
[I +0.068483] CLOSED
If the wrapper only supports 32-bit accesses (like qup_ops in patch 2),
setting .valid.min_access_size =3D 4 would match that. Otherwise, decoding
the aligned offset and shifting by the byte lane fixes sub-word reads:
switch (offset & ~3ULL) {
case REG_QUPV3_HW_VER:
value =3D s->hw_version >> ((offset & 3ULL) * 8);
break;
With that change locally:
$ printf 'readl 0x1000a004\nreadw 0x1000a006\nreadb 0x1000a007\n' |
./build/qemu-system-hexagon -machine virt -display none -d unimp -qtest std=
io
[I 0.000000] OPENED
[R +0.045337] readl 0x1000a004
[S +0.045396] OK 0x0000000030100000
OK 0x0000000030100000
[R +0.045421] readw 0x1000a006
[S +0.045437] OK 0x0000000000003010
OK 0x0000000000003010
[R +0.045462] readb 0x1000a007
[S +0.045483] OK 0x0000000000000030
OK 0x0000000000000030
[I +0.045542] CLOSED

Thanks,
Alejandro

El jue, 17 dic 2026 a la(s) 8:30=E2=80=AFp.m., Brian Cain
(brian.cain@oss.qualcomm.com) escribi=C3=B3:
>
> The Linux qcom_geni_serial driver expects a GENI UART to be a child of
> a QUP wrapper.
>
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  MAINTAINERS                   |  2 +
>  include/hw/misc/qup-wrapper.h | 27 ++++++++++++
>  hw/misc/qup-wrapper.c         | 81 +++++++++++++++++++++++++++++++++++
>  hw/misc/Kconfig               |  3 ++
>  hw/misc/meson.build           |  3 ++
>  5 files changed, 116 insertions(+)
>  create mode 100644 include/hw/misc/qup-wrapper.h
>  create mode 100644 hw/misc/qup-wrapper.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e35c8d865a0..cd711bc6abf 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1388,8 +1388,10 @@ R: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm=
.com>
>  S: Supported
>  F: hw/hexagon/
>  F: hw/misc/qcom-qdsp6ss-clk.c
> +F: hw/misc/qup-wrapper.c
>  F: include/hw/hexagon/
>  F: include/hw/misc/qcom-qdsp6ss-clk.h
> +F: include/hw/misc/qup-wrapper.h
>  F: configs/devices/hexagon-softmmu/default.mak
>  F: docs/system/hexagon/
>  F: tests/functional/hexagon/
> diff --git a/include/hw/misc/qup-wrapper.h b/include/hw/misc/qup-wrapper.=
h
> new file mode 100644
> index 00000000000..6180092b799
> --- /dev/null
> +++ b/include/hw/misc/qup-wrapper.h
> @@ -0,0 +1,27 @@
> +/*
> + * QUP wrapper (GENI SE QUP) device
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef HW_MISC_QUP_WRAPPER_H
> +#define HW_MISC_QUP_WRAPPER_H
> +
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +
> +#define TYPE_QUP_WRAPPER "qup-wrapper"
> +OBJECT_DECLARE_SIMPLE_TYPE(QupWrapperState, QUP_WRAPPER)
> +
> +#define QUP_WRAPPER_MMIO_SIZE 0x6000
> +
> +struct QupWrapperState {
> +    SysBusDevice parent_obj;
> +
> +    MemoryRegion iomem;
> +
> +    uint32_t hw_version;
> +};
> +
> +#endif /* HW_MISC_QUP_WRAPPER_H */
> diff --git a/hw/misc/qup-wrapper.c b/hw/misc/qup-wrapper.c
> new file mode 100644
> index 00000000000..c53e9a9ec1a
> --- /dev/null
> +++ b/hw/misc/qup-wrapper.c
> @@ -0,0 +1,81 @@
> +/*
> + * QUP wrapper device
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/misc/qup-wrapper.h"
> +#include "qemu/log.h"
> +
> +#define REG_QUPV3_HW_VER 0x4
> +
> +OBJECT_DEFINE_SIMPLE_TYPE(QupWrapperState, qup_wrapper, QUP_WRAPPER,
> +                          SYS_BUS_DEVICE)
> +
> +static uint64_t qup_wrapper_read(void *opaque, hwaddr offset, unsigned s=
ize)
> +{
> +    QupWrapperState *s =3D QUP_WRAPPER(opaque);
> +    uint64_t value =3D 0;
> +
> +    switch (offset) {
> +    case REG_QUPV3_HW_VER:
> +        value =3D s->hw_version;
> +        break;
> +    default:
> +        qemu_log_mask(LOG_UNIMP, "qup-wrapper: read from unknown offset =
0x%"
> +                      HWADDR_PRIx "\n", offset);
> +        break;
> +    }
> +
> +    return value;
> +}
> +
> +static void qup_wrapper_write(void *opaque, hwaddr offset, uint64_t valu=
e,
> +                              unsigned size)
> +{
> +    qemu_log_mask(LOG_UNIMP, "qup-wrapper: write to offset 0x%"
> +                  HWADDR_PRIx " value 0x%" PRIx64 "\n", offset, value);
> +}
> +
> +static const MemoryRegionOps qup_wrapper_ops =3D {
> +    .read =3D qup_wrapper_read,
> +    .write =3D qup_wrapper_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .valid =3D {
> +        .min_access_size =3D 1,
> +        .max_access_size =3D 4,
> +    },
> +    .impl =3D {
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +    },
> +};
> +
> +static void qup_wrapper_init(Object *obj)
> +{
> +    QupWrapperState *s =3D QUP_WRAPPER(obj);
> +
> +    memory_region_init_io(&s->iomem, obj, &qup_wrapper_ops, s,
> +                          TYPE_QUP_WRAPPER, QUP_WRAPPER_MMIO_SIZE);
> +    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->iomem);
> +}
> +
> +static const Property qup_wrapper_properties[] =3D {
> +    DEFINE_PROP_UINT32("hw-version", QupWrapperState, hw_version,
> +                       0x30100000),
> +};
> +
> +static void qup_wrapper_finalize(Object *obj)
> +{
> +}
> +
> +static void qup_wrapper_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    device_class_set_props(dc, qup_wrapper_properties);
> +    dc->desc =3D "Qualcomm QUP wrapper";
> +}
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index 685b7ff1e7a..5f596b91808 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -299,6 +299,9 @@ config K230_DECOMP_GZIP
>  config SOPHGO_CV1800B_CLK
>      bool
>
> +config QUP_WRAPPER
> +    bool
> +
>  source macio/Kconfig
>
>  config QCOM_QDSP6SS_CLK
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index 7a071af82b0..940dee704bd 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -182,3 +182,6 @@ system_ss.add(when: 'CONFIG_AXIADO_CLK', if_true: fil=
es('axiado_clk.c'))
>
>  # Qualcomm Hexagon DSP subsystems
>  system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp=
6ss-clk.c'))
> +
> +# Qualcomm QUP devices
> +system_ss.add(when: 'CONFIG_QUP_WRAPPER', if_true: files('qup-wrapper.c'=
))
> --
> 2.34.1
>

