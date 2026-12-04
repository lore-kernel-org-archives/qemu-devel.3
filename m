Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77122606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ooiXdf4t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZcA-0003vl-3u; Fri, 04 Dec 2026 15:10:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZc6-0003v2-Ns
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:10:38 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZc5-00011R-C8
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:10:38 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so10318555ad.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796415036; x=1797019836; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aLMzWuBkU1qFsTTgLJo1QQDDZpnMKpYN0tf7PAHYqIM=;
 b=ooiXdf4tIfCUyzAqMaImgnhybkg47y7OyMybCEP5FYmH6oXrCrIHyRCOJjs4yiEevx
 Hdh4dkJxA5jGKBeEJoannXw8vLE7lXpTrdDu2mCAasp6UzIaXDvF7RylkuzhPCimVarH
 EAOi239mXTDof2CUppnb2vd0FpTgP5yiOGpDlExeRlwccVHkrIldFEnUslL2EcvV8URI
 Yj0e66deBbot/u+jyksXwa/2l2xAk/VzxONXOLcr3gqq2uFqiImD1Gp0Xhps+0KQ4Fmq
 W5d8dEDwYLNyU8yPPT3kLZv7R+mKGh10C4xvge0aeJOUZOHRrFjCocQ3i098rmnbiPG6
 qeLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796415036; x=1797019836;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aLMzWuBkU1qFsTTgLJo1QQDDZpnMKpYN0tf7PAHYqIM=;
 b=wF9KH9SSr/xcvwpamdAzRoin/NTZXmnnTOlnYBgEgh/rfBA3mTgZVgjb1NwImdVwo3
 Z04/uEU5sGjv6b0ZcKMgWe3UpMrEwHS7B3k+aHDBO4sQgFfy28U8AyYSnI1nWwBOW2ZX
 pTsKXZNl0g8LYabFpZzVKwdwS8hPW0NXRIQywZuAV2eXN2FPO5yZerQ900XoCNzc2zfQ
 BHmj0EAgp41Xf5MneK2tk0qk+lylOZgE3iyvHNULaAMFwynyIRCQH6F01tzbWKJ2hxtB
 85n0e1ION2BxCULOD6Jf+A74mCJy3m0uKC+m72EmBbd95cxT4X/ALSYVZ9qx7bY5VyoK
 DGWQ==
X-Gm-Message-State: AB4q+uFxWEgHWDIIeZMh6A4xerNXS+ZshxdwQQJD4MH8WKGOSYViOAql
 sQs/dtgY008BZq6DOtqoK5F4gZM7cWUHTcTYRd164uVQE9u1x0xKs8WR74BFqRNEGCkScR7VDvI
 9+o7y
X-Gm-Gg: AZFdTZcl4URiqgUbGBs5w/9k61VpE+4ngH7+5RtU9zby/3tWl6wz2VbjOlA8yPKO9Qp
 0m3vrotoBvelPA5FgGwMuqzKwa3tL8+3ztGw6HvKXCmxqeOo3ZfKHFLWV9R2pfX7+d1mY+ZYbhZ
 U0Kew61q3za2XREKFFSRh78ZFvhDXI2yMZcdw7sN+nQHg5OHYoy3xqqgU86UDvwVZ2zKgDKjiyJ
 9N5KPyeIBkNnpjgqXb3UFHSxnQe5MvFyo1gZ/OoHHvmLWQbOW9CMAbn928XQ72LCSy9EYqrlAPi
 tIoFb2mOvnhJbx05UUg/YXA7tcy1FQHq5GOV0mAjlBHuxBeLV4ElUG0CQOHSo7Nvkg3d5JPw/ou
 BT8fx4oACNe4eHlrBq0fvs7RTjjzqUCPPiX2vZJyiy6BTNVm0yBeoUGOQFdw7C4iPpkJEyQX5wp
 oPJfrQzxx7l84eqzS2Sbrpe6Yh+eYdYjAriNohNPG++4VH5kZ308X0d/dQfQj5f3ohh7KopnXiJ
 qH4/FtO3uVyb93+HUisfX2i4QX59UAUtlll+k+/TGi+Zs5mcTlY4Mumk6G27aQ+/LoSRqvHT5Qw
 sEuOgtL8K+/CmOSKv/2gATVB996Z6oY3V6aTODwr1P3aHagV3S9PC8KtEUhK8LwYqxO5ow==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id
 d9443c01a7336-2f1ba19ef96mr25926205ad.62.1796415035403; 
 Fri, 04 Dec 2026 12:10:35 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b79427c8sm17977865ad.56.2026.12.04.12.10.34
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 12:10:34 -0800 (PST)
Message-ID: <dbbb9b07-9aac-428d-b16e-87a1e2dd9f53@linaro.org>
Date: Fri, 4 Dec 2026 12:10:33 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/arm: Move TLBI RIPAS2{, L}E1OS to
 tlbirange_reginfo[]
To: qemu-devel@nongnu.org
References: <20261204173325.2007500-1-boxzxd@gmail.com>
 <20261204173325.2007500-2-boxzxd@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261204173325.2007500-2-boxzxd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x633.google.com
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

On 12/4/26 09:33, Xudong Zhang wrote:
> TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS (and their nXS variants) are
> range-based TLB invalidation instructions defined by FEAT_TLBIRANGE,
> not FEAT_TLBIOS alone. Placing them in tlbios_reginfo[] exposed them
> on CPUs implementing FEAT_TLBIOS without FEAT_TLBIRANGE.
> 
> Move both definitions from tlbios_reginfo[] into tlbirange_reginfo[].
> 
> Fixes: 7113d618505b ("target/arm: Add support for FEAT_TLBIOS")
> Signed-off-by: Xudong Zhang<boxzxd@gmail.com>
> ---
>   target/arm/tcg/tlb-insns.c | 12 ++++++------
>   1 file changed, 6 insertions(+), 6 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

