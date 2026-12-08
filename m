Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4882606A687
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qldLwixW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaqhy-00066Q-Pb; Tue, 08 Dec 2026 03:37:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaqhw-00065q-MV
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:37:56 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaqhv-0006tH-3Y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:37:56 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b503e2a87bso5157307b3.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:37:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796719074; cv=none;
 d=google.com; s=arc-20260327;
 b=Fc9GMtajBzd9O3GFkizDZiRwI2q/3uQ5YwNw0+773pwCc3/PC5XAtFHRS6rnGWTX8w
 g1F7xqxY58M20sks2CwVoeUap2bsoAXfT1RRP6FFvPcaw2Y6kz3q3IMctb3U9VSl5+N8
 KMYE0p/yVtEvH36tjkela5HN3cwMb+dYjUrjUKoN/PqYebQywj8bqgYw/jMAysamfDvT
 QDJYziRI8a6xKrAgdgKfzNsXHT5sDsyU9/zhR87XhXTzNkqxtSxlMUg8WxG/tw357A7u
 lt7ZUvs0ffXoI70GXcw3Mg0S2Q47iLfRYOIqbbP4zbyk5HIfsUWpFF98KXNDMlK7C+fQ
 sPnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4iEmtxP29MBTmsMtwCXlE8VKBVMRoLTwg9jU/5gyteI=;
 fh=a+aOjYSYa01eslmKhj6/VwtoOPR6e49alylJgQ/QGTI=;
 b=iXG0yQTESU7TE21bzvnApYIVQ76+a2T2UoqzzfWy46B3AYc4Wge96NXIuR+6FaMGCT
 AbxZW+vMR6yNNNzescne6cWgNfMAEftIYBTYFjHKuUugTe0f1+aphPwJQ9uaroBtrE0H
 5o4WJV3Oa5+YBmtXwdrplmbYIjzX79sQxa81fTQK3KA2lZaTmn/49//2ZRS3loc2fayh
 H9SdYwyxecBjeMo7XMXd1m7KL7pV0amOCeXnvJGWape9+X0RBy0iF6kb2OlktjCTSPRS
 8DeiBV9RuH3Vbzt3YxmGaaeic5fX0Z7gcFzcYvk61geMBUnrgB3CI5g97UwJDR/8bBLK
 KUSQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796719074; x=1797323874; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4iEmtxP29MBTmsMtwCXlE8VKBVMRoLTwg9jU/5gyteI=;
 b=qldLwixWPnoqxWblCWBH0W3FMdL4fTAaR07qYoLjazd5kUQX3qXR483gY37mrVifys
 Eyi5fggN3FdZHPDb66pOHRCFRubmMOcj+0f/cCJP04afEUjrPYFREo83D1VnoBUj/d+g
 eXMd454M3+Q3Hu2VkN3tcI5CHgrMGx3XQesCgy5yWkllEK83PL+MxjISKAhBar7VRh/A
 iHu8o6ehxz+KjfIaxPGdT7yiF+9RezNc4jIrV9bZJB3J/eLp+I7X5q6ZU+R11ikF6N6h
 N1dICN/W/CGqkJxnlCDG56Ja/d9sSLixIxJFnZWp1yC4QTl/mTEmYTNm/OvHgRaeXc7I
 zbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796719074; x=1797323874;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4iEmtxP29MBTmsMtwCXlE8VKBVMRoLTwg9jU/5gyteI=;
 b=RnwVVoc1rJY9wS2T4iHT8SrT6HisO2zQDGWw2rraETJj1D0U/+SRtkzZejmb0pCDBK
 tVxQt7+nMT1JPLAoKStgCHJlkvnq06h6ktCqrmmSQmaSkZPM0PzXHclGdDCIkoOhvrMF
 lYBfq74tpQe19DOLH/sGF1wMqtj4ck3w5sdxr4sc5ZZ4GGn3vWqk1G834CD80JFwF9OX
 yvscdB3rjasNvaX7cQH1c+mxBfxwoObLaP0qidHCQXTGqxbLrHid0Ib8k7SiHz5Xa3K7
 eWpJHm6iHca3v2e/K3IKFJRc5MZNbJ8sKz8P9nZvxGlqfS5bDg7NdIQFkn18ra8YslVw
 r58g==
