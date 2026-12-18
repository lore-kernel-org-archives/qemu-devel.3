Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99FD606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ekppkeTg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWgx-0003oX-Bq; Fri, 18 Dec 2026 07:04:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWgr-0003nu-8w
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:04:01 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWgo-0007jO-Cz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:04:01 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-680b4095e4bso1651036d50.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 04:03:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595434; cv=none;
 d=google.com; s=arc-20260327;
 b=YEHgRV2BTPOJ1z9bagPoQVGhO5EreUhwRVITk5KwAZYSH/p5V6i66KsHeEA4qArayc
 VoQHaGxthpOZqwg/sAyqKBxhuZ0G7j/6w7rSLUQljxz0V6g+GCiPyDGs7bbVWx9daAQG
 ZVgzv9JafB1WrKx820V2SPoqLXhc+0cOhdHK3aTxlzJTSLozAobGelb86G6T50sceLJf
 A3OPMLpK+UrtO8HMaL+USzgz4B/NM2UVjww1YWI/qdC+ijmnSn5Fpt9MF0EFqeM66ECL
 NftkqgPw5Q5to8mR/zx2V8t+qgLT5D9DnrMoZHv5k81LJpw+VcaPfYrO4kQW0JlwHeqs
 Z16A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZOaLF3cq7qiLZj5saGrLN15/P2ru0o+5LB2N5e055T0=;
 fh=pW3w+0O79snuYzG6fGEjEJaWl6HLUqKxiLVxOQgwfn8=;
 b=g97UshKe5QXxHrJ92HVyr5JSYfT/SAZPXOwbJpkOGHNe/8u1Sxffcl8KXvmSiGUYtG
 3jMJgAMzVI9bgtQFK0d6gFq+rFYttr2Xv89vbVR0c4sDf10CE9jBMIXPGYRS6tKcoOrk
 M7jDphXTu/FRcrhZADFDNNZdSZybLI0iAKBxmiXmlTGllUZWhIfGu1w68oBpP9TRsk38
 Cy1rnIK8aNmTA3pPdAJkCVizB+0vwQV5f52mJA8mj+6l87UJIukuIckaO0cz0mhDrcj6
 /Py+WTVjQ+Vtoc+Ml25XSply+aL4EWBRDhoRe7SVbz86ysXHAix4fjBZZT00UJ4vQJhB
 aE4A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797595434; x=1798200234; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZOaLF3cq7qiLZj5saGrLN15/P2ru0o+5LB2N5e055T0=;
 b=ekppkeTg3ygncyoBDqScmekLuB6YFUmgeMbydUu5onijYgENsSJwa1tTqa3BKq2QVO
 o4fQGm+uIPAo8kYga4QTP787O5IUvgKTN7Fq1AGe73hcMOWBGLQH86ZDMdIT/JFzmL9v
 uMYiAB+713ekCHxsbvIJWhNlTavKWIJt7aOPUPpOmoY7O1V82laBIpqFkpDOeEekfKco
 LUf2vUMeC0fZEUNVv2V/9+TiOAPWvtbcnTYA2kH/EDYf8QoGGM0FsBTCdovzoySdrnsM
 fUCKR2lV0bJjUiZqCaPNz6Kqt43mjzE74wokpnWRJ4CH0K9O6sygWcJiCwYQqWvL153Z
 cPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797595434; x=1798200234;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZOaLF3cq7qiLZj5saGrLN15/P2ru0o+5LB2N5e055T0=;
 b=NijeEUi3IoNM+6QV7NVKD5034Lv9+JmZIIZNImZxLrIJA4sAF/MD1fQm4BYvoQCPXn
 /sUU//woD83CNTPUXMuHysJMu9W41oQHkzMT4qML4eJi1FO2ULrCMhOZcK+1kFuPR83I
 tOq0rS9+9fNREU1higNhXdBaoGj35vXpvWwJuMXhlSMJzmxSFtykZIxTKxsipSVB9P9z
 NOI5Eq6XXGJMswrNVroDC3W7pKxKtP7iCTLZ+FiFtvpLOsoaAbHcEt2BNWO18n4M8xqe
 fzoYsbfmcJd+M8FrLDiOCqVdPQx9IT5XDF8FTPpH/aew2Zb8c2x8KICCu2GfEq+yc98M
 ay4Q==
X-Gm-Message-State: AB4q+uH1OOUB7vEo8Zt7dCK1O8uxElVxkbr8dAv2sRv2S8j0U36oe+JN
 PsPJlsdX1pcakesGLDybEQENgP7TjEt1kw1wN3oxwhapmXKlCAvKix8w7nPGBj66t7uqQghTtC/
 yKQKTIvggo7bior0lPKuxWtEFP2w/A0wmFo2e32gfdw==
X-Gm-Gg: AZFdTZcKHJ1IO/uN0CuTAuFgZJB9LlYGzMgDg5BCG9Uglg+AsKzz3rPpkOXVMZ4GDAx
 dSPZsRbEfveeGO6M+LGW/07vUtNtoYUEbUZ6lAtKbJWYl2OGBJaoxPx4WMCZwMLG8xVVf4dBJCZ
 vYBG7191L4at4asI+Ju6r2VhYEU+VXAySNKFqfetFxfWIKlG/ztkUs2Gh0OfU7F5BrXLXP/fi65
 kRw2E1FqSm+hZlsRsIDy8CJxGeA6jyH8pGGySsJh30gsFFDANCBfNH0E8LRaqdh/wE7Zcn6nxtb
 M5012xAA1E0HGHP8ZSeMgzXjDxkBi5KP8BuipSuG+Zt9X5XOYcNywmSZVzGUdTzMJMiPKCkE6Xd
 Uvgw25Lb6N1WvbORu/PIuhnJ67UcD4ni9Olxoc8BzEekitFX8WnfF28xSFISXrojUNBw/wJa0iw
 0E509q3369jheH7bOfBGXucP9/cAAeV+edwJxLmMh8GnpzryazG/+Tvj+m12cj8KA=
X-Received: by 2002:a05:690e:4790:10b0:680:a86a:d9ee with SMTP id
 956f58d0204a3-680bd376701mr1605666d50.14.1797595433988; Fri, 18 Dec 2026
 04:03:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-8-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-8-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 12:03:42 +0000
X-Gm-Features: Aa3M54q-IIbDh2eP1M3FGNML5lzbpVm4vkGH4MI5UPxmUnC_EE-IyS0AOXpOfbI
Message-ID: <CAFEAcA_uU3vc6q8m=pdKXLLbG5xVdd6gMW2kf7kNXR9p=miSoA@mail.gmail.com>
Subject: Re: [PATCH 07/27] rust: declare hpet and pl011 devices as secure
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> If enabling rust, the C impls of hpet and pl011 are replaced
> by the rust impls. For secure machines, qom-test passes
> "-compat insecure-input=3Dcrash".
>
> Since the arm secure 'virt' machine uses pl011 and the pc/q35
> machines use hpet, qom-test will crash if rust is enabled and
> the hpet/pl011 are not declared secure.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Are we doing this only to prevent qom-test from spuriously
failing, or are we doing it because we want to provide the
CVE/security-policy guarantees also for these Rust devices and
by extension the still-nominally-experimental Rust QEMU support?

I'm in favour of the latter, but I think the commit message here
could be clearer about what the intent is.

(I also think 2027 should probably be the year that we push
to "enable rust by default" and set a timeline for dropping
the C impls of the devices where we currently have parallel
impls in both languages, so I see "mark these as 'secure' as
part of the pathway towards that.)

thanks
-- PMM

