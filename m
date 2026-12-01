Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA0606A332
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8L+zcVx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO1n-0007zw-5w; Tue, 01 Dec 2026 08:36:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO1j-0007tg-Eh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:11 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO1h-0001cI-RC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:11 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-6798eb0d190so9435394d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132169; cv=none;
 d=google.com; s=arc-20260327;
 b=c/EO2Mv6rNeowiMAPmOWRIEATH8LUrSzjytCCVxwMRBfE7+84QrIGJJ1R+OZlOfXt2
 t+8ubfFpJBEe/Z/pM8b/I3+f60LY8eRM2WMrd7baUvJJq4tIieCMRAvY2dpcxHP/2oJE
 ZuVHgaT79wpuK6hl1ZcNU6UzS1s3EcxvHWsgOs3PceIptGj1FUyCGTn3g7TpDc2u7ZQi
 ORarMUmvQSPuNm/TiYjjkgC6cvcHbcAHqOC8QGJosRzbhDmqDd79AbxYDxAvqT0VBLVT
 sM9Tnwh/vZep2xVG6npwl8iZej5BTTb6ILbbeDWWN2rGA6Rae2LmiWugIwzptYKoaLkb
 9Zxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IKOU1wad+v6cX26Dxjbwb1IkwJ67m221Bq4zM5m2ZXc=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=d9Ohm2KX5VTMC+PkFWEjG2nAGXHPtvbUIvQHRr/eALtEYlpRJJU928qJUCuHQM2fB2
 8BV/sUVeQaaOi6lRsM684edkxr4mh7LERoh92ofkg62GFuKr1PI3FyaRTNR4xVzUc0L7
 zekvPCBRV8Ic2zObk6lbd3f59xAKU02v9Kg97tQUdKz/jZFwNecGadR1ljJngCnb85J6
 TTiwyTt4r7T+7JRkuh1kOpxiH8orqaOWmsSNoJFQYdNuvKQnPXOvqbzVku9kYYYHAkjQ
 shHOuQhJ6aQDgAR0R2ZJeMjO396z9OxjWHH2GH5ikNu4oriJNscHT03WSjNo/tAlhZYS
 xReA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132169; x=1796736969; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IKOU1wad+v6cX26Dxjbwb1IkwJ67m221Bq4zM5m2ZXc=;
 b=B8L+zcVxrxRK1v9fzEwVaR9BJe8YhwKMcbz/zqo7vnVG12vCT2SmNoyDF0BmY5tpaF
 PkzVvklmQfwhoL3bVlybjnE1zNd0q0lKSDm6+a2TB67/5K2B8ph3d1U5Iv/XAH6Xb3IY
 lIZZtcV+fS4zaVGXeX+VsRTtarhO9uHAP0Dd4nvEzkfl3uZzavD9rXWDU+CjGdKnFi0a
 uy+OjLYtmdWIlmv5OvYfa2c5CbG9eWJo3Bph+FaSI0vj2KGcajLbLr/0tbG0vZZnXd03
 FGOwx7pQD1uwdCZASUrE5WTBWXc+IF/9NC18b0xWOMc49QAmpdvU23DhmL8KC2zgRbLh
 xenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132169; x=1796736969;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IKOU1wad+v6cX26Dxjbwb1IkwJ67m221Bq4zM5m2ZXc=;
 b=ZmSMIS6uQEhVkWB02e3gqvVfyx7Mg8KdmGzyk0k0UBp1/A9b/1+OF/IIcc9gFrJOQb
 8T0GCzbybG6Ye7XYOp4Cy3NJPcXC231acVtFutRl5K7q+Yq1nSO18MA+g0qqeygXbYcj
 2883rYjSzEdgT3NZoVfrZcYz00d++xUOmscc1TZhw7UtVuIMCUOj8Lxb06KuvS0S4/1C
 nh9YZS4v5MG8OslgKipXuNriM5cE4cXYUnh9Ud0qHLHb1qyaNcRMBviJHVFDIxHi6RaD
 4+3gdKdCxiJbFahKABrQampZkFgNHxzEXICdSV2kqCbTwoD4MSDLLDL+mNd0Aa9vdahG
 Revw==
X-Gm-Message-State: APuU4Z9PTBXCMBA1YUFCq8v4cMCVaLmOyPWjSjGgIHn4Fgngx9mIEWQ6
 G4Lk1daaRR5jeXF9PB4VwZl9qQdVKbxWZRVZ94DcwLrsDRjYk2v4p7ZSMFZe1s2gttQEOJ/uSiQ
 9P6JnJ64aN3qRUeluOmZoEwa0pzLTHcE=
X-Gm-Gg: AZFdTZf6cfTP1o+V+QwshLPh8Mln05EgaUEKv316OqFeco+IAIfS5q/ZYRReqRKtyv2
 XozRIosUpj3ZotcZ0GsvpJfCerjH0U8BojtQX3RQ3wft8ruGLLP1jLCX4e7q6nUs4oykjNJKpcU
 cOKoh+X2IyOdfdtYqBFwDyRx68Pz6XktpSEhZWPiNxILxBEDa+NmMuX8doEa1cqyNNGk3mnb/wK
 omuh4m+lpu73iU4HiRHc2j86M9G6ha4RqPFcnikfyKgHpbf0o3YqsxH7jXyt31Mogt3AL0zsr3G
 6RsvG1zvbztUElOJ0PUmyrjTcZN/CdT60YdRv5MkUG0JSrI6RFNokXkEmZ1hZgzGFxdbMYXZnAK
 tfT8X/jL0HX0/WbO8TY5NY52ewGcY//OGKUj4yD759WNLc+qwCdFHjUrKAPCtduhVTdQ=
X-Received: by 2002:a05:690e:1486:b0:67d:b3db:c884 with SMTP id
 956f58d0204a3-67df43cf4a6mr17364255d50.36.1796132168729; Tue, 01 Dec 2026
 05:36:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-7-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-7-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:35:57 +0800
X-Gm-Features: Aa3M54odzlC7Ldn-3oc_3nbBRR2Pw-PuqV4tRETBGZhao50j2dDsYKCgcOOjC2c
Message-ID: <CAEUhbmV+j=CZEr0z86AR+yFtsQKWZ+mC8MyEX-bjRrNrtSJtyQ@mail.gmail.com>
Subject: Re: [PATCH 7/9] hw/ide/piix: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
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

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> piix_ide_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/piix.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

