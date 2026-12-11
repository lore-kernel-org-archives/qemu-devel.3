Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAF5606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xjx9cr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzMS-0004nb-Up; Fri, 11 Dec 2026 07:04:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzMJ-0004mr-Nm
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:04:21 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzMI-00067m-3z
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:04:19 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c55435ba668so152327166b.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 04:04:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990656; cv=none;
 d=google.com; s=arc-20260327;
 b=pHrIweeaVQyyDvck6R+0SODBG+qKcGu28V5xrwQuZZ5Nv+l3VThyaXV+/ZJ/0PNDXw
 oZvES/L3nRO3ClNR2aM5Vk3scKDfCJiJvp8UvD/lBtkYb4lnYaOIh+T26jtDpopJCl1h
 HSji20Uc3+VhsuPdYINxtvr7QQEYsCeAXvF39+4NcgnMEWgYSt1OGahp0opkTj4B1C78
 29UBDTZEqiPShi0j2bJnu61Kz7MsNolhM7EN/vF8ysJNLLU2mQluTMp11F51EAaSAomd
 9eP9Mys3C/9P1vMBGKZ5wutNQ+EQEUqCGGy5ECEGnxicdYd4VZLaQ7A1CV45oezStoOm
 RwKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JlJXanJa+wYlIYAh6nkket5BfC174FsaaMytbhL3aYc=;
 fh=AYtM0ajxDUt+Z56gGTcjjKuQB7BQ1bPfSs8eHH/koN0=;
 b=lRTaNa7frTe66dxQBVcgDg3XIOZoN3/DmJsihO9bt9La4+RBP3BZdJsCUWILPHo3GK
 VY8II8Vho6o6bOiWDR0IFIxisZ0abmdp1aM0nzUnNcPZgU4NmBo7q7wwRI1fNFkAe1ec
 x4oM8ZecsJzwziJ6zLtXzFoBp3Bn5s9LQQDVOoAcyIYfhsmUakMtRPNUL81ut3PAfwvy
 YQYmMoZeJjVDEixhRA4N3o2x9qoSBhAMm1dWuR9DJAaP0EuLe2H8asOahejzTsqsQNss
 fXEE5V0NqDOpE00V2QSh75aeRvb37QGrKQLeENVmct6qlLHYo0UHi0/ITCdXmTytCW0D
 Stjw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796990656; x=1797595456; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JlJXanJa+wYlIYAh6nkket5BfC174FsaaMytbhL3aYc=;
 b=x+xjx9crO0udzRNmS96mcZQrSGe739jzGq/kpxyA8/616QX3HMheFJav0eBrtE9Sx4
 CgCowe+vx9HxE2AnETE8HFwhsA00L56g5P1raui5/ttbwCXuNZTGCb5ooasrR104s8M7
 SlPGj8lJ+3DFm4VfdB4fP6ckKc/rDL6c9Bov9KxjO8Bmuv7ipYXbOSQXrchjhIvv7Cbu
 BUHrUHN9gbXxQJv2QeRYLAplVfhXGbQY++cRwX5a40nouce+dR9q380Pec3e6VOGhm2n
 5nqheomV6lN4j9e2DZGC5/OYYn5mW9zmVGUphrtmeTw/utZy2Z+Xw6Jwh1WR+S0UUnlH
 r/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796990656; x=1797595456;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JlJXanJa+wYlIYAh6nkket5BfC174FsaaMytbhL3aYc=;
 b=CpdkTjQ1GZMG8nlJZRdfidjhjC/Vh4lj/kEuxdBnrhYAbB8ZfqQ5dF2uPVYMlEMqua
 KNCfPNCOrtn3CUxqFvQ+QDiap13R8wCymmQR3zMSWnugiPP0AMZM/2jW75fRqdxL6HSX
 gZpo9sgGp/Ddq3QYItxM4pcqQoUmLic4VFoNwTwtTNBLeThJDCHfb7AKHU5OqxgfUrC+
 /p2PKAF/QODi173/XxV43cI7vTRnSbj6wlJMEkIcE9bt3p7odLp2jV/Jsu7Aar1qdDrs
 gceCfkqwyFqtyOnE/aCCHwBH5b3zxRDFPil0E2VTg1lgpIdoXZUEXNJiqY+ENyokjpJk
 FQ9A==
