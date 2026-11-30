Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD81D606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BcJqs2Py
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4l8-0004QX-L6; Mon, 30 Nov 2026 12:01:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4kn-0004Jn-Su
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:01:35 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4km-0006L2-5x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:01:25 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso99081765e9.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796058082; x=1796662882; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wre6l/M4UrWD86l03DoWKpq1IvmJZaehjO4P2MknlD0=;
 b=BcJqs2PyUhc6CM/Yx3bOfewYUU3NnG37YRqe7OOuihY4pFLkxouDnxwvmsT0BhdGbM
 XHq0Ubj3VNGcdId3V+zfvc/Y7yYsl27F9K9ruKjWI5PAxOUkDak0rILGfP2XSv5aS+T8
 4oKlgjtAQQq8mkm8LpVpI57cb07vsubvPE6ORviUXEEd8YkpAXZ9grymV+darFkjZ9pe
 oWg+gvYrkB0lExOuI8eCVmM6nXqtAtYYGH4Z+oQO8akUtekNx8ldS8rkfziuBtmWc+T3
 kObHXtQ3123eR9PFj57BrZA90kdkpKM5n9a4g6brOPOqciHBHG5EmbXsmi6NT6+mq0jH
 isaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058082; x=1796662882;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wre6l/M4UrWD86l03DoWKpq1IvmJZaehjO4P2MknlD0=;
 b=rm70jHkDIUipMfrTgeYplCH1YYJwR36uOaK4Rtsn2egdEsMCf1981/DFYhn3n1BLoa
 v93aDLMF4/FJqYMiJ9G+Ef4sFUV0KeghQJQxlon5l6As3rje/DAq6TraBAKFVpb5hvdh
 riJMBkdZcA0EEruGU+B1df8BSiARBA707iftEGyd6GhcMolzxcfy/ZJ4BcVUPWUBDHn6
 Zm9ii5Kg/CeqsjtY+WueKCInA3ewLPvoTLPwNEQmB99LKtTKCYzhGIROzSMvpB4BqnPv
 v10zyceQtnf3EvmhEnhASysHH3y6Ouq1Rly0zROpaY7yaB8g5XNWw40mHeaMLDywf+yr
 Qnaw==
X-Gm-Message-State: APuU4Z/VFgBz4fRzFJ0DtugwV8nZgUcOOkzIIXh/MqWoH4rLEYdr/hsI
 w1elXhmmZYWvc04/5+qmaMbk1UtPHL5tQoStASsJ6VLpb1EvZTueXhn3H+8ET8CzAUuj98+KTlL
 JLTHe
X-Gm-Gg: AZFdTZfP+3+KYCHkEWXfPm7Mki8ho05dNq0R8LkU59Xdf+7bjvhoyR0F8PWkw2dBuTQ
 oRC4LULIASCvzSGfrVtDk1dpHVPpKli3T9XTJvs0zPmDy1mEaYywkwzUEfKhFAv5u/PrimWZMW5
 bjR/z4GZUvba5yKRYBKa9wh0QsD9/QSyQ92QmSehBKgsQ18sidxilcMVrQZDrRIGgRmMdjrwSUT
 7qDkARED2F5raq5O3SNGmNR8yd2ZE4Ik1dtOXweR6YGTrgPr6tkWTWIRhUrqpegYDyvzeP5sUOe
 q1SzXE7yHr09ZkXKMktCcP5ln8naxnx/bBWd8Bzo+3tN65GVYaeap9liLNzAf2El/aYP9Z926OK
 2TC3VwpmGnExJFhIPXREOuZWV/w9eaztgFrOOpDMPic+jP5zNNlQk+tAdJ7MZNMMOadlYz8TqYT
 2KHAljJhnSLKKG6TA0WlelCuhpdFdm5DOYrP9/qybAyiufXrEFLJ8r5GuFLrTxURTONXODE2TGO
 lfFN9/tm6OVe/8S1J7ivEppvtaQjzwKx+HCkUPAW9RzAH7Ei37Ck98WL68INzvj8aVE1h2+SqM9
 qBzipQ8NFG3kXqfwnbXPZp2Wg7C1jImAfe0h0n0yUl9tyYYOTQ==
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id
 5b1f17b1804b1-4bb8880cf84mr692123785e9.16.1796058081061; 
 Mon, 30 Nov 2026 09:01:21 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm373200275e9.3.2026.11.30.09.01.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:01:20 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EC5CA5F819;
 Mon, 30 Nov 2026 17:01:18 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,  marco.liebel@oss.qualcomm.com,
 brian.cain@oss.qualcomm.com,  Justin Sapp <jsapp@qti.qualcomm.com>
Subject: Re: [PATCH v2] gdbstub: reset supported features on Supported request
In-Reply-To: <e8a77bc9-d012-4aea-90c6-cebc00877188@oss.qualcomm.com> (Pierrick
 Bouvier's message of "Mon, 30 Nov 2026 05:32:11 -0800")
References: <20261105075346.52926-1-pierrick.bouvier@oss.qualcomm.com>
 <e8a77bc9-d012-4aea-90c6-cebc00877188@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 17:01:18 +0000
Message-ID: <87o6b645k1.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:

> On 11/4/2026 11:53 PM, Pierrick Bouvier wrote:
>> From: Justin Sapp <jsapp@qti.qualcomm.com>
>>=20
>> https://sourceware.org/gdb/current/onlinedocs/gdb.html/General-Query-Pac=
kets.html#qSupported
>> ```
>> Whenever the stub receives a =E2=80=98qSupported=E2=80=99 request, the s=
upplied set
>> of GDB features should override any previous request. This allows GDB to
>> put the stub in a known state, even if the stub had previously been
>> communicating with a different version of GDB.
>> ```
>>=20
>> We exposed this by connecting to gdbstub using a gdb client first, and
>> then WinDbg (EXDI) for windows kernel debugging. Since they both
>> differ in their multiprocess support, this was confusing EXDI.
>>=20
>> While we are here, fix the same for fork_events in user mode.
>> Simplify control flow to always call gdb_handle_query_supported_user.
>>=20
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>  gdbstub/gdbstub.c | 15 +++++++--------
>>  gdbstub/user.c    |  4 +---
>>  2 files changed, 8 insertions(+), 11 deletions(-)
>>=20
>
> This was merged into master
> (9cda597a1a3903d090e8e55e23f5b8a859da88ab).

Given we where in freeze I was waiting for the tree to re-open before
pulling as this is clearly not a bugfix. Please don't go around the
normal maintainer trees next time.

Also check your tooling because it should be using Message-ID: instead
of Link: to reference the pulled thread.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

