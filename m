Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A238606A6B1
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CmByq1K5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5i0-0006Ja-H1; Thu, 03 Dec 2026 07:14:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ5hz-0006JG-31
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:14:43 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ5hx-0003TU-GJ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:14:42 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b51871c5c4so6498277b3.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300080; cv=none;
 d=google.com; s=arc-20260327;
 b=le6EtmrTJwM8NCfqu+BTsRp5SIujWW3VtUwp/kNqDzzNV8Jo5mq+Aly9uh9bEdIESL
 5yu3YVSRuZ2ZUjA9p/c6iZnf9pV6xFCsLRESfCF8iPaoDoWt1M1jgOr/avTQ6yN3AxaF
 OZaS8UDLa//P83msZ84oQsbgwsfn1Jd6zEBQIDkjKoIUmKLXVQai73+Ayyrwxo0qAbJ4
 3NPJHm1ac3c34WRiA772Ne3yguWIsCe0pX2H8KIvX9ON+mWrioAkFgEnK/AgkOJeUTHu
 YJlEx3+pyezTsU+3iaHppnDZrP5XXWB4xHtGRZ5tYwbRZ5Tg9JWAZ8Lfuw/9sDTOappq
 WVnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 fh=Vmk34ijvXFxuefWnTDUB9H8Z4n4QoDGt7Mgd9ati1kY=;
 b=Gj9EL11fpDFzpmXTIqttYSeyjuWES3PkuT0oPZJYty1E9G7SWo3Yii01yGJsE/PVy1
 OXGFsMcbPRE78tnJuBRi9EQr/+BUKWllMFA7yDEf5/VVcWeQkJCwQ2oCW4OvwmIOCz3e
 cLe5i8MzyFXyWIRHSsfdATGj+Rggms3xZS+54uTUkTIdF/NjzW7MPqVVk5QyoieL0mH2
 2DIVPC5SETYnO60SARhKpRy6FqTx+3Mhk4M/rvpeKAP9EWi2qjaqVQ4lMdOqrklyduht
 Ox+ZjskxXdUq4vNgPKKjshpxGuA/RPInxpMi1itBRjD6OpIZCV9bhqCGeqpc5eMSzn/Z
 VPBQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796300080; x=1796904880; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 b=CmByq1K5Um9b+C1wL97Ie4h7M2fB1Il39zEcYZdKu3+uPS7fv86wBVf57znE2PJ8Oz
 o7lxfT/WraK5R+mUbAakrc0SW7BOqPhI4Egp97v0fjRC3Grztb7hJh1XPFPlgmIeLynJ
 sz/zGFSNmN+FmgE7mfVccRERTl+Cpg1CBbCErZkYTEZp2fIbB32+5458gWYXzfhm/yjP
 093fw6+Mi1rOt4Kfc9LOYeRaqTgW8lFNvEa/CJIY6nbMldC/UQTd8XpB3c/yOunJFiGP
 NK9xo1R3Bcmnfzko5ATdjyV94j2AgZiirtD3o35/7teVH+Kdcw51eUWN7DBY6A4WKVkY
 RmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796300080; x=1796904880;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 b=JfetTBiWuDEGzctcPdyVoNNcqD/TKHDz1we+9/FT9uLUWD7xVG0qHrs2roEIpzgeaE
 PaNTI56P/lnMNDx7m2J3TgvlyDKVn4hpELiALhktLo5VF+T5RjR4abXhnJVnQTTg0X4T
 VhDVJBvalgVIApaLRfG/wryeGIhFzrenyTJ6VBY5Kh2qzSO3X3R1dJreV4QZ1HWAYh27
 6j3XMLj2Upf+QPIIeZInzYK3xgB5jIfxJeyQjC6mW4x9ynl8p+m/JZtDfPXxP/8HjUmn
 kbJg2wt85j+KL+y2cDAtkm6ZDHUVbB/SNHxIKz+OgGDlOK+4ZphM3ct4V4tWmmI/XnGV
 UOGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhBsqM+cwWh7mDJviqwa47rB72CPb9KjjfiJGqeuirVbY/8Ee5M0mfwihNY//LtBHAWV5j42VrJb94@nongnu.org
