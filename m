Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B08606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+/qyE/A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMtV-0004ht-8T; Tue, 01 Dec 2026 07:23:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMtD-0004YD-39
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:19 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMt7-0000yV-5L
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:16 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14117555d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:22:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127777; cv=none;
 d=google.com; s=arc-20260327;
 b=sImGHnjXEfNACBBrWgcZGiunCPsqJyLx9jfLodo8RrESQaQ+Q6OwdkHJ8KWSW6yj+D
 16dirdOD24aBQHLvtl8Ld+bjdW00p6tU8NPUO8L+PUSoy7RZ3ry17b14duVvxMEu0+zo
 QBANLn6PCDSX0zaqgmjznWOkVMkByyvE9yYt97B9cTw0Teo5R/V5mNY2HkCkb+YzvSJm
 gOwVCiEwctIRh+X+MZZ+kFjwClUFnzcT8hj/+YBFmDxDFR4R6eN2jZKMwQIwaSG25k95
 s+kI59VwfqlOKxemz2NbJIff0uGUXycra275IzROFmojBwTXM00wKEcONnDVlZuIEXhf
 +ILw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=S1Ld3yIHoFariVSWX3xzSd413yPrtHfdaIh4HfgHH5I=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=JmtpU12HfrYH3Wjka/PMK1TKW8tgYBGiCB6xciSWv1dCXVq5WpPHh6EJwkzLp365LF
 ToSmQGMzfFex78+sem0r/xArx5XmWlmA4YXE6GbwzU3Pzvmy6eYKv4cxV4/OlWkE4BNy
 xE2u7tp1M6qJyEaPaOLbJkq46SLLT+/nfesC1DVvn8737wFBo8hJh0veT1yrU+1oFOPB
 Pxhv1Xdr2Gg3UMTVXOQ2C12vKLDXjRsO16VGZ9OydYRFuOscbByJaKp8DOySmf7+74+N
 YUNRROFqEINzrD4vIjSgoOB7b0AREG2CqNaWdqWCa5zeGTI5pGgkuogbjt1/EqvA7/yT
 NRnQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127777; x=1796732577; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S1Ld3yIHoFariVSWX3xzSd413yPrtHfdaIh4HfgHH5I=;
 b=B+/qyE/AtczPS3RwHWMtkS1xTzJUQ/B0zesVZ82/3Dpf5sOenVyITVWgK01bcMq4sm
 jWHNS0CB3qq/aedVvwLLOwpolI20yj6bhkGhh+lj2aEeR5oqpx4b1EywCp9pBnJk80X9
 EoTglepyT8eJI5miLpe/xmYAFxZi/7aeqqedlJ+ScFKDi7qdEcmcueibx8EXvTAoGcLQ
 zlhNvQRUu78LBZ7yMhpBfTc9BmWuNjbMhh2EXe4goLIIjngjgMJ2eSg+5n4BMt34NLVC
 faG8Q8reAkIIhm2RRV2g2NfP6dyNPR5YheuH/zB/Jy0u93+467Y5xU1w6bq+LEmQJPoy
 guNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127777; x=1796732577;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S1Ld3yIHoFariVSWX3xzSd413yPrtHfdaIh4HfgHH5I=;
 b=ohFvok2FKr5MboULl+IUsXUtJsmrcNd5XqLecK/JdsPr4SY8bAtnItH3ZCdMD3RxKd
 afoueEW9r8ROFC9EkTkxxGt/ATHNW4i+2WKJQWvJCw/AeH9b+37YYm40by6tMtU+mwiB
 mo0L/gsembMl5ifcOFp1dfO1l50ij8s2pN6bovqbbvZNiU5yBAbpHjhnQEP00+RNL4kh
 KkoLmIb8YUIJ2M0MRFW2xL7UMTXid6/RiUEvlZqcEmhy/sUMNRZXTd83g5qRfeLHMWij
 MCR27iJl9M/v1cBMEWjpHOp6ZZ1zxpTMhN3YjMYspbjesRkEYALiuPffH3f+F9TaU+8f
 YucA==
X-Gm-Message-State: APuU4Z8caii+6ufI9EDt009O0lLHP9+W0xEpLVqFXa9kDlXAP4xCreTx
 V/988Eci/CQMPExDVIYFnIFNJ9LcYzkS4FjzNcRNRRdLeHnXzJu8qsNMZ+ErqQ5VjebWBrqFEWl
 H8VOJrc3SdpB+UDetD8qoIayETbWcrwQ=
X-Gm-Gg: AZFdTZc3ihiiSsiq2vCs0sMc8xNoQ80Q7RAd7syVdKL3cFMjSRmymgj8qZsyZ92XTnm
 h2ozoSfgDHPmHJLj59+5WLKkF7x1oGURHlzmgHaMq8LwYV4JFx20yNwntq1uKK9uJnn1wU97c16
 STGPdThCyB876bC9fDt1vLapjKWDoVpo4NwjvMcQifhMg9GX61tS2SS1/nE6hPvIpw+rTVkLr/d
 ouEJTKgWSbFu/4AE0Ckq7PVgVdzggQE5MQfVY4i+sIuxUDjucSkUzrvN7K5SX3d7vBVrXkZan8x
 fxIvMox/s4dftkJlXQVeXRNNYwABDjegIhiT+OmD5eG14HTsTJBycYs4RZBOrQMae51weh++mWR
 X9B57mAkUxiyf8fFoUWX3dr8FhIyNZ8p4MnmdfcviM4D5uGWcfzdemAEUmLbko75cpM5eQ7A=
X-Received: by 2002:a05:690e:11cd:b0:67d:f1f8:d150 with SMTP id
 956f58d0204a3-67df447fd8bmr12096270d50.112.1796127777336; Tue, 01 Dec 2026
 04:22:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-1-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-1-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:22:47 +0800
X-Gm-Features: Aa3M54q8MnMehcXl3Xk8RgYOzh4fKhxN8b-l3GbFjHuktZR4xJbvAjMCMNyP998
Message-ID: <CAEUhbmVwPsPdg3i2bk1MmmxB0_qoaJFRzxjBHVTXVmwimc9PfA@mail.gmail.com>
Subject: Re: [PATCH 1/8] hw/ppc/pnv_psi: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:11=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface. Set phases.hold directly on
> TYPE_PNV_PSI, and chain the parent hold phase via
> resettable_class_set_parent_phases() in TYPE_PNV9_PSI.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/pnv_psi.c | 24 +++++++++++++++++-------
>  1 file changed, 17 insertions(+), 7 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

