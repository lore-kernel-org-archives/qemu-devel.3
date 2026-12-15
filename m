Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA507606A32F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L28mEKiB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdU51-0004zY-0a; Tue, 15 Dec 2026 10:04:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdU4z-0004yt-O5
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:04:37 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdU4u-0003LL-Qs
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:04:36 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b2d14968c9so9072447b3.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:04:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347071; cv=none;
 d=google.com; s=arc-20260327;
 b=iriY2MGnLJ5bNji1G1iMWW2xz0JKx4THSB/F1K3pB40VV+FlmRQs+hoSKkYiC1FEj8
 Z3j4Ygy0yJDl4md6zo5SDQhvJrA0pGXVEiO5LpcQn2SOvYhirhrN1rR++PYx1lMfIqRV
 GE/hQdeQ286Uh48pX4IxjvZgCYVsvp9WBWUgyM4w7cmyVtTu8gfP+Xy0fpVmnbKNt5o/
 Nlg6QcQsMEEXqMhXXc0lDhjW7X+LFEIq3O1mvt/pqRSxMSMBtNivL9VmROMzhWpechu+
 JrbiC0V5Kgv/puk4ciuwyzOvOVn/AFMxPI1Foy3rnR392sGcVeygfPbKPROjbkvxWL+3
 czlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=tRSwqbsNl36H/HBr6ZsspFz6XmwNe7s+4YNwrcOpmxY=;
 fh=AtNH2ob/UMF/K8sVbY6kjg/eqxVHo48y3rF4PJc+6hs=;
 b=Rm7lBtnrna1revsgB7MFO72BA5QKeV+/n+4DX3a9rNDvllKRpoOL6PCE3evberZu97
 FZFbXeN8CxtA6n3hZkjzGUTlfTYOWZ4Lb1E1EQqKhvVKyBOyT7ANTx2+mv0nGVfL+OiV
 wjY6TnTsiPC9l/oVwdnqDCeZrqrYDjjj7/UPx4CObY4p4l761g6Pfn7Au+4uHt6oty85
 rA//kbg8fKEyLBip5FQ4EC139GkkN9PSNRZZEdvBUN492ocD2QTjB9MoFYuM93q45ujB
 wvqd2AAXm1P2/boH+ehxGFVMMI3CdEdLyNefq0oqpdYP2F01B5m4mS1n4OMTW9kdyiTo
 xDDw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797347071; x=1797951871; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tRSwqbsNl36H/HBr6ZsspFz6XmwNe7s+4YNwrcOpmxY=;
 b=L28mEKiBuqeZk4n8sieywH7fsEW1nnF4ns+dau8pVh27F4kTWI30eQYo8l+P2y8PFM
 RZQgiJgwtVn6cAkq2V3G658Wz3MYrne7b/4dLqbIj1Crf+gy1xCSde9dvQMS9HVfqLtb
 +NigBL8Sn8J8l9uNjeVpT3notsGEi6++BvsR2n18JeTms/pauh2RIuiaxkxtXo3OGHnc
 Puufx4WDeUvL+9/s22Zm1Hq/6GPGTQtnxvF5n04sV2DkkPbvc2XRgz1xwH1iDlgPWG7V
 DwtPP09NXDoB4KujFnRXyhCyyOfeSbNZPNC0X2hXzD7qO+i2iwx1vH45++bQF947W7YF
 /0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347071; x=1797951871;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tRSwqbsNl36H/HBr6ZsspFz6XmwNe7s+4YNwrcOpmxY=;
 b=vOPiqrzPVEJ58aAABP5Sds9Uo4sRyUNZ71UPTUe2Iosu68pHplZB7lxKcPJb0mrSiD
 PNSfA6eXUnRBQkt1zFsdCpEYZielOxg8fuPUWYmIrKdLCUFS9JlziP0oOEFaCJsyti3+
 jR8Lh6wsZldRdH7Msezbld3ZAVG7J4JUKbwUYa/Alo+/Li9lPTa44wm8FMAGsBmSF8mF
 st5CCDUNNAaApntNPjhCmiNbiB5VdI9ujdzhZL8/q5g2E1UdDmNz8ghW5diobXBl5DOA
 +6lWJWfPyYEWaCugm3MVV+pjuJc2gArATFrDasXi0tFd/w79bqq6qiUb9kferOA62n+A
 IK8Q==
