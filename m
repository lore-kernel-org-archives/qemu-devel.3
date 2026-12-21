Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA45C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kd8EV/62
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeEg-000823-CV; Mon, 21 Dec 2026 09:19:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeEP-000812-8r
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:19:18 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeEM-0004P4-6J
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:19:16 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-681e5bf3614so1273180d50.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:19:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797862752; cv=none;
 d=google.com; s=arc-20260327;
 b=eLBXkMua7LnTzLA8SpMDwX0uEGrJ0ZJ9HHKyaExEqxu/aJ7jXs2Ge8S6tsT1lSxVet
 HzsSsNYv4x9Fo9rE9gdrHwRbgk7dML7YtLwAtZuI9QcBp8FAcXKFERaMsidgDTSvkRnF
 4vge7EeK1GW3h5V3Mwa+IYef96rNWD2Ft1+CYoFvLDS5i0wbhD/tdjYQZitiuf7oWcue
 OsSiRNC/4euAHHdZhBjmi2EAlMDLcY5RCUEVkbaIQeIGzbI2v6KjQe1t6I1d7+j43mya
 sDkDuq3GtwfzdlDZ7Jhu9h58y+BHBsPQNtlS6zmrlLNddgmV8Mhmx2qFIUJxRyoknsyT
 cTOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=lE5misEYsndnNyrvjx6aMFeJvCyh4SGCBQhrsByNhq8=;
 fh=HIkwWjaZIOrmE/2+SUM33Oqlk+CflmHiSOvGGfvjXw0=;
 b=pm4tSGFIBC/1DgRiRY9eHtp9Jhvbs7O4jompOoz9SqvQaof+drpEP1slj5YGoMJBy7
 bu5hn8VPRQ/XwoVu7+dsrL8meaVydo5VhYyi8tVQ+e9kQDWu1bwRHf05rBd9Fq5Wc/h6
 tZxDZGKx7tBXN80nYFHlWCb4WObr0NtSY4ni/dWofQNwAnu7zeF578JfDnZGYrLGyHpX
 7p4YapaDiMA49sJRKPpZOQX0m2L8f7Np1UD9bazaQMftBrWIRZDeDPO5Uz7T5COf0eCZ
 JESbeeSP1bYLlID9vF0yLfLlWst7P3ZzNTA2FMWYyz1m02POvkAs8kfPWM3ZyObpGiYH
 aMow==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797862752; x=1798467552; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lE5misEYsndnNyrvjx6aMFeJvCyh4SGCBQhrsByNhq8=;
 b=kd8EV/62dGjAjSPuJKPGiL6gZ/MS8CctWLrwPr7na1DcPdt0YuB7Nl81vW6R+R5oT0
 u/pKEnIDQqwWqD6pTlhgDqX2gf9loXLQkP4/sSvYyNAOcxegVzXUXQp1zPr8FyvPTA+v
 Eiu1oWTNP775SteO4wkou/Kxp/QBMpfs3GHcuuUCBjcAVjrkyGRBE4Sl6YyYICxOUW7n
 duU5WGiVl8FMowY8d0d0atNYuUTtCSVnffvlh1mlGTcrahSWUY+XWTULZRQQ58ND5QgE
 HcQrRvo4PN1/WCIAd2e5GugbtbM+ekDbVPGuEs/lxQueshLoSk3DMl5rVyh4vHy5QVk9
 zM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797862752; x=1798467552;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lE5misEYsndnNyrvjx6aMFeJvCyh4SGCBQhrsByNhq8=;
 b=wOMugjXdfaO9ao9UQDDYwDyUhzZBtPvLdKUVoJqOATlwBMVbMjf3X+kFvff+X9ih4J
 Ue7ZDJ4/79pDvmUQdpe4hqmUxykCamdD1VFV5pEn4fK3e1JaaZWnTJt8QcicK79DMACt
 KONF1hrWgU1oH3Av1HtfoBUIm8ij0tR3hH/+jb0GzkFg6JnUJ5OUvm5WQ9BVYE8ENV5U
 NNzAmqyRgQSkLGv90sDi6ctPu+UhwgI7LLUELRNghqoFHoqj7mTRwr/UMkPtDy1cE27J
 Dcqedy4F5j4zFxGGtWC7Q4+xI6uDjeuNflrSmTEOEj9Ug5uperIrCPBfgxuVVl2kQ8Sg
 bQyQ==
