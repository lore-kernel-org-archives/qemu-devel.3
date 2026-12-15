Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A13606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LEikwZxx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYVj-00084r-U8; Tue, 15 Dec 2026 14:48:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdYVf-000842-Nc
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:48:27 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdYVd-0002K8-Ku
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:48:27 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso602295a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797364104; x=1797968904; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PAorkXxWW8tvDDdEiBX/4fbJ9cJDHcjk/SBtXeFouBw=;
 b=LEikwZxxVNDejINeO+5IzzYqsbNMt414tLnWa7gw3EsWBQi27yhHAEY9FDGmXmT55X
 xUTEksXiOILmd9iVVEscM9ESfzk3WH0MfZ1h2J4Hptp/IXi7vvszCPPpFsarWN2RZIhW
 2sMwfPIFLs+ZQExoy2i/h7WpWSG+dQpm446rY+LGkvirVYNnHfb0O3FIaoDGtcvz0L5z
 Ss3uNCx/Fyys4MY9/IvhZBSOKmCqC4FTMFg2JolVyPDbeKtPvVgtYW4W0qNEeQZOe5gE
 BuQEUH4TyTzlTUDLTTrVqT0185W5RbzHgAoP06ZyuywdRDldKAAtS7zovD7/D+Uqiy/F
 n7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797364104; x=1797968904;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PAorkXxWW8tvDDdEiBX/4fbJ9cJDHcjk/SBtXeFouBw=;
 b=Givwog9Q6w2OggG9i4Mux3RNeQFUzTVXhb3yezdST194eMyNNKTIROWFsnu72s314C
 TCH1cJCKSHXy+2t6sB2HMzZxuhxskl4l9Jdpv4LJ0hJ3lO6dFjuvv0ViEifwmgIelJFM
 1a5nTGgdpnIKqmr3FCf3gLYTDD4LxUEljQPKFUxdKhL46D/99xRALWmN+Do0bEC82GBO
 c1o1IrJmnny6ij4EagrPlTDYqnWqhQF3j/1vgQ98H6HYRU/Dpw/ZccGCUMamNx/Z56Vk
 HoAHQQKSeKYE8Tbq5G3mYgzIWmyUbI4+bqiGGUaVidIghW5Yf12+8/TBTnPoREvQ7z4H
 VLTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHhGEi1I8N6F7gGiEGhn/0DDN4eg6EPUUevyBjyh1e1Ch4d3+Wf1K1cKpsuWWOIkV9QqLpEmTJaGF84@nongnu.org
X-Gm-Message-State: AB4q+uHPCpv9gPH+/8UCiX5DlL12qt9mITHJYcUylv2ykRHD/CrFhi78
 zU2cqdqovcNYDUYZwLNn+LLy9LuSToTh3I3SF7Xnh095lrsH9a7hF9Facc1kUU7IX3g=
X-Gm-Gg: AZFdTZen05VH3Gzj/mvKanAGDRNH3AOJy94Ellh0nnwBCWCrLv6zaNLuFmaWbFC0L4r
 x3dh2md3vQ5aG90vW/qkLrnrkkziJGcykehgmyhCWjPJdv+UUC837y0GIDMO+JXkHvUQanyThHZ
 wgfj0WWi0HUW6A7ibFOS9/Kj9/iTWvQxk0bJ4Xu3NCmQ6s1/Olp4KFeB+zf2hSoOMNca0JrtMil
 kGlTIa/uwclzzlcrLRO8Jte+FsQ/UYsDk8Oqs9vjpEXAMY3xL4ZUgGgjHvj4EzKUqQ6oUa9iIfe
 TJciJ0CbKHBgcf/y5WjZwFgfGx3XcXePcw6lX9XBPUFyItu+y9m5YYx6+sdbiooI6hWZuFOV0xb
 Ov3trLs5UgBb1UTNfcdjTKvJm2JCGw5ITeSOIyfCVNow12aTZwB/NF8JKkf4R1CTYf2Kqum8gZ8
 U11hqgXrYHEB3O/3AOoKYF8L70HW+Qy74QGng5NKWDuffW6xNaaHQ2TIjf9n4/bgVKoYT9CMn2F
 7BbybdSYuYLF9jWIw3E/VLQibaZf/A+Dpgp5aMJ8jOEzH2iqMhUuDsqK5FUl1wBMzdQ1WcAiLsZ
 EJJcxw8Eyr1A8SDGes+TesYnHxSSvT/p5n3W643Tq1sZq6uKlC6Tow==
X-Received: by 2002:a17:90b:2711:b0:3b4:1352:6ae with SMTP id
 98e67ed59e1d1-3b946034c11mr433146a91.30.1797364103512; 
 Tue, 15 Dec 2026 11:48:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm5391588a91.3.2026.12.15.11.48.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:48:23 -0800 (PST)
