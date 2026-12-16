Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AF6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rMTtI1SM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoP7-0002Cy-50; Wed, 16 Dec 2026 07:46:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdoP1-0002As-TG
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:46:40 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdoP0-0007c5-Ae
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:46:39 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b315dd057bso14383327b3.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 04:46:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425196; cv=none;
 d=google.com; s=arc-20260327;
 b=rTPEocRBIwynvc1oiLFa6c/S3XLwxaEly3GeGK4PAY7fNxEXSJ3FE7jaHzB51h7qXW
 35ELN9+qG9XypjX99qKsEMe2jg0Qe5ib8W8Ce55f048guNJhPvKPNy2q9u1p8qr9ggE/
 nSZNE+otwPKyQiZRzrGqYXKgYWEtTULWpR6TqDB48qCaq3OkoPMeNZO6enzBeQz8pQd3
 YrDLN6jF+WkZu/Mb8bOKy/IuNwwZyTeO9vAL6RSOs3senqXlWvzKP3YgZ/LcJD4mVKcG
 mOKwS22vpGlHRymb914XYCOmZ8Fg9JgBRpb1NNiDzBImqfjFgQgxHNnd0JGeefjL70ma
 J2aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7KPq7v57SrNEvkYq6peiJtIzJ1JdcPQYhAzWHQ5/NcE=;
 fh=qHC++XNOFXxAXcwveo4K00kygr5CTIDiMAxwbsrw+u8=;
 b=PdH1cSbI0GsUR0VWMWZ8CzaHP2BlZyqi/585KXz3T8U2tZ8ZteYHr7bhMKaauF61s9
 O+mDbzknwklNPK8kDM3aZ59lqxOmn/TTk3cJQesfLXLeXQeTDRjZQXXhfe3aSI7q0IuS
 c3rxAVtxEPGYV9HnBZbtDZLheUEK3gJ+nR5/fSl2cbe/kGy9c2M4xPeJJMDAnUhVtH3k
 T8l8IapysYDAypbz+N4qN6tHhT+rI8F/a5/Mh9mYXOPEwYrd2sRWHYn9LQ90lnfTJlSx
 nLg5NqjUAmO2jbOUuX5EIj8JDL8ZbONv9zpMM3aX4kWa5c8cxDSbK9JZ35DrwoymkbO/
 fVcA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797425196; x=1798029996; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7KPq7v57SrNEvkYq6peiJtIzJ1JdcPQYhAzWHQ5/NcE=;
 b=rMTtI1SMVMDQrc4XiqtwjfQrIj6rmBsVi6iEUX7QICDZguF5xUE0G3TLHO4H5g5reL
 eUMCWWSCinhpJxYS46H+Mlkk8AOqtz2+ODNbx9N/XNjdFNsZ6W0Rq/E8rwDJvaH3HP+B
 ZV72hA0cYrQYE9MTUEPToYlZXMb8j5S9DUDK0pJ50clN+AC18zL6RbsIx8XBgpyPa0Uh
 8a6qbHQJcoZTxYIJ8dHSMIk84sB8pG3mRWfu7TGJ6sv7VJB9howvcGKfc49LKztTm9XR
 mZcZdD/INN07+Uunc/+Slt2OYGCVW3wr+5+3iWETxvVTp9eMcYZ0sJMsvolaaqk+CCwg
 RxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797425196; x=1798029996;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7KPq7v57SrNEvkYq6peiJtIzJ1JdcPQYhAzWHQ5/NcE=;
 b=mAWbffExdy1frICZ/T9a98Ot57NChSbgLnuDgqw7cn/NnR5ilgVggCRGwi9aS71tAs
 3jhbu4e2OxAB7CHamcXCMfCGhEbzhVKq/fK04MZt+MJU+7zBQEnrLO29arbwNIrqN01j
 E6v79lYGptwZRTT2zE5bkYXJgAOYFE0kNUyCMZpRJdNA6frb4ipj69Zkyno30h9vT4Oo
 mPSczD6hUk6LL2L/7aqnUGTadz20G6VSjzd9rNMvsMi1kqCXPH1mok6MfUAxu96JuKHo
 DEgML+0v11qLvAWljSbLFzWkhbUEruGfOAM4ighzL36HYcld3q/9kFrquuySkx9kQol+
 HlqQ==
