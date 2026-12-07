Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D595D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Kj0K+SLV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaX6r-0006Sq-DW; Mon, 07 Dec 2026 06:42:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX6Y-0006RK-LR
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:42:04 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX6U-0005Ux-Nr
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:42:01 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b2d14968c9so27771487b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:41:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643706; cv=none;
 d=google.com; s=arc-20260327;
 b=b6dGctzwJi/j7b9OsyJ8biwp8g24lM0l/gvTtEZGsm6+uO205cyGnMTNww5bJeS3aj
 ZBAVuxWeXPYinhyuIao6Q7giE/NCTctSjppg2xzHoqAqIdo2kqXv7PeqnlVNvQXxXSl6
 NI8fs/hSuwNyu9ic2WbZEWQjcAbOTHLcefLll2iTbFbJcDUScIQdzThKsyJfLdco1wOW
 hypQCKMxrfcmvvWUyPyeM5GEt8WiRt7hnbCA1GgyJEHt7LSjYNWEcVf9LxkKovcY3Zd+
 IoJ4dN7ssdZmClHFQmBl3ADJn1/kx45Da/1EPnZeTYE+T2niU6gOHSSQlNmfZEPFc7le
 risg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 fh=STxFIowJCx4pxjwsKYQoDOt7BIX+xrHFt1w6RQ8JIHg=;
 b=ht3Jp9wScVjPNYjbnwoxi0EJWCVJjO/1mIJA+JfAjz/ZNgz+ehGAhR5C2uiPoELa8f
 7x+ajp8GmsgNDFm1pe1nlk2R6buAoPysDQhee8EvKTJ4W+f1/L46rSTlECNVoZUUgXKw
 An5Uc6KTGeqoBsu/YeGk0KxYKsxeBLiaac2iqFLPaNrJcrkK8hUnlDo7Vjr1cDia3sjH
 rviT6QyZQL5PXMctu/Bttsa6DOfY++tPpk1gIogd+GYGxgsrnb7/YttuhaqRpWAAzV2S
 kcD4z2VtNoTOs9sCiSgNmIYMe8OI82NjHV4tSampvx4GYcfjj8EgGbJnVLwiDVSndUWa
 ZqJQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796643706; x=1797248506; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 b=Kj0K+SLVMNC1PfKsvS3cT4KLpQT7vsAjGLdT8qlBnG/mMmbaX8WP/Ch/E/LZmJ2e95
 W6KTVLK3BLBO7fhmOABqog8JHb/NsSfeqO2mokWVIXQkU6h5YVG7TtOadsoBWvINLOZg
 sWC8cZKx4UYgNOyYTCfjLEYufm34KI258ATPh7R90Dd574k1cUiDHzl7ZGGakJMsmRL+
 11eCC02esQgypuT5p3yuFyVU2cW+kXnZr2LWbYiVNy5qaQfgT5Dwz5qpPJqFcNwW5ZJN
 yZldTvi83jccnGdc/PhCeDdbEaxkmSHgz8/ENHDegul6DN2yigfwt0JutW5kRpAIr31n
 HeiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643706; x=1797248506;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 b=E7aTPE4YD7rsL/bl8jK+PjbIS+zwBjbVrYRe9/YXi7K0jaMgfe9PWNa+kncssIZiT3
 OpJKTIYbotVQqlxqT69xiw6moLnO/EmZbXKvna5+NYN7Mye8AmXtXJjEoj8zzTskGB7V
 pghfO9JheTaUCext7d3VdjYP62KEdcjYdB3zq9pUE18Cu7S2z4JSJj5WtlERkxg5K1ug
 UW5BR9CTrEuh+yI+mgP1zGwtRj4I7+sbjp9vkzP4Xm6JidUz2QXrcQ0qhlNV8xOazMwM
 Lu718uSUCnPQpxj1W6lXDkxaBSqAXND/rfd9v0vkqmg2FMc7HRW2z7i0ysxCG+7e9K3I
 s/+Q==
X-Gm-Message-State: AB4q+uF9tSUxCg2kt5ATrgHREwOFwW6W17sGVzBRNR7/6T0dyQRBjt3+
 tVrWTbKzJtTsp+clV71y1myZL8R6Q0WN3XBC5Wyv9Bdoceu98J10bW0+hyayhJ0iZwUiKUsJUoX
 EXkOgNf5/ordwksXEZP1IuA/JjWT4XzDf8wcE7EKAIA==
X-Gm-Gg: AZFdTZdNl2Cpab/gCGPRH8JO0xFXOxGUPizovwPElqHy1qLfwwK0yRzjtWaHBkgcV+X
 6KzDBW3s2+E4n+1YCpE2JwxdbIdNuOkx8YuN3QNJEoRsERqeMFCxg/vkb0JbP6ltGyYWGjsOafV
 ag31faGbdPWSprWs+12eDmzkvN46FCtA1/eE++VRk33HnqCR2Gf+VkXnVqLSwfUv1lN8XVPrC61
 echk1SuJ8oEmVV3H+Cp3N52dBN63mwcNrQhZKNifm2ZprI343jjBEaAloUI3OwPDbHIwNStwqIv
 5ezKbqygeJjvDZZpsJ82gDCrsqjZXticvtZSICEGlSkgeSHLBPD4ZrmKgvku74OuSgsTi1jm6BR
 rTlZrgpBJFW1S9v98V+Ait9hYeMgXOdnXKQ3g75BHlJD9vm0HMvnL1svA3+8jfKcn/qlIp3c+ep
 L6blOFygeQegBR/hK20tkn
X-Received: by 2002:a05:690c:9c10:b0:8b3:25ea:62c2 with SMTP id
 00721157ae682-8b6606297demr35536867b3.20.1796643706298; Mon, 07 Dec 2026
 03:41:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 11:41:33 +0000
X-Gm-Features: Aa3M54p4GV1CZ2cl89TdzzHSWScmQfKwBfz_JkHSgtHzlt2wQoR_pZi3NJ0y37Q
Message-ID: <CAFEAcA-RMxLZRRRJBbaNSUkF8UH75UvSSt69r9=8mh0sePfFOg@mail.gmail.com>
Subject: Re: [PATCH 0/6] misc: Use GLib CLAMP() macro instead of MIN(MAX()) or
 MAX(MIN())
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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

On Mon, 7 Dec 2026 at 10:59, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> I noticed some cumbersome (to my taste surely) uses of
> MIN/MAX macro while reviewing clamping use [*] and thought
> the GLib CLAMP equivalent is straigth-forward to figure,
> thus this Coccinelle-based conversion.
>
> [*] https://lore.kernel.org/qemu-devel/20261205150306.194227-1-fxlin0261@=
gmail.com/

I always have to take a second with these MIN(MAX()) constructs
to figure out which way round they need to go; CLAMP() is much
nicer here.

Whole series

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

