Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0C1606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtBYUQI3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2h9-0002dD-EO; Mon, 30 Nov 2026 09:49:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gN-00022N-3z
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:45 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gL-0006UJ-I0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:42 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db6d4054eso11589788d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050119; cv=none;
 d=google.com; s=arc-20260327;
 b=U3lWfeZxuAI5bQhTcwB9m+uqG1gmu2JqJ/HFOnfJxLTjLo1tWvNoqO2XIdLSAHgTl/
 DYIsbFoF8weS78HDwF3rSW1IIBSkmr8KuQQNJ0Suu20Pow1HfcQ5wx/c5crUXhD45B6x
 YQRQmkTzU6scD+4Ywhnz40nw3ZY7eFYztAilLk9lbtnZWrmNgHViAzC0rfdJtvdilLNo
 w6ZkhZaY9DJeJzvMMxlEw0bOlztaz4UyhSnd6J28Xlvb6slA/F8MzkuhD4dJMRT/arY4
 m/9mqnN852tsCFyeMO4HAjDF36zRoOgK+9hGRAcMB0ppC0RP12X/i6zRNB8d2ZNhhq1f
 9+MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=bwbW7Pee1Ddbj+MfZGu32/A+war3l+1Ael3eVv2xvf+l+mGSzeV2X1Biko62zCqvB4
 6e8tQb++50XzE43FNTQ3jxM94b4qj7ug3j4MAe9ZWbVTIeamfTrQmB232Nua3VJxy+Qj
 LN6hU6hdSayP5ukldKiaVaxf4kq7h2wsVzfelUivg8MD/pTkQ5M5PHisKwsfgeFTpyep
 xZ30LU87S93TemS7MJMSMN2Aa41vgwLeQ6lDsplZHAbIJTs8YPdj03a/xCgdi/HwxyNk
 8YG27oVND9Y+LR4NKVGRyHg3IY/XUIwQf+OnlWU7RsI/NdMOGXFkoa05fyy/kCPnyH+e
 Q6lw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050119; x=1796654919; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 b=rtBYUQI3pbVi+uwcp/8LJY+oscPmEJSqryvTOWkUhLEqGE2E7UK9woptcLPGW4ofKL
 L04ZEt3wng9cwXXyXh74ygA3spq0X5V2YJBWIK0tO5bBJ3LrHcFaXA24BhPnnuWoBhRN
 e0uEfzGxR2btYZ+8O3rMBqnaUvqOxR8X++1VcMo+f643SugdQOnqU39YqWt093sxtTwS
 jQQRlpNn7w13108zGQJfXPGFZmyaFK96SlPIeVO+nv1pvi6B7a6+OUJUsKAIZevutiCK
 rGl9Aotp+snwjQnQeeTN8FA2vRmvIbpt8KQcvnILFOMpxbCwzfNjhXIu7wrvOhuBOeHS
 m6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050119; x=1796654919;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 b=WfYyQBwi6WR9abZNjqN2noO4wCDXUT/STqW18dkqPn5uZhR5k+FpAl0atuWSFgllZh
 UH9yq4XZzxwlr4SGlSw5KSDt+fjeI1znSz7rN+aBsYvCsi1sjL6uuVzUXbkyY7v00nhR
 4tILIfQ8NLAMx2W5OVZYaYT0U87d7kxRyZdX1dKaCcqfntwMfseimPvanIpVfjxtQo8m
 hLC0gKJ4rwAoUNAvaU6Aku/JLqOgsvDSfcK5mGITdEcOMQkx7d2pTNmoD9llwg5hYxAE
 0fBBdax2b8sSqwVVimvdLlqdWMnwnDcauCDPLbMMFwMSo02FomBOgIkcZzu4wwVzx8l+
 bBWg==
X-Gm-Message-State: APuU4Z/J/y+S2vep1gBDk84h0TvRCrga9gZaE8t4zW2KBDs8bPjcehtn
 d1R6tD5jAZYL7i4ZCgjaDLDDuY0CFSkPNed/k3ZbZ65pVOBjoXt4MRjSJMH6ibx/jxR5d1IEktp
 Kc4emft7RJsS1RRZH2q97SDnvtLp/vbg=
X-Gm-Gg: AZFdTZdEbzCVnzWVvTCF8RRXSGxqvKTzrIyBZ6XLh23VEem2DzeozBbdKv5hnFFmQw3
 0H/O+VeBJcpO2NRn+Vt8b0nnHBZEu5dqAtnS5fJ6ANvnw819a4JGsSZgQ289BM54JsVVnpiOmLR
 yclvzrCGSpI75hh91dBJunnRT/P4cEhtd7D80Syw5RgqN+fvbhPI/Q/67N5y5MaH3ixxZ0aaf7h
 0lmz3NsX7H8gRZwx31ji1O87mEsT2udGvGalb8hVLw0Rw+SJPIvfK1nXJjtzGMy2sNRb83XZ16Q
 rugHaxAWOsqaOVmEDRGR8PBkecb/J4dNI9k3aJPtPZgDo4i0D6BhTIWxVuH7QnlNNprLl8BlAs+
 LeWD22QbNMPBXiQye79bJWLdt/twtEFI2OUESL4ytXu7iSgwpoFy1K33ZLIgnUnY1USc=
X-Received: by 2002:a05:690e:43cc:10b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-67df44650a1mr9556261d50.88.1796050119088; Mon, 30 Nov 2026
 06:48:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-8-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-8-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:27 +0800
X-Gm-Features: Aa3M54qnsN3-zOGCxjkAscOmHYOTsKjutBOKpNFhXJrFRZxOSj2Rwy-D4_YN8ao
Message-ID: <CAEUhbmUB-H=qGgOynwQr6QxPPHq6EJTFGv7wXDLYSs8o7X2nGw@mail.gmail.com>
Subject: Re: [PATCH 8/8] hw/sd/ssi-sd: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ssi_sd_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/ssi-sd.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

