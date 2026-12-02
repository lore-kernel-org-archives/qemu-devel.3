Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF7C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D4/MKtQX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkEm-0000ep-4p; Wed, 02 Dec 2026 08:19:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYkEb-0000ad-DP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:18:57 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYkEZ-00035N-IQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:18:57 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso14820267d50.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796217531; cv=none;
 d=google.com; s=arc-20260327;
 b=MASNCQohXg6Hu+hZpNV+MnYLY0BE+exE3autLktXtInt0BAhKT/R3uv/GEHOWyqql/
 Yny1b/Oi4RKOZg90o+Jn8aIPYOutC+Aa4Evu+HWFKvoUvwtTpZVSmSCrvV6MsJgPy57e
 aW9mN/GTsqxd27Io3duHeffamZL9Q8X95ikyLGdJTiaiPM8msKDdTBymkr4Z1E9P95kF
 IzfFJELMtXWFJdHYvmuaEPgFTniTQiqsaP4daOtugg+1kH+K6tUiXWt/etsyLho3F3C5
 e3SByNeJ4rwcRx8hw7J/qfMpLgZw/Q2xhfO6nd1AIAA3vW/6B2mlmXF25j7wR7x6kU56
 Tj4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JPqCtP/e7aBnC7kG/six07U4AqW7R2kUoqRWODHmAYc=;
 fh=pM5jhoBw/5XL68gVrlLOQveXtCqy4STHOa+VyN0sPI4=;
 b=KJ1RKBwX1N52zkBUWGaCDTRIsfAKTuOuBPviqogP6k9eJPnwbH7FntvYNrb01cZ6TL
 tpg7lqUhNDTD0SOaJ6uea1agtqXiKelYHOru8alNC7ZOkvd0E45q8K9uDy7NMI21LjFk
 hAaXYuloQr7FmTJwTWObPZq4jqtnMG6lO59KR6YFedXTE38p2ShX6XCeHoOLoVMQR0I4
 3TxFGba1Ui6iTBTHfDQ8zDcx2llut+zBHQ2md+MEo7h9KyVyskcDPgxsJ3ezbLSYwMk/
 JJUKFoFgzEG9wOMJWMKPupqWskrky8af8IvP2vmUa5GXUZv/+Xz8I08ngh3Klu9j1/jL
 MXiw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796217531; x=1796822331; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JPqCtP/e7aBnC7kG/six07U4AqW7R2kUoqRWODHmAYc=;
 b=D4/MKtQXTJ8UcXXug+Tb+BfB0gdwhQaqiB7bKJ0EY/625zwtpVxkE+ymmeF/YZ+vLC
 DVbJbdqFDLwCqliAXqnneK03yl+MNkxiWXaMd0QRaT73L0V1RsU9y7CS1FUerfY04ogV
 s6cfR+n3yG7/YwUNWIkHQL4LqAfhaCgw6062npstc/Pv/zwvQ4A8Iwx6CMApHQO4xiKI
 4ScoINAqfPpzdiiBgzSmagEjDiZ8idiZFCaLCgdkMO55Mz37OX59UrB9zwlK5281aoBS
 O/MuYwcR5+U7detR5BnDygEsUw/KF1B2s8DEy77NkLIXRmcdDnBBeUJnGW4u1Nxszufd
 FzhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796217531; x=1796822331;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JPqCtP/e7aBnC7kG/six07U4AqW7R2kUoqRWODHmAYc=;
 b=0nNLJR4B4iZq4b6SB1M1w7gqMt6cmwmpus8dahedIqvzWS8utAyGjg9p6p7rP0w2Gr
 mm5KhErqLVPn3wCJ77TamfpqXtLfQzDW335osnXrF63K/AUbTRbwTgh5CRj4sV7iTBpL
 TivBzY7vyOvhTE4Ii9qbT1uFbDWmnfmhcxDs9V5Gc36w+gdy0KCtPA+Fy6EHknzKj1Np
 JscS07WPtl5K91sHp2xyBYz4hUt5zp2O5ZBiMd7n41C6C7cexvqPZiFwNiwqMM+ml3lc
 JCAdL/3lEuKQCGS5vrYHBWnoweRyLEooUhGZSoxxgpHC7rtKtd5YmF+knLgn/thonltR
 y+ZQ==
X-Gm-Message-State: APuU4Z+uQsGxWRHf4IPfrV35UoCIvEKyCKJBWVp8qctj719NHLrgotbg
 O1J/ExB5/CL/zkyKD+RDcqcVhT2+cGAqd58je07DgQ09daqXXBX0gNXuaaH8Mdx8IcYihDzVaDo
 ql1QefUkR9gj0FC/S2ziWZn9XqDJHhKUJ9C5o+8dMyQ==
