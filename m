Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB712606A33B
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sBqEEg93
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdohv-0001rx-K2; Wed, 16 Dec 2026 08:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdohi-0001oB-DC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:06:00 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdohf-0006R7-18
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:05:57 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b0717916so216332d50.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426354; cv=none;
 d=google.com; s=arc-20260327;
 b=DREj4BuvU9BzM/4OzP8MVnp9QthZ6sgZHh2sGEH2oZzqdYGvClq0zqhlIzaBhplnyl
 fSdrnHytcogxvWCuDOMskF63TkQIUcUuxPTxDnlv0MF+AVyxvRh8PYJOFOAcW5QDUlSe
 nenzMOinESGe5ZuHt6te0XbJP5fNVccCD+yGS0WyMRhCBfCeDltEn3TybC0jpTkVCxFm
 cgquiKxGAP3Y8SDK9AsCkeNPOZDTCk4N/WTuQ48LOm2udRP6Pgm+bEt7WHhIqoH1hdCM
 CA/lMfFFVTbkSulEvIPKrl43ItgPwVHyPykWUX44PyYehkJgRKd5xxS193XoIeeh+/Lo
 pYkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=XUNf6PI116w4N6+mAkmKX9FSqayJi3TkDO43VXRmvVI=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=Ev/xJp5GHkz1Ru0Bn0wFiP6cgYVQxu+qj+fnTLBfBlDdiw7Mr72Yp7PaUlT7wKeMqr
 qgi9DByGD7UXTLkBnE4W1x3pqXSqoAVWe+TzuNvI+F4EOXfIN1ckLobaqg2GgKri1H7i
 4SHEK1pRcGMijPqJKYM6h6Zs284mMu91KFkYu7/l9dXT4Z/3XM9WSflbg+9vSsVjaqKL
 Dp6l1SCmgbkVzcG1YalVlMWLUz89Gy9JNCexN4m+cKF5g9kiEc97i3wC3POiwjABfwvT
 EFowzsSZkKBBitA4bMyRqNZ0Qnra0HpG+sdOdS12grIWX7BzlO+6qa62mm6SX3r23+Fx
 FKVg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797426354; x=1798031154; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XUNf6PI116w4N6+mAkmKX9FSqayJi3TkDO43VXRmvVI=;
 b=sBqEEg93BMpnNqFuhEt/oxFYKKwl3kDSrwfnLX1XipZcRgpucXcn/TstCiRE8IGHxW
 BESwN2piY1LPv8cfPNxwePKeuMC5zRmC6WsjmANcPgKmv6Fs1kaqhUQc8asq/N8B3aAf
 k3+S2KoYgiu2i7H3yjl91+BCh30pBD25SR/ERpZiY9NXQxNEM4ZNP208Zq+q1r/WoE0S
 MlxtTHoDqg9AXAJx5lPJhg7yfO2Tz70mvMGyb5B79GlIQ8DMNkyACLjSzcjym1w0Bshn
 2jhyHMcQLjgFUYcoXF0lE2jEpQlmuRuTHAAjXpjMVfyPPcNub0+DrzYasUXibXblK3nx
 RCgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426354; x=1798031154;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XUNf6PI116w4N6+mAkmKX9FSqayJi3TkDO43VXRmvVI=;
 b=QRPHdkX/xYILk244IxXxggCkTIV1a8syX8RAHAgtSC8ew+fxQzq26MJzt3EOCWMAQG
 JwuAEp/XMxJcq3ABq+dbSNUSB3oAfjIvwL3MUzWSv1RcVw+tLExwbPHJfGgw8EXKW7Jm
 fhOAZWkrrErsF3av9Shp3VrfwnOXlEkOAXE/48va0Nf9d2CHG5nnA8zCiZg9Z6c5ALY7
 FqDSLFKbgHSWzg3+SeV9BEd2NM+tSU6LV4sRTxqhrku+GwUJEUTXC7iOfWFx/OWrAonj
 RjRQu2JClxP9VEhwUH8W5BFy71SFFIEDKTtbvDdVmGCXxMVQjAeSiFjNx8Xjt0BxltQZ
 AWjg==
