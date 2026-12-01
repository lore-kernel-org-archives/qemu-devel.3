Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC5B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxxjMt1a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOEu-0007S3-0X; Tue, 01 Dec 2026 08:49:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEn-000795-Vz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:49:44 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEm-0006up-9x
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:49:41 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-6767d92cde6so12775271d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132979; cv=none;
 d=google.com; s=arc-20260327;
 b=Ag95Mbjs508npOeuNeGwEvju8zNumC3PsRs0CI+UTKRyYLdaSqO0sMgWs39RePbz3a
 3EJMbrC/4IgEH+SmWSMuY9+6FZ2neN1snStjcxlWkI7aZppBCWdNuFUS1Eq1oc0JmTiF
 eJkWDXlpy+S/oeVe55R5rzWITqvwbMmQ8Jlhr3LnPoXvQgt01g6TACL+oKXof615Gr0u
 paw3Gz1FtDesfz/Z2JWQ+ZWxVP4PWzXnyhaA0xMjKk+mlhqJyKpfmUwwk4qggMNvI8rI
 SY6thTEwr4FIsuehY9/roEuYPeQAaosReROjLwMdYDu7ruWMena0q1qVbF5+hTERsHXn
 z6/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=m0S9M2m53u2QILyypbIfedonNXep4s+xzqLfB4GUSCun0VNTeQC65pJka80mZhwwJq
 3hRdulr4AqALVfinrdB+s0J45ZxrwmdouCkUInQ+8zx96KB5izlOqGMxBab3pdP41uYA
 rd18LMFyxDD6Lzy237wLqPfEfdADNSw1sqjF041qHaVmjiKHtoHTvryUAX/sqCT9sGuI
 UvzFDKn/B/BHrdokmtkcJS/SlxSYjFITVQNfAcxVrbJkVtdzDW/LT2nEzeZD2E7NlKx0
 DGonmTF22LJeyBaSzzfZFp9zpWeGfNe06wiHtpI+Bky1QDcq3N5EuDNjokSmsnzo9dI6
 uewg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132979; x=1796737779; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 b=zxxjMt1aB7HP997+AB4CVfURg1xs449fV6jjLfLVFU0BmdEPJrk7xFHy6W37ZA+SEQ
 Z+rrTXwF968puohMXjNNU3JfTqqy5Gl1UQnL0TxF3SfEZ+ac0oM/EXOVuJZ8reOA9rFY
 r/qrLEL7f9cWADiOa8OX8a9BGwDT9EuoAS9Kiu23RDPytrvOF0fabBs3MbxDPHTAI0l2
 2dVKBunM1U27VOyQtXznUYX5ydyjvBxGJ4b8nkLMUnmhXAul1vYp2p2AEIxZp4An0h0V
 4wslaD7iksb2rEIiLGp1hHwmY/BYRgCgCWct8BQn7HRb4jbEpmQmzuMLFRRNf2GgqDIq
 9WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132979; x=1796737779;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 b=lkp+3HT9gZQtmh8AuVsMCJMiDO+nwFD4xnkhaBaLwhxoGHV24jC6H7UCEZa/PmWNTa
 Vz8LBDftq1qtaZmF3TarIYg1PjYeBFy8nkAmOYHximO5UsLUlWPCHsd/kmqpB48ICjs5
 xzCaG4EkrqPyd2pzdBnrEXymq2x8Pe+Q9WqKQ3CrQ4ln590sG0B5kkPtTN1pKjFaKl+b
 XbqtCe7X0fd4B1n9mH+FNdSfEKCPX7BF2y9JQMt626Y+tIzk5fBWKFiaHXMbfJljNlqB
 cPPT16zLjXnPnoSqAQnHSO3HZyDPJykQhtPX0LfZavnI3cmYFeMkrSGwZcm+InDYrHsm
 kpIg==
X-Gm-Message-State: APuU4Z+W8hsj5hlguRzjCBHAc87QC+QlQ9Z1wHb/KWFauhv7J9+XQwey
 xrlOHo0n8FQFXA/7HJLly4+1WcSl3DpJcDg1T8aFQwW1HyLZa+sAG+vl/tFrXWJmoMV7Io4ROY4
 vyrMjIYt6v2SGRf4YyO+nVlQg2JLE+Tw=
X-Gm-Gg: AZFdTZepRGyJSIj01TefHPKJGBXuTYHwlJlP4xhJGc1aeRpNqBswASryxkI21CJzKgZ
 KhL91FwUMs9vR1Rqq3qlUihFHLQ+MjdvO2euzRTAeeWZcbFR9AGiOb8B8qJfssYpZlG7cfMFO0L
 rZ5AYrEGRT1R/vEiZJKZmTToYTg+08LIbUG9TpqOZ6yyZ1jqucqEwGVJPlechpMLTxH4Iryy/qx
 dL/anNUasEconlxBWOng7XbJhubTPL+yXRg1bEVHIy8gkZwTYPRaKu3DaT56GKBUpVYrtfgceuH
 1XZ3ICZYo7IfoBPVxBeaozVXXDa41X2t5+ZzC6CDm3IF8pqgONHEMq7UWXkP4Ylnpa4WiodGs7r
 41LJPYs/kOxMIDZb/ffmHV7ybzWw8I6ro/lurCbOuLW6r71Qf6M77yq5qHEkMsjMbTBQY
X-Received: by 2002:a05:690e:1687:b0:67d:9899:e492 with SMTP id
 956f58d0204a3-67df43f7decmr17543122d50.39.1796132978766; Tue, 01 Dec 2026
 05:49:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:28 +0800
X-Gm-Features: Aa3M54rFyO5NZhKMYbOVQeB_c3gd1zvOTeL_OYReJhecbwzvyDTTBE5IbcNKK5I
Message-ID: <CAEUhbmX22QQXZb+7nZ4R2cC9Hs62Eb=zM2zE24qGptSGwe83AQ@mail.gmail.com>
Subject: Re: [PATCH 07/11] hw/usb/hcd-xhci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:06=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> xhci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci-pci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

