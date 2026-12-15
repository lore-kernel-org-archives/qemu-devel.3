Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC82D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HeEM9mOS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTyz-0000HP-9m; Tue, 15 Dec 2026 09:58:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdTyw-0000Cj-Os
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:22 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdTyv-00084I-BA
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:22 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so9826387b3.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:58:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346700; cv=none;
 d=google.com; s=arc-20260327;
 b=q+PZBQEpHFMfl6T8C8LrXMbfw6nRvvKGLcjeaDsHEacg6gXuCI+paxiOwG/jeC9dCE
 s6JHzaB7+IcyQjHH8zO69ic9RTYSGB/ZBXNGOpmajcuWB8AiOvELeQ81VeiNlOuP9TEe
 MQGvHnGTlrGBuVd8JHmYcQMSMUKFqIawuJFCuPiNF43/O2HcaYxghHPoXxSe6fu0u4EM
 jm5ROlgJdHUpVO3YJKdfF8viOcg8mQ4UfXkxro20+GyAoj0qULaH7NzcbiBSsgCTP2XT
 BF+dXERSMrK8wUB8eowMdrhIpDS9atMCpp7yuo+DV+9sL+yEfSjjZ1O2ZXALXtIVTJYi
 0T9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 fh=l59ht9sOlg4MLsAOYYU0/2WUzY23jnvHoK1eQKl/XS4=;
 b=iT1fru528LlE66xK0K6NKvOJf0G9GkbQkyelVnPV/V9mlza2Cm46jSrl5FYLKR0r2u
 G4z1cIUZC+RpCdAIRHBfWkIm2/wzaBQ+vJI2iFr+ITDEDP4eqZ75K2rJrnPqcHKW6GvE
 2yISZhJK7GZA5vCQUtrCXgxQayuWQrfeGPMZNcAkoE7D/JuXZG2mt+T6tSUFJCdmctVg
 oJL76u/1FX0lsKU741JUKWV8Vpv7QDK85T7Gfa0psNA3ZCSotINbXJRkRcAlagdMwUBh
 rFEfAL8gCYCrtjOT9LaD7E+K4LjlyK4fWhlSpW6/SBTYOv8q2UUvaLTwdmhM1wQozs0B
 M7OA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797346700; x=1797951500; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 b=HeEM9mOSYP9RqMLDJt13+ytrMFIzoin06ZEArx2aY21cpQiFzfFyKojg/DGI8xXWR+
 kMxczH+kfy6k9DlfZnHPpYNajKkwU5l0N+EyHaptghQVhQ+HI2he4MkXnBt1OJWAjDVF
 K7FVefS47hWwhEFrc4Az7KaEeMR/UMxr2nCJPXPDwt3rmYKvnQVd9aHua6b+Sy6mw24P
 RN9GifCu7aVaZ4lkM0I0gKi8fACji1koswUlPYevqvCiLbqWxvSajZSL+Iya1zh2rqf5
 wi7BLIL2dnf+UgwGQ0coKTR6hYvjPXL8CpW0mgPhZl+to3wx2GkOFeEW5+DQHaaIFvEv
 OylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346700; x=1797951500;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 b=I1knx+j8fqDdOdAkY71pEXwJf9XIjs7o0qRTk7KKsVrKDx+gGyP5psrtAlHD3g5dbJ
 YGLxPwD3ICb3SuKTmmNKYxdl7BWMSJF2V1lXSQpu6nCUsSwoHi3p0U2DM6b557+V5LNF
 HytpRbiYIAe3Shx8TtF/+lOsHpci+kp5xlGN24LbyuxB1nIK+SvwGaGm+FaKG6RCNkxA
 dhNcDL+TZgjJ33CLHYdwqmlRMJZG0ti60L1fNC/c5ft1bCBBVkFgGWrW6cn15soXcfsq
 PSR0qDqF2CWQWNbSk+KjRi8xgNPlE4/0wmRbC92J5olfNwXHS6NoM4uT930iQtdJw2iq
 EvXA==
X-Gm-Message-State: AB4q+uG7kLMWmdzmyoDOfEi34aRSDDhFUv3lr5Y61ff6+BBFZm22FPnX
 zeTpMV6Q2uFKJQ5W9iBFLJ4bcROmRFBeEBvu68tU/zRtXfKkbVpwTeoUmLPpkYfMuSzXVAuweaE
 Hk8W9DHAXttbAl9mlL1xBKARZb13S68bVIxkuxdPVJg==
X-Gm-Gg: AZFdTZcyXe8sP3PK1JDRutbZYzEd+TsybD0Zg4fV0uneqr37T8Xq2kD4fElhsBOUvii
 u4k7iVAjplmhwXEE5S2GSg2sWGYb7O9PR7ZZoDOC6OBQmK7/KI2wfWAtAwFx0df2x3ocyqAwiRh
 EuibcL2pOBVIKDZTCeLDcfGlEAOsrzLwxF5HWbao8/Jc7dcHh0/jEtpwvHg5X8bdoCrgpN0ZeRC
 PMSfuFcOZyLyU2sEplbCStShdVF3HUFy+sJrra3YGPPBFyIQXd5Bm1lCwoKfxNt7VI445++4rZi
 72Q2pcPOZfzhKJ9XMFOkqyLsRVkkCFiHeiF62XTD8p9iUtHp+cvcB+v0U9tgatT5WHYF7e7nI4A
 FRr2JD1Yl/dDQJOwetLtqOlg1uPw7WKi1q8sYHitecor0TnG6xr5jYUpomgE6Q4ssDSlQGmQRiT
 8uNitznLel88Ac7N6T553C6e2yeVmE29SRrcWWUrPdglFLQZ2EDy4WtZKfQkTujU4=
X-Received: by 2002:a05:690c:16:b0:8b3:4dd:5fb5 with SMTP id
 00721157ae682-8b7a56c1ceamr10763907b3.27.1797346700094; Tue, 15 Dec 2026
 06:58:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
 <20261215141734.52419-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 14:58:08 +0000
X-Gm-Features: Aa3M54p825veciYW5duadhD_PV-C-az77MjGBPnxWTSKrg7FHbp88oAh63Ed1sk
Message-ID: <CAFEAcA84YK8hrRqMCZn2BXM5LN5af-n4RpMjLkKv1Hd0JZjwfA@mail.gmail.com>
Subject: Re: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an
 error
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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

On Tue, 15 Dec 2026 at 14:17, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Preparing for having qemu_chr_fe_write return 0 on EAGAIN.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  chardev/char-hub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/chardev/char-hub.c b/chardev/char-hub.c
> index 05cf722b5b..6c4e620bd9 100644
> --- a/chardev/char-hub.c
> +++ b/chardev/char-hub.c
> @@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *buf, int len)
>              continue;
>          }
>          r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
> -        if (r < 0) {
> -            if (errno == EAGAIN) {
> +        if (r <= 0) {
> +            if (len != 0) {
>                  /* Set index and expect to be called soon on watch wake up */
>                  d->be_eagain_ind = i;
>              }
> --

Doesn't this change the behaviour for "returned an actual error"
from "report the error to the caller" into "retry" ?

-- PMM

