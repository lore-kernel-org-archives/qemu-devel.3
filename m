Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEE6606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YYMwOxtb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSWf-000856-R3; Tue, 15 Dec 2026 08:25:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSWd-00084P-Vt
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:25:04 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSWc-0008WK-2j
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:25:03 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-675617e81f9so755042d50.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:25:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341100; cv=none;
 d=google.com; s=arc-20260327;
 b=DNnuVMfZFUhvDtShQvNlcyeNdm51BWxV2HEFR6I8JzZLK13etkvQvA3gG9oTdrsYRG
 BnAT1veCRP9KBu+WrRh5Bms82325J5Hp5j4ZCHjbfI8YOvbXmEyxfKgg83s3dEGNu5NV
 rqgDxkX7dpsUV5N6qYWQG3F/cf7PPSJsrnCRaxaOSltWB4A9o4CqiENq4N9nd58PLMhs
 dwdzTAHJQ3upZkSQdEXHEL0xRTvH3ahT/+lkG5qv5WKwKSUy7jD2oV1o4eW2O+bZ5NI0
 qHZ3zn/i+j9Y0UXHEoY4Pcmv2yxJyN9GPIGWZ9g3KLLfm5LAI++atJgRXHYZaec5UONs
 J84A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 fh=KE3T6s4H0ChpMKYI/h/x13iZi63AQA1EnpHUoBSZsrc=;
 b=iM3H8qp4l+SZujOXxpoCPwJTG+9/CwhusIrYxuc92IVcf8F95oGsUI0SFjDlK0ctWf
 IC/nkm20o5BNtTfxnbMcP/5aF6t61F2+Zi4WTKJK2XyJtApTh/y1p/KI7xJytlsyigGF
 YcIHisZRrb1Gp2vG4M3mJT1zt/FoL6CwBQtVWyVeQS2FaggQEMgeS1y6FNo5QSG1dWKu
 J93l70h6vWbRIoyjbcTs6+ePZWquz06S8EWt9SQ4i1spzxg3/Q8aSY/yYJ39EVOHtDYP
 vdZ5ztiwHXxnSiBir5wQOrE5pK4/rqz+ioa/M7UD2ndoMrSD9AY4te3QiuuP2wWwHVxM
 pMZQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797341100; x=1797945900; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 b=YYMwOxtbPVPkMiinLmtH5ii/FOY2xuTwurMLDo2PzoWyZOnFLY9LVNxTCKOpva0qjo
 Ii5HxXSXpUJBm7J6Dex4bz6vpWtnjghpGZnim9FuDgsXCcWu2EHNZAty2hnUEuMTGZDm
 UE2CGKjgLb47bewKrtu1sp8gCbHgG1QQX2afUxZeI/4GbV/44gY0YYSrijif/EqWMKZj
 OGRj5ve3yFyHTm6PWiaUGS+7MgEZUnbjLh9Go/E76DX7qoyZv+24+8IReXw+cWdss0TE
 C66aCCqoCYrjXXsVv0y/phzmgSvxanFSZcnh4xptePX9xmGo8utN2tj5vKfWoMvDGsH7
 TDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341100; x=1797945900;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 b=0XNKi0kyH9v5cbuf5a3+tIyNf4/PUj1/d/OxW4ILxd/RSGPaBlI3+jFRe2TPyC5SE8
 tiG5rPwY3uFYaipTH3SoGPqTDupgYbUEBqSoUE27ekDQHsM4XbJ5tgUNBXgUn5rMxoTi
 zNgx98Hcrb6UxBfHU2HpH+nWU3r+FrvMd8jPk3KmndJcBRMea8atJ5flXBzcd2Dblfq1
 nnPUJ4U9KWnXN8CPYzC444NapyIQZOnd//QnGL50nYMW71VTmUSHnnMqg48ivdAgwmOK
 Tht0dVB09SLTGzw1fL0Z45aDHkP+MeoiWAFRhUDYbGITilA6JdUcra0+8ClA5O+9EQRN
 wo2w==
X-Gm-Message-State: AB4q+uEau8z3nW0LfNtGYO5uft7iauo9LTu3owOeAuLMqNEV/tVmNvGp
 khK6rIsVt7FVphC2oSc+O5eZb1LMZIEJ6TaJAf4kRIXOLD+5GQLGVVJb2Y81Xb+FgkUo1bkmmH1
 5Yx9U5j5gUwQoYyRG/4TuylaGxFDVF0k+FMaG+bxDJA==
X-Gm-Gg: AZFdTZf5dRCnHzTjA/5R3b7lwzQPqnbsuEhrRpEFnR8/deIKotDdnD3u4/wV7XkTcZp
 yuwB0YMjI4NHav8d88eATDjolZl7qhr7jOd8fupO1YGUASOuTjQc/seZUQUgaivn0v4yYEL+UhG
 drh+UIzEVZSWJfXMMmlPwqzPkrHMWzDny7wiTgemKkIU/9Xr9gNpIp/Yklc6N7SE5OJ4OZbRYZY
 CFMhVrkPx/gBOkILfy3NtWzIx0LFxpEvrVtQOZW2vTI7cIWCxIv/V6V02YzYMIu2er4qrz9u1GB
 IQCKuV4T8UgRoj/GXTizUlp5dyLkaXm8GL9yumvfeihJwNWbmx01gvbl8WVao8uyJWB9c+GhCTF
 Wu/dQAdCteRDYKhrEpOxNjN0ty+UWvAeNpp4LoApztPwndcr7GwE9W6apd2sfb8j6qzkGU0TlCn
 oIN9IpoojUCqNdb6eAhYAk+5JMKwcGLUqBYcw21E16sA==
X-Received: by 2002:a05:690e:12c8:b0:680:95cf:3a56 with SMTP id
 956f58d0204a3-68095cf425amr666930d50.69.1797341099938; Tue, 15 Dec 2026
 05:24:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 13:24:47 +0000
X-Gm-Features: Aa3M54rS-1qZfsBK8P5KEWwo-dXZZJVeKlYeklu63u5FT5Ap_I8cAFDvyrIXb20
Message-ID: <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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

On Tue, 15 Dec 2026 at 13:11, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> In the specific case of an EAGAIN, 0 bytes are written but
> that's a transient expected state instead of a failure.
>
> So in that case, return 0 as the count of bytes written.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  chardev/char.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/chardev/char.c b/chardev/char.c
> index 972550ba1f..57609690c7 100644
> --- a/chardev/char.c
> +++ b/chardev/char.c
> @@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uint8_t *buf, size_t len)
>      }
>  }
>
> +/*
> + * qemu_chr_write_buffer
> + *
> + * @s: char device
> + * @buf: Buffer to be read
> + * @len: length of @buf
> + * @offset: Offset
> + * @write_all: Retry until the write is complete.
> + *
> + * This function returns a negative number in case
> + * of an error, or the number of bytes written otherwise.
> + *
> + * EAGAIN isn't considered as an error, but as a write
> + * of 0 bytes.
> + */
>  static int qemu_chr_write_buffer(Chardev *s,
>                                   const uint8_t *buf, int len,
>                                   int *offset, bool write_all)

The return value from this function is passed through as the
return value from qemu_chr_fe_write(). Some callers of that
assume that the EAGAIN case will be a return value < 0, not 0,
for instance in char-hub.c:

        r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
        if (r < 0) {
            if (errno == EAGAIN) {
                /* Set index and expect to be called soon on watch wake up */
                d->be_eagain_ind = i;
            }
            return r;
        }

I suspect you need to fix up the callsites to handle both
"returns 0" and "returns -1 with errno EAGAIN" first.

thanks
-- PMM

