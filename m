Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB4A606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eiCP6TUE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VjEslpKt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2Oi-0001H6-IQ; Thu, 03 Dec 2026 03:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZ2Oe-0001GI-SA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:42:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZ2Oc-0006Bn-QY
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:42:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796287344;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cWu7H4zpTVlVrQBFm3GKxCB9tfbCcIeD/pyxq9onpjE=;
 b=eiCP6TUEMr1ctM4mAxnwi6OpxL0f+aQUE0avNJpgdiOoVJSmpUGgg6/eHaP6Hsn8wuUBO8
 jC/c4FSxUuBue2iu3eSifHrB8gJgc2ojPVHvGninCpPswr5HvzBH3mE+YHucO12+y/Q8VQ
 NQ8fgFSUKxZst4gLVmStQB5Sg5xR0/k=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-21-NV5To6-JPuu3Y9Jy0Lg7IA-1; Thu, 3 Dec 2026 08:42:22 +0000
X-MC-Unique: NV5To6-JPuu3Y9Jy0Lg7IA-1
X-Mimecast-MFC-AGG-ID: NV5To6-JPuu3Y9Jy0Lg7IA_1796287341
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd652c0385bso10744673a12.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796287341; cv=none;
 d=google.com; s=arc-20260327;
 b=n3w0XvTtpCXJwGJyoywQTvhFcL6P/8YXI2q22f7WEfhYrbl9wJ0FMklu7ykFqwPRRL
 L6XRM1ygNm2qx/pr21+27d7IWvPIeIzkdkW/FucUg4QtGkFrIvKg22tWY1ANKBWk8hmV
 /bUtEU9i7uMvLPVgg63YKsMMYciEtV34Bb+ddm6WhRZjCTNdnHbFhTTuBgk2MM7U1BQv
 lziihMO6q2yshMBn62+hsr+2JoHhcqdryJsxDI6uq3MXXtK0E0gHy8Q8GLfsuHFH0rS/
 zF5EttyzqQCItqasVLJos/zOoI7ca+vOp55OO406W/mWwYKT+r6mcDGSgqBW97C8d+Vc
 /4OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cWu7H4zpTVlVrQBFm3GKxCB9tfbCcIeD/pyxq9onpjE=;
 fh=/XaCZvl0Tqpu94mJ8ePmsQCnZuep3OWzj7cDqe61xB4=;
 b=grIMgM66ix/5WYw/X7tR5rroGK3x17Y0ytzEcSi2Y+6fIDnOPBKKtFgYyTj92II+zJ
 y1XbHI9gYqcAqOVtpeSnTzQgph8yio4aC48KJce2X0mEK26ZcxKhP4xb7Kza+5fPmBVa
 ocEFidwV3gvl5xwm3w8jXxnhg9Y1IURKXRnbcS+QKtsKLKex6Lg3rd8c7oM42jZvT7oV
 XGkyFlzmADoDhKgZqkzPtILibe9cCTlLFVfjeuwd+zhz+OqKoe+LfuaudwqSfjy6ArkY
 9jEpeIJK6T0AVrbJ9Yk8O8k+Y3HplNQUdyA13Q0iCfw1T3dNCGIp5WtIwcrfZPpVL+jh
 aecQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796287341; x=1796892141; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cWu7H4zpTVlVrQBFm3GKxCB9tfbCcIeD/pyxq9onpjE=;
 b=VjEslpKtR76/DqCu7LcXKlmRL0xxCNhzCAE+92zRPMAPyvWrZQ2H7wEvLnqWQmtpoW
 pdGapPsMMOm/d2yx6VrbKz1fETsYuERYseB/AMfpXzyYhG8qCJZ3xBD06v4GcuYerGsZ
 Jh7E394MzG6dMLWuVrf1O5YTU6a67T9R8gxLwubz0iUeLjmY4yNfmF3yZsS7Bf3iHni4
 lnP0K7UpN6qBC/iejUvRpDUjaT2+nHBCyWtLvbB5Bmxr0nih7ZkaySgJMhz1Gxq19YVH
 1oFqegsiDmSa8djPRhJ8zkBC7FQxj4HQ1bMRx5XdNxNXDNWbkPOrqeHvLA+eynLQU7Q4
 PW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796287341; x=1796892141;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cWu7H4zpTVlVrQBFm3GKxCB9tfbCcIeD/pyxq9onpjE=;
 b=tedo4p8FNsvFe0K63N2cX47k4oi8C5VKoF/ES8z2u4Jgb3DnejYsqOx3/zfDubTple
 PLVxxlREEkZfAx7l0vDg/V4k0Vi7zLzHYJWTpiSnMrKggogi+NfHT2jB8qxQT0eK2Uwg
 TIl0dN9w0m7W3Eohl2pUNSsH4c5x38JUKUWnVPPQ6mInkVun8iXO9it5JLppOh5+yxXy
 tOL98n24FxfG4ncDK04w/ziTAcPFroltaolQGRz7KEC6554j4qvhZ7gd4btjUgPi6E9f
 RDa0yY8q9eIUd+fUgaYyTAMdm8+uunvH9/WHeleU8kDZsFVtaauPqBQDJCP7CNywkZfl
 aMrQ==
