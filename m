Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE8D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEUkTJaY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbxmw-0004TL-Hu; Fri, 11 Dec 2026 05:23:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxmr-0004So-CP
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:23:38 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxml-00037u-KQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:23:34 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so604455a12.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796984609; cv=none;
 d=google.com; s=arc-20260327;
 b=rO3VKUz5zs1u5RguA02dNFzN6IzXadJHf5XqAOiLrVBOgiCiG1p8tRLKKA/TevSLOc
 YPm9fwmE+1JB37GH0ckTN6BgUzcbz2LCtj5Rb3m9pZ9VJ4f/C2VjcY90tkbxSGuJtHL1
 apxmcekHrT/YKSLNPcLDrNtu7KVrtHBVlM0hu01iQ5HOrgP5RSTO0xjH5R8r6FbJkZyg
 dOgrAz7P7VKCn3JnGIrhCRIHLb04rqbkT/1Xyq3lN2S6Xf0leILfuM9AOi8jPYiRUcyi
 sXBZk9u9HORgjSM6mDNlw+vIdqPQ+7wIb8lm8idPeTdDG8zxjiAvUmBCy3pN4AXAIf0T
 O64w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=KlJRCpM+nFVSw+eyyQ8WMOK5MeQSnCS95KP4Ym4aw3I=;
 fh=KX/JuILfwUCWVILbLtm8JEPtBDJme1cLauDhuvBxAFE=;
 b=mFiHTPTQF5NpOxrLz/yS9UFc+b2RUme0vi2wDysqFkPJwgtoPBVSK/s7VD5ZeNQTyz
 XezAfq0kHOwmQsSxMb1j37Yt8oZe1X2oQHYgDMuUJl5rDULA1m2DnIDq/Ouv2xiATCQ0
 Ew4FiyxJHwrgHUnNLRvQzg9z5OSyD9CM7sR60854J5naqilARlr/V3PTZaxyDXv5F5mr
 Opo+OEt6E5i+cGOiMm3AaTEpsj8m5rJOT7gjLcW7YIDrzJPiCcAGDGPGAA/GWe+z+yUK
 wYNDtnZ5zaZ7uYowHfsWCSdTASKXBDxYwQkZcgnuah5sKoyt7rihLiuDKGviV1JctNU5
 /gkQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796984609; x=1797589409; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KlJRCpM+nFVSw+eyyQ8WMOK5MeQSnCS95KP4Ym4aw3I=;
 b=jEUkTJaYE43kx0MpVB6awd6am09CB9zmjSAlh4gt29dbCAGhJQWLKJTrSjaDLs4Y4L
 D4KYM/JtUr3ZGeSdg6CwVo7z6JNEn9dNWUM/wZOiNMb9riyMr9h2lWo4mDqpS9OYAoMG
 d3LiyhevonaseP77+HGB3BgwGG5S2Rp8TrSTSAHAMzg/YXWEg3GI+G7ctVJKMyPnEpc5
 DuCrS8Jrwo4cF3WZswGr4L6S7B1BeRlrVe8TWseystds/k2fU8hcYTUi+Fy/Tl1Qciqg
 gwP18WqC5VFdE1HG0qZMU7FIreQ+6tsecDRuBrLRfatOgaKcE2i5bivJjRgGrJGgUatm
 QUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984609; x=1797589409;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KlJRCpM+nFVSw+eyyQ8WMOK5MeQSnCS95KP4Ym4aw3I=;
 b=AORjRjMqcBMKpQlct393QHrfkjbW9iAcJvPwLBXZ19ym3/sjRfUEVoHXwLsKrCNj+0
 go8m1uu1X5F34+0r2w/6z4S0DlVYMVegLS9nw3roPh7qNUH3nxr7NKuwcxJB71+hoz2R
 I30t4bhnLw/WpALgmS5PRjhBR9/TnBKG3n9t+Dcdpige4X7BaLzhdxVNCpfVqdDW0zgl
 O2koTQWBDwdb6k7Jtm6Gx1bGtO3AWwdJIw2/I81HVIROYZVp7nH0m0NFeL+5+54lBM8t
 01Jp1oxbwW5EbrkHB7zVKhpRpMsPqkcFGPPGCKAyAJ5dBstCV9+v10q0L1yxDzZu05h/
 55mA==
X-Gm-Message-State: AB4q+uH0F7VAMuJXcwwJAPHjWWHlCm4AikbhS5hTqktHtkdvx9Y9t3Rg
 1iNtn4S73MnFb3HtjsztizgW30vGC3fhGiubelIhoDniBc7o/5qctv+Wh62/2hVBxbsPvTK+QzE
 OwpEqoYf5vXH8mvnMImZKUEbyoauWEgw=
