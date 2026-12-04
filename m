Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CBD606A335
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LExvy9G7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZR1r-0002Fz-GJ; Fri, 04 Dec 2026 06:00:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZR1p-0002Fm-8y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:00:37 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZR1n-0004u4-86
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:00:36 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso6666645e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796382033; x=1796986833; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DG/LWNbR6W5vaExIoOgUArymWuAXfski+syPqAIrEsY=;
 b=LExvy9G7fo5SMUt6FD9a05dZE3lhW4N4t9W24Ur+ai3j/diIt6lxHckXSuDyaCG7+a
 HENFwQrPW4wBGX+4HEuNy3yX0MGfcwp3E3lg/SyWT/aK5QrPPO6U2PKIG16x0488Z7OG
 Cb2XD/XgbFyQJ1cvI9yZ6xJhhYBW+gn5e6LFfyL1VNWRkVfe7Ak8vC4qPjwUgAY/lCG1
 K3gzzRP25oCjIHJHdSPrvfBmyMtGQ25SOgEAoqrNy+7/g7Ay7AcUMkZb3J8IjhMQm2OC
 JrQvG1Yy9vhK5ccCalKCVYIphVr9b+1USP+y9CMzSouzseIlN3P6D1JOdPNrxpXE2ZoB
 GLdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796382033; x=1796986833;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DG/LWNbR6W5vaExIoOgUArymWuAXfski+syPqAIrEsY=;
 b=yh2Ee+TBXaaNkyfaMFNoIftlEDBdZWLVcrSF0BkL9bsbg9MI4OOnVrZmeXqSi6Dy0k
 DTyE19bspKzBZ9wHwYPgC7InwcuGDrByJ9UzpSvtJM/L1Ir9iv+/u7gTYL4gGcBqxL1g
 lPMPgM2So0ixmaE/9YeIyarco6gdWsieqLb19KCaDcs0vP5jH721U+k/Zz6s84EGoOTX
 Z85Y3eHtQARvEVpdQ05slrD10tepuMfcLNXy9mJZ2Dy2074qpSYzBOBj8gSZG1eCHFBe
 1egAzUgiaLY/Dpohlf2aDRHSGI+LHZXicIIdMNUcLhBZwmzDnQk098613NHhtMWxM3d3
 biuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHjlaFqgNEb8s13RReLJiHjJDZr7WeynsVOG2z1mQtOz20UjhutVzJuo+ih4MiG0+yYFapYOVfPvF34@nongnu.org
X-Gm-Message-State: APuU4Z/OcYWRhIFo4CpU/0w36x3CGCE8FuXKut8/9syb9/p0Pv88yCq+
 U+7tlh1l8sTO1xX74UF59h7Lg8inKdywSiaAJr8k+QmSfy9gXU2T/zRuKkuxMTNqANs=
X-Gm-Gg: AZFdTZdq5xm37sMGs2hPrbMigxi16SfH60HQ+dFfbYQVSecCdFyf+HzRqGr7EuJwFWp
 6whxUsvghQScTu3L4z/VE+o1go8N+EwPfBgSN/APsL59hEO4jezjpn0gBc5HbpiSGy8zzYKzeHf
 coe7/7B4JmXpFx2lRBNiwQWzru4Sfb+OEtziBZ8I27DXvBAOI87RDsUNlfByfdZ1TwxTLfsnAnx
 e6Cqc3bpmZMJSHdIt79BrHqldak2a7rovwFcAz5k8q1XKWWVKi6YGqc8lmtl4fVL9N+KgGRffkK
 6Yp764VheJkocpLnhhr4ePaXLjCOU/uO4/ngzXP8bLkSujDTh32Wy5aIEgLEJH6M38w4X7Dcyse
 +d88ZUBWrfyllnpcXXIG8FzOP0xiIjU1euE3dRYfTdAEswGy7ew8/HQyVT4tDpvshNDwosbCUNY
 l9lOG5tBBfzxmsCGK+aEvXoBzUWp37RTw03cbSmDvfAMsSltBFEqiy8t+NBN2o60SwALRoHclcI
 +morjkia50Vndw91+rj9f79X6fmHdkqOA6O6w2XcSiGSMEXf0x1CKz2FLx9clZ4vRNIV9MzSOKp
 Y8wm1dCr7rzRCG5HTW4pF1M3NYes
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id
 5b1f17b1804b1-4bbeb8d43f9mr26917775e9.20.1796382033073; 
 Fri, 04 Dec 2026 03:00:33 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea0b5e3csm44835515e9.0.2026.12.04.03.00.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:00:32 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 3A9245F8D7;
 Fri, 04 Dec 2026 11:00:31 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: Badie Triki <trikibadie@gmail.com>,  qemu-devel@nongnu.org, Pedro
 Barbuda <pbarbuda@microsoft.com>, Mohamed Mediouni
 <mohamed@unpredictable.fr>
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
In-Reply-To: <axKAeQ9nMQEWtAmQ@redhat.com> ("Daniel P. =?utf-8?Q?Berrang?=
 =?utf-8?Q?=C3=A9=22's?= message of
 "Fri, 4 Dec 2026 08:57:29 +0000")
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
 <axKAeQ9nMQEWtAmQ@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Fri, 04 Dec 2026 11:00:30 +0000
