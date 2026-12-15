Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E9E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=Wew9F+qj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKRf-00035Z-K8; Mon, 14 Dec 2026 23:47:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdKRV-00032d-5G; Mon, 14 Dec 2026 23:47:13 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdKRS-00028F-8c; Mon, 14 Dec 2026 23:47:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797310009; bh=VudCL9Ufz9pz6cp2P/KDFI6AldJXCESXtLQMzilpJxs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=Wew9F+qjnIGTaIjkvmpKPS8WcGGfcWcdc0egOACXLNIhsSZ4OmSOcAkubYGQIv1Mk
 gLvEzj5gpfApnrtYG9s3WSzJ29Yam83uYm6t4KDb1SCPKJ9IFHjgVkL0sFJwi4Ozpq
 bFG91p2h9ow2u0psfFHODufVWfj8qyw5ywYj+BPQ=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id D14AF211E0;
 Tue, 15 Dec 2026 05:46:48 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 94DD721E6A04; Tue, 15 Dec 2026 05:47:04 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: berrange@redhat.com,  kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com,  peter.maydell@linaro.org,
 mst@redhat.com,  cohuck@redhat.com,  pbonzini@redhat.com,
 eblake@redhat.com,  enju.kohei@fujitsu.com,
 lorenzo.pieralisi@linaro.org,  gshan@redhat.com,  michael.roth@amd.com,
 qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  kvm@vger.kernel.org
Subject: Re: [PATCH v7 00/24] Add Realm support to QEMU-VMM
In-Reply-To: <ayB1dZzjzHnjHdNu@p14s> (Mathieu Poirier's message of "Mon, 14
 Dec 2026 17:02:13 -0600")
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <87wlphhd7a.fsf@pond.sub.org> <ayB1dZzjzHnjHdNu@p14s>
Date: Tue, 15 Dec 2026 05:47:04 +0100
Message-ID: <87ld5r2lrr.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mathieu Poirier <mathieu.poirier@linaro.org> writes:

> On Thu, Dec 10, 2026 at 07:17:13AM +0100, Markus Armbruster wrote:
>> Mathieu Poirier <mathieu.poirier@linaro.org> writes:
>>=20
>> > This patchset provides minimal functionality to start a Realm VM
>> > from an Arm RME capable host using the following command line:
>> >
>> > qemu-system-aarch64 \
>> >  -M confidential-guest-support=3Drme0,memory-backend=3Dram0 \
>> >  -object rme-guest,id=3Drme0 \
>> >  -object memory-backend-memfd,id=3Dram0,size=3D1G,share=3Don \
>> >  -cpu host -M virt -enable-kvm -M gic-version=3D3,its=3Don -nodefaults=
 ..
>> >
>> > It is a refactoring of Jean-Philippe Brucker's initial work dating fro=
m a while
>> > back.  It is based on Steven Price's latest work [1] and the integrati=
on branch
>> > that comes with it.  It is also compatible with Michael Roth's third r=
evision of
>> > his work on guest-memfd convert-in-place [2], rebased to QEMU master.
>> >
>> > It was tested on the QEMU SBSA machine.
>> >
>> > For convenience a repository is hosted here [3], along with the TF-A [=
4],
>> > RMM [5] and kernel [6].  Instructions to compile and run the entire st=
ack are
>> > here [7].
>> >
>> > Of all the issues raised by Gavin in this post [8], only the last one,=
 i.e (5),
>> > has yet to be addressed.  The other ones have either been fixed or com=
mented on.
>> >
>> > [1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdo=
main/T/#m5d3adf264c838d59a8a90750be171ffda90635db=20=20
>> > [2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth=
@amd.com/
>> > [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_=
type=3Dheads=20
>>=20
>> I fetched this.  Doesn't compile on my machine:
>
> Do you mean that you fetched `upstream-v7`?  This is very odd.=20

Yes.

>> [4175/7590] Compiling C object libqemu-aarch64-linux-user.a.p/target_arm=
_cpu.c.o
>> FAILED: [code=3D1] libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o=20
>> cc -m64 -Ilibqemu-aarch64-linux-user.a.p -I. -I.. -Itarget/arm -I../targ=
et/arm -I../common-user/host/x86_64 -I../linux-user/include/host/x86_64 -I.=
./linux-user/include -Ilinux-user -I../linux-user -Ilinux-user/aarch64 -I..=
/linux-user/aarch64 -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone=
 -I/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include -I/usr/include/syspr=
of-6 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O=
2 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOUR=
CE -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero =
-fzero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-pro=
tector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-o=
verflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-=
fallthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes=
 -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundan=
t-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -W=
write-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-valu=
e -isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote .=
 -iquote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/=
armbru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/gene=
ric -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DWIT=
H_GZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_PER_T=
ARGET '-DCONFIG_TARGET=3D"aarch64-linux-user-config-target.h"' -DTARGET_ARC=
H_PREFIX=3Dtarget_arm -MD -MQ libqemu-aarch64-linux-user.a.p/target_arm_cpu=
.c.o -MF libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o.d -o libqemu-aar=
ch64-linux-user.a.p/target_arm_cpu.c.o -c ../target/arm/cpu.c
>> ../target/arm/cpu.c: In function =E2=80=98aarch64_cpu_dump_state=E2=80=
=99:
>> ../target/arm/cpu.c:978:9: error: implicit declaration of function =E2=
=80=98MACHINE=E2=80=99 [-Wimplicit-function-declaration]
>>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>>       |         ^~~~~~~
>> ../target/arm/cpu.c:978:9: error: nested extern declaration of =E2=80=98=
MACHINE=E2=80=99 [-Werror=3Dnested-externs]
>> ../target/arm/cpu.c:978:36: error: invalid type argument of =E2=80=98->=
=E2=80=99 (have =E2=80=98int=E2=80=99)
>>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>>       |                                    ^~
>> cc1: all warnings being treated as errors
>>=20
>>=20
>> [...]