X-Gm-Gg: AZFdTZdK9euXUNJLFO1o3mb3icWkusQkncyb+x85N36CRbVoPxzfNvcl84gj6AGTzgi
 sbkgFvtnolGixLzyYynLoimUj2Ij/5H7gqzfXVgtTwIfDf5Q2j7DNLivNugF2t7+aWrB6q+1B9M
 U5KHFxeS9MgbHz1H/eeGR65RS6zFaBJVbMj3FOcGlOQCdwVQ2gZVhlmKXFc+or6Zd+1XQhfFlnP
 50OhYsfz68NZSUVLt8IpBczLfNW0Gcrg9QAsbImsIBcsXEfdS3MHe/JXzzupBH6edx5o32P68LT
 p6hwiuAqxpC80ZNjpPTcAi9jas75Be0yPshqFVH5y/TeQPA/S64IEnT93mIcyEIs7Q1HAFFO5XS
 SqwjOt5eJ1JtnjhRghtFJL+0NoFFkyWzQBczbhLHq6KGhRPWhfgFpiRXFZmjgWbul0eFU1EZpvX
 D71lP4FyBHru+sWUQC4pp0Hn0kmrFGHF0=
X-Received: by 2002:a17:907:60d2:b0:c52:4aa5:4fc6 with SMTP id
 a640c23a62f3a-c55d0d783afmr151167866b.7.1796984609286; Fri, 11 Dec 2026
 02:23:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-4-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-4-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 04:23:16 -0600
X-Gm-Features: Aa3M54rROmg7qhvn-NJXY77_KRXX1-VydhIOGqH0SKRMC2-GOIIu84SacfaHnfk
Message-ID: <CAHDi9totLLtmBzt4vrUi4Q6zLFRPff5zyQAiew7f-Vnr_1mcaw@mail.gmail.com>
Subject: Re: [PATCH 3/9] hw/misc: Add i.MX95 SRC implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-ed1-x52a.google.com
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

Running test-hmp (/aarch64/hmp/imx95-evk) with LeakSanitizer enabled
fails with a 106-byte direct leak in print_type_str()
(qapi/string-output-visitor.c):

Direct leak of 106 byte(s) in 5 object(s) allocated from:
#0 in malloc
...
#5 in print_type_str ../qapi/string-output-visitor.c:282
#6 in visit_type_str ../qapi/qapi-visit-core.c:349
#7 in get_link ../hw/core/qdev-properties.c:1108
#8 in get_prop_array ../hw/core/qdev-properties.c:835

this happens when info qtree prints the 6-element
DEFINE_PROP_LINK_ARRAY("a55-platform", ...) property, hitting an
existing leak in StringOutputVisitor when visiting lists of strings.
Since ASan/LSan CI jobs run test-hmp, merging this before
StringOutputVisitor is fixed will break CI.

Also, two minor things in hw/misc/imx95_src.c:
Line 162 uses raw physical_memory_read(s->a55_reset_vecs[cpu], &addr, 8)
into a host integer; can use an endianness safe helper like
address_space_ldq_le() (or ldq_le_p()) so it works properly on
big-endian hosts,
and switch from device_class_set_legacy_reset() to ResettableClass
(rc->phases.hold).

