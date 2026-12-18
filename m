Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF4D606A33A
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yFSVqLmq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeUZ5-00012n-8B; Fri, 18 Dec 2026 04:47:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUZ3-00012O-Hf
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:47:49 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUYz-0003Zb-DB
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:47:47 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-6806ed4e83aso444558d50.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 01:47:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587262; cv=none;
 d=google.com; s=arc-20260327;
 b=XmtkdODQ0MnqP0mW4/WUzl4Tu3xwKBpp6+7Ok5IyX734O400hf+9IsdrTbS88nVR1a
 mHpu4eqntL/vTvR5cU664eZOvHOjQIS8ICDDsizUj4muELktBG1Er+29BngpfigbgPBD
 hcZP4TzD/sH4+LHhWUpXRFGtfecm22SnSNH4ayert6nko13PXqoZkDeIiXhVtdg9SPmI
 AKcyKZ4ovmp3iH4KvNG0rE5PVB3JOZjxkUDFe7l1Iem1rl8merFAjDvDkzU3cCDESyj1
 1UJXEazeOi7mBzNR7r93X6laxSNfpQyb6/V0atyYH36AahK80D/lz+ieDbD7o0Lphokw
 VmpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tS0dWgA6uETfPUeibPfH72I1aMhRzA88Y0LkvuHyy20=;
 fh=4XZo3o8t3zYa0XosjWEY7ditkFonp8e401FmXthT5Xw=;
 b=RLltIBT4SUeUM2Jnu8Jal/riGUVjf1AaZ+yoBizTVaTqnNVmt76G3uzW76FqkwR7Bc
 EcCKXqDgzyZtxm4xwN1N1YtBKOMXl1wR24Z5xljtjY8RYLNCD0cIWlw8xhg90lsJUw+e
 f3wXG05FAWgTbaKqDBDKysOEJnpvvF8O4QuBiCbOdzJ3ZmsJBNfHvVZWgJn/aUzmCgtM
 byvmNmw3aWUZGIpt3uRp0Q5WRdUeAYXZhmZ+gBSwapXlvQjD5QsmpWDiua1OTN66PdMx
 tUYnUd4iHmPGYigrvaOLtN0OwOu4rV+JunC1WgvUadJwU0wKP1jyhEgjfk114HKDUOo5
 /1Yw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797587262; x=1798192062; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tS0dWgA6uETfPUeibPfH72I1aMhRzA88Y0LkvuHyy20=;
 b=yFSVqLmqSX/MIm3ZcaVVm1TdXWD9WVsTQlN/DtC1MQb1uvF4CJMmxRttpyQymkPawK
 cQ5/BWgrcW5MBrYNaEsfJIsDTJoKpnRhodBxCah5E+ylDDdxYBVJ+tUhlA2/1fJH0tQK
 om0uILzJIbHok1VymrSc1Ktbfh5zE4eEqFQhz3S1Tkc2pea+wq88iOawSTDDYGGqxZp/
 97XDOg9tTqNbTbs6aBbU5rDgy2NTyMs1WOPAkelUr+SglLqrNLXuWnZ3KVE7oZFawVhL
 V/ccKnumx4YmR+VJCe1uFxtI/LhySQffkkg7tfpUQSTetbUnxHDb5K6aNf2kAFHD+PyL
 npbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587262; x=1798192062;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tS0dWgA6uETfPUeibPfH72I1aMhRzA88Y0LkvuHyy20=;
 b=FZ4BXdikzfRN4CXc6BAwHXG6hOdl4JUf2XxO6K2NbWo/rk8SoSjV1CuzlPwuMocoSk
 J9mSzPXz3a3bTXoEDyDAPt2H0OSV5otUA4CCCAe6yX4c3HH9ffn9JAPZDvXWKnYTRzIl
 si41cMFGaQH2y4MqZqk7EzUXdlKE3lb91uPp0bsUh3VkL8VEGrNbHs6ftbX0AYDzukOj
 Zwq4hd64bk9ZdoXBZxhBwF8d7NLpsQ5wNkPUWlzHNvRLS06mJK5u1O41VzGPVTDawiAQ
 yMMICiwkBSoPqNffIMe/9RDCeVQi/fHrvd+BnZO5NcFbqtP1wFitaU7ucdiF78+wa+bB
 Wg5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFGCYZAMiHiUShHr6QIbBwE0YkTGTDaliip4gIPKOB8ZleHCH/ot4GUNNo51x1CqKlSEE0aDaej/+TY@nongnu.org
