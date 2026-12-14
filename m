Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147A9606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tDI6QwUr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4yF-0001ay-Fa; Mon, 14 Dec 2026 07:15:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xd4yC-0001aj-EF
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:15:56 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xd4y8-0005ZU-RB
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:15:55 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-389abda70cbso4252805eec.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 04:15:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797250551; cv=none;
 d=google.com; s=arc-20260327;
 b=dkBt3aENnCXJ9uVDjLCrqAEAaIOrZwGiQ8JxAZXlysNo8Iw51bhf5d1aCGPZqD5755
 W5SIeBXxEBBi+GCI//GjZArfDK1WVdsSYrKhIFEj3IhAmJTis2pSZDx3SX3AXmzxsEaB
 rhzkFve1QcrEoRM3hnrGMg+7cvL5XZ1TUYlGvl8vt1qAdTVzPg3+Wj0MHGx3qSTdmzAJ
 7FImGU4lPUcL4W1QELJE9mmZnQuflEZ+4ZvOuHnVN0vrhEXbZ0aSfm4y9I8oT55TeX4D
 4mtho6mAfCbmcgnVSQSxVbWCBoCqc0zNcXIdKNE/Wv7YtnQrn6H64+wkX/XBuJRI5ZcR
 dEaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=QGayXvwwJlzYoadnu8uIE0xmmgfpiVrn5QFuBpx3YKc=;
 fh=xErnWcyaRg5BUoc73HOfJ1BaH8L5+WEpD9WIGIcKLuc=;
 b=r4LD+e+eS5M8cEeo3Y6svs7viepLa71d3ie5s1C+ecWg8/gWQZo0jQ/U+tnL1Hrr0H
 TTfQVWCMWrz/d3ojsJh8tEAvGP4TAVR5d7nfGVqKSmIyqCOi7ZAu679qxbksH2qs3Zhh
 RcndwcbVZ0LXEumqoL0yPFI9lGTnaRsyF8hP879zAQ835WKfRa7PyLIGDMd3RMnmhO0q
 lFpcYNM5p2cHXRIX6YiVB4927R6R1+yaTFTwfuWEn1XxBSqDIqdrGcvp5UQ6ZOlXUbP4
 KHti4zpZO3aI3v4X1ilq2Kbl3INKIDHg5zsVV2ebU4rpwy8XOnPSzJXJnIwPPEC76VFx
 gwRg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797250551; x=1797855351; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QGayXvwwJlzYoadnu8uIE0xmmgfpiVrn5QFuBpx3YKc=;
 b=tDI6QwUreTTpwv7ndy59eOF2Jmr9Aae6lIrbIuCxZTyAfXzBKGqO4J40IAa0mw3rPW
 1976aRJx8YQkVkcLbT9nLgR2BRYRmiJ0AQPPwOb18WvK1m+QPe0N06NYrk5PwIK0cy6a
 zI+KxBvTZscuXbLFdviF4oCweq7RhLkHEPb/Zoe7z7v51Kg0WEuXARiW40xnUDC86Ym0
 TSJWzngu4/5nMoc4IkQZkaT4lo3TQOHRuPTYvekkKBRht/ulUvP28/vdIBObEsvTiqLh
 B22cYBeawTho9np4h6cbpfBkuMD0bv7XTbNTVty/o1c+EMJeGH5HgPyZOzIcRBrsy8yd
 leHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797250551; x=1797855351;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QGayXvwwJlzYoadnu8uIE0xmmgfpiVrn5QFuBpx3YKc=;
 b=RhMWU89iLv8YBW7+Ig6J90GIjy8BZ2ixl8qYiehXU2kDYkCwIplb7wfyVbN4b1/i4Z
 3WANxXihD3CUqzxRYDOKCl+LHCWmK3/CmGlfcR9R3S4rAYblMaOqRdPWw6+jB+tTQ2pc
 wf+QwzrOlNiyNhkST0mOMTqYonlI9bSYAW9jL7Ap/5C/Bl5GK+NJdKrAvi5gN4+slK2u
 S2JaXA/pdmY1vUiXjuG/A/W/A+bhXTOlA5vuc7LIzsXxU2umdQtF4OU0KYJxlqM5QZoC
 59YGqCRz20BdXZY8R+NScpV+GNC1TN9hzx/Cr2Ti/nwa4HO3Qo/GFin4REs8F9OsYjB4
 xBEA==
