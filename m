Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD20606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+AHWj0k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOEt-0007OO-Oq; Tue, 01 Dec 2026 08:49:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEg-0006qU-DY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:49:36 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEd-0006op-Az
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:49:33 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67bee1f693bso9036459d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:49:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132959; cv=none;
 d=google.com; s=arc-20260327;
 b=bd9rLL3Mf9gLpEKpaFZKSuLIFwcYk6Xz9OhesLJD4SgKhkwFHAvGpN7sQ+zoG+kZ76
 vVShprYZEJatz8yzoP1ovwabuxvbupK7Pk9fUkH8Xya0bIyE7VL2umFG/lNRWHz48KHA
 qRtsmHlgQcAt3Go/2Egb0UPBP2sRar3uiV5dsP/VqNnYnxSjtn00nxznWex7dOseCBOF
 9wbRdk1BGzzMoCMkfhCdnyrJf+uvsLyfmClJmwch2poIbbNwNRIqV+fY7fXBtaxy4O9f
 W2ky8dN3lf6xreVvSHYsXgBBz2CJ8gqzAQ8OLmvUd/jFMZjm3iHjKLziV4WM50A3/vTT
 7dHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=isPTBg81g23b8LJBlsniUIpuNxLjC+CtydLlIYNpt0IHsk4Cq1ZDdOxI0j1Rm5ph6h
 x74itPO6rAXdBSgYoI+F36ZWz25bzoaJLBCV7CP+3jAGeDth9NOx3w8YB4gvmhP5Ji97
 cZgkysBJ+aGoADDa30W8k2gbl+c37KqLVC+0JwIhto/YscMX5/y8OHa76Pa0ttcsF/lJ
 HJb7m6Yefb4BoEie53bBpeQEZ6rstnq+VPrhsxXSdBINYBkxZakbj6R7pmQcUVh/SeJl
 uur1Q5kY2y+DUwLS/hb+ZeL6/0/UjHv/4OrBfNURDQkFmPBecW7ToA5AWE0UTudifm6I
 bj5A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132959; x=1796737759; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 b=y+AHWj0kXpPj9ZKl6NXCDN8jMMlhnHbA96IgsKVr41SC9StG2y6AxeKA4mCeCyaD07
 BY5r+xGf8Wzmgb/jpoLiZ/uFiBfU/OTaQRQYBXVd7Cl/1NdSm9dL1xbF6ZpqFn5ocxvk
 4LVyi3glOyo6ZXRdTtutyAdcKnpm0CK3ZcXGT3DVEv0v77cRM1rMHh82wH3IFb1uHx1m
 dh5/GDFVSYwCdjDr6Hib0lJoAyVCEFp+Uy2K6w4Ndxd5P4UOCpps3d6TP4HBA+x19Yvf
 fOR3nyZ7jBFnAZs5ux6jISwCtPhA8FBkABKnaVhzE1M2yEVGKAG5qk7gqrhoYLhc6ukH
 2nRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132959; x=1796737759;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 b=MD4hEHxKPYpbQJHHov2kHI8uKpRtFLAAlGgJr4juvGS2PkOnQIfdw7pxbug94F3PEu
 /WIG4hSjiZ2u7xWuMk0Cq76Fa7ZVgrieGjLAC9DcVQALTQm+6G9oR3/veQtGdnoXwP7l
 UpitFW8XUsXQx0M5GUpSL/cYfFWPk4aBZRsKmvrH1jfHkYC4qROrDThlNNnEJwk3rHqB
 eZ2JpluSgVTutfTSx0Iv/zGLSaO6wGPqE+Z26tGSiQdkxSzow5ubXgyc/7X5brRGym96
 OWOVcG/NwjvteOVSVh9SWWNZQRYy4NsCrrI3nghoBJN6SeFHKEG1RGbu28ltKtnCWwvD
 MTPg==
X-Gm-Message-State: APuU4Z+oztwlbijOL7UzCLrbsJpEPUg7wzDMzKY60FXaMWEl9XjPq/6G
 9ooQXrVQcjo9AHbUJ8MmjCx3ahUsWGD0XOzO9DE+7hUqWcBC03cjnA2yJSmYdEomO1yeTtLqMdG
 7NZRYKNRrXBoLLYdK0SAGwA9fKR1bFf4=
X-Gm-Gg: AZFdTZe6iH8NpEVJpS9yp1UEvlCrdtN2aA8U2uoyvCl189cKv9Zc8CHpfkcIV3E/VUK
 dwEbDrbdM/a+kjjK6/zVvEckO3gsQaM/8ii+u7WiCiS9n62FdvqKrzzLp7fzHHfl4N56v9CW09p
 C+f0RIlKgGC8N4RKJYBZ8IkJpw4dCZ3c5XZSNr6VtmDNerwAEc4yVkcgopqDmxFKoc1/qEh3HvD
 ag8lo/A4UtUV/5FUTwC8aFbUJovFOHf/Lk9vfiZyelIS3YRYbrYxaZ7r+eNDifW820Z3Yff68EA
 Efxgpo8GaSplhE3xckleDihmibJMEBa/U5v46lMg19DXFo9UEcXZKYPKubQ7TU0076Q9+Tv4J/v
 3PqOvhzJj0mRS5D590EYOJrAZR/QyYJUNCZRSEfi1G2/r9CRnraEZZLU3wDV0w3gfjJVJ8UcKIw
 W9UTpT+l3wq4Ns
X-Received: by 2002:a05:690e:4806:b0:67c:6cfe:877 with SMTP id
 956f58d0204a3-67df43f35d2mr11114011d50.19.1796132959250; Tue, 01 Dec 2026
 05:49:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:08 +0800
X-Gm-Features: Aa3M54oxOQT6vzrcPSx1qSoLvEc9dATb8-H0dDgeO16g5uv3gWFVfPSAqPb_hxc
Message-ID: <CAEUhbmVgUqOkhJOryXiynmyV2ujmdcS7BuwYySZ1CLQP1+4nxA@mail.gmail.com>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:06=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Extract the core reset logic into a uhci_reset() helper for internal
> register-triggered resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in uhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-uhci.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

