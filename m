Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411C1606A336
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qiBWsWvx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeV8Z-0000Ho-T2; Fri, 18 Dec 2026 05:24:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeV8Y-0000Gk-Kh
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:24:30 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeV8X-0005v8-3f
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:24:30 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b76a7ecf59so17913217b3.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:24:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589467; cv=none;
 d=google.com; s=arc-20260327;
 b=iZnBvY2ekPRXrkXV+3NQfbYoso6Mq2L+haE5uivJ78/2tjB4QjbkbTLhR9IatlYoJH
 XYDK3uYbAmzzqLJ7OqsQIVy7gRHCwbhMqnVKHloaCaew4T9XP2tWf6ZSWzrnE2xcYi9W
 hzN5V9HenT7cVEYX2+SABC1XGDyzaqHNyBeR+j2kvZolKxya6kqSiQm/wWhzcdlmvEzT
 NcASo5Nay4v57xvdjUACLoqsjWKNed8TlOZg4u34WhsFTgB1XIbUXyhd2X35y87+/2db
 YkIhwjIj+UzzTN3LqeZ7P/8CwneaKI/1fPGEskmRcDYQrK9PKZILeSNQwoenmofC5Fss
 j4yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=edXn4H5wZQOCODdSzK3dgsGmmNxJWEnFrHCCBp4Vth+WjiuHExj0jRowsBk5xzT9jJ
 3578csdGQiz9yJq1UKmneurOqfkAEKZVoceOliXnaX6dUOBZQM6wUPJCEXD79kKbf2Az
 3FwXAlm1DtHF+UZyeDwxRxbdDdc7zuOOPpErR/gZP4LKuz/zgrnLXQ+fS2ww/noXEVIY
 c0N82wI7/AOKMS4WXFh+9dEEr+5vzKICuTsGpSrq6juP0B08kCwH3kjK/4YnbKec1i/y
 P8E06zApf6S9MisSWjCjtvJ1cQSdSIii/R4ac+eGep19nzt9oWY/MBkPOqi91XbKtfra
 /GuA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797589467; x=1798194267; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 b=qiBWsWvxiktNVLtxpEq4EvzQ9TJpo/tUbtJgABpOE52htdm6TBoGSFHcDsNPxtJVHe
 LYhMBe2kCKDECXf1FXlW+hawMu3dfmeUBI/YWNqqqg2T9Y9Vejb9KsvV1uroVXol6sNo
 HBYgepKaTDXs/+rq0Rrugq64saarQEYjCSmxJV1N2o9Lkr+BSEI/91Td+lnC9f+yNSzc
 9iH0fy+LtByFEv0hihxXHzPgyHx0vJVM4Mh2W3dPZGyN6egl/Hz3YShxDVO6iKNeADUV
 zNdXmDGnYJ0z9CtnhjZz7QoxjYDOYBVyZTuZpy6UEERen4j35bd4foSl39jM9TxCfNRJ
 ZeGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589467; x=1798194267;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 b=ZtRpSJKR+IzvOoPPc28WRfh7tVS3OCITdPyX2IuRi2Oot28ETb1FKoqDp+mwbHoSB+
 I6DFksu88TzsfOuokmDocmjS1JRgtKQV2MVz0rDG3z8+C3BuCP3MhxEwhaTTaegM6SdH
 8ULuazqofvxMXjgo6BzJ2oFDxRbpZlSm57wGauHuRt7uVIZ77p2FeWbef/8lBOz88E0k
 0PHAZhhgiDQm85kYHThSsuEp2isu2tGT+mzv+k25x7J2+yKewtdlKeJ/vU6ZnX8gphN4
 6kpPYKF7I64rcR8dmGgI1JzIggX0DiCjDHQi5sZt+TEPuEYEUa6yIdsFDcOTzw16wVm8
 sP3g==
X-Gm-Message-State: AB4q+uE0a5t4mRvlIHUtHX4u1PSsnebdSmeOQZGFqndPaK2WAw2kGffX
 k1z6uGx3KB1TBzED6WGmnVdkuP1oIC593+baNH0jXHiBh3hz3JTThbbeSPRZ7tD7qpU4Izbd0p7
 RkqHWva2lBO8v7alNZpF3vflWRXLdqa2TmuvYfyn5yg==
X-Gm-Gg: AZFdTZed6oddvRbrQpieZFu1D6FTpcJf3MQzWSMdNorXylaM7q50am+tBmyjD5SBqq/
 F+L7j/ZfvWbB/K15w0IrlMpGe/V9ukxE4iuBoz7zYAF1HGuY/itkcsWymMisb2MDRtoRj9GBJnb
 lYYilOPfiPORyc7d5MckHA9Y96PIrDTe7TBmzcBJ75tJE6c7qLptPNHL09T5FITiGoTdvokIonp
 ntfA/2KIuEkStzHxmFN28FM9JV2t2Xbs76m9fx/MNM+tcKlcBe0OI8IdvaaxUNx9iRvENoCtchV
 433xZkRXdSfrfRW9wncAKSfPU1OXDHZwcU7vJ8Ql/LcDCUbFitoFm3/4KlYgTyTcLCI79/okZ5M
 2t+9DAdVnuPuYzGF5QS/G0SnVn+RbuBTkHjWbd6tDwde8mTwN7OpQdVuuhjE5r2LO+0KZigacXS
 ewS3TrUJaP+FvC//uOuZGdFG/zxWca9hO4GRbMhBEQSg==
X-Received: by 2002:a05:690e:4808:b0:680:95af:7f87 with SMTP id
 956f58d0204a3-680bd37b363mr1056839d50.20.1797589467397; Fri, 18 Dec 2026
 02:24:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111046.3402059-1-boxzxd@gmail.com>
In-Reply-To: <20261203111046.3402059-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 10:24:16 +0000
X-Gm-Features: Aa3M54pXQTwaqKIENrfVoeCD0TT-62fYFtQg4V1HXk4yi8F9K3xKU70NFwUhd8E
Message-ID: <CAFEAcA9jiUs8ZczXrAmon35AfbVr_iFBFUErnRjmCuaHDpEg9w@mail.gmail.com>
Subject: Re: [PATCH] target/arm: propagate caller endianness on PSCI CPU_ON
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Sample the calling PE's effective data endianness via
> arm_cpu_data_is_big_endian(env) in arm_handle_psci_call() and apply it to
> SCTLR_ELx.EE (AArch64) or CPSR.E (AArch32) on the target PE per Arm PSCI
> (DEN 0022D.b) =C2=A76.4.3.2.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5092
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>

Big-endian Arm is very close to dead. Is this actually
a practical problem you've run into ?

-- PMM

