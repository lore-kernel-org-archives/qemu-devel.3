Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B62606A32F
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyL3TQC8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd428-0006sc-5F; Mon, 14 Dec 2026 06:15:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xd421-0006pt-20
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:15:51 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xd41x-0002KU-6i
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:15:47 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so4683632c88.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:15:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797246942; cv=none;
 d=google.com; s=arc-20260327;
 b=mphqSKrvOFKTKWwIS9ze/u140AEGoElK9lFzGRHrzsZuUc/s1J9rp39xgPZrgGRQOg
 ICLmHWE9s3via6fDWXgIQEhVBHAiGEEQdr1JEMsplk8VfAxhjfgLSrZ9MNJECMvVWEwU
 BUhds/AgMXYDnnb4tam8w33Y196WhD9js90VmwoKZpC2U6zfcS+BGwVUgeu59C1A/Egn
 YaNYZSx98KGpESzPE6vZu1pqnIM1FsADz2C2xwX9wJbMgeL3G+lbNq+ZxYV8B8rHSKB6
 RZ7cO0IwtGQ7faRoYqisN2j/WePZ+cLbH8yfWJG1W48X1P7BZ+bsZ9vkd8+aeQXB+TJ1
 XN5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9xVj13xscQQrnFS1oHeY/WbTQib/4MLZTRIOvYvUI2A=;
 fh=xErnWcyaRg5BUoc73HOfJ1BaH8L5+WEpD9WIGIcKLuc=;
 b=QI8ErnaWRNcphAQ62McN7xshLNAcbceROfd44oIYRof5TYO1DkA5S17G8uSmaKCF9K
 NGmzyqdeRBK8itOBMiNb30qtg5Skx/uNaDQi1IQ48alWXt4vBzV/N7zv5fBhMIJB+G3E
 GflELGFiiVMcg1K3IeGMJgqLFssduUoC94fvWOlzu6t9dOozCqpTlYZrRv9gXAfH8U/d
 9t80E+aKgJSl8N0K16TzMrfpy3AkNYvArw/+OR53aWTDwzHL8pkrx2Ri/sjxnStm95A1
 ku/46evQqJAX/FG1um6zKUB5w7xrz+OMehbja8wMJmnD0NLhdtf15KkYRuzDZ+mF2SW2
 gYww==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797246942; x=1797851742; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9xVj13xscQQrnFS1oHeY/WbTQib/4MLZTRIOvYvUI2A=;
 b=LyL3TQC84PRYDrY+E3uimPAoFDLORA0E/UpnAv9uAWOGaSUgzVv/PCtDrPVfOwAo5J
 /+Btk4ySFYKcH8gnKcqi+wPY+3ZhRrG3MVdcCaOmpfwneAjoMzkexl1gKTOYXunYLnwL
 lrPUTcK59vCs+TcrBYEoqmOngFT4/7TaJqZZfnc+847iEi0b5oVQ+IH69znN8+1WBaZf
 w+w7x/I+zDJNlq3Cqu+HKJe9M1SZiRPke4TGQft3Si9o4yljOjhM8YpZiFJPNYhbuYtT
 qEOU83j+c871NsGQuCQLj6YZpzPzElEaX4lOlU8he12ZOs1LY02do2ZcW3qJ0S93Vt++
 tb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246942; x=1797851742;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9xVj13xscQQrnFS1oHeY/WbTQib/4MLZTRIOvYvUI2A=;
 b=f2BoZfR2Qkq6u+810Z5ierx23CrJ7FQhjGy3CTUeo6ZW2NhWbCcJSdqm9L1ELLYWc6
 yK2k7wd/0aJwjVrUsQwmQxsM4ewlHdhKS7OeSZqR9+KaXwPdAtTm8x/xr29GeZ5wyqhh
 BhEUisnk/xC8CzD6M5M8OfyM6YRpdeucYX0o8sETqPaHoKiFWtF6NPxqQgf4ATdDItIz
 VMEWz7zuTbHEwjd+LTILhkdnKshB5LqL/ITdTScl4FhFKxlDg11QYB7Vwqm0Uh9VB5St
 MznwAj9kgd79q1ARpeAa+UIRIxdyr/QTDLcVSgBCf9Udh9ffEuJZ79Xs7QGwYT0RDAHJ
 vmFA==
