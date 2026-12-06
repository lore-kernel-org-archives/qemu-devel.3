Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A367606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 22:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RU7MrGMZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaKmZ-0007mt-51; Sun, 06 Dec 2026 17:32:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xaKmV-0007m5-MY
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 17:32:32 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xaKmP-0006F0-JS
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 17:32:30 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5255770bf8so476627466b.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 14:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596342; cv=none;
 d=google.com; s=arc-20260327;
 b=fZaUUSbbVSQPK19XWAJNO27O1OcGyXsC1uQNh3Xjggy5mR+t152o+TgEJtCAz7Z62+
 +B9Kqa2nFt5f4+ViGoJJmNcAvz/LOmlwgjeTKDB2kV11xzktyZe/v09bftWX+YCp4yrP
 AsTEyjNxp78/tEhJlAlPfZQDeZCXOBQsH/Df049HadRq9RNKtj0vTW4sOK04xRq6/4qe
 L/GMwz8BCP5bUWfWWjNMjZGdlyVbm6FG/NWZp5lMnc1Z3FWpub++NLndrHP23Xoh31fW
 355rbS9JSZzLRYyS58/teq6yf0j8hIA7ztK6gJVwXeOQfh4Uc+ZPTdHTNoExfztA4RCb
 bb5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SpClP3Cv7mBMS6IfRk8sc3xRw9/S/TFoMM6+vPGhuN8=;
 fh=ECYj48rbTcLob8ETMuLE5da0k7+bDw/PG2yM2b0Tdf4=;
 b=hiT7TQKaXUjw8cz/a+rHuVhYMQ01BQNkWkNjamMQAvMfkwBqSib0DDFn9GyXlnLOjl
 5l9dwA1M+oWFX0Dp4Klb8U9U5RWGBjFSbprd+PdZcnS4BPz4SYBzFoten6G7D+oAmYzH
 36vMRBEJ3vGuryGiMFI2I95TN1MU8+8K4mWqsrWQy9ZfWB1RBclXLJBtuQVqDmbRrZoM
 EEofU7B/glo6fzg7z3i9BALE/jS5W4DbTaJj3Oj2SiOatQoQ4xE8GRlXO7d1zMXjGnn5
 2amKMZ/B4b+E0xw1S07Eg9FISciBWbt0U42yPubcJorOhGY99XftGr55c3Rb7ZYQDvUs
 ZRVQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796596342; x=1797201142; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SpClP3Cv7mBMS6IfRk8sc3xRw9/S/TFoMM6+vPGhuN8=;
 b=RU7MrGMZ/kgCf3aOdfiOR+cDkkQJIZIKLztXc2uFfrQhnDDlm8cldp5+oKXqApnXDA
 BSuAx76W0G0pEV6uVHWDuSNNyHVKgp2ozfUdn+gTbDajpyYXNWxXjuh7pVmC4PkpM4jd
 Ht7elDpzI8YvUUiCBAhOD6dsNXG9OIbuRWsNIrlakjVF+fHxUFuARPgm+dsV6YsWBPeQ
 dTar6xVGr1PTQ0wKW1B8o/WTkc5xdlNyimHX+p8AmaCpeM+zi74KCUkP4DK04vxDUIaY
 y3nIfohvScpCAUzP7Qd3sEOfQK74KxkzvcvLu9l6kifzUyuQdxomr+bccDDHoVWbJ+8j
 0zOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796596342; x=1797201142;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SpClP3Cv7mBMS6IfRk8sc3xRw9/S/TFoMM6+vPGhuN8=;
 b=k47/n+j1pKwYXE/Iyop3/tMvM2Tyi+g7Xt4BPR13Qbp+jSnG4qbCl9ZCvV9izUprAV
 3wysfoQKqLot3wzig5Ju26C16ZDckFY+cv2u33ftFxcu0FRnMOExL7+OX/77Kr65JXeu
 YJWlVmaKQPwJCBJcsfRJrmXD3KdGGv8aPHWvoIcOwlOMN711krYlNqXxirfH13S6c+V8
 WNBBb4SGy1sT72AkB3fjo74suDRnZU2cqu5j3Q79Q+WWoRIlf0QptXdJ+t3uBKpcrgnz
 tXn/rp9Tdp5S07nU3PFJZvOZYRLK4JbhHUpafbZWDx9FATynr9+2/+zOtJXm+JZSsAt+
 xG7g==
X-Gm-Message-State: APuU4Z9MahJagO98qQf4igIkkbmOWH+Qd6arG6f2xdWKKpTIlsRSgzwk
 DiYK32Re9s5vFoTkxuKNyRkYTsVUazA1flDsuHAuZXJoYTPRqrN3lE5tUbetaVzwGHIeKHE5YL3
 yc1Yl2uX4Qsd+ncK2/+zLbwCF9tCRfVJEjSxa
