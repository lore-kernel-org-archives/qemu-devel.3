Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896DE606B020
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmhVCxnD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzpy-0001Zl-FE; Fri, 11 Dec 2026 07:34:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzpv-0001ZO-Tw
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:34:55 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzpq-00008S-8R
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:34:55 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c55ae474103so137001866b.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 04:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796992483; cv=none;
 d=google.com; s=arc-20260327;
 b=hZyeKKYAnfI8zfQFOr6ihDFczbVIxC4Rs5SFZ5M4NWU8njNPyg1UlsuIZP03VQi3xF
 ijYtnyDQrGg8ULeq4thcWAMxHwZcztOQSt1LoRCAkYKJPCJoMdWpeppiHhWXr4NhidU/
 WpieeUUMP/g2ojUD2t+FUpbKDa3eieUKnN0sEg3Dj9Oovs6b9V9+CiyQrB3A8HOqMYys
 JsJQlVcDYQXwgwvo3hjUhJTXBCwCp/xOPsutUw2AurmrnG65KOHx4YojjZnszsqaMSwI
 Wus7/v6U++Mq5LSV/PaYmLQT0p+MTCY7Wruy+vUhSXpOCW7kB7H5i3FkRmklCMqcdLb6
 Bv/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=VIk/XqIVBN5TuGVZ00dzCl0mdy2sB6rbFAmqAKIrZfE=;
 fh=X+Q9UR2Thfhwn/cRiZojJiPeKamn3Yjf9EUU7VMAVMI=;
 b=Xuv8CcH0bttkICO79OarexoTky5aKemvwL53INpDDrzPEg2MIrhp8FgN9JC1EyC6Ge
 MzR052uSKC6Q+vS19DBFfrPRkBXdR5XpfSRZBLv0cX5tkhzxAR3KLZ6jpdTh+DVBFF2f
 i7uP/dr1PLxcJ9Sufze9H5xdpqixH92pQI74A83jU1I/eVktC6OR3Hi7/s6GcEiOtTRx
 QxL8EqPDUURpphVZcyOS40cgmq3BhmZDi+snA7xMjX7uQZzCPcBEkx0UKYuaTIPSqGsk
 Oc3MnTgGKZnRZnOP1EkVTgSncNeNca2p3c5fdpiSXPCYX4VJWc1fczm3qqcc0GRfh3AN
 qsMA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992483; x=1797597283; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VIk/XqIVBN5TuGVZ00dzCl0mdy2sB6rbFAmqAKIrZfE=;
 b=tmhVCxnDDt93uxMAqA7Ko3rto3/AHr3E1UqG4tiojtjgx10wkohp3VC26xqhB7tUb1
 Bg/wKhPSW7OMJgO7Xd1NyS08Md4+xe+8bImGEzFkLwYx5mlGRW8GIYpK3auqXMhrzCPS
 U7Ko72mr5SdHJwG/80De6+e5Q+xAJOyokNVEu03SQ8/adHhorMoyK0yCQJC8fwpTepvf
 hu0Aae2ezoJl5HupWPS4uLofpPMd1f114zVQYefBm/mVF63KXOWJvezWjVWqDCEuW1K6
 BFZb7eEnQta/ZPvTi2qKsXGjrqtzMhV6x4gFfEO/kgOFQzFOPwzq8yMZlfaphZY0HyYQ
 9giQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992483; x=1797597283;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VIk/XqIVBN5TuGVZ00dzCl0mdy2sB6rbFAmqAKIrZfE=;
 b=eFfd+RfyVypSKMN1nh8RQMV6b05qO2GzwJVNqsI+PoTnfqBD7UQFl0Le6MWdeWPpfk
 HsP7LBSpqOBMUsVOdaKgICEqMcQlIuamJ+qQz9382ssPWIucGUj2VoI/ElPh9TvWnxg1
 IDYiraVBMpXB8/8oeBqzXNFg3friIBwMm6RFuDZPfgDd7qS/fOzDqLkoQClW33um7EVV
 AzkpuSbVn9mMj2H7bmaElicyeEYeyN6uNtLrJQrOtVvsApVA1nBXdnYPM1tZZ9gDKDJd
 GViLRA8KNMrlOHqU0EEa8mOYitSkD76bJXttNkKA9vWWnSt9+RZN9A+bmMpdkUL19pH0
 J/Vw==
X-Gm-Message-State: AB4q+uEtv3T3K4XpXze+aePK24w9GJI9d06zVRprRjKzgEyngJMvbyMM
 eHsRHF/diWXsPU4PT5BQJii7Dt2xKePkh2bD4ljBw/t9GIT63uYzeuxx0PlEU3hT0gg8n8LzXaX
 0Ds34iqyaOH7MABNAcROLtZg/Wn+6WIY=
X-Gm-Gg: AZFdTZfFPr9uEs9RDcEjUdL0/St2Ag+F3Z8xsiYzhdS02ImvPK0G3dEfmfEFkZjNiQl
 zM+C80xvVtodVHMnBL22HLwbwbR6JchkXUWLh8ELAFgiSCNwNsg7phpzHmSbuvJuJEv06SwvQ61
 r0LhznZA7/kSuwsT+Hcxy+Y86MaIqu4w7aZJkxy9dfXaTuMWoJ95g3+6zSQS0DQL7DiVvvKpSti
 BKM268mqK74Un1U7VnRotXVyo0RKPvMgaitrie6afUUb/U0ZfpfqDlUHHg3l0W0XzGXyEeV5vxr
 Uihigx7wo/TAuoRqFPr4NuEMucoxhWLoEWVHPuuncVG1VsYcoQPHiziEVpsnAzRlo0l8lWqLJ0D
 sSwezHAbw6/BiWjgpjbKPXGcck7WqjKtph9Y6frMf4z2ess/GidZmSYm9aPDqD7czEGaOA8S88e
 kva7XKC+a+n8ORLBcs4cY/n3sjeYZ7RIA=
X-Received: by 2002:a17:907:1c98:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c55d114760bmr193648066b.25.1796992482465; Fri, 11 Dec 2026
 04:34:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-10-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-10-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 06:34:29 -0600
X-Gm-Features: Aa3M54pfdxPquDL2vKlDrU6AjDe90NiTfmKENCT8nJnpC2QivG6VLONWhI87rwk
Message-ID: <CAHDi9tqhzwAKVSQgv1zzEaR-a_SPKgTu=xryfdf6zKcDdOQQPw@mail.gmail.com>
Subject: Re: [PATCH 9/9] hw/arm: Add i.MX95 EVK board
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Peter Maydell <peter.maydell@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org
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

In hw/arm/fsl-imx95.c, fsl_imx95_map_memory() mutates base inside the
outer i loop (base =3D i ? fsl_imx95_memmap_m33_alias[region].base :
base;) and then overwrites it again inside the inner j loop (base =3D j ?
FSL_IMX95_NS_TO_S(base) : base;). It works only because j runs for 0
and 1 and FSL_IMX95_NS_TO_S sets bit 28, but base gets clobbered across
iterations instead of computing a local addr per (i, j) pair. Also,
both fsl_imx95_map_memory() and fsl_imx95_map_ram() pass NULL as the
owner to memory_region_init_rom() / memory_region_init_ram() instead of
OBJECT(s).

In fsl_imx95_memmap, FSL_IMX95_CAMERA_MU_9_A and FSL_IMX95_DSI both use
{0x4ACE0000, 64 * KiB}, which info mtree show as overlapping regions
at 0x4ace0000-0x4aceffff (imx95.dsi[NS] and dev128) and
0x5ace0000-0x5aceffff (imx95.dsi[S] and dev128_secure).

In fsl_imx95_realize(), a_cores =3D MAX(1, ms->smp.cpus - 1) is not
clamped to FSL_IMX95_NUM_CPUS (unlike fsl_imx95_init_a55_cpus() and
fsl_imx95_realize_a55_cpus()), so GIC num-cpu and IRQ wiring offsets
can diverge from the realized A55 core count if ms->smp.cpus exceeds
FSL_IMX95_NUM_CPUS + 1.

