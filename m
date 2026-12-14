Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2218606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=th1HCRm5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdBRO-0006fl-Hi; Mon, 14 Dec 2026 14:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdBRM-0006fc-Q8
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 14:10:28 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdBRK-00080L-TF
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 14:10:28 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso34329695e9.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797275425; x=1797880225; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y3dzSI8ZEAUoil9UQg7csfutj5HscFoN2zJrXXC+CKc=;
 b=th1HCRm5ZKoQOAhIjqhCu1+2x6i2F6pCwiE6rHv115M0IeIDe+AD3vru2zrABu/KrZ
 lIV0is0xVR8W7z1nroO9N0O7qxHDiYnivfFzHHWnq4JI68e6/x4AyEQKDbAmC9CyAm2f
 miV3ICE6c1yP2B2cJVTlvSeIdBtJQmdwHeaMIHBHNkAAAyk3nPpHC7SGyq8XJ0daoMJQ
 IrsXtpmy/2HXZigayRkHjVu1Tn0Jf9VcW9/RC8IHDFugaZJxvNBOWTXEKgIsSNmknRsF
 El0lHphKpOSOXaVLebS/pAPvXuP05JKq2ANbtTpW9xgGkVMK1zFLiBmFwDfOvA73Y0XW
 c+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797275425; x=1797880225;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y3dzSI8ZEAUoil9UQg7csfutj5HscFoN2zJrXXC+CKc=;
 b=og/fO4RMT7j9/6orfVUHOst4RxAijuVC+LyhbuA7vcY7tBxsWifla3bEZeiw2qnmCO
 mcQm4zBSDSehy/cz/HYO0/BTXssgkyXVammt/pdPYkC8GLcYXABvKMGKtiU3nwYTsWwF
 crHwXvUwNTpooC7cCGEabWMeHrn0TK8WeB/m14dHocYH876M6kRcjbKB2sNKwWP0tz8v
 4PQp9wVXdpMHZQMJz55fvXolzaChORuoHDix4dp2DyeWnagZjKAJYa9RGvOBXPUmXhyf
 jY1WAkhlnWq0fFRvginAB39ndAh2GO9k/q0mM1VNtBkmLFMA+AHikNFPlLIwrzc4XHVs
 SGvA==
X-Gm-Message-State: APuU4Z8CUDCkZXqEnY8Inf6ksn+A+MArtQbBEenGC9duIMs1MBs195O6
 eRuax+0z0X94Debx1MbAnbE+1EPFIqOoLJuUoNDsqzrQ9km+31vDEPTUjUty7J2ZFuclqOGIXV5
 e4BiC
X-Gm-Gg: AZFdTZdZUUHO1mXGsyGf//amzOEf//zuCp2SCP3Vb4Osa3pRmaP7IL2a1gcAXkDvF1Y
 ohfBai+gpGHReKSNTSAYEgu/yqW522JVWawEjpyViKdIRBFUtrNjlqTtryg81QGVlW+9fkRBzoG
 VlEyuB+MXGYQJj2fU1jielvzwy7B55LMmZ7E00PKgPIEu7Sma5Gm5l1GQwA4Udpl01MqjNA4Tog
 LXcIBdkWTF/HSSpqa6pTq0hgK7DrTvIY2MQYYF6aCZA4+fW1EzMLyE4WIzWtz6nWSGtgOHxVqrb
 qw/qJ3CkQzYQ7E2wgEIbfyERQXqwQk46sMwBz+HoKbzaHqvQ3m+9POTPO/Ygl0uRknsPEgiMPwC
 C12AbbsU7RHnY0nOmrD/Oz4k2NzWY8c/v7ztHzor2rO96/UlAX7g84pEwi2RjD/bsdUKI34XN9f
 7sTgezeyg8hBT/emc+eAQHkYVNPLmfw90ab4RMTxIK5DuSc+xkukPxHqm4c+KhVdDs2MBGQUKxF
 xHW6Qylu93GJfz0TU8sTpUeYi8yftS/t75rYyKn60IiIr2N1X9Nvx1LPkKzDIU+rHRGgQcJFRbQ
 k/yNsCGetsqE6pdllRsFHS4kppUV
