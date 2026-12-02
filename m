Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DD0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCp6vmmH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYZCG-0007En-FK; Tue, 01 Dec 2026 20:31:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xYZCE-0007EF-2b; Tue, 01 Dec 2026 20:31:46 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xYZCC-0002WA-LG; Tue, 01 Dec 2026 20:31:45 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5819E43375;
 Wed,  2 Dec 2026 01:31:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F172D1F00896;
 Wed,  2 Dec 2026 01:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796175102;
 bh=Dwyzbu267sWq7UqmS9jCfxId+bMeZzuQoPA33VrXYcE=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=RCp6vmmHe7M0bOtXnaeJjelZ6A9AMdRYnmcT+q6e/sWpC9dlbAXRdeDx7EEoapSFa
 I+b1iJT3AdwJHTBWVGE6sVEAuk5QTefHsM2+SRsCzuyKFd3PIO9mGsY1o+juw6Tjfv
 b+vvG4avslEzhhT2pFtp/8cKj/yflXuYMbrU5nte0acgKhOIeXnjxWLbbLydvTw/8D
 n0/28qsCrL7Vz2tnR4uyEMqZzBCHFYNjsy585RMr/od/f2prgk5TO/mZASAiS+L1Gj
 oO29B2bkyPjqsjUE8NHgevLbeFSMd7ZOKeoRHFUIB4t71e6bIDyWwUA2coH67HBAXH
 oaqHkgQ0WJ6Mg==
Date: Wed, 2 Dec 2026 01:31:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
Message-ID: <20261202013133.1e463a5d@jic23-hlaptop>
In-Reply-To: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
References: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=172.234.252.31; envelope-from=jic23@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 06:57:20 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Replace error_setg(&error_abort, ...) on an unreachable branch with
> g_assert_not_reached(), as documented in include/qapi/error.h.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

What makes this unreachable?  Are we santizing CLIDR when it is coming
from a host processor (IIRC Ali checked that we got the host value but
that was a while back)?  Values 5-7 are reserved and who knows what they
might be in future.

I think a bit more info is needed for the commit description.

thanks,

Jonathan



> ---
>  hw/arm/virt.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 0b11f7e..278882e 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -383,8 +383,7 @@ unsigned int virt_get_caches(const VirtMachineState *=
vms, CPUCoreCaches *caches)
>              set_cpu_cache(&caches[num_cache++], INSTRUCTION_CACHE, cache=
_level,
>                            true);
>          } else {
> -            error_setg(&error_abort, "Unrecognized cache type");
> -            return 0;
> +            g_assert_not_reached();
>          }
>      }
> =20
>=20
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261130-virt-assert-not-reached-84c6a3157ac5
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20
>=20


