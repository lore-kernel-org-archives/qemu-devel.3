Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEC8606A68E
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YweysBu+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xadil-0004S8-0e; Mon, 07 Dec 2026 13:45:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadih-0004Rr-Uo
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:45:53 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadif-00066Z-8k
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:45:51 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b30cbfa628so20925597b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:45:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669148; cv=none;
 d=google.com; s=arc-20260327;
 b=iMC5ncy6XNRtdutWPK263ZD5fKmRHa9qPuDCxmWW8Cr4anIEUJOjW9P3HUk93uGWNd
 tkghQ9jIOirugKLLNYjpi5u1YfiycvJ9vjPvWINhghmu0wm6br2SjRxPF8gws7B77tSE
 2+mAoXusw4COTZmBPOOeG8D62zrqvVGKjeV/y8h7Vk5ZSkijeA3YWHU647oTTh4djjSz
 LNp7Ir59/Lyrsqqsp/MBH7wpH6xX3L2okNG2xb8jZig8dYRUllO4Pll9c2cuh1+BeTU4
 /n/TUhocPBDVcqYRcFdh2mzCmPzkYs5fGDJZ3itfVgXMgvVwAwz5U9Jq4EMonf2UB+jJ
 IbOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=v0IKaaxh1waIRAvSsruF6GuzywG4tOxKnxz04CydQIw=;
 fh=8BmcqHX91TyQwyxFalnN4AaKBgASa3mcDtOXn7g6MnY=;
 b=LPHc2ljPC4cRXHKW3THbNf3dMJycUe5N9W4hYSk9P1+kF3SwsiM2AHkvUP51kfQZuQ
 mBz0Bw9VuLCOy2+4Ox3IoJOMpLrvd5zH04VnTlS9kcqbRSa/lPJl5s+SvKYEVeI7TWhd
 c/YaU82ipljdECCdqVA8uSl8F59gIsc2ZgiWLzqnNwVCoy25ScLw1gN8zZ7pdbrEQz1i
 3jPyCRN6P2XKbOcCTtvf7wDHo98km/NKHFQBNCc+YQLGmwMd0whykydo3qL4YOX0juqE
 GKipwEaijf5YCHQWBYtwXwCTbcI+qiIqOAFfPHLLgCFbXmb7++QjPmzt/koic0DSoFTR
 cnOQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796669148; x=1797273948; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v0IKaaxh1waIRAvSsruF6GuzywG4tOxKnxz04CydQIw=;
 b=YweysBu+wGP5nUqzXPIr5GRZBSgbFjonfcLltckbvgXoCUhjTmvBiGMT2JAAZYE0sK
 /CTAg9SIaTKIzBpcyHPQ67ck4rsuE9ZIv7hn8/jD/HG/x+5BQMgL9TwIfChXyWifDTEd
 bLkAYkcWtgQlX3i7Wh2o1XXT0J6vFMKtUdrwptNcnVx1W/K0Vt3jUyWI5B32YwCXwhtU
 NQTnX0WWnrWbgfraR27tTyymJPBOvBix7HpiezsAS4kRHY51GoWjum90ENqHyfc6b7NR
 wWBJSMb+H21Yw1lwSxAcma42bygQk3oSdm+c1TsteZnsJERhTq36z6CX3dYgiu2I6xKU
 l/yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796669148; x=1797273948;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v0IKaaxh1waIRAvSsruF6GuzywG4tOxKnxz04CydQIw=;
 b=zcuEYV0PXKS8OHC3c4ofw748atwJZV7waIJUbnWbjXMACoxvv9zCsE+aH3Cg1qjfbD
 9cEmIc3atqECsr7v5qkGOTg9GpddMaV0e1ycpxb7rNLgiUPnI2IUA64Kufkq3/Yinl87
 Gq/+UFlfzcKJi3mrDQbpk1zV3C9GUQQPARfOT+6fk3xUvmzIxPJVES7MXtC/1tEPEiYb
 aHxusxBWZEeMENc7sERgz2Z0VqX3wkKcF4VCGP3slbswTrV47q/P3n17rAbPMswmN0Mf
 62gwGubQNtT4pFwxwjs+ooiwkZdFAg0aIvjvVKTTgiDd08ERdDd70fO4lrRZeJAd/Uj4
 fCbQ==
X-Gm-Message-State: AB4q+uHddcEGu5l0s8Uzf99vEn7Dp1WJ/ou2RX0Y6bfM1LQ9UNWazCNc
 2X5jYN5fX7FzNG2SiqVeSnaa2j4Gl+CVYQkKXUnX9cVZeB9qehoG+SMcZKbEY1gW92JzY2b8NTz
 us7kHe9qn8CgdIH1NgOZV0MtCfQS7lA//LGwjIYepVLJL9y2wEt4XaZQ=
