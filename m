Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D424606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hB9hdziF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKE6-0006vg-ID; Thu, 17 Dec 2026 17:45:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIFb-0005gJ-TQ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:39:07 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIFY-0003BE-FC
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:38:53 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so1114916d50.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 12:38:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797539927; cv=none;
 d=google.com; s=arc-20260327;
 b=OU5tbhrZ6Kpi6V1E+QrdiD0IbS8cn1EL+nHLFEkGiK4Fy/lqhqcTz23F0qh8sUqyP0
 tHCarrjMNlBRM9XpOU/+yGjElspBwJYbavD+cmeJinlIBzp6wfNrFen6xMv10iU4hRE+
 6nyLBSN7SBFUGL4NvYYOLQLMmqq5zy8rtKGiSTM/xXLydCx160MgPTXYexKbIeTAtcg1
 YqnQccsv2nB5u/iejMIlAV0r8b+gz8bt7ha2pbzPwR9Ia9uKpYJCECg+46on0LhR53OQ
 PSJ9ynC8odOQj/hl+kS8sBsdYU/BuPb3RXivUOUhw66RbddrhfeL1IfMq4RktBhNm5Sj
 HxNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 fh=TPpGRnBxgMNWPPs0PbTpgxIG166NCDLE+B1xW8RBJCM=;
 b=al/bstAqx0tbz3SxQwO0v3lAz1ELjkARscvoM/N8KA2zEvbUtlzyZeji1TGdJ2eNzK
 fYW9ni5Fvzr11xJzdZpWlY00NSs4j5yEOirFqgrH6A6uTI0s/zuaXQvocgyDDJBJsW91
 jXcQ/elPDX1w5FUo/dJ/OUfpFoliStlvRPxGt8MrRsihdn+5Or8YXCOcG4VEWuYq8SDZ
 FehFKV0JXJXzWO8r/mDpvjZpSS+dKyfoUkE7E34ipOBrr9qvaEYS+YgtWtPxFdrJ7bO4
 azH2Ve7J+yD3/WKSisZvUv708AA8RXOGhcnujyAV/l4SisDF38OkBqzjgT/1VLNOtVVj
 iLLg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797539927; x=1798144727; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 b=hB9hdziFW7nbaq/2o4iXLdP4+ShFX3z7SWp8zcgWRYYV64dHXxApVxUDRrdSEF7aXh
 FgxV8JmqeNkEsujXpUEB42z+cEJwhDJu9klI1SZtGoxDAmN1ZtHXREHMmMRDDkQAzVUG
 0sr2OaJ55r0K7phZoPg5SchxAMTbO2Ve6w97F3lZOFJG8/FEuxo9fp59M7A3tubn4qkp
 iuikIy+O6KJszIrPhYTNRpD/7NN5MG/Rz+TArfHfrNlTFltyRy9M/AmjqFkHvIGz4t28
 qP1gTUgLtYuZTQM/v2cywf6Avb6VERE2wmFejvH8w0s/vNxc8A8M3wJiudJrdIO7UOfN
 6Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539927; x=1798144727;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 b=DhlJdACvoSnZLVcAgPS8sjTs9WkLyuNwcf21KQDN4JE1HM/W4XTcL3fNC92u/B/cpE
 AeUU9h86zP+O8lQCCgQ7WIBrxL1f5KZdua6Gqvt13GUF1wmMBB5L43XyoqyM8ug6yuLl
 MzvzewrbbALffbQj3U7Rtz9nOIMZq5qxBeUk8en6yPbFzzhX2W9lFPvhXPaR5dht33fP
 g6cWUP4JbffjgLsQs5hnGlR7NytPNpNtsAmhzDEHVq+FLcQNxIppNT3+x1JjtvkiNz56
 Xa33cbzQXyi6fuCpQxRqm/CBr/pPsORL9TsCsEe4ikYr9OvUxYc+rFeIa/nHXlrcaZ0O
 O9Fw==
