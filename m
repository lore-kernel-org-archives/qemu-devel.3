Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785EF606A339
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLnDiBhw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO0W-0006h4-1Q; Tue, 01 Dec 2026 08:34:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO0G-0006ZB-TZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:34:43 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO0E-00034y-Jj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:34:40 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14232422d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:34:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132077; cv=none;
 d=google.com; s=arc-20260327;
 b=NENDsdfc6hFKSdZKOXsczxlQqGqwm5wU1vv33t4D3dX+fE0SKTU9U/A2drQNxDt813
 in1iy5Rgh2SGXkh5non5HgK2pHjHdlGHUAd4e/QAnT+WURKDiqN67yTxXuj2nqj3v61t
 93T150HetMuKKt6KCX6up+WZA6Le8esJlVh5DD9TZYrQxEjZGIM+EFydC5LTKjy9if/l
 9SFSRQTBfckAnwzoglADV4ksDXcg2wJHEFUpNHlhbgkVWfRV5q5bvt6OMFpebnx6mY30
 1IWksYu0nIQDPYJfuEQwz7HNXyG4Otr7AMFppjo6c0JUlOol1ynHeiBYjwlZbrcpVLEr
 FWRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=VEBegyxp6uK8K9okjSAhG+2BNMAVh0oXy4QH20i95Xo=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=B6zwT9/5mOgo/nGfUNzN371kGHgE8J1fPVrr2hWTbvOGft6mz5m169kC1y0GI/pKal
 s0deIWVA954qVXhGkLYlEhT1uDPPKPTqcz+xm4/I1x/imI45yy8M4haENQmWFpVJchYs
 53Lud9OSx9ftLquw+eMZWXnZ212gkgCEydoj2eg4gRxkHLGeWLUwYaKHLPiaL1tfPj26
 IlYdnIgnfp46myyUXDhx8Kq357gXswujTxvskqlyVatoKrYq8UgA00/j6Xx7zJ9xQFRG
 pQAdRglJlup/045DcWpYSCnru9vM+nwh8z0akzInp8tQjCv2pt6OthQXxsAniwC+QKzn
 gL1g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132077; x=1796736877; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VEBegyxp6uK8K9okjSAhG+2BNMAVh0oXy4QH20i95Xo=;
 b=tLnDiBhws60wgoM1V4n8BHhAJImevhgh0LWzDoPrgEnrxvdHkUL0Tit5KsyH8OhgeJ
 5MFlXH+MaDYVoASNAYgQrHQGjNxOap7jBFqeHnOXrFX6g1tP49p800OHNdVmoA0oTLCk
 8HKDa/1+uANngsBhScY1qcpn44fBfsNSupYPHbtbzGpVH/t5YQmHYyErEB061ln8r6a4
 t9x3lIsUyRzyRD7lALHSHTuOiK62dwzxctQL8H4sRO9885MGd2BqKIfii/AEy/ksWCUZ
 D+drqs1xSl94S/ZzRHKVnsJErubBdqm3+/7SNet/+oDxXFqYux6l+P6EoR/E3pZhM3ES
 1p5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132077; x=1796736877;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VEBegyxp6uK8K9okjSAhG+2BNMAVh0oXy4QH20i95Xo=;
 b=M2yY9ejTJtY80lfqArOiz5G0UceGX/d9cGon65olCoypC0qFJPk6Bw4v5f+TzYcOfG
 rBK0VEjcVwVq4J6BOH8Mq0OACckW/qmwZR8TGiu6r2N43HZ7R/uaKUuQEmpIOfe4JIdA
 o0CSm1m9E8L4EVRMv+XmnkYk78CaffuMLGcFnwEYxrexU9QLlpw3QVsQlIamNp2Tmvcp
 8E6dBrYJZnKZ1wZyvPD8vz71rTEISPHjwb4e2iKb+gMy+ZSygxZ/xoAZjjLxXjZR4oyu
 Lw61C0mrHOZ8Afv3pHQjJIbThY1cj7AYwf5ScLU/imlSZki9u5tg+OSG7PLYpIet+Cos
 kfiQ==
X-Gm-Message-State: APuU4Z+YvoKG0WfJn8Ceq3vfNG3LDFG6rNPjv66KhYrtLpt/YnbkmUK3
 906/FT2D+Thmyo9JuefxZvDyw3p/fdKpIi1dfwPfdix7dBqsf1jDOFOS40xQSrbt3Q1qx4JinwH
 Y42TCrua0VBOWQfthsK/AwO00tQRzhvE=
X-Gm-Gg: AZFdTZcDknNUOrl/c0jKmGaB/37N01gZYMt8Qs3du0aanUF8ILemlVcCaGePRZChSyd
 mVi9NS8W4YE7TDo+4WNQmu15ujA7prqEb/KW/AAETzvBuBFWzkIM3qVt1d8JuZoUPB0+sInGXd4
 yVXr5+AiUlZHDg987nxNQHR/qzcPyA5WNIct0XRjBCALIfuJR+R3SAXYBlsQbBEpXmk+QQm64vF
 /fhbsCHe02ifmt5VKThjnzB055nUJ3urobGC5By2VPynKpVItBUlM+PnUDXKYmqSVmDWPnF/pcu
 TbTvbeluo7eHBr+JAvXJxEr5LH+2WA5oI3dyyKyPe8R27JxkqjM5Y/7cZqe7kDLf8hF+WMN2z5Q
 NPCgD1mjWh3uypSgof22+Se3DHkMFGIU0WKpR/heaVJyTKvJfYqofvO+3torvCoAcaL4=
X-Received: by 2002:a05:690e:169d:b0:67c:8ea:be06 with SMTP id
 956f58d0204a3-67df44813d6mr14064801d50.113.1796132077250; Tue, 01 Dec 2026
 05:34:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-3-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-3-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:34:26 +0800
X-Gm-Features: Aa3M54qYF7m2IsTKBQdSf31iIRYwSSnGnb6tnGZNaIVW12KhdpTfs3Eg3Pjn2WY
Message-ID: <CAEUhbmWvx823PrnTDU-8MSqAizSzcg_7P7xfhWjoiEbZVR5xsw@mail.gmail.com>
Subject: Re: [PATCH 3/9] hw/ide/ich: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> pci_ich9_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/ich.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

