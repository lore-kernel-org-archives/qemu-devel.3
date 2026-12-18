Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA20D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hs3YD7Tp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVuU-0001QH-VE; Fri, 18 Dec 2026 06:14:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVuS-0001PU-Px
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:14:01 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVuR-00012Q-6O
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:14:00 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-680b1c496b6so1797812d50.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:13:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592438; cv=none;
 d=google.com; s=arc-20260327;
 b=atKra9I7vwfwdUyqbDpWNvC5F/cYr66bbm2ya2PQe4bHIkSRHIxK5Ko6JXiDrOPzcu
 jRbUFG0bJ7Ed9CuhCJB+qx6+KbqvVkhEepUYM8K3w4vI8DrKZaTeUHrOOy00dLpCxveD
 BguKazZB0z2g8B6xG3AF5UpIkU0exujyc47j1Rdu2Sg27GqBr5MkiQR4AhRmdEz3Kcmw
 51bXkPck3bKIloIIhJUfIHwrBqHGgzy+n+lGEFnQ9CDkw4/wkAh+YASWnmqSzQWsjOwC
 HxLhZs3ZToG75MZbeJ5ArkF/+SiZ8+ZWcE880IuxGbC7Rsa4hvl3PCtlFS8gjpb3YX96
 3rNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 fh=I6lhytW0Mfrhj42dpWhqGMNlAfVrQVsFg4WbM0mp9ro=;
 b=hFb83MTC8EGnLzFEAdyjyfFEFqiYH57VUQsoQjGxwcRQOm0S7i6DYv/4YikA4o+tIB
 FBFbX512ktjB1Ci8vd9OIErqGarYcn082E8VgAr+AoVKO5mbGWETJSWNS3QLr/sP4pmN
 0Gq51asgn3u20V3Z2ylybOKL7Gx6FO2QeEPZlMETGmSAe1CY5E8hDmLZdW1idx0x3/wJ
 wsTvKRa2UZVy8qrlO/r/X2KZ+YmNdvWpsp3Zuf8M1ZDlgqGM7xzejUjtHFda1WqxITFN
 w033ZCukXW0qFIg0my11jPv/2YkKLhv5KFhiprdzz+2s34YBrjIHLgmcMn4CIPe8I3aU
 Pj2w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592438; x=1798197238; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 b=hs3YD7TpNqRTfaELEMsDZesDWzxO6kGXU9KNXWZBLx7O6N1l0yWW+ImxOzVh08EkaV
 x13r0Kc8I1zuTWVrqTuYQzPzI3V/Ux9pH1p/7PDOyrvfuOyHr/ORwZD6fItAL7fOB0LN
 D47ZE/cAvHBCg/INtsUdkf75VxOsrDikH8fqR5BlrWy/cjceWH/rVFfmR6gGcycaXY3d
 qKjSRSfjk3X7ZPrZ2v6+Qan0obL9TmlwUyxF03pQg3363O+15bFae5u/8Wl/kid8dVk0
 LZ1vSQNfZzTave3PuuF5tyuj905Wl30upNL2BTDOiBA0EDLT8uFKXx0MmWrHuYj+zd6g
 hEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592438; x=1798197238;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 b=DKHNe0dkaa85zdgBE/FFx+KQq+6p5NeKNxkKDtgRm2sBAK9MQuY/HKkQlAvrk+KuFd
 ASFGtHwk9mW2LdpxsyV+Ox/rYa0BS4wCVeGrMl/czCiUNcc3R8mzpn0o+kgiVQMIXb8Y
 fwKH48T/6u7+VJZCY6KWQKY2Jwjvbcfud2aaEDcgZt7GI5tOOfdQVRq+YZ13sDh6Xam3
 ALepp+alrPn3dUDX2ftLKP7anUog7mcYjQI7obWTxkmePbG7DmSkiyX0Sg8Hk+UhEVNt
 uzH3zjnOO0TG4Y3Cn9Qf8v/hdHWy4h5rY8JKDXOSXqdGhTmm3w51jCJUuoex5LBWv1F2
 k0Sw==
X-Gm-Message-State: AB4q+uHug8sHxFElc5wTwHRlYL46V3CMEVy0RJoJJxw6CtQ5q0lz6cNe
 qWjvqQrX4AiqqEm9FshYZ59YPG59xzjXKr20l4fV4MN+heQj4AI+6+T7/XvWhf+V/ImUvghlz7c
 ydktljrSlObJGpSqrILALRS2fJUmmWIpWtnning7q5EZRTGzgcJr6C5k=
X-Gm-Gg: AZFdTZfubkl3mZ4mQXPMZjkZ2EHN0G5TojQiUzgEANkzKuvyC7fYxLAqJtMGN6LDe2J
 rzZMxiOJEinhJBx/ukZgME/ZClh4n0yh7G6mUplmia1d3tLPGzoKPEXi0+Cr460l1Q1K1BOeHWd
 azbSqxslhWPqZ/gr254QrJkBb2zNyWOIWe0zW+5YqQq2nt7/K/hFTJN8NEqzuHD2RDjxU75F2EM
 P1zo4o1YpiTnhmgojFJC2mdvALxPno8qsbVvzvMDenss8vDr844GZTvlf5aecuO1sLh0xE6yStu
 VvMkMNh+v8LTe3/2h+MYLUqxu6s+iunb7u5atW4GkUwgKAJiQRSIEwgwurnw0BOTbgDc+18qvEP
 gb07bVCkrNgy72WiBuXCBj0dspl8GfwsaJSjFvN2gBKQkkLUD30i3+OEmwLJR6OGP22rk4qBUVz
 +ibcpTbvLNV/Vd2vgYADoWfZEr1iUFCS9AWMK+ed+/DQ==
X-Received: by 2002:a05:690e:11c8:b0:67d:e499:b288 with SMTP id
 956f58d0204a3-680bd4b5b60mr1899075d50.53.1797592437861; Fri, 18 Dec 2026
 03:13:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163316.393513-1-q1969730106@gmail.com>
In-Reply-To: <20261217163316.393513-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:13:45 +0000
X-Gm-Features: Aa3M54okU2-8j4bfmhd5lOTgXVb920TiM2JUf3KedAzwg3b39NFS3fQONODK5UQ
Message-ID: <CAFEAcA-_Su+Qj3Sq43iRP-i3_f5zhL4u90rkqCsHUGvHn-34fw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:33, Wei Zhang <q1969730106@gmail.com> wrote:
>
> In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
> which is the number of INTIDs (bits in the pending table), not bytes.
> Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
> end of the LPI pending table, and there is no lower-bound check against
> GICV3_LPI_INTID_START (which also catches negative irq values).
>
> Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
> gicv3_redist_process_lpi().
>
> Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM

