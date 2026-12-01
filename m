Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFCC606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=facVRlo/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEl5-0001LP-L0; Mon, 30 Nov 2026 22:42:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEl0-0001Ks-4x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:18 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEky-0002qW-R6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:17 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67db0791748so12872936d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096535; cv=none;
 d=google.com; s=arc-20260327;
 b=inc8hSxpj1kVVnCMAARVwYFavfjNtODSHR5jaTl/Ek236Y2jzqH2qrbki2qYS+Fudy
 j/zZ6H9akddAiGCdCc1SMWdBT7aUqXo1NlSaIU8BzVFnsfuY+QBcSVqgQujKU82rvbdQ
 wt94pj/HtkVQWjhcxNVAPFH+3xfBfF1JCD/XAoHTFLyr3x/WpCnhXB+My9xBI13BMnR6
 /5ZbZl1GfDpFJSnqHAX+xhqZkIsTMcBtAxHj+/TWG/kJW/JqmCGDEwjqS2kkU9zYBBu8
 SLciKkxlWAkih3TpKGFsX9xw7WxIOmMilxUXbm8zmdBOEfER7OqvUzcf9h1hzCO7rsme
 ShbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=btA9g1r+hk/jPm8TZnLl/vDjLWMxeH7pf/UM8zuRmAQ=;
 fh=zbvUULH/vb4VacnUi3kTBywYTMLEv61oKv8aT5z5Wv8=;
 b=epeQEu1tjo/goPBIOrKW7U6f2fDJuDeBHAlbM26W4zlY+uU+hkRgvE03ufG/BZ9U2Z
 FsL+O7uKknmi7bFt/zSKQjesKZl1MJxY93X8v5jta1NxnZlPjKmaPA4BmTywziAp32uh
 18tH+RDUG4rQRVtPPpzQyjzZSdtFahwwgC/SamZ7pjGReq6Fr7oj8NqD3ieKcdKxaCd0
 umqbY+ELRFzyn+LUSEDBriydeWRYDNnubRkoSVUB22SZWmvqDsIxJwsXaNyNrDaZJ3BY
 acns7JscIf1DhDxUbrDmtpIxcAdqYFbgJKpTNbmOJnjODKqHsD3RvOIRg+QGNpyhvR7e
 Hyag==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096535; x=1796701335; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=btA9g1r+hk/jPm8TZnLl/vDjLWMxeH7pf/UM8zuRmAQ=;
 b=facVRlo/p+JNndaA93yLnowrUPG/XwHsCqlHVHsOnJStFxYHvnJy9go5bXMMZp9LwE
 k+h4ELdQPS07LYCXZUv4iQdxosJTrHr8rbXDzxspBLj3nd6OZHg5Ia+K/73wGdr0yBPb
 8Qxm/ykywiNaMFN9405ZYQ+sBFBjGaxiUJ1ccEkn64F66dIYu+WDGbP2GhF36kG7hgJo
 8uFUySj1wosX4mHyN6i+CzuYli3gID/hPi2do8/GhtKS9y630WFY8Kn9qxNa8UgL4J2h
 pVx4pUbJLGvTqf1tGwICu99ueKqwsieSuhwyD7d2dORycXk1YHW6Q7Ey1s18CCYohrFM
 Ao8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096535; x=1796701335;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=btA9g1r+hk/jPm8TZnLl/vDjLWMxeH7pf/UM8zuRmAQ=;
 b=lxhOqzhVLanj55M1xnmFa7KMZ/V5VesoaabeoyIDMzFnT2t11pf4ZdnhF7BvkWyM06
 JN2M3CYlDzuE8D5yA7preT97hsPeE5MQBq0phfezhvs+FpxOtTaYcmHbdVMnTr4QbUbo
 XfbmciiZEAPxfLho6mGuWVC2ppXUApy0NsUs3iMrPkTe6uz/X3TQ8cIw2iLeJ67vhVnV
 UkZTdavIQJAaN539d9ZOWTxyJtsGo17EY1RxhvbKItyY9ZoYyehuvk0fMS/ENBeBIXgr
 70TJBNWRIyx0LWtVABRXEkQNsQsRUcStF9ct7qW1jPDM/2n8DbVvT+/MqRj3LRqbr4kD
 RKdQ==
X-Gm-Message-State: APuU4Z9LfH2T01zXg3w6Fp+Gh0vJx/WmqbLgypheeV1UcCjKPD23IXRe
 JH/p/XS7IY01TcjmZGIGh1jm/nmrj5QQ/EtYKwQT8ijEC0aqWkQLtGsGUsODhdEPa9EHJUt6ncI
 gYC1nwqm+Yrw05V9M2ivVwdqQKuU8Es6DeCHWYBk=
X-Gm-Gg: AZFdTZcjIvSF5t8cld4oxje74O5CtN2aJjzoi28bX+Bz6/p1tsg3w3zCPXRSrN4dGMn
 TcatjwjwL0JTuAQFlsYkk1/6MVZ45DxfpuGm+5XQWQO3k7pNbYDM57F/stJmIQ6T4xQL4WiWQLi
 NvB4oFPeZNMUAj8s0jDElAY2Pino/Ew3NfFC8db+lQuypOWA8vHK1UqI7X71LwtcmVWQ011MXtZ
 YIwyN8tyFB7NItplcfOcmQgxGd7BRl0Fl2FO2NCCFIuBPAmUCm4cDYvZ7xpvm3T5qgO/nHRplsu
 /uENtEkyTsa62LR+vwnS0kHB8UUDWc5X6xtte6gx1ewvNIpDUXF2EmYmwYncVoAaLm3fVSODfY2
 AfEkmto9XwJaxosc+iX0V+L2hBCryV9w+nvQXQ1rK6M9I8XOY0QvwzEnPSCdygLDrKa87Rul8Et
 HT6vR8EsLp5ZR8
X-Received: by 2002:a05:690e:1444:b0:67d:ab84:3bc4 with SMTP id
 956f58d0204a3-67df42bcd07mr15599868d50.4.1796096535292; Mon, 30 Nov 2026
 19:42:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-pci-bridge-resettable-v1-0-cdf15c9252c5@gmail.com>
 <20261127-pci-bridge-resettable-v1-1-cdf15c9252c5@gmail.com>
In-Reply-To: <20261127-pci-bridge-resettable-v1-1-cdf15c9252c5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:42:05 +0800
X-Gm-Features: Aa3M54qQ7Lf8WSiYIAaDk4KBKR7sd9E3eOy6bcN634fWnBz7PG9h59rKqLHOw5g
Message-ID: <CAEUhbmU8JdtXzAraWxF89skNnSmpxYOtsKA4g4rRBx3e5np4bw@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/pci-bridge: Convert gen_pcie_downstream_port to
 Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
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
> gen_pcie_downstream_port.c with the ResettableClass hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/pci-bridge/gen_pcie_downstream_port.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

