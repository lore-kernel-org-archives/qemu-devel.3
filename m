Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9FA606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qBA/X48q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaX3a-0005JM-4g; Mon, 07 Dec 2026 06:38:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX3Y-0005Iv-J6
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:38:56 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX3X-0002fz-0m
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:38:56 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4f4095a7aso23654607b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643533; cv=none;
 d=google.com; s=arc-20260327;
 b=cztPI/RQ8nAOzLrpeK+eIGDG9nNAGPws6nMldSVCWwzeRL5oEncoyBmqf7ru61hDqX
 Ago8BALDLIsK9IeYw121FphQMp8eHq8Zr8SZlwqfTV9AJBQ1C1xkPgp4tFrbY8h/JWvI
 R3zhT3Xe7+A9sfwGeZpv+X8uxdhN55C96ZZIOg7hsAb2QOpY2Tcouccyny1JncPGwzea
 FIgzin+sDxfsrHrbxR0Mn4LXGiSLe8qV+XFO/SDGcuo2QzweyfTkafMTzhbLMvbQxZkf
 FsrV/Krg0jrLWEbmh5NJdaOiu1rrA0qQhpGZfAJc8ju0aP0+iAaQcRiMJAqkQ1kNsrN3
 onOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 fh=JPDP+5ISHMoKqrqWImflMjPG8Be+nn+ZhrRD77/ONt4=;
 b=aKkZerbz0WP6whkfp5HSYk/35D5TiYQvLh9PE6THfueH++GfaNmQABF37rJp+SIRfW
 otwZt/2PYq5dpKHID3gEH2fi6/nZozZMjeqxK/KcU8YSZGCcsRm0XrWmViWU6avmTqDM
 pYdC2VeIfIbV/fa+UPgoAOZsGz+TE+Ik7pBTWF4B2lbVVrdCby2AOoX1J9WhHY0oMJYJ
 uks5PsYqvpsxsJNvJbpBvSgc/xHt4Nd+sFzZY52G9u3SVGH0FmuWPyAC9JtxWZNY5RIu
 UMFm0Le/O/qGZdUH09bNf84HpjcEY3Gf58gkxW7uIB+rdmBw4+934c504cs3F0+3RB5l
 YEWQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796643533; x=1797248333; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 b=qBA/X48qrVM7OpXgflqXVxE5IQUmwAyOHKY8pUs/+aSnFRdl4OwjZSwjsU7ren/lOp
 Qu63jG2o2ayoyvQ116Mh930Ic0wQpedfgJvigps/20T/ceB6m1bhBjV+thUnYyeQKohF
 d/HvqK/3nDojfYpqDR+ZzViGgmUWUsbeRNvRrD4imXXRDpI1UAQO21wWwkrNa+w+6K2u
 F74Pr0+eFEXDj3JPvqcIGwFsk95ZRM3h2YUAv71e+YBFVJq8MzVrDOKXzDCyX9eRsCD7
 7k05L2D8apttWl0AhNO+AuO1J+Q9uc0U9NoKunf4F6gHJa1Mk1Q7ZA1vKqE0qkh625A3
 kweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643533; x=1797248333;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 b=AHMeH2gtG/6LBNUlMcIEb5QAhY6Sp2VewSZvTGzw5aK1bLj0vXm0VA5o6DqsSRFgMN
 RgnpgUINqyS83rAkAAHyXxHBBIRvyn3kYsfDLLDDQz3aHIMyNn9jklDXUjrVQ13us48X
 VKF9rT6i1HEr1nSlk7G/0Q3eCtbsy2a5vjmVsCIlNMJu5gU6tmROFjKbxslpVBcNLRMa
 CKzb03gI78l47wHeGg785BpuOtZRrrU8+TIN5QUWRbo92hUuxvoei8jPR5L2KV+lUiTq
 OAYn8rNg50wzF4DuXtdu1XBas8gZkfmJpndQQAP5zT0NwKt1NEuH3okNGUhLqYUcs7o5
 rNkA==
X-Gm-Message-State: AB4q+uGtnMfP95XVqZ547ZL3d7qxaIRU8GOSUqdQZ0OzX8PhrCgoCaeT
 rOckCAqsdEjJ6W5m7YA1Jn5EPU4+kw5CgzUq4WsIXWqX0YuN1/GN3rcQ8YIDot9AiWx1T+5qk99
 hLAzmUvvcKXqEKx7ZWDLG5OhCd3CKzuwDK+dqDC56dw==
X-Gm-Gg: AZFdTZfjijMNwPN5VKDCLgrfVroZREgu/XXmbr1Sb4RArFpqhLGCe3iCjqXu44Mop+I
 cwyboecZjkA+dkVLIXBtqWElfR7ZGw9iApZGQFP0wLP02/UQTpbizilAAu1ZVTmz19Smn/9R3uD
 jsbM1XFqFk7DaRuFb5VhuCCtcn5m+vtGwDC/OkJPjzdkuVdtEvICLVA2i/MpS0Lcb80SoYGpf4q
 RQ1APNgzObOjlDNm9YdLYhvSmb7c6VnRKiXNEkfELtk+/M/bVepx3rM+obZhReSqRWMjUbBXUuN
 wM1JL9J6Cdv9tScsePDaTrUT8HA2EgjY95+1vb9DPaG0FKJWPzkjx8NisVYnDIOq4DiHIsk3FZJ
 3jj0MHjEV7QLJFhMvJQ4bB1GL0Ak+GGU/2+kkaFcNFz8J0HCOqf5lqmEnebEzOHNyzib+Ll8FpW
 185QrBJYIKUQEfyaN8Y04iY1INqvsbmc8DYT9EUyroag==
X-Received: by 2002:a05:690c:9993:b0:8b4:d166:1808 with SMTP id
 00721157ae682-8b660ddb347mr57375727b3.41.1796643533396; Mon, 07 Dec 2026
 03:38:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
 <20261207105836.99185-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261207105836.99185-2-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 11:38:42 +0000
X-Gm-Features: Aa3M54qRv77A9Iuh005WBY0jVpjv_pzEHagNLYiVaKBTppDxJJHAVsmbv6HwYXg
Message-ID: <CAFEAcA8Qa3MTyOpV9bpT8N0uS9-9yLGipvVDT=GXvF2TzAYQ9A@mail.gmail.com>
Subject: Re: [PATCH 1/6] fpu: Use CLAMP() in exp_scalbn()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:58, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The following macro calls are exactly equivalent to GLib CLAMP()
> macro when low <=3D high, and for no other bounds:
>
>   - MIN(MAX(x, low), high)
>   - MAX(MIN(x, high), low)
>
> Here this is the case because SCALBN_EXP_MIN <=3D SCALBN_EXP_MAX.
> Prefer CLAMP for clarity. Convert using the following coccinelle
> spatch script:
>
>     @@
>     expression v, low, high;
>     @@
>     (
>     - MIN(MAX(v, low), high)
>     + CLAMP(v, low, high)
>     |
>     - MAX(MIN(v, high), low)
>     + CLAMP(v, low, high)
>     )
>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  fpu/softfloat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

