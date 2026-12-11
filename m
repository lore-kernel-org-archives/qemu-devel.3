Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C02606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AhvXDwrz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc8tu-0003nx-Gg; Fri, 11 Dec 2026 17:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8tr-0003nZ-Sf
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:15:35 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8tn-0005mX-V7
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:15:34 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b8b7bc139fso508385a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797027330; x=1797632130; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iGicBFPXrTLOeFUwFy0HURXnFDbderxZc8hD27p8tn0=;
 b=AhvXDwrzRqfXwf51BpQpU4F5LXWBEmpbkkJ3hien7QEqDnX87epmzKyuKgV1tYD0Nu
 RMVxSRfY5Ev5Kths63vU87f3xd3H3dWWxvKaa3N3Shemqx8NHmF4j2NKeVV/QP/u+qsV
 t4uHB36bGqMIvgOO1zfRIATpte4S2RSMOhoxb+0EhwB3xNQ21dStebkYI860CUcbTyPE
 6cufmHSk/E0cgUjQs7i8ITO8GW8Bg8EjzYSnyP8SShcAr3pkgk5yWe9+azbC+aHUjHoO
 eYBiz6ihiMvc2jBJvLTGdF4url26CCemWqzbh8oFlrAVB4+V3DkWjvAp8LSqDCjidbQg
 Bl/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797027330; x=1797632130;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iGicBFPXrTLOeFUwFy0HURXnFDbderxZc8hD27p8tn0=;
 b=wjFnvtFtDdJb01eac+/5wyOnRNqALR8MJ5Xhwkbw1VRhhBcRnfdx152ELta7yy1FH1
 VukFINZn6wa650vWAjnpU7/Uy/9Djvg6wXifOcusXe625LxT/JCv0af2TLNOibfz3Px2
 o5+KBdSzoJBvvyR09qKrZZwZi8n21jCoX5n4R+kFqsFEf/eldh8TpVkbFUzFZJ4QX+jD
 SKXEBxjs50eNv+2Rkl+Nv9fNGFbGan+EgoZlGNBnTgRI0eA3zVYA1X8RKbovdGqbNa/y
 GZEw2HGdp2ULi3ZNrVFhh/sxRNmLl6eAKuWQgnsL45WpAmkv/yxezuS7idx1rw1w3GNV
 V9GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF9a6Yl/5PwK2CTFc5StgGvw3mwd9Qlro6A+2GkHtn6BoiFAEmmpTs2GeqvnJB5h5JUFrUEQozQR3x+@nongnu.org
X-Gm-Message-State: AB4q+uExBaiVGRZuW09iADRX9agVVubxgAfY4kpFiEtb8mwju6L4Jz2S
 Qr0mhrpf9Ln8O7JPGu92AjFcfdhTSp0272FnWlT4tc+Wwue0HSh56+zT8hgOU1Za0zM=
X-Gm-Gg: AZFdTZeAdL4y9m+ft1vlZ+Goe322LZe7pWugWkkggbN7kD0NYr293fGgB66sY+L6oE1
 0WJesHdRco8G/7XZbSpQMH74peC0+vum0Ws07Q9GF9WAFRp1TUyDgbLH8vV36hj5fV7Khkf87re
 aM/mHo43CustpH8PIKBHqDr7lPTiCWtU+bnpprbNm1tCm+XTE1Flf/OG2fEiZ11oq75Iqm4eXiM
 8bSWDLHeH1bRv2TtaAEkjlc9YA+1foE8/wRugjuBs0GdKJYR5Pd88oZw5Gce25sgVUoUb0JePJ8
 aqy0JO+GK7WpiVS2wptTvqyKjsTEt0C5hf6bjGeOpOl0x0wYiR9NJeRFAqFWV136jWRBNXhzcXM
 ZlgVlQVazutiLiJMe7sKsay0N8ajDH0kp1kJVdLHsaOp8twyqixo0n5RQ89cXsBT7WWR2+gAdS4
 hxscGQ6MDip+HogEkrBnZAhNOpmyCPT3RMOMBd7wRWphXxRkm2rjjnXH3P0Kd8stpX2tkv8TcJg
 MsWn53jlX1Dr/j2AOBDTSGpmGLEbQynMfy3SpWCrTfCklkqeRYbudgUemHdAsz+aTfNKOMuy6tt
 oARXA79o3AlX6/ZO9ni1blrwHOIi53GhAFbrixY7aYTYcBPewUBRmPOwhC5dcv3rAmiQ0RaIjJR
 TlNpHP4Zx
X-Received: by 2002:a17:90b:52cd:b0:3b3:7759:d2da with SMTP id
 98e67ed59e1d1-3b8e03e65a2mr28620a91.5.1797027329759; 
 Fri, 11 Dec 2026 14:15:29 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf08f04asm5387886a91.12.2026.12.11.14.15.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:15:29 -0800 (PST)
Message-ID: <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
Date: Sat, 12 Dec 2026 09:15:23 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not
 implemented
To: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org
References: <20261207173529.4422-1-root@wjsota.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207173529.4422-1-root@wjsota.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1035.google.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 04:35, Solomon Tan wrote:
> According to the Arm A-profile A64 Instruction Set Architecture,
> the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> neither FEAT_SVE2 nor FEAT_SME is implemented.
> 
> The feature test for these two became aa64_sme_or_sve when
> DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> still use aa64_sme_or_sve2.
> 
> Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> Signed-off-by: Solomon Tan<root@wjsota.com>
> ---
>   target/arm/tcg/translate-sve.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)

Oops,

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

