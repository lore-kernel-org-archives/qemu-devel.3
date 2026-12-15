Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF26606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Lfn82Dzy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQWp-0004BI-FN; Tue, 15 Dec 2026 06:17:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQWn-00049t-M1
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:17:05 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQWl-0008Fx-Mf
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:17:05 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so267887a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797333421; x=1797938221; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=J2ItixZTZ9rwcDsTpyXRLt4uHUPdkWyZTnIlMoXk29I=;
 b=Lfn82Dzy7YeuLek+dVfKvlbfFRVIbU224HN3Aon05QP9KKmwZCKeBgpX9eLVgCCbrU
 dOXh5WWHp9+Kca9lwlvUUEvW4Nq3MNRgA5hGZZjEl6Q0pKuPWGgUJsOo5Ied6eiQaYR+
 ioDt/JZOVhxAFplWne7C6S/poenyW657zAgcm2MRkZdb41HE/Di+DADRiS5iMISdq2U+
 DRvvvN7Kstpxq0FSr9VIlcvOKaZgvTjy5GY1cO/RniYtgeLt+8jy1Yxbbv1X9IYVrieH
 xhS6INpGRkIi4ij/yMJNUXwUWucHgI8XoUrMyuzBm6cr5seTDo92zfSa21AGGt11J4Tx
 E3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333421; x=1797938221;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2ItixZTZ9rwcDsTpyXRLt4uHUPdkWyZTnIlMoXk29I=;
 b=ffv4meuwpaBIqPnvGtZk8gOlySsJ4fbrkhU9mr11/D+UHRxcUoqCkXFh8AYmjvR2Kn
 46Htn1BUAy3GTeMMtdPFB5YgNdDZlyUVaojTDO9oePnPkOFgBbyn4iFYJdl+B84pJzAA
 GjFjAsajSgsFgOudp+3eD/oDcwx/3wEt/cmu+oSH9KIPUNFobjd0EdBVQgObAuFHl9I4
 seUD3x16m+lnlS1r3gFsrR3y+p1vgpZ67PDYDVV4m1kiIx8QwpojXvbmuTg9z9+5HKXq
 T7V7CGM2aMxOA3PqK6iRvnz8iKmJuMpDx+ll92YfUrqdWyX75qTWdl/G+fvcNNYwcaXO
 tM6g==
X-Forwarded-Encrypted: i=1;
 AL+hErFn27Z6lxzcVTERnbhkGMd3qmrbPilzxsmetkz4I2zxw1H2AULwdAIp4r2+mb2QNOQKjzLnu0fy/yEx@nongnu.org
X-Gm-Message-State: AB4q+uHlOmbslTICgjxFY5Jck3picMcFSKdUq0wqlmzbDkr7b8k4f8cX
 UsH4t88mVXoKSRqzQfjIHDWij8HRs7tQjE6Ef418GIILEvQRoh4gOIepyeDoxpqxj/s=
X-Gm-Gg: AZFdTZf7RZuoJKEsuWPOzfy/oT+3dOiG66yko7bqe5Osing+Qkw6GpZAbm3g6Fb1ynu
 3ItE6vR9aPwqJJ5rabcQaynij7kBd4PmMd/ru5VPdHcYyfLv0X2hQHMwOBVyd1bX2Qajkncu0iO
 1Q+3Wpk/aOQqfe5aGJQrL3fVvtEWsBHxZ6pPABdd259YMFzWjyG3aVhmg8GdgV5+EGXyKiPZrp3
 C/sZiw0A/UE6DjOV9xL51YsCkWjQiLqNL2DxqAyt1gW+3xEe4GvJS0pC0eu/Qft/3NRK0mWUUyy
 /PCnqcLAU/bjWIbtWO9+Sipe7AuB4sMJRuN3BcBUFv1hO43kXrcDFGulgt431uHYHUqrg1IOmZv
 dJSFt8FFZDNp3WelEP0uBb41TfuLjLvEeotIsTNS/BghfRsae/7i4ul+P7HXdR1RsCFoefxLrBK
 bRGK6vCJm15NGUrS/inl4w1cauwU4Yg6GkD8GukhPEfKbElEOREDSGODYGG80KF+yiHCXcYDB0A
 5cxaWt+LsLOnBR38I9/040PnlcAyXuXU9IIefXzKpvHX2MSpLxzDIZKsFvFqJqPeFTgc0ZSch31
 3n4ZE9DR+piB3wtlTYG1NEr3t3qT1jhBjYMlK/Bx2EBzSR6ao076K+7LdU0Ivi7XL6EZ+9krczk
 GlWli9ltKdG3NGSSwPQ==
