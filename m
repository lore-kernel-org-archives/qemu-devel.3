Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8663606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1SVRsaq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4mz-0005RO-AO; Mon, 30 Nov 2026 12:03:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4lp-0004oi-Du
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:02:40 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4ll-0001sY-Jl
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:02:27 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so7312994f8f.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796058144; x=1796662944; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rwL5ZYpP8sBQo3xft7PD+POtBvQsG4Beb9CHeIO7EyQ=;
 b=W1SVRsaqgNt/joTIGgBCHXDmirNCdfE0NYJDKBWpjioCVX2vkyqnGvy/oPVl2O/W/+
 a3FyOUKWwSnXK8QdZkF9ipRkOsGDLtGLocdLw9tsqyzusUitzA2giEoM5rX6km9kkx5t
 Ki5u/cY2Y5fBX9nYsAxQMV9Bx/w7T8eJgUrFCqC7PWlWGNKNbWInrQLaXOgKfkfj45Gr
 UNucaa/G24vT8MOCZrlg+t5wjww+ABt1UHzxxnqikvIl/8V1oiq+HuGeKPv4tFGtHMva
 tcv9UHDbCD9b7ZKN56YeedhjSMgTPWu1XVJo+X/3ZV60flnqGTb8Vb9EZpOKwew1sTQn
 8MlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058144; x=1796662944;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rwL5ZYpP8sBQo3xft7PD+POtBvQsG4Beb9CHeIO7EyQ=;
 b=SRpTkgwxNLR5V3KBJ8OzqXujFcz9D/5uYFtGMwIQSF/8nCK0M9CIJxwbKs3pbiKnHW
 rRQAcv3KNwapISWxgBhTafbwobFMODxK39Mgc4Ja/ATH8pCBlXUhcrqhqULEo8gs1aXr
 yXxMAJruaQNKMjG5GLCmPOs1SNu4tpxvIsvYVYwAfic0OoCiaKQ+zmVrTl99BhEzb5qD
 22e5PrUVcxM1SqhvGo8H/aqAbeTqsTRtoL19SB4Td/TANLSwDdHdryCnwSORZiq40+67
 hjEmBnABcSh/kZMjRbrdnLNN4AGUhVpxTB9vaYYDxROCrnr74hJUkPZsrcMzUk7urfkH
 pdbQ==
X-Gm-Message-State: APuU4Z/1ewoe1qWg7VYotGF/fn4VwXjW4d2gc6BmBZyaJbAS/nbkLNBT
 j948+NiWO8QzwfO95XtIGXh8VJ5XDi/f04c6qsgd2KD5QN5Hwdz5a/R/ISrx5HRI9LM=
X-Gm-Gg: AZFdTZd3CNtvX8qa/4mo3idR/oXkDIHz3tbPtvm2dMfsvIFaYmyfe3mWZif5DhlX3Eh
 ALf1u4Qkcw66QEe4heQklZqMJzwyd7rbkLd+vc8/Y6iFkAIRlgXHWfhPSKBwJLBDsZgn2Sl9ck1
 DLvQFBYG1KOd+7r3n0aczcYKBEJ86/5N7fyet/f+knS2yN8Y271k7zB4tNZWcYxztRYbmLz2Yrg
 8VZFQJO3UsstqIWeKWu6z5hBnbzf2J20L67Bbd/Om8NFjLrowkuNpVnnT/SC/UTTYA1S7gsYt2J
 Zj/JNDAivJZlk4VQ4u7g4KtN6pKRCR4pGHTIkxBnIzAhZEfJzzjYSNFh6yaCmT2xVHruiWGYlNc
 tHCVrfErIv+g03GNYYvXQ23fcNvUhZ5gKRfpvIdGklnNWvgObUQpDitxS+CozlKTzDcQoA25B2n
 xD7UznWiwK0jtJHlMuuBiMiam2Rhx6pQ4qwgSrB8oo4/f4wpfp4Ox2e6kESmEo8bunTSymhxFJf
 YEKZ85BcwjGRoAu8vl5MJY8PaQaMvIek9DZK8zw1YHu1bR1PihXBMn1SUIWRJjOAghm07XSDSkb
 4E0pqwkrAQnpSWrqebqnraYmGBvR
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9379 with SMTP id
 ffacd0b85a97d-4c464b0954bmr10447808f8f.57.1796058143569; 
 Mon, 30 Nov 2026 09:02:23 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm75421551f8f.24.2026.11.30.09.02.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:02:22 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 7E4125F819;
 Mon, 30 Nov 2026 17:02:20 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,  peter.maydell@linaro.org,
 richard.henderson@linaro.org,  pbonzini@redhat.com,  stefanha@redhat.com
