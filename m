Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D678C606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=zr5goE16
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbHx5-00061V-Mp; Wed, 09 Dec 2026 08:43:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xbHwv-00061A-Jy; Wed, 09 Dec 2026 08:43:14 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xbHwp-00008N-AT; Wed, 09 Dec 2026 08:43:11 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id BE44E60C167;
 Wed, 09 Dec 2026 14:42:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1796823775;
 bh=UK6dNoNxMEvXgJdDkhlp7spF/kVqG0sGM8awi15LGH0=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=zr5goE16PqqRPZl7N0z4ODJF8ApASXf1po8bra+0UZ4ZEXd0Qdjfmh7AZ7NSTlroL
 E/AQYMHKyXn4UHgPfxnmbgbBA1uZWo7MlaHtGeDnDASdVIt/qXuTojB/t8SPE7YWNW
 XpXrMvW1Y9sCCzXYKp+KWhdR1dQNHOrvo29mnqlzLlOOlZKhOUdHkcefuXikQOsWVJ
 gi3FWIVoZJYOsQVIXrmTlgt6oaP8+MIiIeqGlMeQxmAf1z8GCb9v6XdiEJ4vAbrn32
 yq/sPw5v+r6PnOIgq54SKKNfeid0Csfmgn2PmWfZo3oayeA3BMglJOnytdhdC8+wln
 9rUGLihXJm5lw==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id MZ4zUHrtkf7U; Wed,  9 Dec 2026 14:42:53 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 3069E60C0C9; Wed, 09 Dec 2026 14:42:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 2E3EA13993B;
 Wed, 09 Dec 2026 14:42:53 +0100 (CET)
Date: Wed, 9 Dec 2026 14:42:53 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Qiyou Wu <wuqiyou2002@126.com>
cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org
Subject: Re: [PATCH 0/3] hw/display/sm501: Command List interpreter integration
In-Reply-To: <20261209044337.1340-1-wuqiyou2002@126.com>
Message-ID: <5dc360f8-380a-847d-e2fb-4416e45375e5@eik.bme.hu>
References: <20261209044337.1340-1-wuqiyou2002@126.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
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

Hello,

On Wed, 9 Dec 2026, Qiyou Wu wrote:
> This series adds an emulation of the Silicon Motion SM501/SM502
> Command List (CL) interpreter to hw/display/sm501.c, together with
> host unit tests and qtest end-to-end coverage.

Thank you for the contribition. Have you read and followed this 
documentation? (If this wasn't made using an AI then sorry to ask but 
these days it's the default assumption to check AI use first.)

https://www.qemu.org/docs/master/devel/llm-usage.html

> The CL is the 2D engine's command interpreter described in the SM501
> Databook B-1, chapter 6 (printed pages 6-6..6-11).  The existing
> sm501.c emulates the 2D operation engine but has no CL decoder or
> executor; the shipped Windows/Linux drivers do not enable CL today,
> so this is a spec-driven, reverse-engineered implementation rather
> than a capture of silicon behaviour.

Are there any known guest drivers that use this feature or what is your 
intended use case of this emulation? All other drivers I tested did not 
need this command list interpreter either.

Regards,
BALATON Zoltan

> Patch 1 adds a dependency-free, header-only core (sm501_cl_core.h)
> that decodes and executes the 64/128-bit command words and wires it
> into the system-config MMIO region (0x18/0x1C/0x20/0x24).  All side
> effects go through a small port vtable, so the core is built and
> tested on the host with gcc without any QEMU headers.
>
> Patch 2 adds a qtest end-to-end test driving the real PCI/MMIO path
> (BAR0 VRAM program, BAR1 MMIO control) for FINISH/GOSUB/LOAD_MEM and
> registers it in tests/qtest/meson.build and MAINTAINERS.
>
> Patch 3 extends qtest with STATUS_TEST and COND_JMP cases, wires
> FINISH I=1 to the Command Interpreter interrupt (0x28 raw W1C /
> 0x2C masked status / 0x30 mask, driving one qemu_irq on PCI INTA#
> and the sysbus variant), versions the CL state in VMState (v2, min
> v1) with a post_load IRQ re-drive, and adds a two-instance live
> migration qtest.
>
> Verification:
> - Host core unit tests: 582 checks, 0 failures (gcc -std=c11
>  -Wall -Wextra -Wpedantic -Werror).
> - qtest-x86_64/sm501-cl-test: 10 subtests passed under meson.
> - checkpatch: 0 errors / 0 warnings for patches 2 and 3; patch 1 has
>  two notes (MIT license match and a MAINTAINERS heuristic, both
>  explained in its commit message).
> - The series applies cleanly with git am on top of 7223ad1 and the
>  resulting files are byte-identical to the committed series.
>
> Known limitations (spec-driven, pending real hardware):
> - CL fetch/data are limited to local VRAM, matching the existing
>  sm501_2d_operation() rejection of BIT(27) system-memory bases;
>  PCI DMA / system-memory paths are not modelled.
> - hw_status() returns the fixed idle baseline 0x00180002, so
>  STATUS_TEST exercises blocking/retry/mask mechanics rather than
>  real engine busy state.
> - The qtest black box asserts the 0x28/0x2C/0x30 register logic
>  (equivalent to raw & mask); the physical INTA# level is driven by
>  qemu_set_irq and re-driven by post_load but is not intercepted by
>  the test, and the migration case covers the idle state after
>  FINISH rather than a running list.
>
> Register bit assignments follow Databook B-1 chapter 2 (0x28/0x2C/
> 0x30) and the FINISH I description in chapter 6.
>
> Thanks,
> Qiyou Wu
>
> Qiyou Wu (3):
>  hw/display/sm501: add Command List interpreter core
>  tests/qtest: add SM501 Command List end-to-end test
>  hw/display/sm501: add CL IRQ, migration and qtest coverage
>
> MAINTAINERS                 |   1 +
> hw/display/sm501.c          | 233 ++++++++++++++-
> hw/display/sm501_cl_core.h  | 559 ++++++++++++++++++++++++++++++++++++
> tests/qtest/meson.build     |   3 +
> tests/qtest/sm501-cl-test.c | 529 ++++++++++++++++++++++++++++++++++
> 5 files changed, 1323 insertions(+), 2 deletions(-)
> create mode 100644 hw/display/sm501_cl_core.h
> create mode 100644 tests/qtest/sm501-cl-test.c
>
>

