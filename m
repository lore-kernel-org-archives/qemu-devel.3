Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8952606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ud9G/rS9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeW2P-000576-KZ; Fri, 18 Dec 2026 06:22:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeW2O-00056U-2y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:22:12 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeW2M-0000C0-Du
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:22:11 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-680b9ae988fso1778893d50.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:22:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592929; cv=none;
 d=google.com; s=arc-20260327;
 b=Ug3ieKP0b47qZ6C5kF8qc4cq+2PplAscAbjKwwQIyxPM4ZKglW5Cr6XaxP/wQr6JNH
 5b/+2xND9WkKnRJbINzIVewcZZVkc71eHPO1Yv585Gm5B3G49wXZ9fb1wLCq5+VOKW64
 ieWDlD7ElAR1ttxdEvxJ2lbeH7gnFahk5Ky6F9LhAYI2c9iizQZziCwyrJ3qCtifVe5T
 xJ0gNCFbCzsNhBgvKz/EaNxrtjwzHAG07BLdHRSnNLDLCSg2KnYrrwlSdsTh4ZI+WORz
 j/4i5F3LXpyh2tKD7OUCPhs2b/J0zAFyX4sMO2EcUIK06EutkuZNsusDZhht5Y6Vaw/Q
 VDWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=BhQ1AfKe6+q+JIQmYzoFz025/G5VN0+YNboF5eHwwUKlwQn18MoQc/34NJy27aK/y2
 c9Rks3L7kVcLLcWi1xtRtth2QqYWe5HDC/r9IR8V7NIUqAevLSdrq+YUHaI5uNiZGoU6
 TWI6vwSwGv7GGsXIe7bcAMb+LWRtygBoW8nhnc7+v23ilfYPdg2Nzy/3CtcIRlcDuVke
 /PN1CZAYrcNtFuE8CTMJAz+apq2mXt1kwj3cX+cXAEskTXBmRhyELzF9VE5oDPcVjCnW
 OLh6JUq0YJaOwPmeqspYRNO03fE4Sn1M2JegQfHaI+VA+SWJmii0GvqaxBmtMkXSVW5D
 CIzg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592929; x=1798197729; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 b=Ud9G/rS9KXjshNQnu+exuzZG9uGbDR7dJ1jdQw5kQWUydkgOsIDVinubH6KbzcSTFL
 70J8CosqCtKdcjF9UnVmKDWT47fPpsQdLDIO7UtMRF2sP58cCpZ9M0bprmM52TodHVtx
 isdW/4+FDLxLRjFbcitgeEyiOQJJGYBXp8W5CQg+N+likogVrBADqrTPnjznePBSiRyr
 CGVQj5OnvmXwIRSAQwJ+hKLlYr0HH54RKURL6jbA1G2dE2wv2QHEbFM2idwpHw6oLrd7
 u/0HyVAz5+uccuQj11m5UkF0rNR+oFQLSBI0Z70+RkWKHEh0gr/YOAbZFHUD575jxZb+
 SQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592929; x=1798197729;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 b=VV4JbKnZ90+0Ir6mSuolh/TYQh0iwiqkd88YJwTuQRRbrFI44tmXJ5Rc63n1TZqCcv
 49CUFTe+XErSnQqzo3vWUIONMDyQxmFue+CoROROy9TOVw0VZA6TQKTsp4J9Xr9vN2oS
 FcAPK41HGsNs50xcfGT1rxop2ym9Ix4wu4EgWFMa3JFfdrJGuvg3RBxYcBSdWFwCsMTN
 TtwXF1BUO7scuPeo0f3xo1xe+654CmUnEtyljnYNkxu7pkbpSUOxba9HML4fmK30OLCT
 Vdlyc09nDR36SbO54BFF1pN9Nk4OaLiLhRQvRURBe4TmptUznF7kdYU4k9c7ohTmP9k9
 YfkA==
X-Gm-Message-State: AB4q+uFXWZ88UbyCMDYbXB7BCSvw30zImmuOXJ2QHo7yBP5VEz8ojyhG
 xqh24u/djNCPE3qDkh2D1DxHCQ8058ZwuMUWC267uFXvPzE0bmScEZaP/46bsolB15lf/lyXvd2
 J4IbHUDHEkAgCD/D90Lqmu5wRQwbJ1lUWyBKrg5a8hQ==
X-Gm-Gg: AZFdTZc/MMWoMd0HAJPk3PIwmpuHZyGlB2j/PCyax2XplbO8wg1kzQsV9vBX3Agky8e
 todClplpk2iUnvLSdZgzOSzAPOHqoeEkHh1BjOF3xWyQZPAECr1Sitq6F3Np1KuhQZLwVNBHFet
 aPm8+x7Wo+mwNZ+qDOE8zlaE1S/HiH/yLrAvgeRqKD/NJnV2tPkXpT/69FeDyIaCAijXP86qE6X
 1eiVxSZi2/9ymzhNxDTM3cero20tiE2sDbHFgB5UrGDq5jBzeGxTfJ5t//VJbvsAvxDch8CfNj7
 9jlLCHmG/xQ+BCwXwHm2hqElojPiqb9Ccu0iBzjfQuP+71TS63ja16ikrZI/lk2NLSPk9H/9eDy
 GSijDmjzC96E/ic9QPs6rwDL+d7x3+YYoR8t8c8IzWT3KO5BBaLbqQWq3gDFJDCK7GeGBNZ6QOz
 EVFUqguTQ3UGv/CX4K2z0077YjAIFMv3whK/86iGYx8Gs=
X-Received: by 2002:a05:690e:11cb:b0:676:8cc2:bee5 with SMTP id
 956f58d0204a3-680bd5ce8a0mr1883721d50.85.1797592928552; Fri, 18 Dec 2026
 03:22:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163247.393488-1-boxzxd@gmail.com>
In-Reply-To: <20261217163247.393488-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:21:56 +0000
X-Gm-Features: Aa3M54pt_lQCccNliuG1XPNPsKkNZCezC3bqdLPizLEyBnQXnW3Hp6APQFhAXuQ
Message-ID: <CAFEAcA89_MKqXBi1vo8-Va7OzFG3tAcA+9ztyOft6Gj59ATeKA@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gicv3: Don't let NS Group 1 NMI override
 higher-priority Secure interrupts
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When Two Security States are enabled (GICD_CTLR.DS == 0), a Non-secure
> Group 1 NMI has an effective priority of 0x80, which is lower priority
> than Secure Group 0 and Secure Group 1 interrupts with priority in
> 0x00..0x7f.
>
> Previously, icc_highest_active_prio() and icc_highest_active_group()
> returned early as soon as ICC_AP1R_EL1_NMI was set in GICV3_G1NS. If a
> Secure interrupt in 0x00..0x7f preempted an active Non-secure Group 1
> NMI, icc_highest_active_prio() wrongly reported 0x80 (breaking
> ICC_RPR_EL1 and preemption checks) and icc_highest_active_group()
> wrongly returned GICV3_G1NS (causing Secure EOI writes to be ignored
> or to drop the wrong active interrupt).
>
> In both functions, when GICD_CTLR.DS == 0 and a Non-secure Group 1 NMI
> is active, continue scanning the APR registers so any active Secure
> interrupt with priority < 0x80 takes precedence over the 0x80 NMI,
> while keeping the NMI higher priority than non-NMI interrupts at
> priority >= 0x80 (including ties at 0x80).
>
> Fixes: 28cca59c469b ("hw/intc/arm_gicv3: Add NMI handling CPU interface registers")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM

