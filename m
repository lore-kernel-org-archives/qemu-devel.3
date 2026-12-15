Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882FD606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JpNhUgyG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVQE-0003rQ-GX; Tue, 15 Dec 2026 11:30:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdVQ5-0003nB-DX
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:30:32 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdVQ1-0001sQ-W8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:30:27 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db763cec7so862037d50.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:30:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352224; cv=none;
 d=google.com; s=arc-20260327;
 b=DzjHyfogjeqmJpi325TQZqBua44bY9UP6qC//0mrzJlp6MUVvD080CjiNLfA3/tetM
 7ThIyWX3kZJjL0Wr3OJnh/b5UZo6MAKEbfvyknrHttXxj3W0pLMlEGs55juYPyS6GNd8
 cSGMlRYqad3J8IJH3yuIqRBWJFszPvXKBegDBAkdrz3kdcl1irRCJkd20ZBc1dCE7aif
 zoQ0tQ5w4InxE85BiKCHEY9UmLHKhs2wNLOLQl7JPLGlHbJ1WZXUDXYjjLQbIpth0h2u
 ciCmIafBDxadxrZfoZX+7WFJOAt+KwITCsXgZq2BFYjSl1ER08SEUZ9saDBLy8BlMqYv
 Ra0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 fh=cg+29im42tv9xxiOewPbNFeExw33PCv3NV1kyqu4dUA=;
 b=VmOVmBTDsWbVk3odXRlKOkIfWhp9TfXPvUgjzpR2qap4ose51j0A2/1h9UOJy7a90z
 ngGCNoMkqPL7Z0M2dTYrM+9NRqs3WLXYiyGRBXHwDtAipvOP87D8+E8tE0hnj1EHcYJ0
 sK9eqrEDqSwuaalIVX8RHii1Ttacc3cXW6YoLQ02pSO1xvpB+hSLiSBrXBL25Idkk9Wc
 mBkzytc9Nxd4R3T2OrA6kuidj0Ugdyvgcp9D90AIQdS3bIRsyRTmuEA/im2wrb7QrF1q
 S3663yL7GYqskxtLEO1vP3V2FS5dQtAGXpzWkaWYqDZJyF8BOvC5PqXwsHw0tM69/XQ5
 Yqeg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797352224; x=1797957024; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 b=JpNhUgyGKdt+ljOfBLUyujhWUNgVZuzPycSTvJLqAK83TNDd68ejJCyz93y2cyzah6
 RK2/0BgFlt4y0JOPECsBNPlTRvFmB1Zq6lhK5+iOaSWe4uqtSzVgmk66Eghc2pivYJse
 XpU3bFdqG0ADxnTIy3P76SkpVbyJLEXe6B1kWefMQCKqhMn0nbZLD4DdZmAKoC2puc01
 lvQg5O6ggj+hq4toBSYx/5rCD10n3okara5SjVLlnyafcqEIqJEr9MSQakD2jQmEXal4
 7wnCYGnr5MUuD26ypGb2LP94R99+sXG7ijHNjB3RjH9hLsy3AE0pVT3nNQT6IDh/tvoD
 /ePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352224; x=1797957024;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 b=C3JmfbQedW8RtNiUGSjRzL40KbVw0BK3f1PUEB6UFGZBAuuo40/6OTRcgEyqrH3ZrN
 7YnHz2cTqKMfxq3fRq2Eo4Yg/UfmP6EQK0/5jZQLcaJjOY2AoDlX+BbeLk368isZKP5v
 lYWNTP8U2oQUQ2k1Any1hRNAhJENp1XOvYKbkJkVfObX4lAPINuLpGjSkaNRPUSseRJ0
 Y9/wykdq/cgSAMyyFFrRNsPE0ozJCjaNfYdIdiQJSGsS1yAFkaO4cCrm3xbnIVGskkOj
 48vE/KiQbT9xwmXBJCXHRv+N0a2KaDahZBa8U5BNDHSoC6nFVHSPt4ciMnICGNuz5WqY
 UaBQ==
X-Gm-Message-State: AB4q+uFwXlgrNNqIrg5mRRmRWtaAdIENVvVeQ+0dJVY+nyPetdWIuJac
 Hgz2K1rNqnS9AiRLgdzAyGJt3g9aP0xcNNIS4j3k8Uzg79Z92GlXW02ihZT9pIjkyF0zcZNPJl0
 cFrRFYLlXYbtZ/OB8Q4MWRCkpN/MpM75Stsx259pFJg==
