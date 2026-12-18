Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFE1606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pjNH/EZh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWPF-0004k4-Vz; Fri, 18 Dec 2026 06:45:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWOq-0004WA-NZ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:45:31 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWOo-0004GA-86
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:45:23 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-68025ff7ea2so1474061d50.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797594321; cv=none;
 d=google.com; s=arc-20260327;
 b=nwD9pjski7huQecOa6VbmaP7xnne+7HzwGaHbPA8uyDDVfxQOlNaCimLPLETO4Et8E
 ovFKNIS3Dxu2n5nwYCdVtZzhacC28vw6XfjyTv3rWXryZa9Ivn8KeokYZzTUTz0LMgeO
 z+85fYTYsNr+PqQ4Eqe8PlsydmXvN1UcvI8bLy1vg76JMvTt/LJeNTfjSo4rQzPMTqVH
 oYWJhihI8HF/JPCuH5jvgZ9hc3Pb2E5scDHgv86Ezy0eDsotA866sr/hCyU5r7W+Sp/L
 0G3FOilDwwbeRD5tUhMB/H6TO2xmFA3rBDIDFu3dq5Wk464lyJRSeoGGNunHxLliTkeA
 xYAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=uCqYEXVGawZUmlbefKqc7Bhi+Gcf6Sf0amlmjqYujZ8=;
 fh=Qpl77bHkcE0bYSjiKXT9vs9obKUyn+uhBwvH7ERnfRM=;
 b=Ojar/Wpx5qvQy9s2qplt80IKWQZgc31FwMgWPava8t9y5skBY69wTPjsn/632fk2Dc
 gfg0RnIAlipQIZraj64lEFWQ4tjuG7URns4+m8FHVUKAk4zylFtgKNUVH5sQ00E4souM
 l5T+IPXokB8igutRX7pP1fIrHBQl1Qp0OCb2DbO3LFjs3NVjxxJR4O8GI93eW9ZNU7CS
 1DPYb20sjpLizr/89xHn9y7wUl8OGDhclTLp4IveqMQsdBcMwyrIVbWJZ01qyqSZ/bkK
 ZL4OKWz8EQQHMFSeqpmyyZAIVk6xIQY+ap9KSJDPFH2P0dZlg9Z0dIkUiyI87b+Cj4VU
 AmwA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797594321; x=1798199121; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uCqYEXVGawZUmlbefKqc7Bhi+Gcf6Sf0amlmjqYujZ8=;
 b=pjNH/EZhTAKQTfWhkNs2Ggxig7rfpMLM6/T/fTUaach8osr56GmtmWQSieIjnNw5hX
 /69ePbBg1iUsKM8bV1sS5HJ3dVJkI6rTiMhNKABdmFJ5VLq8F9LpKaedeU4qYwSqkRaa
 JqCdUGeexgcndzplGYuUEUOUruf7HISw0PlpZwT/zUvGwNv8sYAH/yiHsli2YgxRbf2y
 zsG3oCnRDKbNGvIUmBHgHfuKbL78cGpH+bNmciWdbLLgu2m9zo5cYmedCZBWXoQ3w8CL
 AZVWp+lvZPuEvKLB8DJqEoxObsQEGOk5aKLH/+IEBUb2IhnSwrq3bgFqeFQ6mKjAAfMP
 wR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594321; x=1798199121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uCqYEXVGawZUmlbefKqc7Bhi+Gcf6Sf0amlmjqYujZ8=;
 b=y+lipN9TOpAtaN1rURl6E0PkmrFoK7+NBMCNrrNyV+hm4ZMQS+Dei2qyY7wOVO5vwx
 1ns+aiFdYDYFkvfGdsGgz/g57qllvKpgLgpNj7lOHNFO9yVU+pv8C2Ymc9i4TXGSLwPL
 g90SpJeY/QZ4eubfMboLK63eCgrgig5jtUHKUoPAPaGOMTeYF5kj+mZputYV//5076WS
 Vw8nUrWmeCi/exDKg2JA46NVujHdlLXwUC26PMNnp25jdLQnl5q0nfdrVfSsn/BJqD5Z
 IJ6Awsz/rkbJy+RSEOcqXSsdkII7w3OPp+b/cjf3IS6IwLXY0U6PVsKoH0gVNHnY6PWK
 kB9A==
