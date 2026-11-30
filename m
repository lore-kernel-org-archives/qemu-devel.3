Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7AF606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ed79vzS4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9mh-0005Kk-NT; Mon, 30 Nov 2026 17:23:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY9mg-0005Kc-MB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:23:42 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY9me-0006cE-Rr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:23:42 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so141080225e9.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796077419; x=1796682219; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ioud4MCHM6F/8cVptJPkFxGwAl0TDbVQqNXOKC9SFuc=;
 b=Ed79vzS4jNcq2NWnOuE6ppPhjjxw4vSru4oJ7HZfquNZAVx4AqQBKYDRyQqa9FF+Lx
 QV54DPkKrB+WqLycsWFn9ip729ZzqZOPw/E1VtHkuSNzVfFv6UFdln2/u0ZtnFGFXoz0
 g1iU4B9jZ2D/4bV+xgV8/ggeXKf7vvqudzlvACScIOk/3JE5dpwxggL2KrEfSGY0Rt4I
 GuQu4FYHuIOj88WHcv8/is7bG0vwddflVK8B+df4Ll87JvGnaGPNILvVw1AObGaZ+H64
 cZ5wMXiDeIzbEHljhZRllWRHYTamVPB0vERNzkb5E6TLlnDzahXJDeoCt/7Hhojihr5l
 ljrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796077419; x=1796682219;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ioud4MCHM6F/8cVptJPkFxGwAl0TDbVQqNXOKC9SFuc=;
 b=uvuVuGy4x5PPWPx+YYYTd2N2yiMNmuwnngX/Ajm+ejYL0r2IMxui0vvAuRj2ZVTniC
 juPxKyu3mcyL2lYARyYbjASilRFe6DakcgrmiIgcutxb+xAg16fY3C0i7757KayCtm89
 rxpf/Y9gSwf1V7ZE4GMjLGmA7nm04S0gS9aFJKwGs3NMDvOzRM3x+IN7VSf7+Xctxa8u
 aApuYR3HFPlgBC25TnQha7hv7i5T20oY8JNGNyjcUpA0eT/uMz9bNuUOmfEp+2GltVBc
 9s/5V35ciZ950Djq0uXikViWSlBfOJEzf64EHz8RvK3RB/Z1u2JPKR2ZUfxTH5UvE+3I
 GEUw==
X-Forwarded-Encrypted: i=1;
 AL+hErEvDxa4tz5LqC3D/2Ufdh2J3/NArij/UtENrxzQIpGveLlxslxF7/m+jWdFAyIBg5yHiGKsgJIoqnVn@nongnu.org
X-Gm-Message-State: APuU4Z8EewMgz4gbma0YB3LJ4lm9R9n77zM2LoQlnovdWKX2QNRa5QzY
 BQupHjAelSAXdpLEjmVD9pF9lDaYihdG795lQAE0A+JQaqYafxcEvQj/8lqqBdNddgQ=
X-Gm-Gg: AZFdTZe4G92dnXuONQsZmjHWc7oHqJnQfCa6FGv3Tnx4ALSCBalQMkDPqV8QmBbdAQI
 aENnUxU9dtAXKNJHkBW7kpC7ebDtuXKp3esOKNNcq0meShEJ3rMh2eiU5q+g+4oygd3onZfDQuA
 MhC8b6F658P6NczNFReh65y4HTms8+e5jZ30GQ26mGCMzOEvSPwkTSeQVqCCMeCrA9FLTYa3D1A
 U6ycOlME1mhT8Y97RM5uAGCr6Ht6Ex3lxrMw84N8eI+g7xxwBW6aPkkyMaqXmomA9M6jf5XLT97
 mPOSCegCbDiwQ9CPtqubIHvUq/jU5QXfQc9xK164xclWFL4a5PQHcdHTFIVFhmlNRYuaYVlIHA/
 511Sre+oTEEbC2SP+KSSZliwZBUsY4X92QTQh+AJ6cDiFAYLGiCVomQNUf1jP1IPKCJTJV4nuqW
 baC/5nySoesqFM+Ydqfi8uRkczxCJmNpwXTNHHw725EyooyXg4gVRfTtltggdS2+rwQJoggBxJi
 kH0/yAfID5MiLNk+Y5iso8o7t23NIkxJnbM5dK9tO1JdPWcDxgXReszrYtNK0zvC7z4jm81joob
 L6gJLi/h+GocXD1DMeR9PZtRxt6v
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id
 5b1f17b1804b1-4bb888160c2mr746169165e9.15.1796077418640; 
 Mon, 30 Nov 2026 14:23:38 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906d6a13sm579797035e9.3.2026.11.30.14.23.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:23:37 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id A5EE15F8CE;
 Mon, 30 Nov 2026 22:23:36 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,  Brian Cain
 <brian.cain@oss.qualcomm.com>,  qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,  Daniel =?utf-8?Q?P=2EBerrang=C3=A9?=
 <berrange@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,  Thomas
 Huth <thuth@redhat.com>
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
In-Reply-To: <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
 ("Philippe =?utf-8?Q?Mathieu-Daud=C3=A9=22's?= message of "Mon, 30 Nov 2026
 18:30:45 +0100")
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
 <87tsky45s4.fsf@draig.linaro.org>
 <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 22:23:36 +0000
Message-ID: <877bhu3qmv.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com> writes:

> On 30/11/26 17:56, Alex Benn=C3=83=C2=A9e wrote:
>> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
>>=20
>>> On 11/30/2026 8:27 AM, Brian Cain wrote:
>>>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berr=
ange@redhat.com/
>>>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>>>> ---
>>>>   tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>>>   tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>>>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>>>   tests/functional/arm/test_replay.py     | 10 +++++++---
>>>>   4 files changed, 43 insertions(+), 23 deletions(-)
>
>
>>> I cached the asset at:
>>> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
>>> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>>>
>>> I'll let the tests folks see if they want to use it, or update to
>>> another location.
>> We should either update the tests to use an available package or
>> drop
>> the tests completely. It looks like Armbian is still going so it would
>> at least be worth trying their trixie images.
>
> These cases are useful for my area of maintenance please do not
> drop them, it is still cached and working for maintainers and
> developers to run tests since some time. OK to mark it skipped
> on gitlab or if no cache available. It isn't because nobody is
> willing to serve the files on public places that tests has to be
> removed. This has be discussed over the last 5 years and there is
> no official decision taken by the community on how to handle that.

Why can't they use the more recent kernels?

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

