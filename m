Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA5E606A332
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CqERT1uL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf1jp-0000Ok-31; Sat, 19 Dec 2026 16:13:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf1jn-0000O2-BM
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 16:13:07 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf1jl-000803-J5
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 16:13:07 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38aa42d64daso685592eec.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797714784; x=1798319584; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FvWOOSY+OB+g40qBL2XDq6tQ6OSY5RaY/3klQ7x1A5E=;
 b=CqERT1uLTXWMYSYyGJcmYWrLLcqtGgklQcoW3hRJUsiI0KiPVXCEKbZCsizam09Uqe
 1jdkLWxWBzchzngZDVY+qJ5xoRYeLMqYsyVXpoDzU331+M1CGihxlNWnWXcfQg2n+mLu
 a/kWeyYc1U6/fg/UYQIrzFUIAkG+f3AYcZjmuoB6n1NXi5VrlhdpXqn9spcM+Ss1IwAV
 QqrnH29X4lfuh6+irIIAI95ppfLWcPrq1E+0GFfm/soY4TpWZ8DJ2H32yr0enTkjA/6R
 3pgIXgtxPU1BYAtaGNGtQ8wYD0S4dvcFCugj9yArfXTZntKA89TcMXvuaXuoHuOfiQGI
 E7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797714784; x=1798319584;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FvWOOSY+OB+g40qBL2XDq6tQ6OSY5RaY/3klQ7x1A5E=;
 b=vZSkP0ZX/J6xhGQa+gNkeIPBeje3tPifvVCrWSAkXNThzHZjmOw7uVeNvqE90vfw7D
 dMImA9OTBcPZI+m6r+F7xRCfAZLTcFZm3B+qSJ7wgmtD2Z0BKOcJV5pfl+N4CAmbaA+/
 kj1SctksjKayFOzT7Z+v/PjWtaH17Cpa96Bu7c3Bf7dL9CfdTOdFgho3Ss/ocWn43SNL
 Vn1NbeINXl6UTky+t/r1GNqxJwghs5vhJ1lBqKnP5Tr58VMlwT7T1gdICZlCUDA6/13P
 /TNvQ8PTVj9tcRc4AnMTqJEN55KYqyxyrPlsFV0RFz9SMCorLGtZj0ZQm+uXXrGSnoV1
 YItQ==
X-Forwarded-Encrypted: i=1;
 AL+hErETEBdaMDGbEnSYHovhy4bMtpLLGm6/zBmMiW2Iud0wzV08XlyxPyQfQgSc3WWmRULUzpKP1CEoL5PV@nongnu.org
X-Gm-Message-State: AB4q+uGF6/MgnbNq00GHo57lZI3fEp6LPagfkNAq0zJxr1KKrkb2DqMz
 E3ir2NhSruhDET9yuw7jRkRYXm1mT8ZiFqD5pvvm49gM8dFhkz0RGa02aRYeZzSMyWM=
X-Gm-Gg: AZFdTZffunGExL4SwatoiGcuh9dNKFbBCEvmfTrzD8OPR8gwsqyF7AInGfXmefJc9xx
 HU5fB7e1smGRCki90X2PRVGO0ZZntqL6OHym2/g7vcyoTR+/GUT53QlxYl0sbMUmdgtcHx9lR+p
 uxm+2refLbi3eATH2mHdQx+m9XxYW5NRKcwFnNGDbE8x6uSEUiQxeIEFVa5wXM/dSMKr7n91hw0
 3aQDDkuirovhIgRpk81xH1Ms3QPC+CeFib27EiJEhqE4QM1snkR1bjjs9wGIpNyDeBGrAgQei5v
 5VvrSHKpELyHzdY+LX1teL2dxxPCjqHwq+iMQoVe/jne9AUJz4MvlNQ8KjlbwhBIUDNTztP5o+p
 ES2VdiYVQkcq4W2MiHkaFvZ+eIC6Kl5fOlnPEcuMqtaMsWwRWsONOoraA1XzdbHinUrtLreRFxS
 ziLNJIwKF0oN+nzFlgPG1LxngHPXJREySssCxOeXTbLy8qj94eTKwQAM40PirIa1Y4I80kHtkYU
 7EMYORIVnR70ZtfBUr67pVX/EXLaawgrd+OGaFL9eS2Owasj/Fk0/9+9wUE6hQ8/FEdYlyJbK6f
 QzMphtrxFLcw9+oHKYfNuIFhWhRb2seb+mIazP6ppTaQ5No/D+ew7R6JKVljd1Hm+erxKMkPp/C
 IPEYlbJE2YezZI6o=
X-Received: by 2002:a05:701a:cc1e:10b0:1a6:53cc:7454 with SMTP id
 a92af1059eb24-1c1c3fb5c5cmr2139271c88.27.1797714783903; 
 Sat, 19 Dec 2026 13:13:03 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm9622517c88.10.2026.12.19.13.13.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 13:13:03 -0800 (PST)
Message-ID: <36706359-bdf6-4d81-a5aa-32d6d80591d0@linaro.org>
Date: Sun, 20 Dec 2026 08:12:59 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] Migration patches for 2026-12-18
To: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>
References: <20261218211442.1328157-1-farosas@suse.de>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218211442.1328157-1-farosas@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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

On 12/19/26 08:14, Fabiano Rosas wrote:
> The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:
> 
>    Merge tag 'misc-next-pull-request' ofhttps://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/farosas/qemu.git tags/migration-20261218-pull-request
> 
> for you to fetch changes up to b8773a265f11daf572453849ddd3cefeede9398d:
> 
>    tests/functional/x86_64: fix race in NVMe live migration test (2026-12-18 10:43:07 -0300)
> 
> ----------------------------------------------------------------
> Migration pull request
> 
> - Documentation update regarding security
> - Const-ifying VMStateFields
> - Checkpatch rule for const VMStateField
> - Fix for NVMe functional test

Applied, thanks.

r~

