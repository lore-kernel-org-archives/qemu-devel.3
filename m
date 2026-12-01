Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2F0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SryR31Tg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNfK-0001i6-Q8; Tue, 01 Dec 2026 08:13:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfF-0001MT-Uj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:58 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfD-0005Uf-5v
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:57 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67c246c0c60so9326050d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:12:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130774; cv=none;
 d=google.com; s=arc-20260327;
 b=L+IlijeGa7206QFwQ+CDntsSFwV3FXsTSBzrUa8Q8tSpU1Nukzx51GyUmyVrzQL2z0
 EfIUBBiYgWAqgc8DQ1pldxkcHM4E371FNsOjzZsV41cMLYFBvo5sc7u4Gb0JwLq8q2pG
 gev20QG3cno9CQpDtPQv02HyLU4kxHjXvmcYRt3nfAE3ykkCjeFSOq9xZPDEHAmIglYF
 H6pvSJEIC8AWkj6hYTlUpwSyV53i1MBgEztzhZ6F105QgdEGKxg0EA2RxfZA6sjL8L8T
 kMXDCWOIsBs2GU/uD06fSa5oVvaN+RdO2U+1Fwo85q4VZstN7Hv8QeCA6kHsopi59nvc
 2z6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=pPwVdIBSTov0PHQ7kqSr4BzuAY7b9PaEvv9Me03OzKEb170xxBgIhmO62he7Fqu/uC
 /jCdHRiFXe7L+UAsZYXGsok3p11w6GbB4t6jR5FXxLIhPnjrqxCm2XlEMN2CJEwsJ9tp
 xwBpSx4UUyTBFs3y9wGWRgHss1XF7v9kXRA+J80mqbKmH26HnzCsH79F0qoBpbRP2pOd
 Ye3lYkS3CBMdTBYoOTxbZTfDndmUIl1KoGYbdgz7FIgKGU7SemgWmVEJSZhMZKhFGSWZ
 5YKRVxRDzbdjFFLDc6DSVMXIRSwby1Yj2bNkzdwsCvcXtRFtfgtshlDljVsvaqj5IskA
 fQeA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130774; x=1796735574; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 b=SryR31Tgbe28lSKCqs0NRHqXQmJvW2v5FUVc2B/6BLtLK2n1IepP4yYCHgr4g4j5vF
 pyKnblM/tzMEj9xsW/XKPBXP3UGtU8zue5rS6JNeSuRwsRQTSNKB+NGtqDwQIyTjEPEk
 5Ps3tbPUXxjnKGPTUjOes9NCe/xcvSXTgyNTM6shF3IECxQG8mUfF2mUYKQe7lmkUVQr
 grJ9slfnBl4dyOwD9XH2WWe2nzWKbS3dfQdIG9mNEsGcScWI+0RgY4hF7x7Mem5vfIdO
 /DzU4cNXX//5kQiStwSgaht+r878wMvUSjCrODCrgmBbFlLpRFMW0GPj51UvNPOBET5l
 /Hog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130774; x=1796735574;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 b=VOC+2r4S0b9s+w8cU36CrGtm18sQ75qRnJ44ETZyetzc18sc04r5bEo5MJmyfjkjVF
 lvEWUot748yQ/lDDSStBn/x4ezjl70Xg7wc8UoGoZNbjuXOwV945LianyGFMjdK2hxJP
 FgKBgMUKy3sDmunHGmsp+nB8rMjBT0shixVDOOOj3k9IktaX5ut5LawSlKeL/H9IccPX
 EZP+qC7OZiLEVWn47JcCV221p2/WZlKKqUpQGK+mWRGMcEemWNKk9GoUPaGj2cRXifDI
 24pjOpbCXjKtJE4chVT2oUuCjwiZd36etbgJVy9y8GKQqnrA/eGcw/Zid75TMR3dIRMV
 o3AQ==
X-Gm-Message-State: APuU4Z/QgQTgJJZf4F0SK9irKW2a0fsXMaSr8FswM3A1wMRuWIBI2uqp
 0xJHnNqq8UNgNVOuMk66Vfnb7Vjb+9FM108tM8kkYipL12M4pvI/NBnGlkkc/oB+q8DTtUH+zx5
 KdBQmquNq2tpoEIw1I3HWFJ3u45uSoNo=
X-Gm-Gg: AZFdTZeB23pChmv8Ul2/0o2R26YIjVRQ4rzYhOFPESGfp5VwgpdBgsrBQ2Ee4K6fVR4
 pw0087fNDNctaaO5av5MbysEbpMTuZgY650WVR/RUHXwRWByPYsqC57jwmfOalUQolGbfJYoFFQ
 PDaq4vwsnQNDXz+QK6rWn2LPrmYU6imJyPV7E5HVXzDzoVVGi6yZVAzM+OYnml0+nDboifaRIRV
 s1HXk2B2EEwzVGZdhR6FaWD7WVLgSnCA4RkqQjKf4hwHIs9FCIB/GIE/0DVWIY9WNEM1+G1vga1
 2TuSllgDVFI0av8e+O/GjoLmqRvc4tQsjzEj5sdfDdhdRxHVeiDpJTnHxC14LyF2JKNgG4/6vPi
 e2RTJhaOgISMmk1C73YLSfUPvGsws/VtLMIDrf812G/XydysA1Hjsn7N2Iq/bRaCAhrx5F//L31
 P1XmK968fN3t4X
X-Received: by 2002:a05:690e:1486:b0:67d:c1b2:3e2a with SMTP id
 956f58d0204a3-67dec4f0c8emr16833745d50.49.1796130773994; Tue, 01 Dec 2026
 05:12:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:43 +0800
X-Gm-Features: Aa3M54pxqACrns_-gkmK3-QHO-nA6mSG5VKHIUObwW7jOs6u4_6tGxYue1wSo9w
Message-ID: <CAEUhbmUA2rmPLv2dpuxjstkzxGf+SWX8_fqm7PbaGDYyq_KFDQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] hw/i2c/mpc_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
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

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> mpc_i2c_reset_hold().
>
> Move the reset logic into mpc_i2c_do_reset() so mpc_i2c_soft_reset()
> does not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/mpc_i2c.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

