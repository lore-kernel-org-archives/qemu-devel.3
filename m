Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE01606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGpGMaQf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xarKe-00061R-8M; Tue, 08 Dec 2026 04:17:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xarKb-00061D-OO
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:17:53 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xarKZ-0002gc-JD
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:17:53 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c521de65d01so110041466b.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 01:17:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796721469; cv=none;
 d=google.com; s=arc-20260327;
 b=Ujhlc4hk1w2ZuFPHRZv5Bm2SAJGC6VhJl6aeC7fAIxm8SptEdx4khRuV42k4vSqqeA
 pCzp9hOvMSPOdx3fY3zcqi2s+xCkwIVJPrssj5PqwYE7Pzxtj2cl/slIYw6VosaVuztp
 A0pc/G6EPRKoU1aILcFptGFrmJ3X76CTmu2c+iTylZjIHlAHwb/OCFSK8lnF44zEgu2X
 hgATnq1lTbofXFA/PaavIYfn5ENK6TBsUsUEVa3bMqEhz8acmTO6tM5/mlUV+j8M8BiR
 BhwVwfXQxNNLPVlpecO15IyssYJB3wFql/2ndDv4Gog1yMD9IWbFfLhOZ+dYVJLL6WBL
 BgWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZfgKfTg+e0G7XZKy0HhSN2W63fLECk44B8+A/6u/j0E=;
 fh=WoQJD28YxLfJ8XjDVxIjbFzze+8OemYQoIIMu2IuH+E=;
 b=N+iEZ968LCMKOVTnCET4tA6v3UqLozkt3DulXHslPTLpk57oBfodnZz9wdFFehNNPb
 Jo3nbzLVYmgXFJ4+R9huZxoGmVDlBAbwC1NK89sjzjDlCZEmmlfrdTtMkRb1I007RcDp
 MJRdG+jYcw2vaW2eqZig7wT1YmMZK3Hxn4MpGwFyh39BMGil6RmNQBhXl2AfZGX5HC1d
 uvkm0q9LPY9xPBweNNckvaXqvLVf72HP4xv3/vzuZ+GwX1oUjswl2v8k5AIECbVGglkK
 oGdRF2Hiz2D+8Yy+RezTMX286Z0wnyAkIzmSK3k0AVPCmG6jc/JmUfEXGYa9vsE1V+ou
 Tqpw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796721469; x=1797326269; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZfgKfTg+e0G7XZKy0HhSN2W63fLECk44B8+A/6u/j0E=;
 b=bGpGMaQfpjGW/2JRnAVW16CVv/CNIZPUaE0WVDz1lA4iQOeywsOsrL3GgMSLl7ZrnV
 g9lnHNrM6Y3mebgNH5ZV9f+a7Eb2S9olsHFM7brczAIexgW+1Nd1+WWsvyzNQulpfe0P
 K3ekVQqmu/V3dYRobkrBJgh4p+5R9j12u9ckhk2D6WICGHPupNiZWzvv7LIWfD/h1mf2
 uywc9UYR2iAvfJDP/TYGdCIArn4APGHRRxvWQbrG5DPy3mnwnL4VbZ5NLeyohlTamzCt
 aR+DvAiDCdBBHWc5VeHrXZDQEYomglWpTXtJjZrwxA6KZaOV0sMGb2OtfhRKCXp8Wt54
 OQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796721469; x=1797326269;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZfgKfTg+e0G7XZKy0HhSN2W63fLECk44B8+A/6u/j0E=;
 b=XcpkSeRC5Nn09z9/KHBs7aEKisdTOZFO7dV0hqWn4tjdclC0vGuUHlWFZS/9SnJRJ6
 4lRAPkKmazpoIfbiVCxq83PO5oynOeBl6E6nVuJSkKbmsJ5dyppxB7PwziDqrHN4PJBM
 Jx11lBwZ6PlfiiWqSkXl4qCqt0Q0vN7GfOvGjEoTfs5R5HXuu3XrKPlhBuAUkqjrvZar
 y70AOWfSBV3lbVoZTURJVQhj6Rc5UoptShKxy8lKvaYN1sjmraCNwTUUzQOEbXaCnwH2
 ejXArD02lcT0IGGDbMdBHK112NxNSDPQvbd5EvDQUi3KGzYC+a4QsQb+tfyqHLD85KqU
 tXTw==