X-Received: by 2002:a17:90b:1c83:b0:3b0:ac2c:1619 with SMTP id
 98e67ed59e1d1-3b931b29e7fmr1744383a91.39.1797333421411; 
 Tue, 15 Dec 2026 03:17:01 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a0b9a42sm1720379b3a.34.2026.12.15.03.16.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:17:01 -0800 (PST)
Message-ID: <a0ef355a-3d45-4806-a3ac-e6b5f2be261a@linaro.org>
Date: Tue, 15 Dec 2026 22:16:54 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/9] fpu: Add float_tininess_after_formatting
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-4-01a5c85b22b9@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-4-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1032.google.com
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

On 12/15/26 15:36, Matt Turner wrote:
> Alpha detects underflow from the result it delivers in the destination
> format: a result is tiny only if it is not normal. IEEE 754 tininess
> after rounding instead rounds as if the exponent range were unbounded.
> The two disagree about a result that rounds up to the smallest normal,
> such as
> 
>    0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024
> 
> which is tiny after rounding but not after formatting.
> 
> Add float_tininess_after_formatting, which decides tininess from the
> rounded, denormalized result in partsN(uncanon_normal). With
> flush_to_zero and float_ftz_after_rounding, only a result delivered
> below the smallest normal is flushed.
> 
> floatx80 keeps treating anything but before rounding as after rounding.
> No target that uses floatx80 needs the new mode.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>   fpu/softfloat-parts.c.inc      | 7 ++++++-
>   fpu/softfloat-specialize.c.inc | 5 +++++
>   include/fpu/softfloat-types.h  | 8 ++++++++
>   3 files changed, 19 insertions(+), 1 deletion(-)
> 
> diff --git a/fpu/softfloat-parts.c.inc b/fpu/softfloat-parts.c.inc
> index deb712e092..a704a3a39b 100644
> --- a/fpu/softfloat-parts.c.inc
> +++ b/fpu/softfloat-parts.c.inc
> @@ -426,7 +426,7 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
>           bool has_pseudo_denormals = fmt->has_explicit_bit &&
>               (get_floatx80_behaviour(s) & floatx80_pseudo_denormal_valid);
>   
> -        if (!is_tiny) {
> +        if (!is_tiny && !get_tininess_after_formatting(s)) {
>               FloatPartsN discard;
>               is_tiny = !fracN(addi)(&discard, p, inc);
>           }
> @@ -463,6 +463,11 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
>               p->frac_lo &= ~round_mask;
>           }
>   
> +        if (get_tininess_after_formatting(s)) {
> +            /* Tiny unless rounding produced a normal number. */
> +            is_tiny = !(p->frac_hi & DECOMPOSED_IMPLICIT_BIT);
> +        }
> +
>           exp = (p->frac_hi & DECOMPOSED_IMPLICIT_BIT) && !has_pseudo_denormals;
>           fracN(shr)(p, frac_shift);
>   
> diff --git a/fpu/softfloat-specialize.c.inc b/fpu/softfloat-specialize.c.inc
> index 916a390f21..bbb35f847d 100644
> --- a/fpu/softfloat-specialize.c.inc
> +++ b/fpu/softfloat-specialize.c.inc
> @@ -84,6 +84,11 @@ static inline bool get_tininess_before_rounding(const float_status *status)
>       return status->tininess == float_tininess_before_rounding;
>   }
>   
> +static inline bool get_tininess_after_formatting(const float_status *status)
> +{
> +    return status->tininess == float_tininess_after_formatting;
> +}

I don't see the need for this function.  The one for before rounding is 
historical and simply hasn't been cleaned up.  Both can just use direct 
comparisons within the rounding function.

The code looks good otherwise.


r~

> +
>   static inline bool get_ftz_before_rounding(const float_status *status)
>   {
>       return status->ftz_before_rounding;
> diff --git a/include/fpu/softfloat-types.h b/include/fpu/softfloat-types.h
> index c63a92b0ac..63f882439a 100644
> --- a/include/fpu/softfloat-types.h
> +++ b/include/fpu/softfloat-types.h
> @@ -128,10 +128,18 @@ typedef uint8_t float8_e5m2;
>   
>   /*
>    * Software IEC/IEEE floating-point underflow tininess-detection mode.
> + *
> + * float_tininess_after_formatting considers a result tiny only if,
> + * rounded to the destination format, it is below the smallest normal
> + * number. After rounding instead rounds as if the exponent range were
> + * unbounded. The two differ for a result that rounds up to the smallest
> + * normal number.
> + * floatx80 treats float_tininess_after_formatting as after rounding.
>    */
>   typedef enum __attribute__((__packed__)) {
>       float_tininess_after_rounding,
>       float_tininess_before_rounding,
> +    float_tininess_after_formatting,
>   } FloatTininess;
>   
>   /*
> 


