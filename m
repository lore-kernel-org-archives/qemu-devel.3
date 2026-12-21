Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A69606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TD0slF2D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmnA-0006vQ-5a; Mon, 21 Dec 2026 18:27:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmn6-0006uy-Rb
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:27:40 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmn4-00067f-UI
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:27:40 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so204082c88.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797895657; x=1798500457; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sCLCD7zjHl21+eeyIM3EBDDatfUkyErKo2ntElh0EzE=;
 b=TD0slF2D2ORQJZ8hlzRhF/9mMmJy+2wglRzx0PxjPt/C7jJT06gMHOGgOFdgin2u6X
 1PtZjIUhEkRvb1iieZ8afLkKQU62CSmI5Pjnwju5E0K4ByX4oqZFbFbb+zSVMJUT9bwj
 TvHKC436b4XdnjKHHDGk3CRvLPMLakayCp3f8DveBj3Nq7thowWr12y8+JhgCdmd78X6
 hjnwCyEU1S1TaP73DBTeWldjabAUglGU2d8pwPtaUj0RuIUVDwAhNiDqxgTrefuFijV7
 6tGKOr2yWU26e1vUtR5I5PUZSfi98oXDeJ9mPmxufP8b6dabnhqsiej3kMRLxkHlvNig
 id2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797895657; x=1798500457;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sCLCD7zjHl21+eeyIM3EBDDatfUkyErKo2ntElh0EzE=;
 b=qON6oa/d/4qXnauZDcI+ce9tOHhUcXy2HZw26Y/3V9AGIqFPH4eDZZfAi5eGElvXMe
 i2rA6bJ1QuTS3r1D3MD1Iq6QEFhujFXRp/1QWJHmayzJsTflnwoJcYx8OejxBv+KLdbh
 H5YxePHSpuRfgU2cFPgMTJ0fkRQhpTTHV2jdz0dndV7XmSEgNxQ5Kej8KyzPJAwjxwWo
 kqepDDnG4hPFlsMzaveN6iFQ/UuvwEIVn3yV9lSQmzDojnYBIQAwCCy/NMSfsrJ/nhAE
 IlM/eorU8d26iZGlfhFa3nkqqvO9+H3LKep9NJ/2rfY+YHibFQQJZfAiQRHfMY0Vk/RQ
 +qdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGxjW+htvfxp6UAr6MRIZp9Pei+LMw7edvrqAjg9sb8E/iGVUAGs68QPmQNp6US5Rj8h3E04GQVblFE@nongnu.org
X-Gm-Message-State: AB4q+uFJG6pInlS8y0B3/Jfqu31E0Ieijnssi0l4WxeLCc7/sAWkgBEx
 1fOdd8tmr7GmUDBFfffyhpx1nyJ8JXEAqHKkecsRU3m2o9lL55fpstjIDeG03MtmrwE=
X-Gm-Gg: AZFdTZccF7Vq1/yiFvTLI77kmsv9uTdd6zHonOsA4IIPloUlqcVYq7f/i3WBL21hNZc
 9Hy2a33NGOwLdd2gLV3HoYLii6tl/+QPUzrl4S8NJGbYs8wNb66z2XBiCuTSxE1+PJbAYLz8ug7
 5nRRgRXZEuTOGD0Q5uzB5GFU2uLj46zbt31DLyW9X9MaKfkRQ8ohhYuBEpYwfK0iImahnEsHzXw
 KJ2FUNTRXQq3+Kn8Qg4FVQ+ulU7VcPcRbqZgzq/VYzvzOFjttZrTdbshwuCfl90BUMMF4zb2Ig6
 +GKKSBodDMvr/0yrIjH7sM8ebGO3tcKKx+ofOCTnsdP3r4isX5e+Y11Hp6/3EnMEUlnHWLqcctK
 YJgqXONEY6nRi8B2cncncUG06+ZZhkIb2afogDVr3GeflJBXmOtrNYMPmvZYQ2UlJZvkuwVCwsO
 VOsRAvMwea5EdW2m1WtdxsBbAQa+Rn+8BbGg0KIxY9sQj5D8MMm8j60DmvWEo5xvfvYigodTA8x
 LnaVYpBc3oAd83C24GFTQU5j+JbjequbmHmCOnIrethbRzGN0jqNmCOc7m4W9eih2Hc8CjgSajw
 MbyXDw/ztXPFf1HyAItl04HPKzLhK+q5qkJJhE+ITGrivekazSlsgE35XUZdh9KJxm0uKQ==
X-Received: by 2002:a05:701a:694e:20b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1c9b76f902dmr152244c88.5.1797895656941; 
 Mon, 21 Dec 2026 15:27:36 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm26790139c88.12.2026.12.21.15.27.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 15:27:36 -0800 (PST)
Message-ID: <4e5ffaf7-efa1-406d-9c1b-a40acb913dc1@linaro.org>
Date: Tue, 22 Dec 2026 10:27:31 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] tests/unit: exclude test-9p-internals from
 --disable-system builds
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Peter Maydell <peter.maydell@linaro.org>
References: <E1xebYb-000000007rg-3yHd@kylie.crudebyte.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <E1xebYb-000000007rg-3yHd@kylie.crudebyte.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x1232.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 04:10, Christian Schoenebeck wrote:
> Only build test-9p-internals if system targets were enabled, which fixes
> the following compiler error:
> 
>    Compiling C object tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o
>    ...
>    In file included from ../hw/9pfs/9p.c:35:
>    ../hw/9pfs/trace.h:1:10: fatal error: trace/trace-hw_9pfs.h: No such file or directory
>        1 | #include "trace/trace-hw_9pfs.h"
>          |          ^~~~~~~~~~~~~~~~~~~~~~~
> 
> test-9p-internals are testing specific 9p server-internal functions by
> calling them directly, and therefore this test suite compiles 9p server's
> hw/9pfs source files on its own. Those 9p server source files include the
> auto generated trace/trace-hw_9pfs.h header though, which is not auto
> generated by this test suite target; only by the 9pfs server target, and
> the latter only happens for system builds (have_system).
> 
> So let's just disable these 9p unit tests for --disable-system builds,
> which is consistent with how it is already done for other unit tests.
> 
> This fixes the following 'build-tools-and-docs-debian' CI job error:
> https://gitlab.com/qemu-project/qemu/-/jobs/19106408934#L1624
> 
> Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>   tests/unit/meson.build | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Applied directly to master.

r~

> 
> diff --git a/tests/unit/meson.build b/tests/unit/meson.build
> index 6e7dd2829a..185765e44f 100644
> --- a/tests/unit/meson.build
> +++ b/tests/unit/meson.build
> @@ -52,7 +52,7 @@ tests = {
>     'test-envlist': [],
>   }
>   
> -if have_virtfs
> +if have_virtfs and have_system
>     tests += {
>       'test-9p-internals': [files('../../hw/9pfs/9p.c',
>                                   '../../hw/9pfs/9p-local.c',


