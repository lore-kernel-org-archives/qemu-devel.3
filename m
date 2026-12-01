Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEBE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPk6w9Eq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYElA-0001NT-VW; Mon, 30 Nov 2026 22:42:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYElA-0001Mw-A6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:28 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEl7-0003R0-Ko
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:28 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10333440d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096539; cv=none;
 d=google.com; s=arc-20260327;
 b=FVgzruBLaaNSSsmsHQo6RVEvHW6d7CHo4TlB2toM0BD1wJ7IAnTcOCe+Qby48wTZvr
 gwgQ7rY4muPFBZiw2SBDiBYQxBnnHrpqyiHzx4g82rFobPOC5S/iACdZwzfjlB6H0GiJ
 wOUx/YKCPdhEuJ/Lf+kflUsiA/wm+2FNeBbrQRl+ifqAty09Q2afmOWxjXEkZBjJpZLn
 jZJMV4FVjaurCNAdkw4BFnY6wvq3CDWBdmdvxD76cSz/iaVEoFUMJB4bgjd30J0968ot
 9t8c9Smp4hYs0pTq8Z2wnUAp1K3WM2TCqxQ1SGAjjFrhZPZVx8AksLTmG1wZXkMjGdT7
 FPtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TtXY4yQgDWsuYD7FawwwhIJ5XVdKOWNGzNXgiAKPg5M=;
 fh=zbvUULH/vb4VacnUi3kTBywYTMLEv61oKv8aT5z5Wv8=;
 b=lzpOK4QltGJ4f+FSg3Ogpvo9DWFwGtU4hatzvUmhlci6Ppslx75EsS70/256Ra6ODr
 YTWNOxt2WKBaQnGe1C0s6RG5RvPlBExCRnJrswXeAuh7KZkzyI2ThvaYR7gyNh5xRFLV
 40G8RssokS+D61rNqSoN+EAcn1XTgUeSZg/y4FAMQQhZ9TMGBcHEYZlbWe7upFbOie7p
 5dlb7e//tVomncolf8NtNTd/RU86nOHFeMEgpXaJ3NL+rJEOQW4idCY1k6IGQzv6B7TV
 DkZQCKflg9ZsJG/9tycdGHotbSacjWYUbWlWgsBelvdCUVeutFPZswyZMAo6BZhJl63q
 Pj4Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096539; x=1796701339; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TtXY4yQgDWsuYD7FawwwhIJ5XVdKOWNGzNXgiAKPg5M=;
 b=JPk6w9EqOPcZ9mSaemVwUUzzDduT5b32NU+eLOdXgMZ5Ds1dIoSREGBPCu+/Ee8Uai
 RYiKGI8YCsaHeGd870+8ao2lr4vxScjLMs4AB6itfTBnPEEABprfWXyQ9kfFSQCVVpW7
 u88J3hsrsWChJoaxccFFPym1n0EJk5CQfbpWc6p4gcUnT2SpUC8CS/M9klEneSPpmqXG
 F/aG8tII8yA4rb+sKuEBC1nRxS2fgpOEqv1kukCSWfmkAyEElt5yqRz+ToBDQLUA6UaJ
 RnepZmjA2v4JVqO8BjCLYvHBtKz7lqY4WbsihheuikXgm18NLCY2IXE6kdbVtNJSHz85
 OZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096539; x=1796701339;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TtXY4yQgDWsuYD7FawwwhIJ5XVdKOWNGzNXgiAKPg5M=;
 b=Md11u2t3PhoXomTTgWkNI339E2sW5BA0Rwu2EJnYkW3tN/b9v38hqbSaqCfDn3vAnm
 d4tTpaJMc3u2ujj8kWftH3e9f6HDWT6mWF2YrUoqyX9W/vq/fdmYfBaL2/yzeMhm2Jcg
 +iw4Ux+m+qFk2LGuRr1HvQZtc6+9ai0lUQJH0ZNi8NJcfKWaOgIKtAYh4qhAy/7Vh6mj
 zBH1kj9t0D2iCejgOEOBqKpYw/h0fh07FpKjuNLWZQfuTeCMFqYk81X3uVSm/MyXzCRb
 ok5wqFK2IISHK+UgN/syjtJ3pDmw1R0YsJXzrVBdqBGrBsmuBGLL4v37SJKuwRujarV3
 BPmg==
X-Gm-Message-State: APuU4Z/7MxFTpla0wrEe4gVSmOJrAJnV8dItYja8y20CU4aJNIUPAXNa
 BrLAZ75DLc1ZohYsKA+JC3Pqeo6HBj2SQ3mre+NY5QDLCqgyr01w3ljEGygzHXVOPJYr+8VciMc
 qrU9HFZ9BqNjw3Nmgzm/oxpsl2LB/SpSSZzMPaIU=
X-Gm-Gg: AZFdTZcNJVOYLiMpktQ6Ouc6COcBmRFyXxC0xIe3ndp7uWtY2dkK3VL7kySVpMmnar0
 JPT8NybDtoD29lo3Y08UY7spDsUUFyZ+1kRcXAqnJnS6U06Qrn9tEqIYHV7MlhzJp/hvGTmZ6rQ
 xp8wXx9J38keDixrHOvYS0sS1YEC//vbXeq3ZRVCbtG83K6YMift5n9p81RSWUSSFhb0KACVKsS
 7HO/aWO0uIbjoLxQR7SNk7CpaVuTTPS4L8GIuH02KKdZ9lUO1ZF8nlR0lXesxE0HCS27Z/zP97v
 Cke/ttmE8oQoQ5WlpjsSrP6nDxRWeUYai+UzLUF+pnlHslLEG+cqlWmxEHo+VhO9rZaByWGo3tP
 ELZbt45s2kMAuvsmkU/2X28VmTKJu0VPNCE/qYDjLt5aGGi+aLUjhW6nNucWDbUk8UDk=
X-Received: by 2002:a53:ac99:0:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-67df4421045mr12163513d50.34.1796096538675; Mon, 30 Nov 2026
 19:42:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-pci-bridge-resettable-v1-0-cdf15c9252c5@gmail.com>
 <20261127-pci-bridge-resettable-v1-2-cdf15c9252c5@gmail.com>
In-Reply-To: <20261127-pci-bridge-resettable-v1-2-cdf15c9252c5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:42:08 +0800
X-Gm-Features: Aa3M54qBZcdrd8mSkVb47Zzfhh_MeP6KoLZGLRrj-jISMiHCqIt9v03VlV0r6dE
Message-ID: <CAEUhbmWhAYqv5k2E=NfUmNr2MSskW4LcgGi6ebmi=E6HmLd==g@mail.gmail.com>
Subject: Re: [PATCH 2/4] hw/pci-bridge: Convert gen_pcie_upstream_port to
 Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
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
> gen_pcie_upstream_port.c with the ResettableClass hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/pci-bridge/gen_pcie_upstream_port.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

