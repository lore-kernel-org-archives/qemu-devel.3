Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FED2606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsMNkWVm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbtoO-0000WA-OK; Fri, 11 Dec 2026 01:08:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xbtoK-0000Vf-Jr
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:08:52 -0500
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xbtoI-0006jy-Po
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:08:52 -0500
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so873270c88.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 22:08:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796969327; cv=none;
 d=google.com; s=arc-20260327;
 b=OWYSqJA1KRxUZDyDYnaGV94VzfnQdDExXOVRHqjKrFw5p22h9643xIPTy7C/IoOFjp
 H4aEr14mpSjKJDUm+cwGg2PCXp0dymsX7kdPdq3M+OLICjKSExwpN1ZpwyQxvwiDGeTD
 6Z5shuxzEjCzXzJSd1Iw5ajKkFREfguUia0QOkGV4/tYdnciuBnaPSVeWkKwZ4ABFGYu
 lDFM4yNoWgwK4lC0BisTXAJIBix72/drFi4MTOXHxoX9kD/QIvHThonQ7nR9g50j1ZrE
 LFGFpqkZ4PX7IO93s2qDw/UPqzZTcQuZkZxRcQj9E6Z//HxY6ff8Tvf/MIVWBjt40Ua/
 p4tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=z5WULe4WPi5mj3bNThduxJ40nNNfgY3QcmzFtxChH/Y=;
 fh=c3IueYT8Qu4Ofb6yQwBY9M01iJOADFVqQL9oOqNcxdI=;
 b=I7r52yn0LqfVffFxNWEEUoZZNWfQlLjLMrWdI6Nvni8QjMBugmSaONBKGZKgGi0oHY
 Z5KgWcJlyECWVZ8EB88t5fRm2LJmuXJ7o+m21yeiUyDuFo5OijZ0tezSbhfULR1D2qaX
 48k1nCwaGqPy7GH01HLarlY2z20ZApFSxtzET5/jxsvMvktRbI3t7C8GqLyClX6fh7VY
 gnJ+q1BCvp9drS5u5DBXzTkvvfRstW5carxq/d3ymhD7Fv+mAjDhXdnMlhOb0jVzI3ZQ
 YvkA6s4HvPLpIRMJodO+KEd1JLtAg0A4+3bXhr1wtCDhVooGjVbknPD+7H+FUbH5Osu0
 WGmQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796969327; x=1797574127; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z5WULe4WPi5mj3bNThduxJ40nNNfgY3QcmzFtxChH/Y=;
 b=BsMNkWVmZTHZEc7T6Sd3cnL6KAEGcMO9iuT5/bvkmHgMIlmM4hayMtxRX1BGU2l20x
 GptMglhnIpRu5DYHD6o/5XHwUijND3iGCdAxBVWbSJbblk/jYavhqm8Lxw/l/vAIiT1q
 i3HzSTppg1gktNtOYRBuW4ZqDcCosJs5jZF2lUMf7r7+J6fl5XJgjXcP370M40D1SHWF
 9Fdki52zjrrvEloXSGwb4fZapL9SlqXv5IoW2WIOSpQuvA62El+zkIyrjRP35SshcieO
 tLlCV7NpK2sgG6hF+QE+2TQ+SxRRudHu8BRkroaA6VmCvsNdBIXQIgKJ7TORW9skrG3V
 MF8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796969327; x=1797574127;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z5WULe4WPi5mj3bNThduxJ40nNNfgY3QcmzFtxChH/Y=;
 b=PsKZJ38ZQzUbUc7MEgRsxLlclsR3sLZAO0a3QYnG7MPfHli222RMOS8l0MRUX1ScPg
 R+HK12vnqDFAAYG61ygOGSb+A7NvZKr6Df1oCqFEurIjmRUHuW5tGVyIYVF4L3MB6BGH
 8qWJBmyHpkKJq8YsUuQ76RZY/uuOrwen0om9b0yMYcheXcjc9rL7c0En3mNcl9O6m2DH
 TUtDspDWJcOXZLanTaR6cxwf53gWZcYxE598Uzc+jyQhnVZGub+Kw6a9cjZWbW5NXskx
 n/W7jmgnZzbYb/Bk24WAnW24Na4ScId0WMzqSAGVA8dFe78bZLNgnscCI27AURGAn3Vn
 MKGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGhrGlSILl1X2bZ7JQ9IFrW9KdquAjKdX00IXYr0jIP9Vsy7Lbvpcp87UtY91zaVGTAz2WzJlAG3ycL@nongnu.org
