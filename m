Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6DD606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ANy+FxAQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd5GF-0007R4-5F; Mon, 14 Dec 2026 07:34:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd5FV-0007NQ-9A
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:33:56 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd5FT-0005eC-LP
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:33:48 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so35740897b3.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 04:33:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797251625; cv=none;
 d=google.com; s=arc-20260327;
 b=qR5kira78/ymkIbevqLMj8tneC846w5wfKzmUYem5s884w1OlBV0LelFX+GwWLf18+
 mTHbQW3q6SbqdZ1PIJiElVhbopjWiNYKn1O7j0QkWPHCWB0245rFQSeKXtzdcOccFVVv
 gpc4P7xkWwRxBE+BCHEZPeX4jJckYYoNFZNJlivYD/wvVtkhsMghnnWyL+93uplckWHO
 Dkljhs9PmODPAXv4dg5gC2tJVu2Dm8/IPwYL+KyjTE7kPpwRBXqUyvE8Hjk67y7v+HNL
 gi9yG3oWuloVKoXfQE53Hj8gEA63ozDi5wi/bd8vZiE5WYwvbiQ0cVNC0IRX4uHJ/kz9
 ZPew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ktd0zAqu/lmF2FkXUbqEqnX/HZPKmBasSBEpUmPQqlA=;
 fh=7Hf7QeSq5ke29efrnDU4wuiUCBDI4zlLtXV7nh2fGg4=;
 b=q9QuwuBqE0++2rgzR30QpaFqibIFwz+Ii2uHyoK/SxZM5xd8e0ihA1C8afjFmRSdyx
 6SGFIjT475k2H/IUv5grjjU3URT0aZth99gU0nzYGQJDynFX7PU/LVI9C95XK+FwPhBH
 MxdBRIe7MwSkclE3SFqycOEc1XYQDKdUcpkyxyfkB8EmurayzNXsw1WUFhcgpgfCDlb6
 xUQYk0faaF3MNqToinhZNpg0RVYWx6jR3iAwoNYCXgSuwpxm4mD+zh1ZVkpRtpPOm1Cf
 WYI8Gj5CIOUgljVQdJrZWfQGpmcpPYwEteWw4dlZOW1FwX1VtpL7GyK3CZxY3SMNgeYU
 aXWw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797251625; x=1797856425; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ktd0zAqu/lmF2FkXUbqEqnX/HZPKmBasSBEpUmPQqlA=;
 b=ANy+FxAQ9uqsq5CYkFc2bub9l+is0aOtdncpG7/l/JTOCtheahplq1FOvVt9jQJUyr
 cuXt6oEyRnDhSyewU0Utvyt8gntIbI46BTl6GCddHNcMN7J6FWP79CFMr54xz+EQOGuA
 f/Lyd7Z7MyJdxT7zewRFNmFSWKhaLUll2BS6hyOxM0u0GKFQ1mbcVsRH/oeT23XdbMc0
 Xv31sW8tVXsQQys3Ngna+TcsXXLHjYmgLEQqpnBMtklYwAQyO2AULHFvn+rZTrv9m4KD
 swPLKikKbIbqPNHBLgPEVAaADGP5GSAW54HFdpua7e6XGsG/1RAHauIqFdlDDiP9f/ht
 x8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251625; x=1797856425;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ktd0zAqu/lmF2FkXUbqEqnX/HZPKmBasSBEpUmPQqlA=;
 b=2HOlj1X72UiRbrqhxZB0VLBZD2u2MvVVSIl7vzCFAxjgrki6duLCMlen3ZmZ0BTgPA
 RvH4gCT3tfgHSvMnCNqrAObRiFlrVxIVLyGbaxxLr+Vs1WsZLiuZlSd6KsCm6KjfWAPk
 5yEu+HhQUvrbJ7PTikUtPF++rplzzJzD/mjPqIXBvhn5fUnyED6HT3J7y9pULY7KADTf
 s2cz7QwD+HNTfhjts1SWihNrJ9fi0wK/atkJoigHRbYG7cKqdKkUK+/kZ3m7UVUesYs6
 GjbiVF3PGMRbVAcxDPlsrQ0zt90El+n4HTwu6FhaUyhoJuu1PABTxzle+0e2ZxR/bJFf
 F4Sw==
