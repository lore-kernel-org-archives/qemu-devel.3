Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90949606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=miO2NQmh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXmd5-0002PU-6g; Sun, 29 Nov 2026 16:40:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXmd3-0002PF-VY
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 16:40:13 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXmd2-0003kq-E7
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 16:40:13 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so2185637a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 13:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795988410; x=1796593210; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JG12aGxMeyumbMDLAOeuMaolX/LmZLjuVb89fe4CbOs=;
 b=miO2NQmhabUF61xCVusmA1QLlVoKGpcTMoVs3uRJ5FNYy0ZZrtIpqjbGGeXHOF1CaS
 Gta/qMzayPJAaogln046ajz9QvqM/WI/oe3b7953XrPis+KxSvPudUZvMG+5sxbiaGPq
 amo50EcfUygQ/O/VjF81QVxy6SSCBAHp/63Gu/Ep+B6jurlFd65YeOCA2gAlchwT8yIm
 iuRPip313ZSRy/Qoe2YhKUXGQz/1jl57X4Ivm9pY5yCLkBnZ8XLSqAXART+saHuRJu7w
 sFIU72PIVy89BkU0q+GbJ/H4V0ubfE40w3JxsNfBmLOuSeqI9+z/rW3NBzbaAfIiW3Gx
 PRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795988410; x=1796593210;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JG12aGxMeyumbMDLAOeuMaolX/LmZLjuVb89fe4CbOs=;
 b=jIRy93hClcywMJYgbX52844y9zFrF2WZG0KE0Uf5KZukuatfkcxhctZbtx/eVd5Y4S
 gL9nfhepNOnanS6s9ZHgxPdydFLJy4DYqVYqXZl2e47cAfBsajJ//RoRl1u9hPr45j+X
 nFi5lpbWiXHg+5bY9MovdQ+rTfkODc4N1aQIRDfi8tIpUiW6bdv6ke47GMKfJVaVSn6O
 G6H1DWAspzW0wme7WsIOYct6ni/a1emQ/P1bV+BHeqnUYdH4tBqPIjlyacx6AmsiYQKl
 YVvop29PzUFs2BRdf8e/EtW04llXAMS9XJ50KMwsSGuo0R05MFa2soCGOkPuiaFXJ2e4
 LyPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHK3IvzsTXofrWylNliwN3+k0X9ByenWRzXc1pESc7baIQJzLioRDjrp+LY06cUSEDM3fortXtFbIxd@nongnu.org
X-Gm-Message-State: APuU4Z/PmZv1pYzriyu9PTKx3Nej3scjLt+ocsmQyI6+Uo1Jc7vqfv1w
 J+Aaja7uV7DI/CJGROCaLvCrETjaM6+EYXKkVOtrjBmKFI6A0dZUWf3HoVpehZUGIqk=
X-Gm-Gg: AZFdTZdxXlTkKM3KIerkVGAAea0fPldPrHQt0n3OmSvJCkSsOgMQy6pOA7f/eRUAwiq
 tGi/hr5xRGRVt7SK9e/Wyvuvca4chqtzSlpuAn9NY9sWxw2RjiqCnBj6rxzJ6vRjJGuiG+mZ3cd
 93zVMMoW6WbLCoQR+K9kYZHzCjJzBPApIxS04+eqJ5UtxkdvYLRzlm28GaYo++jMvrxdSCl5ne7
 r5BD+iNrcWgF/2iCxuVUGIMk82G9cl6BXztFYmv+mI5yUhBN5xCRl5RdzNxnnSGrSt2OUWhwMiw
 46wd8DWxCdIAuu7PnWytFNnstpQSQK6nx0qBcZRyYxyOO/Dt/dgB/zXSFvrysHMj2RMpENuN2EJ
 IxWa20E3dARm20zDtivkUbdB8hG12GL4Va8wQzH5gAOopP9dUCGS62bHa1rykfPbSqbXe0UzEN/
 f4UHEeDu8H+u0hBmPlvu0n9rUSLmfILxrRRmntL31BWK6PycPt1rZdyfpyABxnJo73sTPuSn19I
 8Yva3q9m/W2HB4CX5FxUfxCKT0Y2Yv5JQ/bgVN6hHHcKB28UpQX51HBDPLTbIrd/Vkj7wwhwu3f
 HNwIOY5oZww5UfKBro8T6DcSkMlVXa6VskCHhhaF9AbVZg==
X-Received: by 2002:a17:90b:5109:b0:3b4:aed:d423 with SMTP id
 98e67ed59e1d1-3b41c95ce8amr32251837a91.57.1795988410091; 
 Sun, 29 Nov 2026 13:40:10 -0800 (PST)
Received: from [192.168.75.23] ([50.200.230.211])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0b2c4sm48964539a91.4.2026.11.29.13.40.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 13:40:09 -0800 (PST)
Message-ID: <924659fb-618d-404a-b77d-990c67e5e7c5@linaro.org>
Date: Sun, 29 Nov 2026 13:40:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/4] x86, KVM fixes for 2026-11-26
To: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org
References: <20261126125524.2223648-1-pbonzini@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126125524.2223648-1-pbonzini@redhat.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 04:55, Paolo Bonzini wrote:
> The following changes since commit 08ed97c33c3818ef51a7c852347a28e9f66807b5:
> 
>    tests/tcg/i386: compile test-i386-blendv.c with -msse4.1 (2026-11-19 13:54:13 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/bonzini/qemu.git tags/for-upstream
> 
> for you to fetch changes up to fe0cbc34d4273b82bbe6df38a2f12d61ec45f573:
> 
>    mc146818rtc: set PF even when PIE is clear (2026-11-20 18:51:43 +0100)
> 
> ----------------------------------------------------------------
> * mc146818rtc: set PF even when PIE is clear
> * i386/cpu: Remove AMX-TF32 CPUID bit from Diamond Rapids
> * hostmem: allow building without KVM support
> * target/i386/tcg: apply zero extension to 8- and 16-bit NDD destinations

Applied, thanks.

r~

