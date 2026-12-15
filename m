Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A37606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5HVc3DG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbsE-0003Wb-2B; Tue, 15 Dec 2026 18:23:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbsA-0003Uz-P1
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:23:54 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbs8-0002dr-W0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:23:54 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-3b03082c3d9so14669641fa.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797377031; cv=none;
 d=google.com; s=arc-20260327;
 b=KTF9Lvn1v4mg4S5wuJ3smsgdX2H0dvpazFF8Mghu99BeyLb2HhAH2njScH0o88mL46
 dmskBLeL4z2KEedKCmnzTRh1upnwiY43IIHgtSP/Fkt0Xp7WMFJldE4JvYoqBjwZv6/d
 +ITFDjQJFqSyUH7uERwu1a9GPTdC7Y0dotbWk230tXiJLmNXzGZ/seFaDQN8gidCRxkV
 oy5QaLQUruG12m5gkv/1oc0AJK86bpJwsLLkMY+N9NCRy3Ezp790hXda/cmVUUu/QtKC
 ugwAejOKZ4kKMG7NP9Twn/RD1QYqCX9iY81cdmjYuppuN70dYxN0OyGkdmOLg3gVsNdQ
 2GOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kH7QHKwp2DI00l7YyKnP5scQfGzIgm4tuLHMqt/s1nA=;
 fh=6z+fCuacgD7JrJfL24QhiP8ENTP+sDDbRUu26huf+/k=;
 b=f2FwKbrnRwqLOfI1njySjqyU47uV5eths3zw6YVZFstcD21jacOmMBV4RIJfRC4hIm
 237/gX/CYdgL2/5BAn0pNpoc8lfKPcgtWpcZzVGgMlNt0Cs+ClKnw4H98IXbZCF1dQXF
 NjSwq60S+qgK+K/xxyh8qtJtabycEcLtXO1iMjQcSBXEBwqdh0kzAB91eFNZFaO4j1xB
 njXAkNhEVHhqz+0r+gRjNtaCfvwCkPBwgmjaexk46gA4Q6oUcPStplOhADXooZ3tf1la
 Q/cVE4hfmTnUbJGCb6gm8Vc0sYpJr5+1++26pfBvlSO/QWWdOqua9+hmTBJ90upyoCUd
 9Yxg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797377031; x=1797981831; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kH7QHKwp2DI00l7YyKnP5scQfGzIgm4tuLHMqt/s1nA=;
 b=O5HVc3DGFQaYWX2Z4dd0Fq0bXxbrzJbOzN1Z9vBq09mTJqfWK3U4uVj1vXG0BTQjsd
 qRdDbMOUeuGQT/Xp+AkYQWaGnP9Jp8ldyCVsWOgY953NuQNwhWHmL8pmcqkRtjRcmD/J
 HURTAZHDwnGmrO0pI1xaRjMAqK4kdglkYAcNbFJicznweWUTizek7dSEBaMNXVYC5e2k
 hhcRtQ9A279veELxGKUrD6ctGXeufPyGyfX95ltrCBpsWujzijdgjRzSMef2S0zZNvd5
 qmyHB+XW/uf1uIGNIAKSpn/gMHZdWAkavPHgJlpcKpQFNB2PJTU2g61SC7BKwJdU/pqV
 NWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797377031; x=1797981831;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kH7QHKwp2DI00l7YyKnP5scQfGzIgm4tuLHMqt/s1nA=;
 b=cIUY3aLHl/NlqZtZNx/Bup8MwAyEavAbvFpt/+UgRKUvNkJmFoALvJ98wAL6z00NEp
 5Nfa2nTslNPwPBzd2Axq/31L5GPm692M8miDIRdyoBk7DcBTVFXWM0QzujyXTIeZWMWb
 qaogRa2NcI8NutkSpA1lU9j5QxH7eJkf+BTTGbAUnl02lN+q27InkBpw/xNLKAWPNbj8
 9yQ+BhDFkjR4euptVFSolKY0fFpYwOMlsahup8sne9Y2/lykES5tNNMt6GPFa5Ju7RcM
 iUJC/547TBHA/WlNyi1hktY9dKNdS6w8NVXabI5dqFpmLwWn6Ar+P7zKlrnuf0D8Ivkl
 1isg==
