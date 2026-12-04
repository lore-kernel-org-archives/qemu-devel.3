Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D6C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N23rXOh6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVaU-0005OT-4t; Fri, 04 Dec 2026 10:52:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVaD-0005Np-Je
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:52:25 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVaB-0000g6-RM
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:52:25 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso1193712d50.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399542; cv=none;
 d=google.com; s=arc-20260327;
 b=pG8WiLs5Cj4m6KGEgf1XN7boEcbYl7inV2m++4dPBA0v/oP2PlA7w6fsASBrVjZrQ8
 nkdlocCo0O05QISZvhO5ov7qCBRQ3twNVkDrfju1w5xl72jviyi/ZE7GHK2qLge1Mzda
 evBIQPgDM3qHDQlXsD/jpGE+edeDTfGVdA40zqVvoA3ZPsclVExqjhikBiUpsm/GcV5R
 O50quO2J4Hj0pxXiP/SykuxUAaIlPZ7ZLPfWyP1AHFRqpyFDiQVZ9VaqZB2BXSTH6kbY
 hgt/Iii+W3iIEUWquE4jKztXK/gR64jcsJ/BBuX8IDScF3OqMWuaHEiWKi+uDTkga5/Q
 tc9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 fh=+hrPjvPyLDpsRHaEa+5zsFEuYBbcRUymEP2yCEfM6Rc=;
 b=jJVCDp6l91eTfjTM85iTIOVRMze3meN+FZVTr861DA5eQ5WFjzpNZQl3GlLNOhPM7K
 4o7hAuwtxeSo8FkXvqPjIiz2pugfYqxovB05DHiSEJvrjsgIalC4YMHTGGKwfCl2+UnI
 4GbhtEvlh8Ac4P/c8deSP3QeiGfK3Us1/XXzxZafR4g0r3v18kOIHr9Uc/1yDQA2OZvu
 o9/pRV+sQyV0joZgc+mIgOd7S9BCFqFv4sK4nLWHFxv0r1ebrdemSINhMfmLAQZcfpOk
 WfJAiReMTbWEhLmf/AybxLXlT5lKTWS/YQJHDZD/FKaRftn2ek2tVJabVr54ouzq6Pt6
 nHWA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796399542; x=1797004342; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 b=N23rXOh6ST8NiRXKsX1oIZpirEaEN5c4OPN0Q6H+85DpsofAxAJNkV6MKsPnEC4MrF
 2cL+bk4Cyk/WaMqCJGrC/JuLPZvWvaAFUfFJ24I7UcHIFX7Uc0UEZREY0ATGpSJYEuLJ
 p40T4H91wBeovMCSYSi+WSw432yu1fk9/ZbS9DJwLW6kAmgu5XJFb4GhHuh9pGuw7nOi
 7mr8ZPOQLQh2DllgXiQ+F4NCYspdkBzbhOWV+QUzWamxrv59hxzBWTh0BSrBAGfXWjLW
 aaRjYl2BHUUgK8gKF9QsRcQU3RMC3f/rX41hLRjjxWXJgq+TgNBjB/74cdHCMEhbgBVZ
 isFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399542; x=1797004342;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 b=L3E7tCq1j0gRssoHi+f2YT9nD6b0gPg/G+A+8znfdDDxgfQn9ZY/RvD0BaVutNp/Or
 ITh6y/6b6oyA+n8WMJifYvWVtlqoeTCg70ZFKOHVhCgYQ0ZQWiauWZ3G61tiMMrolZTm
 4cHViQgt7skXG6DANya2lpEWouGn9huYeJmQc6jRoJ3OiNYzMupyXHCgyr+6+MXjqVbq
 NkpKKak2uygBMwz9wIE2TKPAYxiGT+xDAenn06txPtC06my8kEFwZ62O3IkYsy1/izQ+
 WEQKPOr/kBbNtD2ucWazE+I/ZX5WQu+C5XIj9XPTjhCQqTDtF/5VKU9k4K3Ml64ot4MZ
 gQyg==
X-Gm-Message-State: AB4q+uHe1++5wqLwQWeyMIUB1L8x2Y/5Aoi7koxbPnAtchcOekAu/1nt
 s6ecAqII93z87uyllargIj2KqmNGzgzHF/YO1gEz/SBy2pRfZkl0XwXFRha2iMg7EYek1S+2rny
 P8HHEKdEElEYnBuZUqCv1eSs/I3YoWXZ5wcC2AVzkbw==
