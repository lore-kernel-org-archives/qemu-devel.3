Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA0D606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xdOEOecW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbxsq-0006Cj-Oa; Fri, 11 Dec 2026 05:29:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbxsp-0006Ca-3u
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:29:47 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbxsn-00035z-82
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:29:46 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so5645095e9.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796984983; x=1797589783; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Q8lOvn8auWVEb7yP44IcniIv9qJXmVs4RUXhrv1zraQ=;
 b=xdOEOecWKFYAmwMfuxqIXyLMA7WybtEjK5sP+p+ZwqvlwUK/gHsDLuTGiYwb/4pQ0/
 UNPRobbDyYMvutaJrbWwx3hlo9o/OEaVY1cQ2aE3ZcMZsCGR+9aEC2O217igQ/EGquXD
 zxucM3ms0ginmuWH5heDICrRg5nmlkKwcUYTn77eUP7eIzmbs0GG5PxaZqOWr4sI+VV/
 5Xx5dCr5mBBdGxBHA8+YmzBno+1y++QPugZ0lVcGpH9ZNfFMtbnpKK33MsbLVz5p9eyy
 eTfPUFr3sWhW0x5T6inS6LCGx4SYx4PF6A71cOqfnckj4/tlQVPAvamKkMXg7p2+swDq
 v4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984983; x=1797589783;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q8lOvn8auWVEb7yP44IcniIv9qJXmVs4RUXhrv1zraQ=;
 b=IA3gNLWMPI40rBI2pXTEP6fZ7MfaXx+hyWSMTR5COwEGzw0+EBCTZS/S7P6yGZVNhz
 VRWXI0HnMtHhu+ddcMi7obzK0/b+aQzjJ8FkKMAN2uPcWjo6IUTgxrccVizk3dZ7Ufv4
 CSalx5E77ZPcU0xw+jWp8xQK1IQpLaHjanxbqHEUZp/N1vgSggWeYce/U8MROlbwP9oV
 5nwyIjaqwPTyjkzMzkOuPj2pOmoZShvhWmVkVAUIzJ31AQ+5NHZNcAwMoIpPIT0kxKSX
 Z0tWqfmPgAeVKvq0OUwN4Hd1qUV8zao9AtufIVPuXkbbXQgUCZ65RDxIdimV+fUuEihA
 IlRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMlfY5q5N/SQRlrWV2T1e9kCLJysdlUkh6u1kKV+59xY2aSDsTmHYVTWwsZL7VB2k4+SPCwh69ftB6@nongnu.org
X-Gm-Message-State: APuU4Z8MIbaF1TsmYd0ptTLnvMwa9JKamQyH6Yu321TXqTvj5nauXGMU
 vTWIxSej3O1CyOKQ7Nzve9C+F5FnK+ndff38OgJlS4Jhi0zC2cjzGS/i3OIafZAA9Xg=
