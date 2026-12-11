Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635E4606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mOJlqTpt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyZU-0008KT-NN; Fri, 11 Dec 2026 06:13:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbyZS-0008Jv-8q
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:13:50 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbyZQ-0006Ij-SO
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:13:50 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4e18369c8so4755947b3.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 03:13:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987627; cv=none;
 d=google.com; s=arc-20260327;
 b=i1H53sWK+hR9+PyFEAnEzgKfEpNRx1JWDR5iMe4fd4S72uXadSKqQGrwzJOcqtSrJc
 0FPoxBpz62qXmpzgnC9pgU/rvL9278WAFSsiZI7+OijC3VPAlCY2/wC22NyZbLR/e3Wq
 99WEX0Kcs2O6uJ1Tzzv9cD9z5yzMpQPcohPFL35fshzO/FUCdU7wnksnkQf4DAVaQ4TH
 j/xA4cN6j66PNNqzOQhmYp18uYFsDN2SdDdDYS4eEOFwkRFn9GGUcbbEcWNOkRZX4LlX
 8miPM6iMVZHdg0AWCxZwy7YUGHrBLmTt254/4i4htACyof6X7RP+wN/7xazWynhzeN9w
 GgzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=iMXG+R1gGqZwbwaL6Nn7QVJcx3myJO5GiuNC+1Dr1mE=;
 fh=RLtHRA8FRi/GX/djQNGHOMpRlKbX0sazGJm1hQavaZo=;
 b=P3oYulRzu8Yi3SQnVwIOhxowgCax2Pfoib7CHMuAxsBsDkSI83reiKJiBogILKypv/
 4wcTg8O/wp/dxnTaXm03oFu7/aVVxiLiPofuw51oY0s0pwtCWhPkOVFF/Dj+pphh1Ly+
 J0M7b9+nL2mXd/h5L0t75Rm44/xXCHi17PuUuTYo8IDjLVEjDKdaFUlv2OPQ5e2f8K5K
 wtMhyoUNdpB+qUZTsdXw8GbC1IfYGghIKmwphkwKtQp0envXXO+s7gzl41w2sVwelNUh
 05umMU9ijBujxLZf9QHK1GUxljSTEDBEjcgx0wvRRlwGJ4Sj5sMD/agl/r7OlC6UPDkm
 u34Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796987627; x=1797592427; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iMXG+R1gGqZwbwaL6Nn7QVJcx3myJO5GiuNC+1Dr1mE=;
 b=mOJlqTptkZBK4zSFe5IPp6LvzTSF+RQkuVtitXT3qlBMhTUuIEw/EYwV6x4BOs7b1t
 sEn4hZDw89+r6ImzcPfqn85ud7IVJ0HNbjbX6WxphReXLP46jQ1yw7S8JCtvd0CLjUZc
 ZQUmJZBe+vMbtkltiLs3fcHZgUrYf9qTyHw96Csb+aazZiNHkPN0gsh5LglV+y35Bu2/
 JxNijmUI3EXe0PR80EE0QTJOq/lrAYvyrpnfqBgtZycsTs3OuyDTU/e+w42tkUnjLMtv
 k7f1TAteH5VVVQhBIjYufD2zz+R56j1I9Bkr6V9aVKu++Jfc5P6v68N5vYtVOsKgJlYy
 o+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987627; x=1797592427;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iMXG+R1gGqZwbwaL6Nn7QVJcx3myJO5GiuNC+1Dr1mE=;
 b=RFSAUzwhlXCkkvrvQDeMzDNbRBxopyZcCEsd7x1yI8QjnC0hP+O5zgbqpozQNJW5G7
 9IphY7pesF84NJpXo5bsYLQnPoCnC8KZA7tjj4BtOEhJiIzNeBZu0DGq1WX9ZglGi+C8
 PosNSQI7QsHDhcQYsmOWEneLxN66apBQ8+ZYYByjkpX2q/3wsDHwoAHD3sjXiHwUvE67
 yh9Y6NLEowvoiaDjzvhzVuE0DTNoxlN4TfMmoR/AR5Ii1UIbk+nt5cGd3JQq8RjuK0Kt
 VY9fa3MKwOm40hp7Nn4eZA6s815/r55m0ju0k8FzZ9zVMN+ZK1rKDwXP2x8buvnbZo5i
 N73A==
X-Gm-Message-State: APuU4Z9FszjJAbEyGHfv0UYwJC8i1/5g5aVUmM//yQm414i6IyrnzSbs
 Uh04bzme9s06CrBW75Ww3T1yAzsz8bznUnvckKpyap8N7+H9+Z8rna/ycuwr3dfoqVBblBXhaOl
 +d3/VQkhAZoMacTL8pZ5KqimK3xWcgG8KGcIeS3FH8Q==
X-Gm-Gg: AZFdTZdNz2jNM/yfqPBnIZ0CgM09SvacI2GtsiGC2KdHQ1KTlmvUcH78PpylXPC2ZAE
 igQ2BcbA8jD0RRkuVBk8tJxx5lOvjQr07ajj55IhgomtL02t9qS24uy26493ikironVPcpSvQwy
 PME1XeTdDUybpgTK9zPV7hrAWD3Z9PFsiHvsJwxzLi51bUtLCL/o+BYteGYzfq2Z2Ifp6mNDWDr
 awQRKI0ILzNewe4VG1GBIhXOc1yyq3S+tc6DF0eJHaIk2fdtyJ6U05kwr/SbDWqbKexxaQ9Cvun
 1CLgDqBsUTcZv+n6E38b/Ro85uYXx/nxVfkD2mzsVe+YrzPxPLeEoCtdo0RY2q72GBFhM5QjHoL
 5w6dGayhEQR+32meIWhhYylp7ycIy0fNIsyGEXadrnRZXfK+1dVh+nwPTovEu57E7fShVkG3vRl
 wn0wrfrnD26ASAYJED/T32
X-Received: by 2002:a05:690c:f85:b0:8b5:6331:7986 with SMTP id
 00721157ae682-8b75eafe817mr10868117b3.42.1796987626576; Fri, 11 Dec 2026
 03:13:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202104935.29518-1-afishman@redhat.com>
In-Reply-To: <20261202104935.29518-1-afishman@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 11 Dec 2026 11:13:34 +0000
X-Gm-Features: Aa3M54r5ftcL75Gktw7hiQA7uq9vf7hAv62Y7xfmr1kk73Lxb47erNf2bbTfjv0
Message-ID: <CAFEAcA88MG+c_ObqzMmNdu_fwQz_+pyizeKEFM_GdTBz_VJzYw@mail.gmail.com>
Subject: Re: [PATCH] virtio-pci: add a PCIe Device Serial Number (DSN)
To: Alex Fishman <afishman@redhat.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 10:51, Alex Fishman <afishman@redhat.com> wrote:
>
> Add a 64-bit x-pcie-dsn property to the shared virtio-pci transport.
> This lets a user supply a stable PCIe identity for endpoints such
> as virtio-blk devices and virtio-scsi controllers.
>
> When Windows processes the PCIe DSN capability, it can use the DSN
> to construct a PnP instance ID that remains stable across PCI
> topology changes.
>
> Signed-off-by: Alex Fishman <afishman@redhat.com>
> ---
>  hw/virtio/virtio-pci.c         | 7 +++++++
>  include/hw/virtio/virtio-pci.h | 1 +
>  2 files changed, 8 insertions(+)

Can we document the property somewhere ? Otherwise nobody
will have any idea what it does or what it's supposed to be
used for...

-- PMM

