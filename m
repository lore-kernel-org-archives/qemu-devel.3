Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94546606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G4G7bPbX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYm9f-0004hS-4E; Wed, 02 Dec 2026 10:21:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xYm9b-0004h5-3I
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:21:55 -0500
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xYm9Y-0006KE-OO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:21:54 -0500
Received: by mail-ua1-x934.google.com with SMTP id
 a1e0cc1a2514c-9908c849564so3832132241.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224911; cv=none;
 d=google.com; s=arc-20260327;
 b=SlwueS2SnB5q4oltoj0J3o936/6SxGUyBeNic63w21hYHMFzuc0JXEVF08/GPXBBJf
 inlfe86UuINL7SBllIHvXUiQNbZy6NnsiTSPt69yz8XNz9FPYeF68La9po1QxTLhFHwI
 shrjUVtG6b8QS6PQHE0iPGk0DzeWu2lKtEaURfH3Jua1u9FJ0pK6guFsVFT7BpuzE/BA
 jxLOPUa+mHHqEYActwN+ufc2f6Z0mfH+yh6Qzbt0T2X8QsLjl0ycvaXU7oSX45Bri+Lu
 QVctAFwhq4yn8lGKZf9NiUK/Tjaz1C8qtjU2abTAhlB8gRIbOzACWBPi72BA6JojcGvB
 Bn1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rKje7zlZpUFo4RMzrr/2hevjC7ffk+eZQjfIYLHHi48=;
 fh=VwGOKvzw7ddIEXged7HQCn3fpT6BJYrkFreG8BUy2oo=;
 b=f7FVtY6GH9O2C+pxH101yX5O6oTkWb0j36GnKvjkYQRnZPAbbXUJnK0sxARfO4oyT7
 N07JRhgYkb098f8FxdrmBG07DZT8lm6u9+4R9jdormhqtGBntxLifOxYCgf26AQAGnPg
 9FbYm79IW/5EmA4MFEmbnOFYBNVFFUQnB4V4UckeO0cj3lGZIqZdREenKtZIkNFmNsQt
 +mYBAVdjr7/StvZW+bluwV/Gheo1hpYcV2noHzZVRw3Gzw7r0qyR6e4RLIiJJsoLU1Jp
 P1BJhOnMbeylCD3oAHS20Hah9D+EtZgt4WvE99jPMNE2ghhrcdQpxikD2Jnwn8A56VtP
 LLuw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796224911; x=1796829711;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rKje7zlZpUFo4RMzrr/2hevjC7ffk+eZQjfIYLHHi48=;
 b=G4G7bPbX874q9+mzZgIm3xTCIxHyaedqoSjfJEz4hb8zg3NBb6M0XxZ1A+5O7xCVpd
 LJ2h3SWjvkwHWZawxgACp28nfGSVpKLPaKUfyl0qui97nLyHK1Ptokeh9FD3wa66UZ+7
 UQbxcE9PkF5q2zf5j5X9k/UmblzktaP5uvjXeQVt6gpaPcM/8jPOeaxEBu2gPByFz5Y5
 u+yRI4GlC6PWiD2arOPMcRO4r0jIeJAdM8aeLio1dDQIVXYMvb+H3I2DtTMzv9NlHeYp
 X0KzyaLA4pw5AXjpOjka0yGK+veGAEzrviPwa/GNv9ZEl/HgUoGMBuaO2mfu0Uja3YIa
 wnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796224911; x=1796829711;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rKje7zlZpUFo4RMzrr/2hevjC7ffk+eZQjfIYLHHi48=;
 b=ZslNaWSMHcxiMszQvFI+YHzxvPwgk1O+I3p1e9v1XXd9/sCIqbLJEF0jS5JkwEtDxn
 hjCXaos1x3DabiMrMuSAFl9V7mmsivefpT12XJzW+ahHxWGR4z8n3txvD+d3/D53DQnJ
 RlyliQe/6tMnzpgZMxqx5mCT/D7zRcgKIpXb5UVZpkmvRCyJSPXJkwChAy/JNr42kapY
 UzJKRUovTxKOTd5Pt3Nh5rUaomSlClyb3WzEkAyt+mYKheNzfwDTx2ORB0JSOc1WWMoz
 s+Rb6wnGVrDJIibrlUTLZVG42H1+lnxdjYgEIgfB3SB6USFrZAWtY01InprDV5V2NQek
 /Y1Q==
