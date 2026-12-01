Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB21A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gkNxwsQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNb0-0004bk-UP; Tue, 01 Dec 2026 08:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNav-0004Y2-Al
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:08:29 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNat-0002yx-8V
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:08:28 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67da564d9f2so15159565d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:08:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130506; cv=none;
 d=google.com; s=arc-20260327;
 b=BWtN/Ez46FmfOxjCiYtzsMOeS6nPxGSoJIquVVPLj2lF45IP7wNnxPtrdCL7ivXslx
 94yCNTUt4X70jyD+b2yBN6Ln+l0O/g+ZSH7z3SEfuyPTo4VDjcfhHGOvkYiY33ulcSUh
 UuGop365Pd04TTb5WSXz4dhyLWbxCgB5RjRDjlKmaaDqDCGf2Axk+KId5do56iItZ8Sl
 iCzYWh4m3i4/8HSmPtnrG+m57PTdmK9cnUENz4wNzgZ3W/aM2eY6HX5wXBEZpOdel9Ck
 MJFA350r8ZHpTCcvkBY5YOwERiIsFII7jUpW4rjnHJwrWZLKoLatf/MVw/h7K0AlRqdZ
 8wfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lT0kQ10JT2gOQLUqmvCTTz41O3JGLsoQi54Fa4tAihA=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=fPNoCo1+H04Dwjj/A7QAvs8Qi52opGZEda80sC7lic0flXcnGq7IMbd7wRNGjEkGR5
 199ddSZk0xXEbcLo07BDvPF/Q0+cUkTkLCGKHeGyRzbEOldGU+jcuW42mPQR4OiOVzlF
 wA3hk+19g7AkDmjklV2EVlfckrhBtbHWt/NgQ27aS9LtKIe0sbcmtA6Ib2pFWApfkqgX
 NxnheUyrSWfn7zUGfBk9P7LMjZ67y7MZYS/s6NpBG9QijHyjpntkr3r1doCS62xB2sol
 N+o9/AGpnpW+bARlkx3QW7XlryistqUl0mLwsVfStEW0SHwcQjhIOYhIvZwwsejyrVz8
 d1hA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130506; x=1796735306; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lT0kQ10JT2gOQLUqmvCTTz41O3JGLsoQi54Fa4tAihA=;
 b=0gkNxwsQjzGbSmnmH7/xarAUePig7NLtx+KRdCOIOuuQhAzSAN07JWfC2KK2tZONFj
 T2tuRvIaPfSiAxRPKwB4ojkzG8DrSW3/aXs/7qcmHz+hXWnqUUUC2Yu7dnm3KITwqvZi
 WBglbe06mWsUAdB0oBRPAuwEJoLd0pXkEbg66Uu5W+JCQ7dWBHn6Vp72W0oc5khqc/fj
 j/aqjsEe2WHUry76F17uQS03vILNOa3BVjqGf0k1Nk5zzUzIbSCnqvcaphlueMznPECO
 OgObulLzLp+h+IlsFAwk27sGhK2YmXebdPWy6o0BSAbxCUhL67aLJdabDplJlqZZFVNH
 P8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130506; x=1796735306;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lT0kQ10JT2gOQLUqmvCTTz41O3JGLsoQi54Fa4tAihA=;
 b=h6O563SRPPxUMgANRrkXnza/wwKlHDxIEBszaXjp/7J+H8mLmZu3u+9DQfo0OiYQ+v
 ekIvQIn5lHQiLtOZvP2zlNDVQ+QnRHGEPmJLYXzPpY6LcTLgyqpH/KeQEViQrwG06h3H
 RorW1ygrGKvRjq1So+bAVBxPURbQ0b7MU9+SxD0JhDDmG9f1R3i00AAEbQTL897iUWD0
 v60qlHitrUKlHTDoOxTqususmI2Np+qhhPLbMq2qZgJT+QqlEn23hDMarrxeQXa+suob
 GCjdRNTgOlOpdFAoT7WZVl1/1xnbqhDn5+rX+wqSA0m4EbE2CL/MxHwT0mFhyyX4kL/2
 7M0Q==
X-Gm-Message-State: APuU4Z92jKi94rROuHYUT4cWNRClysa/kHN1vA1+yA6TCXG3890eUUvE
 yGW3PQ5T5aF7L/8oSehb2odeVgkV9gHo99zglI+oVj5ZUoWIisj70DpgBG/a+Dw/2rBkI2E1Pcf
 w8WSPnUwx4zAU1EIazbTinqkhrMI5En8=
X-Gm-Gg: AZFdTZc5yQvgO57iixRm4gd70WrNAc89YKAvaZq9/+GEZ1q31B50V33NaZ2U44jCpmR
 6CrnDbFi303cciqDnm0EywPFdwlbKd2v5s7TN4sPc+4kzMcCIRkwS5yvqmnR79DLYjdR5WKTQoa
 eF/1unBq//2I27YMVHMwBT+S5H3z1Tvc5kBwUcL37ARAeeM2aMymXIoiBEso9IGKRUY42kbxcRD
 X2VHhkC3yHGrF8KI82YlocWEUtXTY8U/LSGrwAxVAXeqm6LKvvFWJVFjpAJhYPsUyg5gosgvWtP
 ThBg4A1c9TLbpLYu+hyex3chBkF3JfMHlu6Cr7mseqKPVKA+OvyRgYbVUXqbtcmXUo1ejYUob6u
 3z2129W5QuBdcYFxreiMEyKe6Z5j22Vg6ti48+4lpufq4edrOxGz169IyrbseqXkSxN9q9bmSZf
 SIs5ohCrAlZUti
X-Received: by 2002:a05:690e:1908:b0:67e:9212:9b8a with SMTP id
 956f58d0204a3-67e9212aa9amr4681662d50.94.1796130505907; Tue, 01 Dec 2026
 05:08:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-5-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-5-e6616b35ad64@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:08:15 +0800
X-Gm-Features: Aa3M54r7alJlhKcG9HeJDcxeJpb8ZbYiNrU_pFb0z-PHg1AhzR5AEIsCaCEfvqk
Message-ID: <CAEUhbmWo5nQ7M9nHHQrCAZX-Giw_SMmqw5LsFB5stsiqvequ9A@mail.gmail.com>
Subject: Re: [PATCH 5/5] hw/watchdog/wdt_imx2: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> imx2_wdt_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/watchdog/wdt_imx2.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

