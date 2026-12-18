Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810EA606A693
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iL/22cAl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXiA-0007h8-Ht; Fri, 18 Dec 2026 08:09:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeXi6-0007gi-Ex
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:09:22 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeXi4-000294-QM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:09:22 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1235351f8f.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797599358; x=1798204158; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=APmBEAz3Eq2ed0fDK/ApkN5gZ843h9BZQYjeEezqn4U=;
 b=iL/22cAlmbe7JYdJnSXoyNfLEeykYKs2S5zMkCNBn24uPZYPlCmu/tzSxaPi+B3iIG
 zLcEL1XZrHjzRp1RAq3pCXiOS/cZdvBH2Cz2XqKnooBh1A2Q6ohSwuuTVU1BXkYb2Tu2
 p+8TRKitifC5F6YmxLA/7FmqcmFxb54j7CBL/QkPALph+V/+YjYSqbi4eyxARQ9Qgt/J
 cMtmLSCsQbQVzZgpokSViqA/TYjTCYxGo5YnjsYxqSB9+kh3+sqqctFcqSYobqMh3Ztg
 yUzo4BLAmOgZkir8HfCh6SObcSi9ZawDtAkQLpeFWbNIGpdruh3+xlH0NCoS2FA3UbSj
 EZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599358; x=1798204158;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=APmBEAz3Eq2ed0fDK/ApkN5gZ843h9BZQYjeEezqn4U=;
 b=U0TIEGCKzN1Vj9aC2mAhsoZ93lw+kG3s8rAW4Tm2yasX0omO+c8Mgi7KBdNBJHVce1
 oSz5nNviHRj09z8/5vV0gJt4H3SfiTGug4oaAix14o+swbA/+DgTvQdhyY+Nwakanh7r
 jxjWlVYD4tXZVXRF03aCZyFdFIikxTRR/Rz31+3qWlAVpLXKNwPYbEjFpSaos+oJ/zmS
 HW7NLD9CcXrS+y29aw27RR0m0OLNxBecZXW6Q+bApW8bFN19WMX5gGlD+zsaz74Uj7I7
 gSyhCIxm+iqITShhDc8xdTMAukfnkpw0cOMIT/xWl8w3By6cV9R7w5bNkrBJI2OaCLwS
 JX+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEiiOUXTUANvltRUVXIrVb6weclBKyxP0mrfmrxNOWUVrEsotpeKsaTVXkbp3BeuPo8sd/N2WE6jLO9@nongnu.org
X-Gm-Message-State: AB4q+uFqfRSUBREn0QzYUYVAtzxB4muOqdjK9RFYhvOYkPb9XocZZtQY
 kuJ+hDykbNOdErJKFMZoQsF/loxUP+88qNWRR+b+gMcU5Y7+rfZyqMXjaAEpLu0Ou/0=
X-Gm-Gg: AZFdTZdoC1HvK+2co7wYT0BQFrPgHxtwoQ3CkonQK37R8OGhKFnmDpmltJzCt79Q5JQ
 mlaF7FDvRVMjyLHtN4DdZg0ycbnFchirHYNRLNtruu5hwirjJv/SsZiHCzcKGzuTE3jDWCdZqkj
 6jdGmVlpCywXX+G9l6kTyR0kk82jqcoq8QaL16kggzh6JfnRHmpyokuzJl9UICzPR9f5q9Pph7t
 MPM5MA7oTeA0Mnu/NPAqnQN0jhX/7k+0jWyveO4YuLwr/MKPuCmFzd+JeQ8TBHGlN4qCVegD3Bw
 XUCtpUQnGqbqjvo0GONQTba+a1er2nzDsVk7YoqB0kedplif/i2yMIeLUOlae+ZPkvxBDla6ZGe
 erwmbeEQUfulw5aHetq+g/CBSvv4lwEICmpJIZBDxSHWqKjqR+yyKjnrQ4521fN7/q30pr/Xrd1
 ylBsZuLw+UOJ9F3T9m/aO99bp2kOuCGAIAeQoVsUI+8ZFhXqjSq+E6STbq4XsSFZ/Uyxis6vCmY
 Nl7SvqDVx83To3pYTgnYe3EnFDs95HSFKoZ6+hTL906I8W6goUkaGA6pZe7TiNdDgUPT8R8StWI
 ezsoe6oRrecb6Wj6YrKBOsL9vQ+geYHoJjaBxz8jjAqr8ryqstE4H/Nr6UtNTxEFCIvzuPU=
