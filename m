Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B58B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RnWOlwft
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGYC-0003UX-FY; Wed, 09 Dec 2026 07:13:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGYA-0003U1-HW
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:13:34 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGY8-0002op-OF
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:13:34 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b5f67966adso8360687b3.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 04:13:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818411; cv=none;
 d=google.com; s=arc-20260327;
 b=lXz01WTVBJBvGmBfNt3aFpuWaTGOhOWdlcOgNUVcwNV7Pu+Y29FaTgxuaV/FWLZlF9
 wQHzCJwcRpuhBIIhfdABbxg+OTTuG50CRvsyuxbJEdNWXzHkiwaEoNx2hVlOKB6OXV37
 SSl1Fyv+STqihif6NuUVvsPirX1KG47ffsvlNplo3ETw/2tQMqGjlNJHFPJ2/9k1oDhr
 LnI7ZLaNYgsQtZg2tUyeb/O5tP9SLerDXexXjwuAQ+xKvmRb2zrXKAdMep13owo28CEZ
 DXFXzPCQbxBoAvpN18HU8xSrRaQz4gQN4d7v0rYD60WE+mFJEL4MWR3ULl2wK6P+qGte
 01Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 fh=b6Q5cbKUwBY6UZQ91mXWm3MPH+af63TYF+79Ca28x/w=;
 b=D3THEj1D1QAFnj5Cz4vgToy0FjxZ+XZqXPdFHRBx22tFMfnMeavr8+8QIBY+UJCjtY
 DeZbK/w6YKo9gsA42nPeGF9kRfttHumdKBiPra5jUWEnnYFNdjVnPGnjZXP6CiAM06KO
 oTwkAbyRlxmc2El1LtpYfwVCOvsnK+soJA9S1U4V1w7PmbHxdErDktvrLyM+uvexbpAW
 ul1Jf7Bl6QMwrRZPmGCAFRBifo0uIK1cp+EAUFRcsqsedMI+cixc0iwNihXTJmYllh5U
 a1uALd7iVUu/ZRkqePOLhk/Mv/H23JRAh1wGbrJ7RH92Vtk1MrZqNcRiuLVm8CvWqWH8
 yd4w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796818411; x=1797423211; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 b=RnWOlwftVk5zjXeb39s1I4qfKDSV3phMS+RE2wxI4KqWZXxKNtGBgWiz0YfLteYyq+
 EdCClkF32cvSruIcaAeSJ6nq00VuoY7rYaHAdXHjSIP6OWD/h0V9KfFYZ6QlAypEl+tG
 5W87CJtkl5dMTK4wvdFkoRiSIpBrbjY3Xfi7+n2puweVbRg2M2c2UaQYfuSRu7DGqyw2
 3pUmnsZUNi+DaMd3vNeFm4B8HTvE3gSHFv+9p05um+lfI5QrMYuWzb0ySni6snSy0JL0
 YfnSAkwcZkpp54qXPXYQ/zyD0S1ub4XHr40GMFlvRD9Fnn+78/6A6+WaiE+hH6AtUCI5
 sMNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818411; x=1797423211;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 b=vBmJKEVpBAb2UXtIJ+nfS/g6w7gi6GwzyItg9QHVHtHqUAgG9UERQFYbg8EN+gvnkU
 TvujhsFAJSdHMG8frfjnN//kNEwjTmRyRSwleL1F6DxccYq/hMfDnZeyhhYV1jxRuS57
 PDRjRtz1vLFgGgfjoBTd0qwGGbnyFrHqmFnwu96xQMAvBlEtTdti+VDF2uEf9Jweg2Sr
 H0WL6F23tPez6qZ1zyiRI3kC2B7WXL7Gr4nuNl+UDuZzZvj2ipHQ1E72tKyUK9oR0MEz
 oWgL7i3S8gVbzZsQcTsU9x4KHDIyfBXfFK5HxA4m1zn0Z2bJYUVA874qhmw+UHC2FWFx
 AG6g==
X-Gm-Message-State: APuU4Z8JxTVctGojhKOP9anqfQWhuLjk0wqq+nkJePw3NUSStUpKejvK
 XqIU1N+1aO0tsq1ePG/Yl4MeaxT6QEK42KzwP2PZrtv24z79LsUx7Fcw8abxJTkDtY3YrG9xITd
 6jS0Nvg/clKjO9ikGf4MpaakUsp3kfervnq5S7qbFDQ==
