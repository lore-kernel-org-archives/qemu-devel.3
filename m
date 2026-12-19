Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE42606A331
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BOsZXMe8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemtn-0004ov-Mk; Sat, 19 Dec 2026 00:22:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xemtl-0004ok-VA
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:22:25 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xemtk-0000Cb-5M
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:22:25 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so2320608a12.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 21:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797657743; x=1798262543; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zg5GaLYlkIcegDOiAP1puPgkb1ACRG8K4+cfFUStwqQ=;
 b=BOsZXMe8yFx4IN1l8NuUX6UvSS3pP/oB1bkop3YTHF1xVIYjj6ffrPqUk79J1tG73a
 0yMk6U7M6uAiaFpZfK9SCHMbtbZr+HvUDADQ43A890VFrSw0wSCKBQ0EQFJdwUq/CBg/
 WEGcysTDa/tQHbXvFXdcI/Q3ceLba8N/hGb0Xw5YvzR5iUNr8eA7AA1DUcs/RwKsP+PJ
 b635HhmIioZ1UUhoO+/enHUtvT/tw0nRXfxrezXCUSAyYLHiK39aocinIiojwWINY6iW
 nnHcCb2Zc6gBEKbm+oN/EbMzJ0SPsRYbOtjshNIWYaZef0cTSnqSK21VxSi41W8d/cLq
 26nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657743; x=1798262543;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zg5GaLYlkIcegDOiAP1puPgkb1ACRG8K4+cfFUStwqQ=;
 b=CiM9FPZnuh65xTvuXkXl3asKSSvcNUGxULfJnAyLtVulEWHfHH4/A6sDVfWtdC0jmU
 l8fUtYwKypxrCaVE6Q5WrHm/zCspl9Xt7X3/XHCsowXuS7aQZulMwjLPwmW50Z25i4S9
 dfRTuBh6BsH85c7QNmI4V8o7SlU+ewCnJie73dk7J2RKSoxL6nUL4lRNUVUfTvz3kblF
 HIKW2nHP0DvG89gX031CRgDtEQjjJRvVo4IXqt93Zs/Dzdsvhji/BxF6syNo0g7oglua
 Q0IRuQCG7ZrCqL7CAYws2KSc2fPIrMEmoXn/f6oRvwqAI+HVrUuHTTGhQsDvNEKpAQHs
 85rg==
X-Forwarded-Encrypted: i=1;
 AL+hErE6HT0Dw8EZ+XIHoNpIJ9OViGOx8XOjWTHQt/So53sEaMDZQHKHpzrh4mjW8vWh4s8N/SKy6Iq5KTch@nongnu.org
X-Gm-Message-State: AB4q+uHDjdge3f2FXlaJHG72YpOQ/7dRXp20gSqEd8U5itxTBe4xnnp7
 6LESiNVtplKIXQVfeQK3440FWkc9yTXw4uluwt8FoQgvCS9ZqoWnkRr5CTalIj0AfYs=
X-Gm-Gg: AZFdTZfqgprkaAOUlBmHeAUGfOi5jePHofGcVJip7iTJdYsWM2OuNhdCc1XZi1HqZsp
 3rDYHQDCPXK+QYm03DJq1fTvyZG25JlFobsq1aeGyK8L91cnkZYDS1M9nk5gMS2V/tX0yeVNcHV
 M/tleOOyqBjUposVo2jLcmRFMBk/c1p093pP96jfHk2tPEZkiKh3WVus39bU5W1d9bEd5KfD9r/
 hiDwAAjJtwPFc877Hq9OaIssEry8X7b+mDoDuIAHb2Ejsq+C9U+uLUTaVrKCLn1A/rM/cKep27l
 E6odUVAwf3rrBpW+HhWwSDHsn8ln7YgJ2GmYW09sqf64CZJtZJtoYOK6WjbD94afcm/g/rMGAxc
 PsULfnho4dQAQNge0ocVxfPBUXKBlWPNaVV7rFL9qUB6OCLrMZqNz4vCqug0wSPpOobQW0jiTZb
 qrI66p5fHlNrijt3iqaOjrtnEUbPKwgt2CjfHXQYqylrsPas7E6lyOxiukeYFNUseodKa/lAiX7
 GGkbyvUDYyEfur55d6siBhWBzJdoZ528JbCfNPY2P+DRC3hGFOlRW/WE8fGA2+ZVT5rlOzgQnxP
 GQ258Ciu9qcluD2sf2zyhZkoXDI1dDs+WbAQzyw6LvvAQexiRPmhRgQkD1+akxo5Y16tI1aGu8s
 IcpvGjg==
X-Received: by 2002:a17:90b:52c3:b0:3ab:a3ee:33ad with SMTP id
 98e67ed59e1d1-3b9b3abc6d1mr674992a91.22.1797657742498; 
 Fri, 18 Dec 2026 21:22:22 -0800 (PST)
Received: from [10.40.4.77] ([203.56.80.46]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4f5ffdsm3952871a91.3.2026.12.18.21.22.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 21:22:22 -0800 (PST)
Message-ID: <7b1364ca-5b8e-46c3-9279-af783b3e5f5d@linaro.org>
Date: Sat, 19 Dec 2026 16:22:15 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v2 0/7] Hppa 715 updates
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, Mr Lalley <mr_lalley@yahoo.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Helge Deller <deller@gmx.de>,
 BALATON Zoltan <balaton@eik.bme.hu>, Keith Monahan <keith@techtravels.org>
References: <20261218140815.17593-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218140815.17593-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x533.google.com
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

On 12/19/26 01:08, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:
> 
>    Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/hppa-715-updates-pull-request
> 
> for you to fetch changes up to 61a6e9bc1f93f17ea73ff71be1506da00d0116aa:
> 
>    hw/misc: Harmony sound registers now handled by harmony driver (2026-12-18 14:57:17 +0100)
> 
> ----------------------------------------------------------------
> HP-PARISC machine updates
> 
> Improve the emulation of the 716/64 machine, by:
> - added Harmony sound emulation to LASI controller on 715 and B160L machines
> - let hard disc show up as SEAGATE ST12400N to ease HP-UX 9.05 installation
> - CPU will show up with 64 MHz instead of 250 MHz clock
> 
> Thanks to Keith Monahan who contributed the Harmony sound card emulation and
> idea for the Seagate hard disc, and to Craig Lalley who provided the patches
> and ideas around the CPU clock improvements.
> 
> v2:
> - fixed small build problem in trace function in patch #4 (harmony driver)
> - fixed AI tag as suggested by BALATON Zoltan
> - added harmony files to MAINTAINERS file

Applied, thanks.

r~

