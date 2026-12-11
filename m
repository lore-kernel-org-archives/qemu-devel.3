Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIGLGHVC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbxST-00083q-Ak; Fri, 11 Dec 2026 05:02:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxSN-00080F-Ck
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:02:27 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxSJ-0005Mq-8b
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:02:25 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c55ae474103so116567466b.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:02:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796983342; cv=none;
 d=google.com; s=arc-20260327;
 b=QGZouuzeckvqsPk6djWXIf5bJPL0w65LoQKK0Ry4FJj2l2DmtNrwcTHAbfavvqidQQ
 hL2OYq7CkE1ZjCa/ON2vgN1N1z1M+RCP57xSwBJ6cNNFyMZbjkL54ffX50NEdf3vLYuA
 AiCEAh9wyl9X57VBbhiwPzukReRGkfU/w+szYMWaetfJkRIiZ8Y7lZtgPKDfSzWsRF5s
 thVCnH464L53SNvP0G1Kvn58KBoTOKhfL1XJuEESSl+CfhKxZ/P4+64Ywz5HJ0cr5xxl
 op9ReyUoQ2ygZvl5pEglGhy90+e4tai3J2Utuz815s2bH/ZS3qQZMoxP0aBgrh/CJ/OO
 IytQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YHJ7D9SgDiTM1ttzlcYdKG1gEyMXaTUqaeTvWxVlONM=;
 fh=KX/JuILfwUCWVILbLtm8JEPtBDJme1cLauDhuvBxAFE=;
 b=sbndBI27TP8eBjdFT/0LiSx9rJn4Uae58FnNBrngFXy766tDmBxCrZIPKKNjNgi79C
 lWdW0U7SVdrzsWBKisNVFGF5F8dbNMKI0zC8Rj+FizoWo+vkuO3NDCC6jFeuByMkzg5Z
 KbT0Rae29Rb4sPCztKWm+mbM4iFM5aUuhdDC2u3R92lW6nYwsFbf0aU7ZLgHsN0QS6uy
 49+AQwyCLWwqZju8A8c7LWm9EGpdZ1ZrdHjwCnIrMoVIgYN0WpzraLt89/Ovz9AJhtiw
 zA08mG+kIQn9sOLvMF3cBqkkb29qeisCNIZO2REhSm8yV9HQOI9/Y7azFtNmBspeE82G
 yK2w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796983342; x=1797588142; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YHJ7D9SgDiTM1ttzlcYdKG1gEyMXaTUqaeTvWxVlONM=;
 b=DIGLGHVClAN4JDxP9DzC8MPpxlG+cE4n4XAiPe95ve3GfeoUZoKqKjlNiyVZx2Z3Rn
 Ei+yUsJqMOc2v9mZqV3IUDwn8aWLzF4b3o9sWReQ8FvNW6WgKpO7idSYKNu7MH45/igb
 mBFF/Vr/hu2NamJ4sYZQN5Lu62O7sP2JS5vtSEkv18LLaedvb9yzw98543HKINjlGnuG
 wbd3/kMQf3oWBw9UnpCrDJCX6Pbm1867qjlhXLy/tN3+SCuXZ6bFczn4nwlEJMkOxnBX
 +FHnOdkaAldmr93eoFb/Y5ffDzxZK2WMog4iy1FpK9COspnnyF26LuUUB3HFh4aI38rF
 m2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983342; x=1797588142;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YHJ7D9SgDiTM1ttzlcYdKG1gEyMXaTUqaeTvWxVlONM=;
 b=LV+JspxR4fwrVIB08qoDKs+e+4KSWdcIHLdrG019GsR/uuGVLzF4URRfs0L8qb/zfT
 ehr/9wz0Xf/LbAjrIAisj9aXwFCtzWMcQec5huYP4sQwSdmFpyin79JZMP6MqXh/nRNN
 v9JGZF/Fq+68V0p7Dv05q/Tm/kgeQnv48p0Ix18qUSia2+4w7fjpy3S0VXa/bov5MmUm
 xkUaNiNTaQrfAwSoVYRFgRNvbxVCTN1vzpeEEl4L6yqxvGvZ9gIebm5NpnPX9yKyFTGw
 GcXQfemShHIdyUJPpVFioENeP8Q4AUVI39zGrVKM6gQvwucRercvsMKhzl2pjfkzvVIu
 dGVA==
