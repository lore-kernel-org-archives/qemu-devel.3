Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC71606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZR8RQ9uM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCL1-0004ij-9p; Thu, 17 Dec 2026 09:20:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCKT-0004fz-HZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:19:39 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCKP-0005Y2-CH
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:19:32 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-680b2ca9f8dso691991d50.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517166; cv=none;
 d=google.com; s=arc-20260327;
 b=o0XXE2ZNvlbgMOLmWAt/WkPv3s5GGZljZLJFpmVY4TToIputWRlUpGonXNoReD/kS0
 YLHmI4FvYhoQkaZWU1svnIPDfkEanLNGuX0g9SQNtbBvKXUUqCyGf+76oouclsNsRQoF
 V3kwOxj2j4FMk2Z7wbuRAwbkzh40ovOpSBx6pUvP+XtUVaFtjFCjo2lROzrLnhu6tGA8
 yRwpcX6za48FNjV248CYEQTKxj7Qia6SbO20hxEIbsoKq997hqbKvAybKudlzEK1DWu0
 dN5wZqknXYHosJvfPfSXZtzNWFsWh45wMkE2cGn4XEHkCvjcHSmX9TVEg314uKr3sGOZ
 U/tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0XASL3ixw44LzzRyLjzlos3M2BUdBYSmLD0CTRdzQOg=;
 fh=vU/GtiC/fjMQF3u8iaK5a1fIgYTbYdI62AgLaOL6Qxs=;
 b=qn+SCh8IO4SKL/LESfgi2zIbY2j9M579wiZWljeeWxVGM+uUCgu476PBz7OHF9Lmsh
 uiJBAPi94B1ObL0LBvANf+YZONBWasArOSKIR5G0Z87ctFLneGOmwAnT6nETyG80ObeB
 dPFJMTObp0h5PVHzA6F5Z4Tw2X7e4oID10WGvNLaN2pRYld++AC8BHIwgw/ZfBSpRgAZ
 9ndbLgJ6Q2rf/osSvyMSXLtu5EeQ7nqxGBv6CspsfplN8YXRzimRgITFPt7K/MF5WQiA
 1gzyBx7v4RHZX8Q6dUVmWpppBRT163yuIhQHjOvnfnVUUrIGKWOZTu5jp+cKxA8k5+GJ
 eJMw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797517166; x=1798121966; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0XASL3ixw44LzzRyLjzlos3M2BUdBYSmLD0CTRdzQOg=;
 b=ZR8RQ9uMPtbU2wNXRKKC7SKVqwxYLgibb49uXyd20RFxuzqoOM75ribwGwyvxWEUin
 7+2tfbVTZow/oK44pBRCe4FMlAc/p2j0n74S3+OgYAocVKneksdyDOPRz4eVttCkdc4q
 liVf7HYCmXr0ZBrl7Ox3h/rRxOPSDy5P0B2XYXsNpB2ToD5vYnC1qGcw9zXMKVpR89E8
 BKzZ0ghp5dpaMoSmn3XG1ecH7wGZ84iDKQKkhLJfNy2yD1boY5WarNZD4FuFRs8rb6X/
 0R+tVLQKxBjR6AN/WnhchPOzYqgGL0xZfwo8AZdP9/vxihMj4vC0euKUtGy6cPPUgbm5
 XirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797517166; x=1798121966;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0XASL3ixw44LzzRyLjzlos3M2BUdBYSmLD0CTRdzQOg=;
 b=c0Grhkx3YZ0nJWREHAvc7K2600anbuGnLnG63Hhd2g+GleLd9qBI6Wdt68TUmVWZP2
 BSgZR7lCi0ITSEq3KRbVFZeI6gqdtMJ5As+F8TPbQXnQMzfiD84FvLNomVj+MxbczCN5
 QNy5wGkU8X/q1Y9Q6coC26+HY7C/bMwkuwtWTu0GMeLm5OPEiDW1qj0l1CxY0EXo7OUk
 0Yz9a7O9h0UuAuhjhuTalEIgBkRSHp4uuY/ee5DMzKzm5d9tn+81o6/Sl5AohiP4kN5A
 CYMSJrRSiIed+jSNeWbF/BLe9AcjfcGl1c8KH5npT00oPAO/fmJ6KJwoUVA4JWLTkD9Z
 RmHA==
X-Gm-Message-State: AB4q+uETxC6KjR0aUXD/Bt0RiNYh7Bo3jzSANtpQBl6Ptt9HVUWkXWEg
 /L8BoT2Xrs/x9HWQcsTtcIuBv88ThC5tE3Acx260eJUxxUZ0zG+Hy/6xTffHb1mNE1pIxfKlDCQ
 +4TRcUQy9HJRHZLed75yv/rSHpdy3O6K+j+u0jTQhlw==
X-Gm-Gg: AZFdTZfQzI8exaXmi7Ls4oXIYtv5MT8fRkLIZCkzXk8HakZt0KHwxGgotPgsdpVc+37
 EXUw2VdcwCaeEu7iDffE3wlhRFeIIOUT0vSZfbRV86Hew/4BQCS0dmItV29CqjEY2CMYQtKk3Xg
 CMIFRIKmqoATtBVn026CO7rqmpc9ggqcd96ylIJzwtRsa1HQtgIWfKp8AY3twp24sj9CcBrE/m9
 x3Znd3LP6ZllOeSp89IDvaAsPcHOxQpdHsthneKCURVVN7QPLNi5MKa+mfp+LZtWAQBotm9hBpj
 MyBqEAho/pWwuRH7mHpRROMFO7IMe9qjs86PFy+Bvg7loHarv718s9/Djs+n0+DoJtdmc1Hr0FL
 NfBgj+lcyIIYSwhoUjXnOQWltTnaOa+P/LanEnxFunR291PnRMnS4vwq9qyHfJ13QzfedtYQVaj
 KGXdLBBkaNaNZWg4LVC03X076nPgFCelkK91BErb1w678bQZX+Z7HtF9s0kOT0+dU=
