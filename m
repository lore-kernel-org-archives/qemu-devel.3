Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB282606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sAToqdU+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4dA-0008BW-3w; Mon, 30 Nov 2026 11:53:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4d4-0008Ay-LA
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:53:30 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4d2-00009y-Ho
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:53:26 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4c685c751so95243877b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057602; cv=none;
 d=google.com; s=arc-20260327;
 b=rCfizpmQ5hDymvtb12iIXG6JL74xw0/Ws5jck/PaA8pOissvTuBxqQlGtePSfPFXLE
 A9TJFiryipjHYCjZOhbNGXa5bDFdqncZETeX16jESEeZg0ytXSJgC9iIjxXhzubu0HEK
 7vAdbTx14XI66wtsJpyCxyhl8TaC+pUCl6h8Z4hkZxVmsEPS+/riE+xMLq/1HdvC42qf
 49uBl7kGxQdSu1UxUR9jwrmnvIiZ221Vp/uFji1M/Ey8M8G5PIFri1d58Qywcdf6/Xi+
 15DsYSDc9tHYNlRVIJzFJkI2K0EW1vknZPmyVnCxeAmpZLyettEWO5Nwtg+srO/Pitfy
 iG5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 fh=cmrvGz0IiWrl/gInuSXWUDlSbIwVenPBQWAlpUE7yhg=;
 b=mrjGF8BpKGtox2e4P4hxJ7UTb9MRFuOBBJPFLPwkJe9ApimbqF9nBniVhKvNTyYOAp
 uc/knzDZOXMhqP+0hqlyGgJKa9+FpmXekv8H5DSIjmc5g3lGSGMoht1Y5bPhQ68v1jeP
 gtbLsvpLt4ZgemsKbO5cYnJVBADKdP5jfglGyqXpfmHjO4JGqwGlhObp2vz74Qx8N8gU
 Li1OwgAZlmYrq/ktIzATYa1QRbwJD5TiK4VszUO6VVHhLkT1ByAQzhhyQ4hwt8wnRs24
 4b+w2l4W/pL6t9ruSBZeDyGAcI6mCfj4cAXtj9K4H4azAZt//ZkbAkcDZt5nJexwMyIB
 49Pw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057602; x=1796662402; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 b=sAToqdU+YrhT4CeJFemCZFAIPE0SBzEd37LimQkxPMY97wMBIB45ZehlWDpBsq874T
 9hJ2kmQEwr33MDR2cHifD71WjWNQWxT5K+iv4eCkSt76LiHQqvU04+2DzXfjGfHmGmPV
 Im3j8Mxfsq5vYkENHBMocnoeUXaVbtHBGjEBhMHPWchca49UT2OHHMJ7OHE6BgodQ796
 lhoup2WuEno2MVgfin5GDBgMNlv9JFuJ0DHrXHQV59lk3ZUDpBNPNRiY+DmWcPt7lbV8
 ZMbT2zas3GlqGWzX8Otr5Wqnv7Gh8c9bw+9+SiN/sJRJTYs+EKPWMDAyIUgPI3EY1LNm
 XOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057602; x=1796662402;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 b=wJtAO/Em2G5jm6mmCWVtpQQR8ekBoJiTQ7Hq/wKafM0Y4uNPLQHPzffJ0cUdevFUrY
 fyFDwICeOMFn+N0c7Pf/nep888VN0FpUcVzGTnZ4/FpjKgyj/Dz1y+yJCBJ6ICp5sE6T
 PlAdr7Ig91GLYMDyNlyx6UKNQAqfb5s6eAUCg/CVQeH8Eo7VWC0BcAWBJcPCBDHRJTZx
 gsiY7EBUQ30rQbifqT3TbFyOkHduTUaytdI8Hoc9MbFoTI92bkn12qcfah9MFAbdUP4A
 tW2X0mCORgBTw5jOZ4iqM7VeAJhLK6u3xb20cgvMKMwio6CdP2NyBBZR5iDqt8pjVLHQ
 m72g==
X-Forwarded-Encrypted: i=1;
 AL+hErGnQaWj862D6AhEIjciwnE39udvjNWZ+33P33/MnlemGf2vdKROVcKnAHkVLvXh+CtkDuBAB7sWAt5y@nongnu.org
X-Gm-Message-State: APuU4Z/BOBPHUYvkVblp5Fdutfc95/Tp3iZ4Xroq58zKR5lmxi8z1eiy
 nGGiM0dCWZNK2k9bqznHGiC9jrF2AbNO0P+gIl9l6C6KGEQwuOS2mRpFm1D3I/2hWCOeYAa77v7
 3mLfeCbxrrkKJETc/w1LTlX1q7CUiFAacA/zJqPnFjQ==