X-Gm-Message-State: AB4q+uEa+nzVRc1WyfX2oAQMJr0fsumFlnkd6oS2yCWHYMh1aYOFe/5F
 Odxn71S+fqOqCZi9On98BobmK3CIwVfqaqen2PyNgWixxGGIwU3EYKKY8P3EY97v/5OPn/9e7it
 mQT7Q8nFBvl71aGtcyXLcVBc+K7YUHuU=
X-Gm-Gg: AZFdTZe59LDXn8YS85E6sJkUTTSkbQggX3nxj8YiySKizTUxs5zXk8R8wTjyDvwmB2/
 iu6hzfciJFuLVMknkHdFWeMlyQ1r7RwGaXKK2EKLtBOdLDmwkHYhVfrelOEqU8DW9mQAMfFs+Ni
 6Sdq/v1pZMHLD0fUrW2W2NNoOkUDoolsy1oW5L43LRpeJoRlMllA1WrtLWpDdW2x1LbcyFGQdg9
 YUKAF9QD/pLHaP/1fIPTjxMZNDi1voYXKlEmbCoHvXQr/9mJJ7jgdKwc3bVvFKDKIpesBoK62xF
 GCRsSsnD1byYfNYV8GeIWk1+j0COlsxMW6MmADNqIGCvTHsSll64LFM0p42mBXmfVSzGQnltT2U
 Ag2ALnFesPzEcQ7V+yXYR1SD8jXz5R4zutgmBuFCx1f3MwGk3GwqrOsGxZknTl2ztmzHl5SXhzR
 Moe+8Jhnw528dXNaLTAdluiRDrV6Al/sXUSJHERh6SKiOC413AfdXg
X-Received: by 2002:a17:907:1c98:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c55d114760bmr155934966b.25.1796983341179; Fri, 11 Dec 2026
 02:02:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-2-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-2-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 04:02:07 -0600
X-Gm-Features: Aa3M54qrG78hDrjfOiwPvuIGfqPUXakupU-xZjTnT7A71SbfgMY_xqyXLgzAbE4
Message-ID: <CAHDi9tprnn9OYLBxXMWq3fYUdrp1Lr=20yUVG81SJCAxrXmhnw@mail.gmail.com>
Subject: Re: [PATCH 1/9] hw/misc: Add i.MX95 Analog module implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x629.google.com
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

Hi :),

In imx95_analog_realize(), each PLL subregion is registered with a size
of 0x100 bytes, while ANALOG_REG_MAX is 0xF8 / 4 (62).
When reading offsets 0xF8 or 0xFC in any PLL subregion (e.g readl
0x444819f8 via qtest), GET_ANALOG_REG(offset) evaluates to 62 or 63 and
imx95_analog_pll_read() accesses s->plls[n_pll][reg] out of range,
triggering UBSan:
/hw/misc/imx95_analog.c:85:27: runtime error: index 62 out of bounds
for type 'uint32_t'
Can add a bounds check for reg >=3D ANALOG_REG_MAX (and log
LOG_GUEST_ERROR). Also, can switch from device_class_set_legacy_reset()
to ResettableClass (rc->phases.hold).

