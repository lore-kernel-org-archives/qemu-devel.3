Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B472E606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ff/vX4Bi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYs0u-0008Tq-F9; Wed, 02 Dec 2026 16:37:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs0l-0008Qc-5e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:37:11 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs0h-0000a1-61
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:37:09 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cddac941ed1so6130479a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796247426; x=1796852226; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwE6n5qQ4SIVIGhTw0Hd3EUBxyZl5JnQ5PdYacs+IEI=;
 b=ff/vX4Bi3DLHUMCDv8G3HGqEnQUgfnVuugHyz6fw/QMNYgVMh1PKtJTC6V/Y+ZMXQ5
 7ATyMQ/999JsYDbzgLglqlm48YgAxRjDvjROAB1maynWucduOEdLWauW6U06FLdT3Zbu
 9DqaLWVXIyZyEJBTsbyIA3NxMyijVkY4ZvrhjLlTXLZ1QjPu4dUMXfZfL3nOp4+CfItt
 RcqBeYjZZv8d9hMwGjvO6WJSUeDM8hb2I/ZEqy4ziFSyzXfh1FNSAIwZKlRDRz7ZLvMP
 3C85Hd5plsEqfKPhNEQZLP6Wfrj9hs0UkantcRRtEzytzS6Znm2FwXLitarWA5WmJqGT
 qTig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247426; x=1796852226;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwE6n5qQ4SIVIGhTw0Hd3EUBxyZl5JnQ5PdYacs+IEI=;
 b=TavE+oVm1/KS/SZbUCyRE+weBs2zJYc6WmkZ+D9Z66+9CjPjKdFDhtqqSPnPXWe88O
 4x8ExWXVzBJSgWHa/jNPwUO7UxXk60/1kolGjXOP8S2aWhJmNkkyITA9kBPfTkgqYCEH
 V29jZ/cp6MsmVKbcBn1b/4uei85i93DLT6kj+GLOLoZuTN7LUjcpY3m1LUnxxK7weU8r
 RXxCzdLw/WN/MysYD72VA0MGsBOS6hdsoEjHAVfYrIWxGv5HG7po1PiCsoNsU0ZLWTsb
 aeRJuIuLOdCPQWolBjsfQo3eoyE4Y7RQ3UOw7hZ8Lh9RhJEXwo8SqzRBi3F1+OdSR20C
 1FeA==
X-Forwarded-Encrypted: i=1;
 AL+hErGUcO60aUVIrDr56xlChyHKa8EVFRWD9sCDJDs81dWPhVDdJr+c3nho2djkl5IK1Igb/3pDR5xK5OYK@nongnu.org
X-Gm-Message-State: APuU4Z9J/MtpzG7sj+TXa++8mpj1ELQqPbl5aKV0hYoQwM5Rmew17iI8
 dhL5s1+K+8N28cFfRVUSrilY5HyydulNrDCApE4Nkkg8MzxtL7o9ic08wzh1xQKosbs=
X-Gm-Gg: AZFdTZcULW+7YbKJHzpuzFer/Lnqxdl69krpdnLtgst2mDaTBcYX16fO66T8s/N8wr0
 Bdc08ZBzvLeAgLnrCoFKWDmkTMdEq08pRxE0X8sZ6V7plKUWgLLWblJYQ9DY99719aVbPdohZh1
 7fo2COkEtJpid0HGMxCapU7r1Vf5nir6E/KGkqvNOg/YpnAQGBzHC3m3ey1NcO94LfeTcreohRR
 kZ5lWdPf6r4QKLqZOxU1XuWLm+DqWgAxj9VN3aCqZ0MHkfeVtGrGTz0P/uxlvYDHzE9s6pHre7G
 sDCzjQh8wh9in3955G9mLFJioKVA5heDmDrQTYzyFkhXP8KPShdG0dCG8Va9p7y4k+39WaGDzQy
 fKL0cmJgMb2hAUyug00duK7IltAFaNnqVgQT9UF5JxGl+P9z0SV5IkGTFkct5Be74Gs/bqedlsc
 ewwBj0VFhClsR8QITQEOi8EcxMCGcoe1aT6gdYyGLes0xPvuX2TQyP7ZgiGlytBVP0HOotRpuVK
 4cMRRejXVBMCuHEuiqZGVl/eYm0N2uz3uIYJnPmdwVqsa9SlnsLf/TW26VYdDPvYk0Dk9m9OTzd
 smTIKj/CZqO3CdiMaa9Jlx3gCFNOWQzGS0DIk1lB/ZL0tqroQ3TxaOIZTqeV3rC2g+3Nxw==
X-Received: by 2002:a17:90b:52cc:b0:3b3:fcd4:36f with SMTP id
 98e67ed59e1d1-3b41c966a8cmr40446515a91.43.1796247425348; 
 Wed, 02 Dec 2026 13:37:05 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d7a6b5sm868205a91.14.2026.12.02.13.37.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:37:04 -0800 (PST)
Message-ID: <52fead27-ea18-4eb8-865d-52179a7b8ad5@linaro.org>
Date: Wed, 2 Dec 2026 13:37:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] fpu/softfloat: gate hardfloat on working fmaf
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-5-alex.bennee@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-5-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x531.google.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:30, Alex Bennée wrote:
> We already had a test against fma to catch broken glibc's but
> apparently there are mingw64 cases that are broken for fmaf on
> Windows. Add a test to softfloat_init so we can disable if we detect
> the brokenness.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>   fpu/softfloat.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/fpu/softfloat.c b/fpu/softfloat.c
> index bc244a44ffb..4531de5e6cf 100644
> --- a/fpu/softfloat.c
> +++ b/fpu/softfloat.c
> @@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
>       if (ur.s != 0x0020000000000001ULL) {
>           force_soft_fma = true;
>       }
> +
> +    /*
> +     * Test that the host's fmaf is not obviously broken. For example,
> +     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
> +     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
> +     *   https://sourceforge.net/p/mingw-w64/bugs/848/
> +     */
> +    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
> +        force_soft_fma = true;
> +    }
>   }

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

