Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CEA606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zjqbk/jk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWaP-0007QX-G9; Mon, 07 Dec 2026 06:08:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaWZu-0007KQ-V1
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:08:20 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaWZs-0004Zh-1E
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:08:17 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b2d14968c9so27526297b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641694; cv=none;
 d=google.com; s=arc-20260327;
 b=AEPlc6+jQrO9nPTYpK5K39VygHUKd67X+9DFCr56FbC2dWusACkkC7oAXOwnUOiH+E
 ElLPMy+RdBiNhcxdEFsBedsz9g/hiYDk525aFbnC7f50hJVzM67WVdkojke5m47niPuZ
 V56naXB1Chho2OajwRECu4uJd0yNdaUrSGXtiPXOxXIJN7SlvGB4y2YVbLIxiW5FYLxT
 NRxUNfU3kC2BE1XxjwUG8+yrllKHvOSCS1MXHcMlvVi3ZsCIBh2jf+h7a5o5e2gKRxI9
 Ksa6Asb5JRJd11MiSqU/C+WPQZp0X/nXH7KusOnSMLmMU14lgfloTN1VfEk6hkIzbKE5
 ujKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=WQfNvaVqpOH5bE5ipmTYT1+7n7+rpM8m2PN2KhguukM=;
 fh=CmJ4MgOko+ErjU8xY0PgKCywIm+Mx4nImzt8TmJxXMQ=;
 b=Z6DDMolacHpEkFvb7FzBaw4eFZmgeXyoQGOzXG/cGzgztVISN1upYXiRunqI7OrWuT
 4vGi6KpVosVRcllUZ2KETDDJI6uX4npz1q6gTGlh1oF1oSd8SBwmaSX3t4FVgzTYKuZW
 DqBqjNzDZwoZepR5rW14edHytekSHofIQPII0iw4GtocByi+BV9SU85F539vNCSfe9fL
 QbGd/sOz0c1HkiOeSCaY6FWrCnvccIaCmCroyuLgF5i0rPXXPrLI3+OYEXm0ApmhTroB
 42/ng0gAPWFfIpkzXfJ4wq/fodrLffwz9N4i+iAJGbLQrMI//7ABa7y2r25JtZpYUoeI
 4bHg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796641694; x=1797246494; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WQfNvaVqpOH5bE5ipmTYT1+7n7+rpM8m2PN2KhguukM=;
 b=Zjqbk/jkpouQZMGop/rLSY9JwUD/xvowEXbSjKUgUMRljsXzXeFF6aE1UncudNNqt5
 wpTfteuNKm7kFewURqdjXWVA3mAT0B/4Bnu2bWvxeFLmM2KcUT3kJFJyTRdbSGcydHW7
 VH4X64U3ZIE9wu35W17lIajZzUPq49EkqEzHDJJ3GJcz6XacRQOOfxZ9i9jt5+eJUydB
 QfnMeuvA3KdrPpcnaJ2gv1XyqAbCFDdRoSal2fUJXoL45gBFGBC44G9SNXU9oEt0J8hV
 azWncRzK1sMhuXj8WTOu3h02A3tYdi5lukbkbUEs5jLjg2TDt/cpdhMtRsxdayMTxubA
 OcJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641694; x=1797246494;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WQfNvaVqpOH5bE5ipmTYT1+7n7+rpM8m2PN2KhguukM=;
 b=g7e3REx+KFQm6J3vizah5dDZDp730ktkFScBYMPNHdzYQqfWJObsBtC8NhnQidVPcs
 yviTTojeLhdl2+fMyEE3VKD15QvYE0uFDy5aXb+nTY+SqA9ZT0FeWoFCp9UWpg5+qEmo
 XsZWgffzrPb6tGZNoAugSBtPKsCSUTT3Z+62guZ+6bfaU6cWM+D1cz53eslV3kIox8Mj
 P9OdUlhlPl7bENN/lGXt/33Wz1rhh1+q1QHQ+FKQxCHdCQ/yov6RQEa8dROWMaLsvZN9
 OoCe8kQZBGQA2JiqsCXZS95QB0sUF1ZYT0NUavGAGqfI+etR0XUlf66Sx44uLB4RXGyE
 csfw==
X-Gm-Message-State: AB4q+uFQzGePmtCL9DLEv9NhTTCNdALHGN9kXBknOEn1toAHc7lZbe7J
 x7zahqZsq5zI8sjB5aW/qVnf3cfMfE8h4B6rF3kczqweNCuLf7ABFgJnUI7kUsZoK/wwqoqlPXN
 ddToRapzq35DzQ9UDke+/jo3fFf09h9bU1Ww9ISABXA==
X-Gm-Gg: AZFdTZd7uoqO309bf7OZPDWmbn+tLARHNASQ8/arBAzzY885ekaTZGK1deehy5BA5t5
 YM90DO8FSez2sYzk6WbFeisQsY5cdu6mOcCwTsxoLxkRdjBt4vvkLogA6tQMNzZp3rOJJNHY06o
 YoD2urKHABASBFneTnlv17kTWfXyZT5KMIWvyHY/keE+H/NngEhkPr3RmpA1UF1gLltqjkK4//I
 J6ntpzYkNnDbI/5iZurhLweDE0XjFmpBBf3MYn2xP56hVdgR8eFFaWTssAhxiB8dBgKOlS1Yfal
 fe5WBRQ2LdWHh5wlYrn6gSiL43kuMoSKPwNb+UbQtd9aPvSCYQp0cYm+O8Bz3QXv2XVeLfigcna
 fg3A++v+jdryDXQC2Lc2fTleLF0jJDTkeVEduFQiAIrF0ziLYpGIGHLJSYJzB1Gdt3pcyA2K6iy
 Nnb2imbANfjNlr8epx6KAj
X-Received: by 2002:a05:690c:68e:b0:8b3:ba8c:2e77 with SMTP id
 00721157ae682-8b660d3c97emr32685497b3.33.1796641693825; Mon, 07 Dec 2026
 03:08:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
 <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
In-Reply-To: <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 11:08:01 +0000
X-Gm-Features: Aa3M54pxLhg36v0RHzda9ZwrwWNG6kbOPQEdRVdzQzmz-c6qWa1vpQmVuw-3Cws
Message-ID: <CAFEAcA_Vx6AS_JeDKvH7-kD0ctUH1HujgFzqg+_VTtUjSNOTMw@mail.gmail.com>
Subject: Re: [PATCH 1/2] tcg/optimize: Use 256b integers in `TempOptInfo`
To: ash <tnuha@proton.me>
Cc: qemu-devel@nongnu.org, Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 03:20, ash <tnuha@proton.me> wrote:
>
> Signed-off-by: Ashton Hunt <tnuha@proton.me>

There is no commit message here. This absolutely needs to
give the rationale for the change (probably backed by
performance numbers).

> +typedef unsigned _BitInt(256) BitInfo;

Have you checked whether all the compiler versions we need
to deal with actually support _BitInt ?

-- PMM

