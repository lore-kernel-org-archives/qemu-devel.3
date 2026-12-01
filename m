Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E980C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECLh3Xsd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNZx-0002L8-2D; Tue, 01 Dec 2026 08:07:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZs-0002EJ-W3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:25 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNZr-0002Vz-Fy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:24 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4cc793704so95043317b3.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:07:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130442; cv=none;
 d=google.com; s=arc-20260327;
 b=AMWHMd6KAIcxqL5xWANi2N6KocBOep0rW4STT6tauaav9xqDEYmfvO9iYIjhyM8m/B
 RIOqAE6+o4xRvHkdRMESbteG8TqHLYF5y/L0R2RTH3mrvODsC7ntZm3Re6grqTPqLjRN
 NkwM9nXGwzx5sb9WexSvU/m5qcBwZDJWDfDbiK49+7jqwZnl574tLYHM6+1KQfw+kD+R
 8dRcqsIzVjoUujxbA0I1Go8tXwd7axGf+fujQ7tK2DL1y2GYTKvgCksRvwC3Uuk0A5nY
 WYhjGk3FYtdltFodw9oflDuCJcc5nluMohyqJqY3RhHAc3RCL5WjJ3qPmy7/5s+vZvaZ
 EfUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=py839P5bgIkjz6aBFzIl2LUYSrNx/2p9zPfdR5Q/bfM=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=gxaqf5/Wmcd7eM4FKMlW7vzJsPz841B6bAV4VS36ixf9qGrBuXUvzbEnMx7p7sbi9y
 JE8X6Zxa2iljkpROLiA6HPDbiMVYqJKNu9+1XWVaaYG74bgL0IIMQT/qVfwJlyK/y3t0
 geMTD//FOtaji6zp/YDuzY/KYF+UvvuzioPt7837zG4Lcjp5wHQZxel8b339aHcawL9M
 yoCKUh7dXoOalwR+a8kUGvNpe115b4ZimsJIVvcXr3C5fUZe+t+VMCUEi/NQ1DmfxWZU
 e7/wBS/9NCBr7FRhPLkwJjCbJ5hFCYhpsop5XrdsP8u5fj3VDWIYLfrhzcOfVhJCLAkD
 f9Dw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130442; x=1796735242; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=py839P5bgIkjz6aBFzIl2LUYSrNx/2p9zPfdR5Q/bfM=;
 b=ECLh3XsdQjtXJoAmLGQ3pf7HA5LUIn6b6TFX8/WWwv3DjD1pqgFWrY5Qn+zup7OJIS
 u61jxz1/rOhhmGHXFlcL/xtu5TsJkhzoLMNDKCbrQx1BI9nKLONXbtvNpIrmvBsPHiyv
 XIbPFOqL81xz+iFik6p5M4GjS8bMWHh7Q3d5se85JyiqsxteBsTEfmdXOyTPP8GZeNbP
 JOkNrqLqGiAiosD0Wr6R8Md5V/QBoiQ/b23UYWsd8fG75RGYRyCtjHjFFj9rCBotPZl+
 pLA56GVsszLmuVsA//ee8pdGBycBlIePZs3FoV4cLGysMgBJ0VHOvUDxI4J5+2f311DW
 IIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130442; x=1796735242;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=py839P5bgIkjz6aBFzIl2LUYSrNx/2p9zPfdR5Q/bfM=;
 b=Dy/2bA51dYfwZlPwNFRGXlhknfUXbUirBhesTjIR/ZaMlxzkMg9wUbavlXKuERKA52
 KPaPd3EUJ7j+IkW45yfiQnErMTLk61P2zIqM3Akbtb2yk9rzhVieVmkgUkx3qPXY9Lhg
 LFB6UVuCpCsKWZ7XxVGGKZgbK4MzjGCFylPZk6ZD1EJM2jmnJH1y9GCB43CQIFrh+pc6
 TWPYO2TNAHLQsHi64xn1eWiw7S0OkagRtAOTz4osGOLnb5Dqz0/p83w3XRZYxyUjI/uk
 JRaXPzbASq3iKwa1QvGxymxAQKUIXMoM/oVr5i4Alhja/hWXh1//3m9xZPD3CR5wzx7Q
 EuvA==
X-Gm-Message-State: APuU4Z+YQyEnW4DBrme9q/3AKaABvg4USdktltsFM+x/nUYIzWOYBVZb
 qJmtv+9X51nXOwwjuzc8OXE3RJUkTCAYp3Sc676fLvQqcqjSmd3QNd52/96BnN4p83tFEac4Oyc
 MGRz1tkKetJw3F6DISF3BlnWLdtnQNUTkqFyut9XkzQ==
X-Gm-Gg: AZFdTZdn1vZ+DGSU6zMFutGoLykWJ4MTH8lxsIvPHuPCyA5cJ1EvhIlcJnV6zpzbUUV
 Ynw4bezgN4qju4Ka3fVkIbqjrhw4pVB2mjCfCWAzJchqDS8B0cMQGNXN0sxtImZhuTorK9uPU7D
 9FKmR8T7X+FtQYi8hA9XOkr5Y0HTQvncLPITT+ijVrgwJpC0m+Y1EVvT5kUNWY89pxmP3SpIT+1
 2AavtF3ucJSdusuWDfme8otBMsRrrRk0EtmY4Ysmyi51GS+bmuo2ktB1PHlxkQezjmUtQbrhFTL
 3ZryvjDgvwA62U0X9Lp6B15cyd7zruT4kB+6h6SnuglHfMCukjnPUMp1ABNh6C8qZesVhmT1kGj
 OhDb0o30TQgVNAts+RtNwf9A8vvHV3AQTYy61qfDEQhKsi3AKThBiuybFSz5UWHQFB/I=
X-Received: by 2002:a05:690e:400a:b0:675:5fb9:b75a with SMTP id
 956f58d0204a3-67df455318dmr13908470d50.157.1796130442065; Tue, 01 Dec 2026
 05:07:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-3-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-3-e6616b35ad64@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:07:11 +0800
X-Gm-Features: Aa3M54qBhO7dVrdIvP2bNs4ihHGjyt9TNF9LWCTlrzCAgHcz_HwvG42VPIofESk
Message-ID: <CAEUhbmUChCjKoe8RG8H7wvYhY4dOtptyZ+Pkq+_O0td9u9Rwug@mail.gmail.com>
Subject: Re: [PATCH 3/5] hw/watchdog/sbsa_gwdt: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1134.google.com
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
> wdt_sbsa_gwdt_reset_hold().
>
> Extract the internal reset logic into sbsa_gwdt_do_reset() so that
> sbsa_gwdt_timer_sysinterrupt() can reset the device without invoking the
> Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/watchdog/sbsa_gwdt.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

