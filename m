Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844F4606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lE/zp0jw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUtv-0003zh-Iq; Fri, 04 Dec 2026 10:08:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUtr-0003zJ-U8
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:08:40 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUtp-0005Hv-4p
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:08:38 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4d543b6b6so6557367b3.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:08:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396915; cv=none;
 d=google.com; s=arc-20260327;
 b=GqdfPpGaGvKPs8H3rq5JcOee5dBxAGVmC3+w+x4Rgn0QwuZFvTDmkmZe+wMlbaFP/I
 MGC4pDdrTntofJZlzZ7jxAxnIXaCcTEaumAcDqs77qdpb8t4UQIpmVeHfNIjIAPfNiaJ
 F/3X4j/mmpz2fIQO32bL3beJmjlkp+kD8ZlFuc+ZUqSrgWgl1JM/ey/6FUvXssOHKbPX
 Foiaj5hJkKu+9dfONlrFP3QIrqEtj7JMxlZNEAjkgpCKgAEl69ioTgoIBpkTUhKvmMp3
 ErnFgrlmcAGNPu6FF38Ww8FiBUTJ1hPc6RHh3IaE+ttU6+eWIRDJM2s1qqDN5POTKyxm
 4cHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gmVAjXvy9MtzhczOIDLzTnm+dDcC7V8mTPshrnQ7E1c=;
 fh=fGoT2vT2Q/N9lgbRTiiYmUqfE7JR+9S+P96iE1SPqnM=;
 b=GRHTHy9P+UUxXnnpPPjhn5KEeyWZUnuj66IY5XVubxQDqsdhSuTgGszZqbD3S8RMI8
 m7g7r0MC40PcjeVeveVpYN9BeXlJiVbcU4sLZa84Ja01iiH0R7tfO6NbHYKlOVlZY/GJ
 pz84RIeDkJFUGOKI2u4sCVIsM1AzJLFLDP65uqsGaiwAGYUtWRla9YfQc2dAFjg74MIn
 VF5viVSm2g2gaB9EUpxYCcDupqoLzJDEiPioLmuKmdxr5i6S1eDAwqFN5FOP0Koh0xP0
 nR8z76RM22M8E3mbo9qBaKIHIg8QFMV/q3+K7+MPKLR47nrLjdCxqKwjZtKyX/vBaY4Y
 vmkQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796396915; x=1797001715; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gmVAjXvy9MtzhczOIDLzTnm+dDcC7V8mTPshrnQ7E1c=;
 b=lE/zp0jw028E73EBoGW5hR5IqXtMBuh4XbwEOEL/WBwEi7GD9zlu/nn4j0Y13gmfv8
 LIHOTlD4rCaYVzcWTqX6OdaKj+CxLxkJwZPMzEnXrStWxuQy09QjaU9qn4vZhD1/AXJ1
 4fkE+neNAf4AWpk5E19iiV23963dTzS8v6Np9XfTqW1+ae7+ABj0GQvbf+kPWhhIJ1Na
 jeJ3/GSdAmD8VvL26WGKoqwy9fWA0vmT8rMIq/+OOekEhaHKWLB4y9hFNy1nPX9ofap3
 vNTZX2xIcl8QSt9Fd9ON5dMzy26PNE5M4vArm/IpqlmTYJOB0cl1MY6CkFtXqhnjN4yR
 0gdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796396915; x=1797001715;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gmVAjXvy9MtzhczOIDLzTnm+dDcC7V8mTPshrnQ7E1c=;
 b=XvWMv2j6cp1nsu//7SMAjRUp5UmyQGqNwf3LApQwxjbpWUUtjo7JXZAY7UbRgLldYN
 LZEGTvZfT85OwAf5ole9roNj9p0fBi86jPsxElUKv/19Mshs9u9/gXNNSeRLFOGbZDMI
 8xWo1lRlLmlL+OgI2TOww/Htniy+Zcpl9TSJN+nvvZYHsWC/k1E1VIfDHQT+WGGaR34v
 p68fAKW+3GXWBwmrHCcr3g7JSRM1tBlSdW9+wgIDWeaWkNuKvYcji+XsYtjO+FBzT7eM
 EXw7aOUxfrC7DqRzvZgrWid/e8g0S0alFI4zYR7SIU0RwO4kE/yIdc2N/dqljWBEa8id
 TBUA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0WKlz8SQm/NHjcdyO1tEMYH++BuXa9M1r4+YskjDehHd9HfxO922Hdh4Tv3Y4UddwsHEOKzs1V5GR@nongnu.org