X-Gm-Message-State: AB4q+uFu34CS3QPnjn24xWFoAy+5YnNQjcxMelNEbPvgwmAkVSLiE1by
 wQwEsbtV/a/XqwSpxyo44JjbTwl9MQNXhtASVOMmpFe6GUByzqbTMr7k6xNZSr5sSdWYYw4uG1C
 bU4GOmXeNjDUsgjAhP+p+kK18E4gVI88=
X-Gm-Gg: AZFdTZduoPW/9cCZ/FzG8SSvTURz/jE6k0MZOy0pyTU3UpMolGjvWIKlqPQo/95Qh8y
 AeHTPLS3WsBxkMSMAZMuv8H7Qo7VWQ4Pz1FjdwsRP8SofnOEefRIkbBZZ1L+jxrGqVX3a/cBIY+
 L/9Ov7x4K9YReTqwnrZvaje2YomJaQKCPbU1g3DtL9ELti8lKUCIiUpj1+TH8khdA/3bJxaaEx5
 IOFkBlcBSLqnvVGKNTsgXgQJeZ5CUhk2xdB0KDelDF/CzwziA4rzCB9xyzoLJpnXZ8RiCXq8j2q
 nT/d2uh6yVqf9amHorux71exrIGbgkVbV98jDwm0h2DL0WXxzuQxLUIbCG/sJrYdZAXsTL9U8lc
 huEZZ1AKXJE00DhCAPUG6HFviBbwAK/6iheA3mhkdLkqjRm6FZK78o60jxx6caIeT4TxlYyy2rk
 bvw2Lh0Dottk5SoHHQg55bfXqLPSNkDlct5LdOpDgqP3JlIVhUzWiTHrUYZi5NS63F8ocdbCEzG
 YdefkUMPNwGMRhSUATY2rolGu/oIklsxw==
X-Received: by 2002:a05:651c:158b:b0:3ac:429f:6d99 with SMTP id
 38308e7fff4ca-3b9c65ef67fmr3217411fa.2.1797377030560; Tue, 15 Dec 2026
 15:23:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-5-01a5c85b22b9@gmail.com>
 <a9d02e41-a3fe-48a8-a495-26a042db3fbe@linaro.org>
In-Reply-To: <a9d02e41-a3fe-48a8-a495-26a042db3fbe@linaro.org>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:23:38 -0500
X-Gm-Features: Aa3M54qk1FRUTeFhm4yp6V-BJjaA5iq580rzJq5YAT4iAGaGXSD00P4ZunKS9uI
Message-ID: <CAEdQ38GTrvfvyfa6ee-KAJhQ1YmhV=u9hStPYgm6vBXQnfzh=w@mail.gmail.com>
Subject: Re: [PATCH v6 5/9] target/alpha: Determine tininess from the
 delivered result
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Helge Deller <deller@gmx.de>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=mattst88@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 6:18=E2=80=AFAM Richard Henderson
<richard.henderson@linaro.org> wrote:
> Why not model what the kernel does?
> Isn't that as easy as setting "after rounding" here?

Not quite. The kernel only sees an insn that traps. With normal
operands, the hardware traps on underflow only if the delivered result
is tiny, so the cases where after rounding and after formatting
disagree never reach the kernel. Linux raises no underflow for the
divide in the commit message, and setting after rounding here would
undo the fix in linux-user.

A denormal operand always traps unless DNZ is set, so that is where
the kernel's tininess applies. v7 11/11 switches to after rounding for
a multiply, divide or CVTTS with a denormal operand:

https://lore.kernel.org/qemu-devel/20261215-alpha-fpcr-status-s-v7-0-9724d5=
f78f6c@gmail.com

It is the last patch, so the rest of the series does not depend on it.

