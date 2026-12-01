Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3621F606A680
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HbapI12f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHgp-0003zT-M7; Tue, 01 Dec 2026 01:50:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHgm-0003ua-Gc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:50:09 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHgl-000864-0D
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:50:08 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67db763cec7so11581947d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:50:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107806; cv=none;
 d=google.com; s=arc-20260327;
 b=SyLhhDqsVJpp4YC+c9sIlHk3szdT55t4dlG1J6rYZMUXnV62IBDrIKOOZS7nUGxJqX
 nkg9iLUqa5eJOuGdzO3Xk7e+NWa88m/pnPB1oJhmwQw43EcYGRh8rsxktEh1bHCAuhYY
 P9BQcZAddeXI1PTkGn+BmG+fEpHZWH5UEUJ+gepCBuBSkp3UGv91Bm5YiC2X3jO7ZTIw
 R59bCwNi9ATk/kU2fotp4/nt4z6Qkh/3RocRAl9uHU9diRtH3gSQNTPxLZb4UfV7B5sW
 ZIgYXlFQhJQsn08ZdgPpn0Jrk5E2QSAVX+cn+xMGWAJhqXVHsreuZt/T+LTTUhZRkmPb
 Ni5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ee+FlqNlKBvErvSHZWtcLrowi+HDxtkws+wfLfZ08lA=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=La9LsUwm3HojgLo+gO6iIMiLnJZCtlhsDAR0pUhPsAQY36bRTltoZejpXEiq0ESihi
 kfY7e4lPRGYknu2IjLWbM0XByZLEXM3UqrKtm1DXDfSvVtPN3cu3HF8DwO9gGUrfeSkF
 s9uoXhmuv4WhLMxSTiAe2a21D3PDJnlMZ8FWgccM+nMfa6H/3ZTzJJOwtQvQ891XhAQY
 pbmU2QdXescmnHrHxomQJudhAoQWql6Y70cjBNbZkYjsVT19GeQ79K8XbfaGUxFUDRYu
 OtOnmtVEUxQP5B3IYjRYEK6GztC1S3BOZXyHDhmstE+eVgt0M0Y9q1lMWJQMQ1sV77dX
 VrXQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107806; x=1796712606; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ee+FlqNlKBvErvSHZWtcLrowi+HDxtkws+wfLfZ08lA=;
 b=HbapI12fK2LHyh8pu9aQ1IafnSOAyd5n9gMiIT8JMHz92a2NY2MnDkDuW1EioDxGML
 yRVHGjGj0A4lQL/A4SaHZrk7x1fuwnHvwbjumDm8JfJKC1J/L/z8J7gxGKvJo6+LiHKO
 IjNX7o657KNIWoBNYpaHXfGX/Xs0XM4hnoWPyexSweYtL4NRa0ByTgDxiRnGAPolkhiC
 WUegoXVig1IA9+0QhSYDbS00RaVPDfvyh+hZoAl4F4NNjLUqpmDgAaDtcJYsqo+xwZQC
 u2NTW8t862PwXsEJx9IrRDgPmHpB8PJrgMy/HcuMVqHKsEcsHV2vHXRIqCoDkA0b8SvQ
 9pZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107806; x=1796712606;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ee+FlqNlKBvErvSHZWtcLrowi+HDxtkws+wfLfZ08lA=;
 b=aDKWPqOpDhI0VnT8Mm5jckFq+rclTa4ozUzwQQIL9fyy8QfqJ0imPcJ1/sqdE5M1ll
 y67kmH4h9nhheeJJILR55LbuGZXncNTBs66a/F/y9/pOoeOeKqxdR4JFnfjrYxMiUcuC
 ZffFupafeAtCyB7Kur1CyvKm5y9rJ2+HZYSI4uFzf4YfxjLcLCskDbSHAgZ3O2aYAPlL
 8QimCdGHAWJ0lr0OYs/Px+gAoMSUCSx4vq6vi7csQtPFGLoCoYFA02E8P9at13dHyJdi
 o9g/Sh4k1pDrTSBUSM7FgySmB2C6d8SghmBcCN78vorVY0sJQjp2wcS9wZNpqvqEPoQ0
 SABw==
X-Gm-Message-State: APuU4Z/RpIJR8v+qtGGuQJnke2fpzk3bIvLyPJ4lWtfvnpGOay7L8Q03
 rh6aYli2e1auYf5Nq6ffGszVx7KbEesxnp62C6Y//92ozmcgTkQQHTTHdO3WCiewqu7lxTwxOBH
 QApZ/MuVzrYQ8u9N8nRqGcqDBk7V+1kg=
X-Gm-Gg: AZFdTZfzSUp2Q9bC8fd4LsVmHfwijlj5E/jcZc31+3SMOXqwrlr+noUuR/6Z73ZzEHg
 dSJQCEpzKK+bxUblf0UQuzH02coMnFnxT3EWDirSJZgxV1Wel23bYNQ42LP1H/7Gq7n7Em7PY8W
 S+w0RxgTxP7KH1wAX43ndnuGF91Ww8FaypFhnPS13ufAH6Fo3VrPYXClXHcPnKLHRVODJHX1V6q
 OSAlLuFhoh8WD+YpZqQ/7HpiFuPV/KFaZwZcguhvZlv4S0jXZoDSU/2K/CoSAHg8jJaC25t21c3
 KGLYqrooNZiLiJpdqj8VE8KfTVk8N7aUPnvMRRIBkUDeSDMcIyLBiuDYQjTyuihp/E8kJBpqDzC
 /MFRZlSw89B8oH7Ogv8P6xoTg2QHe24qKkawa4uqrcHooW7pspz/uhi5Y9rAU/HScjVMSzVI=
X-Received: by 2002:a05:690e:bca:b0:679:f885:cc16 with SMTP id
 956f58d0204a3-67df447f832mr13862017d50.83.1796107805931; Mon, 30 Nov 2026
 22:50:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-3-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-3-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:49:53 +0800
X-Gm-Features: Aa3M54o_RnBvNrkhD41-B2iDdvP0XAAIySv88QzaZe1nRWHdjyX_vq7pL_9jhe8
Message-ID: <CAEUhbmWsA3kaqCDZX=WDV75txENKdDTwP-vnkzFUXTL22abxVg@mail.gmail.com>
Subject: Re: [PATCH 3/6] hw/block/m25p80: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SSI_PERIPHERAL does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/block/m25p80.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

