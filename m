Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D95606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pyUW12QX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKAg-0003qu-RO; Thu, 17 Dec 2026 17:42:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeFk7-0006hc-Qp
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:58:50 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeFk2-00089j-49
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:58:13 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b315dd057bso6835597b3.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 09:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530269; cv=none;
 d=google.com; s=arc-20260327;
 b=XWf1K/gJdup3Skys+W1d3FGdhmDCXOAKYGREJhAkEKYz+W6O7+ov9Vovqsfo+2axrM
 Tk5FO5QBNrgqHdIkO5VlyH0Q4rVWpnTTM40FOiylo6DW1brO8k4CZ2DNM8U7+HJTB8n/
 4Y7in4EtBf2dHV4Il+leQCc6KYDsStJtwPu7U3cj0udd/NVJA50/G57ylsyNaxUwFlBH
 v0xOeLf1JubFSMoBPpQQYL4WoWwvaQY+yQIG9n0ECh9x+YgFOB8yie600MEgwBmRTmnh
 3Bm2yJIIocPsZYL6v84OK5RXps7GYoCzacnRFNHhAZc2a6MKtB49MTRr1O/ZgKtVOX7E
 11qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JSMK/stFOm1Vy1H5wUAETC/kCyrs55R40l5tgaUluHA=;
 fh=QKS0T0KFIri/Il0biiD0+Cr9IwGo1had/3dCyn0EELg=;
 b=hA3mvafAAELgQjTtKw2WfZ46rQrcbP03t48v1itfXOX9HyohPWbRgIX6QqeRrsGMNI
 nHv3CBvHvC8KifKQVUhMJDwFLG4CQt27u7ndOopajIXtdi/4sy3aLyP8EzKL7keDNEST
 fLNSCZpxXdZdFdGpNva71fN4AA8ndAG7OGKjwjYy+NJnd6xzWImLR4/499crH2nBu1rB
 1n1jCmE24AeG3rL7lYVbKZqrqY0N8DqQpbkUUS4JSj01HUXnJ5J2/Dv37jj845h0DezN
 4SEPvjiQZz5YhTzDKMfTOdG7s3lxyrrF6FN+kormsudL2tAmUlNB0X+GacNTxnIRXWnB
 F84w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797530269; x=1798135069; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JSMK/stFOm1Vy1H5wUAETC/kCyrs55R40l5tgaUluHA=;
 b=pyUW12QX+De5X4xz+12J7BFdk133mg7jcQbPopr8zzGYfXS47PGdaewdq5um47vcAJ
 CBLqoJ6KuR29jDsipOwAvaVju7FJDElCfQieiwp0VVBIKxsby/l9G91bBbWXWb5CvGba
 /YqM4Xz0kjCgf2Qze4xyLFhgG6oiUkBwh1c/aFo5Oz1V/1+M+gkdso9h7pEaUsdvh90e
 syXzNR28qNGLOhTFGnKiaHn2OOxPoEeianf43fTEjFBr5DSPg5DEZZv5y+sDtTqahjw1
 1znRDzKi7BEavdtESuXmiqpqogAR5Z179TjSfdPFj0J3ozWuMUZvVfMvfOZWJsX2ISuH
 bC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530269; x=1798135069;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JSMK/stFOm1Vy1H5wUAETC/kCyrs55R40l5tgaUluHA=;
 b=sz1jjhqavcLWP0ZcPyOzDEDlF9vDoEW89migHEJgMkvrcqdJmwSM4+ZJFG6SsG5xjD
 IaHLKOh0lceGN+w02xufElo1j9mbXgc5xHJvwiiCcz2MCMkE3VFKIKVsom6jo8wMsyPA
 Mu9G+ZdJJt0rST50gsEmLy9t7mQRMXPndRapj0NjsCn9ou4N5ycAJFqbYPXWn0GqBm6O
 yZcioPulLFzyI+5jY4Eqlgw4TdCQ81or81aCnWO3S7PdyjjimoefsHzU+wMwGrxJUhGv
 8SAekkV5/iYOOUHdg8KAPRzuz/gkV+YsLmCFdI+fkiq8zNW5hFKo4vW98PhRLjft/488
 VPBw==
