Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41689606A333
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZ1VzlgR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOGs-0002DE-Ia; Tue, 01 Dec 2026 08:51:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOGC-00024X-Bi
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:51:09 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOGA-0001Tm-PA
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:51:08 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10862446d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133065; cv=none;
 d=google.com; s=arc-20260327;
 b=V6sH89XT6lzTN7wCOknyn9j3D9lXNuTbPRwVbtqmI2xDlATvafczljsjoLMDGwb6os
 vbVNvf8k884Za0RNFq5sHOJ88ELNHnrLVfm4hpGXZDXyPKUTfY/9tdWkh6UyrmDyuchK
 hHUAwlbWBjfcBQ2FwEGkq45t+cmZYM1Rz2ga+JHOnnGuHtbm9W9uN2QTZycIxrbVGH9Z
 62ZD4697XqR7d3QDmJ+jeGVfT8gybE/luI6mdFB7qDWXGsntkAkuXNsmH0UFku4y6FS5
 bXwtoksXdAmGLx66QnKXlXXfwvTzn/tRtu+EwSHmpCXTnVhKTMOK1+TSJs45jwlKtjZS
 KVkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=kgl0GIfeZR9fUnNJt/+p5axQkWHdvjdHIopS+IYcJ09BUMcmDH7I8El+lX252fqTWF
 mOcWC/Jgs4WW3fNDoLMTyGMk/xBOLEA+dZpezGZD9Oycp2b4a3ovnQUdfLg8ZZMzNu/1
 FdNwHhfdcyTuNKb9AwXBd9vMeiPpr3SisNiEv1lKU+s3Qt1XKHGspAD4Z9PHkY4ANyAV
 T2WMv8pwTVEL5uzjQg0ViKPeJ24YmPnDRLnG3Uw/A9PqCmOgTTPEb6KHRE7sgDmj0+GH
 uoOkFHRJK3oPBkR3Wi64ICQD7laz+o18zHV2ENAv3URHWed91j9Qn1EN5SpBzBLcLjun
 CtSw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133065; x=1796737865; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 b=VZ1VzlgRx1uFJzP9dZ1KTHvkLxVqRQuyDvg/xqnK3WNRVqi4eMUpUsz+uqh66wVWPQ
 xOsQO63H57isYRcSd9ijQS/ZljVBmhzYqPJ4sKLVq54ESkQC6nyZb9TdyCZ0lFFHS25R
 d61pSZOz+yrEaQywndNIdHByAbrg/4grLRLi9kpXCD1ZXZotUE9Ijwrmdy8S/xVz3bpA
 xN9vynTo3IdKXowFj8KONah9V5ptAEb9HFto3MhfEVlarO3CHsH2us6zqu3Zh8/1vnTL
 1uMsgRjku6CNStDFInDcDpJBSnbxmpzJWI93aDOC1k6HQSACQYyh2wee++7OmFlmwh4J
 gVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133065; x=1796737865;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 b=NYQupQHErPlTWoDRfhaecfJ1fMTgIbHXmKwKu94k8t0dhv9hPfN/d6Yyuk3ZO0W0fu
 S8ujGi8+yiZiWRRz4s6SbeILwTRLEmV9NrETuTELJ2chHfNW50R6cAsN8n1j/pDAnkui
 XlV2twHvv5vtlP8x7S4AB+m4/8NfFWiKkMJhlM2wLZ045/efvWk7rX97/NJkruKBiqqd
 eGYUE6BJ4jPB4bkPJ3jfT3lgW4dB167AIr5vEQequuyC8GVUdIXTZpnF3Ma6exG5D3Y9
 itSTD/hgFHp2oCmLcDHdvygLORwtRfVuMrC31KEyZRcuOjFeRIaKDsi+0yGC+BB9SmGU
 vytA==
X-Gm-Message-State: APuU4Z8siPh0IHn/GqyWYOgzfJ1UlCSvJbKGtM+jvVOhqwQQo1t9kXGu
 GaV17aHcLs35qOX89Hl8piKTX0yaagN5nzZ7d3JciuNxCnKkNxiNPjObY+5gGx3ZMT2mqpBmp8H
 QKWvgDYJTrhUSSeuT7o7RKdkWBZfF+0s=
X-Gm-Gg: AZFdTZdMBW3i6SkN80ZxBx5oLqzZ51w9zjtwNTOwmts/2oqNYA4fl/OZ2+dhkAKVN5x
 fVv+sF0WZN++CTQGLqqx4V77i1+l1WgrceIRRf1/gfLwEZxY5/VYKfcv3FAf6fxmS2/+YvmA1ie
 D9qoiD4fqeIULappnruFQEEMHXSdOZCYE77RPW0ddznTYVFQwtYmX9FqwbHDrT4fkx6SbD+l5Yf
 880gXXGJAoYYVW4SY3ySoDO4llwh4yFa53INQgx37gqIUSebitKvpXoLvh0LvYR7s4HBgbndyuk
 0uQuSp98g62n16rPydV9bj4Y5VNozmJTn1vgjtxgRNcUL+80nuQmpgZ3SPpn5pU/k2eiohNqIOS
 XKAagAaqgLRHWGjG+bn81mu7l6gAiqTJztMQ3OP0pY2eLJc9FliuBfbBH26BYhRKJkBg=
X-Received: by 2002:a53:ac90:0:b0:679:a4a5:10c1 with SMTP id
 956f58d0204a3-67df44234a8mr12229608d50.22.1796133065539; Tue, 01 Dec 2026
 05:51:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:54 +0800
X-Gm-Features: Aa3M54okC5XigN4qActh97sCCljb2YVkqztmKqIVvmjX7kNpLNienEUW98Lzouk
Message-ID: <CAEUhbmW_ndhUY-RdN=Hu5_vZtzsTk25gXkZ1DUNzYFnvkP=Oyw@mail.gmail.com>
Subject: Re: [PATCH 11/11] hw/usb/pc87560-ohci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/pc87560-ohci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

