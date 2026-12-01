Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACDA606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgQa/vT2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPL1-0007bh-Pf; Tue, 01 Dec 2026 10:00:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPKx-0007Tw-SU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:00:07 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPKw-0002cF-79
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:00:07 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4f4095a7aso106053707b3.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137205; cv=none;
 d=google.com; s=arc-20260327;
 b=EGLTU/W4DNGWgXGsyiPtLiIHuOBVPgSmDAjdIIM2vdxSVKziLqNV0mcyHWOST8vGLV
 W8d0nmq+bXzsOHsUDBAs8uwqdjSb0Nf8tSdFlpgXlIDYBjl6dzdpYbNHa7TCDPWp1UDC
 HXKvl89pCjcoQ17DBy/KrBGgXMEDz7f2bzWkYduav0XjGbalbwSto+qTbbQLD8tV/x5A
 h3A+8Ve12u88kL5Pg63IqaEPTveyVdrh4DovsvOtESjk4MPpNk5u7XdE+rgKsLSf7r21
 IywdlRGKIbVCUuGTOVVUtTseHgwL2rpWDi2YIlkIVyWdg2ZFt3rapVShDySIWNgwkFYg
 3q7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mMBhzITLK8MuXfdcmo1Mlqs005f7CcayRyXvtVM58Lg=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=VV4Vhn802+aGv9bXY40p8xzKHz72Yt1b8fOq3G2ZZvSLRd2e/wEty+XAepw6V/vF/F
 zvuvaBFU6tvs1mbjGtMpx8UdwL8tL0vmK8juJ78mqNxUq+HNUm/dZoK0zh9VggKCVQbD
 s0L1kNsab6Sg3n0PHw1qBo/dOJ8b2XF9QjXmIYFXKKBGKD60AJOJrwE3a890Z+CRkheB
 jaYQNjqPUQ6vYQUA8yF7Rutlry9ic02FW29L+YP6MUovc6EMqvdRQr5WWFoTm0QlcEAN
 tQI7h7zrbdRvFA1GOeeN3UcPS/ggFIcvxKL5Cmb0DfJxwx2x9xNyx8MVh/dSh600DwyV
 jBXg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137205; x=1796742005; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mMBhzITLK8MuXfdcmo1Mlqs005f7CcayRyXvtVM58Lg=;
 b=UgQa/vT2Sm6ZB9C9VpupUv5EbVDP2zwWtsfYtnd5iUDh8llSoWwz/OVAyeS4aAHDdb
 bBrDZWKw4saTVpwvX8kaqx6lOQ+z2Oil8czXeh3MWCRNCIe2tTQ5sBFjaqpxFC3MZ3RS
 Y6Od5YfT8Es1I6pix8Ze1bq+yuiZ88iIlxXekoubRyvpgdTOPUF8oZDkqDVHGiF24Mji
 p3tP3f6i1NwjcvRnJc1KxHG6+dUXprYlZZKZhJgjBvTQxxMoIV6yre1HPtk2gWP2qSbV
 WEOMkv7+jNaiwVXHoK+GDREUPDWNqJg5IZ9mOCl554cXFVdXF0rDPTfToaBFu6JjNaOv
 /fVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137205; x=1796742005;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mMBhzITLK8MuXfdcmo1Mlqs005f7CcayRyXvtVM58Lg=;
 b=ysqZ4RPxdUI/1htgi9REE1/YMlrMtgWRrrgugJPZKfRZJceYPaWJ1Pgg8gLGdF+sN+
 eCIa+DQd6KUL1YljWe4SMd1iV3OLsdmkFkuhD8mD6AInALwkNXyvpApRrQPCe+F1zNmM
 86tfZI4EEXDVIv35W9mI0rOjOHtPbuR+a867NKyuHoiJO5OHA56puf7cATC8FeonuBGP
 nueP4rKFGm0BcYAcifkkVCT8e+N606oc4icnb44WtPMkuuyn+ODxxVM6YK6VaWRoHzZh
 rDfPaKdaVn922raLLFB77VKbbF2ngQCSTwigKTkYPSC2kxVc61fohOh9VgoX7O4gntMs
 2SNQ==
X-Gm-Message-State: APuU4Z9CJqldsqYsASOh1O/RusvkmVRjzca3vB26iQRxj95uiuBr/dqM
 xMYPk4SBN7FQr4fkGJa8p+I4Xel5N22ax031x22iT3HOt35OUJziR2KhiUGyKDy1fWZWrLi31kv
 TGyAu0fKKLi4QzxklmsAtp5LbAguSVgs=
X-Gm-Gg: AZFdTZftMMFEj+ZE1WS27xn46e32oEaVDaMAvEVKFLOZp2S8yv5xKzL/3YYmEXD56vH
 24kaNZ0xLuVFxlCFDMAZiJBBGYmmVGGQlZolv0PQ+EIrxg5d3iM8zutzQuJ8tfeokBk1PtuH9EE
 aourvJJkX/lRts+sLmIL1DLhC0nceqjyaBSSrkEKnA1EZFWR2qaRvH41tUOSjaxsQMql+8p8t/G
 Q90xoCl1LGTHtJhTDEzx9E1+142IqYkx/oU33LsCJgpaFxaIqLJq3n9OrfVZlBSJfxYbgd7d/YL
 AzGlEz7Htjl2QnE8c6X5yuHlNtwwEXFkTVVCQDDdGxJCeR8hWN2xdcOrp1TW7dpQ2xH5vOWHXlz
 cA4EYnq9GGlxbJdU4bZvaGtOCwrzlAcV9YvUIgy2+AbzuJTOCNT9lT1k6k3Hn1IDRv+aaqlgHF8
 q/ZWe0VTl3HS6F
X-Received: by 2002:a05:690e:479f:10b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67df4498232mr12987959d50.93.1796137204924; Tue, 01 Dec 2026
 07:00:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sun4u-qemu-set-irq-v1-1-1897caace653@gmail.com>
In-Reply-To: <20261130-sun4u-qemu-set-irq-v1-1-1897caace653@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:59:52 +0800
X-Gm-Features: Aa3M54pyHHMOpErYlSrz8EMODQ2PQds7hFviKyoioonnUAVipLEukoVphsJajm8
Message-ID: <CAEUhbmWVR8YRC7pNm-L8VSvWZLzK2xr4=HxcEV7-DrtHf+y9wA@mail.gmail.com>
Subject: Re: [PATCH] hw/sparc64/sun4u: Drop redundant NULL check before
 qemu_set_irq()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1132.google.com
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

On Mon, Nov 30, 2026 at 3:22=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> qemu_set_irq() already handles NULL irq pointers safely.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sparc64/sun4u.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

