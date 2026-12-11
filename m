Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C859606A335
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HM+cp1Co
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzf6-0008Aa-04; Fri, 11 Dec 2026 07:23:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzf3-00089w-6w
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:23:41 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbzf0-0007Ac-6A
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:23:40 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b8b20b2538so883912a12.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 04:23:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796991816; cv=none;
 d=google.com; s=arc-20260327;
 b=nw4bQVoYEZnkvL2KNg7H8mRh4BhOtwOf0WL0vCntmjPQ9RmktOWAUsizkgxrhsQhld
 NSEmSIhS4qVOLZtWEqjIRDbssDmSQr4CF7s5it8hf5b5L/K8HGa18nqdqVm/nhrDecY6
 LPgFfoffNyx7trnN9bd67/bwzvAXXKgygC5Z0HrlxLxhPmdwejPy0n6shfwdnIdxglNq
 U/4f0lG8VihkEgeTYiGLX03xaEQCnU3D2BmyczQOZaCxwki1EhujzJX5p6oCglp/Yqn2
 HomNDwVTdGJTZJ6WMmkxpr/AcBgIjl4xg7+ENM+RerUdDhyxPPUs6f4t1E7UvdCEt8g0
 IDJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CLUXGVDrmhj8HFhuiSRx0cWa9s/IxqGAdh96rx1n9vU=;
 fh=AYtM0ajxDUt+Z56gGTcjjKuQB7BQ1bPfSs8eHH/koN0=;
 b=CJ3h4NkUlEm3yWscW1l6FbQlyQ7EUZP2+cUG9OdeP67EPoBefWsP8KpVGjS9oLXlnH
 ZUoQP9TWY9d4TJ45u4ZgeSU+rLJBYIy0FmBVTwu6WcbiXG3G7e02/y2sunArSdU+/1rk
 HWYU8E3EarA9wy8/kV9+t8DSB7GCPmlz/blbf1yckCj+iuyYJDNq9tuhwhMwOfukXLR3
 7eP0i6zYpUdln4EMMd6lHQWi8F23233ds6YgDp8i4Z+5XJqTym1/ztQswxabkRPjN6A5
 Ibq+WvpTVk3Lyjr938mjsmCXmaVBQnDk2TSQKOcxYx5Gw55mAURatjHbhuk42BqptOEh
 cpWA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796991816; x=1797596616; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CLUXGVDrmhj8HFhuiSRx0cWa9s/IxqGAdh96rx1n9vU=;
 b=HM+cp1Co2cZcw3zOOoHBuCnj8AqAoewutKytdt90D8hHgpu+sbWhX3UYsIMJ6AbaSe
 f8tXUw8//Sgp4/wfuPTtb+vWDaRDcsZJdWtgtPOn/uQcG6o8TaNGowwUSafdYBdT1oF6
 8ln4NjnpMzhWvhCL2a8dBfA40qtDjETj+D4toY99BuJtziX5l1jyhceOMf9S76MKdXV5
 7mD/vAgYcVbm5uFpy0wGtc6Ct2YxJHhpCI4oFAS33BP6O4LwbdkApiFOcY9slu5qa6qT
 j5WQ6xdNZM7U8h5cf+i1A+CcbRhqI/a6CJcuhaXlpmsI+Z47hXtJNZB3sMt+NJ+G/dn8
 2Xww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796991816; x=1797596616;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CLUXGVDrmhj8HFhuiSRx0cWa9s/IxqGAdh96rx1n9vU=;
 b=kiIuxwwRnI6P/gUBMVRuQRSX1Qzx3X4nCo/VIBX4qiDtcaFcsXBE6yE+CusRLNPFu8
 60dxeKyEYONHMC12VQ8Dzr7meCQ4M5iKEwTiwHLBFsk+NS1LQpN3x57gWtRyMtVCfP+m
 qyMUJFGDIYjivJcAjchqNfnClddP2yidiG0XYshdCsKGEawjDfBVlg1gR0xSthQmKmUM
 pMNs8vOMtpK8zwljTLrQim76Cumuya5Ho+mpUCVcHP7P4uDKdGU2nnD50Y5s1wARWgWe
 8MmLI0Aw68SySzFiK8JUAT2Afnh5AW1pgli/UpiaGg3OMHccFyqZTDKdI/Xx40nALecs
 dGJQ==
X-Gm-Message-State: APuU4Z+Nc/ZjXovxxN47Fl3R7ZG3ph7lFSI2UGyb/YMbpPNzLn5A0ike
 ghhXevXYBcPyPNIMYP9QKSWqkV6FYpj/1ifq0U027unwGKUpnD/PnCg5NBpUEBQcDKCQ6IWUCic
 mU9QeKGfD6UkxatQbyjz4ORYK8G2oHjs=
