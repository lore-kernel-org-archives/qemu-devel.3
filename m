Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBB9606A327
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPSCjD0o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNZb-0001LZ-7m; Tue, 01 Dec 2026 08:07:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZY-0001KF-Ks
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:04 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZW-0000pQ-EP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:04 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db23d8892so12489021d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:07:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130420; cv=none;
 d=google.com; s=arc-20260327;
 b=luowuT6MMQMDtud4LuUxUD+/YYQUpQRswPAvg1fEHzW+w6YkDpS1mKNNhNcEFytQOo
 eZENFSwFmmp2KCBfW0YwXCAzFFV1Ej5RGTcKdagS6hSIm4Z6MNOT6N5XY3PzPORDCoiV
 wu42/GomegmEy73G2saOtdzZELQb0/Vssobsds6XjeNbRF+zxgAXeRcpRU0J4YsHCe7B
 ggnZlxGYi5xQUrvYFT29QOOibGdztbcGgUSThmpDnluaCYoS9UG3CQoeDiI/XVJmyacE
 2OPdAf88JMgKij/p3VJ95MgdA3AS23yNUSnLvrb6Xz32Eu2+vkT1f71SqaBrp0gJKZqx
 Dnow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=58O6cLb+BlgbkWnGQk6UwkXdzksTJRHa5e0sctTxNWA=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=UUPiiY/UVZRANn+FwGgDymvWKcyauSEpw+cAzvJgHkcEdXFCZdtBfU5EMHhpEz2eCP
 9jilkRBy6w2BBnn9I42O90YGjyuhvX7Pf7YpnDtk7BoZr44ysHr16EPq119FhC7ZS0KQ
 Ry7GXSWt7cH1MjdyiDjcdCFLiXOyp4wrnmRadA5YaAtAWWArUT4ac/G9w2RY0Tt+mZmy
 zYJU94B8VZI06bNdUHOhOcZUy+7rTqrqSDkDlmio/N4+40h0/bJXWiZeLBeTzv08GGrn
 rICIQwStoMkCi3ot4pF+U+sYb5TexcBv2CRSAoOFKhw2Drgr6ac2Fcsja1Q2uVhAmc+V
 A9lA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130420; x=1796735220; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=58O6cLb+BlgbkWnGQk6UwkXdzksTJRHa5e0sctTxNWA=;
 b=kPSCjD0ommUwc41v6Mi5ASci/Iq1Sv+reJvlGzcAR0sKmIgy4MTxuHvzbWXcylYOSt
 D5kQEfkNK229Zae36eYBIA6jO7F7BhOnqx4/Mp2LPE8VEWJGUaCvmFtHIljXvsnEFOsr
 HQP+EctssmM8aRO6vvLx7gA0WaBT385TlcUvDWNsnxKEwtrDhQ8psmn8r1kRlyZrr8Lm
 JmOblsQ89LniXunCbRFpSp9D4ApOzYJ+LlEhOVg+PcsTSBHtH2FciXnpNvLS2z/tTRKW
 iVVVpW3UwDqR1IKAY7pCgITe3FLAyYeGW/7wTyiELoOZbICE/IdGG3rLP1EFtIe00oWX
 Epag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130420; x=1796735220;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=58O6cLb+BlgbkWnGQk6UwkXdzksTJRHa5e0sctTxNWA=;
 b=tTC0p94ZMsE+DXLjT5Q1eStGQ3gPy5VfkSshLlCVeGw1wzo6x2DF7ymqTLIlYd7Ddr
 7ndNgcBDMeZCpLeoMxLBR1ZVxtuQnvbzTTvv6g0gdbfy9ix+z+sLOxlVibGBWygL9arA
 XC3vDA+wrzWVbAC6XkKIAhUSNm6deDx+8hXjNZ6A+lx+dOS0+20KGVCXW1bQK9MYWFhF
 PqCDC1zl+XAC5dFgGz4le6uOjrmagYmfbUArhnBjNl74K/upiaSmIYYKy1NFjnSU0A8x
 tX0bzOY/TOEP4D7HEb0yg5xMbudRDq4t0ekHIEte1xNt1ns2UPKoDE8zQIrMZ0hQagYe
 cPFQ==
X-Gm-Message-State: APuU4Z9fjgX5loeVcVcISAHllWJ8fWQOyoNmWbuLLolQGEvAzZ7VNvhL
 ijfvgaNQdcpXHM2jJdnKZSj10aYVkqII4I3NxYwZkUOD0f8B3rloC5M4LFPf011a5aHj5qZC9sn
 9U8rQ6B5XfNZrAqlef1OOahCbyG5AyqjnixBMbn/VMA==
X-Gm-Gg: AZFdTZeO/4BHteFdzcOHrYQ7vf/mZwADXSZP/2IMMXM3sgRhE5/DTqUEX4H1LjEb/+r
 Nmaj5BvZPk+kF1POjYLdWUP2iYwA2GM8eMs1IPfqssONodP8EYWwB1kMhREAzzHU0VXjUsg1jNI
 FmRDGCFc6KDow3b5ytRWhpRDAoSn7Fw8/3niJoLSRpNmiuWzz18mV/CWFel97XmEf0pS+xj4J+A
 QBPPJV3Qk/WFWfuZnTQuamqFlLWEiu09ISIbQ3N8Lf1Qsg0XmefLJyj82IUMchu8iU/E7pFJpnR
 xlh6b6jOCvTuCmZ1AQIklPjS3uPtgAFjq86yAdMd6Y6wbOXxwf6n42iZuq3uq0me18QO9qTa2Lf
 p6gP74xPE5RoPl7E029e/+fvgV0c1RHLZvtDBOKgovBPEg+BONY/hXeCuNHQVRMEqsSk=
X-Received: by 2002:a05:690e:1512:b0:67c:33ee:8c36 with SMTP id
 956f58d0204a3-67df4469784mr15287261d50.72.1796130420453; Tue, 01 Dec 2026
 05:07:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-2-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-2-e6616b35ad64@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:06:49 +0800
X-Gm-Features: Aa3M54r3o_Fvkc_wkPG6-CD_1-msiMJTjErJstGWAWMlGg9_jGFTE_F5hQdNaoU
Message-ID: <CAEUhbmV54pj+xJg-EFpVtfJop9cPwCNexuME1dRFGXJV8L-=cQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] hw/watchdog/k230_wdt: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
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

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> k230_wdt_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/watchdog/k230_wdt.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

