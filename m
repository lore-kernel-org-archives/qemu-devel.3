Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7455606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oa8Gw4a2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcOg-0006rG-DO; Tue, 01 Dec 2026 23:56:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYcOd-0006qa-G0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:56:47 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYcOb-0005fX-Iy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:56:47 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3ae85add512so108157291fa.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 20:56:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796187403; cv=none;
 d=google.com; s=arc-20260327;
 b=UVe1XeODIsWwjsyV0PhJEtZEWDN3qVVD4wNR7LhXNeCUlktP9wo82UUqNDdkKDpo+0
 CgNRrO9wKVQqIrrDSvMQn7lz6BfO6UOvinPwwxSziNMOGwo2m4cqwjFhgHSTY15nRanT
 vhN4y50Iv5xiNWSS17FWlyr/BIxt7FkPlUyPISgTSu0bN8IB8DrZtixNMsCuhlALfFYy
 wb65mpZV7n6Kvs0Pf3TphI1AqbW31KktyU4pN4r8dBXckNZKCA7g4Wyecp9Gbcj4VX4z
 VkyexbdqFi51ko+Z50CInnigA8Rr7DRndTz1rLorZyhgBpsEJkBT5/sxgECZFAPy9Gk8
 /d2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=35F46F948d48w8BdyW4XTOd6S6xKXrRVW5HxZbjinFE=;
 fh=L1zyfCxquXsQhAjk1U0CZznXpwg393slmKq4cLl4B8Y=;
 b=X2alGYGF0+R18PZI66EjVSEQPWjtgtwbCxMQAFcAiCy0qjl6XQF7DvZX9DoPGBwYEV
 YiO5fQ1Sm1bODikOGedJzpo9iujgv4VrrB9IjJY+3xy/HX7XNdRpCxNzf0R6UdgQ4d1U
 9J2urT7PD7bzlzqjwHcyLdsCpn9fXhMW0yUecUDYwp+Sdb1/4aWkv0ZcEF7kBe5z3lFe
 SvVe+DqQGlSCr2SD6ptv4SMJdY3SmzRyp8GqC+UKtrfMty1cHuO0EwEXEvUQx56+g80Q
 nb7QVLGaZXlqQq1+WamuTEcqr8a6glKzDcN36dqeogpaZSUng64jNs1ygjJ1ECkzZtrG
 bycw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796187403; x=1796792203; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=35F46F948d48w8BdyW4XTOd6S6xKXrRVW5HxZbjinFE=;
 b=Oa8Gw4a204NzjW+miRXCUKZvBaKvTTaSryiGtbW91tXr9N951g6CGpT0qV9pOTyfKI
 rR33lEwV9hwjNodye3dGh8PGFKCOmZ5qQwt8P/vybhEED0CcYqa1qyv5aFy9yq//JUrs
 7qrtn9eM0ZndND2nIQRs8w8HN1v0FnzTJItiIVELy67s2nZ67uJb3gMSRFLS2glxrNV9
 CvsuGO2az0uSA771/vPGAunLoo+fjm1Dv/w6D3h1tomvrhEHeu6UsFpmhaZy4/Ozf+9h
 4PLBZZ+xCDSXevOu5fDkw3WjPeLHkEF1BUJ68zA0a2jCjMGAj30xg1GtF3/I+8F0T+JX
 dbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796187403; x=1796792203;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=35F46F948d48w8BdyW4XTOd6S6xKXrRVW5HxZbjinFE=;
 b=265RlNstEsDkntxKVdZ2oDYAkMOLmqICVmEwvspFZuoMc5r8yQE5cgG47JButyEuJA
 vWDPES6ILtS+cAyR3wTZHRm0tUjY4TczVx+K43BA0VOJ+X8NT1wRrjebnj88za1weMGM
 aEJIwZcZJE4s4EGyIN5I7IVKYyXkPJfhMnpi3n74YZb5FB8Rw8ks76Nm1la88NmzZtVr
 6rYIiPGP72JFBv6tKuhxm71EvU4C/WiPwcjZFD/2pJ6h/b7kthNzSWBQsQ8FKlbyVE99
 4l4W+hH1/MrTMbeInqt2UVlWqdIfWA1DXYEFsN8RPqPelicAj4Ma/13LOLbjUOe4WirR
 OvfA==
X-Gm-Message-State: APuU4Z9ZaZHH84Cs/TArm+lN1iCn9TNqVbNo5e+FuaxHQ+CC3MBsse/W
 307HRYbhy/BzsD1XQ9ceInUx27QqC74/Nu86NMQJh5KMVb3DwNQsVeNN4prAfY5i8+ek8eu+bYt
 HqntPWId3yRr9VmAiQlG4cRWe7hI/MJE=
X-Gm-Gg: AZFdTZfmY51i2mrrr+tm5o7I7n1hBE1NeAIfLM8wo4TB3NydciAwK/Izuyys/hnxBHL
 jZQXhvYpZ+f/du4sKflx1Jr6VlyRJxHwoETcM03hlLCLnh9tCw84ZUdpX9C2/vilpFXsYMZjTLv
 kx6257BJhpGdI00IP8PhYHIZ5kifKTgQkg6LxeWFJHu/RSypqjl3fHpBeAOxZ1x70lAjt/QftBh
 Kn6DTm1AtzYRnQNTb6nDMjEpV2yquyYaQs4Mdm3XsF3KgcPdhpp11dJutyOkqRp0yjR2I2/P0gt
 ENpvL0yBzRwkbH/WYcUR4+xXcIrvsCBhlDO5D8VKOiAbuPC5IwRIoVqeHhbu81gwh30ow7rwe7Y
 Ls+hkHRKrDK750KpwcJmrJsrqBaCjuvMDqFI=
X-Received: by 2002:a05:6512:2583:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c335fb5c97mr3818713e87.37.1796187402754; Tue, 01 Dec 2026
 20:56:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
 <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
In-Reply-To: <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
From: xmphyr <xmphyr@gmail.com>
Date: Tue, 1 Dec 2026 22:56:30 -0600
X-Gm-Features: Aa3M54qY1sA4mP9AkK9ui7Rc1us19K_7D83mB_EWT3pN6rH0tE-Kz_cG8zNlN-E
Message-ID: <CA+hLWEFvL0hyiZpNgASqsaSUegS5P4LM+arTR5mYUO4RCGyLKg@mail.gmail.com>
Subject: Re: [PATCH v5] hw/net: at least one TX queue and RX queue
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=xmphyr@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:21=E2=80=AFAM Peter Maydell <peter.maydell@linaro.=
org> wrote:
>
> This isn't what we want, because vmxnet3_validate_queues() is
> called from vmxnet3_activate_device(), and there device_active
> is false (we haven't activated it yet) but we do want to fail
> if the number of queues is 0, because that's the "guest
> programmed a silly thing, reject it" case.
>
> Maybe what post_load should do is:
>
>    if (s->device_active) {
>        if (!vmxnet3_validate_queues(s)) {
>            return -1;
>        }
>        if (!vmxnet3_validate_interrupts(s)) {
>            return -1;
>        }
>    } else {
>        /*
>         * Device inactive: ignore incoming state that we won't use
>         * and will overwrite if the guest makes the device active
>         */
>        s->txq_num =3D 0;
>        s->rxq_num =3D 0;
>        s->event_int_idx =3D 0;
>     }
>

That makes sense. I'll go do that.

I guess one question I'm just now having is that if the device is
inactive, why is vmxnet3_post_load() being called in the first place?
I'm not sure how to navigate the larger codebase when these functions
are used as function pointers that are members of classes.

---
Thanks,
Andrew Nguyen

