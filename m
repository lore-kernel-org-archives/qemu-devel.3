Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF44F606A32C
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfZpfQL8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8lR-0005ST-Qg; Thu, 17 Dec 2026 05:31:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8lO-0005RY-Ih
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:31:06 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8lM-00070F-VY
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:31:06 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db35e7953so445985d50.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:31:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503463; cv=none;
 d=google.com; s=arc-20260327;
 b=QesrIzeMm6bhYqlfMRM/Vw4IMKBijCXX1qXDFjDhLXJjXvZwtwrcuZ2dSMnPkpUUoR
 Xo59563MCpAKDcR0bk4WXApS1KXlGUZeIh4rjWmfuXvwij4UQxE81yRnm9R+vqqsCzQ1
 hVH/B6ORx+HAe26P5CZNmZnPi+PacMTS9yiIXicjP0LtPmRH2oiY3/1OlDxPIHF0EYXh
 dJJC78yW0fJpl+eNkWVjskcLH9OeBkcZ+/zfYTUa32teRMHNVOKsdGr6V+3rABscrqi4
 4+vPMHvyHVtANELot4SjUJSJMMa9jdi2mKtigFPLGDpMNMH5UWecN+9HqQ1y8jj4buDd
 wfTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=8fSXzuf0YRrexv8FOXoVulD5QW6oUSJLmRuFPzKp0tU=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=IMYkb1qFvi4DEEo+y7fEMxNIclaI3yJUvypJ5krICmUV4mUwAGHhg2bEhH3Ts33rlf
 xVTxH8PEP07Qiy+/at4QAZXf/76iQh4qihoMLAhhQYcEMdYomOyBMWSXgGPtqe145Yf7
 bkLQe3XPSmTnuXsqlBGuq8MV+5ksIdaxUcLOCTnums6MxTDhgWM/A3kyBQoiWQu7N2XX
 de2mV2gTHyB6W8cssEyZ8xe/jw2RCcG9dtmmqvc3NKxv95qsLzgz2BUjZQwCr22K7tfb
 9mpmlfByx6UYPizfboZkNEeOVXUcNLWLaRQ3c1bV4dAa/eVvthc6RrqPK23zKc3jCVyl
 ibUw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503463; x=1798108263; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8fSXzuf0YRrexv8FOXoVulD5QW6oUSJLmRuFPzKp0tU=;
 b=NfZpfQL8Fyt2HSuDq4KeOrE6W8EzE11VGiIKpP6zsfThMzCFhQiLuYjSZ6Rg6kgvW/
 Tt1Ixv6hNxVtJSPquFhRz7DVnds8k7qDkzd60at6xwF2ZK3HeGOxCAMbxWuQoK8un2Nk
 SQaV2FF/3HzDlZpQ9GJY4MRGKgsT4FR16LZvdfcn50yPgbEiWdLYa/xThtK0Vv1PIUnn
 3lRtV8aYRM/eWZyAx2ripKqcY0I2PfaQNsQC6hh3+FjEiwxaWHf/lgCQI85FvQRAdS8+
 qxbQQRFjzI3t/BRgcSK9yVrIXNeEJvLrbag4vaUr/A8I3v1FKlYQ/jHmyZt33GtuBGvO
 nGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503463; x=1798108263;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8fSXzuf0YRrexv8FOXoVulD5QW6oUSJLmRuFPzKp0tU=;
 b=2VGsctkVBag45BCB1kRfxWCnQQLMh3Vw8+6Et02YiYaK0OV7NqhYu1S/7qc6652vQ7
 LKzRknNgteYuLnySxqzYEf+X+/IXUPD2toN1UyQhBwiNCxOcnz0e1dOmDqSGojb9PNgP
 /GvuN6KbDZ++cMVPUOIjCS5h9uDSEyV6GH13YBja2lS7B6F2pWbxKETBGG+GdVae7+jJ
 LSJj0DlgCK06JATfGl4b4MpMs6RyJ/VfNFB5MKcRI8tTClVf4VyNL+fEM6QUTZCudIG7
 lHPFnNNjRxtBkDx7gw2Ic/VgkAj2sOTDUiN8/UbW03nX02svk8ZwAGMgdYmsN2T+sm42
 /i2g==
