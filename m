Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B146606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr/xy0st
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNjJ-0000VJ-Qi; Tue, 01 Dec 2026 08:17:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNjD-0000KG-9K
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:03 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNjB-0005Cq-So
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:03 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67db763cec7so11928073d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:17:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131021; cv=none;
 d=google.com; s=arc-20260327;
 b=OSBQ7Yfw7S9t2mSJ3EoHEaNKyvLu8YDCz0+y1+M8wT03WUPcjplZuSnTdf8MY9E1Iu
 dWNlsIE3r1bzt6Z2C4FWIfMyT2ISfy1JoQxFh1H0EeheKTumNpZENxlSpBs1UGLerjf+
 yqfING+Yd5UxaeeMIxDG+Af9fV9kXjiIRjLoz2X27m1LgqtjQUmczXgpqY1Lvq90/TFa
 N3Alv3e4rHa1D6xcNNFe7myGdlIYuOn5vCHJ73s6qthHh13SeaxyYcyTus4/yoMCK2N8
 Jf+xFCpSlbKRvBCsrZ5Z0Nsht8Cfkr/sgz8RSXX8q3mS0aLz0AsA5rZwSBiaR8WfkYjK
 Icag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZuUFTsbkJZ309gyVDo86owfz28uiaJY7z50ihqXB8gU=;
 fh=03Er5UFBSSaYV/X1/954kt1Mcbrly8l7anp1dQY0J9M=;
 b=lTBaraSlq2OQXIHGa344ZfC4HCuqOUTzd+Fw8drt6bIgiuOQMgHGh6BS+L3oOQvSf2
 sWdUcO+bh8FgpBZXWdKKZal5y+RICABhljXrTgdrN9oPs8lIAmDTsMDHwPCP/H+mwrGN
 IW5eu7va8dW+JTMEhK3ijYmP6iIykVOQJM0EWcMQ37UHO02sMoTt4WE0VLsR/dOddVqT
 7vxmxO3CFU/1nQnOU1Pc70RJ0P5FFtzSEnoxuW/ox73UXhatfh9DKwQHOD9DWPz4dw77
 I5FdYHncZ3BeO5NxgfiCjLG8+G5jOUtddsEWuryvZEcimPHaz1jOd5riUnxVnKssVilQ
 Heww==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131021; x=1796735821; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZuUFTsbkJZ309gyVDo86owfz28uiaJY7z50ihqXB8gU=;
 b=Tr/xy0stai0OYyVAtTXwphbjSasOTqM9u6C0o+g7NhjISJm+ElCP0AECZa4EzeIN6W
 Oao3R1HKKkwjlNXzhDwLifSvevud2DBE/oq0fmLr2PT2G9ExP+0TNjWvUdNyuvpZTwkD
 IwM+kIs8L7kDSMSIdmaFw/b+VULFttbHdp4RCfD/QAA1H7QvXnQ/UNLMocSQsEQQ0aQ3
 RPrl5zlB9klM6VY5DTQv2/PtK3KOqjR9/A3pext3S2EKOtRjNZFCVkJsAt5p0qz6ewzH
 M3Jzv+ZCPtVQVQNou+m4TlkfGpxHQyTTfYbxqhI56BCSx8AqdtvAKpJKsTlpdkseyIpw
 /pnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131021; x=1796735821;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZuUFTsbkJZ309gyVDo86owfz28uiaJY7z50ihqXB8gU=;
 b=iW/YkBmd2N2r2FWNdc35h0JXqO0i/R8gCuAvpG6pygZDe8fBRMUbtaJvrVXPNMyrZe
 QuD2dPWGyI6M2VxW7RULmjOANhvfQtk/os4XCqgz4cYpuoaJ6Ov034I2bnsYplupnF2v
 H4D7ePCZQYXdsteTIYdK6cYspbbL+rNV3T72UKHEGbA8xQBtZi763dKCtpgwNYJWib76
 WpEkD5pkmhG4yyoE7192yd8WC2zxihAD458M//wglHs13p9NLSrrM9tDNca5wWPdK8cZ
 mMCLOiybJm7sKt5uyHNFQUcAYf1W3qQzBt5WWxQMIrEfARUWX1pN0lbFF+rLitPnl6zv
 ZHvQ==
X-Gm-Message-State: APuU4Z8X2XFvv2u4EH8reh12bUp76tkWJPZPQ78h3jyVeBLS9O/M4vC/
 x9VdOzCIqKkYXskepfrCAVk9JXkjdK0rZ31KjPwGTLWHolKqMqe/H7tlhpGLka8Z3KtA/xyKmVe
 NIhTWhFY9A/2Kw6XP4AJStcETSeqS9OI=
X-Gm-Gg: AZFdTZdW4RU7bfcYO18cB8vIfJ0ojBwyzUdvdM2GXa/pWlFEZCWpHfpXKqlWQmeKzZ3
 7JF5t5oJE6Q/npgiIZk45OxZHSkHplKvFYMBWu/6dmrZDh/tS6nj32KA/swPyTShgOgpw/o77MK
 KjO3T4E7CoE/hcr/wydlu7p7qMEPS4Ew0gry/HhbS9OBFnL3JY+wbtJOmtLF2XShO6EiqwFJ7tB
 B9rEPHkss913qhNZDIMkgGF2ERc5TE65bwPj8xNNyoWfpMdU8yUADnvwfcDi1pi87X2lsk1cnqW
 SREEx0IPEWeGxnRFo/T2LM+CQpI0TFS6hOcSIsVXQIONxhyxL8kodl520xZ1IiA2ZpM9+wRXKNS
 ijS7EL4YfZjmirbkJ1id8uzMyD57c170sW1pXuQOFGfJZYbiQn8+omezDgtC6T9yPy6E=
X-Received: by 2002:a05:690e:47c9:10b0:67d:b274:39dd with SMTP id
 956f58d0204a3-67df447c738mr9222448d50.78.1796131020466; Tue, 01 Dec 2026
 05:17:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
 <20261130-acpi-resettable-v1-1-5595bbbfb066@gmail.com>
In-Reply-To: <20261130-acpi-resettable-v1-1-5595bbbfb066@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:16:49 +0800
X-Gm-Features: Aa3M54o8FgbZVC0gA2p7wlF-ovvU1xhpELCYfQ32r9SA2mFxCHtg3LHVZ3WgMRw
Message-ID: <CAEUhbmUdEoMSwaoWZXpYsgk_oaF1YkTdh-hi+fnRxTraoem3yg@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/acpi/erst: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb130.google.com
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

On Tue, Dec 1, 2026 at 12:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> erst_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/acpi/erst.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

