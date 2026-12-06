Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16FB606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo0iOKW+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaEG1-0007De-Gk; Sun, 06 Dec 2026 10:34:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xaEFx-0007DF-CB
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:34:29 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xaEFv-0002Tm-3N
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:34:28 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c516a574bffso396382066b.3
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 07:34:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796571264; cv=none;
 d=google.com; s=arc-20260327;
 b=sSfuaIezrTY25nCaJPbiEDIwa7rnLWCEXlaN2CBzix604kOwY+6SY5oznqpiz+BCXy
 LwUR55hkjTCP8SfcvRiAJVgeKkHUAH6fWkF84rcPwSXX2Vbv6FC5VAjuBMn6LE6Gs2tH
 KoP9O9rFg95Uu1w0n4siBFi33AMuoHNKHwCZxLHoKZ+8KthZA6TnFV9HOc1GK3HWClWL
 /re3iM/Ek08ib7dcjHJ7MiaSPLJV2vBSaFWgL2JW6gHx3W6CiuWc6Ttdx8e5deVbLccG
 kwjZ88tv2RiWvMVUfjmlq3QauPgZS0GxKKGKjgtXwQeOJnmzAq4SabTTOttWIOk2QKzl
 fKdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9RuBRz3vUAuEKHt3mmiw03kaAp4EyRDQNVAZWJ3ezDw=;
 fh=1GXbhL/zkMl92NZUkjiIP0IH7EDQWd4fTwfWS7FCgzA=;
 b=ipCXgfoyF9tTrgqB2S5Y27ydrx64jsZcelMSCuVAquynERM9dW3RVnXA9OXikLYcyx
 K99qa3295dXYdbs77R6HVRc4ESLHcBfOxtKpNfZsfWNcys+43WcpBeTuCwh75bEelFh+
 46vhrcALXbG5IQlBOkxTyaLHvI2MM1Hh2vj9C/zoUBTJMEU5O574z8Bz1S8nvwDSZUfZ
 V0T5BFwZb98taBY9jVRpMf247MJhYNUbbUthCrvxuOi/IoDxYGExrL0XxxFZ8M5cToWf
 IHJzpZyrzPrat5uEHw3veSwZMGsfjpm5atfw8wNJVeIr64k+3P2kYIsdAJRiRjByEfNx
 2vMg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796571264; x=1797176064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9RuBRz3vUAuEKHt3mmiw03kaAp4EyRDQNVAZWJ3ezDw=;
 b=Yo0iOKW+kT6xq8Di3lSirF3IkPuaZbgsiJ3b58UTHcoQ725EBUrhxSQZwVQR9xOB/s
 r/wvbp8sXOy6Y2a3qGDSwyYy3a07cPwMnhSHWcIWkXe/My2ZTp9CIQSusWUnqpnI606m
 9+Io2U7I+ryfyfiBBf8vbTTX3bWHVCw7yUIR+RCngvKVQYiquvHqw/wuWGBdnZJSZq+P
 dzYW5Y2kKhm4jdjzc2AMZbNHpmGhNSVhu0vy/+fOKFsClFCoVbLsiT1rKcIP6Y7twvGS
 SK7bXxog1H+vqbwU2Rl8JkvQUMQmm5D/1a/MZ+4qA80dCpopm0Ly6805PAihj5IIl9bf
 wWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571264; x=1797176064;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9RuBRz3vUAuEKHt3mmiw03kaAp4EyRDQNVAZWJ3ezDw=;
 b=rbS9xZXTEWxzwzbx4dikwzeoCf5grhW4o2G8IAy1gmhIwZPfxhu3RuNSWdhSbIgaig
 4jDyLQsj5v9TZ6/2Pt//2way6dcnQffXkCXTEyIUdWD+xiEV/kauDu3zlVWwwuv6LFIc
 OPxIEFGwYtsYPohu3vN+7EslZnKQhgR0RMA1huPvfLx7gBcSgL7yDjW2d9qDWiiUQJR+
 vvsvRv0os5u4X1zGpFqdlm7oeKdvUvUnw+EUj52T1yRr3Ertogx555RJjP3vrJ/Of8mW
 nQrMms7ppS5hSnS4wSGhiebcVSxNxNPnVC6upqd17Ed46c9wlUD74Okzm1om8JGgwXwS
 xMvA==