X-Gm-Message-State: AB4q+uE5O+a3aqmMAjhnsyNdyzzLrIFyyQcaBJzI4ITQZXM2PBfSzmef
 ouWFwh4LZPfe96SzCmXFzaCRyf2tS9r2PeK42ifmFMr/dWlTUl7aAfKCZwehh0wQ/6lO6iF9dbC
 Sx/tT/3xlaGWbSBAOr2AaB1mhxMPYjv2mtRaZX0glgg==
X-Gm-Gg: AZFdTZfxPkLzBmddSWCnRBfhnRFWwEKQrQjVOsc33CFxcg6LXyq5bj/8GQoS9U8CZoT
 6EI43LMIwhMTrcQ6VAtZUNnn+c42govOTZUNZxesNG+ZpeAovQTuihOdTJUVZW/OioUlqIi3JMe
 ymv7ANcKbWc8mAxOYIIed+4T9d0wwpYuBc5ITMO7uoOZ1JMAGcpERw2t+ZivGynQWVP3NgtH1Mb
 UKYkkqZSHlB2+HCa0qUtYr2a8DnhP4iXqIYFkMNep0uQGl34B8YjoBJ7SHdLvY9+ogaaLR9VQtr
 PoRMXv7iHQRvpYvQ8HE3mR7OFjXg+QRqVMwkjHQxSLU+OvH17xs26cMm451RoC9cz4gspveUgEK
 qNulW0AEib31ZfZzgktfMvMLepVkVT2bdb7dmaCDligyNSOw6b+g/z+sMFmjOQcf1yIN/ZJEURv
 9jw7kVPRWU4wlUiiRw3HvsDQ5ftJ8g8J811k2/8gFvaw==
X-Received: by 2002:a53:b119:0:b0:67d:e36c:6beb with SMTP id
 956f58d0204a3-680bd614b7dmr873412d50.96.1797530268703; Thu, 17 Dec 2026
 09:57:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119221321.62258-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261119221321.62258-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 17:57:34 +0000
X-Gm-Features: Aa3M54raGTmehWxG0ZU1UjtRf-uPjTtGB0WAwRo99esUX5KcvSNyGlgOeeL56jA
Message-ID: <CAFEAcA_NtE1uBQTvaobWkGbG4daHMD8e9vQ_4OcB-djf0swwgA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Include the overflowing event in PMU timer
 delays
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Aaron Lindsay <aaron@os.amperecomputing.com>, 
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 at 22:13, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> pmevcntr_op_finish() passes the number of events remaining minus
> one. When it reaches zero, the instruction event converts that to
> a zero delay and no timer is armed. Add the overflowing event to
> avoid the last event leaving the PMU interrupt pending forever.
>
> Fixes: 4e7beb0cc0f3 ("target/arm: Add a timer to predict PMU counter over=
flow")
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  target/arm/cpregs-pmu.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/target/arm/cpregs-pmu.c b/target/arm/cpregs-pmu.c
> index 46df6597b1ab..9e27c38f855f 100644
> --- a/target/arm/cpregs-pmu.c
> +++ b/target/arm/cpregs-pmu.c
> @@ -106,7 +106,12 @@ static uint64_t instructions_get_count(CPUARMState *=
env)
>  static int64_t instructions_ns_per(uint64_t icount)
>  {
>      assert(icount_enabled() =3D=3D ICOUNT_PRECISE);
> -    return icount_to_ns((int64_t)icount);
> +    /*
> +     * The caller passes the events left minus one, and a zero result is
> +     * not armed: with a timer due exactly when the count is reached, th=
e
> +     * last event would raise no interrupt.  Wait for the overflowing on=
e.
> +     */
> +    return icount_to_ns((int64_t)(icount + (icount !=3D UINT64_MAX)));

The documentation of the pm_event ns_per_count method says:

    /*
     * Return how many nanoseconds it will take (at a minimum) for count ev=
ents
     * to occur. A negative value indicates the counter will never overflow=
, or
     * that the counter has otherwise arranged for the overflow bit to be s=
et
     * and the PMU interrupt to be raised on overflow.
     */

What does it mean for this method to be called with a zero argument?
"Time for no events to occur" would be 0 for everything, presumably.
If 0 is supposed to mean something here we should document that.

cycles_ns_per() also returns 0 for a 0 input -- is that case wrong also?

I haven't looked too closely at the code, but maybe the problem
is in the caller? If we've exactly hit the point where the counter
overflows, shouldn't we handle that immediately, rather than
setting a timer in the future ?

thanks
-- PMM

