Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E32606A331
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DgMK5YyL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9EI-0000Oa-C1; Mon, 14 Dec 2026 11:48:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd9EG-0000O0-E2
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:48:48 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd9EE-0004bL-HX
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:48:48 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b30cbfa628so18296167b3.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:48:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266925; cv=none;
 d=google.com; s=arc-20260327;
 b=TJaXPKlC3I5LPi8/X8qgzv/cqqimwBfFop1tX5+SzOt5LaNv3ZW9oCuGYmCvvziLfw
 OAv0kQLiAhyFCoPVGO5gi014ZC02z0BVp+jFWpJ/MghSM+QAA1PtD1JmUnZ6oeiSruPY
 tDzKImHb4IFvYe8yxpvwYKlIvaxonpx+kcP/4A+aZZPSul+8OKM3V4hD4VHE2wU5Yh9p
 kbXCFG7LQmYHHrQRhV8NXdVzNjWRKnN1NrH42e4mVJ8wCzBKoBsM05faruHfrgunUjR0
 8OM042X0WSKcGwCk2pxLo/mpFTl2odUvapyvVV5ZhTLqxuHNHsRFftQXAWbqmJDkGoHx
 tl7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=42oRqZIxF7b0GAR9LmL4qjO8ON/M5j7Z/ia/kbzB798=;
 fh=yPODv97L2JqZovSLtmr7gLtqyNIjmNn8scj+HhylrfQ=;
 b=M1ohopWoXLfPzd917jbZtVI+gnK5EdimYtGcyCNwWIVcIstslJFpvZeol3cNPZ4yuc
 LNKQgye/WEziGVfQh1P9LzVyFbTEp1doRXM0lRWIjOl2D6LjWwElfe2Lbk6n8KzrVs6v
 GDsUCfSsEzBTsvOKP035fPKq5iwUFqy517JrCEs5z6aVWx0chQB8oaAP2QD+KjNNJ1Zv
 69093vjRS382iU/D5qAy+Ntlz8P5pibdmi5YUtMV5Xff2U4jP8T53upyQbsLvTSxnuuL
 rBAj/ItkabNoNkPa1q/wVuKAIdPHsug8Pel5oECdpCRl1nvQcauIRwmwsa07+tThLh+k
 nn7A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797266925; x=1797871725; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=42oRqZIxF7b0GAR9LmL4qjO8ON/M5j7Z/ia/kbzB798=;
 b=DgMK5YyLPmc9ItaaXjNTuhBga6jeAvY0CK2HfEnmcY8gMZ/HJJSdsKhfSFG0GyFuMO
 L7a22vBw2yAmt07+qxmy7NR6vVilmH9BKrNfCcI7q97E6UYvlXBpexZzlB5RGbZXZFJP
 A/b8tqXb9pAOpDgV7ZRKcT2MASpKGZ6bnaW4aB1xLqitjLLniK6jIdANbLp9tITFoQKa
 vGs+uYg1n9wPtQODLF/m48kDzqgRpjHJWGXwYUeHdHtnUOIikO9huEgmCkF/MqR/qoCa
 +KkfybGshb/ZRQRQIaTQ2ZZjz6UYkCtu3tB2H6e1J7eqKElUm3gROgawfGXOLUusvred
 7s9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266925; x=1797871725;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=42oRqZIxF7b0GAR9LmL4qjO8ON/M5j7Z/ia/kbzB798=;
 b=y5cPolVsIoBsvEN2UtQqlmk+nQF5bKzXuDbToHdwdC0G8fi4oXyY6+q4KUA4QoCUAH
 lpOZh0mfTbDHfX//DXYtc7jY2l3oEt45Y8ERrilAjvN32EteEEDGu4aGMIM3t4x3/Ogg
 ws25KGKMb2Bf65Ey1X0c3SmS/oKSdjcJs7+SBsYG+r8sKBLJ9sJetMoGfZ/yYkKHxdpb
 T6m7bbhMS3o6irprnT083KXO8+jZXH3n4cFNYQx+Xc1yBKnV/TiKwbw8fWCURcb9cFZA
 T6DH6o33PEsy+TeCbT5rAG5nBAvH2DioJF0WYyUovGqC65uMMW0KbnoRqdaOsf1IVTP1
 moqw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGkh3XRx5MZcotmBp5BSVOVyX3EofgOub46aLOFb9zeRSnclFmrBaiJy7LrTit3hLxXSH4jUFG6+oz@nongnu.org
X-Gm-Message-State: AB4q+uEXp4XzGXp2uif9ry4uA/Er+EVP5zNDAJwgKKAb2+Y6KMFescDQ
 m4Ev5oLS9y7iefzYaPrKu3V1kIdb8GvlhbIG4gImdhlAxSxX81fLgHgiBO15Lm+InSlh+bL0dqV
 FWQCqPcEmjqXAHNivXRotNbs58wAKXglYggAdjynDBg==
