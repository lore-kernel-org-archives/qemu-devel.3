Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=axKUn9AB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWXH-0000q1-Tu; Fri, 18 Dec 2026 06:54:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWXG-0000nY-JF
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:54:06 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWXE-0002uD-S3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:54:06 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-680c3a138dcso1272666d50.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:54:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797594844; cv=none;
 d=google.com; s=arc-20260327;
 b=FVYSdkQxvPGWG3VX8FNicKJvvCWxlaBCcXq3+6CFOaaWYm9U7pjfXxG+eQ7SGRacCZ
 6qqjsOjcZh2G5j5lRoHbX6qedHrNA2pTFlBSm2KkjB+jZROLr41mbym+xbZv2MNhst0C
 lbXzKCxMPU7Qk2p6axduOSXW4xsirz0/gx0KWhunEUxblEe7NfyJ0WtQ2w74JfC80uBO
 4dQh5bGLyX0DhLpmNlcCaVloKvdS2WtK45uO+odYSKbOsR5qr1QRpMn3+v35hpi+IU4Q
 lh7CbyFKUInmb/9HZAXLiuM3A2RlVuw6yclO1SUfTlXhLkyh/vX4SMyCciuqfwgpuKOC
 d4aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yyPToPhpBUPf0nkE7MYzO0FhBQJi1JBSV0H0KZdDltE=;
 fh=Qpl77bHkcE0bYSjiKXT9vs9obKUyn+uhBwvH7ERnfRM=;
 b=ICB8bJVdVP2OIu68ZEAQNEWFqPOM+Du64mT8SZyeYyl295KYJR683vlKn4PdL6Z7lS
 fzfr8QEYCuxOGBdSr3nWgKEMBv7kQcZ1p0bnNOLdTNVcZDQgOH3kTmzuS0WYp8hlLdWR
 6Rtau1VKoWEquR6dPlj5hx0MhPh8PKq7x7BgBvnzhD5CcSoQbT++AsTEijMoKyCmBAUu
 G3vJiAhS9Djkzgu6YjAiS88tpbkmMj8AylN8kUjSPTf6a3Z1wrFWQHh5gNl7I79OAI3E
 tsH3W/kbXZ7FyKBWsWWGBKL7fN2EftZj1YPD+beWmnRb+58kTEkBVVFDY+T2Boy6FZ2G
 lGqw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797594844; x=1798199644; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yyPToPhpBUPf0nkE7MYzO0FhBQJi1JBSV0H0KZdDltE=;
 b=axKUn9ABS2qEijlrAyD93LGNzQrnT27ekzmAVmPr3iLNYOjmQHTWgY3XjEjx2HV/4J
 WxGY2rwrUqS8Y8IG7aLOJMSZ78iAtQQqaUe9aa1PdVp91bwO2RhY7+RNldavWeQZqKje
 riEZHFgT7hnspNlhx0XAcpLZ5zQlrOXBMvPGEqHiupNg9CbzHyp/cywcK/HblXmgXOOQ
 /IUoQbR8N6mztmgHAL6FOefAJAPz8ahdxuR6AOUkSwIAHNe52yvBl0QifLGxA7BPg1J9
 Tmzk9sXxFORGBtjZRSuR+eVS+9vtDUYDHYGQ0IAoypAvt5WE7R8/fjpGgBYxk+cuLGyx
 htvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594844; x=1798199644;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yyPToPhpBUPf0nkE7MYzO0FhBQJi1JBSV0H0KZdDltE=;
 b=2skrOuweVzsYG8BDv05klrmxN/MHTCCcLXiRqO/eJHT8U0t3FUCTya0xUXId9t4mKB
 aikizSMwPRdJJAhxfCghoKD+qR2MlymqNkoISQ2Ti2mMOG+u1xcuKhDcYCBT1IItWz5J
 k3cDpSWN/jyrSRyUpU4W18uyfR70xV5xGJkhKQU82e83stLupWsOTmY4el0o+BBm+Bxy
 JZLWiumTHTCkd0EriojDNDvOdnq/CfmO5fONszpYETYr5HqpJu/QYOFvLrGhXzXxg/nV
 wURUUhIrTYBXG7QgqENWJaveZArt9AhmiNw5S7sQCa2hrh1iJaiEMdH77rhpuuJO2gBN
 i3Xg==
