Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623B6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=odoJ1UTJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagua-0003d3-Vk; Mon, 07 Dec 2026 17:10:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xaguV-0003cl-8X
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:10:16 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xaguR-0006Yr-E7
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:10:14 -0500
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-94961bfe1a0so260653785a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 14:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796681407; x=1797286207; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O8nEhFzW5jzhPLNY5TkXRq2kVCtIsDsQtBWjISNQYXA=;
 b=odoJ1UTJy5Gq8EhohqQjvGY1hqv+AonCCSy8Q7ddFqPb7M1iLEzd67QwMgeJkg20Tt
 Fc2V1/kCXJC7+XTiUpAiCEATkxNoYcQ8bTJKgXPf6q+dDwBUYVHwckgAbGGi4nYtCRq6
 GSc7gc+0CVwGETRExFDZ4wRK8yPh1e1Cdc4JIfctOoIhmm7PrF7TScq622IZoJOizoXf
 XIWH3auqX+0jnnR9Z/6XuyMZ0WnNntS9BlgWOOeaSRlWSa5FwXRmbEhTPLfc4DIzIWB0
 VV/Z8S8ei6rg4CY25xkoQhmw+k8zu2ki58A/JeBloxX+ZctA7PfMO7/Rg6MwKuVvg7Gv
 rQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796681407; x=1797286207;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O8nEhFzW5jzhPLNY5TkXRq2kVCtIsDsQtBWjISNQYXA=;
 b=IvZoAeZ3JOhUJa2JnBhf9o779Nzo5QWCfSJdvpNcrc6u0Lbp//FTIwUP2jbEGYShJ3
 mk7GYZrFDIWtDyUGxNwsGcCRcTDLM4Vrtf0fmJydr6P7fTzDc7QYsTViQm+iRe3EUBIU
 6diblHsbcXH3ciAvEKVnDkwlYpdcYW1YB6StU8Nz1Swmm3OLQemG/HPl1jZeIp0Wsukj
 Mje+JBlBPJbuhsN+nGSu90wJ2aBGa/xHn73u99uI2uMF2FYcYtonASgX48Zqf+Fp4u5V
 dMSgL7/d2eaKjRQFvMEa8XAJ5c4f06c6CzUW+BUxO+hlTTtjH8OninfjVD2wuf3BdV8w
 O6mg==
X-Forwarded-Encrypted: i=1;
 AL+hErGDB40paMewly6urXu3rzrQ+rHSX1nDhuWCoQyAhJCpzZaPneRXXWPLuYkRHBPQ5aSvcxq9ywextiLP@nongnu.org
X-Gm-Message-State: APuU4Z+/54EoVrikOkqZxdoUmR54hrcn56Wj1AINskAUrURiMkQE5Wd6
 nAGIDks2ctCGQk0BbnaBKylI388p39MIbzqhsFMyEkbzSrF3EeUNe2G1V0752oKFn9M=
X-Gm-Gg: AZFdTZeNBxx2t/vmGnQb2XFl0N3AhSacwWWURtTpTC+RKQmDER3uT5ZeItIXPOTdBsJ
 7CZ7b6Pe/7vGEMr9KoAHXhSd2cLYpLcBw15CThbZ2yDB+Zgza6rHN0+SnCLWZ3G2l7DIAUsYV8Q
 jdDoI6JXN6RpvQLCko7Sbbyef+FNWMcW8+p4k5GG1qUslqkTNZC9qO194T4R4IQyVS4n3KxyENx
 NEPipjq7Jgwr3nTP1DR2xvwDPsAGw/0ddGYfdc1OxrumvT6XBclY1efROQ2u5VT2p5ErbATJa/O
 xVGqXdZ4IsIOU1pxhVmk19sq83qJ3txc6KlCaRwXWWqRMhuNQ/7EbFLInWofbZM6UhpnT+YDEd8
 SnwqBxkrgSYE69o1VK5DttHvmi3JDkV7Dm0P7A/SpgNzIpBSKTBDELmNBlUklfQ3j/ETfZPciA3
 FQtLYQ3IxVbeLi6WrmrU+jwAxYIc+/lz771fqZmEuDAnEc9rrLERl6dP1NBrApREbIsMf5JkUBi
 OqTPGOh1HacXXloYg7i9zGEcSgYu6jMiO+5wd3kow0IeWE/tr2BtI8zmSxqXy2QMdupj3wNGkFI
 gQWpVsg9ha8gp8Mp6CC9DGddP83l5P8ZVfezhMBGj7M=
X-Received: by 2002:a05:620a:1725:b0:93b:eb9a:ca47 with SMTP id
 af79cd13be357-94a827ba2f3mr1784066185a.31.1796681407514; 
 Mon, 07 Dec 2026 14:10:07 -0800 (PST)
Received: from [10.11.95.200] ([168.148.246.34])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c9a8sm1034028885a.13.2026.12.07.14.10.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 14:10:07 -0800 (PST)
Message-ID: <c30e5364-c2b6-4353-8a64-9f0d68d7514f@linaro.org>
Date: Mon, 7 Dec 2026 14:10:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] accel/tcg: Use AES rounds in tb_hash_func() when the
 host has them
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
 <20261207124042.12364-8-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207124042.12364-8-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=richard.henderson@linaro.org; helo=mail-qk1-x733.google.com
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

On 12/7/26 04:40, Philippe Mathieu-Daudé wrote:
> +    aesenc_SB_SR_MC_AK(&s, &s, &k0, false);
> +    aesenc_SB_SR_MC_AK(&s, &s, &k1, false);
> +    aesenc_SB_SR_MC_AK(&s, &s, &k2, false);
> +    aesenc_SB_SR_MC_AK(&s, &s, &k3, false);

I think you want HOST_BIG_ENDIAN here, not false, lest BE hosts require 
extra bswapping.  Which I suppose is only ppc64...

Otherwise,
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

