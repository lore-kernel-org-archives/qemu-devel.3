Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA8F606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B1TqxAbq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVvE-0007ip-A3; Mon, 07 Dec 2026 05:26:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaVv9-0007iS-Ud
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:26:12 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaVv6-00035J-U0
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:26:10 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4f4095a7aso23156927b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639167; cv=none;
 d=google.com; s=arc-20260327;
 b=d8rM+RVaNtm/fiqeSzO+E+gJbs+Tn7q+R96k4glMBOn8FS/AVjG8e9zz3X+2zyJwii
 nz3hXB67fBZNG6otjSFC583jjgCBfYi2SldGUtpoqqGP+e3DYvLtfqa0K0tAtuJs1Tuq
 Oi9kn4iVtfS9Y7XA/lLhjHrqGv+y94GZdRQe4m3vgz6hh9gYU20bALQgrQEH4A3v/bhd
 XnmY0TS1pbpwUQOV/A97shcoVToLBVsoiA9mtjlZZFUnNhqZL3/irrHorfQWj3eb/veI
 noJkcZnFUs15FY7AWoWIpu6c175WPYF8L+ibs+g8RYBoYnv3pr1tovsTZDY8fzyBj9RL
 SGbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=x+awmqFo3RSMApIAEGKuDFQokC2D0y1STg2CiXSFwUQ=;
 fh=gtJqCcTUF/h5PYfR3p0XkJJJRiVyhYsz4YRNTsVIZhU=;
 b=iuZu7Wbwq9b0R2FVN1aWcrjZQrBJB94+qdzRz7jHkdLc/N3PuGgx3tFiLFjPQA9KHx
 0PUgGLeYhC+3oqO9EuqfY2DvWefGJZ2zl1elsS/xXOak42KHjGJJdrkxQ+J2dlchQdtL
 EIR6jk5yE9ti4YKB1cth2hyebKGm3XZq8tC6YrDiY9Hb2pDLnVomG8+0SpfN+4EeTGWi
 1P9+NmxXFKAXvtEgHyz54XecEtQb258dhtzQVSwXEhpP0OV/PGQeR4p+sw2a36FJiG2X
 nViSSyIq83L69k8U92xTGW859o2iIeQI+x/Gp5LgxddCcxEtpsXKoJe3JpzH8W3VtUzq
 0WIw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796639167; x=1797243967; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=x+awmqFo3RSMApIAEGKuDFQokC2D0y1STg2CiXSFwUQ=;
 b=B1TqxAbqeeaLD7yJMXa1D62DkXm/lnAxuRK56qiqwcqopO35KQ+Cu6e/Thlwz+cuNy
 cWVFYCYPrmzYy3KxUAAB2oLRvPdzOd6DZwwTXXCKqEqby4j5eXV9wdDgGBmz5/J0fUoG
 BP7JQ0bK0FBGLD5kDxfE/pH6iDYJuxvpNL3Mn6A8OQOWaZ84px4fMjHZDO2CgvjRxist
 YsEqVDjqZjQ95hZRPW6wzaXZIKFnyhI585Zw2IaVgaE8dG5OcdRqv6FpZ6Hqhd+FROYm
 g+EOJhjMaBiFKQOqZgnIxx7X2M9SmqRF52JXYwif93nE+dud0okcxUXWBE/x7nmxYacD
 ozHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796639167; x=1797243967;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=x+awmqFo3RSMApIAEGKuDFQokC2D0y1STg2CiXSFwUQ=;
 b=ZLH26ndw7TEGPjwVPDM/DJ2UO3IaLemJhw7iCdoa1KdOlkxMAd4gb4ggbVl5iIBgDC
 4F1rVAqtQF46eA+Y/onMkrB6JOd0/FEcpwYfwFQDgK5yWfpnnIcLjhHq/lZPhH3TZ+BQ
 /kiBGncW7EseLWOHSpA1vDgDm1rBOu4E43UTExW2k4HRwwbYEbCA5ppZ6VdvLn48qKtX
 27QB3pJUDTVXgjH1TCIivGvaMXcRo+38xX4HllE4waG1YoS+T8zmSMMrWtJFDEl5u9tO
 SApl7vokmzoR6TN+2GC2JuQaLraVFjXtNiyCMUZ+4QdUM7fLvfhutyl5QZPLiRKrz4Xs
 BFsw==
X-Gm-Message-State: AB4q+uH0S5MTPO5rapT18tp3c1Wv2tXpfpNnzBM2qui+gmtBBxVYjrWO
 phoUISxxmVjdegk0ljdHVCE1bLHp0XUBi4FOb4zNMvlan/ZHjFTHAfdzx194lGma3aW/k95PYEG
 aw8a4MhfiSmoSh9DzP9dK+gYD+4lRWqAzz8G/H7TJyA==
X-Gm-Gg: AZFdTZcCYh0cJbNaUfwoFLbCG2VEOsHvX2wQdUNQSD6ix0Ys6vBA34OTa6oZ8PKVNQu
 WmSDNUbaSycQBiLWdpCCsjcrYu8XnlFya8GS37360dmw2XHhdAg0NwUqF7F+nYPPtFQ/t12Zn4T
 WXufkxIryELzIyBIktr18OamtRaZgddX0S3y2klk5Y6sjrVKt/aNxmLxo3BGKdwF4wxrHZSvw8z
 xUj1c/XKVDQmW663UyUfWty9+ahxybO0j5zAourPuKfYZwc1BwDbiUr1KI7nU3IaapMsqqZW+o+
 pkCtE0eGCQhqqutaplTb13eZUaROpwJdCVYxw6oi/BBKzAxK/V3fw+QjtsaJ7bZDlmb3w7ONH00
 QUbLxBzShtJXFwDrrEDOok3IYn55wQsxZ6mkjKNSNfF9hiKRfmJ5sKtUaQC4Lgv7W0m1C1cDef6
 m3Ma1/BmQwUXnoFCJteAkY
X-Received: by 2002:a05:690c:c502:b0:8b5:942b:199a with SMTP id
 00721157ae682-8b660d4bb5dmr50378877b3.19.1796639167307; Mon, 07 Dec 2026
 02:26:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207100641.88850-1-sergeev0xef@gmail.com>
In-Reply-To: <20261207100641.88850-1-sergeev0xef@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 10:25:55 +0000
X-Gm-Features: Aa3M54oyWyQcDY3goBvN7dOOsU0OMSyAZd9cQhuk8lWP--HaDk8QlQjbA-9taAs
Message-ID: <CAFEAcA81tARxa-dJ7SAvb7uUsoDtFHtEM2vep2XFYt+yQST2Sw@mail.gmail.com>
Subject: Re: [PATCH] accel/tcg/cpu-exec.c: Wake up gdb client after WFI
To: Aleksandr Sergeev <sergeev0xef@gmail.com>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112d.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:07, Aleksandr Sergeev <sergeev0xef@gmail.com> wrote:
>
> In TCG there is a logic to wake up gdb client
> after each TB executed if single-step mode enabled.
> But when executing wfi we won't reach that logic,
> cz long jump is performed. So after executing wfi
> gdb client is not woken up, and the next instruction is missed.
>
> Furthermore, wfi sets `cpu->exception_index = EXCP_HLT`,
> so we cannot set `cpu->exception_index = EXCP_DEBUG` as we usually do.

Why is riscv "wfi" halting when we're doing a gdb singlestep, rather
than saying "make this a no-op if singlestepping", like arm does ?

-- PMM

