Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F14606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O0q188IS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NEMw4FqY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmLE-0006ie-1w; Wed, 02 Dec 2026 10:33:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xYmL0-0006hn-3M
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:33:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xYmKy-0000FY-1A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:33:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796225618;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=N8Hj5mk5NT/BB1Qsgvt76C+DUqv3GhG5Gl9EJlLVaGM=;
 b=O0q188ISNYPv/n/VvZxHMazXGxLJg8wVvdnj3jaQQDfsy8wNGqyAOaiDVJGyDCGUPdIScO
 8O4UbSWgm9DepN5Rao3IJitSh7uBcOh/MvgYk+kajs2uqujL612QeMEF/kJdy+DbX3RyYB
 s7zOxMPrqY6Q+v+lPZp26yeNQAYu8mo=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-135-jYHPCOsWM9yBdsf1XQW9xw-1; Wed, 2 Dec 2026 15:33:36 +0000
X-MC-Unique: jYHPCOsWM9yBdsf1XQW9xw-1
X-Mimecast-MFC-AGG-ID: jYHPCOsWM9yBdsf1XQW9xw_1796225616
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9308eafb465so2561342285a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796225616; x=1796830416; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=N8Hj5mk5NT/BB1Qsgvt76C+DUqv3GhG5Gl9EJlLVaGM=;
 b=NEMw4FqYXrsHqeCpXcc+xmhWQ5arEPFZIaj4qAqbBtVH95Ah1vcSi55nIoiNg7QEdX
 97mCwBAPQZDm8cqp/sTjzRytVxTQyCFNIq5RrINes82suO6tVo6dBS2u7DsNmhJTSz0r
 xO4mYcIiyBsLGCLv31uJxAdUeImc83rqSutF8jUKn3uJfYZMsEVOob3siYyxxpzoQDDT
 VwRV7idNhEbcGrGHA+FNBK4XqBsyBqqXc/2Gfnhvi31FKcTYdbrtrjM3ARYUAgoyFeZE
 Ucjv9BrKwOJR3kkOUJtxMGDQLlUZ0a8DmibyYmZf1KaZxM8JH/hnDmHLgMGE2GvyZkAG
 XqGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796225616; x=1796830416;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=N8Hj5mk5NT/BB1Qsgvt76C+DUqv3GhG5Gl9EJlLVaGM=;
 b=fWe8ckHSouG8WC6ZYClig7E/WboYH4X/bX8LlaTconHS1CY2LohMQSgRwAkQcpeasr
 3gLZmYoate/QaiPwxWTMdPGP4iXm+uUniXZAlGjcgOXOA3DUfQNiNJng/olrFJzZ2+6A
 1HnCOzPx+ngLZkYu/hZI8pnCrxTRNzENjWu1+/rDwEdRZjW2F0wsbAEsIOpx40xjPdjF
 cj3R6SOtI8//5MjZE7Ui14WsagMnDmHka35JpegTTTwnnHKJsg5rM1vkHIjKn/4gZFr5
 +zWcj8xyjn8PzJkWHyUcGZ3CcuaOdAVBT48dZdkdVrA7vMKluAzekyZ21tqnfrsrl8UT
 69nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEvXpWU7lB6sWZfDVPOATVfeuPCBWRg97KH4jhfurPdwBkk56Qq0QDO1vEmk0LRk0Bccrr1bH1M1fxe@nongnu.org
X-Gm-Message-State: APuU4Z/EzpAPd3DxTxjJhS7TBW/MjVlC/VCszjHcJvN2ORb/mEvyVgk1
 Ewlo6cuf0k5KprLe2/vflTsLETx1EuIfDl/c/pTCn6Uhy8BTRQPRQpcDUYUxms9jRSAGNOAo8di
 Db+6vcFvjnTV4HFCRRC9YOlcRdMwwlcCgIOAc1t+k0QDyvJjKXkhnunzs