X-Received: by 2002:a5d:5d09:0:b0:4ee:161d:4435 with SMTP id
 ffacd0b85a97d-4ee161d44afmr1130083f8f.53.1797599358431; 
 Fri, 18 Dec 2026 05:09:18 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89f134sm20849430f8f.19.2026.12.18.05.09.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:17 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 8E8DD5F87C;
 Fri, 18 Dec 2026 13:09:16 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,  qemu-devel@nongnu.org
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
In-Reply-To: <ayUnCSJvgiWHlIjo@redhat.com> ("Daniel P. =?utf-8?Q?Berrang?=
 =?utf-8?Q?=C3=A9=22's?= message of
 "Fri, 18 Dec 2026 12:28:57 +0000")
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
 <CAFEAcA_GUNU9B7GJ2fAqNnrzxP+tHpOxFzpeqikY+S7WcZRdJg@mail.gmail.com>
 <CAFEAcA8sidwNpXxMh=CEXinSeZn1RaHonDYpTRBOrxkxPOB5LQ@mail.gmail.com>
 <ayUnCSJvgiWHlIjo@redhat.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 13:09:16 +0000
Message-ID: <87tskaag77.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42e.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> On Fri, Dec 18, 2026 at 11:53:50AM +0000, Peter Maydell wrote:
>> On Fri, 18 Dec 2026 at 11:52, Peter Maydell <peter.maydell@linaro.org> w=
rote:
>> >
>> > On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat=
.com> wrote:
>> > >
>> > > A number of buses are used by default as built-ins from machine
>> > > types that are marked as secure. By extension these buses must
>> > > be considered secure, so mark them explicitly.
>> > >
>> > > Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
>> > > ---
>> > >  hw/block/fdc.c              | 1 +
>> > >  hw/i2c/core.c               | 1 +
>> > >  hw/ide/ide-bus.c            | 1 +
>> > >  hw/isa/isa-bus.c            | 1 +
>> > >  hw/nvram/fw_cfg-interface.c | 1 +
>> > >  hw/ppc/spapr_vio.c          | 1 +
>> > >  hw/s390x/css-bridge.c       | 1 +
>> > >  hw/s390x/event-facility.c   | 1 +
>> > >  hw/s390x/virtio-ccw.c       | 1 +
>> > >  hw/scsi/scsi-bus.c          | 1 +
>> > >  hw/usb/bus.c                | 1 +
>> > >  11 files changed, 11 insertions(+)
>> > >
>> > > diff --git a/hw/block/fdc.c b/hw/block/fdc.c
>> > > index 3809f1a754b..6b5c038a4eb 100644
>> > > --- a/hw/block/fdc.c
>> > > +++ b/hw/block/fdc.c
>> > > @@ -80,6 +80,7 @@ static const TypeInfo floppy_bus_info =3D {
>> > >      .name =3D TYPE_FLOPPY_BUS,
>> > >      .parent =3D TYPE_BUS,
>> > >      .instance_size =3D sizeof(FloppyBus),
>> > > +    .secure =3D true,
>> > >  };
>> >
>> >
>> > TYPE_FLOPPY_DRIVE isn't marked secure -- does the
>> > bus type really need to be marked secure ?
>>=20
>>=20
>> Oh, wait, that happens in patch 9. It's unfortunate that
>> the floppy code needs to be on the security boundary but I
>> guess that's necessary for x86 for historical reasons.
>
> Yeah, it is enabled by default in the x86 machine types.

Both of them? It's a bit hard to follow because I don't see
TYPE_FLOPPY_* referenced when grepping.

>
>
> With regards,
> Daniel

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