X-Gm-Message-State: APuU4Z/RGxvUlgLKbRe30AvYM1GTFfJWrqbVLrsWC7nXGbdVSjuZCoUY
 OPQVrszxj1F/woPdz3hxhUvSIuO8DHJbFvozPT+zjNG2+g1neM53wFyS5O+0lQaPmBunoAEpazq
 B4w2St5VTUhF1YBtZBENe4MaliFfTgu1UeS9ZrudVSA==
X-Gm-Gg: AZFdTZe20T03AEpFEBkNTx5hT5RfNNHsvZ8UqQdiLr4x21J8Aa4B8wDo2xF7AOlsBzm
 ofrdt3deef8BAFaUTabnM9PCINn02STFqOsjyWuCllw7EuffMOMu5RqaA9MxW+jAPmywfTz5y0d
 KoNSnb0psLY8+S+ne6M6ZmKXpZnPkK9VZqgp32zlE8g6cygRCpO4S49aXgPPOkb6nOXMf1J84/C
 lwj9SIlYZtCeCuAaH7/bI+kNFdojkjy4ZGx2B5zpMDZrpdnkt8L0X2B37KTwvHSrB5Cpbms3TxW
 TQNAxI4R3SFsHDzssj/o9hLlY5CbC1obovX3RyU4YJ9+Pj+QSQ3qwjNl0rKtM8zFmTYQvZM5xo4
 tUolrG8aNMnPxumoyZdlHgg3ObHs8DY9x2A/3lBzGdMnQQFlIS7t4Lq3kg1D4Wm/Vtu7rdhr7oD
 Fl4YU1oSvjBa9ZaNHQJIUl
X-Received: by 2002:a05:690c:78b:b0:8b3:8d86:3ecb with SMTP id
 00721157ae682-8b5f5ca7a18mr11098497b3.30.1796300079984; Thu, 03 Dec 2026
 04:14:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-8-peter.maydell@linaro.org>
 <tpgxgl.2h5cgo3e2q8r4@linaro.org>
In-Reply-To: <tpgxgl.2h5cgo3e2q8r4@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 3 Dec 2026 12:14:27 +0000
X-Gm-Features: Aa3M54oJW3neZJHHrJxsmkXpN2DomM2j8d7RD5uga4_Cilogw0jxeg3RcHMkUaI
Message-ID: <CAFEAcA-a0rnGvhUy6_42wvaiLZovG11kO66FbJ2A8fyD4_SU4Q@mail.gmail.com>
Subject: Re: [PATCH v2 07/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_DVIR<n>_EL2
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 12:02, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
> >Implement ICH_PPI_DVIR<n>_EL2, which is the register that controls
> >whether pending physical PPIs are directly injected as virtual PPIs
> >to the virtual interrupt domain.
> >
> >Bits in this register are RAZ/WI from EL1 and EL2 if the PPI is
> >not assigned to the current interrupt domain, but since we don't
> >yet implement EL3 GICv5 support yet all PPIs are always assigned
> >to the current interrupt domain.
>
> I doubt you will forget, but maybe just in case you could add read fn
> stubs for the RAZ case check to go in when this needs to be implemented.

I think the todo comment is sufficient in this case:

> >+    /*
> >+     * Note that DVIR bits RAZ/WI when the PPI isn't assigned to the
> >+     * current domain, so we will need to mask them when we implement
> >+     * EL3 support and ICC_PPI_DOMAINR<n>_EL3
> >+     */

The "bits RAZ/WI for PPIs not assigned to current interrupt domain" will
apply to most of the PPI registers (ICC_PPI_ENABLER*, ICC_PPI_CACTIVER*,
etc, which all have per-PPI bits), so when I implement the EL3
handling I'll fix them all at once.

thanks
-- PMM

