Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A014A606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cki9JAZH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYttq-0005Ba-Eq; Wed, 02 Dec 2026 18:38:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xYtto-0005BP-CI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:38:08 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xYttm-0003ZY-UZ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:38:08 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 520C7618AE;
 Wed,  2 Dec 2026 23:38:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803031F00896;
 Wed,  2 Dec 2026 23:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796254685;
 bh=V/2clzPFLDtSdLH2d/UQ84KUrQ1yOLFyBz0CySlCrXQ=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=cki9JAZHg7CASlfPVIKMDNW5zEjdonyxgCAAB0OufXxXhOhkiuiP+bCHuk5cVAWyR
 vdyvWa5ahAtM8l//kfEvgqLmA7YJu283b61mo9WuXvnRtUiuJZa6QzUfq9mT/0JulE
 oU3d2eIk3WwXeNBtKjl6zdpYNmZO/fm02KQ3qjpn1Y34V4ps+XqYhLXcSFGN5B/abP
 wSB0ESI5wCW9LP91+ZL4Pm+kdtUIsGr81COCU9ByzNpHPjmLIc+KzVZyFpgAmP2WO8
 ujLaa5P3cGfkJHyTsQ9BHo4YbrR5+VsygWyLir4/LzZYwIZpvF1IXXv+jEn+yN0EXx
 cqz/2hOUO1Jgg==
Date: Wed, 2 Dec 2026 15:38:02 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bin Meng <bmeng.cn@gmail.com>
cc: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
 Anthony PERARD <anthony@xenproject.org>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 xen-devel@lists.xenproject.org
Subject: Re: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable interface
In-Reply-To: <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
Message-ID: <5d5f6b7e-d92b-a553-b558-26ab55b7ef92@kernel.org>
References: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
 <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-566651992-1796254684=:1012590"
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=sstabellini@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-566651992-1796254684=:1012590
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 1 Dec 2026, Bin Meng wrote:
> On Sun, Nov 29, 2026 at 4:40 PM Oscar Alejandro Sánchez Lucero
> <aleszlucero@gmail.com> wrote:
> >
> > Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.
> >
> > Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> > ---
> >  hw/i386/xen/xen_platform.c | 7 ++++---
> >  1 file changed, 4 insertions(+), 3 deletions(-)
> >
> 
> Reviewed-by: Bin Meng <bin.meng@processmission.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-566651992-1796254684=:1012590--

