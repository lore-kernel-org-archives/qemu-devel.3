Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCEA606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpKYEERt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQXX-0007Tv-Ck; Fri, 18 Dec 2026 00:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xeQXT-0007TL-9B
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:29:55 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xeQXN-0007As-OM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:29:51 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b7f42a6c29so2668097b3.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:29:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797571785; cv=none;
 d=google.com; s=arc-20260327;
 b=nTsoAcdMIxdTOw0MF8BWkt8cClGK5okaL7AZs5ICBftBsYM9FltKL6jOgBVN2xbv73
 +s0Arfl+yxCbcA8Tf+Ub8U5T2pEen0w6I+rIqBaZYJNHRq4+X5SRXHrr95baN+FipdKN
 o0oLbsAeHzYDu1ZoqEpVvZ/ItswOdtrDk7a3IrcxmzdCvhkoc2cpkH8mEmQny7SYnQoo
 1Voik3cDBsdGkNF6pwnzVfkTe1lMssKm9QZCii5TtRyxkkdvGcRl4P7OKLKzeYSuSdR7
 kn2hdFh7bzB6zG02JlXMUS2fzwwvBy792+maiWen+POIN38WxIa/AiKohxINY/lhaaoy
 uDzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=zYA6A6fZ0kM17DHcx8p7TaIUKxNdgWyw7bh4RnhxgWo=;
 fh=+pWLn/rPTRrT7h7aZzP6+UqoGUrBAKB1niBK/d85uKs=;
 b=IO7MJPDgUmuZlsNvc6urmcPuvPbMwmNvS2UBtdyImrSY5OQzdmX4EhdBrNlM4JytU8
 M/PffUm1GvhgGDTP8xK9HGdT3UICq63JqRR1RZwVafBJsZKO9WbQ2ryYtw9/pwyJ6Y+n
 cHavEnxgM3U6g20/OZqujCDOmA7w9XjCrOs4wdePLcMW1fjgoveA42bOkRsgMF1wxHby
 PPzqixTPlZ8uKJG7JkJvM1k18RFY0cjBFPwHmk7KQCtItCCT/egM5aTuGbLT74Tx2X3/
 YdS0tMhUPRRKSuqN6W8I9nLZNhD/fqu+l7gkQ4KD+o0UPIcPAzEEJXljPzG/JpqcOC2e
 t3kA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797571785; x=1798176585; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zYA6A6fZ0kM17DHcx8p7TaIUKxNdgWyw7bh4RnhxgWo=;
 b=UpKYEERtWnGWfaJ146yLZnlbCH7pHDpb+/oTcfIB3mEo9KKihDfYIZvpC+gVufRIiz
 qQDuI8jPUlRue+npbcE3ko1ui/M3cseqFCWRV9PuBvwk1QHAW+mTX4sAwGNX+m61FnWc
 JLJ0ln9Ukn/36if2YzYU6Qp60OUuA6uDug10SP4iuhTU9KapCl8dtpsHDF//9XPbf3zg
 YRMFQrnObZ2uFtpz84xqQxmmkmYXdF9VmaGxUApcNU4SHY6spB4Nhqm7VsqEF3ooI1k6
 sIe+lzuux1s3KDqdfdwPn2j7r2u1chflKQymKfFuxaNYb0onkBp7QjSQOYo69VrtSK6B
 ndfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797571785; x=1798176585;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zYA6A6fZ0kM17DHcx8p7TaIUKxNdgWyw7bh4RnhxgWo=;
 b=kWla6UHFDqjB8N2/n8sDAE2d9+ALdgV7rODrzlaxIal+sDhe2lDbC9OMWhvIiUngue
 PvYPKUhDkfVG+FDpJrewPXfork1WKe/4jPZHYBPlADamLqiq/tzchTBpR24e05svjTWo
 AadhERf4v4H0Un6174shGin4IlTeLwBg2T8x6OerwGguMEThjsiulWyMNiwp5e/A7R0X
 /WMMRuOk5+Xw3q5kvANVJcAuTcSXVDLg2XKyXq/Lg6bvTY+LVM39n9+OfHgbi1dcsStv
 o+7IpOUGsBNnCRSGBU1BvAz02hCFToz1M3kKiJIMTC63KVpnYjtdIaLoyKw7GM38Mb17
 24Kg==
