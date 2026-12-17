Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A4C606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=NLZ4bxVA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBHd-0006Xv-3S; Thu, 17 Dec 2026 08:12:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeBHN-0006Tj-10; Thu, 17 Dec 2026 08:12:17 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeBHH-0008Ky-PM; Thu, 17 Dec 2026 08:12:15 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id EF36460C0F3;
 Thu, 17 Dec 2026 14:12:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797513129;
 bh=0cYv9uc8SWF6IQ/kmlCIpwfxpCDNIouP7SPfTA0PNlY=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=NLZ4bxVAmFjcZYcrc5SOwANK3no1En8hcZ7vkbp58RVzwlmyI8rDGRz8aQ4oo6Yz9
 Yx1V1TGG2ErRWEyWcs+BiJA5xjP3Wn4UtyheOphz6YUdJPU4cd6cCMdHbMt2JfvyOk
 wdKvnfBP+ymGBBYVApwfK5JW0YMlRv7+HYPRzxPVi8pJDID13/HFOJzzSXyErVpbcE
 S+yXvHTGUMSc5xcEAPVW47L0ZEKxBTGtFJbZVgJR69puc6NWvQaHCckW37OAYDiE8O
 Wd/ljphDOWh9D3WjBpEh3pc75TxtzTJXo7YEOKAyGk/Ry6hdYGfM77IlP2eFbJi67U
 z7O/eRWQE2M8Q==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id BjbVWpu6A0gr; Thu, 17 Dec 2026 14:12:06 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id B940960C0A9; Thu, 17 Dec 2026 14:12:06 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id B7343139924;
 Thu, 17 Dec 2026 14:12:06 +0100 (CET)
Date: Thu, 17 Dec 2026 14:12:06 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Chinmay Rath <rathc@linux.ibm.com>
cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, harshpb@linux.ibm.com, 
 milesg@linux.ibm.com, Bernhard Beschow <shentey@gmail.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Aditya Gupta <adityag@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>
Subject: Re: [PATCH 0/7] target/ppc: CPU code refactor
In-Reply-To: <a76336d9-ceda-4983-b080-57504790a7fa@linux.ibm.com>
Message-ID: <20ef7f6c-fb1e-fced-b434-d501edff89d6@eik.bme.hu>
References: <20261216115615.1612422-1-rathc@linux.ibm.com>
 <34f14731-44f9-31e3-df8b-1220b4161507@eik.bme.hu>
 <a76336d9-ceda-4983-b080-57504790a7fa@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="3866299591-844037432-1797513126=:6383"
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-844037432-1797513126=:6383
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Thu, 17 Dec 2026, Chinmay Rath wrote:
> On 12/16/26 18:47, BALATON Zoltan wrote:
>> On Wed, 16 Dec 2026, Chinmay Rath wrote:
>>> The cpu_init.c file is about 8000 lines long as of now and consists of
>>> a myriad list of functions that can be categorized into specific types.
>>> This series aims to split/refactor cpu_init.c into multiple smaller files
>>> based on the functionality of routines and the CPU type for better 
>>> maintainability.
>>> 
>>> Split details :
>>> 1. Routines initializing exception vectors into a new file; ~ 500 lines.
>>> 2. Routines registering SPRs for CPUs into 3 new files. One for book3s
>>>   32 bit, book3s 64 bit and embedded cpus each; ~ 500, 1000 and 1000
>>>   lines respectively.
>>> 3. Routines initializing processors and CPU family definitions into 3
>>>   files. One for book3s 32 bit, book3s 64 bit and embedded cpus each;
>>>   ~ 2000, 900 and 1000 lines respectively.
>>> 
>>> New length of cpu_init.c is ~1100 lines.
>>> 
>>> The series does no functional change.
>>> 
>>> Since the new files are under target/ppc, there is no need to update the
>>> MAINTAINERS file. They by default fall under the PowerPC TCG CPUs module.
>>> 
>>> Since the new files are splits from an existing file, I have retained
>>> the license boilerplate header of the original file in all the new
>>> files. SPDX license identifier is added, mentioning LGPL-2.1-or-later,
>>> as indicated in the original file's license boilerplate header.
>>> 
>>> The checkpatch script judges one ERROR and one WARNING due to this, but
>>> mentions that this is permissible in case of code derived from a source
>>> file with an existing declared license, which is precisely the case in
>>> this series.
>>> 
>>> Refactor efforts are assisted by AI.
>>> 
>>> Chinmay Rath (7):
>>>  target/ppc: cpu_init_excp: split out exception vector initializers
>>>  target/ppc: cpu_spr_book3s32: split out classic 32-bit SPR register
>>>    initializers
>>>  target/ppc: cpu_spr_embedded: split out embedded SPR register
>>>    initializers
>>>  target/ppc: cpu_spr_book3s64: split out Book3S 64-bit SPR register
>>>    initializers
>>>  target/ppc: cpu_proc_book3s32: split out classic 32-bit CPU proc
>>>    initializers
>>>  target/ppc: cpu_proc_embedded: split out embedded CPU proc
>>>    initializers
>>>  target/ppc: cpu_proc_book3s64: split out Book3S 64-bit CPU proc
>>>    initializers
>>> 
>>> target/ppc/cpu_init.c          | 6667 +-------------------------------
>>> target/ppc/cpu_init.h          |    5 +
>>> target/ppc/cpu_init_excp.c     |  498 +++
>>> target/ppc/cpu_init_excp.h     |   50 +
>>> target/ppc/cpu_proc_book3s32.c | 1939 ++++++++++
>>> target/ppc/cpu_proc_book3s64.c |  840 ++++
>>> target/ppc/cpu_proc_embedded.c |  998 +++++
>>> target/ppc/cpu_spr_book3s32.c  |  572 +++
>>> target/ppc/cpu_spr_book3s32.h  |   38 +
>>> target/ppc/cpu_spr_book3s64.c  |  943 +++++
>>> target/ppc/cpu_spr_book3s64.h  |   78 +
>>> target/ppc/cpu_spr_embedded.c  | 1047 +++++
>>> target/ppc/cpu_spr_embedded.h  |   51 +
>>> target/ppc/meson.build         |    7 +
>>> 14 files changed, 7084 insertions(+), 6649 deletions(-)
>> 
>> We could do this but I'm not sure we should. The cpu_init.c file is indeed 
>> looks a bit big but it's fairly simple and rarely needs looking at or 
>> modifying. Splitting it removes static from functions that otherwise may be 
>> inlined or optimised by the compiler if compiled together with their usage; 
>> after splitting it needs to compile more files which may take longer and be 
>> less optimised. Also if somebody has out of tree changes this forces them a 
>> rebase or makes it harder to pick those changes if we want to upstream 
>> them. And after this split we have more lines than before. So all in all I 
>> think we should leave this alone even if AI makes it simple to make such 
>> changes. I don't see how this would make it easier to maintain these 
>> functions other than you need to scroll less.
> Hi BALATON,
>
> Thanks for the response. I agree that the file is fairly simple, but i think 
> it will only grow bigger ahead, and thought it'd be nice to split it sooner 
> than later. This would allow more granular maintenance ownership in 
> MAINTAINERS. I was also hoping we could at some point promote the book3s 64 
> bit cpus from Maintained to Supported.
>
> I would also like to understand what you think of the following other ways of 
> split that I was considering :
>
> 1. A split in into following files :
>     a. cpu_init.c : original
>     b. cpu_init_{book3s32, book3s64, embedded}.c : Three new files with each 
> containing all of their respective CPU family definitions, init_proc 
> routines, spr_register routines, and init_excp routines. No header files 
> needed.
>
> This way, no static keyword would be removed from any of the routines, and 
> everything that a CPU of a particular category requires of its init stays in 
> the same file.