X-Gm-Gg: AZFdTZcCnIBnldvyUj94T+OMVemcqqRCVEbKtgaizM+Uv33JJIE/IZc9yiyyGinStSb
 WdQMLafOWoR4WmLabaUw8Ko22ETf+fnxWQdQHN979mRIMFMKNYM7E31tCp0wvfUg5lH1IZFVP+J
 9sBDYE8vZv9WXWyOnWmd98tWaVbwVaHmaI250d04l6xXFvOTn4Aq2uHcmN/IyF9Zp6r3w4LQX2N
 DvQG5ERn8nta9A+tE1HTl1wG+cQbzcq0cIDXhRQ7i8bzflaICJxMvUAYJRX5f6mF9a+mGaZe3uA
 2dVTJLhbk/C/g28fVZq0sG/iD+2HJ0Nb8SSZgXiFjAO81VB8DODwgMk6dBIvaZJ7PHW0SRx5EvW
 ARYC6FoCgBevu+oYKoie7zwOo7iSf1ZuzndW0hjZm+NXPzrT2GzFx9LIWgnzFoVtyvM71h62kPJ
 M5sEQNZk6YwRtmczsB1m7v
X-Received: by 2002:a05:690c:30c:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b7358e6fefmr13871137b3.2.1796818411253; Wed, 09 Dec 2026
 04:13:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1465915112-29272-1-git-send-email-peter.maydell@linaro.org>
 <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
 <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
In-Reply-To: <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 9 Dec 2026 12:13:18 +0000
X-Gm-Features: Aa3M54qoNXsqxqUiKGx9_RMAhDKfSaCmq9e0oxdK4i_hP7JwJL208_cgj0loMtU
Message-ID: <CAFEAcA9LjjRpDCj7o-px1X3rw0DwB_tcZMn6ShH1dUvfk4hHWg@mail.gmail.com>
Subject: Re: [Qemu-devel] [PATCH v3 06/20] hw/intc/arm_gicv3: Add state
 information
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm <qemu-arm@nongnu.org>, 
 Markus Armbruster <armbru@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 07:35, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> (commit 07e2034d0817b8006ae4eff07d9d67169d52855a, old)
>
> On 14/6/16 16:38, Peter Maydell wrote:
> > From: Pavel Fedin <p.fedin@samsung.com>
> >
> > Add state information to GICv3 object structure and implement
> > arm_gicv3_common_reset().

> > +    s->cpu =3D g_new0(GICv3CPUState, s->num_cpu);
> > +
> > +    for (i =3D 0; i < s->num_cpu; i++) {
> > +        CPUState *cpu =3D qemu_get_cpu(i);
> > +        uint64_t cpu_affid;
> > +        int last;
> > +
> > +        s->cpu[i].cpu =3D cpu;
> > +        s->cpu[i].gic =3D s;
> > +
> > +        /* Pre-construct the GICR_TYPER:
> > +         * For our implementation:
> > +         *  Top 32 bits are the affinity value of the associated CPU
> > +         *  CommonLPIAff =3D=3D 01 (redistributors with same Aff3 shar=
e LPI table)
> > +         *  Processor_Number =3D=3D CPU index starting from 0
> > +         *  DPGS =3D=3D 0 (GICR_CTLR.DPG* not supported)
> > +         *  Last =3D=3D 1 if this is the last redistributor in a serie=
s of
> > +         *            contiguous redistributor pages
> > +         *  DirectLPI =3D=3D 0 (direct injection of LPIs not supported=
)
> > +         *  VLPIS =3D=3D 0 (virtual LPIs not supported)
> > +         *  PLPIS =3D=3D 0 (physical LPIs not supported)
> > +         */
> > +        cpu_affid =3D object_property_get_int(OBJECT(cpu), "mp-affinit=
y", NULL);
>
> Design question, do we really need to access this field with QOM
> getter? It is initialized as ARM64_AFFINITY_MASK =3D 0xFF00FFFFFF or
> set externally. What do we gain in parsing it (besides discarding
> error with errp=3DNULL)?
> Is it not safe to directly access the field instead?:
>
>             cpu_affid =3D ARM_CPU(cs)->mp_affinity;

My general rule of thumb is that one device shouldn't be
peeking into the internal fields of another device if there's
a more public API for getting the information. The GICv3 is
more tightly tied to the CPU than most, so there are definitely
places where they are more closely coupled, though.

I suspect in this particular case I was also trying to avoid
having the GIC source file have to include the arm cpu.h header.

-- PMM

