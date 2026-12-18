Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F9E606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MVpqzPpE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYj2-0001Sk-7K; Fri, 18 Dec 2026 09:14:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYj0-0001OG-NK
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:14:22 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYiz-0000e8-2k
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:14:22 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-680b0717952so1959282d50.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:14:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603260; cv=none;
 d=google.com; s=arc-20260327;
 b=XDF8dy5lHrF2pnFjvnNM6KTag11HJ/g/5jTlQbcY3P8e3H3OlqXoOua7sDKSy/hpPp
 0jC92iqZb8dAlksBUdoJUnlnP2x58h+2MKFTrnQrtrhqdwG8URofzB0PRKG00gllPi6r
 d68PtfJ3UvUi6i5SYWFLHjq9BquuTr5ET1+TTEJ9S4EavRNfhCtEGCB/HPM2j+niD48j
 Z6FkkH825uj2m0CQIWqp3GXY+8Lf/Rx31VgBTw+R1g0eZCHQ3QEE8aMmbeRzHOexCIoz
 98yx41kZ0gvVwRcH4PuJyqdS/c/lAWfJa8zfUJ4oJuW1Blptmt49DTfyPI0QFXN/yMcL
 BztA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=a8g4F6+ZjZhZB0qFCq84oW1q4HpV65YkNbGXBXRT27s=;
 fh=hFIrrClpffYIWMzRdY+DUhYiEUvo4G3f8wkEDZLWU70=;
 b=XKPlz4GpOsKFnEtvKSrG4kOwnQ2Y5I4dcAnbNClAb4eQ8o+UFGbHpnBe/aoeExCMKl
 MEXBCKkEAs/x0qQhqkXPDhee+vY2opgpT47ZbhhYrabv3cVyyR2R/yBQRk2DFj14sY1R
 VG8aAw+AHpql/847qCrtkrtHiOcjSk6S3x43SJ2s6L0eMHvU6UXL9pVYOu01ZXGIh+24
 RQ7EbdPmiuFC/7qQvY5xbkEad6mjavd/J4KYBYJ907+OuJYdm2aMLXVCGGH1oAtNtDma
 AtnZah+UOzHj1xWgt8kDjvFdXFfSGUpeht/4aFUAr1TEVnulTU/2n1T7LKsuLPIKe5AZ
 Bz7Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797603260; x=1798208060; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a8g4F6+ZjZhZB0qFCq84oW1q4HpV65YkNbGXBXRT27s=;
 b=MVpqzPpEtu0zF0TtdeCs4MXiFQZcCXKwg1SgO0bbP77eROv/txgMYdXx8Odzd1KcIo
 3G3pME7wMkC9J5kNZ8OrP85Y1tmbDb4Rx/5C41EdGd4AmyVjW+jgbHCt9BWqwBkjTVF+
 Ox8JEftbWi480wVqxiDutzS7PI9aDmLGwWBH/joXjLdrhUZ9ddheyevmDF2HS3zzKMT9
 S+gWPhuzqonuDUQisJSQW7rWRZvHy2zI0muOROnnP7J0sv0LAsZnXj9QFetb+m8/CN08
 nppXRjkljEXPZYj8WcrToYiV+tqzlJCsOqWrRMZP2tIyAWl2mTcj0AUY907v+Jzdwsgj
 Zqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603260; x=1798208060;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a8g4F6+ZjZhZB0qFCq84oW1q4HpV65YkNbGXBXRT27s=;
 b=vhn7iJFFOwr6sIRnZv/A94SaBVHNv/dl3RHoB2pSwMCe2g/6bqT/f8o0e07JErvxMP
 5DQyCxzM8xYCFZiWu8ab0BWKke+tzfG3E5xDIwkLeCOPHOB+ROGrL0IC/56MDf7i6MWp
 295lvqTwFPxtcQlJvEjosaNZWPv7GiGw0BkuFbX23wRweTKx2UDWyuIWx7ELyRyp56HS
 myeZMA2HGRByvghKVFCQ90Qc/JMPdCNz9Pl9+yEuP4wSakfgKzy7hrVMcw33ctk5j1ng
 6eoV4WxvXMBj1uLua1t/1ERUkpSn3DlYY4n8OqpBzYBq6IvVTtcT8tzif644AHsxVwW/
 /aMA==
X-Gm-Message-State: AB4q+uFiwJjOjzns+0v6fx82M39bLRPqp4ZceJXFl7pcrUWEPoxuCsQB
 9CO2dQmVv0NAS6xlri3x/EZAgfGI1zfV5TDWaTiUIFyzm4QL+GXsHmHwwIk98rvd+WcVk8fpflN
 M5B3TNueqyWsTcD7Cj2aEySdKk5h2QOwGLtsw/qeC6g==
X-Gm-Gg: AZFdTZfinhmdwCXXyKCLtiUgPINBkXJCO+Sope0Vi8rfug4KxgmLXayD4vYb2z/c0xe
 Wnxn3p9gl+p4+3qMijvOMpYgevDPLuYJosfRBVWbDQN46Rr1a7iCZpaQ+l+TmHIY/8vKs7o6vMJ
 E0rSi3qCmMlWFWM/Nmu5qsmW2DhE/vkMK8nBcBKC4UeMkYOML6/puSE7HetRrmEOyZE/JARqbPK
 ticugdGbjNsyjFjQ8W2qxCf6+6OpEHqY1DpZQPCoSzG5ugYiNOrfqfr3bints3hVpcdP9KMg4FN
 cgaHpztzIc0Ft4Mc5sZS7Qf8RsHtXewHlnmP+BDqyH8eBF6aDQWHdYk/WRnVKD1jf/rQFO3hRlS
 REuAMAa6vcbd2Ky0fenOI8RIfxsnOcDwt/B4rRJNcF8riF/L479ieSgR5Lc9VlC7FkFuJSbupuw
 i9V0oNlzrgxtyXdcOG2oYw6C0mDYks6e94T99Aw6YXfA==
X-Received: by 2002:a05:690e:484d:b0:67d:eac4:6548 with SMTP id
 956f58d0204a3-680cf870af0mr530561d50.34.1797603259358; Fri, 18 Dec 2026
 06:14:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
 <20261218140832.4251-4-philmd@oss.qualcomm.com>
In-Reply-To: <20261218140832.4251-4-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 14:14:07 +0000
X-Gm-Features: Aa3M54rDyGNkQKWObla77gN10hyMEwQKZFz4g5zK9lSPKpNCNAPxWZ4g_FT07Tc
Message-ID: <CAFEAcA_KZ1o9LbDUaBMryLypvwu0EawRpA-EX3uvH02Uc4Oncg@mail.gmail.com>
Subject: Re: [PATCH 3/4] system/dma: Document dma_barrier() and the _relaxed
 helpers
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.caveayland@nutanix.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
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

On Fri, 18 Dec 2026 at 14:08, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Add kernel-doc for dma_barrier() and the dma_memory_*_relaxed()
> helpers, saying that the latter skip the barrier.
> Note that dma_memory_set() calls dma_barrier().

The big question I always have about these dma_* functions is:
when should a device be using these, and when should it
just be using the address_space_* functions? The difference
is clearly something to do with barriers, but what is a
"dma barrier" and when does the emulation of a piece of
hardware need to insert one ?

thanks
-- PMM

