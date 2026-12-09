Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675C4606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=RdA4B5mS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEJS-0000Wq-2p; Wed, 09 Dec 2026 04:50:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbEJP-0000W6-O5; Wed, 09 Dec 2026 04:50:11 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbEJM-0007Jt-OY; Wed, 09 Dec 2026 04:50:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796809790; bh=R9eU35gLdvPrkMPKWvAwTaOXFmFgHDSWyRP2BgtgAek=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=RdA4B5mS6Zxg3XQp2JAJxwYClv5JHCvyJbc/k47NB2nXtbacuOvFJfAO4yoKl22Az
 SjqKBZF/vk56zE4ruToowAnD1CVWSHOnOTU42Bj8odqqKPjqP4C0wRQw9aY4Z3FyRj
 blrsKm/6EdYGgDp/IigSecvbP+BN6txJTF72hoZk=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 8083620DB0;
 Wed, 09 Dec 2026 10:49:50 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 575BC21E6A04; Wed, 09 Dec 2026 10:50:04 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
 eric.auger@redhat.com,  eric.auger.pro@gmail.com,
 richard.henderson@linaro.org,  pbonzini@redhat.com,
 philmd@oss.qualcomm.com,  armbru@redhat.com,  eblake@redhat.com,
 zhao1.liu@intel.com,  cohuck@redhat.com,  skolothumtho@nvidia.com,
 mbawa@redhat.com,  shaju.abraham@nutanix.com,  jsnow@redhat.com,
 crosa@redhat.com,  kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 15/21] target/arm: fail named CPU models on
 unknown non-zero feature ID regs
