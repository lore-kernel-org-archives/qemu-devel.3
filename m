Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TT2rrv6b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcVT0-00056o-IL; Sat, 12 Dec 2026 17:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVSw-00056T-IP
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:21:18 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVSu-0002Hl-Lx
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:21:18 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso11308805ad.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 14:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797114071; x=1797718871; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Il/9CIDWh0DrcTbaV2gKSQWnuFGNmtXoO9SvMtyghhc=;
 b=TT2rrv6bzLfKuABbWBishOkNhEUIWVNtBPBImU3Jget/i8GQ8MFKJ9oTAaMF/gCfjd
 Wq0xvs6/TGgsDGlWRnXcAG2ZXYATfkQa38BTI9ITko81n2J/l+0ogHI2+1R1nsIZAqPo
 9Mz27zfAAJU30w6sX78rDk2rhRdHWZd5jNkaWbbawHnanNqDA/rK/bTbKhi9mfg04BR/
 42gEZovbf827stFEuOEQHK0I5RyLk/YvwabkOy91YiAScuVaM76fYdyi/WqG1r7sek75
 QWrcW1149COUajyIFPvtQiv4205Omm8tARZOJ1cpGkAkEAwIYoLWeXq15ON7owWyy6KE
 mb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797114071; x=1797718871;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Il/9CIDWh0DrcTbaV2gKSQWnuFGNmtXoO9SvMtyghhc=;
 b=lFNpuv1sIcytT++7gPfFIWTm9vriU7CBzIYyEy8DoTaPo8tH0IKpxUMs7pY/cSF2Vk
 i7akw5yx58lnjPz9ww020MN0YJq2BStQlkaYGgZ+hBSIiXWcLShoOebQEuAh/jJ86YXR
 ltoPIciJGdot/hLEuLLRMkGLQQ+UpogGwWC6XTYNXy3RCfMG7kjfuFgiZ6y/p4v9hkSM
 IAGAIUUQoIS/0PTfiL1rpvEfES0ZeaD6yYyyh8Wyn5cA+8PhiN1y5YBMJeJ0kJdH7aVr
 +GFtwir0uM2F3OMQj2j/h8hlSyj+G4eEHGyOR6mJ9P/lnHfXhuAtZMLkOKgRWCgCkZkM
 La5A==
X-Forwarded-Encrypted: i=1;
 AL+hErHLAG+ejtmT5vrCrxhcR1wQr7tPVuSb0X2C3zQW05JLascs6vTEf+t/mWm6u5LubxqKAH3YJ2FSTa2Z@nongnu.org
X-Gm-Message-State: AB4q+uF9Br/Ko5DgiIzG+gzBShPLhWXBmuq65GYMmVu3bemHuqdDs3BU
 vW9K37slOBQNrFEbgQaUMsWap0Nqa0QIOa+wtuKNDIiwLqOuSoJfxOgkPJnJ3xMl02E=
X-Gm-Gg: AZFdTZeLqzi7E+AUihqZDGMOojsIdXyofmQ5qeppGcpBHtOga9rp+Xb1bDEBWWULKnV
 O7XvWhfUNT0CxkVcBn79yEgU74VBDKwbOszNrggDcEF2Kvw0psrmWlUUPfM/A9R9t0bt5w93vOB
 2ZpNjH/J/RDr8qnPFQ0+yTu5gIFAzHzg0wV1j/SjhfQ3++0GsK6tKPPyyKuU2HLhIE6r1/116H7
 Sy2Qb2Cu7LHfhHTLESYHvxwKlovAKGVmhHsiTmAcun4heP5Tz3SRw0Xb101NRu6O2rvkegjf/Eq
 5vsT78p8PB2zwVFAjtShwzS2yxeP1zkJZqS9f+lXsl3C735bv4eda5ZuNcOIMjZi3AGdpZ3fTBg
 uK/CojOyioQtMeIQtj9xsuPxwguuk9OLt6jF7TgeiucH5VPV44F1pev+D0/IvLFUXHpAexdd8nn
 LMrWmGH1WVy+TKE6iGqjKUP03i0FRShlbN2UHNp2rbdVDp/SpyNn7Cx63C1qg2dCQJ+6Cozteib
 TaKU7eyJI2R0NW4gEZ9RkiKSetdLWp6FQylgMID9K8eQTPKOKrG8df4MeDbk20+TR7wH+YtfIHG
 9qG02jE3G55f0CQgSoyxjLDIPFEq08Y2h6zBmTU4x9q9rQqVMInDtQRm3SU9AocpDjiJw36yLcT
 /qjlLR+O9
X-Received: by 2002:a17:902:e951:b0:2ea:1079:e518 with SMTP id
 d9443c01a7336-2f49a98338bmr17745575ad.0.1797114071179; 
 Sat, 12 Dec 2026 14:21:11 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e23sm8212785ad.42.2026.12.12.14.21.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 14:21:10 -0800 (PST)
Message-ID: <cc9de874-ca94-4c4d-8447-37b2350dfbad@linaro.org>
Date: Sun, 13 Dec 2026 09:21:03 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/5] target/alpha: Determine tininess from the
 delivered result
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
 <20261209-alpha-fpcr-status-s-v5-3-84a97754bfa1@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-3-84a97754bfa1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62c.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 14:24, Matt Turner wrote:
> Alpha raises underflow only if the result it delivers is tiny.
> softfloat implements IEEE 754 tininess after rounding, which rounds as
> if the exponent range were unbounded. The two disagree about a result
> that rounds up to the smallest normal:
> 
>    0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024
> 
> The binade below DBL_MIN has a finer spacing than the denormals, so
> with an unbounded exponent the quotient rounds to a value below
> DBL_MIN and softfloat raises underflow. Alpha does not. glibc marks
> math/test-float32x-float64-div as XFAIL on Alpha because of this
> (glibc commit a32db99a38), and under qemu that test unexpectedly
> passes.
> 
> Drop underflow when the delivered result is normal. Only the S and T
> format add, sub, mul, div and cvtts helpers can underflow, so only
> they get the check.
> 
> A denormal operand is different. Unless DNZ is set it traps for
> software completion, and the kernel's math-emu computes the result.
> Since Linux commit b74843b38da8 ("alpha: determine tininess after
> rounding in the FP emulation") math-emu detects tininess after
> rounding, as softfloat does, so it raises underflow here:
> 
>    0x3.ffffffffffffcp-1024 / 0x1.fffffffffffffp-1 in FE_UPWARD
>      = 0x4p-1024, underflow
> 
> linux-user computes these results in the helper instead of trapping,
> so keep softfloat's underflow when a denormal operand was used. In
> system mode a denormal operand traps before the helper runs, or is
> flushed to zero if DNZ is set.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>

This is the kind of thing that should be fixed in fpu/.

We currently have

   float_tininess_before_rounding
   float_tininess_after_rounding

we need to add another for this behaviour.  Perhaps

   float_tininess_after_formatting

(or some such naming).  Update the code in partsN(uncanon_normal) to 
match.  Set ftz properly for system/user in alpha_cpu_initfn.  No need 
for extra tests here in fpu_helper.c.


r~

