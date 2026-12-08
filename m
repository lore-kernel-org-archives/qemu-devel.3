Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE0B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nDmkJ7TJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazQw-00069s-Hj; Tue, 08 Dec 2026 12:56:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xazQu-00069U-Qu
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:56:56 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xazQt-0001Et-6N
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:56:56 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4efdc8c20so995627b3.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 09:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752613; cv=none;
 d=google.com; s=arc-20260327;
 b=AZhgQreXSyVc3wtOOyNIgZJkGqqilhjc8vjW4X4/q7v6vBHGSxBDAWMrxmo9dVViJL
 WykozOj7A3nQpY19H1jrYX/HSBDXWlhRTC87IJKcH8Y7Jz2RgqEWNbey683hGwF/J3MU
 a7iBcQROysOjpNiIHxvVCS73FVf/gSOnF/g8l8LrjQSUa/D+/FjT4ZxfjfMW7hiBHAa/
 pu/aW3y2GI2BsHIg3EAgHow58e/W8dfeTnZU05esLFJgmZXFXaUvMeRJwNhctD6vHfrj
 WU+mvkUOnVJMlKOgiT4YRoxPgnpxDboMdhpQEcP55AJAQ4yowIX/wgWyuvWporynJCkh
 K6xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=FXrVmgKdhsHJKk7LA6+xD/sRj/bvgp8ixe3/vn6fMKQ=;
 fh=gMjfbdOkdsdyugoyuRb6DYWE7E1DjTHLX9jbWQ8ybu8=;
 b=rP9XnHSJcs8gqstECLh+IU1PFt6tcDiqV43tOInXGFPKPOKi1qyQkJuCWH1tZyGp2F
 vQZRPpwjhAnsnQbEkhs8zJ06sOidLCodYRGQwQBJdj/Rxf65D+5tYcW4+DZBp2LsBvim
 IdpDKkwYFfP2nC7lNKulu/3dyQg2z3NmFvYVqZIyqgWP1xDXklZfRNig8KnEnofGxExi
 PCipSmogTFG50p2jqYGNZeYhAq72vYfgz/KoIQy/MiOtlSIT55C/PHUhWqXIXZQ951xd
 LSnMN5jTfO1kvp1+fxuc6G51Sl1vHnM1qi2CpKlOveEdyqDjmbPo0GyLDttaTyyorlGf
 dIiw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796752613; x=1797357413; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FXrVmgKdhsHJKk7LA6+xD/sRj/bvgp8ixe3/vn6fMKQ=;
 b=nDmkJ7TJO0bNa6J7AYrFwgF5uYmtIU3ct5kqAgkW7aiZsAHPsAIiUyCD6mNGnVH/f9
 FcohzjsGEJHiowVvbVRGsDC5ESDZlnpZ4AA2gF0PUFm71h0vftxc/Np1UD+45W5S+HLR
 XoyV3cQ3wNaOb10M5hzZClK81OwXUAJKmON+g6mYrFYVczx8gUlJKEdk0nK853Ce09wy
 8Tdkwu3YKXlPTBIkJP4eqLU1lSD0V3R+KkE5ayerOsrjXZFJ82l0dTm7yY8jSVuk8S3B
 ijSHsSfN361AzS7jOfeq6FrolO2rxlWZN7ZDpjAKz99TwUwCiWJjlK9APqG80w4fVYyi
 hJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796752613; x=1797357413;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FXrVmgKdhsHJKk7LA6+xD/sRj/bvgp8ixe3/vn6fMKQ=;
 b=pB38ud1RhdxwblhXl4EijL4/Xw4OK2DoCH/v/K8ZeivFHDmVkOC4uDyyYO1e1YmsNx
 J8n7DMBhHf3hbm/KpzGCkCawrGhY2cV4MLsrVatcFdgKcPND/B20f7VY8P2YLeQUDT8I
 MEhE1qGmx8/kQ7QNo40zJ6d3vBxrw+59zQZ28UiROpFfzhRpmN54f5Fn/sOx20LbKUzu
 GvE9/VqfOFjCKvr+1tD5ahpjsJPPEQkYShOSvsPOt1Nxvd4jBxf+cf0dq8DXejmGoRY1
 /hdA8Zn87uOs/0k7hAYaZkqfZjhxqiShC5Gpq0nRTqje++W3H+0iWeM43JMGmye2rdFL
 gnwQ==
