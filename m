Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6CA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gmh+FZiR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSvU-00011A-S2; Tue, 15 Dec 2026 08:50:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdSv4-0000vH-TB
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:50:22 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdSv2-0007No-PY
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:50:18 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1350405eec.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:50:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342614; cv=none;
 d=google.com; s=arc-20260327;
 b=EhHCRHEjOb+TEME5NpCVwdjHd7zwNkW9LZfDCbBMyJqDY5HTP0b9JoyXJLOkoS3O4B
 WBan+olvfiLA3EYPwRDkHpvW/K1E1PLp9AFMLLfK8ZtxI2MknstB+bRX16iDGE9HXkMk
 1ytRcOrv/wguFvTktTqsZcdkMyGgLq5h8s/Y8Kk3HpoDBVgq0cvVN2uvknfrGdX9m93C
 njxqKw5IdycDGF3PFxGG8/DwxBImeW2m65ruyzI7sjLRIK5tS6ZKp7AwMylE4m4tcltd
 WuT9RM0FQmkMBY43Z0ITe8IHlWbXAegfqhb7KYlqlNUJYQfcRyl5gCSDGI0jBLfrfUrT
 e8ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=udcxBTtczxly9QIC5cqqL0Upe9i0Mb+8dldKg/RZSto=;
 fh=DmQxCDig+PA7avxWTWzF2eJnrtwTEeM3y6P05r9Ah6M=;
 b=NQDQL5IAHlIlgJRNDTvbPHD55V3hknSO6yiQHT7tpXhoouMZ1jN0///wxkSRN/5Ow3
 kinH4eQ6/ZK6uUVHsADbAoM+CxwsWndjdyY75xiZMryyoBYBcc05LPPZj9Z4X3fBtzBU
 sYUlmKy4kOxhaujNZJN9uu7+U9HMUvVR1dE5bnStgY/0TBwAshWLaYf9AcEyNT7dBjWV
 iUF5/6eVyfHTw7VTJvYj5Wg1fqFPISVB7STL1VvoDvkCscUMX+BgC8T8CDdbk+jCkdRu
 BtdCiRzEU345HjqQuJIzpvemjb3xHYq48OQ02Pg56krPMeFVHiqo94tbbT+1N9vPETM/
 MQ0A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797342614; x=1797947414; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=udcxBTtczxly9QIC5cqqL0Upe9i0Mb+8dldKg/RZSto=;
 b=gmh+FZiR+yRJTVmQeI+lD/HaN4U56Se5qGr0rYnLE/iC3HWpM4XN5MIbI5LfaG+MPM
 H4Ny7+rUqBlWpr1XP4uvudua8WQEHDYv0WneRb2UryRP0St71ITHyRBWQazXdOhNu7Mg
 2t6WSfjJPhlxDVml3shKaYa1Hu9uK3l1/0KuKEQx4CSnDgoMoXDa3aDilTk1Zukc1M1T
 IXoP796L2zAgn9dB6P86t9d7Bv1ruN7LhuQqVaJ0moghAZV7IMS32V10FyBS97FS474x
 BYlyMTAq6CVwSUd4mu9DjUN50jXtDrS2/J/bcsmjkDbse7S7u4t9jFGQ1RJRxpw8buE1
 3H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797342614; x=1797947414;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=udcxBTtczxly9QIC5cqqL0Upe9i0Mb+8dldKg/RZSto=;
 b=xDMPKYyn5Dj7UVjZL80/y+PZc3fI0SATrSDWRc494ZjRvingUl449c2MwfQJ5dN7vQ
 PSPWBcgbUx8gQsxh24r1vQwretQI8gco3MmX2+0XaSOZWanbNs5lqqcIyrjJz2Mvos1w
 92Xgq6AfvbLYRhbu04ti7nzOIAO9xabLIPBbCOXZila6PB8e41us1j1XGOl6HfI73fhi
 nnXIRl7H9jg6nM6IiMjrNjLN8cpCPoSIYamBgtQmBzAm+VnAQkL7cewAvit1K68kSES1
 w1iob5B1a7sOKztQZXOphhmO1WD8Yu9Lfc9RdU1bLwwARVje29qcApP+ct+gcjtwEaGF
 duBQ==
X-Gm-Message-State: AB4q+uEnTiTSFw+jy/87BFbUvB6b8FghKozYxYoEHBkGQFEugI1KRT7O
 qGt3yhWjt69VNOniNPtTxFITnQSjgN/ZQQqcHoO38uthu7Je/sqTDOJSGTNZr+84hWtBf/lUGt2
 Y3e5Z4Z2rkQ0R0V46JTtHPTaxKrmY+ao=
X-Gm-Gg: AZFdTZeKF3jV6th25b1mVuEcMShlp5zMFRdhjGOC6PnhtjzWZ83Woga2k3knmxLXQmZ
 hfokSPm1lsL81y6A0+d6wRk7MPNr+04U3fYR1HPyyhvwLBMzpo6NmBV6hz08fue7+SUztLHwMe9
 HIzm7sbufJzn2qFfN4XD6wM5LeRb8gdoaHgV1Oeyjf9iIU73sRjchetrZg7MTvdZ/nv4qGsomuj
 PQccDVQM863TL7oe41hsfrLtYuVOZTPqhFuCKoVNlugjD0/kjOJThchR28T4XD1yESU1iH1q7wd
 ikFhN27bDLMj5KGgkM/6grlvI0Y1JODV1RKFZtB6sLXKkEIQaY+icXF2LSIglLdBSmT8MaNCwYf
 1rL+wI2EVqBynPRG/SvAVxWBDpG704700VWel/GZN1pM45fKM6rORE5dGMgtFl8VKGS9WRdl1gK
 g/T4F6oEqIZt22Pw==