X-Gm-Message-State: AB4q+uFPnXKM7v7mpXTTmsrFFafaqz3thuHfbpgx+LQTtwS2c2p/ETF7
 0IZzuI9dA49S+xTSbLBLcMGri6abHADyNuCisOeUcz3fnStDksnRylNZF6TGH0RadSXBqKqcDKt
 T14D0M+1yx8TlW8dSWK+E9qQ6tfif/I/gYdfXFBlhgQ==
X-Gm-Gg: AZFdTZeTuzDWUWx9GoUtPzp5Sk0WFJX2KVBMrDm/T6WguWFfhTBoPdDp27oWrmFV2Vb
 5ud5exLKpuxvLUEM3ePRCkkzDMO0YGVcDrJFiMckic/q69y6itRhT/gjVDsOHO7IdZU+xZ0/Sil
 AIxhzF7sDGGngwQUYbwLS9i/lKOoR+R6RodZf87bZneSwhxLFwx4vOf55CMO4Dj5OeumpKHthOo
 AKG9phwXPC5tYeta0ItFDGJfj3r87cI/z31Ec1OrSHDQNxz6+FmyyNLGmC5t9Fw7j9yTPhk4PrF
 nPA3D3q2bmdQJ+GD/EdOAXWcGFXrpWqfZlSiyQCp/cPiNxVKfx9h9/kgV0mgYaBNKRYtFW5klhb
 xPXL224a+RYPXk43oiBxhDmBlVaje/QI72Ozfs8qhZtjjzb2VZICjuICUQhTas7E1dsad5RurDw
 VzG33BtEERjapSt0zvpt6dxp066vrvuI17+eFJl55hyQ==
X-Received: by 2002:a05:690e:b8b:b0:680:6844:cc33 with SMTP id
 956f58d0204a3-680a5bf10f6mr733699d50.124.1797426353556; Wed, 16 Dec 2026
 05:05:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
 <20261215155420-mutt-send-email-mst@kernel.org>
 <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
 <20261215181309-mutt-send-email-mst@kernel.org>
 <20261215181408-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261215181408-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 16 Dec 2026 13:05:41 +0000
X-Gm-Features: Aa3M54ouzmiX40YR47n1PX4PwG1zRpSnwHwvFnFd25kEgYEegQcsyAc43UjutfA
Message-ID: <CAFEAcA9mVSf-BzSX1J0afzmS4G=Q16WN5dgdfj2vmk9hTaH1tg@mail.gmail.com>
Subject: Re: [PATCH 14/15] hw/pci: Guard PCI control with
 pci_bridge_engaged_in_io()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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

On Tue, 15 Dec 2026 at 23:14, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Tue, Dec 15, 2026 at 06:13:53PM -0500, Michael S. Tsirkin wrote:
> > On Tue, Dec 15, 2026 at 09:27:00PM +0000, Peter Maydell wrote:
> > > On Tue, 15 Dec 2026 at 20:56, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > Can we completely block access to ECAM instead of this specific
> > > > register?
> > >
> > > I was attempting to put this at a fairly broad location but also
> > > to guarantee that I got all the callsites that touched the reset
> > > and hot-unplug register handling that are the problems. I don't
> > > know our PCI code so I was guessing a little at the best place to
> > > put it. If you can suggest a better location or set of locations
> > > to put the checks we can certainly move them -- all we really
> > > need is to be able to get hold of the Bus pointer for everything
> > > downstream of that.

> > pcie_mmcfg_ops, no?
>
> But I don't object against having this in a couple of places
> as a defence in depth thing.

Does pcie_mmcfg_ops definitely catch all the cases which
can get to hot-unplug, including the "pci bridge" type ones?

(With this patch I was at least able to say "OK, every caller
that can get to pci_bridge_write_config() or
pcie_cap_slot_write_config() has a check in place". As we
go further up the callstack it gets harder for me to be
confident that we cover everything, given the various levels
of indirection.)

Presumably we'd need to put the check also in every other
caller to pci_host_config_write_common() ?

-- PMM