X-Gm-Message-State: AB4q+uFxxRz58T4WoW8XgYYum3Zrpa97X8W4AdxiJUPfiwgp2HPnhcvu
 TF9gyXWovst8aYLizO2782EskQdvMnWhP836R5QJiFnZyhkUWgZHoJDdtSIg+zRiTFEn/2NZUA9
 iSQF3+3XDzU05wY1jRlDTo7apaR5lIuM=
X-Gm-Gg: AZFdTZejpTtE8axS8EaEGZJUsWvhL46hZa8NbcdlcnWRmGNpQEBMOaEydiomvQv3K1j
 fcsKKp89dE9d/j2FUIpYXly0mAUvHjcjrJdvcIQWQ+M3S2l9LecDRb7BLaaMQasB4b7Nlla16JX
 cV402LRDOX2/UffQ11Jxe6qryXzbUs3WOeeFcm6ceKeL9SHhmHXYBM9pkn8+2KdNxxYM7Fx816x
 QciRKWkxxnNYi+YJfH1k30Hw6I5jJMTKo8z0eYPTZrkLVKkAQokHQUfNaRtLnYwWkGMj7xYKqic
 HZ9TLyj3rc1eJ+CdXVxuo3QKc9avMrZbM5FYnOtJWmxIOR+34pRg2gByeSUidN/HbvddVKT5stU
 Nn21LDKaymgcFX5DG/wU+bt7SF3W1Q1bhOIBoX6MSS2njO5IJFmkXa8xTg2hhddKOlgPZ28K/0p
 N1sWOkj6UCFjkkkg==
X-Received: by 2002:a05:7300:220d:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-389e35d85c1mr1494747eec.12.1796969327301; Thu, 10 Dec 2026
 22:08:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211050636.209019-1-sw@weilnetz.de>
In-Reply-To: <20261211050636.209019-1-sw@weilnetz.de>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@gmail.com>
Date: Fri, 11 Dec 2026 10:08:34 +0400
X-Gm-Features: Aa3M54rhNEXhvzSeRbwQo4Mu6uS6cT4JKlUir-z6eg1zmKxVmRTU995bXKmoSZc
Message-ID: <CAJ+F1CKLE71tXEMK=xN5b4acGzTaaHFCA6En3SgkeyEowJeHUw@mail.gmail.com>
Subject: Re: [PATCH for-11.2.0] scripts/nsis.py: Update for latest SDL2.dll
To: Stefan Weil <sw@weilnetz.de>
Cc: Richard Henderson <richard.henderson@linaro.org>,
 John Snow <jsnow@redhat.com>, 
 Cleber Rosa <crosa@redhat.com>, qemu-devel@nongnu.org, qemu-trivial@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1233;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dl1-x1233.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 9:09=E2=80=AFAM Stefan Weil via qemu development
<qemu-devel@nongnu.org> wrote:
>
> MSYS2 now uses SDL3.dll. QEMU still uses SDL2.dll which loads SDL3.dll at=
 runtime.
>
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4894
> Signed-off-by: Stefan Weil <sw@weilnetz.de>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>
> This is a last minute fix for 11.2.0. I missed the related issue until to=
day.
>
> QEMU should switch from SDL2 to SDL3, but for now this fixes new builds
> of the installer for Windows.
>
> Regards,
> Stefan W.
>
>  scripts/nsis.py | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/scripts/nsis.py b/scripts/nsis.py
> index 33069f4a86e..7c6e87d71dc 100644
> --- a/scripts/nsis.py
> +++ b/scripts/nsis.py
> @@ -36,6 +36,15 @@ def find_deps(exe_or_dll, search_path, analyzed_deps):
>              continue
>
>          analyzed_deps.add(dep)
> +
> +        # Special case: sdl2-compat loads SDL3.dll at runtime via LoadLi=
brary
> +        # which objdump doesn't detect. We need to explicitly check for =
it.
> +        if dep.upper() =3D=3D "SDL2.DLL":
> +            sdl3_dll =3D os.path.join(search_path, "SDL3.dll")
> +            if os.path.exists(sdl3_dll) and "SDL3.dll" not in analyzed_d=
eps:
> +                analyzed_deps.add("SDL3.dll")
> +                deps.append(sdl3_dll)
> +
>          # locate the dll dependencies recursively
>          analyzed_deps, rdeps =3D find_deps(dll, search_path, analyzed_de=
ps)
>          deps.extend(rdeps)
> --
> 2.47.3
>
>


--=20
Marc-Andr=C3=A9 Lureau