X-Gm-Message-State: AB4q+uGlXNcs4LNqdEdvNzNtlZ6JDk8An6kbVfJpeRqa3xDYhEn6vumJ
 ekxwUU+MuJ0AP1Chsw4Lr9Gf/VyckrdOHhektdLNcESS/h4veshTjUPQMEV3WhJT+YMnd48cVwL
 76Ab0LOVttPOmpG7L5KTnMoUduDdwDL9quKivfAo4RA==
X-Gm-Gg: AZFdTZe8+moC3Thub67hF6SvdkneKlr0Fa8XtaeCXN2wjPj+N6AI6JNlRVUkAUK6ihU
 to/pebpT3bY+4KGwYdmJmBS/Ii95TEnBIkwN/PVX3yogMm1xdQvp5KNUREECWMl33AWuefcTq7Q
 9iJ9Tj3ssedvt6Jt9VxnoDgj+b3HAQBMvwzbfIhiO770NW4mAKrsrTyxbKwGaWw4LY5W7IC5Y/h
 AiOgvQNFjVjeSwP4uvhPFNkhbvqfff+N4Z56RAV/zcv3i5aheXSlYHeNp9B9ctiYMWD+OPl4LrR
 /P2azRHw5aRlhecjxK/ZZ3d0+SZ1Dj5GFXwcJ29uP3GrGGgmefJBJg2hRGV6oKXp3irgewEAOsn
 5Qo6IqLuTI+z+JVxIHqDtHBfoGpqnU404ANO9dEQNF7KAYcEsAt+QjcjkXDcn1rVnXR9EPBUgYk
 ALTCro+/ECelWIx/BxjiRMil2Rkx+DrYocjSPDpVfALg==
X-Received: by 2002:a05:690e:43d6:b0:67c:1dca:7e0 with SMTP id
 956f58d0204a3-680a561a2efmr534581d50.14.1797425196327; Wed, 16 Dec 2026
 04:46:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-12-peter.maydell@linaro.org>
 <4191e258-066c-41f6-a4c6-f5283c4a1092@redhat.com>
In-Reply-To: <4191e258-066c-41f6-a4c6-f5283c4a1092@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 16 Dec 2026 12:46:24 +0000
X-Gm-Features: Aa3M54qh3qQbTDQes12-lLiB8seKayTAt0WqTW35_Rn8_WwxQ546l1aoDuLvfnE
Message-ID: <CAFEAcA8NJ5+0=5kmDaSchBCo303Ex1OhzR=GJ=2DRnBiyzh4Mw@mail.gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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

On Wed, 16 Dec 2026 at 09:42, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 15.12.26 um 20:06 schrieb Peter Maydell:
> > A virtio device has two guards: one in the backend device itself, and
> > one in the transport (PCI or otherwise) that it is connected to.  By
> > linking the two guards, we don't need to be careful to always use the
> > right one (with the penalty for getting it wrong being to allow
> > through a reentrant access with possible security-important
> > consquences).
> >
> > A concrete example of a bug this fixes is that the virtio-balloon
> > device uses aio_bh_new_guarded() to set up a BH handler, passing it
> > the backend device's guard, which is ineffective at preventing
> > reentrancy via the PCI BARs which check the transport's guard.
> So we now have a bottom half accessing the same guard as the PCI BARs
> guard... what happens if the bottom half takes the guard, then the vCPU
> thread runs the guest and the guest tries to access the PCI BAR registers?
> Will the guest see blocked PCI accesses in that case?

My assumption was that the BQL avoids this -- while the bottom
half is running it should have the BQL and the vCPU access
will be blocked waiting for its turn.

The linkage we add here shouldn't be introducing any new problems
of this kind, because before this series we are already using
virtio_bh_new_guarded() to have the BH handler to check
the same guard that the vCPU accesses will also be using.

> Also, is there a possible race here now? If e.g. a vCPU engages the guard
> (prev=false), then the iothread engages (prev=true), then the vCPU restores
> false, then the iothread restores true. Could the flag stay engaged permanently?

This also should not be possible because of the BQL, I hope.

thanks
-- PMM

