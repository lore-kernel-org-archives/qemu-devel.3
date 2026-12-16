Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061CD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fy0VQ0Aw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdp69-0004yY-Gc; Wed, 16 Dec 2026 08:31:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdp67-0004y9-US
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:31:12 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdp64-0008BQ-TE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:31:11 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b51389f58cso22181397b3.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:31:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797427867; cv=none;
 d=google.com; s=arc-20260327;
 b=Xw5EIVwUvV5wS+McwXwQGcnw8w758rql6AozclADIRHw+caDR1qnxqRsoMcz8E6QWv
 vSmejHQNyCw0rNV9C5VeTStJtslyTK7ihAHOb7OJ6Jih7835LaKxZ+YHiZslwYKXzn6v
 Xps/vBEJosVA6wvArjgyZGAExWiQxnZsU7S5VXUj84KGG2odnbhst6PYpJxBM4JoF7Fz
 6ZBt2phesAwlEk7HwMNcmPKzV+z4x8sRJ2fZvpUvA1bjyXtGSW7rKgaJSXr318MkrAYI
 PIfzFjuJ4VCJVM1kpuFL5kjwaHMFBCqOyYGOw/O/OcYsqzDC68Dgeqq7//H6VluoV85H
 6V5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ZYGy3np/f+7CvLWuRX8SZK/rb5WpYZyUp1/AxdCIqNI=;
 fh=qHC++XNOFXxAXcwveo4K00kygr5CTIDiMAxwbsrw+u8=;
 b=VOKXVaV8jwJau+/XjZuXqx57s+9cWnKXB52HbLP3P1psanuhx/hxpHRJnG8b2KgaSW
 3nklKwKTkXNEAl6SBbrfyozlvTqEmII+I/uALiXp8wCmCL4HWSekq1LxHmCIw9hbZ0hy
 hqlrac1HGLI1LgZ6sXsjXnxIG2X4tvgrIGjUCEKa7TLNONy97Y/5K4aR4r/gI8Rda77O
 fDgtupabXeoYBA/RTd1+ne5efRFoTmRl5IpzPGbEw12GcwzIAVhOnVMO/E6NCWNmwUL1
 QIrrRkj0Vkw0XGpHy+xekAwvfJoGYDcjiw9fzqm55/22AVdSZwT73CdYC4ay70Nv876O
 EPuw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797427867; x=1798032667; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZYGy3np/f+7CvLWuRX8SZK/rb5WpYZyUp1/AxdCIqNI=;
 b=Fy0VQ0AwU6xI4N2DSMYGeU6YRTbL4PKPDey49Ztmb4oXleqbupDkTIXk1RV2I3CJqk
 VBchzOC6VuE1mcCuvVhvXVVnGxyAgz1Pmo7aHbDZNFxANw50SVdKAnp947ALBMYlkhPh
 fM+jFNMYFo6c2LZrfRwA+77lBcgH7ZY609t2Y50JtICQK8ZzYV82tUttaCTXnJITy9Lx
 rgCdSM3+JgNHJZYlPsNonfb+duxUCkfRi+8lJzWO3xse63m12cUatK4e7VuxOVmwiiy/
 ZHMMoLzX8K5rZ36+6x37ZXTXNgmU0/jqZn2QAbpM9sBWPV2i0S4dbflnuvUUN6NXJ3cX
 0YrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427867; x=1798032667;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZYGy3np/f+7CvLWuRX8SZK/rb5WpYZyUp1/AxdCIqNI=;
 b=YKVGYodQAUXYZ15VJR6Wk2vn6wUhE8nGwUtzKAcvme0rLzgi1cMb8+sUn+C6KX+CBt
 U5FMiF8EtRb1vkNkYP1rtzSOg39cCb7VKVJv4cAJfBb5fWrHAV2miJpbe0D4yqwhm5Um
 7K5gGrmmfFXkg1+rjGAXHhwlbcAwcCNsnmwLJ2S85lzfAtSSh82Gr5n65sOIjB8g5cgX
 H+CjuxSOMlB8zT9wTrWK+KD6SO1KhAaoAWCsYSB1sc1a7KCxLrBJfhr4Qn1k+RLuEEZS
 LAMe6Swne8g0QBpK3cFtxV0UZMGi2qkOdZSB7CN/oXwmfxVNwJNA/UCYOH3yNyursrYy
 WvhA==
X-Gm-Message-State: AB4q+uHktNz9qsE2ZF9z/pFgRze0agw4HbQUFArhAopWBMu59wUl8z9x
 +UNe40jK+L0l81lTzSaNglFvOlThBPszV3SSX38hZqdao66ZA9M+3QTe9GzbX4xGXzQX2zj2jUK
 JmGN83jNM8TnGQM8Izo7Enp+pTSPE56gvsbpRvXIuYg==
X-Gm-Gg: AZFdTZckaLK8BW4WvTnHLZpT6hRJg6qBseqy8Eei/U8cUQ4WDbJrJHC7GmMl+MKhorh
 BrnqgaMWMLM+q8zOelH64A7c+jhAMCBunPg7rW5ebomY+nss5Bxqy6y3n7IBT23LMbvPv6DNJkX
 XxG4Y2hMXJJqlJeHV6PjGSXYTfvJdoLEoBLmas3CW5wQfjQxipvQ5Udl+Y4jgqabQBCOGE8MdWW
 wqnpaC+ohqstp+jfTCbiPxBLetudxNCetnb6kLLA5Mo0F86sPqBW80LbevGMB2eY1jay5742VM/
 9lf2qDNMxkLanJF9N8A30fYIpbxeOwIokXrjA+i/hdzrWT2yqmwLe2LkqevBd+m26Y8Jqn10zK8
 nYelOz0EFA9N6qW3rx3wsW2UQpLzQJAbBEs7bvjlCrc4V4sUUxDJJ2nicSHsy0VtFv0xCzASswF
 N/KGqYrmxuv6NiveE0iyrQA+bBN0+Sls1/DFkMCe7N6A==
