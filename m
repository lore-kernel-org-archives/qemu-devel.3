Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F0D606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTAs2IWo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNeq-0000VO-As; Tue, 01 Dec 2026 08:12:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNea-0000AG-PC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:19 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeX-0001jX-21
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:15 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso13266090d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130732; cv=none;
 d=google.com; s=arc-20260327;
 b=EQVt1t9Yaifzm4FXO5+7wSLpqLdvGGSNsa1170aaJA79D5//0A9HvjsmTrMk9IZn1K
 yLxwZUHJXqpHkX9GyxC8Lq9hRWm0bqFiE7/jQJGEJEaqWsuiSg2St+P9bC083S7PaFTc
 HM0S1CMXEVBcntZK6JLFR09xYrE/wRyhVeIVprWX2WE4sM53IX/V2lzEsxHxCffR/FQC
 iPS4laoM9CgPn6/agJDn1arNxQZuE2hih9be2g6BmzTa1ve0Y5fUPGSpzJZaveNmi/Ms
 DTByVuCNGvszBLy7siSRaMa+AVUvyGkVZHOLjgF67sJn86uLtRQeWT86/U7485H7cw5z
 5NsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=nMWzEGGvWq3D8UoeDO9bf0CPbkas5ixLYc301YTm6vYTrbCeEcwmXKhH91aIAxJ0JC
 TD0UPtw8N6rCuOsReTx5tLbZk3PPrMujcTSxQi7ErFaX3m/PxKDvgD8Yor+2cUNVZk17
 kff/4NkeR2qmIyXqGYat0XqO43GskZB4f1agB+TVslNmHRJ94dcEcUeAQbZixMbp/eLQ
 3XMeXuyHJAj6SKCp+TCaM0tJW7W7Yacw2mVNKcJ5mXhdjbl4ShuPT0xBGnjBEMv3Lnp5
 DtLC2DdeRkdPQpoBVh/LNm2Rfsfg+EglCyZS0NdnyL1KmIGmj/DshA0FWdmDPjclQZeF
 DNRA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130732; x=1796735532; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 b=VTAs2IWoOeuMWh/CjbHDx7kIqpWPhSSM46D/QA+uV0bB/xPpLHimaEYuFFV7DTZzTq
 lnS7s8byHEOnERIslmxwcimhj6Eotiy/vfr6zQIFTZVBeAdOejjJBLWq/1qRX6jUiBO1
 HsLxO4WIi47hBSuB0mbeJoGWunmQW4ouwuHF++6QUzOboIhjv+1yY+NUgWMq7jrIASI0
 qzYYmB0AX0iGgkfYi4wmZM4v8a5B4UXfPOqOC2YV62SYiISrsFJy7/JxZpOvVZ68uXVq
 MzJ8QB85S2TO2mBsz9oPK1fUp8i0BqaaTX13tA2DuKQuaOZSVJUA8eCOIvc4ual947sO
 ZYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130732; x=1796735532;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 b=wlAcU93XT8T+4T+nTBuG0aMaAEGKi/Aq44KUO+2MWCYEuuCV6DXT/HtBpVqU08Enub
 UWZB9T3vmkwEOd6KfIfshuPevFmtXLXbkfRXUaMw3jCQa4Ey4gIWUS4MVV2CpDDIGn0v
 cv4Mb1WKX3W2Iu8tlM0+rmjhu3YInpsYZHyxaJLv6gJd55dxOy/+4W3oL06RozZ5/irN
 yD5qVYNrKotkuJs4mRicJ1L++8zUZKUZ7Xx0+4fWJE/DfwSG6SX5R7KSbW9IumCSB7ic
 dkrhDGoBreG0hUV20e1IgOQuKqslwtm4LYWrQOIPymJCAai8xxvagjaAtcG7VUBAJHZS
 DTuQ==
X-Gm-Message-State: APuU4Z/4YLRFPF8fRpstSV+02xrKkaVDD+VrnKoWyTl4k4XpOLFClJ63
 OzhrKnR0d8d9APQcufD5AzXh3p8+8ok8N9rVXJqAaMMv7TLqnxE2fqXWAnZ1i8ZR/V52fbeyoJX
 +suHOMFWfts+56qvrSJpuuPxb/HGJrAU=
X-Gm-Gg: AZFdTZdOOCcNMGYsiGATEN0lNR7l6s4cbxdyRgG4QBc7tDZwjR1OXlDgUXHh0pa74Yj
 QUc1fmU5oBIT+DFH5L7fOPEEYsQ6JaydLv9XJS3LB+mzf82iyKKRj8Rwl5Iav9dXzAdgDcUPdd+
 3RRT76SXSGtgzSMaY8xIUAsnWDS3gne1mqM59BWCToYcgToDavlHX1VGpVhWnJEW3ak8IpcZlp6
 cVmctszOyvj/2f2XWIWGJG66P5L/Nqgr6QS8dWE+jqLm4srY2wudA3edQ8LNHK/39hnHnx0CZHD
 lrP52qzOf7CVPzDB40E1/SmYDoerS6jzh4MGTj95h59D9tlk1g2H/5fLeOxOEoTJdrXrjzF/R+P
 Sref08dDqQn2+kaXDnL9ItScYpzCOUZSTy8wKuWv0zkWjaBFl3a+0ppOmiXkGAiCaS5sqYOsiLN
 Pc5nKyayIGSJRr
X-Received: by 2002:a05:690e:4391:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67dec42040cmr9816573d50.14.1796130731742; Tue, 01 Dec 2026
 05:12:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:00 +0800
X-Gm-Features: Aa3M54pkO_FXAof_XSjOTdRK2rVLeZHwI5s-uXLhlsEWEkOwHzwNgGIR5o0UfCA
Message-ID: <CAEUhbmXqF0xkGBGcwZZcTYm3Q1nqDfRZkK0FuspTA5Hu1y_GKw@mail.gmail.com>
Subject: Re: [PATCH 3/7] hw/i2c/imx_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> imx_i2c_reset_hold().
>
> Move the reset logic into imx_i2c_do_reset() so the soft-reset register
> path does not call the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/imx_i2c.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

