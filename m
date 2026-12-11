Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABD9606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PR5MSu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0Vy-0002dx-UB; Fri, 11 Dec 2026 08:18:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc0Vv-0002cr-PE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:18:19 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc0Vr-00045V-OL
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:18:19 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c55b2b09e44so149436266b.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:18:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796995094; cv=none;
 d=google.com; s=arc-20260327;
 b=qMr/uIqCesW11oA+6RrRqAeUTenRRkGHyqBhV69Mb2xpmYFRT1Cr+jp7AauENIo6/A
 v+wEgNW+pKl0+Jw1EqziVpXLh1PKHd74sag7U5eYvGufw6iVubvhJeSVp7Au72rByAdD
 cr3xG1Fj/poa6pupGT7OKBNm2VlF0slJ1cvtiejcIPDWHqLBI1rFXe8gl732B/mvyeOw
 IuvHAWsPjJzqD/r8ZT0auoDgdp6LKIaRJGTSQLyQlWIQKiziZGNsMR1PgEaX3cucnqO2
 o5QM/GTIjwVscPwAXp9AJxunhCERqN+nMiLasKnO34yOvrhqjA60FKzMKH135ygo55ne
 Ay3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XJqNggdB5HoSYhfDrQLMvRMgqmDfu/oGL9MzgXbjQOU=;
 fh=KX/JuILfwUCWVILbLtm8JEPtBDJme1cLauDhuvBxAFE=;
 b=WrG6OL8xwVv5biDZbJFvxSoPKayE4hmuuWdSoHyFXF/DLP3kDPhTsy5p1RGzd2RvuI
 NDwxPM1cIt61wVscuEYGI4shZKEzuW5fboj2ocfH2wwsgIkRq+no7lXB6uBfCA/IW30b
 OSrzXNbnEYHezkBZbYdpLa2SUnvmvW+V8Sg/SEQwmgsZbRrlHQfvisbG8nUeHMWpQDt4
 +CSh2sxFt/fhsuLAUwvGIqNm5Y4DosB01Ur2spKmKJj/Wd8SIKiVv0DF+eN44GBYi9me
 Hg4duAfjX3JWKSZDJstP0gonx+MUT00MAGdYVendHaJkVa7f/LSSsM5SYU0A01q7mMLb
 pG1Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796995094; x=1797599894; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XJqNggdB5HoSYhfDrQLMvRMgqmDfu/oGL9MzgXbjQOU=;
 b=q+PR5MSuWUY+RjNXwQSNlyOeF5udOclMCziCM0A+HSLIodJ1j0ie+tG82Av2pXQzd/
 7MN99ND0LoqVMHeij4eUxn8jKoli9QrrzEMab4Tkc/b+UGoWQaUcJNuOYp3tKueYXKjN
 aKj7U/pNIsQVOmf4NVr60w4gvEsBn2DVwsMh0pfqd5Pc57dJKXQBV4StOlYzDyXKKQLz
 rm6fRnjR6euJ5xehokcaA41tTuef1wZ0/JMl9v3844p+Tnxq63xGsO71WZSN6+lVBHrZ
 gZtGeXNxoislSZbZHwyM/Qe19rBf2RIoQslom21IboD76SsmwnIZFnM/KPbaiTsphOp0
 vQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995094; x=1797599894;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XJqNggdB5HoSYhfDrQLMvRMgqmDfu/oGL9MzgXbjQOU=;
 b=B/rIFvlGUMyaVCeOL+75kz5OiBHEzFw9Jgz4lOdNmoiEV72MvXVAfwmF8lBh2MV6GJ
 7StcVtpLNxPfn2pl/aPOvm71OM0bwLDUUi9ohLd0jNOMZclDs4cZZkPqlobEjI7D2HRy
 NPTwknmGmEL8zg7hQGAV4LSAP/acngQJ6RSUycTSRhss3SPYDARsfouBdEz8KzbkyZ7s
 6gzgHhmhUlN4i7PnARUzvArhJcgkNHKlhP7xZHf4RTwvbOQSOj6d/ite8CQgg0X+A++P
 7YWLlCPl6Owkd8NKNrd7J3Cq1RucOC+A4suc3JTaIzAtBEMiy4EZ2fjaEFOYXvSmX9yo
 DYmA==
X-Gm-Message-State: AB4q+uFh9tgU65GNqRG4oln+pjnmTmNQtJKttozwHS41kh90Eeg9LbOw
 Oh+2obqKtSpPP/z46AWgi8MHYvOfd1wLUj7FS3W6BfwM8RzhXIrSJos+81plZTlqik+5uXu2jef
 OdLNOnLpI4Rpyq3v7iJq8Q0+kiJs5PfM=
