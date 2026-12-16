Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10C2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MKiELkNx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr9B-0003qC-OB; Wed, 16 Dec 2026 10:42:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdr8s-0003ll-2t
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:42:11 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdr8p-00053u-PG
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:42:09 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso1403035ad.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797435725; x=1798040525; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O0+y7kKi5b/AjnnhPnzlqRfIa1lksfaU3cU3KjJzhSY=;
 b=MKiELkNxWmRXRAfXYaLAEOQrrwhsRzTxx+DTUmyGsfrugc/Q6WpwAdh2VSssTHmDwD
 yj5RhUGB5Dt0E+O75kKB4p52wFwP61Lp58gF0mrN/d/va+waKWR7s6CiUl4OgJn9YWgn
 nR69xj51NJosmnE42Jh9owL7Lp9QJ/OeJfCTS8nwxDdL9qAJkpZn2wF7j2vJ16iI1xpI
 Lf3/kpxNQL9VveNpqy1BwdJIvsViGFN4buD5eK0WKOio9WW02jsm1yFk7MpZud2LQxNB
 ATStDSYNl2o1LrccJnxNZiS69zotamMeVgxJNEa+BvUGkFabO8o5bVZoXKI0YuG/4uv/
 Bn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435725; x=1798040525;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O0+y7kKi5b/AjnnhPnzlqRfIa1lksfaU3cU3KjJzhSY=;
 b=sx75mQvHC1vMOfO7VgHcsJ+21Pssun8eQiwo7ychzyONFUZ6xfTPPlRwm5aGFpL/PV
 UeHwQ0QM5Mgi2Eufu4505utK3VlhZgCH0K0hzg9FDdT8oDzkat9ZyRvmRKFqSDANGdHa
 aIS3KHenhaw8DxE5w4nYCWJZW1VzkDbDRZ1GNvam/0j00C5C6x8Do4vZIHOqgVtWpJzv
 EEGPsIHm9iXij5AXI88g4JScW0La9iAdSj9N7KI9/59Z49OgEcy1M1chNLvWp2wunvaY
 8GuUKinjH/yM6q5dyhY4RiqYjufiPNT5e90R7AHX1e4FozG4IzG9W/Z61kHyAxlfNG48
 f0TA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBiXHW0NkqKRYQpwVnPk/Arv3vsmMOzmtA8cP7AZrVpiFlTeiASC5H6xdcGgjxEsNN6/6T8RoxMNSw@nongnu.org
X-Gm-Message-State: AB4q+uHKysEOZmqNyHnHyGBI6g9d1WgSPOsv2CNyPCRnV+0xkx/j7G+h
 Av88WKhO38O7T/JSOcAeyQmh3+iLmbUm9dW5MmZEWDkkvH6+19bAfFG1UKZuXy+VlDU=
X-Gm-Gg: AZFdTZeiP2mKmpb+s9OMM3vRh1Ys/WUN94voUcMowgvTZ1JoFC4Vfv39LSnG2mptqPx
 EXVKY7fjGjrfkPI1oOBl+BZN4rg/3QuXTDDvDdelfLRCHbZwqAFZxD95jwLtaWarNKngx2Ua5s2
 IQt60+AuBrJqKfJi8OdVVQbTsKgD5MgvA88yX9vF3Kil5jojAmom2bLjeUPtQ8hYeBixOvW5RMG
 7sGZpIwI8O5j5mmVL3GOsFUfWo+oExG+pm1s4gGYS2VDRKyb4yw5dZ2gO1D8d978weoETE5wzmw
 LOuuNVdYWZidB2fBZFHPkT2VIT1l/7AQaDi4wunqXnFw0fi301JKcbtuNaMU0RV/8nBYtu9Hjaq
 xKF4MLwocr8zqCxuKdnEWT9pXK3XkFtKBnl5WzvdCXx+1nHdPWfplVD7rGqbm3ZFg79b6HlqQtx
 Pn5sHJ8v3wuQeNSF/pwy0VbzDErFwS0gZ2LENFqVmHg9y9wW3+5WZgcSLcDQmsSDy+ABl44x5y2
 TwOy9ijsK4Rcb2usYG1ewVX4OKgoUWETdo4wnU7TJKGA6vgG4u3Ky/JvhJj2XfVBbzl/x6K25V1
 Chxw7741GUqrnJrOqSZ6go27Yz/+bg7PLGWO5yewkX0N1f2F/oQ7MoxfbQYr1XKes0GxUgSw8Of
 Q1LEZi/A0CP2Z0HeYCc7xYtQtlwJ9yn4yIQaxqxI=
X-Received: by 2002:a17:903:2ac5:b0:2f5:3278:9d3 with SMTP id
 d9443c01a7336-2f53b357e84mr3933305ad.3.1797435725071; 
 Wed, 16 Dec 2026 07:42:05 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f52fce7268sm18748705ad.73.2026.12.16.07.42.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:42:04 -0800 (PST)
Message-ID: <bf2134e8-fb90-4c0c-9c16-b6cd94d32ad0@linaro.org>
Date: Thu, 17 Dec 2026 02:41:59 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/2] HPPA target basemod fixes
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>
References: <20261210203547.10393-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261210203547.10393-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x630.google.com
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

On 12/11/26 07:35, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:
> 
>    Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/hppa-basemod-fix-pull-request
> 
> for you to fetch changes up to d204ae41d616ca021012f6ac4eef56a11d9f12c0:
> 
>    tests/tcg/hppa: Test base modification of prefetches (2026-12-10 21:23:23 +0100)
> 
> ----------------------------------------------------------------
> HPPA target base modification fix
> 
> A patch for the hppa target which adds the missing base modification
> for PA 2.0 prefetch instructions.

Applied, thanks.

r~