X-Received: by 2002:a05:600d:600d:b0:4bd:c5c:7b43 with SMTP id
 5b1f17b1804b1-4bd0c5c7f12mr108925245e9.2.1797275424764; 
 Mon, 14 Dec 2026 11:10:24 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b546fsm18971165e9.12.2026.12.14.11.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:10:23 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id F24B15F92E;
 Mon, 14 Dec 2026 19:10:21 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,  Cleber Rosa <crosa@redhat.com>,  Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>,  John Snow <jsnow@redhat.com>
Subject: Re: [PATCH v5 0/9] AI Agent Skills for QEMU
In-Reply-To: <3e5022c2-d7a5-40fd-be0a-84148641ce8e@oss.qualcomm.com>
 ("Philippe =?utf-8?Q?Mathieu-Daud=C3=A9=22's?= message of "Mon, 14 Dec 2026
 17:15:46 +0100")
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
 <3e5022c2-d7a5-40fd-be0a-84148641ce8e@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 14 Dec 2026 19:10:21 +0000
Message-ID: <87jylbispu.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x331.google.com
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

Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com> writes:

> Hi Alex,
>
> On 14/12/26 16:56, Alex Benn=C3=83=C2=A9e wrote:
>> There have been a fair number of changes since I posted the last
>> version. Firstly I dropped the mail thread skill because the agents
>> are perfectly capable of finding threads without guidance.
>> In fact for a lot of the skills its getting marginal if they help. I
>> have added a bunch of evals to each skill and the results on some of
>> them are attached to the commits and at least for those there are some
>> gains to be made.
>> The skill that sees the most use and has seen the most change in the
>> issue triage helper. I've recently asked it to be better at checking
>> for dupes which has identified a number of related issues during
>> triage. This is especially helpful for confidential issues as the
>> submitter usually can't see anything else. See the revision comments
>> bellow the --- for more details.
>> One other thing that has been asked for is guiding agents to avoid
>> inventing their own test harnesses.
>
> These are your skills tuned to your taste. Skills evolve quickly.
> This might sound an opinionated comment, I don't think they belong
> to the main repository. I'd even remove .agents/skills/qemu-codebase/,
> I don't want to waste my uses context, I'm asking for audit in specific
> files and I know their path.

They shouldn't waste your context unless they are triggered. The whole
point of skills is they are progressively loaded.

> Maybe each one can share their personal
> skills repo so developers can copy/adapt them, but we shouldn't enforce
> that way.
>
>> Alex Benn=C3=A9e (9):
>>    docs/devel: fix the escaping in the llm-usage docs
>>    scripts/expand-macro.py: helper script exploding macros
>>    .agents/skills: add qemu-code-explorer skill
>
> Don't apply to my use cases, not my workflow.
>
>>    .agents/skills: add qemu-build skill
>
> Don't apply to my use cases, not my workflow.
>
>>    .agents/skills: add qemu-testing skill
>
> Don't apply to my use cases, not my workflow.

Does you agent not build and test things? Do you find it's efficient
enough without guidance or does it go around doing things the long way?

>
>>    .agents/skills: add qemu-code-reviewer skill
>
> Don't apply to my use cases, not my workflow.
>
>>    .agents/skills: add qemu-issue-helper skill
>
> Don't apply to my use cases, not my workflow.
>
>>    .agents/skills: add qemu-issue-triage agent skill
>
> Overloading skills with something only 3 persons on Earth
> will use.

That's fair. The triage skill is mainly an exercise in constraining the
agent from doing stuff by hand and doing things like adding additional
labels or being too chatty in the comments.

>
>>    MAINTAINERS: add a section for AI agents
>
> I'm not in favor of this series, sorry.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

