Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D285606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvZn+eQG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNSy-0005OR-1B; Tue, 01 Dec 2026 08:00:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNSn-0005M2-1Y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:00:06 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNSj-0001vy-6V
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:00:04 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67990a45e02so12084508d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129998; cv=none;
 d=google.com; s=arc-20260327;
 b=Ujf+wef94+/jPT49K+cVz77r/kih/uBLSvg31O2yuFcmQDQCGsQ1ofrQw1+iFknttW
 3Mx7uO8FnC7uFkgtOn1Re/lzgPCBUHUm5Fu3TE4c0AKbuhy21V2pCNFVPAv65RqE4uYE
 VM2RlKJN+Z9Y6y6U3CoIItJ9D3kx+3flMZVBWD1xCmrr9Z4qQDcv+OUlkL9KQN9lnOa5
 AsmcVBJAzxJqDTcJPlMXVp/J3CaJvIcbeMIeVjmeDMrMaiYHZ2I1mOtilbUycTclejRv
 GfIb6TI5acimJyxRu9IszfmgzYtYxP6ZBHJ5OtgAvAvNRooVDKey6WDtcuNMDKJb7Hym
 kvlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 fh=avo607sK5YgGgBiKEZCAQj7o04HFGh8If2c1iRV76OU=;
 b=de349NogLaBiNpZvOorqP4rVQvgiQc2PSbcmgJF4Ecq5jnyrZFV2uE0nHMayLsO6Gl
 GWvBG9cdu/YX0sCAw331FE3SlGzH5hi8BlaWnNa9S7aAVPDOUmylCa99A9qLPR+9A2e0
 OgDlJQbuMMWEVFNn8mP15GmVP+WKpTTXdfdG9FKQ6LdLhdJNYFJCNILNSK3FKy75HgCA
 d7mKo9PvgxbNLJxa+TvZhjF+VGXhjVEC666dZ0WGMrhyLGVWMp4xJfoGmTLCgg7N2nA8
 KkMh+QSgZ0B0sg81pRZSh3GtkTaOw2tuORok8ZVYn581zNYm2egUJ14kfWcza5AlBqcI
 FUvw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796129998; x=1796734798; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 b=vvZn+eQG1MCeUqaUht8V4x6ofNrJjWhDsJP3fGjnkDJwHj/eH976tkPUWlhCSCA96W
 QeI0Fy6SxWdSPN74i+w0FLEwkC7p43JJRyGGRd5je9IidM77dCgStg8d2H+cu0q3i3xj
 8n3LO/aIOeyDahN0zMtfvqDkDoiP3k/Xa2e72AfuVTuNr8TQuc5q6nM4y9zTte9v0AS7
 k4qN2/EAAirxKThnKlifv3gOxtewK8IENrs+RZIzY2WsAdmQVJD4wTQaRq178zDUkigS
 qN8twS9W/O49dklmZMW+JNkYKTYbMJvmD43hagn/MWz86yFrpNAAsCQJHXkLKsZZZnZy
 R1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796129998; x=1796734798;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 b=LNQEBUQF6zZ+h0GcAQOvvwIy8ExELFKidvproX+ctRSgxpLQcJyw8cOaUNkznCfKmc
 HokpIAI7qASYYQGI3c6MCm3nV30x0T0mQNgjJuqJvGEAEvlKZexhPCr2bPzK8i0dWA5N
 kt+/qxqiD3+IdZY15L8LmL/YhmmGs1mecW7OcvorRcv+Keaus6MVCmvUbLoAbsuXxtpu
 mmgLPBZ6rpUXBE62DPuIUx8vv2X+5k3YYvzHx4iKhng9M5CmmBSgEn5x7WZyWB8WRD1F
 3+mE6tmUwyfGs+KTEZcqwZdZPQXwxJ05omzyNBrFAuhfjF1NhLJozfkwE56cVlQZAW2t
 PJ9w==
X-Gm-Message-State: APuU4Z8M4jd893BIaFYkt7I+8Qh5i7GPFwf9MmX7dvYDyVMKGkkzIn5P
 VsMr4YifLDKJ9QYyl+oLG5rPXKnbjobrpQORK/AzCClAkRFyOct0VpdhRBFmLSlJanCxoqN1Tda
 7xYlj1RX0MzFBoI0cgLFh9LHDkOB+/tU=
X-Gm-Gg: AZFdTZf9aYs78edI0iprJulKB4W3c6JsKSBGUNSPl4EtCN5N5hRrDd355MHnukBq7zZ
 wMCVq5Y0tnYDSwj7znnNbGAHX9ff+6BwHIwAVTsaFwa/JxPq4bdhc0DI13HyJxxikBQhQE5NvkE
 L7lRjtSAKJ6DyhjRcB9Uf4UGQB7uEYF8X0T8cSjrV53WgyI5F2ReRSbxBXo+EHEzbSvgkz2puG4
 fbB3kPC2M1uCs2WpfM/zRApuX0KMCYEqhuqaJ1xmdgrKM/CEGiEczCGyqZEnIWQX6HhII/0EFSG
 e7R6WsZ7r43akqpNMVw5ZpU7WmX8+OeVl6eFVXHWyjmGxg8NwLxJ1Jk1o8DbcC13FwQs03clMMd
 ePovoFKtXakXKP854U3W/rcQEZaAuDbiGwDS0aaBsTGIwcoY97GgbnsVh/6WUzYd10S0=
X-Received: by 2002:a05:690e:1689:b0:67e:9b9c:e8f5 with SMTP id
 956f58d0204a3-67e9b9cf15cmr3201532d50.70.1796129998378; Tue, 01 Dec 2026
 04:59:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
 <20261130-xlnx-csu-dma-cleanups-v1-1-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-1-6a56557f5428@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:59:47 +0800
X-Gm-Features: Aa3M54pNu_xJphooayQhdzCtlYngkf7VXwKs5-YWqvEQA1oDGM29zXCXu3ieNNA
Message-ID: <CAEUhbmUUBW2P-iKetYiAsfiidjuxX2uWqOBzYYqUZqEXUDvOrw@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/dma/xlnx_csu_dma: Use address_space_read() and
 address_space_write()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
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

On Mon, Nov 30, 2026 at 4:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace address_space_rw() with constant direction arguments with
> explicit address_space_read() and address_space_write() calls.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/dma/xlnx_csu_dma.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

