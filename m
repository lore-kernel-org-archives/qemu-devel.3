Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC5606A32E
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mu1FlY5k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbjT7-0001M0-Cl; Thu, 10 Dec 2026 14:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbjT0-0001KI-R5
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 14:06:11 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbjSw-00044b-H9
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 14:06:09 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso56501a91.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 11:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796929564; x=1797534364; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sF5V+dY2xyhrZmfuRTiL96Tv8/cPvBi31jZK3J+ED6o=;
 b=Mu1FlY5kvwMFs2MNGkH0/wqycfmHDCvdbz7EVPQJgueRNgXC8aZ7gaMTXB5MYowVjl
 nlTsjPHoLfyQ+bzKS1QYbPIWfYX52YrEK3dzVYrETLwV8KOWICaz77VpX/+HnXITf199
 ZBzMQ9Ee/5gusi8d2yFCcXDOgfiXHLOoMdHnydqc+Eoo/2pYwWhNTSzmkn1ZUL/R/gNL
 /Aeqhm/hMaNc+ANg3scQpbmFY2q6CMALo+2AfacBuulHWqV7venVybyj3uVtpHSLNDRV
 LzdR0wWHwmMSG7AS8WrG2gU1MMSQvXM7rexu/q8Mn5ZMUuTScrGuTUiuFS9S6US/cEqR
 7NAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796929564; x=1797534364;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sF5V+dY2xyhrZmfuRTiL96Tv8/cPvBi31jZK3J+ED6o=;
 b=W6eJfBHswKnWbCvkatRv1ZB3Pe0kDhcr2ZjyuZhAKno+pTWUXy8uW71K3OSk239g/G
 162J9bfX+/jDOLO28UCVUIEhSFqJ5+tJjeFQoRJrfY0Lm3YRdocqUGsjfhpy5GceJ5/V
 yWzI8x7GtopD1+BzkwKolvMYAEJomMW0u35srXFg1iKGVyZTmlfK2Oq00uc1rX3IIEfU
 bqZUOGV6mkxu+sAesa65A/Ceg51N+u9lPd+q348aOxseTNWIVC9MIhRT23BKS5k7PT16
 hgesWoHBT0IGsSlc6U/yy4QbCjRqPtiJOWFx1J7I1950yxtZQGpR9GS9JtIH4kCpARbp
 +I/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFbl2lpMTmDvWlAcu4e7oephUMcGrr/EMeu7e3L+RUfthrValivjfePz6vVWlLNIXhALljzQKT+CoUh@nongnu.org
X-Gm-Message-State: AB4q+uFnUnWHsfK5CQY3O1UGlGobVa4gxispjIOUtvvT/KdsNltS4trK
 17/ZRnv21JzR1ADlNBoXc2IO19t5/SoZUL4+T4rGHbSoGQuwmW91FZIv5w6GjhAWyOI=
X-Gm-Gg: AZFdTZc6fEHd4tNji+5xWvcyCWm1acsLN+2Umr1dmT2U4PAllJaBnwywDmzANZdZ1NU
 H0yduBjXrRDPma0yzXarOTbJR+PsqiGFeOCZHGJdXs9V4wNDkR2fmIKONjoAUIqsp3AzLIOhHcv
 D0TPFameMl94xxufET+0nlc33HuLzZ5HLBNO5UazHUAORRu79P6iRuMDFijZyGi5R1MLsVCQFiX
 9JDM3vX8BngdeyLNPo5nBmYoLZsFbWCWrtT1xKIMy7/UAXHsppoLz5sa4ZpZaYHPIx+ht1SuVjp
 Jzp+09obXmqpP6HQrfKdPAlBNkuqfGrq4QQv1oGYV5hreYSb/mBk34ibmBQantkHTedQSb2WHMC
 yQNJ4agtK6r5G3yofcqig0IDJ3Y+LMWVgl4HJixbM5FkGvB6kZ60lmznxYNZZxdcpcVmVO2VjOe
 mFa9dAvC/Ha1XyBKEzv4u9e8Uib05ZP9M0FOOHCPCgNRKd5teFAgLn+shNR/5nzIqGnqGBwzVVJ
 ErTMmDhy6oVC+cwRSBnwdc5c8gWj5y51Ump/1YvRNSremh+y9iva9m0UY2cu43LD5mKn7JBQ7ee
 Ka+iPxibTusYclbxSZJ7wuXVJqYXHCs5A9rj0lZ4zTxLMDZR9aVzFmp8MTjBsFP6PXgJfvLX6vE
 EN1shqOeJ
X-Received: by 2002:a17:90b:2683:b0:3b7:e5f4:2321 with SMTP id
 98e67ed59e1d1-3b8ba6d686bmr33107a91.19.1796929564154; 
 Thu, 10 Dec 2026 11:06:04 -0800 (PST)
Received: from [192.168.0.14] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b926efeasm161350a91.3.2026.12.10.11.06.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 11:06:03 -0800 (PST)
Message-ID: <ad8d775b-d08b-4ccf-9379-d71b366f2faf@linaro.org>
Date: Fri, 11 Dec 2026 06:05:58 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v2 00/10] Misc HW patches for 2026-12-08
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
References: <20261208211855.95377-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261208211855.95377-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102b.google.com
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

On 12/9/26 08:18, Philippe Mathieu-Daudé wrote:
> v2: usb-host: reset device state before updating endpoints
> 
> The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:
> 
>    Merge tag 'pull-ppc-for-11.2-rc4-20261208' ofhttps://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/philmd/qemu.git tags/hw-misc-20261208
> 
> for you to fetch changes up to fb0331402b13d07b877ffa0585fbd093913bd7dc:
> 
>    usb-host: Reset device state before updating endpoints (2026-12-08 22:15:58 +0100)
> 
> ----------------------------------------------------------------
> Misc fixes for 11.2

Applied, thanks.

r~