If this preserves functions used only by some CPUs as static in the same 
file together then this sounds better than the original series. There 
might be still some shared functions in cpu_init.c shared by all CPUs but 
those could be declared in a single header so all in all it would be less 
new files added.

> I also think that since this is not really a hotpath, and is called only once 
> per vcpu creation, it should not impact performance.
>
> I agree that this still leads to a higher number of source files compiled, 
> but I'm not sure if this is gonna increase the compile time, since the modern 
> compilers use parallelism. The split allows parallel compilation against 
> multiple cores. And a change in CPU category would only result in 
> recompilation of a smaller file as opposed to a large one.

I agree it would not be performance critical but keeping it simple and not 
increasing the number of exported functions and keeping them static and 
allowing the compiler to do optimisation is useful unless we really need 
splitting. My other concern was that I think there are unmerged series 
that touch this file which would need to be rebased. Since you generated 
the patches with AI it would be nice to wait for those to be merged before 
proposing splitting so it would not cause additional work for the authors 
of those series who might not use AI. (I don't remember any specific 
series but I think I saw one improving e500 and maybe another that touched 
cpu_init.c but I hope there's somebody maintaining these who keeps track 
of it. If those were already merged and no outstanding series would need 
rebase then this isn't a problem.)

> It's true that we do have a bit more number of lines of code after the split, 
> but that is mostly due to the header files and the boilerplate license text 
> on each new file. This will also reduce if we split in the way proposed in 
> point 1.
>
> 2. If we decide not that have more source files compiled, what are your 
> thoughts on splitting them into .c.inc files like the way it's done in 
> translate.c [1] ? The .c.inc files are just included in translate.c and it is 
> still compiled as a single large file in spite of the split. The split would 
> be :
>     a. cpu_init.c : original
>     b. cpu_init_{book3s32, book3s64, embedded}.c.inc : File content remain 
> same as in point 1.

This is also an option avoiding the additional headers and exports but 
.c.inc files are usually used for templates where a macro changes 
something rather than parts of a C source file so maybe it would be 
confusing for just splitting off parts of a big file.

Regards,
BALATON Zoltan
--3866299591-844037432-1797513126=:6383--

