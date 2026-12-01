Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC3A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe5wJZ4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYODN-0005VB-IC; Tue, 01 Dec 2026 08:48:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODL-0005UH-Kz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:48:11 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODJ-0005z6-9L
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:48:11 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67be4f2f4d4so13771523d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132888; cv=none;
 d=google.com; s=arc-20260327;
 b=MIC8vMN8Av7feugp78vztUBYbWT7llhFvkZB8S5UzUzlmofjE/GeIJ7Jtqbj+wwaqv
 Lr/Jls61PmBlwc2kO97GbobMKS4wZY2fJT4wDrCs3KTEQ95rKInLUip8f3hJ+zebV1P7
 Xjqj8AHfsrzf6KcLcRIuy1TTBlt/aEdsyJ9KXuFvvyXFkRV/GSTgE3GGvMhxPETCIZY6
 SAY5/B1oj1MSmsXhF9xgCP0OjIaHXw8TmEtNZhLYirLUND1P1cUY6/cwuuI2bcthFmsw
 9NX8Uur80Ac6ymi2vn7wLK2jfocg8qAXM84VQuMM32EIM4Kr8XFMzOAhVNqiIrlm/ldi
 vTeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=fnGFcD30lAcejoPlyNlf4ReVuoiqLYudKS+G0uNUxPD5i+Cg2gTqIz8mqgwphM1uYu
 HWQrut26QtSk25vOx/erZh86+o6jegMYsS4s4OW9kTMIT8hOFRfRZzJ6f3Rfm6vHks96
 4ZzHB4vTayW5VFC7fUP1CMNbRp1e5Sdl7a4fMPvDaiOaFCTBnC7bGe9wLdfZpBCBO2t4
 TpzAmOOfeLc+8EHAZ5UB0jNTJiHDBWcV9Ai0rKnldnad0JVvvqSKs02wOPTqqbi7RQPR
 HXqtS9gfMNffmPntq9xOMLY+1+SgKaFaNRipgdYU9JT4gc7Tg3/C+pSS2G63pr1P/jea
 l5Gw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132888; x=1796737688; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 b=qe5wJZ4Adm7btIC1BuM0i3WuuhosCzcUHFM2Vg9bZjszeYuVtL4Du3aryYIQhmoy4o
 YBDOAHCFu3DCb+gKc8qM0+rzeijMfLRMGfV3KLwS8OB5fFOGoDgQUQ7jzXOsiowNtVn1
 HLm+Td/1LLHZfptr42/kLFoN7rrgYWRBfc/hQrcjaV1zmAp0WQXoO+6bU9PCa8bosuL2
 vW6dz3L4Rvfd5qrq/N3LwZxHw5e2x5JJ3VPhdb60hmWaaNZwWNPtudw/4PsTVZIF2/xW
 T+L4ryXcfRtxxhPTXtEwqVtqs/pqbu9phJQ/A5KN7coYSmSXrsmronH9bgusrhwD9UWv
 fFUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132888; x=1796737688;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 b=rGNnm7M9ibRImrFEGB58FWy5RBd8e2WNOeS+PG96iIoNZkbqsCg0lmlGoA8iJm30ml
 HIaoTZy+g388L74duwAauKln4efGnlx1WRQm58sNLLdF95WqIjuCjVII0+MorTULy7KB
 LxoFkXPn5xLIeYuDzxk5Snpvp3iQMucZFj1xdbPwPi1yT5yXOI4S2eezS6niOPWCQTfH
 sUPmqfymw7bYUWuTyFJ+jQVJRE+/SGmBJo7HeRjVVXq+hBufeX4jCKzXE5Z/O8KmtDE6
 62l+J2Ma1JHOeCXpmAR/FGStspzszjohnhjHeBisjcIRRIko3mUG3voG45p4CyYm6irQ
 WbkQ==
X-Gm-Message-State: APuU4Z++WVlMFJzfg2//ilcIBDImqlpSywiATtViZ0gmPcuuJzganeyq
 VJaX0hcnnxaZNcvJvOaaqwZe1UjeMpRaA6cTxeRxGp2ryRFURg7fkiXqqLQCmvcoY7FEx9N6URv
 nnsrPGO+v6Fbc16CecFXD6lQWJZ15R00=
X-Gm-Gg: AZFdTZd3hNBUct6bz93lVcSODHPq5DITJC8b71iGAxdDE+R9KHZevtca7/UuPLjTq1R
 c0PfeklfrhtU6tuwthvWuLij2obC9vffYFiR32N4hWQbpNfuyk7P+P6r32JAjl8njsa/ucYwQUx
 BN1fwyE/4M0dllEKZBThPrVHjeIqGx59YMXc7KQVNiLxQN++TqBIw8+YqpL4oLFyj6BLp5S5QPC
 pWachz6wiEnRwl369RItf+Cu7cbbdYwBNmIe+49+tM69CEVtvRZOymvyUVqwd95tTJQ2A+qfMx7
 mJl53fg5N/ft6qa4Bf5rJxwFYGFkAdmxHxOEZVYIUDRvjx3cmVIZlD+MroHjCDBOwwHZw5KML6m
 XUbHMNWH/AwebxcAX0skLIWkvr5i4EeiL8dPwl9R6z0oTgtde0nznQ33jmKuyyV8ywGo=
X-Received: by 2002:a05:690e:441c:b0:67a:2ca2:8a39 with SMTP id
 956f58d0204a3-67df42c44b5mr8302447d50.3.1796132888112; Tue, 01 Dec 2026
 05:48:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:57 +0800
X-Gm-Features: Aa3M54rfYtTE1084YhtPl2nMIzI2ZiE_Qo3yy_S7n6-GK6TcV4bhnO--P_CTFhQ
Message-ID: <CAEUhbmVNjH0DoxuAauR8HF7DiPR22-CCVuRG5twtiDKYxj1pAw@mail.gmail.com>
Subject: Re: [PATCH 03/11] hw/usb/hcd-ehci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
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
> usb_ehci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ehci-sysbus.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