X-Gm-Message-State: AB4q+uHVK08gR5IzKWN/y/lVwZCq4ho6J9r8faD7cDALoTFuxnMNe/kW
 TkSV4xpKZOgZR/3rUC0ouvcW2yJctLcVEzKutV+p8jvUwIlPbTbZY1C76epPezF8DiDJmCGlNR0
 GDI/f/pVF7Nc0u/RK9a2rwXaxz8pDKzhYnjL1zRTyhQ==
X-Gm-Gg: AZFdTZfJ11xp93A5LNvisLJ4uIPMQSWzx3YFIPvc12dEXMB1arCPflvTztN6nA+vG2e
 IxZHp1SLejzQun97rb3GAYqkhnm/CEoj4FGztm4GwJ1UTcuKG+9qex9vKS/ADNg0qBHzEvodNUq
 uV2emJ+cwZCRJV1+Jq+0id2GA9SyVuseQ0dXvG2JWdXis0UqPAnWvUHa28yKj4pWw7cOHOLYJ7j
 xIqGMs1g2S9+Se9qLLmpnyzJDBoepbIuv/TjisAZYkwcWyU30YnrlwbxRsNM7uHRqKzSnprNfkw
 064aWllG4EYk9EGj/budDIdv7Krqyh1mm2LoUDptL/4hP1k17qYMaFfaSowe04g7W4FNPLL4AKE
 MR640Q9kkY0ITIsa2z7z0/rLOMkkDR7/Sy5EIiVSpkfFS40qjde1248pT1W4meNwsAt+9ENlXQw
 Dce3BivL9OPDMHH2D3q+R8
X-Received: by 2002:a05:690c:9b09:b0:8b5:6a79:627b with SMTP id
 00721157ae682-8b660626d3amr11184027b3.25.1796396915419; Fri, 04 Dec 2026
 07:08:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202215149.44309-1-philmd@oss.qualcomm.com>
 <6d208933-b553-4383-8170-a1adb9f2a628@redhat.com>
In-Reply-To: <6d208933-b553-4383-8170-a1adb9f2a628@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 15:08:23 +0000
X-Gm-Features: Aa3M54pKSvsyIgST2-jVLWew1FkJpHEi6H2c13lb5UP6xwrMVc75hZJBiHxyOSA
Message-ID: <CAFEAcA-GgEiuvT1dimsMi_RAHQM19UOGRGNnMsGEOqFR5NrQKA@mail.gmail.com>
Subject: Re: [PATCH RISU] risugen: Add --seed option
To: Thomas Huth <thuth@redhat.com>
Cc: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1133.google.com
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

On Thu, 3 Dec 2026 at 08:08, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 02.12.26 um 22:51 schrieb Philippe Mathieu-Daud=C3=A9:
> > Every architecture backend hard-codes srand(0), so all
> > generated test binaries for a given pattern set are identical.
> >
> > Add a '--seed N' option (default 0, so the default output
> > is unchanged) and pass it down to the backends through the
> > parameters hash, to get different random sequences from the
> > same patterns.
> >
> > Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>


> > --- a/risugen_arm.pm
> > +++ b/risugen_arm.pm
> > @@ -1104,7 +1104,7 @@ sub write_test_code($$$$$$$$)
> >       $condprob =3D 1 - $condprob;
> >
> >       # TODO better random number generator?
>
> Would it make sense to remove all those TODO comments now?

I think the comments are intended to be about the fact we're using
good old srand() here, rather than that we're not seeding it.

(Though honestly for this application we hardly need "good"
randomness, so there isn't really anything we strongly need
to do here.)

-- PMM