El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The System Reset Controller is in charge of powering up/down the
> different power domains of the i.MX95 platform, including the CPUs.
> It usually works alongside the CCM and GPC, but this implementation
> is a straightforward approach that exposes the needed functionalities
> to boot/power down an i.MX95 SoC.
>
> To work properly, the addresses of the reset vectors have to be
> set from the SoC init logic. Also, the A55 platform determines
> the reset of other modules, passed from the init logic as well.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/misc/Kconfig             |   3 +
>  hw/misc/imx95_src.c         | 399 ++++++++++++++++++++++++++++++++++++
>  hw/misc/meson.build         |   1 +
>  hw/misc/trace-events        |  10 +
>  include/hw/misc/imx95_src.h | 221 ++++++++++++++++++++
>  5 files changed, 634 insertions(+)
>  create mode 100644 hw/misc/imx95_src.c
>  create mode 100644 include/hw/misc/imx95_src.h
>
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index cadfcac789..9fed7c6ba4 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -141,6 +141,9 @@ config FSL_IMX95_CCM
>      bool
>      select IMX_CCM
>
> +config FSL_IMX95_SRC
> +    bool
> +
>  config STM32_RCC
>      bool
>
> diff --git a/hw/misc/imx95_src.c b/hw/misc/imx95_src.c
> new file mode 100644
> index 0000000000..10bca413fa
> --- /dev/null
> +++ b/hw/misc/imx95_src.c
> @@ -0,0 +1,399 @@
> +/*
> + * i.MX95 System Reset Controller
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/misc/imx95_src.h"
> +#include "migration/vmstate.h"
> +#include "hw/core/qdev-properties.h"
> +#include "qapi/error.h"
> +#include "qemu/bitops.h"
> +#include "qemu/log.h"
> +#include "qemu/module.h"
> +#include "target/arm/arm-powerctl.h"
> +#include "target/arm/cpu-qom.h"
> +#include "exec/cpu-common.h"
> +#include "hw/core/cpu.h"
> +#include "system/physmem.h"
> +#include "trace.h"
> +
> +#define STARTUP_EL      (3)
> +
> +#define SRC_BLOCK_SIZE  (0x400)
> +#define SRC_PD_OFFSET(pd)  (((pd) + 1) * SRC_BLOCK_SIZE)
> +
> +static const hwaddr imx95_src_mem_offset[MAX_MEM] =3D {
> +    [AON_MEM]                =3D 0x900,
> +    [CAMERA_MEM]             =3D 0x1100,
> +    [CORTEX_A55_CORE0_MEM]   =3D 0x1900,
> +    [CORTEX_A55_CORE1_MEM]   =3D 0x1D00,
> +    [CORTEX_A55_CORE2_MEM]   =3D 0x2100,
> +    [CORTEX_A55_CORE3_MEM]   =3D 0x2500,
> +    [CORTEX_A55_CORE4_MEM]   =3D 0x2900,
> +    [CORTEX_A55_CORE5_MEM]   =3D 0x2D00,
> +    [CORTEX_A55_PLATFORM_MEM0] =3D 0x3100,
> +    [CORTEX_A55_PLATFORM_MEM1] =3D 0x3120,
> +    [DRAM_MEM]               =3D 0x3500,
> +    [DISPLAY_MEM]            =3D 0x3900,
> +    [GPU_MEM]                =3D 0x3D00,
> +    [HSIO_MEM]               =3D 0x4100,
> +    [CORTEX_M7_MEM]          =3D 0x4900,
> +    [NETC_MEM]               =3D 0x4D00,
> +    [NOC_MEM0]               =3D 0x5100,
> +    [NOC_MEM1]               =3D 0x5120,
> +    [NPU_MEM]                =3D 0x5500,
> +    [VPU_MEM]                =3D 0x5900,
> +    [WAKEUP_MEM]             =3D 0x5D00,
> +};
> +
> +static const VMStateDescription vmstate_imx95_src =3D {
> +    .name =3D TYPE_IMX95_SRC,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32_ARRAY(gp_regs, IMX95SRCState, GEN_REGS_MAX),
> +        VMSTATE_UINT32_2DARRAY(pd_regs, IMX95SRCState,
> +                               MAX_DOMAINS, PR_REGS_MAX),
> +        VMSTATE_UINT32_2DARRAY(mem_regs, IMX95SRCState,
> +                               MAX_MEM, MEM_REGS_MAX),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static int find_first_cpu(const char *type)
> +{
> +    CPUState *cpu =3D NULL;
> +
> +    CPU_FOREACH(cpu) {
> +        if (!g_strcmp0(object_get_typename(OBJECT(cpu)), type)) {
> +            return cpu->cpu_index;
> +        }
> +    }
> +
> +    return cpu_get_free_index();
> +}
> +
> +static void imx95_src_reset_mem(DeviceState *dev)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(dev);
> +
> +    memset(s->mem_regs, 0, sizeof(s->mem_regs));
> +}
> +
> +static void imx95_src_reset_gpr(DeviceState *dev)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(dev);
> +
> +    memset(s->gp_regs, 0, sizeof(s->gp_regs));
> +    s->gp_regs[AUTHEN_CTRL] =3D 0xFFFF0000;
> +    s->gp_regs[RESET_EVENT_SSAR_ACK_CTRL] =3D 0x00002EE0;
> +}
> +
> +static void imx95_src_reset_pd(DeviceState *dev, enum IMX95PowerDomain p=
d)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(dev);
> +    uint32_t *regs;
> +
> +    if (pd < 0) {
> +        return;
> +    }
> +
> +    regs =3D s->pd_regs[pd];
> +    memset(regs, 0, sizeof(s->pd_regs[0]));
> +
> +    regs[PD_AUTHEN_CTRL]   =3D 0xFFFF0000;
> +    regs[PD_LPM_SETTING0]  =3D 0x00000003;
> +    regs[PD_LPM_SETTING1]  =3D 0x33333333;
> +    regs[PD_LPM_SETTING2]  =3D 0x33333333;
> +    regs[PD_SLICE_SW_CTRL] =3D 0x7F000003;
> +    regs[PD_SSAR_ACK_CTRL] =3D 0x00002EE0;
> +    regs[PD_PSW_ACK_CTRL0] =3D 0x10A000A0;
> +    regs[PD_PSW_ACK_CTRL1] =3D 0x00010001;
> +
> +    /* As if after a Power Down */
> +    regs[PD_FUNC_STAT] =3D (~(uint32_t)FUNC_STAT_RST_STAT);
> +
> +    if (pd =3D=3D DRAM_DOMAIN) {
> +        /* Power up DRAM by default */
> +        regs[PD_FUNC_STAT] =3D FUNC_STAT_RST_STAT;
> +    }
> +}
> +
> +static void imx95_src_reset(DeviceState *dev)
> +{
> +    enum IMX95PowerDomain pd;
> +
> +    imx95_src_reset_gpr(dev);
> +    imx95_src_reset_mem(dev);
> +    for (pd =3D ANA_DOMAIN; pd < MAX_DOMAINS; pd++) {
> +        imx95_src_reset_pd(dev, pd);
> +    }
> +}
> +
> +static void imx95_src_power_domain(IMX95SRCState *s, enum IMX95PowerDoma=
in pd,
> +                                   bool power_down)
> +{
> +    CPUState *cpu_state =3D NULL;
> +    uint64_t addr =3D 0;
> +    uint32_t i;
> +    int cpu =3D -1;
> +    int ret =3D 0;
> +
> +    trace_imx95_src_pwr_dom(pd, power_down ? "DOWN" : "UP");
> +
> +    switch (pd) {
> +    case CORTEX_A55_PLATFORM_DOMAIN:
> +        if (power_down) {
> +            break;
> +        }
> +
> +        for (i =3D 0; i < s->a55_platform_obj_n; i++) {
> +            resettable_reset(OBJECT(s->a55_platform[i]), RESET_TYPE_COLD=
);
> +        }
> +        break;
> +    case CORTEX_A55_CORE0_DOMAIN ... CORTEX_A55_CORE5_DOMAIN:
> +        cpu =3D pd - CORTEX_A55_CORE0_DOMAIN;
> +        physical_memory_read(s->a55_reset_vecs[cpu], &addr, 8);
> +
> +        cpu +=3D s->first_a55_idx;
> +        break;
> +    case CORTEX_M7_DOMAIN:
> +        cpu =3D s->m7_idx;
> +        break;
> +    default:
> +       break;
> +    }
> +
> +    cpu_state =3D qemu_get_cpu(cpu);
> +
> +    if (cpu_state) {
> +        addr <<=3D 2;
> +
> +        trace_imx95_src_pwr_cpu(cpu, power_down ? "DOWN" : "UP", addr);
> +
> +        cpu =3D object_property_get_uint(OBJECT(cpu_state),
> +                                       "mp-affinity", NULL);
> +
> +        if (power_down) {
> +            ret =3D arm_set_cpu_off(cpu);
> +        } else {
> +            ret =3D arm_set_cpu_on(cpu, addr, 0, STARTUP_EL, true);
> +        }
> +
> +        if (ret) {
> +            return;
> +        }
> +    }
> +
> +    /* Mark power up/down completed */
> +    if (power_down) {
> +        s->pd_regs[pd][PD_FUNC_STAT] &=3D ~FUNC_STAT_RST_STAT;
> +        s->pd_regs[pd][PD_FUNC_STAT] |=3D FUNC_STAT_PSW_STAT  |
> +                                     FUNC_STAT_ISO_STAT  |
> +                                     FUNC_STAT_SSAR_STAT |
> +                                     FUNC_STAT_A55_HDSK_STAT |
> +                                     FUNC_STAT_MEM_STAT  |
> +                                     FUNC_STAT_SYSMAN_STAT;
> +    } else {
> +        s->pd_regs[pd][PD_FUNC_STAT] =3D FUNC_STAT_RST_STAT;
> +    }
> +}
> +
> +static uint64_t imx95_src_gpr_read(void *opaque, hwaddr offset,
> +                                   unsigned size)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(opaque);
> +    unsigned int reg =3D offset >> 2;
> +    uint32_t value =3D s->gp_regs[reg];
> +
> +    trace_imx95_src_read_gpr(offset, value);
> +
> +    return value;
> +}
> +
> +static void imx95_src_gpr_write(void *opaque, hwaddr offset, uint64_t va=
lue,
> +                                unsigned size)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(opaque);
> +    unsigned int reg =3D offset >> 2;
> +
> +    trace_imx95_src_write_gpr(offset, value);
> +
> +    s->gp_regs[reg] =3D value;
> +}
> +
> +static uint64_t imx95_src_pd_read(void *opaque, hwaddr offset, unsigned =
size)
> +{
> +    IMX95SRCBlock *blk =3D opaque;
> +    unsigned int reg =3D offset >> 2;
> +    uint32_t value =3D blk->src->pd_regs[blk->index][reg];
> +
> +    trace_imx95_src_read(blk->index, offset, value);
> +
> +    return value;
> +}
> +
> +static void imx95_src_pd_write(void *opaque, hwaddr offset, uint64_t val=
ue,
> +                               unsigned size)
> +{
> +    IMX95SRCBlock *blk =3D opaque;
> +    IMX95SRCState *s =3D blk->src;
> +    unsigned int reg =3D offset >> 2;
> +    uint32_t *pd_regs =3D s->pd_regs[blk->index];
> +
> +    trace_imx95_src_write_pd(blk->index, offset, value);
> +
> +    switch (reg) {
> +    case PD_SLICE_SW_CTRL:
> +        uint64_t pdn =3D (value ^ SLICE_SW_CTRL_PDN_SOFT);
> +        if (pdn && !(pd_regs[PD_AUTHEN_CTRL] & AUTHEN_CTRL_LPM_MODE)) {
> +            pd_regs[reg] =3D value;
> +            imx95_src_power_domain(s, blk->index, value &
> +                                   SLICE_SW_CTRL_PDN_SOFT);
> +            return;
> +        }
> +        break;
> +    default:
> +        break;
> +    }
> +
> +    pd_regs[reg] =3D value;
> +}
> +
> +static uint64_t imx95_src_mem_read(void *opaque, hwaddr offset, unsigned=
 size)
