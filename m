Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569ED606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z6MoWged
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUbo-0007rE-Hf; Tue, 15 Dec 2026 10:38:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xdUbn-0007qn-4G
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:38:31 -0500
Received: from mail-ua1-x930.google.com ([2607:f8b0:4864:20::930])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xdUbl-0002CY-34
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:38:30 -0500
Received: by mail-ua1-x930.google.com with SMTP id
 a1e0cc1a2514c-9906034086cso228502241.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:38:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349107; cv=none;
 d=google.com; s=arc-20260327;
 b=VqTVjAlzIaJAqCaQJRx8aByb7R65HChPcQWKrk+q44b44EyOHJngPpqz/hPuXhmSZO
 2r/cVbP+2C583kG1/a0SyU8sJWncX2L0xnKlJSRpr+beiDDf5dQaXPsY++M3AxKvBn82
 Hk9ucsweqUc9qe0nMh55YIKedkF4BBbWnfgdoOk0fPQSmFzTv7RanKZc58eW/pc8+Vkk
 xjL13r5udC6j9nLfcj3Yf7vJ9sdbX5YTWrnla+AJBTvm1UVnYBdxajUAn3YMyZv0hpkr
 3Gj3TNMug5oduRFHabEmueX+hBj6hL0f7yzkYisbc5r/wWcTwyAbwUaCDIFNw8jQZ5hl
 dc5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CxDm4X9qzVoRGk4412l+IXC9QimGQ5AWU9pRCXktrCw=;
 fh=bME4YpRP++VzXTwogPm6U/i3JTzWrjg2FAGW6e18w9E=;
 b=ZK8XTmLaVui+QKACATBg3JZBC7TypyP936bLkMHLD8iJ7PPqeLyYXsGw6p5YbI/E8b
 alI6uodhwnNkaotifkzbfc9a2tXyrC0FPTiPH058p55nICBV2+mB4ivRhcxK/w0hhQA4
 s6JWJP/ouM5D5jx+1wBJxbqV5hyA/FJnTd0NGvTWmiIl9A9eRTqNt00g2cok5qx3BxtA
 xDuv4gUNKEMjDigc1AzE17u6YXcs2G495fE2w2qEqz6ACRzs8zdqFkI7ALAAAl5uSwEe
 QbMKxSm/V8SzS7oUkYUrZ5L2g0vtMnJvHLs5m10nFuaKAnhOtAe0xh2hCiFHo9xJW4ej
 gGsQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797349107; x=1797953907;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CxDm4X9qzVoRGk4412l+IXC9QimGQ5AWU9pRCXktrCw=;
 b=Z6MoWgedx4+/FDu43BwH4bHGP7MgXMthrsnRyqZoiF/iOPGQBGKaPaYSmN4phRtt3h
 7N0dBzmA8BFF0nmOj3v1nlJDpO0Cvw69IPX/SN873EfoBLxiP50EpX1ZeV4iQtJ+cimz
 1zigg4ipm+Q3fZymgXypqs5g/F4ysk9kRUCnDzI2rpjlhxTsGraPyWMpgKrg2HRaQ6UK
 IAQbfJuugtcaC9keQfzUsRSGy7w/+u6lCC0uCCzGawrXBgYBthNa+NBJk4SrwAAKyfpa
 VSFvOpInsrXSZTnF7CBrX5ubeBQknHvNFHG7eLXusn+iKoR7KyQAIf30dq27zAibqtiP
 Ul8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349107; x=1797953907;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CxDm4X9qzVoRGk4412l+IXC9QimGQ5AWU9pRCXktrCw=;
 b=JKnlfKTvQ25ON+MVO57sI4aVRpD9VVh/P3Znp9E/jHnjbU/kYnK6f4hW7XNzV9VQNE
 GeJPM+7wz5CJibWY7Tc35tJd7IQxLrH+2iLVLe/Ff0CVHn6wm4lOyDxFe+lGu3f/Jr9o
 /rBEfttvFMkvIpb1fy9mCvyMf3WLZr0NR1YxklZzyCD7D0ZRBcNwZbNqQ2uBFihyRGuN
 NFtBfWwscX59CQnaTen7pj+cysy0Jx/Xd+fHQZkzxTXNgq5Wy0b8TcKRzE08j2mxYa7q
 8eWsMmxsc16CUeo4lT71BYZh7vglHfPitbT8O0RrIdzvVpLEK5WVfCppJ7W0NCOuAMSL
 hFng==
X-Gm-Message-State: AB4q+uEV1Vr4QAO9VYdHteVBFtk/ol9jMkvhAnrdleN9wVx/VTKQ/zku
 Rm6OjZ9qvyJyTb2+co91PANFNS9jYza3q7MfR0OfQ0qS99tLMqg2w7ESp+BHvulwiVvAceews7C
 s+eqK5yBx/RTUqxh/gqgGJPTdBNeesZVKjPr69cw9tzU=
