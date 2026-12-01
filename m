Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D703E606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksd7YO6v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHrH-0006mo-K3; Tue, 01 Dec 2026 02:00:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrD-0006kT-7K
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:00:56 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrB-0008U7-Or
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:00:54 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b51389f58cso124512887b3.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:00:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108452; cv=none;
 d=google.com; s=arc-20260327;
 b=GIb3UsZUGg8CNGwMDU2XVB3ycxWCp0GcyCistnnhV2sBugipKUt6u+ItQeb6To05MU
 ALd42q5GeTbH6KjFuGLpL23ZWIDMffTXFSZ+yPhYUGZk+39Q+tgV6ERDyL1fsXBk+zrn
 8QkPd3e/3jMtKLO3nwrX1OpKHMXAZMolqILsBXTxOyMX6ATMVj+2T2zg4fvgVktfkdwM
 E0g04unv+jXN9vGseicTW0MsoJQ3IUd6nbV1YPjZ+eGPcRVPoLbKiQOQ4Rb3v//+y87E
 2jj7yZWHl2p/Nm6umqOKKdyqmZEayKH4GrOmfpK7IsxyZBBcGZaVU5UD82Qiuzu1u0c1
 07rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=i/YpRW0AvVhpZgp57xYVIzqZa3MGiCPUzv95eqXOjNo=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=g4+UDLYdgJ2OZXRPA2isQpJb7Z4lpJoJD1ANL5yUUQ7SDkdNLi8hCajCbYZz2eRWhn
 iCCU8WCr82ROZ5YfB23oA/ZAsIEE1vYAi+EbWyKZ2ZUPg003JEd2dfMMOzLAiCuQpucm
 xpyESTzT9GTOyyhPGp7xOA/MU5tnebteQakrQWM/q/4j1bRWW1LktHj0k7JZRw+YhTJ+
 ErfT3M9PBYj37zSy7S4+nS5xsb8F1b2q1P2EMGSzvYKJekCsRkI7i28oFiLe61r0MjjK
 l1t7F2cNgYt7uLkFS5ZxkGMYH82jcgLRhqvOADYqH8/dfuuMlEbeeeJVCAdpfVvPfcDB
 edzw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108452; x=1796713252; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i/YpRW0AvVhpZgp57xYVIzqZa3MGiCPUzv95eqXOjNo=;
 b=ksd7YO6vqYkB3KSVtFmEiZzrWDisVaQStUHCJGIkNLUBddaRbPr9nKlVAUwX5a/0EK
 WH0FkH/vMJQ+n341FCcQgPjji2F1Wshk2byXGxbF8XVwIDbPItlNao6e/XbUiNuGu4A4
 wHLxxGC2YW47QX7Lb+wy306MHwDsmHyAY9zJsWqbfE3cC1/hPzkQhEObaRBiu5mln8QM
 GHvGUfL6SD6neDTnU8QSQDXMDQm3lGXJKRJMaGKRvlXiFuUr4MhZcGTZa5+1t0Abi9Uj
 7rEWRuC7/bmxFgVhgDpEXG6D40g1wbcodhGXlqusKeHJOFJ0tWzhMCmR7Zc1TJ7fIup+
 VJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108452; x=1796713252;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i/YpRW0AvVhpZgp57xYVIzqZa3MGiCPUzv95eqXOjNo=;
 b=rynuYVJZb4jOC7EDmvj2RcjXpGfu9KfNSb/7rnWIkpiA0WtQxCZbrNn56wmvKaMbCV
 PBcGb7xRrXqQkCoExUDN/LLTMgw10rQ24Etq08rlwhABUP2yKzjzM67EpiiE2DuN5Ks3
 dHQknacc8FFl81NMMOdyTzvFY3gLlMzW9PKrj2vasTIr480MeOhLayFDvCCArFzAA0Jq
 4w10aIXRBz5cgBaj2xOFUrPaFGoiL0Ay2vy0PY8o4aNWm6TQPcnzhlvJgSZwwkCd20O/
 uewDI81bfaCbQ3HZTelNqOuKpwZDPzfwWB/LEOCozxzXnof+quzNei7PoXPJ7xKMkvCw
 2D4w==
X-Gm-Message-State: APuU4Z/AiX6+lM+UKge0njDwIra4/H+h5us5DDqq8yULtTx86pv1FMBa
 B3Il/+Ib4OHEQdnOOpIH0AGMI/n2S6RfcTEYTAHVGsMsvfT0Rs6dKWbS/XtCnrS+BQWj2Doah7U
 defD8Xb3YesFCFvyMXArSIOgROHz9G3E=
X-Gm-Gg: AZFdTZcR8DJPMsoNyFQHBYJTk1AvSulIY3JEKJn9yfUhTpoqlNTIStTCpV1xR/Je3az
 +wuj/K4xFlcPGnZ4SoEV+kegsXXJG8CGv0cO6uos9qpFehU/xSkJ+QKDkem1qCXWSIkTL8Cs1jh
 RcFPc0D/YLjIRIicx4HGrfqtWh2M2RKMsp/MgSFgFACMEp5Di2jlIK+sAn3ZUtMuiPD8kfc4QQM
 rNuhWlQ6VlJlwf0MpuV+DwNUug2VcWIX6HK6xgNSj78movZNiBRNy9ydOJjGGNV6eVER6Ouc8hI
 G3QomTZBMrOwURnCHRpmAWPFS820sq+Ra6oVQO4UEQB2lO8dfmiWeuISAK1N1UvCDLKFr+jky6g
 Wu2W7Ve1ByvlnlsHxEJxk8Z0dnk1Ysr7tXg7IfTGyejooWQYsnag9fkID+6TwAbOYCm67ihM=
X-Received: by 2002:a05:690c:3745:b0:8b0:a432:5686 with SMTP id
 00721157ae682-8b520496833mr128727377b3.44.1796108452411; Mon, 30 Nov 2026
 23:00:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-2-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-2-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:00:39 +0800
X-Gm-Features: Aa3M54qHMEhPBKVI_7_TnKi6YXs9mX07w_cPjflpGFB55wnOtr_bbyuHfMf5Zwk
Message-ID: <CAEUhbmUpJ62d6yVH6XwfocGMi8Fkk24BSQRzh2=SNCLeDVG6Tg@mail.gmail.com>
Subject: Re: [PATCH 2/9] hw/scsi/esp: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112e.google.com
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

On Mon, Nov 30, 2026 at 1:16=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/esp.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>


Reviewed-by: Bin Meng <bin.meng@processmission.com>

