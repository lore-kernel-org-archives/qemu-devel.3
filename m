Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E585606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DzA9PIhF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAPy-00050U-Gd; Fri, 11 Dec 2026 18:52:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAPx-00050F-Hg
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:52:49 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAPv-0006YC-Mr
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:52:49 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f01f296937so12744945ad.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797033166; x=1797637966; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NWKyrWy5lRTvM3gqxx/n8eac6cfUs27gVvMS/1ChaKE=;
 b=DzA9PIhFlXQpzdtUB8JXLVIzxtg/fHbKF7Sp0zzak5AlE/dvEoIO7C/IBfJDs7yCdU
 ARlTDjACRc3IUYVA1iyTjdxSs+pAUEmC9T3M5Q029wWp65hLLbVtaTuugTOO2kAnDRDB
 JzB5IerqX8pKjZ0zYJrgJJTc61Di1rK7fs+dJ/jAAkjvU32yUtK5C+fxm3EHw/J9Pznk
 8ReLi5ZqT6m9YP5uApftm2aJLkLCLwP7SAhtRX/MwkV5VDJmW9fOnaAFWxHGaRJDe7sP
 Fd68RFjiqRGZYTYXbjwT5uQ5NodAjVmKdYYESDn0xASOGdLL5eDQxS2Qmw9ddJYst25b
 qUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797033166; x=1797637966;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NWKyrWy5lRTvM3gqxx/n8eac6cfUs27gVvMS/1ChaKE=;
 b=k5C38NgNFjrh+hJbOfTJoNfCHQ0vUO6S/efJZ+cgXmBrlFjY+kPj6cthQTNaOKS3F/
 sQPJjHpDexJdL2fv0GzYzSkLdGHyOfYL3CDMQm/a6eS93t7IebRZm4IkvvnewnBQsNiU
 AB1q0l6oITUCT74IXqsTOzgJkikvo9SGyBFxSTm0R1U7TEb8lJQWDsBzCEZe5IltIkMC
 aWBA2/dD/3mfgL8Z04tgST/jN8P3hAOC4XjRcotbFnpj/jdvq3Yt6nvrMyLylf7FNm6i
 1GaG0dGH/TiRAdV6bPtAOCmwGpeysDO7u/2Jr12b5nPq7ARFaC/QLyZdbWVOGZnLK0mT
 Z99w==
X-Forwarded-Encrypted: i=1;
 AL+hErEunXMDq9p/qtC7yB1r6MVlynFEa4K2cHvs2XN+ukNQv+U4EgGrxUn+eKazZGMCfgmN3MsSFDCVwr74@nongnu.org
X-Gm-Message-State: AB4q+uE5CfM51Ciby3H9HI2gh1SUNHP2YCNTulsyDtEHQz2QaoKP/dBH
 nYQNCElNi0lxR3PqAcYNP6Tvm1LTIbar2MdGSy88B+tT3uJGEQl/XTTFxc/YIxw6uAU=
X-Gm-Gg: AZFdTZfF31+Usz00VMYy5WFJPSY/Vf4Q7oUDUe1nABFcUAhhjG3WkLrsCstu4JuXhHt
 lpswgru/3WxgxWWIoB/PgeOQ+IaSzR1emo6kUu0LofCVkMXU8Nqypwt3W8g2N6ihIEhKEFI3PdO
 oc9pQxZtxGqsKKId67hisHEn6+L7feg/fIXKNQlWmBzb1eFdsVBjm7NiqIxDmU2a9ZI+vFbDhQV
 BIk93dUP5Y7vAVhNgKlH6eiYcs4UMdmtZPQ+tludL66RAfsgFASo24DfyxGwVhP7c8GAdBE5rDn
 S3TdTfaD3No/0dCHwgx39WQZi5cBzamSwovJ7Aev/E+aAirXcqD46UGDw0cAvSWPXuUDMkLfxY+
 p9pmJjF1XTALwfz0juWuB8Ah4w4lMFutRDV3bf/q+d0LEIn4WSYSvc8zrqNuq1KnX6X2SA6Bimr
 lA57qppS3iHIZKu02m1YXvry0tN1rNXWn0MNGtq6/wZDEVKKJpm7hIV08ksQWMVVxKob3o/Mmes
 rurDKX1UhfBm/ALAhQBCFc5LQwbNlbhk6U8WNKaEGvhd5yUS/Dp1Sbz2Phb4kFlU9pdL25gQRNI
 GHjVkzgMSkdmkSsdmIIefLDWvS8LlhrCVE+BQTzjQtOiJgax4pBOm6aV9FU9J1CRNJ4oZbOzmbk
 w4OGY1QFUKG69Okb/B9q6j9wk0GTjuA==
X-Received: by 2002:a17:90b:28cf:b0:3b0:d0c5:c110 with SMTP id
 98e67ed59e1d1-3b8e06dd3femr140596a91.56.1797033165903; 
 Fri, 11 Dec 2026 15:52:45 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf487facsm5800516a91.5.2026.12.11.15.52.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 15:52:45 -0800 (PST)
Message-ID: <422b0319-fd4a-481e-9416-0508230c6b51@linaro.org>
Date: Sat, 12 Dec 2026 10:52:39 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/tcg: Swap victim TLB full entries under the TLB lock
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-stable@nongnu.org
References: <20261211182028.80979-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211182028.80979-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/12/26 05:20, Philippe Mathieu-Daudé wrote:
> victim_tlb_hit() swaps the CPUTLBEntry pair under tlb_c.lock,
> but swaps the matching CPUTLBEntryFull pair after dropping it.
> 
> tlb_reset_dirty() reads full->slow_flags under that lock,
> so it can see a mismatched or half-copied entry and miss
> TLB_NOTDIRTY, letting writes escape dirty tracking.
> 
> Swap both pairs inside the critical section.
> 
> Found with ThreadSanitizer.
> 
> Cc: qemu-stable@nongnu.org
> AI-used-for: code (race analysis)
> Fixes: f05d251906a3 ("accel/tcg: Rebuild full flags in tlb_reset_dirty_range_locked")
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   accel/tcg/cputlb.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index d79eae58df8e..8f5f834a87d8 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -1283,12 +1283,13 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
>               copy_tlb_helper_locked(&tmptlb, tlb);
>               copy_tlb_helper_locked(tlb, vtlb);
>               copy_tlb_helper_locked(vtlb, &tmptlb);
> -            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
>   
>               CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
>               CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
>               CPUTLBEntryFull tmpf;
>               tmpf = *f1; *f1 = *f2; *f2 = tmpf;
> +            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
> +
>               return true;
>           }
>       }

For stable,
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

For 12.0, I hope to remove the victim tlb entirely:
https://lore.kernel.org/qemu-devel/20261211234202.2345016-18-richard.henderson@linaro.org/


r~

