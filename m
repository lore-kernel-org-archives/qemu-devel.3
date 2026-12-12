Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35293606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A+QASrSg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcVA9-0001pU-MI; Sat, 12 Dec 2026 17:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVA8-0001p8-G5
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:01:52 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVA6-0007PA-Hy
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:01:52 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso1432255b3a.2
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 14:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797112909; x=1797717709; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ufuIzxdRElEjlPXA3BqHAhDQ2y/2BHS0QnKk+rWMe54=;
 b=A+QASrSgbjr67SVDZz2XUoUVuOwHerbEzhHU/m2gXBQSWUpYxPrRwoo8TXc3C5EHRk
 dy5zqwLEUxI/xgu2FPNSutrVrEUuIegYPmJ5moxuzAk39kZgVXIi7hScpjIuhjeaI7d3
 ybI1U8u5TYRYDOQga1AghLhAH73COwCtZ/KmT5DQDvHCzeOEULU4nVrpBbN8dKsykJUo
 CgIwraEd7oRyZG6rJx4EPGraNbDBnDcLT71iMtNvJxn7v/FcuZr4vXboSIBHau5NTgJp
 +r3urQrPs6Wo6UhfF3iScpLey2+CQOQVgcJwXtYYyY9Wur71YKQT8sQUwgWbFGNKCpgm
 A71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797112909; x=1797717709;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ufuIzxdRElEjlPXA3BqHAhDQ2y/2BHS0QnKk+rWMe54=;
 b=mPqQAat2LbHdPmzKP57dUnxbzc0YCtNJSS37sb/KeFW1/hP/EIQ9sAoyXGzAX7din+
 A9qtFN2lQ4H39fLmEnlIUuxpiD8lwZ/uchHN9cpaXGiTt7lxssrPc49QQZlQDcRLVqQK
 ooZ67G6Lqn2PN0Gq3tk4gPKvkp5d2q421rIJZVnF2lTb77JcSWRLntdwL14iwZ9iWsdF
 /PYQKRTnsVRLgDmmtGLUvggdwCeuDKN/9qZNi7Clsq/w0MXufZHy+Pa96GjquOgIXGJC
 FBzyOZpXDx3/bZPCmldYKwOVafIx6A/oAGWP/CPWJTYDAuqFLY/Op/s6bvgklA0ncLIl
 KMow==
X-Forwarded-Encrypted: i=1;
 AL+hErH1anlCZGSNr8LKkoewUwHybCstmLTE5KblursHqn1366Eecl8ljk7gdkcja+jDXJD94INS1Ap36Cc1@nongnu.org
X-Gm-Message-State: AB4q+uEghtwKVivTz4hy1R6ps0lfA8ZLzNbzQNa7Oo3GAMei+kDu9Wpz
 fxACsWuIr973X3ATnhFPAlA0wp6zdvYtilXcsgpHgDLTvQRYr5XIR5vIvc8zEzom97M=
X-Gm-Gg: AZFdTZfQ2l1pxEDQ6WaZ1VEuxPryqUsB5nBM772nTfgBeIrwn/LxZu4mcGeQD0hGye4
 x6bI1m9z9R683A+vbOda7Cut6KnVjCI8LrOpvF9LpdUyrZNEUT8OOp3Fh+hL8Rz13g03CkVkpbM
 F3ycmGMSGXktMDF8CiNUvLwyjHFG2R0J3aNHD0nzzYCRZGhY66eS2xpL9LP8qxwTo2u7UyruHo4
 8QdigVY7VkHg+D4FKfJHY2Q2hPeXi3tqb7r8P7qA2DRbsC3c+udVUU8leMo0/wG5+e9k7P95vSZ
 xQs8TUQkHTURUytB8QYjjlUGVRyEmNmLQexnlnKHj8FtRLvP8txqWeTWfjr6Dy7fhQQDoSn3w2s
 G2su3nlRyoJNLYmnl3IfAUi3kgnmGP3FhWsE0OBMFDw6yDOo95IF9DvwJ+SX5qHVnK/0+93s747
 gKuXi/rDdSlVdJL9SrVhtHaYHa7NLDZ84A+MxYu3zyZBb9g1BvFl6oNcayJzqi3lN5PblEy2zai
 h8Hg4fm3vnzAMNJMnxAS4hUZN04X2uyuN3afkhS5/a3B0MWigylmwFMJC61S3aT1Be77J5bWtcP
 8OYz1nfLdeKHMCSCthk1BhkoRLu3WspLdUE0IetEQZr1a8l5tY9ZrCmmH046l0clTeZ9TsiFPnr
 Qpy85PGxspc4lc9lq/aA/OKIv0HDwKw==
X-Received: by 2002:a05:6a00:4091:b0:8e2:37b3:cb5 with SMTP id
 d2e1a72fcca58-8e9812788bfmr2120500b3a.4.1797112908715; 
 Sat, 12 Dec 2026 14:01:48 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4564ac99sm658669b3a.48.2026.12.12.14.01.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 14:01:48 -0800 (PST)
Message-ID: <2ba23f94-6288-40db-86c9-7c983c803f55@linaro.org>
Date: Sun, 13 Dec 2026 09:01:41 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/5] target/alpha: Report integer overflow as invalid
 in linux-user
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
 <20261209-alpha-fpcr-status-s-v5-2-84a97754bfa1@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-2-84a97754bfa1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42f.google.com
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
> A CVTTQ whose result overflows sets IOV and INE in the FPCR. With /V
> the IOV traps, and with /S the kernel completes the instruction in
> software. Its emulation reports the overflow as an invalid operation,
> so on hardware the program sees FE_INVALID. For example, (int64_t)0x1p63
> compiled with gcc -mieee is a CVTTQ/SVC and raises FE_INVALID.
> 
> linux-user stands in for the kernel here, but it records the IOV
> unchanged. glibc maps that to no FE_* flag, so the program sees no
> exception.
> 
> When an IOV traps for software completion in linux-user, report INV as
> the kernel does. Since Linux v7.3 the kernel also drops the INE that
> the hardware recorded alongside the IOV, because its emulation does not
> raise it (commit bcfe3187412e, "alpha: don't leak hardware-fabricated
> FP exception bits to user space"), so drop it too. The IOV itself stays
> in the FPCR, as it does on hardware. CVTQL/SV takes the same path, and
> the kernel reports its overflow as invalid too; on the ES47 it reads
> back IOV and INV, as it now does under qemu. System mode is unchanged,
> since there the guest kernel does the completion.
> 
> Update the float_convd and float_convs reference files, whose
> out-of-range integer conversions now report INVALID. Both files now
> match the output of the same binaries on an AlphaServer ES47 (EV7)
> running Linux 7.4-rc1.
> 
> tests/tcg/alpha/test-cvttq expected IOV and INE for an overflowing
> CVTTQ/SVIC, the bits the hardware records before the trap. On the
> ES47 the program reads back IOV and INV, which is what it gets now.
> Update its expectations.
> 
> Signed-off-by: Matt Turner<mattst88@gmail.com>
> ---
>   target/alpha/fpu_helper.c       |  11 ++
>   tests/tcg/alpha/float_convd.ref | 256 ++++++++++++++++++++--------------------
>   tests/tcg/alpha/float_convs.ref | 160 ++++++++++++-------------
>   tests/tcg/alpha/test-cvttq.c    |   6 +-
>   4 files changed, 222 insertions(+), 211 deletions(-)

Feh.  Stupid broken hardware.

Acked-by: Richard Henderson <richard.henderson@linaro.org>

r~

