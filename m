Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6709B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkeVIBpv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOD7-0005M3-Hn; Tue, 01 Dec 2026 08:47:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOD0-0005Dw-Jp
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:47:51 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCy-0004Mh-VF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:47:50 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14257656d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132868; cv=none;
 d=google.com; s=arc-20260327;
 b=sa9w0rXS130KXlBXLhzyapgDalSJougA5cbEvKWAEcpT2rkKPnfp849EmDElwvoyZ8
 q0zL6x+ReDy3cPllkiwBOo6Bsa01prKQuenbnQa7xjKHcxv8m5NuVFWTS+/YJWJ3r33s
 zKZyGhezXFWnFCczZrUrlBM1RWSraf6mPSrDzdo4FDto3JQs4qDpBMsDmIkVz4nfpGGD
 3HDLqdyNLO6q02pkfuxf/ppsBIhxzXCpUgE2SN2nRhU8xL6hCKE8vr40syR/TGidWucR
 KxBqNgRm6w71fiP9I54V8Prkz449rqhjTiPBXMfO3e+/IJuO+PGLnN/upMaqNwPHe4Ib
 mjpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=BCy80H6iy4zijPAjU+bIZXEnyX+tCc5sJaY/ivrSeWWh5NV55zIJ8MBL8Jqkw3QEgK
 zyfsxGZyXIxCIbkYXWvTR+bek9dZDPnc+jCpTzxwblO5S5TSq9mUVJxxGSZFyGXKYQwJ
 1toVeKmTupoDjdmNFkOqTBR2aPlJpsJwp675w38Z8WGPHNSxY2kEQZerbaH73KlXH91i
 b9c0sXNWFbjLswcwK3MufpnvD2/a8FVbwujB805cLeXdrXKhQXpgEICyFff7IW0y2FZz
 gKsFeGSTzOEZod8JXimGPORiGwqbAp4uPG9Jj7jeav9VGgXtFY8XlQQq6CXgR4sr8b1Z
 Ll4A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132868; x=1796737668; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 b=KkeVIBpvYSZCcH6dGy74NK75w/ZUXpvRei0T29URVu/5o5NFJ0G5YIN2oQcc2WX+SQ
 ohFmaS6vUoioWbE5py0R2+bSfRUvzMqF92s7jHoNXKj7XMbam/2vopH/f5cVWwrpnru1
 c1e33XhR7y9HyYsi99w2igbsta5Rbqv2K8QnNYQV30L6TbbX/PzJj07r/4T6F2yoBzZK
 WHeCXQkAdZXkwKqrUzTwNR2Rwi4jV7uQ6JcMZQCA4cSDiS2zD3KXtPL2dRwqwvJW8Hke
 2JJ5P/09Zi8+G/ALfkBojpousXfQLMCiSYwdDGqcOdTdi1bEXbuzgi9lytVUke61dKi+
 qcuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132868; x=1796737668;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 b=BLR4xNo7mCCgMfYhanPXZXwcKrk97hlEuB+0mPBroR1geGAKLQLxRMtv4SOK0Lf72F
 K4rZ5XEvoFieVN+rHitn1BQFhVvybyYcZ1R67oEdvgeSL/FRcCpZ1SL1aWeK3UIgpTue
 Zf7NZjfVBV0iuOC7XUhE6nkJpoO0Qska5i8NLbINICoXM9ufc/wdE70bi8Hs6M0IYDaQ
 UR+ytXlFD2a2cNq1DSirk467fcKYlXVGpkIVBOrYSZEaBSts1wDBAXnNv9W60BB8B9lU
 LFwVa7HXSis/RZCa233Q86UG2Kwyjac76iPIhBK2QLATe+nwEpfw/BBsmmGbMNoPQPUu
 KBlg==
X-Gm-Message-State: APuU4Z+mnr0fHppsYAXURvEKYLtASBnxINJn6uhV5SOz8to0KHZTp4tO
 hm7jEREgU3llrvYCEamUBmHXrcq9OhnOaef4aWS3tCfJU5rZetocW0YXBL6MrLN/pZ+BDy/f2W5
 YHyoQaQKMNvq6X55txN2iFrDALNVpLaY=
X-Gm-Gg: AZFdTZco8qp1IOu/5tJUMDLFeezvPEB0fEUPM05YvdKU1Zv2jcrhnfBVwiCzp+v2JP5
 a2K4hiWUy+dsx6p2oBIFq0YLqmRXC/ENGyAH4aL1/AsRb+PAs+t5MyODhtYwscm8Yy63fFwHnMd
 DnXKsTTeY5Dh2vdi/+NvbGcc7D5LirMyTdMd9bt4F9aW29OBS02i0Gy3tMrreqi7UbBizgB8EkG
 V72//EmZk0/uy4lW39c/jcUKXNvdhuwYQtRnkPy5yeqreX36wZUuq9t2vEmiTZ+bZZvhkqdypGs
 Vs0/3IPCdy4fIHIasTj1Fmp7TWxK2Kk1/9GRbm+1LG1OdtNqsYfmVCPoRRRruBN+YF0xBhAacwb
 SPHRGWoDcqY7F0POwfmxeZyoZZrEeaN69k3cs9WY7WGn6dh+OLMlgAESuOxiltElfmFVS7Q+lcI
 Az0DJeA1DelFL0
X-Received: by 2002:a05:690e:144c:b0:67e:64ae:914c with SMTP id
 956f58d0204a3-67e64ae976fmr7338218d50.38.1796132867797; Tue, 01 Dec 2026
 05:47:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:36 +0800
X-Gm-Features: Aa3M54oSzrk0u4KaMh24dQsG0Ix8-3DfZ7NPUdVlfMu3b_8DajZqG7d1Ie7i5y0
Message-ID: <CAEUhbmVROEEc40-G6-L_TcdzJo4G6oZ7ajNnJ0dC6aiJmUc-Tw@mail.gmail.com>
Subject: Re: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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
> usb_ehci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ehci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

