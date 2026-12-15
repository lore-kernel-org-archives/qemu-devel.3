Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F7A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uJCcpK5u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVXI-00064d-Px; Tue, 15 Dec 2026 11:37:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdVXE-00063x-Mx
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:37:54 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdVXB-0002UF-2x
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:37:51 -0500
DKIM2-Signature: i=1; m=1; t=1797352663; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:YTZHzafDyA9xeCXxHPJqYv0VQkWp
 Ne9rqECh+J96wErHBfguaGGy5YpWxAhFJ/2zwVwznh7KtyWWOFVzpcKkZHv64p4xXhL4lZtbJ8L
 W7HOyYeDw5sESf5FPzbvgB/SeMm8lxKQVOuXNqmuTdUm5aDa/vrnlYhkZmRaJtH/103IGrQRLhh
 EkykcADe1SrotGfwEKQknqwy0FJzGahmj9nQ7h88PuUHnl8+HVF/oAQ9X4iu+iENqg/p9bHErc0
 LfEWJE3deBZ6YFHF5Xs33pJT5i9/Lfwlaim5o0/JLo0nlONfBr8kamb8F5WiWr0GM3KsfsqB0Xr
 bFY9mL4F1FezBw==;
Message-Instance: m=1; h=sha256: Uc03lotQk6oyx2dA5/ic41b97R1yLB89dLnhilK8sE4=:
 SUlZJ7947KezlhWueb7bWs4Wl7Hx075n2kIf1Y4OKPg=, sha512:
 n1k8nskyz0aVXaqFd7zaFFmtQiSMGU43BTuuVQp9huemLnw64QVjOEgRWUB/+9SsKoFXmpdF9Htk57oC9OSanw==:
 Za3ikwPOt+9qu5i9MFRb0yvAr+Db94dE/lOKLVyj0YhtU+et4zFKtaGv38rgVWRBz81jxy1qBUaCaleDtNm7Sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797352663; x=1797957463; i=deller@gmx.de;
 bh=JUAGpKMVJ92NlM3AAMYfAFgbNHV1AcNmZOHwTBCJsf0=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=uJCcpK5uZ1Zmv0PdTCsDmEjBl1gMKfdHtG8TqeCxvz0X7j3aVgcXKsbcBsa0xCGJ
 KXfPieU34OJxHP63foIdF5plRANyORlz2GvZkGdP17EMBqLnYowYMXppnO2cH5KGz
 RAQ5F06+Q5845FZ6qcgylAZ6qbSZGhgNTboRdv7sUqM5zRXklBgCil9gyQgL2IY9u
 9uUQnSibTJgTkywosEI2lKJLYkBuqxd4NzlWlI8K6WtnlrgsSPemcIHxaTnLi2mQw
 D6UKj9BJ1Gj3dXyp0FLt3HF0XWzEGmwcmuMFHukoF7ZohFVij5jc3Kljd+4L2TmNH
 ghHHXdeLVby8X5XIkA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N6bjy-1yTnJI2yfm-0180zd; Tue, 15
 Dec 2026 17:37:42 +0100
Message-ID: <c1cc7688-5784-436d-91d8-9044782ce91c@gmx.de>
Date: Tue, 15 Dec 2026 17:37:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
To: Peter Maydell <peter.maydell@linaro.org>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org,
 Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
 <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:b79/a2M7WolZ8dY7ZWJ59gFgo2ntvpGAfMdFLl9S0dSFqvc+RuU
 M5P+coTjhzlUWgC6D0mdh7TTgwb74gVPySUs2MU2ANKfdbqTinYu7ChptRnOU9CkQOh/gHP
 +4WJuabb7jg2Ncc2FRRWFFOl3vrx1ke05v4nOpeDDaUkK1zTepgfDFrK1zQ8kYKS4EVaX+6
 q8qPMkfCLVIWUyWWxMJ8w==
UI-OutboundReport: notjunk:1;M01:P0:BQp92BVEEuo=;c5q5aXV7BXni+vUTSt8k17+J1J6
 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
 jl6cLMCfXm6sfst
Received-SPF: pass client-ip=212.227.17.20; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 16:59, Peter Maydell wrote:
> On Tue, 15 Dec 2026 at 15:53, Helge Deller <deller@gmx.de> wrote:
>>
>> On 12/15/26 16:04, Peter Maydell wrote:
>>> On Tue, 15 Dec 2026 at 14:58, TAKANO Mitsuhiro <takano32@gmail.com> wr=
ote:
>>>>
>>>> target_time64_t is abi_ullong, so it is 8-byte aligned on every targe=
t.
>>>> The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-b=
it
>>>> longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
>>>> differ by four bytes, so everything after target_ipc_perm -- qnum,
>>>> cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SE=
T
>>>> silently drops msg_qbytes.
>>>>
>>>> Give target_time64_t the alignment of abi_ulong.  Where the long is
>>>> 64-bit nothing changes.
>>>>
>>>> Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big =
endian architectures")
>>>> Cc: qemu-stable@nongnu.org
>>>> AI-used-for: code, tests
>>>> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
>=20
>>>> + */
>>>> +typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALI=
GNMENT)));
>>>
>>> If the kernel handles it as a pair of longs, we probably should too.
>>> Notably, the struct definition in include/uapi/asm-generic/msgbuf.h
>>> defines the struct for the 32-bit target case as
>>>
>>>           unsigned long   msg_stime;      /* last msgsnd time */
>>>           unsigned long   msg_stime_high;
>>>           unsigned long   msg_rtime;      /* last msgrcv time */
>>>           unsigned long   msg_rtime_high;
>>>           unsigned long   msg_ctime;      /* last change time */
>>>           unsigned long   msg_ctime_high;
>>>
>>> and so "treat it like a 64-bit value with funny alignment" is not
>>> correct for big-endian systems, because the high and low halves
>>> are not in the same order.
>> Well, it's not so easy.
>> The comment in include/uapi/asm-generic/msgbuf.h is wrong.
>=20
> But the comment in that header matches the code in that header.

Yes.

> So if the comment is wrong then the code is also wrong (or
> perhaps for some architectures never used).

Big-endian architectures don't use this code, but their own header.
 =20
>> To handle the 64-bit and compat case, the kernel stores even
>> on big endian systems 64-bit time64_t in the native format.
>> There is an whole old mail thread about it, one except is here:
>> https://lists.nongnu.org/archive/html/qemu-devel/2026-08/msg00893.html
>> I think right now, only m68k arch is still broken.
>=20
> Yeah, I vaguely remember that. I think we should:
> (a) find out what the kernel's actual ABI is

The ABI is clear... it has to handle compat case and normal case at once.
And that's what we currently have in qemu.

> (b) get the kernel folks to make their headers actually provide that ABI

it works correct for all architectures, with the exception of m68k.
m68k has the problem, that glibc an kernel disagrees on their implementati=
on.
The m68k people should know that.

> (c) implement QEMU's version of this following that, and using
> the same struct name the kernel does
>=20
> The current situation is very confusing.

I think the biggest problem is, that the kernel comment above needs to go.
I will try to take care of that and get it dropped from the kernel.

The second problem is:
m68k needs to decide how they want to solve it.

Helge