X-Gm-Message-State: APuU4Z9Z4EHv/uW1dBlg0cRv3vzafTf4kFXzlJ0qjGwhiwmPPePr+jwM
 ea19iBTM1/XSffSCB2wZMN2XP7h2LSCFDKp2LOTSqmGwKI2d9Q8k8RVahOErYfu9Hgy/yZNbu86
 JLRC3WsmIEYsbBd37k0hPs3t0nshaU+d2ZmwsI7lHS3w=
X-Gm-Gg: AZFdTZfrXZzGp0J1q+6A3SHXIBk74cToju+y6xX5QXPEw/8ARjL+d1sRflKzY1VHnA6
 ligCMtOpy83DWA3toy8g2EsmPXhi/GVwctOE1BIFfn0wMTP4ZcLSxuGX/l3SHvTVRfAo35yedSE
 LQCpEF54H5QhW6g89mdnWNQG+WOB/VXAe1bmSP4mbXrQAoj71r63Zi3D1Wesd1gP+3Go8wJxp/6
 RWOj2EPBan56SI/5IazhgoK0gYf/yFFG0TuLqIgvVGGmGzPUDFyv5Zs29jFfCiyajKltnUbO0JN
 XQHXXf2PwYlMMX+Z9pSnOFjGC+Pv4lsFQEVR4dmBWNVk4TUeSdpk2UNG1hcwI5ouSN93ER4M/uC
 2D8Z9OMHljpAQpf+Hu+Xw5B5S1u/yeUG95iY4CKE3fpbK4xf6YgLmRLoXuoA4vONKYxA/
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id
 71dfb90a1353d-5ee8aeaa907mr25370858e0c.8.1796224911141; Wed, 02 Dec 2026
 07:21:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121184301.21112-1-alex@amutable.com>
 <99e96424636a55eb9c897ab03c04d1a47666eb3c.camel@amutable.com>
 <875wxb3eps.fsf@draig.linaro.org>
In-Reply-To: <875wxb3eps.fsf@draig.linaro.org>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Wed, 2 Dec 2026 16:21:39 +0100
X-Gm-Features: Aa3M54p_oRj_VM023wApNkVjUfv78SxMlwqkvfOPyskBddcb_d5cmhS_gOv1Z9o
Message-ID: <CAL65ydQ9-sZ996sVVLMZFuq-8_6Uq9zKin+rL9nCL2pdqTFUSA@mail.gmail.com>
Subject: Re: [PATCH] tests/functional/x86_64: fix race in NVMe live migration
 test
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, peterx@redhat.com, 
 =?UTF-8?Q?St=C3=A9phane_Graber?= <stgraber@stgraber.org>, 
 Zhao Liu <zhao1.liu@intel.com>, Klaus Jensen <its@irrelevant.dk>,
 Keith Busch <kbusch@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>, 
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::934;
 envelope-from=alex@amutable.com; helo=mail-ua1-x934.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:05=E2=80=AFPM Alex Benn=C3=A9e <alex.bennee@linaro=