X-Received: by 2002:a05:690c:a207:20b0:8b4:bf25:7e9f with SMTP id
 00721157ae682-8b7bf248a95mr5681207b3.27.1797427866479; Wed, 16 Dec 2026
 05:31:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-12-peter.maydell@linaro.org>
 <4191e258-066c-41f6-a4c6-f5283c4a1092@redhat.com>
 <CAFEAcA8NJ5+0=5kmDaSchBCo303Ex1OhzR=GJ=2DRnBiyzh4Mw@mail.gmail.com>
 <a0fd9b49-7b06-4ccb-bd13-b61f9f3ec9dc@redhat.com>
In-Reply-To: <a0fd9b49-7b06-4ccb-bd13-b61f9f3ec9dc@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 16 Dec 2026 13:30:55 +0000
X-Gm-Features: Aa3M54p9Wdu_umsuXaQt0HYB8gvYmInilycxU_ByRVITcrEETouV80G5NNEyyB4
Message-ID: <CAFEAcA-pWwaYO4-oasSHmLD4FPaVPwZK+J8Mv2sqmCgxNNFbyQ@mail.gmail.com>
Subject: Re: [PATCH 11/15] hw/virtio: Link transport and backend
 MemReentrancyGuards
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 12:58, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 16.12.26 um 13:46 schrieb Peter Maydell:
> > On Wed, 16 Dec 2026 at 09:42, Thomas Huth <thuth@redhat.com> wrote:
> >>
> >> Am 15.12.26 um 20:06 schrieb Peter Maydell:
> >>> A virtio device has two guards: one in the backend device itself, and
> >>> one in the transport (PCI or otherwise) that it is connected to.  By
> >>> linking the two guards, we don't need to be careful to always use the
> >>> right one (with the penalty for getting it wrong being to allow
> >>> through a reentrant access with possible security-important
> >>> consquences).
> >>>
> >>> A concrete example of a bug this fixes is that the virtio-balloon
> >>> device uses aio_bh_new_guarded() to set up a BH handler, passing it
> >>> the backend device's guard, which is ineffective at preventing
> >>> reentrancy via the PCI BARs which check the transport's guard.
> >> So we now have a bottom half accessing the same guard as the PCI BARs
> >> guard... what happens if the bottom half takes the guard, then the vCPU
> >> thread runs the guest and the guest tries to access the PCI BAR registers?
> >> Will the guest see blocked PCI accesses in that case?
> >
> > My assumption was that the BQL avoids this -- while the bottom
> > half is running it should have the BQL and the vCPU access
> > will be blocked waiting for its turn.
>
> Sorry, I might have mixed up bottom halfs with iothreads ... so if BHs run
> with the BQL locked, it should be fine, indeed!

Well, I don't really know much about the AIO BH stuff, so I might
also be wrong. Looking through the docs, it looks like a normal
BH that runs on the main thread will have the BQL held, so that
will work fine. But if you try to create a guarded BH on some other
AIO context (via aio_bh_new_guarded()) then this seems to me like
it's already broken -- the existing aio_bh_call() code will read
and write the engaged_in_io flag and implicitly assumes that it
is serialized with vCPU code that also works with that flag.

My guess at the answer to this problem is:
 * if your BH is intended to run on some iothread and not the
   usual main thread, then its callback should already be written
   in a careful thread-safe way that can handle being called
   while the vCPU is accessing the rest of the device (and
   conversely that the rest of the device expects that that
   handler can be called at any time). In this case you don't
   need to engage a reentrancy guard while calling the BH
   handler, because your existing locking or whatever will cope [*]
 * if your BH is expected to run on the main thread, then
   you want the same guard that the vCPUs are checking

[*] including having to cope with the device being unrealized
or reset under its feet, since a guest can directly do that
with vCPU accesses, with no need to make the device do it
reentrantly. And there's no way for this kind of iothread BH
to enforce that its own DMA doesn't reenter the device, sadly.

In this view of the world, anything trying to use
aio_bh_new_full() with a non-mainloop context and a guard
is confused.

But looking at the virtio BHs I don't see any sign of them
being super careful about threading issues, so I suspect
that *I'm* confused :-)

Also, what is the difference between virtio_bh_new_guarded()
and virtio_bh_io_new_guarded() ? The comments say "_io" means
run on the main-loop thread, but the implementations don't
seem to agree about that:

 * virtio_bh_new_guarded_full() calls qemu_bh_new_full(),
   which calls aio_bh_new_full(qemu_aio_context, ...)
    -- isn't this the one that runs on the main-loop ?
 * virtio_bh_io_new_guarded_full() calls
   aio_bh_new_full(iohandler_get_aio_context(), ...)
   and iohandler_get_aio_context() returns the static iohandler_ctx,
   which the comments in main-loop.c also say is the main-loop
   context...

thanks
-- PMM

