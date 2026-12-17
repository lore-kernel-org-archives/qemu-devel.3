Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EEB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AmWmMsOZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeLEO-00032M-2n; Thu, 17 Dec 2026 18:49:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeLEF-0002zH-J2
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:49:44 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeLED-0001C4-DI
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:49:43 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so13275915e9.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797551380; x=1798156180; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wVBhCk9KoB6zPbIYH6Cp78J9F2aFnC8YLn6bDtAubP4=;
 b=AmWmMsOZgrlWT31BWvDx0vs3bH4XRiTaj7B1VTxm7N50Qx/m3UsCIUbqaCPAhbaLxP
 Yj8C+REfpYZCKWiy/ymwX9YABPSDXr/jesdZAytma/9azUXkaf68YyQBtL7W5kn868Tq
 QIm68LWdcYNTYTVlMMrbQhX8ZAVVAJlFoRmWCNbL5e0p9lO/DAhqqWntWMicqOS93OYK
 mxr3aVtoExE6xaevOQKZPJjiH+buPh9G+OQx8bViQt8Q8L23vDt5vxTJxwaqKmkjFxdk
 mHhhnKRM1/yFuAVSo3NnXzmmU82OAASQX7WVmEYtJGUWRniyYJdqWL/rBTZimwv+6SF3
 qDJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797551380; x=1798156180;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wVBhCk9KoB6zPbIYH6Cp78J9F2aFnC8YLn6bDtAubP4=;
 b=BfmpsUdW8k56OttoS0DwD4AjMAuIQBaYd7nj1MTSGfCm6XmkjL9/QrE5jkWr2OwobB
 MvUd86HAHWWuFSq4ikmGhvqyq1f+L3V+wJLeIsMWz8OAwVqviiYtpDw9Z7PUV7TX67tU
 jq7GTMqGETWWP28IlhGJKN/j/3468RH+EK8sTQp+pmrvDGv7hJBxO7Urbkbbxo6AdSfV
 ZSdVATy/CBb3Q7gDqXcvWOzwcGRh88W2uZf3KaENWoz9v+Wr2oVKsV0D+J+A4myF6lcf
 D/M5Y3xkECIIkU8kqhN3xN1WWVS7rP8VGdJ9KfOzPM0ed/Icc1GVtr+w+csy48bKnak1
 HzgA==
X-Gm-Message-State: AB4q+uEvy8T5ChNmf0MKLYrvZFpAvRDcXrtlHk26JKJ5NlRcQbLkNpbB
 nkEiCyTUwpnwlbo+l4sA/lrXQmZX+mB+YzdiTDNA96CBiQmpny343pt9uloEUYolTCE=
X-Gm-Gg: AZFdTZfyntgjRvlyYd9SEtvFNE9OD8Smn+4lZUuIUftMG8Zn2rcHKQJYBEv6yOk6NVx
 MDeplGc7oGkxfsYFGvWFlPiHX2RDs9+GHzVr2mGb4sZCyMvZrKd5ncATSKvvuFww3LZUCj3f49c
 nGd0C/hZNKaJTVFcngCbL3Xm+D9JRV/ZZlL934VrEXMRLIVMYJr+45ifoKm3jL3t2C6w/P7aYh9
 8nrrit33QP+M1WgiXsL6QUy+9mJD5tVsjxZP10IXDDGCWfQG0PQkGndzEuVYVjeWSolwc0AKUJE
 BF8rO5JEY5ZBIAunaO7J9BGODWdmRKSF0hsHAPvC6VXrg70iQhpwJjMkRqZM9pxAfPT5Fr17KV+
 loNVN3AqZhalRA+2yW70J7kiRkk5169tLqGTeb+wn+3XBWv8DwOZD+cE0Yuk3JACZSrWC38Ctes
 5JF77WVG7TbGASGH1PKnhxLrSyo845geCw6mqBDGsOQxsgUEji7Ir9WmxOigGSMRrbwxjJulcjo
 z5JriDSpjt/Yb7ZrREQ1sj/pi+LJFCdPOc7Xz1H+DRk/yRBAAwqUE1jz6vbDw9eCUHxj6C9sCC0
 HP0vdV9P6mxU9pvk9PLO6MfaVq4aVShySUyR+uX/1gu2wEXxWA==
X-Received: by 2002:a05:600c:4f4f:b0:4bd:8192:6e4c with SMTP id
 5b1f17b1804b1-4bd9e0b458fmr62326885e9.13.1797551379713; 
 Thu, 17 Dec 2026 15:49:39 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm313474545e9.2.2026.12.17.15.49.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:49:39 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 3A6025F8BB;
 Thu, 17 Dec 2026 23:49:38 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Gilles Grimaud <gilles.grimaud@univ-lille.fr>
