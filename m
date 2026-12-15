Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CFB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ay7vMib5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xda3e-0003CE-Hm; Tue, 15 Dec 2026 16:27:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xda3K-000388-FU
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:27:25 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xda3F-0006xL-S9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:27:15 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-68025ff7ea2so1263950d50.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797370032; cv=none;
 d=google.com; s=arc-20260327;
 b=NXyp7x8ee5lmApljO0imdx9FZSDEqMDf7GE3A0LNVvOUbm6L5W4D747EQpy3gEeArY
 bgKwHBkUPVc8d/Rxz7eXdpcVFzYSotRVmNY2Eqjjxoa4zPQ8S8279kFt1nFIyoQs11Ca
 2kxxRM607hGe9OfX0Ob44oa4FtNmFmNtCGfht6r2tsL4tFxMxP7m75aqW+bOAzYRC/fo
 JXuikn/RLBD/5l/oDPthEgluwVy0xCsDtQFB1JMpMFWXcRMyK3OXHuBnUjp93jAP4/3h
 480GsAHMWr+2SeZxkW4aPDwi35o6Igixpc7rhIqZnDbCjs2vty+7Ib/27adbV110m9QV
 Nh0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eCUfkmOcBxIH+pusHfjRx1L71vy9yHCxLuldKTRi0ow=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=Dr3MUDo/UTKvmdZtz7X2CoXWOxRA6DTmfVIdy0FmlAdKGN7CVJJiEAgLtS+S0DK3j5
 xhfoYoZeTe6y/4d1IXcsoOpkfOjedFQOlFfz9cWRLvXZiJmgiQ6BAkxxJqHEmPw8jbQO
 EVFTPrH9AW/+ATyS/tVkoSCxEZRCS2kRdwKTQsuhgxivJrep4/idzCyZ0mW+mh8JeP6e
 z2veQ/k2QfzSg10muMUCbPQoVofgmgWMWsBKESXQtmfzKQxv+HMjpy91zX/PV68+y7zl
 TY2+tCiU4+XD3Zq6SmnLl2AGiAuD355GX8fsXdmocdwj1CO4CBIWg11i8R2E8vJ68w5T
 YZWQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797370032; x=1797974832; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eCUfkmOcBxIH+pusHfjRx1L71vy9yHCxLuldKTRi0ow=;
 b=Ay7vMib5fTj0yWx21xnyY7nbbpurgRkVgYhxVRvHjQnfQ5HLTYqTg4mRRz6SKPnvPc
 vTlMi84woSX6A+t7ytQg99IXxAOwBHCrKmqQk2efMylkrybJyzVqo6s/TE/aHZ5k6RNC
 uisFyzUODlMVR5Z8DVwKoFMtq+LkaI/FVjuZ4UP1LqoSmvosMw05DksFKNWN1NJGdAPK
 Bwhcc1f3F+RbnNfsnBtV0KOsPkXNYI1SnAJQXWEhzjqK9gPQd9xcUc0wGL4PeaH5t8D0
 NlppyZU261NN9RGgKgl89DrC0NkbG2BHBXnFExqPQNZBANIVfFfaZ51DYffYK2kkyZWs
 hFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370032; x=1797974832;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eCUfkmOcBxIH+pusHfjRx1L71vy9yHCxLuldKTRi0ow=;
 b=uLOfC9/roa1asI8PYiIjIHcu5bZUfKk6IrsdKwHC6g6W/pKIJ4HTHhtMM4gz9xJYRM
 xJ3LeufmUPEKExeCIdrZYhvkTeXepBa8Wy+lhNRNsiXWgdCnjIRb9ncO6+mCoPYqAyb0
 qHVBnSvIr6/zjnjgpg5TQdln2awqBWBnJug7PPHE2CK5odaKUZa1Kug8lTwqRSVpMrJk
 InvTGGUB6vc2pqsNtbBD8DPeNcAD3hX/jqrhVumvWpOKKiJMrOZS/ahVltTP9rHhnlyq
 HSVWTm2M1K7Uyg6uVOUSd2Dzj11KYiKhoeF8Cq5tX42/2tFP1CZL/qTh/TuUZ3TwUMvM
 ma/Q==
