Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5422606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m2702gpt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQa0-0006zC-1f; Tue, 15 Dec 2026 06:20:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQZy-0006yT-7z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:20:22 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQZw-0002FB-Dz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:20:21 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so264036a91.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797333618; x=1797938418; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1tm4gA1JrMuN72gD31nKLpYX5gSxX1W0HcJPgHqLpAU=;
 b=m2702gptarymH9R3Bzjvxhm8XBgMLvIvC1mDSXU5tys68hG+8jKLrlH1/jSsd/YFRe
 MD1Vl0k8GttTAc0NUEEWcHUSNDWifrSDJaqH6JcFoZzT0IUCpg6AgqdbSrcEk+xch1ss
 MuJUJLZKzLdOmcT1t/qZqH9dBB8djaPX0OxFZ9+NksgJ7TFXswNLAAyVgDHdTc7ITgMP
 dGedPUmCNJix/GW0ZGB5eAQ+WWZSVPMM6wgFZjVgbae2mQnvWh08PLZ4bjB0bfZ4ZjI8
 etEOy4Oqku0/Z20Un4Z9/NMFMAuy0nWBdc/1vwmYrneVB2myjDdjfklJ8Enrfy41IHQd
 J1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333618; x=1797938418;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1tm4gA1JrMuN72gD31nKLpYX5gSxX1W0HcJPgHqLpAU=;
 b=gwe5aKc7DDfGeUv3rjwJgPKonccXa6aC2kHC9EY5dwSMsmS+dveGDf+PSeFTRgv4Rc
 wsPCR14NU5VHbq3smIFY9wmSxMgV80CPY2+qL95PavFzoW/VXOiu8O0K6/H5Ckfi/Ss+
 +r52ln7j4KA9bKqcTgc1DQvt5NrnYo2hNDhH8XZR5RgWxkGUv9G9mbfVnqqke7wtJLM7
 f/cgntrhCq/kkf+m9sIJQOf+roB87xTr0pEJTAwP31Yots9zAy9nDQi+9TOh70IVtv3l
 jNDKCyWbGEtVnprDxIiBA7yBfRFdOswkyhww4FTuw5g5MzSHfqBLzC59pbl80U9iGGrD
 +cJg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpxjqwUlZ2fldFhUrB7JL0j9SIGb5l1FeqKDOlm8aYNwciU6W/aKvI8/cPWPaQMOPJhs7jnoluG0qO@nongnu.org
X-Gm-Message-State: AB4q+uFTM6J9pdyMcrfu0cVDAGc5kevxn0RF/tcfpEV3iDqRZ5N1U5G7
 m6hUXCi/795docWfurFVeoM+fqtY9zb/fdx5FirV60le3EwRyadw6227zCVjocTMLlQ=
X-Gm-Gg: AZFdTZdamYLAyerJMrGh+JruR/bvIweJqKlzmJc0AuLSwhm6naMZirOKiIUFO+mmzYB
 72tOIleZYgfiyYrODKe0SGlJQ2ATC2/hF4RsLlBHe/MSMPXQ74S2Y5OH+kZLkVuGKk4ismNSfHy
 i1Ln72TDM4i0QtGczRzMJsjRYbnlyXAul2k1DgspSrPRn0CBbZkMMIHj94koKM1CCW9/naYF+oE
 FSazNwBP7Bs7Z0b0hfF2bh5xUV/pKg58OatdpirfqLp+1BiQgqtldJ0Ep00SerXkNjtIO67U7tg
 yFyoIq1inq8w5zrUPhEC6Gbq86yE6s8fKFP70zcHXEHkXclmnQZKFlSiwtG5H1qb0crcR+kUhKv
 s7Io653ky1W+hmxlzV2QrroOtt1Hr757zTHzno8KX/r5DwKjE3/592Q1EmjgyC1yCl7heY2rjIh
 8rVqhBmpxix8IuGENUA3lmdydAQdgQvgFMg9WUW12GYU3xQxNrwihK8gNveg/oSpN8y3VIPNODe
 m3nA4aFB6isVy0aw0Tbhd6gzwYhPQVcJUJkmhwSwTDZFXjzsav48nGAWnJCnwejjK/h3/H5/z/e
 5kXR60Iq6wO3OpfaoydAknT6eRyeCVCcsRBNUcA34D90qe/IT2OdR2FUrg/UGmyznlyH8Pp+
X-Received: by 2002:a17:90b:540f:b0:3b4:a923:a4e1 with SMTP id
 98e67ed59e1d1-3b9314d8a00mr1525520a91.54.1797333617885; 
 Tue, 15 Dec 2026 03:20:17 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm1817024b3a.10.2026.12.15.03.20.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:20:17 -0800 (PST)
Message-ID: <c0295596-3be5-4a7a-be38-4b3f652fec2a@linaro.org>
Date: Tue, 15 Dec 2026 22:20:12 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 6/9] target/alpha: Do not leak softfloat flags from the
 VAX helpers
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-6-01a5c85b22b9@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-6-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1031.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:36, Matt Turner wrote:
> The VAX helpers use the same float_status as the IEEE helpers but never
> look at the exception flags or clear them. The IEEE helpers do not clear
> the flags before an operation either: they rely on the previous IEEE
> helper having done so. Whatever a VAX instruction raises is therefore
> reported by the next IEEE instruction as if it had raised it, e.g. a
> MULG that underflows makes a following exact ADDT set FPCR UNF.
> 
> Clear the flags at the end of each VAX helper.
> 
> Signed-off-by: Matt Turner<mattst88@gmail.com>
> ---
>   target/alpha/vax_helper.c | 60 ++++++++++++++++++++++++-----------------------
>   1 file changed, 31 insertions(+), 29 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

