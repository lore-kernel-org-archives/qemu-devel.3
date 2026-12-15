Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F105606A331
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Is/OkGqn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUwn-00030r-86; Tue, 15 Dec 2026 11:00:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdUwm-00030a-8c
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:00:12 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdUwk-0003h1-CJ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:00:12 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-679a2b5fe87so1033127d50.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:00:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350409; cv=none;
 d=google.com; s=arc-20260327;
 b=jvucpe8VI0NIcadU2K/iJpnxXi5E1vyCpz6lgfh1Uf0WfVqACjyhRYyXCGAK9mYolq
 9HIKZ60Hc7mUip96K2T2Ewc4NJoYGLEfPPm/H5DPS582gq2z6glI/TJ+oOKTCeeujdGv
 E/HQXuRPrN3hdJjdIgPRC8rNWMGGrMsTfutq/CMS6orj3HDZi0c6l2eUVG4txAuZyIlh
 gZphR5sHqssYRn5OJfQiGBTTI6aEr//t1+27ftdzcolkvxJ4hPNoh09jHNhSNC4j7mlQ
 LzC+bl2GT19Fi1JY7MKLHqaMBbKqUyPM4z/hCtWnLPcBEx2CaoXOA4Bd+YvmBU7NiaXF
 bQ5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=UAMTsEpXshmonM5soeWH+MMc02hZn0+06t04IvJD3UQ=;
 fh=xN40ql5w/IxIK1565OT56mocXQbREA7XYRbFeAC73S8=;
 b=fbLsYXHosnBviS5umG6sw82PKqv1QOg/VEHPU4xAHHFoB5wSYaQUrBAwunbMWw7hKX
 c9PTXfamzVjvJ9Py1nSodvx/zbDgTHsMw/5ipQK2Wbot5a7rd1uAeVqp3j7HfjFg7Xih
 JwamDaoEB4ZA7UWoKKrYOBkNaEjTDPsCJ1XekoDN32Xj+uWSBddHYMhC2nCyhtjzU8fz
 7AUpnm+jAwudVz8sY58YPi6TYc2S1TEipwqTzsAcCfvwq8bt0e+mAoGdCl7FEZ8Aa9Hf
 BIxrkz3/ccPNaU2CKvraJit2receLgPnXWJqGOTbMde9psFEdc1wMf+Pt6FZ3Btmeh46
 ZpFA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797350409; x=1797955209; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UAMTsEpXshmonM5soeWH+MMc02hZn0+06t04IvJD3UQ=;
 b=Is/OkGqnIfPniWAjYlsx9Ia1nBUXeEEDILNTDI/H8DPhtv49ZarqHRWc6dKCUW1mKy
 OHjT+2xKzrrZ+ywT9AnkeMGERlVLD7SGEbIaCJUTSuQBpCl4azv8+sqNQs1y/r1VUnxT
 sKNmyTy3Pbcts0WosGeOmzTveSWrit4yx7jfjUpYI/JQmwAS3US3pPw7nwHiaGNnIWlu
 gCMe9hiE4qj1HHfj8bYKDTYfwWT90wtxiUwYzbU5s0uDjC/Egam7psDnRJmQnTsfQ6SQ
 itvP+eDLzqwswnwZ6/2gsrVRrSAD3mHs2P6dDlUTECWoLcETeqqpm/MkB05nw0ccjzWA
 Bowg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350409; x=1797955209;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UAMTsEpXshmonM5soeWH+MMc02hZn0+06t04IvJD3UQ=;
 b=dhKpr1mIFdsBG12kkXQdBzCSDa/v9FNOE271Xi9iKIKYCtMBfs0Pxtl0LgLzSUJkq+
 8d16BamDpG2J3KNJUOCAnq0/ST8l4UOd47GMBddSGC62FfUB7aoQzILZktYLH67EC7BG
 7v6sLTaOI651zTARvbhggORsX46LNh7di27CTWQBMkkwQUFPnM4C4hP7zSWGayq626I2
 TwXnFNoFCU1ZM7CxbK4fWgvaW9+ApKBUp4hPbZr4YHZizs4lYUb3XfJEsqruGVd4wHEG
 /OAyaE0a/cXpZYeboo4KXB1CCba6JlUiwqagwZaLXWmx3f3KRyr1BVOVLk007HAR4lHS
 seOg==
X-Forwarded-Encrypted: i=1;
 AL+hErEOEB10x3jo7FarnvZg3ZCMOpp1BNslDSw9L2JmWP11M/xUACZ7GdAER928yOCvPq56IyeEzwJ7h+KW@nongnu.org