X-Received: by 2002:a05:690e:419a:b0:680:93fb:b1b9 with SMTP id
 956f58d0204a3-680bd495e47mr493424d50.31.1797517166322; Thu, 17 Dec 2026
 06:19:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216162950.1100-1-jinvas@126.com>
In-Reply-To: <20261216162950.1100-1-jinvas@126.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:19:14 +0000
X-Gm-Features: Aa3M54oSXWg_kOGMC8S70et7qyKfeNRNIeDpGWxFg2HGOOFz1ASEQ67j7yorA-A
Message-ID: <CAFEAcA-havx2HHbz68guuWgXUTTVEXnr9xBZef4FUh-xifvNLg@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Fix out-of-bounds access on LPI EOI
To: Jin Qi <jinvas@126.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 16:30, Jin Qi <jinvas@126.com> wrote:
>
> icc_deactivate_irq() treats every irq >= GIC_INTERNAL as an SPI and
> indexes the distributor's per-interrupt arrays with it.  Those arrays
> (gicd_irouter_target, gicd_ipriority and the GICD_ISACTIVER bitmap)
> only cover GICV3_MAXIRQ (1020) interrupts, while an LPI intid is
> >= GICV3_LPI_INTID_START (8192).
>
> Commit 17fb5e36aab ("hw/intc: GICv3 redistributor ITS processing")
> allowed LPI intids through the bounds check in icc_eoir_write(),
> relying on icc_activate_irq() to handle them.  The deactivation path
> has no LPI case: icc_deactivate_irq() passes the LPI intid to
> gicv3_gicd_active_clear() and gicv3_update(), which write and read out
> of bounds and finally dereference a garbage gicd_irouter_target[]
> pointer in gicv3_get_priority(), crashing QEMU with SIGSEGV.
>
> A guest may legitimately write an LPI intid to ICC_EOIR1_EL1, since
> ICC_IAR1_EL1 can return an LPI intid.  Under TCG this happens when
> LPIs are enabled (the virt machine sets has-lpi when it has an ITS).
>
> Add the missing LPI branch to icc_deactivate_irq(): the active state
> of an LPI is not tracked in the distributor's GICD_ISACTIVER bitmap,
> so there is nothing to clear there.  Also guard gicv3_update_noirqset()
> against intids >= GICV3_MAXIRQ as a defensive measure.
>
> Fixes: 17fb5e36aab ("hw/intc: GICv3 redistributor ITS processing")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Jin Qi <jinvas@126.com>
> ---
>  hw/intc/arm_gicv3.c       |  9 +++++++++
>  hw/intc/arm_gicv3_cpuif.c | 13 ++++++++++++-
>  2 files changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/hw/intc/arm_gicv3.c b/hw/intc/arm_gicv3.c
> index e93c1df..d25ebf7 100644
> --- a/hw/intc/arm_gicv3.c
> +++ b/hw/intc/arm_gicv3.c
> @@ -272,6 +272,15 @@ static void gicv3_update_noirqset(GICv3State *s, int start, int len)
>      for (i = start; i < start + len; i++) {
>          GICv3CPUState *cs;
>
> +        if (i >= GICV3_MAXIRQ) {
> +            /*
> +             * Defensive: the distributor's per-interrupt arrays are only
> +             * GICV3_MAXIRQ entries long, so an intid beyond that must
> +             * never be used to index them.
> +             */
> +            break;
> +        }

If this can't happen then assert it. If it can happen then it's
not "defensive". Be less annoyingly verbose in comments.

> +
>          if (i == start || (i & 0x1f) == 0) {
>              /* Calculate the next 32 bits worth of pending status */
>              pend = gicd_int_pending(s, i & ~0x1f);
> diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
> index 02e1e7c..85d2820 100644
> --- a/hw/intc/arm_gicv3_cpuif.c
> +++ b/hw/intc/arm_gicv3_cpuif.c
> @@ -1439,9 +1439,20 @@ static void icc_deactivate_irq(GICv3CPUState *cs, int irq)
>      if (irq < GIC_INTERNAL) {
>          cs->gicr_iactiver0 = deposit32(cs->gicr_iactiver0, irq, 1, 0);
>          gicv3_redist_update(cs);
> -    } else {
> +    } else if (irq < GICV3_LPI_INTID_START) {
>          gicv3_gicd_active_clear(cs->gic, irq);
>          gicv3_update(cs->gic, irq, 1);
> +    } else {
> +        /*
> +         * LPI: the active state of an LPI is not tracked by the
> +         * distributor's GICD_ISACTIVER bitmap (which only covers the
> +         * GIC_INTERNAL interrupts and the SPIs), but by the redistributor's
> +         * LPI pending table, so there is nothing to clear here.
> +         *
> +         * In particular we must not use the LPI intid to index the
> +         * distributor's per-interrupt arrays: those are only GICV3_MAXIRQ
> +         * entries long, and an LPI intid is >= GICV3_LPI_INTID_START.
> +         */
>      }

Don't create an "else" case to write a long essay in a comment.

thanks
-- PMM

