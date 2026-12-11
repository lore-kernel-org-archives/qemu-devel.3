Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B9C606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BKKo+f2q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2UV-0002fr-LU; Fri, 11 Dec 2026 10:25:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xc2UK-0002cx-0q
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:24:49 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xc2UI-0005PL-5m
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:24:47 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so6100925e9.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797002682; x=1797607482; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=R89kr64k6RGxZLiWrV6hAlCRen4b3yeYeZhQm/8gRL0=;
 b=BKKo+f2qOkL8o9rpx0WZ9SC5rPV9sVTLsfA1MijQ4tZmITQaAqksLlIK4t2LmCiqaF
 J5WPYkxGysC54xkG3R1hH62KMuaPPz2+wraMD8IGhg24znAQBaeyf3NDNDeM6AoHIObZ
 S4SKyCqxlLZeqxVYd/I/7B2PPFEgDqQ8Mz7s6yT6wSXX6/+bfRq9SscxGEFpsMVWTzOA
 5fJBH1zVUE9EmDh0CBOi9pmISK+zdS3My7LXcbn81QTLb9pTQU3GqIB+Zcz4+dPIMXim
 T1lyxQU9yajVMUxbp8exYXsY1Ks1/jYNHkjUES00oB+efVKft7MISThB73Oyn66pesCa
 5Jvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002682; x=1797607482;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R89kr64k6RGxZLiWrV6hAlCRen4b3yeYeZhQm/8gRL0=;
 b=y517qedpCgwQCPPThtSyFl4jhLc7kLqPbhsXXGTMNEy1Q4lmiI0y+O12PW3cR4epx6
 8/D66ZQKqKx2Icwa53UY/0djGqLvo9GstqlRNu41zwGgZD+bpDYPvaxysoBptPOa4duC
 +3WLBwXDWPEoZak/IN8weG2Oyapi6hOWoNMwwX+ThKOrqDVyGjlgsJ3dcjsWwqe8AmU1
 3WbIlD+ihWe51QU1kVbyocVsnIRD2VBntxgLH9Aplo3w9T+3hKXDWtWwtXFqaRA/xZba
 6Qzn6HYguEnbGroFkjGVvnqkCSba45xNscJP1Vcip9eVgCQlVdRyPuDtQnto4Fy9uyCc
 BnYA==
X-Forwarded-Encrypted: i=1;
 AL+hErEWZBsndd0yBJ92PeeORSdUbBZWRzv6pC7rNn9k7Ko02X4RHh1NuxvqSJosj832bnc7rJzFnUirn77n@nongnu.org
X-Gm-Message-State: APuU4Z8WFkXM5IbPxhgTdX/bxFcuLGdwexle4OIXufcBXhhrHdfBIL1D
 3Dt96lZ11v8POF+YwQVduwYsFbfsMnyz4LzH07UNTymJAtr82EEzCyKbc4own98D5pU=
