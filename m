Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC443606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Op+mU3mm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBWY-0005Eq-VK; Thu, 17 Dec 2026 08:27:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBWR-0005Ch-Ei
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:27:51 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBWP-0005D8-P8
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:27:51 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-680c21f000eso431339d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:27:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514068; cv=none;
 d=google.com; s=arc-20260327;
 b=lkQVPl7YcQV5ba0ngFXyxhqvtybbSSul+YCu4wUumkDA2JVgwrvfGzdpbcT6234f/E
 /NOVDZDh49VsW6weIJozFV2lyGVntdS12ETD7FEPlMxT2WKCBXWuarUZNrhCp64/q0dN
 p2J5oDV54QYOByGVpA2GlL4xgXBXuydr6XMWi3ODYZKD8bp8cWXRozGbrTYzNieX2dWk
 PCN1v7IAMhunueV3k4l5y1RipqZlWtu7wCSJbex4FSg24LY6S7Ycbhgbc0UXoR4u9uQL
 VzAwZEHU3qQwb2nqVH+O6oqbH7fqwz3hHtLyzq9rB7IHeNFRuJdY5bxONiG9fxuBZFm9
 Yc7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=MeAFRwkh6NJTFKK7JNgV5J+CHBV57fDR3EmuJVCIV8o3SIeGjvpLbi6gvBU9XTnElb
 02qGE032Hscc/wY0mbQILruH4Cs1ry24s9tiHrjfM6FGOtHhLEHggjpVFIR6Ddid74CY
 DvhfZbK/5k80Js6sDjzs45VigO5G64PHMbzpOK1hw9pJ5euubeAKQd8SHe88pQ0jHF1W
 yBf3dSQnIZGnc3Sqzshm1id8TuJOeHg38tWirJAB1IO/QEB62S5w7dogpuZ/JwUi11RW
 db2EdSSe8GYWOaudHCAm+3frZbBVtaGHfkjOLbIteioaW2Y9A1qs2bmEk1j7OsKkX30e
 +Hlg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797514068; x=1798118868; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 b=Op+mU3mm7eNXCAXZOJmZUbfoSHNI2ptarDcfYFam/jlzN/+g7rmxqbLkqMyAxS4K4M
 6mvDEwxhScigt3VCrCBO876qq82jRP7bnxUITv33RS48qo2I72B/s0TX/vCWuInIH9TH
 9mYAX8DSoSVhhtF5Sg+Vjp6rpQWakpFj3pL3+NiHBcI5RlyvdxzIzCW+X2iuxcqcBfMG
 ST8RJzW/UI4IrGi28TjC1+FlZflIv77tU3WkeAxNUYA/jIrERgjnXX7kGe7auGgyvRCb
 jO0eDNVRF16ZzuUY3VH2tc5+wgf3IvrdqSylb1VMhj3ywofM1aWQfEc4GAaW16loy0Gv
 1wUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514068; x=1798118868;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 b=JkC4R88/7xv72W7j9ZWoTOM50eW3ehrfLfgjL8SBR8FiXOVxPfmpm8pf68TYIdP+Fr
 vFMbRq3T/CHQ2BZSXaIh6QsowPcYeDNffNKuj7zMgz28dvn6rXn+Q0+plaCFgqLQ8FpV
 9grc2JVzrVx8+u8wxX2K+v/oG0ka2H7Ka32YntXMyyR26LzbKHdxculU4S69Q43ebun7
 Y+IKH5trWsX6R21rvOuoQ3k/M0fQutr1HJOxeTzzbqj5k1LvgJoSkbopc+a1LxjxAszo
 QeIQTxVsTC+0ulR5dzsK8R3ExJ5Ns6dVmZGMTay6ZyysDRz/izAW2P3x03sxGOKtabRq
 d/YA==
X-Gm-Message-State: AB4q+uGVvBbRFRzcldYAdivvbNg2IKworD9s4QDEX3pz1nHBC5hdEcH8
 0KBt6Nz1H5E+56HP3S6ggqgmPiBeVoWqxXHWMen3T/ZYMDFIhQrrYose/UKv+pnFJanlXE5PLAK
 jyfYdrrS0Ta6sv2+0c3LKXsFzNN+5lPFul15nPrfJ7Q==
