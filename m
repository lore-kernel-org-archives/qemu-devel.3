Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254F5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hr2fJ2IQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBWh-0008Jv-Mn; Mon, 30 Nov 2026 19:15:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYBWf-0008Is-IU
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:15:17 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYBWd-0007dC-NQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:15:17 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cdb628232d2so6082964a12.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796084113; x=1796688913; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0818yOyasjIYeMUWAXwrgiZSq0t49Zkm57avz2NqH5s=;
 b=hr2fJ2IQeoX4ijhD4VAqBXyjd9Us6lNPFQ+2km42sJLqzMgokZlqeu1ufMyBMCf4P0
 nL6hlw8POmQkE/DzbNV3GTQJ/Tjy+fkbNyJN9A2Hj7gIATp6dCt2GGLkEQie3b/rV2SZ
 i+dLpqkzufBaHFyWBtbWv6RsCsFpPVJ5yd8X/z5sEWNqEdLguRhDxHu0eQtGzVZK7TpV
 mdjH96QkedaOkgKokNgKO3iDwXy9+yS38hsuhXCtZX0texUzOR13revRcMEzUgM+vci9
 PcULN4CJAUHtp7ph2NmjrkUJb7ZOMXtzO4hzlvN+jLHedAu6x/uAwHZXgixyn2Clq30q
 CCbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084113; x=1796688913;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0818yOyasjIYeMUWAXwrgiZSq0t49Zkm57avz2NqH5s=;
 b=BK4bWWE+Cb6S7x9KYH3CbebFz30gAPrNOeTJ+yPKEGa8gXvsSqMf6QjwaeEjYQDdLg
 4vazOtQqUjL+a2TapqO5x6p61jDh/KU/alXQAxvubE39gz22daOl2Cr0OfWoz8bwAVQA
 BdEAaWA2kDnS2JjfSDGFdpzlgOkInmZMqrTolAhKHog/3wXsF4bO0a7oEWpFHFaSi0W7
 gfJ4QfVmjFdMnbvQm8FeT/8UuRVUboZ3tdjP8snlBeUKsYDUkY53SEplV20ULg8gxhzG
 tdzaF14yVn4ovlfaQaEROTeqya9HlmFTaIwVwmzlVtKKrzd5xh+uFkXCQBWEPKttuNLC
 c2GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFiyVscZGQxJu1PtBJgVZU/OsZuwS1DW2/LafOwDi3feiaVyfmF8DhdXmdGnbpWgxDqz49sK/luvf+m@nongnu.org
X-Gm-Message-State: APuU4Z9WJ3sZ6f+pGRGACX+gZZ8b+kbvRXPv3n46/9bGw4W3/2gdIluH
 4Os7sAuc4XZd97EKnDwqQiDlH/S7ATZD6CxjWwegvTfyOyFgqGT3umqxFQ45L6UjUgs=
X-Gm-Gg: AZFdTZeS9gEkOKH1ybJlciaosYKDEDeiMu6n0TmNbx9+mq5B2rUc5ZqDreM0RV08IuY
 APAoMly9SJAa63NqFcQsIWJ2/ot56I6nvWyVKCacxuhM6TCUHrw8wq9rx01Yj4b2/4T6QLuC4s/
 O/kqyK9aaBiyjDkG3fye7wZrM4AdcRJ3XZjt4y6wRXShfFibGR/Tao/c1FUXdBnDdIgL+BMu7h9
 qneDWN51I0iM+jrtHY8lDjpyKdXhgbjcqMKiNTGxpe2udumitixoKx6G5O5D0ZihSk/0ZptZ48A
 9NfMEssqdLTusUMhSLIyUKFGMXfRbco7qgZJHEaOFhTlkBH6VeIkq96UpVA9yEINBm9x6xdNWAV
 HtZZn9Y2MepvM2dwa+/tmq5yyU3bKdrYKeHMbdLZ0yoKx0NVCa3HTFp1nySdXAp/DG4va+pCp7I
 TMbCwfyWHu7BArsEYu2SCWCosDuZhrTpTPyZKavwvGDOh+1am5tVMmk9g9ded7uOXzw9T29Dru+
 LUeB4djNN75aE/ieNdUSme0iOLDM8Au/30W4qS/sNbN24r5FfoR8JmoxeUz6TwRlViSMsUWkVO6
 bIJcrDI1gYEgpVO7TXwM4eOCSeecvW2CD72jP52NHY8vs2/QZ7R1Wy4tyC/hx+F4M3+/Zjs=
X-Received: by 2002:a17:90b:4483:b0:3b0:9deb:d991 with SMTP id
 98e67ed59e1d1-3b41c92cbb8mr34922067a91.35.1796084113319; 
 Mon, 30 Nov 2026 16:15:13 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfcadffsm18670814a12.9.2026.11.30.16.15.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 16:15:12 -0800 (PST)
Message-ID: <03dbba21-60f3-41bf-b416-73e7d3d6f7fa@linaro.org>
Date: Mon, 30 Nov 2026 16:15:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] hex queue
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 peter.maydell@linaro.org
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x530.google.com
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

On 11/30/26 10:28, Brian Cain wrote:
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/qualcomm/qemu tags/pull-hex-20261130
> 
> for you to fetch changes up to 23f93333cd0a9c82f9d1e0d920a9b194426fd8d8:
> 
>    hw/hexagon: honor configured RAM backends (2026-11-29 20:59:24 -0800)
> 
> ----------------------------------------------------------------
> hexagon: fix page-cross ELR, p0-3/c4, fp excp

Applied, thanks.

r~