X-Gm-Message-State: APuU4Z9IVez7/5YFo6vZlmIkVx8A8LGOwspplW1FCU7kTKqEAR3tCqv9
 Hu6bvirc4t+9dmaGGM4dLm5rA9Wr/4CjcwluNPJqC2LhZleBrWTXrqHKTNkigEZtMSnB99gEz6m
 Z0LZCNIlZ8HK/KMyLWJq7qWUtYalbTC8=
X-Gm-Gg: AZFdTZfAJwhdg/im+Qqw7GVbDte0tyGd8Izg06II7svnhil8x5LDjgfjrIPlSi0n/pt
 lK4XR666Epn3uUxDuB84ta0GNLSbyPeYWY6tHLoi8I/M0lwIrVtE+BmUwrxjJ3Y7/44yyj4eWgn
 tk0ngDM9vVDkxCZPewmmbxXN4VdMx/zevPKk182f4noCZ8YbgS4g5HeG5LwS4p4ppSVQYIXgbU3
 D8R3tCvdOHDLDNRwl63Z7yugVZL6XQgztI7ODtxu2ouKJm2dAtIi0e2ndGMI6TzFEaPSXco9lAs
 aVJLknp9OkmLP8HmvkrB36kwrelBI1K3rYiXCetPtuKx6DOqoQLXb4w9cAkjSlOOr8OlG2Yv08X
 g9SwybLjpb5yLcvYFWzOy2C3GOdXafJAQQQ45useoJOYp71eA4VL2qkPxDGxdot38/8Jven7jWP
 UXZhH+g1KbOen6pOK7jIQ=
X-Received: by 2002:a17:907:dac:b0:c55:4633:c206 with SMTP id
 a640c23a62f3a-c554633c362mr155598366b.31.1796571263441; Sun, 06 Dec 2026
 07:34:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-colo-compare-class-props-v1-1-e4c44a07c318@gmail.com>
In-Reply-To: <20261204-colo-compare-class-props-v1-1-e4c44a07c318@gmail.com>
From: Zhang Chen <zhangckid@gmail.com>
Date: Sun, 6 Dec 2026 23:34:18 +0800
X-Gm-Features: Aa3M54oACaVMw-Xg2_OWBVUp7PmViq4AUYO4Ft6b0oqG-6wNOd7QI6so7ZTRsdQ
Message-ID: <CAK3tnvJf1ykBiKNzE1zaR4fJkOk_JdZRCxnQGgnWT1L_rWrFNw@mail.gmail.com>
Subject: Re: [PATCH] net/colo-compare: Convert object properties to class
 properties
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Li Zhijian <lizhijian@fujitsu.com>, 
 Jason Wang <jasowangio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=zhangckid@gmail.com; helo=mail-ej1-x630.google.com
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

Hi Oscar,

The conversion looks good to me. One small cleanup: you can drop
colo_compare_init() and its .instance_init entry. QOM zeroes each
instance before initialization, so vnet_hdr already defaults to false.

I also checked this with the initializer removed. An object created
without vnet_hdr_support forwarded ordinary frames correctly while a
second object with the option enabled forwarded frames with a vnet
header.

Thanks
Chen

On Fri, Dec 4, 2026 at 7:00=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Convert net/colo-compare.c from deprecated instance-level
> object_property_add*() calls to class-level
> object_class_property_add*() in colo_compare_class_init().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  net/colo-compare.c | 62 ++++++++++++++++++++++++++++++------------------=
------
>  1 file changed, 34 insertions(+), 28 deletions(-)
>
> diff --git a/net/colo-compare.c b/net/colo-compare.c
> index 9b04b28484..0987e356c6 100644
> --- a/net/colo-compare.c
> +++ b/net/colo-compare.c
> @@ -1354,41 +1354,47 @@ static void colo_compare_class_init(ObjectClass *=
oc, const void *data)
>      UserCreatableClass *ucc =3D USER_CREATABLE_CLASS(oc);
>
>      ucc->complete =3D colo_compare_complete;
> +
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
> +    /* This parameter just for Xen COLO */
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
>  static void colo_compare_init(Object *obj)
>  {
>      CompareState *s =3D COLO_COMPARE(obj);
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
> -    /* This parameter just for Xen COLO */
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
>      s->vnet_hdr =3D false;
> -    object_property_add_bool(obj, "vnet_hdr_support", compare_get_vnet_h=
dr,
> -                             compare_set_vnet_hdr);
>  }
>
>  void colo_compare_cleanup(void)
>
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-colo-compare-class-props-3bfa37d9c32d
>
> Best regards,
> --
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>