X-Gm-Gg: AZFdTZcCSqsSC00WUIs9dh3UuHAvoq9AdqRj2q1TdKN9a05ohlAL8Wno8z2DxH7B0yV
 /2TX7fhFsrJbC+MvewwDtMk8wN/99DEJ+GJ2VWQKLFh4A+FplN02LPvmsCfYZTmP+VhWOVizDCk
 S0O/SMZ2T4zfgBnkAhcEipHHCOMFBY1k4dvmIFY7FYow/Hmu1S03p4voSOkhgpLp7c5jjuYS4Tb
 POdGS3YXVqDkg8jzMC8kaRdjC5jA7mOQVkYDjCCbfS5hGnfR46cLSDGAYKJImZlouwHuUF71HJb
 e8/sypWUiUxYxslvvN4NcmxnbuVJshFiyu1dqKqneSbATKjmXsBxvrY+2aJuxhSdjnbFqzUWxIC
 67qfuubr4W671ElBXg/NCcFQbU9XBrIMZ+80WS5CBK/x7MaP1EQtcpqS9f6mW48SMw/vsNReiAZ
 bXQiJVDdW8FUpnRsp+APNIPg==
X-Received: by 2002:a05:690e:1905:b0:67c:3a93:638b with SMTP id
 956f58d0204a3-67f6a3bce26mr1079690d50.12.1796399542193; Fri, 04 Dec 2026
 07:52:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-5-peter.maydell@linaro.org>
 <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
In-Reply-To: <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 15:52:10 +0000
X-Gm-Features: Aa3M54p34uoNw6qfTX5W_NiWo9G_WilYBBAb2Nc2zS7qptz0pQ7_r1bGhlfFR1g
Message-ID: <CAFEAcA_JX4A3ZUhaAP9Sc6v-2KQZTLDrEC+u-i97x3duwUtY6g@mail.gmail.com>
Subject: Re: [PATCH 4/6] util/qemu_timer: Add timer_new_ns_guarded()
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:26, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > Add a timer_new_ns_guarded() function which is the same as
> > timer_new_ns() but takes a MemReentrancyGuard.
> >
> > There are a lot of different sub-flavours of timer_new() and
> > timer_init() wrappers which could have _guarded() versions added;
> > rather than adding half a dozen functions which have no callers,
> > start with just the one we want for the two devices we plan to make
> > use it.
>
> "... to make use *of* it" ? (I'm not a native speaker, though, so I might be
> wrong)

This is correct, though on reread perhaps a bit confusing.
It's "we plan to make the two devices use it" but rearranged
so that "the two devices" is the head of a noun phrase
and the rest is its subordinate defining clause.

Maybe better just to simplify to

"start with just the one we need right now".

> > Cc: qemu-stable@nongnu.org
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > ---
> >   include/qemu/timer.h | 27 +++++++++++++++++++++++++++
> >   1 file changed, 27 insertions(+)
> >
> > diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> > index 1287682de61..85504e2bc53 100644
> > --- a/include/qemu/timer.h
> > +++ b/include/qemu/timer.h
> > @@ -562,6 +562,33 @@ static inline QEMUTimer *timer_new_ns(QEMUClockType type, QEMUTimerCB *cb,
> >       return timer_new(type, SCALE_NS, cb, opaque);
> >   }
> >
> > +/**
> > + * timer_new_ns_guarded:
> > + * @type: the clock type to associate with the timer
> > + * @cb: the callback to call when the timer expires
> > + * @opaque: the opaque pointer to pass to the callback
> > + * @reentrancy_guard: A guard set when entering @cb to prevent
>
> Should be only "guard" instead of "reentrancy_guard" to match the parameter
> list below.
>
> > + *    device-rentrancy issues
>
> Missing "e" again in "rentrancy".

Wow, I apparently really love this typo :-)

> > + * Create a new timer with nanosecond scale on the default timer list
> > + * associated with the clock, and a reentrancy guard.
> > + * See timer_new_full for details.
> > + *
> > + * The timer returned must be freed using timer_free().
> > + *
> > + * The guard is optional, but if you aren't specifying it then
> > + * you can just use timer_new_ns() instead.
> > + *
> > + * Returns: a pointer to the newly created timer
> > + */
> > +static inline QEMUTimer *timer_new_ns_guarded(QEMUClockType type,
> > +                                              QEMUTimerCB *cb,
> > +                                              void *opaque,
> > +                                              MemReentrancyGuard *guard)
> > +{
> > +    return timer_new_full(NULL, type, SCALE_NS, 0, cb, opaque, guard);
> > +}
> With the doc comment fixed:
>
> Reviewed-by: Thomas Huth <thuth@redhat.com>

thanks
-- PMM

