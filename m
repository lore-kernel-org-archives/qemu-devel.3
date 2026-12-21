Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BA5606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nlVo11jg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfYN9-0003WS-8s; Mon, 21 Dec 2026 03:03:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfYN7-0003WF-9C
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 03:03:53 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfYN4-0001MW-PH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 03:03:52 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so2183279b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 00:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797840229; x=1798445029; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=phZNsi8vQHmDRUO8m/b8o6E1X06hlkDr4j+mHNaxY+I=;
 b=nlVo11jg6SVhHSe6atkfzl4ptR+YAn8pUKG4z1qKnPqhV5Bc6IpEyUbq092ciNNe1a
 e6iu+Nx75ak60cUDAap6GN3+4HVRnCoyqqI3slEf5kZPh8XWtLEIKexTTOeXyi9vSR6l
 7UNoK5ykRDIpiOUhMqg1s76LQSeFKpBwucGPOspMjfpoeTiz8o/eQJIBRLTm/EUZMmjV
 4pRnnVQm8514ikTrH0UT1Mg2AKMpadX8gO3BMktbL0iMoaUryUU6GOdXAubaU9yCVnY/
 8BQn2qbPOMTH1m89Q/u6JonKkg31BYSMWOnWTfQ2+mgklmZVJ+p1pAPWYK1wgRGTZEM7
 b+nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840229; x=1798445029;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=phZNsi8vQHmDRUO8m/b8o6E1X06hlkDr4j+mHNaxY+I=;
 b=mLBsKTCv8JFyFeRGIMaq4RYrSIW+fzaiDXskxfBD9IS6Ws3xi3PNok5JKeJ4EEvYvs
 LQYwhJd92qJ1rKzHCiein4SBPG77KjtnXEToIB+VIIU4R9gu/fMftvZCzIgAu5+pmSXy
 WIADyQXvijCqumVNurAPJc/c9XPsjj1ggHqpmm5KdL/CQgvAKaQKO0kxDp2AiLsfB9ow
 cKSrzty+OuyZSom2z2Sh26D/tCrsiY71shrnpi06qJEkzDtq2BGjWtLp3yfYugG1NVuW
 GYRWpxvTGfz7Ceu/LDgtWIJFEWVXtbdAOTjtJ4QX4HeWwpBSf2OFzejvPiKLDq2ykl5R
 azzQ==
X-Gm-Message-State: AB4q+uFVkeUZHj5IrzJwXpUU+aIi8Oay6wIrqLN72AEDogv2m+k0N7ts
 au0DW/Y8Ua2fSA2K+olcgULM81K2lIkISfijq23FHAh3rlzo8P7PqTO3Y/clejsVSYb+A3RuMC7
 BYwK/ZMU=
X-Gm-Gg: AZFdTZcb/1DpThkALU2RaVChABlBf45cB7nezvu3aGL5Twp6vUQ5cQBMA5hUDdcQb/c
 /Dvvhn+jiQucxdsx6Yo1mIZ9DXK2PbDn1uYVPP1Fyh0mz/1hbuyQjANnYL32WsxMMIfc72BKQLM
 mXyF/U9yQ1xi8D9FfNNCOoreJAFRcoeNGd+OxLTXbqgNDp+fJc4zRhcYzaiJWvfhakRdyG5QAA6
 ynYFP3+7bllXusWuIFcgcuQW4KGKV4vGut9xRbnoU+MgsNV/exD/8ntYvJOrLVH1Z9Vi+uetPq6
 xaxFWrTtg1kXlxJtkEqXbStRctE1h1pNvrRl9uAzzc3mrP8+PWCvVIVuciWgW85STeWhWc+ZQ+o
 17qBk2z5XjyEd5cigKl5OWIQpnpI+/LjdIUsmlBwIY5P9YxzKl1WpA17RLctv0OWZ/qL5rYk4r3
 RwhvXJ3aDLaZHUHXhYraek7CBuDYLF8iEEBgXGeHLFQJaIhhDTqyQaIFHZzZw54E/a1sQ0772h/
 8jmb960CtIxN6G63rYz3jmukVvyvqNGGMVPavZMNDBbci4BtByfcJTJNycsnNCMyvwjWirMJHjb
 TZ/hbCjnpMpIjdvsUjWg05nFJkG71spKU/xwmMBhVK68UohawEuLll6RVP0aP5m2ULeWTcSWczx
 +WdqWP9TPloIFs8I=
X-Received: by 2002:a05:6a00:3686:b0:8e0:cde3:fa5b with SMTP id
 d2e1a72fcca58-8f246089e65mr4390192b3a.21.1797840228982; 
 Mon, 21 Dec 2026 00:03:48 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm4702610b3a.48.2026.12.21.00.03.47
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 00:03:48 -0800 (PST)
Message-ID: <62af8877-6355-4bb7-8008-50489fff20ec@linaro.org>
Date: Mon, 21 Dec 2026 19:03:45 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/16] tcg and alpha queue 20261221
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42e.google.com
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 15:58, Richard Henderson wrote:
> The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
> 
>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/rth7680/qemu.git tags/pull-tcg-20261221
> 
> for you to fetch changes up to 4fd6cc28d62eaeec207710213bc310d573b65801:
> 
>    target/alpha: Match the kernel's tininess for denormal operands (2026-12-21 14:34:27 +1100)
> 
> ----------------------------------------------------------------
> docs/devel/tcg-icount: Describe translator_io_start()
> accel/tcg: Swap victim TLB full entries under the TLB lock
> target/alpha: honor the page table entry granularity hint
> fpu: Add float_tininess_after_formatting
> target/alpha: Determine tininess from the delivered result
> target/alpha: Prefer the NaN in Fb when both operands are NaNs

Applied, thanks.

r~