X-Gm-Message-State: AB4q+uFB1rT9v3dcJSaGLnn7PDqAhBhIUCmxr9zepB0oYn7YXvJMHzxs
 QgP2pl2RnQeMbLHh7AJbU1acPGo5thS+yZHrbtl1XwiZ0TTnaQpGFHnPx9RxkpzppyqKS72PQhw
 UOBUMV/GEZUxjh1k9TxHmlB+8Vrc2V/1WNAa8
X-Gm-Gg: AZFdTZck4RdT/F4Xj896xaqAKLG0wdDlbZtOkYQJ4EADWf4y8qdMB/1PbjWz0qRTDrJ
 xdw8xzL/7cfio0b8UvOKTDV5CszI306QVcQDgszrZbn+g+YTjKSOXGBwwmRKDcVpLw+cS31RQrM
 Zu1updn9FavMY4rCo//IFvLEPygGT1x90aKBLp6aY3hl2c3lW71UhQcWMrYFmMZJYDZa+tKi71X
 Ll0CrZp8/B1v0mKJXrQnVuGJEkDzaoVi7jZNccez1aNAlFCmfTv8HrMTzVz9MpEddgctixYnTK+
 z1wbUpp/OR9xxVzFNT0TT0xqVOPVLLtcqnPA0VDjeceyFaqabLno13raZrAunRKtZk+vruhYkRK
 Ns1mqe419BnU3m0WkFacmT/uxxSwCuCwhqcJlkZZg0y2Jinw+a/ffzty99fx6E0VN77PpQXV7N1
 MKSiIhO1pqwW6rYBw5W9DHpZAL27SKLqGXyTDS6Y5HR9IbcA9v7OmFSuCiLZH7OSzWpn2I
X-Received: by 2002:a05:690c:68c:b0:8b7:aff9:7e4b with SMTP id
 00721157ae682-8b7d8a2df7amr13991247b3.78.1797571785374; Thu, 17 Dec 2026
 21:29:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-fix-segfault-virtio-link-v1-1-0fd52b764992@gmail.com>
In-Reply-To: <20261210-fix-segfault-virtio-link-v1-1-0fd52b764992@gmail.com>
From: Chaitanya Dhere <dherechaitanya@gmail.com>
Date: Fri, 18 Dec 2026 10:59:36 +0530
X-Gm-Features: Aa3M54qRjrPB7RBQnJoEuupTq2ygcuDuhZfLh0wU3EWcoVuGjmbFprdJTjlZhBs
Message-ID: <CAG=op9cDRojheXrUiyLgvN12xNG93KonHHvJViTtNL4BXa2X0Q@mail.gmail.com>
Subject: Re: [PATCH] net/stream_data.c: Fix virtio link update segfault
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>
Content-Type: multipart/alternative; boundary="000000000000b9c2810662e1cb24"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=dherechaitanya@gmail.com; helo=mail-yw1-x1135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b9c2810662e1cb24
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping on this patch for QEMU issue #2795. I reproduced the crash and
verified that QEMU stays up when the stream peer disconnects, link toggling
behaves as expected, and networking resumes after the peer reconnects.

Could someone review it ? I'll be happy to make changes if required.

Thanks,
Chaitanya


On Thu, Dec 10, 2026 at 2:31=E2=80=AFPM Chaitanya Dhere <dherechaitanya@gma=
il.com>
wrote:

