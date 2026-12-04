Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2F6606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D6rK9FZn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZWGA-0003u0-PS; Fri, 04 Dec 2026 11:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWFv-0003oY-QF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:35:32 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWFu-0000dq-0e
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:35:31 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b5c0d8a835so12995197b3.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402129; cv=none;
 d=google.com; s=arc-20260327;
 b=TACJj9j+LYUx2qjEPbaaqKsfl/fvGkVfKRxdypnnOeS2lUxxFEtlwOegt2nsAaV1PB
 DS3lt9h/tUO39OJRCA03aK3wugdIITlMW7fWzSvrvTRsr89IedgHZTKZfg5TrhtiMqUg
 a7yUVU0e3k/OyuSaSqsrtjHa8qJeFZ3262jofTcaJzyK5cglXIAWoWimvJAa2cHN6qIY
 mUz5iHSjB39adxN8LUNJY2PIqV1rdYdoU6AuF1poEBaQfSSzaXvf8pQceq3tqzCBhAHj
 LIF6aPSp3GMSIbsM5Wgv7ouBPUHRc0HzYw4tm2zbz0esJKHeZebii/sYorjGHYos4w4K
 0ZMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=je4v2i3EBe7goe4n9KLV9djFK+C50wHV4o8gzVwPi1M=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=O7bR8cDIQ0QNwI/3jHI3dTsNdDpweSMZ/OddwTBYx7ZPwco1FVjxoWz6dwyEhFOyMU
 hVSXrd8vJ8+ofbz1kkPi6h5bizwTTZv9tuXGKAHjjDLWrQ5M9wOyKDmKjOMo7Wk3CRYH
 VMGhIZVvVX70cpfyJoRrXVtlt26kTvCQcZV1fOyIMYsFRIZ6l4lDE6Wng1MNBfBttLeL
 wRRLLK8gorBYsklGv150Z2u1zYqatxmnmy97nM2ukR9BJ5zn/g7PNvs+YVcHOoiohYFJ
 aanVolBsrEuZPz9BKj+k7WCoU0IvNmQ83qhVpEjubZyb3MJRSjYYqQLnn/T7n7ITGOMm
 yj+A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796402129; x=1797006929; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=je4v2i3EBe7goe4n9KLV9djFK+C50wHV4o8gzVwPi1M=;
 b=D6rK9FZnRj3JDLi2om0RonYS1HtQc28esUbAXCjI8RS6f933sTLpLV7pI1TWA8fSBB
 P8kmqQcWLYM1AypcwsLyvP1DwLP0JlAhVc1dfpPDqPmiCAo1cmH+AirxHlGU/+eocyjI
 oiyihB7cGWtIg6IVxF5nsXQnh6RatkwH839EaaFi/yAmUrRycj+1Hw4FlawPY+a3A8uW
 /7Y1Kdc0Aiv07FxVnoA9Zoqu17RJ/3mlTbwD7iGSM0fH/TS2/qoEJoVyqTHTN69GrkIU
 WwLEQdGsUWCRQPyASSdnTWwKBxZcfCj5+EaSg2ZYxO1tppZs8WSkFAIVD+rUTHOZcYcl
 +EXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402129; x=1797006929;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=je4v2i3EBe7goe4n9KLV9djFK+C50wHV4o8gzVwPi1M=;
 b=gXGD75rDL4xJTeXzc1TiKge9I3KNrvMbLb8R+QDrKl8SCpO0mgLuFkXwDwp526DoSn
 wLzHKeSVHN48hXgbZ35c0IsJKOJDPNmc14PcPW9aL5eUXUiKiyru3XfDI4K5C9PCwl6N
 0F15uPyHTwa1tfxAEGB9+qCZ2q8UmeASa5/lRHvSIVftFM9jRqRJ4H5LWHUs9fRgQWXb
 ihMyiEczyPdqYHwjEO5C9GELGMQifBHjM6+n760kjmdEtqzVFf/b+hWhFzDmBO+LIp3I
 WeXyjNhow2wY0dKL7BFMZZsXB01ynYXxNFEpbiIBbADdKHPbXvCSriKgc4yyhMMwxY6Q
 7NZg==
X-Gm-Message-State: AB4q+uFrjFsADjLAuF0syhhSLMcuEeX7IbtV6maEHCEfXm4lda014GHV
 OCmIhOCAKSOQXjm4m6NSzpCJ/gdbVnXIyZq2pjN9YiPERYR6NkKv1YgYQQtJ0ySAHcEzODAnm1/
 bC3BGuek9lhhd2d1YM4MhKzKgDpjoaJpNrVPZsq78uA==
