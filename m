Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE322606A331
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nq7hHME3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHgS-0003Nw-5B; Tue, 01 Dec 2026 01:49:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHgQ-0003Lv-Dt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:49:46 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHgP-0007sw-1b
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:49:46 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67da564d9f2so14714770d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:49:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107784; cv=none;
 d=google.com; s=arc-20260327;
 b=GXcOEiuLzwdCK7a94EAI6K1mu0vaewo5SSvyWitZIxQu8xZVle0FSwmihJfYQZ9NQf
 s4dd9nvtV5lolUIaV1XEg7An71qD+swaWqr9b0w2CcxhMzH/GUdeXN+QpTGi+bqPx4La
 sOrxkxaFPSKMt+oSS5t+M0Vn3FVI6eohamQFW6mQu5X8OZXCbOiAjja36NEdkjkxg63N
 eoFouLWE0RbhsaTDOUwHw1LhPqOKNLRlhK1yylWhs0bSU05ZlgczxQ//XSUB0AFGlTgn
 t2msSBZvT7O8PRZ5vLvAIyDGZznndhlEoo+svqEA9wIY/+akOVmYExgWmbrpHPtV2S+M
 xT8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zOjBf75dVDwTDrjTLIlrxHBJvJDZJbg+4ULXnSLlYII=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=l7CvcL+cGb4cxzsVIKHAmHB7a4WRn/bjmKJtj35kQnc5P9Og5FrthEQM6LY5JeJbgb
 9v2L98tH1GOQ89vGImODH4W0TN6F0/PGhRYU7xt/CZBgCr3fYO0yjh9tLFMXU8EEIo7B
 orNjLRuyoI2ubxpRS4ZFBERB1omNVYE9yZmFwXjleH2pwP1FhpMxnlh3OO1l2AyxbV/J
 XGXKHJPGaCwor/0QKEQMqbbfG9ZaC9jkNtJ5rMmefhzrWqNHzKw4HG5Dtk6ApzGAagox
 KnEx2pWB++Z5jOExykt0YDu2Nx+/6vwDO8Ljiw3v+qKO5Wu747RseW3v1ibVipr0g9fW
 0CTw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107784; x=1796712584; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zOjBf75dVDwTDrjTLIlrxHBJvJDZJbg+4ULXnSLlYII=;
 b=nq7hHME3pKfkkfHTz2AjkmVmhlUWplGmRqUM8cN/Ygnp4D7dO/DkcLqlFa81ASLmod
 Ih9Z8zxtXXvZ0RVzlQBtBl/z9zJBinljeT6q4BXgRpEj2c0dHdKBK0QJTT9Y80WHRtAm
 0n9PbYdXpkPmYdFRRDeeO7Ng0Fp116e3Mr8Aw8KhPPkKbk+uZTy6U3pAHadtXdRcsegT
 IYRl3pXN8tL7Ldo7xDqPcWKkFEjNRQ+A/nZ5zwxD8Mc01YbY7+pWApoaVf5etnOZyYeR
 cWzuP8u7MrztRGQXnatDj5Yq6JPI8GQwODC//hjNZfnwOLSAxdL8S95/7whf2BBh/pz1
 bomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107784; x=1796712584;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zOjBf75dVDwTDrjTLIlrxHBJvJDZJbg+4ULXnSLlYII=;
 b=D0ABs8sCFIG27jfSDU5Imu9HVkx5doqXrfKN3zyDRrQnO8NcOTuV5oNk3s6WCbszKb
 xTpcdjkglKspKLvoFE0uOkZktOql8O7vVi2LZ3mIQgSArca8dQzwgPO6Xd9JWROusUW4
 UNAmOwF48v+M1Td8CVYBhiAqD+XNucnj9EhiCAv1nhJKQB4+y5h9TGeNxmwaNiK4YzJV
 sBrbeoqwsPo8crb4GOz7OUU4zOosHyidgrYRDR3yD7M6Iok2Q1qacd3inYYy77+GkJJC
 WfC78pRrPHyUDni77DEfsYBkg/Cv6r/bTfH5/pfWV7A3iGmfX1hrKhkzGztpmsH0EPwq
 X9WQ==
X-Gm-Message-State: APuU4Z/F6CDYUfZGJS1+LF3hklz5gSZBGn5c8+XqkWMHj/4zzS4IbuU3
 tTUhDHuBnd6pfsQ8rI6gt4cUdwurspQwiZfGxmozE5l3nsGF2Zlf5JCbwg0h4dWCQMYqh6uXGDH
 0E7OL1z13YImn7HoBs68DXI1Kozpb2gA=
X-Gm-Gg: AZFdTZfkWrXj9ZTKDrpwoqkrkOAUwr2WcsW0c26yrbgY9inJLZs34xcr53fEAr1zNJA
 AmfT4iu17/Nn70Gr1EJ5PZZ204ZuDJwomwVZN6MXFeflNc1yzQXK3owByz8qnmDI9wuCslXxHTF
 FjyV9vkSAKgDZME+wa04ZUClXul/NxLeDfH2zPsypbAkarGIOgWP7Mv9XQvdExOSEfcYrvh/ZUf
 HlEHFUC0xhB+4xFORowkLodvign5bbQXe+VwuWYLJP6Shyzzpfv4iksuvtfQqNHxGMfvmlNetto
 kgb/Fm/sOMcYuC5c7Yrya0Cefcr6C8yy1HK5KRoogU5iJ8YpNLX3s86kFhjTFbBOf0mwffTcs0q
 baBP4jBsXSaTmh9mC8i10QVFReAIBh4f7B1yt1D6QGsYX5fOuoi0TnksMpqNvkiqbwMMLnZCaJ4
 5clA/w6d7VokZ0b/4Pug==
X-Received: by 2002:a05:690e:1916:b0:67d:bbf9:11f1 with SMTP id
 956f58d0204a3-67df440ed3bmr14739954d50.47.1796107783923; Mon, 30 Nov 2026
 22:49:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-2-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-2-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:49:31 +0800
X-Gm-Features: Aa3M54rjb0O_ZLVsU8EkBvu7H0GNJrJCfByIREzBp1zQKsZ-2mO4vMaDBqGbz-0
Message-ID: <CAEUhbmXdm4Enpwqwg=TyscCG1N=6-40W2u7jkagV8SHUMet86w@mail.gmail.com>
Subject: Re: [PATCH 2/6] hw/block/fdc-sysbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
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

On Mon, Nov 30, 2026 at 12:32=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/block/fdc-sysbus.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

