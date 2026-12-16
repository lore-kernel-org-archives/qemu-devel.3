Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE9606A329
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=livius-net.20260707.gappssmtp.com header.i=@livius-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JWdAiqEO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmGe-0003nn-86; Wed, 16 Dec 2026 05:29:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdmGb-0003na-OZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:29:50 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdmGY-0005lB-0e
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:29:48 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so12896085e9.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=livius-net.20260707.gappssmtp.com; s=20260707; t=1797416984; x=1798021784;
 darn=nongnu.org; 
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eW9fu++1WXje8aXJns565PbeRaPGnZz6dJXE6YZyYLo=;
 b=JWdAiqEOfuV2lp0mk5If61ISnliLp1kdVwxvdFUGCANta+1dJgCLWFjwm9eRb4UEEN
 8UtqXJpguSoT1//BvtoQ74O9Qb2GkFWCKNs750eYYzdW3XX5VpZ4DWeWDcxxR+JNW3Dv
 u33BbGnFhfLonrMmBkXF6atjTfTijCrmc1c7VMwi4mYcuNdZacKj+TRCWw5XR0VATOrM
 iZJW8Jf72+w6/XicO93ZCgV3wXeiRZD2RlA5LRJS21Rfy0lZZMBdd3jBrbUOEmVyZTXt
 p5H3jAOVO0F1BjFWSrvuG6ksZ8jtuDwwtUagozucSn+10mp7kRltA3FLXUwNY0peDUVp
 whEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416984; x=1798021784;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eW9fu++1WXje8aXJns565PbeRaPGnZz6dJXE6YZyYLo=;
 b=e//rYPlY3e+YHsrVIzA0nCSXwj+IqDzeneN82aNpRfzd2QzAgE7wJ+XifGS6wtxhJz
 I0GliwI3Kc66kw2nbJvqcCUKCYQksYWLybpmHN7MISpvpT+RsjFjc2/Rp40J+ygUbfGP
 HjcSuB2Rs+g4vxUSaWofWxV7hvvmkB1I7IVtjGi52heRXQM/DPf/+XMa4iE9iQhm/ncb
 w0ByrNLCrsbJ5sn1iNxGbm75704yiRTqJBByLo5HVhfm2815yglSEYJ06vASWw/fPZTu
 togi4iUhxjM4NfmdEdShJyANaVT5KdeIl1u5C8BO2SSolPwuZTe86Hi4jZ2t2Pp2dPKh
 Qxrg==
X-Gm-Message-State: AB4q+uE6s2z++obWVDg011Q69/THbPkBCUl5FFP3eqspy13EhEk6vSpN
 lFvSWie69doZOxB6RzDI8sbWrIwuhRI6dgif5IzluPInwDrSQzTE92AmQufr8DwNuZs=
X-Gm-Gg: AZFdTZeDpBAVy90F4I9FfKp3Bjq32s0BYsCtc5KSMs3O8KT8IJPhmQzcl/THPjideaT
 i9r/1ywpyFgHFk1hnKVND5Cm0HuOxtFPmIXiaCNBNp1MeALgGLEs4tjffEZEn5n13DzwW65CzMy
 rlrS2DMG0FFc5971PdxBlW2K4a0b+uBzfh5EVc6HG2nSorkL4trpYOoqZCoG511L18Xg+yFLR+u
 rcjrP2HT/K7P1JhUK54bY5fsbHkPgpavJI7J1+x64xAGR+zx7i3WSimvdrd0SUVQBhALXam1BYz
 9mEjhYZpr+Z6CsIe+cBGK4vOks5FH1M0Pt0xZjCL4o1+0BF5JT+KaHd1W6Ifzv2RvdmdOY5npBt
 EY7eCSbZdzT3OJlE6uYESdPgOuiIKN4sCZwE7VsV9R8Qm+v8z39ioy997b71/TtDv10XImhf/YY
 GcF2+u+rGVwtFn16TrfvysgC8xS3AK1sCjnILhLwJCAekmSmqMDNNyLVxvHv19I2iVuCKpbtyFh
 +CxL2fYAe5j/Us8yHsRQ7M3Zn01ySY0B1bhaMcIV2eNPxPKJxUJ3y8fQBa3gQUiboRe4BidZtFq
 Uelsu62yeiRVVPnFR+CPba7F/LYW1G5dL4OntMfNlJsnyVNDkHkA/Ag=
X-Received: by 2002:a05:600c:3e10:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bd936c0e3fmr31028865e9.33.1797416983843; 
 Wed, 16 Dec 2026 02:29:43 -0800 (PST)
Received: from smtpclient.apple ([5.12.108.79])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8a50d642sm121972865e9.5.2026.12.16.02.29.43
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:29:43 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: Cortex-M0+ and mps2-an383 emulation?
From: Liviu Ionescu <ilg@livius.net>
In-Reply-To: <87ld5ph6pp.fsf@draig.linaro.org>
Date: Wed, 16 Dec 2026 12:29:32 +0200
Cc: QEMU Developers <qemu-devel@nongnu.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Gilles Grimaud <gilles.grimaud@univ-lille.fr>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5426376E-1A0E-4D44-B0BB-C6A6FF3286B4@livius.net>
References: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
 <87ld5ph6pp.fsf@draig.linaro.org>
To: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
X-Mailer: Apple Mail (2.3826.700.81.1.11)
Received-SPF: none client-ip=2a00:1450:4864:20::32c;
 envelope-from=ilg@livius.net; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16 Dec 2026, at 12:15, Alex Benn=C3=A9e <alex.bennee@linaro.org> =
wrote:
>=20
> Liviu Ionescu <ilg@livius.net> writes:
>=20
> (expand the CC)
>=20
>> Hi,
>>=20
>> For my very extensive tests, I successfully use
>> mps2-an385/an386/an500/an505, but I would also need a Cortex-M0+
>> board, like mps2-an383.
>=20
> If you are specifically interested in the Cortex-M0+ you might want to
> look at Gilles' series to upstream support for the Pi Pico which also
> has a Cortex M0+.

ok, I'll wait for this to be upstreamed.

> If the code comes with a commitment to be involved with reviewing
> follow-up patches and addressing bug reports then that can help with =
the
> decision to merge.

sure.

> It is also important to ask if the board proposed is
> a useful board to model for the wider community.

in my opinion the an383 board would be useful, as a reference board with =
M0+, but it is up to the project maintainers to decide this.

> Hope that helps,

sure, thank you.

I'll wait for the M0+ support to be integrated and, if the maintainers =
agree on adding support for the an383, I'll consider it.


regards,

Liviu