X-Gm-Message-State: APuU4Z+W4oQK+KH1j/Vwl8cqJb0FZTzjjBKFDKKqzvjyOO/FFPI1f1qK
 hq4wVzI0u0qY6dn8m+qGyBCQj5BAdl4ZDlcawBYTbXU1Sbphk/bIG1OKTcuTjZ6s/ZAPLtvHtu+
 jjGO9qaAtyQZ5brSWNT8llHxsBuMBRVI=
X-Gm-Gg: AZFdTZeTnVJXe1XSyfrKnn0SNtkmvEeITADqYC7zGnM357KS53fnu/B3RTWatPOiLW7
 kN8seVeo0tyhgrgB0vZ3jQER4RUdCbjUPznDYUHuo7pQVKj5GxOaZPBmo0bNHaYkW62otIo+iBh
 q3w+rHEg9eqtkHaAHvU50IiO6V0T22P4PikkwR5fRsSN0ht5VLEE0DSKLTBhVjAlLgPb8u/F3nC
 ebtIAqSRCVK+YUaPlKCzHMKee01WCveSG9rRDrrR3gqXMBbzhNmRpVeA0bwND1U8RKy3C7KlUtz
 I9Q5yH7iGpV57WB3RFlM5ELXNwDGEtP9jvzij6OjlqFd2/2lGOrzxck1cPsN88IBbYwNLRYeEqE
 lhBpzclOFsDmZYrAS42hQYBDgVeOS8kX8niXGFrp/8hXCmPznPAcQhQozU85MXGPa/DUjRRWO6R
 8RBLxycVUre6Y7T7ryjxJusY6iMcCHdkU=
X-Received: by 2002:a17:906:9c8d:b0:c55:6817:dd2f with SMTP id
 a640c23a62f3a-c55d10feb0bmr152383566b.17.1796990656293; Fri, 11 Dec 2026
 04:04:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-8-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-8-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 06:04:03 -0600
X-Gm-Features: Aa3M54q7BYs_LwcljEjsZgyn2dhRS3QKyMUfpfaVaW3OxRJ9BDCUV8sLwxdVg9M
Message-ID: <CAHDi9trZ0+0Q+cmJDGfAngHcGBniyXw-qy9ZZOWRdUsF7wkW1Q@mail.gmail.com>
Subject: Re: [PATCH 7/9] hw/sd/sdhci: Add missing i.MX uSDHC registers
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x636.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In esdhc_write(), handling ESDHC_SYS_CTRL (0x2C) with a break shadows
the SDHC_CLKCON case at the same offset in sdhci_write(), skipping
sdhci_reset_write(s, value >> 24) and breaking software reset
(RSTA/RSTC/RSTD in bits 24-26) across i.MX/FSL controllers. Also, on
uSDHC variants where bits 2:0 are not used for clock enables, updating
timeout or dividers in 0x2C will hit the else branch and clear
s->clkcon.

In esdhc_read(), returning a hardcoded 0x0080800F for ESDHC_SYS_CTRL
breaks read-modify-write sequences (e.g U-Boot updating clock dividers
or DTOCV) and prevents reading back reset or divider status. It can also
assign ret and break instead of returnng early inside the switch.

And in esdhc_write() under ESDHC_VENDOR_SPEC, clearing s->clkcon in the
else branch whenever PEREN/CKEN (bits 13-14) are 0 will disable the
clock on variants or guests that write VENDOR_SPEC only to toggle
FRC_SDCLK_ON or VSELECT without setting those bits. If PEREN/CKEN are
uSDHC-specific, this handling can move to usdhc_write() instead of
esdhc_write().