X-Gm-Message-State: AB4q+uFnMPS7YGA//1hizAyvKv9m8Xy6di1+wc6grs0cr8QD2Fvl1RpY
 w/JLHc6ypeCPPJCDLXbVAP/EFLnY077AvHeaRKXh3BYsd+AioMOZLXgxQ74gIbDr25x7PMcjF8J
 tHT2GFKkFKsAMPj71hOGbxcSNjEfb3iA=
X-Gm-Gg: AZFdTZeA91nCjZBte9taVWe+VqHVeYHkBjwFflr3nYtDvtFQcxvNtmFpRsXhXrAXQpG
 OkxhaEpEfa0G7R1YUWwhkSFwuwU0LIGeYHFzNlUWH3CQJWYd0+1Frpxf0pBwRNZ8mTXgt4y7QQi
 jWBnCDo3VoKBAu1mNTyeOw0ev6gt9eesraH6zYDZMf0J59YdMO/wms8MTWGnhIoWo+FfKfqdOhD
 Mo8K4Hyqv8DkHnbW4MJj2sb3QrZHoc7WxKFUTTkZPlWO9i2vyfvE8cVvtKnk5u/QHH3pJX3FM+7
 SMrjxxJ6syJwTTOuB0cmr+dyGp8PP83duJlwQGM0ocfqVlY/pRq7mJzpYnNxocR5benLINf1KpK
 n5vCrwk3hz8Q9daQi0JP70F5katUUuCSYGNIXr9sgyy7/ir6j0jKHeVRk3hOZWa9xK4uIYHK81e
 79YfbwTPN2djiu54o=
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id
 5a478bee46e88-389f63fdf08mr9229029eec.27.1797250551050; Mon, 14 Dec 2026
 04:15:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214113757.21260-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261214113757.21260-1-philmd@oss.qualcomm.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Mon, 14 Dec 2026 16:15:38 +0400