X-Gm-Gg: AZFdTZdBxdv69IQpuA0ZUxXWgOZjem3ynKQuhhLTdKfqBJY4GinU/CEwp6/LXD1IXqu
 8xDna+kl+xHWZsIV++5gDpYuSxNIDjoyxI11hUTGAw3ftJIH3FQQSXciwdTbBQJjRjKbihC6dYL
 DnLT6W7BTz4RhQXDFctj+RbSvDDCRpaSSROUiHkE0o2y4cMwTJTdxZSLH1YAbnvC67w/6A3ht5Z
 yatRB9133DbVbd2NpWi/2DspQA3Up1e6k4ESYdefuxx7Dv59vvqGA4W6G1oN3v3ACnwprKRzVUk
 mGVdmn2SkrXbpWvG7PjeGsONxr5cTXx1b5ssx8zRemxyc+HNOlgRKPSihm/9+Hqq5UafC72oqTX
 E3RiCkJifSNBWNgPcUuhSkLaaCbKdqf9GHoDA7eDpPzVkX5jJY7Q2e8JyHRJzPxH/LoIY3x6eOo
 HeeEwU6Thi+dJQ
X-Received: by 2002:a05:690e:118e:b0:680:3741:9715 with SMTP id
 956f58d0204a3-68093daa12fmr993571d50.151.1797352223566; Tue, 15 Dec 2026
 08:30:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
 <7d4ebda0-b863-48df-95f9-5662c2926070@oss.qualcomm.com>
In-Reply-To: <7d4ebda0-b863-48df-95f9-5662c2926070@oss.qualcomm.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 10:30:12 -0600
X-Gm-Features: Aa3M54ptjRjjvfqFXAygWBN22JxEJFvAgGeAjCR6y-GgWhtopMmV4qxHEqDNI_o
Message-ID: <CAEev2e8W9GSM3n8KtqrExPFnuj+Q=OZbdqJBKOK5ANd6omZdHQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe,

On Tue, Dec 15, 2026 at 1:33=E2=80=AFAM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 29/11/26 18:09, Anirudh Srinivasan wrote:
> > Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
> > Reset, DDR Control and other mischallaneous functionality.
>
> "miscellaneous"
>
> >
> > Minimal functionality is implemented for each device so that the
> > spacemit-k3 machine can boot up till U-Boot/EDK2.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---
> >   MAINTAINERS                          |   2 +
> >   hw/misc/meson.build                  |   1 +
> >   hw/misc/spacemit_k3_syscon.c         | 338 ++++++++++++++++++++++++++=
+++++++++
> >   hw/misc/trace-events                 |   8 +
> >   include/hw/misc/spacemit_k3_syscon.h |  80 +++++++++
> >   5 files changed, 429 insertions(+)
>
>
> > diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.=
c
> > new file mode 100644
> > index 0000000000..8761fd3a9a
> > --- /dev/null
> > +++ b/hw/misc/spacemit_k3_syscon.c
> > @@ -0,0 +1,338 @@
> > +/*
> > + * Spacemit K3 Syscons
> > + *
> > + * Control clocks, resets, ddr and misc functionality
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + *
> > + * Copyright 2026 Anirudh Srinivasan
> > + */
>
> > +#define BOOT_MODE_VALUE_NOR 0x10000200
> > +#define BOOT_MODE_VALUE_EMMC 0x10000000
> > +#define BOOT_MODE_VALUE_NAND 0x10000400
> > +#define BOOT_MODE_VALUE_UFS 0x10000600
> > +#define BOOT_MODE_VALUE_USB 0x10001000
> > +#define BOOT_MODE_VALUE_UART 0x10001800
>
>
> > +static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
> > +{
> > +    static const uint32_t boot_mode_values[] =3D {
> > +      [SPACEMIT_K3_BOOT_MODE_EMMC] =3D BOOT_MODE_VALUE_EMMC,
> > +      [SPACEMIT_K3_BOOT_MODE_NOR] =3D BOOT_MODE_VALUE_NOR,
> > +      [SPACEMIT_K3_BOOT_MODE_NAND] =3D BOOT_MODE_VALUE_NAND,
> > +      [SPACEMIT_K3_BOOT_MODE_UFS] =3D BOOT_MODE_VALUE_UFS,
> > +      [SPACEMIT_K3_BOOT_MODE_USB] =3D BOOT_MODE_VALUE_USB,
> > +      [SPACEMIT_K3_BOOT_MODE_UART] =3D BOOT_MODE_VALUE_UART,
> > +    };
> > +
> > +    if (boot_mode < 0 || boot_mode >=3D ARRAY_SIZE(boot_mode_values)) =
{
> > +        return BOOT_MODE_VALUE_NOR;
> > +    }
> > +
> > +    return boot_mode_values[boot_mode];
> > +}
>
> Looking at spacemit_k3_get_boot_mode(), sounds a convoluted way to
> handle machine-specific code; not sure hw/misc/ is appropriate.

I guess you're referring to spacemit_k3_boot_mode_value and not
spacemit_k3_get_boot_mode (the latter is in hw/riscv/spacemit_k3.c).

This function is used to match the boot_mode qdev property to a
register value and set the register to that in reset_hold. This
"syscon" holds the boot_mode register so it felt appropriate to do
here.

How would you suggest that I do this? Do the boot_mode->register value
lookup in the machine and just pass in the register value via a qdev
property? I think having the qdev property be something more human
readable (rather than a register value that is hard to decode).

Regards
Anirudh Srinivasan