X-Gm-Gg: AZFdTZeZYlcOaYLbjNA4XrlxtpOtdj4oaosfX5SG7aLWZZVHpJ3SfO3D4XyjUBoslNH
 PHj5KLanMTvNOKNSeDPKkquTC3QfFBqvH419dzmv/VYNEqmbAe+GsH4HZl4Sicun3C0/asCMzKo
 nsfhn84PQj0HfWab8PeZoi43GbXsTzbiOnXuOI1Gnmgt6peyrJK6cUNfEq5uD8YbQBm65lgEU7M
 S/KN22j+4tdAEg81kSsSBBaxeeQhl88T5b90p0LZ6fq9YbOE2Zn7jWbL5KuuEea5A15tClrNhc2
 RAK4hse7FFkNFRlvjRgbSjKPlUy6ttaGTtqyRsghu97iBOEt8JyMznvA2AsQVnp4Xmreda+kvDZ
 VhpjgSYDKTvwCp6/D22hAhl2djUeuCYbsxrlgxowWcaGJzMf4BZW5YMRTadvJFxq7uSiv+6boO0
 jrXxISKUGaHtycTHKPVtC3CzPTm0oggWk=
X-Received: by 2002:a17:907:2d87:b0:c55:8652:d133 with SMTP id
 a640c23a62f3a-c55d1171e55mr192066666b.28.1796995093802; Fri, 11 Dec 2026
 05:18:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-3-radu.pascale@nxp.com>
 <CAHDi9tqp=0i2wODz27okMi5URE1vBGJO7YQ8ax2GHpUtEGTjyg@mail.gmail.com>
In-Reply-To: <CAHDi9tqp=0i2wODz27okMi5URE1vBGJO7YQ8ax2GHpUtEGTjyg@mail.gmail.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 07:18:01 -0600
X-Gm-Features: Aa3M54rpEPeNuruhzQj232cfR783hTPJvhoUBZn9Ux55LuxYuU2BOKCrY3QThFY
Message-ID: <CAHDi9tq3EQkPaFfx9SsG-qNbEpYSF7NzTFVKYBv+pLBKqNs2Ag@mail.gmail.com>
Subject: Re: [PATCH 2/9] hw/misc: Add i.MX95 CCM implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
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

