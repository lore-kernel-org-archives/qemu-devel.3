Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFAB606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WtbTYFrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabeR-0005rx-1i; Mon, 07 Dec 2026 11:33:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabde-0005pH-AK
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:32:33 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabda-0005T5-GG
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:32:29 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b360828905so29983967b3.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661145; cv=none;
 d=google.com; s=arc-20260327;
 b=dAWSl0qwiLLoCQXIENiV+Jo3/ZfZHirohgxCerP9yX7/PqxJX1RFqBtu/NOMxVcNTO
 NTqi/VGDT9HPYjo0OCroZbSeIeCbGvFqbxgYOYYSrJpt6J7/nc2Wlbzj9L1vu0gIu8Zw
 /RyhZCDeMCAKjZvq8TFupA7ITPvANHqQljQsTsJgfAtnPbToDck05zMLN9oFVHBWykxr
 pe+sqxD74lQDxcJHdwXsnPFw7vfqkkI6JjzLRIFCbtNt6gUGABt1beVWa3rOh/OUZ0y/
 X6zPeQXhdt/9ic9/2ZkxspOQuWUo190pZKwP26XBcvSa3veG95wzqyM6en97x8j4F52S
 fWRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 fh=QMW7Hy9EmeZmaraNFpHEhmxkPnArQ3cc4iIBW8YTUaU=;
 b=YaIVe1Gk1Q6u4MgBi3/LDHnupyfPsnO5WBd/wPZ/+ucFq30SvpzUhEsG20hTtMV0pg
 rprZ2YLOoHd+nJKn2iXEZLCtdiHGLHZ9ErTSkpkjiNON4LwpE/cfBfRB8dbIo1BX3n4d
 0ESOIgczISAklFWeDSJ68bC3n2EZD1sT7R3emivUGGnG98bIz46bofA/jlmsuEuEXRw1
 oMMnRv/UxCQHXzP5kOwcvV7eGu43hDW+qD2pA2z3EtjbG69ACIYb4z80Qzo2lwuA4KET
 +Sg6OfHo3HOFORA9KWowbzltaSTdBbds+UfmLdjBF5PRpuOzh0vrwW+UsSRoxBveYojK
 //xQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796661145; x=1797265945; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 b=WtbTYFrKDa91QK5m4AnQ+FrnRdKWbZvAo4YkhK4OG9KdmG07Sk8FQXyhvH+hbYV1K5
 U79+o8WaEvdfLtiy83x4CxRt9ZADcrYaOorlrrFWuWxK2Ky70N5u7uwBCY+uv3zc/tUf
 UqA30H5E1TZ7CKLvTDEhsEr5P0UesfqDFC5cY1p4mMd2hqUj5PgOIWd6DnroFJE51Nh7
 S9g5Ek9GhOZP0l2k5rlivGMp15V+QlbqTGRzLln88QYnb0t3vt4+wej2wXh+x4KHzcl+
 dW17Icvzldfj+CpbRJOB4LYMacx5SXgOMksLHGgbk/4UrBeZp23nY24LcsV6uGIYvsqz
 FBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661145; x=1797265945;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 b=EJt6Ps59UHztCEUcFDx2j9LcTuLnh6XgGBECI0XKO1kdO8hiyscx+T/6Fd8IuNNSen
 SnC8X2OsUVyOwdh/ou1OK6/0VRFqknHbKWwqxA6pGAgNVwSsh1T5JF9bKD5qsKK92BD+
 OwVmPhAj4JpnDGBNqVeHuCwawKLoNSSij6Y7tziwC8Wji0Cb19FKViSbTv7elsvvR9oO
 2Qo3UP7Q9V1EDMeZmuexGsIEEd4YsCCP1m8agMXuDfaulAnTl4W0HI3fKtGXcndX/eXk
 OvOP6GMGgAfT4xEJRVrDtToKqpWHt+nU0gO8X4be41d+Vn8jrfPsy55bQiH1gAJ743gN
 arwA==
X-Gm-Message-State: AB4q+uEffDabPEPN3suhMAi88Oy4CSUjuPcP6Uv04XVbj3rQXw8yUFWj
 P8GKejUsN/xnLZM8MulLaka/I6i0yqUb4uqiwru5J6GdK2RHb6ITZxJQGVOAWJY3RtfOyH+oLlP
 nKSyZPe73cgil56CDziXz20KtymwKg1L8/MYOuPVxpw==
X-Gm-Gg: AZFdTZd/6OMeqUe9+zOhc+B/5xr65l6rpK7SVHO44gua17LrxK3WwvzwMHfXmcOnGc5
 WR8QY6BfHipVgQdIeOZsU2TeHJYdEJ0oW6ftsvIsWkuZn73wi4ksulhHDBHef0lJLqxcMoFt5T1
 dYeR96pIk8P9GH1thhb8O9XUEiPO4vLJY9/Y4mI4UqelcDDk1v2ALnHkyCV+0OYClF1HZ7VYtiO
 tF/eUI7fLcHF5Xi4txVAwZnOG5WKRKlD3BRCki8qE2M+A9z2b8dYXxjsxNfQpzswJviMkUj/cHK
 +muVlqWJatVCwQPDwQQOu3+OKrian0q5FjMv8ovdn05BdTAILp2lINhbX3p8mcWyoEV9aYx7Lkx
 TourW30knBv1nLRcvGSC9SgQzsQ7HFjplHGWjdPPtkqtr5H3BReGUXsFRr34xa2VS3jNljOHNVq
 LrycL8Lkl1dGBmGOAPP7uF
X-Received: by 2002:a05:690c:498d:b0:8b3:7621:f68e with SMTP id
 00721157ae682-8b660d4e405mr40212977b3.68.1796661144862; Mon, 07 Dec 2026
 08:32:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126231631.3392756-1-peterx@redhat.com>
 <20261126231631.3392756-6-peterx@redhat.com>
In-Reply-To: <20261126231631.3392756-6-peterx@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:32:13 +0000
X-Gm-Features: Aa3M54qWExH1zwzX7SMBUYZZ4MOw2xOwnrUxPV2i8XbjvMo46GFwbPz_l8bQZB4
Message-ID: <CAFEAcA_MJKuMCA_EqPAO2whMAvvaAUbU4B=sUkS=7hncTUuoAA@mail.gmail.com>
Subject: Re: [PATCH for-12.0 v2 5/9] hw/gpio/zaurus: Move VMSTATE_VALIDATE()
 check into post_load_errp()
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Juraj Marcin <jmarcin@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Gavin Shan <gshan@redhat.com>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 at 23:16, Peter Xu <peterx@redhat.com> wrote:
>
> To pave way for removing VMSTATE_VALIDATE(), remove the use in this file by
> moving it into the post_load_errp().
>
> Cc: Peter Maydell <peter.maydell@linaro.org>
> Cc: qemu-arm@nongnu.org
> Signed-off-by: Peter Xu <peterx@redhat.com>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