X-Gm-Message-State: AB4q+uFUwCLgr6wsfrSlqfag9ePyhb2q7iCKafGOyeiPyPLGKRJlBVht
 VgL8UdFcXzHe8x4ZmV0wsaQj5lGWe/NWst0zBJBW59psm+MtCKn9ozacIPZOeRxzjAwpzkobb6H
 9yRhxMZMbYUxLQedlH4rdjd+7iP776nTRz2GXdXbxdZBvKf7fhrrDocM=
X-Gm-Gg: AZFdTZdLZGVtHmouoG1UCCoZOodwy104XUYdcdmXubVBIqao9zxQFYL1hjNl1G7ScpO
 BaqZvXEtyc36R75kBbRhyAJnY594qVC7qi0tfc0qApjLlDrxp75/vhbf1W8sWsQxqL2NRorjn6Y
 qKqkjOvyPjx1J78A1F8/I5595f9LTKSEdpd6KkNWgY5zCUqOO3B5HtqdeNDjPtyFWbjVwz+6bvD
 saVCnENfZnb1aiIvKrLwiTC02f7ho5MOjip6EM0VsrTLu2v2aOjGXaz4x4wm8SWAxEO/N4v6vI3
 wRJWAlWSbrOEQSO+l+J5ciA2PjfSjsy/VtV1culgV3fBFeodFeNnh2CisF/j541VNSmjRKrVOIY
 c7xMMks8Blt65JHgvU5RPWUaH4g12DUSyNNuTbGIPAUryip/NVtMHUHydumosG9Jd7cvW+dMWax
 MATZBLGrLM5cKg4tSnNTGo
X-Received: by 2002:a05:690c:f09:b0:8b4:d6ad:55f9 with SMTP id
 00721157ae682-8b76fcb2956mr34743307b3.16.1797251625109; Mon, 14 Dec 2026
 04:33:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
 <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
 <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
 <33afe20f-794c-4d04-98c2-cf28a9808d1f@oss.qualcomm.com>
In-Reply-To: <33afe20f-794c-4d04-98c2-cf28a9808d1f@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 14 Dec 2026 12:33:33 +0000
X-Gm-Features: Aa3M54qxNGdWvge8bI9dQqnC5F7_ZfaxT6k89qPaxSexjO9ccOORbW78oUeBTyg
Message-ID: <CAFEAcA_OUBx7qQqOm5biBN=KwGzoeiNBO5STLh22ztfdPtb6ZA@mail.gmail.com>
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1131.google.com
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

On Mon, 14 Dec 2026 at 12:00, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 14/12/26 12:49, Philippe Mathieu-Daud=C3=83=C2=A9 wrote:
> > On 14/12/26 12:08, Peter Maydell wrote:
> >> On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daud=C3=A9
> >> <philmd@oss.qualcomm.com> wrote:
> >>>
> >>> The AGP and internal host bridges pass their pci_mmio and pci_io
> >>> regions to pci_register_root_bus() without initialising them, so
> >>> mapping anything on either bus (PCI bridge, device BAR) crashes.
> >>> Initialise them as the main host does.
> >>>
> >>>    $ qemu-system-ppc -M mac99 \
> >>>      -nodefaults -display none -S -monitor none \
> >>>      -device pci-bridge,chassis_nr=3D1,bus=3Dpci.1
> >>>    Segmentation fault: 11
> >>
> >> Does this mean PCI has been completely broken on this machine type
> >> for years, or do simple uses of PCI devices work by luck?
> >
> > Board devices and -devices work when using the main bus (no 'bus=3D'),
> > the problem is when specifying AGP or internal bus, IIUC it has always
> > be broken (since v3.0.0).
> >
> > Reading further, my patch only prevents the SEGV but the devices remain
> > unusable as the CPU can not reach the BARs.
>
> OpenBIOS only uses the config registers at 0xf2800000 (the main bus)
> and never probes pci.0 / pci.1, so I'd classify this bugfix as a QEMU\
> CLI one, not trying to implement something nobody will ever use.
>
> We could report GUEST_UNIMP in by replacing the I/O config space
> handler (pci_host_data_le_ops), checking for AGP/internal bus and
> warn otherwise call pci_host_data_le_ops.write.

If the buses on the real hardware aren't something you can
plug devices into (I guess "internal bus" at least suggests
maybe that's true), are they candidates for using qbus_mark_full()
to ensure the user doesn't try to plug something into them ?

thanks
-- PMM