X-Gm-Gg: AZFdTZeXUSTZN+8TRMuF3YzZC/soTpoHewU+0rHhnECdTMN1kUKgk0Y9oO4oZ82qAfR
 uH7DM/gSEPsCIZXDnalGm14ES0PUptew+WrPjJoGwN6jnAJTVYnOeuebAmNBOz2vx5W6vPkvSIR
 AUxqc/Dx6QY7oGC0If7olrAem0Zplmd4kqAlyI/HwDo/RwarGRvnOPevfxQ/i2dTz5trBwcXWob
 IDqvj1xQmGIGr0FSzbP1bkxnrf18DJtDZCAy74841xSZL2zZNrZMjQ5o45QNN5ZNnB//J6yeNK0
 K8uUENAYjCPgGEqgrRPGNgJahTEyUWeW65YlIVDtGHKoLwJK5kxw6NdN1Jd7sExzfPVZcVkKCI6
 NGI4zoHnfthas9hJPda8EehMeos4Guk8PhZsl0sIJYKsi
X-Received: by 2002:a05:620a:4384:b0:949:733e:dde5 with SMTP id
 af79cd13be357-949bab32aadmr7200145985a.66.1796225615865; 
 Wed, 02 Dec 2026 07:33:35 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:949:733e:dde5 with SMTP id
 af79cd13be357-949bab32aadmr7200135685a.66.1796225615057; 
 Wed, 02 Dec 2026 07:33:35 -0800 (PST)
Received: from localhost ([2605:8d80:6cc4:a979:c5c4:9953:5c59:2e99])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949c555faf9sm3016137485a.0.2026.12.02.07.33.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:33:34 -0800 (PST)
Date: Wed, 2 Dec 2026 10:33:32 -0500
From: Peter Xu <peterx@redhat.com>
To: Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>, qemu-devel@nongnu.org,
 =?utf-8?B?U3TDqXBoYW5l?= Graber <stgraber@stgraber.org>,
 Zhao Liu <zhao1.liu@intel.com>, Klaus Jensen <its@irrelevant.dk>,
 Keith Busch <kbusch@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org
Subject: Re: [PATCH] tests/functional/x86_64: fix race in NVMe live migration
 test
Message-ID: <axA6TFqzDHOrhQsU@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261121184301.21112-1-alex@amutable.com>
 <99e96424636a55eb9c897ab03c04d1a47666eb3c.camel@amutable.com>
 <875wxb3eps.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <875wxb3eps.fsf@draig.linaro.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:05:35PM +0000, Alex Benn=C3=A9e wrote:
