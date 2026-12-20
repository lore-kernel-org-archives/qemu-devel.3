Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD58606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LlsSurc5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfFkm-0000tv-1N; Sun, 20 Dec 2026 07:11:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFkd-0000sO-Q5
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 07:10:59 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFka-0002bM-JK
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 07:10:54 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-680a8ef2164so3514044d50.2
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 04:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797768651; cv=none;
 d=google.com; s=arc-20260327;
 b=mVlTdPQ2HUxWtjdO6L6qFbg00bKO1dP1z7BW2G1X2EL7bvm5/KBM/rw+KBXx4I6sKu
 KiKwxYu3X0uTZr7mzS7OKaaoNzMosasXjj07Wt6RB7UjqjTzulsDKOslxEo7wEAKwmdn
 gEztyLHxDaORrUlSPQ/oLvAwHIND91MmVbF5ph6fnlcBas/l60wL9osCkY8fWVrywEwx
 Yc7kbyyxTme+coxSNQTe7ZJztIxZznqmGGXU002JVImnZnBOy+yo09hO+fSOub1BUkVr
 E+LDE/RZ1A2ka8XyGpaut0a2WM5Jrhx5scGStL/q/T+GuxqxTm/AmAgcwAUrn/XdHjBO
 d3YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=oFNwQ5/j7zUshqUBs7ZUWgxdRN/kr4urn+4PMATTx3k=;
 fh=SboaMr/KMrCkf9iOF9y72mCCbwKl0xX8Op8a9EXt7pE=;
 b=A8uL0gmcvp+aeQwTxIhb/bJdFoqTcZTo+zcnjLGFuXmX0S4ncDwn8yVzHIlfZCVgTJ
 B29Hgja99JsNNjDtmxD+Lq/6ZNGSnoI/XnePAjk8niiTxG5y1HO++x50Zwfv47cS5vWT
 r729WpPMXMKQuhoFCLjk7vU21WcrXNI3uehaUTB8RDMwwcqGoVRENiZZv9h+4T8MQMJB
 GbrjmAM42rtzeGKxGM0BdpfcAAUcYZGF4MlAWtBBgkb9bD+y2u80eR1WSQmbn67nKDUd
 /eMhUvAGMVpwJnvHeRUDZvdgssqQb4COlDqW2wk/DgbH9NsdcXJXjzSq7rLJf+1x2kDP
 jVJQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797768651; x=1798373451; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oFNwQ5/j7zUshqUBs7ZUWgxdRN/kr4urn+4PMATTx3k=;
 b=LlsSurc5aG3x8S85JkMbXCnZi90PjPB2pvdcHo6MeCeKPMWTMwd9WWB4qsS/NZoE1x
 lzTJ3wE+mXZKkPYmZ0Ece6NNliJw5mDgafeWrIoP+PInRDZAJ5YosZMNd/kV8zLLNDUm
 PJbI8/ksInWlRtgfNMPej2zjYK9WztHH7KgWSBjK/hYFNIrLC6u3A1nyIyebLGgSuNyg
 UZ4qWiaVfn64dZU/xZjEkZKMuvhWW9cESB2uGGpVUzkcx5R0zS6XTIPpAR2stpn9p5jJ
 lvKqR0XNhQYVyNzfkSnbWMfVNYZhfx+cBfURVY2uD0RjNdj05oVSJNbv3je6kmicREIE
 2usA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797768651; x=1798373451;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oFNwQ5/j7zUshqUBs7ZUWgxdRN/kr4urn+4PMATTx3k=;
 b=XoohnVFtyDJZ0vMHJwaptq0RAZ00kCX2s1pZU1WriPOQKMeRaATVS0FDiZnxkqPaNg
 ++PCX2n6pc5lxUhbdGgtyw91EFVjK2Xr23nBP7uV1UsCUVyKOjty7FMprRVnyEhvCPto
 Cy+79PZwovmbzuHvOjv1EDU2VEKL/Mds9fZUc2NAPs4pAcB6a+H95FWUAu+2MR4xV9Lu
 K83MQmuyKcNzRJaTUJOjyHyIDQTHzrWqlRElh07IJw72YDwH9QkPqIfbWbk8mjwjZOIX
 LloKsTDhvi98061ll+MYuxKjAISTslh4G5j7C0n55feXh8AkPe/GZlHiPgosa32rxz9B
 8xJA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2gmHTZEZoDt1sYWm/RM1oiBrRwLlW4DtuPCsitnUD6j9HfAVaPySV287dnd9+U6cZfwoBD9/DDS2E@nongnu.org