X-Gm-Message-State: AB4q+uGyarXwtzexHgmOxP0w8Dynfzy9HjAy5one5+2mC0/09zXtrtFe
 RR5gTnushRMhqNmWwqqPhRvBySACDhB7IvgEkrIWAuaer+WvntRTSUunojpQBxa6bSFyVQIf3I7
 BjcOZVBFLyxpXgMkvYr5mpyKMzccZJK7R6YNTm6rkNA==
X-Gm-Gg: AZFdTZfECmLsb58H3dzYfg9Z1qrF6KhXLwEKYsQdGcuFGXchG3BLYUC5BkLY8qB9dsK
 JZZUuiE2N3Da/mqKnN6hy18hv4XkuWG4be1jZ8eO28hvsAJt6USXmgWYub9eLBeK2lZXZssbQx4
 92wZI4uf9yvXaQKTw3bDDYkCW6LRkHEF5Yks0qLgtoPy9mmybfYqLbDFncOUSGvkvCysLu0aMFV
 53BkEXYuAjDYZQc2JIFv2hI7aNNT+CPKQ426MYMYUC539ADcM64NMxQt0vz8LhT6F4rVnGd1Ozq
 +0948OZCn4QHDS8x8NoaLy2/v/QH+oGMfRgWCPEqV083p2gTdd0v3BCMXcEGSR/Cxn6n1ifdWEV
 RcDcynX6Svv0ZIIQIvZV4vs8v73L9WvWONtixmqWmy7BfNU6SCUk4tbvHe5HisDDaB6V0lt7PK9
 9GNqr492fjWn1dbeezqUMn
X-Received: by 2002:a05:690c:112:b0:8b5:bc99:8603 with SMTP id
 00721157ae682-8b735b6497cmr9577b3.53.1796752613372; Tue, 08 Dec 2026 09:56:53
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
In-Reply-To: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 8 Dec 2026 17:56:41 +0000
X-Gm-Features: Aa3M54pMa--0F3Y_yahD0IYXZvtuxDzGxIWdeDxn0xeOl2TkFc03jnnRncIzZEc
Message-ID: <CAFEAcA8JqP9KtvchHCLxOO1O7Z4yo5ZjsiJvCKRLvDNqBCK_wg@mail.gmail.com>
Subject: Re: [PATCH] pcie: block DMA access to ECAM
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 at 17:42, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> PCIe devices normally should not be able to target the ECAM with DMA:
> the PCI express spec says things like (emphasis mine):
>     For those systems that implement the ECAM, the PCI Express Host
>     Bridge is required to translate the memory-mapped PCI Express
>     Configuration Space *accesses from the host processor* to PCI Express
>     configuration transactions.
>
> But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> can issue a memory access can corrupt PCI config, triggering things like
> reset,hotplug etc which we never envisioned to be device-triggerable.
>
> To fix, add is_dma flag to MemTxAttrs, make DMA helpers set it, and
> make ECAM reject it.  This way, device accesses to ECAM fail like they
> do on real hardware.
>
> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> CVE: CVE-2026-144214
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

> diff --git a/include/system/dma.h b/include/system/dma.h
> index 82e7ad54374..e35136ce475 100644
> --- a/include/system/dma.h
> +++ b/include/system/dma.h
> @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
>                                                  DMADirection dir,
>                                                  MemTxAttrs attrs)
>  {
> +    attrs.is_dma = 1;
>      return address_space_rw(as, addr, attrs,
>                              buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
>  }

Lots of device DMA doesn't go through this function, so this
won't catch all the cases that have been reported.

For concrete examples, try bug #4889, where a virtio device does
writeback in address_space_unmap(), or #5108, where the write is
an MSI-X interrupt via pci_msi_trigger(), which uses
address_space_stl_le().

I've been playing around with something today that tries to
extend the use of the MemReentrancyGuard to catch these. I
might have something postable later this week.

thanks
-- PMM

