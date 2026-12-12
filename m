Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E518606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mRtcG0e2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcVbp-00081q-HD; Sat, 12 Dec 2026 17:30:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVbY-0007xI-Cx
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:30:13 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVbW-0005jz-LK
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:30:12 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so915467a91.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 14:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797114609; x=1797719409; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JB6iNqyiWkoaYcl7vWMgla6ET8Y0eUEA9K6n2/O+mcE=;
 b=mRtcG0e2Bk/y39MEgh95OInUT7+yh1fvACGduvDmwN6V9a3gIs0AmXDriGZzRwlpOA
 U3ZeYET3gHObn8eO11ViH1gC1gpuXSjpm6Ey0f7YiRuvZnAZp/Nt6Q5Tn3XJ4bxWD8VT
 Z3qsRFxB1oQaN9ZF6MDvLqBfjq1bswVRE9K06hDXnd4a7mxihQDxtnG0kLqpRQlLRmZO
 xtKRZVgWmrJk2mwDlSjknvgpV7r7vYJgnJufYo57Iw+v/JMmIk/BuAymQg9XCiQsGLTW
 YiwzZomVUJ/lweODTkEgUJXPV7iBHs5Gn4ebgL6r2q+IfmD652B0YDqjATKW1lKLreA7
 07Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797114609; x=1797719409;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JB6iNqyiWkoaYcl7vWMgla6ET8Y0eUEA9K6n2/O+mcE=;
 b=RVldAVMVZ8bKq7uvX547A9E0UKuk8U9e2AFgsvOhbx+15WSm4gqBtiC7SXOH2W9M7t
 RnSS5zhnc7GDaz3zusaZO1m5jv5qPth5Z71jhC6CJD2LTMUTug4BjIAMSRTV4jhxk2Cq
 YaEJYzztFRoHonU/H2humqKLBjk//qlykwRrHr+zdOf2xYxl8B6zaDstUxCIb8A9r0G5
 w8zyExE4fMcspxR0f1DZ8fHY7v7Zdp+1qo1ajPPUjzXwUUzR2GgglZFgzdwoHEghbF0n
 79Lj7TafM49FwFHoHgSXMuTHWgaojvaJq6e6dLNN26pGwCM2zuEslfsFto/naTbNHaxm
 A/Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErFiP+R85QlpmC6VvQOJHDdhe3xMwyZ6aEaBQPVMIoFGTB0s1sP18EjWMzZcSTh6UFneGOdSoWDWl5Xs@nongnu.org
X-Gm-Message-State: AB4q+uFrCKPBZ07XDC+YgvTph5NFy1LCAUMKFQ8IxqzJ7pA3NznJ1f1v
 vzVyCww/Iw8KcGKxnsmvVk6leJb7ifGV+uhFADSYCKtAUn25IRQQ7/Hih+Exf09pyao=
X-Gm-Gg: AZFdTZeaib1yJZfvk2yWbRoMDi9BXiisMMEeZ/oQEesqgDZPPvbciMi4T020ji3Zvv2
 2fED3bqfLPYedJnLQKpZ2F+Wzbc7GGPjKoQQj007fXb9xJ7Oi7J+k8dzC90j+c9ono3MzHQBp21
 5XFZrtC1a8sivzfpO8G/Sdo1R4GApyJBTQ7zijebjQU8/pTTIxpHo47Mv2XQpRTAYDoBsnHmgLy
 VAsg6k3/RKG29XMFx8yhw6JxxwdThZq5p+Q2BSEZFolucdisr0HrF4Uvrq8RgeBtOA3r3ua8kBY
 eHBCyvnMQsfb2mqtSnhhEBXPf7k/mIWc4Rbz00shq5+/o8lalq/7HL7ZohbEZkjGU4xa/lemR8y
 vL1R87GtCl0rCCLfs5OlMnixNRRaUs/VUrjyp4fH4/4cPvJBqDXfPWr+EyEYimDmrdaAgJjGLRJ
 Om9+04uL2vVuoXREx013ZqZ1EEYg4ISlDGvXtjPTbpM4Oy6IGVECTenLraJSw/y1fe9SyQqNJH4
 hEsQ9A11GmzNTngSVEkqsz5p/N83Z6KltljJZKsT1IX0rAC/RIrEf4iluan0txlD4/oe9ctreDK
 GU8dqz8NOYLA05ys+ulYHEx5xaWJ2K7au2AL9avvJ34kjX8VptrCSHxQ52EACfmulqn0liv8OxN
 e4BBTSLkqRognL2MUPkLkR/waWkYt8A==
X-Received: by 2002:a17:90b:268f:b0:3b4:22d:e066 with SMTP id
 98e67ed59e1d1-3b8e03f7823mr1948287a91.5.1797114608920; 
 Sat, 12 Dec 2026 14:30:08 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b92b9a82sm5914751a91.1.2026.12.12.14.30.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 14:30:08 -0800 (PST)
Message-ID: <211a432d-350e-47f9-a371-cdfb7c388c82@linaro.org>
Date: Sun, 13 Dec 2026 09:30:02 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/5] target/alpha: Prefer the NaN in Fb when both
 operands are NaNs
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
 <20261209-alpha-fpcr-status-s-v5-5-84a97754bfa1@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-5-84a97754bfa1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1033.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 14:24, Matt Turner wrote:
> Section 4.7.10.4 of the Alpha Architecture Handbook says that when both
> operands are NaNs, the result is the one in Fb, whether it is a QNaN or
> an SNaN. Commit 8403a5015c kept x87 propagation, which picks the larger
> significand, and left a TODO about it.
> 
> On an AlphaServer ES47 (EV7) running Linux 7.4-rc1, ADDT, SUBT, MULT
> and DIVT with /SU, ADDT/SUI, and ADDS and MULS with /SU all return the
> NaN in Fb, for every pairing of a positive and a negative QNaN and SNaN
> with different payloads. qemu-alpha now matches the hardware in all of
> these cases and with a single NaN operand; 35 of the 140 differed
> before.
> 
> float_madds.ref was generated from QEMU and encodes the x87 choice in
> the NaN results of glibc's fmaf, which computes in T format. Regenerate
> it. It now matches the output of the same binary on the ES47.
> 
> Signed-off-by: Matt Turner<mattst88@gmail.com>
> ---
>   target/alpha/cpu.c              |  9 +++----
>   tests/tcg/alpha/float_madds.ref | 56 ++++++++++++++++++++---------------------
>   2 files changed, 32 insertions(+), 33 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