X-Gm-Message-State: AB4q+uHiTCV2USazwt7YYnx9flK2slU/gL3vewcK5oqfUqSkVXEnHnQ2
 qMf1K5fmP5QPWJfK73TdBRjKF+qENn48TdqwH7qPfiXfrdMyT/DHcu6ENXT8uAhXE6yeEvvgV7Z
 UDg5YVIuBhoBXwwUa9C6ndAtheCTvWqpR7Exyi9P9mg==
X-Gm-Gg: AZFdTZf2VHFrkcY8ZIIIL9DLjPEHLH/ukOpRH6TXTCqXkJOQI3SQjIrVFF67u2Rijvh
 1Qo9wBBepaLafqM+0RjZw1SVa06mkwOFX6nSdtlJfq30lMa71/PwN31wAXckFZKFkaR3F6+dB+r
 9VUdEmWJ/absWSWvBwinUotX2/gjl5+Jl26Y6Yik1NQXQ5Jyp+xnsPFplXjGNk5SqsQMrvnRgH4
 fVshYSTd4T7z6MlVS+JOPMi6tePfUAJLcS9zeh9YpLBfPLmDAwt2yXu1nuDQlkKwwsBm/Zm/SCt
 VF+tWvKdIhGlFDJI8uQbQDAOCT5NVGVdJRB+ghGVeOI8Tfh98egwQUZvOq57eef9n182XK2xE+6
 KIwuMU2wiSs0vAyn0DSXjMzhSEmNYDMAQ1fxEuk9BKr+ArXltLW7vcxAhQx0UaNlrGWSH9DqWAb
 dooW36lWXZNWNmzrU7o3zlvvsGbZSoXnyGmV3g3QDH1Q==
X-Received: by 2002:a05:690e:80c:10b0:680:ca4f:9f14 with SMTP id
 956f58d0204a3-680ca4fba9emr887574d50.44.1797587262017; Fri, 18 Dec 2026
 01:47:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012165840.99050-1-gilles.grimaud@univ-lille.fr>
 <20261012165840.99050-2-gilles.grimaud@univ-lille.fr>
 <87zeu3a2nh.fsf@draig.linaro.org>
In-Reply-To: <87zeu3a2nh.fsf@draig.linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 09:47:30 +0000
X-Gm-Features: Aa3M54oMB-wSTldGeAWtF_zVVjGwBg81d2VFC8_mLN3AdjXXkO_XOsZFvE-Bvmg
Message-ID: <CAFEAcA9sTy2ch+9X_iVu10r0JYy6zZqnGbovLsDgmmH1xGHYLg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/9] target/arm: add Cortex-M0+ CPU type
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: Gilles Grimaud <gilles.grimaud@univ-lille.fr>, qemu-devel@nongnu.org, 
 "open list:ARM TCG CPUs" <qemu-arm@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 23:49, Alex Benn=C3=A9e <alex.bennee@linaro.org> wro=