Sorry, the test-hmp / a55-platform leak note above was pasted here by
mistake, it belongs to patch 3/9 (SRC) :(

For this patch (hw/misc/imx95_ccm.c), I found a few issues:

In imx95_gpr_read()/write(), gpr_mem is registered with size 0x500 while
IMX95_CCM_GPR_MAX is 16 (0x100 bytes per row). Accessing offset >=3D 0x100
(e.g. readl 0x44454900 via qtest) triggers UBSan:

../hw/misc/imx95_ccm.c:185:24: runtime error: index 16 out of bounds
for type 'uint32_t'

In imx95_oscpll_read() and imx95_lpcg_read(), accessing offsets 0x34 or
0x38 within a 0x40 block (e.g. readl 0x44455034 or readl 0x44458034)
evaluates reg =3D 13, indexing both s->oscpll / s->lpcg and the global
oscpll_lpcg_regs array out of bounds, crashing QEMU under ASan:

../hw/misc/imx95_ccm.c:228:22: runtime error: index 13 out of bounds
for type 'uint32_t'
../hw/misc/imx95_ccm.c:230:56: runtime error: index 13 out of bounds
for type 'char *'
ERROR: AddressSanitizer: global-buffer-overflow ... in imx95_oscpll_read

Adding bounds checks on the computed indices (and logging
LOG_GUEST_ERROR) along with .valid constraints on imx95_ccm_ops would
prevent this.

Also, vmstate_imx95_ccm serializes clk_root, gpr, and oscpll, but omits
lpcg, and you can switch from device_class_set_legacy_reset() to
ResettableClass (rc->phases.hold).

El vie, 11 dic 2026 a la(s) 4:11=E2=80=AFa.m., Alejandro Lucero
(aleszlucero@gmail.com) escribi=C3=B3:
>
> Running test-hmp (/aarch64/hmp/imx95-evk) with LeakSanitizer enabled
> fails with a 106-byte direct leak in print_type_str()
> (qapi/string-output-visitor.c):
>
> Direct leak of 106 byte(s) in 5 object(s) allocated from:
> #0 in malloc
> ...
> #5 in print_type_str ../qapi/string-output-visitor.c:282
> #6 in visit_type_str ../qapi/qapi-visit-core.c:349
> #7 in get_link ../hw/core/qdev-properties.c:1108
> #8 in get_prop_array ../hw/core/qdev-properties.c:835
>
> This happens when info qtree prints the 6-element
> DEFINE_PROP_LINK_ARRAY("a55-platform", ...) property, hitting an
> existing leak in StringOutputVisitor when visiting lists of strings.
> Since ASan/LSan CI jobs run test-hmp, merging this before
> StringOutputVisitor is fixed will break CI.
> Also, can switch from device_class_set_legacy_reset() to
> ResettableClass (rc->phases.hold).
>
> El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
> (radu.pascale@nxp.com) escribi=C3=B3:
> >
> > From: Simona Toaca <simona.toaca@nxp.com>
> >
> > The Clock Control Module implementation provides the needed register
> > interface for the software to set/read clock frequencies and other
> > settings with which this module is concerned. Internally, no clock
> > frequencies are computed yet, since there is no need.
> >
> > Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> > Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> > ---
> >  hw/misc/Kconfig             |   4 +
> >  hw/misc/imx95_ccm.c         | 424 ++++++++++++++++++++++++++++++++++++
> >  hw/misc/meson.build         |   1 +
> >  hw/misc/trace-events        |  10 +
> >  include/hw/misc/imx95_ccm.h |  87 ++++++++
> >  5 files changed, 526 insertions(+)
> >  create mode 100644 hw/misc/imx95_ccm.c
> >  create mode 100644 include/hw/misc/imx95_ccm.h
> >
> > diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> > index b9f95bc5ba..cadfcac789 100644
> > --- a/hw/misc/Kconfig
> > +++ b/hw/misc/Kconfig
> > @@ -137,6 +137,10 @@ config FSL_IMX8MP_CCM
> >  config FSL_IMX95_ANALOG
> >      bool
> >
> > +config FSL_IMX95_CCM
> > +    bool
> > +    select IMX_CCM
> > +
> >  config STM32_RCC
> >      bool
> >
> > diff --git a/hw/misc/imx95_ccm.c b/hw/misc/imx95_ccm.c
> > new file mode 100644
> > index 0000000000..4ff9ee909e
> > --- /dev/null
> > +++ b/hw/misc/imx95_ccm.c
> > @@ -0,0 +1,424 @@
> > +/*
> > + * i.MX 95 CCM IP block emulation code
> > + *
> > + * Copyright 2025 NXP
> > + *
> > + * Author: Simona Toaca, <simona.toaca@nxp.com>
> > + *
> > + * Based on hw/misc/imx8mp_ccm.c
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + */
> > +
> > +#include "qemu/osdep.h"
> > +#include "qemu/log.h"
> > +
> > +#include "hw/misc/imx95_ccm.h"
> > +#include "migration/vmstate.h"
> > +#include "qapi/error.h"
> > +#include "trace.h"
> > +
> > +#define CLOCK_ROOT_INDEX(offset)   ((offset) / 0x80)
> > +#define CLOCK_ROOT_BITOP(offset)   ((offset) % 0x80)
> > +
> > +#define GPR_INDEX(offset)   ((offset) >> 4)
> > +#define GPR_BITOP(offset)   ((offset) & (hwaddr)0xF)
> > +
> > +#define OSCPLL_LPCG_INDEX(offset)   ((offset) / 0x40)
> > +#define OSCPLL_LPCG_REG(offset)     (((offset) % 0x40) >> 2)
> > +
> > +#define CCM_AUTHEN_RESET        (0xFFFF0000)
> > +#define CCM_STATUS1_RESET       (0x0000FFFF)
> > +#define OSCPLL_DIRECT_RESET     (0x00000001)
> > +#define LPCG_DIRECT_RESET       (0x000F0001)
> > +#define CCM_DIRECT_ON           BIT(0)
> > +#define CCM_STATUS0_ON          BIT(0)
> > +
> > +static void imx95_ccm_reset(DeviceState *dev)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(dev);
> > +    int i;
> > +
> > +    memset(s->clk_root, 0, sizeof(s->clk_root));
> > +    memset(s->gpr, 0, sizeof(s->gpr));
> > +    memset(s->oscpll, 0, sizeof(s->oscpll));
> > +    memset(s->lpcg, 0, sizeof(s->lpcg));
> > +
> > +    for (i =3D 0; i < IMX95_CCM_CLK_ROOTS_MAX; i++) {
> > +        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> > +    }
> > +
> > +    /* Odd columns hold the GPR AUTHEN registers */
> > +    for (i =3D 1; i < IMX95_CCM_GPR_MAX; i +=3D 2) {
> > +        s->gpr[IMX95_GPR_SHARED][i] =3D CCM_AUTHEN_RESET;
> > +        s->gpr[IMX95_GPR_PRIVATE][i] =3D CCM_AUTHEN_RESET;
> > +    }
> > +
> > +    for (i =3D 0; i < IMX95_CCM_OSCPLL_MAX; i++) {
> > +        s->oscpll[IMX95_OSCPLL_DIRECT][i] =3D OSCPLL_DIRECT_RESET;
> > +        s->oscpll[IMX95_OSCPLL_STATUS0][i] =3D CCM_STATUS0_ON;
> > +        s->oscpll[IMX95_OSCPLL_STATUS1][i] =3D CCM_STATUS1_RESET;
> > +        s->oscpll[IMX95_OSCPLL_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> > +    }
> > +
> > +    for (i =3D 0; i < IMX95_CCM_LPCG_MAX; i++) {
> > +        s->lpcg[IMX95_LPCG_DIRECT][i] =3D LPCG_DIRECT_RESET;
> > +        s->lpcg[IMX95_LPCG_STATUS0][i] =3D CCM_STATUS0_ON;
> > +        s->lpcg[IMX95_LPCG_STATUS1][i] =3D CCM_STATUS1_RESET;
> > +        s->lpcg[IMX95_LPCG_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> > +    }
> > +}
> > +
> > +enum {
> > +    CLOCK_ROOT_BITOP_NONE   =3D 0x00,
> > +    CLOCK_ROOT_BITOP_SET    =3D 0x04,
> > +    CLOCK_ROOT_BITOP_CLR    =3D 0x08,
> > +    CLOCK_ROOT_BITOP_TOG    =3D 0x0C,
> > +    CLOCK_ROOT_BITOP_STATUS =3D 0x20,
> > +    CLOCK_ROOT_BITOP_AUTHEN =3D 0x30
> > +};
> > +
> > +enum {
> > +    GPR_BITOP_NONE   =3D 0x00,
> > +    GPR_BITOP_SET    =3D 0x04,
> > +    GPR_BITOP_CLR    =3D 0x08,
> > +    GPR_BITOP_TOG    =3D 0x0C,
> > +};
> > +
> > +static const char *clk_root_regs[] =3D {
> > +    [CLOCK_ROOT_BITOP_NONE]    =3D "CTRL",
> > +    [CLOCK_ROOT_BITOP_SET]     =3D "CTRL SET",
> > +    [CLOCK_ROOT_BITOP_CLR]     =3D "CTRL CLR",
> > +    [CLOCK_ROOT_BITOP_TOG]     =3D "CTRL TOG",
> > +    [CLOCK_ROOT_BITOP_STATUS]  =3D "STATUS",
> > +    [CLOCK_ROOT_BITOP_AUTHEN]  =3D "AUTHEN",
> > +};
> > +
> > +static const char *oscpll_lpcg_regs[IMX95_OSCPLL_MAX_REGS] =3D {
> > +    [IMX95_OSCPLL_DIRECT]      =3D "DIRECT",
> > +    [IMX95_OSCPLL_LPM_STATUS0] =3D "LPM_STATUS0",
> > +    [IMX95_OSCPLL_LPM_STATUS1] =3D "LPM_STATUS1",
> > +    [IMX95_OSCPLL_LPM0]        =3D "LPM0",
> > +    [IMX95_OSCPLL_LPM1]        =3D "LPM1",
> > +    [IMX95_OSCPLL_LPM_CUR]     =3D "LPM_CUR",
> > +    [IMX95_OSCPLL_STATUS0]     =3D "STATUS0",
> > +    [IMX95_OSCPLL_STATUS1]     =3D "STATUS1",
> > +    [IMX95_OSCPLL_AUTHEN]      =3D "AUTHEN",
> > +};
> > +
> > +static uint64_t imx95_clk_root_read(void *opaque, hwaddr offset,
> > +                                    unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t bitop =3D CLOCK_ROOT_BITOP(offset);
> > +    const uint32_t index =3D CLOCK_ROOT_INDEX(offset);
> > +    uint64_t value =3D 0;
> > +
> > +    switch (bitop) {
> > +    case CLOCK_ROOT_BITOP_NONE:
> > +    case CLOCK_ROOT_BITOP_SET:
> > +    case CLOCK_ROOT_BITOP_CLR:
> > +    case CLOCK_ROOT_BITOP_TOG:
> > +        value =3D s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index];
> > +        break;
> > +    case CLOCK_ROOT_BITOP_STATUS:
> > +        value =3D s->clk_root[IMX95_CLOCK_ROOT_STATUS][index];
> > +        break;
> > +    case CLOCK_ROOT_BITOP_AUTHEN:
> > +        value =3D s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index];
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRI=
x "\n",
> > +                      __func__, offset);
> > +        return 0;
> > +    }
> > +
> > +    trace_imx95_ccm_clk_root_read(index, clk_root_regs[bitop], value);
> > +
> > +    return value;
> > +}
> > +
> > +static void imx95_clk_root_write(void *opaque, hwaddr offset,
> > +                                 uint64_t value, unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t bitop =3D CLOCK_ROOT_BITOP(offset);
> > +    const uint32_t index =3D CLOCK_ROOT_INDEX(offset);
> > +
> > +    switch (bitop) {
> > +    case CLOCK_ROOT_BITOP_NONE:
> > +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] =3D value;
> > +        break;
> > +    case CLOCK_ROOT_BITOP_SET:
> > +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] |=3D value;
> > +        break;
> > +    case CLOCK_ROOT_BITOP_CLR:
> > +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] &=3D ~value;
> > +        break;
> > +    case CLOCK_ROOT_BITOP_TOG:
> > +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] ^=3D value;
> > +        break;
> > +    case CLOCK_ROOT_BITOP_STATUS:
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "%s: write to read-only offset 0x%" HWADDR_PRIx =
"\n",
> > +                      __func__, offset);
> > +        return;
> > +    case CLOCK_ROOT_BITOP_AUTHEN:
> > +        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index] =3D value;
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRI=
x "\n",
> > +                      __func__, offset);
> > +        return;
> > +    }
> > +
> > +    trace_imx95_ccm_clk_root_write(index, clk_root_regs[bitop], value)=
;
> > +}
> > +
> > +static uint64_t imx95_gpr_read(void *opaque, hwaddr offset, unsigned s=
ize)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t row =3D offset / GPR_PRIVATE_BASE_OFFSET;
> > +    const uint32_t col =3D GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET)=
;
> > +    uint64_t value;
> > +
> > +    value =3D s->gpr[row][col];
> > +
> > +    trace_imx95_ccm_gpr_read(row =3D=3D IMX95_GPR_PRIVATE ? "PRIVATE" =
: "SHARED",
> > +                             col / 2, col % 2 ? "_AUTHEN" : "", value)=
;
> > +
> > +    return value;
> > +}
> > +
> > +static void imx95_gpr_write(void *opaque, hwaddr offset,
> > +                            uint64_t value, unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t row =3D offset / GPR_PRIVATE_BASE_OFFSET;
> > +    const uint32_t col =3D GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET)=
;
> > +    const uint32_t bitop =3D GPR_BITOP(offset);
> > +
> > +    switch (bitop) {
> > +    case GPR_BITOP_NONE:
> > +        s->gpr[row][col] =3D value;
> > +        break;
> > +    case GPR_BITOP_SET:
> > +        s->gpr[row][col] |=3D value;
> > +        break;
> > +    case GPR_BITOP_CLR:
> > +        s->gpr[row][col] &=3D ~value;
> > +        break;
> > +    case GPR_BITOP_TOG:
> > +        s->gpr[row][col] ^=3D value;
> > +        break;
> > +    }
> > +
> > +    trace_imx95_ccm_gpr_write(row =3D=3D IMX95_GPR_PRIVATE ? "PRIVATE"=
 : "SHARED",
> > +                              col / 2, col % 2 ? "_AUTHEN" : "", value=
);
> > +}
> > +
> > +static uint64_t imx95_oscpll_read(void *opaque, hwaddr offset,
> > +                                  unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> > +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> > +    uint64_t value;
> > +
> > +    value =3D s->oscpll[reg][index];
> > +
> > +    trace_imx95_ccm_oscpll_read(index, oscpll_lpcg_regs[reg], value);
> > +
> > +    return value;
> > +}
> > +
> > +static void imx95_oscpll_write(void *opaque, hwaddr offset,
> > +                               uint64_t value, unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> > +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> > +
> > +    switch (reg) {
> > +    case IMX95_OSCPLL_DIRECT:
> > +    case IMX95_OSCPLL_LPM0:
> > +    case IMX95_OSCPLL_LPM1:
> > +    case IMX95_OSCPLL_AUTHEN:
> > +        s->oscpll[reg][index] =3D value;
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "%s: Write to read-only %s at 0x%" HWADDR_PRIx "=
\n",
> > +                      __func__, oscpll_lpcg_regs[reg], offset);
> > +        break;
> > +    }
> > +
> > +    trace_imx95_ccm_oscpll_write(index, oscpll_lpcg_regs[reg], value);
> > +}
> > +
> > +static uint64_t imx95_lpcg_read(void *opaque, hwaddr offset,
> > +                                unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> > +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> > +    uint64_t value;
> > +
> > +    value =3D s->lpcg[reg][index];
> > +
> > +    trace_imx95_ccm_lpcg_read(index, oscpll_lpcg_regs[reg], value);
> > +
> > +    return value;
> > +}
> > +
> > +static void imx95_lpcg_write(void *opaque, hwaddr offset,
> > +                             uint64_t value, unsigned size)
> > +{
> > +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> > +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> > +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> > +
> > +    trace_imx95_ccm_lpcg_write(index, oscpll_lpcg_regs[reg], value);
> > +
> > +    switch (reg) {
> > +    case IMX95_LPCG_DIRECT:
> > +        s->lpcg[reg][index] =3D value;
> > +        if (value & CCM_DIRECT_ON) {
> > +            s->lpcg[IMX95_LPCG_STATUS0][index] |=3D CCM_STATUS0_ON;
> > +        } else {
> > +            s->lpcg[IMX95_LPCG_STATUS0][index] &=3D ~CCM_STATUS0_ON;
> > +        }
> > +        break;
> > +    case IMX95_LPCG_LPM0:
> > +    case IMX95_LPCG_LPM1:
> > +    case IMX95_LPCG_LPM_CUR:
> > +    case IMX95_LPCG_AUTHEN:
> > +        s->lpcg[reg][index] =3D value;
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "%s: write to read-only %s at 0x%" HWADDR_PRIx "=
\n",
> > +                      __func__, oscpll_lpcg_regs[reg], offset);
> > +        break;
> > +    }
> > +}
> > +
> > +static const struct MemoryRegionOps imx95_ccm_ops[] =3D {
> > +    {
> > +        .read =3D imx95_clk_root_read,
> > +        .write =3D imx95_clk_root_write,
> > +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> > +        .impl =3D {
> > +            .min_access_size =3D 4,
> > +            .max_access_size =3D 4,
> > +            .unaligned =3D false,
> > +        },
> > +    },
> > +    {
> > +        .read =3D imx95_gpr_read,
> > +        .write =3D imx95_gpr_write,
> > +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> > +        .impl =3D {
> > +            .min_access_size =3D 4,
> > +            .max_access_size =3D 4,
> > +            .unaligned =3D false,
> > +        },
> > +    },
> > +    {
> > +        .read =3D imx95_oscpll_read,
> > +        .write =3D imx95_oscpll_write,
> > +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> > +        .impl =3D {
> > +            .min_access_size =3D 4,
> > +            .max_access_size =3D 4,
> > +            .unaligned =3D false,
> > +        },
> > +    },
> > +    {
> > +        .read =3D imx95_lpcg_read,
> > +        .write =3D imx95_lpcg_write,
> > +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> > +        .impl =3D {
> > +            .min_access_size =3D 4,
> > +            .max_access_size =3D 4,
> > +            .unaligned =3D false,
> > +        },
> > +    },
> > +};
> > +
> > +static void imx95_ccm_init(Object *obj)
> > +{
> > +    SysBusDevice *sd =3D SYS_BUS_DEVICE(obj);
> > +    IMX95CCMState *s =3D IMX95_CCM(obj);
> > +    int i;
> > +
> > +    struct {
> > +        MemoryRegion *region;
> > +        hwaddr offset;
> > +        uint64_t size;
> > +        const char *name;
> > +    } imx95_ccm_mem_regs[] =3D {
> > +        { &s->clk_root_mem, 0x0,
> > +          IMX95_CCM_CLK_ROOTS_MEM_SIZE, TYPE_IMX95_CCM ".clkroot" },
> > +        { &s->gpr_mem, 0x4800,
> > +          IMX95_CCM_GPR_MEM_SIZE, TYPE_IMX95_CCM ".gpr" },
> > +        { &s->oscpll_mem, 0x5000,
> > +          IMX95_CCM_OSCPLL_MEM_SIZE, TYPE_IMX95_CCM ".oscpll" },
> > +        { &s->lpcg_mem, 0x8000,
> > +          IMX95_CCM_LPCG_MEM_SIZE, TYPE_IMX95_CCM ".lpcg" },
> > +    };
> > +
> > +    memory_region_init(&s->iomem, obj, TYPE_IMX95_CCM, IMX95_CCM_MEM_S=
IZE);
> > +
> > +    for (i =3D 0; i < ARRAY_SIZE(imx95_ccm_mem_regs); i++) {
> > +        memory_region_init_io(imx95_ccm_mem_regs[i].region,
> > +                              obj,
> > +                              &imx95_ccm_ops[i],
> > +                              s,
> > +                              imx95_ccm_mem_regs[i].name,
> > +                              imx95_ccm_mem_regs[i].size);
> > +        memory_region_add_subregion(&s->iomem, imx95_ccm_mem_regs[i].o=
ffset,
> > +                                    imx95_ccm_mem_regs[i].region);
> > +    }
> > +
> > +    sysbus_init_mmio(sd, &s->iomem);
> > +}
> > +
> > +static const VMStateDescription imx95_ccm_vmstate =3D {
> > +    .name =3D TYPE_IMX95_CCM,
> > +    .version_id =3D 1,
> > +    .minimum_version_id =3D 1,
> > +    .fields =3D (const VMStateField[]) {
> > +        VMSTATE_UINT32_2DARRAY(clk_root, IMX95CCMState,
> > +                               IMX95_CLOCK_ROOT_MAX_REGS,
> > +                               IMX95_CCM_CLK_ROOTS_MAX),
> > +        VMSTATE_UINT32_2DARRAY(gpr, IMX95CCMState,
> > +                               IMX95_GPR_MAX_REGS,
> > +                               IMX95_CCM_GPR_MAX),
> > +        VMSTATE_UINT32_2DARRAY(oscpll, IMX95CCMState,
> > +                               IMX95_OSCPLL_MAX_REGS,
> > +                               IMX95_CCM_OSCPLL_MAX),
> > +        VMSTATE_END_OF_LIST()
> > +    },
> > +};
> > +
> > +static void imx95_ccm_class_init(ObjectClass *klass, const void *data)
> > +{
> > +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> > +
> > +    device_class_set_legacy_reset(dc, imx95_ccm_reset);
> > +    dc->vmsd  =3D &imx95_ccm_vmstate;
> > +    dc->desc  =3D "i.MX 95 Clock Control Module";
> > +}
> > +
> > +static const TypeInfo imx95_ccm_types[] =3D {
> > +    {
> > +        .name          =3D TYPE_IMX95_CCM,
> > +        .parent        =3D TYPE_IMX_CCM,
> > +        .instance_size =3D sizeof(IMX95CCMState),
> > +        .instance_init =3D imx95_ccm_init,
> > +        .class_init    =3D imx95_ccm_class_init,
> > +    },
> > +};
> > +
> > +DEFINE_TYPES(imx95_ccm_types);
> > diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> > index 5b3cf8ae4a..e5b8735f22 100644
> > --- a/hw/misc/meson.build
> > +++ b/hw/misc/meson.build
> > @@ -74,6 +74,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX7_SRC', if_true: f=
iles('imx7_src.c'))
> >  system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp=
_analog.c'))
> >  system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_cc=
m.c'))
> >  system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_a=
nalog.c'))
> > +system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.=
c'))
> >  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
> >  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
> >  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_ae=
s.c'))
> > diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> > index 962997a05d..cb1e72da55 100644
> > --- a/hw/misc/trace-events
> > +++ b/hw/misc/trace-events
> > @@ -300,6 +300,16 @@ imx31_ccm_write(const char *reg, uint32_t value) "=
reg[%s] <=3D 0x%" PRIx32
> >  imx95_analog_pll_read(int pll, uint64_t reg, uint32_t value)   "pll %d=
 reg 0x%"PRIx64" value 0x%"PRIx32