Date: Tue, 15 Dec 2026 13:48:20 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Markus Armbruster <armbru@pond.sub.org>
Cc: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 eblake@redhat.com, enju.kohei@fujitsu.com,
 lorenzo.pieralisi@linaro.org, gshan@redhat.com,
 michael.roth@amd.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 kvm@vger.kernel.org
Subject: Re: [PATCH v7 00/24] Add Realm support to QEMU-VMM
Message-ID: <ayGZhOjGhUFccHwM@p14s>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <87wlphhd7a.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <87wlphhd7a.fsf@pond.sub.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x102e.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:17:13AM +0100, Markus Armbruster wrote:
> Mathieu Poirier <mathieu.poirier@linaro.org> writes:
>=20
> > This patchset provides minimal functionality to start a Realm VM
> > from an Arm RME capable host using the following command line:
> >
> > qemu-system-aarch64 \
> >  -M confidential-guest-support=3Drme0,memory-backend=3Dram0 \
> >  -object rme-guest,id=3Drme0 \
> >  -object memory-backend-memfd,id=3Dram0,size=3D1G,share=3Don \
> >  -cpu host -M virt -enable-kvm -M gic-version=3D3,its=3Don -nodefaults =
=2E.
> >
> > It is a refactoring of Jean-Philippe Brucker's initial work dating from=
 a while
> > back.  It is based on Steven Price's latest work [1] and the integratio=
n branch
> > that comes with it.  It is also compatible with Michael Roth's third re=
vision of
> > his work on guest-memfd convert-in-place [2], rebased to QEMU master.
> >
> > It was tested on the QEMU SBSA machine.
> >
> > For convenience a repository is hosted here [3], along with the TF-A [4=
],
> > RMM [5] and kernel [6].  Instructions to compile and run the entire sta=
ck are
> > here [7].
> >
> > Of all the issues raised by Gavin in this post [8], only the last one, =
i.e (5),
> > has yet to be addressed.  The other ones have either been fixed or comm=
ented on.
> >
> > [1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdom=
ain/T/#m5d3adf264c838d59a8a90750be171ffda90635db =20
> > [2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@=
amd.com/
> > [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_t=
ype=3Dheads=20
>=20
> I fetched this.  Doesn't compile on my machine:
>=20
> [4175/7590] Compiling C object libqemu-aarch64-linux-user.a.p/target_arm_=
cpu.c.o
> FAILED: [code=3D1] libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o=20
> cc -m64 -Ilibqemu-aarch64-linux-user.a.p -I. -I.. -Itarget/arm -I../targe=
t/arm -I../common-user/host/x86_64 -I../linux-user/include/host/x86_64 -I..=
/linux-user/include -Ilinux-user -I../linux-user -Ilinux-user/aarch64 -I../=
linux-user/aarch64 -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone =
-I/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include -I/usr/include/syspro=
f-6 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O2=
 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOURC=
E -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero -=
fzero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-prot=
ector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-ov=
erflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-f=
allthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes =
-Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant=
-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Ww=
rite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value=
 -isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote . =
-iquote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/a=
rmbru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/gener=
ic -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DWITH=
_GZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_PER_TA=
RGET '-DCONFIG_TARGET=3D"aarch64-linux-user-config-target.h"' -DTARGET_ARCH=
_PREFIX=3Dtarget_arm -MD -MQ libqemu-aarch64-linux-user.a.p/target_arm_cpu.=
c.o -MF libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o.d -o libqemu-aarc=
h64-linux-user.a.p/target_arm_cpu.c.o -c ../target/arm/cpu.c
> ../target/arm/cpu.c: In function =E2=80=98aarch64_cpu_dump_state=E2=80=99:
> ../target/arm/cpu.c:978:9: error: implicit declaration of function =E2=80=
=98MACHINE=E2=80=99 [-Wimplicit-function-declaration]
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |         ^~~~~~~
> ../target/arm/cpu.c:978:9: error: nested extern declaration of =E2=80=98M=
ACHINE=E2=80=99 [-Werror=3Dnested-externs]
> ../target/arm/cpu.c:978:36: error: invalid type argument of =E2=80=98->=
=E2=80=99 (have =E2=80=98int=E2=80=99)
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |                                    ^~
> cc1: all warnings being treated as errors

I did some research and found the header that includes MACHINE() is not
added for user-mode emulation, hence triggering the error.  I added the same
kind of #ifndef mechanic as found in the other instance where MACHINE() is
called in target/arm/cpu.c and the error isn't triggered anymore.

Thanks for bringing this to my attention,
Mathieu=20

>=20
>=20
> [...]

