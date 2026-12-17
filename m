Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33FD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l8biEcD/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBNb-0001N7-Mn; Thu, 17 Dec 2026 08:18:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBMX-0001AC-Sw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:17:46 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBMV-000262-Re
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:17:37 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db0791748so646965d50.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513454; cv=none;
 d=google.com; s=arc-20260327;
 b=go61z33eqj1oCfi21Qg9+bVyXwHQJen2BACNJXT7fg92O3oESfuu1rLtX0NDc9g5nA
 1FIhTx0FXnu8y/ywJxpp2ucEUIvD+65GNEvZB7+q6kCQpncppOPEJuPt4STizwPs8uub
 ptSyWkwRXpO6byM7tqmKAJJZsx1lCIOUjndiwA8G1i6oY0chL4XkHt9VE0zEyEO5Zhud
 rgBymKdbEP6tljhVIlM7pp5exgZFmfdqH0cKL/Xc9VU9mxOIKXEgTtX8D+IANtChoB1k
 +wOIlZRboafHYlzlKDZriWDfO4Gz00eyv5xmWbBQVElIrWbDLIzQ+/BJqIdOxMbXu18U
 xkjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=RvCg0kfmxo+rrurJHIjocYPzTHSTEwPeWhPKV3eanqEYX1TQuzWJx9KcUPUGHJB9J5
 wHt7fgg5JxDAQwsxeYk/eS+cjzLfpbZbW0pWFvtClqtaxuxOus7Y6tcNvOIvew9DmEmw
 I2sOspGa8nufWpMo/zA0NutiCJbsmpF+Dd0tLjUD1nxh62C1/xcmQR8HWn1OX+2MlzaV
 QV/2UR7DZ+trkXMc4arz5Ou5OsHUK+xv7QFW6rRwnMrec2q/iFFg5uEYbIhWj6cvUtxl
 VdI+NrRlt37ri66Z0t81FIzMK9GFERrMrI0PwG4AcbdCljnc0UAvQmPeJpApAHQFq0sf
 v62A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797513454; x=1798118254; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 b=l8biEcD/y6dFhgyTHOxjN8sC6VmqTe1Ztk7Mw51Xwfw8LrwL+JGWlXaXbSkmbAskOK
 sxjInS1WEYiSMcWZ2kEUzhJW0a9+wOtqQyYDqOFtEh0G6c9iWFxChFA0h1fmpUppEa4x
 IgGaG3OkHp90LwkBFEkvi3bdvnjaJ+pz2YXhyYZYfiDLWTtPfNgB4Mr0wvQxWWih9LDK
 qNVicyNdrkRznT8DC/SaI4b5cPrlduYGaiKp99/aa7yQ0B7AYdeug5MnSVEk9MPpShcG
 W40C4p00vEczjgId63IG4x+iFkSdfO9iBe7gMtKm2PfONlYgmt0n1PsqzmPw/s9NvP11
 4sjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513454; x=1798118254;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 b=Lq1gufdrWMkd96U4v5M1vO7DJb6xgVlWlFqgWcI6XanDcKZknM8H6mw+rZtCi7/rBV
 p+g8ERZgLWYKPnE3EzF/RvRVci0RAfDV70TmagAvP8NEdf3zo4w1wpFFysGNAa80g8Ab
 /XPEZc/m8t0PVGHjYyM/FDRu24rqGzpm1wcOd+uuK/BijvvoX9ipBEgIbh7gE5Hc+UTU
 CCtPWYqAEO4KzP0BkLZElCf40phG0P7itgZ/7KATVxBdl9W24JCYcRHkGXQgm2V5iG8R
 Jx/v2Ze9OuchCaTylgv4/65xemdSU9WUnyIsATOh3dVN46rEHrscleT6xc1xLg0DwxVS
 pbuA==