X-Gm-Gg: AZFdTZdLc8RDhPxD1KXGJUrFrujBr8yyX0j2W/6HGpxSQK4MS89hUv2++xFyX2zEFsn
 EwvFI9onLnVs0NiKBrYT24juK3H5hQlG0Th4rkMiEoh51D+f3pJyh0dZa09t/9UIMAf0noeQp+H
 jBotpsF7goEksgW6hqNfAlt/PADkBx54JAjgQYCKb5JRliuS6R6dAMOhh46mOfnLEQ81j3Xkq+C
 uxU/HXVnHeT5C39G8wlCorXC+HxyNFasvN58wfDUqEOQnrNuFPDTl/iobMebW7gSWzk27JjMC6m
 qhTA/k9ACgqw4h4uc3VeRXUGZB6JxWXoaVeCyFi+v1t1QCVQsyJOX3TGGx/YsgwIDOuOSD+x0Qp
 T8ugGh7fcO9DgvU4Zjb2i67VMxei3P9emEWYHOiZ85o8xzJSxLeE3p/iQVk03b/Y7EW+W2JUUiX
 7fTpIFOWDE+74IsPtyLRabSvB3Pn++r56SDZdg8ctMYw==
X-Received: by 2002:a05:690c:dd1:b0:8b0:d785:b850 with SMTP id
 00721157ae682-8b660d70becmr16481517b3.29.1796402128533; Fri, 04 Dec 2026
 08:35:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111028.3402031-1-boxzxd@gmail.com>
In-Reply-To: <20261203111028.3402031-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:35:16 +0000
X-Gm-Features: Aa3M54qpDyOAI4uPEgigmt8gz6eBM0B_kOFfs3R2Hse9HRhOAl-E29yhsBn6O_Y
Message-ID: <CAFEAcA8O9ce92B2L-7nz4OtEEVNUJWY11LTaadYROCff1F4rRA@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/armv7m: register CPU reset handler in
 armv7m_realize
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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

On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> armv7m_reset() was only registered inside armv7m_load_kernel(), which dua=
l-core
> SSE-200 / Musca boards invoke solely on CPU0. Register armv7m_reset() in
> armv7m_realize() so SWRESET.SWRESETREQ resets secondary M-profile CPUs pe=
r
> Arm CoreLink SSE-200 TRM (101104_0200) =C2=A72.3.3 and =C2=A73.6.4.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  hw/arm/armv7m.c | 34 +++++++++++++++++-----------------
>  1 file changed, 17 insertions(+), 17 deletions(-)
>
> diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
> index 68a1cbd..1287a7e 100644
> --- a/hw/arm/armv7m.c
> +++ b/hw/arm/armv7m.c
> @@ -277,6 +277,13 @@ static void armv7m_instance_init(Object *obj)
>      s->cpuclk =3D qdev_init_clock_in(DEVICE(obj), "cpuclk", NULL, NULL, =
0);
>  }
>
> +static void armv7m_reset(void *opaque)
> +{
> +    ARMCPU *cpu =3D opaque;
> +
> +    cpu_reset(CPU(cpu));
> +}
> +
>  static void armv7m_realize(DeviceState *dev, Error **errp)
>  {
>      ARMv7MState *s =3D ARMV7M(dev);
> @@ -548,6 +555,16 @@ static void armv7m_realize(DeviceState *dev, Error *=
*errp)
>              object_unparent(OBJECT(&s->bitband[i]));
>          }
>      }
> +
> +    /*
> +     * CPU objects (unlike devices) are not automatically reset on syste=
m
> +     * reset, so register a per-ARMv7MState reset handler for this CPU h=
ere.
> +     * Doing this per ARMv7MState ensures secondary M-profile cores (e.g=
.
> +     * SSE-200) and boards that instantiate TYPE_ARMV7M without calling
> +     * armv7m_load_kernel() are all reset without touching unrelated CPU=
s
> +     * on heterogeneous machines.
> +     */
> +    qemu_register_reset(armv7m_reset, s->cpu);
>  }
>
>  static const Property armv7m_properties[] =3D {
> @@ -594,13 +611,6 @@ static const TypeInfo armv7m_info =3D {
>      .class_init =3D armv7m_class_init,
>  };
>
> -static void armv7m_reset(void *opaque)
> -{
> -    ARMCPU *cpu =3D opaque;
> -
> -    cpu_reset(CPU(cpu));
> -}
> -
>  void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
>                          hwaddr mem_base, int mem_size)
>  {
> @@ -630,16 +640,6 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *ker=
nel_filename,
>              exit(1);
>          }
>      }
> -
> -    /* CPU objects (unlike devices) are not automatically reset on syste=
m
> -     * reset, so we must always register a handler to do so. Unlike
> -     * A-profile CPUs, we don't need to do anything special in the
> -     * handler to arrange that it starts correctly.
> -     * This is arguably the wrong place to do this, but it matches the
> -     * way A-profile does it. Note that this means that every M profile
> -     * board must call this function!
> -     */
> -    qemu_register_reset(armv7m_reset, cpu);
>  }

I would prefer it if we continued to follow how A-profile is doing
this: have armv7m_load_kernel() have a loop over all CPUs registering
the reset function.

thanks
-- PMM

