Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C017F606A68D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oVqd3xdd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaae0-0005ND-Gl; Mon, 07 Dec 2026 10:28:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaadx-0005Mr-DW
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:28:46 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaads-0006mH-Ts
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:28:43 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d07494b0so45551687b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657319; cv=none;
 d=google.com; s=arc-20260327;
 b=fyr0bdt3J/Ni94udlYlPMa2PDq4jo8q3uxefZAhDt8H+SWXOOGr+JZ3uusi3ta1vVZ
 /vQ7YLR7jqRG2td9eVfndIsMOSGrzIhDPyvwg4lZxEcN8wZVqci+3cmm69ro1R3hcI2X
 TcshFkENXoPx9Uy86wflaS3DnLSV3QuabtG8UJMGAG/22oqgSzvVTtQsLTaDVtqedrSz
 NW5Lq8loxajgv9OMLlDaSJdRA8EVgkI3+zJp3+RkNZtJ9WpREyiNU3wCTTNjmEC0VB+B
 5XfhipEq74n/w51BvZVWD0Y+jBnAE5WVPFvHu3pn5zdN0xLRF0YvQXNhvEMkA2LFCYdr
 tn6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 fh=ba+O/SXZIY3618CdFzaDddeJoVfuoOVrnHQ79Ck3x6o=;
 b=WLKh9MRjCmRccYLhTUZbiCrHyc1Fn97oZCYp5GnPElFrZw9K8HG9eYtmkUCls8G1YQ
 uO8r9ctRQyXpRgxIx75ST8CVUhHAu98digNBrx8cdWcpVeju9gTrqvck5wbsVkOlcgeG
 n/Qz1IOFiOfrHNZrVzXIWJXDE7g0KNKGUJWbtv0uy6jpvvxjdFWWHlYWSmjjvqzJOYDL
 6KjRsQhnkR3oW8MOidjZDnN1+Eml6vkEsiXdptxCgefsCWHKRnUHt4+cKtALZte9xuSK
 VRJ45/7q7pNxQ77quhCw/P44b/wyid7bt8s+Mv1I/NfHwvL5oFZMyxMy56gQ7NEVMXlf
 eFlA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657319; x=1797262119; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 b=oVqd3xddn8MWunu7v5rTFwCSl7OqmK2vkX+jEXqY9LX/+XkWevuoHVK3541IdShuYV
 uaFtMCGmLC9ZYryNKKO1Z0h/dV0tSmHfQUtein2fMBM27eHLdYPoooJiUPXSjkkF6Q75
 vDLUK2p5a//741VV36c79cRyPMA9hOAQIQTyV3EtKawX6xjP4pbeccQVFRzikVA9qFqL
 E3XAjjS2QbpiytFhKq5luRql2lCoDYDYPViNWJH+EUYUpahZQvyj90OzrQfCdoyrVaJO
 UZddCMQ1/QG4s9jhsh/69M9BYFE9owszSOn1uX4GMUChq93nqh0a49C8M2v9Fl4xsJZQ
 K5fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657319; x=1797262119;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 b=oX4jBgLu9fi3koDbSktRrQ9nDaxLRoq6cKv0T42iaX/0J44eeJzUzN7m/+kuVpNp3n
 sSHhhx9nT7XemPdgzlZ+2nJuQQnDJCcuPkETgdXXAuQWnPJD1Foh7xzsVwEw0RssE8mv
 jgCMsbUUApJu9h4ZztTya23ex9KiqTq56bn+Itxd0MNDMzvdMbsDe3DTDyINgEEkNU2K
 4V7dpKiepi5cMLSqlRiW7wX/3okzSue8HmJoPxWWhlp6lOsWOetWlMbpvsRNkqdLBFSj
 KdeQqnviqaqGX7X3XnwFhaHZWnfvTCpikz8IxlfucLaI+/jXeRC6a9O8geGRXSfzZDf/
 MyqQ==
X-Gm-Message-State: AB4q+uF/T5VIrCt9mkRKGbXHkebTt+E32Ic7NnOtZLob07Cl2F/15+RK
 FaqMNE+amorB+r5U7IAUg6aiBVJIjpITS/QcsvxWN8jVTm04I/5RET42tYbkTqOdruJ7y3sTHsM
 y9jzX+YGtyzVY3MzaxuW60oc9FfhOBE9KcoSji/BN1w==
X-Gm-Gg: AZFdTZe1Hvgq0iao0sXpZhqxWuHhyfa6baTPwxhMhSm/1t09BRfugGp8AK/RXNq8Pro
 st9K/1ajuOuVKthrXE+c+jgnrMtuB6ZFzby449SCKQPNzkWKp+h+A+83X9VWDeStjWq0AORYz+N
 B0yGYcJW7EWEhOnbKYXjsc5rBkd9nTlHXlzyfDd0XsYQz+GcxXCCyERJgfi4fGQqLHHoF3n++wU
 Kb8z5O8RkNC2eNPMi8ZzQDHOGXyyqHmrKeTtpLlBbkZFnD6XQcgQ6Y/FZeNdriKJQxSwFzcFD4e
 888qaVv6Dn+qwD2wTYGt15q8AEuUqi5qfNcQjgVa83JeY1MmQLIOR2Pt+bL6kDu4XeYdOh6i8Ph
 uR6M7QFzAhsWzFJyDlDhiWzvG8roS66UuhryLgR3on6wxbVhjoxHUi1xAPxq1JuHnUBwsfJf5el
 jAxVl1NyNU9Ps5g/44zZB4kcXovIWVazAum2gEfauG6w==
X-Received: by 2002:a05:690c:698c:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b658c04ec9mr50002397b3.0.1796657319425; Mon, 07 Dec 2026
 07:28:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
In-Reply-To: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:28:27 +0000
X-Gm-Features: Aa3M54rMNj680AhKW5CCztd5MArcMA5F_VtT3WbnX2F0Z1GET9aoL0tFWTZNgBE
Message-ID: <CAFEAcA_JFdPqCt2bXUtSGu1ke_JnNK2gR2JTZSeYnZYQefXHFw@mail.gmail.com>
Subject: Re: [PATCH v2] target/arm: Implement FEAT_HAFT
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, Richard Henderson <richard.henderson@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 09:15, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> We already have hardware access flag management[0] so it's just a matter of
> get_phys_addr_lpae() setting the access flag bit in the table descriptor
> if necessary.
>
> [0]: added with FEAT_HAFDBS support in
>   <20221024051851.3074715-1-richard.henderson@linaro.org>
>
> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
> Changes in v2:
> - Correct TCR2_EL2 case (thanks rth for pointing it out)
> - Link to v1: https://lore.kernel.org/qemu-devel/20261202-feat_haft-v1-1-eda8a1a90816@linaro.org
>



Applied to target-arm.next for 12.0, thanks.

-- PMM