X-Gm-Gg: AZFdTZfaV/oKJmdyCSvbOAvR5JOXYqi6bWoUXaLajaz0Zu0m/8jyVmBl8Zz2Plz6zuD
 P2w4TsmzcCyT1RlV4JjUw71L60DqncDWLc+V9pdNo0uD5WtxwS9M0yFIdhwGEgmxZZ83k5brx8m
 gqWB8dQLYyPxrWVYuz/5daxW+sp3MXr9gnwYLHEHsNQeBn3KzWUL3pFGFBgytsaRhY3E7GYFIRE
 51DiaXnFVWEe4+yn5T16O2L78vNU/CelXytEj5eTDAmafOPGD7JRbZcvdQxjG9+NavOzAY0zYPq
 ojNT+BNdBF49+WT7yIBd/DS3L5Q3lSrxDf7b2UR1NVl5CRi775p0G60uiYn9d/H6bGB9ZRgO/D5
 FGh7FknPEIFiDgUMdZvEwQLzjKfcKMAFqNDZWt5TQgp92HFVqqNCykTCZdOtzAdLU6n6+nmeTLS
 Exsy+0y008OnPQK8xFUMYZ
X-Received: by 2002:a05:690c:6c8d:b0:8b3:3d53:9104 with SMTP id
 00721157ae682-8b6606594b3mr52805947b3.16.1796669147466; Mon, 07 Dec 2026
 10:45:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
 <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
In-Reply-To: <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 18:45:35 +0000
X-Gm-Features: Aa3M54pWJuVyij9nyV_kDU9X3RG0NsQOS5Cp7HPoiyvxiVUBT-wBb7-e_fYeD4U
Message-ID: <CAFEAcA8wqNQfOMuTPRCQ3JBtKE4BHB=o6RTQFwO2b2i7Dw9b_A@mail.gmail.com>
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 17:41, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 19/11/26 19:39, Peter Maydell wrote:
> > In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
> > error, we continue in the function to call net_fill_rstate() with a
> > negative size.  Before commit e9e0a5854b6dc, this was harmless, as
> > the loop in net_fill_rstate() would not execute, so it did nothing
> > and returned.  However, in that commit we added an assertion that
> > when the loop has finished it has completed handling of all the data
> > and the size is now zero.  That assert will fire if we get
> > EWOULDBLOCK and pass a negative size into net_fill_rstate().
> >
> > The code as it stands today has this flow of execution because
> > originally net_fill_rstate() was inline inside net_socket_send(), and
> > so it was perhaps a bit more obvious that it would do nothing for a
> > negative size value.  However, now it's out-of-line it's definitely
> > confusing to call it in the error case.  Return early instead.
> >
> > This fixes a bug where using -netdev socket for real world workloads
> > tends to cause QEMU to hit this assertion. This bug has been present
> > in the code for a decade, but recent changes to io_uring code in QEMU
> > in the 10.2 timeframe seem to have made it more likely to occur.
> >
> > The same problem also exists in net_stream_data_send(), though this
> > one hasn't been observed to cause problems in the wild.
> >
> > Thanks to Alistair Bayley for tracking down the cause of this bug and
> > suggesting the fix, and to Travis Frisinger for providing a
> > standalone test that triggers the assertion.
> >
> > Cc: qemu-stable@nongnu.org
> > Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net=
_fill_rstate()")
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
> > Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > ---
> > These functions could usefully be simplified to remove the gotos,
> > but for this bugfix for stable and for 11.2 let's just do the
> > simple direct change.
> > ---
> >   net/socket.c      | 4 +++-
> >   net/stream_data.c | 1 +
> >   2 files changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/net/socket.c b/net/socket.c
> > index 1ad03fc9d45..eb0fc4e404b 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
> >
> >       size =3D recv(s->fd, buf1, sizeof(buf1), 0);
> >       if (size < 0) {
> > -        if (errno !=3D EWOULDBLOCK)
> > +        if (errno !=3D EWOULDBLOCK) {
> >               goto eoc;
> > +        }
> > +        return;
> >       } else if (size =3D=3D 0) {
> >           /* end of connection */
> >       eoc:
> > diff --git a/net/stream_data.c b/net/stream_data.c
> > index 73b45da9fe3..5dd766cb8cb 100644
> > --- a/net/stream_data.c
> > +++ b/net/stream_data.c
> > @@ -101,6 +101,7 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOC=
ondition condition,
>
> Expanding context:
>
>  >       size =3D qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
>  >       if (size < 0) {
> >           if (errno !=3D EWOULDBLOCK) {
>
> qio_channel_read() docstring:
>
>   * Returns: the number of bytes read, or -1 on error,
>   * or QIO_CHANNEL_ERR_BLOCK if no data is available
>   * and the channel is non-blocking
>
> Shouldn't we check the QIOChannel result rather than errno?
>
>          if (size =3D=3D QIO_CHANNEL_ERR_BLOCK) {
>              return G_SOURCE_CONTINUE;
>          }
>          if (size < 0) {
>              goto eoc;
>          } else if (size =3D=3D 0) {
>              /* end of connection */
>          eoc:

Looks like it -- mistake introduced in commit 1f9c890fa3b6a
("net: stream: move to QIO to enable additional parameters")
which changed a recv() call to a qio_channel_read() call without
updating the error handling path. I think that's a separate bug
to this one, technically.

thanks
-- PMM

