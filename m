Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFBB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDDpuPkl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xadKx-0006Zy-ET; Mon, 07 Dec 2026 13:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@gmail.com>)
 id 1xadKj-0006ZF-8c
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:21:07 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <stefanha@gmail.com>)
 id 1xadKe-00046N-VZ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:21:02 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so4997982a12.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:20:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667658; cv=none;
 d=google.com; s=arc-20260327;
 b=hmFzdq59rpDnXZ67OjvbBqiIJTD8qpUrNgEnOrDk5zhz25ht8semV7xsfC8cMkcck4
 BtytfAsE3sbZsqi7CtGxn69oFFgjiVW898XzUJrqHXuVWnH+LqLGTXJ93Sv3eJFu51v5
 PtLtHS0PkyZXx8WFCMZE8Tln9pROdH5yWK8odSvgJ5fBsAUuNackir5ILr/76lJa337h
 vzpUMMvgLCRF3ZSFkjOk/yVqxeHXBYVwwlnM9O4IfgKvsQEdnHhHdHpPLtH8NeaTE+RP
 E+A/1OxzkWjtNmGjhvdFcFp5AU2RY762N0EWvuuVT8BI2s24+YY3Z2qSz8UPC32jO6WM
 +rug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 fh=ok1fE5bW7+00LuVxSBu3YRgv8wAi/PbrdC996XKBA7k=;
 b=SvEiZoHT1bAb2otojyzZZgeS2aFMl4uTSYNhB4elxPuDqT4cXHUflQDRn0Ta7vviF9
 D9Qjmu91cAbO5rWTqIkwsqLZ7ka46mghAaGiNB5GhzI5NKNEboyex9f/u751a9THWgW8
 NPL5HeyIB4Qi+JPlPhMXEyQG9KFHyhvq71Ovsrh/g1bovw3NLestqTwlsb6g5bJNp10y
 l0CSMHoIyvvhLkIMjb3GKLrikeiaHD7uZ0WFd5Zn5nduAchMDpzBrd6z+5AVN3o/vU8U
 UxgpXnZZl82+T/37fmwRMB4ZI8nICSiMUZrvyKSR9XmQLXM6B3iEu3Eeu6UAZlGEbgL8
 IIeA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667658; x=1797272458; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 b=QDDpuPklri0IrFeDUjeKI8TCcBhsxGdk6FwPrTPd3pqwK7IL1qWhb14i8ZSlmbt0k2
 +wl4viR0LkBvjqXBVmJTGli+pKDYkbyi/N3+trW6AvztTArm5swbB1u5rOO8PXhY+xW6
 RWbl+JgzFXzJPhuNA5+hX5FCjQWeG43bIQ9b8Bkgt9i/Lyx9Xx4mzRbrJl4unbi8Mldm
 7vV1+NTEZVfab+yyjt1XQsA8ZvXuil7ImfCOGIhoRvu66sEziZ7th5n/q7kHvPmk692w
 4E+2xOGJ+1T06qvwsM/d1Qy37Bd+FcXdYAgGXBitdD0fRnSMMj2wucMBpInarCSSIpyW
 zU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667658; x=1797272458;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 b=qm4R0I3a6G395RcW64ATG5dYpAknwk+pcNKYIHnA5lF5fb1RZOVRlEov1u38kL4siC
 +r1+GqfZmuhXY1uwF0UmKma4LnIbIIU3FH7CY6jEFeoQ4Oaiw2YnySwXhTjkWnD5E3KP
 2w8qgHE2ZPO3EhkF0Ypb1L+v0OT8BGQ8UJhPRoLxN39R3u9uj6GThNQWAnSV9EblnEDT
 PsPS5151aSMNItqviffKg/T/3OUw5m31NnnQULI4RoopXNeotm4UbuiLMCkXthGeM3sB
 aCTohLiICOXb+BrGC9/b2NSgzppfys9t1zTwaH6BJ8/dcJe1tYHbEJ1fPr0wpj3IMt6k
 YdSA==
X-Forwarded-Encrypted: i=1;
 AL+hErF+spRFtpxpdd3ThJc7V7dwfm94H2gbNIijRFu1Gbp8bWxAQbfgAAEv23vhKeQFDJM6qfIphcfx9EqZ@nongnu.org
X-Gm-Message-State: AB4q+uG5XcKC5LAHXI+GwyVuXLSLRbqgNYfDTEup0ktFcsezjblczyQI
 URhME8M6V9zczSItxqfwaCbNoHqAM+jZ7/+8hSIU+DsxbZrBeAjp6Tztv91XHUV4y3tWLjgQGPr
 /IJZQO/p72VzmK33YgTt0BQXrXzWeqco=