In hw/arm/imx95-evk.c, error_report("RAM size " RAM_ADDR_FMT " above
max supported(%08" PRIx64 ")", ...) is missing a space before ( and
prints hex values without 0x (e.g. RAM size 240000000 above max
supported(200000000)).

and checkpatch.pl flags that docs/system/arm/imx95-evk.rst is missing
an SPDX-License-Identifier header, and running info qtree on imx95-evk
(both directly in HMP and via test-hmp) triggers the 106-byte leak in
StringOutputVisitor under LeakSanitizer.


El vie, 11 dic 2026 a la(s) 1:48=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> This implementation adds support for the A55 cluster and the M33 core,
> communicating through Messaging Units. Normally, an i.MX95 board also
> has a M7 core, but here it is not added yet.
>
> Other modules used are: lpuart, lpwdog, src, ccm, analog. These are
> necessary for using the NXP software to boot the board.
>
> Booting the board needs the M33 firmware (System Manager), U-Boot SPL,
> ATF, U-Boot and the Linux kernel. The SM is the first to run, booting
> the other cores via the SRC.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  MAINTAINERS                   |  18 +
>  docs/system/arm/imx95-evk.rst |  83 ++++
>  docs/system/target-arm.rst    |   1 +
>  hw/arm/Kconfig                |  19 +
>  hw/arm/fsl-imx95.c            | 873 ++++++++++++++++++++++++++++++++++
>  hw/arm/imx95-evk.c            |  75 +++
>  hw/arm/meson.build            |   2 +
>  include/hw/arm/fsl-imx95.h    | 361 ++++++++++++++
>  8 files changed, 1432 insertions(+)
>  create mode 100644 docs/system/arm/imx95-evk.rst
>  create mode 100644 hw/arm/fsl-imx95.c
>  create mode 100644 hw/arm/imx95-evk.c
>  create mode 100644 include/hw/arm/fsl-imx95.h
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4389..0c5a01ac0f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -979,6 +979,24 @@ F: docs/system/arm/imx8m.rst
>  F: tests/functional/aarch64/test_imx8mp_evk.py
>  F: tests/qtest/rs5c372-test.c
>
> +MCIMX95-EVK / i.MX95
> +M: Radu Pascale <radu.pascale@nxp.com>
> +R: Simona Toaca <simona.toaca@nxp.com>
> +L: qemu-arm@nongnu.org
> +S: Maintained
> +F: docs/system/arm/imx95-evk.rst
> +F: hw/arm/imx95-evk.c
> +F: hw/arm/fsl-imx95.c
> +F: hw/char/imx_lpuart.c
> +F: hw/misc/imx95_*.c
> +F: hw/misc/imx_mu.c
> +F: hw/watchdog/imx_lpwdog.c
> +F: include/hw/arm/fsl-imx95.h
> +F: include/hw/char/imx_lpuart.h
> +F: include/hw/misc/imx95_*.h
> +F: include/hw/misc/imx_mu.h
> +F: include/hw/watchdog/imx_lpwdog.h
> +
>  MPS2 / MPS3
>  M: Peter Maydell <peter.maydell@linaro.org>
>  L: qemu-arm@nongnu.org
> diff --git a/docs/system/arm/imx95-evk.rst b/docs/system/arm/imx95-evk.rs=
t
> new file mode 100644
> index 0000000000..6f7fa592da
> --- /dev/null
> +++ b/docs/system/arm/imx95-evk.rst
> @@ -0,0 +1,83 @@
> +NXP i.MX 95 Evaluation Kit (``imx95-evk``)
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The ``imx95-evk`` machine models part of the i.MX95 EVK.
> +
> +Supported devices
> +-----------------
> +
> +The ``imx95-evk`` machine implements the following devices:
> +
> + * 6 Cortex-A55 cores
> + * 1 Cortex-M33 core (System Manager)
> + * Generic Interrupt Controller (GICv3) with an ITS
> + * 8 Low Power UARTs (LPUART)
> + * 3 uSDHC Storage Controllers (the first one takes an eMMC card, the ot=
hers
> +   SD cards)
> + * 5 Low Power Watchdogs (LP WDOG)
> + * 8 Messaging Units (MU)
> + * Clock Controller Module (CCM)
> + * System Reset Controller (SRC)
> + * Analog module (PLLs)
> +
> +Unimplemented devices are modelled as RAM or left unimplemented currentl=
y.
> +
> +Boot options
> +------------
> +
> +The machine emulates the entire boot process of an i.MX95 SoC. This mean=
s
> +that in order to run, it needs an image that contains SM, SPL, ATF, U-Bo=
ot,
> +on top of the kernel and the rootfs.
> +
> +Preparing the images
> +''''''''''''''''''''
> +
> +Buildroot can be used to generate the necessary images. The defconfig be=
low
> +uses the release tag ``lf-6.18.37-2.1.0`` for SM, U-Boot, ATF and Linux.
> +
> +.. code-block:: bash
> +
> +  $ make qemu_imx95evk_defconfig
> +  $ make
> +
> +Afterwards, use the files ``u-boot-spl.bin``, ``m33_rom.bin``, ``m33_ima=
ge.bin``
> +and ``sdcard.img`` (already resized to a power of two by Buildroot) to b=
oot the
> +machine as follows:
> +
> +Running
> +'''''''
> +
> +.. code-block:: bash
> +
> +  $ qemu-system-aarch64 -machine imx95-evk -smp 7 -m 2G \
> +      -display none -nodefaults \
> +      -serial mon:stdio -serial null \
> +      -drive file=3Dsdcard.img,if=3Dsd,format=3Draw,bus=3D1 \
> +      -device loader,force-raw=3Don,addr=3D0x20480000,file=3Du-boot-spl.=
bin \
> +      -device loader,addr=3D0,file=3Dm33_rom.bin \
> +      -device loader,addr=3D0x1FFC0000,file=3Dm33_image.bin \
> +      -device loader,addr=3D0x1,cpu-num=3D6
> +
> +This shows the Cortex-A55 core booting from SPL to Linux.
> +To see the SM debug monitor instead, swap the ``-serial`` options, like =
so:
> +
> +.. code-block:: bash
> +
> +  $ qemu-system-aarch64 ... -serial null -serial mon:stdio ...
> +
> +Briefly, the above command loads the SM, M33 ROM and SPL into the memory=
. The ROM boots
> +first on the M33 core at 0x1 and configures the boot information. It the=
n jumps at
> +0x1FFC0000, which runs the SM firmware. SM then starts the first A55 cor=
e from
> +SPL (0x20480000). SPL then loads the other images from the SD card.
> +
> +``-smp 7`` is needed because the SoC has 6 A55 cores and one M33 core (w=
hich is ``cpu-num=3D6``).
> +
> +Limitations
> +-----------
> +
> +On a real i.MX95, SPL would be loaded by the ROM. The M33 ROM image that=
 we are
> +using contains only the output of the ROM (passover and handover informa=
tion) and
> +no container parsing, which is why we need to preload it into the RAM (f=
or now)
> +even if it is already contained in the SD card image.
> +
> +This ``imx95-evk`` machine does not currently support ELE/V2X.
> diff --git a/docs/system/target-arm.rst b/docs/system/target-arm.rst
> index 260cd7e4d6..904596e638 100644
> --- a/docs/system/target-arm.rst
> +++ b/docs/system/target-arm.rst
> @@ -94,6 +94,7 @@ Board-specific documentation
>     arm/mcimx6ul-evk
>     arm/mcimx7d-sabre
>     arm/imx8m
> +   arm/imx95-evk
>     arm/orangepi
>     arm/raspi
>     arm/collie
> diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
> index e9f796f718..08e78451d5 100644
> --- a/hw/arm/Kconfig
> +++ b/hw/arm/Kconfig
> @@ -672,6 +672,25 @@ config FSL_IMX8MM_EVK
>      depends on TCG
>      select FSL_IMX8MM
>
> +config FSL_IMX95
> +    bool
> +    select ARM_V7M
> +    select ARM_GIC
> +    select FSL_IMX95_ANALOG
> +    select FSL_IMX95_SRC
> +    select FSL_IMX95_CCM
> +    select IMX_LPUART
> +    select IMX_MU
> +    select SDHCI
> +    select UNIMP
> +    select IMX_LPWDT
> +
> +config FSL_IMX95_EVK
> +    bool
> +    default y
> +    depends on TCG && ARM && AARCH64
> +    select FSL_IMX95
> +
>  config TEGRA241_CMDQV
>      bool
>      depends on ARM_SMMUV3_ACCEL
> diff --git a/hw/arm/fsl-imx95.c b/hw/arm/fsl-imx95.c
> new file mode 100644
> index 0000000000..4b12e69ef4
> --- /dev/null
> +++ b/hw/arm/fsl-imx95.c
> @@ -0,0 +1,873 @@
> +/*
> + * i.MX 95 SoC Implementation
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/arm/fsl-imx8mp.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "system/address-spaces.h"
> +#include "system/physmem.h"
> +#include "hw/arm/bsa.h"
> +#include "hw/arm/fsl-imx95.h"
> +#include "hw/intc/arm_gicv3.h"
> +#include "hw/intc/arm_gicv3_its_common.h"
> +#include "hw/misc/unimp.h"
> +#include "hw/core/boards.h"
> +#include "system/system.h"
> +#include "target/arm/cpu-qom.h"
> +#include "kvm_arm.h"
> +#include "qapi/error.h"
> +#include "qobject/qlist.h"
> +
> +#define MHz     (1000000ULL)
> +#define FSL_IMX95_NS_TO_S(addr) (((hwaddr)addr) | (1 << 28))
> +
> +/* The M7 is not yet modelled */
> +#define FSL_IMX95_MU_NO_IRQ (-1)
> +
> +/**
> + * These addresses are from the A55 core's perspective.
> + * Some of them are aliased for the M33 (see below)
> + */
> +static const MemMapEntry fsl_imx95_memmap[] =3D {
> +        [FSL_IMX95_DRAM] =3D {FSL_IMX95_RAM_START, FSL_IMX95_RAM_SIZE_MA=
X},
> +        [FSL_IMX95_M33_BOOT_ROM] =3D {0x100000, 256 * KiB },
> +        [FSL_IMX95_M33_CODE_TCM] =3D {0x20180000, 512 * KiB},
> +        [FSL_IMX95_M33_SYSTEM_TCM] =3D {0x20200000, 512 * KiB},
> +        [FSL_IMX95_M7_ITCM] =3D {0x203C0000, 512 * KiB},
> +        [FSL_IMX95_OCRAM] =3D {0x20480000, 352 * KiB},
> +
> +        /* AIPS-2 start */
> +        [FSL_IMX95_EDMA_5_2] =3D {0x42000000, 0x420000},
> +        [FSL_IMX95_BLKCTRL_WAKEUPMIX1] =3D {0x42420000, 64 * KiB},
> +        [FSL_IMX95_MU_7_A] =3D {0x42430000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_7_B] =3D {0x42440000, 64 * KiB},     /* M7 core */
> +        [FSL_IMX95_MU_8_A] =3D {0x42730000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_8_B] =3D {0x42740000, 64 * KiB},     /* M7 core */
> +        [FSL_IMX95_SEMA42_2] =3D {0x42450000, 64 * KiB},
> +        [FSL_IMX95_WAKEUP_TRDC_MGR_2] =3D {0x42460000, 64 * KiB},
> +        [FSL_IMX95_WAKEUP_TRDC_MEM_CHECK_2] =3D {0x42470000, 64 * KiB},
> +        [FSL_IMX95_LPWDOG_3] =3D {0x42490000, 64 * KiB},
> +        [FSL_IMX95_LPWDOG_4] =3D {0x424A0000, 64 * KiB},
> +        [FSL_IMX95_LPWDOG_5] =3D {0x424B0000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_3] =3D {0x424E0000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_4] =3D {0x424F0000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_5] =3D {0x42500000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_6] =3D {0x42510000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_3] =3D {0x42530000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_4] =3D {0x42540000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_3] =3D {0x42550000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_4] =3D {0x42560000, 64 * KiB},
> +        [FSL_IMX95_LPUART_3] =3D {0x42570000, 64 * KiB},
> +        [FSL_IMX95_LPUART_4] =3D {0x42580000, 64 * KiB},
> +        [FSL_IMX95_LPUART_5] =3D {0x42590000, 64 * KiB},
> +        [FSL_IMX95_LPUART_6] =3D {0x425A0000, 64 * KiB},
> +        [FSL_IMX95_LPUART_7] =3D {0x42690000, 64 * KiB},
> +        [FSL_IMX95_LPUART_8] =3D {0x426A0000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_5] =3D {0x426B0000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_6] =3D {0x426C0000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_7] =3D {0x426D0000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_8] =3D {0x426E0000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_5] =3D {0x426F0000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_6] =3D {0x42700000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_7] =3D {0x42710000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_8] =3D {0x42720000, 64 * KiB},
> +        /* AIPS-2 end */
> +
> +        /* AIPS-3 start */
> +        [FSL_IMX95_WAKEUP_TRDC_MGR_3] =3D {0x42810000, 64 * KiB},
> +        [FSL_IMX95_USDHC_1] =3D {0x42850000, 64 * KiB},
> +        [FSL_IMX95_USDHC_2] =3D {0x42860000, 64 * KiB},
> +        [FSL_IMX95_USDHC_3] =3D {0x428B0000, 64 * KiB},
> +        /* AIPS-3 end */
> +
> +        [FSL_IMX95_ELE_ISP_AP] =3D {0x43800000, 64 * KiB},
> +        [FSL_IMX95_GPIO2] =3D {0x43810000, 64 * KiB},
> +        [FSL_IMX95_GPIO3] =3D {0x43820000, 64 * KiB},
> +        [FSL_IMX95_GPIO4] =3D {0x43840000, 64 * KiB},
> +        [FSL_IMX95_GPIO5] =3D {0x43850000, 64 * KiB},
> +        [FSL_IMX95_NOC_MAIN] =3D {0x43900000, 64 * KiB},
> +
> +        /* AIPS-1 start */
> +        [FSL_IMX95_EDMA_3_1] =3D {0x44000000, 2048 * KiB},
> +        [FSL_IMX95_BLKCTRL_NS_AON_1] =3D {0x44210000, 64 * KiB},
> +        [FSL_IMX95_SYS_CTR_CTRLBASE] =3D {0x44290000, 64 * KiB},
> +        [FSL_IMX95_SYS_CTR_CMPBASE] =3D {0x442A0000, 64 * KiB},
> +        [FSL_IMX95_SYS_CTR_RDBASE] =3D {0x442B0000, 64 * KiB},
> +        [FSL_IMX95_LPWDOG_1] =3D {0x442D0000, 64 * KiB},
> +        [FSL_IMX95_LPWDOG_2] =3D {0x442E0000, 64 * KiB},
> +        [FSL_IMX95_MU_1_A] =3D {0x44220000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_1_B] =3D {0x44230000, 64 * KiB},     /* M33 core *=
/
> +        [FSL_IMX95_AON_TRDC_MGR1] =3D {0x44270000, 64 * KiB},
> +        [FSL_IMX95_AON_TRDC_MC1] =3D {0x44280000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_1] =3D {0x44310000, 64 * KiB},
> +        [FSL_IMX95_LPTPM_2] =3D {0x44320000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_1] =3D {0x44340000, 64 * KiB},
> +        [FSL_IMX95_LPI2C_2] =3D {0x44350000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_1] =3D {0x44360000, 64 * KiB},
> +        [FSL_IMX95_LPSPI_2] =3D {0x44370000, 64 * KiB},
> +        [FSL_IMX95_LPUART_1] =3D {0x44380000, 64 * KiB},   /* used by Li=
nux */
> +        [FSL_IMX95_LPUART_2] =3D {0x44390000, 64 * KiB},   /* used by SM=
 */
> +        [FSL_IMX95_IOMUXC_1] =3D {0x443C0000, 64 * KiB},
> +        [FSL_IMX95_M33_CACHE_CTRL] =3D {0x44400000, 64 * KiB},
> +        [FSL_IMX95_ADC_1] =3D {0x44530000, 64 * KiB},
> +        [FSL_IMX95_EIM_A] =3D {0x44550000, 64 * KiB},
> +        [FSL_IMX95_ERM_A] =3D {0x44560000, 64 * KiB},
> +        [FSL_IMX95_VFCCU] =3D {0x44570000, 64 * KiB},
> +        [FSL_IMX95_VFCCU_FH0] =3D {0x44570000 + 0x140000, 64 * KiB},
> +        [FSL_IMX95_MU_2_A] =3D {0x445B0000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_2_B] =3D {0x445C0000, 64 * KiB},     /* M33 core *=
/
> +        [FSL_IMX95_MU_3_A] =3D {0x445D0000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_3_B] =3D {0x445E0000, 64 * KiB},     /* M33 core *=
/
> +        [FSL_IMX95_MU_4_A] =3D {0x445F0000, 64 * KiB},     /* A55 core *=
/
> +        [FSL_IMX95_MU_4_B] =3D {0x44600000, 64 * KiB},     /* M33 core *=
/
> +        [FSL_IMX95_MU_5_A] =3D {0x44610000, 64 * KiB},     /* M7 core */
> +        [FSL_IMX95_MU_5_B] =3D {0x44620000, 64 * KiB},     /* M33 core *=
/
> +        [FSL_IMX95_MU_6_A] =3D {0x44630000, 64 * KiB},     /* unused */
> +        [FSL_IMX95_MU_6_B] =3D {0x44640000, 64 * KiB},     /* M33 but un=
used */
> +        [FSL_IMX95_BBNSM] =3D {0x44440000, 64 * KiB},
> +        [FSL_IMX95_CCM] =3D {0x44450000, 64 * KiB},
> +        [FSL_IMX95_SRC] =3D {0x44460000, 64 * KiB},
> +        [FSL_IMX95_GPC] =3D {0x44470000, 64 * KiB},
> +        [FSL_IMX95_ANA_PLLS] =3D {0x44480000, 64 * KiB},
> +        [FSL_IMX95_BLKCTRL_S_AON_2] =3D {0x444F0000, 64 * KiB},
> +        /* AIPS-1 end */
> +
> +        [FSL_IMX95_FUSES] =3D {0x47510000, 64 * KiB},
> +        [FSL_IMX95_V2X] =3D {0x47300000, 512 * KiB},
> +        [FSL_IMX95_GPIO1] =3D {0x47400000, 64 * KiB},
> +        [FSL_IMX95_FLEXSPI_1_RX_FIFO] =3D {0x47420000, 0.5 * KiB},
> +        [FSL_IMX95_FLEXSPI_1_TX_FIFO] =3D {0x47430000, 1 * KiB},
> +        [FSL_IMX95_ELE_AHB_TARGET] =3D {0x47500000, 512 * KiB},
> +        [FSL_IMX95_GIC_DIST] =3D {0x48000000, 0x10000},
> +        [FSL_IMX95_GIC_MSI] =3D {0x48040000, 0x20000},
> +        [FSL_IMX95_GIC_REDIST] =3D {0x48060000, 0xc0000},
> +
> +        /* AIPS-4 start */
> +        [FSL_IMX95_AIPS4] =3D {0x49000000, 8192 * KiB},
> +        /* AIPS-4 end */
> +
> +        [FSL_IMX95_M7_CPUWAIT] =3D {0x4A030000, 64 * KiB},
> +        [FSL_IMX95_M7_LSTCU] =3D {0x4A050000, 64 * KiB},
> +        [FSL_IMX95_M7_EIM] =3D {0x4A060000, 64 * KiB},
> +        [FSL_IMX95_M7_ERM] =3D {0x4A070000, 64 * KiB},
> +        [FSL_IMX95_M7_CMU1] =3D {0x4A080000, 64 * KiB},
> +        [FSL_IMX95_M7_CMU2] =3D {0x4A090000, 64 * KiB},
> +        [FSL_IMX95_M7_MCM] =3D {0x4A0A0000, 64 * KiB},
> +        [FSL_IMX95_A55_CPUWAIT] =3D {0x4A430000, 64 * KiB},
> +        [FSL_IMX95_A55_TEMPSENSE] =3D {0x4A440000, 64 * KiB},
> +        [FSL_IMX95_NPU_LSTCU] =3D {0x4A850000, 64 * KiB},
> +        [FSL_IMX95_NPU_EIM] =3D {0x4A860000, 64 * KiB},
> +        [FSL_IMX95_NPU_ERM] =3D {0x4A870000, 64 * KiB},
> +        [FSL_IMX95_NEUTRON_SRAM] =3D {0x4AA00000, 1024 * KiB},
> +        [FSL_IMX95_NEUTRON_CTRL] =3D {0x4AB00000, 128 * KiB},
> +        [FSL_IMX95_BLK_CTRL_CAMERA] =3D {0x4AC10000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_TROUT] =3D {0x4AC30000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_TRDC_MANAGER] =3D {0x4AC40000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_TRDC_MEM_CHECK] =3D {0x4AC50000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_1_A] =3D {0x4AC60000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_2_A] =3D {0x4AC70000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_3_A] =3D {0x4AC80000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_4_A] =3D {0x4AC90000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_5_A] =3D {0x4ACA0000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_6_A] =3D {0x4ACB0000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_7_A] =3D {0x4ACC0000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_8_A] =3D {0x4ACD0000, 64 * KiB},
> +        [FSL_IMX95_CAMERA_MU_9_A] =3D {0x4ACE0000, 64 * KiB},
> +        [FSL_IMX95_DSI] =3D {0x4ACE0000, 64 * KiB},
> +        [FSL_IMX95_ISI] =3D {0x4AD50000, 512 * KiB},
> +        [FSL_IMX95_NOC_CAMERA] =3D {0x4AFF0000, 64 * KiB},
> +        [FSL_IMX95_BLK_CTRL_DISPLAY] =3D {0x4B010000, 64 * KiB},
> +        [FSL_IMX95_DISPLAY_TROUT] =3D {0x4B030000, 64 * KiB},
> +        [FSL_IMX95_DISPLAY_TRDC_MANAGER] =3D {0x4B040000, 64 * KiB},
> +        [FSL_IMX95_DISPLAY_TRDC_MEM_CHECK] =3D {0x4B050000, 64 * KiB},
> +        [FSL_IMX95_DISPLAY_IRQ_STEER] =3D {0x4B0B0000, 64 * KiB},
> +        [FSL_IMX95_BLK_CTRL_HSIO] =3D {0x4C010000, 64 * KiB},
> +        [FSL_IMX95_HSIO_TROUT] =3D {0x4C030000, 64 * KiB},
> +        [FSL_IMX95_HSIO_TRDC_MANAGER] =3D {0x4C040000, 64 * KiB},
> +        [FSL_IMX95_HSIO_TRDC_MEM_CHECK] =3D {0x4C050000, 64 * KiB},
> +        [FSL_IMX95_USB_1_CTRL] =3D {0x4C100000, 1024 * KiB},
> +        [FSL_IMX95_USB_2_CTRL] =3D {0x4C200000, 1024 * KiB},
> +        [FSL_IMX95_PCIE_1_CTRL] =3D {0x4C300000, 256 * KiB},
> +        [FSL_IMX95_PCIE_2_CTRL] =3D {0x4C380000, 256 * KiB},
> +        [FSL_IMX95_PCIE_1_PHY] =3D {0x4C340000, 256 * KiB},
> +        [FSL_IMX95_PCIE_2_PHY] =3D {0x4C3C0000, 256 * KiB},
> +        [FSL_IMX95_BLK_CTRL_VPU] =3D {0x4C410000, 64 * KiB},
> +        [FSL_IMX95_VPU_TROUT] =3D {0x4C430000, 64 * KiB},
> +        [FSL_IMX95_VPU_TRDC_MANAGER] =3D {0x4C440000, 64 * KiB},
> +        [FSL_IMX95_VPU_TRDC_MEM_CHECK] =3D {0x4C450000, 64 * KiB},
> +        [FSL_IMX95_NOC_VPU] =3D {0x4C600000, 64 * KiB},
> +        [FSL_IMX95_BLK_CTRL_NETC] =3D {0x4C810000, 64 * KiB},
> +        [FSL_IMX95_NETC_TROUT] =3D {0x4C830000, 64 * KiB},
> +        [FSL_IMX95_NETC_TRDC_MANAGER] =3D {0x4C840000, 64 * KiB},
> +        [FSL_IMX95_NETC_TRDC_MEM_CHECK] =3D {0x4C850000, 64 * KiB},
> +        [FSL_IMX95_DDRC] =3D {0x4E080000, 64 * KiB},
> +        [FSL_IMX95_DDRC_PERFMON] =3D {0x4E090000, 64 * KiB},
> +        [FSL_IMX95_DDR_PHY] =3D {0x4E800000, 8192 * KiB},
> +};
> +
> +
> +/**
> + * Some memory regions have different addresses from the M33 core's
> + * perspective. These are the NS addresses. An offset is added for
> + * the secure addresses.
> + */
> +static const MemMapEntry fsl_imx95_memmap_m33_alias[] =3D {
> +    [FSL_IMX95_M33_BOOT_ROM] =3D {0x0, 256 * KiB },
> +
> +    /* first 32MiB of DRAM are aliased here */
> +    [FSL_IMX95_DRAM] =3D {0x0C000000, 32 * MiB},
> +    [FSL_IMX95_M33_CODE_TCM] =3D {0x0FF80000, 512 * KiB},
> +    [FSL_IMX95_M33_SYSTEM_TCM] =3D {0x20000000, 512 * KiB},
> +};
> +
> +/**
> + * There are some memory regions that are mapped in multiple places (the=
 A55
> + * and M33 see the memory map differently). Map the regions in both plac=
es and
> + * with both the S and NS addresses.
> + *
> + * For now the memory contents are not mirrored in every address space, =
an
> + * IOMMU is needed for address translation/redirection. This just makes =
the
> + * memory available to the cores so exceptions are not issued for
> + * invalid access.
> + */
> +static void fsl_imx95_map_memory(const char *basename,
> +                                 enum FslImx9MemoryRegions region,
> +                                 MemoryRegion mr[N_CORES][N_SEC_STATES],
> +                                 bool is_rom, Error **errp)
> +{
> +    int i, j;
> +    hwaddr base =3D fsl_imx95_memmap[region].base;
> +
> +    for (i =3D 0; i < N_CORES; i++) {
> +        base =3D i ? fsl_imx95_memmap_m33_alias[region].base : base;
> +
> +        for (j =3D 0; j < N_SEC_STATES; j++) {
> +            g_autofree char *name =3D g_strdup_printf("%s[%d][%s]", base=
name,
> +                                                    i, j ? "S" : "NS");
> +
> +            base =3D j ? FSL_IMX95_NS_TO_S(base) : base;
> +
> +            if (is_rom) {
> +                if (!memory_region_init_rom(&mr[i][j], NULL, name,
> +                                    fsl_imx95_memmap[region].size,
> +                                    errp)) {
> +                    return;
> +                }
> +            } else {
> +                if (!memory_region_init_ram(&mr[i][j], NULL, name,
> +                                    fsl_imx95_memmap[region].size,
> +                                    errp)) {
> +                    return;
> +                }
> +            }
> +
> +            memory_region_add_subregion(get_system_memory(), base, &mr[i=
][j]);
> +        }
> +    }
> +}
> +
> +/**
> + *  Helper to map ram memory in both S and NS addresses
> + */
> +static void fsl_imx95_map_ram(const char *basename,
> +                              enum FslImx9MemoryRegions region,
> +                              MemoryRegion mr[N_SEC_STATES], Error **err=
p)
> +{
> +    int j;
> +    hwaddr base =3D fsl_imx95_memmap[region].base;
> +
> +    for (j =3D 0; j < N_SEC_STATES; j++) {
> +        g_autofree char *name =3D g_strdup_printf("%s[%s]", basename,
> +                                                    j ? "S" : "NS");
> +
> +        base =3D j ? FSL_IMX95_NS_TO_S(base) : base;
> +
> +        if (!memory_region_init_ram(&mr[j], NULL, name,
> +                                    fsl_imx95_memmap[region].size,
> +                                    errp)) {
> +            return;
> +        }
> +
> +        memory_region_add_subregion(get_system_memory(), base, &mr[j]);
> +    }
> +}
> +
> +/**
> + *  Write the DDRC configuration to memory (in case any SW component wan=
ts
> + *  to find out, for example, the memory size - here set to 2GB).
> + */
> +static void fsl_imx95_write_ddrc_cfg(FslImx95State *s)
> +{
> +    int i;
> +
> +    static const struct ddrc_cfg_param {
> +            uint64_t addr;
> +            uint64_t value;
> +    } ddrc_cfg[] =3D {
> +            /** Initialize DDRC registers to signal RAM of 2GB **/
> +            /* CS0_BNDS */
> +            { 0x4e080000, 0x008000bf },
> +            /* CS1_BNDS */
> +            { 0x4e080008, 0x00c000ff },
> +   };
> +
> +    for (i =3D 0; i < ARRAY_SIZE(ddrc_cfg); i++) {
> +        physical_memory_write(ddrc_cfg[i].addr, &ddrc_cfg[i].value, 8);
> +        physical_memory_write(FSL_IMX95_NS_TO_S(ddrc_cfg[i].addr),
> +                                  &ddrc_cfg[i].value, 8);
> +    }
> +}
> +
> +static void create_its(FslImx95State *s)
> +{
> +    DeviceState *dev;
> +
> +    dev =3D qdev_new(its_class_name());
> +
> +    object_property_set_link(OBJECT(dev), "parent-gicv3", OBJECT(&s->gic=
),
> +                             &error_abort);
> +    sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
> +    sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0,
> +                    fsl_imx95_memmap[FSL_IMX95_GIC_MSI].base);
> +}
> +
> +static void fsl_imx95_init_a55_cpus(FslImx95State *s)
> +{
> +    MachineState *ms =3D MACHINE(qdev_get_machine());
> +    int core_count =3D MAX(1, MIN(ms->smp.cpus - 1, FSL_IMX95_NUM_CPUS))=
;
> +    int i;
> +
> +    object_initialize_child(OBJECT(s), "a-cluster", &s->a_cluster,
> +                            TYPE_CPU_CLUSTER);
> +
> +    for (i =3D 0; i < core_count; i++) {
> +        object_initialize_child(OBJECT(&s->a_cluster),
> +                                "a55_[*]", &s->cpu[i],
> +                                ARM_CPU_TYPE_NAME("cortex-a55"));
> +    }
> +}
> +
> +static void fsl_imx95_realize_a55_cpus(FslImx95State *s)
> +{
> +    MachineState *ms =3D MACHINE(qdev_get_machine());
> +    int core_count =3D MAX(1, MIN(ms->smp.cpus - 1, FSL_IMX95_NUM_CPUS))=
;
> +    Object *obj;
> +    int i;
> +
> +    qdev_prop_set_uint32(DEVICE(&s->a_cluster), "cluster-id", 0);
> +
> +    for (i =3D 0; i < core_count; i++) {
> +        obj =3D OBJECT(&s->cpu[i]);
> +
> +        if (core_count > 1) {
> +            object_property_set_int(obj, "reset-cbar",
> +                                    fsl_imx95_memmap[FSL_IMX95_GIC_DIST]=
.base,
> +                                    &error_abort);
> +        }
> +
> +        /*
> +         * CNTFID0 base frequency in Hz of system counter
> +         */
> +        object_property_set_int(obj, "cntfrq", 24 * MHz,
> +                                &error_abort);
> +
> +        /* All CPUs start in powered-down state, need to be kicked by SM=
 */
> +        object_property_set_bool(obj, "start-powered-off", true,
> +                                 &error_abort);
> +
> +        object_property_set_int(obj, "core-count", 1,
> +                                &error_abort);
> +        object_property_set_uint(obj, "mp-affinity", i << ARM_AFF1_SHIFT=
,
> +                                 &error_abort);
> +        object_property_set_link(obj, "memory", OBJECT(get_system_memory=
()),
> +                                 &error_abort);
> +        qdev_realize(DEVICE(obj), NULL, &error_fatal);
> +    }
> +
> +    qdev_realize(DEVICE(&s->a_cluster), NULL, &error_fatal);
> +}
> +
> +static void fsl_imx95_init_clks(FslImx95State *s)
> +{
> +    s->m_sysclk =3D qdev_init_clock_in(DEVICE(s), "m_sysclk", NULL, NULL=
, 0);
> +    s->sysclk =3D qdev_init_clock_in(DEVICE(s), "sysclk", NULL, NULL, 0)=
;
> +
> +    clock_set_hz(s->sysclk, 333 * MHz);
> +
> +    qdev_connect_clock_in(DEVICE(s), "m_sysclk", s->sysclk);
> +}
> +
> +static void fsl_imx95_init_m33(FslImx95State *s)
> +{
> +    fsl_imx95_init_clks(s);
> +
> +    object_initialize_child(OBJECT(s), "m-cluster", &s->m_cluster,
> +                            TYPE_CPU_CLUSTER);
> +
> +    object_initialize_child(OBJECT(&s->m_cluster),
> +                            "m33", &s->m33_core,
> +                            TYPE_ARMV7M);
> +}
> +
> +static void fsl_imx95_realize_m33(FslImx95State *s)
> +{
> +    qdev_prop_set_uint32(DEVICE(&s->m_cluster), "cluster-id", 1);
> +
> +    object_property_set_bool(OBJECT(&s->m33_core), "start-powered-off",
> +                             false, &error_abort);
> +    qdev_prop_set_string(DEVICE(&s->m33_core), "cpu-type",
> +                         ARM_CPU_TYPE_NAME("cortex-m33"));
> +    qdev_prop_set_uint32(DEVICE(&s->m33_core), "num-irq", FSL_IMX95_NUM_=
IRQS);
> +    qdev_connect_clock_in(DEVICE(&s->m33_core), "refclk", s->m_sysclk);
> +    qdev_connect_clock_in(DEVICE(&s->m33_core), "cpuclk", s->m_sysclk);
> +    object_property_set_link(OBJECT(&s->m33_core), "memory",
> +                             OBJECT(get_system_memory()), &error_abort);
> +    sysbus_realize(SYS_BUS_DEVICE(&s->m33_core), &error_fatal);
> +    qdev_realize(DEVICE(&s->m_cluster), NULL, &error_fatal);
> +}
> +
> +static void fsl_imx95_init(Object *obj)
> +{
> +    FslImx95State *s =3D FSL_IMX95(obj);
> +    int i;
> +
> +    /*
> +     *  A55 cluster - has to be first, so that the CPU affinity
> +     *  matches the one declared in the dts
> +     */
> +    fsl_imx95_init_a55_cpus(s);
> +
> +    /* M33 */
> +    fsl_imx95_init_m33(s);
> +
> +    object_initialize_child(obj, "gic", &s->gic, TYPE_ARM_GICV3);
> +
> +    object_initialize_child(obj, "ccm", &s->ccm, TYPE_IMX95_CCM);
> +    object_initialize_child(obj, "analog", &s->analog, TYPE_IMX95_ANALOG=
);
> +    object_initialize_child(obj, "src", &s->src, TYPE_IMX95_SRC);
> +
> +    for (i =3D 0; i < FSL_IMX95_NUM_MUS; i++) {
> +        g_autofree char *name =3D g_strdup_printf("mu%d", i + 1);
> +        object_initialize_child(obj, name, &s->mu[i], TYPE_IMX_MU);
> +    }
> +
> +    for (i =3D 0; i < FSL_IMX95_NUM_LPUARTS; i++) {
> +        g_autofree char *name =3D g_strdup_printf("lpuart%d", i + 1);
> +        object_initialize_child(obj, name, &s->uart[i], TYPE_IMX_LPUART)=
;
> +    }
> +
> +    for (i =3D 0; i < FSL_IMX95_NUM_LPWDTS; i++) {
> +        g_autofree char *name =3D g_strdup_printf("lpwdt%d", i + 1);
> +        object_initialize_child(obj, name, &s->wdt[i], TYPE_IMX_LPWDT);
> +    }
> +
> +    for (i =3D 0; i < FSL_IMX95_NUM_USDHCS; i++) {
> +        g_autofree char *name =3D g_strdup_printf("usdhc%d", i + 1);
> +        object_initialize_child(obj, name, &s->usdhc[i], TYPE_IMX_USDHC)=
;
> +    }
> +}
> +
> +static void fsl_imx95_realize(DeviceState *dev, Error **errp)
> +{
> +    MachineState *ms =3D MACHINE(qdev_get_machine());
> +    FslImx95State *s =3D FSL_IMX95(dev);
> +    DeviceState *gicdev =3D DEVICE(&s->gic);
> +
> +    int i, j;
> +    int a_cores =3D MAX(1, ms->smp.cpus - 1);
> +
> +    /* A55 cluster */
> +    fsl_imx95_realize_a55_cpus(s);
> +
> +    /* M33 core */
> +    fsl_imx95_realize_m33(s);
> +
> +    /* GIC */
> +    {
> +        SysBusDevice *gicsbd =3D SYS_BUS_DEVICE(&s->gic);
> +        QList *redist_region_count;
> +
> +        qdev_prop_set_uint32(gicdev, "num-cpu", a_cores);
> +        qdev_prop_set_uint32(gicdev, "num-irq",
> +                             FSL_IMX95_NUM_IRQS + GIC_INTERNAL);
> +        redist_region_count =3D qlist_new();
> +        qlist_append_int(redist_region_count, a_cores);
> +        qdev_prop_set_array(gicdev, "redist-region-count", redist_region=
_count);
> +        object_property_set_link(OBJECT(&s->gic), "sysmem",
> +                                 OBJECT(get_system_memory()), &error_fat=
al);
> +        qdev_prop_set_bit(gicdev, "has-lpi", true);
> +        qdev_prop_set_bit(gicdev, "has-nmi", true);
> +        if (!sysbus_realize(gicsbd, errp)) {
> +            return;
> +        }
> +        sysbus_mmio_map(gicsbd, 0, fsl_imx95_memmap[FSL_IMX95_GIC_DIST].=
base);
> +        sysbus_mmio_map(gicsbd, 1, fsl_imx95_memmap[FSL_IMX95_GIC_REDIST=
].base);
> +
> +        /*
> +         * Wire the outputs from each CPU's generic timer and the GICv3
> +         * maintenance interrupt signal to the appropriate GIC PPI input=
s, and
> +         * the GIC's IRQ/FIQ interrupt outputs to the CPU's inputs.
> +         */
> +        for (i =3D 0; i < MIN(a_cores, FSL_IMX95_NUM_CPUS); i++) {
> +            DeviceState *cpudev =3D DEVICE(&s->cpu[i]);
> +            int intidbase =3D FSL_IMX95_NUM_IRQS + i * GIC_INTERNAL;
> +            qemu_irq irq;
> +
> +            /*
> +             * Mapping from the output timer irq lines from the CPU to t=
he
> +             * GIC PPI inputs.
> +             */
> +            static const int timer_irqs[] =3D {
> +                [GTIMER_PHYS] =3D ARCH_TIMER_NS_EL1_IRQ,
> +                [GTIMER_VIRT] =3D ARCH_TIMER_VIRT_IRQ,
> +                [GTIMER_HYP]  =3D ARCH_TIMER_NS_EL2_IRQ,
> +                [GTIMER_SEC]  =3D ARCH_TIMER_S_EL1_IRQ,
> +                [GTIMER_HYPVIRT] =3D ARCH_TIMER_NS_EL2_VIRT_IRQ,
> +                [GTIMER_S_EL2_PHYS] =3D ARCH_TIMER_S_EL2_IRQ,
> +                [GTIMER_S_EL2_VIRT] =3D ARCH_TIMER_S_EL2_VIRT_IRQ,
> +             };
> +
> +            for (j =3D 0; j < ARRAY_SIZE(timer_irqs); j++) {
> +                irq =3D qdev_get_gpio_in(gicdev, intidbase + timer_irqs[=
j]);
> +                qdev_connect_gpio_out(cpudev, j, irq);
> +            }
> +
> +            irq =3D qdev_get_gpio_in(gicdev, intidbase + ARCH_GIC_MAINT_=
IRQ);
> +            qdev_connect_gpio_out_named(cpudev, "gicv3-maintenance-inter=
rupt",
> +                                        0, irq);
> +
> +            irq =3D qdev_get_gpio_in(gicdev, intidbase + VIRTUAL_PMU_IRQ=
);
> +            qdev_connect_gpio_out_named(cpudev, "pmu-interrupt", 0, irq)=
;
> +
> +            sysbus_connect_irq(gicsbd, i,
> +                               qdev_get_gpio_in(cpudev, ARM_CPU_IRQ));
> +            sysbus_connect_irq(gicsbd, i + a_cores,
> +                               qdev_get_gpio_in(cpudev, ARM_CPU_FIQ));
> +            sysbus_connect_irq(gicsbd, i + 2 * a_cores,
> +                               qdev_get_gpio_in(cpudev, ARM_CPU_VIRQ));
> +            sysbus_connect_irq(gicsbd, i + 3 * a_cores,
> +                               qdev_get_gpio_in(cpudev, ARM_CPU_VFIQ));
> +        }
> +     }
> +
> +    create_its(s);
> +
> +    /* Messaging Units */
> +    for (i =3D 0; i < FSL_IMX95_NUM_MUS; i++) {
> +        struct {
> +            hwaddr addr;
> +            int irq;
> +        } mu_a_table[] =3D {
> +            { fsl_imx95_memmap[FSL_IMX95_MU_1_A].base, FSL_IMX95_MU_1_A_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_2_A].base, FSL_IMX95_MU_2_A_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_3_A].base, FSL_IMX95_MU_3_A_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_4_A].base, FSL_IMX95_MU_4_A_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_5_A].base, FSL_IMX95_MU_NO_I=
RQ },
> +            { 0, 0 },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_7_A].base, FSL_IMX95_MU_7_A_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_8_A].base, FSL_IMX95_MU_8_A_=
IRQ },
> +        };
> +
> +        struct {
> +            hwaddr addr;
> +            int irq;
> +        } mu_b_table[] =3D {
> +            { fsl_imx95_memmap[FSL_IMX95_MU_1_B].base, FSL_IMX95_MU_1_B_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_2_B].base, FSL_IMX95_MU_2_B_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_3_B].base, FSL_IMX95_MU_3_B_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_4_B].base, FSL_IMX95_MU_4_B_=
IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_5_B].base, FSL_IMX95_MU_5_B_=
IRQ },
> +            { 0, 0 },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_7_B].base, FSL_IMX95_MU_NO_I=
RQ },
> +            { fsl_imx95_memmap[FSL_IMX95_MU_8_B].base, FSL_IMX95_MU_NO_I=
RQ },
> +        };
> +
> +        if (!sysbus_realize(SYS_BUS_DEVICE(&s->mu[i]), errp)) {
> +            return;
> +        }
> +
> +        if (mu_a_table[i].addr =3D=3D 0 || mu_b_table[i].addr =3D=3D 0) =
{
> +            continue;
> +        }
> +
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->mu[i]), 0, mu_a_table[i].addr=
);
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->mu[i]), 1, mu_b_table[i].addr=
);
> +
> +        if (mu_a_table[i].irq !=3D FSL_IMX95_MU_NO_IRQ) {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->mu[i]), 0,
> +                               qdev_get_gpio_in(gicdev, mu_a_table[i].ir=
q));
> +        }
> +
> +        if (mu_b_table[i].irq !=3D FSL_IMX95_MU_NO_IRQ) {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->mu[i]), 1,
> +                               qdev_get_gpio_in(DEVICE(&s->m33_core),
> +                                                mu_b_table[i].irq));
> +        }
> +    }
> +
> +    /* CCM */
> +    if (!sysbus_realize(SYS_BUS_DEVICE(&s->ccm), errp)) {
> +        return;
> +    }
> +    sysbus_mmio_map(SYS_BUS_DEVICE(&s->ccm), 0,
> +                    fsl_imx95_memmap[FSL_IMX95_CCM].base);
> +
> +    /* Analog */
> +    if (!sysbus_realize(SYS_BUS_DEVICE(&s->analog), errp)) {
> +        return;
> +    }
> +    sysbus_mmio_map(SYS_BUS_DEVICE(&s->analog), 0,
> +                    fsl_imx95_memmap[FSL_IMX95_ANA_PLLS].base);
> +
> +    /* SRC */
> +    {
> +        QList *a55_reset_vecs;
> +        QList *a55_platform;
> +
> +        static const hwaddr res_vec_offset[] =3D {
> +            0x164, 0x16C, 0x174, 0x17C, 0x184, 0x18C
> +        };
> +
> +        a55_reset_vecs =3D qlist_new();
> +
> +        for (i =3D 0; i < ARRAY_SIZE(res_vec_offset); i++) {
> +            qlist_append_int(a55_reset_vecs,
> +                          fsl_imx95_memmap[FSL_IMX95_BLKCTRL_S_AON_2].ba=
se +
> +                          res_vec_offset[i]);
> +        }
> +
> +        /* Add HW modules in Wakeup Domain */
> +        a55_platform =3D qlist_new();
> +        qlist_append_link(a55_platform, OBJECT(&s->wdt[2]));
> +        qlist_append_link(a55_platform, OBJECT(&s->wdt[3]));
> +        qlist_append_link(a55_platform, OBJECT(&s->uart[2]));
> +        qlist_append_link(a55_platform, OBJECT(&s->uart[3]));
> +        qlist_append_link(a55_platform, OBJECT(&s->mu[6]));
> +        qlist_append_link(a55_platform, OBJECT(&s->mu[7]));
> +
> +        qdev_prop_set_array(DEVICE(&s->src), "a55-reset-vecs", a55_reset=
_vecs);
> +        qdev_prop_set_array(DEVICE(&s->src), "a55-platform",   a55_platf=
orm);
> +
> +        if (!sysbus_realize(SYS_BUS_DEVICE(&s->src), errp)) {
> +            return;
> +        }
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->src), 0,
> +                        fsl_imx95_memmap[FSL_IMX95_SRC].base);
> +    }
> +
> +    /* LPUARTs */
> +    for (i =3D 0; i < FSL_IMX95_NUM_LPUARTS; i++) {
> +        struct {
> +            hwaddr addr;
> +            unsigned int irq;
> +            bool used_by_m33;
> +        } serial_table[] =3D {
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_1].base,
> +              FSL_IMX95_LPUART_1_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_2].base,
> +              FSL_IMX95_LPUART_2_IRQ, true },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_3].base,
> +              FSL_IMX95_LPUART_3_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_4].base,
> +              FSL_IMX95_LPUART_4_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_5].base,
> +              FSL_IMX95_LPUART_5_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_6].base,
> +              FSL_IMX95_LPUART_6_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_7].base,
> +              FSL_IMX95_LPUART_7_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPUART_8].base,
> +              FSL_IMX95_LPUART_8_IRQ },
> +         };
> +
> +        qdev_prop_set_chr(DEVICE(&s->uart[i]), "chardev", serial_hd(i));
> +        if (!sysbus_realize(SYS_BUS_DEVICE(&s->uart[i]), errp)) {
> +            return;
> +        }
> +
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->uart[i]), 0, serial_table[i].=
addr);
> +
> +        if (serial_table[i].used_by_m33) {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->uart[i]), 0,
> +                               qdev_get_gpio_in(DEVICE(&s->m33_core),
> +                               serial_table[i].irq));
> +        } else {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->uart[i]), 0,
> +                               qdev_get_gpio_in(gicdev, serial_table[i].=
irq));
> +        }
> +     }
> +
> +    /* Watchdogs */
> +    for (i =3D 0; i < FSL_IMX95_NUM_LPWDTS; i++) {
> +        struct {
> +            hwaddr addr;
> +            unsigned int irq;
> +            bool used_by_m33;
> +        } wdog_table[FSL_IMX95_NUM_LPWDTS] =3D {
> +            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_1].base,
> +              FSL_IMX95_LPWDOG_1_IRQ, true },
> +            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_2].base,
> +              FSL_IMX95_LPWDOG_2_IRQ, true },
> +            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_3].base,
> +              FSL_IMX95_LPWDOG_3_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_4].base,
> +              FSL_IMX95_LPWDOG_4_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_LPWDOG_5].base,
> +              FSL_IMX95_LPWDOG_5_IRQ },
> +         };
> +
> +        if (!sysbus_realize(SYS_BUS_DEVICE(&s->wdt[i]), errp)) {
> +            return;
> +        }
> +
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->wdt[i]), 0, wdog_table[i].add=
r);
> +
> +        if (wdog_table[i].used_by_m33) {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->wdt[i]), 0,
> +                              qdev_get_gpio_in(DEVICE(&s->m33_core),
> +                              wdog_table[i].irq));
> +        } else {
> +            sysbus_connect_irq(SYS_BUS_DEVICE(&s->wdt[i]), 0,
> +                              qdev_get_gpio_in(gicdev, wdog_table[i].irq=
));
> +        }
> +     }
> +
> +    /* USDHCs */
> +    for (i =3D 0; i < FSL_IMX95_NUM_USDHCS; i++) {
> +        struct {
> +            hwaddr addr;
> +            unsigned int irq;
> +        } usdhc_table[FSL_IMX95_NUM_USDHCS] =3D {
> +            { fsl_imx95_memmap[FSL_IMX95_USDHC_1].base, FSL_IMX95_USDHC1=
_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_USDHC_2].base, FSL_IMX95_USDHC2=
_IRQ },
> +            { fsl_imx95_memmap[FSL_IMX95_USDHC_3].base, FSL_IMX95_USDHC3=
_IRQ },
> +        };
> +
> +        if (!sysbus_realize(SYS_BUS_DEVICE(&s->usdhc[i]), errp)) {
> +            return;
> +        }
> +
> +        sysbus_mmio_map(SYS_BUS_DEVICE(&s->usdhc[i]), 0, usdhc_table[i].=
addr);
> +        sysbus_connect_irq(SYS_BUS_DEVICE(&s->usdhc[i]), 0,
> +                           qdev_get_gpio_in(gicdev, usdhc_table[i].irq))=
;
> +    }
> +
> +    /* Map devices as RAM so the values written can be read back by defa=
ult */
> +    fsl_imx95_map_ram("imx95.ddrc", FSL_IMX95_DDRC, s->ddrc, errp);
> +    fsl_imx95_write_ddrc_cfg(s);
> +
> +    fsl_imx95_map_ram("imx95.fuses", FSL_IMX95_FUSES, s->fuses, errp);
> +    fsl_imx95_map_ram("imx95.gpc", FSL_IMX95_GPC, s->gpc, errp);
> +    fsl_imx95_map_ram("imx95.bbnsm", FSL_IMX95_BBNSM, s->bbnsm, errp);
> +    fsl_imx95_map_ram("imx95.dsi", FSL_IMX95_DSI, s->dsi, errp);
> +    fsl_imx95_map_ram("imx95.isi", FSL_IMX95_ISI, s->isi, errp);
> +    fsl_imx95_map_ram("imx95.noc_camera", FSL_IMX95_NOC_CAMERA,
> +                      s->noc_camera, errp);
> +    fsl_imx95_map_ram("imx95.blk_ctrl_wakeup", FSL_IMX95_BLKCTRL_WAKEUPM=
IX1,
> +                      s->blk_ctrl_wakeup, errp);
> +    fsl_imx95_map_ram("imx95.blk_ctrl_aon_s", FSL_IMX95_BLKCTRL_S_AON_2,
> +                      s->blk_ctrl_aon_s, errp);
> +    fsl_imx95_map_ram("imx95.blk_ctrl_display", FSL_IMX95_BLK_CTRL_DISPL=
AY,
> +                      s->blk_ctrl_display, errp);
> +    fsl_imx95_map_ram("imx95.vfccu", FSL_IMX95_VFCCU, s->vfccu, errp);
> +    fsl_imx95_map_ram("imx95.vfccu_fh0", FSL_IMX95_VFCCU_FH0,
> +                      s->vfccu_fault_handler_0, errp);
> +    fsl_imx95_map_ram("imx95.trdc_mgr1", FSL_IMX95_AON_TRDC_MGR1,
> +                      s->trdc_mgr1, errp);
> +    fsl_imx95_map_ram("imx95.trdc_mc1", FSL_IMX95_AON_TRDC_MC1,
> +                      s->trdc_mc1, errp);
> +    fsl_imx95_map_ram("imx95.sema42", FSL_IMX95_SEMA42_2, s->sema42_2, e=
rrp);
> +    fsl_imx95_map_ram("imx95.edma3_1", FSL_IMX95_EDMA_3_1, s->edma3_1, e=
rrp);
> +    fsl_imx95_map_ram("imx95.edma5_2", FSL_IMX95_EDMA_5_2, s->edma5_2, e=
rrp);
> +
> +    fsl_imx95_map_memory("imx95.rom", FSL_IMX95_M33_BOOT_ROM,
> +                         s->m33_rom, true, errp);
> +    fsl_imx95_map_memory("imx95.code_tcm", FSL_IMX95_M33_CODE_TCM,
> +                         s->m33_code_tcm, false, errp);
> +    fsl_imx95_map_memory("imx95.sys_tcm", FSL_IMX95_M33_SYSTEM_TCM,
> +                         s->m33_sys_tcm, false, errp);
> +
> +    fsl_imx95_map_ram("imx95.ocram", FSL_IMX95_OCRAM, s->ocram, errp);
> +
> +    /* Unimplemented devices */
> +    for (i =3D 0; i < ARRAY_SIZE(fsl_imx95_memmap); i++) {
> +        switch (i) {
> +        case FSL_IMX95_M33_BOOT_ROM:
> +        case FSL_IMX95_M33_CODE_TCM:
> +        case FSL_IMX95_M33_SYSTEM_TCM:
> +        case FSL_IMX95_ANA_PLLS:
> +        case FSL_IMX95_OCRAM:
> +        case FSL_IMX95_CCM:
> +        case FSL_IMX95_SRC:
> +        case FSL_IMX95_GIC_DIST ... FSL_IMX95_GIC_REDIST:
> +        case FSL_IMX95_DRAM:
> +        case FSL_IMX95_LPUART_1:
> +        case FSL_IMX95_LPUART_2:
> +        case FSL_IMX95_LPUART_3 ... FSL_IMX95_LPUART_8:
> +        case FSL_IMX95_USDHC_1 ... FSL_IMX95_USDHC_3:
> +        case FSL_IMX95_LPWDOG_1 ... FSL_IMX95_LPWDOG_2:
> +        case FSL_IMX95_LPWDOG_3 ... FSL_IMX95_LPWDOG_5:
> +        case FSL_IMX95_MU_1_A ... FSL_IMX95_MU_8_B:
> +        case FSL_IMX95_DDRC:
> +        case FSL_IMX95_FUSES:
> +        case FSL_IMX95_GPC:
> +        case FSL_IMX95_BBNSM:
> +        case FSL_IMX95_DSI:
> +        case FSL_IMX95_ISI:
> +        case FSL_IMX95_NOC_CAMERA:
> +        case FSL_IMX95_BLKCTRL_WAKEUPMIX1:
> +        case FSL_IMX95_BLKCTRL_S_AON_2:
> +        case FSL_IMX95_BLK_CTRL_DISPLAY:
> +        case FSL_IMX95_VFCCU ... FSL_IMX95_VFCCU_FH0:
> +        case FSL_IMX95_AON_TRDC_MGR1 ... FSL_IMX95_AON_TRDC_MC1:
> +        case FSL_IMX95_SEMA42_2:
> +        case FSL_IMX95_EDMA_3_1:
> +        case FSL_IMX95_EDMA_5_2:
> +            /* device implemented and treated above */
> +            break;
> +
> +        default:
> +            {
> +                g_autofree char *name =3D g_strdup_printf("dev%d", i);
> +                g_autofree char *name_secure =3D
> +                    g_strdup_printf("dev%d_secure", i);
> +
> +                create_unimplemented_device(name,
> +                                            fsl_imx95_memmap[i].base,
> +                                            fsl_imx95_memmap[i].size);
> +                create_unimplemented_device(name_secure,
> +                    FSL_IMX95_NS_TO_S(fsl_imx95_memmap[i].base),
> +                    fsl_imx95_memmap[i].size);
> +            }
> +            break;
> +        }
> +    }
> +}
> +
> +static void fsl_imx95_class_init(ObjectClass *oc, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(oc);
> +
> +    dc->realize =3D fsl_imx95_realize;
> +
> +    dc->desc =3D "i.MX 95 SoC";
> +}
> +
> +static const TypeInfo fsl_imx95_types[] =3D {
> +    {
> +        .name =3D TYPE_FSL_IMX95,
> +        .parent =3D TYPE_SYS_BUS_DEVICE,
> +        .instance_size =3D sizeof(FslImx95State),
> +        .instance_init =3D fsl_imx95_init,
> +        .class_init =3D fsl_imx95_class_init,
> +    },
> +};
> +
> +DEFINE_TYPES(fsl_imx95_types)
> diff --git a/hw/arm/imx95-evk.c b/hw/arm/imx95-evk.c
> new file mode 100644
> index 0000000000..8d67f834a2
> --- /dev/null
> +++ b/hw/arm/imx95-evk.c
> @@ -0,0 +1,75 @@
> +/*
> + * NXP i.MX 95 Evaluation Kit System Emulation
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "system/address-spaces.h"
> +#include "system/system.h"
> +
> +#include "hw/arm/boot.h"
> +#include "hw/arm/fsl-imx95.h"
> +#include "hw/core/boards.h"
> +#include "hw/core/loader.h"
> +#include "hw/core/qdev-properties.h"
> +#include "system/runstate.h"
> +#include "system/qtest.h"
> +#include "system/reset.h"
> +#include "qemu/datadir.h"
> +#include "qemu/error-report.h"
> +#include "qapi/error.h"
> +#include <libfdt.h>
> +
> +static void imx95_evk_init(MachineState *machine)
> +{
> +    FslImx95State *s;
> +
> +    if (machine->ram_size > FSL_IMX95_RAM_SIZE_MAX) {
> +        error_report("RAM size " RAM_ADDR_FMT " above max supported"
> +                     "(%08" PRIx64 ")",
> +                     machine->ram_size, FSL_IMX95_RAM_SIZE_MAX);
> +        exit(1);
> +    }
> +
> +    s =3D FSL_IMX95(object_new(TYPE_FSL_IMX95));
> +    object_property_add_child(OBJECT(machine), "soc", OBJECT(s));
> +    sysbus_realize(SYS_BUS_DEVICE(s), &error_fatal);
> +
> +    memory_region_add_subregion(get_system_memory(), FSL_IMX95_RAM_START=
,
> +                                machine->ram);
> +
> +    for (int i =3D 0; i < FSL_IMX95_NUM_USDHCS; i++) {
> +        BusState *bus;
> +        DeviceState *carddev;
> +        BlockBackend *blk;
> +        DriveInfo *di =3D drive_get(IF_SD, i, 0);
> +
> +        if (!di) {
> +            continue;
> +        }
> +
> +        blk =3D blk_by_legacy_dinfo(di);
> +        bus =3D qdev_get_child_bus(DEVICE(&s->usdhc[i]), "sd-bus");
> +        carddev =3D qdev_new(i ? TYPE_SD_CARD : TYPE_EMMC);
> +        qdev_prop_set_drive_err(carddev, "drive", blk, &error_fatal);
> +        qdev_realize(carddev, bus, &error_fatal);
> +    }
> +}
> +
> +static void imx95_evk_machine_init(MachineClass *mc)
> +{
> +    mc->desc =3D "NXP i.MX 95 EVK Board";
> +    mc->init =3D imx95_evk_init;
> +
> +    /* Number of A55 cores + the M33 core */
> +    mc->min_cpus =3D 2;
> +    mc->default_cpus =3D FSL_IMX95_NUM_CPUS + 1;
> +    mc->max_cpus =3D FSL_IMX95_NUM_CPUS + 1;
> +    mc->default_ram_id =3D "imx95-evk.ram";
> +}
> +DEFINE_MACHINE("imx95-evk", imx95_evk_machine_init)
> diff --git a/hw/arm/meson.build b/hw/arm/meson.build
> index f3c1b0e00f..a195efc557 100644
> --- a/hw/arm/meson.build
> +++ b/hw/arm/meson.build
> @@ -86,6 +86,8 @@ arm_common_ss.add(when: 'CONFIG_FSL_IMX8MP', if_true: f=
iles('fsl-imx8mp.c'))
>  arm_common_ss.add(when: 'CONFIG_FSL_IMX8MP_EVK', if_true: files('imx8mp-=
evk.c'))
>  arm_common_ss.add(when: 'CONFIG_FSL_IMX8MM', if_true: files('fsl-imx8mm.=
c'))
>  arm_common_ss.add(when: 'CONFIG_FSL_IMX8MM_EVK', if_true: files('imx8mm-=
evk.c'))
> +arm_common_ss.add(when: 'CONFIG_FSL_IMX95', if_true: files('fsl-imx95.c'=
))
> +arm_common_ss.add(when: 'CONFIG_FSL_IMX95_EVK', if_true: files('imx95-ev=
k.c'))
>  arm_common_ss.add(when: 'CONFIG_ARM_SMMUV3', if_true: files('smmuv3.c'))
>  arm_common_ss.add(when: 'CONFIG_ARM_SMMUV3_ACCEL', if_true: files('smmuv=
3-accel.c'))
>  stub_ss.add(files('smmuv3-accel-stubs.c'))
> diff --git a/include/hw/arm/fsl-imx95.h b/include/hw/arm/fsl-imx95.h
> new file mode 100644
> index 0000000000..16dc75fa26
> --- /dev/null
> +++ b/include/hw/arm/fsl-imx95.h
> @@ -0,0 +1,361 @@
> +/*
> + * i.MX 95 SoC Definitions
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef FSL_IMX95_H
> +#define FSL_IMX95_H
> +
> +#include "cpu.h"
> +#include "hw/cpu/cluster.h"
> +#include "hw/arm/armv7m.h"
> +#include "hw/core/qdev-clock.h"
> +#include "hw/char/imx_lpuart.h"
> +#include "hw/intc/arm_gicv3_common.h"
> +#include "hw/intc/armv7m_nvic.h"
> +#include "hw/misc/imx95_analog.h"
> +#include "hw/misc/imx95_src.h"
> +#include "hw/misc/imx95_ccm.h"
> +#include "hw/misc/imx_mu.h"
> +#include "hw/core/or-irq.h"
> +#include "hw/sd/sdhci.h"
> +#include "hw/watchdog/imx_lpwdog.h"
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +#include "qemu/units.h"
> +
> +#define TYPE_FSL_IMX95 "fsl-imx95"
> +OBJECT_DECLARE_SIMPLE_TYPE(FslImx95State, FSL_IMX95)
> +
> +#define FSL_IMX95_RAM_START        0x80000000
> +#define FSL_IMX95_RAM_SIZE_MAX     (8 * GiB)
> +
> +#define FSL_IMX95_SM_LOAD_ADDR_M33      (0x1FFC0000)
> +#define FSL_IMX95_SM_LOAD_ADDR_A55      (0x201C0000)
> +#define FSL_IMX95_ATF_LOAD_ADDR         (0x8A200000)
> +#define FSL_IMX95_KERNEL_LOAD_ADDR      (0x90800000)
> +#define FSL_IMX95_ROOTFS_ADDR           (0xC0000000)
> +
> +#define FSL_IMX95_M33_CODE_TCM_START    0x20180000
> +#define FSL_IMX95_M33_BOOT_ROM_START    FSL_IMX95_M33_A55_MEM_OFFSET
> +
> +enum FslImx9Configuration {
> +    FSL_IMX95_NUM_CPUS         =3D 6,
> +    FSL_IMX95_NUM_IRQS         =3D 384,
> +    FSL_IMX95_NUM_LPUARTS      =3D 8,
> +    FSL_IMX95_NUM_USDHCS       =3D 3,
> +    FSL_IMX95_NUM_LPWDTS       =3D 5,
> +    FSL_IMX95_NUM_MUS          =3D 8,
> +};
> +
> +#define FSL_IMX95_NS_S_OFFSET (0x10000000)
> +
> +enum ARMSecurityState {
> +    NS,
> +    S,
> +    N_SEC_STATES
> +};
> +
> +enum FslImx95Core {
> +    M,
> +    A,
> +    N_CORES
> +};
> +
> +struct FslImx95State {
> +    SysBusDevice       parent_obj;
> +
> +    CPUClusterState    a_cluster, m_cluster;
> +    ARMCPU             cpu[FSL_IMX95_NUM_CPUS];
> +    ARMv7MState        m33_core;
> +
> +    Clock              *m_sysclk;
> +    Clock              *sysclk;
> +    GICv3State         gic;
> +    IMX95CCMState      ccm;
> +    IMXMUState         mu[FSL_IMX95_NUM_MUS];
> +    IMX95AnalogState   analog;
> +    IMX95SRCState      src;
> +    IMXLpuartState     uart[FSL_IMX95_NUM_LPUARTS];
> +    SDHCIState         usdhc[FSL_IMX95_NUM_USDHCS];
> +    IMXLpWdtState      wdt[FSL_IMX95_NUM_LPWDTS];
> +
> +    MemoryRegion       dsi[N_SEC_STATES];
> +    MemoryRegion       isi[N_SEC_STATES];
> +    MemoryRegion       noc_camera[N_SEC_STATES];
> +    MemoryRegion       blk_ctrl_display[N_SEC_STATES];
> +    MemoryRegion       vfccu[N_SEC_STATES];
> +    MemoryRegion       vfccu_fault_handler_0[N_SEC_STATES];
> +    MemoryRegion       trdc_mgr1[N_SEC_STATES];
> +    MemoryRegion       trdc_mc1[N_SEC_STATES];
> +    MemoryRegion       sema42_2[N_SEC_STATES];
> +    MemoryRegion       bbnsm[N_SEC_STATES];
> +    MemoryRegion       blk_ctrl_aon_s[N_SEC_STATES];
> +    MemoryRegion       gpc[N_SEC_STATES];
> +    MemoryRegion       edma3_1[N_SEC_STATES], edma5_2[N_SEC_STATES];
> +    MemoryRegion       ocram[N_SEC_STATES];
> +    MemoryRegion       ddrc[N_SEC_STATES];
> +    MemoryRegion       fuses[N_SEC_STATES];
> +    MemoryRegion       blk_ctrl_wakeup[N_SEC_STATES];
> +
> +    MemoryRegion       m33_rom[N_CORES][N_SEC_STATES];
> +    MemoryRegion       m33_code_tcm[N_CORES][N_SEC_STATES];
> +    MemoryRegion       m33_sys_tcm[N_CORES][N_SEC_STATES];
> +};
> +
> +enum FslImx9MemoryRegions {
> +    FSL_IMX95_DRAM,
> +    FSL_IMX95_M33_BOOT_ROM,
> +    FSL_IMX95_M33_CODE_TCM,
> +    FSL_IMX95_M33_SYSTEM_TCM,
> +    FSL_IMX95_M7_ITCM,
> +    FSL_IMX95_OCRAM,
> +    FSL_IMX95_EDMA_5_2,
> +    FSL_IMX95_BLKCTRL_WAKEUPMIX1,
> +    FSL_IMX95_LPWDOG_3,
> +    FSL_IMX95_LPWDOG_4,
> +    FSL_IMX95_LPWDOG_5,
> +    FSL_IMX95_LPI2C_3,
> +    FSL_IMX95_LPI2C_4,
> +    FSL_IMX95_LPSPI_3,
> +    FSL_IMX95_LPSPI_4,
> +    FSL_IMX95_LPUART_3,
> +    FSL_IMX95_LPUART_4,
> +    FSL_IMX95_LPUART_5,
> +    FSL_IMX95_LPUART_6,
> +    FSL_IMX95_LPUART_7,
> +    FSL_IMX95_LPUART_8,
> +    FSL_IMX95_LPI2C_5,
> +    FSL_IMX95_LPI2C_6,
> +    FSL_IMX95_LPI2C_7,
> +    FSL_IMX95_LPI2C_8,
> +    FSL_IMX95_LPSPI_5,
> +    FSL_IMX95_LPSPI_6,
> +    FSL_IMX95_LPSPI_7,
> +    FSL_IMX95_LPSPI_8,
> +    FSL_IMX95_WAKEUP_TRDC_MGR_3,
> +    FSL_IMX95_USDHC_1,
> +    FSL_IMX95_USDHC_2,
> +    FSL_IMX95_USDHC_3,
> +    FSL_IMX95_ELE_ISP_AP,
> +    FSL_IMX95_GPIO2,
> +    FSL_IMX95_GPIO3,
> +    FSL_IMX95_GPIO4,
> +    FSL_IMX95_GPIO5,
> +    FSL_IMX95_NOC_MAIN,
> +    FSL_IMX95_EDMA_3_1,
> +    FSL_IMX95_BLKCTRL_NS_AON_1,
> +    FSL_IMX95_SYS_CTR_CTRLBASE,
> +    FSL_IMX95_SYS_CTR_CMPBASE,
> +    FSL_IMX95_SYS_CTR_RDBASE,
> +    FSL_IMX95_LPWDOG_1,
> +    FSL_IMX95_LPWDOG_2,
> +    FSL_IMX95_LPI2C_1,
> +    FSL_IMX95_LPI2C_2,
> +    FSL_IMX95_LPUART_1,
> +    FSL_IMX95_LPSPI_1,
> +    FSL_IMX95_LPSPI_2,
> +    FSL_IMX95_LPUART_2,
> +    FSL_IMX95_IOMUXC_1,
> +    FSL_IMX95_M33_CACHE_CTRL,
> +    FSL_IMX95_ADC_1,
> +    FSL_IMX95_EIM_A,
> +    FSL_IMX95_ERM_A,
> +    FSL_IMX95_AON_TRDC_MGR1,
> +    FSL_IMX95_AON_TRDC_MC1,
> +    FSL_IMX95_LPTPM_1,
> +    FSL_IMX95_LPTPM_2,
> +    FSL_IMX95_LPTPM_3,
> +    FSL_IMX95_LPTPM_4,
> +    FSL_IMX95_LPTPM_5,
> +    FSL_IMX95_LPTPM_6,
> +    FSL_IMX95_VFCCU,
> +    FSL_IMX95_VFCCU_FH0,
> +    FSL_IMX95_MU_1_A,
> +    FSL_IMX95_MU_1_B,
> +    FSL_IMX95_MU_2_A,
> +    FSL_IMX95_MU_2_B,
> +    FSL_IMX95_MU_3_A,
> +    FSL_IMX95_MU_3_B,
> +    FSL_IMX95_MU_4_A,
> +    FSL_IMX95_MU_4_B,
> +    FSL_IMX95_MU_5_A,
> +    FSL_IMX95_MU_5_B,
> +    FSL_IMX95_MU_6_A,
> +    FSL_IMX95_MU_6_B,
> +    FSL_IMX95_MU_7_A,
> +    FSL_IMX95_MU_7_B,
> +    FSL_IMX95_MU_8_A,
> +    FSL_IMX95_MU_8_B,
> +    FSL_IMX95_SEMA42_2,
> +    FSL_IMX95_WAKEUP_TRDC_MGR_2,
> +    FSL_IMX95_WAKEUP_TRDC_MEM_CHECK_2,
> +    FSL_IMX95_BBNSM,
> +    FSL_IMX95_CCM,
> +    FSL_IMX95_SRC,
> +    FSL_IMX95_GPC,
> +    FSL_IMX95_ANA_PLLS,
> +    FSL_IMX95_BLKCTRL_S_AON_2,
> +    FSL_IMX95_FUSES,
> +    FSL_IMX95_V2X,
> +    FSL_IMX95_GPIO1,
> +    FSL_IMX95_FLEXSPI_1_RX_FIFO,
> +    FSL_IMX95_FLEXSPI_1_TX_FIFO,
> +    FSL_IMX95_ELE_AHB_TARGET,
> +    FSL_IMX95_GIC_DIST,
> +    FSL_IMX95_GIC_MSI,
> +    FSL_IMX95_GIC_REDIST,
> +    FSL_IMX95_AIPS4,
> +    FSL_IMX95_M7_CPUWAIT,
> +    FSL_IMX95_M7_LSTCU,
> +    FSL_IMX95_M7_EIM,
> +    FSL_IMX95_M7_ERM,
> +    FSL_IMX95_M7_CMU1,
> +    FSL_IMX95_M7_CMU2,
> +    FSL_IMX95_M7_MCM,
> +    FSL_IMX95_A55_CPUWAIT,
> +    FSL_IMX95_A55_TEMPSENSE,
> +    FSL_IMX95_NPU_LSTCU,
> +    FSL_IMX95_NPU_EIM,
> +    FSL_IMX95_NPU_ERM,
> +    FSL_IMX95_NEUTRON_SRAM,
> +    FSL_IMX95_NEUTRON_CTRL,
> +    FSL_IMX95_BLK_CTRL_CAMERA,
> +    FSL_IMX95_CAMERA_TROUT,
> +    FSL_IMX95_CAMERA_TRDC_MANAGER,
> +    FSL_IMX95_CAMERA_TRDC_MEM_CHECK,
> +    FSL_IMX95_CAMERA_MU_1_A,
> +    FSL_IMX95_CAMERA_MU_2_A,
> +    FSL_IMX95_CAMERA_MU_3_A,
> +    FSL_IMX95_CAMERA_MU_4_A,
> +    FSL_IMX95_CAMERA_MU_5_A,
> +    FSL_IMX95_CAMERA_MU_6_A,
> +    FSL_IMX95_CAMERA_MU_7_A,
> +    FSL_IMX95_CAMERA_MU_8_A,
> +    FSL_IMX95_CAMERA_MU_9_A,
> +    FSL_IMX95_DSI,
> +    FSL_IMX95_ISI,
> +    FSL_IMX95_NOC_CAMERA,
> +    FSL_IMX95_BLK_CTRL_DISPLAY,
> +    FSL_IMX95_DISPLAY_TROUT,
> +    FSL_IMX95_DISPLAY_TRDC_MANAGER,
> +    FSL_IMX95_DISPLAY_TRDC_MEM_CHECK,
> +    FSL_IMX95_DISPLAY_IRQ_STEER,
> +    FSL_IMX95_BLK_CTRL_HSIO,
> +    FSL_IMX95_HSIO_TROUT,
> +    FSL_IMX95_HSIO_TRDC_MANAGER,
> +    FSL_IMX95_HSIO_TRDC_MEM_CHECK,
> +    FSL_IMX95_USB_1_CTRL,
> +    FSL_IMX95_USB_2_CTRL,
> +    FSL_IMX95_PCIE_1_CTRL,
> +    FSL_IMX95_PCIE_2_CTRL,
> +    FSL_IMX95_PCIE_1_PHY,
> +    FSL_IMX95_PCIE_2_PHY,
> +    FSL_IMX95_BLK_CTRL_VPU,
> +    FSL_IMX95_VPU_TROUT,
> +    FSL_IMX95_VPU_TRDC_MANAGER,
> +    FSL_IMX95_VPU_TRDC_MEM_CHECK,
> +    FSL_IMX95_NOC_VPU,
> +    FSL_IMX95_DDRC,
> +    FSL_IMX95_DDRC_PERFMON,
> +    FSL_IMX95_DDR_PHY,
> +    FSL_IMX95_BLK_CTRL_NETC,
> +    FSL_IMX95_NETC_TROUT,
> +    FSL_IMX95_NETC_TRDC_MANAGER,
> +    FSL_IMX95_NETC_TRDC_MEM_CHECK,
> +};
> +
> +enum FslImx9Irqs {
> +    FSL_IMX95_USDHC1_IRQ   =3D 86,
> +    FSL_IMX95_USDHC2_IRQ   =3D 87,
> +    FSL_IMX95_USDHC3_IRQ   =3D 191,
> +
> +    FSL_IMX95_LPUART_1_IRQ    =3D 19,
> +    FSL_IMX95_LPUART_2_IRQ    =3D 20,
> +    FSL_IMX95_LPUART_3_IRQ    =3D 64,
> +    FSL_IMX95_LPUART_4_IRQ    =3D 65,
> +    FSL_IMX95_LPUART_5_IRQ    =3D 66,
> +    FSL_IMX95_LPUART_6_IRQ    =3D 67,
> +    FSL_IMX95_LPUART_7_IRQ    =3D 68,
> +    FSL_IMX95_LPUART_8_IRQ    =3D 69,
> +
> +    FSL_IMX95_LPSPI_1_IRQ   =3D 16,
> +    FSL_IMX95_LPSPI_2_IRQ   =3D 17,
> +    FSL_IMX95_LPSPI_3_IRQ   =3D 61,
> +    FSL_IMX95_LPSPI_4_IRQ   =3D 62,
> +    FSL_IMX95_LPSPI_5_IRQ   =3D 177,
> +    FSL_IMX95_LPSPI_6_IRQ   =3D 178,
> +    FSL_IMX95_LPSPI_7_IRQ   =3D 179,
> +    FSL_IMX95_LPSPI_8_IRQ   =3D 180,
> +
> +    FSL_IMX95_LPI2C_1_IRQ     =3D 13,
> +    FSL_IMX95_LPI2C_2_IRQ     =3D 14,
> +    FSL_IMX95_LPI2C_3_IRQ     =3D 58,
> +    FSL_IMX95_LPI2C_4_IRQ     =3D 59,
> +    FSL_IMX95_LPI2C_5_IRQ     =3D 181,
> +    FSL_IMX95_LPI2C_6_IRQ     =3D 182,
> +    FSL_IMX95_LPI2C_7_IRQ     =3D 183,
> +    FSL_IMX95_LPI2C_8_IRQ     =3D 184,
> +
> +    FSL_IMX95_USB_1_CTRL_IRQ     =3D 175,
> +    FSL_IMX95_USB_2_CTRL_IRQ     =3D 176,
> +    FSL_IMX95_USB1_WAKEUP_IRQ     =3D 173,
> +    FSL_IMX95_USB2_WAKEUP_IRQ     =3D 174,
> +
> +    FSL_IMX95_GPIO1_REQ0_IRQ  =3D 10,
> +    FSL_IMX95_GPIO1_REQ1_IRQ  =3D 11,
> +    FSL_IMX95_GPIO2_REQ0_IRQ  =3D 49,
> +    FSL_IMX95_GPIO2_REQ1_IRQ  =3D 50,
> +    FSL_IMX95_GPIO3_REQ0_IRQ  =3D 51,
> +    FSL_IMX95_GPIO3_REQ1_IRQ  =3D 52,
> +    FSL_IMX95_GPIO4_REQ0_IRQ  =3D 53,
> +    FSL_IMX95_GPIO4_REQ1_IRQ  =3D 54,
> +    FSL_IMX95_GPIO5_REQ0_IRQ  =3D 55,
> +    FSL_IMX95_GPIO5_REQ1_IRQ  =3D 56,
> +
> +    FSL_IMX95_LPWDOG_1_IRQ    =3D 31,
> +    FSL_IMX95_LPWDOG_2_IRQ    =3D 32,
> +    FSL_IMX95_LPWDOG_3_IRQ    =3D 77,
> +    FSL_IMX95_LPWDOG_4_IRQ    =3D 78,
> +    FSL_IMX95_LPWDOG_5_IRQ    =3D 79,
> +
> +    FSL_IMX95_PCI1_INTA_IRQ =3D 306,
> +    FSL_IMX95_PCI1_INTB_IRQ =3D 307,
> +    FSL_IMX95_PCI1_INTC_IRQ =3D 308,
> +    FSL_IMX95_PCI1_INTD_IRQ =3D 309,
> +    FSL_IMX95_PCI1_MSI_IRQ  =3D 310,
> +
> +    FSL_IMX95_PCI2_INTA_IRQ =3D 312,
> +    FSL_IMX95_PCI2_INTB_IRQ =3D 313,
> +    FSL_IMX95_PCI2_INTC_IRQ =3D 314,
> +    FSL_IMX95_PCI2_INTD_IRQ =3D 315,
> +    FSL_IMX95_PCI2_MSI_IRQ  =3D 316,
> +
> +    FSL_IMX95_LPTMR1_IRQ =3D 18,
> +    FSL_IMX95_LPTMR2_IRQ =3D 63,
> +
> +    FSL_IMX95_MU_1_A_IRQ =3D 224,
> +    FSL_IMX95_MU_2_A_IRQ =3D 226,
> +    FSL_IMX95_MU_3_A_IRQ =3D 228,
> +    FSL_IMX95_MU_4_A_IRQ =3D 230,
> +    FSL_IMX95_MU_5_A_IRQ =3D 205,
> +    FSL_IMX95_MU_6_A_IRQ =3D 206,
> +    FSL_IMX95_MU_7_A_IRQ =3D 234,
> +    FSL_IMX95_MU_8_A_IRQ =3D 235,
> +
> +    FSL_IMX95_MU_1_B_IRQ =3D 225,
> +    FSL_IMX95_MU_2_B_IRQ =3D 227,
> +    FSL_IMX95_MU_3_B_IRQ =3D 229,
> +    FSL_IMX95_MU_4_B_IRQ =3D 231,
> +    FSL_IMX95_MU_5_B_IRQ =3D 232,
> +    FSL_IMX95_MU_6_B_IRQ =3D 233,
> +    FSL_IMX95_MU_7_B_IRQ =3D 207,
> +    FSL_IMX95_MU_8_B_IRQ =3D 208,
> +};
> +
> +#endif /* FSL_IMX95_H */
> --
> 2.53.0
>
>