X-Gm-Message-State: AB4q+uE2X7Ld9jwz8cdcUHAjzjc+4JADwlYnZPdCfzGcSblkV8yhego7
 n9wXyIQw/4CD8ByIU5OfOVunCT6dwIWpr9pxofvVCQsAwOSn/UnEu+QeCrE2rFGpS/DRZEc5E+c
 tgp6qOj+0JMv5dFIlnKtCRoCXUkxit0BM+y5gUoME+Q==
X-Gm-Gg: AZFdTZc8uV1GlYSe196OFcV6H9l+new5Tl6MJYboZ4r59gkOEMvDgpmZj9uyQzQB6Xp
 JpPDsybcDztwNjv2bqzj89g5mPZ1/sigmrNRsqmXDcIRfYRQuF+u0JW3yoA1VXVhD5IIoeTaQec
 Kw28OisPDf5xmIbcF5fqDGktleUQKBPOMpZyVVPs665n/Wawr0j1S1AR7R1tNuTYow8UFOhI57p
 YmCB8Rtbgiz7Sbg4drsdXA0JvCovJAi829YAFJH8yyEA0cJAkZmGK+kbxusUTgQxkkL86oSZQyj
 gzJ13gLSMARg5Hnvf549f+SaVCJ0970VsGaSZ/bS4C2xoqIu+96BgWEUjMyXGK7jPaKIOmr7Xn6
 kBrkeEnDMJ8klcKjBkVC7GwTOlCI/TpbkHAdAFLOMw1yd5GKTIELdxRNeV+YNO/hxv9uXlcLzAI
 ukuVY/8XUhpM/GXJn+sR13Maijg8R68vbvtMALu65M4Q==
X-Received: by 2002:a05:690e:1246:b0:67d:b274:39dd with SMTP id
 956f58d0204a3-680a44598a5mr109716d50.78.1797370032018; Tue, 15 Dec 2026
 13:27:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
 <20261215155420-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261215155420-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 21:27:00 +0000
X-Gm-Features: Aa3M54qJMIkQv8dRZZpt2nDV3Y5Hfv8bgQSwqjC27ZJpV0buu72B7FybjSMd8Q8
Message-ID: <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
Subject: Re: [PATCH 14/15] hw/pci: Guard PCI control with
 pci_bridge_engaged_in_io()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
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

On Tue, 15 Dec 2026 at 20:56, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:06:26PM +0000, Peter Maydell wrote:
> > The functions pci_bridge_write_config() and
> > pcie_cap_slot_write_config() can both result in calling back into a
> > PCI device: the first one via doing a bus reset on the downstream PCI
> > bus, which calls into device reset methods, and the second via doing
> > a hot-unplug, which calls into the device unrealize method.
> >
> > If a malicious guest sets up a PCI device to do this (for example by
> > programming it to DMA to the PCIe root port control registers for
> > itself, or by setting up the MSI interrupt to be written there) then
> > this causes the device's code to be re-entered unexpectedly.
> > Depending on the device this might cause QEMU to crash, to access
> > memory that has already been freed, or otherwise misbehave.
> >
> > None of this should be possible for a real hardware PCI device,
> > because in real hardware PCI bus memory transactions can't see the
> > PCI controller's own registers.  In QEMU this can happen because of
> > deficiencies in how we model the PCI address space.  Check for it in
> > all the places which call either pci_bridge_write_config() or
> > pcie_cap_slot_write_config() using the pci_bridge_engaged_in_io()
> > function, and ignore the write if it is from a device downstream of
> > the bridge.
> >
> > Cc: qemu-stable@nongnu.org
> > Fixes: CVE-2026-144214
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5077
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5078
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4889
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>
>
> Can we completely block access to ECAM instead of this specific
> register?

I was attempting to put this at a fairly broad location but also
to guarantee that I got all the callsites that touched the reset
and hot-unplug register handling that are the problems. I don't
know our PCI code so I was guessing a little at the best place to
put it. If you can suggest a better location or set of locations
to put the checks we can certainly move them -- all we really
need is to be able to get hold of the Bus pointer for everything
downstream of that.

thanks
-- PMM

