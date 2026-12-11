Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88178606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YspBHZut
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc9FQ-0008S4-DD; Fri, 11 Dec 2026 17:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9FM-0008QF-Uw
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:37:49 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9FL-0003ME-4a
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:37:48 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f47a869962so6051055ad.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797028665; x=1797633465; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PL6sOTeRMINc1O6zjvNatIE+mUs+g1faCu4Vhg54e7c=;
 b=YspBHZut8r1qwX8L7/zoBISOL9MKoN8HcxD005/hUKCY2nknDFVSY8S0VRI9osvrtU
 8AW1oL07dzbrNcQ5V/koLFqutzLhWLZ3GEGDd5WJ9YFOJG5q6ONh7wiyvEUQ1dFnBZGA
 XcNNlt0frQJNFq5MzX0tJkjifB4lsNm5TcqdFwfmfnl0Qy6e9WXbA9wVXul7CWTLC8ZR
 li+BYzqs3A2ABAZvmQ5Sf1Xj/3fkvTs3QqYLbtDFcWwhA6BJED3BLqenF6+y1aDYHUct
 Wjw7URIqC1jl12guzPUJ8ys7goiXlcQERYp6wT8fFkqyPvztzFgpHdb8UBEa/0E4gpx/
 jsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028665; x=1797633465;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PL6sOTeRMINc1O6zjvNatIE+mUs+g1faCu4Vhg54e7c=;
 b=m2xu58LMBpyp+RNn2x/57PNFu5LYzMXlqw/Lzg6ScOeEuSUEYatl0FTMSdUPOYgQer
 TFr8idyU8v3Y1F59qN9ho0Eg24doTTAdaHrk9WNr3yphQCHs44OWEQ6XKXJ1sZUdFJok
 1F+TXbuYuSB+cR8T7omXchOYrbG/rJsmU2AlNel9oeRIS8XAvkNHo2AWF2RByJ4fMnPA
 LgdRwVYF1vC0R+VX1heTkMphJV/Hbj/9lEJAqtMxRmD9pqglUAV21bbzceu0UUqInNeT
 ftvETiuDurmIg6JSRFlpMhglGOLjpgV8bbr3qZsViNqgYyxN5I7vf07IiV1+RB0R7XWM
 pN4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEEr+hMANQZReZtusrH1AXD+Kx8PBo9Nxv3bSSHt5vJtOnEHR+9xCeGN1I+3LILuv5KnWLcM2krvInF@nongnu.org
X-Gm-Message-State: AB4q+uH6jQNfV9JDLww4SUTQKDmPlrGuN/0vQ4QY9gT0NjExRE1MJYMv
 NEvS6wxwgnZbaqDztxwwS7O4GE6hCfX8n17zLMN7mKLaiYJYrNqMjyPmagSLsB0R30WJegcwcHN
 WV8qm
X-Gm-Gg: AZFdTZdX4A1tcW43hXuz3FB3Mi5lQA6hKQbxN4j2ozpKWYetwzoTROixpjqgvFqZIyq
 ac1N1C+TBwlORQpssZztlOCYkZ4Fg1961xxvgAAFXHfSfFGI3hn2k6LzN9sbp0GRo3VtTf76fxY
 IvjZ+HkYwkiuvA4igTsG8plYlPWs/GEmTf4qwnHORDb+/C3R8FCkKpx4MKvc/E1kdbpnOce86Fp
 BDWKBWR25K9f4imUCZhZ5LkuSvlOqOUv0GBfemms+6LnliJbtZVevKlbikFwjgNetmi1zdRhkSz
 NPkeTiAyEqahfzHR8vhlt+doaTxCy8QFtv65K0QzP+BqpyVV/KrAK5EzIhsRTFHxTbjZypzGbNq
 E4h/+BXurhSR1h9nZZXMS85eUaQcTW31v2IN88skaxcRalz/wYBzhUhbdd5tlgI/c76jg4q/AZ7
 QZCPwTI7OGax887rowcuskwkxLEx3Ee1GwNs1u0cNak7U5RPldSfKzcy8yYA2TRFORtUU6opzd4
 eMo7EmsJIqokFDEYGjRsxAIXLwAbhpRXAYU0M4voBKSKgELHMvLZsaGUH8O2Jxqn3mfy590OHHI
 xPmvXrvS/xjD+T2vKcCUBTQEQHEXO28Ulw3gL+4z2nywXA3zX4kgsBghQ9Tw2t3cSuCC153gq8x
 U1CHPxlIG
X-Received: by 2002:a17:903:46cd:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f47b589fdamr38635675ad.1.1797028664651; 
 Fri, 11 Dec 2026 14:37:44 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d990f5dsm26657755ad.36.2026.12.11.14.37.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:37:43 -0800 (PST)
Message-ID: <26fa735a-c930-4ccf-81f1-f0e54ad6180e@linaro.org>
Date: Sat, 12 Dec 2026 09:37:38 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/alpha: Report the FEN fault at the faulting
 instruction
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org
References: <20261209051038.E97B4C92FC@bambi.snowrabbit.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209051038.E97B4C92FC@bambi.snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x635.google.com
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

On 12/9/26 16:10, Showta Ishizaki wrote:
> A floating-point disabled trap is a fault, and the PC saved for it must
> be that of the instruction that caused it, so that the instruction is
> executed again once the OS has enabled the FPU (Alpha Architecture
> Reference Manual, 4th ed., 19.4.2).  raise_fen used gen_excp(), which
> saves the address of the next instruction, as is right for OPCDEC.
> 
> NetBSD loads the FPU state lazily on a FEN fault, so the first
> floating-point instruction after a context switch was skipped.  Under
> -smp 4, sshd now and then failed to start, rejecting LoginGraceTime in
> sshd_config as an invalid time value, and FP results in user programs
> were wrong.
> 
> Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
> Signed-off-by: Showta Ishizaki<zakinko@snowrabbit.org>
> ---
> I tested this on NetBSD/alpha 11.1 under clipper with -smp 4, on
> current master (1774f22). Six copies of a small static program that
> loads a pattern into f0-f30, spins, and stores them back saw 455
> mismatches without the patch, every one in f0, and none with it.
> Four parallel awk loops summing a series gave the right result in
> every run with the patch; without it one awk never finished.
> 
>   target/alpha/translate.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