Cc: qemu-devel@nongnu.org,  Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org (open list:ARM TCG CPUs)
Subject: Re: [RFC PATCH 1/9] target/arm: add Cortex-M0+ CPU type
In-Reply-To: <20261012165840.99050-2-gilles.grimaud@univ-lille.fr> (Gilles
 Grimaud's message of "Mon, 12 Oct 2026 18:58:31 +0200")
References: <20261012165840.99050-1-gilles.grimaud@univ-lille.fr>
 <20261012165840.99050-2-gilles.grimaud@univ-lille.fr>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Thu, 17 Dec 2026 23:49:38 +0000
Message-ID: <87zeu3a2nh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gilles Grimaud <gilles.grimaud@univ-lille.fr> writes:

> The Armv6-M Unprivileged/Privileged Extension is optional. While the
> Cortex-M0 does not implement it, the Cortex-M0+ may - and the RP2040
> Cortex-M0+ configuration in particular provides this extension.
>
> Add the cortex-m0plus CPU type, with explicit initialization of all
> architectural state. Enable ARM_FEATURE_M_UNPRIV (introduced by commit
> 285e929908) and set the MIDR used by the RP2040. All ID registers are
> initialized explicitly, and their values inherited from Cortex-M0 have
> been verified to be appropriate for Cortex-M0+.
>
> Note: The MPU is optional on Cortex-M0+, so we do not configure the
> default 8 regions in the CPU type. The RP2040 machine correctly sets
> mpu-ns-regions =3D 8.
>
> Signed-off-by: Gilles Grimaud <gilles.grimaud@univ-lille.fr>
> ---
>  target/arm/tcg/cpu-v7m.c | 33 +++++++++++++++++++++++++++++++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/target/arm/tcg/cpu-v7m.c b/target/arm/tcg/cpu-v7m.c
> index 48b31d5eac..975c712b61 100644
> --- a/target/arm/tcg/cpu-v7m.c
> +++ b/target/arm/tcg/cpu-v7m.c
> @@ -76,6 +76,37 @@ static void cortex_m0_initfn(Object *obj)
>      SET_IDREG(isar, ID_ISAR6, 0x00000000);
>  }
>=20=20
> +static void cortex_m0plus_initfn(Object *obj)
> +{
> +    ARMCPU *cpu =3D ARM_CPU(obj);
> +    ARMISARegisters *isar =3D &cpu->isar;
> +
> +    /* Architectural state: M-profile, v6-M, with unprivileged extension=
 */
> +    set_feature(&cpu->env, ARM_FEATURE_V6);
> +    set_feature(&cpu->env, ARM_FEATURE_M);
> +    set_feature(&cpu->env, ARM_FEATURE_M_UNPRIV);
> +
> +    /* MIDR for Cortex-M0+, RP2040 variant */
> +    cpu->midr =3D 0x410cc601;

Hmm I'm seeing:

FAILED: libsystem_arm.a.p/target_arm_tcg_cpu-v7m.c.o=20
cc -m64 -Ilibsystem_arm.a.p -I. -I../.. -I../../common-user/host/x86_64 -I.=
./../linux-user/include/host/x86_64 -I../../linux-user/include -Itarget/arm=
 -I../../target/arm -Isubprojects/libvduse -I../../subprojects/libvduse -Iq=
api -Itrace -Iui -Iui/shader -I/usr/include/capstone -I/usr/include/p11-kit=
-1 -I/usr/include/libpng16 -I/usr/include/pixman-1 -I/usr/include/spice-1 -=
I/usr/include/glib-2.0 -I/usr/lib/x86_64-linux-gnu/glib-2.0/include -I/usr/=
include/sysprof-6 -I/usr/include/libmount -I/usr/include/blkid -I/usr/inclu=
de/gio-unix-2.0 -I/usr/include/spice-server -I/usr/include/slirp -I/usr/inc=
lude/SDL2 -I/usr/include/gtk-3.0 -I/usr/include/pango-1.0 -I/usr/include/ha=
rfbuzz -I/usr/include/freetype2 -I/usr/include/fribidi -I/usr/include/cairo=
 -I/usr/include/gdk-pixbuf-2.0 -I/usr/include/x86_64-linux-gnu -I/usr/inclu=
de/webp -I/usr/include/cloudproviders -I/usr/include/atk-1.0 -I/usr/include=
/at-spi2-atk/2.0 -I/usr/include/at-spi-2.0 -I/usr/include/dbus-1.0 -I/usr/l=
ib/x86_64-linux-gnu/dbus-1.0/include -I/usr/include/vte-2.91 -I/usr/include=
/virgl -I/usr/include/cacard -I/usr/include/nss -I/usr/include/nspr -I/usr/=
include/PCSC -I/usr/include/libusb-1.0 -I/usr/include/fuse3 -I/usr/include/=
pipewire-0.3 -I/usr/include/spa-0.2 -fdiagnostics-color=3Dauto -Wall -Winva=
lid-pch -Werror -std=3Dgnu11 -O2 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFF=
SET_BITS=3D64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrapv =
-ftrivial-auto-var-init=3Dzero -fzero-call-used-regs=3Dused-gpr -fstack-pro=
tector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-o=
verflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-=
fallthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes=
 -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundan=
t-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -W=
write-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-valu=
e -isystem /home/alex/lsrc/qemu.git/linux-headers -isystem linux-headers -i=
quote . -iquote /home/alex/lsrc/qemu.git -iquote /home/alex/lsrc/qemu.git/i=
nclude -iquote /home/alex/lsrc/qemu.git/host/include/x86_64 -iquote /home/a=
lex/lsrc/qemu.git/host/include/generic -iquote /home/alex/lsrc/qemu.git/tcg=
/x86_64 -pthread -gsplit-dwarf -fno-omit-frame-pointer -fPIE -isystem /usr/=
include/mit-krb5 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=3D600 -DNCURSES_WIDECHAR=
=3D1 -D_REENTRANT -DSTRUCT_IOVEC_DEFINED -DCPU_DEFS_H -DTARGET_ARCH_PREFIX=
=3Dtarget_arm -DCOMPILING_SYSTEM_VS_USER -DCONFIG_SOFTMMU -MD -MQ libsystem=
_arm.a.p/target_arm_tcg_cpu-v7m.c.o -MF libsystem_arm.a.p/target_arm_tcg_cp=
u-v7m.c.o.d -o libsystem_arm.a.p/target_arm_tcg_cpu-v7m.c.o -c ../../target=
/arm/tcg/cpu-v7m.c
../../target/arm/tcg/cpu-v7m.c: In function =E2=80=98cortex_m0plus_initfn=
=E2=80=99:
../../target/arm/tcg/cpu-v7m.c:90:8: error: =E2=80=98ARMCPU=E2=80=99 {aka =
=E2=80=98struct ArchCPU=E2=80=99} has no member named =E2=80=98midr=E2=80=99
   90 |     cpu->midr =3D 0x410cc601;
      |        ^~

when this arrives. Is there an ordering issue?

> +
> +    /* ID registers: same as Cortex-M0, verified to be appropriate */
> +    SET_IDREG(isar, ID_PFR0, 0x00000030);
> +    SET_IDREG(isar, ID_PFR1, 0x00000200);
> +    SET_IDREG(isar, ID_DFR0, 0x00100000);
> +    SET_IDREG(isar, ID_AFR0, 0x00000000);
> +    SET_IDREG(isar, ID_MMFR0, 0x00000030);
> +    SET_IDREG(isar, ID_MMFR1, 0x00000000);
> +    SET_IDREG(isar, ID_MMFR2, 0x00000000);
> +    SET_IDREG(isar, ID_MMFR3, 0x00000000);
> +    SET_IDREG(isar, ID_ISAR0, 0x01141110);
> +    SET_IDREG(isar, ID_ISAR1, 0x02111000);
> +    SET_IDREG(isar, ID_ISAR2, 0x21112231);
> +    SET_IDREG(isar, ID_ISAR3, 0x01111110);
> +    SET_IDREG(isar, ID_ISAR4, 0x01310102);
> +    SET_IDREG(isar, ID_ISAR5, 0x00000000);
> +    SET_IDREG(isar, ID_ISAR6, 0x00000000);
> +}
> +
>  static void cortex_m3_initfn(Object *obj)
>  {
>      ARMCPU *cpu =3D ARM_CPU(obj);
> @@ -325,6 +356,8 @@ static void arm_v7m_class_init(ObjectClass *oc, const=
 void *data)
>  static const ARMCPUInfo arm_v7m_cpus[] =3D {
>      { .name =3D "cortex-m0",   .initfn =3D cortex_m0_initfn,
>                               .class_init =3D arm_v7m_class_init },
> +    { .name =3D "cortex-m0plus", .initfn =3D cortex_m0plus_initfn,
> +                             .class_init =3D arm_v7m_class_init },
>      { .name =3D "cortex-m3",   .initfn =3D cortex_m3_initfn,
>                               .class_init =3D arm_v7m_class_init },
>      { .name =3D "cortex-m4",   .initfn =3D cortex_m4_initfn,

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