X-Gm-Features: Aa3M54odBOmwGjR4MqzRTng0gp47wh2Ol3S2O8bSsFMTP0Y4419DUC7wgLRXMmE
Message-ID: <CAJ+F1CJ=Ho05ziMgjqH8S+iAE=cekUey-YXjmR6rQERaix46vw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:39=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> qdev_get_fw_dev_path() formats into a char[128] and sums snprintf()
> return values. Once truncated, the sum exceeds the buffer size, the
> remaining size wraps and the next snprintf() writes past the end.
> Use a GString instead. Paths which fit are unchanged.
>
> Reproducer, with 9 nested PCI bridges:
>
>   $ qemu-system-x86_64 -M pc \
>     -nodefaults -display none -S -monitor none \
>     -device pci-bridge,id=3Dbr1,chassis_nr=3D1,addr=3D3 \
>     -device pci-bridge,id=3Dbr2,chassis_nr=3D2,bus=3Dbr1,addr=3D3 \
>     -device pci-bridge,id=3Dbr3,chassis_nr=3D3,bus=3Dbr2,addr=3D3 \
>     -device pci-bridge,id=3Dbr4,chassis_nr=3D4,bus=3Dbr3,addr=3D3 \
>     -device pci-bridge,id=3Dbr5,chassis_nr=3D5,bus=3Dbr4,addr=3D3 \
>     -device pci-bridge,id=3Dbr6,chassis_nr=3D6,bus=3Dbr5,addr=3D3 \
>     -device pci-bridge,id=3Dbr7,chassis_nr=3D7,bus=3Dbr6,addr=3D3 \
>     -device pci-bridge,id=3Dbr8,chassis_nr=3D8,bus=3Dbr7,addr=3D3 \
>     -device pci-bridge,id=3Dbr9,chassis_nr=3D9,bus=3Dbr8,addr=3D3 \
>     -device e1000,bus=3Dbr9,addr=3D3,bootindex=3D1
>
>   =3D=3D36994=3D=3DERROR: AddressSanitizer: stack-buffer-overflow on addr=
ess 0x16fdfc2aa
>   WRITE of size 1 at 0x16fdfc2aa thread T0
>       #0 0x108fa9c9c in memcpy+0x29c (libclang_rt.asan_osx_dynamic.dylib:=
arm64e+0x85c9c)
>       #1 0x198cd0ac8 in __sfvwrite+0x14c (libsystem_c.dylib:arm64e+0x4ac8=
)
>       #2 0x198cd06ec in __vfprintf+0x2c84 (libsystem_c.dylib:arm64e+0x46e=
c)
>       #3 0x198cf8c1c in _vsnprintf+0xd0 (libsystem_c.dylib:arm64e+0x2cc1c=
)
>       #4 0x108f3fc00 in vsnprintf+0x7c (libclang_rt.asan_osx_dynamic.dyli=
b:arm64e+0x1bc00)
>       #5 0x108f40768 in snprintf+0x44 (libclang_rt.asan_osx_dynamic.dylib=
:arm64e+0x1c768)
>       #6 0x100936630 in qdev_get_fw_dev_path_helper qdev-fw.c:81
>       #7 0x100935fb4 in qdev_get_fw_dev_path qdev-fw.c:91
>       #8 0x101674738 in get_boot_device_path bootdevice.c:215
>       #9 0x101673f8c in get_boot_devices_list bootdevice.c:261
>       #10 0x101045ac0 in fw_cfg_machine_reset fw_cfg.c:975
>
> Cc: qemu-stable@nongnu.org
> Fixes: 1ca4d09ae0bc ("Add bootindex parameter to net/block/fd device")
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
> v2: Use Marc-Andr=C3=A9's suggestion
> ---
>  hw/core/qdev-fw.c | 41 +++++++++++++++++------------------------
>  1 file changed, 17 insertions(+), 24 deletions(-)
>
> diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
> index f1489c02dfc8..6e3deb4b4663 100644
> --- a/hw/core/qdev-fw.c
> +++ b/hw/core/qdev-fw.c
> @@ -60,37 +60,30 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState =
*bus, DeviceState *dev)
>      return fw_path_provider_try_get_dev_path(obj, bus, dev);
>  }
>
> -static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int si=
ze)
> +static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
>  {
> -    int l =3D 0;
> +    g_autofree char *d =3D NULL;
>
> -    if (dev && dev->parent_bus) {
> -        char *d;
> -        l =3D qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p, si=
ze);
> -        d =3D qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
> -        if (!d) {
> -            d =3D bus_get_fw_dev_path(dev->parent_bus, dev);
> -        }
> -        if (d) {
> -            l +=3D snprintf(p + l, size - l, "%s", d);
> -            g_free(d);
> -        } else {
> -            return l;
> -        }
> +    if (!dev || !dev->parent_bus) {
> +        return;
>      }
> -    l +=3D snprintf(p + l , size - l, "/");
> -
> -    return l;
> +    qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
> +    d =3D qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
> +    if (!d) {
> +        d =3D bus_get_fw_dev_path(dev->parent_bus, dev);
> +    }
> +    if (!d) {
> +        return;
> +    }
> +    g_string_append_c(p, '/');
> +    g_string_append(p, d);
>  }
>
>  char *qdev_get_fw_dev_path(DeviceState *dev)
>  {
> -    char path[128];
> -    int l;
> +    GString *p =3D g_string_new(NULL);
>
> -    l =3D qdev_get_fw_dev_path_helper(dev, path, 128);
> +    qdev_get_fw_dev_path_helper(dev, p);
>
> -    path[l - 1] =3D '\0';
> -
> -    return g_strdup(path);
> +    return g_string_free(p, FALSE);
>  }
> --
> 2.55.0
>
>

