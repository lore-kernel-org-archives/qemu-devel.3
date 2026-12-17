Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68C8606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QJxx3nvL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8o4-0006sj-Q3; Thu, 17 Dec 2026 05:33:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8o3-0006pd-4r
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:33:51 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8o1-0008T8-Lw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:33:50 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-6806ed4e83aso501657d50.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503628; cv=none;
 d=google.com; s=arc-20260327;
 b=KN9Du2YisnA5MPRDQm1F6S0yHCHHzXVZQe0hOu1ceUcVrZOewfWPX/VI8DXq0DoR0V
 d2VDE7NfMPL4IztKqRCaBTeoCSQO5QYtA/T0sST+vyadT06orWzvh1sUeByarVsLiREm
 61F+gDSLfPGDUid5ln1KHyE1SqrwJnAVJiVG/CKBaOWgut73PK80w76gWbJ347qaAjOc
 HLHlgVi704uxDTO7FyHWohQxFRLHFVD2/RXUU9TIvJZymjPm1Ef3aJ9ltvFnbd0APT2A
 peAXg8Kz7EeC25xNdargratbZqUPGO11yPiVe19zSSM+6bPrOoP7zHGwFE79b7NFhN2R
 eb3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 fh=vU/GtiC/fjMQF3u8iaK5a1fIgYTbYdI62AgLaOL6Qxs=;
 b=pxQnxZ0beUik717D2fiSpJaSYK6PM5RzcHnDwzAZL1+wfvBDa8iGcOIxt/kDjrUIKW
 VR9bxIV1Sab2tN4vwIH3iSwnUUsjRoLtI4M2Gbmd5BW0txZDvUzaAURo0xxv7jDfKN/L
 GD6uRL04zfq/+g8B48AeOev9ohwMtO8dkQ/NkoY3uAXcUfJI5Zcg7kcF+zn3Kj4TR5Px
 Iz5NYmtpHP0zILr7DCtWWA2i6JODzZzIvoVPVioKAE8Goc6Sor/0ctprDzxhHWPEf1f0
 yz+nhZgabMu0YuUesHyppvY2lY7HHgRo7kzU2kuwU5XWkHKJvY1p1xfAuFiSbu46nIss
 bH2g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503628; x=1798108428; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 b=QJxx3nvLobm8twYwVdnfhWIIVCmvzfwEph3XoHAmOTEE5VWqWXdfxs0gA0bafjDhAh
 TWHKiXA2zChMeZoAYGi11AKbspLC80DkVjYU/iZQR0qEcAN7N4e3F/wdEzx0M6Gn++TY
 c0t27OxcuXTeixkJ2fBRYSxGon7KtqfDP45OlE8b89ZTgSmi9rpgIR9HsCFLQtchFwIQ
 a94op+o60RcB5bFqpXfoF0q9jk4AeKStrtgH1+VRjxBoZcuJj7Z1uPqhn7/r4wvJflL3
 MScLPfD6ROE9heDAvoxSeDJdgj3CBmw8Comv2SHyWbKcaFM8eeZ/LuV82YpHpKyP5K9M
 Vq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503628; x=1798108428;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 b=lGZjb+px5r0QeGZWpH5GWbJMZHBd966Y4lHmca6mPbxA0XotNtkqQ3mRmouhK2a0UZ
 2lwh1GKU1vyl4ytsYl/3hE4hBIkRg6wD63lUs5rQ3N6WAebQKAGC4CO2yFkMAIab57+v
 MDEXDshcoYRB/mB2WOnpNthl9jdv37Fot1H82/UqrNgwR7a6vvhincjeNrUKuaPpT6f1
 6hPHDxFjCU+HNPo8T/NgceKd0jKfanHtyI6RbHNpSEqDokDIsUCmzsbQ0Rz0KelObelX
 C0Wd9h52gB/A6OHbMINpCIBfXaykozX8zyYV6wP81YX5TIuqkXndSbagJodzemqBXA+h
 0SDw==
X-Gm-Message-State: AB4q+uE45wrE/nqwtn0KhVcBWPirYv+V6twjO5W3iDOJX0P6m5m9kQQr
 ZcMj6pCpFhw455wYwfzFRRFAECeusf5Bty3GBj7nIY2ftvlPTW9nxJhvEOyt0iaigMR8jEZ+Rof
 0FJ61e6W4B0fjyne/PDIWocqWQqUo4N3q2ZvIvsJqqQ==
X-Gm-Gg: AZFdTZeU0EfUrd+4jLNSVhvDFd0iUppzRRruBcy6YkU0R/Sk3brbMoMk1NWSR2LHxNo
 PKOY8I0IDkp1nyS+Uz9PMj0VtYNT/9ZkiQ7jFXT4iYP6G7W31a3jspIeB+VutzmpuqdQm2UVZsB
 OHX02sJ7zGDvumAM1g7XvUNMcsdelb8Ew6Vov28B++EgNVw7meHyPVyd2fMHquXtW1Spth/6LcZ
 C7UdTlP7JVOZn7bZfR6mvtY9wj0a3gf4bz+fKTXavhajRW/iiaU+uOuQEOFxyQcj26QOziztPFP
 fRN9VUoWwSwHW+J+vCVkBO1P+bdaOpErJlOtwCPZ9aIfr7gfFY10M8VsKQwsbNak1sW2wp4fT/e
 th3rah0kzsFVXgbxd/91XVENlsIiuc5a7DYULB859vtx9XzPZ33ITtxIRNQPyqSo20TBy2MRykM
 3iUe1ZSxesrPS3BFbxt/hgLn1J7tZdHxzgIcBh/PQYrA==
X-Received: by 2002:a05:690e:1593:10b0:67c:2c37:f9ef with SMTP id
 956f58d0204a3-680b503a1a6mr933330d50.41.1797503628319; Thu, 17 Dec 2026
 02:33:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216162950.1100-1-jinvas@126.com>
In-Reply-To: <20261216162950.1100-1-jinvas@126.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 10:33:35 +0000
X-Gm-Features: Aa3M54rMrQJmaf5qLwQT3BWvzVzosP84S2VwwVv5zDRpEhb072HmDPvP_5TfzIM
Message-ID: <CAFEAcA-t-DoFPcWdPCrEFmfTDoeQ5_GBsmKbo0Dr5upi95Sp+g@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Fix out-of-bounds access on LPI EOI
To: Jin Qi <jinvas@126.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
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

You already sent this patch once. Don't resend without saying
what's different.

-- PMM

