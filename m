Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2220A606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MdYutVJw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeC4f-0000Hn-GE; Thu, 17 Dec 2026 09:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeC4O-0000Bq-DT
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:03:02 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeC4K-0000ZU-DO
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:02:55 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b7e7436bbeso3151577b3.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:02:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516166; cv=none;
 d=google.com; s=arc-20260327;
 b=hqGbgwd1oyh1w+yxvfgjIAzCSNKn4zaPypWPXeWW+fxYHtB741wBALofxvOL8uOg1D
 VKNGtOJkmOsMj2IvyWJ4Dgl0M/QNUEgI6GDgPaojFx+FIddGGWD6s114CzPOe9Z1IWMm
 2Q0CXhv25fUP5cT/jzQBicv0N9V5hG81UiX5E+K12Ei6pv6neeuDFtOjD+vaD2hlrZsp
 0NNXAW9QSeRAVrCDqX8GSLZ5+0I2wtKd2KyAvXVilJTFNUxan1AlTuGG4HnISIwEvGtH
 urrlOcT/Bf1z1Kkd3a07Q8WBDH0Hhh+noPQ35g4WsGxN5gMWHNLg5WnqTT6tPh6QpP1k
 bu4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=BrDOieSHCVdqjs/JZhqasmT9kurnv/pih7YTk+Cott2K/4Tw+6BeqsqM6INuEJzCmo
 xw5T14YknEpwbw7InQqwdc/QIftc9l08hNOJhfE+ctUaONVD7LbqEBlVG+VjCawQselD
 MJygUKI0H9cP34KSxDQzy9mhv22sNsxNnptKTnC8FkAfMNfMyn03LHSUqAdubeyA16uh
 RQ1CLCqS6muCRNkH4H7chPgF4zjZW7NW2kTMz4TlqL7yHLzdgAqA1BmyyAp5LiMetgJE
 joNNU5ZCktEkW5yOh1aTTsHs/DDuQlU+pcsI121YNEI/EDzYKJJvCxYY9fVVgANA1Aqd
 yAdQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516166; x=1798120966; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 b=MdYutVJwq/4Fy8Ic2aC+Otq6uq+gfeJnHKEZZAxLLdnfcqXLwqVySJ9VL5DdevbQJ2
 BkbcubIR6vd+yZFqJ1wNkT2fQLxdNSEEWsdy59cprcJENAwX5OfKkmvlbTTATKvOlIHL
 lzOkj9nzUXjr7T5KyLxYed5jSisuvw3TDYwEV/BKUy9Mgoh7pWhlUBG21P6XDgKQrIjY
 ME/ci6SxfjUF0XostHfbLTYoedFDgc4OBi/oPUul4WqxRhobHt6uKT03W7JYk00IJFLc
 ngskEoSIEKkehz8up0TvA2fdL8SB8YLGByDfSwm9mc2QR6HN+TFALWQS3I8bq1n45IYC
 RLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516166; x=1798120966;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 b=TLjFlcLA8p/rfcVcyateHRxmCdknn/B/cHp0bo5fA0AvW9oKZq74J3qfPi/GzLvJwf
 pDFwuMbWQ50a+3dqCvoDqjQw1F9wpSoNTGt4bKp7nNNqKq1h0YNP7FkgfuZGKoS0mDfc
 0AnfaXjHpeuz6Tl0O3hru9DSS28CnZ2rauGW/Z3BmRKBZAdMB2MhSE0HkYTMVyBgzEgs
 Js1rNdiZ+qpJJwMfcmBY41mPBJRyqUnygnQ5C5koc4utR7fd55WQfVQ1c30gfnQ2Vis0
 e6vGUrglGb4w3d9c35/uljulMjf/yxpBv3cH2Ad3y4Cm1AI4tJ12fq+N2pinrGbiPSJG
 xwPw==
X-Gm-Message-State: AB4q+uH/d35Tp4SenXe19RP5XUYzhRJaBRXPyomu9c5MbBRTVBXrFpMv
 YBX+NdZ/3EAoZox8IS/yDND4Dzq4KLI7y5O8OvIiRzlL91Yi/HH68sHYbkgPS69M4OKA3HI5blC
 K46MlQCKPZgyFnp+7BMHmafPHMl/l/M8TPrSLgPb2KQ==
X-Gm-Gg: AZFdTZcFbN3Yq4W1Lt7luuCaif7bDgeO3UhkjroY04cRApoTlBbEJGJxjvndHVqCaUu
 8y4ZLs17cKkF4sl8jck+/7j2AJJrblEeur9I+XU4zWdRvH0IFBoGDHbsvE0nKk8IBcmjKQqn1x+
 d9O1bu8LyM6FDxASdQYVBkPvBIpfxmkxFRRpm2GCCAFY7/a2JTO/yeG3QB51l//HeFpl9CsIeBY
 hoMY/6yalHfJG0cxNmsnpOZ127zODzk3KMPxYmJu/cH9F03OSJZZdxa/JgT3NaPn4k/1ISNiapQ
 MY3Qf0p3onOKa4lwAuoB0i+pHRhuxG6bZdN9Q/mq3ZzWkd7pCAoCyiuQKqOZMg1TzkiQ10+sZfh
 sbCPQ6MxjK4S0UnetTORSqjgc/ABGgU3lXJM+lT/MNlbX1IgyllblACIdnc61cEyI0vUvY1J4HE
 gb2k95yCih2+8xkRgfQxPHoQPfPoJTXj6JnOE4c0VhCA==
X-Received: by 2002:a05:690e:144a:b0:680:bde5:cf7d with SMTP id
 956f58d0204a3-680bde5d128mr505042d50.92.1797516165906; Thu, 17 Dec 2026
 06:02:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174530.185388-1-boxzxd@gmail.com>
In-Reply-To: <20261203174530.185388-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:02:34 +0000
X-Gm-Features: Aa3M54rYGciYRDiS28ZbFkJ1BjMsLfCU47nSoKJaCK_FmkhDqC36Z3WlFXe1nR8
Message-ID: <CAFEAcA-j2MtCyoukSW=3ngynTmszu26s=wkSgGPWQT2mYSmOoA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: compare Non-Secure NMI against active
 Secure priorities when `DS=0`
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1131.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Fix priority inversion and incorrect EOI group selection in the GICv3 CPU
> interface when a Secure interrupt in `0x00..0x7F` preempts an active Non-Secure
> Group 1 NMI (`0x80`) under `GICD_CTLR.DS == 0`.

> @@ -1403,21 +1408,32 @@ static int icc_highest_active_group(GICv3CPUState *cs)
>       * we're in UNPREDICTABLE territory.)
>       */
>      int i;
> +    int ns_nmi_prio = 0xff;
>
>      if (cs->nmi_support) {
>          if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
>              return GICV3_G1;
>          }
>          if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
> -            return GICV3_G1NS;
> +            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
> +                return GICV3_G1NS;
> +            }
> +            ns_nmi_prio = 0x80;
>          }
>      }
>
> -    for (i = 0; i < ARRAY_SIZE(cs->icc_apr[0]); i++) {
> +    for (i = 0; i < icc_num_aprs(cs); i++) {

Why did you change the loop termination condition here ?

>          int g0ctz = ctz32(cs->icc_apr[GICV3_G0][i]);
>          int g1ctz = ctz32(cs->icc_apr[GICV3_G1][i]);
>          int g1nsctz = ctz32(cs->icc_apr[GICV3_G1NS][i]);
> +        int minctz = MIN(g0ctz, MIN(g1ctz, g1nsctz));
>
> +        if (minctz == 32) {
> +            continue;
> +        }
> +        if (ns_nmi_prio <= ((i * 32 + minctz) << (icc_min_bpr(cs) + 1))) {
> +            return GICV3_G1NS;
> +        }
>          if (g1nsctz < g0ctz && g1nsctz < g1ctz) {
>              return GICV3_G1NS;
>          }

-- PMM

