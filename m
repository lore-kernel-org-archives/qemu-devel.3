Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AA1606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tl70I2s5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd3tX-0003no-C8; Mon, 14 Dec 2026 06:07:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd3t2-0003jH-2N
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:06:35 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xd3su-0000Xy-1U
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:06:25 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4f4095a7aso29422797b3.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:06:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797246376; cv=none;
 d=google.com; s=arc-20260327;
 b=PNu7+9Zai6qSbvKirqy47rhRkFlaZoa/QqqCFMNQk/yncellKeVtijmjeL27iCkcl9
 XGycIvPyQLUlh3soGGGSlfSTxp6zrC1Bz/fnj9LjVUgHLeOcCugZEFA/AuMW2KdiFv+n
 dJm/093HPkV7Tp0ZBeJJgsC0C0DP2gZxhidSqiUpg1W/sdyJykGRtKKQIDK2LXyzzVl+
 /CaxZXst5/MnY/1iKwFnoqIgUUuwFviv/xhH38V/GivDzysZsnQ4t6HvIOyxFesvDK6a
 H0Xa03SdCkj/Nq8giKJamFi/RVkVoX0+Rvf8bjWcVGmIpIilYxA6MALT+ltpXvjTR2H8
 NQmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MP+6q3pLq8mTt1FzJSgdADXONuP/8rEv7gEXAujYgtA=;
 fh=KstwpluS8WfFtO3DEc7NRIQcmEbmzufqkZ2esB/xag8=;
 b=IYjUdpGA8M9iX2j+23lLOc+nafrg0RTQ9k2GKCF1JMKXGtDwDR4AozfPABtWi/z7A1
 E7HT5Gy9GSHdP0hDZ7YaU1PLluyuwC6gJr/D/eduwdHUgN5Ke1swjZtStsUfUWqGdq9N
 zT7CmqPnuPXUiukGAB51cYKbAvrlQqSyxDAl8o+nyQdJle+l9X8R21EV3KQ44s26l5+S
 3YXd6RCNw2ANP5UoegvO4ZBp4tBYxMUa1s5MU5xIthopEy/ELwckI/EX9R8oU9I3oaQW
 EO2zNHfd/vh1adzzsHg7G+8TaTP3NIis7JnNVtJ8bfGk7x00N1AL//nhUBAbnQ+KiXi/
 tAsg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797246376; x=1797851176; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MP+6q3pLq8mTt1FzJSgdADXONuP/8rEv7gEXAujYgtA=;
 b=Tl70I2s5jhjfuMQ+Kon6/Jax4tq8ScAU8yPQ1/xRWOWDtUW8FyVLDYMtEo4VwEqiKY
 1iFrQTJp4T5HNgJJfoFk9fwnHoADkGaqZQnZMWit9TvCfMwVh2MdBM5n9X9fsfBeMtXm
 8qmy7pWjAjqCxo5kESBdgTnnZ3hiQcUHiWFlEnSu2ZSqydy4dyHp9GdmUNoXzUyhd85m
 wjIL3xbHjkMx6m+YQBa1uGUiHkl5qPcnNyqUQCog5VrV5Fq5fIemJSBIfvJYiL8HOTCw
 iZqtUEZo1/boBxQneLNf54YF7F424aBYjtLleTSeHuOkhz2SZPCn6DtJs8moQ2yQLKkn
 ahYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246376; x=1797851176;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MP+6q3pLq8mTt1FzJSgdADXONuP/8rEv7gEXAujYgtA=;
 b=oRK5MsGw1XGR3AgFSLQDtKq/17ybZwRrEzoDFkMuSc5U6viVHPPmckIdRPxOqJojiA
 0SxfDv53AC4/6ODISzrKHyZzROZ+yBG2Uvf78evnJOLgBPRTzjW3xSELddy6BI4BAeX1
 gFqm1GM5c7gYSCoveSNTyd2Tek76svF89ULrtqPO1+BJtNtiu7KLtlt3LByKkgymPoeM
 2R1nkr+8B5OiVdDz4EbCg9uqA64TTuiwQJWYbQz6m4iqm+8yOQDizMJwAbIeN+twSq6W
 B4IErSRhBpBuEuDRTZD69+As5MJ1umZ5z4bcniKrk+GL9zGRXjRxBDaHhazzHH6QSf2N
 sVPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjbnxSW8dJBYMwAqg3+/ZXyZ1ZJKxFQTlagkxaRQDJ4gDAx4Xdt7hKvO68KTzqWDd7XHAM4MTlMfKN@nongnu.org
X-Gm-Message-State: AB4q+uEIvRpzBZn4h9/txsdGAfCAh5PN9U5i7Lqeue13/tF5SWUD/1Cy
 UTEuJqf418NoRtw5NeRVcO/0FAC5KNcO/JLYkuTRUStg5/lV6My9iIxJTqfVU/L4Bof05O8uMqj
 SWzUygmKzr7xDa4XZLjRUaMb7CspNjYI9g1n3HaHTkQ==
X-Gm-Gg: AZFdTZfZt4MB+UdprR8ol5vWbhmiLCeHNmRG9rJa/OtnNJiPsvBivspVcfIX6djMiOW
 9p23NPCAsP62yspKWt6iCKgzr5jzx1O45Jh0kLFqIAEY3kkdVBPp9bWDgyoE4R2Jf80k4Z5V8pA
 6NDVyrERxcAx6721eVeWOWdljwF1U5EG97fvT4QI3pYG3EKxGD8Nvft0IAdb40Ww2OFNVnvM2FS
 Wo0VyNyIB+MA16lp5yB+bfouiNqQeO4u33kbl2EIzNGBUrgbOFmCZ7tMVlCLByn09eqD3tmised
 yepQDwOtbwJ2PnpsTVaRJwGKmQdc2nymDORiXMenhMJ91HeP8XTbpIEWD9FvM+p158o7f7cocjI
 xZnxnZofYroGpvpTsm27InAfnrbPot1cRfSNgLHPbh6XuB8YvFM2VnWg6/rzujodaS4KEI5w6mE
 Ip7t8U6auWGLMBFeewjPbN
X-Received: by 2002:a05:690c:ec6:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b77271b978mr31873997b3.11.1797246376470; Mon, 14 Dec 2026
 03:06:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214105030.94251-1-afishman@redhat.com>
 <20261214055418-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214055418-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 14 Dec 2026 11:06:03 +0000
X-Gm-Features: Aa3M54qgHvU-t8KwfT70_8xcQ8dz804WlFujpWxT0_qDDjvLBp6940JGozKoJfY
Message-ID: <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Alex Fishman <afishman@redhat.com>, qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
> >
> > +#define UI64_NULL (~0ULL)

> I thought we have this in the common header. I checked and we don't.
> Either move this to a common header or just stick to 0.
> Either fine by me.

Is the name a standard one for PCI or something? It seems
very misleading to me, given that it isn't actually the
integer version of a NULL pointer value (which would be zero).

-- PMM