In-Reply-To: <20261208153936.1773531-16-khushit.shah@nutanix.com> (Khushit
 Shah's message of "Tue, 8 Dec 2026 15:39:30 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-16-khushit.shah@nutanix.com>
Date: Wed, 09 Dec 2026 10:50:04 +0100
Message-ID: <878q1yokab.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Khushit Shah <khushit.shah@nutanix.com> writes:

> Named CPU models zero the ID registers QEMU knows about and then apply
> SYSREG_ properties. However, the host and KVM might expose ID registers
> that QEMU does not know about yet. In this scenario, named CPU models
> might leak host features to the guest.
>
> Part of the problem can be addressed because the Arm Architecture
> Reference Manual specifies that unused encodings in the space (op1=3D=3D0,
> CRn=3D=3D0, CRm=3D=3D{2-7}) may be treated as RES0. This range includes a=
ll
> ID_AA64* registers.
>
> Error out if KVM returns a non-zero value for a register in the above
> space which QEMU does not know about yet.
>
> get_sysreg_idx() now returns -1 for encodings that are not known ID
> registers, and kvm_arm_read_sys_reg64() exposes a KVM GET_ONE_REG
> read for this probe.
>
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------------------
> If we keep these `UNKNOWN` ID registers in sysreg desc, we can zero them
> out in these scenario as KVM's ABI must allow it.
> ---
>  target/arm/cpu-models.c  | 71 ++++++++++++++++++++++++++++++++++++++++
>  target/arm/cpu-sysregs.h |  2 +-
>  target/arm/cpu64.c       |  3 +-
>  target/arm/kvm-stub.c    |  7 ++++
>  target/arm/kvm.c         | 10 ++++++
>  target/arm/kvm_arm.h     | 12 +++++++
>  6 files changed, 103 insertions(+), 2 deletions(-)
>
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 7657d3b2c6..59b29cb8e1 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -389,6 +389,73 @@ static void reset_idregs_props(ARMCPU *cpu)
>      }
>  }
>=20=20
> +/*
> + * From ARM ARM:
> + *
> + *     For unused encodings in the part of the space that has op1=3D=3D0=
 and
> + *     CRm=3D=3D{2-7}, direct reads that are not trapped behave as Reser=
ved,
> + *     RES0 to ensure correct behavior if the encodings are used for ID
> + *     registers in the future.
> + *
> + * It includes every ID_AA64* register.
> + *
> + * For named CPU models, we can check if any of the unknown ID registers
> + * that fall into this space is non-zero on the host. If so, fail the na=
med
> + * model initialization as we cannot hide it yet.
> + *
> + * We cannot do the same for the remaining Feature ID space (op1=3D=3D0 =
and
> + * CRm=3D=3D0, or op1=3D=3D{1,3}). Unused encodings there are UNDEFINED.=
 The
> + * implemented registers in that space (MIDR_EL1, CTR_EL0, DCZID_EL0,
> + * CCSIDR_EL1, ...) are identification or cache geometry.
> + */
> +static void arm_named_cpu_zero_unknown_feature_ids(ARMCPU *cpu, Error **=
errp)
> +{
> +    struct kvm_vcpu_init init =3D { .target =3D -1 };

[431/505] Compiling C object libqemu-aarch64-softmmu.a.p/target_arm_cpu-mod=
els.c.o
FAILED: [code=3D1] libqemu-aarch64-softmmu.a.p/target_arm_cpu-models.c.o=20
cc -m64 -Ilibqemu-aarch64-softmmu.a.p -I. -I.. -Itarget/arm -I../target/arm=
 -Isubprojects/libvduse -I../subprojects/libvduse -Iqapi -Itrace -Iui -Iui/=
shader -I/usr/include/capstone -I/usr/include/p11-kit-1 -I/usr/include/libp=
ng16 -I/usr/include/pixman-1 -I/usr/include/spice-1 -I/usr/include/glib-2.0=
 -I/usr/lib64/glib-2.0/include -I/usr/include/libmount -I/usr/include/blkid=
 -I/usr/include/sysprof-6 -I/usr/include/gio-unix-2.0 -I/usr/include/spice-=
server -I/usr/include/opus -I/usr/include/cacard -I/usr/include/nss3 -I/usr=
/include/nspr4 -I/usr/include/PCSC -I/usr/include/gstreamer-1.0 -I/usr/incl=
ude/libdrm -I/usr/include/orc-0.4 -I/usr/include/slirp -I/usr/local/include=
 -I/usr/include/SDL2 -I/usr/include/gtk-3.0 -I/usr/include/pango-1.0 -I/usr=
/include/cloudproviders -I/usr/include/cairo -I/usr/include/gdk-pixbuf-2.0 =
-I/usr/include/glycin-2 -I/usr/include/at-spi2-atk/2.0 -I/usr/include/at-sp=
i-2.0 -I/usr/include/atk-1.0 -I/usr/lib64/pkgconfig/../../include/dbus-1.0 =
-I/usr/lib64/pkgconfig/../../lib64/dbus-1.0/include -I/usr/include/fribidi =
-I/usr/include/libxml2 -I/usr/include/harfbuzz -I/usr/include/freetype2 -I/=
usr/include/vte-2.91 -I/usr/include/rav1e -I/usr/include/svt-av1 -I/usr/inc=
lude/libvmaf -I/usr/include/webp -I/usr/include/virgl -I/usr/include/libusb=
-1.0 -I/usr/include/fuse3 -I/usr/include/pipewire-0.3 -I/usr/include/spa-0.=
2 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O2 -=
g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOURCE =
-fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero -fz=
ero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-protec=
tor-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-over=
flow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-fal=
lthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -W=
nested-externs -Wold-style-declaration -Wold-style-definition -Wredundant-d=
ecls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwri=
te-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -=
isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote . -i=
quote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/arm=
bru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/generic=
 -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DHWY_SH=
ARED_DEFINE -DAVIF_DLL -DEB_DLL -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=3D600 -DN=
CURSES_WIDECHAR=3D1 -D_GNU_SOURCE=3D1 -D_REENTRANT -DSTRUCT_IOVEC_DEFINED -=
DWITH_GZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_P=
ER_TARGET '-DCONFIG_TARGET=3D"aarch64-softmmu-config-target.h"' -DTARGET_AR=
CH_PREFIX=3Dtarget_arm '-DCONFIG_DEVICES=3D"aarch64-softmmu-config-devices.=
h"' -MD -MQ libqemu-aarch64-softmmu.a.p/target_arm_cpu-models.c.o -MF libqe=
mu-aarch64-softmmu.a.p/target_arm_cpu-models.c.o.d -o libqemu-aarch64-softm=
mu.a.p/target_arm_cpu-models.c.o -c ../target/arm/cpu-models.c
../target/arm/cpu-models.c: In function =E2=80=98arm_named_cpu_zero_unknown=
_feature_ids=E2=80=99:
../target/arm/cpu-models.c:413:12: error: variable =E2=80=98init=E2=80=99 h=
as initializer but incomplete type
  413 |     struct kvm_vcpu_init init =3D { .target =3D -1 };
      |            ^~~~~~~~~~~~~
../target/arm/cpu-models.c:413:36: error: =E2=80=98struct kvm_vcpu_init=E2=
=80=99 has no member named =E2=80=98target=E2=80=99
  413 |     struct kvm_vcpu_init init =3D { .target =3D -1 };
      |                                    ^~~~~~
../target/arm/cpu-models.c:413:45: error: excess elements in struct initial=
izer [-Werror]
  413 |     struct kvm_vcpu_init init =3D { .target =3D -1 };
      |                                             ^
../target/arm/cpu-models.c:413:45: note: (near initialization for =E2=80=98=
init=E2=80=99)
../target/arm/cpu-models.c:413:26: error: storage size of =E2=80=98init=E2=
=80=99 isn=E2=80=99t known
  413 |     struct kvm_vcpu_init init =3D { .target =3D -1 };
      |                          ^~~~
../target/arm/cpu-models.c:413:26: error: unused variable =E2=80=98init=E2=
=80=99 [-Werror=3Dunused-variable]


Missing linux/kvm.h?

[...]