El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The U-Boot i.MX eSDHC driver uses the SYS_CTL or
> the VENDOR_SPEC registers to enable/disable clocking.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/sd/sdhci.c | 37 +++++++++++++++++++++++++++++++++++--
>  1 file changed, 35 insertions(+), 2 deletions(-)
>
> diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
> index f33e2cec9b..781dedf254 100644
> --- a/hw/sd/sdhci.c
> +++ b/hw/sd/sdhci.c
> @@ -1787,11 +1787,17 @@ static void sdhci_bus_class_init(ObjectClass *kla=
ss, const void *data)
>  }
>
>  /* --- qdev i.MX eSDHC --- */
> +#define ESDHC_SYS_CTRL                  0x2C
> +#define ESDHC_SYS_CTRL_PEREN            BIT(2)
> +#define ESDHC_SYS_CTRL_HCKEN            BIT(1)
> +#define ESDHC_SYS_CTRL_IPGEN            BIT(0)
>
>  #define ESDHC_MIX_CTRL                  0x48
>
>  #define ESDHC_VENDOR_SPEC               0xc0
> -#define ESDHC_FRC_SDCLK_ON              (1 << 8)
> +#define ESDHC_VENDOR_SPEC_FRC_SDCLK_ON  (1 << 8)
> +#define ESDHC_VENDOR_SPEC_PEREN         (1 << 13)
> +#define ESDHC_VENDOR_SPEC_CKEN          (1 << 14)
>
>  #define ESDHC_DLL_CTRL                  0x60
>
> @@ -1851,6 +1857,8 @@ static uint64_t esdhc_read(void *opaque, hwaddr off=
set, unsigned size)
>      case ESDHC_VENDOR_SPEC:
>          ret =3D s->vendor_spec;
>          break;
> +    case ESDHC_SYS_CTRL:
> +        return 0x0080800F;
>      case ESDHC_DLL_CTRL:
>      case ESDHC_TUNE_CTRL_STATUS:
>      case ESDHC_UNDOCUMENTED_REG27:
> @@ -1879,13 +1887,38 @@ esdhc_write(void *opaque, hwaddr offset, uint64_t=
 val, unsigned size)
>      case ESDHC_WTMK_LVL:
>          break;
>
> +    case ESDHC_SYS_CTRL:
> +        if (value & (ESDHC_SYS_CTRL_PEREN |
> +                     ESDHC_SYS_CTRL_HCKEN |
> +                     ESDHC_SYS_CTRL_IPGEN)) {
> +            s->clkcon |=3D SDHC_CLOCK_INT_STABLE |
> +                         SDHC_CLOCK_INT_EN |
> +                         SDHC_CLOCK_SDCLK_EN;
> +        } else {
> +            s->clkcon &=3D ~(SDHC_CLOCK_INT_STABLE |
> +                           SDHC_CLOCK_INT_EN |
> +                           SDHC_CLOCK_SDCLK_EN);
> +        }
> +
> +        break;
> +
>      case ESDHC_VENDOR_SPEC:
>          s->vendor_spec =3D value;
> -        if (value & ESDHC_FRC_SDCLK_ON) {
> +        if (value & ESDHC_VENDOR_SPEC_FRC_SDCLK_ON) {
>              s->prnsts &=3D ~ESDHC_PRNSTS_CLOCK_GATE_OFF;
>          } else {
>              s->prnsts |=3D ESDHC_PRNSTS_CLOCK_GATE_OFF;
>          }
> +
> +        if (value & (ESDHC_VENDOR_SPEC_PEREN | ESDHC_VENDOR_SPEC_CKEN)) =
{
> +            s->clkcon |=3D SDHC_CLOCK_INT_STABLE |
> +                         SDHC_CLOCK_INT_EN |
> +                         SDHC_CLOCK_SDCLK_EN;
> +        } else {
> +            s->clkcon &=3D ~(SDHC_CLOCK_INT_STABLE |
> +                           SDHC_CLOCK_INT_EN |
> +                           SDHC_CLOCK_SDCLK_EN);
> +        }
>          break;
>
>      case SDHC_HOSTCTL:
> --
> 2.53.0
>
>