El vie, 11 dic 2026 a la(s) 1:46=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The Analog module implementation provides the needed register
> interface for the software to set/read PLL settings. The DDRC
> PLL is powered up at reset since there is no software running
> to initialize it (on a real board, that would be OEI).
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/misc/Kconfig                |   3 +
>  hw/misc/imx95_analog.c         | 229 +++++++++++++++++++++++++++++++++
>  hw/misc/meson.build            |   1 +
>  hw/misc/trace-events           |   4 +
>  include/hw/misc/imx95_analog.h | 139 ++++++++++++++++++++
>  5 files changed, 376 insertions(+)
>  create mode 100644 hw/misc/imx95_analog.c
>  create mode 100644 include/hw/misc/imx95_analog.h
>
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index 685b7ff1e7..b9f95bc5ba 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -134,6 +134,9 @@ config FSL_IMX8MP_CCM
>      bool
>      select IMX_CCM
>
> +config FSL_IMX95_ANALOG
> +    bool
> +
>  config STM32_RCC
>      bool
>
> diff --git a/hw/misc/imx95_analog.c b/hw/misc/imx95_analog.c
> new file mode 100644
> index 0000000000..86cc4ba073
> --- /dev/null
> +++ b/hw/misc/imx95_analog.c
> @@ -0,0 +1,229 @@
> +/*
> + * i.MX 95 ANALOG IP block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/misc/imx8mp_analog.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/log.h"
> +#include "qemu/bswap.h"
> +
> +#include "hw/misc/imx95_analog.h"
> +#include "migration/vmstate.h"
> +
> +#include "trace.h"
> +
> +#define OSC24_OFFSET    (0x800)
> +#define OSC24_DIGPROG_DEVICE_ID (0x00906020)
> +
> +static const hwaddr imx95_analog_pll_offset[PLL_MAX] =3D {
> +    [PLL1_SYS]               =3D 0x1000,
> +    [PLL1_AUDIO]             =3D 0x1100,
> +    [PLL2_AUDIO]             =3D 0x1200,
> +    [PLL1_VIDEO]             =3D 0x1300,
> +    [PLL1_ARM]               =3D 0x1600,
> +    [PLL1_DRAM]              =3D 0x1700,
> +    [PLL1_HSIO]              =3D 0x1800,
> +    [PLL1_DISPLAY]           =3D 0x1900
> +};
> +
> +static void imx95_analog_reset_pll_domain(DeviceState *dev,
> +                                          enum IMX95AnalogPLLs domain)
> +{
> +    IMX95AnalogState *s =3D IMX95_ANALOG(dev);
> +    uint32_t *pll =3D s->plls[domain];
> +
> +    memset(pll, 0, sizeof(s->plls[domain]));
> +
> +    pll[DENOMINATOR] =3D 0x1;
> +    pll[DIV]         =3D 0x00C80000;
> +
> +    if (domain =3D=3D PLL1_DRAM) {
> +        /*
> +         * On a physical board, OEI would initialize DDRC,
> +         * thus activating the associated PLLs.
> +         */
> +        pll[CTRL] =3D PLL_CTRL_POWERUP | PLL_CTRL_CLKMUX_EN;
> +        pll[PLL_STATUS] =3D PLL_STATUS_PLL_LOCK;
> +    }
> +}
> +
> +static void imx95_analog_reset(DeviceState *dev)
> +{
> +    IMX95AnalogState *s =3D IMX95_ANALOG(dev);
> +    uint8_t *ram =3D memory_region_get_ram_ptr(&s->mmio.ram);
> +    int i;
> +
> +    /* Reset memory of RAM backed devices and write the device ID */
> +    memset(ram, 0, memory_region_size(&s->mmio.ram));
> +    stl_le_p(ram + OSC24_OFFSET, OSC24_DIGPROG_DEVICE_ID);
> +
> +    for (i =3D 0; i < PLL_MAX; i++) {
> +        imx95_analog_reset_pll_domain(dev, i);
> +    }
> +}
> +
> +static uint64_t imx95_analog_pll_read(void *opaque, hwaddr offset,
> +                                      unsigned size)
> +{
> +    IMX95AnalogBlock *blk =3D opaque;
> +    IMX95AnalogState *s =3D blk->state;
> +    uint32_t n_pll =3D blk->index;
> +    uint32_t value =3D 0;
> +    enum IMX95AnalogRegisters reg =3D GET_ANALOG_REG(offset);
> +
> +    if (reg < PLL_STATUS) {
> +        reg &=3D ~TOG_MSK;
> +    }
> +
> +    value =3D s->plls[n_pll][reg];
> +
> +    trace_imx95_analog_pll_read(n_pll, offset, value);
> +
> +    return value;
> +}
> +
> +static void imx95_analog_pll_write(void *opaque, hwaddr offset,
> +                                   uint64_t value, unsigned size)
> +{
> +    IMX95AnalogBlock *blk =3D opaque;
> +    IMX95AnalogState *s =3D blk->state;
> +    uint32_t n_pll =3D blk->index;
> +    enum IMX95AnalogRegisters reg =3D GET_ANALOG_REG(offset);
> +    uint32_t *pll;
> +    int dfs_idx =3D 4;
> +    uint64_t reg_stripped;
> +
> +    trace_imx95_analog_pll_write(n_pll, offset, value);
> +
> +    if (reg =3D=3D PLL_STATUS || reg =3D=3D DFS_STATUS) {
> +        return;
> +    }
> +
> +    pll =3D s->plls[n_pll];
> +    reg_stripped =3D reg & ~(TOG_MSK);
> +
> +    switch (reg) {
> +    case CTRL ... CTRL_SET:
> +        if (value & PLL_CTRL_POWERUP) {
> +            pll[PLL_STATUS] |=3D PLL_STATUS_PLL_LOCK;
> +        }
> +        break;
> +    case CTRL_CLR:
> +        if (value & PLL_CTRL_POWERUP) {
> +            pll[PLL_STATUS] &=3D ~PLL_STATUS_PLL_LOCK;
> +        }
> +        break;
> +    case NUMERATOR ... NUMERATOR_SET:
> +        pll[PLL_STATUS] &=3D (~PLL_STATUS_ANA_MFN);
> +        pll[PLL_STATUS] |=3D (value & NUMERATOR_MFN);
> +        break;
> +    case DFS_CTRL_0 ... DFS_CTRL_0_SET:
> +        dfs_idx--;
> +        QEMU_FALLTHROUGH;
> +    case DFS_CTRL_1 ... DFS_CTRL_1_SET:
> +        dfs_idx--;
> +        QEMU_FALLTHROUGH;
> +    case DFS_CTRL_2 ... DFS_CTRL_2_SET:
> +        dfs_idx--;
> +        QEMU_FALLTHROUGH;
> +    case DFS_CTRL_3 ... DFS_CTRL_3_SET:
> +        dfs_idx--;
> +        bool dfs_en =3D value & DFS_CTRL_ENABLE;
> +        bool clkout_en =3D pll[reg_stripped] & (DFS_CTRL_CLKOUT_EN |
> +                                              DFS_CTRL_CLKOUT_DIV2_EN);
> +        if (dfs_en && clkout_en) {
> +            pll[DFS_STATUS] |=3D (DFS_STATUS_OK << dfs_idx);
> +        }
> +        break;
> +    default:
> +        break;
> +    }
> +
> +    if ((reg & TOG_MSK) =3D=3D TOG_MSK) {
> +        value =3D pll[reg_stripped] ^ value;
> +    } else if ((reg & CLR_MSK) =3D=3D CLR_MSK) {
> +        value =3D pll[reg_stripped] & (~value);
> +    } else if ((reg & SET_MSK) =3D=3D SET_MSK) {
> +        value =3D pll[reg_stripped] | value;
> +    }
> +
> +    pll[reg_stripped] =3D value;
> +}
> +
> +static const struct MemoryRegionOps imx95_analog_pll_ops =3D {
> +    .read =3D imx95_analog_pll_read,
> +    .write =3D imx95_analog_pll_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .impl =3D {
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +        .unaligned =3D false,
> +    },
> +};
> +
> +static void imx95_analog_realize(DeviceState *dev, Error **errp)
> +{
> +    IMX95AnalogState *s =3D IMX95_ANALOG(dev);
> +    uint32_t i;
> +
> +    memory_region_init(&s->mmio.container, OBJECT(dev), TYPE_IMX95_ANALO=
G,
> +                       0x10000);
> +
> +    for (i =3D 0; i < PLL_MAX; i++) {
> +        g_autofree char *name =3D
> +            g_strdup_printf(TYPE_IMX95_ANALOG ".pll%u", i);
> +
> +        s->pll_blk[i] =3D (IMX95AnalogBlock) { .state =3D s, .index =3D =
i };
> +        memory_region_init_io(&s->mmio.pll[i], OBJECT(dev),
> +                              &imx95_analog_pll_ops, &s->pll_blk[i],
> +                              name, 0x100);
> +        memory_region_add_subregion(&s->mmio.container,
> +                                    imx95_analog_pll_offset[i],
> +                                    &s->mmio.pll[i]);
> +    }
> +
> +    memory_region_init_ram(&s->mmio.ram, OBJECT(dev),
> +                           TYPE_IMX95_ANALOG ".ram", 0x10000, errp);
> +    memory_region_add_subregion_overlap(&s->mmio.container, 0,
> +                                        &s->mmio.ram, -1);
> +
> +    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mmio.container);
> +}
> +
> +static const VMStateDescription imx95_analog_vmstate =3D {
> +    .name =3D TYPE_IMX95_ANALOG,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32_2DARRAY(plls, IMX95AnalogState, PLL_MAX, ANALOG_R=
EG_MAX),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static void imx95_analog_class_init(ObjectClass *klass, const void *data=
)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    device_class_set_legacy_reset(dc, imx95_analog_reset);
> +    dc->realize =3D imx95_analog_realize;
> +    dc->vmsd  =3D &imx95_analog_vmstate;
> +    dc->desc  =3D "i.MX 95 Analog Module";
> +}
> +
> +static const TypeInfo imx95_analog_types[] =3D {
> +    {
> +        .name          =3D TYPE_IMX95_ANALOG,
> +        .parent        =3D TYPE_SYS_BUS_DEVICE,
> +        .instance_size =3D sizeof(IMX95AnalogState),
> +        .class_init    =3D imx95_analog_class_init,
> +    }
> +};
> +
> +DEFINE_TYPES(imx95_analog_types);
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index 7a071af82b..5b3cf8ae4a 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -73,6 +73,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX7_SNVS', if_true: fi=
les('imx7_snvs.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX7_SRC', if_true: files('imx7_src.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp_a=
nalog.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.=
c'))
> +system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_ana=
log.c'))
>  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
>  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
>  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.=
c'))
> diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> index 6c425ce8da..962997a05d 100644
> --- a/hw/misc/trace-events
> +++ b/hw/misc/trace-events
> @@ -296,6 +296,10 @@ imx31_ccm_get_clock_frequency(unsigned clock, uint32=
_t freq) "(clock =3D %u) =3D %u"
>  imx31_ccm_read(const char *reg, uint32_t value) "reg[%s] =3D> 0x%" PRIx3=
2
>  imx31_ccm_write(const char *reg, uint32_t value) "reg[%s] <=3D 0x%" PRIx=
32
>
> +# imx95_analog.c
> +imx95_analog_pll_read(int pll, uint64_t reg, uint32_t value)   "pll %d r=
eg 0x%"PRIx64" value 0x%"PRIx32
> +imx95_analog_pll_write(int pll, uint64_t reg, uint32_t value)  "pll %d r=
eg 0x%"PRIx64" value 0x%"PRIx32
> +
>  # iotkit-sysinfo.c
>  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTK=
it SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
>  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoT=
Kit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> diff --git a/include/hw/misc/imx95_analog.h b/include/hw/misc/imx95_analo=
g.h
> new file mode 100644
> index 0000000000..b2af8c795e
> --- /dev/null
> +++ b/include/hw/misc/imx95_analog.h
> @@ -0,0 +1,139 @@
> +/*
> + * i.MX95 ANALOG IP block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX95_ANALOG_H
> +#define IMX95_ANALOG_H
> +
> +#include "qom/object.h"
> +#include "hw/core/sysbus.h"
> +
> +#define GET_ANALOG_REG(offset) \
> +        (((offset) & 0xFF) >> 2)
> +
> +#define SET_MSK BIT(0)
> +#define CLR_MSK BIT(1)
> +#define TOG_MSK (BIT(0) | BIT(1))
> +
> +/* PLL CTRL register fields */
> +#define PLL_CTRL_POWERUP        BIT(0)
> +#define PLL_CTRL_CLKMUX_EN      BIT(1)
> +#define PLL_CTRL_CLKMUX_BYPASS  BIT(2)
> +#define PLL_CTRL_SPREADCTL      BIT(8)
> +#define PLL_CTRL_HW_CTRL_SEL    BIT(16)
> +#define PLL_CTRL_LOCK_BYPASS    BIT(31)
> +
> +/* PLL STATUS register fields */
> +#define PLL_STATUS_PLL_LOCK     BIT(0)
> +#define PLL_STATUS_ANA_MFN      (~(BIT(0) | BIT(1)))
> +
> +/* DFS CTRL */
> +#define DFS_CTRL_ENABLE         BIT(31)
> +#define DFS_CTRL_CLKOUT_EN      BIT(30)
> +#define DFS_CTRL_CLKOUT_DIV2_EN BIT(29)
> +#define DFS_CTRL_BYPASS_EN      BIT(23)
> +
> +/* DFS STATUS */
> +#define DFS_STATUS_OK           BIT(0)
> +
> +/* NUMERATOR */
> +#define NUMERATOR_MFN      (~(BIT(0) | BIT(1)))
> +
> +enum IMX95AnalogRegisters {
> +    CTRL =3D 0x0 / 4,
> +    CTRL_SET =3D 0x4 / 4,
> +    CTRL_CLR =3D 0x8 / 4,
> +    CTRL_TOG =3D 0xC / 4,
> +    SPREAD_SPECTRUM =3D 0x30 / 4,
> +    SPREAD_SPECTRUM_SET =3D 0x34 / 4,
> +    SPREAD_SPECTRUM_CLR =3D 0x38 / 4,
> +    SPREAD_SPECTRUM_TOG =3D 0x3C / 4,
> +    NUMERATOR =3D 0x40 / 4,
> +    NUMERATOR_SET =3D 0x44 / 4,
> +    NUMERATOR_CLR =3D 0x48 / 4,
> +    NUMERATOR_TOG =3D 0x4C / 4,
> +    DENOMINATOR   =3D 0x50 / 4,
> +    DENOMINATOR_SET =3D 0x54 / 4,
> +    DENOMINATOR_CLR =3D 0x58 / 4,
> +    DENOMINATOR_TOG =3D 0x5C / 4,
> +    DIV =3D 0x60 / 4,
> +    DIV_SET =3D 0x64 / 4,
> +    DIV_CLR =3D 0x68 / 4,
> +    DIV_TOG =3D 0x6C / 4,
> +    DFS_CTRL_0 =3D 0x70 / 4,
> +    DFS_CTRL_0_SET =3D 0x74 / 4,
> +    DFS_CTRL_0_CLR =3D 0x78 / 4,
> +    DFS_CTRL_0_TOG =3D 0x7C / 4,
> +    DFS_DIV_0 =3D 0x80 / 4,
> +    DFS_DIV_0_SET =3D 0x84 / 4,
> +    DFS_DIV_0_CLR =3D 0x88 / 4,
> +    DFS_DIV_0_TOG =3D 0x8C / 4,
> +    DFS_CTRL_1 =3D 0x90 / 4,
> +    DFS_CTRL_1_SET =3D 0x94 / 4,
> +    DFS_CTRL_1_CLR =3D 0x98 / 4,
> +    DFS_CTRL_1_TOG =3D 0x9C / 4,
> +    DFS_DIV_1 =3D 0xA0 / 4,
> +    DFS_DIV_1_SET =3D 0xA4 / 4,
> +    DFS_DIV_1_CLR =3D 0xA8 / 4,
> +    DFS_DIV_1_TOG =3D 0xAC / 4,
> +    DFS_CTRL_2 =3D 0xB0 / 4,
> +    DFS_CTRL_2_SET =3D 0xB4 / 4,
> +    DFS_CTRL_2_CLR =3D 0xB8 / 4,
> +    DFS_CTRL_2_TOG =3D 0xBC / 4,
> +    DFS_DIV_2 =3D 0xC0 / 4,
> +    DFS_DIV_2_SET =3D 0xC4 / 4,
> +    DFS_DIV_2_CLR =3D 0xC8 / 4,
> +    DFS_DIV_2_TOG =3D 0xCC / 4,
> +    DFS_CTRL_3 =3D 0xD0 / 4,
> +    DFS_CTRL_3_SET =3D 0xD4 / 4,
> +    DFS_CTRL_3_CLR =3D 0xD8 / 4,
> +    DFS_CTRL_3_TOG =3D 0xDC / 4,
> +    DFS_DIV_3 =3D 0xE0 / 4,
> +    DFS_DIV_3_SET =3D 0xE4 / 4,
> +    DFS_DIV_3_CLR =3D 0xE8 / 4,
> +    DFS_DIV_3_TOG =3D 0xEC / 4,
> +    PLL_STATUS =3D 0xF0 / 4,
> +    DFS_STATUS =3D 0xF4 / 4,
> +    ANALOG_REG_MAX =3D 0xF8 / 4
> +};
> +
> +enum IMX95AnalogPLLs {
> +    PLL1_SYS       =3D 0x0,
> +    PLL1_AUDIO     =3D 0x1,
> +    PLL2_AUDIO     =3D 0x2,
> +    PLL1_VIDEO     =3D 0x3,
> +    PLL1_ARM       =3D 0x4,
> +    PLL1_DRAM      =3D 0x5,
> +    PLL1_HSIO      =3D 0x6,
> +    PLL1_DISPLAY   =3D 0x7,
> +    PLL_MAX
> +};
> +
> +#define TYPE_IMX95_ANALOG "imx95.analog"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMX95AnalogState, IMX95_ANALOG)
> +
> +typedef struct IMX95AnalogBlock {
> +    IMX95AnalogState *state;
> +    int index;
> +} IMX95AnalogBlock;
> +
> +struct IMX95AnalogState {
> +    SysBusDevice parent_obj;
> +
> +    struct {
> +        MemoryRegion container;
> +        MemoryRegion pll[PLL_MAX];
> +        MemoryRegion ram;
> +    } mmio;
> +
> +    IMX95AnalogBlock pll_blk[PLL_MAX];
> +    uint32_t plls[PLL_MAX][ANALOG_REG_MAX];
> +};
> +
> +#endif /* IMX95_ANALOG_H */
> --
> 2.53.0
>
>