Message-ID: <87bj71z4xd.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32d.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> On Thu, Dec 03, 2026 at 04:08:58PM -0500, Badie Triki wrote:
>> Hello QEMU maintainers,

(adding WHPX maintainers to CC)

>> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
>> isolated, offline Linux guest.
>>=20
>> Could you please clarify:
>>=20
>> - Is WHPX covered by the QEMU virtualization security support policy
>> in version 11.1.4?
>
> No, only  KVM, Xen and Nitro accelerators are declared to provide
> a security boundary. The "secure" flag will be listed in '-accel help'
> output if an accelerator is secure.
>
>> - Is guest-to-host isolation with WHPX considered a supported security b=
oundary?
>> - Are there any specific security restrictions or unsupported
>> configurations relevant to WHPX when using the q35 machine type and
>> the default separate security domain?
>
> Check  '-machine help' and '-device help' for "secure" annotations
> to see what is considerd secure.
>
> Alternatively with your desired QEMU configuration, use
> '-compat insecure-input=3Dwarn' to get a list of warnings
> on startup, though not this check only covers modern syntax
> like -device, not legacy convenience options like -drive
> or -cdrom, etc
>
> It is at the discretion of the WHPX maintainer to decide if WHPX
> is mature enough to justify being marked as secure.

Most of the activity over the last year has been from Mohamed and we
haven't seen much sign of the Microsoft maintainer:

  git log --since "last year" accel/whpx/ target/i386/whpx/ | ~/src/tools/g=
itdm.git/gitdm -n -s -l 10 -z -U
  Grabbing changesets...done
  Processed 98 csets from 11 developers
  8 employers found
  A total of 0 lines added, 0 removed (delta 0)

  Developers with the most changesets
  Mohamed Mediouni            78 (79.6%)
  Philippe Mathieu-Daud=C3=A9       4 (4.1%)
  Doug Cook (WINDOWS)          3 (3.1%)
  Marc-Andr=C3=A9 Lureau            3 (3.1%)
  Akshey Taneja                2 (2.0%)
  Markus Armbruster            2 (2.0%)
  Peter Maydell                2 (2.0%)
  Kostas Chatzikokolakis       1 (1.0%)
  Boden Randin                 1 (1.0%)
  Pierrick Bouvier             1 (1.0%)

  Developers with the most reviews (total 41)
  Philippe Mathieu-Daud=C3=A9      10 (24.4%)
  Pierrick Bouvier             8 (19.5%)
  Mohamed Mediouni             7 (17.1%)
  Richard Henderson            7 (17.1%)
  Akihiko Odaki                5 (12.2%)
  Bernhard Beschow             2 (4.9%)
  Marc-Andr=C3=A9 Lureau            1 (2.4%)
  Daniel Henrique Barboza      1 (2.4%)

  Developers with unknown affiliation
  Mohamed Mediouni            78 (79.6%)
  Akshey Taneja                2 (2.0%)
  Kostas Chatzikokolakis       1 (1.0%)
  Boden Randin                 1 (1.0%)

  Top changeset contributors by employer
  mohamed@unpredictable.fr    78 (79.6%)
  Red Hat                      6 (6.1%)
  Qualcomm Technologies, Inc.    5 (5.1%)
  Microsoft                    3 (3.1%)
  Linaro                       2 (2.0%)
  aksheynew.tanejanew@gmail.com    2 (2.0%)
  kostas@chatzi.org            1 (1.0%)
  bodenrandin1@gmail.com       1 (1.0%)

  Top lines changed by employer

  Employers with the most signoffs (total 90)
  Red Hat                     74 (82.2%)
  Linaro                       9 (10.0%)
  mohamed@unpredictable.fr     7 (7.8%)

  Employers with the most hackers (total 11)
  Red Hat                      3 (27.3%)
  Qualcomm Technologies, Inc.    2 (18.2%)
  Linaro                       1 (9.1%)
  mohamed@unpredictable.fr     1 (9.1%)
  Microsoft                    1 (9.1%)
  aksheynew.tanejanew@gmail.com    1 (9.1%)
  kostas@chatzi.org            1 (9.1%)
  bodenrandin1@gmail.com       1 (9.1%)

So I suspect we need should consider dropping its maintainer status to
Maintained or possibly Odd Fixes. I know Mohamed has struggled getting
people to review WHPX patches.=20

>
> With regards,
> Daniel

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