X-Gm-Gg: AZFdTZf3bJOcqVzTT4pODNFDX2QT7SCXsONprTF5Ksl56AR10UL5cuoSVoLHIxC9Nb7
 ZjMo+j2B6PcZ2W5wGnnZaPH+PkDRXQYOiaWqjhxt4/bypTrRTk/bT1ztuwzbozCWiCNjWwEdLbT
 rSsjyhkt1Oa4kBJmbOqeHL4v6TsXyrTyN9ick5PQOSpAyB/K7vWk2Vqd1+GNWWmzmV70woIdjOA
 WhaK6D2w8borILMSZI5BZDxOA0isWE75lTYSKqU03WTt/8Q7ZmKGUezwkqJxgJKu1OGW6k/qQEv
 uaWTOA47KXcDWtGS7IYI0nUiB8GbIOl7iLQMDCEVEibtxLJDj/kClWLnKxvnk10q9nD3eSyPZC9
 rfCSJ9phNUN+ITsFK0U5SYvE2Qv24f1gkXC6ZXKvRW8WR5nwhSTSNlGsUJUIhs28+lRZBys9H53
 fhJJU2SA5Qw5kubSJa6/xg8U+faiKZK9kVb1PStX0xSWE+DqEKGWnQMT9VXbV2LUOgdwsm0WOAC
 IlZR5+ntQIMt51tzUzpaCZPRqkwZoQyDBh9V4hZJoDwgEkBFsFRVWMgDAlIrlC/IX6eWgYsgS2X
 bDhmLQGKN8ogHb7+Zs+Nvw8D2rTq
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bc27a152f5mr64555415e9.16.1797002682353; 
 Fri, 11 Dec 2026 07:24:42 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34225184dsm5191110f8f.31.2026.12.11.07.24.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:24:41 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 514B95F87C;
 Fri, 11 Dec 2026 15:24:40 +0000 (GMT)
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
In-Reply-To: <axwHhOPXZ37mJ5FT@redhat.com> ("Daniel P. =?utf-8?Q?Berrang?=
 =?utf-8?Q?=C3=A9=22's?= message of
 "Fri, 11 Dec 2026 14:24:04 +0000")
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com> <axwHhOPXZ37mJ5FT@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Fri, 11 Dec 2026 15:24:40 +0000
Message-ID: <8733s3n8lj.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32c.google.com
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

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> On Fri, Dec 11, 2026 at 09:56:22AM +0000, Daniel P. Berrang=C3=A9 wrote:
>> On Fri, Dec 11, 2026 at 01:08:23AM +0100, Philippe Mathieu-Daud=C3=A9 wr=
ote:
>> > In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
>> > Paolo was concerned that this would break legitimate cases, niche
>> > but working on real hardware, the "famous" one being loading a
>> > picture straight into video memory from BASIC [2]:
>> >=20
>> >   DEF SEG=3D&HB800
>> >   BLOAD "picture.pic", 0
>> >=20
>> > Unfortunately there was no functional test for it. I did it using
>> > a pair of scripts to build a floppy image and test with Avocado
>> > but I didn't like it much.
>> >=20
>> > The question is relevant again: a fix for CVE-2026-144214 proposes
>> > rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
>> > suggested extending MemReentrancyGuard instead, to cover more DMA
>> > paths. A test for legitimate DMA into MMIO helps check that such
>> > restrictions don't go too far.
>> >=20
>> > LLM agents cleverness motivated me to revisit the old Avocado test
>> > branch (refactor, prototype, test).
>> >=20
>> > This series adds Paolo's example as a test, using QBasic on MS-DOS
>> > 6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
>> > directly to video memory. (FreeDOS is not suitable: it reads into a
>> > bounce buffer for such addresses.)
>> >=20
>> > MS-DOS is downloaded from an abandonware archive, so the test is
>> > skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=3D1 is set. It also needs
>> > mtools and a 7z tool.
>>=20
>> mtools and 7z ought to be added to our container images, however,
>> before that there's a more fundamental question about the use os
>> MS-DOS at all.
>>=20
>> I'm pretty uncomfortable with the idea of downloading and executing
>> anything from the winworldpc.com website.
>>=20
>> This site is in rather legally murky waters by redistributing
>> proprietary software without permission. It is even more
>> questionable for QEMU to be downloading and running it without
>> a license.
>>=20
>> We expect users & companies to honour QEMU's stated licenses.
>> We must do the same in return for anything we use/consume.
>>=20
>> So I don't think we can use MS-DOS 6 in our tests, even when
>> the tests are disabled by default.
>>=20
>> Do we actually need a original MS-DOS install for the tests ?
>>=20
>> Can't we write a simple C/ASM program that exercises the code
>> path in an equivalent way, either running under Linux or even
>> just write a tiny boot sector we can execute directly without
>> an OS ?
>
> I've not tested its output, but Gemini seems to be able to slop
> together a ASM bootsector that looks somewhat credible for testing
> by DMA'ing a picture direct from a floppy sector into the VGA MMIO
> regions.

I bet there are some x86 boot sector demos that do this as well that are
at least freely downloadable.

>
> With regards,
> Daniel

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

