Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A93B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRUBqkZ0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP8v-0001JP-2a; Tue, 01 Dec 2026 09:47:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP8r-0001HF-Ty
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:38 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP8q-0005gn-9c
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:37 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4d07494b0so123748997b3.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:47:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136455; cv=none;
 d=google.com; s=arc-20260327;
 b=ZLuNI+2a7xMw/BT+BTGg5JnEXUybEV4cBNgeEiOP8lzIyYvCSR5HFR68tMJxD6remG
 Z01yryDA92jYdg6Nhs/H8B66pVoQEwVFMsjSse+5OkDz5jC4+SCz2oC4HKk2EEprBia5
 hPX59hq9CU+A6+0sDu+q3uE4OXbV9zCVWoTonL+3TKSkJed11nyMiZ1pNVNCOtOzOXef
 g51y1uHz12FNJPU0rd1Ebu6UcUL9A7jPe+kIfpzwvkUwXAWd2eYoJdMXevrIeazKkYi0
 3OYgQbTwgro8/1GQiZ2qtvqlUjRTdhxP3/bJ5EjMDFAbwjsx3ngciBi728xaBGerI15X
 JGkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nPyD7IV9u7sHRL+flw3EhdNvS2I0N6txaoZQXrWge+c=;
 fh=8apTfz6MKQH589c4b814jLpeqWYeb0HAa3dPU1WgWSE=;
 b=mUuMoN7pVuBAId8/0zlEMgVSGIfFMbOovcZL+lkpocB+ss3vCAzkerjEza4gUPgIJA
 w8hQJoc1CmCCuF631qBprbhjSx35igU88LXctMpBvLx10TyVeA71InIncExEhspdRZIG
 upCymu1WZvWZVskCk53MGOaNWfLTKvndJaMWF7Y+2h+YwqDMtEhjdeyjvXvbc/ctWSCl
 yGDRaHZ5NQi2MBNRvMZKQrgBPDe0fP3Fj/AXhPGAz8Gyz2AHrABnk923NXHcDh+67tt5
 1vZyBMxLG5HZdZJ2tnqWsAJNBPmSMftuaPthL/SIzmcIPPXcmjtlcuGo62aUnh0dT1Vr
 kjMQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136455; x=1796741255; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nPyD7IV9u7sHRL+flw3EhdNvS2I0N6txaoZQXrWge+c=;
 b=oRUBqkZ0d4r2vgaTf4QCrTa1qkzqur8acAXFNlPW17ltfr51z3F0xNMtbRawzCJxRD
 5XgR7Qx3JepfVJ4qr8aKskkmEUxmuPj3nIkHGTwTq80Ed8CejUG5YPCXt8JIU0+Uq5vu
 nhF+qGLFljXuqkFffMt5gJUyWWm67Kq+5dKUgqi49OF00u/eRdxU96G9q//cux10EakU
 8JWY0rO7Ovi0B9Se43HNi2bV3FdWZzB97RbmAX/B8g+wvkb7tX3AsHXWAsVcEMkD3R6g
 Bz2OQTcPJDrENJiBjnqeOkS/6RaBNz8oDmu6JkQ1zYvxCLFCDEoiVG7kiwFT7vXBQejM
 c9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136455; x=1796741255;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nPyD7IV9u7sHRL+flw3EhdNvS2I0N6txaoZQXrWge+c=;
 b=mb50R2LU7Sbc8iVeJ4ZyYQwDP01MzUliaHK2FFxj8PLVC0f65CkOlhs1y+TV8IfTrY
 Bf2IYfLdkiCFHDfy1Fwq6IeCAtGk/qlgoz9veKRYkvtP9GKbGH7Os22/x6Ik6ZWbcX8I
 KRwqfyvHiNIhi8/XO25dZAFN6adDRMQ0aXjVPVr4aNDk2q7YFOUiwmY3hMmIMXFiw2M0
 ygtuTrgfT9g8cVOJPKGE9Nlubo2LAMoj0viZAx/t9nBPUJ6UNO0iBhmO3VxcdFG0G0Yb
 E8FR36LW/DKPcNlE23QjWBtufrgHnCaVKvRicR+e4gWEHgUwtHisLj3kGQbFnvzxOC18
 4xrw==
X-Gm-Message-State: APuU4Z9frVnFS0mqGGsyxrnYbFjK+x5Fx3XQeDFmDG6FKlKPPAdnWXzR
 foWnQ7BRmhPhpKyyZy0iZBCSPNgJLXiyBnRDoK2zRw/wfJNC8L7tTXcXNnNjjz/JEo4zYyCA38k
 q6z0EPAKxlvctGvAILa3huKvzu+ZJLFQ=
X-Gm-Gg: AZFdTZczmHEFj21PQhUdB70HlzjqcKDpT8tbtY3F4K2m3dhItc7jcD0wrn1vw0rKnoD
 cNNm1ctyVXYjQLofuUjfkLckuSY5TFja44LGrJQSu2rv1YTpgIkQJ5HJ5Q1yss9IwSPI9Sh495S
 MySSxya4SOh9/dW9Pe4R5+/i/ESYmj5tqZh5mmRAU48H+dq572QbtpNpyfBRr6BcZfI7C1kjAql
 IJwyipt8Q7Ev9T9EONhW/pCWDQksnOn8NNN05aLjjs5+jyYu+RfnSwBMHFf3Mk8AefC/Df0vXzb
 jkterB4FF3bp3FSn3QY/OxzLwy80uwZ7hkdA8BmCF1mNheIx9JNAVaUgJka6kAslzv+2zXh6AtF
 gv1KK4//vb2ZIbRUNpDQlhtY59t35oaiRyIUguqmrXTsLlwGhip5YK2i52e6Jchnnx2I=
X-Received: by 2002:a05:690e:b89:b0:67e:ad78:a8b with SMTP id
 956f58d0204a3-67ead78149cmr653977d50.22.1796136455095; Tue, 01 Dec 2026
 06:47:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
 <20261130-hw-net-g-new-v1-4-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-4-8dfb4ed69875@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:47:24 +0800
X-Gm-Features: Aa3M54pPuvIo-bAd3C1bxrsEqyIWadSIv2kcleFjH8gFMxq0sZBuqAWS4N-zTQk
Message-ID: <CAEUhbmXzjVfdyy7RcDYY6A5eguY5N=fOhae8O2wW4x9UMBEi6w@mail.gmail.com>
Subject: Re: [PATCH 4/4] hw/net/virtio-net: Use g_new()/g_new0() instead of
 g_malloc()/g_malloc0()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, Jason Wang <jasowangio@gmail.com>,
 Jiri Pirko <jiri@resnulli.us>, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1135.google.com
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

On Mon, Nov 30, 2026 at 4:56=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace g_malloc0(sizeof(*info)) and g_malloc(sizeof(*chain)) with typed
> g_new0() and g_new() allocations.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/net/virtio-net.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

