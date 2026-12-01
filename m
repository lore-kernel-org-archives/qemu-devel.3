Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FA4606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+1z+pLK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYElL-0001Oi-Fk; Mon, 30 Nov 2026 22:42:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYElJ-0001OY-LK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:37 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEl9-0004H1-0R
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:37 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67db6d4054eso12604720d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096546; cv=none;
 d=google.com; s=arc-20260327;
 b=lPvfr/P2t2dIBDVPA2NYb0lVinVYgXU6j0MRTYOOxxq9otKNfdsYyS/pzQjN/7g7mG
 EbYRRkZFpZCBkrXiTnqpWleoPJ90SXTamxGU+chDOadrmW66azkUy10dCBr32hs8++3p
 VLwIo6yV+gW0bumrEFY3J9Z3uDvEhq+mrD6yd1GBo7IgvtYCODX23aD8k/xNY8MdlzMM
 BdpGr2pcnDiL8lVpchg0YlTt03S96JuaF4ztph04HAaV4IwA30XkhNc6MBwrzafg6uIQ
 qTt9kFZ3rSr4NpF5/obuHmPJqvM4FvPv0tVKuZYa8YJrfJkl9Hd0kfJ7M4/lZYHky9eV
 DsIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Si+YSVRx81joWm7xQh76S7LDKYn/mQc9UYKMF8PLJ2I=;
 fh=zbvUULH/vb4VacnUi3kTBywYTMLEv61oKv8aT5z5Wv8=;
 b=RsUlJZ/cepSrHwy8SStiT6grlIF47k+SKD50aH4zSCrMudt4VIj0z+v1rZvR/V5g+L
 6O9LGNi2NaP4AH3HUe+hGTflywTg2ngb6BgEaFEkSNo9y2SBgstKAroSPYDxKej3sYJ6
 QS4IaoZf0vtEamvj2x5xw4lfENwq78re9HxtOnD2EEaIGL8dOFsc+NLquDoTe/NMZ1j8
 55JbD2R3ecixfqP11u2CbhRTmhScB4wk34SLwBsDXwUzHrsMAHSiLGigwwaiumlSJGsB
 HBjyhRpdHbsdGlAXqj5+SPL2Arz38HmpQPoAXm5CBm/oOZ1gowytpD7Kk/VqPir3j/5z
 b6Wg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096546; x=1796701346; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Si+YSVRx81joWm7xQh76S7LDKYn/mQc9UYKMF8PLJ2I=;
 b=I+1z+pLKfitGfE+hovkmGF1TKjc05gngCaLS78jnTTkFOuvFOZJa1vo22KmpI++DLz
 Zb6tGzMZ3Isy38Vjpsk+vRMsUmJ28Ws1u5iu4/5fBDyg83VtaSgMRI3mKwhiUE/oAVWQ
 TFmrw6Bqc4zOxxfOQJMs7NLT4s3Dq1j97FRyqSzYgX3Npdkt6df0lvhCIRnq7MTMMdMt
 QWUY8oV95b3RPX9PCbonr/KGacLNzifvvlXhe3vhhGs5JpewFrONpxHi1+h9slCZpaxl
 jBm8bpuUq6QREJafoApGyfdkf37ZypSehME8K3PJYQTRGhQUL9E+ajUE8TUdVx7SbRvX
 RSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096546; x=1796701346;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Si+YSVRx81joWm7xQh76S7LDKYn/mQc9UYKMF8PLJ2I=;
 b=jWzp3u/vaJBcZ0bz9mQLW9c3NRKV0JUytnQPpZXQdDECKJFYEPrwNvGIyAEJvwtNSg
 Yu1CWkuNi/Yy7KAsyXBwtYzk7oYQVtMPU+AEC4nnQ9poKp3SfWxmDwg6z5v05IqFjYwy
 7oFXb2wZpQ2mmG+/v5T5Lf44h3l/fl7SGa4SAbfiJEnI0YkOMnhYBG22Mjs577lOl3Jf
 yUhr6DU47v8RUKC+X2Sr+uGeaZrz/qfYBzLd0F82orLyePOEHNMPlkXVHgmtQiixTBcW
 rTRz09HS8ZWsc9Kg0mxZAxdjKYPf+zfU1yVSdTnBn2KoQxdx+QHj3EhYpMAM2I1XgutB
 q9ig==
X-Gm-Message-State: APuU4Z9XQXa+c44fFvM62G+hUj2RauMpaAI5pXKvxibPVCmuz7DJhiSQ
 Ysn6ldtQQmZPHEABN8IlMdXNfE1phzZ01BsfPeTkrETzNgXIAPP6qrDpzTteEWtjxwBRsPdmc8x
 TPITtJijS0cqWDMG/xOcz4ktgLg8sAgZG46qJj3k=
X-Gm-Gg: AZFdTZcFVQy6IllS6jo6EA3zVrFK1ph8juW1zUXMtnX3ckqq6nLsyFkxpoDUDve5auf
 Z4nbiWy0KntF7km2zL5QBDvKcpYWQCij4etCzNaQW7dpLMvROZm+PBGiE35RixCWBYnqxvBwzUD
 V77BhMhIVQqNZfLaR1324V7S2erl6dJLjLyIMwomQUvD3Pi1HkUvwx4ySB3nQn7HbPtoPqSBJz5
 7ycBI+zgYIYQ9aduxpi5o/WU3X5hlMgokDZclps6CfjUd77UmnE5x/VG+qlS66fD+Y3OjslS29h
 LQ/NKQmA3/lqtYLZZ1S7MknfJcENcrhFmz6hhAEv+/HudhMhHQNvVzM7EbS4z3zR5pBG2viM/Vb
 OtKkmyD/THd9qVEHPSC7cmq3Ijn62C3uyGo2Jh7KusMcr+wfUJC2vQhrVyAL0VN1Hmy0=
X-Received: by 2002:a05:690e:4384:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-67df4496eb2mr8957781d50.103.1796096545801; Mon, 30 Nov 2026
 19:42:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-pci-bridge-resettable-v1-0-cdf15c9252c5@gmail.com>
 <20261127-pci-bridge-resettable-v1-4-cdf15c9252c5@gmail.com>
In-Reply-To: <20261127-pci-bridge-resettable-v1-4-cdf15c9252c5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:42:15 +0800
X-Gm-Features: Aa3M54pGvfqHtxZHuw2bw3q6x6-WsA-i6NuUOJVHdnAI3bjXobvpP-Wd5z3DyMw
Message-ID: <CAEUhbmVmnhqp+RvrXxc1M0RnZpZhj5T1XtGNN2obQUC__N=XcA@mail.gmail.com>
Subject: Re: [PATCH 4/4] hw/pci-bridge: Convert xio3130_upstream to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12a.google.com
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

On Sat, Nov 28, 2026 at 6:36=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() in
> xio3130_upstream.c with the ResettableClass hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/pci-bridge/xio3130_upstream.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

