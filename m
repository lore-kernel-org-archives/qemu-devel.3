Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AAA606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yzFNBc2G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZW0w-0001Ci-JK; Fri, 04 Dec 2026 11:20:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW0k-0001AZ-7w
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:19:51 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW0i-0003L2-AI
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:19:49 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so17533787b3.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:19:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401187; cv=none;
 d=google.com; s=arc-20260327;
 b=W/6KACpWnGxT+GO+ndsJ8tLuV9g/6K29kY8y0kFWpFNzPp6ApZnFiWzZGVyfGBr3n1
 T5M1OIt+T4gtncs2Z5G992VvD/IymxW8u93H0rKe/Vdow/DHBCifuxNRhuNcJTstnYxR
 kj1Qj/TcOkiNREcxUrUEU/LkVHt0uHs8GaZteOU0wKhQ3Tz45FBqAOSPFR5ExmfgfrON
 rS9V106kdQDUY86Cwj+Uen4Qvr1xGg7Ds1hxgYZwj/tFXntMexGv8PFjCHB4xueSnt2J
 HvNKUko9fvLfiIic9qZLx55Li4vePdG/dzYOBmEjPIn5bA1oBBQTbwEmF5VlXKi61uUX
 cVqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=j4qFFaeyTJ/BvKqQzzTzPMu06mSmh+3KZQF/EyQhP6Y=;
 fh=eMDsoceTh+qEKGXg87odlf9TUI1qcdgjK+uqGVUsplE=;
 b=EiOV3HsWUefnn6v9b90pQCgkG3DuNmKGeYa4V/454pQfnWzv06qsZWb10OGyR6HEE5
 7kdKwtuXH/6gjQa6v5tC2hpfHB6TzZLzxJigMe+zJeEmnLLP8rkocnhsVVd2wbPLrEvr
 mrudJkFoSzf6pyKDs3gr0PvXOu6AWKgTTbZOJqm0cCKLHkW0zuh2RuI6WcJN9ToX2wJg
 KV73wvfVnWxx0zsvOs3ldsbeDPYEURoOlqh0//M4dgfoq30BpuwBot4GkzqL4PIdVd6b
 ztSZiORqIB9/bajBSZU3t1Syfh6OF6GM2j4uw6PWRVWGL8BVsCNRl8ofhSvEVXPX/3j8
 NWYA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796401187; x=1797005987; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j4qFFaeyTJ/BvKqQzzTzPMu06mSmh+3KZQF/EyQhP6Y=;
 b=yzFNBc2GpgN1tH6jceUeQD/VpKr2NjkM58i2fy+LgAdALeEFWfs+P52slSS6PW1osN
 R30/5p83wlTdrfTzyTwwZBNUv/quTILfEEyMWBdcJORky80SuL6Da1LEeODv/g5XSLf1
 UTggvuynwlNdGG5jnXq8ULfmtPlcNUj777B98PGDwtMTi5l+wqWIVMccwg88du7JnKNC
 bGguj5UZ/+pMsEpkOFbFnPYKgk6qN6ezfMHymD5Cd+G2j0osXnf05aIL0zicPnTsMLmF
 lsXJieAYk02uHqcK7z05tSqQ15b95dL24YHGEIqVcYbaz8Qi8yLmuwltNl0JEzYl3LO7
 237w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401187; x=1797005987;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j4qFFaeyTJ/BvKqQzzTzPMu06mSmh+3KZQF/EyQhP6Y=;
 b=OC04V2YHHieEJqr2ZFoYCI7qjmdAviNkRPnpUbIWVZ5iE7r7HhirmAKMK3bGG1v76G
 kZOf/hLft/5V5roMiNLnwbdEUSkkeFvO9sxQU801W417pLDnbIpZ4jsA7p3LJFKM5qIm
 XdtUOq95D/i/OzFjs0tjQGzZgDm0khu1jlAfAXeJkaDnIL5qVoi/QvFZax7UalLwZ1Sp
 JiQj70twmKi3RRpoRpGg7AAgcbKOG1eFuoM23IHIPWE+oUdyxoCPCE8BLXkpE8hJ2Oae
 TF/iXVd34/jOfcuvwsX+lM3i5PLiM3Gv2Wzzza1Ww+ujSv6sWodkQXBehCUiaaV48nva
 jaZQ==
X-Gm-Message-State: AB4q+uGwG+y1fW8Laeym2LfkezxLOqCcWLl7vMlyWleer4Kf6p76JW2r
 c1MacR7nACJ79FBJ3ofCzitVik3rIU/er22TpNobSXam6mQlYfpKuY7dljISm3H5guJQKsmJDdW
 X4TUJwN2mVMjQ2CImD+6HIQ1ULp0g1oA07t+Z3mF/Wg==
X-Gm-Gg: AZFdTZfT5nub1lAwxTI41C5MnPhCbQWKL/aU4wbR/V6owpBLGJemtZIbAjJKxHgBIHK
 kBKYEE5D/MYR1SJzIfIA5cbzqofm+xgjrWtOrRPPpKk6OYhHsWg9R7jb+2fXMk3Rq3cIgu/uVn/
 YJYpjoslyy/3P53x8DOp8cCFDgtuyWj1UD3B0emUR6oJrdt1Fm3FZ1BLRBVcrnLTKwhsC1I6+be
 PWd8rkp6/HA2PasYezzGhY3YhkgcyzyN+bDgeLgpauHD6ek3iGVbGxOkoybKW7JxHcaJcQkbALC
 IvKjHWEEcWs533v8a4Tn23+Rcn5NsVpfd/LopmyifdJxeyH8oTWrQp0136otKfWjxyMO2/HCteu
 hvlvw6vjITnqQvYFJopbuhmhhkP58NUVOVXBan7Rud8WfaZBbXgJxz6ZRme4xKwH8x5cYxY9cc1
 c+uEjLAFRcuZhgGpvT0zJO
X-Received: by 2002:a05:690c:fd0:b0:8b5:2a0:606e with SMTP id
 00721157ae682-8b5f5d4510emr30926147b3.18.1796401186867; Fri, 04 Dec 2026
 08:19:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203072251.54207-1-philmd@oss.qualcomm.com>
 <20261203072251.54207-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261203072251.54207-2-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:19:35 +0000
X-Gm-Features: Aa3M54oURg3eLjQvPYpz_RC3ovN3pUHSId7Rw9skhZIn47mXC3Bntwadm0Cp3rc
Message-ID: <CAFEAcA-aQBWk-geMDqpQMX4TmGfSbSrmEH1+knEGBo4BP+ySJg@mail.gmail.com>
Subject: Re: [PATCH RISU v2 1/2] configure: Prefer cc over gcc when no
 compiler is set
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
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

On Thu, 3 Dec 2026 at 07:24, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Use the system compiler (cc) when neither CC nor CROSS_PREFIX
> is set, instead of gcc. OpenBSD has no gcc. Builds with CC or
> CROSS_PREFIX set are unchanged.
>
> Suggested-by: Richard Henderson <richard.henderson@linaro.org>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>

Applied to risu, thanks.

-- PMM

