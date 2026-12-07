Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5025D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QHrG4g+w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVdV-0004tP-GO; Mon, 07 Dec 2026 05:07:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xaVdT-0004rJ-1D
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:07:55 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xaVdR-0007QV-HV
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:07:54 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386c336eab8so4990668eec.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:07:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638071; cv=none;
 d=google.com; s=arc-20260327;
 b=BIK9m/I37Kiyv1ZL4Bgrg9RCMsL+dkzeV5AE5AZyV7WsEfXaQ8L3klv4iYJkPV42Id
 L0plPjghkxCk3EM4plEIHbAq7unBpdOvO0jEOjG5hznPuDEIK1GQf0hKWYotxjvA3jRt
 2yB1ArL+1eSzUfWRmADfsIj/hSD66unZcrBIurqcO9D14vspZQmopFufs4AMNgC8dFBd
 G1LGU6IDcpoRNBeFY1rlnIL5Z7zLjVfUjVB0FHSB7JO9trRnMOntrcO6lCbPKjPXcXRs
 PAO2RWdgu8GcIqsehRcY0TZwqbJ7uFeEc0pH/5fgb8QV78wi4CBf5S155wmJyoX57GBv
 dmsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3I+boNRA1/Q1RqhhjYmSaw+vEvF7bWuC8SzmChYukog=;
 fh=0h3MDtIUUFQeGlp0scN8E2sEFtZGacF4xS5jgaDdC7s=;
 b=WYMHxYvOv0u7GQB9YUizDeIQVGy86JNKbSfhU3BSdvyQqMa17YIy5XYwjH0Y+wzQ9/
 T4dPdzRx3JOKrE3/VUI19Z5DNxaglkTD+95tc4DJQYUcOTyb281NbhS52DY/6jdfndFR
 Xqidjjd7pDrdy//vUB8sd8G3jmld9eg2eswZ1C0r3L/mXEBFZxkFPbhhKQuZY1rf/mmH
 NUPcwHyD+4++4OzxMcg1N4f1X3kROEn1lvRaa3QdyDLfEQ+udJkQlqfvxqKzlh1xFeAa
 Rivi9Oeal86ygNoZZAwW2rSOGQN0fjOu7z4eFLE1HAO8+CEXzaaoBqZ8oVEVG7SdwNyp
 irvg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796638071; x=1797242871; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3I+boNRA1/Q1RqhhjYmSaw+vEvF7bWuC8SzmChYukog=;
 b=QHrG4g+wtzjWwoB8+72lRysEif1C52OQk/OqqmHxg2BA8P7VIhg0c01P+DnGoky3tR
 7nwXEuZe6eK2uUZAf4U7vxzhmVP9GGhzzFpKrRvXySj6GIouK0gV9O5P//njAj1+OW4t
 QnBZxKPJgVG0Sl7UIdUrrQj9SUstt2oB+cyQJwlZGCrMzf6JtsmxY0X4rWCgSfk6TM+3
 Qu0m21KEbiHaoUluno1OVpwIhoD1+y546vXAfPYr+nrZ7N9GhHTtGahtQraqpZ35Zi96
 fYESR7xk96vSrucUu9alyfk0B7A0tS7AHgdBro1QR5ImTbF5zzl4RY3iQKX+LNmIFJpW
 IQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796638071; x=1797242871;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3I+boNRA1/Q1RqhhjYmSaw+vEvF7bWuC8SzmChYukog=;
 b=tTeE8DcS7z1R5wSYotsQFl3mBvifSyEkcUGYbZ7UnxUgHvGSeJ8wni3aVZMVFQT3TY
 w858iyJZekUOsdlWYFaX/IYt4rsllt6akLv0VQNgjwF91O5GhQm4I663IyOm5ZFGYrrc
 FsnIfp2ai1lnz9JaATvhQ9jjOfnDioE20kboMy7wiZdkXjvzXEIYXSxwuGlBNkVKz/zo
 YgTxBE9ps/t0Md+OIBXOx1NOhJGGVzWYTf+ULcBYxjnt9WV7L5a1efiYCysQItEKGpNI
 aLtcVOFMtEmC4DprmOXw/GlCHSfMeitabg7Fwd1gx3S9j/8tUO1wNikxFfIWIqBHtiYA
 u0AQ==
