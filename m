Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32B1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXcbGrg0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2h5-0002Md-Ae; Mon, 30 Nov 2026 09:49:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g2-0001vq-NH
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:29 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g0-0004my-NB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:22 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b51871c5c4so71032487b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050099; cv=none;
 d=google.com; s=arc-20260327;
 b=nHlo4a9K4jftJQ2VZC4BrCp61+9+csRCDtelwiHwb8zMglkatwHr8I7P2nCUpgEI7B
 mAHO58+c7amUVYmOc4h2nSel7kG4ggYeW/DhdVMK6pxFl+Fro1EowfHpbDnvj9ilRNgE
 7NYrg8YlKA6pLxVtz6P1PfiP7YiI+HTkSqfkra7vsERPbZ5mhZjcu6mjXLTow1vTcemw
 j7tD6VahDvfSbBnpxhdHc8HJiM1Zfk4NB0WFruGsrH+JdmFqp6Gp2y5StZHf6u2/+yxM
 LJnN1PGPJ//Gcgv+C8pOAl6q7sO+Ix5dh7Aqx8i9VWcc9ztfiIYyh5ctlHThSv0iRUYv
 NAfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=ZScIGkWqMuFluK/z71J4gAq+dI/jlIWBtQVj3Y13hUfJP8mHaZq8VL23QEsKUljtyv
 AhWBI9+BY6467CpHuEzETzo7cKST6MG6zO88zID7/5OqBEVzAdjUcqjM4qgaNfDv1G4Q
 jqXM11FohDUtof3axUDE2dB6Pmdt7V+CjP7RVGyxasnRnq7GRGlQMU3EfVm/BaQKLuuY
 EgYN+f+y6cXM+F+QEQtDEruEp9Wlijuz/o9QjIhSDVa8XMhiVTn1x8nxB3nnDPZz2KGr
 wokiAMIYwchL5EnURNxGqy6Voati+ZN+wvYDdMkJ0PYzOGebb8k/bCWv30/+HE59TPRE
 tl7w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050099; x=1796654899; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 b=qXcbGrg0hcaUM5qLG8unHB8UO+E+k1cyEepxPRVyhsCN593zosWh2Dll1rNoKhapuK
 BebnlzrORXMtixaW7w1aB5XOWEHYTvYN29VOllcA87gMYlvf2a36NxE9yt+vyLzXoIde
 5zUWRdPNzwQYKTnLhq6xE/3bAreOYA/lmdmDFuHrrU+3HIwZvQF8wpXL4vIdwrX/xhii
 b3nia2nEaczXSbeRJeagIR+0uEWMZ+vGemtdkq4wOfR8XF7R+KTAqjHGZaiQlj+zC5xJ
 tWy3BeIpb8Uv/GNed33oc5FB2uQpN+VRyY5kk/pozMVbusWVCu2uAOoauXBQepHF+ZJ6
 q2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050099; x=1796654899;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 b=a8dlDiAn2RVgtElexa1Xf0yQEwqZH2Uun90vAJ8TUodzt/lz21LOAiMK3eUzDacYH7
 2wARgxqDxQYr0bRoQHKiYg537EOCgZ+UXSQV2wmn5t7/M9fUDsA8164ym1uD+NCCF5P2
 /W8bbbAyMOdw0FHfOpztdL+0ZG8nGkKse766S2+/+aKU4ZVH2cCaNqZmPeI3MtCwidvS
 m60y/O7/SvZ2vIoMCXYMZKVhyof5jKum0SX1K8E6bw/DS8NFJzEtDhf9jkYr/y0v07HP
 hU9bkwIUwCyxTfO4G5CFG4wUEjJ7Mwq3zNUZ7ySCDW+Ja8wg4NFfsUdEOhaHhz191pBg
 P1XQ==
X-Gm-Message-State: APuU4Z85Djq4rWmNYctUq0edcKs4cueFH9fmfYAAOvycD1AWn2gjvMBe
 OGpOxS9nOdA4xiegU4QOeJ0v7IPSTMxrIZuV7XASqiBm1l+2sEONMDDK7ZrUZnC2GAj2NAJmJnJ
 LbMJmuRmsFAfI45lwg5/8HLNVCDkHc9E=
X-Gm-Gg: AZFdTZejjbJiUsdRvMz0pwnpEMnVPXiwI4Tj+yXsrQipFOx/JAELH69ByzcwAjkx2Kt
 FNcGOiEUCIKZUObHV82DEdBj1Y4ZRNIR43bm3EQAgApJWqzPOsFAue+TrfXfbqu4fHnRDAqfF+g
 DOC1ZxfdEec+4HlqBytfPq0+1ZV7cfXVCSaJl5ZGEw3BcWEcd6YhHc+ySAYRarmQZ3wFxhm/fy8
 GXnB5DszfJt/YLcA7/DRX5wOA8BrT4WIXDuj+iTXpVnCd2d10gaGDjMgAcE1M3hop59u+3aEpKK
 34dfxgkoEgVEam+sIU7HXu0PaDW16vKKWZKZh7l0TeQbsD/obmx+q1IdzPKvHVU5vXIBkwrMqH+
 Q5jqUvAL2mwWyWmho6wsL2ExvmvAB5TkdvIn2oMj4CB7gXtple742fzEz2skQOB6B4FE=
X-Received: by 2002:a05:690e:450e:10b0:67d:bd80:3dcf with SMTP id
 956f58d0204a3-67dec46cec3mr9045438d50.27.1796050098917; Mon, 30 Nov 2026
 06:48:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-3-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-3-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:06 +0800
X-Gm-Features: Aa3M54rHc0a15PL40dYVXeQztacuA_qJFShUA6HY0WxXJJ5WeWLrGWkwjPomrg8
Message-ID: <CAEUhbmUMgN9+SSKCHH2RZcmP0nf1ZQpbzpFmGc-1+zBExF8eJw@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/sd/cadence_sdhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> cadence_sdhci_reset_hold().
>
> Extract the reset logic into cadence_sdhci_do_reset() so the MMIO
> software reset path does not invoke the Resettable phase handler
> directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/cadence_sdhci.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

