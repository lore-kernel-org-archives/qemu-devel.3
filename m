Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFCF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VhWpM05F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCuh-0002Fl-R1; Thu, 17 Dec 2026 09:57:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCuR-00029g-If
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:56:50 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCuQ-0005b4-48
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:56:43 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680c21f000eso535797d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:56:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519401; cv=none;
 d=google.com; s=arc-20260327;
 b=ElTtjwuFbt7R0u+o2zUNIvArADWiPTBLf0esHyWuPR4gzhBOFb5UMvamZPhSbhJN+d
 F16U3fwhxuCUvkoxKTJvFS/b1t3rEu0G/xM/thLDnWxlsr9o754/1ergKe2hqVUsabRQ
 1lif8LlKSsQhX49o2a6KS26hX4/HPDhXS40vmZst8ybdapJzA2rWhmQWWhurNrfRwu8l
 /YzBU+e9/W02HNz82vbDzFw45dakvNc0PUB3iAN1wxa069IULhzrtkGRYl5gtqFMUwG8
 OVipP9Y0F/w/Tmbjx7w3CtS0H3Y8TAq0WgaIkUpJpoGaQ9YlNI76A3k4fKujOIWQ6djS
 TcIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 fh=O8X/DrbOImVbPaT2ArY2kWnIUZMnZNRzFK65pzjKuWU=;
 b=LDQiyg5U3rYKNqtR+FGtVwGwBB8jxMUugyimaK4pGfVv7noguFFBiA0qtG3R4QZDOf
 HpBY6J/Z0y1zbPYpMtzONosJkG/UvKrvdoU/bGyw8G2w16OKhMPBq8/j/Zr41FkzUV+n
 zgm1SfVwmlvc0RHhQINVLTymIZOuKiO7n6JCTaoKgRySl7ifvuwfzgfq+23LGkf3Ry8z
 NsRVJCCmm7hI8A+dl+8Qrov51mQjChnX/TgwkCHfnbH8RzoIohIuVbnakJUToBDQOzrC
 BicxiMH98HqLS4geXjWwHg91Led/6GHjzroSbTeOWipxhsxdgJa3D76Xn84QNy/0zZH9
 76qw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797519401; x=1798124201; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 b=VhWpM05FTxHn77GsCYf4ElInzvv/eSKSnpDpyr1RPci/z93E8M5uC5I6TI/VP2BjrH
 sJsSD7Xi4lA0UgXlIRRxqTcgDFWXiw1oZraYTTo+xyrJ7lBBb0PfCdRq65f8L0MqmI++
 5SuirW/eE9Pg0iWwmp5ymyIo8q2bR3LeNKbsXDpCEh57qxyBVsOxDo/ud7HV+/j4pycl
 YaxQR8EqmSAOpTHFUWDXezLcjwzJnnxcHlCWKg9vn+FTXD9uYqJgrhnZDjCDZ15En5f5
 FHZWDqXpOxb+EhG+NiBgRekwu1VZ1CZF1g0kSI0/MyFgkCPt8G/UGVYSmsUjfBXCcfIX
 gDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519401; x=1798124201;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 b=p+Lg6uPkX3ZCl0xzMgs/oudnScogwnzi4V8YSVckDt/IgTXUUnYXRj2USlro6p5K+E
 ppA+jnwaCxlGHydxMi0k8JEclAgSnAHPK6EdE2dNFLA2lXiAG61PCN+yjAf7XUo47HJX
 2Cmrwx/Rmuv7xd3BsfaQmB9YCDBRnY0DPciPf0CO4tXgUub7Av+VRol1I0O1IuNTgY9S
 UrUWia4wh3AJalyHEqmbd8/qyBPZpofjyVP/A+shtgI/sr4t8acbMysLiq5qErpnkk/A
 vSG2u+lnegQ98ZKyYKzYgDSd0DSA/D/IH2HTOgJ9IsvYQN/R5Pa9EO7N0G7kLlJyqBMR
 yOvQ==
X-Gm-Message-State: AB4q+uGjkXY/8LVlFgww32X5kSVz6lPr5z/lVxRgBXGq4b/+XVg0jyb6
 H9dHGG8iOYaWk7Oyu1PRRiRFIfXhhV/uRNd5XyS+CCkmvsbuztYMKV5jluMQOLcwe7KeFhNCHJf
 qupXoJ+oNrvUNesn3s05465CWXJQMxk2OB3uozL0oAA==
X-Gm-Gg: AZFdTZfWxknCKbg4iQaLX2IpHglHl8SueJ6uY7DD1o9ZL5i5WXyccUYtpDpVsvYAeUg
 6m6CE/+/oAPMjstHtWo4lCKrb/4jejS5/eMpeyhEugrM+Ht2svD8N6jDmG4qswKLyYzH+ECh8vO
 Aq/uwL262gAc3IJsHpOqr7mvB2lYMSTbB5I3hRNE/DhjHD96wnQyrvokPea2rorH/Y91sKLMbKI
 KsKZFeBBbHYzXgcT7MI2sca993rlb7+eiKuoFVjhCvJ0aTCMxpgM/sQBi7zXNbY+OP88KwzmhHr
 1eppPS1eH1UfoWL6dgQRJd5ZRBAwoGKeQm8RYqMefLJk1LTiWQdBVLKa8hPyiId7yZdLJhTwnOX
 mpSH5I2IenigQC4rX4Obrm7g5sWXfRPpXs6GTpf3j3fKEaiMZIhy6r9vdnEslmIEolrK66mf8Z0
 leqg87vO43Fm3vEYe4SiqLZGC72yvsT1wtQBmlb91xMg==
X-Received: by 2002:a05:690e:4406:10b0:680:47e1:3253 with SMTP id
 956f58d0204a3-680bd5c3938mr667991d50.51.1797519400701; Thu, 17 Dec 2026
 06:56:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
In-Reply-To: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:56:28 +0000
X-Gm-Features: Aa3M54qyYp5xMt12wjuW9EQKQk-Z7xI43LbQfGbn3anjAV3h5oMxDgkBliWbybs
Message-ID: <CAFEAcA8MfjLHUwnomnGV+jotr3_v+ns47qsoCOx2YAabrRVTVw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] hw/arm: Add Space Cubics SC-OBC Module A1 board
 support
To: Maximilian Zimmermann <maxz@spacecubics.com>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 10:32, Maximilian Zimmermann <maxz@spacecubics.com> wrote:
>
> The SC-OBC Module A1 is an on-board computer module for CubeSats made by
> Space Cubics. Its processing system is implemented in an Artix-7 FPGA,
> which hosts a Cortex-M3, 4 MiB of main memory (HRMEM) and a set of
> peripherals. The module must be mounted on a base I/O board. This machine
> only models Rev. 2 of the module and not the base I/O board.
>
> The default FPGA image provided by Space Cubics contains so-called
> mission bus peripherals, which are user definable via an FPGA image and
> live in the range 0x5000_0000 to 0x6000_0000. This is the only image this
> machine models.
>
> The board is already commercially available and in upstream Zephyr
> as scobc_a1. To make development and CI easier we want to add it to
> upstream QEMU as well.



Applied to target-arm.next, thanks.

-- PMM

