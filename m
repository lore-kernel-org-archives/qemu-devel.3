Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E7C606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMH0VKLv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNWX-0007FG-48; Tue, 01 Dec 2026 08:03:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNWU-0007B4-W0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:55 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNWS-0004kA-AP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:54 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso12329800d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:03:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130225; cv=none;
 d=google.com; s=arc-20260327;
 b=BId4QmjIEV6P4U73YOn8Wms3LV+JK1YpZPNZgO/MA0+qXfXtdTZbNHHYVCwPV8RWP9
 zo+V5aS3xJ4+UhyeKCVZDFMZLVhpxIXTKMBdFsrXNM6DL+XuBPFn3NZ7OaOcF1h934+3
 tFkJgovqqWOz9WYwjRgRZgz/GLpyJuEBNN5ZpnExsj1ZvJhHHurB3yYAduRfHJb0Ly9G
 8n86K9P6rKs+91X08CP5UpdCmUOM2ck968CTXXvhTkJBjeV2GxoYj9BQd784xdPFDULR
 xrJcntiZgRmBbCrt2rdMid/XzKX4y9b8Bs2P6fIRoSWo4L3nYS59VHlFLHP2GoCHhq5x
 hQww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lRlhKil3Q2k9CM77KHcUIgSwijEoQE6EtS3mZaYol4o=;
 fh=MdTA/zFAhkhMPHiNU2QtWG9a5VeiYFlUF4qk5+GqLWk=;
 b=A4S1atSeUDIeia68DHGZHmYrcPTkbsCsyxubC/qepwwH9teDJd9MK2jqZm+wUYQs6Q
 j95TPFAzCbR9H4+yk/ZQ3sS8fKdt8EycpoLZgGQpOk+Qi7IZLM/8NcviQ0ePRZQB+tW0
 mli6J92QDfqlXwGiAD9gcIJ+a3wZgQ4k1Kbm2Pq4vdumtnLqnH5adzkKcMkCUrj712vF
 bPzge1nMS4M7gjsSL8KJWMLxVtb+W71vk7mLr8VoHas/nx1x1mXeI7Z0Os8A2k77tOAO
 3RJ8rQ6NkRFRHLULt9hye15f/pY5FshjmY8KNh+9vsBs4cTq2I6xRvb5NADp2LtF6w4w
 4T0A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130225; x=1796735025; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lRlhKil3Q2k9CM77KHcUIgSwijEoQE6EtS3mZaYol4o=;
 b=KMH0VKLvnbYpyN2RZqTrcVv16CWqmcaJvhsp3uAhwZw0qI4uyulAA9FjAsjUaHqBV0
 aeJfIQrxPg3y992okQ95Tk9qCu1YKMXi6/3oNWVOIgpcnTTlCoDpWQI2hgWkI+RMz9Xg
 3v4lvRY927A+2Qw9tV7v9zgjfqhQhx8fXcEWf9jAXe6PiUge4TPU5ovza15RbQawQq4M
 lsAyF+HVv2Oe0EMmfCg7KDQskgAPpY0wkC+2nGMwwIGzYvX1fBnwQP6vDAdedzUyHDOM
 iqluMjVKGcolA2IOnyeI0sIvSrW7TgvnKr0M58pKMc82fjJz4ZyLOUSiORIikvMJbC1T
 8cYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130225; x=1796735025;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lRlhKil3Q2k9CM77KHcUIgSwijEoQE6EtS3mZaYol4o=;
 b=Pcr4KNsEir5jtRKBFIkSY6eyTmo7OU+rzTz8RkNnCg9DGkCfBk70Fabco4cSnfrABC
 XJAZJUH1T3QSgdtpU3kK4Np4QFSdPK/DXI2RgO+MuyEarVzZ5MlefrulTIQ8ctvZoqc3
 af/oTc3AQwna9ZGY8w0BqOMcoo7R3JT43EtweajDKI6CDZrRP0fBi5kxoF5REvgjUFeR
 i/8jdMLR0baag+VXBrCW8vRa1c/qMAeCgqWXJ3aNcDW9bMxo/sYFazvHTMD04Bx4Nnhd
 18Zpp7hpWfSSZf8IzMkrLLMoMkG5Mg0XwnJHF0wdf0aQR7qAl/auwI1UXKtsP5CbAd78
 4F7g==
X-Gm-Message-State: APuU4Z8HYc4hOC1KVoammNJh6qSaSLfbnVXkVtTb6JR0FBWj5KIwlLQF
 hptdBIEHPvItuPfYyRpDt+9yay7Gr/qvuyz+sfOyFy7SI6ws0eMZ04/PCjUzJm+u/PWglDtN8j/
 s//4TLyN5QCGxOgvPJPNhZNAs7Ovt624=
X-Gm-Gg: AZFdTZcJvE4Yt6cf1W52l6X0c6s6pcJRoYvOXGM/0mfwDh9qVi6gkLqePTVmfKl1UM3
 k+SIzMbzIFhDydlUBOL2WFftbraBFsScML0hyVBfo9hlU+MxVtQqqI8wT2u3/mOeCNYIL0hnDrL
 j3SCZL+pQGblGAhihFHS+fs/tUMzWpKe5Cs3OO997nBUE7P9PhLgKxHGXHfrZwGU6uE3rC2UTPZ
 iJWeFS3BbyPtPSq7Vh6mDs5aIlvjvG+WCBpvUaGwBsAIxIm8YuW0hJ2SuPzUlOZJJl9y8NAGvNm
 VtzuFpJJPtiBGB2YOgPWXFFO6oa3VaqBqovr1WEwPj1VNC92kjD7m+XPLbBwW/VgtEhxB2Kw6Rw
 s4k6LWJUdLTY90IMtlRqdPyurirlhMicphBpcDyNMorm69RGFdW0DUNmjyJsUIibiWagdmqMKXb
 MrKaWhlFs7ywCZ
X-Received: by 2002:a05:690e:43d7:b0:67d:ae91:a656 with SMTP id
 956f58d0204a3-67df43fb75amr11284797d50.38.1796130225057; Tue, 01 Dec 2026
 05:03:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-3-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-3-8222931a1f92@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:03:34 +0800
X-Gm-Features: Aa3M54r001B-qHpReSrxZOjHQBhxyNhF-dBAdjQb574JG-Z0MW0hAx2wYWcVZ9I
Message-ID: <CAEUhbmU2sDpPGbCz9mtRL=7WDNKK-R-+qFNbkcOsiB7jgQkTXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Stefan Berger <stefanb@linux.vnet.ibm.com>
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

On Mon, Nov 30, 2026 at 7:00=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> tpm_tis_sysbus_reset_hold().
>
> Also drop the void return statement on tpm_tis_reset().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/tpm/tpm_tis_sysbus.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

