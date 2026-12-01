Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACF8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/QOxtlZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNf3-0000fs-DD; Tue, 01 Dec 2026 08:12:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNet-0000YF-7N
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:35 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNer-0003ta-SB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:12:34 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13054162d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130753; cv=none;
 d=google.com; s=arc-20260327;
 b=E28Zmvw9na9jhRmbaxI3m1wePYgZ78io8BbgXMTzgEpoCLWlkWuw8I18jGs01PU3Kw
 sN5NWist981kis4/eYP0BZSJ9A/+YuicaH6BrRzQl2kX3yZkUWw7nTk+4Ng3xpGxDp5Q
 Q430RbaiVEy1xRAn1yjEkxkxnwJUp7bmO563UrZvAwKhDUn0ozY1zlifSUl3hDekZhKL
 rmLSO6E+DWfSSPj3ocKdkpZ5VTegc5jhRJcT34/WQJ1SiTuo5zTs/DufIc2n9wEYe1kL
 IPuUIG3qZlV2yeRcWvoNQIL+LS0eYtduFVmLbNAjK/56aQmbwyY11Ns2QAuZAiVzWYGW
 PgJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=OK2DRH62pUnxyzvfJYPr0GpXJwr0d3FH5flkODiveMoymttSkNcdHy0fP0fiyGatqm
 EoAsG+/P/no17ZGmEP26Vg2bYOz2mcqfamuW3VgVKz7CBC6YbyaF4uksnK51UCF7htMn
 wFspdVst3+nsdxWghLf6R8Z/WEASoo2uMvNEi+pQjGGI7V/P2aWIHsU+o+it7muntFJ5
 BBMSCBkHDlybbXCgxfJFOnzzFR8wEbuzoeiSuFBQkCNeHQtOtXTBvifko3FtLpXohr7K
 4orRT7F/5rbAZKZ/OLXre7Do/Zx11o9VULtwvwHFHUHx4BLbfKdyJ4W8znT0mdXgRMnz
 ZAeQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130753; x=1796735553; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 b=y/QOxtlZ43MCwSB0o2dsHZSRhjXBw8hqAVKKjXJIPdOjITo1/AyZ2tZ8Bu0ZToTYaI
 /Pp4RkfzCcZsuJTexTxk/3SiizWSTEI24/Kc16pj4FDjw898lwQOsPN9IrBoHS7zTOob
 Bsarh1MDOXbDyCqduOU9FHYfW+KdzCqSiGTztEm80GV19cfQeIJsd/okAOE/FIZetJdx
 jfcKiiv+Q+GL3lk80Ag+8KHXIrHwG45zlZK4wjeQfa2FL0gqQvs+S7Ytzyaf8o+FdqTb
 zGXmnzSa/phVzmdvaE9pPVo6RFwQuIAiEnwKmS5SMe7Pr4LpsBheb3cYnKVwQ7U+xKOg
 iobQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130753; x=1796735553;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 b=S5UQSy+fLXbQS6g7sZlgt3diwLHPzOLX23JiaO+t12Hsixm06dDX/VwwQJHtqINQqW
 aO4mA5fQVpAFlIcQq+DIkWJ7dnrahJtW7+F3wZa3d/82gdlAyill09NGPQPT7EWmPjMl
 vsWPc7IPCeQMcM+VxEWHYx+ghxCsgn7Rl+q0e1ZvCQIR+c6nIqHVbu96HuWABOHIaZWz
 WgIlRChUQFmmQer0mjZfFK9BojFlKkEG1CUSQVq6bnGOx5VkJd51YHbdmis/mxoEEFma
 t7cW/5TM9geEd5ziiYBdcB5+9b9WhhWqHxLlV2YsgTGx/8B+pR5sqzyihK2gv9hE3d6T
 kWdA==
X-Gm-Message-State: APuU4Z/sPoCXCKwv1be+VWpP6c5UMQ/C3Pn9LPc24RK+w7HTt9/fd0+H
 bN0ot6pziGs33cDyd+5xjmB92lSjjoPH9HdI1+PylsLy6u/B6BiYqlN6JaJcfvNfdhLkY5DuiWi
 gII4XAyZ8eOXpfKILcxgjVyWQ1lDJ0As=
X-Gm-Gg: AZFdTZeECjgO+l//qxFJeE1qqM50Rz+invcrjSUSnTwYaVO4Bp01A4I4/ZKn+Qv9RaQ
 LIphcugWe77JTHYFqXnto3ZklJFR346R41NCMDA9qxHSda3d70JTUeyHwVCtFqX4xeAtSLJJ4l7
 pd098yiwUGZhNJWS2mC7erFZNH7uJf4rSP7uFuv3QP5tjVPVRyBWuGENwnEE2pbJv9gtId1fKvC
 CnvlojBNIq/1cQzfBy1kCsEv6oEefpUixlK+5EARVu+Q3cm1eaUCmGIvZb6+fhHQVJ5c7aZ+h+D
 7SwneBb45mZz9g49wNaQiw5KWr5hqWO+Ssao5Ub+NCpaTHwf2gqNMAhaCMTiqPmc2HF/RfaeIyn
 rDuczkecsTVmeRuYobhk0a7kC3H298rhBnHIafN7mlhcDFEIOz3PA6kRmxer6yk9Il9U=
X-Received: by 2002:a05:690e:e8e:b0:67d:ab75:a924 with SMTP id
 956f58d0204a3-67df43fbb1cmr15293456d50.45.1796130752589; Tue, 01 Dec 2026
 05:12:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:22 +0800
X-Gm-Features: Aa3M54o-DhOlzGj1aLaTfoHhDmLrPqlYwQlIMj-mYPyodVrV7VNgV3xpFboG8S8
Message-ID: <CAEUhbmUid+RTRkTMUPYjNf1eA03d71MDP0fiF9SPanHvtoYzaw@mail.gmail.com>
Subject: Re: [PATCH 4/7] hw/i2c/microbit_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> microbit_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/microbit_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