X-Gm-Gg: AZFdTZeMTXw2NTjfRA215VNIDsB/Qi/JsZZVq00nTSyxnKuyOk9pGVCiJ77gEJwJu1H
 1e8lMDg0u214IgjQQg8/6gVieyToN6bx0j/Pv8A+kQ4VhOZ0JI1nRVEK1h9tyBvl+GZkqj0A+Kz
 uBHcGMySf8NkIzOMWUohBdfAMpzttRX+ClOE4Ut72h7oD7sGrkV0tdry6++eE1L/9O5V6EZH85L
 x5vnmZ5pb9sE8i16cXFnsTeMcmgRSRbKnl2/m4xtCDqdsuYDOCpGcNwI3Pgm4qXT/knz2au2odK
 1OlNtX9l+BLxuKZwEF+md9vjBCNi4Y1GvVTs8VZWwSW+tAQP38QVWZfa3y0ZHy1PntS6KbTDJdy
 YGdjx4LQ8J6iFvIu+fOHs19LlY9647SQkV7B5erf8rp/a+Ed2Ytu4WbZt5rOz7ojJ3lk8MPBgtp
 d3g7LTBBPm6h5m3nKIjDkHopknUzgwqpw=
X-Received: by 2002:a17:906:c115:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c55d10b1554mr176671066b.12.1796991816195; Fri, 11 Dec 2026
 04:23:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-9-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-9-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 06:23:23 -0600
X-Gm-Features: Aa3M54pQ45alLe8GPQ0BGQj6wDM28-ItdqqbDV8YPbayuzt6S1JXSL9yY6Qt8NY
Message-ID: <CAHDi9toP5rNzu0rgtongqUVQeV6_YGjT3yC49xsTvya_uw5aXg@mail.gmail.com>
Subject: Re: [PATCH 8/9] hw/sd/sdhci: Remove FSL uSDHC from page align case
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-ed1-x52a.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Using object_dynamic_cast(OBJECT(s), TYPE_IMX_USDHC) inside
sdhci_sdma_transfer_multi_blocks() couples the generic SDHCI transfer
path to a specific subclass and does a QOM dynamic type lookup on every
multi-block SDMA transfer.

Since SDHCIState already has a quirks bitmask (imx_usdhc_init() already
uses it for SDHCI_QUIRK_NO_BUSY_IRQ), can introduce a quirk flag instead
(e.g. SDHCI_QUIRK_NO_PAGE_ALIGN) and set it in imx_usdhc_init().

Also, the commit subject mentions "FSL uSDHC", while only TYPE_IMX_USDHC
is checked here, leaving out TYPE_FSL_ESDHC_BE and TYPE_FSL_ESDHC_LE.
If those variants share the same U-Boot eSDHC behavior, setting the
quirk in fsl_esdhc_be_init() / fsl_esdhc_le_init() as well would keep it
consistent across FSL/i.MX controllers.

El vie, 11 dic 2026 a la(s) 1:47=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> Trying to boot from an SD card using U-Boot for i.MX platforms
> fails, because the transferred size can be bigger than the
> boundary_chk. This means that the transfer would end prematurely,
> with no way to signal this to the driver. The U-Boot i.MX eSDHC
> implementation does not receive interrupts and does not do any
> splitting into chunks of the data to be transferred.
>
> To mitigate this, this patch disables page alignment on FSL uSDHCs.
>
> This issue has been signaled before:
> https://lists.gnu.org/archive/html/qemu-block/2025-01/msg00071.html
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/sd/sdhci.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
> index 781dedf254..1b3deb3286 100644
> --- a/hw/sd/sdhci.c
> +++ b/hw/sd/sdhci.c
> @@ -679,9 +679,11 @@ static void sdhci_sdma_transfer_multi_blocks(SDHCISt=
ate *s)
>      /*
>       * XXX: Some sd/mmc drivers (for example, u-boot-slp) do not account=
 for
>       * possible stop at page boundary if initial address is not page ali=
gned,
> -     * allow them to work properly
> +     * allow them to work properly. For the U-Boot i.MX eSDHC implementa=
tion
> +     * this would fail, so, as a workaround, make it an exception.
>       */
> -    if ((sdma_address % boundary_chk) =3D=3D 0) {
> +    if ((sdma_address % boundary_chk) =3D=3D 0 &&
> +        !object_dynamic_cast(OBJECT(s), TYPE_IMX_USDHC)) {
>          page_aligned =3D true;
>      }
>
> --
> 2.53.0
>
>

