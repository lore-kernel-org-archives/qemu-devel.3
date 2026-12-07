Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4966606A33F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K/ZhmxRv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaacM-0004rl-TI; Mon, 07 Dec 2026 10:27:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaacH-0004qt-MH
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:27:01 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaacG-0001ye-0K
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:27:01 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b5f67966adso30031527b3.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657219; cv=none;
 d=google.com; s=arc-20260327;
 b=VaERdkkDkw8GDRqdNxf892JDtqMcaFDy1M/DPeAGCj82uAZeuB21fbG1shm9nhM4iG
 uk23ZqibWnISxWYYUw2TDqSsueEYsWCXxzhOSr7RVASYnShw6jFp0dfmp1VkND4YAYMX
 ostuoF95aXlhdogk4ww1niqbnOuHptyDnPm17pLix58nKh5KgtN4rtHBffsxwTboyJYe
 fZU1Jg1RO+KdxTc6wvmjQlkAFLuRP+dg0HeM8n1NtMES1dzvnrfA2E2ZHzKhFZMReDnt
 BuFFQrHn+/O4HwXMpyiTz0X9rwNLpaQQ24gjElx5S9YGcATRX3Bjjdfx478HNC6v7XEJ
 3adg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=TNZ4oWkXpl+S6LsCStBTM91ME0+cJQHLonolTC58o3icVuRnlnxy0uOkxiXOkjQ1Yh
 8hAcdBf+EV1WnqdsZRaQy122yobwhW6yqGX3xw3+ColmxjHFx3hyGzI898hElREefTjd
 ur+v4JNw+KN4jenKo5Odf5XQEJkiGAChLdm5CuICn2ByEw2zIzptpc6t735FN8zIJIUE
 U9BgMvrUGJBmAbVxFsiki2sFgc4VHwKmW0c7Zoq9PMwshb0ooBYfszIvn2hDst92/cgW
 kFeGwCpf09HWlPkqyxf2bklSDuvf4EzkOo9w2s0csLrHk92SzqAXti5SQNIrvaQKkFx4
 17qA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657219; x=1797262019; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 b=K/ZhmxRvXGC+0AOW6co8Zln/1r0R/0z0xfSxW1TSrWhfbkniK/cU29zn+IEklE6yoQ
 Ma4M6uWfCxbxAX4jzXj2BlMN8V5a1u/KttDi2Msx4obdYAUspTDVOlDmPJuk8fcD50mx
 NtjN8XtaTfa4WPVAFQPYnZQYw+W7ScVy7xoIJlXvlTKpOYqGVVsRjs8hymnqqN+fJBgc
 b6FDXk6trp+zdXdBFadMdde5SjkRZbLIk7M6TwTxfgUUqlgBnwDfD7wpuKy3oB0e77u2
 L2sF79YS5YOF6PONCfO6lIQNctOOsHIyySlUzVKtOqb2wNkeAO35ih2TTgCeMo44g0rk
 m+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657219; x=1797262019;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 b=TIXMN3s7Po6powKpIxzgQZ4vOd1RAAd2vTWQ2+iq52xQMX2kvZTeZl7CSeG5Gu5QNl
 LrbOlt4W7TXaYxEDweXWAWVgFMVgcFnj6BOi7bsVtgPOB9GC53l9Gmx1fyA0zvKGHAnS
 FfT+rQ6tzNrVoIxeJ9S0P4RPTGhWT8LVlcYC8bJlVb7k6kl+395kP8vKc1mXr22yUtw9
 ClgB9SbBh2auU4v5QHfmgOIwHAXFL8F2xjp4JXjYqR5sRBopo01sPUYuAAbMDrr6weJ3
 IhVdfTcT7If+xs90di2FLYXPv3zUjpuC6JbFdIBiPGJd71oM2xv7Q8cU1d2mRfM5TA8f
 vgbQ==
X-Gm-Message-State: AB4q+uGV5sbCwqRHWF31BARme74Du+Dq3fBH+v/D6dv52d5ou8XkXAi2
 GSSkvemSazMQBiJQl5f5vQ7h6SE/a09yxSv2CxygSROs/a5gcr7Yj+d1Nz+dKdFIn/Us/Y6Hhj5
 OngDr7qtIUEWzF3e6Iq7u8xsU0rBLuNdcWz0HdCvRsw==
X-Gm-Gg: AZFdTZcT5wxNdASmobrC5u/AGN6XyiEPgrvuk9h1cbsLw26awMrFK6lW5QdY1iLOKr7
 cspCfgiR8uwPyJvFuqbuvM8i2a7AtPf4Ejan6YpaUdH/n3+ItHiecBemqgEk2Tu0KQrz2sCtwoy
 28gMvK8TB71qb4Qdxt7Fr5UoFglUAlL2axJYIvlmEh2Y7DxhunI20uwbIuM6O0s9noDbkF2Osmp
 chzn8lXPP54xDicdhhfaWamStjZVZZVTRNKyiltnEui+h9AtCrl8ArK1HABbK/aTh7vwSMkjIS0
 wKry7JOWrOX+zGSdKnTmE37kahx3lairQxi7F/niwXY4LqXRlTQCBX+ntHDdp+S0eBLKwy6Ws9x
 bgkmaXkD2qctUghaagI7vPBH8eVbkV/86ZC1nHKNym7lCMrve+T43Tjquj1f/U5RJ/Fe/P3Kwuj
 vyVciMNTaFwCyk7TjGOB/AZA==
X-Received: by 2002:a05:690c:dc8:b0:8b4:d516:f820 with SMTP id
 00721157ae682-8b660d83f90mr51471817b3.45.1796657218780; Mon, 07 Dec 2026
 07:26:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204173325.2007500-1-boxzxd@gmail.com>
In-Reply-To: <20261204173325.2007500-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:26:47 +0000
X-Gm-Features: Aa3M54rf3GQPrKZzq851bIGns0C2Tfekn1NBeja3AFwrdS05CHx40azXReH6clQ
Message-ID: <CAFEAcA9XD2db-p=k_Lg5GA9TrjWMegXMmR0z1spuwkGkb=j+mw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] target/arm: Fix Outer-Shareable Stage-2 IPA TLBI
 instructions
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 17:33, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> This v2 series addresses Peter Maydell's review of v1 by splitting the
> two independent fixes and adding Fixes: tags to each commit:
>
> 1. Move TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS from tlbios_reginfo[] into
>    tlbirange_reginfo[] (Fixes: 7113d618505b).
> 2. Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and
>    TLBI RIPAS2LE1OS (plus their nXS variants) to Stage-2 SoftTLB
>    invalidation handlers instead of ARM_CP_NOP (Fixes: 575a94af3c11).
>
> Tested with the 5-case bare-metal Stage-2 IPA TLBI reproducer from
> https://gitlab.com/qemu-project/qemu/-/issues/5093 (15/15 PASS).



Applied to target-arm.next for 12.0, thanks.

-- PMM