X-Gm-Message-State: AB4q+uHT/byveXeXq5Gt08DnwpXuS/Norx+kPAErgc79uKcuBoiw4xVv
 Zo+vvOMxZCpHQioZQFR32XXvfwYm8NU9Zo2LHXeLIvfBw3rkah27R3Vvect+tdyj69ZvBBaE3RS
 0WORQj5XEfa/kWIKurqmmjTBOEZPDvs7QzvWJXSKCqQ==
X-Gm-Gg: AZFdTZeBhz+RReeIFyFLNhDilVAYWulaR7EwUi0VNkz3d4JYoTNEU6TxmtNCzBHHIsg
 83kVVe6PwN1R7FW0OwmQzv7zkeW6FtBRfI4MWtwkL9Dh3uQy1jns/+Q99hG8nmsblj2ZLnO/jde
 nQ2J87IbZ6qOCdAah4otng9D3GaOI4X+hK4x5Ylfi5lPGR52LDCRZ7nKg1/V3gavXx1i+h9i5CJ
 vvTu4R5yufOoxfnBTX1idtSfyy5YmnWMVs9ivyWn4JR0+XVPMiMaOATAEEywBksFlL1uyEnu2QH
 WPUdu3P38dmz6IFbzLoDH4g5n+rUoa8ANOXwMVMbBpp660mCgt/383rsSE+taOamLjrZ6LC87ag
 DwucwFBD5OqORm7nJ63Pi8YZgBSCEanA3IFADOirPY3WypXwYWvOVwI9MqOVrpVCWzrkNnv/Co/
 r6qF0xPJrc+a7O/Re5YO/CtzRqOhRI3mxv0NHWAMIdUw==
X-Received: by 2002:a05:690e:130e:b0:677:d5bd:8349 with SMTP id
 956f58d0204a3-680cf8d3eacmr590483d50.63.1797594320757; Fri, 18 Dec 2026
 03:45:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-20-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-20-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:45:09 +0000
X-Gm-Features: Aa3M54oKcbqwPKOCILNCcV-qVQm_WoeSegJsDkjQtYzv3JEEgmZIxszCcd_aewQ
Message-ID: <CAFEAcA-GDqeiPTVQtO6bmkYYKiGPV7z1Lr2EjybLcf0gWfxAqQ@mail.gmail.com>
Subject: Re: [PATCH 19/27] accel/qtest: declare qtest accelerator as secure
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:19, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> The qtest accelerator cannot run any real guest workload, and is
> thus secure inherantly against malicious guest workloads.

"inherently"

>
> Marking it secure will allow us to validate security flagging of
> machine type built-in devices in qom-test, and won't create any
> CVE load since there is no exploitable guest path.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  accel/qtest/qtest.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/accel/qtest/qtest.c b/accel/qtest/qtest.c
> index bb1491d93b4..6198901843d 100644
> --- a/accel/qtest/qtest.c
> +++ b/accel/qtest/qtest.c
> @@ -58,6 +58,7 @@ static const TypeInfo qtest_accel_type =3D {
>      .name =3D TYPE_QTEST_ACCEL,
>      .parent =3D TYPE_ACCEL,
>      .class_init =3D qtest_accel_class_init,

Maybe also a comment:

/*
 * The qtest accelerator is not on the security boundary, but we
 * mark it so as a special case, so that qtest test-case command
 * lines for security issues can use insecure-input=3Dreject without
 * being rejected purely because of -accel qtest.
 */

?

> +    .secure =3D true,
>  };

Anyway
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