X-Gm-Gg: AZFdTZf97OSXIChy3UC8eBmEjArYjjO3uW2NBTMunVwlKT35sB8ftMEbhxjMq29ru+r
 HgPL7zwftyekeXXZza1bWo6ilMjfKzf4C0xTYqfwfITljwXCZt85WvWjk+IlGOIDG8Dt6ZZ5yNl
 2JpTmYsxdEhyiZxrdCL8awxllaD7sPnvd5YQhQSknWCFr4Om4sLmZlGGya8A34Si3JhbqowvDy5
 ZzQlpOi33OVQz+KtUSYNO4itJpj5pxwxIuLSuvgLSexGyiM/6o1cbXROxCwCCpLf+xPNZNx1wCY
 1HpZ/xnIibJ6tgzgH4FfoS4XuWhmTtNXuY9y4UlPlnXI5tZOqU+gcV80YrK9u05bxQ2SSIJLmKp
 ywl6M5D4CfnigNThsxjb4Ty3cHvgT5N4uoivoMD0X1F/TC0Qhn9KAqd9CtDI1dIFRchdgbC//R7
 tz21KB38GA2Hq8PWGFy6E44LhSYdzw96gPn57OfqxLaQ==
X-Received: by 2002:a05:690e:1286:b0:67c:1e14:4fbc with SMTP id
 956f58d0204a3-680bd3948edmr665106d50.11.1797514068446; Thu, 17 Dec 2026
 05:27:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174519.177013-1-boxzxd@gmail.com>
In-Reply-To: <20261203174519.177013-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:27:36 +0000
X-Gm-Features: Aa3M54pNYa_FoDZlvp-Zn9Avax9I-mQdZljPN6CR46qRxOHn8D0-P5rDn0xLOOc
Message-ID: <CAFEAcA8xH+qnxe-tGuyoGh5wVygd6Kahv921ikx4sYmFsZ19dw@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: Filter GICD_SGIR targets by security
 attributes and group
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Enforce GICv2 `GICD_SGIR` security and interrupt-group filtering per Arm =
IHI
> 0048B.b =C2=A74.3.15 Tables 4-21 and 4-22 when `s->security_extn` is enab=
led.
>
> Reproducer: https://gist.github.com/canxin121/14b3145235683801f21323d69b1=
b24a9
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  hw/intc/arm_gic.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
>
> diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
> index 0236f45c3d..9d7b22421e 100644
> --- a/hw/intc/arm_gic.c
> +++ b/hw/intc/arm_gic.c
> @@ -1522,6 +1522,21 @@ static void gic_dist_writel(void *opaque, hwaddr o=
ffset,
>              mask =3D ALL_CPU_MASK;
>              break;
>          }
> +        if (s->security_extn) {
> +            bool nsatt =3D (value & (1 << 15)) !=3D 0;
> +            int filtered =3D 0;
> +
> +            for (target_cpu =3D 0; target_cpu < GIC_NCPU; target_cpu++) =
{
> +                if (!(mask & (1 << target_cpu))) {
> +                    continue;
> +                }
> +                bool is_group1 =3D GIC_DIST_TEST_GROUP(irq, 1 << target_=
cpu) !=3D 0;
> +                if (attrs.secure ? (nsatt =3D=3D is_group1) : is_group1)=
 {
> +                    filtered |=3D (1 << target_cpu);
> +                }
> +            }
> +            mask =3D filtered;
> +        }

You don't need to do a loop here -- the initial mask value
and the s->irq_state[irq].group are both bitfields so you can
do this with bit operations.

  bool want_group0 =3D attrs.secure && !nsatt;
  int groupmask =3D s->irq_state[irq].group;

  if (want_group0) {
      groupmask =3D ~groupmask;
  }
  mask &=3D groupmask;

-- PMM