X-Gm-Message-State: AB4q+uFYqlBrcmyhf9KSapjzGmLQkAZ6Rhyg4JNW2HoMQLx+/CqxUKfR
 zaZeU93QCRU0egcN4KYYOYvExcCbaJYgjLjA9XubLqq8I1nL7ZGt9DJqjLFx0mC0DlAjwox1ReE
 YlfVHMiEc2uzUKIKmlmAkYoPRjaDT7ff+70OtlKKdtQ==
X-Gm-Gg: AZFdTZfLQn1gxE2pp8JPojf7ailoQ/vGk50l+WeFZq+jWOwA7yuZgDrzOE8nRCsIj3M
 Pz72iOXwh8lDNQGLMrWH0kkbkmcwPy8xVueVFglb7f7jS2FfFparKnim6rZX2bCwsv1KIV+Gt4t
 vlj9SE9VcIRBF+In4Osf3kX0vrE8dVlx5w622QMO8SvX+xLCkBLiK0XSajqYPzu7EKnyL4mS8UB
 UCzHtVkLJkI1VHO1hBP+fXrexmFk5e9HZVav38xIa/zMYfisadHQDThVh9H3zi84nLcbc+4teQ0
 0FhKbY76uyJkZlO4sYbF8gh9YTP/or0RR1qtnjKjJJtzI20ukiD926Xdi8WBY5QSJ3ew71iXppq
 fYb+hfefsaZrqSX0pEGi99eHDRsuH/SaD7h/mSPw05dJMLxVgg89pzpzMiPyXgxpT2Xb1npjWM3
 mAgNzRtCBzvD+ALWPrOpdVJyKtAH1Xw135dipzbJIq7w==
X-Received: by 2002:a53:b08a:0:b0:67c:332f:3fdc with SMTP id
 956f58d0204a3-68093c5714cmr816842d50.82.1797350408561; Tue, 15 Dec 2026
 08:00:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
In-Reply-To: <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 15:59:56 +0000
X-Gm-Features: Aa3M54rZOBvrCzBsWmK1Hl_jyhfLTOh88rJjmCzH9UUbLFKS1K5E-FJjw8VGfSA
Message-ID: <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
To: Helge Deller <deller@gmx.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org, 
 Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 15:53, Helge Deller <deller@gmx.de> wrote:
>
> On 12/15/26 16:04, Peter Maydell wrote:
> > On Tue, 15 Dec 2026 at 14:58, TAKANO Mitsuhiro <takano32@gmail.com> wrote:
> >>
> >> target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
> >> The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
> >> longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
> >> differ by four bytes, so everything after target_ipc_perm -- qnum,
> >> cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
> >> silently drops msg_qbytes.
> >>
> >> Give target_time64_t the alignment of abi_ulong.  Where the long is
> >> 64-bit nothing changes.
> >>
> >> Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big endian architectures")
> >> Cc: qemu-stable@nongnu.org
> >> AI-used-for: code, tests
> >> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

> >> + */
> >> +typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));
> >
> > If the kernel handles it as a pair of longs, we probably should too.
> > Notably, the struct definition in include/uapi/asm-generic/msgbuf.h
> > defines the struct for the 32-bit target case as
> >
> >          unsigned long   msg_stime;      /* last msgsnd time */
> >          unsigned long   msg_stime_high;
> >          unsigned long   msg_rtime;      /* last msgrcv time */
> >          unsigned long   msg_rtime_high;
> >          unsigned long   msg_ctime;      /* last change time */
> >          unsigned long   msg_ctime_high;
> >
> > and so "treat it like a 64-bit value with funny alignment" is not
> > correct for big-endian systems, because the high and low halves
> > are not in the same order.
> Well, it's not so easy.
> The comment in include/uapi/asm-generic/msgbuf.h is wrong.

But the comment in that header matches the code in that header.
So if the comment is wrong then the code is also wrong (or
perhaps for some architectures never used).

> To handle the 64-bit and compat case, the kernel stores even
> on big endian systems 64-bit time64_t in the native format.
> There is an whole old mail thread about it, one except is here:
> https://lists.nongnu.org/archive/html/qemu-devel/2026-08/msg00893.html
> I think right now, only m68k arch is still broken.

Yeah, I vaguely remember that. I think we should:
(a) find out what the kernel's actual ABI is
(b) get the kernel folks to make their headers actually provide that ABI
(c) implement QEMU's version of this following that, and using
the same struct name the kernel does

The current situation is very confusing.

thanks
-- PMM

