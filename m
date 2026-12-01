Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D3E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYMItUI8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNgn-00054Q-Kg; Tue, 01 Dec 2026 08:14:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfz-0003FW-2Z
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:13:45 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfv-0000LY-KR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:13:42 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso12024809d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:13:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130818; cv=none;
 d=google.com; s=arc-20260327;
 b=dLgZK2d26df1LIYLpwvUmEYfJ0Fl0wpgzsWOIZ9jjwe3vfLqU85ubYwIRfHKVy3b/z
 GF7ywyRbp4f/PoR74sNLKOj40x5sN130lR06NoWvzzN4KJiWn0dqJXsmfZ3Iz6XnBVO8
 HqKeortuUokAUVgN4ECxR5+ei4X9PeP+mEhLy1gTdM8sZa7FV+y+3qXW3jcRqqOPThwF
 UmqhPt/YpJKVVSXcorLmrPDErQJNrMLFvB9Z0m02Dn3vs3gyRdOTWfl3+mjxg4G+qVCr
 tNutNGAO6xG2qQxMD5SH14UDCx6bcLXmueEdPWLMrevEtO19g1+rpudIwhk9vUxJ4rB1
 YtoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=MxjePcBOGUO7MYwUqDxgQj6hEjJTWGCKr5RqUhROdODfdVGruW9tCOWb2qIaPA7FlQ
 TRQ6yj1GEAfKFJeEygAGLarHYUPZaQKnIJpsGbGWwwUwYlJZh6jajsDFCwAua3yHCObD
 YmCnSB0S3s0prKJVU841okcAonZgSLgGvwYo7L6wbyU2nMCS30uxVYu4rSGBqXZTUexQ
 LBgpz8mUwommIOzyez4IDb/lcJNqS/0wrsNhHsfupYDWvGYJ2AbhHpNFdIYSagGKUFHU
 Nb8cNQzYkIXcjGtr17luNd6C/rqnOwkV55ecitzPBBfFh0ISM5AcuuiveuHbr2O/5PJr
 X3bQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130818; x=1796735618; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 b=aYMItUI8dodd9k9ZZyA+fxBra7AK2siYcld+Nt8AMsaI/7BldhurLqtnoEijPk7kr/
 hsIck/zYRxeT4JnLFjdzD2PZD0ZxqDsQdMYhi+atMeCVgv6hefiSdQsKVuIwBNT+9Fdi
 NSIIqTX0k8pOPfF+4od97uFtsnyHJ6DVsqEwt5n8Pyu7T3HzrYgE8AE95riduIa85ngI
 NQ0kXZfUMPzLoIrso4JC368pWcRB9Hsm5FwpB66Im/9t7YiiBSBv/Bd0w+JmYQdhrGTH
 0QOWe5mFjHXoXEMXf/b6F4aEsAM7+yzaM615XiqjanckwJaN9QbeLK68ZD84HCSJewyd
 QyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130818; x=1796735618;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 b=oZo7txHJ7p0dQYWKLT7ctUWlZdTFydDbqdDNQ0OFurTmzpliP9Xe4sNHv4jlEaquhn
 ptZKPUcGpgbQbBDuU5RAAM4z7qOiKS09rwJYh5T+d/vLZHlUDJEuZyyBhK7UvtLU23RO
 h7VRyydlIO9CzJ+8F5rNsOuUr8g7viDSBGBVXsLO8dRLJGQsk8X68wqgSG9dV4r1mveU
 k3YLuIqbG/ytsklfrEoiEpAeYVnGtER+zWuKwtsfECcIWYn8vTTbO2cXPlYek1hGjjOX
 PuBYH5oAcEjjlWf7sTpv/hcyvuH5Y2NpW8hj6LrWRTsGxRtd5djSdrIsswxE3zNFJOEh
 099A==
X-Gm-Message-State: APuU4Z+O9wvsux1UJHLEfOL693fWSsoh3cTPtDBP9szf0hG7Ee2GVC1R
 JGqnsmZwA5HWCOfZ8TWv5fGDIdgF+zmmwmBztiu2qYce+gXYYxpEYCZLMHGnbnpmNDffHN+2EG0
 Vnx/U6iJrJ7JZ2EgJ0Rc+WgJfoPO80/c=
X-Gm-Gg: AZFdTZc09BuD1hVPtbnPXjIkrDeb8mmnafX6KXp3mes+IQgclYB/M3bH59AQAfaXQbV
 RtrkaoNZLzYavZT5ORJrd+tV2iAdv6XSO9tOmdM0E/uEvWfFoSt7hGOZWQApmJesx5qiu0FOvgp
 cxFAsQIBfrFGPBbltEU/XIPcwzmIW18MFN8Ou7CUcsW/2ZYvUGHdmJE3TbG7E1zbLCUWZyuACoU
 Fb209qG4tJGqL26tF4LpOvxUWxiMGliX79hEvhD9gSIZ9nVlTvL785ryR3GofYh15IXxcLHWUTo
 ltRzjqYmyU8wpaFcSoO6OWFSoBpK2i3TNf5tD5yT66pWdgwshPG7Sdfyf1bYq450pU50QaCnSPL
 W6EoopAj4ScDapLY8j06bmfw2lWyGhWBkDwa2vRyQugxw7XHVnEFUHHT2/FWfNtmdSVM=
X-Received: by 2002:a05:690e:4006:b0:67d:b262:92f8 with SMTP id
 956f58d0204a3-67df43fb39dmr17428816d50.46.1796130817816; Tue, 01 Dec 2026
 05:13:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:13:27 +0800
X-Gm-Features: Aa3M54oBYRTAOS7plnHEBahWUSbXPGv-gdmEs-J4kxnJexkBQkK7HtYw-uQutdI
Message-ID: <CAEUhbmW0KyjZX_+0YY1wEqJP4NQR8qPohSfAMNGrBcovgntXFA@mail.gmail.com>
Subject: Re: [PATCH 7/7] hw/i2c/ppc4xx_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ppc4xx_i2c_reset_hold().
>
> Move the reset logic into ppc4xx_i2c_do_reset() so the soft-reset bit
> handler does not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/ppc4xx_i2c.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

