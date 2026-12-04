Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1686606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sbAWhb3l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZW1J-0001Rk-V2; Fri, 04 Dec 2026 11:20:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW15-0001My-Qk
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:20:16 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW14-0004X8-9X
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:20:11 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b3402105b9so8187957b3.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:20:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401208; cv=none;
 d=google.com; s=arc-20260327;
 b=DKkUzCNdGnVwFfUgean7H2ZZg7EvUrX3JLRO6tOIcBunghBuGBR/At4E2un83wVF1z
 gYXOIZkYDj6kpOz2P5pXVi2LNqXbol/uFzXs2sYxPcid4XX1bagD8ZatMIpCe6vK6695
 pzctSDYpIPCQG5hxxtl5BwIkq9bCLRDVatB7f77MytBNZxAl0NvL/dPEih3pCa64MUQW
 kJoT/B2wkqdXVU1wXPF94WcMK7yJ+tZJboRfkQzKe5nnW4brN9PDoLTWnIHbPG6PaaN6
 +xfOkXYK4+jUIn5dJpZbDTCx2Vwc1QAdq/0j6moQK2DRNaQuTtTj/4Rk9IT3jJZjcBVJ
 9geA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xdI34Q1eD3nwJl2sKqAo2ga8+XcZHhsan/8zVpfWbWU=;
 fh=3XcdnKPPujWCgsoSlfyTIC7mLtr3DNVpLRjg7tPS1Nk=;
 b=IzU0IVLul2NL8HfGUEaDQgi/C64yVH5TDmnkUvknHV85bnEZJNFgyZqmKlezqJ5dg1
 aGSwSwUz+y0l2CeKWY4OUfatkMBR71M62iwUTZIJJCbeZJCSOIA5oSq220L5mXNGH7cC
 +L+H6Crim8+U4aK1togOxxvFZ2Uv9oPTk5Qeqn/oupB4ciT052XBEFj0URm2KdmHb9+K
 Dee6pgs08P3lI/QHJ+TnH4HtsAtU90Cs+oCChhDVuGM1B50mmdsgj6as9Tpjn9338EQc
 6Qte0v8eOVGABh0FfSRqlSmMT0EWybF9BXW61q75KBa9wMwoTPdTURPr3d6Pm8gjNTTc
 8DiA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796401208; x=1797006008; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xdI34Q1eD3nwJl2sKqAo2ga8+XcZHhsan/8zVpfWbWU=;
 b=sbAWhb3lz8D/UUmJmEFDNqABFuwKZaRzT4KBjjVQEeMO2+bHgDmpDAu0+gI7uXHu3v
 gUkGSNy1TYC0pYi986DbDqIoDyDIzeyx/rjKLcLW/ivq6sEgF5Dg5met5hxmkguJeCNI
 Zb6cFEyX7iYNlgoKn9L5QZw1+DmjZz7Y8iyEucx+b2qW5/iFL87+lXOYfMhWlZoAk1KM
 XFxWDSGsQYoZwiSK6gNiAjjUVL7ZuQm359IbETM0K4JE0C5qVyiV3FKyi9oIAb8k1TMH
 AGqUVU44BW3WLVSOzO6+J6k4WjO+hjau6EDFs6ZF8lhlS7X28C9brKkMSqXDYCxJ6Q4B
 brSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401208; x=1797006008;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xdI34Q1eD3nwJl2sKqAo2ga8+XcZHhsan/8zVpfWbWU=;
 b=RLCFKq8BvgVedhafAKrW6aoYHL/V1e7k3EOFLIgCEuJb3F542ddG+9roiAn+UbRga2
 vO4c6nQD2BZnkRykZtYK+uX3UPxnOGLMYksSNQ0fLk8zkCXFyOUYpaQhOx7XN/jgNuPE
 W+B9dfw3M+s7mqGbmo91LTgjZFPPwyimm/6wGEIbZHf7f+tLwDfItePBj5y3Lqt33vYp
 hdI9KYRnZ3NDoOnVnSS3YA17JGC9dTw/JQFGAowXY/iEISn3PEyn9ZgtwS1crLboPsaG
 yZmdYE4+M55oPtJ68vdYNH89336E6elUu94RyvAkAK6XaDrTOi9IY/occo72u0c5k98E
 VbKA==
X-Gm-Message-State: AB4q+uHOsEFguj5GQUkkb884ZumxKaPF7HfadscK0BrimhjukTAKBLCk
 o+n7qQzkW/DW4vuv8AAccVlRoL71enC8SuNKU7HbS5e9Esyp0g452tJDGbdiopvPbBKk/7TTQps
 kax5uK3Gi+QnjQvacUmRZeXJcKa2Z6xfSpcGQeCMbbotMZPoYwn59
X-Gm-Gg: AZFdTZf7szL18pl3LyFTi1ofTc2zF9gNz9IQ3fg9KffIZ02FDauIe8kH6U1jqABzS5s
 a4+BXZ46Vge4eSIy1MLuWM5ZHPyp6RkFKZhapZ54VbzvnxkC1Nub2U1AQI4p3ci4JKP1+VppCJF
 gfVUapZWUiCgv1o5YFCw58cjELYAxq7kfwPx5uDOQ8za0xyOu/pVu/0UUiDALcQ8snRI8dDBXPc
 f9BmzM32rC27ikQ+HeAGy04Al3m1IbAFkhZYM7CNc5tgtPu5j7bIZbvIWo5H7A6LWQYoO0ryWLd
 9LrkPDYVlmW5AqIbNAZrbK8aQW62ctai0OU3aoeeEwdyTO8WIjNOM4qAamELgNHlKxQTg+nwk87
 PzOEqn2Ic1OQ+rvCZNRZZB2ghfnndRbrdGiOzEd6RqNErk+wosZwCfQKxqrx6iegkZgR2UgnFF9
 5VcEBbvlt2VmJKcCKZctR3
X-Received: by 2002:a05:690c:b05:b0:8ac:8a2a:c387 with SMTP id
 00721157ae682-8b660d824bemr10609007b3.66.1796401207572; Fri, 04 Dec 2026
 08:20:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202215804.44569-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261202215804.44569-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:19:55 +0000
X-Gm-Features: Aa3M54qK0DbOAXKk1_JY0N1Pb4Vkq4qbacaCrhhvHAb1fx521VO_TFsY7SBd9Yo
Message-ID: <CAFEAcA90o9WSbB6-6dxA6Jz2Q5V6d9C1p8JS3_Zh7=hAk7WSdA@mail.gmail.com>
Subject: Re: [PATCH RISU v2] risu: Handle short reads when replaying a trace
 from stdin
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 21:58, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> With "-t -" the trace is read from a pipe, where read() may return
> fewer bytes than requested, which was reported as an I/O error.
> Loop until the whole record is read, retrying on EINTR.
>
> Without zlib this is how a compressed trace has to be replayed:
>
>   $ gunzip -c trace.gz | risu -t - image.bin
>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
> v2: Declare variable in function prologue.
> ---

Applied to risu, thanks.

-- PMM

