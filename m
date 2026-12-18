Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0A3606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZDLZnxp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVtU-0000wt-RU; Fri, 18 Dec 2026 06:13:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVtS-0000wB-Vu
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:12:59 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVtR-0007HI-5C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:12:58 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4cd576f2aso13715137b3.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:12:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592376; cv=none;
 d=google.com; s=arc-20260327;
 b=YDGd6TSJm0DLrV+VGurex/Uzjh9OUZoZZstDjZZizMC7ZRSDz7wYfFquJrrgLNq0df
 jJH1aqllymqj6OAtQxBxuEXPUFymACDmEpDayhD1D9MGbaxQVFAbUWQ6e+qGSQl9x7Bh
 +OgyIhkJrmY3q+u6d47W98gnMIYX4KWojvzIoMBZ/W0flMJiKs5vCJfbYm3aD18SaSGh
 oaGKly+nHYG8zBeWcFckHjPV1cYW0FhX8My+aeLfIw1VX39fIKmncfXgJ0c3rh4ZQoAZ
 WquUyGjfM45az9ZUR6S2UGFJJepCFWWzkoni6DnJdiivpqSuQIh0waVWU0fZ7J+Uomnz
 EWUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=sfwJWJXu08g7C0oGjGSvPZR8BDc0EPNFDBz1B3IRxLU0yg4XRLXDAFuq1zsuoLle6t
 pRsT7Q3slm5zAjN2vh+qMZwGa8fv1zV9n7myvOnWMFURLklpfO5YA0tLdSDAOu0l9M4V
 hcStx7qMFLn6LqfNLH2GUdCHILBFOv1Q05rAFDdpX9ZA8CGf4KT6ExfOzxN+irAPIO+y
 1FhX1woiQ7F8GoG+wwjKq15F9WFRYUseEqsj25ixMF89Y6WMrrVp90z9RgANRvZPSUT/
 +I5v2ftLaeFKP5drdxWAHIhmQBzjbGIhc1Dbzb5u8b0rFtJwUGIiu1EloxuczsCmFr5I
 s+Mg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592376; x=1798197176; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 b=AZDLZnxpdv3fCLNLdk5GZgpVN8QaUJdv6fgab0RbGEc7tJFePSXvuJUjZj4g3wDelL
 cjgoxVZ8i4BtAZlcIM8Sxl9pfXf+jNRWjyDht9NNHD+LFy/tgsy0TVqW09MrWeiVm+lm
 nTWeqhzEq8UL3NrAeIAgb7ZUSDA28GeewPg9Wd37kuC0nK9KtMJu/113Z3kfrZ6KO9dO
 7OoRouEfSbKCd9YiPX/w5BRGmJUr5Z8gpeJVEcifPo5tOEB18Z3xZmbUyKZtJ0nOxDlN
 BKxmMSIyoRxgqdGU9ciWfg0KRAUadgtNzeZ52j7sxfHzZzmQ2KGZXYIRJ2vAd3xlrUiD
 oGAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592376; x=1798197176;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 b=gKxtlOU2thQQCwRTeQKmEKibBSvAn5QSTqXrbsH/rU6ehDFlf0YqmouD6aaBwQWqX3
 c2D5vjv2A/C/4ZZJOBukwl3lrX7AaX8V9aOKPWBkvUaCILhSK+FVgVR/kSSGKK0RdyAu
 uJGAS5bQsYWxruHUzfLl8goZTiIzn+5V1dZ9BJ7+a3XOhrqG4tDwuB5AcWB4UPCugpau
 vMP4jjB4f6t74bWyVJJHTQMfBJ2SVvNiwId5k5UsU6L3cTPw/ieJ6Zuq9E3+kyxF7zlU
 U8nSJbUgp+5SDM6tSeaJrhqQK7JmcD3dCEP/4+0lPhoWJiKoRAsephmXqFD3CTDLHEnq
 nrkQ==
X-Gm-Message-State: AB4q+uGv/PHGxwSrO4zZcXK9W1yLnug6k2ckkbpo2Y94KE/W9HmKuGTq
 aC8ssRatQH72rl90EvDMNrVpbQaS9CUCe9G0ocPGdYZ5Gtfl5Tp5BMCg/5ThgYttxx9I55qckzu
 +rPjhLnvfStNCdQANn3CSNwSuFT9RoWduwbBejhQ/EQ==
X-Gm-Gg: AZFdTZcLl8agjjOJx+kzRc1I4uFPo3kj3+uFlhQkvF1t4tq+R/fRZ4oMO7avo+O14Kj
 ITQwCg1dNPEINBqi8O8tEWQ+Epa6sx74aP1UgAJVN/aTwGA+GTHLBjsBnp33FHHfWED475nhlyT
 1I2t1+vCNaJuZgc+kSBneeYKGDmP+2CaurHSx1eaB8wiSTM2/rYA/LUlmdrFRP7N1N2YDrmSEGh
 LUxeAtPZiH97y+XO8kRgwB6CzZl/Nbw1hjusZulQXQdf0d9pLpwCAyppvWnqnx6BA4+mpq/UC6m
 x/wMNWusiuWBUFzcldNxcgNP72WS7EJ/oQY7JfYFfZ7P82/5R0OTc61vW7PK5FV1rJzMDw0lUgO
 vWzCcyE3WZnOQO60DQjsUT66YqgaWtzg62Y3VK8SGukH/nrgPs/IITy2MLfU9W0maU43VLKjTwE
 CYKXEJ+/JF8UoVt4g/IV8VNKFPszfj/dqr/j9eQDvCGA==
X-Received: by 2002:a05:690e:d52:b0:67d:c184:8f9b with SMTP id
 956f58d0204a3-680bd376879mr1481866d50.8.1797592375886; Fri, 18 Dec 2026
 03:12:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163238.393451-1-boxzxd@gmail.com>
In-Reply-To: <20261217163238.393451-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:12:43 +0000
X-Gm-Features: Aa3M54oHK-VbZowlAQh14pzIIk6P_YE1UrBZ2blV6q_pv6hRvFc8Fhx0aR1LYaA
Message-ID: <CAFEAcA-g2NMBGU-hLPNRCMctcoK2yb=hvxcNjwCnzZuQHZk_9Q@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gic: Filter GICD_SGIR target CPUs by
 security group
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When the GIC implements the Security Extensions, writes to GICD_SGIR
> must only forward the SGI to target CPUs whose configured group for
> that SGI matches the write:
>
> - A Non-secure write ignores NSATT and only forwards to target CPUs
>   where the SGI is configured as Group 1.
> - A Secure write forwards only to target CPUs where the SGI is
>   configured as Group 0 when NSATT (bit 15) is 0, or Group 1 when
>   NSATT is 1.
>
> Mask the target CPU bitmask directly against s->irq_state[irq].group
> (inverted when targeting Group 0) before setting pending state.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Replace the per-CPU filtering loop with bit operations on
>   s->irq_state[irq].group as suggested by Peter Maydell.
>



Applied to target-arm.next, thanks.

-- PMM

