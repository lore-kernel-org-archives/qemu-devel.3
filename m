Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AC0606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww+WWM7j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2h8-0002WS-6v; Mon, 30 Nov 2026 09:49:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gJ-0001z9-29
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:40 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gG-0006AB-Cs
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:38 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so10766281d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050115; cv=none;
 d=google.com; s=arc-20260327;
 b=o3lKOhluPGtAWdbgHSBD7IDEno6qZMN9mdU/i0nfLM4PhMPK3aGk/yarOcYX3fR7qY
 c4gBnlgfD+eM918fqXFNvHz791KnJkql+Y8Ouvy0FMOfIiLgbg9F1Uf68Oojo3Htm6rB
 MZpIjlEPCrkYduHRmB2HzHeQGALHPVpV+ajIbhVjKD7UxqLeJ2TOsJxz+64hCcmrgVGv
 00TQoMZxFY4A/txpwcwpDeH3iy2lCr0RSuc4uWarMwwIsTlvP6LT+S0RuNI06LSN5yXu
 yPRmQnU6N2ao3HJSapv2Q0EO7Dwg+5C3HJHry6s3U5+LYOF8Nru21H1ZoDz69XmWUAcU
 CFLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=HJ5WKvOFlePhhNmH5U9rM1UWHNOEEhcLgdyShtglFZH4KQEB4T0dD0h+1QFEuG9rJn
 5+2Xlv5e2ora2KDWxA4IIjOf7fRStYVwTnk7TzOH4fKtmhdjibzVE5X+LoCz7ijThOdl
 Ilzc53ZIBjwGQC70MmERVMlLB/LLMS3CbS8JxCOOOtzjcLl6IJVBbsTD0XnBXZFj5uo/
 8rdUMN9rcMHVSoME+ahg2G/VEAlh+hkJWoZ/bEzfOUuaU5whQ11aPYBO97MNDOGQJXCL
 RUtXlh7Yo3nvt6XNM3tR1pFU1bFKoM9hBNJ75qwj/Vkoo1Lynams/OVIYcy2NC7X7Dc4
 T9dQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050115; x=1796654915; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 b=Ww+WWM7jpuAJFqInO6MLH6rcZLt7M5ewEG4P6YJANTYR78gzEl9br8Fr0xuMPyaRB8
 EQ3KFeBa56Tg0HgpcWbVRuP99pD2sCsWf1ngux4HnoHxeuSNQ7RCrkH1AwoUcdqGPjiJ
 o32s/Ztq+Wmf2zXimt50QRasOAK9wDT7fpAkTXCBZEGESoTkYFtRYtyd56ACLsY4uNol
 Ft/EM/AKB026iLqTGIwROSstfHTtVKR2QkAo8J+n7jedwkQlyaWhxXJ69+CvrPcZlWxb
 Bi/5jwV3aqvh/9pAiSH3V4KuBnfCb5mlkEhuEilFb1aC5G6OQcCLtTIKOpiLnWvXLhHq
 dYJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050115; x=1796654915;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 b=Ixf+JCR8r1302UEYMkKabPkqDKicZLXqXNGYetDYxsj9E+B9JVU5NpnEUNrsJ+VLM/
 jtdN8ISYsAU9XQ4fgRchmM2uwHh9Il2Bwph5fNG5kiQY6bEaWE7zjw6xRcNL+Zffklja
 sSnww/wFzdN3bDEGHY+JmdpCig5wAZ2+cK5V2PIOr9GCznOsSEoAqUL5rqRDJennUYjW
 XHS/2GgbSfh9ZC2TkKscrRk1GXyUR8fjTNYH4UQrm7+ZoO6FcvRB1m5++F+2Oe41GPOJ
 n5phY4oav/9NPMHM53ZuMBopKht1Y/Rb9pfpOSnlrXVnQ9GvqFBS4oMDQiKm9qqqu4qI
 hqiw==
X-Gm-Message-State: APuU4Z93+ruqfW/i5S8uXkehEcwIibeODUE7Brnd34jmApLNK8/0oEbE
 ZwWDRp9ZQQc4ZPhm/36/pwPSZCOtNkk+etDPwz/Z9BPimexAnCLEO7nekXhJ+1tj7A33HrI6TYF
 UB1E+KMLJDBM7Lyo9aSQ0YbAk6E3W5TI=
X-Gm-Gg: AZFdTZcvQVrQTapAv8fXF/VBIZXUC+2ZZzmJUZupHXJpREXoRKNx8syjtsaxQ/XeA6m
 dPad6a2rxWPahWHNwNYjOsYDssp2Ra51FLlbJeRT4B4GNyaJ/c1mzeRtAL7ikhYKroV+vLsl8I6
 R7HzaU94FG7BTZqSjYq1F23TfovTbq4W2Cmgl1d2YjEc3vQVQLDO9aiOL6tcO7xnoqWCB+Lon/a
 1ioEzN1IMZ6+qj3mMt6PjJaiDqCfgoUmjGqRCTX8CUr9Ymym93QjzFG91HLXuUHgu0Ek4il6b1J
 +BmU1KaODXS/TuoHPH2WIl1DfFKZ5pCFeNo6PVWcwTA1BqsG+a6sVmkWP9+ZUes97TBstrKr86h
 4kk/umyyszeOpSCE8yh09YDG3urzOLJUFCW8evcsDyFGFG/N0Xs9UiUef06KKpc0z0gL/
X-Received: by 2002:a05:690e:1209:b0:679:9971:e851 with SMTP id
 956f58d0204a3-67df42cd939mr12940864d50.2.1796050115102; Mon, 30 Nov 2026
 06:48:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:23 +0800
X-Gm-Features: Aa3M54qV7_mi2YdVC2ARt1QuazUJRzYlWt_xGVr8zN4z4YlImdmt5Ma0Qol1qGI
Message-ID: <CAEUhbmV695XdS4_Q2A_0rZ1dV9nftO6OLJDfEzrTuwbjKhk6bw@mail.gmail.com>
Subject: Re: [PATCH 7/8] hw/sd/sdhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> sdhci_poweron_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
> index 1e70e1e..277bd16 100644
> --- a/hw/sd/sdhci.c
> +++ b/hw/sd/sdhci.c
> @@ -332,14 +332,14 @@ static void sdhci_reset(SDHCIState *s)
>      }
>  }
>
> -static void sdhci_poweron_reset(DeviceState *dev)
> +static void sdhci_poweron_reset_hold(Object *obj, ResetType type)
>  {
>      /*
>       * QOM (ie power-on) reset. This is identical to reset
>       * commanded via device register apart from handling of the
>       * 'pending insert on powerup' quirk.
>       */
> -    SDHCIState *s =3D (SDHCIState *)dev;
> +    SDHCIState *s =3D SYSBUS_SDHCI(obj);

This callback is shared by the SysBus and PCI variants through
sdhci_common_class_init(). Since sdhci-pci does not derive from
generic-sdhci, this cast aborts during startup with the default QOM
cast checks enabled.

>
>      sdhci_reset(s);
>
> @@ -1696,10 +1696,11 @@ const VMStateDescription sdhci_vmstate =3D {
>  void sdhci_common_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>
>      set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
>      dc->vmsd =3D &sdhci_vmstate;
> -    device_class_set_legacy_reset(dc, sdhci_poweron_reset);
> +    rc->phases.hold =3D sdhci_poweron_reset_hold;
>  }
>
>  /* --- qdev SysBus --- */
>

Regards,
Bin