.org> wrote:
>
> Alexander Mikhalitsyn <alex@amutable.com> writes:
>
> > On Sat, 2026-11-21 at 19:43 +0100, Alexander Mikhalitsyn wrote:
> >> This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> >> is a PID of a "workload" process (producing heavy read I/O).
> >>
> >> Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> >> /tmp was using the same storage as root-filesystem (which lives on
> >> NVMe device).
> >>
> >> The problem here is that for this device we use "snapshot=3Don" mode,
> >> so after live migration all data that was written on the underlying
> >> disk is lost. It is not critical for the test itself (because it's
> >> read-only test by design), but very critical for the test logic
> >> that uses /tmp to find out the PID of the workload process to kill it
> >> after live migration. Absence of this file causes test to fail
> >> spontaneously.
> >>
> >> Link:
> >> https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@linar=
o.org/
> >> Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> >> Tested-by: Peter Xu <peterx@redhat.com>
> >> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> >> ---
> >>  tests/functional/x86_64/test_nvme_migration.py | 2 ++
> >>  1 file changed, 2 insertions(+)
> >>
> >> diff --git a/tests/functional/x86_64/test_nvme_migration.py
> >> b/tests/functional/x86_64/test_nvme_migration.py
> >> index 890f0aab6d..a8fb5f9e81 100755
> >> --- a/tests/functional/x86_64/test_nvme_migration.py
> >> +++ b/tests/functional/x86_64/test_nvme_migration.py
> >> @@ -94,6 +94,8 @@ def launch_source_vm(self, vm):
> >>                                            prompt, vm=3Dvm)
> >>          exec_command_and_wait_for_pattern(self, 'mount -t sysfs
> >> sysfs /sys',
> >>                                            prompt, vm=3Dvm)
> >> +        exec_command_and_wait_for_pattern(self, 'mount -t tmpfs
> >> tmpfs /tmp',
> >> +                                          prompt, vm=3Dvm)
> >>
> >>          # Run workload before migration to check if it continues
> >>          # to run properly after migration.
> >
> > Gentle ping

Dear Alex,

>
> Sorry I did look at this when you posted but I ran into errors but
> didn't have time to diagnose:

No worries, thanks for reporting this! Let me try to figure this out.

Please can you try 2nd chunk from
https://lore.kernel.org/all/CAJqdLrqxJF4tgfRYrm27rGivP-HyLUX=3DYCNUiaFqq4nD=
q0a5pQ@mail.gmail.com/

I mean this one:
--- a/tests/functional/x86_64/test_nvme_migration.py
+++ b/tests/functional/x86_64/test_nvme_migration.py
@@ -75,6 +75,11 @@ def configure_machine(self, vm):
     def launch_source_vm(self, vm):
         vm.launch()

+        vm.cmd('migrate-set-parameters', **{
+            'downtime-limit': 2000000,
+            'max-bandwidth': 10 * 1024**3,
+        })
+
         self.wait_for_console_pattern('Entering emergency mode.', vm)
         prompt =3D '# '
         self.wait_for_console_pattern(prompt, vm)

I wonder if this helps to make timings more consistent.

Kind regards,
Alex

>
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
>
>
>   Ok:                 0
>   Expected Fail:      0
>   Fail:               1
>   Unexpected Pass:    0
>   Skipped:            0
>   Timeout:            0
>
>   Full log written to /home/alex/lsrc/qemu.git/builds/all/meson-logs/test=
log.txt
>
> From the log:
>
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
>   ok 1 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with_exe=
c
>   not ok 2 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with=
_tcp_localhost
>   ok 3 test_nvme_migration.X8664NVMeMigrationTest.test_migration_with_uni=
x
>   1..3
>
> It looks like it is not completing:
>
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
>       self.assertEqual(src_vm.cmd('query-migrate')['status'], 'completed'=
)
>       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^
>   AssertionError: 'active' !=3D 'completed'
>   - active
>   + completed
>
> It does pass sometimes although the run time seems to vary wildly:
>
>   retry.py -n 10 -c -- ./run env QEMU_TEST_QEMU_BINARY=3D/home/alex/lsrc/=
qemu.git/builds/all/qemu-system-x86_64 /home/alex/lsrc/qemu.git/builds/all/=
pyvenv/bin/python3 /home/alex/lsrc/qemu.git/tests/functional/x86_64/test_nv=
me_migration.py -k test_nvme_migration.X8664NVMeMigrationTest.test_migratio=
n_with_tcp_localhost
>   ...
>   Results summary:
>   0: 6 times (60.00%), avg time 16.634 (26.36 varience/5.13 deviation)
>   1: 4 times (40.00%), avg time 61.842 (5159.11 varience/71.83 deviation)
>   Ran command 10 times, 6 passes
>
> >
> > Kind regards,
> > Alex
>
> --
> Alex Benn=C3=A9e
> Virtualisation Tech Lead @ Linaro

