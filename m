Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5836F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tp3uetB+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbo8l-0007qG-LR; Thu, 10 Dec 2026 19:05:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbo8h-0007pl-A9
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:05:31 -0500
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbo8f-0000F5-5E
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:05:30 -0500
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-844a8bf7e25so74561a34.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796947527; cv=none;
 d=google.com; s=arc-20260327;
 b=Lrg1PHUqS1KdeolrWbSTCelMaJA7SZiQU5+3J027B6u2+DzagDglZjYyxAqmcAbDkd
 ZMzCGUYarfC20lji2GEhMQXFZG7Bd+IZhPfGWB0mZgrYiFbpIIRIpO44T8J7qVRYASI/
 1BBNMXiK7H8XBxxCGXGkYH0Ja0nns0m8M2KHtiZQ52UhtrPfJcrDR4NOva1HaafSF+68
 2Vd8mR7ofOq0LGA/7Cb3AKstQ66nlw8J/XQh9ydNmct7iklSwO+IgN1GtYBTIwt+AMLn
 SayGY5HYEDwKRLgbiVPWIJbhKo/KeiDyuxELerBW6Py/0gU9xmQrPA8Rb8Re9ipyLJIO
 zD5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7PCzPkgSAizLzHuQVu5S9nFsXjZUvRG4kfyd992afzw=;
 fh=sOJL0yHTEuDA5sMAM8rteuQBki1q/PG2V+5lXTORPQA=;
 b=Y75xrygC1/pS3P0UEYP0tfopKmHkWDYVtDREs9Q2Eq7jhRQlzzloHe0r0MMokpiEca
 Iaae21usZMVS1+nHLa4FAs1goEOXCwCekJ9poVJl0SAjyxFkQJNajkrfhvDh+L7u4pHw
 FyZBp7uMcLpOWS21mFGBE/wsX/OxdWN/Kl669F47unEWKMOkNjcoERrMjLsTs0gr7rXL
 llNnVIm47o6cVtrqNkwckr3jtp70j8VTy990qls4R2TR/R7+0EM23C5eTfbFA/dnVUAg
 VSWgEdQiukGJA+PlOiLL5kQ/0kVZEwYGvxoOuL7qrWwwOmWSNdoKw6VENCaI2ZfwMjsq
 z3xA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947527; x=1797552327; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7PCzPkgSAizLzHuQVu5S9nFsXjZUvRG4kfyd992afzw=;
 b=Tp3uetB+cV8jNa2/QHSL+HLn7wPg5ULAK7Xq0+8p3xDoaj0oljO90IbGbDatUzU8VX
 kWGSYe1xPr31hBMxbqdXNtWoqKlGPqQju2GmAQPkPQz9IDQRJ1dLbJZc6QtX2/SeNDTL
 2ukU08FKz2J2MeX4tepBNBsA8TFFwkXpafZMB2C1e8GUUv96qy3IzhyWsr6Jycrx0GOX
 6A7i98O6szMPyaSoPFgGPb+txxWXNmRroGiIMLUf5UMmp4idO5QAzQeea3VDG41qlP4w
 UdEwT2gpsevFHYxCxnc5NsPau3qjRU0lkuuqvEalHeVV7o0VKY4HAkp4UUhADxrOtmic
 0R5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947527; x=1797552327;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7PCzPkgSAizLzHuQVu5S9nFsXjZUvRG4kfyd992afzw=;
 b=pVsf5X9tzmfcowcqq8JF9QTdliM6WqX+mGPLa7R8B3csSOvJb7U9TZ6EyaR5S7PCRy
 sf4kLWKxm/I2+2XaoYDXS7Dwx7M1JrhderTyHMTRs9GhFWTLVCIQM5CHK/qTS7J8V5WS
 2JmzGbawmW2t2SCf8MJ3XkfLBxt2i90d58/0j2qFbyLoDr6p3yL/pMLi14kJSSM3rGIH
 I+HQjiGSu4L2TNChl3mlmyYZl/BW2Mm2I2av9mMhSwZoZQpZAV0DOCAHQ2frRzIMOONc
 oE30fDiEBZ4aid0saDdaU5H9h5Y/Anyk1G29Ae1U0xi3+AS2l0CS0iDaOxfllRKv/OWZ
 iVsA==
X-Gm-Message-State: APuU4Z86oICJeq0D57vo2nQYc3UwJaBbweYhw+C8WcWXhWmmcsktkxV5
 xipzdzJE1o/IAxnqrMZkBkb+od7yujV9cVxFnaNObANLJHH2HBAf8RUheWrvCE8ovxTexmR9yJu
 69GOFFrcGIEIWcsHxToCSACV4Z+5V4/mBP5v1x0X1lg==
