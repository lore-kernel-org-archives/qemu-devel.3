Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61152606A337
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uElHyqUh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYp2B-00080L-DJ; Wed, 02 Dec 2026 13:26:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYp29-00080C-Iu
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:26:25 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYp28-0000jw-3N
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:26:25 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso100384155ad.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796235982; x=1796840782; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7h2dwKiKqP3NmJYfIPekavji0PcmFeXG+D6IR9U8AOw=;
 b=uElHyqUhS5CQaRnU5OL4tB0BU9VirYMh39aVccxCbVqRDE2twDbClZReSJww4Jzb/K
 h+ctej6sK8eWKqG3cvqHee9ds3j00mQB0QTc7PRkjHRE8YUl/nzreuqkkfxRftBfSHcf
 oyyoZn0bIBlDqnQ3xK9ICejfl4/YRGGrDepjGYt2BdPJvvatOlLbsgr/H5LtQtDL2h1x
 SFx+DhY5wGrM1qQxZRSdVb+i5+if2locc/CKhD2xvp641Kgq/8dEPqez++E9QNbtTo24
 Af6SUJ5h8jVtGCwW3TstsILWlidmn6gjEm5nUaSnw2UcNTgyRxcN3iw4yhCx5h50/R09
 Ct+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796235982; x=1796840782;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7h2dwKiKqP3NmJYfIPekavji0PcmFeXG+D6IR9U8AOw=;
 b=AYljmq0XIPg1nPBxjT+TMGO666Rjwnp/vYtUw14eYd6j6gKR67SOpviaAXKWqp4dm/
 ODUYzv9pGjYJSnqHpNUA51Li4NsT2xQsARoILp/qA4sscfnEKf7sq2/Sighcprc6co+r
 +Ea88kcdRcaj/BLSR/D7xrNf8A/tdYDFvC41k30B8m0CVDn0FNYKGQyicrU/LRxqIzRz
 Q/rLphxDAQi1RqBdXmhZlG3ZDGKAK8CJ7KzE1mmBZ0I3awEGhrPjl1BX5nT1EGTI5U55
 0veYFF7Y9EfbXze6xyfK+31u8xFx5Cfb7Y43SDyvPIPeVPZB8+ByCVlbxX8MuXoxNs2D
 gdEg==
X-Forwarded-Encrypted: i=1;
 AL+hErEtUZ0AtCru6u3QWB5jlMzYEW9SzfA0f4LPFBJQZeLNrcVyZhlcgfTFrwqyA8B5U8XDOSUO+9JcMWt6@nongnu.org
X-Gm-Message-State: APuU4Z9fFby5mcYO3FoiX1D2ZqEhY2FqPyWE7cGS2kOL81W6bofpfsGR
 p5NwP1NWHMESHLbnN4ttrYuCznhFPPzgTLeUu3g04OJl9APRVenxshdHi9kQdoqK4Wk=
X-Gm-Gg: AZFdTZfdu/mRWxBI64luf1/AB1qjXV5aIQHHHMEfBoE+3nE5hAj7BbNHLJ6eR2omXH8
 PHW0HYU0Wmb9XyOKyUl30mXr8Nim4EN74qawna5OSk4vEBKtWByRIohsIw6w7v28120tNAngh5n
 qrFbdcocPb0YMfkb3pgQibLPUAgqrJvUvT6jnqOCsI9C6CQd8X7QZXs3qPCgMlpUo/ANMuoFMBr
 menTiFlSAObWiUmb2/QOtXFukpKhctr0TG4QCy9zkBQdRtIH6xVTjN1P2WSyr7kk0OSqEYPJ44D
 P/daO8zKvKXeuIthvojH5p6Z4dOQTJQZ2FZYJXW2tOpMXXo7iUyrNTWfuHDJfzY0W2eFKF0m8rG
 H27VhHPRXbWJEHnCoXBGTM+Ij8/irqVvFF6Fh+zqQ6NddQ8Ta6T25r6v8kDvZsVWoPUk0x8GKB3
 1RNTXktEOQKFInPne/nxYX2tAXOALpdwLbgV9AQBbyU26Hdjcvff8oo2FP9H3dplrsSxRKoQPC9
 f6KYuSF4EvDpuWXh/WwR1sRQBt8vZTrV+2mAvVsMDCupO9W7+wH4SQlw3vZgYL5GB4Q5EAA0WKh
 6YOdZt5VRvSNCF2Y/nUCdpk2CAqOiPH/GiV8yyjbygiyGOwJ2roSuB1/E1H5pN1L4LZwcQ==
X-Received: by 2002:a17:903:19cb:b0:2ed:2856:6442 with SMTP id
 d9443c01a7336-2f03f1eaa0fmr445551445ad.28.1796235982218; 
 Wed, 02 Dec 2026 10:26:22 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f147a9esm204780785ad.72.2026.12.02.10.26.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:26:21 -0800 (PST)
Message-ID: <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
Date: Wed, 2 Dec 2026 10:26:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Implement FEAT_HAFT
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
References: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 00:37, Manos Pitsidianakis wrote:
> @@ -10144,6 +10144,10 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
>           sh = extract32(tcr, 12, 2);
>           ps = extract32(tcr, 16, 3);
>           ha = extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, cpu);
> +
> +        /* TCR_EL3 or VTCR_EL2 */
> +        haft = extract64(tcr, r_el == 3 ? 42 : 44, 1)
> +               && cpu_isar_feature(aa64_haft, cpu) && ha;
>           hd = extract32(tcr, 22, 1) && cpu_isar_feature(aa64_hdbs, cpu);
>           ds = extract64(tcr, 32, 1);
>           mtx = extract64(tcr, 33, 1) && cpu_isar_feature(aa64_mte_mtx, cpu);

This is misplaced, affecting TCR_EL2 as well.

It needs to be sorted into the block above:

     if (stage2) {
         /* VTCR_EL2 */
     } else {
         if (r_el == 3) {
             /* TCR_EL3 */
         } else {
             /* TCR2_EL2 */
         }
     }

You could delay the incorporation of ha and have

      ha = extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, cpu);
+    haft &= ha;

Or move ha above the whole block.


r~