X-Gm-Gg: AZFdTZdDS+CLglIgFuZI9Xf2uReY1jPgK3mv504LerAlx4GJWH7FCBjPCmF8gPyPoa8
 rMJWMZI4nm1ntSJhMOcW7MmqsUG8x4yK/ehhuIjP+A0cGnqgiViHZdZ2O+asaEGTgWxsMUJYoQB
 zIt0pp4Mub4Jhraw9hjCq9X3SEVph825SJByFqmnwpdZRR4TpgMn7DkQnNwONIhBN6Zx05Tl6QQ
 CswSZifa25qII0lxYXpC06Q5K4T5BPJ33WrBWiGxBDccg53irBX2xJvUqtpfwFrqIwaIkCim4i0
 1ZQejrK66bfebrh1rUhq/3qlgHC6y2sN71hbciLYSYfpTfy/u5ZyLRz7SwtweduhDUQVWd9AZzf
 BRvJu1mtTrurEMekO6eNWP9QijizvEsVL17BwZpJrDzYJj5Ptld6BrFCiYd0jCDL/dmha
X-Received: by 2002:a05:6102:f88:b0:7cc:b246:31e2 with SMTP id
 ada2fe7eead31-7db8e1c34e6mr3776308137.22.1797349107442; Tue, 15 Dec 2026
 07:38:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203095327.31399-1-alex@amutable.com> <87a4m6blxz.fsf@suse.de>
In-Reply-To: <87a4m6blxz.fsf@suse.de>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Tue, 15 Dec 2026 16:38:16 +0100
X-Gm-Features: Aa3M54qNQ0HGW69QLfMno7quqeeMwPgxKEtKvZgkTXs0zTOyq32tdVuTdsyPI7I
Message-ID: <CAL65ydTVG8VL6L8MqVwOBqbCjvv3p50LnRvKDGyacV2_Roeang@mail.gmail.com>
Subject: Re: [PATCH v2] tests/functional/x86_64: fix race in NVMe live
 migration test
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?Q?St=C3=A9phane_Graber?= <stgraber@stgraber.org>, 
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, 
 Peter Xu <peterx@redhat.com>, Keith Busch <kbusch@kernel.org>,
 Klaus Jensen <its@irrelevant.dk>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::930;
 envelope-from=alex@amutable.com; helo=mail-ua1-x930.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:30=E2=80=AFPM Fabiano Rosas <farosas@suse.de> wro=
te:
>
> Alexander Mikhalitsyn <alex@amutable.com> writes:
>
> > This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> > is a PID of a "workload" process (producing heavy read I/O).
> >
> > Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> > /tmp was using the same storage as root-filesystem (which lives on
> > NVMe device).
> >
> > The problem here is that for this device we use "snapshot=3Don" mode,
> > so after live migration all data that was written on the underlying
> > disk is lost. It is not critical for the test itself (because it's
> > read-only test by design), but very critical for the test logic
> > that uses /tmp to find out the PID of the workload process to kill it
> > after live migration. Absence of this file causes test to fail
> > spontaneously.
> >
> > Another part of the fix to make test more stable is to set migration
> > parameters downtime-limit and max-bandwith explicitly. As Alex
> > and Peter has reported only with this change test becomes stable enough=
.
> > [ I personally wasn't able to reproduce the problem on my 2 different
> > amd64 machines. ]
> >
> > Link: https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@=
linaro.org/
> > Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> > Tested-by: Peter Xu <peterx@redhat.com>
> > Tested-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> > Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> > ---
> >  tests/functional/x86_64/test_nvme_migration.py | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/tests/functional/x86_64/test_nvme_migration.py b/tests/fun=
ctional/x86_64/test_nvme_migration.py
> > index 890f0aab6d..a82551309a 100755
> > --- a/tests/functional/x86_64/test_nvme_migration.py
> > +++ b/tests/functional/x86_64/test_nvme_migration.py
> > @@ -75,6 +75,11 @@ def configure_machine(self, vm):
> >      def launch_source_vm(self, vm):
> >          vm.launch()
> >
> > +        vm.cmd('migrate-set-parameters', **{
> > +            'downtime-limit': 2000000,
> > +            'max-bandwidth': 10 * 1024**3,
> > +        })
> > +
> >          self.wait_for_console_pattern('Entering emergency mode.', vm)
> >          prompt =3D '# '
> >          self.wait_for_console_pattern(prompt, vm)
> > @@ -94,6 +99,8 @@ def launch_source_vm(self, vm):
> >                                            prompt, vm=3Dvm)
> >          exec_command_and_wait_for_pattern(self, 'mount -t sysfs sysfs =
/sys',
> >                                            prompt, vm=3Dvm)
> > +        exec_command_and_wait_for_pattern(self, 'mount -t tmpfs tmpfs =
/tmp',
> > +                                          prompt, vm=3Dvm)
> >
> >          # Run workload before migration to check if it continues
> >          # to run properly after migration.
>
> Queued, thanks.

Thank you guys!

P.S. Have a great Christmas break ;-)

Kind regards,
Alex