X-Gm-Gg: AZFdTZcklHoszKmuWgovRaXwlGFo3bZGaoe5u6Mx3ZlliiabYbFI6IpCJkH2hBaVDa6
 X/u/QzzggFCDZUNxhNsoRL/uTnme98IuZk6qQiH8LQ4FuG+rBUgNyUoX1u7mh1pyGR1jxG6oHEr
 GYmXsUH0Ia5e4fAfj/DlFw3r9aGPaIvkMh9nba+A0EQicuHIeYmvtYAgTati9RTSLou2wAaBhho
 FNR7aSvpxWGgesOy/oSwWeVxP3LCH50/uL6hPvJgk5suu4OQV154vVvkXwGXnD6lLMe8Cx+mwZV
 Qd+iSuDlve9Jq2cqT2eY9s8AymdYkbAM7cMmtGHc8hp/e/pMSKttpOImryKmPnYnQObDNxFHeVz
 K1WOR6ydYY59w5U6ZyoQ63pKwWqEYvANDuQ7IV13PMmAj5A1NaZjqn3ynOKybODl5++LQ7+tV2e
 TKaMyT/SdRKYkUesDg7k4QDw7Uoo7NS76L
X-Received: by 2002:a05:6830:268c:b0:863:f8c6:6916 with SMTP id
 46e09a7af769-8645bfa8b1bmr1445923a34.30.1796947527184; Thu, 10 Dec 2026
 16:05:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-4-mohamed.mediouni@linaro.org>
 <804128f0-ee0a-47b1-ada6-1495516c395e@linaro.org>
In-Reply-To: <804128f0-ee0a-47b1-ada6-1495516c395e@linaro.org>
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Date: Fri, 11 Dec 2026 01:05:14 +0100
X-Gm-Features: Aa3M54qiXbhIJFR7u6Phz1ECS7me_KeQquuWKZiHHWLQcXXs3GDzif31lmdR1fw
Message-ID: <CANB4M1iFsKKg_z8DDwE0B_ux=+ch2tGBvFXdyujJGEBQokqrMw@mail.gmail.com>
Subject: Re: [PATCH v3 03/10] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ot1-x32c.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 00:41, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/8/26 02:46, Mohamed Mediouni wrote:
> > Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> > ---
> >   target/arm/tcg/translate-a64.c | 28 ++++++++++++++++++++++++++++
> >   1 file changed, 28 insertions(+)
> >
> > diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-=
a64.c
> > index 79e10bec28..851dbb7817 100644
> > --- a/target/arm/tcg/translate-a64.c
> > +++ b/target/arm/tcg/translate-a64.c
> > @@ -10983,6 +10983,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK=
 *a)
> >       return true;
> >   }
> >
> > +/* BTIE variant of btype_destination_ok */
> > +static bool btype_destination_ok_btie(uint32_t insn, int btype)
> > +{
> > +    if ((insn & 0xfffff01fu) =3D=3D 0xd503201fu) {
> > +        /* HINT space */
> > +        switch (extract32(insn, 5, 7)) {
> > +        case 0b011001: /* PACIASP */
> > +        case 0b011011: /* PACIBSP */
> > +        case 0b100010: /* BTI c */
> > +            return btype =3D=3D 0b110 || btype =3D=3D 0b010;
> > +        case 0b100000: /* BTI r */
> > +            return btype =3D=3D 0b100;
> > +        case 0b100100: /* BTI j */
> > +            return btype =3D=3D 0b011 || btype =3D=3D 0b101 || btype =
=3D=3D 0b001;
> > +        case 0b100110: /* BTI jc */
> > +            return btype =3D=3D 0b101 || btype =3D=3D 0b110 || btype <=
 0b100;
> > +        }
> > +    } else {
> > +        switch (insn & 0xffe0001fu) {
> > +        case 0xd4200000u: /* BRK */
> > +        case 0xd4400000u: /* HLT */
> > +            /* Give priority to the breakpoint exception.  */
> > +            return true;
> > +        }
> > +    }
> > +    return false;
> > +}
> Where did you get these?  This is why we usually like to wait until the
> features land in the Arm ARM properly.

Oops, forgot to use reply to all. (so resending)

Hi,

These are in the Arm =E2=80=9CInstructions=E2=80=9D XML in Exploration Tool=
s as:
Library pseudocode for aarch64/functions/system/BTypeCompatible_BTI

ISA_A64_xml_A_profile_FAT-2026-09/ISA_A64_xml_A_profile_FAT-2026-09/xhtml/s=
hared_pseudocode.html

For this one I used the 2026-09 version at
https://developer.arm.com/-/cdn-downloads/permalink/Exploration-Tools-A64-I=
SA/ISA_A64/ISA_A64_xml_A_profile-2026-09.tar.gz

>
> This patch will not build with clang, because of the unused static functi=
on.

Will squash in the next revision
>
>
> r~