X-Gm-Message-State: AB4q+uF0khbNK7jH81ts4xNiBm1xhNc20M4uthUkNgigxPlDgM3IsQOS
 YXKeSOMaYP86XSo9q4u0+0jMNgZxtD2rsbSH5/hpISVxizXUAVdj5lyDdJUo9zwcvFcROiWS8Vu
 1c33jU2SpF35Qvc5DUmMy54LOqdJfO+YuRRDjCXjyrA==
X-Gm-Gg: AZFdTZc4cqreRLXqgJ0eyJmmDQ6shvRWu3LUkWwVzO7iU8gwB2/n8IM6prqoSncBQ7g
 QQjVESqOVQnz3yOtVh+LEEy0mG9kwvNZ9yez4wb+sBpq+GzaD5wATBqVayR66R/WJoY7A4j/tfR
 Fq73/sGBrMsu/8wAtm9w0PPT+YKqG1pWIosCfNJpJ0JhJjC5S1MMfLjW83nViarB7vAhF86drnr
 P0GAToCRpDZKGmn1RUDL/QABl4UpjADpkYPgsY8cSFPjkjIxhDW9g6AupqdHCeQWuzBkv94DxV0
 BDqpj3pnEkXQkIIcCVAB3r1uc6DP6gVgKSiiXyvm7sauuCkiztNrjKjDV4eVYAi0POh3a9hlokH
 YGxgZDJ6RZaGMht7fbmptyp1YNpE0UsZYlD1/tL2ylvn6M65XPfwNpbCNv/HsOgzpEpO5zAuhF2
 nF4MKc2SytLxheyeJIBAZA2uWRzQ7SxJUxDR+1bAwsJZQ+nFTgaH3g51VWbJK3iHc=
X-Received: by 2002:a05:690e:12c1:b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-680bd60d84emr352166d50.94.1797503463324; Thu, 17 Dec 2026
 02:31:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261216111728-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 10:30:51 +0000
X-Gm-Features: Aa3M54qf4yxj31EUZGAevILnxYy93gMPG-4B6jpAp1Uon6GVQZTlPMt43pe6wZI
Message-ID: <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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

On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Wed, Dec 16, 2026 at 04:09:57PM +0000, Peter Maydell wrote:
> > On Wed, 16 Dec 2026 at 14:29, Michael S. Tsirkin <mst@redhat.com> wrote:
> > >
> > > On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > > > This series extends our use of reentrancy guards to close some classes
> > > > of bugs (which have been reported multiple times over by different
> > > > reporters for different devices). Specifically, at the moment it is
> > > > possible for a device to be programmed to do DMA to its own PCIe root
> > > > port control registers, triggering either a hot-unplug (unrealize) or
> > > > a device reset.
> > >
> > > I am not sure this closes all reset paths btw.
> > > What about FLR for example? Device specific resets like virtio
> > > status register?
> > >
> > > I am not saying they are problems but they are not all
> > > closed are they?
> >
> > Yeah, there are some other classes of similar things (you can
> > find some of them in the bug tracker). I think that the basic
> > principle of "make those places check the reentrancy guard"
> > will likely apply also; but I thought it would be easier to
> > review by starting with what we have in this series, and
> > then doing the "check here also to close off this extra class
> > of problems" patches once these have been reviewed and landed.

> So let's add them in pci_host_config_write_common/pci_host_config_read_common
> additionally? Will close most of it...
>
>
> But how then do we use this to fix virtio reset without breaking pci config cap?
>
>
> virtio PCI config cap can be a memory write through ECAM and doing reset
> through that is fine.

But the virtio device itself isn't expected to do that write, is it?
The reentrancy guards only trigger if something further up the
callstack was already inside the device.

-- PMM