X-Gm-Message-State: AB4q+uGad28WMCOQq5oSq2nLRuUKS57sbbBo8DigrTgjDYANzDxqQZP5
 z3oJTZ8xKFcREsrr18d+E1qqZ19fKT9p5wZOhympqlyO5+YQP5Tpx0ZCY+VR7wycabQ8lTZxgk9
 qLSpkjHBgRhmciA73/+blKGSd80VMjgtYYftbduL5mMn7oKnppjVBWyI=
X-Gm-Gg: AZFdTZc3PGmqbcBKh+rXuG+TMZXR59jEtARIoYAr8f6po8ayIek1TRhz2uJmyFmf84e
 we/mR61uObMOMK50ytpsHrbsiE/Af1YMEYyWJmGQ5R8z4vD4My0N2ROEgjaDh7yKApY3jU4Lvpi
 F3t36DJNxmhvrzmosWg9iXmsM9vZaDyfQ8YS7E8KdWNjdSuejL4Ga5Zfh3V0C3S1V7juz5rBaZg
 9FoceRb/ol7UvKLVHARwt4IZj7TvXu52rIREUoTe/X6MdeHPhmNX3enzOUHPEFJCmajosCEhRfW
 uRmx3x0VyMQRSHVqC7KaNGKwq52l67MgJGFjHOtVqjY5rRwz7Y04UVSBveBkbkiNLVD7JMbhAe4
 lPAZZFAucRDqqq3nLCIlYcvmQ0lGKpmtvmogyuX98+HSnMtu4YNMQABSQHEIEukXpvGSGcKaFb4
 V0SYZSpqD3vSgxc5NcbnZ0l13I5lptKZycIuoS8E/ViF312MHdD0biyILDVpSYMCI=
X-Received: by 2002:a05:690e:b86:b0:681:fc99:592a with SMTP id
 956f58d0204a3-681fc996361mr596688d50.59.1797862752303; Mon, 21 Dec 2026
 06:19:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-3-peter.maydell@linaro.org>
 <f9900fa2-df8e-4fc9-92fc-4701be5019ee@tls.msk.ru>
In-Reply-To: <f9900fa2-df8e-4fc9-92fc-4701be5019ee@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 21 Dec 2026 14:19:00 +0000
X-Gm-Features: Aa3M54qWBqtHYrblvL_ZuKn9WEOXP-xhMx9wsRQmYUMnXAd-YhbohFn6fsR_XMc
Message-ID: <CAFEAcA9vkSCvK5AnWDc4uTX_QS1Yqdd5Ou7K=7bCNPROFJ4PeA@mail.gmail.com>
Subject: Re: [PATCH 02/15] util/qemu-timer: Add optional reentrancy guard to
 the timer API
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: qemu-devel@nongnu.org, Ilya Leoshkevich <iii@linux.ibm.com>,
 qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Pavel Dovgalyuk <pavel.dovgalyuk@ispras.ru>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 at 08:40, Michael Tokarev <mjt@tls.msk.ru> wrote:
> This patch were tagged for-stable, for obvious reasons.
> However, it does not apply to 10.0.x stable series directly,
> because it lacks this commit:
>
> f098c32db48 target/s390x: Fix infinite loop during replay
> https://lore.kernel.org/qemu-devel/20251201215514.1751994-1-iii@linux.ibm.com/
>
> which introduced timer_fire() function.
>
> > diff --git a/util/qemu-timer.c b/util/qemu-timer.c
> > index f7920130854..6658e5e623d 100644
> > --- a/util/qemu-timer.c
> > +++ b/util/qemu-timer.c
> ...
> > +    if (reentrancy_guard) {
> > +        reentrancy_guard->engaged_in_io = last_engaged_in_io;
> > +    }
> > +}
> > +
> >   static void timer_fire(CPUState *cpu, run_on_cpu_data data)
> >   {
> >       QEMUTimer *t = data.host_ptr;
> >
> > -    t->cb(t->opaque);
> > +    timer_run_callback(t->cb, t->opaque, t->reentrancy_guard);
> >   }

> Now, should I drop this change in timer_fire(), or pick f098c32db48
> (Fix infinite loop) to 10.0.x?

From the POV of this timer-reentrancy series, either works,
so it depends entirely on whether the s390 change is one that
should be backported to stable or not. (From the commit message
the s390 change sounds like a bug worth fixing in stable, but
I don't know if it has non-obvious dependencies on other commits.)

-- PMM

