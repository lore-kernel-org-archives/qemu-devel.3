Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B76606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izeRZ3Ok
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOFv-0001gR-KD; Tue, 01 Dec 2026 08:50:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFu-0001fx-BN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:50 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFs-0000A3-L3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:49 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10862033d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133048; cv=none;
 d=google.com; s=arc-20260327;
 b=Ikw/f6dHs51JapKa4eCZlBbxCGCLgISqcjztqU3xW/VW5sJBjB5sH4NNUj5g96H8Ev
 SDOO3MKEbx96X2izsyv6+a8klPXb2eJ2JEVsebeECEtqkH7hR2fQkVJH4Zb4Lr2UoooT
 rNJPnMGYtjDjnp89Z7y6W/hvLcH2sTTeaFP0F+T3gYYY1UkMN+uvM3YB4Dt1QK1US0kk
 o2IjaXAJvRFkHF6cFx5Igj0489vEfIEVWey+ElskOyMgLAutLztcV47Xjtk5IVtHXE3n
 wOqvDqHp3XTWDz9nKoIbPiOdPwjCc9mKXZNYjtnZ6wtmx1D1lfGG1MzcCzPpsVd7g6qh
 IxxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=hbg3qmlaTP3VKJTPDJtmq+yvjZ8UsRG0/jWwFn2bAF5t9PliFYQf4nkFlsACpD+vpw
 +M4+2GuHSIce2BvTtp8GVBw+XTaUProNfrhvk3gZJT6EEZd1o9POiyURoyJjECkpDoks
 a6puDeN51Lk4dJek5YUO66/O4DcIMDgbiwFKnm7pu5clx90hiAHUvoI2uTaTME5tlJP0
 pnut7YufhiqXkJhh40Kx7FdNwdZJNoBpq9+GXaRQWSJmLXSgY9JxwlG+FMB105gC7UEw
 0ux/toCM8HvroUDF3aACsZoX5Z1ZbjMvVcy9ND2IjXTUSBMgJS0HUbk4r5yymR1L8677
 kjrA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133048; x=1796737848; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 b=izeRZ3Ok35Ojd/+cD+FgVqAUdmDNPIe49u9CTQL17sqgl9HVslWu9il1OvMVCAeigr
 m17nprko7TGCJ2foFR/ixG0u6NyBU7TNtWu8KSKrdp/KHHEypd/hFLSe3Lc00wWa5Bt8
 M3R8nZ2hx0ypUug7nSJ0bpnl57xRwNN3ZhxRULOReZ6deWwyWP7FGhCDtsF4QmyRIAdM
 SLQMhhHTDmc5bZ4VrOe4/AnBcBhdJ4WnEQl+h8DcQL5AYfpGRPjUtTqnLGpb1/J0VIFE
 iFCT1exOoT9yb2PRq7Rg05Mn9PsNAggMzBHiKD+i/q9WtXh885gEHdm/ji5XrthV7YsM
 uoNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133048; x=1796737848;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 b=W0COZ+IE2F7kcbpeRgQFVGMAwmV18beh0fbzIhQ96ZVQ1jtVjEXNebb/IO16W1M5JH
 kn0x3lC2AF3mVhq0E3Su07iWags2jilKf8Hr/F1aBhSIyppTzxNuMk70MwizaGc7/CHj
 BVlcCWp6lt+DJjHuX+DBtLRtBEtdjy6DN0PjI4OsulSgRIUJja+KrBDLMnWeAgGghLLx
 dKcP9uQoL+rkd6ahHYr8QQQJtGxdFX7nFl3eBdgmUBhajE5dZgYgxwxwI9f3RaVgjSj3
 Fyc4Kofmc6MYb0mE2dT5EJuFGA60ZB4jl9PBtcLcbYwo00qqUt2oKVbwqgQh+6l91Zs7
 QXQg==
X-Gm-Message-State: APuU4Z9YSy9PgSCp87hNgKR8zg5HoJ5ZZXmNlMTPYzHMuHe/nD2wF/Q4
 2+ot/cHlhQfDCzYiMtxLN92j5ih77tzCranYXWN0AZSnz9AynDYrgQUzbdzAzXu9bk5WhHFb8KG
 UVDugsXQES0qbh79qEy5zg/aRVEktBQAeSQxnkBrw+Q==
X-Gm-Gg: AZFdTZes8jUxeZjY61TuGDzTYeIfh2pOboKFCxlX5I8oVkLcL5+7+DQlO47iKe0xOWa
 DcVXapP3Noh+FASY6hrMnQ+SsCo5UGDe3hjS35nQ0oN7PYwfaEpjSfzaC6J1qzOSOr8JgqmKiu5
 e3FwEO1wxD5Ea+nwjWRjjjp9tInQ1XWFmcxOTDFrcbhJwCWIBslf7FH1azJM5znekB8xP4/4q8z
 8Y83nz2Ck2QOyPCWKlAGXjlGBAkx06vZPhTBxTdk0wd4M1wdOrukCXiBkEbStILrXDfFc9Ulf6z
 u09ZgrvLjnDw2CClpaBM+uiX7Qfqaekl7zai5zscKEUh2WhWZw/QjSnyn5eQaspNekG4F0xZTc5
 PBHoaUA/07pUpRSj9U8O7KAavg0NgaNOaP64hTvsQ6W2jY6fd7fLiieTl/wuqmR0r8gA=
X-Received: by 2002:a05:690e:2612:b0:67c:6b98:75e with SMTP id
 956f58d0204a3-67df45049b4mr10806235d50.93.1796133047650; Tue, 01 Dec 2026
 05:50:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:35 +0800
X-Gm-Features: Aa3M54o-itbuqHn3by8tHeP6nAFgL58Hxz7XuHbt3Z3qcgXjA8WyrXyxAMxM_mY
Message-ID: <CAEUhbmV7X1tL7=D8UqH0-LxwGRF5oy8JdeMOxQJ6M3n-70d8mw@mail.gmail.com>
Subject: Re: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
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

On Tue, Dec 1, 2026 at 4:07=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> imx_usbphy_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/imx-usb-phy.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