X-Gm-Message-State: AB4q+uHk7RKWs/eYS1SK0r0exHjpnpCQ2dE/77U6hvcyu9XFPYDmqV7q
 J3+6v9P+444KLryi4W4dC8G3BqMZHlb7MI2M7QnOgQX7AH1U50Wc7qPluOohaA1Cbfh+oLAecm5
 xn6uzJqxnrNW26O+fK5Qgsw+yJw1x8dOZkxIUe0UqUw==
X-Gm-Gg: AZFdTZfEu23CJqYEsYi/qUAlL0h6ErcFyqqIELO9JD0J5R8wpa4nFjh0/fAS09NyZIZ
 voF4mYAzgUK3W6bySqxhCyNvks66d9yIRV/4L6IDPIoxQeI5fXatqvmLp2Hpr/2hWN6GUIR0LXP
 ObZXreJMNMxdUnFfrpcP01M62FLjcD4AETQMkU4jfQMz9BdGeO5U0BQUDzydmOOoybF+4aJHbgB
 dhiSgVEwkUaA7tBezgNjvihw23FhuTJPyI1t0qtqFYJevaEi5Xp/ocAZf3GXc+aes/XkVvkvWWo
 mlcX9wIwpfkOmg9ke4jMZ0k3csClJOLIRmAa28ZhurhUNAEC43ceIXHebypcVlSQMQhEgtSTgSG
 oqkeRCBJe2z1mBygDcLfzycRm6WCccJU6gIK+e12Q0gXVRUzMA3huDaMFsPW/rfhgPWp+Sz2vgJ
 ElSg9K8568XjuPaVarbWQS3hYEWdzz7tsy1JdKVEQ74Cg=
X-Received: by 2002:a05:690e:440d:b0:67c:8ea:be06 with SMTP id
 956f58d0204a3-68067e0f2c9mr2101269d50.113.1797347070588; Tue, 15 Dec 2026
 07:04:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215145809.1172873-1-takano32@gmail.com>
In-Reply-To: <20261215145809.1172873-1-takano32@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 15:04:18 +0000
X-Gm-Features: Aa3M54rpSW5LAlczCti1e7KUH96CzGUfoTVcpWNNN39mQ_-KbZrP_Zt_UYeUDZo
Message-ID: <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: qemu-devel@nongnu.org, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 14:58, TAKANO Mitsuhiro <takano32@gmail.com> wrote:
>
> target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
> The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
> longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
> differ by four bytes, so everything after target_ipc_perm -- qnum,
> cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
> silently drops msg_qbytes.
>
> Give target_time64_t the alignment of abi_ulong.  Where the long is
> 64-bit nothing changes.
>
> Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big endian architectures")
> Cc: qemu-stable@nongnu.org
> AI-used-for: code, tests
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
>  linux-user/syscall.c                   |  6 +++-
>  tests/tcg/multiarch/linux/linux-test.c | 39 ++++++++++++++++++++++++++
>  2 files changed, 44 insertions(+), 1 deletion(-)
>
> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
> index d2a6cfb4547..cb5915adc01 100644
> --- a/linux-user/syscall.c
> +++ b/linux-user/syscall.c
> @@ -4229,7 +4229,11 @@ static inline abi_long do_semtimedop(int semid,
>  }
>  #endif
>
> -#define target_time64_t         abi_ullong
> +/*
> + * The kernel lays a 32-bit time out as a pair of longs: align it like
> + * abi_ulong, not like abi_ullong.

This comment doesn't make sense -- if it's a 32-bit time we don't
need a pair of longs to hold it in.

> + */
> +typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));

If the kernel handles it as a pair of longs, we probably should too.
Notably, the struct definition in include/uapi/asm-generic/msgbuf.h
defines the struct for the 32-bit target case as

        unsigned long   msg_stime;      /* last msgsnd time */
        unsigned long   msg_stime_high;
        unsigned long   msg_rtime;      /* last msgrcv time */
        unsigned long   msg_rtime_high;
        unsigned long   msg_ctime;      /* last change time */
        unsigned long   msg_ctime_high;

and so "treat it like a 64-bit value with funny alignment" is not
correct for big-endian systems, because the high and low halves
are not in the same order.

-- PMM

