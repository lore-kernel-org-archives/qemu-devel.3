Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F718606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DHY3EpoT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTV2-0001yL-6S; Tue, 15 Dec 2026 09:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdTUw-0001wN-Hx
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:27:22 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdTUt-0002ue-BZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:27:22 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1424750eec.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344838; cv=none;
 d=google.com; s=arc-20260327;
 b=Z6XHsf1llrysjWsDNccmOGEtY7dGUmZaSUIWwfwX9zOa5XTgAL+tTAEAl9Bt22vNGm
 U7qI1hCrxiDsVHEHh/5flLFMH9O3imSjA2j/l1RLixhv61kQwYDNDE4H3reMUBMYujOO
 kpM+7T5R65qI54BSpMvp8D2ky9tm3R0fd4lfZUgYrmrsCt2QZL0yRMqEqez6UFuxmLIB
 KINJAGAmxR8PkRLZAc+CWJZOv1Jpa8FZkW0DndIEMbdIm2hEeXRAKpKX0MQUQPTeZWD1
 uqrafpE3jzkE1FUZH6wbn2NU5GqhAhlCuDSbig0+6JjF0fwJcFwojTCIgdiPwoes1rra
 dzEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 fh=5UABp/kFjuEMCf4d/1j28fDM6szsE6tTvo55800YD48=;
 b=o0YyoYzTWy1tfuNJppOJmk7qMtbTf5RhFkDNTjG8S2j4J8Yp9skiGmwQzQYahV0C/K
 V+MTp61stOORejHOjl5tXi0QoutSGyi208tE60WJYaHaZnNX6WGHa57bqhHysdMva3jw
 IjPWywAh9wb0Fhy9PE6ImMFi3az8ULh5S2YFSgKrylsoZkBApPNDA2A+z1uI8VE1g09t
 zyZwELJHgK90ZB7WcnzlX3H0ytGLroCvLwKDcqwjL5pnRwRB8CvphoMag0PgpnLNBS17
 sRqkNAN8LlOtxS0SC3t3eCjWUoNJaswYPrOIzfqZtBcMWitjmAEOa6Cj2mvcObEYPrZQ
 HDIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797344838; x=1797949638; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 b=DHY3EpoTz/Ak5GEywdVmluIOw79S7GChfmfzXfx8bawC8SeJAI7KYmyBWcfKXjcWs7
 FuzCX4hkS16Dfny4cfPPxW+kKj91TvOQxXAFzMqEkoWaiFkCJtubIqL7IHsh2ATdxkN9
 W9uu9+3P3w7uuWYvNFOrVD2XlT3dmRtenfimz5dUWusVvya2/gKwB/MbTRj0075N1RMC
 RTuov3nhiWxvn4gX4BJA1iqPjzcDLrzfkU+sR5OIAcsge6SXeudDk1GA5/dNzXtpZgSm
 FUEyU9W8069E8GmrsMdYDBMZMxPMkW2B71bqZlASPFkX9RaYHq2SL/dxaxX5vbYXI4Jk
 TZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344838; x=1797949638;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 b=asc2/zDi3HYM+/ZbELXGACeU/yG8q+Mq92lWb/jJLisetbV9qi03Xoi4YCmQNGR1lU
 6w3cZwfXH5oEitiGBaZM8Fu8ZPh0ayI0iCtvx5y9nFs042K1vlJVMo/WHYE+mjXuqx8G
 9dbmzCwL5MDDv6qwiEBZKby+lYYUPhqruDaalzcDm2pRDA2CjKyGgCs0FV4EnkfM92v8
 89RU35Ki28jDi1kKzK1VbCPBPeVRP9BjlXTfWoIvJHYX2BxkbBSH+AFWErRbEZB73TMI
 oOpRRTubA/ZfY1mzjfCR1FxXGdUZ/I2nzt1fRwapeAjtOrDKnQUr2MkuQyeYeb2GcXoj
 SmCA==
X-Gm-Message-State: AB4q+uEsRYOlzjPjZy8lTarJUN3XXGXEJq5sQuks6/4I8rsg5JiyR1Vs
 pCR9GhG13oItPjH3hAJi/fsbItGnwTp3sVt+4WEb/YltHs/xRP8HhMZ7xdARdDvx1xGe8GZSJ5H
 63KSpzDr8o6HYWUGWOshOdYaOA4X4M/U=
X-Gm-Gg: AZFdTZeUdJQ66LW6aIA9osmQ5A4xdfFXQIQuYR4grIP3oW43ao51Z3vbYo5GYLFFEFS
 rimgJgrrKETmz62M1vcwv/yttB2v/DcpHXpOEDlXpFB3+EDyLmVbueczM+NDsomQPHaLpTspvqL
 CMdSTD42pGM75O1uSU8Vu5tv3H3Q5U3eeOKxIUTdGmgDsDBS+DIineXQdCnD5o5vX12AF9nvIzO
 L69ycxSky5+vyN55fnvhvCVMiH5s5EPhf80Q4sLdDRXOdzAOHTmtSawpIktv3AueFlXK37REqtM
 PWT584a3TRRrLBC3gu+vM685IH7UJ1V8oTM9cUDOgGdzZRf026Z+aZDzj6p5loOqrzWABOoxEfJ
 pUtWbYlmEC1+ko6dh/XvEuOsLbDj+fwf7M+4LMbRDNEq75EM5jl6oz1o+k6GKeYGXPNq+1z0SnO
 uTV+H/SrI9KnzCow==
X-Received: by 2002:a05:7300:7241:b0:387:217d:98d with SMTP id
 5a478bee46e88-38a40b5e706mr2809523eec.32.1797344837510; Tue, 15 Dec 2026
 06:27:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
 <20261215141734.52419-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 18:27:05 +0400
X-Gm-Features: Aa3M54qSRiYv1FxrRZ6XeZBf4TIru8xayAm1LpyBTyF6AnLtJ2P9PR6vuo4vObM
Message-ID: <CAJ+F1CKKdboDRDP+bc6SB_Thg4L70YdRmx1ameRR-qPhfu9m2g@mail.gmail.com>
Subject: Re: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an
 error
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 6:23=E2=80=AFPM Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Preparing for having qemu_chr_fe_write return 0 on EAGAIN.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  chardev/char-hub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/chardev/char-hub.c b/chardev/char-hub.c
> index 05cf722b5b..6c4e620bd9 100644
> --- a/chardev/char-hub.c
> +++ b/chardev/char-hub.c
> @@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *b=
uf, int len)
>              continue;
>          }
>          r =3D qemu_chr_fe_write(&d->backends[i].fe, buf, len);
> -        if (r < 0) {
> -            if (errno =3D=3D EAGAIN) {
> +        if (r <=3D 0) {
> +            if (len !=3D 0) {
>                  /* Set index and expect to be called soon on watch wake =
up */
>                  d->be_eagain_ind =3D i;
>              }
> --
> 2.54.0 (Apple Git-157)
>
>