X-Received: by 2002:a05:7300:a50e:b0:389:f0ff:7dab with SMTP id
 5a478bee46e88-38a40749707mr2840565eec.1.1797342614302; Tue, 15 Dec 2026
 05:50:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215122523.1011381-1-opensource@sasag.ch>
In-Reply-To: <20261215122523.1011381-1-opensource@sasag.ch>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 17:50:02 +0400
X-Gm-Features: Aa3M54pWKmdFHuISpR35LxOmDDgjwacXzPeWSrxMTDLSbh0NptXB9lcfMAdO2jc
Message-ID: <CAJ+F1C+4tapbhF9irBHi6Gcdj3k7dcGv2zd6kg0Djm3iKQOMzw@mail.gmail.com>
Subject: Re: [PATCH] ui/spice: merge short unchanged gaps
To: Michael Koloff <opensource@sasag.ch>, Frediano Ziglio <freddy77@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x1331.google.com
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Tue, Dec 15, 2026 at 5:43=E2=80=AFPM Michael Koloff <opensource@sasag.ch=
> wrote:
>
> If you move a window with a lot of text, the picture jerks strongly.
> It seems that it depends on the network latency: at 1 ms, there are
> still about 14 images per second, at 9 ms only about 4.
>
> As far as I understand, QEMU ends an update at every unchanged line.
> For text, for example, this results in over 1000 small updates per
> image. The SPICE server then waits several times per image for
> confirmations from the client.
>
> With this change, an update ends only after 16 unchanged lines. It stays
> at about 25 images per second with each delay in our tests. At 9 ms,
> there are 43 instead of 1109 updates per image, and about 50% less data.
>
> The disadvantage is that a few unchanged lines are sent along.
>
> We tested 4, 8, 16 and 32 lines. 4 is not enough, from 8 on there is no
> difference.

So I suppose this is the blank interval between lines. Why not have
that small heuristic, but fundamentally, it seems the issue is at the
spice server level. The spice server should handle the pending updates
throttling differently (in bytes?) and/or keep rendering/mirroring
locally. Frediano, what do you think?

thanks

>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5185
> AI-used-for: code
> Signed-off-by: Michael Koloff <opensource@sasag.ch>
> ---
>  ui/spice-display.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/ui/spice-display.c b/ui/spice-display.c
> index 22cd1e2..cdad5aa 100644
> --- a/ui/spice-display.c
> +++ b/ui/spice-display.c
> @@ -194,8 +194,10 @@ static void qemu_spice_create_one_update(SimpleSpice=
Display *ssd,
>  static void qemu_spice_create_update(SimpleSpiceDisplay *ssd)
>  {
>      static const int blksize =3D 32;
> +    static const int max_gap =3D 16;
>      int blocks =3D DIV_ROUND_UP(surface_width(ssd->ds), blksize);
>      g_autofree int *dirty_top =3D NULL;
> +    g_autofree int *dirty_end =3D g_new(int, blocks);
>      int y, yoff1, yoff2, x, xoff, blk, bw;
>      int bpp =3D surface_bytes_per_pixel(ssd->ds);
>      uint8_t *guest, *mirror;
> @@ -221,10 +223,10 @@ static void qemu_spice_create_update(SimpleSpiceDis=
play *ssd)
>              if (memcmp(guest + yoff1 + xoff,
>                         mirror + yoff2 + xoff,
>                         bw * bpp) =3D=3D 0) {
> -                if (dirty_top[blk] !=3D -1) {
> +                if (dirty_top[blk] !=3D -1 && y - dirty_end[blk] >=3D ma=
x_gap) {
>                      QXLRect update =3D {
>                          .top    =3D dirty_top[blk],
> -                        .bottom =3D y,
> +                        .bottom =3D dirty_end[blk],
>                          .left   =3D x,
>                          .right  =3D x + bw,
>                      };
> @@ -235,6 +237,7 @@ static void qemu_spice_create_update(SimpleSpiceDispl=
ay *ssd)
>                  if (dirty_top[blk] =3D=3D -1) {
>                      dirty_top[blk] =3D y;
>                  }
> +                dirty_end[blk] =3D y + 1;
>              }
>          }
>      }
> @@ -245,7 +248,7 @@ static void qemu_spice_create_update(SimpleSpiceDispl=
ay *ssd)
>          if (dirty_top[blk] !=3D -1) {
>              QXLRect update =3D {
>                  .top    =3D dirty_top[blk],
> -                .bottom =3D ssd->dirty.bottom,
> +                .bottom =3D dirty_end[blk],
>                  .left   =3D x,
>                  .right  =3D x + bw,
>              };
>
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> --
> 2.47.3
>
>

