Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2F6606B0CC
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N5wTqibf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd3vn-0004R8-2V; Mon, 14 Dec 2026 06:09:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd3vM-0004H0-CR
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:09:00 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd3vJ-0001d4-BK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:08:55 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b32daac9d7so19311627b3.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:08:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797246532; cv=none;
 d=google.com; s=arc-20260327;
 b=LctdY7HtaQnOtJ2X5ppC/fFTV2se8iiCUgC3+Hmk6DK5J5XBvrJPReTS2oRnCLUBav
 KFNp5H1kVLfhKrHLDo3CzX2x6N343EMLEoc+WHFoeSu93VhTtaF/wvJUyO3yR4+3mLSR
 Yg67K2PZso7mggvKJbI7jvEWfpEaLO/4nIaN3TPF3k1Na9GFwiO228uPDaSQ0iCkUMBP
 0R2BLNiKBtJhfTobtUjt6rfpGpnnOFnqfD03WFkMw9iNjZuRv/CJvtQ0dRD2ujlPcjgh
 85z7h2FlXU3DcTs4UkXViNBjdltD64hdencFtQZKnmC88QTCQb9BMuxaCBhaK7+h8OSO
 Qr4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kSwSMF/7rMVrcpfvuIyzW0JTs2rgO6bhWETA2FDCQwU=;
 fh=7Hf7QeSq5ke29efrnDU4wuiUCBDI4zlLtXV7nh2fGg4=;
 b=ZoKu7cSlw2FE5O1uQWohU3Y1UYoIQlYad0Z2S+phWTJLTnzeRGWicDoRMe2l7+fliF
 QwxnapgVJnH/ZyNOz/x2HdBdSRvWIrvE6k6cQXxGWxs7CWsAE8yvuoxalRCtmlzfn/QE
 Ya7vBdVYvMlYKc94lurvwaZ9aGdLqxtgFUxj9qVTNxGWfX3Mrc7aenQNKe34HQ7BVMci
 ygFFm2/oaBxaa22PB6zYlCuOiqo7aJyLLzXXKWhG5KFR84MXUp62uyvEt1XFj3AKLkVW
 gcsmVSCYoamNK5EUVdi5qztKOdwQsE+F6eVOVkjbreDfgHw+4Qg86pQrxd1iETN/u7m3
 VkFw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797246532; x=1797851332; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kSwSMF/7rMVrcpfvuIyzW0JTs2rgO6bhWETA2FDCQwU=;
 b=N5wTqibfgDFtQDSsn5n04vX5GRy/AN+yXc2yxVI7yq4QezqyNh6aup38uDao+ZxO9O
 bcg4hAOK3MYXuKKnyVJNSyoN6T2RYh5AqPzCStLHdcHQsOX2a9EAXhGVFdWdFSpen+Lq
 ig05lBPhuBy+1eFRdaqMuTdhlr5DRRnJMRCzRTnq4UZVjVCQcgf5o1xUD+493sjBA4aP
 ypvpQ91VtGUQSPP3KDu4Q8gztXyb2ADYKGQcwRMSRowNNkB0WvPbIzzR4lWRC2guYGM3
 Zhuk+wkjh2nTbIQE6vP+AXFdr5Od2mCb+9AiIiJJHn7jLlVuwBuJWiQXRO+E0Gv/RApx
 cT8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246532; x=1797851332;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kSwSMF/7rMVrcpfvuIyzW0JTs2rgO6bhWETA2FDCQwU=;
 b=hGfxfivfxQn2DJl//DBIqswz48a3+XcLc/Fk8sj6YiH2WRcXTP+p/etqSFUmjAxzzG
 YazfEod1oGbnG+O9WJEIhUGjHGTzW15ikqsy9P1Sam5EA5QElRlQJk/YbHslZ6yVOnds
 jOP8ZZ077Lu+TBDK/ZFoWUkCYbc+guRbIf6PLlTXHe8SoFLEcwF9uTcsxUW5EH4ladkO
 D3Mx3BKpEptl4ipH8jYkso229Hxs1gnxoyuFVL5sBRVzK21m+jyCUNVRDhtwUi9YMOYx
 UjXKPHpvGNCD/Ptf3EGjkNykhYsduezfmiXW+ppVd3nCK3VqfcBNETfKysIceYs/otr2
 lpng==
X-Gm-Message-State: AB4q+uHsKEicCsxNgo2LHtZ+j5gZ453CxtrLQeVADGAum7Dz95WIfUbt
 5T2KmRICm644yjm5h6D8aJnmRGw67aHUWE925ek714oHVa6wlBXMZEECbpMlwMLEz4Nd+CJlHHI
 g/E40WelUz5Yg0tDinBFQk0GMx7fm7NtNyPYH0pghlZWOE5J7lmQAU2k=
X-Gm-Gg: AZFdTZdtz6hZJKfTneW4bjRB8JzSVfc688NdE9fY5qO/cCwIhgO59W9uh1t4xlZ032+
 JrXForOoXLSM3gySRvUWSQaUeCVAvflUaYU7aSAgq86lsvnvCpDwhSBEgg2NVPpd3BB41jCCzUa
 gXwC6UEGmeacyi+DIFcg9g8HdLiCiyR7d4eSU9tbiLx8LUHTzl70LWaXq4yrfMMha0Gm1UqEXp/
 GLH9MTANPO5N3sDo+XS52xK5KQei8mdBO3MyvM0r3FKQEjr5wUTicFms5/PXymAZkYaP1MzzAkH
 OeUkaLGrlxYfS5HZkeDUD3NAhGX35IhQd9k41VrVhoKkbG94XkrstlA24ur5cDl8o9uMx9XN3tS
 0YTQ8D56/+C1aWDKMcu2Wpim3fN5bhy1Gwk5mvT0zfw+nL0bqpxdrLnni72EiSgONx6BZCiXVyR
 +rApIuXufOZNmuxoDDL6fN
X-Received: by 2002:a05:690c:6802:b0:8b1:533a:e19 with SMTP id
 00721157ae682-8b76f3d51b9mr37158717b3.35.1797246531524; Mon, 14 Dec 2026
 03:08:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261214110519.52206-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 14 Dec 2026 11:08:39 +0000
X-Gm-Features: Aa3M54rhlKplPHKEdbozzVuNwuBdsbRE0xCVVMwHhQumGWakFvi728ydEtFs7C0
Message-ID: <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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

On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The AGP and internal host bridges pass their pci_mmio and pci_io
> regions to pci_register_root_bus() without initialising them, so
> mapping anything on either bus (PCI bridge, device BAR) crashes.
> Initialise them as the main host does.
>
>   $ qemu-system-ppc -M mac99 \
>     -nodefaults -display none -S -monitor none \
>     -device pci-bridge,chassis_nr=3D1,bus=3Dpci.1
>   Segmentation fault: 11

Does this mean PCI has been completely broken on this machine type
for years, or do simple uses of PCI devices work by luck?

thanks
-- PMM