X-Gm-Message-State: AB4q+uHW/R29Ae44t1u2Wo3hxW3J7UErOZrGDD60tu8JNuDtMkHEqdCS
 ByplHtEW/dfpsO2/5umpnopatbjUA9DV/Zx852XRTZwA+HwFmVdicP6LddVdYh5/X8ngJg43L1I
 Gvd6vl7C8zSoPMbYCnsiJsD937VfGR3c=
X-Gm-Gg: AZFdTZfenwh4JUcwBUCR3G767YLLJmzs0a9WHLy7M1zvTQrZvro+VmjH5kAr3QNC8j8
 Z5M9t1Wwf+YeEKqnav138VClqzYrOLKcutJK4IofhiCIgOp0f38SRP16N1WlOg4IohKlKpiZS8P
 4mT9l4/LiPvaVn1i6zsFKiAcudqy0VKxtWnZiwa4QGqxCwqeW2xaQ6jPHu9aaPbE0jattA7mW/F
 XvD0Nm726MHDH4YvjWU9z7iOhQ/GPIPeGx6V1Euyoglvu35GgDtK5yQEW1d+neECKcDdeeTREN/
 K7btq81NvSj2OxIrh8RyYaWwI0m3Uih4l+e6A3E40l9wp2B4A0Ih/dRMQ/fc/5IIsYFgSd8sXmG
 u8GSfVl7RAuniNR2sePN+EdxE3C2koMXq2hfCSu+10JrjIrNPgrV0QL5ro0IPqwFB8kat0g==
X-Received: by 2002:a05:7300:c011:20b0:386:1901:d994 with SMTP id
 5a478bee46e88-38752091748mr11435821eec.5.1796638071172; Mon, 07 Dec 2026
 02:07:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207081644.121692-1-zhaoguohan@kylinos.cn>
In-Reply-To: <20261207081644.121692-1-zhaoguohan@kylinos.cn>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Mon, 7 Dec 2026 14:07:36 +0400
X-Gm-Features: Aa3M54ohIOYRtu-ndlGWMtyEV3OZH-HsHLx7FWiGIvYO_4CNIpzYK4xX0OOtdCs
Message-ID: <CAJ+F1CKcxc9d8X=OYm_W2KbGtKT_rd8zX=W9z9ypL6t42WXaow@mail.gmail.com>
Subject: Re: [PATCH] vhost-user-gpu/vugbm: check gbm_bo_map() failure before
 asserting stride
To: zhaoguohan@kylinos.cn
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 12:19=E2=80=AFPM <zhaoguohan@kylinos.cn> wrote:
>
> From: Khan Zhao <zhaoguohan@kylinos.cn>
>
> In map_bo(), assert(stride =3D=3D buf->stride) executes before checking
> whether gbm_bo_map() returned NULL. When gbm_bo_map() fails, it returns
> NULL without writing *stride.
>
> Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  contrib/vhost-user-gpu/vugbm.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/contrib/vhost-user-gpu/vugbm.c b/contrib/vhost-user-gpu/vugb=
m.c
> index e2d8385fd85..3f79a31e2c2 100644
> --- a/contrib/vhost-user-gpu/vugbm.c
> +++ b/contrib/vhost-user-gpu/vugbm.c
> @@ -166,10 +166,13 @@ map_bo(struct vugbm_buffer *buf)
>      buf->mmap =3D gbm_bo_map(buf->bo, 0, 0, buf->width, buf->height,
>                             GBM_BO_TRANSFER_READ_WRITE, &stride,
>                             &buf->mmap_data);
> +    if (!buf->mmap) {
> +        return false;
> +    }
>
>      assert(stride =3D=3D buf->stride);
>
> -    return buf->mmap !=3D NULL;
> +    return true;
>  }
>
>  static void
> --
> 2.43.0
>
>