X-Gm-Gg: AZFdTZfdIPTZa3uBLndjnfIrNu54RIFaQicj77kJq7bWVNnUqXtB/TYgWdsWD3J1vj1
 59aDPxWqUve1ohF6mRwPQev/gv/5JLqPx1ihbggNF2qdFt2kAdGK8GnXwOcH8vHE8M3RuSYZKCF
 k3JDPuBwun4JHlkbtKms3AnwOt8VsVgElbxm4G0oSk3xuNaajmTiQZ1kiH0hHlkYLcmf0+wL7h/
 2BEoDTpDzkbzMgq13ET60pNWCArZbNJVGe2+CgwkeV/tkKjUpYA0lQsqE9Nk+8s31A1xerd2fq9
 n6iwW5zTrUu+wwXxvspi4NrznYhsn3/LCWFEOA8taVtScy8JSInHuvS5/Ka8VAH93sAYr/w7gBl
 A9eq5535lwB15E+4AjVDz71Fam6NSozDquunoQbrqw1NgbfiT8Ni/C45nHTXa/WzSRBaIHKF+tc
 EZd5dJfVKd6Kg+AXk=
X-Received: by 2002:aa7:d7ca:0:b0:6bc:ab23:6fb7 with SMTP id
 4fb4d7f45d1cf-6bd38e51328mr1458895a12.0.1796667657779; Mon, 07 Dec 2026
 10:20:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
 <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
In-Reply-To: <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
From: Stefan Hajnoczi <stefanha@gmail.com>
Date: Mon, 7 Dec 2026 13:20:46 -0500
X-Gm-Features: Aa3M54qhvk2toU52ZLM_wSPCudQ-7BgzkEUJSNDBgTo6i-wjI4dcD8wF3Pfq5jI
Message-ID: <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=stefanha@gmail.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Peter Maydell <peter.maydell@linaro=
.org> wrote:
>
> On Mon, 7 Dec 2026 at 16:11, Stefan Hajnoczi <stefanha@redhat.com> wrote:
> >
> > On Fri, Dec 04, 2026 at 04:32:56PM +0100, Thomas Huth wrote:
> > > Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > > > Side question that I thought of while doing this: should the code t=
hat
> > > > enables a reentrancy guard take a QOM reference on the device while=
 it
> > > > holds the guard? This timer code, like the AIO code, imposes an
> > > > implicit requirement that the AIO BH or timer callback doesn't
> > > > actually free the device (since it holds a pointer to the
> > > > MemReentrancyGuard across the callback call).  That seems reasonabl=
e,
> > > > but maybe holding a ref would be more bulletproof?
> > > I'd say, let's start small, just with what is done in this patch seri=
es. If
> > > we later get bug reports that we can fix with additional QOM referenc=
es, we
> > > still can add it easily on top since we now have everything properly =
wrapper
> > > in the timer API.
> >
> > Merging this patch potentially introduces a new use-after-free when the
> > MemReentrancyGuard is written after the callback has already deleted th=
e
> > DeviceState. It is not safe to merge this until that issue is solved.
>
> Doing that would be a breach of the API by the callback. I thought
> I had documented this in the API doc comments, but it looks like I
> only put it in the commit message:
>
>     Note that it is OK to write to reentrancy_guard->engaged_in_io even
>     after the callback has returned and potentially might have e.g.
>     deleted a timer, because we are going to require that the guard
>     structure itself remains valid.  The expected guard is the one in the
>     DeviceState struct, and devices shouldn't be deleting themselves in
>     timer callbacks, so this should be OK.  (It's also an implicit
>     requirement for other uses of the reentrancy guard mechanism.)
>
> > One scenario is that a malicious guest arranges for the timer callback
> > to DMA to shpc_write() or PCIe ECAM rp_write_config(). Those functions
> > can call object_unparent() with our DeviceState. When the
> > MemReentrancyGuard is assigned after the callback, that's a
> > use-after-free. I don't have a proof-of-concept but I think this patch
> > series should be designed in a way to rule out this class of bugs.
>
> This entire class of bugs (where a device is persuaded to
> write to the PCI config for itself so that it ejects or resets
> itself) is one that:
>  (a) we don't handle correctly right now, in multiple ways
>  (b) we should fix by having the PCI config writes check the
>      reentrancy-guard and reject the attempted write, rather
>      than trying to individually fix the dozens of problems which
>      you run into if you manage to hot-eject a device from itself
>  (c) we wouldn't have at all if we modelled PCIe correctly, because
>      in real hardware memory transactions from PCI devices can't
>      hit the controller/root port registers AIUI
>
> You can find a patch of mine that has a go at this in
> https://gitlab.com/qemu-project/qemu/-/work_items/4895

I wasn't aware of that bug report. Addressing the issue there makes sense.

> > (By the way, aio_bh_call() needs to be protected too.)
>
> That's the "implicit requirement for other uses of the reentrancy
> guard mechanism" I had in mind. I think AIO BHs also should not
> be deleting the devices that own them (or their reentrancy guards).

They normally don't delete the device, but if we can implement a check
that refuses then that would be a nice layer of defense against
indirect approaches like DMAing to hot unplug registers.

Stefan

