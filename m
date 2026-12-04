Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342DC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n1UDAssR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPjc-0006Ia-7U; Fri, 04 Dec 2026 04:37:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPjR-0006Ho-Iw
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:37:34 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPjO-0000ou-Je
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:37:33 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so727449d50.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 01:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796377047; cv=none;
 d=google.com; s=arc-20260327;
 b=NVlKnArM+1RlaMtkOMJhdDlRSeG1wu+uAdyV/atxO37SiXtu7M4FH7uy7+CcFtHUiy
 atGYijhXeGWwmzQeO2Lufwn5a1fSnQvD9I/aOapPPbskjv6k/wdB34hURVMXoiV/Iw1U
 W5qiIObal6YMa0TT+JpOd0ZUgTJKj31eMyiJjtqIDxeA1Mcjch3wxkEyXlLV1ZYqqiZo
 qb+suwxXfpto0SRgC5htDPnHc9EehB7sPX6G5SAgD+4yC0c8yBvnUJztWN5TCkwG17HK
 sNC++KcJwqzYOhHorbGkQ5hDvfMrADyyKCaLCpy5/wC+2A1JiCtFJ8lb6p2q4Tcor9Lw
 /CCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 fh=8w6r/demFpSLheg2/e3+q4n5XpgEjssbZa5Oj3nquYs=;
 b=q50zuKyaP3B4m0QZEbRuWCM95f90xKdYn9E1HsSG/HRbB8YdlGfGlN7z4LbgOtGXyC
 gh5RcoFgl5pZ1gIZ9orOxtffZ0juTRRYoX1tOp7cBGaZvhJT/xmks8cROr59JDtjvY43
 X46O3SQSOsc6vO7Z51cvNSaG/ZDvXICufYUfkpe+M4ImT2ZJlbfyT4uuEIKj6ZlAJe1h
 sOMMsLb3y0TKEZ1XLMJj0X+nYpXLLO9XiWcZuTA3RWJadG8wNmbnjw/uVb+34NEQw90b
 FTdIWH+wZybvC/nCyVYXqNnTEDjgRwa5QhEkHYAHKD1zKH6kXe6Pd/1c7AZtdmAAVHN9
 YNrA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796377047; x=1796981847; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 b=n1UDAssRoY/3pNNzeMNsgV/nvnW3Djbm8v4m3GEuePZx0X0SQDxHb0qSAt2eoH7qI1
 quF89rg/+TIyb4wf+noCWLavmGuHilNY/Q8XtFE/UezOx3ID3AemL+lSJxvOv6JkrzyJ
 KpEsV3d5O2fIPblMSb4CuEUtTKO+oJ4T6Uvt4Ctg/OTHTP38+uc5L5QlSYbQ9PsDQv4H
 Pod8c3HBL1y7x/3JLTCN/eEZOGUHGe6yuTzwQT0N7avGVfwN4Fe7SWLrjoMRvg/XyZr2
 5Tl3/tMOaFAqRjYRXxopUZ9HIPJ227DaIpDRk86aaDPNqYiWk2DEs9NcS4xmka5h/IQI
 ScBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796377047; x=1796981847;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 b=H5Df5z/EY8AyfkmrXC7rgQPXcL7SNhhHDzM0VzdmR4d40QCHA09pGMe4AjgkBuZs9j
 wK2/JnN+b2idi4SPlKn/FIrGwohRIXQWefg6I2vSk4W4813A5G8e7Xj9u7IJctLI1Y6U
 5LQcHrvwtLTzKbDtfEK8fEMUyzgiI3HkeaMzdgaHSGyF3uyClI6i4cnAepiFqCtMRqXJ
 Zbgeys7VwXdN2uOyN5DAEyNgZW0G0BbBSa2Lr5YrbflzvKFBvpU9SZpE7CdNZwwvjW75
 JE90/rXld+qjTrf1M9eZIjrs1x8dLZF/NP9FB4a0McQRylAOyexVH1UeQo/EHMIMnUSu
 sLiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhq42MzJK83XL8Tf/AetCEbl4cAcjbAv5jF5U/A2IxBTaZS5mlJ1YxgS/YedzG5C3g43WINAz1EYhZ@nongnu.org
