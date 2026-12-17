Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B033606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dv9X3g+k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCBL-000251-Mf; Thu, 17 Dec 2026 09:10:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCB3-00022U-KW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:09:51 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCB0-0006Xb-1A
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:09:47 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-680c678a6caso207760d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:09:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516583; cv=none;
 d=google.com; s=arc-20260327;
 b=nXkluv8XDeVBFFB/37dL/JB4vTLbflul1Qs9o2xFwAI+nghIX8ixo71BCjGqOKsZpp
 32Q+WGyPsP+7uf1xTzMU8O1/5JN0IFAqOFreSZ4TUgbPXyBLqO2bOOU0hmch7Vy9jydM
 Eym6xgwTKBaGC8VLu1vV4ZJnAKpLcDDq/jbDamYHDSGJDohgPuX4vE8UpBKSopvdkNFP
 Gr3hjafkq8GOqsfI+dt7cdVmKqKudtMkK27u8O2sjiQl96tlgaGrdr+r4BCr0xg4Ad7j
 Mk0Vddf3beIhtPLr2HrmkpAllXU236RwsQg2vnuc26m2k05JMo2q1LWaSH41llCPfITu
 Qphg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=BNbbIPSRkHtoFR0eYZbq4EkjBjimXRBCBWBfSmMoC3OIJQzDv9bUUo3zC/vgf6NOGk
 yDFSl3m10ndlk2vy9zeWwq4X180Kw9IIMbiDhSP6tp1nJEIVLNWoB6MUI1HoUi1Q6iS3
 y8OC1ggEpjJlvPz0tuWuDgH7JlXzdcn611RUciXu7/8E7RK+4zl4fMejxHEGnUNt5dnq
 skD8cIWghKSTmB1P2kRc3vu++BdYb3xzEn9i18xtQXanQg9ZoTYi0hdFmhhZ9COitoYH
 gePWW+p5w3ZAs4lAiNIYfu/LZ1a6NfmfIbcBKxCy1w2Cu9KhbdzMtUJ7Tbm7Tit+r2th
 /PbA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516583; x=1798121383; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 b=dv9X3g+kamzlfZjwVi9c0YbgU56LrckdwX4RaFXqVpkWI5z8x3OddYeM9csJv8uftL
 GzfJ5LT+BqWZbg24n/ORexiRDrkEUyjy071Gmit7w0RYaipnoEQVR0ewTT2RfTJIgGRQ
 aRsfRqvQagQPKWN5sSeAjfe11nud71DOGnA2rDkVTkKE2207mjC8z3VezcaRmpeTRwlO
 Y8ul85eoSaOXsHB8gJSq/5fPVe2hLbqVO5PrLaEXIWPuLYDipwJ6FmKHdjn5KdmtGPeJ
 TfYplPgsIjZEoPq14whxvIrs1mzQGbrBHUyEGUsMbnTIbNYDjGrv6sCj+GC+Nuf4iC+O
 mVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516583; x=1798121383;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 b=27U8NtnrV5S2vQuEt0CWJrlLqmi9Hi7FSfkMsMIapUqDUrxmYpMbPen4wUolpZhCQu
 3I3mD95FkH+wLiX1X4/z4mAP83LU/O9mTZEJ0+U43r9dk/g6bqFW+ArdZrPJiVb5XJ0F
 LPSe+uZnGHit/XOhVeGW0he9hP8L2mPV+AttZHrIdghHN8vQUX6E3/xnQCoEnNcomYvL
 D8+eN8qC+Z2mHaNW89Kt7k54WLJOlempP5rKjgaHGXpSThC98LLnkX9ABMQlKLtZDpLT
 o2088z4nPMoZKmR5SWFT8/HM9w7eA/+TkNmjg2f+IZn4WggDQOsaiXzbdgWZkN1yBlB9
 2buQ==
