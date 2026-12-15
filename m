Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA17606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=A6uhQocC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUq0-0007RU-Ip; Tue, 15 Dec 2026 10:53:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdUpw-0007PT-Sq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:53:10 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdUpt-0002qs-3n
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:53:08 -0500
DKIM2-Signature: i=1; m=1; t=1797349981; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:tHRlWUZDt21OEo2TIesE04Q8t0i3
 aEYZSOkEDnB4z1Vqfwp9x97gJ4yuiPgmarnGWIBKPYOc/kE2C9Ru5RgkpR6jvfqAzAC/T3oigvy
 ty5H8BxST8SbPySI/k6iEz2/fM7wZ4nZZ0fl338akMZbD/P0YILuJsLHFbdL/UWLKDdzeq6fPZa
 2mI0kUY6xW4C/bn3IUTlzpEUtY7D0fBkXNlrhnUMLC9eFvQDA1/iRMpSnl/4m/IVCDQrKAa8j30
 w1TvnnipCsn0K5zaJhHE2/WhysYqkZs10LYdtPh46viteV5WABlE5WLoO+KdxxRSjZKnIGNyTaV
 Y4SsKQ2r5eiZhA==;
Message-Instance: m=1; h=sha256: 4VW5Z1z70+MJvgvIXXbsP3X9T5KPVDtJazecriJFte8=:
 8g1hVjaDgZAMBC40/oCsiAzizmpOfTTndyzKPAwO8dQ=, sha512:
 SmZGIQwsYOX9D8telryByAO4VarvhflJItelzRuOjqoZa4MqawqoN9bdR4F0SmA126AymeAEYmt1Xr0eEO1s7A==:
 IU+mR9E1VIrbDwVWl+1cfrZN1PXs21ejhq+oxJkpp0JLkXay1DcgM6qJ/kFZYw35g0I4Wyty8KYhoB8is81AZg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797349981; x=1797954781; i=deller@gmx.de;
 bh=k+i7LZO60w0VwuY6gy0+3VFh0D3K+vGXYRUZGOeXX5M=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=A6uhQocC1zebl6kdo24GYchKdienN5hhXKXd20keB/cbxkzzUUNg8Q2MldygSSTx
 LtinycdyX+8jeKK2pfnnDn2w7h+5lXhIl+BIYG6w2wuRP37iqYV/2s9NllgBu2vIh
 wUVi5u+RCgczxTNO+laT1nuTTEBEDFLHTDKnD9XvqURlwUpPlgKif+HMtiykt96iG
 /aJuN99BWqXRO6R1M/WqULaYD7rFQGk2Wk+AsuRkl3aMPGB6VIkfDEr+F3APnJiC/
 YtzPxvyLCgnJY7guBo9NySX2E6idX8n8TR7x5dOR6D3TtIw0hZkg3fiFt60xtW6qS
 Oq6rW3ePiMEbCMW7BQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MNt0C-1y1eS42aSG-00OG8Y; Tue, 15
 Dec 2026 16:53:00 +0100
Message-ID: <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
Date: Tue, 15 Dec 2026 16:52:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
To: Peter Maydell <peter.maydell@linaro.org>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: qemu-devel@nongnu.org, Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:y8zn4MucnHhXjjnPdY4WBDC9nE9EN6tsfGiJQlRJWMriGC7NvuG
 U9WNAJt4TOCPE8FoDwJ9fshaqVrMS1wQcXs+Q4ly/D6fc9YC8F2+vWk5UYkeGDIuzSv0IIO
 ckvkIEucKQS5eMuc91v1wvidB1JuNQWISz5qUR7zaAjwyOmlngrxfp2j0MeQibqNzRAYQcN
 H04MO067J63RS2N+DdhdA==
UI-OutboundReport: notjunk:1;M01:P0:ufb5n8MOgSU=;XgQBM5B/A5Z8zc0r0XF2BzGToL2
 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
 9V2cmDvBi1yGW71Zy+5iYoJW
Received-SPF: pass client-ip=212.227.17.21; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 16:04, Peter Maydell wrote:
> On Tue, 15 Dec 2026 at 14:58, TAKANO Mitsuhiro <takano32@gmail.com> wrot=
e:
>>
>> target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
>> The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
>> longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
>> differ by four bytes, so everything after target_ipc_perm -- qnum,
>> cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
>> silently drops msg_qbytes.
>>
>> Give target_time64_t the alignment of abi_ulong.  Where the long is
>> 64-bit nothing changes.
>>
>> Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big en=
dian architectures")
>> Cc: qemu-stable@nongnu.org
>> AI-used-for: code, tests
>> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
>> ---
>>   linux-user/syscall.c                   |  6 +++-
>>   tests/tcg/multiarch/linux/linux-test.c | 39 +++++++++++++++++++++++++=
+
>>   2 files changed, 44 insertions(+), 1 deletion(-)
>>
>> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
>> index d2a6cfb4547..cb5915adc01 100644
>> --- a/linux-user/syscall.c
>> +++ b/linux-user/syscall.c
>> @@ -4229,7 +4229,11 @@ static inline abi_long do_semtimedop(int semid,
>>   }
>>   #endif
>>
>> -#define target_time64_t         abi_ullong
>> +/*
>> + * The kernel lays a 32-bit time out as a pair of longs: align it like
>> + * abi_ulong, not like abi_ullong.
>=20
> This comment doesn't make sense -- if it's a 32-bit time we don't
> need a pair of longs to hold it in.
>=20
>> + */
>> +typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGN=
MENT)));
>=20
> If the kernel handles it as a pair of longs, we probably should too.
> Notably, the struct definition in include/uapi/asm-generic/msgbuf.h
> defines the struct for the 32-bit target case as
>=20
>          unsigned long   msg_stime;      /* last msgsnd time */
>          unsigned long   msg_stime_high;
>          unsigned long   msg_rtime;      /* last msgrcv time */
>          unsigned long   msg_rtime_high;
>          unsigned long   msg_ctime;      /* last change time */
>          unsigned long   msg_ctime_high;
>=20
> and so "treat it like a 64-bit value with funny alignment" is not
> correct for big-endian systems, because the high and low halves
> are not in the same order.
Well, it's not so easy.
The comment in include/uapi/asm-generic/msgbuf.h is wrong.
To handle the 64-bit and compat case, the kernel stores even
on big endian systems 64-bit time64_t in the native format.
There is an whole old mail thread about it, one except is here:
https://lists.nongnu.org/archive/html/qemu-devel/2026-08/msg00893.html
I think right now, only m68k arch is still broken.

Helge