X-Gm-Gg: AZFdTZdLvLpIAeuiUVUwhGE99nD1Go0OoHFRy5ghvYNN9394FQ44KBwrl+I4V8CKZrH
 Da42cwRU2JaC7wN/o6Qrqv0QodOxIdTpnAwgIr+Z6Znz1M9ZiNUOyuxNG7Hdqzr0Y9cBIB1BfSs
 HKxiSDa4x8iHWah0QflJ7H/aKTkuT0aLIAUCyOBJI+Duu9EwNRTSaY88jyq3AU6wXy8M+seSBy+
 H1xhT9VpvVku0o5Tt4WXiMVKT/7UfM1X0LliJkMTDVxyD5ZaQ7yGEH9c63VTgU0sdqNayzg0IK8
 sE+6cnVokSBaU7X535fOolrghLWDH3Drzjtv686AYO7Gl9RXN87TgziuGA/lmTcpHjCdRH4sgSp
 Vt4DNSj/D97ZgtClZ/altD3epaFYnNHO/06pG16ECPkv/LC/ngZFQ8cDhtLUkIVD1dusRAzsmPd
 IVgEnntimIWm7Gb/yYUZWy16xA
X-Received: by 2002:a17:906:4fd4:b0:c42:4557:4532 with SMTP id
 a640c23a62f3a-c524906286bmr868866266b.5.1796596342435; Sun, 06 Dec 2026
 14:32:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGq_MYmGFn1pRfsMC4p1h4_ek1NnOrBCvPxbE4bex-6YOYwftg@mail.gmail.com>
In-Reply-To: <CAGq_MYmGFn1pRfsMC4p1h4_ek1NnOrBCvPxbE4bex-6YOYwftg@mail.gmail.com>
From: Shraavasti Bhat <shraavastib@gmail.com>
Date: Sun, 6 Dec 2026 14:32:11 -0800
X-Gm-Features: Aa3M54ooPV5SbWI1lHA5SHtOHBtliEvKk23US1stcaXUN8Qk_Qp8wBV9BuKNw6M
Message-ID: <CAGq_MYkGLFRfnm_ip47TmXj+yg=HexxK+HQK8HneEapWTwXK_A@mail.gmail.com>
Subject: Re: hw/pci/pcie_host: making pcie_host_mmcfg_map/unmap() static
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jsnow@redhat.com
Content-Type: multipart/alternative; boundary="000000000000cbb3d50661feaec7"
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=shraavastib@gmail.com; helo=mail-ej1-x62f.google.com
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cbb3d50661feaec7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael and John,

I wanted to bump up my previous email and see if I could get started on
this.

Thank you

Shraav

On Sun, Nov 29, 2026 at 8:48=E2=80=AFPM Shraavasti Bhat <shraavastib@gmail.=
com>
wrote:

> Hi Michael, John, and other qemu maintainers
>
> I'm a new contributor, and want to take one of the "Functions that should
> be static" items from the BiteSizedTasks wiki as my first patch.
>
>    - pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are listed in the
>    wiki and are still exported in include/hw/pci/pcie_host.h.
>    - As far as I can tell, their only caller is pcie_host_mmcfg_update()
>    in hw/pci/pcie_host.c. q35 and ppc440 go through that wrapper. Git his=
tory
>    shows no external caller since they were added in 2009.
>    - The patch would add "static" to the two definitions and drop their
>    prototypes from the header, with no functional change.
>    - I will test the patch with a build of all targets, the x86_64
>    qtests, and an "info mtree" comparison on q35. Since 11.2 is in freeze=
,
>    this would be for 12.0.
>
> Could you confirm this is okay to work on and the gitlab issue assignment=
?
>
> Best,
>
> Shraav
>

--000000000000cbb3d50661feaec7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Michael and John,<div><br></div><div>I wanted to bump u=
p my previous email and see if I could get=C2=A0started on this.</div><div>=
<br></div><div>Thank you</div><div><br></div><div>Shraav</div></div><br><di=
v class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gma=
il_attr">On Sun, Nov 29, 2026 at 8:48=E2=80=AFPM Shraavasti Bhat &lt;<a hre=
f=3D"mailto:shraavastib@gmail.com">shraavastib@gmail.com</a>&gt; wrote:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi=
 Michael, John, and other qemu maintainers<div><br></div><div>I&#39;m a new=
 contributor, and want to take one of the &quot;Functions that should be st=
atic&quot; items from the BiteSizedTasks wiki as my first patch.=C2=A0</div=
><div><ul><li>pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are listed =
in the wiki and are still exported in include/hw/pci/pcie_host.h.=C2=A0</li=
><li>As far as I can tell, their only caller is pcie_host_mmcfg_update() in=
 hw/pci/pcie_host.c. q35 and ppc440 go through that wrapper. Git history sh=
ows no external caller since they were added in 2009.=C2=A0</li><li>The pat=
ch would add &quot;static&quot; to the two definitions and drop their proto=
types from the header, with no functional change.=C2=A0</li><li>I will test=
 the patch with a build of all targets, the x86_64 qtests, and an &quot;inf=
o mtree&quot; comparison on q35. Since 11.2 is in freeze, this would be for=
 12.0.=C2=A0</li></ul>Could you confirm this is okay to work on and the git=
lab issue assignment?<br></div><div><br></div><div>Best,</div><div><br></di=
v><div>Shraav</div></div>
</blockquote></div>

--000000000000cbb3d50661feaec7--

