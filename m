Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5324E606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UKg0B4u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNvd-00057R-Og; Tue, 01 Dec 2026 08:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNvZ-00056p-Qs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:29:50 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNvY-00057U-BB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:29:49 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-677bc4704cbso13639027d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:29:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131787; cv=none;
 d=google.com; s=arc-20260327;
 b=KLdRNah46zvknSPgl304X31d7Lg9Ye91MzDxkAhNCsTtXVe0AZYQgYfxPj1paH9x9x
 bxGOVnpyH2J7acLwJPWYhVpYSiyq5uWK+HxN1lyCD7AhIymTBV3DUqirijOmt1/RYkPE
 5jZPVMsg99l+teaXMjY5Ouq811k5TC0ypU10qc4Mu9mftFifEM5tI63ScGPrvgCpK/sX
 CWYCJ79kPWMTE00FWH0vOq0MCu5DqPCA92qvKHYP0X1b9DTN7b9JXFhaBGYWphmOfot1
 GAU2jMHMMVXvwy/H5v2pQMMXK58JlzlfZscodbY1pjznfoSYN3aIzbyGHlB8DvcsAylC
 0fRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=VYqQJ9obnfqF/p/jIN7RRSe/tk7TUYHNRYUfmLU4i9Q=;
 fh=tTCGCTnR5p5uPvpggQJpGKL81j+qhCrvzOHiydBOcuw=;
 b=mS4AZwK6r1A5oCQRME0ALzIZqxTUDd9jZsFwo+lzio6VnFyx7Yfhb2a7jxIGyM1bo0
 UTdhLZck+r2MczisDrxDikfBpST1aAaKj83YCk5JWh9h0o2/4VVGot/+rbS6OHLwR2Wk
 MpiOQgVm1pOinEw0i2VdtqgasPbDebFenBvg9r4sWUvtcZ3PHeETgTPBQJ2Sqa0wTKcy
 G8S4vKpI3fjz4Rr8OqbsCCR1yXlTxbWpdYs7xhajJJR15/oYItTTxMlhn++SJHv55yYF
 2nwlsX9iQif4JyEXmgYHdCUFATTZUbk4ii2YTh8zliyMZGZFYY+QxqZ9pkC9SklcZyUJ
 lyWw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131787; x=1796736587; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VYqQJ9obnfqF/p/jIN7RRSe/tk7TUYHNRYUfmLU4i9Q=;
 b=0UKg0B4uUJ8Edg+V+9BPjMTFV1rLDlxiaLiNRv43M+l8sxZERo+ywJV/S8gJYg9WVY
 AplBwwqGMY11j2QtHZyfr9XzX/TonnR6ZC9fAUIKMKfDejZyVxR8pMY3jmlNa2XGvOis
 Ba/ujwRgWdVk8TFJXwqvBRfzAdSNX7pjaWB5mLtGJ7MnFS5XF7+sOVCDSn13EGSbvAv4
 QE91Ym+pl05XDjMj3YWWpsUDDiLKNs+sOqAo9LOmSwxrW0oC1i4SVhNGwoenKFxd7hAh
 b9u7qfVnExVd+hQeOCG/9A8mt2G5rKYHWgefZnbssnQIRm9YSyt8ofNp0SRPs88Lbvyw
 E8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131787; x=1796736587;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VYqQJ9obnfqF/p/jIN7RRSe/tk7TUYHNRYUfmLU4i9Q=;
 b=mgx2UXKU5qAOQdXj6shW8sMDPVKKhP7ZmS/sj73jwTe1MDuNM5QU0PwGm4dOlpJPdj
 HZ0jQhWYMO3tUag4MpXFkLveNsJVTvZEMcZbUZsfIHWday+v9uB/rdVaa8q07lnp7d9b
 V0zkrbuuEjFwPnNlSbDejCcZr44Km4/QzXv9wd5IRatlR+bUu43x789ToXeMs0d6CB0k
 iS/9332hUV9BA9Ys0vDWoc8PK2TDeo1uuyToGa2sRDIbFYsOCkCEvjO5Dna2qFvxfsbb
 D0hIvCgAEkYDhdO9gkl4ZJyZBrNYSY3x2bHoYD7nbMxAQFeHmI/fSX67U8+tdYGtUdyX
 QQ9w==
X-Gm-Message-State: APuU4Z/K1sp5cMPA53oDyflAGBLa3qbOuQP4M3A3JtaF7zYKx0QUEhWq
 dYLPPnpOwIWhIv/jBGZtqC4zKJFm0fRICFcR6uXy9LodnEBeBdYQkWhGW9AVTiVsV9vzKvaeuKo
 kV1xs1wADaD/wSQ9bAvSvsk5onVib0po=