X-Gm-Message-State: APuU4Z/sWck6K2AcfQWFRUrPGxpgjsCx1jJe0d1b4RaQ0O7oZ4wGiswn
 gSuV06nCJ3Tuwc3hfmEIqj90ZttahyJD4aNFvlBkr4vrLEI2oCeUebek7J5e9VO9pqoRSB6MLlx
 iYokHpShjXaFG6ZBG2TZUWVLltYUdjp7pfzL8ZEBnPlKqxl4Kdb+7026L/+Q0nKIgKI/XfuJJJ2
 mbmBKhiQZK/Qn5t/NGpaDp1aUsDXZTl/U=
X-Gm-Gg: AZFdTZeHDQS0Nkg1xyshncutUJRo/Wu3Ph2tpbRE6zEHV1v0Mr5G0y2w7YBP7KahVp0
 L9a+wgTzY+HFNq9mc4QdAUiMTrQWhGnSzgCv72ZGIVT44/vRfGp56+uQjE0Xv8TFFeM29vyrbq/
 CHyKHX78LVly70+dFYDdoXBYN2vqatJobkwx50+qVI32bDb27i3kZ47RgGJsuUfPawsMgPLv1qs
 hdRpgu/uzYBEk5JhLYA8qQK4+ONuEHyiDkSaQo9ZJGx6Z/zEKRM9PdsnB6DMYIxylqPoBCOxULF
 bQ==
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3b41c977019mr38469920a91.56.1796287341111; 
 Thu, 03 Dec 2026 00:42:21 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3b41c977019mr38469903a91.56.1796287340601; Thu, 03 Dec 2026
 00:42:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203034911.64402-1-gordonworldlee@utexas.edu>
In-Reply-To: <20261203034911.64402-1-gordonworldlee@utexas.edu>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 3 Dec 2026 12:42:08 +0400
X-Gm-Features: Aa3M54qMLgQ3rBfyhiAG-am19Az16YMHV08RIFowG9a0-qPPtv-8ijjIQOvuBUw
Message-ID: <CAMxuvazxoZ9-33U2UAXMmc8s4gBJ3baB+5+-EmpTadQ9xLax-A@mail.gmail.com>
Subject: Re: [PATCH] audio/wav: flush output stream after each write
To: Gordon Lee <gordonworldlee@utexas.edu>
Cc: qemu-devel@nongnu.org, kraxel@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Thu, Dec 3, 2026 at 7:49=E2=80=AFAM Gordon Lee <gordonworldlee@utexas.ed=
u> wrote:
>
> The wav audio backend opens its output with fopen() and writes data using
> fwrite(), never flushing the stream until the file is closed. When the
> guest stops playing audio, trailing samples remain trapped in the stdio
> buffer indefinitely.
>
> Call fflush() after each non-empty fwrite() in wav_write_out() so audio
> data reaches pipe readers promptly.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4780
> Signed-off-by: Gordon Lee <gordonworldlee@utexas.edu>


Acked-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>


> ---
>  audio/wavaudio.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/audio/wavaudio.c b/audio/wavaudio.c
> index d247dd3ffe..4e0cf1d4e8 100644
> --- a/audio/wavaudio.c
> +++ b/audio/wavaudio.c
> @@ -50,9 +50,13 @@ static size_t wav_write_out(HWVoiceOut *hw, void *buf,=
 size_t len)
>      int64_t bytes =3D audio_rate_get_bytes(&wav->rate, &hw->info, len);
>      assert(bytes % hw->info.bytes_per_frame =3D=3D 0);
>
> -    if (bytes && fwrite(buf, bytes, 1, wav->f) !=3D 1) {
> -        error_report("wav: fwrite of %" PRId64 " bytes failed: %s",
> -                     bytes, strerror(errno));
> +    if (bytes) {
> +        if (fwrite(buf, bytes, 1, wav->f) !=3D 1) {
> +            error_report("wav: fwrite of %" PRId64 " bytes failed: %s",
> +                         bytes, strerror(errno));
> +        } else if (fflush(wav->f) =3D=3D EOF) {
> +            error_report("wav: fflush failed: %s", strerror(errno));
> +        }
>      }
>
>      wav->total_samples +=3D bytes / hw->info.bytes_per_frame;
> --
> 2.47.1
>
>

