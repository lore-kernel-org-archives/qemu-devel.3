Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA925606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QsxIwIz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1BW-0000k7-CE; Tue, 08 Dec 2026 14:49:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mdspan.github@gmail.com>)
 id 1xb1BT-0000jg-SN
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:49:07 -0500
Received: from mail-qk2-x09.google.com ([2607:f8b0:4864:34::9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mdspan.github@gmail.com>)
 id 1xb1BS-0002V5-7M
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:49:07 -0500
Received: by mail-qk2-x09.google.com with SMTP id
 d75a77b69052e-54d2128cbd9so1173121cf.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 11:49:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759345; cv=none;
 d=google.com; s=arc-20260327;
 b=sGyAF9oHua4McaZeCR6NH+Es24MMb+0qrsGhUYFNblm7dL1WogKS1dRsbX+VjeL27n
 rKRD3MA6xg2qXkOB+2Qm1jEhrM/aH86ZxcGVOPC5UWlyFE/iSfAXzCXCc9W+trXCUfYo
 c317ziWE+x41CZyUuYG/yo8PKYprScaZINcADvCrT7zphcVCHxTMe3M0mUWpRHQND4hN
 6D9Au4sKXVzMWDZpnvFeAWC8zxKQDllIqx9Myd+sOWv4j3oPFRCja1lQUfALgEW26Jsd
 QXcjTmbK6uSjYG6q/cSvCJMnePm9LEWDHdM8gGOOxph2/EVwy4zu3ks9MmDPM07iw3HP
 1Scg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gcfcuQ/4gyL4D/LUgrxL+dlEG6KmBhQNPrFDnSmzO3w=;
 fh=TFwZ/DSlXzZwsHl64+f9ndbZTRy1SI8BMmH3fIO4seM=;
 b=TWL3zqbbo+Q64jQKFWOLl942Yt8e+y+VoX7sEfHOXPaOhOkRXMT8Ruj4ttR4x9OSto
 CwevuP3FDCIazdOF2/63IPlRqNvm2i7zNQU9JzpaUHWaAZ9M7OLxDVZrfSj+thH3v7XE
 iBT5lub8ISlHxlXRZ1BvPIrKGPHepxw+xCBsQoJTxGsy7lW6FWehB/4IQ2C9YaJsuqvf
 2FotX7EadLfiQICd4DmyFwMT20HkhRv98WU0MdrlLuH2uKt/Dhs5ajUMRx5FlcsMyYW3
 HVsovsNX7PuiGd+CPVvKokBvsNz3j2ygzN90l3uaRRRZzysbMZSWJU6zN3BIHQa0TA0S
 CJFA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796759345; x=1797364145; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gcfcuQ/4gyL4D/LUgrxL+dlEG6KmBhQNPrFDnSmzO3w=;
 b=0QsxIwIzEvWdLz5tvpUjBMvgx0dDcuLhbyvYv1l846rB2qaoED5bAZkmhsAR0ORJOF
 x6cUP2cvYcWT5zuQFyl0Wfxp4wDlR4dneduGp51dUs/Zq5l5uOMs6m1pBxC2CeHmEY0C
 HtAwmN7x2E+lYwXmcyjo/Q5gU93+lfNwfAPy2BRb2HXwoYiduazgiBdo/FTZl5dcRXFo
 YKJ74nZuVqiGgACYuOBlp9lhuxBrTBmrHLL8RqR4Rh2k/FYMMZ8sfbns1/0izB0SEWz6
 zofmpikc4zGa1Tsz4FVxhntzUnB+TLYne0t6RO3tCt7nucoJjiHQxTePRBri2BVVjPNt
 EFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796759345; x=1797364145;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gcfcuQ/4gyL4D/LUgrxL+dlEG6KmBhQNPrFDnSmzO3w=;
 b=AMPqJnGxJaXsKlaK3hju+ncW9NesEgDWYNCMoNybVV3PVbRf2SnLlaRhtQbUS8FrHK
 gq3ZN9iTWe3cSFSsCY2dKTcXeuT/R8UiAsqoTHKkuHLrBoIdxcFaAN+Wz6OOXBL9XbCc
 HQa6/YHqhz86FwXHhdiyERhFZ2YWjP7uXXILNipyh6RgzsGH6R3/QYwKkwvmZKKK0dS8
 Xb7RC9rzEjB26NHZ8lkbSkCQBs32Q99RYFQ8ClmLAMq6m6oo0Vk+SLTs51WuS8gdLI1V
 zTknncAb7t4SL6lmq8n45PvXpqqbGCA+kRRSIA7RylzJ0R/CmBNIqb3OEM10PFNr87M2
 BK/Q==
X-Gm-Message-State: APuU4Z8JygXJmpGtOwYg6EbscqM5NSLaopfNzclFdLI18NDIZph6tlHH
 Uj+vhhrkmjBEfTTM68SFoKtDo3P9S3IVt9ezAeC7rDQAzcWZPS4HJaIwLFpKIcewWMv6OEGf5d2
 nf7XAQTTfoa9FvIhMktQIaQcxfxTkM4+4eyy+BmYCxQ==
X-Gm-Gg: AZFdTZeM8R5siBZpf5qkziDUErYdeN0G6eOrHuGCs/kn6quEyMTw8QYomWHz/PJ+bsI
 E3S+ffCVczq7zVFqvSJX58efwcGsUw4JouBVCkuFENavXBZmKHHj6AWZec3TtUNcRfZsNFZmO7n
 Mm7HB3vklpawLRNgdFazHthvDwg1AdLic2Ig6aevi78NsGTRXfxgsDcL2Sj6LKxYtAz1cFR7l5w
 mY8P9CulyI1/nHkIN1LDotUo2styTaTfQFb9WLE8lYP0RlhWcrbT/OicxTvM/1K/3Dfs+1gkGAP
 ZFTD5wuqWncq5jX817ARKW7/tqzBaUcs3XJYcSRvyG0fWNryXJMzIrfu+c2DULzXbBUVe/vmxpn
 pzQuMafQVIM6f6yfCsym4g91kZIc7bqcadxL6JHXDrpxUqyH0iwIc8CEvgiHJ9oRXQ11R
X-Received: by 2002:a05:622a:50e:b0:55d:33e2:a351 with SMTP id
 d75a77b69052e-55e7da31ba1mr1718051cf.15.1796759344694; Tue, 08 Dec 2026
 11:49:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124101655.2269531-1-mdspan.github@gmail.com>
In-Reply-To: <20261124101655.2269531-1-mdspan.github@gmail.com>
From: Tim <mdspan.github@gmail.com>
Date: Tue, 8 Dec 2026 13:48:51 -0600
X-Gm-Features: Aa3M54qNC1QViTw2DOYwLlUBAFSDAxnm_I5AYJhBvgaIhcnOmZFUSgz15CjhYWc
Message-ID: <CALU8FV8J3NXadtqzC-O9AX0SRgEK6CeyE75gR_5ETNYxKt81Zw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] target/i386: emulate LAM in TCG
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org, zhao1.liu@intel.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:34::9;
 envelope-from=mdspan.github@gmail.com; helo=mail-qk2-x09.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping.

https://lore.kernel.org/qemu-devel/20261124101655.2269531-1-mdspan.github@gmail.com/

For anyone not familiar, LAM (Linear Address Masking) is an Intel
x86-64 feature. It lets
software store metadata in the unused upper bits of a pointer. The
CPU ignores those bits on data accesses.

Thanks,
Tim

