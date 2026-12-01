Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882DB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwQaLMCO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHs2-0007FG-2s; Tue, 01 Dec 2026 02:01:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrv-00072p-8W
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:01:40 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrr-00005b-I6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:01:38 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db763cec7so11588888d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:01:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108494; cv=none;
 d=google.com; s=arc-20260327;
 b=Z/RGgqELA/YzAinJu/Lzltd2ZLzs3hQI5SOdsx7ICFhIU4Rnsox4A4rANKPtpaJKsG
 fIKBxV6axpLdh1Ss2woCsh1o2cFnIwhpzzm7Z+IRTWKdB+ZCUz4rDc+7jJpbBfESlJR+
 CJbugftnuqy78wstvSztQ9pGmUe0PVRzRQ+XL5qHBJxn/dz3+6XXO+T/TNdIT8LtNLyj
 d/ep0SsVvzGM/9vO04I3HURfNISsckap03rzW8cG0DSrhctgxp6QhWVF7KFFtis/OXNU
 YmopPrC5v8qtPtgIvwjWG5T/HCSe1gkasZ5GPYJfuOWqdN2rz2uYgCyZ/QgmFzEVsYEI
 URQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YS+5QcNuDXUwpROY4vfLf09cQ6Tb3NlJgCYcrxaWsvg=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=sRc9rAzAnj9SGEnKY9TYpXfAxlrLXKAbE0JaX5l3g1tJCD4LktsQcBUc9tD+yE73c5
 M9MQZUbpMdV0cefnWd50vnuUhL18GsI4+QcZ9hy6YyviHpptQkm1eJXMomzLYa/GOXw2
 m4QrBd6o5q8o5EiftigTwquAtnUgHmWFOzeVj3V+vT3Dt2Ybrzl2/MMFGxQf6B/7WtPt
 sPUxevj6Z6MftshtAhQdE7aYYSpOQGgmuPI2kOG5yreEtodEu1bJSeMtmj73OaVt1pE1
 oSVvsM8EZw1qrvXH0thIIAD8+46HrFRP2eM/xw1L1YmlAcRuTEkOc8S3S+u26pHdsf7C
 Jt9A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108494; x=1796713294; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YS+5QcNuDXUwpROY4vfLf09cQ6Tb3NlJgCYcrxaWsvg=;
 b=VwQaLMCORfCepJb8Ti/OOUuQgfgpBb0pVcnwC3Hc2kt4T8TmsCxqHVFC/JXxuqjTdM
 nU02/ZeX1M1DiEaIcBHdttkAk2WbZPpNRsnuCzkmHxjuNjwIT2unyNYQSdxgP7LWslPG
 W5a6ZzYjC38Zmb4P0eRvHFFUawhq1LX2yqDhd2TDuEnlni/DD6jczPlfGRiAbpQLbKo8
 MX9NVbO5yW1jGceLLTei97GgZo9qyKeLiun0EnjQcVvMRCCObpTEIT0sya1p06Fp7fQr
 zKvbz+9dQ0UnIm4QLebTgCGWdVP8fBHRB8DPdtFyVwM4EGo+9t20XuUdtL1DaUFYWguv
 29cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108494; x=1796713294;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YS+5QcNuDXUwpROY4vfLf09cQ6Tb3NlJgCYcrxaWsvg=;
 b=WrNSXKv/xUj7MqZNdftgxBwqit3tF3t2mJ4PHPL/AgTdzL3+ccrVg7Ah4004iiqrE+
 QN1xoBQvtXrb+rV1U/b9aerBWZQ0oqQiNQRLVJ2YDS+86Vl8ljhXW9c/fnasU95nskwx
 SmI7IBggDeddOCKbUyvb4G9OFlf26+s35s9aX+SILFgQc1rn7xPhAWHLPsni5BHZhn8a
 CAJT9r4Gol/oOKgsgmjhfwtL2I/GhQq8HTboHUVD6f6XkTFpXjQQOYkt1Xqtztakit0m
 rVAITpQWUbo+4NLjPHpLLCSGtB7EhOSPmIHGG8IW/vgUNzINjyTgC7hT/3MOkZ0vb4pn
 dJpw==
X-Gm-Message-State: APuU4Z++jEezixv6GjpbUT1NtZIB6kCaOmWCp0+acN7OR8hiuAnmQnKi
 Isq6xaWr6wF3kumbGqm7NBwNbCESpdXTqXFabVQlRdRFFeaQ8CrLImJn3qNBeappQTDSq/UR/KW
 pJed77/j6NPI9975U0DnI5Vf1+07rTJY=
X-Gm-Gg: AZFdTZfFL/ghnF3NtFJyG0ywl6kt/xKV3RHLuQdQ7AD13o8nwdDHpWcniPy5Q5IYbvS
 QKImkom6rn/SCG6ITRZTOk/mc2EQXTxF7LM+PQx46lzsrJsYo4VMSGsjWyPpQkgXbKOB1/DfuPE
 fDwbTY3PQuv+u/gJQ/9eOFPxIo3fc43fiLncYUK1CJz4rCDvsxUdTo/Ws9QgTg5BnqE3bZ/xjdX
 tmKwO5PzaodLp5a31s8vAh0m8ypwK+0gXvYSr3tmHXRCYIWZhvq0mVsRYmQ8IGcffzjWN5jRywN
 B2qa/u019ITZ6vW7HAmY+IiQSEJ/0A47Fz1vJ07jzgAzynPOB1LgzQBMebBaTmLPzgBmDeXQ2Au
 XDLO0s0OdNx9EYEUq33Ox80b7meJJpv3QRZiLFSdrmur3Gr9gJMpT3haroXSbsAzK4QEHVp0=
X-Received: by 2002:a05:690e:400a:b0:675:5fb9:b75a with SMTP id
 956f58d0204a3-67df455318dmr13642969d50.157.1796108493830; Mon, 30 Nov 2026
 23:01:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-4-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-4-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:01:21 +0800
X-Gm-Features: Aa3M54ocwY4ULaYoxENQsaVgDzVMc-8_3HihNlWphl5jPaKnGk37lLHl1DCvLzw
Message-ID: <CAEUhbmUYB83NuRs5Am1_+TVSZRP=q1CkwNrR0C+P5zbiWDHYHQ@mail.gmail.com>
Subject: Re: [PATCH 4/9] hw/scsi/lsi53c895a: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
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

On Mon, Nov 30, 2026 at 1:15=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/lsi53c895a.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