te:
>
> Gilles Grimaud <gilles.grimaud@univ-lille.fr> writes:
>
> > The Armv6-M Unprivileged/Privileged Extension is optional. While the
> > Cortex-M0 does not implement it, the Cortex-M0+ may - and the RP2040
> > Cortex-M0+ configuration in particular provides this extension.
> >
> > Add the cortex-m0plus CPU type, with explicit initialization of all
> > architectural state. Enable ARM_FEATURE_M_UNPRIV (introduced by commit
> > 285e929908) and set the MIDR used by the RP2040. All ID registers are
> > initialized explicitly, and their values inherited from Cortex-M0 have
> > been verified to be appropriate for Cortex-M0+.
> >
> > Note: The MPU is optional on Cortex-M0+, so we do not configure the
> > default 8 regions in the CPU type. The RP2040 machine correctly sets
> > mpu-ns-regions =3D 8.
> >
> > Signed-off-by: Gilles Grimaud <gilles.grimaud@univ-lille.fr>
> > ---
> >  target/arm/tcg/cpu-v7m.c | 33 +++++++++++++++++++++++++++++++++
> >  1 file changed, 33 insertions(+)
> >
> > diff --git a/target/arm/tcg/cpu-v7m.c b/target/arm/tcg/cpu-v7m.c
> > index 48b31d5eac..975c712b61 100644
> > --- a/target/arm/tcg/cpu-v7m.c
> > +++ b/target/arm/tcg/cpu-v7m.c
> > @@ -76,6 +76,37 @@ static void cortex_m0_initfn(Object *obj)
> >      SET_IDREG(isar, ID_ISAR6, 0x00000000);
> >  }
> >
> > +static void cortex_m0plus_initfn(Object *obj)
> > +{
> > +    ARMCPU *cpu =3D ARM_CPU(obj);
> > +    ARMISARegisters *isar =3D &cpu->isar;
> > +
> > +    /* Architectural state: M-profile, v6-M, with unprivileged extensi=
on */
> > +    set_feature(&cpu->env, ARM_FEATURE_V6);
> > +    set_feature(&cpu->env, ARM_FEATURE_M);
> > +    set_feature(&cpu->env, ARM_FEATURE_M_UNPRIV);
> > +
> > +    /* MIDR for Cortex-M0+, RP2040 variant */
> > +    cpu->midr =3D 0x410cc601;
>
> Hmm I'm seeing:
>
> FAILED: libsystem_arm.a.p/target_arm_tcg_cpu-v7m.c.o
> cc -m64 -Ilibsystem_arm.a.p -I. -I../.. -I../../common-user/host/x86_64 -=
I../../linux-user/include/host/x86_64 -I../../linux-user/include -Itarget/a=
rm -I../../target/arm -Isubprojects/libvduse -I../../subprojects/libvduse -=
Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone -I/usr/include/p11-k=
it-1 -I/usr/include/libpng16 -I/usr/include/pixman-1 -I/usr/include/spice-1=
 -I/usr/include/glib-2.0 -I/usr/lib/x86_64-linux-gnu/glib-2.0/include -I/us=
r/include/sysprof-6 -I/usr/include/libmount -I/usr/include/blkid -I/usr/inc=
lude/gio-unix-2.0 -I/usr/include/spice-server -I/usr/include/slirp -I/usr/i=
nclude/SDL2 -I/usr/include/gtk-3.0 -I/usr/include/pango-1.0 -I/usr/include/=
harfbuzz -I/usr/include/freetype2 -I/usr/include/fribidi -I/usr/include/cai=
ro -I/usr/include/gdk-pixbuf-2.0 -I/usr/include/x86_64-linux-gnu -I/usr/inc=
lude/webp -I/usr/include/cloudproviders -I/usr/include/atk-1.0 -I/usr/inclu=
de/at-spi2-atk/2.0 -I/usr/include/at-spi-2.0 -I/usr/include/dbus-1.0 -I/usr=
/lib/x86_64-linux-gnu/dbus-1.0/include -I/usr/include/vte-2.91 -I/usr/inclu=
de/virgl -I/usr/include/cacard -I/usr/include/nss -I/usr/include/nspr -I/us=
r/include/PCSC -I/usr/include/libusb-1.0 -I/usr/include/fuse3 -I/usr/includ=
e/pipewire-0.3 -I/usr/include/spa-0.2 -fdiagnostics-color=3Dauto -Wall -Win=
valid-pch -Werror -std=3Dgnu11 -O2 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_O=
FFSET_BITS=3D64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrap=
v -ftrivial-auto-var-init=3Dzero -fzero-call-used-regs=3Dused-gpr -fstack-p=
rotector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat=
-overflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplici=
t-fallthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototyp=
es -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredund=
ant-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla =
-Wwrite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-va=
lue -isystem /home/alex/lsrc/qemu.git/linux-headers -isystem linux-headers =
-iquote . -iquote /home/alex/lsrc/qemu.git -iquote /home/alex/lsrc/qemu.git=
/include -iquote /home/alex/lsrc/qemu.git/host/include/x86_64 -iquote /home=
/alex/lsrc/qemu.git/host/include/generic -iquote /home/alex/lsrc/qemu.git/t=
cg/x86_64 -pthread -gsplit-dwarf -fno-omit-frame-pointer -fPIE -isystem /us=
r/include/mit-krb5 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=3D600 -DNCURSES_WIDECH=
AR=3D1 -D_REENTRANT -DSTRUCT_IOVEC_DEFINED -DCPU_DEFS_H -DTARGET_ARCH_PREFI=
X=3Dtarget_arm -DCOMPILING_SYSTEM_VS_USER -DCONFIG_SOFTMMU -MD -MQ libsyste=
m_arm.a.p/target_arm_tcg_cpu-v7m.c.o -MF libsystem_arm.a.p/target_arm_tcg_c=
pu-v7m.c.o.d -o libsystem_arm.a.p/target_arm_tcg_cpu-v7m.c.o -c ../../targe=
t/arm/tcg/cpu-v7m.c
> ../../target/arm/tcg/cpu-v7m.c: In function =E2=80=98cortex_m0plus_initfn=
=E2=80=99:
> ../../target/arm/tcg/cpu-v7m.c:90:8: error: =E2=80=98ARMCPU=E2=80=99 {aka=
 =E2=80=98struct ArchCPU=E2=80=99} has no member named =E2=80=98midr=E2=80=
=99
>    90 |     cpu->midr =3D 0x410cc601;
>       |        ^~
>
> when this arrives. Is there an ordering issue?

commit e96b5ebbdf changed midr handling -- it needs to use the
SET_IDREG(isar, MIDR, ...) macro now.

-- PMM

