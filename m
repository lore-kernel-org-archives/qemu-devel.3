Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB67606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2IZAnaf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNl3-0001pI-KM; Tue, 01 Dec 2026 08:18:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNl0-0001og-1J
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:18:54 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNky-0004N8-KH
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:18:53 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso12357137d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:18:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131131; cv=none;
 d=google.com; s=arc-20260327;
 b=PszkdNNj9GQUE0iKv38UQe09bXOI2WQNh7Vlpu2ypK/cSmUDJOx9d1H15d9epb3udi
 MMnyXJZsUFV0m8i5eATIM5jGZqw8SapMhnIS6B3Hf5RswJrXqWwhsfRpbmmH6wkiNHCP
 ScmDFFTrYDEa6SGm3gjOjLhQw5diLyMDU8w7sBUmiVFoqHwmAIy3W2VJP4euYC2M2MFx
 x9witcrqs/fXWCE5c3j2+OJbtE030hrpza4A1ZB3XfIfNpWkNelaXJr1Vwmn/4vrjY7d
 f0wD6DMJNAm303ypKJyN0o4pRR8YuAuwCBnB+Wcc2shDm6qbo5vnO48EwRrHT+mPhppT
 futw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rDI9rxxG7ovWCrIP/xLb/cx7nkZAQLlUOjW6kNf0vDc=;
 fh=qyjEIwGxgtGetAjpjGX0y4fiwG6HAWL4ODmoQzRpYzw=;
 b=HlorLlvFe5PVG4SSGi6xeOU4Oi8BAuF4W6RhftoRS8PrNVHjBn/ZiV/ZbmiB8OXVEo
 xvZiuH64P4hNpvgdQF71UZqIBrxxtpc/XaYvE8L2h8B9tDulPW0l4KxdM/A+qJO5y0dr
 SPlnqXDbDR0TLnjEkpxAcK1oOEyVZn6iJqWsIN5zyO8P6xY1BlM3zZs25m0DMjVLORK1
 hNnoEHR8hv8CSO3j80MgZ8VqpJyjpnduH8d0JsFu4Ge3dnb3uMOpyE4uAtoX9RAlOGxI
 4ZMLbDIdQTQKFpGdb4Ucc/52mQGC+XD4020C5/YM+sQIlJhwSXIcwAJkDi8rcJRAW7bj
 dHIA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131131; x=1796735931; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rDI9rxxG7ovWCrIP/xLb/cx7nkZAQLlUOjW6kNf0vDc=;
 b=e2IZAnafbKbhgVdBvVSFIxctDqsuZJeQAyg2MZQmmSJFAqUZ95mgdOw1Eqh3bZMU28
 sANLzYSuD/KnoZreUoixADFzP9qlnOGwoGsstFJ8ri+3riBnHEcbJgwGeMgt4X4Vm4jW
 2KETi6jHb50Ai+6WxM59YqBIK0REOHN9arqiRh/JQuyg2k36MSjgkYztn3vZmPYhyXGI
 a7kAI5RaGJkFSRZJH2yqRHlbfAOZC54HkFqlq3U6sLzuKVETflBl4FQ/BVYlUimWfvNm
 Xp7JWFHL14jiVR43578ly+F9QxZ3jbU+rvEAl/R5CLWxyYLUPlyulaJSqu21ypUXD/cL
 ADnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131131; x=1796735931;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rDI9rxxG7ovWCrIP/xLb/cx7nkZAQLlUOjW6kNf0vDc=;
 b=BKvKvB7uqPZjVb2d/34jL8IYjuTvBwRcEp0irTqxIhFdHjerbXhQKltKQJ1r90rfVW
 sQ0tgnPwwKADaUggW+zsJ7gpeprcnN3YZTKrcknufzAjONyPy0G8bsXGF8o8jgdL7dxm
 kJcziUqB8GKfR6GTFL8b3zDiijXH7PRJONyQylQVmfV7/YBW0NcNMjAnfhYLfwKq0qqa
 l73WfMcVmhipqJlFQ2Zxzz1lF3S/TzukuGBAQbcB20jTwl3bPLcCyhS6zE7YEjGNzvw1
 efJKNPzbj/z+uQBGmBJQhJxGbtNJ7eYb3/Cie3vWEyUcAUSvmZBf2sxHDtGr/hWmOWS0
 6GkQ==
X-Gm-Message-State: APuU4Z9dWU/P6PklZL8wNwmHvusUGpt6TteUXa237/h5u9InNPQA+5oL
 oQczKSafzlHL6jTAd5hRRad8edN6Kcuob0AutTBrc+d1lmB288gPRjVqv3mFDbHUfFfz5V9isni
 SWLm+90OC2B/OcK/7zquRiQzTmnLBmR8=
X-Gm-Gg: AZFdTZfvV0ZxzHdztwVXVoAJUO1eTdMrBpcYQ/TxnRhZarSRUsRvN3qBuP1P3sQ96D+
 W+kgXP2sCj2gXRnX9jPMbU8x7K5yKM76FEwTaU9V0r4HfZDPZCtM5Qz0zgx8LMwpD/lc/kR01yE
 5pHJHudh5LWwn766uH7O4vop/0vvgQVwpHheBaGqMVXmHo71lzwjzhCOCvj16Fr3PqjkDFeyz+i
 9A2VAP7n6I0cR8lvACZbw64RAGCzHMOHxGfUMS5lKhIwm9CHu31sdOIzvKMe2P39DjH483rqs5+
 ptk/KD9hXv6pSikwuVPqopE8lT/PPnvH2oYXnKkvGgrUqqYx6TLL6uVf2c8qVoav6BMmrrNUjWx
 +pwMcY+VjdnHH+lKZfJ7FHWiy/B/pfVifG0/vObIemzFOEolHOFyWD3jTRjQJa4ErMgkRQLjqTH
 VSwlGKW0uPbxUh
X-Received: by 2002:a05:690e:1908:b0:67e:9212:9b8a with SMTP id
 956f58d0204a3-67e9212aa9amr4710973d50.94.1796131131179; Tue, 01 Dec 2026
 05:18:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
 <20261130-isa-resettable-v1-1-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-1-7ce9b1065b7d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:18:39 +0800
X-Gm-Features: Aa3M54oXe5QT13iwDqXiht8m2U9AdEhftIQWy7uexRC-poWJz27hXzwa65-C3oQ
Message-ID: <CAEUhbmXmDnbtKUa3diEMHUjMiPxSyiBCSnAia5CQmz_znRXo5A@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/isa/lpc_ich9: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 =?UTF-8?Q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, qemu-ppc@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12a.google.com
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

On Tue, Dec 1, 2026 at 1:22=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ich9_lpc_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/isa/lpc_ich9.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