> +{
> +    IMX95SRCBlock *blk =3D opaque;
> +    uint32_t value;
> +    unsigned int reg =3D offset >> 2;
> +
> +    value =3D blk->src->mem_regs[blk->index][reg];
> +    trace_imx95_src_mem_read(blk->index, offset, value);
> +
> +    return value;
> +}
> +
> +static void imx95_src_mem_write(void *opaque, hwaddr offset, uint64_t va=
lue,
> +                                unsigned size)
> +{
> +    IMX95SRCBlock *blk =3D opaque;
> +    unsigned int reg =3D offset >> 2;
> +
> +    blk->src->mem_regs[blk->index][reg] =3D value;
> +    trace_imx95_src_mem_write(blk->index, offset, value);
> +}
> +
> +static const Property imx95_src_properties[] =3D {
> +    DEFINE_PROP_ARRAY("a55-reset-vecs", IMX95SRCState, a55_cores,
> +                      a55_reset_vecs, qdev_prop_uint64, uint64_t),
> +    DEFINE_PROP_LINK_ARRAY("a55-platform", IMX95SRCState, a55_platform_o=
bj_n,
> +                           a55_platform, TYPE_DEVICE, DeviceState *),
> +};
> +
> +/*
> + * Our device would not work correctly if the guest was doing
> + * unaligned access. This might not be a limitation on the real
> + * device but in practice there is no reason for a guest to access
> + * this device unaligned.
> + */
> +#define IMX95_SRC_VALID_ACCESS \
> +    .valid =3D {                 \
> +        .min_access_size =3D 4,  \
> +        .max_access_size =3D 4,  \
> +        .unaligned =3D false,    \
> +    }
> +
> +static const MemoryRegionOps imx95_src_gpr_ops =3D {
> +    .read =3D imx95_src_gpr_read,
> +    .write =3D imx95_src_gpr_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    IMX95_SRC_VALID_ACCESS,
> +};
> +
> +static const MemoryRegionOps imx95_src_pd_ops =3D {
> +    .read =3D imx95_src_pd_read,
> +    .write =3D imx95_src_pd_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    IMX95_SRC_VALID_ACCESS,
> +};
> +
> +static const MemoryRegionOps imx95_src_mem_ops =3D {
> +    .read =3D imx95_src_mem_read,
> +    .write =3D imx95_src_mem_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    IMX95_SRC_VALID_ACCESS,
> +};
> +
> +static void imx95_src_realize(DeviceState *dev, Error **errp)
> +{
> +    IMX95SRCState *s =3D IMX95_SRC(dev);
> +    int i;
> +
> +    if (s->a55_cores !=3D A55_CORE_COUNT) {
> +        error_setg(errp, "a55-reset-vecs must have %d entries, got %u",
> +                   A55_CORE_COUNT, s->a55_cores);
> +        return;
> +    }
> +
> +    s->first_a55_idx =3D find_first_cpu(ARM_CPU_TYPE_NAME("cortex-a55"))=
;
> +    s->m33_idx =3D find_first_cpu(ARM_CPU_TYPE_NAME("cortex-m33"));
> +    s->m7_idx =3D find_first_cpu(ARM_CPU_TYPE_NAME("cortex-m7"));
> +
> +    memory_region_init(&s->iomem, OBJECT(dev), TYPE_IMX95_SRC, 0x10000);
> +
> +    memory_region_init_io(&s->gpr_mem, OBJECT(dev), &imx95_src_gpr_ops, =
s,
> +                          TYPE_IMX95_SRC ".gpr", GEN_REGS_MAX * 4);
> +    memory_region_add_subregion(&s->iomem, 0, &s->gpr_mem);
> +
> +    for (i =3D 0; i < MAX_DOMAINS; i++) {
> +        g_autofree char *name =3D g_strdup_printf(TYPE_IMX95_SRC ".pd%d"=
, i);
> +
> +        s->pd_blk[i] =3D (IMX95SRCBlock) { .src =3D s, .index =3D i };
> +        memory_region_init_io(&s->pd_mem[i], OBJECT(dev), &imx95_src_pd_=
ops,
> +                              &s->pd_blk[i], name, PR_REGS_MAX * 4);
> +        memory_region_add_subregion(&s->iomem, SRC_PD_OFFSET(i),
> +                                    &s->pd_mem[i]);
> +    }
> +
> +    for (i =3D 0; i < MAX_MEM; i++) {
> +        g_autofree char *name =3D g_strdup_printf(TYPE_IMX95_SRC ".mem%d=
", i);
> +
> +        s->mem_blk[i] =3D (IMX95SRCBlock) { .src =3D s, .index =3D i };
> +        memory_region_init_io(&s->mem_mem[i], OBJECT(dev), &imx95_src_me=
m_ops,
> +                              &s->mem_blk[i], name, MEM_REGS_MAX * 4);
> +        memory_region_add_subregion(&s->iomem, imx95_src_mem_offset[i],
> +                                    &s->mem_mem[i]);
> +    }
> +
> +    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iomem);
> +}
> +
> +static void imx95_src_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    dc->realize =3D imx95_src_realize;
> +    device_class_set_legacy_reset(dc, imx95_src_reset);
> +    dc->vmsd =3D &vmstate_imx95_src;
> +    dc->desc =3D "i.MX95 System Reset Controller";
> +    device_class_set_props(dc, imx95_src_properties);
> +}
> +
> +static const TypeInfo imx95_src_info =3D {
> +    .name          =3D TYPE_IMX95_SRC,
> +    .parent        =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size =3D sizeof(IMX95SRCState),
> +    .class_init    =3D imx95_src_class_init,
> +};
> +
> +static void imx95_src_register_types(void)
> +{
> +    type_register_static(&imx95_src_info);
> +}
> +
> +type_init(imx95_src_register_types)
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index e5b8735f22..f2dd6e8f4a 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -75,6 +75,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true=
: files('imx8mp_analog.c'
>  system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.=
c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_ana=
log.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'=
))
> +system_ss.add(when: 'CONFIG_FSL_IMX95_SRC', if_true: files('imx95_src.c'=
))
>  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
>  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
>  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.=
c'))
> diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> index cb1e72da55..b95e119d81 100644
> --- a/hw/misc/trace-events
> +++ b/hw/misc/trace-events
> @@ -310,6 +310,16 @@ imx95_ccm_oscpll_write(uint32_t idx, const char *reg=
, uint64_t value) "oscpll[%u
>  imx95_ccm_lpcg_read(uint32_t idx, const char *reg, uint64_t value) "lpcg=
[%u][%s] =3D 0x%"PRIx64
>  imx95_ccm_lpcg_write(uint32_t idx, const char *reg, uint64_t value) "lpc=
g[%u][%s] <- 0x%"PRIx64
>
> +# imx95_src.c
> +imx95_src_read_gpr(uint64_t offset, uint32_t value) "gpr 0x%"PRIx64" val=
ue 0x%"PRIx32
> +imx95_src_write_gpr(uint64_t offset, uint32_t value) "gpr 0x%"PRIx64" va=
lue 0x%"PRIx32
> +imx95_src_read(int pd, uint64_t offset, uint32_t value) "pd %d reg 0x%"P=
RIx64" value 0x%"PRIx32
> +imx95_src_write_pd(int pd, uint64_t offset, uint32_t value) "pd %d reg 0=
x%"PRIx64" value 0x%"PRIx32
> +imx95_src_mem_read(int mem, uint64_t offset, uint32_t value) "mem %d reg=
 0x%"PRIx64" value 0x%"PRIx32
