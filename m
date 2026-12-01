Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7947606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6lWCBjX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNZF-00015B-R6; Tue, 01 Dec 2026 08:06:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZB-0000xi-3D
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:06:41 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZ9-0000Mt-3o
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:06:40 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67db763cec7so11909554d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:06:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130397; cv=none;
 d=google.com; s=arc-20260327;
 b=lXR6P3QevMPrRrYlX8sjvT49X4saM32e+2Kep+jrH7+ZFH4EEle1WZ/1Qz42oI2KQ2
 rXF2wr3J385fh2pBXExjzHbbeiQKm/cJ0ROfcRZ69UGh2w9W3k3qkr1NruDM7iAuq83I
 UufaqBolP7XL1YGdmpXSXai856Q3IZnsrvpDN7G3EYCVTEz5/t2DxY/wQSi06AONsxaV
 JNUPSKhujzeaSdyWH2ZMQZIKVk50q7DL3Ad6s3r6nwGNtpXaefTyT+x69t5Zjo+7XxjT
 sLPHjUr3Yz+UW+WElVwrDE34OX3MBY5jVMCxfxQM0B77M1CTJAlDKKnanljl+IDs2MKC
 b2pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=SS13OslNRolubA3zMXX5fu6aJfTBHBA69ZZLnGhHLp0=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=U/j5imHSrfSXsnsw5p//kWvcz4AXeUHGqjMOfDpo9gsdW7+Q0xxms2I5tHyXliL+4x
 r92w9myqqI/Y6Qai2oLqJN+UeWUAfKXzSQeWJwJzJ1i/Dh33f6EHgpbbRN2GFz+MW2xw
 QSwoWakweFzOSUTn0hCQ+9FpOToqhXT4b/PWpqy5lpnUsg+RPUihtMCEJXFImf5TTZL8
 VPz9rwoiRqfw3pVoiKSHxgGigKuypRlU4KJTSAZYZJfHx351arUQbbxpfsr6U07gZdRe
 d3rybuUbuLR7MvG/9LvvEpTNDHZ8OAJ8opGZJBmwIQUdYdTvw682AxMDMUvkYzHR7N7a
 A8sQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130397; x=1796735197; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SS13OslNRolubA3zMXX5fu6aJfTBHBA69ZZLnGhHLp0=;
 b=z6lWCBjXphyRRvnTaVsXZFqynpFU2bTDjOSXrZ0GU/Iwki1md3DA4JLVz7Ze/3ojUi
 FS+ZPcDqrljk0QQcdZhzAF2YLPjxfXLNG29wW5iuIP3l6p/l6eQFQsDBjRCj0g9ADiTG
 eZ7r2XsXNNenBnBhqSzPiAZcVXosq9bLfrNEbsvlbAKpyN026jFojljg8G50z+T6BSUC
 lcDOhzAxs02F1xc+m6kkbBORK+rqPmPdZUKeR28A6R3Dl8c1KmwGdaH3zIHZ3snPFAXE
 0b/QUz7voLUON4++T/xD6z1M4Cxkqrs9trM+Sq1Ao2FwxCKHMfJl0VVSTDvaJwfZYZ2p
 aILA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130397; x=1796735197;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SS13OslNRolubA3zMXX5fu6aJfTBHBA69ZZLnGhHLp0=;
 b=2G0Dn8rLwNpZ3Kk6FsuLwqoFHm4JKDGsfzkiyX823gdugtD6skv1e5F1mp+Wpmzinw
 HrVQBQUdELSN3VxZM9HvQ9kiApPfi0esDb6ljZY6m8TtKl+WNuNM21mxha5z9QPEZPdh
 0spxOkaaHYQUb/Kkn74eY3KUffzYliIVmYyPIBfFPH7H8Weo/rPr6PB5ekBzN0pOEqxc
 R7Bqi3tXHLj3OlCU5WN5Awsq9tfjfBZ+Q/sWTIlvVNsJcj5MGD3J7MvZpC6WUAmyk2ZN
 tyJ/kzY0zAxVWj1bSf2r4InPNcOiar4Mvw0dLMmwt07FK6S+HP16UFl1zebcC1WWJLIj
 tUUQ==
X-Gm-Message-State: APuU4Z8pFKAXCQuFRV9BVVlPtY6IMd7YfT6DL6qdkK1UxWNveITYebV8
 vm0hgkkQ/dMqO4XLSlFgftVVGuM0OimZ98uMrB3bs9E08c4DFid+GYpTctgNsCL90hGJVQ+c9LM
 jZBO12XMMftB+Ko2wV50PyU4Ibh0Ts/0=
X-Gm-Gg: AZFdTZdgDDhXDhq5+XL+Fx+YDQk+XtfPtNmCo2ViES2FpA/IKKji3QoeWlsRckZ5o4S
 3LZ3CUwCOADBnUbydXmGTuwrAQViEA+khVh46gz6Vzy7CtygSGOXFwTFiezw2VYB59BjMA51ouR
 DkUdckraOAr5Ke0VEjJWbDkeZUv54Oyf6Vi28G9bKT+DBLegdzi6LxWH5n13nMGv3EyW7HKbYhK
 um/Z3q/hHYvVFh7mPUvy2Jx4MGZbxAY8TpW5bjp28X6wcrDh74lQjxBTMyBYg6H7ijQSPwu5vue
 3X6y0qlpsVjUgC0WHvTCtO8dPIJMNq4/kTTwZIy96v5x7mToqjhmVyBcA8LVpO4jJQMF2F15niJ
 mqVw5Ig4IZQ4IKjZVH3Wk1UYzvXPY9mDGUikQGxhzqn3Ad/HzMDLtPzyME5tv+37Mbi8=
X-Received: by 2002:a05:690e:4145:b0:67e:9b9c:e8f0 with SMTP id
 956f58d0204a3-67e9b9cf0a0mr2123490d50.64.1796130397250; Tue, 01 Dec 2026
 05:06:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-1-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-1-e6616b35ad64@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:06:26 +0800
X-Gm-Features: Aa3M54oqZ5gHhVCs8n82tzuJw9ZJqhsYIL32mvhVj4rJt5gJWU59v9DiRyf_Jsc
Message-ID: <CAEUhbmXFRmAyB4JwjkQEB-ssNqiso9yf8baE=Pivdoc50h=U8w@mail.gmail.com>
Subject: Re: [PATCH 1/5] hw/watchdog/cmsdk-apb-watchdog: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> cmsdk_apb_watchdog_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/watchdog/cmsdk-apb-watchdog.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

