Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24487606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuKvywSK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOE3-0006GO-Qw; Tue, 01 Dec 2026 08:48:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODh-00062j-HS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:48:38 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODg-0006hk-2E
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:48:33 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so13191286d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132911; cv=none;
 d=google.com; s=arc-20260327;
 b=hEO30UcDj52XxmQOlrmFJLp7OTDToKDmZEjMPhpnxMPvsnzdgxgDyGPCucGnN5m99E
 kg1ATv7LiW05530qYGj7yech5ZmTQmRiavulCPNLARUu6z5xr/UKSnB2GcBUDSoRCsEP
 ejkCn8vwkaNPyzdumglXqX14OJ03aGana1xHe8GJbVBvkMjLzeu6VKIYBTHk1uVdRpIg
 ejmLiP1tUcpHe5B6GZVzL/CetzhCDz7fpGxGgo2+nfU58xC98Wmgoo7fPkfY4wTN6vgT
 Uo7bAIvxlTrvrdCbTAYuZNyCas31eHVac9WSK8nYgaVibrNplK1QO4YNGym/gB1L5d7s
 K7yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=WhzS4XXwjbmM2tiFoNNWfpP0M1X+vozbx1IEtk/RwxOwPuPNCdVwE+6wS1PcB1/JFl
 pbZuoi6YH5aQagIy3B2lRhmmq4hqIGKDLQksq5Hfo4n4bUvz6DtsnzrpmIvQCsPrXoWt
 J6z24fDgQrVlv/2SIu3/4GX3EzgeX6TCTydGFwG00pOz8z+HxUiEbxcFOmZyxLOG+Fip
 RHEJhggabZUbnt4bbrnVOngpn8P8841+oOCVXlD6mz+uRU8IK3v5Cs4lPSW+qmOIqKWb
 x97nd2gX41TLaPUhDnryjsv+wjpY4t2Pe9Eb+BfXLnmWBreYFgPyZxd25ZaYiCm9JbDw
 7RBA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132911; x=1796737711; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 b=EuKvywSKDJ+8ymGWm4St/klr3fjij/rYKfMrld3ZLjIrSsnE6/FRfybQS3/XJHhHif
 GBBn5JmPH88EqEWNz6bq5lWqWj++9Go7zl3w2/PGnkAtxQPkggPwqbzYh0go9ZyEmoA0
 vIwxVKACLSihejQkJ9QpPtZ8AOpCfzqsqhHxaf5JZjiUBaB6l7++4gsqmgNHSFqFiZET
 kC2K9XXJMANlMvu+y/lHIzzYBWoBNpdYjHDLXSuv5VscWgPsX6gT/hbOSyTG66DDABOq
 DwNXwDf9YfMVLUwbqYq9a6N7c0m6r6tcngWnBa+hYz1RnPdz091d8CdFR3as7DmFhEIo
 HvrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132911; x=1796737711;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 b=hCEeS2M62shPjsM29ZJEfC5OsGgUqfzJCjYlbZGwsR+X6RnDRhL71OWi15YrHvJQEV
 YYp1BQDPA8UkLYskacf6ql0fYuAqfGxJ2U6dvZgqfqlEzJnqcmW5gGhSjb4CYBUnrtkD
 X48sCy3mAq1cmtb1KU+EQOW36X3M4YDSbLeVdd4m7Q5TmtwYYtk+Af1N2IqvOPdFB28d
 nIDzjMvTifrdEBzdcdl9ll8/CA5+anl23Z+ywPsPUpHpe1oj83darCQqxtiIAq/MqLqX
 imfZjDrYecmEXyEL50GCqhsyZf0qKBadjtkci6shLu6wLjDk/AoSrmo3n5EZGeoMpS6n
 /0Wg==
X-Gm-Message-State: APuU4Z+j8ND6af9jzbuZhTSepkFSko9B7DhnhhlsuEvcg75nuF1rxyyl
 n4GPmqIjwe6iqpyk/sR/IF7+ffX4iamPcshVXwGM7hOG0I59/DXDyBP1m+L/SEdymuCuwqpKBBQ
 F93IBuD+YBRbyhmNxQOMO4rIWaNzqon4=
X-Gm-Gg: AZFdTZfVGaTU3ZmPzIoc1gL085EtsyIuxim8/LFwYKEfnt2uWEXb4I3UXKhwfNThcze
 N7stT6DrEhZ+t9XJisnFRXfGnqaSZEpU+/yYLIPFmYsE0LvF03j53MT8Z0XLAZSpEObPdonSETa
 X+9zXLPWldGEMwTw2/m0u883CsPS2bsxvRIz2KpoNRPEOEyy5hv5Jt9N2VNj06aYVsRRP5e1BUi
 awJ+1JWVtAapp5MMTcX7ktHB4X+WSVmTQC3+8ad1gFNFUtdcIIHr7wW3cTwGuJePD9EJG5TN4ni
 7s0jUuRx+f6Xcac/OC79qhx4ikBy5L/GD4LghZa/bPvvWGj21kUr0oezcJah6wyQWLnOG5Px+bU
 xf9GUW6tWyYms90RSl+EiOjr6syZZjkWppUgoj5v13P2ldxwbdktOgDgXdndb7rWvP6vN
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr17777116d50.95.1796132910979; Tue, 01 Dec 2026
 05:48:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:48:19 +0800
X-Gm-Features: Aa3M54pASNu5I2PnZNa9C6QQJEvvAgAh-LqsI6K7D9McFQYEkJqc8j5h6OA0jCQ
Message-ID: <CAEUhbmXcHvsVqusgmaps90MMQy-9GpbK+UoZu-WDSpU_AP4u+Q@mail.gmail.com>
Subject: Re: [PATCH 04/11] hw/usb/hcd-ohci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ohci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