> >  imx95_analog_pll_write(int pll, uint64_t reg, uint32_t value)  "pll %d=
 reg 0x%"PRIx64" value 0x%"PRIx32
> >
> > +# imx95_ccm.c
> > +imx95_ccm_clk_root_read(uint32_t idx, const char *reg, uint64_t value)=
 "clk_root[%u][%s] =3D 0x%"PRIx64
> > +imx95_ccm_clk_root_write(uint32_t idx, const char *reg, uint64_t value=
) "clk_root[%u][%s] <- 0x%"PRIx64
> > +imx95_ccm_gpr_read(const char *type, uint32_t idx, const char *reg, ui=
nt64_t value) "GPR_%s%u%s =3D 0x%"PRIx64
> > +imx95_ccm_gpr_write(const char *type, uint32_t idx, const char *reg, u=
int64_t value) "GPR_%s%u%s <- 0x%"PRIx64
> > +imx95_ccm_oscpll_read(uint32_t idx, const char *reg, uint64_t value) "=
oscpll[%u][%s] =3D 0x%"PRIx64
> > +imx95_ccm_oscpll_write(uint32_t idx, const char *reg, uint64_t value) =
"oscpll[%u][%s] <- 0x%"PRIx64
> > +imx95_ccm_lpcg_read(uint32_t idx, const char *reg, uint64_t value) "lp=
cg[%u][%s] =3D 0x%"PRIx64
> > +imx95_ccm_lpcg_write(uint32_t idx, const char *reg, uint64_t value) "l=
pcg[%u][%s] <- 0x%"PRIx64
> > +
> >  # iotkit-sysinfo.c
> >  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "Io=
TKit SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> >  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "I=
oTKit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> > diff --git a/include/hw/misc/imx95_ccm.h b/include/hw/misc/imx95_ccm.h
> > new file mode 100644
> > index 0000000000..c0db4f8e64
> > --- /dev/null
> > +++ b/include/hw/misc/imx95_ccm.h
> > @@ -0,0 +1,87 @@
> > +/*
> > + * i.MX 95 CCM IP block emulation code
> > + *
> > + * Copyright 2025 NXP
> > + *
> > + * Author: Simona Toaca, <simona.toaca@nxp.com>
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + */
> > +
> > +#ifndef IMX95_CCM_H
> > +#define IMX95_CCM_H
> > +
> > +#include "hw/misc/imx_ccm.h"
> > +#include "qom/object.h"
> > +
> > +#define IMX95_CCM_MEM_SIZE (0xbff4)
> > +#define IMX95_CCM_CLK_ROOTS_MEM_SIZE (0x3d30 + 0x4)
> > +#define IMX95_CCM_GPR_MEM_SIZE       (0x4cfc - 0x4800 + 0x4)
> > +#define IMX95_CCM_OSCPLL_MEM_SIZE    (0x59b0 - 0x5000 + 0x4)
> > +#define IMX95_CCM_LPCG_MEM_SIZE      (0xbff0 - 0x8000 + 0x4)
> > +
> > +#define IMX95_CCM_CLK_ROOTS_MAX (123)
> > +#define IMX95_CCM_GPR_MAX (16)
> > +#define IMX95_CCM_OSCPLL_MAX (39)
> > +#define IMX95_CCM_LPCG_MAX (256)
> > +
> > +#define GPR_PRIVATE_BASE_OFFSET (0x400)
> > +
> > +#define TYPE_IMX95_CCM "imx95.ccm"
> > +OBJECT_DECLARE_SIMPLE_TYPE(IMX95CCMState, IMX95_CCM)
> > +
> > +enum IMX95ClockRootRegisters {
> > +    IMX95_CLOCK_ROOT_CONTROL =3D 0,
> > +    IMX95_CLOCK_ROOT_STATUS  =3D 1,
> > +    IMX95_CLOCK_ROOT_AUTHEN  =3D 2,
> > +    IMX95_CLOCK_ROOT_MAX_REGS
> > +};
> > +
> > +enum IMX95GPRRegisters {
> > +    IMX95_GPR_SHARED  =3D 0,
> > +    IMX95_GPR_PRIVATE =3D 1,
> > +    IMX95_GPR_MAX_REGS
> > +};
> > +
> > +enum IMX95OscPllRegisters {
> > +    IMX95_OSCPLL_DIRECT      =3D 0,
> > +    IMX95_OSCPLL_LPM_STATUS0 =3D 1,
> > +    IMX95_OSCPLL_LPM_STATUS1 =3D 2,
> > +    IMX95_OSCPLL_LPM0        =3D 4,
> > +    IMX95_OSCPLL_LPM1        =3D 5,
> > +    IMX95_OSCPLL_LPM_CUR     =3D 7,
> > +    IMX95_OSCPLL_STATUS0     =3D 8,
> > +    IMX95_OSCPLL_STATUS1     =3D 9,
> > +    IMX95_OSCPLL_AUTHEN      =3D 12,
> > +    IMX95_OSCPLL_MAX_REGS
> > +};
> > +
> > +enum IMX95LPCGRegisters {
> > +    IMX95_LPCG_DIRECT      =3D 0,
> > +    IMX95_LPCG_LPM_STATUS0 =3D 1,
> > +    IMX95_LPCG_LPM_STATUS1 =3D 2,
> > +    IMX95_LPCG_LPM0        =3D 4,
> > +    IMX95_LPCG_LPM1        =3D 5,
> > +    IMX95_LPCG_LPM_CUR     =3D 7,
> > +    IMX95_LPCG_STATUS0     =3D 8,
> > +    IMX95_LPCG_STATUS1     =3D 9,
> > +    IMX95_LPCG_AUTHEN      =3D 12,
> > +    IMX95_LPCG_MAX_REGS
> > +};
> > +
> > +struct IMX95CCMState {
> > +    IMXCCMState parent_obj;
> > +
> > +    MemoryRegion iomem;
> > +    MemoryRegion clk_root_mem;
> > +    MemoryRegion gpr_mem;
> > +    MemoryRegion oscpll_mem;
> > +    MemoryRegion lpcg_mem;
> > +
> > +    uint32_t clk_root[IMX95_CLOCK_ROOT_MAX_REGS][IMX95_CCM_CLK_ROOTS_M=
AX];
> > +    uint32_t gpr[IMX95_GPR_MAX_REGS][IMX95_CCM_GPR_MAX];
> > +    uint32_t oscpll[IMX95_OSCPLL_MAX_REGS][IMX95_CCM_OSCPLL_MAX];
> > +    uint32_t lpcg[IMX95_LPCG_MAX_REGS][IMX95_CCM_LPCG_MAX];
> > +};
> > +
> > +#endif /* IMX95_CCM_H */
> > --
> > 2.53.0
> >
> >