X-Gm-Message-State: AB4q+uExnKV47PYkfzlneaXzn7pJFVSUx4fm41bFnVGFWPaLdtCUwvi7
 5pGOU2Ysj9c2lun7l4n9N7nFHbOX5/cVEQar73Wf1bZdJbuCraXFcOhAM7DejQ3BedS42RNr63n
 zDXVki3GscodSLA5A/wYkmpx+/C9gDf7+JAuahKA=
X-Gm-Gg: AZFdTZfZsEq6FJN8+SxbgzY9/LPK7bi1+TOaJnYNe5d0R8vQKCSxJ6EKUkx3X47wm45
 qcCSq6U69C5dYj6ofuWmNKWZuKHn3RF3OpcS+TFbzSxwQP3YksKG01f4sB5wiQhCOMnQOtZvGLu
 Idv7ukH65FDd/wN2JBJsps4oOipAOw+sv4oy6rQhUpiawAh9NV+5bZZko9UVdGfnTnRdXAZKysM
 rzeHX2nzdzOtMCDdIJOmIb4pZK/vafkmHjjNuLRt3vUicxa/douWtdxe0EI6mCzTUdWLv168Ifu
 tSv096Ns4fI2HC5i0ajeOE/hXe8v+VUtXnBp7RjCJA07Qy6LVuLyL3hm/uYOAC0RhdfJBXwQawb
 Jj0tHa4n8ncFDRqDHDpalYiS7Qm5kOrT2NTFrJbUbox9E+JcGAw7iVpR9KP/6vrj2kMAR
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id
 5a478bee46e88-389f6315cebmr7836094eec.10.1797246941677; Mon, 14 Dec 2026
 03:15:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214091606.48941-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261214091606.48941-1-philmd@oss.qualcomm.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@gmail.com>
Date: Mon, 14 Dec 2026 15:15:29 +0400
X-Gm-Features: Aa3M54q2zwLyU4s3orVxzWvX-zslyo8-eCrIjq242E-rVJT9sdq965J5MXump9E
Message-ID: <CAJ+F1CLJJ+-DdS_8TqXKo+Epfm4v0ZtPQRvD8WowBiaARsjx+g@mail.gmail.com>
Subject: Re: [PATCH] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dl1-x122c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Mon, Dec 14, 2026 at 1:18=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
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
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  hw/core/qdev-fw.c | 44 ++++++++++++++++++++------------------------
>  1 file changed, 20 insertions(+), 24 deletions(-)
>
> diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
> index f1489c02dfc8..e6189b1802c0 100644
> --- a/hw/core/qdev-fw.c
> +++ b/hw/core/qdev-fw.c
> @@ -60,37 +60,33 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState =
*bus, DeviceState *dev)
>      return fw_path_provider_try_get_dev_path(obj, bus, dev);
>  }
>
> -static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int si=
ze)
> +static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
>  {
> -    int l =3D 0;
> +    char *d;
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
> +        g_string_append_c(p, '/');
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
> +    g_string_append(p, d);
> +    g_free(d);
> +    g_string_append_c(p, '/');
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
> +    g_string_truncate(p, p->len - 1);

lgtm,
but while at it we could remove that truncation by prepending '/'
before each element instead.

diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
index e6189b1802c0..6e3deb4b4663 100644
--- a/hw/core/qdev-fw.c
+++ b/hw/core/qdev-fw.c
@@ -62,10 +62,9 @@ char
*qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState
*dev)

 static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
 {
-    char *d;
+    g_autofree char *d =3D NULL;

     if (!dev || !dev->parent_bus) {
-        g_string_append_c(p, '/');
         return;
     }
     qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
@@ -76,9 +75,8 @@ static void qdev_get_fw_dev_path_helper(DeviceState
*dev, GString *p)
     if (!d) {
         return;
     }
-    g_string_append(p, d);
-    g_free(d);
     g_string_append_c(p, '/');
+    g_string_append(p, d);
 }

 char *qdev_get_fw_dev_path(DeviceState *dev)
@@ -86,7 +84,6 @@ char *qdev_get_fw_dev_path(DeviceState *dev)
     GString *p =3D g_string_new(NULL);

     qdev_get_fw_dev_path_helper(dev, p);
-    g_string_truncate(p, p->len - 1);

     return g_string_free(p, FALSE);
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


--=20
Marc-Andr=C3=A9 Lureau

