Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05D9606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wAtBS9Q3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbsEs-0005rH-3d; Thu, 10 Dec 2026 23:28:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbsEm-0005qh-Ar
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:28:04 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbsEk-00047N-HY
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:28:03 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so198889b3a.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796963281; x=1797568081; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=F20sn2bIaVIwLm+qZD351MADyYU6OZN9O3C+jY3c8Fw=;
 b=wAtBS9Q3N9VFvwTPTMbconA9EqwwzAyhewdHYmpFeQwbRazsHVj8XVOJgX7ngsi2AS
 io9O6tc8NSz4GbdG2ASpyelP1cVt0Ppixd0rg+pS6XZSaMTo7d4X27QJTPvdI8DcsUoo
 qzpk1mxPy6JqtMOLiQRaeFiup7vbhuvlteq5WaZAWC77RjEvisdUvhqIL38J/oT5aUDS
 e3KqS0GAzoZfmdGJPot+pALDciK0nHR544CcAV3GmrMBX79oLJBlwM9eCkIQhxK1hxUu
 pYBRVjpGWT86U2VM1HlvaGfOmT0qvIPJs7OVGPZbw0HgMAJbWNpYv0hQQOzmHRqGmrom
 6hNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796963281; x=1797568081;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F20sn2bIaVIwLm+qZD351MADyYU6OZN9O3C+jY3c8Fw=;
 b=S/bBFSB8jHkIeqwUMUqYkY7yNElEjwCxbj/ETMJP7HWKd1j6z5GdC8weg4leG67pyH
 UpUy3SOxz8EfL5nvsXeriHoSnvLpxPvnJmLTWJ7uuu4EvJ0MTAlPWv3gdQQsr6bJ9SoD
 4bqdC+g7hpmCIunmZL0VUrt/xXV4umTdE1sBVl1xzhlLOTo3p5EN0pJ3xAGWiIjdd8Cj
 akIfxnaRwySiSmu6Pn0Im/pZ05dSQD6qDuJQ6wNwn9PMfHnkEYQ6+p6L9vXnye9dA5Tp
 fxP7Rvw5WCQr8Q2EjzbOIuT0ufqvT4DGaHBZuCvuDAgRJYFwJiPKJOhMabeOH5jP/w7T
 K6cA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6zY7O7ecwtc5nj6U/6Bq6efHFuRq1xQREncGVoqUZTe7q3DB6CdKTBRe5RrSs+DaLatGZvZEfSXDX@nongnu.org
X-Gm-Message-State: AB4q+uHR0F9C/Ru8qEeFk0l0FwLJ/SHn4rP/lK+vrSlTHub0ZbhsI960
 Hsc3fDzX6YLgyBsxzEJGURVLqY4SEZXH/9vkQuffDvboxKQxmqNXvcGBHRLBTyVyHjQ=
X-Gm-Gg: AZFdTZfQY2gXI27mm3emwrQSqXkxWL7252pdHnSfzGTM0HMCIxseHattpzvKhA3IykN
 hUTQDl3Ud+qrzm8ygTOurkZHoirE51G3r9efAJGRwz+hIQ2rWbv8F70rDH7vsG3YhMI6KuZIjMk
 CrEqA3mJR1CvNdcQs3TN6bMmILKr8UtTYnUg6LRE022nTOj6fCJzawnC6un/k57lLFK8BWuF5ti
 4F5YEhlkl7dTqqblaBg2UwkqS55XJTnN+6Bg1CiMdckzV1jfTpNGpH1MqtcSkpLjU0Fm8DoHtVS
 cyffD+qmo4MYHOV7v2eBLJYu9/S8s4UcRlUQnsUaGXtkZZVgr3KdslT5QcwisGnZK6IfrbZG6BO
 35I4jv5UJhS/iNz0vGlqmjTefSGzbgv5XRZ1Fdp1yWGzyg7tFesqcKvQAjiFTfSfJQy33Qy+B2t
 mgi18rdtMaAvKTFM+JYD43Knh3BWgOW1QR0jY/XRQgNs5tRMCiNrLOLyPR8HPTE+4oZzwmKotaJ
 jNT30palek2DVpmrLto9Eyr73afjrdMwnDK/dOEHbd5MtN0KamptDgHza8cPh0Yi6XLtBW32Ool
 kMiNCVu3n28dQe6wE9K4FQ6YEUlzWf47G8c1OuMmhdZLIvT4gb1Fk64uGkLa4LqBjmtBMsvgyJ2
 i0zTvjPS6
X-Received: by 2002:a17:90b:1c08:b0:3b8:adae:b9f6 with SMTP id
 98e67ed59e1d1-3b8ba1c2f19mr1248761a91.9.1796963280368; 
 Thu, 10 Dec 2026 20:28:00 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05aa10sm1186619a91.10.2026.12.10.20.27.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 20:27:59 -0800 (PST)
Message-ID: <2fd4ac9b-1d10-4482-a79d-510b7f9449f9@linaro.org>
Date: Fri, 11 Dec 2026 15:27:54 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] linux-user: add QEMU_MMAP_TOP for a kernel-like
 top-down layout
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
 <20261209-hppa-user-stack-v1-3-63dc65238620@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261209-hppa-user-stack-v1-3-63dc65238620@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42a.google.com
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

On 12/10/26 07:44, Matt Turner wrote:
> With QEMU_MMAP_TOP=address, an mmap without a hint takes the highest
> free range below the address, and an upward-growing stack is mapped at
> the address. A parisc kernel places its mmaps below mmap_upper_limit()
> and its stack at the same address: 0xfff00000 less the hard stack
> limit, or less 100 MiB (CONFIG_STACK_MAX_DEFAULT_SIZE_MB) when that
> limit is unlimited.
> 
> On a c8000 under setarch -R, a static glibc program gets its stack at
> 0xf9b00000, the vdso at 0xf9aff000, glibc's function descriptor page at
> 0xf9afe000, and its mmap'd mallocs below that. QEMU_MMAP_TOP=0xf9b00000
> reproduces those addresses, so a plugin that models virtually indexed
> caches sees the machine's sets.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>

C.f. ADDR_COMPAT_LAYOUT, or rather the lack of said flag in personality, 
which we don't implement, but should, for everyone.


r~