X-Gm-Message-State: APuU4Z+12GLQAPjASen/MjQIap2HtB7SRtrOEwhHkz7hF+9EisO6N9zr
 hGpM86Y0E7s3UID1ZjQcep8bknPbaWky5W9h4C6mb6/Tw1IEjaL0/yJTdAdNQH8Iq9oVc5q5wUE
 3usEyacUyV+ogx7j/9cMCrMW/TGwT1Vs=
X-Gm-Gg: AZFdTZfNOcCm9PAyb7XII5PqozQr1JSWFngyZh6GRzBH9w40KEyHuEY3LwuehwoTf0J
 aYG7wwyWKjXbE5z4GUOugPsyngiHTyt09W5ZblsCtsPQQZI+jDm/nGhfvzYVCEKBruVDD0IRH+K
 dcS+1u30w8AZCRbYCZrTt/8UHyxu3lbtpxQiYAXMVlDEUrpC1K8NGQKmzr9M+i2mAFLFBXT5LSA
 0VG+EgLWjc7JyAIrnRizksu2Z0Hzqvgx/n7ivbDBR+c3lGPmhlxpWaFjRgcNPv74KpyQOH19GKU
 iUBhSJpP2H0EDzvfOVk10/n7fOaj2mcrKI4Q95FNKJquV8wSm8qHVTdzWT3xPr+N/ixM1+pzqbF
 rl6WXoWbJ8bIEZI89IWNTweu7EOzfiOvsMTkHsnmnYoqoBUB9asLKjXKVqaDAR+TPLaJrPMPsiQ
 ==
X-Received: by 2002:a17:906:c109:b0:c52:4eb6:3a7b with SMTP id
 a640c23a62f3a-c52624d33camr819090666b.24.1796721469208; Tue, 08 Dec 2026
 01:17:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-colo-compare-class-props-v2-1-5da27d9153bf@gmail.com>
In-Reply-To: <20261206-colo-compare-class-props-v2-1-5da27d9153bf@gmail.com>
From: Zhang Chen <zhangckid@gmail.com>
Date: Tue, 8 Dec 2026 17:17:11 +0800
X-Gm-Features: Aa3M54oHip03BxDTETCF4thTWFOYlk4-p1J4P0-IBM7sVoN_6D9H3J_6CuAupwY
Message-ID: <CAK3tnvLJEno=SSvsFRxTOKE4v4FmsJo6GHZNXdZquT+xy43A-Q@mail.gmail.com>
Subject: Re: [PATCH v2] net/colo-compare: Convert object properties to class
 properties
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org, Li Zhijian <lizhijian@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=zhangckid@gmail.com; helo=mail-ej1-x62c.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 5:08=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Instance-level property registration via object_property_add*() is
> deprecated in favor of class-level registration in class_init (see
> include/qom/object.h).
>
> Move all property registrations from colo_compare_init() to
> colo_compare_class_init(), replacing the iothread link pointer with
> offsetof(CompareState, iothread). Drop the now-redundant
> colo_compare_init() callback as QOM zero-initializes instance state
> (leaving vnet_hdr false by default).
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Zhang Chen <zhangckid@gmail.com>

Hi Jason, could you pick this up through the net tree?

Thanks,
Chen


