Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A53606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIZy2O3b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEpr-0004ZL-JJ; Mon, 30 Nov 2026 22:47:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEpp-0004Ym-Vc
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:47:18 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEpo-0006iK-CO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:47:17 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b51389f58cso123369127b3.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:47:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096835; cv=none;
 d=google.com; s=arc-20260327;
 b=k457u4g8ATCFA78lLgXKtfmQw4RVx5qMnXZH2rkz1smbjzQFBS51v2x93YLrXBkZzM
 Jr97fm2pDsT2v/0XWjaBdj3A94BWyZu4vEwngNOIGoJytAXDG+NdCulik/cNhKS9J2qu
 R2gAK/TJ2Fho9OcgwOikFk7LphbyQfRwI1TLRAO3aGlcmjg/WWGplliuhpZUHAgBfC7g
 JoZ3Pjvr4XkhYGwRtzaPQRcjvQsgtoL82YlbKFI1f6Qv4s8WUJ0sjU29cY0mx/YP70/z
 9XPMyr+89kqRyKS5H92zHOX8V6eHap2eBTf1BCFI38Uk4fXK9URlAyZ/KwKqcgQDWMES
 NaMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
 fh=AZpjfrvGZTfRkN2nOFz7iboPx00NrxOeGf0HxGO8dac=;
 b=KQdt4kTYXhdAzUJ6dEe7M8xCUJ8Tsa1gteQhaGE0MjZddJ8aNv9xyNXbz+JP3Jb/zR
 bZmsamyPbqSkth6rMv4bZXKLdBORA2zS9F26MuDmuNgC5SfpNmYlhGEdCDzbP/KiClWh
 2ea+Xq+6cSfFt8LCxt5aYG7ujFpPfR8M5A+b32hF6kY9ZFaIDIN/1uqUxN9yxCebz2qo
 n7fMnHXpa6sYYcIknj1HhSU8hKsJM5KMLtGzhTilIKQJ63b+UohXPv9WpuJlyS3K2QvU
 8+GmTHCAlLLv8P8pUtXEhamN68rRjMsjmrx6wqv2CG51sPf/JiCR0ReIu1iYiqwAFvwi
 j9Vg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096835; x=1796701635; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
 b=SIZy2O3bLrUPLaXyqaTuLYV2AEstYMH79p+uRtzdz5M7dEzxSc5E+MP/6pIRnzvMc4
 GoAJ8aaQ+kuhH8m0uS8bL3oFW1f0qX4OTKB3Ll01qRfaYbr4fSerRDmeuw/jK72fdfyL
 QWJNR6KzZK9nWZ3M6VRH9rbsSSk7xbIyHvLEnwpXsmoueDB0uQX33KIsIJo4/9vzdfEv
 byz5ZvJzZWop8YHutcBv27rcmYbhrfYu+zIkFU8bALpe2jbwvY975e369OgEOZvnTH6t
 GWP5p2VL8VAQXpeVahXpP7JP3dH04HWO5v/u5pesfbqkNI3IpwZgyJDZcP0XuDL31abf
 SY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096835; x=1796701635;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
 b=t5fvaLfp7BbnlLm7ZKFXQYaf9vfLNjx5fVS01lTeHP7Ozq0BT2egvlb6EUOXAjh0cM
 KIo/0E8bMk5lrbLib+oFLd7GjvhzAH2BsSE1NOY6OpQEw+gji8/26+JXR9TbLYNqvkyb
 M3V3sOxvBFnz7sv/hKHnE682mfX3eZOoXZfTEkfuwu1tXD9T3Adv81UgZhS/OKWczoji
 co1un1YyuTA99CT/Z7LqHXfAYg97no+dmClfltGiMWXLy+fWkANtAxXY3vBmIl1qs9FL
 uf6gINjL/Ph9Pwt8sbVTnSakwdOAlAe7rs68nuAV5HJA8pcEy3QgS2ILb0hyxQ0TrxQ+
 tJJg==
X-Gm-Message-State: APuU4Z/TsTko+i/JVaTfMTIdV0LYO04x1qLdb0S1zVZokEQqhgojuB3T
 8yIJFHh8EmXcU40qUHrk1PHLRFF52aIob2w00e3Lr3MEyV4sTiUTUGPUzoyIM7n7aldPDUZI33A
 CpG/IpnX78JKdF6ANKKcr9BUPT4RfX80=
X-Gm-Gg: AZFdTZffRlYa6dd7E/v6DtpB0sUWCORVL301kftoGlPpPmTx7NjQLbmzNEhpr/YLOvd
 8EuRmg91LnUcEhqlOLHND0VGZ3ApWDyEeiTPa4oNBb2B+BvjjTVnOOqa44sdbcWWmDT8gA3iYcl
 BSwVDD0RFvKsRHF6HeX4qwlj+lTu1z0wyjMi6l5FG2rHWbWj9+lsaiDaR2FpDmyTy8+6XOOWuGF
 KpM7IJScjEb+dTnXSBGNwRRYBSQqdkz3nZtN0s8tEAM6pdI7QeeGkiPflb9XF/L4Y8+WVUQdoFF
 Lt29WcPomOBa+qFzM5jBCidYpFhS5rzd9yeCdNWvd6fART1cRNiY0s0kdI7DgoCsDoBPHMnRPFQ
 5rFGZA82hxReo/QtekrBZN552oGaBExD3005/GrsQGO+gHw87j1i4lGQkVIJn0wQGXB0=
X-Received: by 2002:a05:690c:6e8c:b0:8b3:2d9f:e5e4 with SMTP id
 00721157ae682-8b52043b9f2mr137576027b3.23.1796096834968; Mon, 30 Nov 2026
 19:47:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
In-Reply-To: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:47:04 +0800
X-Gm-Features: Aa3M54p7HOnFjsjremSeelX5VSbLAX9B3cwwzD8xaKECjEStsPy0eDZpWOTrHp4
Message-ID: <CAEUhbmV-HQOG3AeeTPL9n7grU=Nk4o1=MzAQyy7x8gshxvzM3Q@mail.gmail.com>
Subject: Re: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Jonathan Cameron <jic23@kernel.org>, 
 Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1136.google.com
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

On Sun, Nov 29, 2026 at 3:55=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/cxl/switch-mailbox-cci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

