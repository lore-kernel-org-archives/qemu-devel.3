Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A62606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bSJh9OZ+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbnE2-00034k-Fn; Thu, 10 Dec 2026 18:06:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnE0-00034E-48
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:06:56 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnDy-00052K-8m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:06:55 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so1382955ad.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796944012; x=1797548812; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Y6anduE/CyVnHUybbcl1a5MYJE47JKehQWnH/uA90Q=;
 b=bSJh9OZ+YI19usuq+FtJJbL/bHl8WYfGaJKVEB7c0bOKe/TBTNlPSfLTXUpH/l7W3z
 gT5P93ZuqZoN9YQ0ZEEX8DDpUUJoznQ55kQutRQqm6uidvAPg3dhyD5Kx2hMCuupdwlB
 RocKflwSvC5R7QG3Ou5acohZhI/7EttA5n9HNak6/nQ6W7C7SosIa89wTRZaDxBI6jZA
 6nu22c0dsabbTKPRKRiJ3JuyMfIm4sZTmNrV5EfWVlgq05iDO7XwdiEG/hh1w89Su+Z8
 lYmRWG6bB2qBKWIH4Z3pdYuXtD/NZMRYbJ3vfSrKQ62SvPd9P9efo/6S4Z8+SIp6ycLj
 qwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944012; x=1797548812;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Y6anduE/CyVnHUybbcl1a5MYJE47JKehQWnH/uA90Q=;
 b=vpJP18ScvrEEHA3TukYXLf6NMjwIKdo+xze3WdxzSECz2dOZnmVqrhBLmtyjLTaWGd
 d+QLTpnoW+kbYqNXmqWUygbYMl9Eeqiqx8xFlm7wZgOp7p5vLoweOuv12rZLnO2EFSWr
 LxqdEcuybBLc/YR4n4dDgNmqz36Fs/ASSsjWuPSdM11g5gGU7Dk1fEHR/VSvmd/6Fr9M
 41qwfxJMQSsypaE7JVahIRNruxZcpW8FFVKBXD8lkhYEHCUK+v2aOM9erKPEDaR3ZLaC
 qlJOrRz24IhMAav9uyvt+1fI2xYNdbgx77kBu9Pjt+3rqjO2R2p6eBtNcP6+qiR2uS/R
 hQZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEn8nhxNG8tmTzahWUUNoo19bDjGvwr2DYhmwsshl7MTmptbIQXF6ueJc/8g9zp2MIdxkDBIHeZZ7yw@nongnu.org
X-Gm-Message-State: AB4q+uHg29Hcd2zSur9X/gDUDt68zzB/Fon0758InSGGaIX4rEZCCZ3M
 iIzMpT1u2iccuRP6jMewKjKk2WEz5h6OFTtE0Qtz0yaxBKmzFNAC/Bo94yUrxUPspQU=
X-Gm-Gg: AZFdTZe7WKVM+B4M/5Uzpgj4zzEdM9rSx50AgbFNRbJQTkDfY5nKLdy00jr1XvQs1wF
 vOeltBza+xJIQE92701uiRlWEsYpb7NP/5Sa4vYlMmZ1CDnI4DioW3liRwCDySqRTMiNPFE9ZMh
 SeB75LgOTyRD7kfP/pwg5/0avdFCxsykNN3WEAbna+vOcWQyxtVDJY7uQ9s0LTJp7M7btMTWtbp
 KGPEUZG3jlzV5zJZ8JTXM4wGwfFpbEX6d3t331YUyJphS/RgqE8CAg5tsl/K53ux2751ywdwleZ
 GNDyIh+DO2dBXjUhn01PKO3JKnQX+lgwjZBJYaU1fYr0wT+w6uSRNe/qX7VVessfN4VaUi+WYTB
 LgHxvTW2MfLGDVPKp8Uvpkqz0QFrxRND3XlAIYpr8NAxaibIum+7ucWXVog/0ZYRjjWIAkdev47
 8Rqgh6zTVrPUMYmv8KtpPXDIMYLMGU6hbLHmj6Qij6Jl8omoGcyJXhsKYeS6sKpc96itPy3Z/Pm
 sTGDDPLTUTew6jon0ZFSLRuJpogx22oFU+xn3Pyr2hALJs6FrQ6KnD7kXw1vSmVk9gEt3BwQwPB
 0qCtaBdArF418HF/VYtnOtWyhq8dbv70rvC8JqFlVyAAdGdKtKmA5aKvZH4iAWrOC1XASh/M9TI
 nc9poedr5
X-Received: by 2002:a17:90b:5706:b0:3b5:32db:12a with SMTP id
 98e67ed59e1d1-3b8ba80f6famr481726a91.19.1796944012237; 
 Thu, 10 Dec 2026 15:06:52 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bea50206sm228594a91.0.2026.12.10.15.06.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:06:51 -0800 (PST)
Message-ID: <bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org>
Date: Fri, 11 Dec 2026 10:06:46 +1100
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x635.google.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 07:35, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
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
> 
> ----------------------------------------------------------------
> 
> Matt Turner (2):
>    target/hppa: Fix base modification of PA 2.0 prefetches
>    tests/tcg/hppa: Test base modification of prefetches
> 
>   target/hppa/translate.c    |  9 ++++-----
>   tests/tcg/hppa/meson.build |  1 +
>   tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
>   3 files changed, 43 insertions(+), 5 deletions(-)
>   create mode 100644 tests/tcg/hppa/prefetch.c
> 

This has missed 11.2.  It can be applied to 12.0 when the tree re-opens, 
then pulled back to stable.


r~

