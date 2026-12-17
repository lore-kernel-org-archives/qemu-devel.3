Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330D4606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zjRJOS+j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCny-0006XM-K5; Thu, 17 Dec 2026 09:50:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnt-0006SR-7z
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:49:59 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnr-0007Pa-Go
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:49:56 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b51389f58cso7639757b3.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518994; cv=none;
 d=google.com; s=arc-20260327;
 b=R967sNEbfq5U1BOxi7PeQHsYYfsqKSvMHRM3vm3zraE1zgrsle5/+tNc48k1Xmso6J
 rjSTRJ7st2uzfsCCOibtaWu4HAqc5WJJdyMR75QB33r1yn/XnD6Ne2sGKTtIV4Cv4kFA
 MgpxyNhoZf0syXTEMTUaHgTHuX1pWCYmc4sVwf1LqojYabt1kEOjXu2nJlFVdbWzp6yg
 N7dfqZ6Z0svNzSo3Vks8PQPfyKgPdQL74t7+dDA9EuQ+Hnav01KRoGF+ZC3KbJN6XYlJ
 I/HNOdFZWBIu/X17jMON4I+YCIqRc53Ozesp5j7cY//GwWCsb1BmmPKWHsavJzNIsDXH
 cSsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 fh=qOCJ4QVfqCQncTc/XpqvyLRaNqZJKUh+BIrlNwK4LzY=;
 b=kRGOlkHPTJFUu/KnwevVY0PM1F9EiUBOhxXBpgqRsTmoWocws+kNfs6JMikIN+AYgV
 D5t00PcR/QBGPc31cGdOS5q5iRBS03K1PnDOHfhbXapIGfdLIOdTc4YxwX8GkSU3w9PL
 xhaT7oFlZYM2L8uNoXtVf15Wkog0k0jYqsLPri3c2qCWITopLwMsaVoF+Vu1VZiEqNXc
 q7J9kcahgiivz4RjPG2JQcFjDJb3A7GH8vOcfwWqVjVSZaQegABIitlVC5GFK20qV5kF
 9PuIBsq6M7lewE8S1n4Pdr58zX+UoOPGR3yUQXGpMhecsb/+B8XBybi6/NuXD/uCVVPG
 qiyw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797518994; x=1798123794; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 b=zjRJOS+j7Oca/PQqSLBuC2otmXfCfVpwHD7E5bwESRZbOh4rzU7kVNimAKb9x0sBfQ
 U46fpDRtNqfycIUPIzWnnM/WR35MRkKLhAZ8mIh10JcS8HQVq3Ec8cZxhQcXBddceZRF
 FFwr8h81bAk270gfgEDvxmcBfuRV0t1UI2X08wpzBGzFKlaFSSnuQqiJFsjcuKAAkJp+
 pjtMchL3RL3gQZiZw0O2ji+THOdVWupcXaMdkJ4w41p6dLgC3L+12cd+aA/7acZYEZbI
 sJn3skBVxoy3yBp5n7C/tbcobz60vMQV5mHFMwA33r3BRgYQ9rxsWX1dk3n0H6p9RL1D
 hCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518994; x=1798123794;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 b=KokS/Sx3ZHUN2Mkrl8JGDx264QiWcMf63cj3jYVOJcVYjstgbm0QUfkd7GBCXreOE3
 FPVKAF6+Cy5HfCfp5pIQDEruuX5id/OaQF4UwyQtyIyYBJzP0CUcPYkxVXz+OuA3KEmx
 A3SvYXFsiHilxmFDzpRaL3f3UFGobo7VHDrmWjTHiLdyRBkYxya8GmBLlBaWKj5EeNkk
 asASkOFEemUrOPqCB6uVmvoLPihh1ihLF1HiPsRQcDey6KFSLsAKmlnBRC7fdOw8AEqH
 PzkR354ePgZTF/Rs1jAArOKT05+w8+wkI6P6aCeQ/DWjN6W9UoifxVLPAiJjTu5CIR05
 YVrg==
X-Gm-Message-State: AB4q+uHlE7wjIdcZ0GbiVpCoYOIZP/ACU4Dx9iNA9mPGRdnQMLZ6Wb+m
 gWMx07xfhL5FDZ/+Scn/LWCfH4CORMaGLDiE6SA2fiurqbTj0k9hdqTbxrI1X/k5nIbgHcDZ/VY
 nZTvpY948v9kwa+7gI5ckp0IeuxleF6mL2xNhMMusmk40mbhHBu3rwdChnA==
X-Gm-Gg: AZFdTZd9PpYwE1V46jMsohRDnkHY/k5EfDEGND42bEGkCT9Ik16vfHh2sk1U6EqTt3q
 uYnjZ5ObiEy+FHI5r0nffe/LYZ5PZHYKZVxZoFV9e5O5vQHG4FJh5pGVtoa7dhzXV7dcBP5Vwju
 nUvd/IXU4uUCxkAJpCVwPnH4YgZYFxBa4soC8d9p8sAGMdrMv1fkkktChrMjcyTfS4vO9xroBU2
 LjXw6ECU2BoPbXMRQjoSru1W1N29K96e5+eYAW7ktLQ9NDU5TObvSs7lMi1jmajgME9VY/4hEQY
 +nruL4MFKtnZReohPQ2RwSrzXlzDPHczaRM0/y5NaYXwXFd3HxY0wOJDXHrsyJW2QeM8a4Kxi1I
 z8armLmKHshF5azN9vSDbN7IKADJPpkcq4+TEJ6ripJjVBuSKDIf4kYRe3bL6glPABGgdiazhC2
 1QXEIQLMvt4R2bgh/LLckcRANaivA0sHG4l+PTF5Xqeeg=
X-Received: by 2002:a05:690c:e1c9:20b0:8b5:6e9:2167 with SMTP id
 00721157ae682-8b7d89cfc02mr4547577b3.40.1797518994293; Thu, 17 Dec 2026
 06:49:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217100032.51736-1-mohamed.mediouni@linaro.org>
In-Reply-To: <20261217100032.51736-1-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:49:41 +0000
X-Gm-Features: Aa3M54qxxHZL-rLQX0wwhJ1Oodubpzt17r5kHTYeO6pWIFqa0A-v9AUgoNbamfo
Message-ID: <CAFEAcA_Vc=GFLtMzkezCJmH3FtaDXDYB=yx5tiOmEnPD2B30tQ@mail.gmail.com>
Subject: Re: [PATCH] target/arm: cpregs-gcs: fix GCSPR_EL3 definition
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112d.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 10:00, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Instead of targeting the EL3 copy of GSPR_ELx, GCSPR_EL3
> targeted the EL2 copy.
>
> This doesn't work when the EL3 monitor uses GCS, resulting
> in corruption of the EL2 state.
>
> Fixes: d8bf176 ("target/arm: Add GCS cpregs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5172
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---

This one already has a fix on list:
https://patchew.org/QEMU/20261214062622.5172-1-q1969730106@gmail.com/

thanks
-- PMM

