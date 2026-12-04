Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E226C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wH4no0E/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRKU-0005rq-QY; Fri, 04 Dec 2026 06:19:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRKP-0005rd-Rj
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:19:49 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRKO-00065e-3W
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:19:49 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b4c685c751so6512117b3.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383186; cv=none;
 d=google.com; s=arc-20260327;
 b=jy8revl8qE9p+/G6RB6fF8vBfZ3atYjdoz8DAPIBnwaLW7ybqcwdKzbLx/F2XkMLVL
 h0auUH1ZTZaX/Rrvw+nXOOLI7+uEamkvzekfxCwASfooruvb4JBK0uRsbxG+mGJgB++8
 c7W/1pYOgj8Zcmj8qk/XEHGjvzCKqL+4khYssiTwbw6G3TRIXhkc95xPaYrkIpiTX9NJ
 oWLzSRPJFhikOiXCrZhoap60oH3kM2nR21MkUpxMNn6sTdCXmLYVyhiyK57u2ReuTu4w
 erPTQE+kO19ygZAVu+c0JC+HVMXyx0ynBZZHU4zVnW9kcFePdZ1X06+EFQO+/0hMzWIg
 b1Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YMUiDA3gSZADb5FfjKHiJEXPv7431RhBlI1PRa/lMZg=;
 fh=vyoaqblWWzmuCx1DJa7gQ9Fu76AJEEmhrVm7OGdhMBY=;
 b=kWWxIRGU5PxQCe3cVUGc49z9hoHH/Fn2T8AyPxv4RvK1vGSojxKdCPb+WX48FpSzLe
 1rZqqiVpKZX5hcUHF5vPqbArYR4iYjwE6mAEyjUUBGbMdr61vrwYIrRiR9YrYjkODfXh
 tn2IRQNPQtmtqTaYAgQpH78GIAHBLef4hPtA7lAQn/i691W13v0bl4X3fY2J+Tm4yY6h
 Gvi6/phR1EG7A9SQBKhQK/TOJN+mTPk2+xlaCsm+yMvBB1iGU/b2R+9cqjB7JERr2i4l
 lasLxAUaJbrAVyyhNpDDvErN1rud+XOTd4W7vt8ocktebw+/zn5G2fM8JqBH92H5H5XV
 aopw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796383186; x=1796987986; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YMUiDA3gSZADb5FfjKHiJEXPv7431RhBlI1PRa/lMZg=;
 b=wH4no0E/Y0QVljnXy45+Fvx2PAl3OhWX2U62vhCmzOBt+hUcNSO7fdmpnj62zqm+H/
 yxqxthFkn4i8InBRehgxC7smlbT7LuSDyMw/gdXwAY/vvNpJJqbxl0bs/PQR9m1EIl1C
 wkA4wKdM16YOCffu60BV/T3gy49P9jrPs76AAO2pkSV0nUnT/4QU/WjuvmBMQCIiDlxM
 DkbK6cmYSka6rkN6SwCDHM7Ywz77auXXHv2a0kEWvYOUvnAGaYJ1x3JlcmC0UrZVCsgs
 gu/mCL2e1C0ibmXW5z8FQIqvpP2bmpktWV3LEn5MlLq9pbtUlF2I25FnUrdIQ5t5d39w
 QQqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796383186; x=1796987986;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YMUiDA3gSZADb5FfjKHiJEXPv7431RhBlI1PRa/lMZg=;
 b=IMhR48Y9/ne0gl7osPyN2r7n9eLHhydkWtoZincE8STCwVwBOcrevb3l8a9omunVEx
 40LtxOA1a/cdI8XStqJ3yLq3bj1WphEK5Bntscc1XZA3JYCE9IJr2/jRu2GfII+G0jYd
 717j9L0fV4vfUOvXfoi6GqClEfKJpEmCMYA0YK6D5uER4rQyVLOxXPtkC7BCELaSs0qt
 eTB7yn0ixtsZSVNVzQe5xT0ryQCDQw49YWgg5np4VjZDYl7xcUXaPAPQSfVTqQRFqlV+
 2QL8ZzfVNeABgi0Yg93ZO3TM73UBp2+voS/Oy11XcWca4LNNyy+VVZRst3uua2An2w+X
 RXrw==