X-Gm-Message-State: AB4q+uHMtjN887W3ndjLsOBDQ/7gM6SYfR9vmlU15LFCSZ/V7Fm6SPeL
 I/PY81v/Y9lAupN3n6io8RDfKmMEnTgVZR//dZW2QBTHH/sN69XXDSVDkQp5HADzcdiFDOVLltt
 igrBoLJLDL+ftlyM2lnOKlKjtMHQ7oPOJ5Sd4Fq7rLQ==
X-Gm-Gg: AZFdTZeiDTPB3IBSA1n8AOkrFsUxaCcvK6pjP1S1mWsd/w3kVzYKReuhR1dlTt+woMM
 n9DjesD43+9GOfTKdt2+Xpp8QS9HDukDHOxcxEyUzNvOd5U17Z+5Hb6MjHrFRv+Mru0Hf3/MuTy
 1jyloNqqYRahFacfVtk8xxvec2DLEVDcSLSIr3tsf0i48pDHYF72kMMuO+flahJHgW9NwUz5sfv
 fP24ew8EGro75vp0VHL/wE1zxrW9cii07cryR2kiWTgNZvnUUu9ilfXLBaiu1nRovzlu2x27ytK
 XI8p1qw3n9CtLViFupa7K+p3nYAW3fdaBd+piDSrCBjUBEoxzmAOsYp1q1VDRAAgn0RwXMy8PJD
 oSKOYnX9UeawAR1oBcnX/hnbokRkIFEc0CdcGdot6y5OxYSoyAdO+fhm4OMkzjyWyw1vYV3cPi+
 qR18ifC7ba08Vv93V2cmqffGiw+LkzimmTf7LXmlRXrg==
X-Received: by 2002:a05:690e:4395:b0:67d:afb8:3924 with SMTP id
 956f58d0204a3-680bd5d8855mr450924d50.72.1797513454476; Thu, 17 Dec 2026
 05:17:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111020.3402018-1-boxzxd@gmail.com>
In-Reply-To: <20261203111020.3402018-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:17:23 +0000
X-Gm-Features: Aa3M54qoS0pY8OEFtiV1q0_4AxUVr-Ktes2Nb1MiKcQwwagiqZjd5h9YG_gXkI0
Message-ID: <CAFEAcA_hcVhQt27EgyuC34234f+pWuGeBMipa3L-snROU_xzwg@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> gic_dist_writeb() cleared pending masks across all CPUs instead of only t=
he
> accessing CPU when servicing GICD_ICPENDR0 writes for banked PPIs (INTIDs
> 16..31). Restrict PPI clearing to GIC_DIST_TARGET(cpu) per Arm IHI 0048B.=
b
> =C2=A74.3.8.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  hw/intc/arm_gic.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
> index 0236f45..7a651ba 100644
> --- a/hw/intc/arm_gic.c
> +++ b/hw/intc/arm_gic.c
> @@ -1333,17 +1333,17 @@ static void gic_dist_writeb(void *opaque, hwaddr =
offset,
>              value =3D 0;
>          }
>
> +        /* This register is banked per-cpu for PPIs */
> +        int mask =3D irq < GIC_INTERNAL ? (1 << cpu) : ALL_CPU_MASK;

QEMU coding style doesn't allow declaration of variables
in the middle of a block.

> +
>          for (i =3D 0; i < 8; i++) {
>              if (s->security_extn && !attrs.secure &&
>                  !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
>                  continue; /* Ignore Non-secure access of Group0 IRQ */
>              }
>
> -            /* ??? This currently clears the pending bit for all CPUs, e=
ven
> -               for per-CPU interrupts.  It's unclear whether this is the
> -               correct behavior.  */
>              if (value & (1 << i)) {
> -                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
> +                GIC_DIST_CLEAR_PENDING(irq + i, mask);
>              }
>          }

This ends up with behaviour matching the set-pending register
handling (which makes sense). Please write this so that it matches
the structure of the set-pending register code, so the
parallelism is more obvious.

thanks
-- PMM

