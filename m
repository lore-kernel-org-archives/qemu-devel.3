Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8857606A33E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEbyo1AU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO1M-0007CS-W2; Tue, 01 Dec 2026 08:35:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO0d-0006mT-Hf
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:04 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO0a-0004p6-9T
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:02 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-677bc4704cbso13647927d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:34:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132099; cv=none;
 d=google.com; s=arc-20260327;
 b=bF9C3vBFxUt08RMWua6nmQB9lZ7/utWW1U7pUBOhnjTD3XMjqlNfaq1aVN2p6qjYIc
 e578ITaZc792UOCCpk5gMaeB2LhPxa90EZXqCGYXV2NeUI6kOmOtaM5QK+/+RkLxsJ5q
 XQrj2hWjUBTRRqC86ptr0eSYrWx4ekIaAlVB7bOAVzWOTebyKIWdun+nS4ijcPYTiwHy
 TqCbO45Vd3UEan7MDv9dYn55ZAk8yABlcB/uTMCl7aPf8XIGYn8uhRnnezZ6fOoh1W/M
 PbUkhokXjfDEb21LNlXvKMY/xe7n+2fEXzo81H2SuokNSEHPWebgmRRUxwpO7tsk143a
 WzcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cl83lXw2Bh+R10Hsv5X0xfCe3DQuMCO2hnFRONw5Ceg=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=GlgiOOwHOFcJ4IAeNdlC1PKi2o3R1fVTKA19WWHGDlwJRuEh2WmFCZdu3W0szVqeVI
 PBaq6BUtIP4Fb6/FveTiwZ2VptRiXFvPqwH9EHn7M4OJp8cNA2KbJc1cLy7fpKaxUR0O
 qKaqEabCUD4uK1h2LdeBO0nKt2teP+mri8d1bu8rQjOFeB3dYRO+HHYnpsQkhHD/HW0r
 lEuFZK3u+72G8tGAH2qg3yNeGNEltXcpjdqF+zUYUiSA7Di1hsxNx2eutTcXFdJbqHxx
 QJeKuuZaBULCGlbZMbhIkVfu7mpXhSxs6TrEmnDQsEvj/mKw91+r5gtzi4N0NV5s2oAI
 hFPA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132099; x=1796736899; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cl83lXw2Bh+R10Hsv5X0xfCe3DQuMCO2hnFRONw5Ceg=;
 b=IEbyo1AUtKoRhHiIfKkrMA4vRTdQRSv1WE6VAhr+GKr1XKaukkfmSbjmBFP9zOqVrH
 gUgwKLUTvP+PzMDOzGQCuBdCbFH4J7rIx3qD1kO/sSEJ4GKiqqB+SoNf0co/p6orvgjO
 nFxESqbwQFpq5K+dlIcqLCeaN7YxttoGbHwGg3XGcHdXE7gkuHvKbJ8646PF+Pn9Rtev
 TZMpBl1BKyU6ERIPNtuFol7TeC2k4VfQ5FL2kOyGHG0HBJixDJMPkNI/Lv4wOIKJUKxx
 0uMoSFyDLIf8YAFofq7Nd1F4PUObSunxLHCTPhJDQxzsyC/XZgk7yrK5atbant+5jDKY
 mkcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132099; x=1796736899;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cl83lXw2Bh+R10Hsv5X0xfCe3DQuMCO2hnFRONw5Ceg=;
 b=yF5NtoExdI2lmV8bq5fxgKvqdriN5cplaamjU+JSYibY10K+VqHCTCgfrXGTe2Fb9e
 XTs7zSyUkxwpERk+3b8MKbip9LOX+pS5MlBElDyM3oQ9kcU3+3ZvSSCohCRVK5v2jRRP
 DAaHUBX3/PlMzL62g/5OZhdXlobtGi10mCAfD+Sms1JsxU3gTPf+jY0lBywgK9vyMOgn
 M/dPDWNCtM+7PgdTwuLNq/ilnqTPHdVjVRlDhIM+m85W6LA7YQ5/qtsXdlRitiR5TbEB
 JhMOvVIY0+tQ+0lokTGkYYPBPOdvqicGW/tYMJ4WYhAiigcGhTo7IYBtLv68pDomr4IX
 ydBQ==
X-Gm-Message-State: APuU4Z8SNpyrRLtskCVLthtoCVoI8++n0K7e9s2n7OHPm27KaGrdarHy
 hBlUIZnFebwx+bnmUXBY76pHnudeeSIyZIkTijmj1kmiE8JJBJXSlXAyF1MIFxA4XenUQxTb9LH
 +XtyVIP3ZOjPN8NzronTs5Ty+jK3o7wY=
X-Gm-Gg: AZFdTZdsY9JoWcr5lGJLtjseKUdnQ8TirGT5cqO5GQ2o7BQa2D108BwrK6JSiFt2ir4
 t5aDEt8/LQLbtQ0Bab7Z+IzYqt8o4m01BeTm2Sa81ZoPwS66K3Vhij4DVt1qX/lP89gQlFssBou
 Ekh4AGYmOBxUohM3UCaWvJRHTVNYtX5exa8jA68MRwlmuCZP4NyVrXIsbLyTQMIOu5J2YIuY5Km
 mnKZVq/jt44lI6RiaMA/0DQUs7NmKb28Uhs12OLmd97BwiOqebwWcUQrgCdjUrUVCs59TFxGDnU
 9AfUwMO010l9fajiUjSpO4P7sEdxNKDyf4thFghTLS+aI1+3hbC2rsdl/Yh5eUxeUMa+i+B32Fd
 x9p6bhj8XZ3WHPWePnuw8UzKCcreAJT26exdCSvFOGjumy9KQRBsgOABW2HOB1EsGWWQ=
X-Received: by 2002:a05:690e:4394:b0:67d:e707:d656 with SMTP id
 956f58d0204a3-67df447eaa7mr6585953d50.110.1796132098865; Tue, 01 Dec 2026
 05:34:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-4-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-4-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:34:47 +0800
X-Gm-Features: Aa3M54qpd5gcLXXYfB0SOnDbnL85L8WapJS2mASW9zW0F-qdmJio_-mKW7URblU
Message-ID: <CAEUhbmVr9HkFKObEkoggfbm8+yNvNK4WPaNQ2YMCOg=K+6Y2jA@mail.gmail.com>
Subject: Re: [PATCH 4/9] hw/ide/isa: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Tue, Dec 1, 2026 at 1:43=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> isa_ide_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/isa.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