Subject: Re: [PULL 0/3] Fixes for 11.2: docker + plugins + gdbstub
In-Reply-To: <e4f08428-6955-4ba7-8289-af78646e1faa@oss.qualcomm.com> (Pierrick
 Bouvier's message of "Fri, 27 Nov 2026 09:03:30 -0800")
References: <20261127165953.51257-1-pierrick.bouvier@oss.qualcomm.com>
 <e4f08428-6955-4ba7-8289-af78646e1faa@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 17:02:20 +0000
Message-ID: <87ik1e45ib.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42b.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:

> On 11/27/2026 8:59 AM, Pierrick Bouvier wrote:
>> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a4=
07c:
>>=20
>>   Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
>>=20
>> are available in the Git repository at:
>>=20
>>   https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/fixes_11.2-20261127
>>=20
>> for you to fetch changes up to ff4c3cf7ca6afd7f3da1a011be304f897d2d5fab:
>>=20
>>   gdbstub: reset supported features on Supported request (2026-11-27 16:=
58:43 +0000)
>>=20
>> ----------------------------------------------------------------
>> Changes:
>> - [PATCH] tests/lcitool: Switch to a newer version of netmap and check (=
Thomas Huth <thuth@redhat.com>)
>>   Link: https://lore.kernel.org/qemu-devel/20261106063103.21061-1-thuth@=
redhat.com
>> - [PATCH] contrib/plugins/uftrace_symbols.py: ignore warning reported (P=
ierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>>   Link: https://lore.kernel.org/qemu-devel/20261118021020.1253822-1-pier=
rick.bouvier@oss.qualcomm.com
>> - [PATCH v2] gdbstub: reset supported features on Supported request (Pie=
rrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>>   Link: https://lore.kernel.org/qemu-devel/20261105075346.52926-1-pierri=
ck.bouvier@oss.qualcomm.com
>>=20
>> ----------------------------------------------------------------
>> Justin Sapp (1):
>>       gdbstub: reset supported features on Supported request
>>=20
>> Pierrick Bouvier (1):
>>       contrib/plugins/uftrace_symbols.py: ignore warning reported by llv=
m-addr2line
>>=20
>> Thomas Huth (1):
>>       tests/lcitool: Switch to a newer version of netmap and check it ou=
t faster
>>=20
>>  contrib/plugins/uftrace_symbols.py     |  3 ++-
>>  gdbstub/gdbstub.c                      | 15 +++++++--------
>>  gdbstub/user.c                         |  4 +---
>>  tests/docker/dockerfiles/debian.docker |  4 ++--
>>  tests/lcitool/refresh                  |  4 ++--
>>  5 files changed, 14 insertions(+), 16 deletions(-)
>
> Disclaimer: This PR contains one patch for gdbstub, for which I'm not an
> official maintainer.
>
> Despite multiple pings on v2, I could not get any answer from Alex, so
> sending this now directly, as the fix was tested and reviewed.
> He reviewed the v1, and v2 was a small fix on top.

Because it's not a bug fix so has to wait until after the tree is
re-opened. Please don't bypass the normal tree next time.

>
> Regards,
> Pierrick

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