X-Gm-Gg: AZFdTZeHaCPhiyeIRIVtLKtxf/vf84KfqjnZOyu0uWpvxw7iVfXVTnriIn1HXP2zjE2
 1LeNJyaSxL0eVA5IQXOyz9y34ExaGEfoxFAVXK+FXSZceWdVrgBC9o5KZwJEis+q1EJ4N4KM5EP
 WpMu5gDfL0qr6iKMWKzxfdpku6CHpovZbQCR4/uNAXkjES+P9eYlKzvA2lENxcuZAFCkhC6qWmd
 TVxwiUNzyEOYilNYVwh/ESLSR2+9E2YlzevJC1phlZtd0X109sHb3d5CpJjVXXc+O0AZZ7u2oqW
 Rb+QM3uzEP5e5yT+OQ+AGNQJF75/sM1mU3xGkB1vI1AwQLZK3lTY7RkBkTL4l9ebRVWfl5vHbty
 9kdF7j5zf5G5d2cwE6FioBGo7hy+je9xOe3MThUj5f9Hi65XqcSTgd6+9XQxOZdAr8FUHVH54eh
 2TTgfP3yYoYbFyg+my+nwG
X-Received: by 2002:a05:690c:6:b0:8b7:6ac9:a32 with SMTP id
 00721157ae682-8b772719023mr35964207b3.40.1797266925216; Mon, 14 Dec 2026
 08:48:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1474742262.git.alistair@alistair23.me>
 <52e5d361e3b5a0ea8554aca73ee65ae2b586112e.1474742262.git.alistair@alistair23.me>
 <de16c399-54d9-42bc-aafe-7dd34207b7cd@oss.qualcomm.com>
In-Reply-To: <de16c399-54d9-42bc-aafe-7dd34207b7cd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 14 Dec 2026 16:48:33 +0000
X-Gm-Features: Aa3M54pel_2FYXXQ_-IBPyGOWtMEAdcKH6Jq5Jhw37WsiYdOiP8RjR7pXRv-No4
Message-ID: <CAFEAcA_VbeMD79h5bmTTy3Up-D08TyS8UteEFuULPirUPVeiWw@mail.gmail.com>
Subject: Re: [Qemu-devel] [PATCH v8 5/8] irq: Add a new irq device that allows
 the ORing of lines
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Alistair Francis <alistair23@gmail.com>, qemu-devel@nongnu.org,
 konstanty@ieee.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112d.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 16:26, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Hi Peter, Alistair,
>
> (committed as 1b2556776531ba3f492f5ce9f6ae769f3b4e7a82)
>
> On 24/9/16 21:20, Alistair Francis wrote:
> > Signed-off-by: Alistair Francis <alistair@alistair23.me>
> > ---
>
>
> > +static void or_irq_reset(DeviceState *dev)
> > +{
> > +    qemu_or_irq *s =3D OR_IRQ(dev);
> > +    int i;
> > +
> > +    for (i =3D 0; i < MAX_OR_LINES; i++) {
> > +        s->levels[i] =3D false;
> > +    }
>  > +}
>
> AFAICT this is dead code because nobody calls it expressly
> (being QDev, not Sysbus based).
>
> Does OR-IRQ require some reset? If so, %false doesn't look
> appropriate for all boards, do we need to expose default
> reset properties for each line so a board could set in what
> a wire is reset? Do we want a tri-state with floating option?
> Or can we simply ignore and remove?

Yeah, this is a missing bit of reset that I've known about for
ages but haven't got round to trying to deal with because it
doesn't cause issues in practice. On reset what is supposed
to happen is what the function above says: input lines are
assumed to go to 0 on reset and so the internal state should
track the external. This is no different from any other device
that has inbound GPIO lines -- our gpio infrastructure has no
particularly good way of handling "this line is high on reset",
and we mostly get away with that because very few things need
to be logically asserted at reset. (If we have to do it then
I think the idea would be that you need to assert the line in
the source device's reset "exit" phase.)

In theory you can get to this function if the device that
owns the TYPE_OR_IRQ device explicitly calls device_cold_reset()
on it, or uses resettable_container_add() on it or
qemu_register_resettable(). I don't know if any of the users
actually does so (and I'm not very enthusiastic about actively
adding that kind of thing in the absence of visible bugs because
every one of those is then something we need to undo if and
when we have a proper "you don't need to explicitly handle it"
reset system in future).

If we strongly wanted to fix this then probably "turn it into
a sysbus device" is the best short-to-medium-term option.

-- PMM

