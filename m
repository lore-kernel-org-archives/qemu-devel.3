Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA45E606A33F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niIveUGg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNli-0002XK-My; Tue, 01 Dec 2026 08:19:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNlg-0002WP-Eb
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:19:36 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNle-0001gg-Sg
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:19:36 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11585805d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:19:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131174; cv=none;
 d=google.com; s=arc-20260327;
 b=rt+AGPNskuFo+zyTtDlwbXnW//MQUbFUHtxaQdAbxmRF3CRp6upahb9IfnwVtVD9Ds
 RKV7+36sQdG5R2x+DA5E6eZ22Z9wuQEsHkRh9gwhhlIkdGQzMBzqekgxZ5olPD+zAd6e
 R2uqMOVf9q+YrVkFSOoX8qxyBClhuVgijkPN6wtSoEyC4Ifsl+Jm/HLCHz7btMMXSJf4
 J1Mq3s/Jr5H6poYYqx17fCorblEh2q0rDqYdGHQtil8CKMru1gffGpHDpxn2OzbwjHWg
 JFzs0Xj53M/us8Vm3HGF/7KeMilPv9kVml+pXgksHAvXp5bpEm8cog5hYY6AZGTYWtJd
 A/hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sOvT9S55qojapIgmPiqqunECt/XRCLqY1vt1dS2Mh4I=;
 fh=qyjEIwGxgtGetAjpjGX0y4fiwG6HAWL4ODmoQzRpYzw=;
 b=PIGjjPJ7v+mdmRfjNyTsrWYua5A2R/0GT37W9g4CKzK51eW+s00wweXbzjeLlN+r3f
 y6tXNeRCc8GdKIP8ZyaA3tgNklt/GpZO03xBRT/Fo39DQIh3IM1XDIg7Zy1ru7Zw8gvM
 +i5s0LmOca0XJR2MEjgFjCkMwVuDXzNUKrMEvS5++QCbFReGHGNmWmTUOWQ54SXwm4+r
 lpP+5Kvvr9ag1UdIjP2iOrevdWycGkvo4siDaV/LmtmchqFnXZKy5kz8Od77FVNss6jH
 ECkdRWfr5Ro97+2rgmyxayhGIyYfIhc+eprR5yWaKJJlaA4nYfGTuqNAtEauwXH/Ac6a
 vEPg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131174; x=1796735974; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sOvT9S55qojapIgmPiqqunECt/XRCLqY1vt1dS2Mh4I=;
 b=niIveUGgltSsaGmZvRwynDJQjwK2NKu2v3w5n8tkj2y7CzVDN3UJu6PM9cKXKavz5A
 r4qFr/FUEWUxtcSt2w5JTo47pJTtPj1DWfmM5I8cnDlyggCYzpVpvqNKU9SWNttleobF
 1c5rJkfuzBUl31B3nlnS6QY5nZyPOdxtkHTwqZcltfCFUNwI7d1Lup0OP63UJbbz5S0O
 KpBo/SxNBSjnX/KyAgR6XSkPDCqiWS11O4m13DLqK+bNKOKkTUjDby/N+N3FPUqNeG9Y
 8SyDYd16mtf/5xlWDwzpPTbdb9UWmZxktqdqqy/6F83Q/f5ofkE6qDICFXvCbaApZP2u
 yr9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131174; x=1796735974;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sOvT9S55qojapIgmPiqqunECt/XRCLqY1vt1dS2Mh4I=;
 b=1YYnCBORTsm3o40nbJV69iYkSvktCwVe3Twv9gpjRrJZsH6tgDRCaxb+yQCarJBGCC
 alnVg3tg+zRVhNX8horag5cVye2iKn4lNK8jvBWAyUzJXuMAkpd+n4Zqss6jiknk9VW2
 PP1Q+7mOEwgLjyHVz/M4HdwXUjTKfTUqfFciy8DGCsMZy3WQay1J57LTiwsdWN+9G1XW
 b4T/5raIcb+c9iJufFSB5Kz5BrvbO3QVDYihGCTofxS89eBUvNv1Q1La1HGDaPVyIX+u
 8c/vKgkRvSJeZGXGFXiEBTRs+8Nva6+OoFLe7J2Pqa5lSSiXIlLuWVQGy8VVUW/45pSx
 TAlA==
X-Gm-Message-State: APuU4Z/bK6b7TRxjVXNeYXQ/h0M/ggSAT4CfNxGxv8JPThgPafADC9xz
 LCcVwvfYF5p2LEvOR4w+0sUDgh66AhWtJ+pdxp6fL0MGvZBRmABtDH1Uq572E1WRRDf1DRWZg9B
 c5NHgklXwBJtN8jeUokSkdATgLdIkQDw=
X-Gm-Gg: AZFdTZdT5cJmevsiyvGMp4HZQL8MdgFznjO1+OZQr+f3VQvm/6Hiyo7E2Jj+xCOey2d
 KlxZ6sy8h2oedBd+EhJN++BdZlBojKuPVltRCJhENjp5+xuMBOOJpiyPKErPTHaBwW7GEShDBiN
 bLJwe77xtfHhdZk+RCxfy4rLDhBwE4jYsJy0QxfCW/F9LT/cxc7m33eT7LraEBpPq0dwvX78H3z
 ZF1NCdVl4agIs3g170HfFAYe7x/lVwA5GpJxiq6MbZDIxOd1/wjc2sFBq5DjomQcbxfkPvqpnQY
 wgE6KbiuiZ10AEjGgtQSOCS5gqMMih4itj5x9O3Fjn/MTCk1heHKAzn7k4Qw+BDiidSKa/z5/4x
 vgUSARn5Jzi+3kdWWQ2mPEUngwCmnHgK2O7lxpHEhjGCn6ax8LaYYt2A9CAcUYyV4ols=
X-Received: by 2002:a05:690e:450d:10b0:67d:bc4d:4525 with SMTP id
 956f58d0204a3-67df4459be5mr8687221d50.44.1796131173650; Tue, 01 Dec 2026
 05:19:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
 <20261130-isa-resettable-v1-3-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-3-7ce9b1065b7d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:19:22 +0800
X-Gm-Features: Aa3M54r6_0IftbwKdEnLl_iKIoJOgshOrb5884Fdhcef8HGAiYjJkL3kQtvbiEs
Message-ID: <CAEUhbmXTEFohiV8E_XaSEWyNLP16bJYg54C0-cXxgpVQWaoRbg@mail.gmail.com>
Subject: Re: [PATCH 3/4] hw/isa/piix: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 =?UTF-8?Q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, qemu-ppc@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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

On Tue, Dec 1, 2026 at 1:22=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> piix_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/isa/piix.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