X-Gm-Message-State: AB4q+uF8PXZhIJHy311NT+hORAZVwWAPTL9vg0m5Er6GgKVcNedbCyUj
 u48UGhszBTg7ljHFzOUOA1sJ4UWIAlWNORYS3aI8qAaBzfMrs2DmO5LBbaS7Hge8mb6Wv4cRoDC
 Mmj1Z9tBSWsf/Zc5W+k71i/QNV1M7KL3JxewStljd4g==
X-Gm-Gg: AZFdTZeYyUEfHSGuc/eHGh3fjjhd0onDDcI19E9Y13s2xrhCaTqxE46vWQCqRKpolkM
 c8Yyp9E1ckmtMNQ5za3xzQXeOVPO9rWON5ApGmiqVGmGWPrLL//vmIsQUGbIpz3Ilk/Lmmilkxh
 zld6v1AuEKnXixLWpRWCZeZG/la9jtwP5v/8zUuvO8OAMbiFLGV5EcYFVTDg8sMgcOj8GKaHowM
 pM6Px1gQEprW9Mn/XFDnW6jsUq6TNdFnv5rJnqTpW/Mf6FLqpBsgpWKyDIIJYzJl+bgmphn5DjB
 NbOyV5TSbslCL+hawJfmXUQI1F9I2TOlX982znXLYiKh05V5BsEx51n7duQo+4zEFBdKYOhs54x
 pFB5giV+4dhe7MFNaJNpf2KRk/NzIEsBiR5kSpEvnsCpc4XwnePdFj6i1WIsUHmyqYIaexNw20U
 pc4joAdWzu1Nx3
X-Received: by 2002:a05:690e:14c5:b0:67b:fa48:40c6 with SMTP id
 956f58d0204a3-680bd5d8ca4mr1074963d50.89.1797539927275; Thu, 17 Dec 2026
 12:38:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
 <ded4198c2bf24b3b8f6b6d0a3d78d2fec5502b03.camel@alistair23.me>
In-Reply-To: <ded4198c2bf24b3b8f6b6d0a3d78d2fec5502b03.camel@alistair23.me>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 17 Dec 2026 14:38:36 -0600
X-Gm-Features: Aa3M54oA3ee9fUfiE6KjDZr9w-QbPjTkHFbyBuJD6emzhz7zU-0_76WVYys1NZ0
Message-ID: <CAEev2e8aKLkPbcrZG5FSJ52EZrE1dVvx-YrUsugPiosz-bmCEQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
To: Alistair <alistair@alistair23.me>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:45=E2=80=AFPM Alistair <alistair@alistair23.me> =
wrote:
>
> On Sun, 2026-11-29 at 11:09 -0600, Anirudh Srinivasan wrote:
> > Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
> > Reset, DDR Control and other mischallaneous functionality.
> >
> > Minimal functionality is implemented for each device so that the
> > spacemit-k3 machine can boot up till U-Boot/EDK2.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---

> > +
> > +    switch (offset) {
> > +    case MPMU_POSR:
> > +        ret =3D 0xff000000;
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP, "%s: unimplemented read (size %u,
> > offset 0x%"
> > +                      HWADDR_PRIx ")\n",
> > TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT,
> > +                      size, offset);
> > +        break;
>
> This logs LOG_UNIMP and a trace, which seems a bit much. I think this
> should be a return

Ack.

> > +
> > +static void spacemit_k3_ddrc_write(void *opaque, hwaddr offset,
> > +                                  uint64_t value, unsigned size)
> > +{
> > +    SpacemitK3DDRCState *s =3D opaque;
> > +
> > +    switch (offset) {
> > +    case 0xb400c4:
> > +        s->b40010 =3D value =3D=3D 0 ? 1 : 0;
>
> What a name

This is the only register for which we need persistent state. I don't
know what to name the variable tracking the state, so I just used the
offset as the variable name.