X-Gm-Message-State: AB4q+uH3nJa3X9EteC/spSCj/ptOyEIHkZKAlTGoYH283s6leJ8k1yzD
 7+igxx+yI6l8levcP54++9ahbbL/l6G0wVttksVh7f6yB/cCBdsFfboNZIF5sn7KNHUIkl7U7ci
 BgskO9i6S8+oHq7Is3knQmFRjJNkJpJxX+PYSt3AwygikeuPyrbgFnlIDxA==
X-Gm-Gg: AZFdTZflPfovql75il3gcgBWIkA3pS/RZscuP0lAHQnyxhxhBvWCwRp18mWLQ5nEG00
 S/mY0T5BRdMGdpQjOe6vTmzHS0qFKSqybGc0PC4ZD/q8v03pLy8rsBPl7wlFxUrOGC3zOWZy/OJ
 huXWuopO7nwO8c9bbXIvc+tclHx09fzhVBKX+ZNhh67l52h6XBdpAm7gDtn8HXCezKN++CR+OJn
 9Clilb8XuPkdSi+46DGU6cUfWl5gxJEkA4YTuXN2iMyir4+gA51HT9PIqbzgK4RZ3nNKZ63o95b
 YJ6Lkk4KU1MuoqlDOcABvCkGW9G0hC0ES1uMVm0zxLMVCD87VGVsG1A8Vaenz3ODmyRy/FPGd9k
 yOYGLR3MOBXu91iFdD/DoKEIAIPqW0Ec/JqNUZmCZ83BNGxY+/Sz4Bftrla+QzLm7e+PjjEB4RH
 yNmtW1Rxs2Ah52UFjP7z/8HenKpffiCHly90sq0GMoqQ==
X-Received: by 2002:a05:690e:138b:b0:67a:3678:e323 with SMTP id
 956f58d0204a3-680bd5bf0d1mr687295d50.38.1797516582640; Thu, 17 Dec 2026
 06:09:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174525.185374-1-boxzxd@gmail.com>
In-Reply-To: <20261203174525.185374-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:09:30 +0000
X-Gm-Features: Aa3M54rO66feyq0-O4toikFr5qHT2v4oxF19SKj0NtSOWgyk4OENxxW1hwZxSWE
Message-ID: <CAFEAcA8rTxkgt-8M7KWpVGgu6M-NQoeUJ=m7cXZWCn-Q5s25YQ@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Fix AArch64 range TLBI granule check and
 32-bit length shift overflow
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Fix two `FEAT_TLBIRANGE` decoding defects in `tlbi_aa64_get_range()`

Please don't do two things in one commit.

> (`target/arm/tcg/tlb-insns.c`) per the Arm Architecture Reference Manual =
for
> A-profile architecture (Arm DDI 0487, =C2=A7C5.5.2 "TLBI RVAALE1IS, TLBI
> RVAALE1ISNXS" / "TLBI RVAE1IS, TLBI RVAE1ISNXS" and =C2=A7D8.10, formerly=
 =C2=A7D5.10.2,
> "TLB maintenance instructions"):
> 1. Stop rejecting AArch64 range TLBI operations when the operand `TG` dif=
fers
>    from the issuing PE's `TCR_ELx.TG` (reject only reserved `TG =3D=3D 0`=
 /
>    `GranInvalid`).

The spec says (R_XKMMX):
# For TLB instructions that apply to a range of addresses, if the translati=
ons
# use a different translation granule size than the one specified by the TG
# field, then the architecture does not require that the instruction invali=
date
# those entries.

We choose not to invalidate (and to note that the guest did something wrong=
).

> @@ -865,7 +869,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env=
, ARMMMUIdx mmuidx,
>      scale =3D extract64(value, 44, 2);
>      exponent =3D (5 * scale) + 1;
>
> -    ret.length =3D (num + 1) << (exponent + page_shift);
> +    ret.length =3D (uint64_t)(num + 1) << (exponent + page_shift);
>

This part looks like a correct fix.

-- PMM

