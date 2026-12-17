Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADEA606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y4nJnwIq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8ry-00006C-MY; Thu, 17 Dec 2026 05:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8rt-00004z-0I
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:37:51 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8rf-000129-Di
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:37:36 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db763cec7so456260d50.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:37:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503854; cv=none;
 d=google.com; s=arc-20260327;
 b=fROUOliwHCDIYS4q0qrO+x8JFMKe0UFkPPFhuNLzE8qp84uUX7w8KMoLlMS7nSQkMd
 vZLT6XMMRKKs66ZEZb6oRmXlzVxvjmq950e6enY/N2UFPqKQg1fD/WYunIC4oSvR8q0j
 LOlCCGGT7dLyCvbSP2v+5O/Dh5pRmfxGGKir8VVna6oQhAzk0Cdfw3Pma1AOTHRNAIMu
 MeJ3eyzKVSlrxcnQg0BBEAaf1Rj9fz6+/Nihj9hn2xknz/492/+jJSW3im2b0Y/SCxiN
 dedZgwCJpEJhz4od2QMOy2ykXDk1JHcog8OniT6SQtAwekoEwI7Nr16WSJ3altVMPhNk
 M1Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=A8DkOGgiU3STlZ7oQD18VtFysgKxtdy8UqCSzIzu7zI=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=GlsHpKqeXCPXAHHTiyXt5t+cYuyvLSqjDj5qOwpOYHwAO0HC8CP5R+/jfthhiKPkjH
 h0ct0ju+UT5qlf9YQsdZ0Z3i6vfgVbfEuzlQ4jjvqDA8U+GrRDIQ/tHIPE49QkzKyZpY
 VPOBBqJlwZsZaOjv3Wx211SZjftUbm7kLxtyS3GWRretbBfFTypnZfa20Oq23jdGFmpJ
 oGIfVFleG+DbFjNddMEJmQ8GLtYVQUXAVOOo9jDELS5Pd7WNd4D6z6SxCRFokoBGjKdG
 4zAvmIa4fnNMtykt+NRd5WBS+ngj6xiOfMjv6akpI8G58+8WQ6jwhMVV8n5zX6JCBFEQ
 m1nw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503854; x=1798108654; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A8DkOGgiU3STlZ7oQD18VtFysgKxtdy8UqCSzIzu7zI=;
 b=Y4nJnwIqiU3OHxfHEhTSO+rfE41GnOCAv0W0N5Xa+tw7BciL+KzuqcgpiuDVXKu3Vw
 YgIOR+WoXqWOdkfre5ER6S/mewNCErY+h6OZVT9FvUCRllN0+k9K9JR9wyYIEJ8K+hCu
 df5Ao5tbLasAeU/szBLGw4gvJuM+PxIZaugi/nRxboszAU9Yy8n1sTErR0nT33VAI/Ok
 kfqWbFP9LCC20o9GF94XSmtlYlnaLv4CBDzp3xQ12NXKXgvhu1GaFw7CJ7gX8iQ4vBxp
 cM23PX/OXghJLygasIRWjUJpHiEcEBzkQygjhoJ5dYeF7G1cXU4RsScd1uP0W1Lv+QWb
 sRyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503854; x=1798108654;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=A8DkOGgiU3STlZ7oQD18VtFysgKxtdy8UqCSzIzu7zI=;
 b=l1t8rdkmOEnufajlRKMLUSRAnZ5UpWuQo+KmALOFvI51y4t5IS25/mfptd+CkJsatI
 I2QQE8ZZ88MzTP2jWFLudcaB0CZW2pZRXu55IC+ny3m3iDQB7xlW4EV9OqizlWkvk9NB
 +uQCoHmjpC8rtroVN3UPYueC8oYNCjqlWfqywe28XgRqE2SSAG96oFXOGDg1pBhzhbb5
 0c+Zc8PYkA3ggQ4whRB0IQ4ehSD7RRh6H27cXwxuTFV6NMuoRmAN4Qnm0Nz8EXQ1Ywvq
 etYyjQhnHd/C4eQyxOQgz8jYI3MjTDntpywlaB7YPOCg0dMtzL3IEBL85vUBxUd5bNh3
 tAlw==
X-Gm-Message-State: AB4q+uFyxutMoW4DL8m6p+KamU7K9Vl8ecuvFSzvnqV2JUQ4pZdHGqrt
 Ca3+OLLQ62tMYLZ9hs6FYdwtfy013euBG83WjQbORnrRyQZzUzPN5DzsGvjezbJBDUoGiT25262
 y1VdwW0CGwq4N4yHEXF6QDXCIbjAmBG/5e0n97HHAUA==
X-Gm-Gg: AZFdTZehUDIIYKPrHaSFnxa/fZ+w2olPyBi/ihaVpQckUPkkR3pO+PucpxKjQxnWlP9
 uaRIYe/utMwlQYdrTuz6FouD2FgplhKH20zrNTKwHpgzfXDGrUTfyhBcdmEXXK3xZeUy8sWhWeq
 eVB1sca0lGfg3bbRSEzBnLa2qHySmB/SeWJJa1/7gaUJHSLVwhgK8ipYi+iE5+UxMFRnWf6BshF
 smlqArFzRHi7PsYPjfiG2tfE2B0ohgs4oRJOX4WLW9x+xt36EIRfVeN7waRFFkMvcjtHqDlGjrZ
 LOrKN572Be2Q4kdfff1C+S1PF02Lusdy/fZgjlThZ2mnuCz1hTdSCJfUPJsjViuZWzmIR0fh4vI
 3RWbvcAanJHRTiGOujis7qOOgvVHqpigF0bgtLqWbS9qiH18UAZL+2i1gFzAKUnxiWGErc0cQ5C
 B/YIMx0Q1Gvd5JRJ3nKfMhtt6oxVoKS1bknMFRUo6/Ag==
X-Received: by 2002:a05:690e:4512:20b0:680:2aa7:a8b with SMTP id
 956f58d0204a3-680bd48cec9mr308351d50.49.1797503853693; Thu, 17 Dec 2026
 02:37:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
 <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
 <20261217053225-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261217053225-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 10:37:21 +0000
X-Gm-Features: Aa3M54qZoO5oVXHkzREAAhAloeQ7PTw0rVz7W9NuE5WiTtkfqVOLNnzqQ37ut4k
Message-ID: <CAFEAcA_DPV=26dMXRnBfyS0ErAKnRs-uy3HJ4u21zHSxJ38BfA@mail.gmail.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject,
 self-reset via MemRentrancyGuard
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 10:33, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:30:51AM +0000, Peter Maydell wrote:
> > On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > But how then do we use this to fix virtio reset without breaking pci config cap?
> > >
> > >
> > > virtio PCI config cap can be a memory write through ECAM and doing reset
> > > through that is fine.
> >
> > But the virtio device itself isn't expected to do that write, is it?
> > The reentrancy guards only trigger if something further up the
> > callstack was already inside the device.

> CPU writes into config cap and that writes into BAR.

You're going to have to point me at some specific code: I don't
know what exactly the PCI config cap is or how it's implemented.

-- PMM

