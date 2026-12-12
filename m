Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9711B606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WjXd9PBO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcVaX-0007au-Ju; Sat, 12 Dec 2026 17:29:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVaV-0007aU-58
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:29:07 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcVaT-0004n3-9F
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 17:29:06 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2efddf749e5so7792985ad.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797114543; x=1797719343; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EgJVYhNPe40ja/VfIBsu6KK27qHJpBxc4Dra+xSdrAE=;
 b=WjXd9PBOhYD1Y9HTeO5M7R+sPanEcQsIRqp7ObXHuhAQPKKrGjICSP/a8b/H1f2YvW
 jSOU1m0ZSYIYGuMjIUadjiKPAokU/60rDqksSCYaAyWb5Ag30aX2ja79LqBEwWCsaiFE
 rnymFbRxhkeEGo7bzLBJW54SItA/G+azPGQz5VXDwkIBDW4YLb9/13lSabPT/9dEdOle
 mechLzTDMa2SRPCzalzoJFMB4Q6rBMMYyuF0D4LzYD5sP/tcwCWrvZnWxqg3Y/laHp2o
 mogz514UN7qu/i0vB8X4iTZ25ojFnd06bxc1TVe6i+9E1TLq14gCbFAJhM6/vgDLl+Zc
 R2uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797114543; x=1797719343;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EgJVYhNPe40ja/VfIBsu6KK27qHJpBxc4Dra+xSdrAE=;
 b=BxUk4267uDatV1BcKwbiymfV/snmQ2Xf28fFCJRcVpO5AIeD4h8FNQwADV4NLAW9WR
 j4qch+hXyddIzF1Oh0ONoGn1oE17DP1LnnuTRmutlzGx16LoKLVG2adJ4b1QJdBBlQHr
 xg+BJB1mTamAtgjJ5OzwnIWefpiXyKURZKZrbVCC4Be9340Q04kLJzqP+QgSisr+bZFS
 1H0z3e1cgHSdoczhxVRIANRp8ckRbamv+X27paa/WHrvaD434ZErMKvhkJHTUoC+sWvE
 pUDLGvaDjblbzV7EpDbwu2S75Z7uSKSCM1guwwkeWmfurWZxii6LBBhpFptUQkDg44HN
 /TTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuTPkiBSjhj/LIHExEzHfPCLPklkTZoaLEmIZPG1OLqmqjHlzmS7iwJ5Le7s7z3xPihENfyvVSQdIo@nongnu.org
X-Gm-Message-State: AB4q+uFOqW6GNjYaIfPoUB2W51uRL1T1ZqD6XkUcvhodq2W8mrxm7X0D
 GETiJcx0yBBEDi5wkR2QXy2i/Ek846PU9C/CZbdUtV16OWt3qz9toQhih5chj9oOucc=
X-Gm-Gg: AZFdTZf459J9mNBm1R/kBzzAR0unF6p/as7hHlH40nRDZrWbJYP/WPxo6IqOlV5cxzM
 mQqfsz2+rXaoaqHJ+hCh1VHjLxFuGP62uXVyWfFAziGxht9BiuZb+TsD2xdeeydQnMS+eDK+y97
 t5EXg8GRCJL02XUF6poH2F3JAnfoRl1PDt3FEOFTpHH5sOlRFpkiHRAkIYZAqunyaPhXnOQsRu3
 AmpebZkB0un2UtuJ9r+iHAXF5eq7Jnulf6HfLPBaV1FNneJS0VjphGybWEZTXJypXWmSYPWe89u
 ObC+Hdu7xpJO9l/Y4YVT52puqO5petoh2vylaxA50gaWeMwJtikXO5RtjVsgzphsgsd1/fmtJOd
 0XrjPqBogJWwm1dr/yvrbqJEjm4Jy9RX2kBkgAGDn6FmVoFrp6Dgkr7tBoPJyTHHYvvIi9OVkRu
 5JjgUbuY3QjyozIAT/7naFAnXCR0UfbyuXR24WgGJCL5wWwLQ7uOOYaDqGuPmWh2Wv4dL29ezNV
 JQTzu1P/QEjDalM2A9AeLs6ZYZKUoEGtThLi8uPwwxm6mzLzB1VLJJFopw3dl6QCBmAl1ht2KQx
 fo/4ov008BzbbHHmbvQDDkVOvJeJxavMYtQv5CigP8pm5VjRiym8p2vcdbJ/64CTG+C2eCSEQ6X
 lZ8QUiBna
X-Received: by 2002:a17:903:390f:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f49ad05c56mr18890465ad.42.1797114543392; 
 Sat, 12 Dec 2026 14:29:03 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307896esm8315745ad.17.2026.12.12.14.29.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 14:29:02 -0800 (PST)
Message-ID: <45cbb06a-a784-4e73-8f1b-4bd1f026466c@linaro.org>
Date: Sun, 13 Dec 2026 09:28:57 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/5] target/alpha: Flush tiny results to zero after
 rounding
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
 <20261209-alpha-fpcr-status-s-v5-4-84a97754bfa1@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-4-84a97754bfa1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62e.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 14:24, Matt Turner wrote:
> diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
> index fd099c8e70..25f2687695 100644
> --- a/target/alpha/cpu.c
> +++ b/target/alpha/cpu.c
> @@ -220,13 +220,6 @@ static void alpha_cpu_initfn(Object *obj)
>       set_float_2nan_prop_rule(float_2nan_prop_x87, &env->fp_status);
>       /* Default NaN: sign bit clear, msb frac bit set */
>       set_float_default_nan_pattern(0b01000000, &env->fp_status);
> -    /*
> -     * TODO: this is incorrect. The Alpha Architecture Handbook version 4
> -     * section 4.7.7.11 says that we flush to zero for underflow cases, so
> -     * this should be float_ftz_after_rounding to match the
> -     * tininess_after_rounding (which is specified in section 4.7.5).
> -     */
> -    set_float_ftz_detection(float_ftz_before_rounding, &env->fp_status);

There has to be *some* setting here, because it's going to be consumed. 
A missing setting implies this has been forgotten.

> +    /* Flush tiny results of the current insn to zero, set by setflushzero. */
> +    uint8_t insn_flush_to_zero;
>   
>       /* Mask of PALmode, Processor State et al.  Most of this gets copied
>          into the TranslatorBlock flags and controls code generation.  */
> diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
> index 814dff2b53..360acb2733 100644
> --- a/target/alpha/fpu_helper.c
> +++ b/target/alpha/fpu_helper.c
> @@ -32,7 +32,7 @@ void HELPER(setroundmode)(CPUAlphaState *env, uint32_t val)
>   
>   void HELPER(setflushzero)(CPUAlphaState *env, uint32_t val)
>   {
> -    set_flush_to_zero(val, &FP_STATUS);
> +    env->insn_flush_to_zero = val;
>   }

I don't think you need this.

I think all you need is to check float_flag_output_denormal_flushed to 
force -0 to +0.


r~