X-Gm-Gg: AZFdTZfSJviIAFzzcjBw2S5vlTS5Epwb/ZHyIytPICbHrr+1CckdrNGbFWs0qI7r7xQ
 y3wrQGaTQaVhJrBqM0vKtI6YghbGkbJIbmpEj/oHUeopMPUApVFIteUwLC6/W4GZoCreLb3DTVQ
 FQKMEKEMNjXRjrt9ERfZN3Zn1u3lctxCw6DC0EA5YVUH/q5tZywuocudSLaDiG+IrKsjsPHMT70
 BtNLvWuluVuBfGMaL3nBx8hYPQD3fQUWD2sYeuR+wkIdUlZgO3xZHPRfiRIOGB+3xamPmrApYId
 /WdPUxn71PS1l3sgvYhjimmQ2ImeLdAQoTcxRpxISh2BrK1DsBCN6M/QqW68sCc1T1n3MLW5LO3
 F458ZESCnUIjPd6qx2NC8lCCfSjzWYK4e5sa1s6pTnB2I1yhQWEvIMDCM9rWMbfGhIi1f2f/ra6
 2sM7uPOP9mRpUkB2tP8lY/23vUtZlF/6l65eP5SZ6BI7L9bJrH06i753SQVSpG+fBUtb6U8Wf31
 JHdUdbqJFB/eZUO7TYEKjvBlsNTetMCjMU7Aab0HV9RF5dmNrv3Or0E8ACeDIlPo8M5t1WOKxg3
 ZCw1nI5SYcc09WvfFj6xXegE1j+w
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id
 5b1f17b1804b1-4bc27a471d7mr42809695e9.24.1796984982647; 
 Fri, 11 Dec 2026 02:29:42 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cad9sm4278093f8f.38.2026.12.11.02.29.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:29:42 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 0203D5F87C;
 Fri, 11 Dec 2026 10:29:41 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org,  Paolo Bonzini <pbonzini@redhat.com>,  Bernhard
 Beschow <shentey@gmail.com>,  Sven Schnelle <svens@stackframe.org>,  Mark
 Cave-Ayland <mark.cave-ayland@ilande.co.uk>,  Thomas Huth
 <th.huth+qemu@posteo.eu>,  Zhao Liu <zhao1.liu@intel.com>,  John Snow
 <jsnow@redhat.com>,  "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA
 memory
In-Reply-To: <axvIxrgO9QqMQtz9@redhat.com> ("Daniel P. =?utf-8?Q?Berrang?=
 =?utf-8?Q?=C3=A9=22's?= message of
 "Fri, 11 Dec 2026 09:56:22 +0000")
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Fri, 11 Dec 2026 10:29:40 +0000
Message-ID: <878q1wm7or.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> On Fri, Dec 11, 2026 at 01:08:23AM +0100, Philippe Mathieu-Daud=C3=A9 wro=
te:
>> In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
>> Paolo was concerned that this would break legitimate cases, niche
>> but working on real hardware, the "famous" one being loading a
>> picture straight into video memory from BASIC [2]:
>>=20
>>   DEF SEG=3D&HB800
>>   BLOAD "picture.pic", 0
>>=20
>> Unfortunately there was no functional test for it. I did it using
>> a pair of scripts to build a floppy image and test with Avocado
>> but I didn't like it much.
>>=20
>> The question is relevant again: a fix for CVE-2026-144214 proposes
>> rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
>> suggested extending MemReentrancyGuard instead, to cover more DMA
>> paths. A test for legitimate DMA into MMIO helps check that such
>> restrictions don't go too far.
>>=20
>> LLM agents cleverness motivated me to revisit the old Avocado test
>> branch (refactor, prototype, test).
>>=20
>> This series adds Paolo's example as a test, using QBasic on MS-DOS
>> 6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
>> directly to video memory. (FreeDOS is not suitable: it reads into a
>> bounce buffer for such addresses.)
>>=20
>> MS-DOS is downloaded from an abandonware archive, so the test is
>> skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=3D1 is set. It also needs
>> mtools and a 7z tool.
>
> mtools and 7z ought to be added to our container images, however,
> before that there's a more fundamental question about the use os
> MS-DOS at all.

Yeah, I've already used mtools for some of the vbsa tests.

> I'm pretty uncomfortable with the idea of downloading and executing
> anything from the winworldpc.com website.
>
> This site is in rather legally murky waters by redistributing
> proprietary software without permission. It is even more
> questionable for QEMU to be downloading and running it without
> a license.
>
> We expect users & companies to honour QEMU's stated licenses.
> We must do the same in return for anything we use/consume.
>
> So I don't think we can use MS-DOS 6 in our tests, even when
> the tests are disabled by default.
>
> Do we actually need a original MS-DOS install for the tests ?

Would FreeDOS be use-able?

  https://github.com/FDOS

>
> Can't we write a simple C/ASM program that exercises the code
> path in an equivalent way, either running under Linux or even
> just write a tiny boot sector we can execute directly without
> an OS ?
>
>
> With regards,
> Daniel

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