> When the link is down and is brought up again, a qemu
> segmentation fault is observed. This is because the
> iochannel becomes NULL when the link is down and a
> receive operation is attempted with a NULL io channel.
>
> Check for the validatity of the io channel before
> doing a receive operation. Drop the request if no valid
> io channel d->ioc is available.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/2795
>
> Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
> ---
>  net/stream_data.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/stream_data.c b/net/stream_data.c
> index 73b45da9fe..689fb034b8 100644
> --- a/net/stream_data.c
> +++ b/net/stream_data.c
> @@ -46,6 +46,11 @@ ssize_t net_stream_data_receive(NetStreamData *d, cons=
t
> uint8_t *buf,
>      size_t remaining;
>      ssize_t ret;
>
> +    if (d->ioc =3D=3D NULL) {
> +        /* When no valid stream is available, drop the operation.*/
> +        return size;
> +    }
> +
>      remaining =3D iov_size(iov, 2) - d->send_index;
>      nlocal_iov =3D iov_copy(local_iov, 2, iov, 2, d->send_index, remaini=
ng);
>      ret =3D qio_channel_writev(d->ioc, local_iov, nlocal_iov, NULL);
>
> ---
> base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
> change-id: 20261210-fix-segfault-virtio-link-01e3fba7d14b
>
> Best regards,
> --
> Chaitanya Dhere <dherechaitanya@gmail.com>
>
>

--000000000000b9c2810662e1cb24
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p><span>Hi,</span></p><p><span>Gentle ping on this patch =
for QEMU issue #2795. I reproduced the crash and verified that QEMU stays u=
p when the stream peer disconnects, link toggling behaves as expected, and =
networking resumes after the peer reconnects.</span></p><p><span>Could some=
one review it ? I&#39;ll be happy to make changes if required.</span></p><p=
><span>Thanks,</span><br><span>Chaitanya</span></p><br></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Thu, Dec 10, 2026 at 2:31=E2=80=AFPM Chaitanya Dhere &lt;<a href=3D"ma=
ilto:dherechaitanya@gmail.com">dherechaitanya@gmail.com</a>&gt; wrote:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex">When the link is dow=
n and is brought up again, a qemu<br>
segmentation fault is observed. This is because the<br>
iochannel becomes NULL when the link is down and a<br>
receive operation is attempted with a NULL io channel.<br>
<br>
Check for the validatity of the io channel before<br>
doing a receive operation. Drop the request if no valid<br>
io channel d-&gt;ioc is available.<br>
<br>
Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/work_items/2795=
" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-project/qemu=
/-/work_items/2795</a><br>
<br>
Signed-off-by: Chaitanya Dhere &lt;<a href=3D"mailto:dherechaitanya@gmail.c=
om" target=3D"_blank">dherechaitanya@gmail.com</a>&gt;<br>
---<br>
=C2=A0net/stream_data.c | 5 +++++<br>
=C2=A01 file changed, 5 insertions(+)<br>
<br>
diff --git a/net/stream_data.c b/net/stream_data.c<br>
index 73b45da9fe..689fb034b8 100644<br>
--- a/net/stream_data.c<br>
+++ b/net/stream_data.c<br>
@@ -46,6 +46,11 @@ ssize_t net_stream_data_receive(NetStreamData *d, const =
uint8_t *buf,<br>
=C2=A0 =C2=A0 =C2=A0size_t remaining;<br>
=C2=A0 =C2=A0 =C2=A0ssize_t ret;<br>
<br>
+=C2=A0 =C2=A0 if (d-&gt;ioc =3D=3D NULL) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* When no valid stream is available, drop the=
 operation.*/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return size;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0 =C2=A0remaining =3D iov_size(iov, 2) - d-&gt;send_index;<br>
=C2=A0 =C2=A0 =C2=A0nlocal_iov =3D iov_copy(local_iov, 2, iov, 2, d-&gt;sen=
d_index, remaining);<br>
=C2=A0 =C2=A0 =C2=A0ret =3D qio_channel_writev(d-&gt;ioc, local_iov, nlocal=
_iov, NULL);<br>
<br>
---<br>
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c<br>
change-id: 20261210-fix-segfault-virtio-link-01e3fba7d14b<br>
<br>
Best regards,<br>
--=C2=A0 <br>
Chaitanya Dhere &lt;<a href=3D"mailto:dherechaitanya@gmail.com" target=3D"_=
blank">dherechaitanya@gmail.com</a>&gt;<br>
<br>
</blockquote></div>

--000000000000b9c2810662e1cb24--

