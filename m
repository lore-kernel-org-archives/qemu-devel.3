Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D21606A327
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lknsz8m8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNhq-0006cJ-VC; Tue, 01 Dec 2026 08:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNhh-0006ae-8i
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:30 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNhf-0000du-R5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:28 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso13271914d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:15:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130926; cv=none;
 d=google.com; s=arc-20260327;
 b=Rm6kYd1FDNCaONlB9LlxcbD+OM4oFfCahv6pdyCvf7Zetdi6bUr/KyjLmuCjzgsmIl
 VL64cVoZlklQ71pg/oUZuyI+2rBVL7TWyGNDqLfhxvc7QmIWN7Y718BXfVw6Rsn3vbu2
 gZ+WmsXsN6OOLkmIUdRJyC2AuygfzY8/rlRvcHvB3iZQrZyt13KjUi0YGSK3JrpfuNzw
 6eLb4t8dDoObBEjc2BT2XKUwBXsb9Jngpo7n6lxt6hRf0Ac2VOSprr5ugVOQZe6L1kRC
 LKGSQFq0tdFAQW8C8d/yjWIopLrMF/fdskzAjMFMTMYcCS7ixlxzvZWB4o9tprfidxqf
 gs4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DN8FQBef56MRpFEUoUNb7WG1rn+csvKKc2/vXRVD0sA=;
 fh=mhSG5K9OwgsUxHxPuGW0ySGPy5UqjaxL1hq29+vcmJ8=;
 b=p30eG6kcLvmAwS4VWH340hZzwn3qWPA7kVzfDfW6mwqttJ3T4Z+ztSAFVo32B8Y7TC
 AiOZzn+IEGqcFpLKTpQpGlWKhKN7I9qWsZ2LcL8as6ya5gfNS0wIIUYjxremahzQPMcq
 Q1pDjdaU+I4TCKcDcX7fJZ3nt6ppPap9GDs+sv5uRHCccixyiQaXn9y0Z0H/I1XSaQq2
 5hxa2meUlhDS9Lb48nvUZXT0KY5M9iJMT01C4t+RUKof/+qJkq5dyUnGUaycs7CpX+44
 AZSPCZdnOr4439CYT9CC9KLSezPxw1wjAIAuXnMD5xUIfaySXX1DA2/6g4VX0z1uRLWo
 5ihQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130926; x=1796735726; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DN8FQBef56MRpFEUoUNb7WG1rn+csvKKc2/vXRVD0sA=;
 b=Lknsz8m8N+Y9HgDptYDepCf4K0lt9vx2q/gJWegpRJ/BIYWuDO8jwkzDY2m2bqYWhx
 zSf+WCHeM/Yvig/YyhVLpyONBTwgzdPIH5ksYs5JzfJWL4Yw6mxultMNx4PMhLHjsCDq
 Ln2IdHpd/3ezjDf1ETRbxeaLhBql9cBQNK0fV3MGDiYlRbwJvkQPvrszDfEDED/K5wGV
 51KcdwiCvN8tcJV5dqHhXSl7CVzyx/qUfDokmrrU3RaVTdQnJk4leRJUsSVIqoxx3Kj5
 wF2aCN50q4j7ieQkhr9Ppr/nnlosZgFD20RdoDY0AucUKL8zKR2muunFae8ucyw/Py3b
 L8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130926; x=1796735726;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DN8FQBef56MRpFEUoUNb7WG1rn+csvKKc2/vXRVD0sA=;
 b=zjwFsExSUPU07L2CAp5H/T7Xr+dMjbA63fiCKZSfwOiu9hFVndHNZkcFeKXSacYYI9
 kzqlvmQ9mtK8nhYclDqu0XuDgAuar8S81Ia/C9HrvDRXakm2ybRBO4QSs+pbpDRdKbz7
 qZPF6XXAJfcR3UIusfxlyk5lvbL80tCWBvLNjQy1hmUKKvaofU75vioiTN3HUwejRb3W
 UEGnWNSY82CGACbnMfDlehBGqJnVBmjgokUXdDsyoMcCQIVn6B5BvuAOnvVb6YcbkcnK
 W1JoO1t8f0qsm6f4ju5btsibTBz/rAhNg5+30YtNl457E00T/lFRWL06xENjNnOPm7tI
 7yRg==
X-Gm-Message-State: APuU4Z+RkOOjmOrgGxoAi6c0lGN9VrrxHvTpcGeEgPNjKyUJPya8oqAd
 iYd1Q3gZmGcgJxTL3pX5UK8DX250TUMJ5X2PsKz1IrizsndXgsB+JB9ExHrBH6cg568yBCucF5W
 AS7s74T15kxidcAIoJZkyyqTfeVAIETM=
X-Gm-Gg: AZFdTZePMhWq7oaUCMeqVoFZvF2F68RO2abmcb//adrH7xKdpSzmsb5+AqLXqZLncrY
 6k+EWv+WMjy0mUXWLGxocNfT4QAL3p+XspHRFz6Uh7jTmZuj/v6k4ANVCfwN1H103JaDi6FPrEf
 usDXN5j8+axJPHFo1uLwdgWtg8OTv77lgoiTm58ArVm218f1Sup6rZJrcaFxJT6AFQh8wNhqr5S
 xo7sdydNBx417Mt80u0baixLrWst2XV6JwLhcGfMONkRtKBKpBBNuCkrnDNDIrrGwgwToDvyu4U
 WHnLkcWop0JXKNayjYWLh8EIMckcweeAWyroZERMkbXXAsUpjzVGbs1QXnuD5oc3pQmzzYQWwN4
 x/G9SUSjGXKK3V+dTNwIX1qeH8LovSZMIpLRD9AKpVlYMfENmK8z3CfoNWQFVC6nVBMY=
X-Received: by 2002:a53:ca0c:0:b0:67d:c878:7dea with SMTP id
 956f58d0204a3-67df4503baamr9363180d50.50.1796130926490; Tue, 01 Dec 2026
 05:15:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
 <20261130-input-resettable-v1-2-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-2-e5c5893abf4f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:15:15 +0800
X-Gm-Features: Aa3M54r9SGoeWReYIkQS_D2m_iltf9Ejp2keuRZhJUJCg-zBcoJnRiC2JTrbx-0
Message-ID: <CAEUhbmW5EuFQeB0dASkXpYDOeRnskZvKnr9P4tEt6Re3My=zFQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] hw/input/adb-mouse: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Mon, Nov 30, 2026 at 10:34=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> adb_mouse_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/input/adb-mouse.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