X-Gm-Message-State: AB4q+uFfPYcV157rcQiwd+9PX/+8RVJRpmE1wtHMJoXzy4OSbpOwgTGz
 5LdQJUBaDKYsGw77tdUSiyEReLXr7S+7Dr1/KAMtvJbXg+fUCzI7abFpKgL+KwLJuMzZc8Fj1ZK
 xTwDx0tLOANJSiHWKzc20K//xb64PoLW8VL/Jn8Rj9A==
X-Gm-Gg: AZFdTZdS0SwSO2y/38icMUQFZA+qAg4qce0zJVJ9/reqmQNxY+qPAKBN2M2Td/sGY8H
 p1vy3CAJ7eQpt1M2xIsEQjpy1bdaM8iPxqXpAfgdEjd6UdyxOvxFQmYPCwCd5/qgsyvPMPFQfd6
 Ue3z60b4aiwbCMfBEycP0axaaFuZ4xJBp/dyJO5ZavROjdZmQScolYJcffN4JHx6oc6ErP4ZoGa
 b2SgpeXY+KLiQ4VkDmaJEqTYqcnWdmoqRcq5QCrRk6KS/eL5emV9X+4IgU/8Nlijo1OOM7y21Cb
 gDj1zlZmnAqy4SxefsBbtHjnM5PiZ4+hnmbwTvlINpEwyRfFKboeHlws7wm7osJKOvHh9VeUCG8
 CFtoiTsQ28sWqX72K7RA8H+YmGTHeaC+J6EH+fY9AFldOkBhTzDp5aubBmJvSjmk3xyb9NfUPeO
 Ad0CzMTBvkdJvMJIy9O9ISPOnOicD3aaYiyEd0haS+Og==
X-Received: by 2002:a05:690c:74c4:b0:8b5:6e9:2182 with SMTP id
 00721157ae682-8b660e0679amr62782797b3.58.1796719073499; Tue, 08 Dec 2026
 00:37:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207213619.22553-1-philmd@oss.qualcomm.com>
 <20261207213619.22553-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261207213619.22553-2-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 8 Dec 2026 08:37:41 +0000
X-Gm-Features: Aa3M54olzO97LcYtgQ-A-0nCqlu_sLxbN40z6yXD4uuKnab4mA-6AjT4enxHm-I
Message-ID: <CAFEAcA-zz3Kh0Bd7wS3UKLe05LPqHia2_7Q-4AO698VMnMPspQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] net: Handle QIO_CHANNEL_ERR_BLOCK in
 net_stream_data_send()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 21:36, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Commit 1f9c890fa3b6 ("net: stream: move to QIO to enable additional
> parameters") changed a recv() call to qio_channel_read(), but kept
> the errno test.
> A would-block read is reported as QIO_CHANNEL_ERR_BLOCK, not -1 with
> EWOULDBLOCK, so it fell through to net_fill_rstate() with a negative
> size and hit its assertion. Check the QIO result instead and return
> G_SOURCE_CONTINUE.
>
> Cc: qemu-stable@nongnu.org
> Fixes: 1f9c890fa3b6 ("net: stream: move to QIO to enable additional param=
eters")
> Reported-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  net/stream_data.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/net/stream_data.c b/net/stream_data.c
> index 73b45da9fe30..e68c663623af 100644
> --- a/net/stream_data.c
> +++ b/net/stream_data.c
> @@ -97,10 +97,11 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCon=
dition condition,
>      const char *buf;
>
>      size =3D qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
> +    if (size =3D=3D QIO_CHANNEL_ERR_BLOCK) {
> +        return G_SOURCE_CONTINUE;
> +    }
>      if (size < 0) {
> -        if (errno !=3D EWOULDBLOCK) {
> -            goto eoc;
> -        }
> +        goto eoc;
>      } else if (size =3D=3D 0) {
>          /* end of connection */
>      eoc:

This gives us
   if (size < 0) {
       goto eoc;
   } else if (size =3D=3D 0) {
   eoc:
       ...
   }

which can be more simply written

   if (size <=3D 0) {
       /* end of connection, or an error */
   eoc:
      ...
   }

(we still need the label for the goto from later on; we could
recast the function to avoid that but for this stable bugfix
I think better not to yet.)

-- PMM