> +imx95_src_mem_write(int mem, uint64_t offset, uint32_t value) "mem %d re=
g 0x%"PRIx64" value 0x%"PRIx32
> +imx95_src_pwr_dom(int pd, const char *pwr) "Power Domain %d, %s"
> +imx95_src_pwr_cpu(int cpu, const char *pwr, uint64_t addr) "CPU %d, %s (=
addr 0x%"PRIx64")"
> +
>  # iotkit-sysinfo.c
>  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTK=
it SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
>  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoT=
Kit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> diff --git a/include/hw/misc/imx95_src.h b/include/hw/misc/imx95_src.h
> new file mode 100644
> index 0000000000..fe08f87d5e
> --- /dev/null
> +++ b/include/hw/misc/imx95_src.h
> @@ -0,0 +1,221 @@
> +/*
> + * i.MX95 System Reset Controller
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX95_SRC_H
> +#define IMX95_SRC_H
> +
> +#include "hw/core/sysbus.h"
> +#include "qemu/bitops.h"
> +#include "qemu/timer.h"
> +#include "qom/object.h"
> +
> +#define TYPE_IMX95_SRC "imx95.src"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMX95SRCState, IMX95_SRC)
> +
> +/* Register Fields */
> +
> +/* AUTHEN CTRL */
> +#define AUTHEN_CTRL_LPM_MODE     BIT(2)
> +
> +/* SLICE_SW_CTRL */
> +#define SLICE_SW_CTRL_PDN_SOFT   BIT(31)
> +
> +/* FUNC STAT */
> +#define FUNC_STAT_PSW_STAT       BIT(0)
> +#define FUNC_STAT_RST_STAT       BIT(2)
> +#define FUNC_STAT_ISO_STAT       BIT(4)
> +#define FUNC_STAT_SSAR_STAT      BIT(8)
> +#define FUNC_STAT_A55_HDSK_STAT  BIT(10)
> +#define FUNC_STAT_MEM_STAT       BIT(12)
> +#define FUNC_STAT_SYSMAN_STAT    BIT(14)
> +
> +enum IMX95PowerDomain {
> +    INVALID_DOMAIN =3D -1,
> +    ANA_DOMAIN,
> +    AON_DOMAIN,
> +    BBSM_DOMAIN,
> +    CAMERA_DOMAIN,
> +    CCMSRCGPC_DOMAIN,
> +    CORTEX_A55_CORE0_DOMAIN    =3D 5,
> +    CORTEX_A55_CORE1_DOMAIN,
> +    CORTEX_A55_CORE2_DOMAIN,
> +    CORTEX_A55_CORE3_DOMAIN,
> +    CORTEX_A55_CORE4_DOMAIN,
> +    CORTEX_A55_CORE5_DOMAIN,
> +    CORTEX_A55_PLATFORM_DOMAIN =3D 11,
> +    DRAM_DOMAIN,
> +    DISPLAY_DOMAIN,
> +    GPU_DOMAIN,
> +    HSIO_TOP_DOMAIN,
> +    HSIO_WAON_DOMAIN,
> +    CORTEX_M7_DOMAIN,
> +    NETC_DOMAIN,
> +    NOC_DOMAIN,
> +    NPU_DOMAIN,
> +    VPU_DOMAIN,
> +    WAKEUP_DOMAIN,
> +    MAX_DOMAINS
> +};
> +
> +#define A55_CORE_COUNT (CORTEX_A55_PLATFORM_DOMAIN - CORTEX_A55_CORE0_DO=
MAIN)
> +
> +enum IMX95Mem {
> +    AON_MEM,
> +    CAMERA_MEM,
> +    CORTEX_A55_CORE0_MEM,
> +    CORTEX_A55_CORE1_MEM,
> +    CORTEX_A55_CORE2_MEM,
> +    CORTEX_A55_CORE3_MEM,
> +    CORTEX_A55_CORE4_MEM,
> +    CORTEX_A55_CORE5_MEM,
> +    CORTEX_A55_PLATFORM_MEM0,
> +    CORTEX_A55_PLATFORM_MEM1,
> +    DRAM_MEM,
> +    DISPLAY_MEM,
> +    GPU_MEM,
> +    HSIO_MEM,
> +    CORTEX_M7_MEM,
> +    NETC_MEM,
> +    NOC_MEM0,
> +    NOC_MEM1,
> +    NPU_MEM,
> +    VPU_MEM,
> +    WAKEUP_MEM,
> +    MAX_MEM
> +};
> +
> +enum IMX95SRCGeneralRegs {
> +    AUTHEN_CTRL                 =3D 0x04 / 4,
> +    SRTMR                       =3D 0x14 / 4,
> +    SRMASK                      =3D 0x18 / 4,
> +    SBMR1                       =3D 0x40 / 4,
> +    SBMR2                       =3D 0x44 / 4,
> +    SMRSR                       =3D 0x4C / 4,
> +    SRESR                       =3D 0x50 / 4,
> +    GPR1                        =3D 0x54 / 4,
> +    GPR2                        =3D 0x58 / 4,
> +    GPR3                        =3D 0x5C / 4,
> +    GPR4                        =3D 0x60 / 4,
> +    GPR5                        =3D 0x64 / 4,
> +    GPR6                        =3D 0x68 / 4,
> +    GPR7                        =3D 0x6C / 4,
> +    GPR8                        =3D 0x70 / 4,
> +    GPR9                        =3D 0x74 / 4,
> +    GPR10                       =3D 0x78 / 4,
> +    GPR11                       =3D 0x7C / 4,
> +    GPR12                       =3D 0x80 / 4,
> +    GPR13                       =3D 0x84 / 4,
> +    GPR14                       =3D 0x88 / 4,
> +    GPR15                       =3D 0x8C / 4,
> +    GPR16                       =3D 0x90 / 4,
> +    GPR17                       =3D 0x94 / 4,
> +    GPR18                       =3D 0x98 / 4,
> +    GPR19                       =3D 0x9C / 4,
> +    GPR20                       =3D 0x100 / 4,
> +    RESET_EVENT_SSAR_ACK_CTRL   =3D 0x108 / 4,
> +    A55_DENY_STAT               =3D 0x114 / 4,
> +    EVENT_RESET_SYSMAN_ACK_CTRL =3D 0x118 / 4,
> +    SRMR0                       =3D 0x120 / 4,
> +    SRMR1,
> +    SRMR2,
> +    SRMR3,
> +    SRMR4,
> +    SRMR5,
> +    SRMR6,
> +    SRMR7,
> +    SRMR8,
> +    SRMR9,
> +    SRMR10,
> +    SRMR11,
> +    SRMR12,
> +    SRMR13                      =3D 0x154 / 4,
> +    SRDR                        =3D 0x1C0 / 4,
> +    SMMU_OPERATIONAL_STAT       =3D 0x1C4 / 4,
> +    GEN_REGS_MAX
> +};
> +
> +enum IMX95SRCPowerRegionRegs {
> +    PD_AUTHEN_CTRL       =3D 0x4 / 4,
> +    PD_LPM_SETTING0      =3D 0x10 / 4,
> +    PD_LPM_SETTING1      =3D 0x14 / 4,
> +    PD_LPM_SETTING2      =3D 0x18 / 4,
> +    PD_SLICE_SW_CTRL     =3D 0x20 / 4,
> +    PD_IRST_REQ_CTRL     =3D 0x24 / 4,
> +    PD_A55_HDSK_ACK_CTRL =3D 0x40 / 4,
> +    PD_A55_HDSK_ACK_STAT =3D 0x44 / 4,
> +    PD_SYSMAN_ACK_CTRL   =3D 0x48 / 4,
> +    PD_SYSMAN_ACK_STAT   =3D 0x4C / 4,
> +    PD_SSAR_ACK_CTRL     =3D 0x50 / 4,
> +    PD_SSAR_ACK_STAT     =3D 0x54 / 4,
> +    PD_PSW_ACK_CTRL0     =3D 0x80 / 4,
> +    PD_PSW_ACK_CTRL1     =3D 0x84 / 4,
> +    PD_PSW_ACK_STAT      =3D 0x88 / 4,
> +    PD_UPI_STAT0         =3D 0xA0 / 4,
> +    PD_UPI_STAT1         =3D 0xA4 / 4,
> +    PD_UPI_STAT2         =3D 0xA8 / 4,
> +    PD_UPI_STAT3         =3D 0xAC / 4,
> +    PD_FSM_STAT          =3D 0xB0 / 4,
> +    PD_FUNC_STAT         =3D 0xB4 / 4,
> +    PD_RSTR_STAT         =3D 0xB8 / 4,
> +    PR_REGS_MAX
> +};
> +
> +enum IMX95SRCMemRegs {
> +    MEM_CTRL             =3D 0x04 / 4,
> +    MEM_STAT             =3D 0x18 / 4,
> +    MEM_REGS_MAX
> +};
> +
> +typedef struct IMX95SRCBlock {
> +    IMX95SRCState *src;
> +    int index;
> +} IMX95SRCBlock;
> +
> +struct IMX95SRCState {
> +    /* <private> */
> +    SysBusDevice parent_obj;
> +
> +    /* <public> */
> +    MemoryRegion iomem;
> +    MemoryRegion gpr_mem;
> +    MemoryRegion pd_mem[MAX_DOMAINS];
> +    MemoryRegion mem_mem[MAX_MEM];
> +    IMX95SRCBlock pd_blk[MAX_DOMAINS];
> +    IMX95SRCBlock mem_blk[MAX_MEM];
> +
> +    uint32_t gp_regs[GEN_REGS_MAX];
> +    uint32_t pd_regs[MAX_DOMAINS][PR_REGS_MAX];
> +    uint32_t mem_regs[MAX_MEM][MEM_REGS_MAX];
> +
> +    uint32_t a55_cores;
> +    uint32_t a55_platform_obj_n;
> +
> +    /*
> +     * CPU indexes computed on init
> +     */
> +    int first_a55_idx;
> +    int m33_idx;
> +    int m7_idx;
> +
> +    /*
> +     * Property set from board init, pointing to BLKCTRL_AON_S addresses
> +     * that hold the CPU reset vectors (set beforehand by the SM)
> +     */
> +    uint64_t *a55_reset_vecs;
> +
> +    /*
> +     * Link array set from board init, pointing to instances of the
> +     * HW modules that should be reinitialized on reboot of the
> +     * A55 platform.
> +     */
> +    DeviceState **a55_platform;
> +};
> +
> +#endif /* IMX95_SRC_H */
> --
> 2.53.0
>
>

