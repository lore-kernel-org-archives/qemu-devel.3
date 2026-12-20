Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82522606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 06:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YKlOBEOq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfAbl-0006cK-Gl; Sun, 20 Dec 2026 01:41:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfAbi-0006c0-EP
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 01:41:22 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfAbg-0001uY-Ru
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 01:41:22 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-ce420ef6a49so317513a12.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 22:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797748878; x=1798353678; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0MmsBL1zISoR8qbi5mdxmtHbDQfTJMjqyoAR3t3biQM=;
 b=YKlOBEOqiofSWCqLQe5EqW5zrZ2g/jmHCCdODnxWRY1w1I6kZZzwrsIRZVsNNpM1bR
 zr6gv/X/QHvVu1EXywu6TfzJFbgyEqwUPRydVsb5KrdWYhwWkyezobci3yUlqOPmORkB
 LulnNqzY5u7qweYT8V/VRxtd7bei57Nzk+EZPLlbKC/gkWfX559eSnH9ivDGpm8+6AHG
 VlALFncgomFg+jsWfSqEVbPMDQ7x6+7dD7CdJYV09Z4y7n6oFtVnehKcD/q/D1hpi4FG
 nDgKB0c9Kg0nezUziy8DkMCcT0mRLJAGb7nG/2fovVkByB5lhLZCu17PNy3pgKrnFuNl
 7ciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797748878; x=1798353678;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0MmsBL1zISoR8qbi5mdxmtHbDQfTJMjqyoAR3t3biQM=;
 b=YV4B8ZyCjDZZ+pv+skyfBGfldLhm7JnzQ296+tlNkCh0TJ7iw4euRaydPQ4A8Hg1ua
 r79whi3LFkKVQYdCXmpaTvx0R7gv4gLGVOPcskyoG/6hxOekWsTAO9XLwVpB7sk2xOQG
 EprkHFvx+cwXQT6nB1GhUX7+F+nus0zkRaMe06cVyru+bX96c6dwGypsU15naUyXGh2N
 dpWRKWabxwq3LwIiljOSN88vRAmQ5ixtnH1prs4ZuQ5hsl9YwJib+fhM+VHzzQx1Euit
 1PwUqGis9Ccf/6pNWKmSzRsZU8L73CLIzzPoxn6y0I50RLLcEB1XJ5NYLf4nKJrhrJ+D
 G9fQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2tRxbVZVPOG1MSSeUN1h6mjZ4lNE/6lWZmCQQ5+RdwExsP7Sbh4GaepkZLWZtcusnY1CY3lSbARhm@nongnu.org
X-Gm-Message-State: AB4q+uELybE5ED/Flxu8c9ulfTSMxqteAejrQH4y7yQBgFWwdpBvumOC
 JtQiIw8JJqTZZybkNeqtBRglMA1SD3VcSaZgQpGi/27CxLIIqk7E35Jdsx2RCsVVpk1PPKuptIq
 A8jsI4T0=
X-Gm-Gg: AZFdTZd4YOt6ERTejJ7pP2BrDEupcupsRpUr3Gui6snl0NpXo80ADC9BAvLyNVJxm2o
 7vFnJYkYKXiSzI94mgLQquDkRpYu0NuHintI3sQawuSQoXsbBGj2DSg/DMmvHxqP7DL94lVwDdv
 nLctiRqbO6Ya2n7D7LNj8z6UzBPeG0bjZGFSKGQxskPGpi/+7bkwuJZbaFtIIax2NHhG+LHMUCu
 BDA/JoOJgTuS0qq75da3ft1h0Dxv7MEuX0Z5Qh0qKO1qc8aVW1e3yNqKYyK2WGf/SastibQcXfB
 dhoNxcsUpL3pj7Fd9tkC4puOWA+UyP1dFzTPsG0tfE6gIKQdUlfOgnMHNzjy38SJVg00dOVP3UL
 NEMKk8bUijLaCYdkagQPaPm/uN6C/Qlj8LIdV/tdKjlZrcmWhExf+gswF+W+BS2HTY5z65kYf9S
 EL1Dx4TEGYjhSeFEhFm6bQxEoIpjG9GdY7hDJanT4x4jY/LfOS6WMAjeN5FCByTuYW1ve/ZMBPm
 PbfBSOczczooOLz2bxmGDYIImMltQzl0CVQPIvz5+AW5qMCVh/BbMV85IVdqYrNCgJCx8eHL7Ya
 z7ahZG2+zBkW2PwnRREt9U4hk9+hhfLg4pqNmDdACFeYig9E1ZMAcJGF5g/pXRyAuMryDQ==
X-Received: by 2002:a05:6a21:328e:b0:41d:45b5:776d with SMTP id
 adf61e73a8af0-42cb6cb1e4bmr2230625637.33.1797748878425; 
 Sat, 19 Dec 2026 22:41:18 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d1456f6sm2791703a12.15.2026.12.19.22.41.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 22:41:18 -0800 (PST)
Message-ID: <bd8802d0-0a70-464e-ba4d-1b9194739c23@linaro.org>
Date: Sun, 20 Dec 2026 17:41:13 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v2 00/18] Linux user updates
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>
References: <20261220035808.3555-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x531.google.com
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

On 12/20/26 14:57, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:
> 
>    Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/linux-user-next-pull-request
> 
> for you to fetch changes up to b2e96da7f11bdc4d9730f75b2b25d74b80f2e5aa:
> 
>    linux-user: align target_time64_t like a pair of longs (2026-12-20 04:50:47 +0100)
> 
> ----------------------------------------------------------------
> linux-user updates
> 
> Many patches for linux-user, add MAP_SHARED_VALIDATE, hppa stack- and vdso
> clock fixes, new QEMU_MMAP_TOP option and modify_ldt ABI fixes on x86-64.
> Additional parameter checking in setsockopt(), a target_time64_t alignment fix
> and some more syscall locking fixes.

Test failures:

https://gitlab.com/qemu-project/qemu/-/jobs/19154845951
https://gitlab.com/qemu-project/qemu/-/jobs/19154800009
https://gitlab.com/qemu-project/qemu/-/jobs/19154797352
https://gitlab.com/qemu-project/qemu/-/jobs/19154640750


r~