X-Gm-Message-State: AB4q+uFdLlb35QkV/Tadc4OyB1TRXyX7/RyCOWJVHX8FP2vWa5eS6uIQ
 T/9Aq8ZOey7o27Jt8Hru9ghf/nRWN7hyfrL/sAZ0ekRb0+/aPMI0N4U7pJqSn9bRLWjzcS+9WcI
 MmM9jhwQML7rD/smgES91E/9ui4QZKYfXAFKcU4cDJw==
X-Gm-Gg: AZFdTZcghomVqHttbWeURqvBj8Y6A/3oUCXvkRV5Unoy5PnIPfHxp8cTx46uB6fnt+z
 ngtTirp5i1HppUBjV9OOEHcaolrCEMeg0hw/Dr+77s+R2HC2LF9gDj/NtLkFgWBo1WcMpRjBfbo
 O6V0Nz6j5hWm6CPPVYk9FFvjKbTaZ+Gb8LlEDn8f9H+l+5d7kaW3uHeaKLnEXD+CZI/1P8s9YZe
 Cdj+2drqcccXIOJsh02pG47OD1DbB9udykrkWQt43V4rthX14qO8u7JmTvrIyZJH65CEpXydcC2
 AGGcprSn0fcb5DpjQHXHYzAWm+UBFXI7q1KZsrrkB6dSgFNehKgVjRKEX5MDe4Tba1S2liTMdNY
 CukjvA6A++x3fCUwHvE6rPggPMU+FhmJEjE2SCDMhABSZBaQOqazxvur6x6eT7NMpfxPPWzUA3C
 BBPnn8yCyh+y6BGq8Qfl5QKqXBh7zhDKCFOsynhHnDPg==
X-Received: by 2002:a05:690e:1349:b0:67c:7f7:206e with SMTP id
 956f58d0204a3-681da8fcf7fmr1348924d50.77.1797768651172; Sun, 20 Dec 2026
 04:10:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
 <20261218140832.4251-4-philmd@oss.qualcomm.com>
 <CAFEAcA_KZ1o9LbDUaBMryLypvwu0EawRpA-EX3uvH02Uc4Oncg@mail.gmail.com>
 <15950628-e9a4-4ab2-b6e3-c5b0b3c2e6a3@oss.qualcomm.com>
 <e83eabb8ece70ab82b2e12118c9549312cf31f4f.camel@kernel.crashing.org>
In-Reply-To: <e83eabb8ece70ab82b2e12118c9549312cf31f4f.camel@kernel.crashing.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sun, 20 Dec 2026 12:10:39 +0000
X-Gm-Features: Aa3M54p_zjWUPKXwL7jkk4abs4M4SDOoD25RT_3BWy7hLYExfaelS6Xo-ptJKZU
Message-ID: <CAFEAcA8Hxb3k3CSC2pTASRaFVojEDBFSxDnoLDmdq-afNhmkAQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] system/dma: Document dma_barrier() and the _relaxed
 helpers
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 qemu-devel@nongnu.org, Mark Cave-Ayland <mark.caveayland@nutanix.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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

On Sun, 20 Dec 2026 at 06:20, Benjamin Herrenschmidt
<benh@kernel.crashing.org> wrote:
> The rule is fundamentally the same as the rule between 2 CPUs from the
> perspective of the device being a CPU. That said, the guests have a
> tendency to treat emulated devices as real ones, and as such may use
> different barriers than they would use against another CPU (typically
> stronger ones).
>
> The key thing is to understand where barriers are needed. When a device
> writes data in a certain order, and that order needs to be visible to
> the host is when a barrier is needed.
>
> A poster child would be a network device writing packet data then
> updating a descriptor. There would need a barrier at the very least
> between those two operations.

Unfortunately in my experience device datasheets don't generally
say much about barriers or memory transaction ordering...

-- PMM