X-Gm-Message-State: AB4q+uGnnSZ3O9JeadT+PbySfzRZLb3EZ6UMmBEO5J7I7uIY33WYEL04
 w9qXEW5VvNSy5ptnqOn6+gNLhKX26eTYWOp/yjPxFIrQ16JuDvRVL142+p10TjYBnvDu4hVQUll
 f+7zdylB8pwyVPTwhISCan0WLEHWSuQOv1O00G4vOkg==
X-Gm-Gg: AZFdTZcleoXlWIDMLiRHafHhUNO5MQ0D//pJw52+JRyRzcE7BDUaUMLIicIABh/JxHv
 +DcRnc4TzhpOVb1xD+i/Or4AiS5UpYIwUI7RD+xLBzShAIDgjRzNuhhI9B728u0nH0Lhkne9qLJ
 mgwM6i4XOEwFxwfbwpZurowf3syLJHAHzkmaKXZWycyHjrAnWxnCM6ReQLReRB8q8ez3KfBnoGE
 jIGhRFcG2RAi3Brcz98dRtAYAmaz+TgbYjErXGx4dmxXd/XptZbjMgDfqHZ9Q+EmodiytXbN3WX
 4cAdNmo3U71mVg0QbxRpsU8UQ/aCVPjDll5z0/yvMpriZDm9MLCWa/6MJNyIh8FZU5aMi/x4XH6
 LjX4JJtcGjdoM3Q8EKcpOweAPWVX2jqcp4GS/HS/uSMCywfhumSw+rpqO8GSGxAyIY/SmpjVJiZ
 zzBbyumISFOwf52PmBG/HPi3rJY1I3L60XxLoK9zXGjBM=
X-Received: by 2002:a05:690e:4808:b0:67d:a3f0:7d98 with SMTP id
 956f58d0204a3-680cf9e139cmr590349d50.81.1797594843413; Fri, 18 Dec 2026
 03:54:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
 <CAFEAcA_GUNU9B7GJ2fAqNnrzxP+tHpOxFzpeqikY+S7WcZRdJg@mail.gmail.com>
In-Reply-To: <CAFEAcA_GUNU9B7GJ2fAqNnrzxP+tHpOxFzpeqikY+S7WcZRdJg@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:53:50 +0000
X-Gm-Features: Aa3M54o957HPDzPzzKZf5jMLcdE7gPa2bClu6ihlH6y8NMcJtxLXGVdN8S0YoWM
Message-ID: <CAFEAcA8sidwNpXxMh=CEXinSeZn1RaHonDYpTRBOrxkxPOB5LQ@mail.gmail.com>
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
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

On Fri, 18 Dec 2026 at 11:52, Peter Maydell <peter.maydell@linaro.org> wrot=
e:
>
> On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat.co=
m> wrote:
> >
> > A number of buses are used by default as built-ins from machine
> > types that are marked as secure. By extension these buses must
> > be considered secure, so mark them explicitly.
> >
> > Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> > ---
> >  hw/block/fdc.c              | 1 +
> >  hw/i2c/core.c               | 1 +
> >  hw/ide/ide-bus.c            | 1 +
> >  hw/isa/isa-bus.c            | 1 +
> >  hw/nvram/fw_cfg-interface.c | 1 +
> >  hw/ppc/spapr_vio.c          | 1 +
> >  hw/s390x/css-bridge.c       | 1 +
> >  hw/s390x/event-facility.c   | 1 +
> >  hw/s390x/virtio-ccw.c       | 1 +
> >  hw/scsi/scsi-bus.c          | 1 +
> >  hw/usb/bus.c                | 1 +
> >  11 files changed, 11 insertions(+)
> >
> > diff --git a/hw/block/fdc.c b/hw/block/fdc.c
> > index 3809f1a754b..6b5c038a4eb 100644
> > --- a/hw/block/fdc.c
> > +++ b/hw/block/fdc.c
> > @@ -80,6 +80,7 @@ static const TypeInfo floppy_bus_info =3D {
> >      .name =3D TYPE_FLOPPY_BUS,
> >      .parent =3D TYPE_BUS,
> >      .instance_size =3D sizeof(FloppyBus),
> > +    .secure =3D true,
> >  };
>
>
> TYPE_FLOPPY_DRIVE isn't marked secure -- does the
> bus type really need to be marked secure ?


Oh, wait, that happens in patch 9. It's unfortunate that
the floppy code needs to be on the security boundary but I
guess that's necessary for x86 for historical reasons.

For this patch
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