X-Gm-Gg: AZFdTZeP5YOqZCqNWqYRck1diLgkUi/WXPWLpastfFhkg7XhpKRXVqI9+nmc+qPtOSi
 zhQfVbzAPKy3WiBqY9eDH2+5wOeXwpsTEj4d5q4I+pm+vu7U6LESPc+KCZsDHV58Zd9/0JlEriw
 d3B49Q/S3FFAEhaoc2yXUlvIdy+7Hlk8YV5GoO6jNJQqsOQzVIetCkDKgNWUnXZOae3uH2AJibE
 iPdtxxxuvefQo5+8SFYoUh+fsds81sCsXEmhXU/LAFBU9Q9dFoZFqb9CKYXco++38BiEGsCWzoB
 p0ZZiaPSfx5xc4W8UsRuQBQRGsZCEag1ixg2LFfTKyPnky/b28GKL/GlqhbaO7yBDFZLMATYps5
 iM+1ht/HNNuCFfJ+31LlGDxFJe57LQoDE6yupeKRkm7yf5bkAdHCgI4dxzYcj9R3qXnE=
X-Received: by 2002:a05:690e:144c:b0:67e:64ae:914c with SMTP id
 956f58d0204a3-67e64ae976fmr7315515d50.38.1796131786915; Tue, 01 Dec 2026
 05:29:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
 <20261130-isa-resettable-v1-4-7ce9b1065b7d@gmail.com>
 <6AB2363C-93C1-4331-AA31-E972CF1305D4@gmail.com>
In-Reply-To: <6AB2363C-93C1-4331-AA31-E972CF1305D4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:29:36 +0800
X-Gm-Features: Aa3M54rKRs_EYZ1OnpWsFGLhmkx1bMV1o-02YFu4BXX3NMZkQ3Y5ugg73qUmsUk
Message-ID: <CAEUhbmWFYFtzojRrAiA5S4F0U=MiU9v-tZG0hfXEVbG1UzJhYA@mail.gmail.com>
Subject: Re: [PATCH 4/4] hw/isa/vt82c686: Convert to Resettable interface
To: Bernhard Beschow <shentey@gmail.com>
Cc: qemu-devel@nongnu.org, 
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?Q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:44=E2=80=AFPM Bernhard Beschow <shentey@gmail.com>=
 wrote:
>
>
>
> Am 30. November 2026 17:20:58 UTC schrieb "Oscar Alejandro S=C3=A1nchez L=
ucero" <aleszlucero@gmail.com>:
> >Replace the deprecated device_class_set_legacy_reset() with the
> >Resettable interface by implementing the hold phase for the VIA PM,
> >Super I/O, and ISA bridge devices.
> >
> >Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.co=
m>
> >---
> > hw/isa/vt82c686.c | 34 +++++++++++++++++-----------------
> > 1 file changed, 17 insertions(+), 17 deletions(-)
> >
> >diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
> >index 99be41d..c50e268 100644
> >--- a/hw/isa/vt82c686.c
> >+++ b/hw/isa/vt82c686.c
> >@@ -174,9 +174,9 @@ static void pm_tmr_timer(ACPIREGS *ar)
> >     pm_update_sci(s);
> > }
> >
> >-static void via_pm_reset(DeviceState *d)
> >+static void via_pm_reset_hold(Object *obj, ResetType type)
> > {
> >-    ViaPMState *s =3D VIA_PM(d);
> >+    ViaPMState *s =3D VIA_PM(obj);
> >
> >     memset(s->dev.config + PCI_CONFIG_HEADER_SIZE, 0,
> >            PCI_CONFIG_SPACE_SIZE - PCI_CONFIG_HEADER_SIZE);
> >@@ -232,7 +232,7 @@ static void via_pm_class_init(ObjectClass *klass, co=
nst void *data)
> >     k->device_id =3D info->device_id;
> >     k->class_id =3D PCI_CLASS_BRIDGE_OTHER;
> >     k->revision =3D 0x40;
> >-    device_class_set_legacy_reset(dc, via_pm_reset);
> >+    RESETTABLE_CLASS(klass)->phases.hold =3D via_pm_reset_hold;
>
> Why are there two styles for retrieving the ResettableClass, sometimes in=
line and sometimes extracted into an rc variable? Unless there are good rea=
sons for that we should probably settle on one style, at least within one f=
ile.
>

I guess the reason may be minimizing changes: in the two Super I/O
functions, dc was no longer needed for anything else, so it was
replaced with rc; the other functions still needed dc, so the inline
form was used.

But I agree using a consistent style would make the code easier to read.

FWIW,
Reviewed-by: Bin Meng <bin.meng@processmission.com>