X-Gm-Message-State: AB4q+uH4N9hNsfUi7ve9hbPbxI/dEOSqyrDaEl3U3+rcaWfvseaOA+yk
 yYpMZevjVy+8Zdy3vBtHvOFCHbVib8ni4Ot6oslwNApcl78R6pC9+Jem9QAqZ8AHQq5OBFweeeQ
 BEsiVDTMGGeJbffwknPsqoIEq7dP+pdsL9a3lpngVhg==
X-Gm-Gg: AZFdTZcX+4LUK/TePZT0Wm2GjbF1AIwqEA9KQemPkabIMFZJWfyHdPvAQT9g3c8lSnI
 TVaWJ3m9l8+l+pnk7vJC/kSxJ7eMxZA+kU9NMZ/fK8+4rHeloyZhwU80rggd8Vng+EphB/XydYs
 G2+ZrFlgFw4RHiLHRPBRTjumLtF8xqQsP0k5c3v32cWEXzoT9tkLcCcPPGsu5yvxrhIYMrdCSiN
 2vEKIqAVWLVMWacSuAS139ogA2jdPk56jmXqcDcGvvzArQxY1qRaepLKseQj1kYGGTALH2NlCCJ
 iHSzX5TN46CZQRX9TzfRuOkNJtwA5a7XlnnGxUyPhfhPU8b9bT7R5Ay2QVYAt+sn7lgCQbmPfPH
 CVj/QBweiDiwVR95yop5OQIO3fzlubVA1ucVr4ul8ZmNuRRMWkq3MExk5QpSc9foymPbLQWxFYu
 rKIx9XKDKVvHqA9hMXfToi
X-Received: by 2002:a05:690c:68e:b0:8b3:4ead:91cc with SMTP id
 00721157ae682-8b660db88bdmr7791217b3.98.1796383186026; Fri, 04 Dec 2026
 03:19:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204111126.798503-1-berrange@redhat.com>
In-Reply-To: <20261204111126.798503-1-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 11:19:34 +0000
X-Gm-Features: Aa3M54q8BoJVXlr-9F6T4qNautJUd58rJXJH8nPgFOmXd5mjFWy1b7rta3oZnHI
Message-ID: <CAFEAcA_u+NrFqDi23nSGQoZgH=aon-jUjWLAoD8ynpy1yEt7AQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2] hw/virtio: don't mark virtio-crypto as secure
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 "Gonglei (Arei)" <arei.gonglei@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 11:11, Daniel P. Berrang=C3=A9 <berrange@redhat.com> =
wrote:
>
> This device was deprecated in aaf25b4ccc, and given the messaging
> in that deprecation, it is inappropriate to claim it is intended
> to provide a security boundary going forward.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  hw/virtio/virtio-crypto-pci.c | 2 +-
>  hw/virtio/virtio-crypto.c     | 1 -
>  2 files changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/hw/virtio/virtio-crypto-pci.c b/hw/virtio/virtio-crypto-pci.=
c
> index 7b7dd056169..c4089f49fe3 100644
> --- a/hw/virtio/virtio-crypto-pci.c
> +++ b/hw/virtio/virtio-crypto-pci.c
> @@ -88,6 +88,6 @@ static const VirtioPCIDeviceTypeInfo virtio_crypto_pci_=
info =3D {
>
>  static void virtio_crypto_pci_register_types(void)
>  {
> -    virtio_pci_types_register(&virtio_crypto_pci_info);
> +    virtio_pci_types_register_insecure(&virtio_crypto_pci_info);
>  }
>  type_init(virtio_crypto_pci_register_types)
> diff --git a/hw/virtio/virtio-crypto.c b/hw/virtio/virtio-crypto.c
> index 51a99a6cf6e..6d053e7d936 100644
> --- a/hw/virtio/virtio-crypto.c
> +++ b/hw/virtio/virtio-crypto.c
> @@ -1315,7 +1315,6 @@ static const TypeInfo virtio_crypto_info =3D {
>      .instance_size =3D sizeof(VirtIOCrypto),
>      .instance_init =3D virtio_crypto_instance_init,
>      .class_init =3D virtio_crypto_class_init,
> -    .secure =3D true,
>  };
>
>  static void virtio_register_types(void)

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

