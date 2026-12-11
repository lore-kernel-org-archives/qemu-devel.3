Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EACE606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=MpwI2ID1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc1OQ-0002RU-1B; Fri, 11 Dec 2026 09:14:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xc1OK-0002Qv-Lv
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:14:33 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xc1OH-0001Ep-Oz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:14:32 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id A2B2D60C167;
 Fri, 11 Dec 2026 15:14:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1796998467;
 bh=meRfoBkftOQijag/dHTbEBLM+WVP6MoyxevEQe0YPgg=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=MpwI2ID1YXsb5lhu87Xn+OD3Ji2FSNCsmHoSqVOTY6GuFobWTGd0+UtVM0tZ263xo
 JEW5LRvjBgXykYa4PoIZAK6YyZEtew4sikfZQKrvPzwZeXPnUAB+U/V99vXis6Yvur
 78nfTkLUhEVxT5oCat47mNykNAolb41POCl8Z6vgYXFsVFT7LfCJEwjwAVp99HCU07
 Mul9Lt07TcZS11SaLqdq7TBl1sQcfOvTK7nTvU4BnSi0Ai4DgEiCt2zg4GqCyv4y49
 sydXpvwzoS4rMU6WNyXTRDBIW+YLM3xyjCe3t0rtCmOU+nXHC8q2B5WRPfwqfRrXAE
 7Qzs5cJnFnc1A==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id WLe8z-8UW79E; Fri, 11 Dec 2026 15:14:25 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 383DC60C0DB; Fri, 11 Dec 2026 15:14:25 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 3633913993B;
 Fri, 11 Dec 2026 15:14:25 +0100 (CET)
Date: Fri, 11 Dec 2026 15:14:25 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: =?ISO-8859-15?Q?Alex_Benn=E9e?= <alex.bennee@linaro.org>
cc: =?ISO-8859-15?Q?Daniel_P=2E_Berrang=E9?= <berrange@redhat.com>, 
 =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Bernhard Beschow <shentey@gmail.com>, Sven Schnelle <svens@stackframe.org>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>, 
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA
 memory
In-Reply-To: <878q1wm7or.fsf@draig.linaro.org>
Message-ID: <ff77ee4b-5b4c-c20b-4f94-f9e96576efb1@eik.bme.hu>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com> <878q1wm7or.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-1574842634-1796998465=:86614"
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-1574842634-1796998465=:86614
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Fri, 11 Dec 2026, Alex Bennée wrote:
> Daniel P. Berrangé <berrange@redhat.com> writes:
>
>> On Fri, Dec 11, 2026 at 01:08:23AM +0100, Philippe Mathieu-Daudé wrote:
>>> In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
>>> Paolo was concerned that this would break legitimate cases, niche
>>> but working on real hardware, the "famous" one being loading a
>>> picture straight into video memory from BASIC [2]:
>>>
>>>   DEF SEG=&HB800
>>>   BLOAD "picture.pic", 0
>>>
>>> Unfortunately there was no functional test for it. I did it using
>>> a pair of scripts to build a floppy image and test with Avocado
>>> but I didn't like it much.
>>>
>>> The question is relevant again: a fix for CVE-2026-144214 proposes
>>> rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
>>> suggested extending MemReentrancyGuard instead, to cover more DMA
>>> paths. A test for legitimate DMA into MMIO helps check that such
>>> restrictions don't go too far.
>>>
>>> LLM agents cleverness motivated me to revisit the old Avocado test
>>> branch (refactor, prototype, test).
>>>
>>> This series adds Paolo's example as a test, using QBasic on MS-DOS
>>> 6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
>>> directly to video memory. (FreeDOS is not suitable: it reads into a
>>> bounce buffer for such addresses.)
>>>
>>> MS-DOS is downloaded from an abandonware archive, so the test is
>>> skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=1 is set. It also needs
>>> mtools and a 7z tool.
>>
>> mtools and 7z ought to be added to our container images, however,
>> before that there's a more fundamental question about the use os
>> MS-DOS at all.
>
> Yeah, I've already used mtools for some of the vbsa tests.
>
>> I'm pretty uncomfortable with the idea of downloading and executing
>> anything from the winworldpc.com website.
>>
>> This site is in rather legally murky waters by redistributing
>> proprietary software without permission. It is even more
>> questionable for QEMU to be downloading and running it without
>> a license.
>>
>> We expect users & companies to honour QEMU's stated licenses.
>> We must do the same in return for anything we use/consume.
>>
>> So I don't think we can use MS-DOS 6 in our tests, even when
>> the tests are disabled by default.
>>
>> Do we actually need a original MS-DOS install for the tests ?
>
> Would FreeDOS be use-able?
>
>  https://github.com/FDOS

Mentioned in the cover letter: (FreeDOS is not suitable: it reads into a
bounce buffer for such addresses.)

Regards,
BALATON Zoltan

>>
>> Can't we write a simple C/ASM program that exercises the code
>> path in an equivalent way, either running under Linux or even
>> just write a tiny boot sector we can execute directly without
>> an OS ?
>>
>>
>> With regards,
>> Daniel
>
>
--3866299591-1574842634-1796998465=:86614--