> Alexander Mikhalitsyn <alex@amutable.com> writes:
>=20
> > On Sat, 2026-11-21 at 19:43 +0100, Alexander Mikhalitsyn wrote:
> >> This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> >> is a PID of a "workload" process (producing heavy read I/O).
> >>=20
> >> Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> >> /tmp was using the same storage as root-filesystem (which lives on
> >> NVMe device).
> >>=20
> >> The problem here is that for this device we use "snapshot=3Don" mode,
> >> so after live migration all data that was written on the underlying
> >> disk is lost. It is not critical for the test itself (because it's
> >> read-only test by design), but very critical for the test logic
> >> that uses /tmp to find out the PID of the workload process to kill it
> >> after live migration. Absence of this file causes test to fail
> >> spontaneously.
> >>=20
> >> Link:
> >> https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@linar=
o.org/
> >> Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> >> Tested-by: Peter Xu <peterx@redhat.com>
> >> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> >> ---
> >> =C2=A0tests/functional/x86_64/test_nvme_migration.py | 2 ++
> >> =C2=A01 file changed, 2 insertions(+)
> >>=20
> >> diff --git a/tests/functional/x86_64/test_nvme_migration.py
> >> b/tests/functional/x86_64/test_nvme_migration.py
> >> index 890f0aab6d..a8fb5f9e81 100755
> >> --- a/tests/functional/x86_64/test_nvme_migration.py
> >> +++ b/tests/functional/x86_64/test_nvme_migration.py
> >> @@ -94,6 +94,8 @@ def launch_source_vm(self, vm):
> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait=
_for_pattern(self, 'mount -t sysfs
> >> sysfs /sys',
> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> >> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait_for_=
pattern(self, 'mount -t tmpfs
> >> tmpfs /tmp',
> >> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> >> =C2=A0
> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # Run workload before=
 migration to check if it continues
> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # to run properly aft=
er migration.
> >
> > Gentle ping
>=20
> Sorry I did look at this when you posted but I ran into errors but
> didn't have time to diagnose:
>=20
>   =E2=9E=9C  ./run meson test --suite thorough func-x86_64-nvme_migration
>   ninja: Entering directory `/home/alex/lsrc/qemu.git/builds/all'
>   [2/2] Generating pyvenv/pyvenv_functests_group with a custom command
>   mkvenv: checking for pygdbmi>=3D0.11.0.0
>   mkvenv: checking for pylint>=3D3.0.0
>   mkvenv: installing pygdbmi=3D=3D0.11.0.0
>   1/1 qemu:func-thorough+func-x86_64-thorough+thorough / func-x86_64-nvme=
_migration        ERROR          48.29s   exit status 1
>   >>> QEMU_TEST_QEMU_IMG=3D/home/alex/lsrc/qemu.git/builds/all/qemu-img U=
BSAN_OPTIONS=3Dhalt_on_error=3D1:abort_on_error=3D1:print_summary=3D1:print=
_stacktrace=3D1 MSAN_OPTIONS=3Dhalt_on_error=3D1:abort_on_error=3D1:print_s=
ummary=3D1:print_stacktrace=3D1 MALLOC_PERTURB_=3D232 ASAN_OPTIONS=3Dhalt_o=
n_error=3D1:abort_on_error=3D1:print_summary=3D1 QEMU_TEST_QEMU_BINARY=3D/h=
ome/alex/lsrc/qemu.git/builds/all/qemu-system-x86_64 LD_LIBRARY_PATH=3D/hom=
e/alex/lsrc/qemu.git/builds/all/contrib/plugins:/home/alex/lsrc/qemu.git/bu=
ilds/all/tests/tcg/plugins:/home/alex/src/emacs/install/lib/x86_64-linux-gn=
u:/home/alex/src/emacs/install/lib:/home/alex/.local/lib MESON_TEST_ITERATI=
ON=3D1 QEMU_TEST_GDB=3D/usr/bin/gdb-multiarch PYTHONPATH=3D/home/alex/lsrc/=
qemu.git/python:/home/alex/lsrc/qemu.git/tests/functional:/home/alex/lsrc/q=
emu.git/python:/home/alex/lsrc/qemu.git/tests/functional RUST_BACKTRACE=3D1=
 /home/alex/lsrc/qemu.git/builds/all/pyvenv/bin/python3 /home/alex/lsrc/qem=
u.git/tests/functional/x86_64/test_nvme_migration.py
>=20
>=20
>   Ok:                 0  =20
>   Expected Fail:      0  =20
>   Fail:               1  =20
>   Unexpected Pass:    0  =20
>   Skipped:            0  =20
>   Timeout:            0  =20
>=20
>   Full log written to /home/alex/lsrc/qemu.git/builds/all/meson-logs/test=
log.txt
>=20
> From the log:
>=20
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D 1/1 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>   test:         qemu:func-thorough+func-x86_64-thorough+thorough / func-x=
86_64-nvme_migration
>   start time:   14:52:19
>   duration:     48.29s
>   result:       exit status 1
>   command:      QEMU_TEST_QEMU_IMG=3D/home/alex/lsrc/qemu.git/builds/all/=
qemu-img UBSAN_OPTIONS=3Dhalt_on_error=3D1:abort_on_error=3D1:print_summary=
=3D1:print_stacktrace=3D1 MSAN_OPTIONS=3Dhalt_on_error=3D1:abort_on_error=
=3D1:print_summary=3D1:print_stacktrace=3D1 MALLOC_PERTURB_=3D232 ASAN_OPTI=
ONS=3Dhalt_on_error=3D1:abort_on_error=3D1:print_summary=3D1 QEMU_TEST_QEMU=
_BINARY=3D/home/alex/lsrc/qemu.git/builds/all/qemu-system-x86_64 LD_LIBRARY=
_PATH=3D/home/alex/lsrc/qemu.git/builds/all/contrib/plugins:/home/alex/lsrc=
/qemu.git/builds/all/tests/tcg/plugins:/home/alex/src/emacs/install/lib/x86=
_64-linux-gnu:/home/alex/src/emacs/install/lib:/home/alex/.local/lib MESON_=
TEST_ITERATION=3D1 QEMU_TEST_GDB=3D/usr/bin/gdb-multiarch PYTHONPATH=3D/hom=
e/alex/lsrc/qemu.git/python:/home/alex/lsrc/qemu.git/tests/functional:/home=
/alex/lsrc/qemu.git/python:/home/alex/lsrc/qemu.git/tests/functional RUST_B=
ACKTRACE=3D1 /home/alex/lsrc/qemu.git/builds/all/pyvenv/bin/python3 /home/a=
lex/lsrc/qemu.git/tests/functional/x86_64/test_nvme_migration.py
>   ----------------------------------- stdout ----------------------------=
-------
>   TAP version 13
>   ok 1 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with_exec
>   not ok 2 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with=
_tcp_localhost
>   ok 3 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with_unix
>   1..3
>=20
> It looks like it is not completing:
>=20
>   Traceback (most recent call last):
>     File "/home/alex/lsrc/qemu.git/tests/functional/x86_64/test_nvme_migr=
ation.py", line 158, in test_migration_with_tcp_localhost
>       self.migration_with_tcp_localhost()
>       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
>     File "/home/alex/lsrc/qemu.git/tests/functional/migration.py", line 9=
4, in migration_with_tcp_localhost
>       self.migrate(dst_uri)
>       ~~~~~~~~~~~~^^^^^^^^^
>     File "/home/alex/lsrc/qemu.git/tests/functional/migration.py", line 7=
8, in migrate
>       self.migrate_vms(dst_uri, src_uri, dst_vm, src_vm)
>       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>     File "/home/alex/lsrc/qemu.git/tests/functional/migration.py", line 6=
2, in migrate_vms
>       self.assert_migration(src_vm, dst_vm)
>       ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
>     File "/home/alex/lsrc/qemu.git/tests/functional/migration.py", line 3=
8, in assert_migration
>       self.assertEqual(src_vm.cmd('query-migrate')['status'], 'completed')
>       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   AssertionError: 'active' !=3D 'completed'
>   - active
>   + completed
>=20
> It does pass sometimes although the run time seems to vary wildly:
>=20
>   retry.py -n 10 -c -- ./run env QEMU_TEST_QEMU_BINARY=3D/home/alex/lsrc/=
qemu.git/builds/all/qemu-system-x86_64 /home/alex/lsrc/qemu.git/builds/all/=
pyvenv/bin/python3 /home/alex/lsrc/qemu.git/tests/functional/x86_64/test_nv=
me_migration.py -k test_nvme_migration.X8664NVMeMigrationTest.test_migratio=
n_with_tcp_localhost                =20
>   ...
>   Results summary:
>   0: 6 times (60.00%), avg time 16.634 (26.36 varience/5.13 deviation)
>   1: 4 times (40.00%), avg time 61.842 (5159.11 varience/71.83 deviation)
>   Ran command 10 times, 6 passes

Maybe we need the patch that has the timeout and bandwidth adjustment
(hopefully replaced by something else later), that's also what I tested
previously, iiuc.

Thanks,

--=20
Peter Xu