X-Gm-Gg: AZFdTZdL/HF40uHdZHfMmVxOspjA3v8adK25+Fc9syEYrGGMlMnTb2dN1xGunAcifir
 s4q5/E0XcAxN+vauoJat20StJ5Ft3NRw6fRJCLeS79BjoUaMWuePzEbvrRQ0MbNqpuLI+5Q30pq
 4oX9oLWtSczXPexc7JJl5LFqfQLVcGkL2hcv+BgnaSn5Z1By/jynElkUJQXu7aQ7D3LrW2Ku/Ye
 VTmTjr4/gYsNe1vSdN6I+wCavi4XF/BOT9mzY73RDAiFmIREJDKXEIqBFcq4aCDCYmZt46TEY3c
 WpcPk5I8N0pLDtHHZsa6nrDKikxJTWv62lzijMewAUZoxfRzA0Vp9csYUjC9gatC5VJGCQvKudW
 cSdIP6yKLrtshJ5d6F/MMdiSYH/rjaR3UVNEajQfuSsJGmJKCIM/81ET4Szwg8cMTtXsYngWuhw
 0GoLOKJlrWmawYLoiqSjYn
X-Received: by 2002:a05:690e:c8e:b0:66c:e21d:9ab7 with SMTP id
 956f58d0204a3-67dec41ebe8mr17082458d50.12.1796217531290; Wed, 02 Dec 2026
 05:18:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
 <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
 <CA+hLWEFvL0hyiZpNgASqsaSUegS5P4LM+arTR5mYUO4RCGyLKg@mail.gmail.com>
In-Reply-To: <CA+hLWEFvL0hyiZpNgASqsaSUegS5P4LM+arTR5mYUO4RCGyLKg@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 2 Dec 2026 13:18:39 +0000
X-Gm-Features: Aa3M54pBsaTac1CZ8hBVpR1gvWJoUW8YUTrUSL2xXeVxZPdjghI8-WvETA8QcM8
Message-ID: <CAFEAcA_pEwqw1NQOw6Qm_pSMX-h_2KpgzVjLwgTb2-Q=FOGAUg@mail.gmail.com>
Subject: Re: [PATCH v5] hw/net: at least one TX queue and RX queue
To: xmphyr <xmphyr@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 04:56, xmphyr <xmphyr@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:21=E2=80=AFAM Peter Maydell <peter.maydell@linar=
o.org> wrote:
> >
> > This isn't what we want, because vmxnet3_validate_queues() is
> > called from vmxnet3_activate_device(), and there device_active
> > is false (we haven't activated it yet) but we do want to fail
> > if the number of queues is 0, because that's the "guest
> > programmed a silly thing, reject it" case.
> >
> > Maybe what post_load should do is:
> >
> >    if (s->device_active) {
> >        if (!vmxnet3_validate_queues(s)) {
> >            return -1;
> >        }
> >        if (!vmxnet3_validate_interrupts(s)) {
> >            return -1;
> >        }
> >    } else {
> >        /*
> >         * Device inactive: ignore incoming state that we won't use
> >         * and will overwrite if the guest makes the device active
> >         */
> >        s->txq_num =3D 0;
> >        s->rxq_num =3D 0;
> >        s->event_int_idx =3D 0;
> >     }
> >
>
> That makes sense. I'll go do that.
>
> I guess one question I'm just now having is that if the device is
> inactive, why is vmxnet3_post_load() being called in the first place?
> I'm not sure how to navigate the larger codebase when these functions
> are used as function pointers that are members of classes.

The post_load function is registered as part of the VMStateDescription
that says "how is the state of this device saved and loaded when
migrating a VM?". Our developer docs on this are here:
https://www.qemu.org/docs/master/devel/migration/main.html#saving-the-state=
-of-one-device

but essentially the post_load function runs after data has been
loaded on an incoming migration, and is an opportunity for the
device to do any special handling it needs to do.
All the VMSTATE_* fields in the vmstate struct define which fields
in the device struct have their values copied across, and when
post_load runs the struct fields have already been written with
the values from the incoming migration data stream.

The post_load hook is useful for several possible reasons:
 (1) where some parts of the device's state can be calculated
     and don't need to be transferred, the post_load hook can
     do that calculation and set up the fields that weren't
     simply copied across
 (2) if a field is "this is a 32-bit integer" but some values
     aren't actually valid, we can sanitize them here and refuse
     the incoming migration for invalid data
 (3) where we need to care about migration compatibility across
     different QEMU versions, the post_load hook may need to
     handle "the incoming data isn't in the form we want it,
     so clean it up to what this QEMU uses at runtime".

Migration happens for the whole VM regardless of the state of
the device. So in this case if there's a vmxnet3 device plugged
into the VM but the guest hasn't set it up yet when the migration
happens, the incoming data will say "device_active is false".

thanks
-- PMM