> ---
> Changes in v2:
> - Drop redundant colo_compare_init() since QOM zero-initializes vnet_hdr =
(Zhang Chen)
> - Link to v1: https://lore.kernel.org/qemu-devel/20261204-colo-compare-cl=
ass-props-v1-1-e4c44a07c318@gmail.com
>
> To: qemu-devel@nongnu.org
> Cc: Zhang Chen <zhangckid@gmail.com>
> Cc: Li Zhijian <lizhijian@fujitsu.com>
> Cc: Jason Wang <jasowangio@gmail.com>
> ---
>  net/colo-compare.c | 66 ++++++++++++++++++++++++++----------------------=
------
>  1 file changed, 32 insertions(+), 34 deletions(-)
>
> diff --git a/net/colo-compare.c b/net/colo-compare.c
> index 9b04b28484..8d3e297c1e 100644
> --- a/net/colo-compare.c
> +++ b/net/colo-compare.c
> @@ -1354,41 +1354,40 @@ static void colo_compare_class_init(ObjectClass *=
oc, const void *data)
>      UserCreatableClass *ucc =3D USER_CREATABLE_CLASS(oc);
>
>      ucc->complete =3D colo_compare_complete;
> -}
> -
> -static void colo_compare_init(Object *obj)
> -{
> -    CompareState *s =3D COLO_COMPARE(obj);
>
> -    object_property_add_str(obj, "primary_in",
> -                            compare_get_pri_indev, compare_set_pri_indev=
);
> -    object_property_add_str(obj, "secondary_in",
> -                            compare_get_sec_indev, compare_set_sec_indev=
);
> -    object_property_add_str(obj, "outdev",
> -                            compare_get_outdev, compare_set_outdev);
> -    object_property_add_link(obj, "iothread", TYPE_IOTHREAD,
> -                            (Object **)&s->iothread,
> -                            object_property_allow_set_link,
> -                            OBJ_PROP_LINK_STRONG);
> +    object_class_property_add_str(oc, "primary_in",
> +                                  compare_get_pri_indev, compare_set_pri=
_indev);
> +    object_class_property_add_str(oc, "secondary_in",
> +                                  compare_get_sec_indev, compare_set_sec=
_indev);
> +    object_class_property_add_str(oc, "outdev",
> +                                  compare_get_outdev, compare_set_outdev=
);
> +    object_class_property_add_link(oc, "iothread", TYPE_IOTHREAD,
> +                                   offsetof(CompareState, iothread),
> +                                   object_property_allow_set_link,
> +                                   OBJ_PROP_LINK_STRONG);
>      /* This parameter just for Xen COLO */
> -    object_property_add_str(obj, "notify_dev",
> -                            compare_get_notify_dev, compare_set_notify_d=
ev);
> -
> -    object_property_add(obj, "compare_timeout", "uint64", &uint64_type_i=
nfo,
> -                        compare_get_timeout,
> -                        compare_set_timeout, NULL, NULL);
> -
> -    object_property_add(obj, "expired_scan_cycle", "uint32", &uint32_typ=
e_info,
> -                        compare_get_expired_scan_cycle,
> -                        compare_set_expired_scan_cycle, NULL, NULL);
> -
> -    object_property_add(obj, "max_queue_size", "uint32", &uint32_type_in=
fo,
> -                        get_max_queue_size,
> -                        set_max_queue_size, NULL, NULL);
> -
> -    s->vnet_hdr =3D false;
> -    object_property_add_bool(obj, "vnet_hdr_support", compare_get_vnet_h=
dr,
> -                             compare_set_vnet_hdr);
> +    object_class_property_add_str(oc, "notify_dev",
> +                                  compare_get_notify_dev,
> +                                  compare_set_notify_dev);
> +
> +    object_class_property_add(oc, "compare_timeout", "uint64",
> +                              &uint64_type_info,
> +                              compare_get_timeout,
> +                              compare_set_timeout, NULL, NULL);
> +
> +    object_class_property_add(oc, "expired_scan_cycle", "uint32",
> +                              &uint32_type_info,
> +                              compare_get_expired_scan_cycle,
> +                              compare_set_expired_scan_cycle, NULL, NULL=
);
> +
> +    object_class_property_add(oc, "max_queue_size", "uint32",
> +                              &uint32_type_info,
> +                              get_max_queue_size,
> +                              set_max_queue_size, NULL, NULL);
> +
> +    object_class_property_add_bool(oc, "vnet_hdr_support",
> +                                   compare_get_vnet_hdr,
> +                                   compare_set_vnet_hdr);
>  }
>
>  void colo_compare_cleanup(void)
> @@ -1468,7 +1467,6 @@ static const TypeInfo colo_compare_info =3D {
>      .name =3D TYPE_COLO_COMPARE,
>      .parent =3D TYPE_OBJECT,
>      .instance_size =3D sizeof(CompareState),
> -    .instance_init =3D colo_compare_init,
>      .instance_finalize =3D colo_compare_finalize,
>      .class_size =3D sizeof(CompareClass),
>      .class_init =3D colo_compare_class_init,
>
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-colo-compare-class-props-3bfa37d9c32d
>
> Best regards,
> --
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>