X-Gm-Gg: AZFdTZeyWDFbwNbG5hXIKY5W2PhMdNFd4+QPOAh7udS6xxiEnzklYBOwwAmn4YaR7mM
 1Q1CYoGVZL6FBb1+wEgMKPSz2s6ny3h483yPbI1uOm7B9kGzNP0smQ347ADZOxk5t2vZ6BJIod3
 5/YXA5lGwl/H8J4td+h6IaqDBlLkkeML3nZph4eqxmLzMxL0d1qg2jgs/wSq4H7xbW+/LULULHF
 9/6TFJtApd25g/DbnanZ8F1kiIDHvp8uXSL6YiqoAznQh7+0u3MuaTXgSHxOmFXY6BJilSegU92
 kXUG4Rc09fUUxrMsQ6HsvGWhziQZW5A0MOehSKFEtLWSQfFV7uGGIoM4p3YILMYsjNWUrrx29u8
 /d6HwvHNqtKG9WuuxigU4aHe0qYOiJyJAf+zYlcQSsealpNj7GKSf/f2y2U4sc7qtqjuxr8edWW
 FfWGoJdybc0PCrefZnYhHo
X-Received: by 2002:a05:690c:448c:b0:8b4:d84d:cb72 with SMTP id
 00721157ae682-8b52047e764mr120511317b3.54.1796057602397; Mon, 30 Nov 2026
 08:53:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <87zeuq48pt.fsf@draig.linaro.org>
 <CAFEAcA8XCnHrhsFbdkQT_ta_YV37AAthVE6Cpc-E3GQhZPDWVw@mail.gmail.com>
 <MIzUIurzSSybFI90q-KDKw@gmail.com>
In-Reply-To: <MIzUIurzSSybFI90q-KDKw@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 16:53:09 +0000
X-Gm-Features: Aa3M54rX9hrumhpdhFoOVOhdKklFA6G4W06_qFUuWfc7eZxV7No8zLmBu9gMm1s
Message-ID: <CAFEAcA-Lwj_cgJ0vQhkyXs1WrrVCT-tZQRfByTvvCmVjjYc8YQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: Frank Mehnert <frank.mehnert@gmail.com>
Cc: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1131.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 16:36, Frank Mehnert <frank.mehnert@gmail.com> wrote:
>
> On Montag, 30. November 2026 17:23 Peter Maydell wrote:
> > Actually that makes me wonder; in the quoted lock sequence in the
> > commit message / Arm ARM K11.3.4.1:
> >
> >      sevl   // make sure first iteration wfe doesn't sleep
> >   1: wfe
> >      ldaxr  w1, [x0]
> >      cbnz   w1, 1b
> >      stxr   w2, w3, [x0]
> >      cbnz   w2, 1b
> >
> > and its corresponding lock-release:
> >      stlr wzr, [x1]
> >
> > aren't we missing this case?
> >
> > This patch sets the event register when the stxr fails, which
> > means we won't deadlock when we go round the loop from the
> > second cbnz. But there's also a branch back up to the WFE for
> > the "ldaxr load was not 0" case (i.e. where some other CPU already
> > holds the lock). Architecturally the thing that wakes us up from
> > that WFE is the fact that the ldaxr means our global monitor
> > state is "Exclusive Access" and the other CPU doing the STLR
> > into the lock address will push us out to Open Access, setting
> > the event register and waking up the WFE.
>
> That case is already covered by HELPER(wfe): after the ldaxr,
> exclusive_addr is still set when the cbnz branches back, and WFE
> returns immediately while the CPU is in an exclusive region (the check
> added in 01b223f895a7). So the waiter spins instead of sleeping, but
> it does not deadlock. Only the path from the failed stxr reaches WFE
> with exclusive_addr == -1, which is what this patch addresses.

Thanks; yes, I'd just found that bit of code after sending the mail.

> Regarding setting the event register unconditionally after done_label:
> I agree. The event register is local to the PE, so after a successful
> store-exclusive only the next WFE of this PE returns once without
> sleeping, and lock loops typically start with SEVL anyway.

I think we'll go with the version you have here. It's only
turning an unconditional branch into a conditional one,
rather than adding a branch where there was none before.

I've queued these patches to target-arm.next, with a slightly
beefed-up comment:

+    /*
+     * A failing store-exclusive means the global monitor for this CPU
+     * was cleared, which is a transition that sets the event register.
+     * Architecturally the transition and the wakeup event should have
+     * happened when the store by the other CPU occurred; because we
+     * don't model the local or global monitors we do it here, which is
+     * late but good enough for the usual "lock loop with a WFE" idiom.
+     */

thanks
-- PMM