X-Gm-Message-State: AB4q+uEnA9ZfAKMElHW0b/0H2p+nYM6++/yQK3FGtG71iAkgTxJNAxLI
 kWB/ts5NZE7VcFGUtc7G/DfAV66vzry+lsuCp123BJyaPJMPliQizBK5ZCQE04yjbcRgF0sMkcy
 +Q5u78IZsn4eoCHwWUDXPzPaiAZ12zrZrc7xKmJywaw==
X-Gm-Gg: AZFdTZdsKajCipfKZrIF0sNO5RUDiFCRFWoJItCefMHY6/0NWVU5cuY+aFCbUbldT3z
 6slgcPHPjLvOBpv/gKPGr0BeBvv8jcZArni96QIqwHBVlXTYpMPdebtDORz3tp/yj5wcfVqDUsx
 yZxS/8xDWZxoliFyKDSy5m7wv4B8eKWwCSaDzypPl9JpJxEp5ASbcb9a7XPRrXUpkHKpVuEWHll
 8rezJLAf5sSY/RCJormxpH71tuD3xm3v0qhvHdZeZyZgHgJ8cUR4f27iyWWKO+W5uxMl9KyNb6j
 CewweyIxo3P6+qIQH7Ile8Xr5OQPrpXV74UZY7SBj/2XykfEyjtnKaJd2UqY/q0qwd6Qki70vjr
 1QYo5iZwkspa9+5hSkhgCWRPrEvwWl9MBuYI41ramRmzN7L2zqX8pKbHOxc8Lvzqw6xTibH5Tl6
 K6zjXmnURtUegKulOEr4Bo
X-Received: by 2002:a05:690c:6d08:b0:8b1:3707:86a7 with SMTP id
 00721157ae682-8b660d7e35emr7722507b3.83.1796377047633; Fri, 04 Dec 2026
 01:37:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-28-peter.maydell@linaro.org>
 <tpigkg.349nt7rj43p29@linaro.org>
In-Reply-To: <tpigkg.349nt7rj43p29@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 09:37:16 +0000
X-Gm-Features: Aa3M54p2BTypGtqOugjTMRUyRAAfxAqwgz-cJB-aCS4bhIt6RHxwmIxo7JvkqH8
Message-ID: <CAFEAcA_aBOmSiTY1KHRuz+kLKVYSO70XZDKiv=y5KgqmSCWAnQ@mail.gmail.com>
Subject: Re: [PATCH v2 27/77] target/arm: GICv5 cpuif: ask the GIC for the
 virtual HPPI
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb131.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 07:53, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
> >Now that we have an implementation of ICH_CONTEXTR_EL2 and the API to
> >the IRS provides a way to query the virtual HPPI candidate, we can
> >fix the TODO remark in gic_virt_hppi() by making the cpuif ask the
> >IRS for its virtual HPPI candidate.
> >
> >Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> >---
> > target/arm/tcg/gicv5-cpuif.c | 27 +++++++++++++++++++++------
> > 1 file changed, 21 insertions(+), 6 deletions(-)
> >
> >diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
> >index e862afa966f..6d90f3133c9 100644
> >--- a/target/arm/tcg/gicv5-cpuif.c
> >+++ b/target/arm/tcg/gicv5-cpuif.c
> >@@ -214,6 +214,19 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
> >     return best;
> > }
> >
> >+static bool gic_get_irs_virt_hppi(CPUARMState *env)
> >+{
> >+    /*
> >+     * Return true if we should ask the IRS for its candidate virtual
> >+     * HPPI. We do this only if we have a resident VPE and are not
> >+     * ignoring IRS candidate HPPIs because of IRICHPPIDIS.
> >+     */
>
> You could move the doc comment above the function instead of in the
> body.

This is part of a personal style quirk I have, where for
file-local functions I put the "what does this do" comment
inside the function, and as an informal description.
Functions with a wider scope get doc-comment-format comments
with their prototype. You'll find a lot of this style all
over the Arm parts of QEMU by now :-)

thanks
-- PMM

